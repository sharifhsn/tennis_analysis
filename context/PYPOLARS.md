========================
CODE SNIPPETS
========================
TITLE: Install Polars and Polars Cloud
DESCRIPTION: Installs the necessary Python libraries for Polars and Polars Cloud.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/quickstart.md#_snippet_0

LANGUAGE: bash
CODE:
```
pip install polars polars-cloud
```

----------------------------------------

TITLE: Install Polars (Python)
DESCRIPTION: Installs the Polars library for Python using pip.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_0

LANGUAGE: bash
CODE:
```
pip install polars
```

----------------------------------------

TITLE: Polars Python Setup
DESCRIPTION: Instructions for installing the Polars library in Python, including the base installation, installation with all optional dependencies, and installing specific optional dependencies.

SOURCE: https://github.com/pola-rs/polars/blob/main/README.md#_snippet_3

LANGUAGE: sh
CODE:
```
pip install polars
```

LANGUAGE: sh
CODE:
```
pip install 'polars[all]'
```

LANGUAGE: sh
CODE:
```
pip install 'polars[numpy,pandas,pyarrow]'
```

LANGUAGE: python
CODE:
```
pl.show_versions()
```

----------------------------------------

TITLE: Polars Python Setup
DESCRIPTION: Instructions for installing the Polars library in Python, including the base installation, installation with all optional dependencies, and installing specific optional dependencies.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/README.md#_snippet_3

LANGUAGE: sh
CODE:
```
pip install polars
```

LANGUAGE: sh
CODE:
```
pip install 'polars[all]'
```

LANGUAGE: sh
CODE:
```
pip install 'polars[numpy,pandas,pyarrow]'
```

LANGUAGE: python
CODE:
```
pl.show_versions()
```

----------------------------------------

TITLE: Install Polars (Rust)
DESCRIPTION: Adds Polars as a dependency to a Rust project using Cargo, with the 'lazy' feature enabled. Alternatively, specify in Cargo.toml.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_1

LANGUAGE: shell
CODE:
```
cargo add polars -F lazy

# Or Cargo.toml
[dependencies]
polars = { version = "x", features = ["lazy", ...]}

```

----------------------------------------

TITLE: Setup Organization and Workspace
DESCRIPTION: Command to set up both an organization and a workspace when first starting with Polars Cloud.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/organization/organizations.md#_snippet_0

LANGUAGE: bash
CODE:
```
pc setup
```

----------------------------------------

TITLE: Authenticate Polars Cloud
DESCRIPTION: Authenticates the user with the Polars Cloud service via the command line.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/quickstart.md#_snippet_1

LANGUAGE: bash
CODE:
```
pc authenticate
```

----------------------------------------

TITLE: Install Polars with NumPy and Fsspec (Python)
DESCRIPTION: Example of installing Polars with optional dependencies like NumPy for interoperability and fsspec for remote file system access.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_7

LANGUAGE: bash
CODE:
```
pip install 'polars[numpy,fsspec]'
```

----------------------------------------

TITLE: Setup for Query Plan Example
DESCRIPTION: Sets up the necessary environment and data for demonstrating Polars query plans. This includes importing libraries and potentially loading data.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/lazy/query-plan.md#_snippet_0

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/lazy/query-plan.py:setup"
```

----------------------------------------

TITLE: Polars Expression Example
DESCRIPTION: Demonstrates a basic Polars expression to calculate BMI by dividing 'weight' by the square of 'height'.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_3

LANGUAGE: python
CODE:
```
pl.col("weight") / (pl.col("height") ** 2)

```

----------------------------------------

TITLE: Full Styling Example
DESCRIPTION: A comprehensive example combining multiple styling and formatting options for a Polars DataFrame, showcasing header titles, row stubs, column spanners, decimal limits, and highlighting.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/misc/styling.md#_snippet_7

LANGUAGE: python
CODE:
```
import polars as pl
from polars.testing import *

df = pl.DataFrame({
    "species": ["dog", "cat", "bird"],
    "count": [10, 20, 30],
    "avg_weight": [5.5, 3.2, 0.5],
})

styled_df = (
    df.style
    .structure.add_header_title("Animal Data")
    .structure.add_row_stub("id", "species")
    .structure.add_column_spanner("Measurements", ["count", "avg_weight"])
    .format.limit_decimal_places(2)
    .highlight.max("count", color="#00FF00")
    .highlight.apply("species", font_weight="bold")
)

print(styled_df)
```

----------------------------------------

TITLE: Interactive Compute Context Setup
DESCRIPTION: Demonstrates how to initialize a Polars ComputeContext with interactive mode enabled for iterative analysis. This context is used to execute queries and collect results.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/example-workflow.md#_snippet_5

LANGUAGE: python
CODE:
```
ctx = pc.ComputeContext(
    workspace="environmental-analysis",
    memory=32,
    cpus=8,
    interactive=True,  # set interactive to True
)

result = query.remote(context=ctx).collect()

print(result.collect())
```

----------------------------------------

TITLE: Run Polars Query Remotely
DESCRIPTION: Demonstrates how to run a Polars query remotely using Polars Cloud. It involves creating a compute context and calling `.remote()` on a LazyFrame.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/quickstart.md#_snippet_2

LANGUAGE: python
CODE:
```
from polars.polarscloud.compute import ComputeContext
from polars.polarscloud.compute.utils import LazyFrameRemote

# Assuming 'ctx' is a ComputeContext instance and 'lf' is a LazyFrame
# ctx = ComputeContext()
# lf = LazyFrame(...)

# Example of running a query remotely
# remote_lf = lf.remote(ctx)
# result = remote_lf.collect()

# Placeholder for actual code execution demonstration
print("This is a placeholder for running Polars queries remotely.")
print("Refer to the Polars Cloud documentation for specific implementation details.")
```

----------------------------------------

TITLE: Create and Write DataFrame to CSV
DESCRIPTION: Creates a Polars DataFrame, writes it to a CSV file named 'output.csv', reads it back, and prints the content.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_2

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/getting-started.py:df"
--8<-- "python/user-guide/getting-started.py:csv"

```

----------------------------------------

TITLE: Optional Dependency Updates
DESCRIPTION: Shows the updated syntax for installing Polars with optional dependencies. Previously used extras like 'fastexcel', 'gevent', 'matplotlib', and 'async' have been changed. The example demonstrates the new way to install with extras such as 'calamine', 'async', and 'graph'.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/releases/upgrade/1.md#_snippet_26

LANGUAGE: bash
CODE:
```
pip install 'polars[fastexcel,gevent,matplotlib]'
```

LANGUAGE: bash
CODE:
```
pip install 'polars[calamine,async,graph]'
```

----------------------------------------

TITLE: Install Polars Cloud
DESCRIPTION: Installs the Polars library and the Polars Cloud extension, enabling distributed computing capabilities.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/index.md#_snippet_0

LANGUAGE: bash
CODE:
```
pip install polars polars_cloud
```

----------------------------------------

TITLE: Install Polars with Graph Visualization (Python)
DESCRIPTION: Installs Polars with the 'graph' feature flag, allowing visualization of LazyFrames as graphs.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_28

LANGUAGE: bash
CODE:
```
pip install 'polars[graph]'
```

----------------------------------------

TITLE: Install All Optional Dependencies (Python)
DESCRIPTION: Installs Polars with the 'all' feature flag, including all optional dependencies.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_8

LANGUAGE: bash
CODE:
```
pip install 'polars[all]'
```

----------------------------------------

TITLE: Install All Known Dependencies
DESCRIPTION: Installs all known development dependencies for Polars, including specialized ones not installed by default.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/development/contributing/index.md#_snippet_7

LANGUAGE: bash
CODE:
```
make requirements-all
```

----------------------------------------

TITLE: Install ADBC SQLite Driver
DESCRIPTION: Demonstrates the shell command to install the ADBC driver for SQLite. This is an example of installing ADBC drivers, which are necessary when using ADBC as the engine for database operations in Polars.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/io/database.md#_snippet_4

LANGUAGE: shell
CODE:
```
$ pip install adbc-driver-sqlite
```

----------------------------------------

TITLE: Group By and Aggregate
DESCRIPTION: Demonstrates the process of grouping a DataFrame by a specific column and then applying an aggregation function (e.g., sum) to the grouped data using `group_by` and `agg`.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_10

LANGUAGE: python
CODE:
```
df.group_by("name").agg(pl.sum("value"))
```

----------------------------------------

TITLE: Recommended Multiprocessing Start Method
DESCRIPTION: This code snippet demonstrates the recommended way to set the multiprocessing start method to 'spawn' in Python. This is essential when working with libraries like Polars that are multithreaded, as the default 'fork' method can cause issues.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/misc/multiprocessing.md#_snippet_0

LANGUAGE: python
CODE:
```
import multiprocessing

if __name__ == "__main__":
    multiprocessing.set_start_method("spawn")
    # Your multiprocessing code here
```

----------------------------------------

TITLE: Multiprocessing Example without Polars (fork works)
DESCRIPTION: This example demonstrates that Python's multiprocessing with the 'fork' start method can work correctly for tasks that do not involve multithreaded libraries like Polars or do not contend for shared resources that require mutexes.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/misc/multiprocessing.md#_snippet_2

LANGUAGE: python
CODE:
```
import multiprocessing
import time

def simple_task(x):
    print(f"Processing {x}")
    time.sleep(1)
    return x * 2

if __name__ == "__main__":
    # On Unix, the default start method is 'fork'
    # multiprocessing.set_start_method("fork") # Explicitly setting fork for demonstration

    # If you encounter deadlocks with other libraries, consider:
    # multiprocessing.set_start_method("spawn")

    with multiprocessing.Pool(processes=4) as pool:
        results = pool.map(simple_task, range(10))
    print("Results:", results)
```

----------------------------------------

TITLE: Install Polars with Styling (Python)
DESCRIPTION: Installs Polars with the 'style' feature flag, enabling data frame styling through the 'style' namespace.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_30

LANGUAGE: bash
CODE:
```
pip install 'polars[style]'
```

----------------------------------------

TITLE: GPU Accelerated Execution Example
DESCRIPTION: A comprehensive example showing the setup and execution of a query using Polars' GPU acceleration engine. This snippet illustrates the practical application of `.collect(engine='gpu')`.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/lazy/gpu.md#_snippet_1

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/lazy/gpu.py:setup"
--8<-- "python/user-guide/lazy/gpu.py:simple-result"
```

----------------------------------------

TITLE: Join DataFrames
DESCRIPTION: Provides an example of performing a left outer join between two Polars DataFrames based on a common identifier column to combine rows from both.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_12

LANGUAGE: python
CODE:
```
df1.join(df2, on="id", how="left")
```

----------------------------------------

TITLE: Eager API Example
DESCRIPTION: Demonstrates the eager API in Polars, showing immediate execution of read, filter, and aggregation operations.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/concepts/lazy-api.md#_snippet_0

LANGUAGE: python
CODE:
```
import polars as pl

df_eager = (
    pl.read_csv("../data/iris.csv")
    .filter(pl.col("sepal_length") > 5)
    .group_by("species")
    .agg(pl.col("sepal_width").mean())
)

print(df_eager)
```

----------------------------------------

TITLE: Install Polars (Python)
DESCRIPTION: Installs the core Polars library for Python. Includes an alternative for legacy CPUs without AVX2 support.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_0

LANGUAGE: bash
CODE:
```
pip install polars

# Or for legacy CPUs without AVX2 support
pip install polars-lts-cpu
```

----------------------------------------

TITLE: Install Polars with Async Feature (Python)
DESCRIPTION: Installs Polars with the 'async' feature flag, enabling asynchronous collection of LazyFrames.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_26

LANGUAGE: bash
CODE:
```
pip install 'polars[async]'
```

----------------------------------------

TITLE: Polars DataFrame Setup and Execution
DESCRIPTION: Python code demonstrating the setup of a Polars DataFrame and its execution within a Polars SQL context, including registering the DataFrame.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/sql/select.md#_snippet_6

LANGUAGE: python
CODE:
```
import polars as pl
from polars.testing import SQLContext

# Setup DataFrame
df = pl.DataFrame({
    "col1": [1, 2, 3],
    "col2": ["a", "b", "c"]
})

# Register DataFrame in SQLContext
s = SQLContext(df)

# Execute a SQL query
result = s.execute("SELECT * FROM df")
print(result)
```

----------------------------------------

TITLE: Set up Polars Cloud organization and workspace
DESCRIPTION: Use this command to initialize both an organization and a workspace when first starting with Polars Cloud.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/organizations.md#_snippet_0

LANGUAGE: bash
CODE:
```
pc setup
```

----------------------------------------

TITLE: Polars Cloud Organization CLI Help
DESCRIPTION: Displays help information for the Polars Cloud organization CLI commands, listing available subcommands.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/organization/organizations.md#_snippet_2

LANGUAGE: APIDOC
CODE:
```
pc organization [-h] [-v] [-t TOKEN] [-p TOKEN_PATH] {list,setup,delete,details} ...

positional arguments:
  {list,setup,delete,details}
    list                List all active organizations
    setup               Set up a workspace in AWS
    delete              Delete an organization
    details             Print the details of an organization
```

----------------------------------------

TITLE: Install Polars with All Database Engines (Python)
DESCRIPTION: Installs Polars with the 'database' feature flag, including all supported database connectivity engines.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_22

LANGUAGE: bash
CODE:
```
pip install 'polars[database]'
```

----------------------------------------

TITLE: Multiprocessing Deadlock Example with Polars (fork)
DESCRIPTION: This example illustrates a common deadlock scenario when using Polars with Python's multiprocessing module and the 'fork' start method. The issue arises from inheriting mutexes, causing child processes to hang when accessing shared resources like Parquet files.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/misc/multiprocessing.md#_snippet_1

LANGUAGE: python
CODE:
```
import multiprocessing
import polars as pl
import os

def worker_task():
    # This task will likely deadlock if 'fork' is used
    df = pl.read_parquet("your_file.parquet")
    print(df.head())

if __name__ == "__main__":
    # On Unix, the default start method is 'fork'
    # multiprocessing.set_start_method("fork") # Explicitly setting fork for demonstration

    # If you encounter deadlocks, uncomment the line below:
    # multiprocessing.set_start_method("spawn")

    processes = []
    for _ in range(3):
        p = multiprocessing.Process(target=worker_task)
        processes.append(p)
        p.start()

    for p in processes:
        p.join()

    print("All processes finished.")
```

----------------------------------------

TITLE: Setup Organization Only
DESCRIPTION: Command to set up only an organization without a workspace.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/organization/organizations.md#_snippet_1

LANGUAGE: bash
CODE:
```
pc organization setup
```

----------------------------------------

TITLE: Create Local LazyFrame
DESCRIPTION: Creates a sample LazyFrame in Polars with regional climate data. This serves as a local dataset for initial exploration and development of analytical queries.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/example-workflow.md#_snippet_0

LANGUAGE: python
CODE:
```
import polars as pl

lf = pl.LazyFrame({
    "region": [
        "Australia",
        "California",
        "Benelux",
        "Siberia",
        "Mediterranean",
        "Congo",
        "Borneo",
    ],
    "temperature": [32.1, 28.5, 30.2, 22.7, 29.3, 31.8, 33.2],
    "humidity": [40, 35, 75, 30, 45, 80, 70],
    "burn_area": [120, 85, 30, 65, 95, 25, 40],
    "vegetation_density": [0.6, 0.7, 0.9, 0.4, 0.5, 0.9, 0.8],
})

```

----------------------------------------

TITLE: Python Code Snippet Example
DESCRIPTION: An example of a Python code snippet within a source file, marked with start and end delimiters for inclusion in documentation via the `code_block` directive. This specific snippet shows how to read a Parquet file using Polars.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/development/contributing/index.md#_snippet_11

LANGUAGE: python
CODE:
```
# --8<-- [start:read_parquet]
import polars as pl

df = pl.read_parquet("file.parquet")

```

----------------------------------------

TITLE: Add New Columns with with_columns
DESCRIPTION: Adds new columns to an existing DataFrame using 'with_columns' and named expressions, demonstrating how to create derived columns.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_6

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/getting-started.py:with_columns"

```

----------------------------------------

TITLE: Install Polars with Delta Lake Support (Python)
DESCRIPTION: Installs Polars with the 'deltalake' feature for reading from and writing to Delta Lake tables.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_24

LANGUAGE: bash
CODE:
```
pip install 'polars[deltalake]'
```

----------------------------------------

TITLE: Install Polars with Cloudpickle (Python)
DESCRIPTION: Installs Polars with the 'cloudpickle' feature for serializing user-defined functions.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_27

LANGUAGE: bash
CODE:
```
pip install 'polars[cloudpickle]'
```

----------------------------------------

TITLE: Expression Expansion with Suffix
DESCRIPTION: Utilizes expression expansion to apply a transformation to multiple columns ('weight' and 'height') and adds a suffix to the resulting column names.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_5

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/getting-started.py:expression-expansion"

```

----------------------------------------

TITLE: Polars Cloud Example DataFrame
DESCRIPTION: Creates a sample DataFrame to demonstrate the differences between batch and interactive modes in Polars Cloud.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/interactive-batch.md#_snippet_0

LANGUAGE: python
CODE:
```
import polars as pl

# Create a sample DataFrame
df = pl.DataFrame({
    "name": [
        "Chloe Cooper",
        "Ben Brown",
        "Alice Archer",
        "Daniel Donovan",
    ],
    "birth_year": [1983, 1985, 1997, 1981],
    "bmi": [19.687787, 23.141498, 23.791913, 27.134694],
})

# Convert to LazyFrame for remote execution
lf = df.lazy()
```

----------------------------------------

TITLE: Sample Query Result Data
DESCRIPTION: Displays the structure and sample data of a query result, showing columns like region, temperature, humidity, burn_area, vegetation_density, and fire_risk.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/example-workflow.md#_snippet_6

LANGUAGE: text
CODE:
```
shape: (4, 6)
┌───────────────┬─────────────┬──────────┬───────────┬────────────────────┬───────────┐
│ region        ┆ temperature ┆ humidity ┆ burn_area ┆ vegetation_density ┆ fire_risk │
│ ---           ┆ ---         ┆ ---      ┆ ---       ┆ ---                ┆ ---       │
│ str           ┆ f64         ┆ i64      ┆ i64       ┆ f64                ┆ f64       │
╞═══════════════╪═════════════╪══════════╪═══════════╪════════════════════╪═══════════╡
│ California    ┆ 28.5        ┆ 35       ┆ 85        ┆ 0.7                ┆ 1.29675   │
│ Australia     ┆ 32.1        ┆ 40       ┆ 120       ┆ 0.6                ┆ 1.1556    │
│ Mediterranean ┆ 29.3        ┆ 45       ┆ 95        ┆ 0.5                ┆ 0.80575   │
│ Siberia       ┆ 22.7        ┆ 30       ┆ 65        ┆ 0.4                ┆ 0.6356    │
└───────────────┴─────────────┴──────────┴───────────┴────────────────────┴───────────┘
```

----------------------------------------

TITLE: Polars DataFrame Initialization and GroupBy Example
DESCRIPTION: Demonstrates how to initialize a Polars DataFrame and provides an example of a correct Polars `group_by` operation for calculating the average score by ID. This snippet is used to guide LLMs towards correct Polars syntax.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/misc/polars_llms.md#_snippet_0

LANGUAGE: python
CODE:
```
df = pl.DataFrame({
    "id": ["a", "b", "a", "b", "c"],
    "score": [1, 2, 1, 3, 3],
    "year": [2020, 2020, 2021, 2021, 2021],
})
# Compute average of score by id
# Examples of Polars code:

# df.group_by("a").agg(pl.col("b").mean())
```

----------------------------------------

TITLE: Rust Upgrade Guides Status
DESCRIPTION: Currently, there are no upgrade guides available for Rust releases. These will be provided once the Rust API's breaking changes stabilize and a deprecation policy is established.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/releases/upgrade/index.md#_snippet_0

LANGUAGE: rust
CODE:
```
There are no upgrade guides yet for Rust releases.
These will be added once the rate of breaking changes to the Rust API slows down and a [deprecation policy](../../development/versioning.md#deprecation-period) is added.
```

----------------------------------------

TITLE: Run Polars Test Suite
DESCRIPTION: Navigates to the py-polars directory and executes the test suite using 'make test'. This command also sets up a virtual environment and installs Python dependencies.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/development/contributing/index.md#_snippet_2

LANGUAGE: bash
CODE:
```
cd py-polars
make test
```

----------------------------------------

TITLE: Install Polars with u64 Index Support
DESCRIPTION: Instructions for installing a Polars version that supports more than 2^32 rows. This is achieved by installing the `polars-u64-idx` package.

SOURCE: https://github.com/pola-rs/polars/blob/main/README.md#_snippet_7

LANGUAGE: bash
CODE:
```
pip install polars-u64-idx
```

----------------------------------------

TITLE: Install SQLAlchemy and Pandas for Writing
DESCRIPTION: Provides the shell commands to install SQLAlchemy and Pandas, which are prerequisites for using the SQLAlchemy engine to write data from Polars DataFrames to databases.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/io/database.md#_snippet_6

LANGUAGE: shell
CODE:
```
$ pip install SQLAlchemy pandas
```

----------------------------------------

TITLE: Install Polars with GPU Support (Python)
DESCRIPTION: Installs Polars with the 'gpu' feature flag for enabling GPU acceleration. Refer to GPU support documentation for prerequisites.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_9

LANGUAGE: bash
CODE:
```
pip install 'polars[gpu]'
```

----------------------------------------

TITLE: LENGTH and OCTET_LENGTH Functions Example
DESCRIPTION: Shows the usage of LENGTH to get character count and OCTET_LENGTH to get byte count of strings.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/docs/source/reference/sql/functions/string.rst#_snippet_8

LANGUAGE: python
CODE:
```
df.sql("""
      SELECT
        iso_lang,
        color,
        LENGTH(color) AS n_chars,
        OCTET_LENGTH(color) AS n_bytes
      FROM self
    ")
```

----------------------------------------

TITLE: Lazy API Example
DESCRIPTION: Illustrates the lazy API in Polars, where operations are defined but not executed until `collect()` is called, enabling query optimizations.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/concepts/lazy-api.md#_snippet_1

LANGUAGE: python
CODE:
```
q_lazy = (
    pl.scan_csv("../data/iris.csv")
    .filter(pl.col("sepal_length") > 5)
    .group_by("species")
    .agg(pl.col("sepal_width").mean())
)

df_lazy = q_lazy.collect()

print(df_lazy)
```

----------------------------------------

TITLE: Install Polars (Rust)
DESCRIPTION: Adds the Polars library to a Rust project using Cargo. Shows how to include the 'lazy' feature.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_1

LANGUAGE: shell
CODE:
```
cargo add polars -F lazy
```

LANGUAGE: toml
CODE:
```
[dependencies]
polars = { version = "x", features = ["lazy", ...] }
```

----------------------------------------

TITLE: Install Polars with ConnectorX Database Engine (Python)
DESCRIPTION: Installs Polars with the 'connectorx' feature for reading data from databases using the ConnectorX engine.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_20

LANGUAGE: bash
CODE:
```
pip install 'polars[connectorx]'
```

----------------------------------------

TITLE: Install Polars for Legacy CPUs (Python)
DESCRIPTION: Installs a specific version of Polars for Python optimized for older CPUs lacking AVX support.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_4

LANGUAGE: bash
CODE:
```
pip install polars-lts-cpu
```

----------------------------------------

TITLE: Filter DataFrame with Multiple Predicates
DESCRIPTION: Shows how to apply multiple filtering conditions to a Polars DataFrame by passing them as separate arguments to the `filter` context, which is equivalent to using the logical AND operator.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_8

LANGUAGE: python
CODE:
```
df.filter(pl.col("date").is_between(start=date(1999, 1, 1), end=date(2000, 1, 1)), pl.col("value") > 10)
```

----------------------------------------

TITLE: Previewing Query Plan with `explain`
DESCRIPTION: Shows how to use the `explain` function in Polars to visualize the query plan, including optimizations like predicate and projection pushdown.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/concepts/lazy-api.md#_snippet_2

LANGUAGE: python
CODE:
```
print(q_lazy.explain())
```

----------------------------------------

TITLE: Install Polars with Apache Iceberg Support (Python)
DESCRIPTION: Installs Polars with the 'iceberg' feature for reading data from Apache Iceberg tables.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_25

LANGUAGE: bash
CODE:
```
pip install 'polars[iceberg]'
```

----------------------------------------

TITLE: OCTET_LENGTH Function Example
DESCRIPTION: Demonstrates the OCTET_LENGTH function to get the byte length of strings.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/docs/source/reference/sql/functions/string.rst#_snippet_12

LANGUAGE: python
CODE:
```
df.sql("""
      SELECT
        iso_lang,
        color,
        LENGTH(color) AS n_chars,
        OCTET_LENGTH(color) AS n_bytes
      FROM self
    ")
```

----------------------------------------

TITLE: Install Rust Nightly Toolchain
DESCRIPTION: Installs the Rust nightly toolchain with the 'miri' component, which is required for working on Polars.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/development/contributing/index.md#_snippet_1

LANGUAGE: bash
CODE:
```
rustup toolchain install nightly --component miri
```

----------------------------------------

TITLE: Select and Alias Columns
DESCRIPTION: Selects specific columns from a DataFrame and renames them using the 'alias' method and 'Expr.dt' for date-time operations.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_4

LANGUAGE: python
CODE:
```
--8<-- "python/user-guide/getting-started.py:select"

```

----------------------------------------

TITLE: Complex Query with Chained Operations
DESCRIPTION: Shows a complex Polars query that chains multiple operations including `group_by`, `agg`, `select`, `with_columns`, and various expression methods like `Expr.str` and `Expr.list` for advanced data manipulation.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_11

LANGUAGE: python
CODE:
```
df.group_by("name").agg(pl.sum("value")).select("name", pl.col("value").alias("total_value")).with_columns(pl.col("name").str.to_uppercase().alias("upper_name")).with_columns(pl.col("name").list().alias("name_list"))
```

----------------------------------------

TITLE: DataFrame Unpivot Example
DESCRIPTION: Demonstrates how to create and unpivot a DataFrame from wide to long format using Polars. This example sets up the initial DataFrame.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/transformations/unpivot.md#_snippet_0

LANGUAGE: python
CODE:
```
from polars.testing import df

df = df.unpivot(index=['id'],
                variable_name='variable',
                value_name='value')
print(df)
```

----------------------------------------

TITLE: Install Polars with Plotting (Python)
DESCRIPTION: Installs Polars with the 'plot' feature flag, enabling data frame plotting through the 'plot' namespace.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_29

LANGUAGE: bash
CODE:
```
pip install 'polars[plot]'
```

----------------------------------------

TITLE: Shell Code Block with Python and Rust Tabs
DESCRIPTION: Demonstrates how to create a shell code block with separate tabs for Python and Rust commands, using Font Awesome icons for visual distinction. This is useful for showing platform-specific installation or setup commands.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/development/contributing/index.md#_snippet_9

LANGUAGE: markdown
CODE:
```
=== ":fontawesome-brands-python: Python"

    ```shell
    $ pip install fsspec
    ```

=== ":fontawesome-brands-rust: Rust"

    ```shell
    $ cargo add aws_sdk_s3
    ```
```

----------------------------------------

TITLE: Execute Query Remotely with Polars Cloud
DESCRIPTION: Sets up a Polars Cloud compute context and executes the defined query remotely. The results are then sunk to a specified S3 location in Parquet format, demonstrating scalable cloud processing.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/example-workflow.md#_snippet_4

LANGUAGE: python
CODE:
```
import polars_cloud as pc

ctx = pc.ComputeContext(
    workspace="environmental-analysis",
    memory=32,
    cpus=8
)

query.remote(context=ctx).sink_parquet("s3://bucket/result.parquet")

```

----------------------------------------

TITLE: Import Polars (Rust)
DESCRIPTION: Imports the Polars prelude into a Rust project to access common Polars functionalities.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_6

LANGUAGE: rust
CODE:
```
use polars::prelude::*;
```

----------------------------------------

TITLE: Install Polars with u64 Index Support
DESCRIPTION: Instructions for installing a Polars version that supports more than 2^32 rows. This is achieved by installing the `polars-u64-idx` package.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/README.md#_snippet_7

LANGUAGE: bash
CODE:
```
pip install polars-u64-idx
```

----------------------------------------

TITLE: Polars DataFrame Formatting
DESCRIPTION: Activates and configures dataframe pretty printing using the `fmt` expression.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_56

LANGUAGE: rust
CODE:
```
/// Activate dataframe formatting.
///
/// # Examples
///
/// ```rust
/// use polars::prelude::*;
///
/// let df = df![
///     "col1" => &[1, 2, 3],
///     "col2" => &[4.5, 5.6, 6.7]
/// ];
///
/// // Activate default formatting
/// let formatted_df = df.clone().lazy().select([col("col1").fmt()]).collect().unwrap();
/// println!("Formatted DataFrame:\n{}", formatted_df);
/// ```
```

----------------------------------------

TITLE: Polars Rust Setup
DESCRIPTION: Configuration for using Polars in a Rust project, specifying how to include the latest release from crates.io or point to the main branch for the latest features.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/README.md#_snippet_4

LANGUAGE: toml
CODE:
```
polars = { git = "https://github.com/pola-rs/polars", rev = "<optional git tag>" }
```

----------------------------------------

TITLE: Polars Rust Setup
DESCRIPTION: Configuration for using Polars in a Rust project, specifying how to include the latest release from crates.io or point to the main branch for the latest features.

SOURCE: https://github.com/pola-rs/polars/blob/main/README.md#_snippet_4

LANGUAGE: toml
CODE:
```
polars = { git = "https://github.com/pola-rs/polars", rev = "<optional git tag>" }
```

----------------------------------------

TITLE: NaN Values from Computation
DESCRIPTION: Provides an example of how NaN values can emerge as the outcome of a calculation within a Polars DataFrame.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/expressions/missing-data.md#_snippet_9

LANGUAGE: python
CODE:
```
df.select(pl.col("A").cast(pl.Float64) / pl.col("B"))
```

----------------------------------------

TITLE: Polars DataFrame Example
DESCRIPTION: Demonstrates basic DataFrame operations in Polars, including scanning a CSV file, filtering, grouping, and collecting the results. This example showcases the core functionalities for data manipulation.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/index.md#_snippet_0

LANGUAGE: python
CODE:
```
from polars.io import scan_csv

df = scan_csv("my_file.csv")

result = (
    df.filter(pl.col("column_a") > 10)
    .group_by("column_b")
    .agg(pl.sum("column_c"))
    .collect()
)

print(result)
```

----------------------------------------

TITLE: Install Polars with Fsspec for Remote File Systems (Python)
DESCRIPTION: Installs Polars with the 'fsspec' feature, enabling reading from and writing to various remote file systems.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_23

LANGUAGE: bash
CODE:
```
pip install 'polars[fsspec]'
```

----------------------------------------

TITLE: Install Polars with Timezone Support (Python)
DESCRIPTION: Installs Polars with the 'timezone' feature flag for timezone support. This is only needed on Windows.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_31

LANGUAGE: bash
CODE:
```
pip install 'polars[timezone]'
```

----------------------------------------

TITLE: Filter DataFrame Rows
DESCRIPTION: Demonstrates how to filter rows in a Polars DataFrame based on a single condition using the `filter` context and `Expr.dt` for date-time expressions.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_7

LANGUAGE: python
CODE:
```
df.filter(pl.col("date").dt.year() == 2000)
```

----------------------------------------

TITLE: Concatenate DataFrames Vertically
DESCRIPTION: Demonstrates how to vertically concatenate two Polars DataFrames to create a taller DataFrame, effectively stacking the rows of the second DataFrame below the first.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_13

LANGUAGE: python
CODE:
```
pl.concat([df1, df2], how="vertical")
```

----------------------------------------

TITLE: Install ConnectorX Dependency
DESCRIPTION: Provides the shell command to install the ConnectorX library, which is required for Polars to use ConnectorX as a database reading engine. ConnectorX is the default engine and supports numerous databases.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/io/database.md#_snippet_2

LANGUAGE: shell
CODE:
```
$ pip install connectorx
```

----------------------------------------

TITLE: Install Google BigQuery Dependency
DESCRIPTION: Installs the required Python package for Google BigQuery integration using pip.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/io/bigquery.md#_snippet_0

LANGUAGE: shell
CODE:
```
$ pip install google-cloud-bigquery
```

----------------------------------------

TITLE: Install Polars with Pydantic Interoperability (Python)
DESCRIPTION: Installs Polars with the 'pydantic' feature flag to facilitate conversion from Pydantic models to Polars DataFrames.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_13

LANGUAGE: bash
CODE:
```
pip install 'polars[pydantic]'
```

----------------------------------------

TITLE: Install Polars with SQLAlchemy Engine (Python)
DESCRIPTION: Installs Polars with the 'sqlalchemy' feature for writing data to databases using the SQLAlchemy engine.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_21

LANGUAGE: bash
CODE:
```
pip install 'polars[sqlalchemy]'
```

----------------------------------------

TITLE: Install Polars with All Excel Engines (Python)
DESCRIPTION: Installs Polars with the 'excel' feature flag, including all supported engines for reading and writing Excel files.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_18

LANGUAGE: bash
CODE:
```
pip install 'polars[excel]'
```

----------------------------------------

TITLE: Install Polars with GPU Support
DESCRIPTION: Installs the Polars library with the necessary GPU backend feature flag enabled. This command assumes a standard Python environment.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/gpu-support.md#_snippet_0

LANGUAGE: bash
CODE:
```
pip install polars[gpu]
```

----------------------------------------

TITLE: Install Polars with PyArrow Interoperability (Python)
DESCRIPTION: Installs Polars with the 'pyarrow' feature flag for converting data to and from PyArrow tables and arrays.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_12

LANGUAGE: bash
CODE:
```
pip install 'polars[pyarrow]'
```

----------------------------------------

TITLE: Example Output of Polars Interactive Collect
DESCRIPTION: This text snippet shows the typical tabular output format when a Polars query is executed and collected interactively. It displays the schema (column names, types) and a few rows of sample data, illustrating the structure of the collected DataFrame.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/run/workflow.md#_snippet_6

LANGUAGE: text
CODE:
```
shape: (4, 6)
┌───────────────┬─────────────┬──────────┬───────────┬────────────────────┬───────────┐
│ region        ┆ temperature ┆ humidity ┆ burn_area ┆ vegetation_density ┆ fire_risk │
│ ---           ┆ ---         ┆ ---      ┆ ---       ┆ ---                ┆ ---       │
│ str           ┆ f64         ┆ i64      ┆ i64       ┆ f64                ┆ f64       │
╞═══════════════╪═════════════╪══════════╪═══════════╪════════════════════╪═══════════╡
│ California    ┆ 28.5        ┆ 35       ┆ 85        ┆ 0.7                ┆ 1.29675   │
│ Australia     ┆ 32.1        ┆ 40       ┆ 120       ┆ 0.6                ┆ 1.1556    │
│ Mediterranean ┆ 29.3        ┆ 45       ┆ 95        ┆ 0.5                ┆ 0.80575   │
│ Siberia       ┆ 22.7        ┆ 30       ┆ 65        ┆ 0.4                ┆ 0.6356    │
└───────────────┴─────────────┴──────────┴───────────┴────────────────────┴───────────┘
```

----------------------------------------

TITLE: Polars CLI Help
DESCRIPTION: Displays the usage and available commands for the Polars Cloud CLI. It outlines positional arguments for managing cloud resources and optional arguments for controlling verbosity and displaying the version.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/polars-cloud/cli.md#_snippet_0

LANGUAGE: bash
CODE:
```
pc --help

usage: pc [-h] [-v] [-V] {authenticate,setup,login,organization,workspace,compute} ...

positional arguments:
  {authenticate,setup,login,organization,workspace,compute}
    authenticate        Authenticate with Polars Cloud by loading stored credentials or otherwise logging in through the browser.
    setup               Set up an organization and workspace to quickly run queries. Ideal to get started with Polars Cloud.
    login               Authenticate with Polars Cloud by logging in through the browser.
    organization        Manage Polars Cloud organizations.
    workspace           Manage Polars Cloud workspaces.
    compute             Manage Polars Cloud compute clusters.

optional arguments:
  -h, --help            show this help message and exit.
  -v, --verbose         Output debug logging messages.
  -V, --version         Display the version of the Polars Cloud client.
```

----------------------------------------

TITLE: Advanced Window Functions Examples
DESCRIPTION: Provides examples of various window functions, including sorting Pokémon by type, selecting the top N fastest/strongest Pokémon per type, and sorting by name within types.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/expressions/window-functions.md#_snippet_8

LANGUAGE: python
CODE:
```
import polars as pl

# Assuming 'pokemon' DataFrame is loaded with 'type', 'speed', 'attack', and 'name' columns
# Example DataFrame creation (replace with actual data loading)
pokemon_df = pl.DataFrame({
    "type": ["fire", "water", "fire", "water", "grass", "fire", "water", "grass", "fire", "water"],
    "speed": [10, 5, 12, 7, 8, 11, 6, 9, 13, 4],
    "attack": [50, 40, 55, 45, 35, 60, 42, 38, 65, 30],
    "name": ["Charmander", "Squirtle", "Charmeleon", "Wartortle", "Bulbasaur", "Charizard", "Blastoise", "Venusaur", "Moltres", "Lapras"]
})

# Sort all Pokémon by type
sorted_by_type = pokemon_df.sort("type")

# Select the first 3 Pokémon per type
first_3_per_type = pokemon_df.with_columns(
    pl.col("name").list().head(3).over("type")
).explode("name")

# Sort Pokémon within a type by speed (desc) and select top 3
fastest_per_group = pokemon_df.sort("speed", descending=True).with_columns(
    pl.col("name").list().head(3).over("type")
).explode("name")

# Sort Pokémon within a type by attack (desc) and select top 3
strongest_per_group = pokemon_df.sort("attack", descending=True).with_columns(
    pl.col("name").list().head(3).over("type")
).explode("name")

# Sort Pokémon within a type by name and select top 3
sorted_by_alphabet = pokemon_df.sort("name").with_columns(
    pl.col("name").list().head(3).over("type")
).explode("name")

print("Sorted by type:\n", sorted_by_type)
print("\nFirst 3 per type:\n", first_3_per_type)
print("\nFastest per group:\n", fastest_per_group)
print("\nStrongest per group:\n", strongest_per_group)
print("\nSorted by alphabet:\n", sorted_by_alphabet)

```

----------------------------------------

TITLE: Install Polars for Legacy CPUs
DESCRIPTION: Provides instructions for installing a Polars version compatible with older CPUs (pre-2011) or specific architectures like Apple Silicon under Rosetta. This version is compiled without AVX target features.

SOURCE: https://github.com/pola-rs/polars/blob/main/README.md#_snippet_8

LANGUAGE: bash
CODE:
```
pip install polars-lts-cpu
```

----------------------------------------

TITLE: Install Polars for Legacy CPUs
DESCRIPTION: Provides instructions for installing a Polars version compatible with older CPUs (pre-2011) or specific architectures like Apple Silicon under Rosetta. This version is compiled without AVX target features.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/README.md#_snippet_8

LANGUAGE: bash
CODE:
```
pip install polars-lts-cpu
```

----------------------------------------

TITLE: Polars Python DataFrame Examples
DESCRIPTION: Illustrates how to use Polars Python API to create and manipulate DataFrames, including examples of array aggregation and transformation.

SOURCE: https://github.com/pola-rs/polars/blob/main/py-polars/docs/source/reference/sql/functions/array.rst#_snippet_1

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [1, 2, 3], "bar": [4, 5, 6]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({
  "foo": [[1, 2], [4, 3, 2]],
  "bar": [[6, 7], [8, 9, 10]]
})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3, 2]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, -2, 8]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3, -1]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3, 2]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3, -1]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, 3, 2]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"foo": [[1, 2], [4, -2, 8]]})
```

LANGUAGE: python
CODE:
```
df = pl.DataFrame({"arr": [[1, 2], [3, 4]]})
```

----------------------------------------

TITLE: Group By Decade and Count
DESCRIPTION: Illustrates grouping a DataFrame by the year extracted from a date column using `group_by` and `Expr.dt`, then aliasing the resulting year column and counting occurrences within each group.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/getting-started.md#_snippet_9

LANGUAGE: python
CODE:
```
df.group_by(pl.col("date").dt.year().alias("year")).agg(pl.count())
```

----------------------------------------

TITLE: Install Polars with ADBC Database Engine (Python)
DESCRIPTION: Installs Polars with the 'adbc' feature for database connectivity using the Arrow Database Connectivity engine.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_19

LANGUAGE: bash
CODE:
```
pip install 'polars[adbc]'
```

----------------------------------------

TITLE: Polars SQL SHOW TABLES Example
DESCRIPTION: Demonstrates how to register DataFrames with a SQLContext and then use the SHOW TABLES statement to list them. This involves creating DataFrames, registering them with unique names, executing the SHOW TABLES query, and printing the result.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/sql/show.md#_snippet_0

LANGUAGE: sql
CODE:
```
SHOW TABLES
```

LANGUAGE: python
CODE:
```
import polars as pl
from polars.sql import SQLContext

# Setup: Create and register DataFrames
ctx = SQLContext()
df1 = pl.DataFrame({"a": [1, 2, 3]})
df2 = pl.DataFrame({"b": [4, 5, 6]})
ctx.register("df1", df1)
ctx.register("df2", df2)

# Show tables
result = ctx.execute("SHOW TABLES")
print(result)
```

----------------------------------------

TITLE: Enable Big Index Extension (Python)
DESCRIPTION: Installs the 'polars-u64-idx' package to increase the row limit of Polars dataframes to 2^64.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_2

LANGUAGE: bash
CODE:
```
pip install polars-u64-idx
```

----------------------------------------

TITLE: Install Polars with NumPy Interoperability (Python)
DESCRIPTION: Installs Polars with the 'numpy' feature flag, allowing conversion to and from NumPy arrays.

SOURCE: https://github.com/pola-rs/polars/blob/main/docs/source/user-guide/installation.md#_snippet_11

LANGUAGE: bash
CODE:
```
pip install 'polars[numpy]'
```