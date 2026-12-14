[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path,
    [string]$OutputPath = 'artifacts/week1-evidence',
    [switch]$InitializeOnly,
    [switch]$SkipSyntheticTests
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:Started = Get-Date
$script:Log = New-Object System.Collections.Generic.List[string]
$script:Root = Join-Path $RepositoryRoot $OutputPath
$script:InputDir = Join-Path $script:Root 'input'
$script:Reports = Join-Path $script:Root 'reports'
$script:Tests = Join-Path $script:Root 'test-results'
$script:Specs = @('J01_ACCEPTANCE_TEST_SPEC.md','J02_ACCEPTANCE_TEST_SPEC.md','J03_ACCEPTANCE_TEST_SPEC.md','J04_ACCEPTANCE_TEST_SPEC.md','J05_ACCEPTANCE_TEST_SPEC.md','J06_ACCEPTANCE_TEST_SPEC.md')

function Log([string]$Message,[string]$Level='INFO') {
    $entry = '{0} [{1}] {2}' -f (Get-Date -Format 'yyyy-MM-ddTHH:mm:ssK'),$Level,$Message
    $script:Log.Add($entry); Write-Host $entry
}
function EnsureDir([string]$Path) { if (-not (Test-Path -LiteralPath $Path)) { New-Item -ItemType Directory -Path $Path -Force | Out-Null } }
function SeedCsv([string]$Path,[object[]]$Rows,[string[]]$Headers) {
    if (Test-Path -LiteralPath $Path) { Log "Preserved existing input: $Path"; return }
    if ($Rows.Count -gt 0) { $Rows | Export-Csv -LiteralPath $Path -NoTypeInformation -Encoding UTF8 }
    else { ($Headers -join ',') | Set-Content -LiteralPath $Path -Encoding UTF8 }
    Log "Created template: $Path"
}
function ReadCsv([string]$Name) { $p=Join-Path $script:InputDir $Name; if(Test-Path $p){ return @(Import-Csv -LiteralPath $p) }; return @() }
function Val($Object,[string]$Name,[string]$Default='') {
    if($null -eq $Object){return $Default}
    $prop=$Object.PSObject.Properties[$Name]
    if($null -eq $prop -or $null -eq $prop.Value){return $Default}
    return [string]$prop.Value
}
function InitializeInputs {
    EnsureDir $script:Root; EnsureDir $script:InputDir; EnsureDir $script:Reports; EnsureDir $script:Tests
    $owners=@(
        [pscustomobject]@{Role='Product owner';Journey='Cross-cutting';Name='TBD - confirm';Accountability='Product scope, policy decisions and gate acceptance';Authority='Product-owner authority only';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='D-048; no legal/financial/operational authority inferred.'},
        [pscustomobject]@{Role='Buyer journey operations lead';Journey='J-01/J-03';Name='TBD - confirm';Accountability='Buyer discovery, buyer journey and RFQ operations';Authority='Operational recommendation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Confirm capacity and delegation.'},
        [pscustomobject]@{Role='Supplier onboarding and review lead';Journey='J-02';Name='TBD - confirm';Accountability='Supplier evidence, review workflow and communications';Authority='Within approved supplier policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Review and moderation remain separate.'},
        [pscustomobject]@{Role='Global Trade and Live operations lead';Journey='J-04';Name='TBD - confirm';Accountability='Event coordination, trade records and playbooks';Authority='Within approved event/trade policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No recording/provider authority.'},
        [pscustomobject]@{Role='Business Hub services lead';Journey='J-05';Name='TBD - confirm';Accountability='Service catalogue, capacity, quotes and delivery';Authority='Within approved commercial delegation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No pricing/spend/customer commitment authority.'},
        [pscustomobject]@{Role='Staff operations and support lead';Journey='J-06';Name='TBD - confirm';Accountability='Staff queues, assignments, support and escalation';Authority='Within approved staff policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No broad privileged content access.'},
        [pscustomobject]@{Role='Architecture and security reviewer';Journey='Cross-cutting';Name='TBD - qualified reviewer';Accountability='Architecture, threat model, tenancy and security';Authority='Specialist review/advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Record qualification, scope and conflicts.'},
        [pscustomobject]@{Role='Privacy/data-protection adviser';Journey='Cross-cutting';Name='TBD - qualified adviser';Accountability='Data roles, transfers, retention and incident review';Authority='Specialist advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Identify applicable jurisdictions.'},
        [pscustomobject]@{Role='Ugandan legal/company-secretarial adviser';Journey='Cross-cutting';Name='TBD - qualified adviser';Accountability='Entity, authority, terms, IP/brand, trade and regulatory review';Authority='Qualified legal advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No incorporation/authority inferred.'},
        [pscustomobject]@{Role='Finance and tax reviewer';Journey='Cross-cutting';Name='TBD - qualified reviewer';Accountability='Cost model, cash flow, tax, FX and commercial assumptions';Authority='Finance/tax review';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Separate estimates from quotations.'},
        [pscustomobject]@{Role='Market research lead';Journey='J-01 to J-05';Name='TBD - confirm';Accountability='Buyer/supplier interviews, demand and category evidence';Authority='Research recommendation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Record consent, date, sample and method.'}
    )
    SeedCsv (Join-Path $script:InputDir 'owners.csv') $owners @('Role','Journey','Name','Accountability','Authority','Availability','Status','EvidenceRef','DueDate','Notes')

    $evidence=@(
        [pscustomobject]@{Id='EV-MKT-001';Stream='Market';Description='Ugandan buyer discovery and demand';Required='Dated consented interviews, segment, need, frequency, alternatives and confidence';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-051/D-052/D-072';DueDate='';Notes='No demand inferred from strategy.'},
        [pscustomobject]@{Id='EV-MKT-002';Stream='Market';Description='China corridor supplier availability';Required='Traceable supplier longlist, capability, export experience and evidence feasibility';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-051/D-052/D-053/D-072';DueDate='';Notes='Directory listing is not verification.'},
        [pscustomobject]@{Id='EV-CAT-001';Stream='Category';Description='Category risk/evidence matrix';Required='Product scope, controls, documents, logistics, capacity and qualified review';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-053/D-054';DueDate='';Notes='No category opened.'},
        [pscustomobject]@{Id='EV-CAT-002';Stream='Category';Description='Pilot category selection rationale';Required='Demand, supply, comparability, repeat purchase, risk and support capacity';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-072';DueDate='';Notes='Candidates only.'},
        [pscustomobject]@{Id='EV-BUD-001';Stream='Budget';Description='Three-scenario six-month re-cost';Required='Pilot/base/expanded scenarios, sourced line items, cash timing, tax, FX and contingency';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-073';DueDate='';Notes='USD 5,500 is historical planning estimate, not quote or validated budget.'},
        [pscustomobject]@{Id='EV-BUD-002';Stream='Capacity';Description='Role/skill availability and critical-path capacity';Required='Named owners, availability, skill coverage, shadow labour and gaps';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-048/D-073';DueDate='';Notes='Unpaid labour is not free capacity.'},
        [pscustomobject]@{Id='EV-PRO-001';Stream='Provider';Description='Identity/authentication candidates';Required='Candidate comparison, mandatory gates, security/privacy/location/support/exit/TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='No account creation or data submission.'},
        [pscustomobject]@{Id='EV-PRO-002';Stream='Provider';Description='Hosting/infrastructure candidates';Required='Security, resilience, region, operational control, portability, usage and TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='No provisioning.'},
        [pscustomobject]@{Id='EV-PRO-003';Stream='Provider';Description='Database/data-access candidates';Required='Ownership, access, backup/restore, integrity, portability and TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='Synthetic data only.'},
        [pscustomobject]@{Id='EV-PRO-004';Stream='Provider';Description='Storage/backup/recovery candidates';Required='Encryption, location, lifecycle, restore, portability and deletion';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-070/D-074';DueDate='';Notes='No restricted data in trials.'},
        [pscustomobject]@{Id='EV-PRO-005';Stream='Provider';Description='Managed video/event moderation candidates';Required='Access, region, privacy, moderation, recording defaults, resilience and exit';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-062/D-063/D-074';DueDate='';Notes='No recording/live event commitment.'},
        [pscustomobject]@{Id='EV-PRO-006';Stream='Provider';Description='Notification/email candidates';Required='Delivery, minimisation, security, region, subprocessors, failure handling and exit';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-069/D-074';DueDate='';Notes='No provider selected.'},
        [pscustomobject]@{Id='EV-LEG-001';Stream='Legal';Description='Ugandan entity/governance/contracting authority';Required='Qualified written advice and verified corporate/authority records where applicable';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-075';DueDate='';Notes='Do not imply incorporation.'},
        [pscustomobject]@{Id='EV-LEG-002';Stream='Brand/IP';Description='Global Tradeshift brand/IP permission';Required='Written permission or approved positioning from authorised global brand/legal contact';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-075';DueDate='';Notes='Concept subject to global approval.'},
        [pscustomobject]@{Id='EV-LEG-003';Stream='Privacy';Description='Data protection and cross-border transfer review';Required='Data map, roles, purposes, notices, transfer, retention and incident controls';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-070/D-075';DueDate='';Notes='Qualified jurisdiction-specific advice.'},
        [pscustomobject]@{Id='EV-LEG-004';Stream='Legal/trade';Description='Commercial, tax, trade and category review';Required='Scoped written advice on terms, e-invoicing/tax, supplier claims, goods and corridor';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-066/D-075';DueDate='';Notes='No compliance declaration.'},
        [pscustomobject]@{Id='EV-SEC-001';Stream='Security';Description='Threat model, tenancy/RBAC and data-flow design';Required='Approved architecture, trust boundaries, abuse cases, access matrix and mitigations';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-049/D-050/D-057/D-058';DueDate='';Notes='No implementation test inferred.'},
        [pscustomobject]@{Id='EV-OPS-001';Stream='Operations';Description='Queue, moderation, support and incident coverage';Required='Named staff, rota, SOPs, escalation and exercise records';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-055/D-056/D-068/D-071';DueDate='';Notes='No SLA inferred.'},
        [pscustomobject]@{Id='EV-QA-001';Stream='Quality';Description='Non-production test environment and acceptance execution';Required='Approved environment, synthetic fixtures, logs, defects and reviewer sign-off';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-048 to D-071';DueDate='';Notes='Harness is not product acceptance.'}
    )
    SeedCsv (Join-Path $script:InputDir 'evidence-register.csv') $evidence @('Id','Stream','Description','Required','Source','SourceDate','Confidence','Reviewer','Owner','Status','Decision','DueDate','Notes')

    $backlog=@(
        [pscustomobject]@{Id='W1-EV-001';Priority='P0';Journey='Cross-cutting';Work='Confirm named functional and specialist owners';DependsOn='';OwnerRole='Product owner';Acceptance='Name, authority, availability, conflicts and due date recorded';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-002';Priority='P0';Journey='All six';Work='Approve six-journey execution backlog and dependency graph';DependsOn='W1-EV-001';OwnerRole='Product owner';Acceptance='Prioritised owner-assigned backlog and acceptance criteria';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-003';Priority='P0';Journey='Cross-cutting';Work='Consolidate risks, dependencies and mitigation ownership';DependsOn='W1-EV-001';OwnerRole='Delivery lead';Acceptance='Risk owner, severity, mitigation, due date and evidence';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-004';Priority='P0';Journey='J-01/J-03';Work='Conduct Uganda buyer demand discovery';DependsOn='W1-EV-001';OwnerRole='Market research lead';Acceptance='Dated consented research and demand evidence';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-005';Priority='P0';Journey='J-02/J-04';Work='Validate China supplier availability and category fit';DependsOn='W1-EV-004';OwnerRole='Market research lead';Acceptance='Traceable supplier/category evidence and limitations';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-006';Priority='P0';Journey='J-02';Work='Complete category evidence, supplier-review and moderation controls';DependsOn='W1-EV-005';OwnerRole='Supplier review lead';Acceptance='Category matrix, SOP, capacity and specialist review';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-007';Priority='P0';Journey='Cross-cutting';Work='Obtain qualified company, brand, privacy, tax and trade advice';DependsOn='W1-EV-001';OwnerRole='Legal/privacy advisers';Acceptance='Scoped written advice, source/date and unresolved issues';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-008';Priority='P0';Journey='Cross-cutting';Work='Complete provider category due diligence';DependsOn='W1-EV-007';OwnerRole='Architecture/security reviewer';Acceptance='Mandatory gates, candidate comparison and TCO';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-009';Priority='P0';Journey='Cross-cutting';Work='Complete three-scenario budget and capacity re-cost';DependsOn='W1-EV-001';OwnerRole='Finance/tax reviewer';Acceptance='Sourced costs, cash flow, capacity, FX and tax';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-010';Priority='P0';Journey='J-01/J-02/J-03/J-06';Work='Approve identity, organisation, tenancy and role architecture';DependsOn='W1-EV-007';OwnerRole='Architecture/security reviewer';Acceptance='Domain model, permissions, threat model and negative-test design';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-011';Priority='P0';Journey='All six';Work='Map acceptance scenarios to decisions, owners and evidence';DependsOn='W1-EV-001';OwnerRole='Quality lead';Acceptance='All J01-J06 scenarios trace to decisions and test status';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-012';Priority='P0';Journey='All six';Work='Execute approved synthetic product acceptance tests';DependsOn='W1-EV-010;W1-EV-011';OwnerRole='Quality lead';Acceptance='Approved non-production run, logs, defects and reviewer';Status='Not started';EvidenceRef=''},
        [pscustomobject]@{Id='W1-EV-013';Priority='P0';Journey='Cross-cutting';Work='Prepare Week 1 evidence package for product-owner review';DependsOn='W1-EV-002;W1-EV-003;W1-EV-006;W1-EV-007;W1-EV-008;W1-EV-009;W1-EV-012';OwnerRole='Product owner';Acceptance='Evidence linked and explicit accept/defer/rework recorded';Status='Not started';EvidenceRef=''}
    )
    SeedCsv (Join-Path $script:InputDir 'prioritized-backlog.csv') $backlog @('Id','Priority','Journey','Work','DependsOn','OwnerRole','Acceptance','Status','EvidenceRef')

    $risks=@(
        [pscustomobject]@{Id='RSK-W1-001';Category='Governance';Description='Named owners and capacity not confirmed';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Confirm accountable people, authority, conflicts and availability';Dependency='W1-EV-001';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-002';Category='Market';Description='Buyer demand and repeat-purchase assumptions unvalidated';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Conduct dated buyer discovery and quantify confidence';Dependency='W1-EV-004';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-003';Category='Supply';Description='Supplier availability and evidence feasibility unvalidated';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Build traceable supplier/category evidence; separate claims from verification';Dependency='W1-EV-005';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-004';Category='Legal/trade';Description='Entity, category, tax and trade applicability need qualified advice';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Obtain scoped written advice before category/pilot commitment';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-005';Category='Privacy';Description='Data roles, cross-border transfers and retention not cleared';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Map flows and obtain qualified privacy review; unknown fails closed';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-006';Category='Security';Description='Detailed tenancy/RBAC and threat model not approved';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Approve object-level access design and cross-tenant negative tests';Dependency='W1-EV-010';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-007';Category='Provider';Description='Provider security/privacy/resilience/exit gates remain unknown';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Evaluate candidates with D-074; unknown is not pass';Dependency='W1-EV-008';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-008';Category='Financial';Description='Historical USD 5,500 estimate may not fund expanded scope';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Complete three-scenario bottom-up re-cost and capacity model';Dependency='W1-EV-009';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-009';Category='Operations';Description='Moderation, support, queue and incident coverage not evidenced';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Confirm staffing, SOPs, escalation and exercises';Dependency='W1-EV-001';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-010';Category='Quality';Description='Acceptance specs exist but product execution evidence is absent';Likelihood='High';Impact='High';Severity='High';Owner='';Mitigation='Approve non-production environment and execute synthetic product suite';Dependency='W1-EV-012';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-011';Category='Brand/IP';Description='Global brand/IP permission not confirmed';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Obtain written authorised brand/legal decision';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
        [pscustomobject]@{Id='RSK-W1-012';Category='Schedule';Description='Six-month scope may exceed available delivery capacity';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Reconcile critical path, skills and scenario-based scope options';Dependency='W1-EV-009';Status='Open';EvidenceRef=''}
    )
    SeedCsv (Join-Path $script:InputDir 'risk-register.csv') $risks @('Id','Category','Description','Likelihood','Impact','Severity','Owner','Mitigation','Dependency','Status','EvidenceRef')

    $providerRows=@(foreach($category in @('Identity/authentication','Hosting/infrastructure','Database/data access','File storage/backup/recovery','Managed video/event moderation','Notifications/email','Payments/FX - conditional scope only')) {
        [pscustomobject]@{Category=$category;Candidate='';Source='';SourceDate='';Region='';Security='Unknown';Privacy='Unknown';LegalContract='Unknown';DataOwnership='Unknown';Resilience='Unknown';BackupRecovery='Unknown';PortabilityExit='Unknown';Support='Unknown';TCO='';Reviewer='';Confidence='';Decision='Not evaluated';Notes='D-074: unknown mandatory gates cannot pass. No account, contract, provisioning or data submission.'}
    })
    SeedCsv (Join-Path $script:InputDir 'provider-assessments.csv') $providerRows @('Category','Candidate','Source','SourceDate','Region','Security','Privacy','LegalContract','DataOwnership','Resilience','BackupRecovery','PortabilityExit','Support','TCO','Reviewer','Confidence','Decision','Notes')
    SeedCsv (Join-Path $script:InputDir 'market-research.csv') @() @('ResearchId','Segment','Country','Category','ParticipantType','Method','Date','ConsentRecorded','NeedObserved','CurrentAlternative','PurchaseFrequency','IndicativeVolume','SourceRef','Confidence','Researcher','Notes')
    SeedCsv (Join-Path $script:InputDir 'budget-lines.csv') @() @('LineId','Scenario','Deliverable','Month','CostType','RoleOrProvider','Quantity','Unit','Rate','Currency','TaxFees','Contingency','FXAssumption','CashTiming','SourceType','SourceRef','SourceDate','Confidence','Owner','Notes')
    SeedCsv (Join-Path $script:InputDir 'legal-reviews.csv') @() @('ReviewId','Jurisdiction','Topic','Question','QualifiedAdviser','Qualification','EngagementScope','WrittenAdviceRef','AdviceDate','Applicability','OpenIssue','RiskRating','Owner','Status','Notes')
    Log 'Templates initialized. Existing user evidence was preserved.'
}

function GetTraceability {
    $journeys=@{
        J01='Public discovery, identity and organisation access'
        J02='Supplier onboarding, evidence, review and publication'
        J03='Buyer RFQ, supplier invitation and quotation lifecycle'
        J04='Tradeshift Live demonstrations and trade coordination'
        J05='Business Hub managed services and delivery'
        J06='Staff review, moderation, support and audit'
    }
    $decisions=@{
        J01='D-048;D-049;D-050;D-058;D-069;D-070'
        J02='D-053;D-054;D-055;D-056;D-057;D-058'
        J03='D-059;D-060;D-061;D-064;D-069'
        J04='D-062;D-063;D-064;D-058'
        J05='D-065;D-066;D-067;D-068;D-071'
        J06='D-048;D-049;D-056;D-057;D-058;D-068;D-071'
    }
    $out=New-Object System.Collections.Generic.List[object]
    foreach($file in $script:Specs) {
        $path=Join-Path $RepositoryRoot (Join-Path 'docs/product' $file)
        if(-not(Test-Path $path)){Log "Missing acceptance spec: $file" 'ERROR';continue}
        $journey=$file.Substring(0,3)
        foreach($line in (Get-Content -LiteralPath $path)) {
            if($line -match '^\|\s*(J0[1-6]-AT-\d{3})\s*\|') {
                $cells=@($line.Trim().Trim('|').Split('|') | ForEach-Object {$_.Trim()})
                if($cells.Count -lt 3){continue}
                $status=if($cells.Count -ge 4){$cells[-1]}else{''}
                $class='Review required'
                if($status -match '(?i)blocked'){$class='Blocked by policy/dependency'}
                elseif($status -match '(?i)policy-dependent'){$class='Policy-dependent'}
                elseif($status -match '(?i)invariant'){$class='Invariant candidate'}
                $out.Add([pscustomobject]@{TestId=$cells[0];Journey=$journey;JourneyName=$journeys[$journey];Scenario=$cells[1];ExpectedResult=$cells[2];SourceStatus=$status;DecisionRefs=$decisions[$journey];Classification=$class;ProductExecutionStatus='Not executed';ExecutionEvidence='';Reviewer='';Notes='Specification-derived only; runner harness is not product execution.'})
            }
        }
    }
    return @($out)
}

function InvokeHarness {
    $r=New-Object System.Collections.Generic.List[object]
    function AddHarness([string]$Id,[string]$Description,[bool]$Pass,[string]$Evidence) {
        $r.Add([pscustomobject]@{TestId=$Id;TestType='Synthetic governance harness only';Description=$Description;Result=$(if($Pass){'PASS'}else{'FAIL'});Evidence=$Evidence;ProductAcceptanceEvidence='No'})
    }
    $records=@([pscustomobject]@{Id='REC-A';Org='ORG-A'},[pscustomobject]@{Id='REC-B';Org='ORG-B'})
    $a=@($records | Where-Object {$_.Org -eq 'ORG-A'})
    AddHarness 'HARNESS-001' 'Tenant filter excludes other organisation records' (($a.Count -eq 1) -and ($a[0].Id -eq 'REC-A')) 'Synthetic ORG-A query excludes ORG-B.'
    $auditor=@('ReadAudit');$writes=@('Create','Update','Delete','Approve','Publish','AcceptQuote')
    AddHarness 'HARNESS-002' 'Auditor role has no write or operational permissions' (@($writes | Where-Object {$auditor -contains $_}).Count -eq 0) 'Read-only synthetic permission set.'
    $quotes=@('Q-01-v1','Q-01-v2')
    AddHarness 'HARNESS-003' 'Quotation versions retain distinct identifiers' (($quotes.Count -eq 2) -and ($quotes[0] -ne $quotes[1])) 'Two synthetic immutable version labels.'
    $events=@{};$events['RETRY-KEY']='CREATED';$events['RETRY-KEY']='CREATED'
    AddHarness 'HARNESS-004' 'Duplicate idempotency key maps to one logical event' ($events.Count -eq 1) 'One key remains after simulated retry.'
    $recording=$false
    AddHarness 'HARNESS-005' 'Recording is disabled by default' ($recording -eq $false) 'Synthetic default flag false.'
    $audit=New-Object System.Collections.Generic.List[string];$audit.Add('CREATE|REC-A|ACTOR-A');$before=$audit.Count
    $mutationRejected=$true;$after=$audit.Count
    AddHarness 'HARNESS-006' 'Append-only audit fixture retains original event count' ($mutationRejected -and ($before -eq $after)) 'Rejected mutation does not alter synthetic audit fixture.'
    $gates=@('Security','Privacy','Legal','DataOwnership','Resilience','Recovery','Portability')
    $states=@{};foreach($gate in $gates){$states[$gate]='Unknown'}
    $eligible=@($states.Values | Where-Object {$_ -ne 'Pass'}).Count -eq 0
    AddHarness 'HARNESS-007' 'Unknown provider mandatory gates fail closed' (-not $eligible) 'All synthetic gates Unknown; candidate cannot pass.'
    $source='';$verified=-not [string]::IsNullOrWhiteSpace($source)
    AddHarness 'HARNESS-008' 'Evidence without source cannot be verified' (-not $verified) 'Blank synthetic source remains unverified.'
    return @($r)
}

function GetDependencyRows($Backlog) {
    $ids=@{}
    foreach($item in $Backlog){$ids[(Val $item 'Id')]= $item}
    $rows=New-Object System.Collections.Generic.List[object]
    $missing=@()
    $remaining=@{}
    $dependents=@{}
    foreach($item in $Backlog) {
        $id=Val $item 'Id'
        $deps=@((Val $item 'DependsOn') -split ';' | ForEach-Object {$_.Trim()} | Where-Object {$_})
        $remaining[$id]=0
        foreach($dep in $deps) {
            if(-not $ids.ContainsKey($dep)){$missing+=($id+' -> '+$dep)}
            else {
                $remaining[$id]++
                if(-not $dependents.ContainsKey($dep)){$dependents[$dep]=New-Object System.Collections.Generic.List[string]}
                $dependents[$dep].Add($id)
            }
        }
        $unmet=@($deps | Where-Object {$ids.ContainsKey($_) -and (Val $ids[$_] 'Status') -notmatch '^(Complete|Accepted)
    $g=New-Object System.Collections.Generic.List[object]
    foreach($o in $Owners){if((Val $o 'Status') -notmatch '^(Confirmed|Active)$' -or (Val $o 'Name') -match '^(TBD|)$'){$g.Add([pscustomobject]@{Type='Owner';Item=(Val $o 'Role');Status='Unconfirmed';Required='Named person, authority, availability, conflicts and due date'})}}
    foreach($e in $Evidence){if((Val $e 'Status') -notmatch '^(Verified|Reviewed|Accepted)$' -or [string]::IsNullOrWhiteSpace((Val $e 'Source'))){$g.Add([pscustomobject]@{Type=(Val $e 'Stream');Item=(Val $e 'Id')+' '+(Val $e 'Description');Status=(Val $e 'Status' 'Not started');Required=(Val $e 'Required')})}}
    foreach($p in $Providers){if((Val $p 'Category') -match 'conditional scope only'){continue};foreach($gate in @('Security','Privacy','LegalContract','DataOwnership','Resilience','BackupRecovery','PortabilityExit','Support')){if((Val $p $gate 'Unknown') -ne 'Pass'){$g.Add([pscustomobject]@{Type='Provider gate';Item=(Val $p 'Category')+'/'+$gate;Status=(Val $p $gate 'Unknown');Required='Evidence and qualified review; unknown is not pass'})}}}
    foreach($l in $Legal){if((Val $l 'Status') -notmatch '^(Cleared|Accepted)$' -or [string]::IsNullOrWhiteSpace((Val $l 'WrittenAdviceRef'))){$g.Add([pscustomobject]@{Type='Legal review';Item=(Val $l 'ReviewId')+'/'+(Val $l 'Topic');Status=(Val $l 'Status' 'Not started');Required='Qualified written advice, scope, jurisdiction and open issues'})}}
    if($Market.Count -eq 0){$g.Add([pscustomobject]@{Type='Market';Item='Buyer/supplier discovery';Status='No research rows';Required='Dated consented research with traceable sources/confidence'})}
    if($Budget.Count -eq 0){$g.Add([pscustomobject]@{Type='Budget';Item='Three-scenario re-cost';Status='No cost rows';Required='Itemised cost, source, date, confidence, cash timing and capacity'})}
    foreach($risk in $Risks){if([string]::IsNullOrWhiteSpace((Val $risk 'Owner')) -or (Val $risk 'Status') -eq 'Open'){$g.Add([pscustomobject]@{Type='Risk';Item=(Val $risk 'Id')+' '+(Val $risk 'Description');Status=(Val $risk 'Status');Required='Named owner, mitigation, due date and evidence-backed disposition'})}}
    return @($g)
}

function ExportRows([string]$Name,[object[]]$Rows) {
    $p=Join-Path $script:Reports $Name
    if($Rows.Count -gt 0){$Rows | Export-Csv -LiteralPath $p -NoTypeInformation -Encoding UTF8}else{'NoRows' | Set-Content -LiteralPath $p -Encoding UTF8}
    return $p
}

try {
    if(-not(Test-Path -LiteralPath $RepositoryRoot)){throw "Repository root not found: $RepositoryRoot"}
    Log "Repository root: $RepositoryRoot"
    InitializeInputs
    if($InitializeOnly){Log 'Initialization complete; no evidence or gate status changed.';return}

    $owners=ReadCsv 'owners.csv';$evidence=ReadCsv 'evidence-register.csv';$backlog=ReadCsv 'prioritized-backlog.csv'
    $risks=ReadCsv 'risk-register.csv';$providers=ReadCsv 'provider-assessments.csv';$legal=ReadCsv 'legal-reviews.csv'
    $market=ReadCsv 'market-research.csv';$budget=ReadCsv 'budget-lines.csv'
    $trace=@(GetTraceability)
    if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed; verify all six specification files.'}
    $harness=@()
    if(-not $SkipSyntheticTests) {
        $harness=@(InvokeHarness)
        $harness | Export-Csv -LiteralPath (Join-Path $script:Tests 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
        $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:Tests 'synthetic-governance-harness.json') -Encoding UTF8
    }
    $gaps=@(GetGaps $owners $evidence $providers $legal $market $budget $risks)
    $dependencies=@(GetDependencyRows $backlog)
    $dependencyPath=ExportRows 'dependency-register.csv' $dependencies
    $tracePath=ExportRows 'acceptance-test-traceability.csv' $trace
    $backlogPath=ExportRows 'prioritized-backlog.csv' $backlog
    $riskPath=ExportRows 'risk-dependency-register.csv' $risks
    $gapPath=ExportRows 'evidence-gap-register.csv' $gaps

    $lines=New-Object System.Collections.Generic.List[string]
    $lines.Add('# Week 1 evidence package');$lines.Add('')
    $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
    $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
    $lines.Add(('- Named owners confirmed: {0}/{1}.' -f @($owners | Where-Object {(Val $_ 'Status') -match '^(Confirmed|Active)$' -and (Val $_ 'Name') -notmatch '^(TBD|)$'}).Count,$owners.Count))
    $lines.Add(('- Risks open: {0}/{1}.' -f @($risks | Where-Object {(Val $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count,$risks.Count))
    $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
    $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f @($harness | Where-Object {$_.Result -eq 'PASS'}).Count,@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count))
    $lines.Add(('- Evidence gaps: {0}.' -f $gaps.Count));$lines.Add('')
    $lines.Add('> Harness tests validate synthetic control examples and this evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
    $lines.Add('## Prioritised backlog');$lines.Add('')
    $lines.Add('| Priority | ID | Journey | Work | Owner role | Status | Dependencies |');$lines.Add('|---|---|---|---|---|---|---|')
    foreach($item in ($backlog | Sort-Object @{Expression={switch($_.Priority){'P0'{0};'P1'{1};default{2}}}},Id)){$lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $item.Priority,$item.Id,$item.Journey,$item.Work,$item.OwnerRole,$item.Status,$item.DependsOn))}
    $lines.Add('');$lines.Add('## G1 criteria');$lines.Add('')
    $lines.Add('| Criterion | Status | Closure evidence |');$lines.Add('|---|---|---|')
    $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
    $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
    $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
    $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
    $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
    $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
    $lines.Add('');$lines.Add('## Manual completion steps');$lines.Add('')
    $lines.Add('1. Confirm real people, authority, availability and conflicts in input/owners.csv.')
    $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
    $lines.Add('3. Enter sourced quotes or labelled estimates in input/budget-lines.csv; planning allocations are not quotes.')
    $lines.Add('4. Complete each mandatory provider gate in input/provider-assessments.csv; Unknown/Fail blocks selection.')
    $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
    $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
    $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
    $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
    $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
    $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
    $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
    $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
    $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
    $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
    $report=Join-Path $script:Reports 'WEEK_1_EVIDENCE_PACKAGE.md'
    [System.IO.File]::WriteAllText($report,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
    $manifest=[pscustomobject]@{GeneratedAt=(Get-Date).ToString('o');RunnerVersion='1.0.0';OwnerRows=$owners.Count;EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count;AcceptanceScenarios=$trace.Count;HarnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count;GateStatus='NOT PASSED - evidence and product-owner acceptance required';Outputs=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$report)}
    $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
    $script:Log | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
    Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
    Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
    if(@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count -gt 0){throw 'One or more synthetic governance harness tests failed.'}
}
catch { Log $_.Exception.Message 'ERROR'; $script:Log | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8; throw }
})
        $rows.Add([pscustomobject]@{WorkItemId=$id;DependsOn=($deps -join ';');DependencyStatus=$(if($missing -contains $id){'Invalid reference'}elseif($unmet.Count -gt 0){'Blocked by prerequisites'}elseif($deps.Count -eq 0){'No prerequisite'}else{'Prerequisites complete'});UnmetDependencies=($unmet -join ';');Status=(Val $item 'Status')})
    }
    $queue=New-Object System.Collections.Generic.Queue[string]
    foreach($id in $remaining.Keys){if($remaining[$id] -eq 0){$queue.Enqueue($id)}}
    $visited=0
    while($queue.Count -gt 0) {
        $current=$queue.Dequeue();$visited++
        if($dependents.ContainsKey($current)){
            foreach($child in $dependents[$current]){$remaining[$child]--;if($remaining[$child] -eq 0){$queue.Enqueue($child)}}
        }
    }
    $cycle=($visited -ne $Backlog.Count)
    if($missing.Count -gt 0){throw ('Backlog contains missing dependency IDs: '+($missing -join ', '))}
    if($cycle){throw 'Backlog dependency graph contains a cycle; resolve it before execution.'}
    return @($rows)
}

function GetGaps($Owners,$Evidence,$Providers,$Legal,$Market,$Budget,$Risks) {
    $g=New-Object System.Collections.Generic.List[object]
    foreach($o in $Owners){if((Val $o 'Status') -notmatch '^(Confirmed|Active)$' -or (Val $o 'Name') -match '^(TBD|)$'){$g.Add([pscustomobject]@{Type='Owner';Item=(Val $o 'Role');Status='Unconfirmed';Required='Named person, authority, availability, conflicts and due date'})}}
    foreach($e in $Evidence){if((Val $e 'Status') -notmatch '^(Verified|Reviewed|Accepted)$' -or [string]::IsNullOrWhiteSpace((Val $e 'Source'))){$g.Add([pscustomobject]@{Type=(Val $e 'Stream');Item=(Val $e 'Id')+' '+(Val $e 'Description');Status=(Val $e 'Status' 'Not started');Required=(Val $e 'Required')})}}
    foreach($p in $Providers){foreach($gate in @('Security','Privacy','LegalContract','DataOwnership','Resilience','BackupRecovery','PortabilityExit','Support')){if((Val $p $gate 'Unknown') -ne 'Pass'){$g.Add([pscustomobject]@{Type='Provider gate';Item=(Val $p 'Category')+'/'+$gate;Status=(Val $p $gate 'Unknown');Required='Evidence and qualified review; unknown is not pass'})}}}
    foreach($l in $Legal){if((Val $l 'Status') -notmatch '^(Cleared|Accepted)$' -or [string]::IsNullOrWhiteSpace((Val $l 'WrittenAdviceRef'))){$g.Add([pscustomobject]@{Type='Legal review';Item=(Val $l 'ReviewId')+'/'+(Val $l 'Topic');Status=(Val $l 'Status' 'Not started');Required='Qualified written advice, scope, jurisdiction and open issues'})}}
    if($Market.Count -eq 0){$g.Add([pscustomobject]@{Type='Market';Item='Buyer/supplier discovery';Status='No research rows';Required='Dated consented research with traceable sources/confidence'})}
    if($Budget.Count -eq 0){$g.Add([pscustomobject]@{Type='Budget';Item='Three-scenario re-cost';Status='No cost rows';Required='Itemised cost, source, date, confidence, cash timing and capacity'})}
    foreach($risk in $Risks){if([string]::IsNullOrWhiteSpace((Val $risk 'Owner')) -or (Val $risk 'Status') -eq 'Open'){$g.Add([pscustomobject]@{Type='Risk';Item=(Val $risk 'Id')+' '+(Val $risk 'Description');Status=(Val $risk 'Status');Required='Named owner, mitigation, due date and evidence-backed disposition'})}}
    return @($g)
}

function ExportRows([string]$Name,[object[]]$Rows) {
    $p=Join-Path $script:Reports $Name
    if($Rows.Count -gt 0){$Rows | Export-Csv -LiteralPath $p -NoTypeInformation -Encoding UTF8}else{'NoRows' | Set-Content -LiteralPath $p -Encoding UTF8}
    return $p
}

try {
    if(-not(Test-Path -LiteralPath $RepositoryRoot)){throw "Repository root not found: $RepositoryRoot"}
    Log "Repository root: $RepositoryRoot"
    InitializeInputs
    if($InitializeOnly){Log 'Initialization complete; no evidence or gate status changed.';exit 0}

    $owners=ReadCsv 'owners.csv';$evidence=ReadCsv 'evidence-register.csv';$backlog=ReadCsv 'prioritized-backlog.csv'
    $risks=ReadCsv 'risk-register.csv';$providers=ReadCsv 'provider-assessments.csv';$legal=ReadCsv 'legal-reviews.csv'
    $market=ReadCsv 'market-research.csv';$budget=ReadCsv 'budget-lines.csv'
    $trace=@(GetTraceability)
    if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed; verify all six specification files.'}
    $harness=@()
    if(-not $SkipSyntheticTests) {
        $harness=@(InvokeHarness)
        $harness | Export-Csv -LiteralPath (Join-Path $script:Tests 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
        $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:Tests 'synthetic-governance-harness.json') -Encoding UTF8
    }
    $gaps=@(GetGaps $owners $evidence $providers $legal $market $budget $risks)
    $tracePath=ExportRows 'acceptance-test-traceability.csv' $trace
    $backlogPath=ExportRows 'prioritized-backlog.csv' $backlog
    $riskPath=ExportRows 'risk-dependency-register.csv' $risks
    $gapPath=ExportRows 'evidence-gap-register.csv' $gaps

    $lines=New-Object System.Collections.Generic.List[string]
    $lines.Add('# Week 1 evidence package');$lines.Add('')
    $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K'))
    $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
    $lines.Add(('- Named owners confirmed: {0}/{1}.' -f @($owners | Where-Object {(Val $_ 'Status') -match '^(Confirmed|Active)$' -and (Val $_ 'Name') -notmatch '^(TBD|)$'}).Count,$owners.Count))
    $lines.Add(('- Risks open: {0}/{1}.' -f @($risks | Where-Object {(Val $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count,$risks.Count))
    $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
    $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f @($harness | Where-Object {$_.Result -eq 'PASS'}).Count,@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count))
    $lines.Add(('- Evidence gaps: {0}.' -f $gaps.Count));$lines.Add('')
    $lines.Add('> Harness tests validate synthetic control examples and this evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
    $lines.Add('## Prioritised backlog');$lines.Add('')
    $lines.Add('| Priority | ID | Journey | Work | Owner role | Status | Dependencies |');$lines.Add('|---|---|---|---|---|---|---|')
    foreach($item in ($backlog | Sort-Object @{Expression={switch($_.Priority){'P0'{0};'P1'{1};default{2}}}},Id)){$lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $item.Priority,$item.Id,$item.Journey,$item.Work,$item.OwnerRole,$item.Status,$item.DependsOn))}
    $lines.Add('');$lines.Add('## G1 criteria');$lines.Add('')
    $lines.Add('| Criterion | Status | Closure evidence |');$lines.Add('|---|---|---|')
    $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
    $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
    $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
    $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
    $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
    $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
    $lines.Add('');$lines.Add('## Manual completion steps');$lines.Add('')
    $lines.Add('1. Confirm real people, authority, availability and conflicts in input/owners.csv.')
    $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
    $lines.Add('3. Enter sourced quotes or labelled estimates in input/budget-lines.csv; planning allocations are not quotes.')
    $lines.Add('4. Complete each mandatory provider gate in input/provider-assessments.csv; Unknown/Fail blocks selection.')
    $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
    $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
    $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
    $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
    $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
    $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
    $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
    $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
    $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
    $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
    $report=Join-Path $script:Reports 'WEEK_1_EVIDENCE_PACKAGE.md'
    [System.IO.File]::WriteAllText($report,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
    $manifest=[pscustomobject]@{GeneratedAt=(Get-Date).ToString('o');RunnerVersion='1.0.0';OwnerRows=$owners.Count;EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count;AcceptanceScenarios=$trace.Count;HarnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count;GateStatus='NOT PASSED - evidence and product-owner acceptance required';Outputs=@($tracePath,$backlogPath,$riskPath,$gapPath,$report)}
    $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
    $script:Log | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
    Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
    Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
    if(@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count -gt 0){exit 2}
    exit 0
}
catch { Log $_.Exception.Message 'ERROR'; $script:Log | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8; throw }
