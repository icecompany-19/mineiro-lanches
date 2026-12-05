-- 04/12/2026: Refrigerante lata de R$ 10,99 para R$ 9,00, a pedido do usuário. Só o site: a 99 não muda.
-- Trava: só aplica se o preço ainda for o de antes (senão nada muda). Rodar uma vez.
do $$
declare n int;
begin
  update public.produtos set preco = 9.00
  where id = 'refri-lata' and preco = 10.99;
  get diagnostics n = row_count;
  if n <> 1 then
    raise exception 'esperava o Refrigerante lata a 10,99, achei % linha(s); nada foi alterado', n;
  end if;
end $$;

select id, nome, preco, ativo from public.produtos where id = 'refri-lata';
