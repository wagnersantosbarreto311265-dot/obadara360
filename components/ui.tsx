export function Card({ title, value, detail }: { title: string; value: string; detail?: string }) {
  return <div className="card"><div className="muted">{title}</div><div className="metric">{value}</div>{detail && <div className="muted">{detail}</div>}</div>;
}
