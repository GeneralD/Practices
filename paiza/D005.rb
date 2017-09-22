class Integer
	def repeat(init = true, &blk)
		x = self
		Enumerator.new do |y|
			y << x if init
			loop { y << (x = yield x) }
		end
	end
end

input_lines = gets.chomp
ary = input_lines.split " "
m = ary[0].to_i
n = ary[1].to_i

out = m.repeat { |x| x + n }.take(10)
str = ""
out.each { |x| str << x.to_s << " " }
print str.chop
