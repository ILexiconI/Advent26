import Combinatorics: permutations

include("microwave.jl")

instructions = split(read("input.txt", String), ' ')
println(instructions, "\n")

#=
No need to interate over pairs/singlets/trivial instruction sets
as covered by cases with leading backspaces
=#
values = []
for i1 in instructions
    for i2 in instructions
        for i3 in instructions

            MW = microwave([0])

            apply(i1, MW)
            apply(i2, MW)
            apply(i3, MW)

            #println(i1,i2,i3, " - ", getValue(MW.display))
            push!(values, getValue(MW.display))
        end
    end
end

println(sort!(unique!(values)))
println(sum(values))