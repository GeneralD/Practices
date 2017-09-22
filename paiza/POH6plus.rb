l = []
s = []
gets.to_i.times {
	w=gets.chomp
	(((i = s.index w.reverse) && s.delete_at(i)) ? l : s)<<w
}
l.map! { |w|
	r=w.reverse
	(w<=>r) > 0 ? r : w }.sort!
m = s.select { |w| w.reverse==w }.sort.first
h = l.join
puts h+m+h.reverse
