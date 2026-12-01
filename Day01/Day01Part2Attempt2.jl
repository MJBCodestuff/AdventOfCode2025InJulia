const testing = false
zeroCounter = 0
testing ? inputFile = open("exampleInput", "r") : inputFile = open("puzzleInput", "r")
input = readlines(inputFile)
close(inputFile)
current_position = 50

for line in input
    sign, number... = line
    number = parse(Int64, number)
    if sign == 'R'
        #easy case, when moving right we just have to divide by 100 to get the amount of 0 hits
        new_value = current_position + number
        global zeroCounter += floor(new_value ÷ 100)
        global current_position = mod(new_value, 100)
    else
        global zeroCounter += begin
            x = fld((current_position - number - 1), 100) # -1 is needed to accurately describe landing on 0
            y = current_position == 0 ? -1 : 0 # if we start at 0 we need to discard one hit
            abs(x-y)
        end
        global current_position = mod(current_position - number, 100)
    end
end
println(zeroCounter)