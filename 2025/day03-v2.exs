#!/usr/bin/env elixir

require Logger


defmodule Bat do

def readBatBanks(filename) do
	filename
	|> File.stream!()
	|> Stream.map(&String.trim/1)
	|> Stream.map(fn line ->
			line
			|> String.graphemes()
			|> Enum.map(&String.to_integer/1)
		end)
	#|> Enum.to_list()
end

def getTotalJoltage(batBanks) do
	batBanks
	|> Enum.map(fn batBank -> getBankJoltage(batBank) end)
	|> Enum.sum
end

def getBankJoltage(batBank) do
	Logger.debug("getting joltage of bank #{inspect(batBank)}")
	{tens, rest} = getTens(batBank)
	Logger.debug("got the tens: #{tens} with rest #{inspect(rest)}")
	{ones, rest2} = getLargestJolt(rest)
	Logger.debug("got the ones: #{ones} with rest #{inspect(rest2)}")
	joltage = 10 * tens + ones
	Logger.debug("joltage: #{joltage}")
	joltage
end

def getTens(batBank) do
	{jolt, rest} = getLargestJolt(List.delete_at(batBank, -1))
	{jolt, rest ++ [Enum.at(batBank, -1)]}
end

def getLargestJolt(batBank) do
	Logger.debug("batBank:#{inspect(batBank, chars: :as_list)}")
	case batBank do
		[curr, next] when next > curr ->
			Logger.debug("case1")
			{next, []}
		[curr, next] when curr >= next ->
			Logger.debug("case2")
			{curr, []}
		[curr | rest] ->
			Logger.debug("case3")
			case getLargestJolt(rest) do
				{next, []} when next > curr -> {next, []}
				{next, rest2} when next > curr -> {next, rest2}
				_ -> {curr, rest}
			end
		_ ->
			# TODO: why does this work or why is it necessary?
			#Logger.warn("Unhandled batBank: #{inspect(batBank)}")
			{}
	end
end

def getTotalJoltage2(batBanks) do
	batBanks
	#|> Enum.map(fn batBank -> getBankJoltage2(batBank, 0) end)
	#|> Enum.map(fn batBank -> getBankJoltage22(batBank, 0, 0) end)
	|> Enum.map(fn batBank -> getBankJoltage2(batBank, 12, 0) end)
	|> Enum.sum
end

def getBankJoltage2(batBank, remainingDigits, acc) do
	Logger.debug "getBankJoltage2: batBank:#{inspect(batBank, chars: :as_list)} remainingDigits:#{remainingDigits} acc:#{acc}"
	case remainingDigits do
		rd when rd == 0 ->
			Logger.debug ">>> returning acc:#{round(acc)}"
			round(acc)
		_ ->
			{maxDigit, index} =
				Enum.with_index(Enum.slice(batBank, 0, length(batBank)-remainingDigits+1))
				# get max and on ties return the largest negative index, so if one element at i=1 and one at i=3 -> -1 > -3 -> return element at i=1
				|> Enum.max_by(fn {v, i} -> {v, -i} end)
			Logger.debug "maxDigit:#{maxDigit} index:#{index}"
			sliceLen = length(batBank)-index-1
			nextStartIndex = index+1
			Logger.debug "length(batBank):#{length(batBank)} sliceLen:#{sliceLen} nextStartIndex:#{nextStartIndex}"
			getBankJoltage2(
				Enum.slice(batBank, nextStartIndex, sliceLen),
				remainingDigits-1,
				acc + maxDigit*:math.pow(10, remainingDigits-1)
			)
	end
end

# both version are wrong. i thought you have to switch off 3 digits but you have to select 12
## bad version taking super long with actual input
#def getBankJoltage2(batBank, depth) do
#	Logger.debug("depth: #{depth}")
#	case depth do
#		depth when depth >= 3 -> Integer.undigits(batBank)
#		_ ->
#			Enum.map(0..length(batBank)-1,
#				fn i ->
#					getBankJoltage2(List.delete_at(batBank, i), depth+1)
#				end
#			)
#			|> Enum.max()
#	end
#end
#
#def getBankJoltage22(batBank, depth, index) do
#	case Enum.at(batBank, index) do
#		_val when depth == 3 ->
#			Integer.undigits(batBank)
#		_val when index == length(batBank)-1 ->
#			getBankJoltage22(List.delete_at(batBank, index), depth+1, 0)
#		val ->
#			case Enum.at(batBank, index+1) do
#				next when next > val ->
#					getBankJoltage22(List.delete_at(batBank, index), depth+1, 0)
#				_ -> getBankJoltage22(batBank, depth, index+1)
#			end
#	end
#end

end #module


#Logger.configure(level: :debug)
Logger.configure(level: :info)

batBanksTest = Bat.readBatBanks("input/day03Test.txt")
Logger.debug "batBanks (stream converted to list):#{inspect(Enum.to_list(batBanksTest))}"
batBanksInput = Bat.readBatBanks("input/day03Input.txt")

#Logger.info "### Part 1 ###"
#joltage = Bat.getTotalJoltage(batBanksTest)
#Logger.info("Test Joltage: #{joltage}")
#if joltage != 357, do: raise "jolt sum #{joltage} should be 357"
#
#joltage = Bat.getTotalJoltage(batBanksInput)
#Logger.info("Joltage: #{joltage}")

Logger.info "### Part 2 ###"
joltage = Bat.getTotalJoltage2(batBanksTest)
Logger.info("Test Joltage: #{joltage}")
if joltage != 3121910778619, do: raise "jolt sum #{joltage} should be 3121910778619"

#joltage = Bat.getTotalJoltage2(batBanksInput)
joltage = Bat.getTotalJoltage2(batBanksInput)
Logger.info("Joltage: #{joltage}")
