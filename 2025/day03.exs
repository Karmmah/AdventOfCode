#!/usr/bin/elixir

defmodule BatPool do

def readBatBanks(filename) do
	filename
	|> File.stream!()
	|> Stream.map(&String.trim/1)
	|> Enum.to_list()
end

def evalBatBanks(batBanks, joltSum) do
	case batBanks do
		[] -> joltSum
		[bank | rest] -> evalBatBanks(rest, joltSum + calcJoltage(bank))
	end
end

defp calcJoltage(bank) do
	[primaryDigit, restBank] = getPrimaryDigit(bank, 0, "")
	10 * primaryDigit + getSecondaryDigit(restBank, 0)
end

defp getPrimaryDigit(remBank, largestDigit, restBank) do
	<<rawCurrDigit::utf8, rest::binary>> = remBank
	currDigit = String.to_integer(<<rawCurrDigit>>)
	bankLength = String.length(remBank)
	case remBank do
		#<<bank>> when String.match(bank, ~r/^[0-9]$/) -> largestDigit
		<<bank>> when bankLength == 1 -> [largestDigit, restBank]
		<<_strCurrDigit::utf8, rest::binary>> when currDigit > largestDigit ->
			getPrimaryDigit(rest, currDigit, rest)
		<<_strDig::utf8, rest::binary>> ->
			getPrimaryDigit(rest, largestDigit, restBank)
			
	end
end

defp getSecondaryDigit(remBank, largestDigit) do
	case remBank do
		"" -> largestDigit
		other ->
			<<rawCurrDigit::utf8, rest::binary>> = other
			currDigit = String.to_integer(<<rawCurrDigit>>)
			case other do
				<<_strCurrDigit::utf8, rest::binary>> when currDigit > largestDigit ->
					getSecondaryDigit(rest, currDigit)
				<<_strCurrDigit::utf8, rest::binary>> ->
					getSecondaryDigit(rest, largestDigit)
			end
	end
end

def evalBatBanksPart2(batBanks, joltSum) do
	case batBanks do
		[] -> joltSum
		[bank | rest] -> evalBatBanksPart2(rest, joltSum + String.to_integer(getJoltage(bank, 12)))
	end
end

defp getJoltage(remBank, remDigits, strJoltage) do
	remBankLen = String.length(remBank)
	case remBank do
		"" -> Enum.reverse(Enum.join(strJoltage))
		_ when remDigits <= remBankLen -> Enum.reverse(Enum.join(strJoltage))
		other ->
			strNewDigit = getNextDigit(other, remDigits, 0)
			newDigit = String.to_integer(strNewDigit)
			newCurrDigit = if newDigit > currDigit, do: newDigit, else: currDigit
			getJoltage(other, remDigits-1, [strNewDigit | strJoltage])
	end
end

defp getNextDigit(remBank, remDigits, currDigit)
	currDigit
end

end #module


IO.puts "### Part 1 ###"

IO.puts "> test input"
batBanks = BatPool.readBatBanks("input/day03Test.txt")
IO.puts "[ INFO ] battery banks:#{inspect(batBanks)}"
joltSum = BatPool.evalBatBanks(batBanks, 0)
IO.puts "[ INFO ] jot sum:#{joltSum}"
if joltSum != 357, do: raise "[ ERROR ] jolt sum #{joltSum} not equal to 357"

IO.puts "> real input"
batBanks = BatPool.readBatBanks("input/day03Input.txt")
#IO.puts "[ INFO ] battery banks:#{inspect(batBanks)}"
joltSum = BatPool.evalBatBanks(batBanks, 0)
IO.puts "[ INFO ] jolt sum:#{joltSum}"
if joltSum != 17311, do: raise "[ ERROR ] jolt sum #{joltSum} not equal to 17311"

IO.puts "### Part 2 ###"
IO.puts "> test input"
batBanks = BatPool.readBatBanks("input/day03Test.txt")
joltSum = BatPool.evalBatBanksPart2(batBanks)
if joltSum != 3121910778619, do: raise "[ ERROR ] jolt sum #{joltSum} should be 3121910778619"
