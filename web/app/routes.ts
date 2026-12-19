import { index, route, type RouteConfig } from "@react-router/dev/routes";

export default [
  index("routes/home.tsx"),
  route("business-hub", "routes/business-hub.tsx"),
  route("workspace", "routes/workspace.tsx"),
  route("suppliers", "routes/suppliers.tsx"),
  route("supplier-onboarding", "routes/supplier-onboarding.tsx"),
  route("product-catalogue", "routes/product-catalogue.tsx"),
  route("rfq-workspace", "routes/rfq-workspace.tsx"),
  route("rfq-messages", "routes/rfq-messages.tsx"),
  route("resources/public-suppliers", "routes/resources.public-suppliers.ts"),
] satisfies RouteConfig;
