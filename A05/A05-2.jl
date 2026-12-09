include("microwave.jl")

function getValues(instructions, initValue, valueList)

    for instruction in instructions

        thisMW = microwave(reverse(digits(initValue)))
        apply(instruction, thisMW)

        if (getValue(thisMW.display) in valueList) == false && length(thisMW.display) <= 4
            push!(valueList, getValue(thisMW.display))
            getValues(instructions, getValue(thisMW.display), valueList)
        end
    end
end

######

instructions = split(read("input.txt", String), ' ')
println(instructions, "\n")

# Recursion much more elegant than part 1 solution
values = Set([]) # slow list lookups are costly here so use set instead
getValues(instructions, 0, values)

#println(sort!(values))
println(length(values))
println(sum(values))