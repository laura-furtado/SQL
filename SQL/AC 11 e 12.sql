use loja_nova;
-- questão 1
select cliente.nome, pedido.data
from pedido
inner join cliente on pedido.cliente_id = cliente.cliente_id
where pedido.data = '2026-04-5';

-- questão 2
select cliente.nome as nome,
       produto.nome as produto,
       item_pedido.quantidade
from pedido
inner join cliente     on pedido.cliente_id   = cliente.cliente_id
inner join item_pedido on pedido.pedido_id    = item_pedido.pedido_id
inner join produto     on item_pedido.produto_id = produto.produto_id
where pedido.pedido_id = 1;

-- questão 3
select pedido.pedido_id,
       cliente.nome                    as nome_cliente,
       sum(item_pedido.quantidade)     as total_itens
from pedido
inner join cliente     on pedido.cliente_id = cliente.cliente_id
inner join item_pedido on pedido.pedido_id  = item_pedido.pedido_id
group by pedido.pedido_id, cliente.nome
order by total_itens desc;

-- questão 4
select produto.nome   as nome_produto,
       cliente.nome   as nome_cliente,
       item_pedido.quantidade
from item_pedido
inner join pedido  on item_pedido.pedido_id  = pedido.pedido_id
inner join cliente on pedido.cliente_id      = cliente.cliente_id
inner join produto on item_pedido.produto_id = produto.produto_id
order by cliente.nome;

-- aa
-- questão 5
select produto.nome                  as nome_produto,
       sum(item_pedido.quantidade)   as total_vendido
from item_pedido
inner join produto on item_pedido.produto_id = produto.produto_id
group by produto.nome
order by total_vendido desc;

-- questão 6
select cliente.nome              as nome_cliente,
       avg(pedido.valor_total)   as media_pedidos
from pedido
inner join cliente on pedido.cliente_id = cliente.cliente_id
group by cliente.nome
having avg(pedido.valor_total) > 200
order by media_pedidos desc;

-- questão 7
select cliente.nome                  as nome_cliente,
       sum(pedido.valor_total)        as total_gasto,
       sum(item_pedido.quantidade)    as total_itens
from pedido
inner join cliente     on pedido.cliente_id = cliente.cliente_id
inner join item_pedido on pedido.pedido_id  = item_pedido.pedido_id
group by cliente.nome
having sum(item_pedido.quantidade) > 5
   and sum(pedido.valor_total) > 500
order by total_gasto desc;

-- AC 12
-- questão 1 
select cliente.nome,
       count(pedido.pedido_id) as total_pedidos
from pedido
inner join cliente on pedido.cliente_id = cliente.cliente_id
group by cliente.nome
having count(pedido.pedido_id) > (
    select avg(contagem)
    from (
        select count(*) as contagem
        from pedido
        group by cliente_id
    ) as sub
);

-- questão 2
select produto.nome as nome_produto
from produto
where produto.produto_id not in (
    select produto_id
    from item_pedido
);

-- questão 3
select produto.nome    as nome_produto,
       produto.estoque,
       case
           when produto.estoque < 10            then 'ESTOQUE BAIXO'
           when produto.estoque between 10 and 30 then 'ESTOQUE MEDIO'
           else                                      'ESTOQUE ALTO'
       end as classificacao_estoque
from produto
order by produto.estoque;
