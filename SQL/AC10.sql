use loja_nova;
-- questão1--
select count(*) as quantidade_Produtos
from produto;
-- questão 2--
select cliente_id, sum(valor_total) as valor_por_cliente
from pedido
group by cliente_id;
-- questão 3 --
-- Mostre a quantidade de pedidos por cliente ordenado do maior para o menor.
select cliente_id, count(*) as total_pedidos 
from pedido 
group by cliente_id 
order by total_pedidos desc;
-- questão 4 --
select cliente_id, sum(valor_total) as valor_gasto 
from pedido 
group by cliente_id 
having sum(valor_total) > 500;
-- Questão 5 --
select cliente_id, avg(valor_total) as vlr_medio 
from pedido 
group by cliente_id 
order by vlr_medio desc;
-- Questão 6 --
select pedido_id, data from pedido 
where data between '2026-04-09' and '2026-05-04';
-- Questão 7 --
select cliente_id, nome from cliente 
where nome like '%a';
-- Questão 8 --
select cliente_id, avg(valor_total) as vlr_medio 
from pedido 
group by cliente_id 
having vlr_medio > 200;
-- Questão 9 --
select cliente_id, round(sum(valor_total), 1) as total_gasto, count(*)
from pedido
group by cliente_id
having count(*) > 1
and sum (valor_total) > 500
order by total_gasto desc;
