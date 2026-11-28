"""
ProjectTemplate.jl

Main entry-point module for the package, aggregating and re-exporting internal submodules.

Package Entry-Point Guidelines:
- Match the filename and outer `module` name exactly to `name` in `Project.toml` (PascalCase).
- `include` `config/Paths.jl` first so downstream config modules can import it via `using ..Paths`.
- `include` each new config or utility file added under `src/` and add its module name to `export`.
- Keep this file purely as a module aggregator—place constants, structs, and functions inside submodules rather than here.
"""
module ProjectTemplate

include("config/Paths.jl")
using .Paths

include("config/ExampleConfig.jl")

export Paths, ExampleConfig

end # module ProjectTemplate