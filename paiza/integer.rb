class Integer
    def !
        (1..self).inject(:*)
    end
end

# test
puts 5.!
puts 100.!
