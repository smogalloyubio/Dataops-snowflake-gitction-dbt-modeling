# Dataops-snowflake-gitction-dbt-modeling
# Snowflake Data Engineering & Analytics Engineering CI/CD with dbt and GitHub Actions

## Project Overview

This project demonstrates an end-to-end Data Engineering and Analytics Engineering workflow using **Snowflake, dbt (Data Build Tool), SQL, Python and GitHub Actions**.

The objective is to build a structured data transformation pipeline that takes raw business data, loads it into Snowflake, transforms it through the Bronze, Silver and Gold data layers, validates data quality, and automates the deployment of dbt models into a production Snowflake environment.

GitHub Actions provides CI/CD automation, ensuring that dbt models are parsed, compiled, tested and validated in the development environment before production deployment.

The project follows the Medallion Architecture to organise data transformations into three logical layers:

- **Bronze:** Raw and lightly prepared source data.
- **Silver:** Cleaned, joined and transformed business data.
- **Gold:** Aggregated and analytics-ready datasets for reporting and business intelligence.

## Architecture

### End-to-End Data Flow

```text
        Business Data (CSV)
                |
                v
       Python / Data Loading
                |
                v
        Snowflake Warehouse
                |
                v
          Bronze Layer
       Raw/Staging Models
                |
                v
          Silver Layer
    Cleaning, Joins & Business
           Transformations
                |
                v
           Gold Layer
     Business Aggregations
                |
                v
       Analytics-Ready Data
                |
                v
        Snowflake Production
                ^
                |
        GitHub Actions CI/CD
                ^
                |
          Git Repository
                |
                v
           dbt Project
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud data warehouse and data processing |
| dbt Core | SQL-based data transformation and modelling |
| dbt-snowflake | Snowflake adapter for dbt |
| SQL | Data transformation and business logic |
| Python | Data loading and project environment |
| Git | Version control |
| GitHub | Source code management |
| GitHub Actions | CI/CD automation |
| uv | Python dependency and environment management |

## Project Architecture: Medallion Data Modelling

### 1. Bronze Layer – Data Ingestion and Staging

The Bronze layer contains the initial dbt models representing the source business datasets loaded into Snowflake.

The project works with customer, product, location, payment, order-status and order datasets.

Bronze models include:

- `bronze_dim_customer`
- `bronze_dim_product`
- `bronze_dim_location`
- `bronze_dim_payment`
- `bronze_dim_order_status`
- `bronze_dim_fact_order`

These models establish the initial structured datasets used by subsequent transformation layers.

**Key activities:**
- Organising source datasets.
- Creating staging models in Snowflake.
- Defining primary-key and not-null tests.
- Validating relationships between dimensions and fact data.
- Checking accepted values for important business attributes.

### 2. Silver Layer – Data Transformation

The Silver layer combines and transforms the Bronze datasets into structured business-level models.

Models include:

- `silver_fact_table`
- `silver_payment_location`

The transformations use SQL, dbt references (`ref()`) and custom macros.

For example, the Silver fact model joins order information with customer and product dimensions to produce a more meaningful dataset.

Business calculations include revenue calculations based on order quantities and unit prices.

**Key activities:**
- Joining fact and dimension datasets.
- Applying business transformation logic.
- Calculating revenue metrics.
- Improving data consistency.
- Preparing datasets for analytical queries.

### 3. Gold Layer – Analytics and Reporting

The Gold layer contains business-ready models designed for analytical queries and reporting.

Current Gold models include:

- `gold_sale_by_country`
- `gold_sales_by_state`
- `gold_top_customer`
- `gold_top_product`

These models aggregate Silver-layer data to produce useful business metrics.

Examples include:

- Total sales by country.
- Sales performance by state.
- Top-performing customers.
- Best-selling products.
- Total orders and units sold.

The Gold layer provides structured datasets that can be consumed by reporting tools and business intelligence platforms.

## dbt Data Quality and Testing

Data quality is an important part of the transformation pipeline.

The project uses dbt schema tests and custom generic tests to validate the integrity of transformed datasets.

Examples of implemented tests include:

- `not_null`
- `unique`
- `relationships`
- `accepted_values`

Custom generic tests include:

- `not_negative`
- `not_positive`
- `value_in_range`

These tests help identify invalid values, missing records and inconsistencies between related datasets.

## dbt Snapshots

The project also implements dbt snapshots to track changes in selected source records over time.

Snapshot models include:

- `snap_dim_customer`
- `snap_dim_fact_order`
- `snap_dim_location`
- `snap_dim_payment`
- `snap_dim_product`

This provides a foundation for historical data tracking and change management.

## Custom dbt Macros

Reusable SQL logic is implemented through dbt macros.

Examples include:

- `multiply_numbers.sql` – Reusable multiplication logic for financial calculations.
- `generate_schema_name.sql` – Custom schema naming logic.

Macros help reduce duplicated SQL and make transformations easier to maintain.

## GitHub Actions – CI/CD Pipeline

The project uses GitHub Actions to automate dbt validation and production deployment.

The workflow is defined in:

`.github/workflows/dbt_pipeline.yml`

The pipeline is triggered by pushes to the `main` branch when changes affect the dbt project or its workflow configuration.

### Continuous Integration (CI) – Development

The CI stage performs the following operations:

1. Checks out the GitHub repository.
2. Sets up Python 3.12.
3. Installs the dbt Snowflake adapter.
4. Generates the dbt `profiles.yml` dynamically using GitHub Secrets.
5. Installs dbt dependencies.
6. Validates the Snowflake connection using `dbt debug`.
7. Parses the dbt project.
8. Compiles SQL models.
9. Executes `dbt build` against the development environment.

The development stage ensures that model dependencies, SQL transformations and data tests are validated before production deployment.

### Continuous Deployment (CD) – Production

After the CI job succeeds, the production deployment job runs.

The production stage performs the following operations:

1. Connects to the production Snowflake environment.
2. Validates the dbt connection.
3. Parses the production dbt project.
4. Checks source freshness.
5. Builds production snapshots, models and tests.
6. Generates dbt documentation and the model catalog.
7. Uploads dbt execution artifacts to GitHub Actions.

This process automates the promotion of validated dbt transformations into the production Snowflake environment.

### Pipeline Flow

```text
       Developer Changes
               |
               v
        Git Push to Main
               |
               v
        GitHub Actions
               |
               v
       Install dbt Adapter
               |
               v
       Generate dbt Profile
               |
               v
       Validate Connection
               |
               v
         dbt Parse
               |
               v
        dbt Compile
               |
               v
        dbt Build (DEV)
               |
               v
        CI Successful?
           /       \
         No         Yes
         |           |
         v           v
       Stop     Production Job
                     |
                     v
              Source Freshness
                     |
                     v
               dbt Build (PROD)
                     |
                     v
              Generate dbt Docs
                     |
                     v
              Upload Artifacts
```

## Development and Production Environments

The project defines separate dbt targets for development and production.

| Environment | Snowflake Database | Purpose |
|---|---|---|
| Development | `MYDB` | Development and validation |
| Production | `MYDB_PROD` | Production data transformations |

The dbt profile defines the Snowflake account, database, schema, role, warehouse and authentication details for each environment.

Credentials are supplied through GitHub Actions Secrets rather than being hardcoded into the CI/CD workflow.

## Repository Structure

```text
Dataops-snowflake-gitction-dbt-modeling/
│
├── .github/
│   └── workflows/
│       └── dbt_pipeline.yml
│
├── datas/
│   ├── dim_customer.csv
│   ├── dim_location.csv
│   ├── dim_order_status.csv
│   ├── dim_payment.csv
│   ├── dim_product.csv
│   └── fact_table.csv
│
├── dbt-snowflake-project/
│   ├── datamodel/
│   │   ├── analyses/
│   │   ├── macros/
│   │   ├── models/
│   │   │   ├── source/
│   │   │   ├── bronze/
│   │   │   ├── silver/
│   │   │   └── gold/
│   │   │
│   │   ├── snapshots/
│   │   ├── tests/
│   │   │   └── generic/
│   │   ├── seeds/
│   │   ├── dbt_project.yml
│   │   └── profileupdate.yml
│   │
│   ├── pyproject.toml
│   └── uv.lock
│
├── load_data.ipynb
├── logs/
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

Before running the project, ensure you have:

- A Snowflake account.
- Python installed.
- Git installed.
- dbt Core and the dbt Snowflake adapter.
- A Snowflake warehouse, database, schema and appropriate permissions.
- A GitHub account.

### 1. Clone the Repository

```bash
git clone https://github.com/smogalloyubio/Dataops-snowflake-gitction-dbt-modeling.git

cd Dataops-snowflake-gitction-dbt-modeling
```

### 2. Set Up the dbt Environment

Navigate into the dbt project:

```bash
cd dbt-snowflake-project/datamodel
```

Install the Snowflake adapter:

```bash
python -m pip install dbt-snowflake==1.12.6
```

Verify the installation:

```bash
dbt --version
```

### 3. Configure Snowflake Connection

Create a `profiles.yml` file in your dbt profiles directory.

Configure the Snowflake account, username, password, database, schema, role and warehouse.

Example structure:

```yaml
datamodel:
  outputs:
    dev:
      type: snowflake
      account: YOUR_SNOWFLAKE_ACCOUNT
      user: YOUR_USERNAME
      password: YOUR_PASSWORD
      role: YOUR_ROLE
      database: MYDB
      warehouse: COMPUTE_WH
      schema: MYDB_SH
      threads: 1

    prod:
      type: snowflake
      account: YOUR_SNOWFLAKE_ACCOUNT
      user: YOUR_USERNAME
      password: YOUR_PASSWORD
      role: YOUR_ROLE
      database: MYDB_PROD
      warehouse: COMPUTE_WH
      schema: MYDB_PROD
      threads: 1

  target: dev
```

**Important:** Do not commit real Snowflake credentials to GitHub. Keep your local `profiles.yml` outside version control.

### 4. Validate the Snowflake Connection

```bash
dbt debug --target dev
```

This checks whether dbt can connect successfully to Snowflake.

### 5. Install dbt Dependencies

```bash
dbt deps
```

### 6. Run dbt Models

Execute the development models:

```bash
dbt run --target dev
```

### 7. Execute Data Quality Tests

```bash
dbt test --target dev
```

### 8. Build Models and Run Tests Together

```bash
dbt build --target dev
```

### 9. Generate dbt Documentation

```bash
dbt docs generate
```

To view the documentation locally:

```bash
dbt docs serve
```

## GitHub Actions Configuration

To enable the automated pipeline, configure the following repository secrets in:

**GitHub Repository → Settings → Secrets and variables → Actions**

| Secret | Description |
|---|---|
| `SNOWFLAKE_ACCOUNT` | Development Snowflake account identifier |
| `SNOWFLAKE_PASSWORD` | Development Snowflake password |
| `SNOWFLAKE_PROD_ACCOUNT` | Production Snowflake account identifier |
| `SNOWFLAKE_PROD_PASSWORD` | Production Snowflake password |

The workflow also uses a GitHub Actions environment named `production`.

After configuring the required credentials, pushing changes to the `main` branch triggers the CI/CD workflow when the configured path filters match.

## Key Engineering Concepts Demonstrated

This project demonstrates practical experience with:

- Cloud data warehousing using Snowflake.
- SQL-based data transformation with dbt.
- Medallion Architecture (Bronze, Silver and Gold).
- Dimensional data modelling.
- Fact and dimension table transformations.
- Data quality testing and validation.
- dbt snapshots and historical data tracking.
- Reusable SQL macros.
- Git-based version control.
- Automated CI/CD using GitHub Actions.
- Development and production environment separation.
- Automated production model deployment.
- dbt documentation and execution artifacts.

## Future Improvements

Potential improvements to extend the project include:

- Add automated ingestion using Snowpipe or another ingestion service.
- Introduce incremental dbt models for larger datasets.
- Implement stronger data observability and monitoring.
- Integrate dbt documentation with a hosted documentation platform.
- Use dedicated least-privilege Snowflake roles for CI/CD.
- Add pull-request validation before merging changes into the production branch.

## Author

**Rukevwe Ubioworo**

Data Engineering | Analytics Engineering | Cloud & DevOps

- GitHub: [@smogalloyubio](https://github.com/smogalloyubio)
- Project Repository: [Snowflake, dbt & GitHub Actions](https://github.com/smogalloyubio/Dataops-snowflake-gitction-dbt-modeling)

---

*This project is a practical demonstration of building, testing and deploying SQL-based data transformation pipelines using Snowflake, dbt and GitHub Actions.*

