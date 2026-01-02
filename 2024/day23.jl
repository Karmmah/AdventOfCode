#!/bin/julia

#=
https://adventofcode.com/2024/day/23

only input read implemented
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	connections::Vector{Vector{String}} = []
	for l in lines
		push!(connections,map(x->String(x),split(l,"-")))
	end
	return connections
end


function getSets(connections::Vector{Vector{String}})
	sets::Vector{Vector{String}} = []
	return sets
end


function main()

	connectionsTest::Vector{Vector{String}} = readInput("input/day23InputTest")
	# = readInput("input/day23Input")

	@info "Part 1"
	partiesTest = getSets(connectionsTest)
	println("(test input)")
	#@assert  == -1
	#@time begin
	#
	#println("")
	#@assert  == -1
	#end

	#@info "Part 2"
	#
	#println("(test input)")
	#@assert  == -1
	#@time begin
	#
	#println("")
	#@assert  == -1
	#end

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
