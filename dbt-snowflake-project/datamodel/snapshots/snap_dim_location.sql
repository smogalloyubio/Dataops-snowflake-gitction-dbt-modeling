{% snapshot snap_dim_location %}

{{
    config(
      target_database='MYDB',
      target_schema='MYDB_SH',
      unique_key='location_key',
      strategy='check',
      check_cols='all'
    )
}}

SELECT *
FROM {{ source('source', 'dim_location') }}

{% endsnapshot %}