"""
ExampleConfig.jl

Domain-specific constants, data structures, and helper functions encapsulated in a self-contained module.
File names should be camelCase and match the module name (e.g., `ExampleConfig.jl` for `module ExampleConfig`) for all config modules in `src/config/`.

Module Guidelines:
- Keep all definitions inside `module ... end` to avoid global namespace collisions and constant-redefinition warnings.
- Import shared paths via `using ..Paths` (two dots, as `Paths` is a sibling submodule).
- Use `const` for fixed parameters, palettes, and lookup tables so Julia can optimise type inference.
- Group related data into concrete `struct`s (or `mutable struct`s) with explicit field types rather than loose `Dict`s or `Any`-typed containers whenever fields hold a single known type.
- `export` only the public symbols meant to be called from scripts; prefix internal helpers with `_`.
"""
module ExampleConfig

using ..Paths

export DEFAULT_LIMITS, greet_data_dir

const DEFAULT_LIMITS = (0.0, 1.0)

function greet_data_dir()
    println("Resolved DATA_DIR: ", DATA_DIR)
    return DATA_DIR
end

end # module ExampleConfig