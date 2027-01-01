## 1. Check Python and pip

```powershell
python --version
python -m pip --version
```

If Python is not installed, install a supported Python version first and reopen PowerShell.

## 2. Create a project folder and virtual environment

Run these commands from the directory where you keep your projects:

```powershell
mkdir BANKING_DE_PROJECT
cd BANKING_DE_PROJECT
python -m venv dbt-venv
```

Activate the virtual environment:

```powershell
.\dbt-venv\Scripts\Activate.ps1
```

If PowerShell blocks activation, run this for the current terminal session, then activate again:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\dbt-venv\Scripts\Activate.ps1
```

To deactivate later:

```powershell
deactivate
```

## 3. Install dbt Core and the Snowflake adapter

```powershell
python -m pip install --upgrade pip
python -m pip install dbt-core dbt-snowflake
```

Check installed versions:

```powershell
dbt --version
python -m pip show dbt-core
python -m pip show dbt-snowflake
```

Optional: save installed package versions:

```powershell
python -m pip freeze > requirements.txt
```

Install from that file later:

```powershell
python -m pip install -r requirements.txt
```

## 4. Initialize the dbt project

Because the project folder was created above, run the initialization command from its parent folder instead if you prefer dbt to create the project directory itself.

**Option A — project folder already exists and is empty:**

```powershell
dbt init
```

Follow the prompts and provide the project name and Snowflake connection details when requested.

**Option B — let dbt create the folder:**

```powershell
cd ..
dbt init BANKING_DE_PROJECT
cd BANKING_DE_PROJECT
```

Do not initialize a second nested project inside the first one.

## 5. Configure `profiles.yml`

The profile file is normally located at:

```text
%USERPROFILE%\.dbt\profiles.yml
```

Open it:

```powershell
notepad $HOME\.dbt\profiles.yml
```

Example profile:

```yaml
BANKING_DE_PROJECT:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: YOUR_ACCOUNT_IDENTIFIER
      user: YOUR_USERNAME
      password: "{{ env_var('DBT_SNOWFLAKE_PASSWORD') }}"
      role: ACCOUNTADMIN
      database: BANKING_DE_PROJECT
      warehouse: COMPUTE_WH
      schema: DBT_SCHEMA
      threads: 4
      client_session_keep_alive: false
```

Set the password as an environment variable in the current PowerShell session:

```powershell
$env:DBT_SNOWFLAKE_PASSWORD = "YOUR_PASSWORD"
```

Replace the account identifier, username, role, database, warehouse, and schema with your actual values. Avoid committing credentials to Git.

To make the environment variable persistent for your Windows user, use Windows environment-variable settings or:

```powershell
[Environment]::SetEnvironmentVariable("DBT_SNOWFLAKE_PASSWORD", "YOUR_PASSWORD", "User")
```

Open a new terminal after setting a persistent variable. Do not share the password or commit it to source control.

## 6. Configure `dbt_project.yml`

The `profile` value must match the top-level key in `profiles.yml`.

Example:

```yaml
name: 'banking_de_project'
version: '1.0.0'
config-version: 2

profile: 'BANKING_DE_PROJECT'

model-paths: ["models"]
analysis-paths: ["analyses"]
test-paths: ["tests"]
seed-paths: ["seeds"]
macro-paths: ["macros"]
snapshot-paths: ["snapshots"]

target-path: "target"
clean-targets:
  - "target"
  - "dbt_packages"

models:
  banking_de_project:
    staging:
      +materialized: view
    intermediate:
      +materialized: view
    marts:
      +materialized: table
```

These folder names and materializations are conventions and project choices, not mandatory dbt requirements.

## 7. Check the connection and project

```powershell
dbt debug
```

Useful validation commands:

```powershell
dbt parse
dbt compile
```

- `dbt debug`: checks project/profile configuration and connection.
- `dbt parse`: parses project resources and Jinja without running models.
- `dbt compile`: compiles model SQL into executable SQL without running it.

## 8. Create a common folder structure

Run from the project root:

```powershell
New-Item -ItemType Directory -Force models\staging
New-Item -ItemType Directory -Force models\intermediate
New-Item -ItemType Directory -Force models\marts\dimensions
New-Item -ItemType Directory -Force models\marts\facts
New-Item -ItemType Directory -Force seeds
New-Item -ItemType Directory -Force snapshots
New-Item -ItemType Directory -Force tests
New-Item -ItemType Directory -Force macros
```

Display the structure:

```powershell
tree /F
```

Example:

```text
BANKING_DE_PROJECT/
|-- models/
|   |-- staging/
|   |-- intermediate/
|   |-- marts/
|       |-- dimensions/
|       |-- facts/
|-- seeds/
|-- snapshots/
|-- tests/
|-- macros/
|-- dbt_project.yml
|-- packages.yml
```

## 9. Install project packages

If the project contains a `packages.yml` file:

```powershell
dbt deps
```

This installs declared dbt packages into `dbt_packages`.

## 10. Model commands

Run all models:

```powershell
dbt run
```

Run one model:

```powershell
dbt run --select stg_customers
```

Run multiple models:

```powershell
dbt run --select stg_customers stg_orders
```

Run models in a folder:

```powershell
dbt run --select staging
```

Run a model and its upstream dependencies:

```powershell
dbt run --select +dim_customers
```

Run a model and its downstream dependents:

```powershell
dbt run --select dim_customers+
```

Run a model, its upstream dependencies, and downstream dependents:

```powershell
dbt run --select +dim_customers+
```

Run models by tag:

```powershell
dbt run --select tag:daily
```

Run models by resource path:

```powershell
dbt run --select path:models/staging
```

Full-refresh an incremental model:

```powershell
dbt run --select dim_customers --full-refresh
```

## 11. Test commands

Run all tests:

```powershell
dbt test
```

Test one model and its attached tests:

```powershell
dbt test --select stg_customers
```

Run generic tests:

```powershell
dbt test --select test_type:generic
```

Run singular tests:

```powershell
dbt test --select test_type:singular
```

Test a source:

```powershell
dbt test --select source:banking
```

Run tests by tag:

```powershell
dbt test --select tag:critical
```

## 12. Seed commands

Load all CSV seeds:

```powershell
dbt seed
```

Load one seed:

```powershell
dbt seed --select region_mapping
```

Reload seeds, replacing existing seed table data:

```powershell
dbt seed --full-refresh
```

Seed column types can be configured in `dbt_project.yml` or the seed configuration, depending on the dbt project/version. Use seeds mainly for small, version-controlled reference datasets.

## 13. Snapshot commands

Run all snapshots:

```powershell
dbt snapshot
```

Run one snapshot:

```powershell
dbt snapshot --select snap_customers
```

List snapshot resources:

```powershell
dbt ls --resource-type snapshot
```

A snapshot SQL file belongs in the configured `snapshots` directory. Run it with `dbt snapshot`, not as a SQL operation or ordinary model.

## 14. Build commands

Build selected resources and applicable tests in dependency order:

```powershell
dbt build
```

Build one model and its upstream dependencies:

```powershell
dbt build --select +dim_customers
```

Build the marts folder and required upstream dependencies:

```powershell
dbt build --select +marts
```

Build resources with a tag:

```powershell
dbt build --select tag:daily
```

`dbt build` can execute models, tests, snapshots, and seeds according to selection and dependency order. It is not simply another name for `dbt run`.

## 15. Source freshness commands

Run freshness checks configured in source YAML:

```powershell
dbt source freshness
```

Run freshness for one source:

```powershell
dbt source freshness --select source:banking
```

Freshness checks require freshness configuration in the source definition.

## 16. Documentation commands

Generate documentation artifacts:

```powershell
dbt docs generate
```

Start the local documentation website:

```powershell
dbt docs serve
```

Stop the local server with `Ctrl+C`.

## 17. List and inspect resources

List resources:

```powershell
dbt ls
```

List models:

```powershell
dbt ls --resource-type model
```

List seeds:

```powershell
dbt ls --resource-type seed
```

List snapshots:

```powershell
dbt ls --resource-type snapshot
```

List tests:

```powershell
dbt ls --resource-type test
```

List staging resources:

```powershell
dbt ls --select staging
```

Preview a model (available in supported dbt versions):

```powershell
dbt show --select dim_customers
```

## 18. Other useful commands

Run a macro:

```powershell
dbt run-operation macro_name
```

Run a macro with arguments:

```powershell
dbt run-operation macro_name --args '{key: value}'
```

Clean generated directories listed in `clean-targets`:

```powershell
dbt clean
```

Retry failed nodes from the previous invocation (supported dbt versions):

```powershell
dbt retry
```

Display dbt command help:

```powershell
dbt --help
dbt run --help
dbt build --help
dbt snapshot --help
```

## 19. Common selector patterns

| Selector | Meaning |
|---|---|
| `model_name` | Select one resource by name |
| `+model_name` | Model and upstream dependencies |
| `model_name+` | Model and downstream dependents |
| `+model_name+` | Model and upstream/downstream dependencies |
| `tag:daily` | Resources with the `daily` tag |
| `path:models/staging` | Resources under that project path |
| `source:banking` | Resources associated with the source |
| `config.materialized:incremental` | Incremental models |
| `resource_type:model` | Models |

Examples:

```powershell
dbt run --select config.materialized:incremental
dbt ls --select tag:daily
dbt build --select +fct_transactions+
```

## 20. Suggested day-to-day workflow

For a typical development cycle:

```powershell
# 1. Activate environment
.\dbt-venv\Scripts\Activate.ps1

# 2. Check configuration and connection
dbt debug

# 3. Install packages after package changes
dbt deps

# 4. Parse and compile
dbt parse
dbt compile

# 5. Load reference data if needed
dbt seed

# 6. Build selected resources and tests
dbt build

# 7. Run snapshots when you want to capture source changes
dbt snapshot

# 8. Generate documentation when needed
dbt docs generate
```

Choose either `dbt build` or targeted commands based on the task. You do not need to run every command after every small edit.

## 21. Quick command cheat sheet

| Task | Command |
|---|---|
| Initialize project | `dbt init` |
| Check connection | `dbt debug` |
| Install packages | `dbt deps` |
| Parse project | `dbt parse` |
| Compile SQL | `dbt compile` |
| Run models | `dbt run` |
| Run tests | `dbt test` |
| Load seeds | `dbt seed` |
| Run snapshots | `dbt snapshot` |
| Build selected resources | `dbt build` |
| Check source freshness | `dbt source freshness` |
| List resources | `dbt ls` |
| Generate docs | `dbt docs generate` |
| Serve docs | `dbt docs serve` |
| Run a macro | `dbt run-operation` |
| Clean generated files | `dbt clean` |
| Retry failed nodes | `dbt retry` |

---

## Important reminders

1. Run dbt commands from the directory containing `dbt_project.yml`.
2. Activate the correct Python virtual environment before running dbt.
3. The profile name in `profiles.yml` must match `profile` in `dbt_project.yml`.
4. `database` is the Snowflake database; `warehouse` is the Snowflake compute warehouse.
5. A snapshot must be stored in the snapshots path and executed with `dbt snapshot`.
6. `dbt run` runs models; `dbt build` runs selected resource types and tests in DAG order.
7. Do not commit passwords, tokens, or other secrets to Git.
8. Check `dbt --help` and the command-specific `--help` output because available flags can vary by dbt version.
