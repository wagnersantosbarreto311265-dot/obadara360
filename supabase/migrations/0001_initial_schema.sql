create extension if not exists pgcrypto;

create table if not exists public.instituicoes (
  id uuid primary key default gen_random_uuid(),
  razao_social text not null,
  nome_fantasia text not null,
  cnpj text unique not null,
  email text,
  telefone text,
  endereco text,
  cidade text,
  estado text,
  cep text,
  created_at timestamptz not null default now()
);

create table if not exists public.projetos (
  id uuid primary key default gen_random_uuid(),
  instituicao_id uuid references public.instituicoes(id) on delete cascade,
  nome text not null,
  valor numeric(14,2) not null default 0,
  duracao_meses integer not null default 24,
  status text not null default 'planejamento',
  created_at timestamptz not null default now()
);

alter table public.instituicoes enable row level security;
alter table public.projetos enable row level security;

insert into public.instituicoes (razao_social,nome_fantasia,cnpj,email,telefone,endereco,cidade,estado,cep)
select 'Pontão Centro Cultural Obadará Africanidade','Obadará','47.597.046/0001-01','culturaobadara@hotmail.com','(18) 99763-1594','Travessa Hiroshima, 17 - Bairro São Joaquim','Araçatuba','SP','16050-360'
where not exists (select 1 from public.instituicoes where cnpj='47.597.046/0001-01');
