$:.unshift File.dirname(__FILE__)
require 'starter.rb'

def print_spaces(spaces)
	spaces.each do |s|
		puts s.length > 0 ? s.join(' ') : '-'
	end
	puts nil
end

def move(num, t_a, spaces, from, free, to)
	move num-1, t_a, spaces, from, to, free if num > 1
	to.push from.pop
	t_a[0] = t_a[0] - 1;
	print_spaces spaces if t_a[0] == 0
	move num-1, t_a, spaces, free, from, to if num > 1
end

def solve_hanoi (num, t)
	a = (num..1).to_a
	b = []
	c = []
	move(num, [t], [a, b, c], a, b, c)
end

input = gets_ia
solve_hanoi input[0], input[1]
