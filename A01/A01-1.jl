IDlist = parse.(Int, readlines("input.txt"))

sort!(IDlist)

IDarray = Vector{Int}[]

j = 1
for i in 1:length(IDlist)-1

    if IDlist[i] == IDlist[i+1]
        global j += 1
    else
        push!(IDarray, [IDlist[i], j])
        global j = 1
    end
end

partialsort!(IDarray, 1:3, by = x -> -x[2])

println(IDarray[1][1]*IDarray[2][1]*IDarray[3][1])
