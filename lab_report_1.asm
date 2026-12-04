//Name: Nawsheeen Sadia; ID: 2231320642
//lab task: print HELLO if push button has value 0101. Otherwise,
//print 6th and 7th digit of your ID (20).

.equ sevenseg, 0xff200020
.equ sevenseg1, 0xff200030
.equ push, 0xff200050
.global _start
_start:
	
	ldr r2, =push //loading address of push button into r2
	ldr r3, [r2] //loading value stored in push button into r3
	ldr r4, =5 //binary 0101
	cmp r3, r4 //compare push button value with 0101
	bne Else
	
	ldr r0, =sevenseg1
	ldr r1, =0b01110110011110010011100000111000
	str r1, [r0] 
	
	ldr r0, =sevenseg
	ldr r1, =0b00111111000000000000000000000000
	str r1, [r0] 
	b Exit
	
Else:
	ldr r0, =sevenseg
	ldr r1, =0b0101101100111111
	str r1, [r0]

Exit: 
	
	//H = bcefg = 1110110
	//E = adefg = 1111001
	//L = def = 0111000
	//L = def = 0111000
	//O = abcdef = 0111111
	
	//2 = abdeg = 1011011
	//O = abcdef = 0111111
