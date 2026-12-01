const testing = false
inputfile = testing ? open("exampleInput", "r") : open("puzzleInput", "r")
input = split(read(inputfile, String), ',')
close(inputfile)

# NOTE performance critical code should always be in a function in Julia, massively better performance
function calculate_sum_of_invalids(input)
    sum_of_invalid = 0
    for range in input
        start, stop = parse.(Int64, split(range, '-'))
        numbers = start:1:stop
        for nr in numbers
            nr_digits = digits(nr)
            #every combination up to half is potential repeat if its length cleanly divides the length of the number
            potentialSequences = [nr_digits[1:x] for x in 1:(length(nr_digits)÷2) if length(nr_digits) ÷ x == length(nr_digits) / x]
            for sequence in potentialSequences
                if nr_digits == repeat(sequence, (length(nr_digits) ÷ length(sequence)))
                    sum_of_invalid += nr
                    break
                end
            end
        end
    end
    return sum_of_invalid
end


println(calculate_sum_of_invalids(input))



