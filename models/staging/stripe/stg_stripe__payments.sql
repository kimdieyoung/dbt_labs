select
    id as payment_id,
    orderid as order_id,
    PAYMENTMETHOD as payment_method,
    STATUS,
    amount,
    CREATED
from {{ source('stripe', 'payments') }}