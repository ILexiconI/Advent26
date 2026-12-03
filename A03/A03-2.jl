mapData = map(collect, readlines("input.txt"))

function numSquares(MapData, i, j)
    localSquares = 0
    maxSquareSize = min(length(MapData)-i, length(MapData[1])-j)
    
    for k in 1:maxSquareSize
        for l in 0:k-1
            if MapData[i+l][j] == '#' && MapData[i][j+k-l] == '#' && MapData[i+k][j+l] == '#' && MapData[i+k-l][j+k] == '#'
                localSquares += 1
            end
        end
    end
    return localSquares
end

totalSquares = 0
for i in 1:length(mapData)-1
    for j in 1:length(mapData[1])-1
        global totalSquares += numSquares(mapData, i, j)
    end
end

println(totalSquares)
