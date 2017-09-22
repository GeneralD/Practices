

def fact(n)
	return 1 if n == 0
	puts n.to_s
	return fact(n - 1)
end

fact 10
