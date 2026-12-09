import Combinatorics: permutations

include("microwave.jl")

function apply(instruction, mw)
    if instruction[2] == 'o'
        OCT(mw)
    elseif instruction[2] == 'b'
        bksp(mw)
    elseif instruction[2] == '*'
        mulA(mw, parse(Int, instruction[3]))
    elseif instruction[2] == '/'
        divA(mw, parse(Int, instruction[3]))
    elseif length(instruction) == 6
        AtoB(mw, parse(Int, instruction[2]), parse(Int, instruction[5]))
    elseif instruction[3] == ']'
        A(mw, parse(Int, instruction[2]))
    end
end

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