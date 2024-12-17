#!/bin/julia

#=
https://adventofcode.com/2024/day/13
=#


function readInput(inputFile::String)
	f = open(inputFile,"r")
	machinesRaw::Vector{String} = split(read(f,String),"\n\n")
	close(f)
	machines::Vector{Dict{String,Vector{Int}}} = []
	for mR in machinesRaw
		m = Dict{String,Vector{Int}}()
		mRsplit = split(mR,"\n")
		m["ButtonA"] = map(x->parse(Int,x),split(mRsplit[1][13:end],", Y+"))
		m["ButtonB"] = map(x->parse(Int,x),split(mRsplit[2][13:end],", Y+"))
		m["Prize"] = map(x->parse(Int,x),split(mRsplit[3][10:end],", Y="))
		push!(machines,m)
	end
	return machines
end


function calcButtonPresses(m::Dict{String,Vector{Int}},part2::Bool)
	#@warn "xP",m["Prize"][1],"yP",m["Prize"][2],"xA",m["ButtonA"][1],"xB",m["ButtonB"][1],"yA",m["ButtonA"][2],"yB",m["ButtonB"][2]
	part2 ? (m["Prize"][1]+=10000000000000;m["Prize"][2]+=10000000000000) : nothing
	n::Int = (m["Prize"][1]*m["ButtonB"][2] - m["Prize"][2]*m["ButtonB"][1])/
		(m["ButtonB"][2]*m["ButtonA"][1] - m["ButtonA"][2]*m["ButtonB"][1])
	m::Int = (m["Prize"][2]-n*m["ButtonA"][2])/m["ButtonB"][2]
	return n,m
end


function getTokensNum(machines::Vector{Dict{String,Vector{Int}}},part2::Bool)::Int
	tokensNum::Int = 0
	for m in machines
		try
			pA,pB = calcButtonPresses(m,part2)
			tokensNum += pA*3 + pB
		catch e
			continue
		end
	end
	return tokensNum
end


function main()

	machinesTest = readInput("input/day13InputTest")
	@warn machinesTest
	machines = readInput("input/day13Input")

	@info "Part 1"
	tokensNumTest::Int = getTokensNum(machinesTest,false)
	println("(test input) smallest number of tokens: $tokensNumTest")
	@assert tokensNumTest == 480
	@time begin
	tokensNum::Int = getTokensNum(machines,false)
	println("smallest number of tokens: $tokensNum")
	@assert tokensNum == 31065
	end

	@info "Part 2"
	@time begin
	tokensNum = getTokensNum(machines,true)
	println("smallest number of tokens: $tokensNum")
	@assert tokensNum == 93866170395343
	end

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
