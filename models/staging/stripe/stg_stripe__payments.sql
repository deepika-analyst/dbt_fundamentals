with 

source as (

    select * from {{ source('stripe', 'payments') }}

),

renamed as (

    select
        id as payment_id,
        order_id,
        payment_method,
        status,
        amount / 100 as amount,
        created as created_at,
        _batched_at

    from source

)

select * from renamed