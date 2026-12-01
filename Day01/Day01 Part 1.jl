const testing = false
zeroCounter = 0
testing ? inputFile = open("exampleInput", "r") : inputFile = open("puzzleInput", "r")
input = readlines(inputFile)
close(inputFile)
current_value = 50
for line in input
    sign, number... = line
    number = parse(Int64, number)
    if sign == 'R'
        global current_value += number
    else
        global current_value -= number
    end
    current_value = mod(current_value, 0:99)
    (current_value == 0) && (global zeroCounter += 1)
end
println(zeroCounter)