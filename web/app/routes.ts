import { index, route, type RouteConfig } from "@react-router/dev/routes";

export default [
  index("routes/home.tsx"),
  route("workspace", "routes/workspace.tsx"),
  route("suppliers", "routes/suppliers.tsx"),
  route("resources/public-suppliers", "routes/resources.public-suppliers.ts"),
] satisfies RouteConfig;
