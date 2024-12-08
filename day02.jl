#!/bin/julia

#=
https://adventofcode.com/2024/day/2
=#


function readReports(inputFile)
	f = open(inputFile)
	reports::Vector{Vector{Int}} = []
	for line in readlines(f)
		if line == ""; continue; end
		push!(reports,map(x->parse(Int,x),split(line," ")))
	end
	close(f)
	return reports
end


function checkReport(rep)
	increasing::Bool = rep[end]>rep[1]
	#increasing::Bool = sum(rep)/length(rep)>rep[1]
	#increasing::Bool = sum(rep[1:Int(round(length(rep)/2))])/Int(round(length(rep/2))) < sum(rep[Int(round(length(rep)/2))+1:end])/(length(rep)-Int(round(length(rep/2))))
	safety::Bool = true
	increasing && rep[1]>rep[2] ? (return false) : nothing
	for i=2 : length(rep)
		if increasing
			rep[i]>rep[i-1] ? nothing : (safety=false;break)
			rep[i]-rep[i-1]<=3 ? nothing : (safety=false;break)
		else #decreasing
			rep[i]<rep[i-1] ? nothing : (safety=false;break)
			rep[i-1]-rep[i]<=3 ? nothing : (safety=false;break)
		end
	end
	return safety
end


function calcReportSafeties(reports::Vector{Vector{Int}})
	reportSafeties::Vector{Bool} = []
	for rep in reports
		safety::Bool= checkReport(rep)
		push!(reportSafeties,safety)
	end
	return reportSafeties
end


function calcReportSafetiesWithDampener(reports::Vector{Vector{Int}})
	reportSafeties::Vector{Bool}= calcReportSafeties(reports)
	for (i,rep) in enumerate(reports)
		reportSafeties[i]==1 ? continue : nothing #skip already safe reports
		#check every permutation of unsafe reports
		safety::Bool = false
		for j=1 : length(rep)
			newrep = copy(rep)
			splice!(newrep,j)
			safety = checkReport(newrep)
			safety ? break : nothing
		end
		safety ? reportSafeties[i] = safety : nothing
	end
	return reportSafeties
end


function main(inputFile::String,withDamper::Bool)
	reports::Vector{Vector{Int}} = readReports(inputFile)
	reportSafeties::Vector{Bool} = []
	unsafetyIndexes::Vector{Int} = []
	if withDamper == false
		reportSafeties = calcReportSafeties(reports)
	else
		reportSafeties = calcReportSafetiesWithDampener(reports)
	end
	return sum(reportSafeties), reportSafeties
end


if abspath(PROGRAM_FILE) == @__FILE__

	@info "Part 1"
	inputFile::String = "input/day02Input"
	sumSafeReports::Int,reportSafeties::Vector{Bool} = main(inputFile,false)
	try
		@assert sumSafeReports==442
	catch e
		@error e, sumSafeReports
	end
	println("number of safe reports: $(sumSafeReports)")

	@info "Part 2"
	#inputFile::String = "input/day02InputTest"
	#inputFile = "input/day02InputTestCustom"
	#sumSafeReports,reportSafeties = main(inputFile,true)
	#try
	#	@assert reportSafeties==[1,1,1,1,1,1,1,1,1,1]
	#catch e
	#	@error e, reportSafeties
	#end
	inputFile = "input/day02Input"
	sumSafeReports,reportSafeties = main(inputFile,true)
	try
		@assert sumSafeReports==493
	catch e
		@error e, sumSafeReports
	end
	println("number of safe reports: $(sumSafeReports)")

end
