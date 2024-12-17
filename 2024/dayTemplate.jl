#!/bin/julia

#=
https://adventofcode.com/2024/day/X
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
end


function main()

	 = readInput("input/dayXXInputTest")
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
