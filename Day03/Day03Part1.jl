const testing = false
inputFile = testing ? open("exampleinput", "r") : open("puzzleinput", "r")
input = [parse.(Int8, collect(line)) for line in eachline(inputFile)]
maximum_joltage = 0

for bank in input
    firstDigit = maximum(bank[1:(length(bank)-1)])
    index = findfirst(x -> x==firstDigit, bank)
    secondDigit = maximum(bank[(index+1):lastindex(bank)])
    global maximum_joltage += 10*firstDigit+secondDigit
end
println(maximum_joltage)