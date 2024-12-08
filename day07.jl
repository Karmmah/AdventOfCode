#!/bin/julia

#=
https://adventofcode.com/2024/day/7
=#


function readInput(inputFile::String)::Vector{Vector{Int}}
	f = open(inputFile,"r")
	lines::Vector{String} = readlines(f)
	close(f)
	equations::Vector{Vector{Int}} = []
	function getValues(line::String)
		return map(sp->parse(Int,sp),(sp=split(line," ");sp[1]=sp[1][1:end-1];sp))
	end
	map(l->push!(equations,getValues(l)),lines)
	return equations
end


function checkEq(eq::Vector{Int},withConCat::Bool)::Bool
	function calcEq(eq::Vector{Int},operators::Vector{Int},withConCat::Bool)::Int
		res::Int = eq[2]
		for (i,op) in enumerate(operators)
			if op == 0 #+
				res += eq[i+2]
			elseif op ==1 #*
				res *= eq[i+2]
			else #op==2 ||
				res = parse(Int,string(res)*string(eq[i+2]))
			end
		end
		return res
	end
	#operators::String = "+"^(length(eq)-2) #string from char repeated n times
	opInt::Int = 0
	#withConCat ? opInt=3^(length(eq)-2)-1 : opInt=2^(length(eq)-2)-1
	operators = Vector{Int}(undef,length(eq)-2)
	#while opInt >= 0
	while opInt < (withConCat ? 3^(length(eq)-2) : 2^(length(eq)-2))
		withConCat==true ? operators=digits(opInt,base=3,pad=length(eq)-2) : operators=digits(opInt,base=2,pad=length(eq)-2)
		#calcEq(eq,operators,withConCat)==eq[1] ? (return true) : opInt -= 1
		calcEq(eq,operators,withConCat)==eq[1] ? (return true) : opInt += 1
	end
	return false
end


function calcTotCalRes(equations::Vector{Vector{Int}},withConCat::Bool)::Int
	totCalRes::Int = 0
	for e in equations
		c = checkEq(e,withConCat)
		c ? totCalRes+=e[1] : nothing
	end
	return totCalRes
end


function main()

	@info "Part 1"
	inputFileTest::String = "day07InputTest"
	equationsTest::Vector{Vector{Int}} = readInput(inputFileTest)
	totCalResTest::Int = calcTotCalRes(equationsTest,false)
	println("(test input) total calibration result: $totCalResTest")
	@assert totCalResTest == 3749
	inputFile::String = "day07Input"
	equations::Vector{Vector{Int}} = readInput(inputFile)
	totCalRes::Int = calcTotCalRes(equations,false)
	println("(test input) total calibration result: $totCalRes")
	#wrong answers: 737026386135(low)
	@assert totCalRes == 42283209483350

	@info "Part 2"
	inputFileTest = "day07InputTest"
	equationsTest = readInput(inputFileTest)
	#equationsTest = [[192,17,8,14]]
	totCalResTest = calcTotCalRes(equationsTest,true)
	println("(test input) total calibration result: $totCalResTest")
	@assert totCalResTest == 11387
	inputFile = "day07Input"
	equations = readInput(inputFile)
	totCalRes = calcTotCalRes(equations,true)
	println("total calibration result: $totCalRes")
	#wrong answers: 495347104989714(low)
	@assert totCalResTest == 1026766857276279

end


if abspath(PROGRAM_FILE) == @__FILE__
	main()
end
