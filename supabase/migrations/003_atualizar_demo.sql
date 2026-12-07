-- =============================================================================
-- Migração 003: "Atualizar dados de demonstração".
-- Com o tempo os produtos de exemplo vencem e as vendas ficam antigas. Esta
-- função volta as validades dos 25 produtos de exemplo para as mesmas datas
-- de quando foram carregados (contadas a partir de hoje) e cria vendas de
-- exemplo para os dias sem venda (no máximo os últimos 7), como no
-- popular_demo. Não mexe nas quantidades.
-- Rode no Supabase: SQL Editor > New query > colar este arquivo > Run.
-- Pode ser rodada mais de uma vez sem problema.
-- =============================================================================

create or replace function public.atualizar_demo()
returns integer language plpgsql security definer set search_path = public as $$
declare
  v_empresa uuid := minha_empresa();
  v_hoje date := (now() at time zone 'America/Sao_Paulo')::date;
  v_atualizados integer;
  v_ultimo date;
  v_dia date;
  r record;
begin
  if meu_cargo() is distinct from 'gerente' then
    raise exception 'Apenas o gerente pode atualizar os dados de demonstração.' using errcode = '42501';
  end if;

  update produtos p
     set validade = v_hoje + demo.dias
    from (values
      ('Leite integral 1L', 4), ('Iogurte natural 170g', 2), ('Queijo mussarela 500g', 12),
      ('Manteiga 200g', 28), ('Pão de forma 500g', 6), ('Bolo de chocolate', 1),
      ('Arroz tipo 1 5kg', 240), ('Feijão carioca 1kg', 180), ('Açúcar refinado 1kg', 365),
      ('Café torrado 500g', 150), ('Óleo de soja 900ml', 300), ('Macarrão espaguete 500g', 400),
      ('Molho de tomate 340g', 20), ('Refrigerante cola 2L', 90), ('Água mineral 500ml', 365),
      ('Suco de laranja 1L', 9), ('Cerveja lata 350ml', 120), ('Creme dental 90g', 500),
      ('Banana prata (kg)', 3), ('Tomate (kg)', 5), ('Ovos brancos 12un', 14),
      ('Presunto fatiado 200g', 7)
    ) as demo(nome, dias)
   where p.empresa_id = v_empresa
     and p.nome = demo.nome
     and p.validade is not null;
  get diagnostics v_atualizados = row_count;

  if v_atualizados = 0 then
    raise exception 'Nenhum produto de demonstração encontrado. Use "Carregar dados de demonstração" primeiro.';
  end if;

  -- Vendas de exemplo nos dias que ficaram sem venda, até ontem.
  select coalesce(max((created_at at time zone 'America/Sao_Paulo')::date), v_hoje - 8)
    into v_ultimo
    from vendas
   where empresa_id = v_empresa;
  v_dia := greatest(v_ultimo + 1, v_hoje - 7);
  while v_dia < v_hoje loop
    for r in select id, nome, preco from produtos
              where empresa_id = v_empresa and ativo and quantidade > 20
              order by random() limit 4 loop
      insert into vendas (empresa_id, operador_id, produto_id, produto_nome, quantidade, preco_unitario, total, created_at)
      values (v_empresa, auth.uid(), r.id, r.nome, 2, r.preco, r.preco * 2,
              (v_dia + time '09:00' + make_interval(hours => (random() * 8)::int)) at time zone 'America/Sao_Paulo');
    end loop;
    v_dia := v_dia + 1;
  end loop;

  return v_atualizados;
end $$;

grant execute on function public.atualizar_demo() to authenticated;
