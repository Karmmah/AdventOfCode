#!/usr/bin/env elixir

require Logger


defmodule PrintDep do

def readInput(filepath) do
	lines = filepath
		|> File.stream!()
		|> Stream.map(&String.trim/1)
		|> Stream.map(
			fn line ->
				cols = line |> String.graphemes()
				# add empty space left and right of the box area for access from outside
				["."] ++ cols ++ ["."]
			end
		)
		|> Enum.to_list()
	# add empty space top and bottom of the box area for access from outside
	firstLastLine = [List.duplicate(".", length(Enum.at(lines, 0)))]
	firstLastLine ++ lines ++ firstLastLine
end

def readInput2(filepath) do
	lines = filepath
		|> File.stream!()
		|> Stream.map(&String.trim/1)
		|> Stream.map(
			fn line ->
				cols = line
				|> String.graphemes()
				|> Enum.map(fn
					"@" -> 1
					"." -> 0
					end
				)
				# add empty space left and right of the box area for access from outside
				[0] ++ cols ++ [0]
			end
		)
		|> Enum.to_list()
	# add empty space top and bottom of the box area for access from outside
	firstLastLine = [List.duplicate(0, length(Enum.at(lines, 0)))]
	firstLastLine ++ lines ++ firstLastLine
end

def countRolls(grid) do
	gridWidth = length(Enum.at(grid, 0))
	gridHeight = length(grid)
	#Logger.debug "grid dimensions: #{gridWidth}x#{gridHeight}"
	0..length(grid)-1
	|> Enum.map(
		fn lineNr ->
			countColumns(grid, gridWidth, gridHeight, lineNr)
		end
	)
	|> Enum.sum()
end

def countColumns(grid, gridWidth, gridHeight, lineNr) do
	0..length(Enum.at(grid, 0))-1
	|> Enum.map(
		fn colNr ->
			elem = Enum.at(Enum.at(grid, lineNr), colNr)
			case elem do
				"@" -> countNeighbors(grid, gridWidth, gridHeight, lineNr, colNr)
				_ -> 0
			end
		end
	)
	|> Enum.sum()
end

def countNeighbors(grid, gridWidth, gridHeight, lineNr, colNr) do
	lineStart = if lineNr == 0, do: lineNr, else: lineNr-1
	lineEnd = if lineNr == gridHeight-1, do: lineNr, else: lineNr+1
	colStart = if colNr == 0, do: colNr, else: colNr-1
	colEnd = if colNr == gridWidth-1, do: colNr, else: colNr+1
	#Logger.debug "lineNr:#{lineNr} lineStart:#{lineStart} lineEnd:#{lineEnd} colNr:#{colNr} colStart:#{colStart} colEnd:#{colEnd}"
	sum = lineStart..lineEnd
		|> Enum.map(
			fn l ->
				colStart..colEnd
				|> Enum.map(
					fn c ->
						#Logger.debug "lineNr:#{lineNr} l:#{l} colNr:#{colNr} c:#{c} gridval:#{Enum.at(Enum.at(grid, l), c)}"
						case Enum.at(Enum.at(grid, l), c) do
							"@" when not (c == 0 and l == 0) -> 1
							_ -> 0
						end
					end
				)
				|> Enum.sum()
			end
		)
		|> Enum.sum()
	#Logger.debug "lineNr:#{lineNr} colNr:#{colNr} sum:#{sum}"
	case sum do
		# TODO why is -1 needed here? where is it counting one more than it should?
		sum when sum-1 < 4 ->
			#Logger.debug "accessible roll in line #{lineNr} and col #{colNr}"
			1
		_ -> 0
	end
end

def countRolls2(grid) do
	1..length(Enum.at(grid,0))-2
	|> Enum.map(
		fn lineNr ->
			1..length(grid)-2
			|> Enum.map(
				fn colNr ->
					case Enum.at(Enum.at(grid, lineNr), colNr) do
						1 ->
							case countNeighbors2(grid, lineNr, colNr) do
								c when c < 4 -> 1
								_ -> 0
							end
						0 -> 0
					end
				end
			)
			|> Enum.sum()
		end
	)
	|> Enum.sum()
end

def countRolls22(grid) do
	countAndRemoveRolls(grid, 0)
end

def countAndRemoveRolls(grid, sum) do
	case evalGrid(grid) do
		{newSum, newGrid} when newGrid == grid -> sum + newSum
		{newSum, newGrid} -> countAndRemoveRolls(newGrid, sum + newSum)
	end
end

def evalGrid(grid) do
	Logger.debug("grid: #{inspect(grid)}")
	gridSum = 0
	newGrid =
		1..length(Enum.at(grid,0))-2
		|> Enum.map(
			fn lineNr ->
				line = Enum.at(grid, lineNr)
				removables = 1..length(grid)-2
					|> Enum.map(
						fn colNr ->
							case Enum.at(line, colNr) do
								1 ->
									case countNeighbors2(grid, lineNr, colNr) do
										c when c < 4 -> 1
										_ -> 0
									end
								0 -> 0
							end
						end
					)
				{
					# sum of removed rolls
					Enum.sum(removables),
					# updated line
					[0] ++ removables ++ [0]
					|> Enum.zip(line)
					|> Enum.map(
						fn {x,y} ->
							y-x
						end
					)
				}
			end
		)
		|> Enum.reduce(
			[],
			fn {sum, updated_line}, gridAcc ->
				gridSum = gridSum + sum
				Logger.debug("current gridSum = #{gridSum}")
				gridAcc ++ [updated_line]
			end
		)
	firstLastLine = [List.duplicate(0, length(Enum.at(grid, 0)))]
	{gridSum, firstLastLine ++ newGrid ++ firstLastLine}
end

def countNeighbors2(grid, lineNr, colNr) do
	Enum.sum(
		(Enum.at(grid, lineNr-1) |> Enum.slice(colNr-1, 3))
		++
		(Enum.at(grid, lineNr) |> Enum.slice(colNr-1, 3))
		++
		(Enum.at(grid, lineNr+1) |> Enum.slice(colNr-1, 3))
	)-1
	# -1 since the current roll was counted
end

end # module


Logger.configure(level: :debug)
#Logger.configure(level: :info)

gridTest = PrintDep.readInput("input/day04Test.txt")
#Logger.debug "gridTest as list:#{inspect(Enum.to_list(gridTest))}"
Logger.debug "gridTest as list:#{inspect(gridTest)}"
gridInput = PrintDep.readInput("input/day04Input.txt")

Logger.info "### PART 1 ###"
rollCount = PrintDep.countRolls(gridTest)
if rollCount != 13, do: raise "roll count is #{rollCount} but should be 13"
Logger.info "Test roll count: #{rollCount}"

rollCount = PrintDep.countRolls(gridInput)
Logger.info "roll count: #{rollCount}"

Logger.info "### PART 2 ###"

gridTest = PrintDep.readInput2("input/day04Test.txt")
#Logger.debug "gridTest as list:#{inspect(Enum.to_list(gridTest))}"
Logger.debug "gridTest as list:#{inspect(gridTest)}"
gridInput = PrintDep.readInput2("input/day04Input.txt")

# test again the reimplemented version
rollCount = PrintDep.countRolls2(gridTest)
if rollCount != 13, do: raise "roll count is #{rollCount} but should be 13"
Logger.info "Test roll count (with new implementation): #{rollCount}"

# actual code
rollCount = PrintDep.countRolls22(gridTest)
if rollCount != 43, do: raise "roll count is #{rollCount} but should be 43"
Logger.info "Test roll count: #{rollCount}"

#rollCount = PrintDep.countRolls(gridInput)
#Logger.info "roll count: #{rollCount}"
