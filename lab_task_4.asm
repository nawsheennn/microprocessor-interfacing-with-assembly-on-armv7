//QUESTION1
.equ led, 0xff200000
//.equ switch, 0xff200040
//.equ sevenseg, 0xff20050
//.equ sevenseg1, 0xff20030
.global _start
_start:
	
	/* ldr r0, =led
	mov r2, #43
	str r2, [r0] */
	//0000101011 = 43
	
	ldr r0, =led //loading the address of led into r0
	mov r2, #0 //initializing r2 to 0
	mov r3, #256 //initializing r3 to 256. When 9th led is on,
	//that is binary 0100000000, decimal = 256.
	mov r1, #1 //initializing r1 to 1. 
	//r1 denotes value being stored in leds
	str r1, [r0] //store r1 into address of led
Loop:
	str r2, [r0] //turning all leds off
	cmp r1, r3 //compare current value of r1 with 256
	lslne r1, #2 //if r1 is not 256, then increment it by 2
	moveq r1, #1 //if r1 is 256, once again load 1 into it
	str r1, [r0] //store r1 into address of led
	b Loop
	

//QUESTION2
.equ led, 0xff200000
.equ switch, 0xff200040
.equ sevenseg, 0xff200020
.equ sevenseg1, 0xff200030
.global _start
_start:
	
/*	//Turning led on/off with your own values:
	ldr r0, =led
	mov r2, #43
	str r2, [r0]
	//0000101011 = 43
	
	//Turning led on/off with the value stored in switch:
	ldr r0, =switch
	ldr r1, [r0]
	
	ldr r2, =led
	ldr r1, [r0] */
	
	//Seven-segment displays:
	/* Each display has seven segments, and each register has wordlength
	of 32 bits. So you can set the values of maximum 4 displays
	using only one register, that is 7*4=28. The binary value 0000110
	means that only the segments b and c are turned on, thus printing
	the number 1. Here, the binary values are set as gfedcba, where
	each letter is a specific segment of each display. We can either 
	add a 0 or a 1 to the front of these seven digit binary numbers
	to make them 8 digits. This means all 32 bits of the register value
	are used, and the intermediate most sig bits in the 8-bit values
	differentiate one display from the other. */
	/* Because there are 6 to 8 visible displays, we use ff200020 to
	access the first four displays, that is, the right hand side displays.
	We use ff200030 to access the left hand side displays. */
	
	//Printing 1 in first digit:
	ldr r0, =sevenseg
	ldr r1, =0b00000110
	str r1, [r0] 
	
	//Printing 6 in 4th digit:
	ldr r0, =sevenseg
	ldr r1, =0b01111101000000000000000000000000
	//the three leftmost displays are empty, so all their 8*3=24
	//bits are set to 0.
	str r1, [r0] 
	

//QUESTION3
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

