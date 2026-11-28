# Julia Project Template

Standardised local Julia package layout for data processing, modelling, and visualisation repositories.

## Directory Structure

```text
├── .vscode/        # Workspace settings (auto-activates local Julia environment, if you have the Julia extension installed)
├── data/           # Datasets (add what you need, considering some can be added to .gitignore)
├── docs/           # Notes, architecture docs, and references
├── scripts/        # Entry-point analysis, simulation, and viewer scripts
├── src/
│   ├── <PkgName>.jl        # Main package entry point
│   └── config/
│       ├── Paths.jl        # Anchor-based DATA_DIR path resolution
│       └── ...             # Domain-specific configuration modules
├── Manifest.toml
└── Project.toml
```

Example files in `src/` and `scripts/` demonstrate the package layout and path resolution conventions, each with an instructional docstring at the top:

- `src/<PkgName>.jl` — How to aggregate and re-export internal submodules from the main package entry point.
- `src/config/Paths.jl` — How to define and export `const` directory and file paths anchored dynamically to `data/`.
- `src/config/ExampleConfig.jl` — How to structure self-contained configuration modules using `const` parameters, concrete `struct`s, and `using ..Paths`.
- `scripts/example_script.jl` — How to structure an entry-point script by importing package submodules and wrapping execution inside `main()`.

## Setting Up a New Repository from This Template

### 1. Clone / Use Template & Rename Package

1. Create a new repository from this template and clone it locally.
2. Rename `src/ProjectTemplate.jl` to `src/<YourPackageName>.jl` (PascalCase, e.g. `MyNewProject.jl`) and update the `module ... end` name inside it.

### 2. Generate a Unique `Project.toml` UUID

Every Julia package must have a unique UUID. Run this in the Julia REPL from the repo root:

```julia
using UUIDs
println(uuid4())
```

Update `Project.toml` with your new package name and generated UUID:

```toml
name = "MyNewProject"
uuid = "<paste-generated-uuid-here>"
version = "0.1.0"
authors = ["Breezy <114720008+breezy-codes@users.noreply.github.com>"]
```

### 3. Install Dependencies

With your shell alias (`alias julia='julia --project=.'`), open Julia inside the repo root, press `]` to enter `pkg>` mode, and add required packages:

```julia
pkg> add DataFrames Dates Printf Statistics
```

#### Alias for Julia REPL

An easy wait to avoid having to do `julia --project=.` every time is to add an alias to your shell configuration (e.g., `.bashrc`, `.zshrc`):

```bash
alias julia='julia --project=.'
```

### 4. Verify Package Loading

Test that the local package resolves and precompiles cleanly:

```julia
julia> using MyNewProject, MyNewProject.Paths, MyNewProject.ExampleConfig
julia> greet_data_dir()
```

## Optional: Building a Custom Sysimage

For heavy plotting or GIS repositories (e.g., `GLMakie`, `Rasters`, `ArchGDAL`), build a dedicated sysimage to eliminate package startup latency:

```julia
using Pkg

# Ensure PackageCompiler is installed in your global @v1.x environment
Pkg.activate()
Pkg.add("PackageCompiler")
Pkg.activate(".")

using PackageCompiler

mkpath(expanduser("~/.julia/sysimages"))

project_pkgs = Symbol.(collect(keys(Pkg.project().dependencies)))
filter!(!=(:PackageCompiler), project_pkgs)

create_sysimage(
    project_pkgs;
    sysimage_path = expanduser("~/.julia/sysimages/my_project.so"),
)
```

Here you can add an aditional alias to your shell configuration to use the custom sysimage:

```bash
alias jv='julia --project=. --sysimage ~/.julia/sysimages/my_project.so'
```

*(Note: Keep your local package name out of `project_pkgs` so `Revise.jl` continues to hot-reload edits in `src/`.)*
