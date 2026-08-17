select nome, email
from cliente
order by nome, email;

select count(*) as total_produtos
from produto;

select sum(valor) as total_soma_produtos
from produto;

describe produto;

select sum(estoque *valor) as total_valor_produtos
from produto;

select avg(valor) as media_produto
from produto;

select max(valor) as maior_valor
from produto;

select nome, valor
from produto
where valor = (select max(valor) from produto);

select 
	avg(valor) as media_valor,
    max(valor) as maior_valor,
    min(valor) as min_valor
from produto;

select cliente_id, count(*) as total_pedidos
from pedido
group by cliente_id;

-- qual a média de valor gasta em cada pedido --
select cliente_id, avg(valor_total) as media_pedidos
from pedido
group by cliente_id;

-- Clientes com mais de 2 pedidos--
select cliente_id, count(*) as total_pedidos
from pedido
group by cliente_id
having count(*)>2;



