import { useCallback, useEffect, useMemo, useState } from "react";
import type { PublicSupplier } from "../lib/api.server";

export default function Suppliers() {
  const [suppliers, setSuppliers] = useState<PublicSupplier[]>([]);
  const [search, setSearch] = useState("");
  const [category, setCategory] = useState("All categories");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  const load = useCallback(async () => {
    setLoading(true);
    setError("");
    try {
      const response = await fetch("/resources/public-suppliers", {
        headers: { Accept: "application/json" },
      });
      if (!response.ok) throw new Error("Supplier directory is temporarily unavailable.");
      const data: unknown = await response.json();
      if (!Array.isArray(data)) throw new Error("Supplier directory returned an invalid response.");
      setSuppliers(data as PublicSupplier[]);
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "Unable to load suppliers.");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => { void load(); }, [load]);

  const categories = useMemo(
    () => ["All categories", ...Array.from(new Set(suppliers.map((item) => item.category))).sort()],
    [suppliers],
  );
  const filtered = useMemo(() => {
    const term = search.trim().toLocaleLowerCase();
    return suppliers.filter((supplier) => {
      const matchesCategory = category === "All categories" || supplier.category === category;
      const haystack = [supplier.name, supplier.category, supplier.description, supplier.location]
        .join(" ").toLocaleLowerCase();
      return matchesCategory && (!term || haystack.includes(term));
    });
  }, [suppliers, search, category]);

  return (
    <main style={{ maxWidth: 1080, margin: "0 auto", padding: "2rem 1.25rem", fontFamily: "system-ui, sans-serif" }}>
      <header>
        <p>TRADESHIFT UGANDA</p>
        <h1>Discover suppliers</h1>
        <p>Explore suppliers with publicly published profiles. This proof uses synthetic records.</p>
      </header>

      <section aria-label="Supplier filters" style={{ display: "flex", flexWrap: "wrap", gap: "0.75rem", margin: "1.5rem 0" }}>
        <label>
          Search suppliers
          <input value={search} onChange={(event) => setSearch(event.target.value)} placeholder="Name, category or location" />
        </label>
        <label>
          Category
          <select value={category} onChange={(event) => setCategory(event.target.value)}>
            {categories.map((item) => <option key={item}>{item}</option>)}
          </select>
        </label>
        <button type="button" onClick={() => { setSearch(""); setCategory("All categories"); }}>Clear filters</button>
        <button type="button" onClick={() => void load()} disabled={loading}>Refresh</button>
      </section>

      {loading && <p role="status">Loading public suppliers…</p>}
      {!loading && error && <section role="alert"><p>{error}</p><button type="button" onClick={() => void load()}>Retry</button></section>}
      {!loading && !error && suppliers.length === 0 && <p>No public suppliers are currently listed.</p>}
      {!loading && !error && suppliers.length > 0 && filtered.length === 0 && <p>No suppliers match these filters. Clear filters to see all suppliers.</p>}

      {!loading && !error && filtered.length > 0 && (
        <section aria-label="Public suppliers" style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(250px, 1fr))", gap: "1rem" }}>
          {filtered.map((supplier) => (
            <article key={supplier.id} style={{ border: "1px solid #d7dce2", borderRadius: 10, padding: "1rem" }}>
              <p>{supplier.category}</p>
              <h2>{supplier.name}</h2>
              <p>{supplier.description}</p>
              <p>{supplier.location}</p>
              <p><small>Public profile</small></p>
            </article>
          ))}
        </section>
      )}
    </main>
  );
}
