mapData = map(collect, readlines("input.txt"))

function numSquares(MapData, i, j)
    localSquares = 0
    maxSquareSize = min(length(MapData)-i, length(MapData[1])-j)
    
    for k in 1:maxSquareSize
        if MapData[i][j+k] == '#' && MapData[i+k][j] == '#' && MapData[i+k][j+k] == '#'
            localSquares += 1
        end
    end
    return localSquares
end

totalSquares = 0
for i in 1:length(mapData)-1
    for j in 1:length(mapData[1])-1
        if mapData[i][j] == '#'
            global totalSquares += numSquares(mapData, i, j)
        end
    end
end

println(totalSquares)
