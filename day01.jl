#!/bin/julia

#=
https://adventofcode.com/2024/day/1
=#


function readLists(inputFile::String)
	list1::Vector{Int} = []
	list2::Vector{Int} = []
	f = open(inputFile,"r")
	inputLines::Vector{String} = split(read(f,String),"\n")
	for line in inputLines
		if line == ""
			continue
		end
		valuesStr::Vector{String} = split(line,"   ")
		push!(list1,parse(Int,valuesStr[1]))
		push!(list2,parse(Int,valuesStr[2]))
	end
	close(f)
	return list1, list2
end


function calcTotalDistance(list1::Vector{Int},list2::Vector{Int})::Int
	@info "calculating total distance between lists in $inputFile"
	list1 = sort(list1); list2 = sort(list2)
	totalDistance::Int = 0
	for i=1 : length(list1)
		totalDistance += abs(list1[i]-list2[i])
	end
	return totalDistance
end


function calcSimilarityScore(list1::Vector{Int},list2::Vector{Int})::Int
	return fullcalcSimilarityScore(list1,list2)[1]
end


function fullcalcSimilarityScore(list1::Vector{Int},list2::Vector{Int})
	similarityScore::Int = 0
	counts = Dict{Int,Int}()
	for entry in list1
		if haskey(counts,entry)
			similarityScore += entry * counts[entry]
		else
			count::Int = 0
			for entry2 in list2
				if entry2 == entry
					count += 1
				end
			end
			counts[entry] = count
			similarityScore += entry * count
		end
	end
	return similarityScore, counts
end


function main(inputFile::String)
	list1::Vector{Int}, list2::Vector{Int} = readLists(inputFile)
	totalDistance::Int = calcTotalDistance(list1,list2)
	println("total distance between lists in $inputFile: $totalDistance")
	similarityScore::Int, counts::Dict{Int,Int} = fullcalcSimilarityScore(list1,list2)
	println("similarity score between lists in $inputFile: $similarityScore")
	#plotting
	#p = plotly(
	#	window_title="AoC24 Day 01 lists plot",
	#	)
	@info "plotting counts"
	bar(collect(Int,keys(counts)),collect(Int,values(counts)))
	#scatter(list1,list2)
	xdat,ydat = [],[]
	for key in keys(counts)
		if counts[key] > 0
			push!(xdat,key)
			push!(ydat,counts[key])
		end
	end
	scatter!(xdat,ydat,markercolor=:red)
	@info "showing gui"
	gui()
end


if abspath(PROGRAM_FILE) == @__FILE__
	using Plots
	#inputFile::String = "input/day01InputTest"
	inputFile::String = "input/day01Input"
	main(inputFile)
end

##inputFile::String = "day01InputTest"
#inputFile::String = "day01Input"
#(abspath(PROGRAM_FILE)==@__FILE__) && main(inputFile)
