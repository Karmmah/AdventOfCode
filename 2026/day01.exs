#!/usr/bin/env elixir

require Logger

defmodule AOC do

def readInput(filename) do
	File.read!(filename)
	#|> String.trim()
	#|> String.split("\n")
	|> String.split("\n", trim: true)
	#|> Enum.map(fn x -> String.to_integer(x) end)
	|> Enum.map(&String.to_integer/1)
	|> Enum.frequencies()
end

def part1(ids) do
	#[p1, p2, p3 | _rest] = Enum.sort_by(ids, fn {_k,v} -> -v end)
	[p1, p2, p3 | _rest] = Enum.sort_by(ids, fn {_k,v} -> v end, :desc)
	{p1, p2, p3}
end

def part2(ids) do
	[p1, p2, p3 | _rest] = Enum.sort_by(ids, fn {_k,v} -> v end)
	{p1, p2, p3}
end

end # module

Logger.info "AOC 2026 Day 1"

inputTest = AOC.readInput("input/day01Test.txt")
input = AOC.readInput("input/day01.txt")

{p1, p2, p3} = AOC.part1(inputTest)
res = elem(p1,0)*elem(p2,0)*elem(p3,0)
if res != 186276, do: raise "result should be 186276 but is #{res}"
{p1, p2, p3} = AOC.part1(input)
res = elem(p1,0)*elem(p2,0)*elem(p3,0)
Logger.info "Part 1: #{res}"

{p1, p2, p3} = AOC.part2(inputTest)
res = elem(p1,0)*elem(p2,0)*elem(p3,0)
if res != 193050, do: raise "result should be 193050 but is #{res}"
{p1, p2, p3} = AOC.part2(input)
res = elem(p1,0)*elem(p2,0)*elem(p3,0)
Logger.info "Part 2: #{res}"
