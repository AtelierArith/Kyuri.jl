using Kyuri.core.operator: PAULI_IDENTITY, pauli_label, pauli_product
using Test

@testset "Pauli operators" begin
    label = pauli_label("X0 Y2 Z4")
    @test sort(label.qubit_indices()) == [0, 2, 4]
    @test label.pauli_at(2) == 2
    @test isnothing(label.pauli_at(1))

    identity, phase = pauli_product(label, label)
    @test identity == PAULI_IDENTITY
    @test phase == 1

    z, phase = pauli_product(pauli_label("X0"), pauli_label("Y0"))
    @test z == pauli_label("Z0")
    @test phase == im
end
