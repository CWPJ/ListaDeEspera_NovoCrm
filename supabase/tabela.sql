-- Lista de espera do Novo CRM imobiliário.
-- Rode uma vez no Supabase: SQL Editor → New query → colar → Run.

create table if not exists public.lista_espera (
  id            uuid primary key default gen_random_uuid(),
  criado_em     timestamptz not null default now(),

  -- Etapa 1: contato
  nome          text not null check (char_length(nome) between 2 and 120),
  whatsapp      text not null check (whatsapp ~ '^[0-9]{10,11}$'),
  email         text not null check (char_length(email) <= 200 and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  cidade        text not null check (char_length(cidade) <= 100),
  uf            text not null check (uf in ('AC','AL','AP','AM','BA','CE','DF','ES','GO','MA','MT','MS','MG','PA','PB','PR','PE','PI','RJ','RN','RS','RO','RR','SC','SP','SE','TO')),
  perfil        text not null check (perfil in ('Imobiliária','Corretor autônomo')),
  imobiliaria   text check (char_length(imobiliaria) <= 150),
  cargo         text check (char_length(cargo) <= 60),
  creci         text check (char_length(creci) <= 30),

  -- Etapa 2: operação
  corretores    text not null check (char_length(corretores) <= 30),
  imoveis       text not null check (char_length(imoveis) <= 30),
  crm           text not null check (char_length(crm) <= 30),
  crm_outro     text check (char_length(crm_outro) <= 100),
  valor         text check (char_length(valor) <= 30),

  -- Etapa 3: dores
  dores         text not null check (char_length(dores) between 1 and 3000),
  crm_ideal     text check (char_length(crm_ideal) <= 3000),
  lgpd_aceito   boolean not null check (lgpd_aceito),

  -- De onde a pessoa veio (links com ?utm_source=...)
  utm_source    text check (char_length(utm_source) <= 100),
  utm_medium    text check (char_length(utm_medium) <= 100),
  utm_campaign  text check (char_length(utm_campaign) <= 100)
);

-- Um cadastro por e-mail. Se repetir, o site mostra "Você já estava na lista".
create unique index if not exists lista_espera_email_unico on public.lista_espera (lower(email));

-- Segurança: o site só consegue INSERIR. Ninguém de fora consegue ler, mudar ou apagar.
alter table public.lista_espera enable row level security;

drop policy if exists "site pode inscrever" on public.lista_espera;
create policy "site pode inscrever" on public.lista_espera
  for insert to anon with check (true);

revoke all on public.lista_espera from anon, authenticated;
grant insert on public.lista_espera to anon;
