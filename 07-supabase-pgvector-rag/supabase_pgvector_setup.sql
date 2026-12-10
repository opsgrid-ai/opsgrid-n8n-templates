-- OpsGrid AI — Production Supabase PGVector Setup (1536-dim OpenAI embeddings + Multi-Tenant HNSW)
create extension if not exists vector;

create table if not exists public.opsgrid_docs (
  id bigserial primary key,
  tenant_id text not null default 'opsgrid_default',
  content text not null,
  metadata jsonb not null default '{}'::jsonb,
  embedding vector(1536) not null,
  created_at timestamptz not null default now()
);

create index if not exists opsgrid_docs_tenant_idx
  on public.opsgrid_docs (tenant_id);

create index if not exists opsgrid_docs_embedding_hnsw_idx
  on public.opsgrid_docs using hnsw (embedding vector_cosine_ops);

create or replace function public.match_opsgrid_docs (
  query_embedding vector(1536),
  filter_tenant text default 'opsgrid_default',
  match_threshold float default 0.78,
  match_count int default 4
)
returns table (
  id bigint,
  content text,
  metadata jsonb,
  similarity float
)
language sql stable
as $$
  select
    d.id,
    d.content,
    d.metadata,
    1 - (d.embedding <=> query_embedding) as similarity
  from public.opsgrid_docs as d
  where d.tenant_id = filter_tenant
    and 1 - (d.embedding <=> query_embedding) >= match_threshold
  order by d.embedding <=> query_embedding asc
  limit match_count;
$$;
