import { test } from "node:test";
import assert from "node:assert/strict";
import { loadConversation, parseMessageForm, selectConversation, sendConversationMessage, threadFrom, threadRef } from "./rfq-messaging.server";
import type { Context, RfqView } from "./rfq.server";
const rfqId = "01234567-89ab-4cde-8f01-23456789abcd", msg = "10000000-0000-4000-8000-000000000001", msg2 = "10000000-0000-4000-8000-000000000002", body = "Synthetic carton clarification";
const ref = { buyerOrganizationId: "org-b", rfqId, supplierOrganizationId: "org-s1", expectedRfqVersion: 2 };
const view: RfqView = { rfq: { id:rfqId,buyerOrganizationId:"org-b", title:"Synthetic carton request",category:"PACKAGING_OFFICE_SUPPLIES",specification:"Sample carton",quantity:100,unit:"BOX",destinationCountry:"UG",deadline:"2027-01-01T00:00:00Z",status:"ISSUED",version:2 },invitees:["org-s1","org-s2"],quotes:[] };
const buyer: Context = { organizationId:"org-b",role:"BUYER_OWNER",rfqs:[view],fixtureSuppliers:[] };
const supplier: Context = { organizationId:"org-s1",role:"SUPPLIER_OWNER",rfqs:[{...view,invitees:[]}],fixtureSuppliers:[] };
const baseMessage = {id:msg,sequence:1,senderOrganizationId:"org-b",body,sentAt:"2026-12-19T09:00:00Z"};
const payload = {organizationId:"org-b",role:"BUYER_OWNER",buyerOrganizationId:"org-b",rfqId,supplierOrganizationId:"org-s1",rfqVersion:2,canSend:true,messages:[baseMessage]};
const asJson = (v: unknown) => new Response(JSON.stringify(v),{status:200,headers:{"Content-Type":"application/json"}});
const options = { authorization:"Bearer synthetic",selectedOrganization:"org-b",apiBaseUrl:"http://localhost:8080" };
const status = (n: number) => (e: unknown) => e instanceof Response && e.status === n;
function form(fields: Record<string,string> = { messageId:msg,body,expectedRfqVersion:"2" }, origin="http://localhost:5173", token: string | null = options.authorization) {
  return new Request("http://localhost:5173/rfq-messages",{method:"POST",headers:{"Origin":origin,"Content-Type":"application/x-www-form-urlencoded",...(token?{"Authorization":token}:{})},body:new URLSearchParams(fields)});
}

test("buyer and supplier bind to one issued invitation only", () => {
  assert.deepEqual(threadRef(buyer,view,"org-s1"),ref);
  assert.deepEqual(threadRef(supplier,supplier.rfqs[0],"org-s1"),ref);
  assert.throws(()=>threadRef(buyer,view,"org-s3"),status(403));
  assert.throws(()=>threadRef(supplier,supplier.rfqs[0],"org-s2"),status(403));
  assert.throws(()=>threadRef(buyer,{...view,rfq:{...view.rfq,status:"DRAFT"}},"org-s1"),status(403));
});
test("missing auth rejected before any API access",async()=>{
  let calls=0;
  await assert.rejects(selectConversation({...options,authorization:null,fetcher:async()=>{calls++;return asJson({});}},"org-b",rfqId,"org-s1"),status(401));
  assert.equal(calls,0);
});
test("buyer selection preserves invited peer boundary",async()=>{
  const fetcher = async(input: RequestInfo|URL) => String(input).endsWith("/me/organizations") ? asJson([{organizationId:"org-b",role:"BUYER_OWNER"}]) : asJson(buyer);
  const selected=await selectConversation({...options,fetcher},"org-b",rfqId,"org-s1");
  assert.deepEqual(selected.ref,ref);
  assert.equal((await selectConversation({...options,fetcher},"org-b",rfqId,null)).ref,null);
  await assert.rejects(selectConversation({...options,fetcher},"org-b",rfqId,"org-s3"),status(403));
});
test("supplier default peer is self, and competitor peer is denied",async()=>{
  const fetcher = async(input: RequestInfo|URL) => String(input).endsWith("/me/organizations") ? asJson([{organizationId:"org-s1",role:"SUPPLIER_OWNER"}]) : asJson(supplier);
  const o={...options,selectedOrganization:"org-s1",fetcher};
  const selected=await selectConversation(o,"org-b",rfqId,null);
  assert.deepEqual(selected.peers,["org-s1"]); assert.deepEqual(selected.ref,ref);
  await assert.rejects(selectConversation(o,"org-b",rfqId,"org-s2"),status(403));
});
test("thread projects allowlisted fields, strips internal actor data",()=>{
  const result=threadFrom({...payload,messages:[{...baseMessage,actorId:"hidden"}]},"org-b","BUYER_OWNER",ref);
  assert.deepEqual(result.messages,[baseMessage]);
  assert.equal(result.canSend,true);
});
test("foreign thread, nonparticipant, duplicates, sequence gaps and inconsistent cap rejected",()=>{
  for(const p of [{...payload,supplierOrganizationId:"org-s2"},{...payload,rfqVersion:1},{...payload,messages:[{...baseMessage,senderOrganizationId:"org-s2"}]},{...payload,messages:[baseMessage,{...baseMessage,sequence:2}]},{...payload,messages:[{...baseMessage,sequence:2}]},{...payload,messages:[{...baseMessage,body:"Real content"}]}]) assert.throws(()=>threadFrom(p,"org-b","BUYER_OWNER",ref),status(502));
});
test("message form validates origin, auth, unique fields, version and synthetic text",async()=>{
  assert.deepEqual(await parseMessageForm(form()),{messageId:msg,body,expectedRfqVersion:2});
  await assert.rejects(parseMessageForm(form(undefined,"https://other.invalid")),status(403));
  await assert.rejects(parseMessageForm(form(undefined,"http://localhost:5173",null)),status(401));
  await assert.rejects(parseMessageForm(form({messageId:msg,body,expectedRfqVersion:"2",senderOrganizationId:"org-s1"})),status(400));
  await assert.rejects(parseMessageForm(form({messageId:msg,body:"Real content",expectedRfqVersion:"2"})),status(400));
  await assert.rejects(parseMessageForm(form({messageId:msg,body,expectedRfqVersion:"0"})),status(400));
});
test("read uses scoped endpoint and no-store, no redirected credential forwarding",async()=>{
  const result=await loadConversation({...options,fetcher:async(input,init)=>{
    const url=new URL(String(input));assert.equal(url.pathname,"/api/v1/organizations/org-b/rfq-rehearsals/"+rfqId+"/messages");
    assert.equal(url.searchParams.get("supplierOrganizationId"),"org-s1");assert.equal(url.searchParams.get("expectedRfqVersion"),"2");
    assert.equal(init?.cache,"no-store");assert.equal(init?.redirect,"error");assert.equal(new Headers(init?.headers).get("Authorization"),options.authorization);
    return asJson(payload);
  }},ref,"BUYER_OWNER");assert.equal(result.messages.length,1);
});
test("send sends only exact participants/version/id/text and checks acknowledgement",async()=>{
  const result=await sendConversationMessage({...options,fetcher:async(input,init)=>{
    assert.equal(new URL(String(input)).search,"");assert.equal(init?.method,"POST");
    assert.deepEqual(JSON.parse(String(init?.body)),{buyerOrganizationId:"org-b",supplierOrganizationId:"org-s1",expectedRfqVersion:2,messageId:msg,body});
    return asJson(payload);
  }},ref,"BUYER_OWNER",{messageId:msg,body}); assert.equal(result.messages[0].body,body);
  await assert.rejects(sendConversationMessage({...options,fetcher:async()=>asJson({...payload,messages:[{...baseMessage,id:msg2}]})},ref,"BUYER_OWNER",{messageId:msg,body}),status(502));
});
test("HTTP failure and unconfirmed network outcomes do not retry",async()=>{
  let attempts=0;
  await assert.rejects(sendConversationMessage({...options,fetcher:async()=>{attempts++;throw new Error("connection lost");}},ref,"BUYER_OWNER",{messageId:msg,body}),status(503));
  assert.equal(attempts,1);
  await assert.rejects(loadConversation({...options,fetcher:async()=>new Response(null,{status:403})},ref,"BUYER_OWNER"),status(403));
});
