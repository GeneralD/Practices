$:.unshift File.dirname(__FILE__)
require 'starter.rb'

def print_spaces(spaces)
	spaces.each do |s|
		puts s.length > 0 ? s.join(' ') : '-'
	end
	puts nil
end

def move(num, spaces, from, free, to)
	move num-1, spaces, from, to, free if num > 1
	to.push from.pop
	print_spaces spaces
	move num-1, spaces, free, from, to if num > 1
end

def solve_hanoi (num)
	a = (num..1).to_a
	b = []
	c = []
	move(num, [a, b, c], a, b, c)
end

solve_hanoi gets.to_i
