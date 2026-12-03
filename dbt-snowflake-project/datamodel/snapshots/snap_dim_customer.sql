{% snapshot snap_dim_customer %}

{{
    config(
      target_database='MYDB',
      target_schema='MYDB_SH',
      unique_key='customer_key',
      strategy='check',
      check_cols='all'
    )
}}

SELECT *
FROM {{ source('source', 'dim_customer') }}

{% endsnapshot %}