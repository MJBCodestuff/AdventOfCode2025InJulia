const testing = false
inputfile = testing ? open("exampleInput", "r") : open("puzzleInput", "r")
input = split(read(inputfile, String), ',')
close(inputfile)

function calculate_sum_of_invalids(input)
    sum_of_invalids = 0
    for range in input
        start, stop = parse.(Int64, split(range, '-'))
        found = Set{Int64}()

        for length in ndigits(start):ndigits(stop)
            for possible_sequence in 1:(length÷2)
                length % possible_sequence == 0 | continue # can't be invalid if not evenly divisible
                #create a pattern that multiplied with a base sequence equals an invalid number
                pattern = (10 ^ length - 1) ÷ (10 ^ possible_sequence - 1)
                # create a range of sequences that multiplied with the pattern are in the range start:stop
                lo = max(10 ^ (p-1)), cld(start, pattern)
                hi = min(10 ^ p - 1, stop * pattern)
                for base in lo:hi
                    push!(found, base*pattern)
                end
            end
        end
        sum_of_invalids += sum(found; init=0)
    end
    return sum_of_invalids
end


@time println(calculate_sum_of_invalids(input))



