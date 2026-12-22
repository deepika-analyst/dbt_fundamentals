with 

source as (

    select * from {{ source('stripe', 'payments') }}

),

renamed as (

    select
        id as customer_id,
        order_id,
        payment_method,
        status,
        amount,
        created,
        _batched_at

    from source

)

select * from renamed