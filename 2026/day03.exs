#!/usr/bin/env elixir

require Logger

defmodule AOC do

def getData(inputStr) do
	inputStr
	|> String.split("\n", trim: true)
	|> Enum.map(fn s -> String.graphemes(s) end)
end

def part1(data) do
	#IO.puts ">>> start"
	0..length(data)-2
	|> Enum.map(
		fn r ->
			0..length(Enum.at(data,0))-2
			|> Enum.map(
				fn c ->
					case Enum.at(Enum.at(data,r),c) do
						"#" -> checkPos(data, r, c)
						_ -> 0
					end
				end
			)
			#|> IO.inspect(label: "r:#{r}")
			|> Enum.sum()
		end
	)
	#|> IO.inspect(label: "counts")
	|> then(
		fn res ->
			Logger.debug "res:#{inspect(res)}"
			res
		end
	)
	|> Enum.sum()
end

def checkPos(data, r, c) do
	ub = min(length(data)-1-r, length(Enum.at(data,0))-1-c)
	c+1..c+ub
	|> Enum.map(
		fn c2 ->
			dist = c2 - c
			if Enum.at(Enum.at(data,r),c2) == "#" and
			Enum.at(Enum.at(data,r+dist),c) == "#" and
			Enum.at(Enum.at(data,r+dist),c2) == "#" do
				#IO.puts "found square at r:#{r} c:#{c} with c2:#{c2} and ub:#{ub}"
				1
			else
				0
			end
		end
	)
	#|> IO.inspect(label: "r:#{r} c:#{c}")
	|> Enum.sum()
end

def part2(data) do
	for r <- 0..length(data)-2, c <- 0..length(data)-2 do
		case Enum.at(Enum.at(data,r),c) do
			"#" -> checkPos2(data, r, c)
			_ -> 0
		end
	end
	|> Enum.sum()
end

def checkPos2(data, r, c) do
	for dr <- 1..length(data)-1, dc <- -c..0 do
		{r2, c2, r3, c3} = {r+dr, c+dc, r-dc, c+dr}
		{r4, c4} = {r3+dr, c3+dc}
		#Logger.debug "checking dr:#{dr} dc:#{dc} -> r:#{r} c:#{c} r2:#{r2} c2:#{c2} r3:#{r3} c3:#{c3} r4:#{r4} c4:#{c4}"
		if r3 < length(data) and c3 < length(data) and
		r4 < length(data) and c4 < length(data) and
		Enum.at(Enum.at(data,r2),c2) == "#" and
		Enum.at(Enum.at(data,r3),c3) == "#" and
		Enum.at(Enum.at(data,r4),c4) == "#" do
			#Logger.debug "found square at r:#{r} c:#{c} with dr:#{dr} dc:#{dc}"
			1
		else
			0
		end
	end
	|> Enum.sum()
end

end # module

#Logger.configure(level: :info)
config :logger,
  level: :info
Logger.info "Advent of Code 2026 Day 3"

test1 = """
#...#
.....
.....
.....
#...#
"""
test1_1 = """
#.###
.##.#
##.##
.#.#.
.##.#
"""
test2 = """
.##..
.##.#
.....
#.##.
..##.
"""
test3 = """
#.#.#
.....
#.#.#
.....
#.#.#
"""
test4 = """
#####
#####
#####
#####
#####
"""

input = AOC.getData(File.read!("input/day03.txt"))

Logger.info "Part 1"
res = AOC.part1(AOC.getData(test1))
if res != 1, do: raise "test result 1 is #{res} should be 1"
res = AOC.part1(AOC.getData(test1_1))
if res != 1, do: raise "test result 1_1 is #{res} should be 1"
res = AOC.part1(AOC.getData(test2))
if res != 2, do: raise "test result 2 is #{res} should be 2"
res = AOC.part1(AOC.getData(test3))
if res != 5, do: raise "test result 3 is #{res} should be 5"
res = AOC.part1(AOC.getData(test4))
if res != 30, do: raise "test result 4 is #{res} should be 30"
Logger.info "result: #{AOC.part1(input)}"

Logger.info "Part 2"
res = AOC.part2(AOC.getData(
	"""
	..#....
	....#..
	.#....#
	...#...
	#....#.
	..#....
	....#..
	"""
	))
if res != 6, do: raise "test result 2 is #{res} should be 6"
res = AOC.part2(AOC.getData(test1_1))
if res != 5, do: raise "test result 1_1 is #{res} should be 5"
res = AOC.part2(AOC.getData(
	"""
	#######
	#######
	#######
	#######
	#######
	#######
	#######
	"""
	))
if res != 196, do: raise "test result 3 is #{res} should be 196"
Logger.info "result: #{AOC.part2(input)}"
