```@meta
CurrentModule = Kyuri
```

# Kyuri

Documentation for [Kyuri](https://github.com/AtelierArith/Kyuri.jl).

## Pauli operators

A label describes an operator on zero-based qubit indices. Multiplying
two labels returns a new label and its complex phase.

```jldoctest
julia> using Kyuri.core.operator

julia> label = pauli_label("X0 Y2 Z4");

julia> sort(label.qubit_indices()) == [0, 2, 4]
true

julia> product, phase = pauli_product(pauli_label("X0"), pauli_label("Y0"));

julia> product == pauli_label("Z0") && phase == im
true
```
