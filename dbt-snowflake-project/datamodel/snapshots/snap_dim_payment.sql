{% snapshot snap_dim_payment %}

{{
    config(
      target_database='MYDB',
      target_schema='MYDB_SH',
      unique_key='payment_key',
      strategy='check',
      check_cols='all'
    )
}}

SELECT *
FROM {{ source('source', 'dim_payment') }}

{% endsnapshot %}