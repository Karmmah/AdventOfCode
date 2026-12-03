#!/usr/bin/env elixir

require Logger

# waypoints appear in a repeating pattern of six colors: red (r), orange (o), yellow (y), green (g), blue (b), and violet (v)
# roygbv
# roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv...


defmodule AOC do

def getProgNums(prog) do
	#rem(3-4+6,6)=5
	String.graphemes(prog)
	|> Enum.map(
		&Map.get(%{"r"=>6,"o"=>1,"y"=>2,"g"=>3,"b"=>4,"v"=>5}, &1, &1)
	)
end

def part1(prog) do
	move(AOC.getProgNums(prog), 0, 0)
end

def move([], acc, _pos) do
	acc
end

def move([n | rest], acc, pos) do
	case rem(n-pos, 6) do
		r when r <= 0 -> move(rest, acc + r + 6, n)
		r -> move(rest, acc + r, n)
	end
end

def part2(prog) do
	AOC.getProgNums(prog)
	|> Enum.sort(:desc)
	|> move(0,0)
end

end # module


Logger.info "Advent of Code 2026 Day 2"

input =
	File.read!("input/day02.txt")
	|> String.trim()

Logger.info "Part 1"
inputTest0 = "obbvb"
res = AOC.part1(inputTest0)
if res != 16, do: raise "test result 0 is #{res} but should be 16"
inputTest1 = "roygbv"
res = AOC.part1(inputTest1)
if res != 11, do: raise "test result 1 is #{res} but should be 11"
inputTest2 = "vbgyor"
res = AOC.part1(inputTest2)
if res != 30, do: raise "test result 2 is #{res} but should be 30"
inputTest3 = "vvvvvv"
res = AOC.part1(inputTest3)
if res != 35, do: raise "test result 3 is #{res} but should be 35"
res = AOC.part1(input)
Logger.info "answer: #{res}"

Logger.info "Part 2"
inputTest0 = "rybryb"
res = AOC.part2(inputTest0)
if res != 32, do: raise "test result 0 is #{res} but should be 32"
inputTest1 = "vrvbvg"
res = AOC.part2(inputTest1)
if res != 33, do: raise "test result 1 is #{res} but should be 33"
inputTest2 = "groovyyoyo"
res = AOC.part2(inputTest2)
if res != 55, do: raise "test result 2 is #{res} but should be 55"
inputTest3 = "roygbvroygbvroygbv"
res = AOC.part2(inputTest3)
if res != 103, do: raise "test result 3 is #{res} but should be 103"
res = AOC.part2(input)
Logger.info "answer: #{res}"
