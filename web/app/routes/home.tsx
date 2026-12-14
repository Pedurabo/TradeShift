import { Link } from "react-router";

export function meta() {
  return [
    { title: "Tradeshift Uganda — Architecture Proof" },
    { name: "description", content: "Synthetic-data cross-platform architecture proof." },
  ];
}

export default function Home() {
  return (
    <main>
      <h1>Tradeshift Uganda</h1>
      <p>Unified business and global-trade platform architecture proof.</p>
      <p>This public route is server-rendered and contains no private customer data.</p>
      <Link to="/workspace">Open the protected workspace proof</Link>
    </main>
  );
}
