#!/bin/julia

#=
https://adventofcode.com/2024/day/10
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	topoMap = Matrix{Int}(undef,length(lines),length(lines[1]))
	for (i,l) in enumerate(lines)
		topoMap[i,:] = map(
			x->parse(Int,x),
			collect(l)
			)
	end
	return topoMap
end


function getTrailheads(topoMap::Matrix{Int})
	trailheads::Vector{Vector{Int}} = []
	for (i,r) in enumerate(eachrow(topoMap))
		for (j,c) in enumerate(r)
			c==0 ? push!(trailheads,[i,j]) : nothing
		end
	end
	return trailheads
end


function getReachablePeaks(topoMap::Matrix{Int},trailheads::Vector{Vector{Int}})
	reachablePeaks = Dict{Int,Vector{Vector{Int}}}()
	function getPossibleMoves(topoMap::Matrix{Int},pos::Vector{Int})
		possibleMoves::Vector{Vector{Int}} = []
		pos[1]-1 in 1:size(topoMap)[1] && topoMap[pos[1]-1,pos[2]]==topoMap[pos[1],pos[2]]+1 ? push!(possibleMoves,[pos[1]-1,pos[2]]) : nothing #up?
		pos[1]+1 in 1:size(topoMap)[1] && topoMap[pos[1]+1,pos[2]]==topoMap[pos[1],pos[2]]+1 ? push!(possibleMoves,[pos[1]+1,pos[2]]) : nothing #down?
		pos[2]-1 in 1:size(topoMap)[2] && topoMap[pos[1],pos[2]-1]==topoMap[pos[1],pos[2]]+1 ? push!(possibleMoves,[pos[1],pos[2]-1]) : nothing #left?
		pos[2]+1 in 1:size(topoMap)[2] && topoMap[pos[1],pos[2]+1]==topoMap[pos[1],pos[2]]+1 ? push!(possibleMoves,[pos[1],pos[2]+1]) : nothing #right?
		return possibleMoves
	end
	function walkPossMoves(topoMap::Matrix{Int},pos::Vector{Int},reachedPeaks::Matrix{Bool},trailId::Int)
		possMoves::Vector{Vector{Int}} = getPossibleMoves(topoMap,pos)
		for m in possMoves
			if topoMap[m[1],m[2]]==9
				reachedPeaks[m[1],m[2]]=1
				trailId += 1
				continue
			end
			reachedPeaks,trailId = walkPossMoves(topoMap,m,reachedPeaks,trailId)
		end
		return reachedPeaks, trailId
	end
	peaksScore::Int = 0; trailsScore::Int = 0
	trailId::Int = 0
	for (i,t) in enumerate(trailheads)
		if !haskey(reachablePeaks,i); reachablePeaks[i]=[]; end
		reachedPeaks::Matrix{Bool} = zeros(size(topoMap))
		trailId = 0
		reachedPeaks,trailId = walkPossMoves(topoMap,t,reachedPeaks,trailId)
		trailPeaksScore = sum(reachedPeaks)
		peaksScore += trailPeaksScore
		trailsScore += trailId
	end
	return peaksScore,trailsScore
end #getReachablePeaks


function main()

	topoMapTest::Matrix{Int} = readInput("input/day10InputTest")
	trailheadsTest::Vector{Vector{Int}} = getTrailheads(topoMapTest)
	topoMap::Matrix{Int} = readInput("input/day10Input")
	trailheads::Vector{Vector{Int}} = getTrailheads(topoMap)

	@info "Part 1"
	reachablePeaksTest = getReachablePeaks(topoMapTest,trailheadsTest)[1]
	println("(test input) reachable peaks: $reachablePeaksTest")
	@assert reachablePeaksTest == 36
	@time begin
	reachablePeaks = getReachablePeaks(topoMap,trailheads)[1]
	println("reachable peaks: ",reachablePeaks)
	@assert reachablePeaks == 667
	end

	@info "Part 2"
	trailsScoreTest::Int = getReachablePeaks(topoMapTest,trailheadsTest)[2]
	println("(test input) trails score: $trailsScoreTest")
	@assert trailsScoreTest == 81
	@time begin
	trailsScore::Int = getReachablePeaks(topoMap,trailheads)[2]
	println("trails score: $trailsScore")
	@assert trailsScore == 1344
	end

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
