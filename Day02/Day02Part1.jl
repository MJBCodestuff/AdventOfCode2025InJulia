const testing = false
inputfile = testing ? open("exampleInput", "r") : open("puzzleInput", "r")
input = split(read(inputfile, String), ',')
close(inputfile)
sum_of_invalid = 0
for range in input
    start, stop = parse.(Int64, split(range, '-'))
    numbers = start:1:stop
    for nr in numbers
        nr_digits = digits(nr)
        if length(nr_digits) & 1 == 0 # only even numbered lengths can be invalid
            part1 = nr_digits[1:(length(nr_digits)÷2)]
            part2 = nr_digits[((length(nr_digits)÷2)+1):lastindex(nr_digits)]
            if part1 == part2
                global sum_of_invalid += nr
            end
        end
    end
end
println(sum_of_invalid)