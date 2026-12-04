//NAWSHEEN SADIA, 2231320642
//rotating the '4' right for 6 seven-segment-displays

.global _start
_start:
	
.equ sevenseg, 0xff200020
.equ sevenseg1, 0xff200030
.global _start
_start:
	 	
	ldr r0, =sevenseg1
	ldr r1, =sevenseg 
	
seg1:
	ldr r2, =0b0110011000000000
	str r2, [r0] 
	ldr r4, =0
	/*
	str r4, [r1]
	*/
	
	ldr r3, =0b01100110
	
loop_for_seg1:
	cmp r2, r3
	streq r4, [r0]
	beq seg0
	ror r2, r2, #8
	str r2, [r0]
	str r4, [r1]
	b loop_for_seg1
	
seg0:
	ldr r2, =0b01100110000000000000000000000000 //---- 0---
	str r2, [r1]
	/*
	str r4, [r0]
	*/
	
loop_for_seg0:
	cmp r2, r3
	streq r4, [r1]
	beq seg1
	ror r2, r2, #8
	str r2, [r1]
	str r4, [r0]
	b loop_for_seg0
	
	
//4 = bcfg = 1100110 = 0b01100110
