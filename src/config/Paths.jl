"""
Paths.jl

Centralised filesystem paths anchored dynamically to the repository's `data/` directory.

Adding New Paths:
- Define paths using `const` (suffix directories with `_DIR` and specific files with `_PATH`).
- Add every new constant to the `export` list so submodules and scripts can access it directly.
- Keep domain-specific lookup dictionaries (e.g. file mappings) in their respective config modules rather than here.
"""
module Paths

export DATA_DIR, RAW_DIR, PROCESSED_DIR

function find_data_dir(start_dir::AbstractString = @__DIR__)
    dir = abspath(start_dir)
    while true
        candidate = joinpath(dir, "data")
        isdir(candidate) && return candidate
        parent = dirname(dir)
        parent == dir && error("Could not locate 'data' directory above $start_dir")
        dir = parent
    end
end

const DATA_DIR      = find_data_dir()
const RAW_DIR       = joinpath(DATA_DIR, "raw")
const PROCESSED_DIR = joinpath(DATA_DIR, "processed")

end # module Paths