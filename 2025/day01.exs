#!/usr/bin/elixir

defmodule SafeDial do

def readInstructions(filename) do
	filename
	|> File.stream!()
	|> Stream.map(&String.trim/1)
	|> Stream.reject(&(&1 == ""))
	|> Stream.map(fn line ->
		case Regex.run(~r/^([A-Za-z])(\d+)$/, line) do
			[_, letter, number] -> {String.to_atom(letter), String.to_integer(number)}
			_ -> nil
		end
	end)
	|> Enum.reject(&(&1 == nil))
end

def evalInstructions(instructions) do
	initialPos = 50
	zeroCount = 0
	checkInstruction(instructions, initialPos, zeroCount)
end

defp checkInstruction(instructions, currPos, zeroCount) do
	#IO.puts "[ DEBUG ] currPos:#{currPos},zeroCount:#{zeroCount},instructions:#{inspect(instructions)}"
	case instructions do
		[] -> {currPos, zeroCount}
		[instruct | rest] ->
			nextPos =
				case instruct do
					{dir, step} when dir == :R and currPos + rem(step,100) > 99 ->
						currPos + rem(step,100) - 100
					{dir, step} when dir == :R and currPos + rem(step,100) > 99 ->
						currPos + rem(step,100) - 100
					{dir, step} when dir == :R ->
						currPos + rem(step,100)
					{dir, step} when dir == :L and currPos - rem(step,100) < 0 ->
						currPos - rem(step,100) + 100
					{dir, step} when dir == :L ->
						currPos - rem(step,100)
					_ -> raise "[ ERROR ] unkown instruction: #{inspect(instruct)}"
				end
			newZeroCount = if nextPos == 0, do: zeroCount + 1, else: zeroCount
			checkInstruction(rest, nextPos, newZeroCount)
		other -> raise "[ ERROR ] unknown instruction: #{inspect(other)}"
	end
end

def evalInstructionsPart2(instructions) do
	initialPos = 50
	zeroCount = 0
	checkInstructionPart2(instructions, initialPos, zeroCount)
end

defp checkInstructionPart2(instructions, currPos, zeroCount) do
	#IO.puts "[ DEBUG ] currPos:#{currPos},zeroCount:#{zeroCount},instructions:#{inspect(instructions)}"
	case instructions do
		[] -> {currPos, zeroCount}
		[instruct | rest] ->
			#IO.puts "[ DEBUG ] instruct:#{inspect(instruct)}"
			{nextPos, zeroCount1} =
				case instruct do
					{dir, step} when dir == :R and currPos + rem(step,100) == 100 ->
						{currPos + rem(step,100) - 100, zeroCount+floor(step/100)}
					{dir, step} when dir == :R and currPos + rem(step,100) > 99 ->
						{currPos + rem(step,100) - 100, zeroCount+floor(step/100)+1}
					{dir, step} when dir == :R ->
						{currPos + rem(step,100), zeroCount+floor(step/100)}
					{dir, step} when dir == :L and currPos == 0 and currPos - rem(step,100) < 0 ->
						{currPos - rem(step,100) + 100, zeroCount+floor(step/100)}
					{dir, step} when dir == :L and currPos - rem(step,100) < 0 ->
						{currPos - rem(step,100) + 100, zeroCount+floor(step/100)+1}
					{dir, step} when dir == :L ->
						{currPos - rem(step,100), zeroCount+floor(step/100)}
					_ -> raise "[ ERROR ] unkown instruction: #{inspect(instruct)}"
				end
			newZeroCount = if nextPos == 0, do: zeroCount1 + 1, else: zeroCount1
			#IO.puts "[ DEBUG ] next pos:#{nextPos}, new zero count:#{newZeroCount}"
			checkInstructionPart2(rest, nextPos, newZeroCount)
		other -> raise "[ ERROR ] unknown instruction: #{inspect(other)}"
	end
end

end #module

IO.puts "### PART 1 ###"

IO.puts "> Test Input"
filename = "input/day01Test.txt"
instructions = SafeDial.readInstructions(filename)
{finalPos, zeroCount} = SafeDial.evalInstructions(instructions)
IO.puts "final position:#{finalPos}"
IO.puts "zero count:#{zeroCount}"
if finalPos != 32, do: raise "[ ERROR] final position should be 32"
if zeroCount != 3, do: raise "[ ERROR] zero count should be 3"

IO.puts "> Real Input"
filename = "input/day01Input.txt"
instructions = SafeDial.readInstructions(filename)
{finalPos, zeroCount} = SafeDial.evalInstructions(instructions)
IO.puts "final position:#{finalPos}"
IO.puts "zero count:#{zeroCount}"
if zeroCount != 1043, do: raise "[ ERROR ] zero count should be 1043"

IO.puts "### PART 2 ###"

IO.puts "> Test Input"
filename = "input/day01Test.txt"
instructions = SafeDial.readInstructions(filename)
{finalPos, zeroCount} = SafeDial.evalInstructionsPart2(instructions)
IO.puts "final position:#{finalPos}"
IO.puts "zero count:#{zeroCount}"
if finalPos != 32, do: raise "[ ERROR] final position should be 32"
if zeroCount != 6, do: raise "[ ERROR] zero count should be 6"

IO.puts "> Real Input"
filename = "input/day01Input.txt"
instructions = SafeDial.readInstructions(filename)
{finalPos, zeroCount} = SafeDial.evalInstructionsPart2(instructions)
IO.puts "final position:#{finalPos}"
IO.puts "zero count:#{zeroCount}"



### FAILED TRIES ###

#{:ok, content} = File.read("input/day01Test.txt")
#IO.puts(content)

##filename = "input/day01Test.txt"
##File.stream!(filename)
#"input/day01Test.txt"
#|> File.stream!()
#|> Enum.each(fn line ->
#	line
#	|> String.trim() #remove leading and trailing whitespace
#	#|> String.split(~r/^([A-Za-z])(\d+)$/)
#	|> Stream.map(fn line ->
#		case Regex.run(~r/^([A-Za-z])(\d+)$/, line) do
#			[_rest, letter, number] -> {String.to_atom(letter), String.to_integer(number)}
#			_ -> nil
#		end
#	end)
#	|> IO.puts()
#end)

#filename = "input/day01Test.txt"
#
#instructions =
#	filename
#	|> File.stream!()
#	|> Stream.map(&String.trim/1)
#	#|> Stream.reject(&(&1 == ""))
#	|> Stream.map(fn line ->
#		case Regex.run(~r/^([A-Za-z])(\d+)$/, line) do
#			[_, letter, number] -> {String.to_atom(letter), String.to_integer(number)}
#			_ -> nil
#		end
#	end)
#	|> Enum.reject(&(&1 == nil))
#
#IO.puts "Instructions:"
#IO.inspect(instructions)
#
#pos = 50 #initial position

#instructions
#|> Enum.each(fn instruct ->
#	#instruct
#	#|> IO.inspect()
#	case instruct do
#		{dir, step} when dir == :R and pos+step > 99 -> ^pos = pos+step-99
#		{dir, step} when dir == :R -> ^pos = pos+step
#		{dir, step} when dir == :L and pos-step < 0 -> ^pos = pos-step+99
#		{dir, step} when dir == :L -> ^pos = pos-step
#		_ -> nil
#	end
#	end)

#final_pos =
#	instructions
#	|> Enum.reduce(pos, fn {dir, step}, acc ->
#		case dir do
#			:R ->
#				new_pos = acc + step
#				if new_pos > 99, do: new_pos - 99, else: new_pos
#			:L ->
#				new_pos = acc - step
#				if new_pos < 0, do: new_pos + 99, else: new_pos
#			_ ->
#				acc # ignore unknown directions
#		end
#	end)

#IO.inspect(final_pos)
