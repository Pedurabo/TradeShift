export type PublicSupplier = {
  id: string;
  name: string;
  category: string;
  description: string;
  location: string;
};

export type CatalogueFilters = { query: string; category: string };

export function readCatalogueFilters(params: URLSearchParams): CatalogueFilters {
  return {
    query: (params.get("q") ?? "").trim().slice(0, 100),
    category: (params.get("category") ?? "").trim().slice(0, 80),
  };
}

export function filterSuppliers(suppliers: PublicSupplier[], filters: CatalogueFilters): PublicSupplier[] {
  const query = filters.query.toLowerCase();
  return suppliers.filter((supplier) => {
    if (filters.category && supplier.category !== filters.category) return false;
    return !query || [supplier.name, supplier.category, supplier.description, supplier.location]
      .some((field) => field.toLowerCase().includes(query));
  });
}

export function catalogueSummary(suppliers: PublicSupplier[]) {
  const categories = Array.from(new Set(suppliers.map((supplier) => supplier.category))).sort();
  const locations = Array.from(new Set(suppliers.map((supplier) => supplier.location))).sort();
  return { supplierCount: suppliers.length, categories, locations };
}
