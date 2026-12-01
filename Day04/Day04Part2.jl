const testing = false
inputFile = testing ? open("exampleinput", "r") : open("puzzleinput", "r")
input = permutedims(reduce(hcat, [collect(x) for x in split(read(inputFile, String))]))


function accessible_rolls(input)
    accessible = 0
    converted_input = replace(input, '.' => 0, '@' => 1)
    removeable = []
    work_to_do = true
    while work_to_do
        for i in eachindex(converted_input[:, 1])
            for ii in eachindex(converted_input[i, :])
                x1 = i == 1 ? 0 : 1
                y1 = ii == 1 ? 0 : 1
                x2 = i == length(converted_input[:, 1]) ? 0 : 1
                y2 = ii == length(converted_input[1, :]) ? 0 : 1
                if converted_input[i, ii] == 1 && roll_counter(view(converted_input, CartesianIndex(i-x1, ii-y1):CartesianIndex(i+x2, ii+y2))) < 4
                    accessible += 1
                    push!(removeable, CartesianIndex(i, ii))
                end
            end
        end
        work_to_do = !isempty(removeable)
        for coordinate in removeable
            converted_input[coordinate] = 0
        end
        empty!(removeable)
    end
    return accessible
end

function roll_counter(area)
    return sum(area)-1
end

println(accessible_rolls(input))