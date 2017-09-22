# Enable range decreasing
class Range
	def each
		if self.first < self.last
			self.to_s=~(/\.\.\./) ? last = self.last-1 : last = self.last
			self.first.upto(last) { |i| yield i }
		else
			self.to_s=~(/\.\.\./) ? last = self.last+1 : last = self.last
			self.first.downto(last) { |i| yield i }
		end
	end
end

# to int array e.g.) '1 2 4 8' -> [1,2,4,8]
class String
	def to_ia
		ia=[]
		self.split(' ').each { |c| ia.push c.to_i }
		return ia
	end
end

def gets_ia
	return gets.to_s.to_ia
end
