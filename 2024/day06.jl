#!/bin/julia

#=
https://adventofcode.com/2024/day/6

WARNING: Horrible code today
puzzle rating: 1/10
=#

using Printf


function readMap(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	map = Matrix{String}(undef,length(lines[1]),length(lines))
	for (i,l) in enumerate(lines)
		map[i,:] = split(l,"")
	end
	return map
end


function getStartingPos(map::Matrix{String})::Vector{Int}
	for l=1 : size(map)[1]
		for c=1 : size(map)[2]
			map[l,c]=="^" ? (return [l,c]) : nothing
		end
	end
	throw(ErrorException("no starting position found"))
end


function printMap(map::Matrix{String},startingPos::Vector{Int})
	for l=1 : size(map)[1]
		for c=1 : size(map)[2]
			print(map[l,c])
		end
		print("\n")
	end
end


function printPathIndexes(pathIndexes::Matrix{Int})
	for l=1 : size(pathIndexes)[1]
		for c=1 : size(pathIndexes)[2]
			@printf "%4d" pathIndexes[l,c]
		end
		print("\n")
	end
end


function tracePath(map::Matrix{String},startingPos::Vector{Int})
	visitedPosNum::Int = 1 #number of visited positions, including start positon
	pathIndexes::Matrix{Int} = zeros(size(map))
	currL::Int,currC::Int = startingPos[1],startingPos[2] #L:line,C:column
	orientation::Int = 0 #north:0, east:90, south:180, west:270
	step::Int = 1; pathIndexes[currL,currC] = step
	while currC!=1 && currC!=size(map)[2] && currL!=1 && currL!=size(map)[1]
		step >= 1e4 ? throw(ErrorException("probably inside loop")) : nothing
		if orientation%360==0 #north
			map[currL-1,currC]=="#" ? (orientation+=90;map[currL,currC]="+";continue) : nothing
			currL -= 1; step+=1; pathIndexes[currL,currC]==0 ? pathIndexes[currL,currC]=step : nothing
		elseif orientation%360==90 #east
			map[currL,currC+1]=="#" ? (orientation+=90;map[currL,currC]="+";continue) : nothing
			currC += 1; step+=1; pathIndexes[currL,currC]==0 ? pathIndexes[currL,currC]=step : nothing
		elseif orientation%360==180 #south
			map[currL+1,currC]=="#" ? (orientation+=90;map[currL,currC]="+";continue) : nothing
			currL += 1; step+=1; pathIndexes[currL,currC]==0 ? pathIndexes[currL,currC]=step : nothing
		else #orientation==270 west
			map[currL,currC-1]=="#" ? (orientation+=90;map[currL,currC]="+";continue) : nothing
			currC -= 1; step+=1; pathIndexes[currL,currC]==0 ? pathIndexes[currL,currC]=step : nothing
		end
		if orientation%360 in [0,180] #north,south
			if map[currL,currC] in ["|","+","^"]
				continue
			elseif map[currL,currC] == "-"
				map[currL,currC] = "+"
			else
				map[currL,currC] = "|"; visitedPosNum+=1
			end
		else #east,west
			if map[currL,currC] in ["-","+","^"]
				continue
			elseif map[currL,currC] == "|"
				map[currL,currC] = "+"
			else
				map[currL,currC] = "-"; visitedPosNum+=1
			end
		end
	end
	return map,visitedPosNum,pathIndexes
end


function countObstructionPossibilites(map::Matrix{String},startingPos::Vector{Int},pathIndexes::Matrix{Int})
	obsPos::Matrix{Bool} = zeros(size(map))
	currL::Int, currC::Int = startingPos[1],startingPos[2]
	orientation::Int = 0 #0:north, 90:east, 180:south, 270:west
	while currL>1 && currL<size(map)[1] && currC>1 && currC<size(map)[2]
		orientation%360==0 && map[currL-1,currC]=="#" ? (orientation+=90;continue) : nothing
		orientation%360==90 && map[currL,currC+1]=="#" ? (orientation+=90;continue) : nothing
		orientation%360==180 && map[currL+1,currC]=="#" ? (orientation+=90;continue) : nothing
		orientation%360==270 && map[currL,currC-1]=="#" ? (orientation+=90;continue) : nothing
		#set new obstacle on map
		mapCopy::Matrix{String} = copy(map)
		orientation%360==  0 && mapCopy[currL-1,currC]!="^" ? mapCopy[currL-1,currC]="#" : nothing
		orientation%360== 90 && mapCopy[currL,currC+1]!="^" ? mapCopy[currL,currC+1]="#" : nothing
		orientation%360==180 && mapCopy[currL+1,currC]!="^" ? mapCopy[currL+1,currC]="#" : nothing
		orientation%360==270 && mapCopy[currL,currC-1]!="^" ? mapCopy[currL,currC-1]="#" : nothing
		#evaluate modified map from starting pos; if eval doesnt stop after n steps, count it as a loop
		try
			tracePath(mapCopy,startingPos)
		catch e
			orientation%360==  0 ? obsPos[currL-1,currC]=1 : nothing
			orientation%360== 90 ? obsPos[currL,currC+1]=1 : nothing
			orientation%360==180 ? obsPos[currL+1,currC]=1 : nothing
			orientation%360==270 ? obsPos[currL,currC-1]=1 : nothing
		end
		orientation%360==  0 ? currL-=1 : nothing
		orientation%360== 90 ? currC+=1 : nothing
		orientation%360==180 ? currL+=1 : nothing
		orientation%360==270 ? currC-=1 : nothing
	end
	return sum(obsPos)
end


function main()

	@info "reading inputs"
	mapTest::Matrix{String} = readMap("input/day06InputTest")
	startingPosTest::Vector{Int} = getStartingPos(mapTest)
	map::Matrix{String} = readMap("input/day06Input")
	startingPos::Vector{Int} = getStartingPos(map)

	@info "Part 1"
	mapTest,visitedPosNumTest::Int,pathIndexesTest::Matrix{Int} = tracePath(mapTest,startingPosTest)
	#printPathIndexes(pathIndexesTest)
	#printMap(mapTest,startingPosTest)
	@info "(test input) visited positions: $visitedPosNumTest"
	@assert visitedPosNumTest==41
	map,visitedPosNum,pathIndexes::Matrix{Int} = tracePath(map,startingPos)
	#printMap(mapTest,startingPosTest)
	println("visited positions: $visitedPosNum")
	@assert visitedPosNum==4789

	@info "Part 2"
	obsPosCountTest::Int = countObstructionPossibilites(mapTest,startingPosTest,pathIndexesTest)
	@info "(test input) number of obstruction possibilites:", obsPosCountTest
	@assert obsPosCountTest == 6
	obsPosCount::Int = countObstructionPossibilites(map,startingPos,pathIndexes)
	println("number of obstruction possibilites:", obsPosCount)
	@assert obsPosCount == 1304

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
