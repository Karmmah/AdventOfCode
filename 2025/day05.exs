#!/usr/bin/env elixir

require Logger

defmodule Inv do

def readInput(filename) do
	[ranges, items] =
		File.read!(filename)
		|> String.split("\n\n")
		|> Enum.map(fn x -> String.split(String.trim(x), "\n") end)
	{
		ranges
		|> Enum.map(
			fn r ->
				String.split(r, "-")
				|> Enum.map(fn x -> String.to_integer(x) end)
				|> List.to_tuple()
			end
		),
		Enum.map(items, &String.to_integer/1)
	}
end

def combineRanges(ranges) do
	{starts, ends} = Enum.unzip(ranges)
	Logger.info("start: #{inspect(starts)} ends: #{inspect(ends)}")
	[]
end

end # module

{rangesTest, itemsTest} = Inv.readInput("input/day05Test.txt")
Logger.info("test ranges: #{inspect(rangesTest)}; test items: #{inspect(itemsTest)}")
rangesCombined = Inv.combineRanges(rangesTest)
#input = Inv.readInput("input/day05Input.txt")

