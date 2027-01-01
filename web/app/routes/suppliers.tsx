import { Form, Link, useLoaderData, useNavigation } from "react-router";
import { loadCatalogueState } from "../lib/api.server";
import { catalogueSummary, filterSuppliers, readCatalogueFilters } from "../lib/catalogue";

export function meta() { return [{ title: "Supplier directory | TradeShift Uganda" }]; }

export async function loader({ request }: { request: Request }) {
  const filters = readCatalogueFilters(new URL(request.url).searchParams);
  const catalogue = await loadCatalogueState(process.env.API_BASE_URL ?? "http://localhost:8080");
  return {
    status: catalogue.status,
    filters,
    total: catalogue.status === "available" ? catalogue.suppliers.length : null,
    categories: catalogueSummary(catalogue.suppliers).categories,
    suppliers: filterSuppliers(catalogue.suppliers, filters),
  };
}

export default function Suppliers() {
  const data = useLoaderData<typeof loader>();
  const navigation = useNavigation();
  const categories = data.filters.category && !data.categories.includes(data.filters.category)
    ? [...data.categories, data.filters.category] : data.categories;
  const queryKey = new URLSearchParams({ q: data.filters.query, category: data.filters.category }).toString();
  return (
    <>
      <header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Supplier directory</h1><p className="muted">Explore synthetic public profiles returned by the shared backend.</p></div></header>
      <section className="panel filter-panel">
        <Form method="get" role="search" className="filter-form" key={queryKey}>
          <label className="field">Search suppliers<input name="q" defaultValue={data.filters.query} maxLength={100} placeholder="Company, category or location" /></label>
          <label className="field">Category<select name="category" defaultValue={data.filters.category}><option value="">All categories</option>{categories.map((category) => <option value={category} key={category}>{category}</option>)}</select></label>
          <button type="submit" className="button primary" disabled={navigation.state !== "idle"}>Search</button>
          <Link to="/suppliers" className="button secondary">Clear</Link>
        </Form>
      </section>
      <section className="panel" aria-busy={navigation.state !== "idle"}>
        <div className="panel-heading"><h2>Public profiles</h2><span role="status" className="muted">{navigation.state !== "idle" ? "Updating results…" : data.total === null ? "Unavailable" : data.suppliers.length + " of " + data.total + " results"}</span></div>
        {data.status === "unavailable" ? <div className="empty-state" role="alert"><h3>Supplier service unavailable</h3><p>We could not retrieve the public catalogue. No cached or simulated results have been substituted.</p><Link to={"/suppliers?" + queryKey} className="button secondary">Retry</Link></div>
          : data.suppliers.length === 0 ? <div className="empty-state"><h3>{data.total === 0 ? "No published suppliers" : "No matching suppliers"}</h3><p>{data.total === 0 ? "The shared API returned no public profiles." : "Try changing or clearing your filters."}</p><Link to="/suppliers" className="button secondary">Clear filters</Link></div>
          : <div className="supplier-grid">{data.suppliers.map((supplier) => (
            <article key={supplier.id} className="supplier-card"><div className="supplier-heading"><span className="supplier-avatar" aria-hidden="true">{supplier.name.trim().split(/\s+/).slice(0, 2).map((word) => word[0]?.toUpperCase() ?? "").join("")}</span><div><p className="category">{supplier.category}</p><h3>{supplier.name}</h3></div></div><p>{supplier.description}</p><dl><dt>Location</dt><dd>{supplier.location}</dd><dt>Profile</dt><dd>Synthetic public listing</dd></dl></article>
          ))}</div>}
      </section>
      <p className="muted notice">Published profile status does not establish supplier verification, eligibility to trade or a real commercial relationship.</p>
    </>
  );
}
