programString = read("input.txt", String)
programChar = collect(programString)
programInt = [0]

for i in programChar[1:end-1]
    if i == 'r'
        push!(programInt, 0)
    elseif i == 'o'
        push!(programInt, 1)
    elseif i == 'y'
        push!(programInt, 2)
    elseif i == 'g'
        push!(programInt, 3)
    elseif i == 'b'
        push!(programInt, 4)
    elseif i == 'v'
        push!(programInt, 5)
    else
        println("Invalid input")
    end
end

sort!(programInt, by = x -> -x, lt = (a, b) -> (a == 0 ? true : b == 0 ? false : a < b))

distance = 0
for i in 1:length(programInt)-1
    global distance += mod1(programInt[i+1] - programInt[i], 6)
end

println(distance)
