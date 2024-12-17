#!/bin/julia

#=
https://adventofcode.com/2024/day/11

unfinished part 2
apparently memoization is needed, otherwise it runs forever
=#


function readInput(inputFile::String)::Vector{Int}
	f = open(inputFile,"r")
	stones::Vector{Int} = map(
		x->parse(Int,x),
		split(readline(f)," ")
		)
	close(f)
	return stones
end


function blink(stones::Vector{Int})
	newStones::Vector{Int} = []
	for s in stones
		if s == 0
			push!(newStones,1)
		elseif length(digits(s))%2 == 0
			push!(newStones,parse(Int,join(reverse(digits(s))[1:Int(length(digits(s))/2)])))
			push!(newStones,parse(Int,join(reverse(digits(s))[Int(length(digits(s))/2)+1:end])))
		else
			push!(newStones,s*2024)
		end
	end
	return newStones
end


function getBlinkedStones(stones::Vector{Int})::Vector{Int}
	numOfStones::Int = 0
	#for i=1 : 25
	for i=1 : 25
	#for i=1 : 6
		stones = blink(stones)
		#@warn i,length(stones),stones
	end
	return stones
end


#function getBlinkedStonesLarge(stones::Vector{Int})
#	numOfStones::Int = 0
#	stones = getBlinkedStones(stones)
#	@warn "len stones",length(stones)
#	#with larger stones lists, split into new lists and blink 25 times, then combine them
#	blockLength::Int = 30
#	for i=1 : blockLength : length(stones)
#		i+blockLength>length(stones) ? endIndex1=length(stones) : endIndex1=i+blockLength-1
#		@warn "i",i,endIndex1
#		newStones = getBlinkedStones(stones[i:endIndex1])
#		@warn "i:$i length(newStones):$(length(newStones))"
#		for j=1 : blockLength : length(newStones)
#			j+blockLength>length(stones) ? endIndex2=length(stones) : endIndex2=j+blockLength-1
#			@warn j,endIndex2
#			numOfStones += length(getBlinkedStones(newStones[j:endIndex2]))
#		end
#	end
#	return numOfStones
#end


function main()

	stonesTest::Vector{Int} = readInput("input/day11InputTest")
	@warn "stonesTest",stonesTest
	stones::Vector{Int} = readInput("input/day11Input")

	#@info "Part 1"
	#numOfStonesTest::Int = length(getBlinkedStones(stonesTest))
	#println("(test input) number of stones: $numOfStonesTest")
	#@assert numOfStonesTest == 55312
	#@time begin
	#numOfStones::Int = length(getBlinkedStones(stones))
	#println("number of stones: $numOfStones")
	#@assert numOfStones == 183484
	#end

	@info "Part 2"
	@time begin
	numOfStones = getBlinkedStonesLarge(stonesTest)
	#numOfStones = length(getBlinkedStonesLarge(stones))
	println("number of stones: $numOfStones")
	#@assert numOfStones == -1
	end

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
