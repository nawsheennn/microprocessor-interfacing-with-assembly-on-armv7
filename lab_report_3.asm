//Nawsheen Sadia, 2231320642
/* Print 0 in seven-seg-display for invalid entry of a triangle's side, 
such as side is zero or negative, or sum of two sides is not greater 
than the third side */
.equ ADDR_7SEG1, 0xFF200020
.equ ADDR_7SEG2, 0xFF200030
.equ X, -3
.equ Y, 4
.equ Z, 5

.global _start
_start:
	movs r1, #X /* Move x into r1 and update status register. The assigned
	value of r1 determines the flags of the status register. So if r1 is zero
	or negative (that is, one of the triangle sides is zero or negative),
	then the N or Z flags of the status reg are asserted, making the ble
	condition true. */
	ble invalid //in conclusion, if r1<=0, branch to invalid.
	
	movs r2, #Y
	ble invalid
	
	movs r3, #Z
	ble invalid
	
	add r4, r1, r2 //r4 = r1+r2
	cmp r4, r3 //compare r4 with r3
	ble invalid /* branch to invalid if r4<=r3, that is, if the sum of
	two sides is less than or equal to the third side */
	
	add r4, r1, r3
	cmp r4, r2
	ble invalid
	
	add r4, r2, r3
	cmp r4, r1
	ble invalid
	
valid:
	//code for when all three triangle sides are valid
	//this block is skipped when we branch to the invalid label
	b exit //invalid block is skipped when valid block is taken

invalid:
	ldr r4, =ADDR_7SEG1 //load seven-seg display address into r4
	ldr r5, =#0b00111111 //load bit pattern of "0" into r5
	str r5, [r4] //store r5 in r4, that is, store ---0 in seven-seg-1.
	
exit:
	


//Nawsheen Sadia, 2231320642
//Calculate perimeter and area of rectangle and print in seven-seg-display.
.equ ADDR_7SEG1, 0xFF200020
.equ ADDR_7SEG2, 0xFF200030
//.equ length, 12
//.equ width, 7  
/* I wanted to take length and width as inputs, but since the perimeter
and area have to be printed out, we'll take a specific pair of values
as example. */


.global _start
_start:
/*	mov r0, #length //move length into r0
	mov r1, #width //move width into r1   */
	
	mov r0, #12 //r0 stores length. Taking length=12 for this example.
	mov r1, #7 //r1 stores width. Taking width=7 for this example.
	
	add r2, r1, r0 //r2 = r1+r0
	lsl r2, #1 //r2 = (r1+r0)<<1 = 2*(r1+r0). So r2 is perimeter.
	
	mul r3, r1, r0 //r3 = r1*r0. So r3 is area.

	//Here perimeter, r2 = 0d38 = 0b0100111101111111
	//and area, r3 = 0d84 = 0b0111111101100110
	
	ldr r4, =ADDR_7SEG1 //load address of first seven-seg-display into r4
	ldr r5, =#0b0100111101111111 //load bit pattern of "38" into r5
	str r5, [r4] //store r5 in r4, that is, store "--38" in seven-seg-1.
	
	ldr r4, =ADDR_7SEG2 //load address of second seven-seg-display into r4
	ldr r5, =#0b0111111101100110 //load bit pattern of "84" into r5
	str r5, [r4] //store r5 in r4, that is, store "--84" in seven-seg-2.
	
exit:
