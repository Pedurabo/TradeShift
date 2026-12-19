import { loadPublicSuppliers } from "../lib/api.server";

export async function loader() {
  try {
    const suppliers = await loadPublicSuppliers({
      apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080",
    });
    return Response.json(suppliers);
  } catch (error) {
    const status = error instanceof Response ? error.status : 503;
    const message = error instanceof Response
      ? await error.text()
      : "The supplier catalogue is temporarily unavailable.";
    return Response.json({ error: message }, { status });
  }
}
