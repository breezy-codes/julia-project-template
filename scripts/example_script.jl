"""
example_script.jl

Entry-point script that loads local package modules and executes the workflow.

Script Guidelines:
- Import submodules via `using <PkgName>.<ModuleName>` rather than `include(...)` calls.
- Wrap execution logic inside a `main()` function rather than running heavy computation in global scope.
- Keep reusable constants, structs, and helper functions in `src/config/` so they can be shared across scripts.
- Optionally add `@time` or `@btime` (from `BenchmarkTools.jl`) before `main()` to benchmark the workflow.
"""

using ProjectTemplate
using ProjectTemplate.Paths
using ProjectTemplate.ExampleConfig

function main()
    greet_data_dir()
    println("Limits: ", DEFAULT_LIMITS)
end

main()