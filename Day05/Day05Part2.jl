const TESTING = parse(Bool, ARGS[1])
const INPUT_FILE = TESTING ? open("exampleinput", "r") : open("/Users/Mac/Projects/Julia/AdventOfCode2025/Day05/puzzleinput", "r")
const INPUT = [x for x in eachline(INPUT_FILE)]




#=. Bugger this for a game of soldiers, need to think about an algorithm that doesn't actually fill up 16 bloody gb of ram
function get_all_ingredients(input)
    ranges = [(parse(Int64, reduce(string, x[1:(findfirst('-', x)-1)]))):(parse(Int64, reduce(string, x[(findfirst('-', x)+1):lastindex(x)]))) for x in view(input, 1:(findfirst(x->x=="", input)-1))]
    return Set(reduce(vcat, [collect(x) for x in ranges]))
end
=#


function get_amount_of_fresh_ingredients(input)
    ranges = sort([(parse(Int, reduce(string, x[1:(findfirst('-', x)-1)]))):(parse(Int, reduce(string, x[(findfirst('-', x)+1):lastindex(x)])))
                   for x in view(input, 1:(findfirst(x->x=="", input)-1))], by=first)
    nr_of_ingredients = 0
    current_min = typemin(Int)
    # bloody hell, this took way longer than it should have and it's so simple
    for range in ranges
        start, stop = first(range), last(range)
        if start > current_min
            nr_of_ingredients += stop - start + 1
            current_min = stop
        elseif stop > current_min
            nr_of_ingredients += stop - current_min
            current_min = stop
        end
    end
    return nr_of_ingredients
end

println(get_amount_of_fresh_ingredients(INPUT))