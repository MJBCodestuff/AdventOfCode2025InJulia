const testing = false
inputFile = testing ? open("exampleinput", "r") : open("puzzleinput", "r")

input = [x for x in eachline(inputFile)]
ingredients = [parse(Int64, x) for x in @view input[(findfirst(x->x=="", input)+1):end]]
ranges = [(parse(Int64, reduce(string, x[1:(findfirst('-', x)-1)]))):(parse(Int64, reduce(string, x[(findfirst('-', x)+1):lastindex(x)]))) for x in view(input, 1:(findfirst(x->x=="", input)-1))]

function find_fresh(ingredients, ranges)
    fresh_ingredients = []
    for ingredient in ingredients
        if !isempty(filter(x -> ingredient ∈ x, ranges))
            push!(fresh_ingredients, ingredient)
        end
    end
    return fresh_ingredients
end

println(length(find_fresh(ingredients, ranges)))