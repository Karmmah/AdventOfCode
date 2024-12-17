#!/bin/julia

#=
https://adventofcode.com/2024/day/14
=#

const area = (103,101)
const areaTest = (7,11)


function readInput(inputFile::String)
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	robotPos::Vector{Vector{Int}} = []
	robotVel::Vector{Vector{Int}} = []
	for l in lines
		values::Vector{String} = split(l," v=")
		push!(robotPos,map(x->parse(Int,x),reverse(split(values[1][3:end],","))))
		push!(robotVel,map(x->parse(Int,x),reverse(split(values[2],","))))
	end
	return robotPos, robotVel
end


function moveRobots(robotPos::Vector{Vector{Int}},robotVel::Vector{Vector{Int}},test::Bool)
	areaSize = test ? areaTest : area
	for (i,r) in enumerate(robotPos)
		#x-direction
		if r[2] + robotVel[i][2] < 0 #wrapping left side
			robotPos[i][2] = areaSize[2] + (r[2]+robotVel[i][2])
		elseif r[2] + robotVel[i][2] >= areaSize[2] #wrapping right side
			robotPos[i][2] = (r[2]+robotVel[i][2]) % areaSize[2]
		else #simple move
			robotPos[i][2] += robotVel[i][2]
		end
		#y-direction
		if r[1] + robotVel[i][1] < 0 #wrapping left side
			robotPos[i][1] = areaSize[1] + (r[1]+robotVel[i][1])
		elseif r[1] + robotVel[i][1] >= areaSize[1] #wrapping right side
			robotPos[i][1] = (r[1]+robotVel[i][1]) % areaSize[1]
		else #simple move
			robotPos[i][1] += robotVel[i][1]
		end
	end
	return robotPos
end


function printPos(pos::Matrix{Int})
	for r in eachrow(pos)
		println(r)
	end
end


function getSafetyAfter(robotPos::Vector{Vector{Int}},robotVel::Vector{Vector{Int}},test::Bool)
	q1,q2,q3,q4 = 0,0,0,0
	areaSize = test ? areaTest : area
	xCutoff::Int = Int(ceil(areaSize[2]/2))-1 #separation of quadrants
	yCutoff::Int = Int(ceil(areaSize[1]/2))-1
	#move robots 100 seconds long
	for i=1 : 100
	#for i=1 : 5
		robotPos = moveRobots(robotPos,robotVel,test)
	end
	finalPos::Matrix{Int} = zeros(areaSize[1],areaSize[2])
	#calculate how many robots are in each quadrant
	for (i,r) in enumerate(robotPos)
		if r[2]<xCutoff && r[1]<yCutoff; q1+=1
		elseif r[2]>xCutoff && r[1]<yCutoff; q2+=1
		elseif r[2]<xCutoff && r[1]>yCutoff; q3+=1
		elseif r[2]>xCutoff && r[1]>yCutoff; q4+=1
		end
		finalPos[r[1]+1,r[2]+1] += 1
	end
	printPos(finalPos)
	#@warn "quadrants",q1,q2,q3,q4
	return q1*q2*q3*q4
end


function main()

	robotPosTest::Vector{Vector{Int}},robotVelTest::Vector{Vector{Int}} = readInput("input/day14InputTest")
	#robotPosTest = [[4,2]]; robotVelTest = [[-3,2]]
	robotPos::Vector{Vector{Int}},robotVel::Vector{Vector{Int}} = readInput("input/day14Input")

	@info "Part 1"
	safetyTest = getSafetyAfter(robotPosTest,robotVelTest,true)
	println("(test input) safety: $safetyTest")
	@assert safetyTest == 12
	@time begin
	safety::Int = getSafetyAfter(robotPos,robotVel,false)
	println("safety: $safety")
	#@assert  == -1
	end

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
