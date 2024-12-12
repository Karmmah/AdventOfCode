#!/bin/julia

#=
https://adventofcode.com/2024/day/12

both parts not working
apparently flood fill is the way to go, but no idea
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	garden = Matrix{Char}(undef,length(lines),length(lines[1]))
	for (i,l) in enumerate(lines)
		garden[i,:] = collect(l)
	end
	return garden
end


function calcTotalPrice(garden::Matrix{Char})::Int
	regionIndex = Dict{Char,Vector{Int}}() #region name and [area,perimeter]
	for r=1 : size(garden)[1]
		for c=1 : size(garden)[2]
			currReg::Char = garden[r,c]
			#!haskey(regionIndex,currReg) ? regionIndex[currReg]::Vector{Int}=zeros(2) : nothing
			if !haskey(regionIndex,currReg); regionIndex[currReg]=zeros(2);end
			regionIndex[currReg][1] += 1 #add one to area of region
			#calc perimeter
			if r==1 || garden[r-1,c]!=currReg; regionIndex[currReg][2]+=1;end #up
			if r==size(garden)[1] || garden[r+1,c]!=currReg; regionIndex[currReg][2]+=1;end #down
			if c==1 || garden[r,c-1]!=currReg; regionIndex[currReg][2]+=1;end #left
			if c==size(garden)[2] || garden[r,c+1]!=currReg; regionIndex[currReg][2]+=1;end #right
		end
	end
	totalPrice::Int = 0
	for k in keys(regionIndex)
		@warn k,regionIndex[k][1],regionIndex[k][2]
		totalPrice += regionIndex[k][1]*regionIndex[k][2]
	end
	return totalPrice
end


function main()

	gardenTest::Matrix{Char} = readInput("input/day12InputTest")
	@warn "gardenTest",gardenTest
	#garden::Matrix{Char} = readInput("input/day12Input")

	@info "Part 1"
	totalPriceTest::Int = calcTotalPrice(gardenTest)
	println("(test input) total price: $totalPriceTest")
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
