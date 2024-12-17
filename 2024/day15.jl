#!/bin/julia

#=
https://adventofcode.com/2024/day/15
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	input = read(f,String)
	close(f)
	parts = split(input,"\n\n")
	whLines::Vector{String} = split(parts[1],"\n")
	whMap = Matrix{Char}(undef,length(whLines),length(collect(whLines[1]))) #warehouse map
	for (i,l) in enumerate(split(parts[1],"\n"))
		whMap[i,:] = collect(l)
	end
	moves::Vector{Char} = collect(parts[2])
	return whMap, moves
end


function main()

	whMap::Matrix{Char},moves::Vector{Int} = readInput("input/day15InputTestSmall")
	@warn whMap
	@warn moves
	# = readInput("input/day15InputTestLarge")
	# = readInput("input/dayXXInput")

	@info "Part 1"
	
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
