const testing = false
zeroCounter = 0
testing ? inputFile = open("exampleInput", "r") : inputFile = open("puzzleInput", "r")
input = readlines(inputFile)
close(inputFile)
current_value = 50
#=
for line in input
    sign, number... = line
    number = parse(Int64, number)
    prevVal = current_value
    if sign == 'R'
        global current_value += number
    else
        global current_value -= number
    end
    new_value = mod(current_value, 0:99)
    if new_value != current_value # mod changing value => passed over 0 or hit 0 from negative
        global zeroCounter += floor(Int64, abs(current_value - new_value) / 100)
        if prevVal == 0 && new_value != 0
            global zeroCounter -= 1
        end
        println("$new_value - $current_value - $zeroCounter")
    elseif new_value == 0 # approaching 0 from positive value without mod needed 
        global zeroCounter += 1
        println("Hit from right - $zeroCounter")
    end
    current_value = new_value
end
println(zeroCounter)

=#

# iterative approach - not exactly elegant but it'll do for now until I think of something better
for line in input
    sign, number... = line
    number = parse(Int64, number)
    if sign == 'R'
        for i in 1:number
            global current_value = mod(current_value += 1, 0:99)
            if current_value == 0
                global zeroCounter += 1
            end
        end
    else
        for i in 1:number
            global current_value = mod(current_value -= 1, 0:99)
            if current_value == 0
                global zeroCounter += 1
            end
        end
    end
end
println(zeroCounter)