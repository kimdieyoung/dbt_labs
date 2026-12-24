with
payments as (
    select
        *
    from {{ ref('stg_stripe__payments') }}

),

orders as (

    select
        *
    from {{ ref('stg_jaffle_shop__orders') }}

),

order_payment as (
    select
        order_id,
        sum(payments.amount) as amount
    from
        payments
    where
        payments.status = 'success'
    group by 1

)
select
    o.order_id,
    o.customer_id,
    coalesce(p.amount, 0) as amount
from
    orders o
join order_payment p using (order_id)