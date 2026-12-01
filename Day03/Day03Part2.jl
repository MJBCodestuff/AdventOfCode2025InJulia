const testing = false
inputFile = testing ? open("exampleinput", "r") : open("puzzleinput", "r")
input = [parse.(Int8, collect(line)) for line in eachline(inputFile)]
close(inputFile)
maximum_joltage::Int128 = 0

for bank in input
    digits::Vector{Int8} = []
    previndex = 0
    for i = 1:12
        # find index of last found digit in new search area and add last index to get index from start
        previndex = i > 1 ? findfirst(x -> x == digits[i-1], bank[(previndex+1):length(bank)])+previndex : 0
        push!(digits, maximum(bank[(previndex+1):(length(bank)-(12-i))]))
    end
    global maximum_joltage += parse(Int64, reduce(string, digits))

end
println(maximum_joltage)