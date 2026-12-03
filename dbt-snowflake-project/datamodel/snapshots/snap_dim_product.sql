{% snapshot snap_dim_product %}

{{
    config(
      target_database='MYDB',
      target_schema='MYDB_SH',
      unique_key='product_key',
      strategy='check',
      check_cols='all'
    )
}}

SELECT *
FROM {{ source('source', 'dim_product') }}

{% endsnapshot %}