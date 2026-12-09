mutable struct microwave
    display::Vector{Int}
end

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

function A(mw, a)
    if mw.display != [0]
        push!(mw.display, a)
    else
        mw.display = [a]
    end
end

function mulA(mw, a)
    value = getValue(mw.display)
    mw.display = reverse(digits(value*a))
end

function divA(mw, a)
    value = getValue(mw.display)
    mw.display = reverse(digits(floor(Int, value/a)))
end

function AtoB(mw, a, b)
    for i in 1:length(mw.display)
        if mw.display[i] == a
            mw.display[i] = b
        end
    end
end

function OCT(mw)
    value = getValue(mw.display)
    mw.display = reverse(digits(parse(Int, string(value, base=8))))
end

function bksp(mw)
    if length(mw.display) > 1
        pop!(mw.display)
    else
        mw.display = [0]
    end
end

function getValue(disp)
    return foldl((n, i) -> 10n + i, disp)
end