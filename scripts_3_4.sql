-- 3. JOIN всіх таблиць
select
    -- customers
    t2.name            as customer_name,
    t2.contact         as customer_contact,
    t2.address         as customer_address,
    t2.city            as customer_city,
    t2.postal_code     as customer_postal_code,
    t2.country         as customer_country,
    -- orders
    t1.date            as order_date,
    -- order_details
    t5.quantity        as order_qnty,
    -- products
    t6.name            as product_name,
    t6.unit            as product_unit,
    t6.price           as product_price,
    -- categories
    t7.name            as category_name,
    t7.description     as category_descr,
    -- employees
    t3.last_name       as empl_last_name,
    t3.first_name      as empl_first_name,
    t3.birthdate       as empl_birthdate,
    -- shippers
    t4.name            as shipper_name,
    t4.phone           as shipper_phone,
    -- suppliers
    t8.name            as supplier_name,
    t8.contact         as supplier_contact,
    t8.address         as supplier_address,
    t8.city            as supplier_city,
    t8.postal_code     as supplier_postal_code,
    t8.country         as supplier_country,
    t8.phone           as supplier_phone
from order_details t5
inner join orders t1
    on t1.id = t5.order_id
inner join customers t2
    on t2.id = t1.customer_id
inner join employees t3
    on t3.employee_id = t1.employee_id
inner join shippers t4
    on t4.id = t1.shipper_id
inner join products t6
    on t6.id = t5.product_id
inner join categories t7
    on t7.id = t6.category_id
inner join suppliers t8
    on t8.id = t6.supplier_id
;


-- 4.1) Кількість рядків у повному JOIN (INNER)
select count(*) as cnt_rows
from order_details t5
inner join orders t1
    on t1.id = t5.order_id
inner join customers t2
    on t2.id = t1.customer_id
inner join employees t3
    on t3.employee_id = t1.employee_id
inner join shippers t4
    on t4.id = t1.shipper_id
inner join products t6
    on t6.id = t5.product_id
inner join categories t7
    on t7.id = t6.category_id
inner join suppliers t8
    on t8.id = t6.supplier_id
;

-- 4.2) Зміна INNER на LEFT / RIGHT — кількість рядків змінюється
-- LEFT JOIN зберігає всі рядки лівої таблиці, навіть якщо немає збігу праворуч (NULL).
-- RIGHT JOIN — навпаки, зберігає всі рядки правої таблиці.
-- Результат: кількість рядків може збільшитись через рядки без пари.
select count(*) as cnt_rows_with_left_right_joins
from order_details t5
left join orders t1
    on t1.id = t5.order_id
left join customers t2
    on t2.id = t1.customer_id
right join employees t3
    on t3.employee_id = t1.employee_id
left join shippers t4
    on t4.id = t1.shipper_id
left join products t6
    on t6.id = t5.product_id
left join categories t7
    on t7.id = t6.category_id
left join suppliers t8
    on t8.id = t6.supplier_id
;


-- 4.3) Фільтр: employee_id > 3 та <= 10
select
	t3.employee_id as employee_id,
    t2.name        as customer_name,
    t1.date        as order_date,
    t5.quantity    as order_qnty,
    t6.name        as product_name,
    t7.name        as category_name,
    t3.last_name   as empl_last_name,
    t3.first_name  as empl_first_name,
    t4.name        as shipper_name,
    t8.name        as supplier_name
from order_details t5
inner join orders t1
    on t1.id = t5.order_id
inner join customers t2
    on t2.id = t1.customer_id
inner join employees t3
    on t3.employee_id = t1.employee_id
inner join shippers t4
    on t4.id = t1.shipper_id
inner join products t6
    on t6.id = t5.product_id
inner join categories t7
    on t7.id = t6.category_id
inner join suppliers t8
    on t8.id = t6.supplier_id
where t3.employee_id > 3 and t3.employee_id <= 10
;

-- 4.4) Групування за категорією + HAVING + ORDER BY + LIMIT/OFFSET
select
    t7.name          as category_name,
    count(*)         as cnt_rows,
    avg(t5.quantity) as avg_quantity
from order_details t5
inner join orders t1
    on t1.id = t5.order_id
inner join customers t2
    on t2.id = t1.customer_id
inner join employees t3
    on t3.employee_id = t1.employee_id
inner join shippers t4
    on t4.id = t1.shipper_id
inner join products t6
    on t6.id = t5.product_id
inner join categories t7
    on t7.id = t6.category_id
inner join suppliers t8
    on t8.id = t6.supplier_id
group by t7.name
having avg(t5.quantity) > 21
order by cnt_rows desc
limit 4 offset 1
;