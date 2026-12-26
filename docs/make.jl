using Documenter
using Kyuri

# Generated Python wrappers use LazyHelp objects as docstrings. Run
# doctests in the manual, where the examples have stable Julia output.
makedocs(;
    authors="Satoshi Terasaki <terasakisatoshi.math@gmail.com> and contributors",
    repo=Documenter.Remotes.GitHub("AtelierArith", "Kyuri.jl"),
    sitename="Kyuri.jl",
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical="https://AtelierArith.github.io/Kyuri.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/AtelierArith/Kyuri.jl",
    devbranch="main",
)
