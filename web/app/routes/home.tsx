import { Link, useLoaderData } from "react-router";
import { loadCatalogueState } from "../lib/api.server";
import { catalogueSummary } from "../lib/catalogue";

export function meta() {
  return [
    { title: "Overview | TradeShift Uganda" },
    { name: "description", content: "Desktop trade and business workspace development preview." },
  ];
}

export async function loader() {
  return loadCatalogueState(process.env.API_BASE_URL ?? "http://localhost:8080");
}

export default function Home() {
  const catalogue = useLoaderData<typeof loader>();
  const available = catalogue.status === "available";
  const summary = catalogueSummary(catalogue.suppliers);
  return (
    <>
      <header className="page-heading">
        <div>
          <p className="eyebrow">Trade and business operations</p>
          <h1>Overview</h1>
          <p className="muted">Discover public supplier profiles and explore your business workspace.</p>
        </div>
        <Link to="/suppliers" className="button primary">Discover suppliers <span aria-hidden="true">→</span></Link>
      </header>
      <section className="dashboard-banner">
        <div>
          <h2>Find the right supplier for your business</h2>
          <p>Search the synthetic supplier directory by company, category or location.</p>
          <Link to="/suppliers" className="button light">Browse directory</Link>
        </div>
        <div className="banner-context"><span>Catalogue service</span><strong>{available ? "Available" : "Unavailable"}</strong><small>{available ? "Retrieved from shared API" : "No supplier data retrieved"}</small></div>
      </section>
      <section className="metrics" aria-label="Public catalogue summary">
        <article className="metric"><span>Public supplier profiles</span><strong>{available ? summary.supplierCount : "—"}</strong><small>Synthetic catalogue</small></article>
        <article className="metric"><span>Product and service categories</span><strong>{available ? summary.categories.length : "—"}</strong><small>Available classifications</small></article>
        <article className="metric"><span>Listed locations</span><strong>{available ? summary.locations.length : "—"}</strong><small>Locations in synthetic profiles</small></article>
      </section>
      <section className="panel">
        <div className="panel-heading"><h2>Public supplier directory</h2><Link to="/suppliers">View all suppliers →</Link></div>
        {!available ? <div className="empty-state" role="alert"><h3>Catalogue unavailable</h3><p>The backend did not return public supplier data. Try again when the API is available.</p><Link to="/" className="button secondary">Retry overview</Link></div>
          : catalogue.suppliers.length === 0 ? <div className="empty-state"><h3>No public profiles</h3><p>The shared API returned an empty directory.</p></div>
          : <div className="table-scroll"><table className="supplier-table"><thead><tr><th>Supplier</th><th>Category</th><th>Location</th><th>Profile</th></tr></thead><tbody>
            {catalogue.suppliers.slice(0, 5).map((supplier) => (
              <tr key={supplier.id}><td><strong>{supplier.name}</strong></td><td>{supplier.category}</td><td>{supplier.location}</td><td><Link to={"/suppliers?" + new URLSearchParams({ q: supplier.name }).toString()}>Find profile</Link></td></tr>
            ))}
          </tbody></table></div>}
      </section>
      <section className="panel workspace-card">
        <div><h2>Business Hub</h2><p className="muted">Discover your active organisations, switch membership contexts and access authorised records.</p></div>
        <Link reloadDocument to="/business-hub" className="button secondary">Open Business Hub</Link>
      </section>
    </>
  );
}
