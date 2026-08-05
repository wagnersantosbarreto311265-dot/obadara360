import Link from 'next/link';

const links = [
  ['Dashboard','/dashboard'],['Projetos','/projetos'],['Biblioteca','/biblioteca'],['Financeiro','/financeiro'],['Documentos','/documentos'],['Agenda','/agenda'],['Usuários','/usuarios'],['Relatórios','/relatorios']
];

export function AppShell({ title, subtitle, children }: { title: string; subtitle?: string; children: React.ReactNode }) {
  return <div className="shell">
    <aside className="sidebar">
      <div className="brand">Obadará 360</div>
      <div className="tag">Gestão, Memória e Cultura em um só lugar.</div>
      <nav className="nav">{links.map(([label,href]) => <Link key={href} href={href}>{label}</Link>)}</nav>
    </aside>
    <main className="main">
      <div className="top"><div><h1 className="title">{title}</h1>{subtitle && <div className="subtitle">{subtitle}</div>}</div><span className="badge">Administrador Geral</span></div>
      {children}
    </main>
  </div>;
}
