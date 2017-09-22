p1=[],p2=[],p3=[],t=0
for(i=arguments;i>0;--i)p1.push(i)

printStep=function(){
	print('-----(step'+ t++ +')-----')
	print(p1.join(' '))
	print(p2.join(' '))
	print(p3.join(' '))
}

move=function(n,from,free,to){
	if(n>1) move(n-1, from,to,free)
	to.push(from.pop())
	printStep()
	if(n>1) move(n-1,free,from,to)
}

printStep()
move(p1.length,p1,p2,p3)