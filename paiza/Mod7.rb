class Integer
	def factorial
		(1..self).inject(1, :*)
	end
end

DIV = 7
counts = Array.new(DIV, 0)
gets.to_i.times { counts[gets.to_i % 7] += 1 }

result = 0
(0...DIV).each do |i|
	(i...DIV).each do |j|
		(j...DIV).each do |k|
			next if (i+j+k)% DIV != 0
			c1 = counts[i]
			c2 = counts[j]
			c3 = counts[k]
			c2 -= 1 if i==j
			c3 -= 1 if k==i
			c3 -= 1 if k==j
			pattern = c1 * c2 * c3
			if i==j && j==k
				pattern /= 3.factorial
			elsif i==j || i==k || j==k
				pattern /= 2.factorial
			end
			result += pattern
		end
	end
end
puts result
