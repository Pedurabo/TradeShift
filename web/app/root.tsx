import type { ReactNode } from "react";
import { Links, Meta, NavLink, Outlet, Scripts, ScrollRestoration } from "react-router";
import stylesheet from "./desktop.css?url";

export function links() { return [{ rel: "stylesheet", href: stylesheet }]; }

export function Layout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <head>
        <meta charSet="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <Meta />
        <Links />
      </head>
      <body>
        {children}
        <ScrollRestoration />
        <Scripts />
      </body>
    </html>
  );
}

export default function App() {
  return (
    <div className="desktop-shell">
      <a href="#main-content" className="skip-link">Skip to main content</a>
      <aside className="sidebar" aria-label="Desktop workspace">
        <NavLink to="/" end className="brand">
          <span className="brand-symbol" aria-hidden="true">TS</span>
          <span>TradeShift<small>Uganda</small></span>
        </NavLink>
        <nav aria-label="Main navigation" className="navigation">
          <span className="section-label">Workspace</span>
          <NavLink to="/" end>Overview</NavLink>
          <NavLink to="/business-hub" reloadDocument>Business Hub</NavLink>
          <NavLink to="/suppliers">Supplier discovery</NavLink>
          <NavLink reloadDocument to="/supplier-onboarding">Supplier onboarding</NavLink>
          <NavLink reloadDocument to="/product-catalogue">Product catalogue</NavLink>
          <NavLink reloadDocument to="/rfq-workspace">RFQs &amp; quotations</NavLink>
          <NavLink to="/workspace">Protected workspace</NavLink>
        </nav>
        <div className="sidebar-info">
          <span className="status-dot" aria-hidden="true" />
          <div><strong>Development preview</strong><small>Synthetic records only</small></div>
        </div>
      </aside>
      <div className="app-frame">
        <header className="app-bar">
          <span>TradeShift desktop</span>
          <span className="preview-label">Demonstration environment</span>
        </header>
        <main id="main-content" className="main-content" tabIndex={-1}>
          <Outlet />
        </main>
        <footer className="app-footer">TradeShift Uganda · No live suppliers or customer accounts</footer>
      </div>
    </div>
  );
}
