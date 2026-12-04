//Lab practice
.global _start
_start:

	MOV r0, #13
	LSR r0, #1
	LSL r1, r0, #1
	ASR r1, #2
	
	MOV r3, #10
	MOV r4, #5
	CMP r3, r4
	bne L2
	
L1:
	sub r5, r3, r4
	
L2:
	add r5, r3, r4 
	
	mov r6, #10
	mov r7, #5
	cmp r6, r7
	bgt L4
	blt L3
	//swi 0
	
L3:
	add r8, r6, r7
	//swi 0
	b L5

L4:
	sub r8, r6, r7
	//swi 0
	
L5:
	mov r9, #50
	
	
	//EOR r1, r2, r3 means r1= r2 xor r3. eor is exclusive or.
	
	/*LSL = logical shift left. LSL r0, #1 means r0 is shifted left once
	and then stored into r0. shifting once means multiplying by 2.
	so if you want to multiply a variable by a constant, you may
	directly use LSL to perform multiplication by 2 to the power n.*/
	
	/*On the other hand, LSR (logical shift right) means dividing by
	2 to the power constant. LSR r1, #constant. If you divide an odd
	number (i.e. r0 contains odd number), you get the floor as answer.*/
	
	/*There's also asr and asl that is arithmetic shifting, which will
	not be needed in this course. you can use these to have any number as
	divisor, not just numbers that are the power of 2.*/
	
	/* In mips32, we put the two variables to be compared directly
	into our conditional branching instruction. For example, 
	beq $t0, $t1, L1 means if t0 and t1 have the same value, 
	branch to L1. 
	On the other hand, in arm assembly language, we first use CMP to
	compare two register values. This comparison will accordingly change
	the flag bits in cpsr. The conditional branch instruction only
	has the label name. We branch (or not) to the label based on the
	cpsr flag bits.
	I am yet to understand how the cpsr register value gets updated.*/
	
	/* The equivalent of jump (j) instruction in mip32 is branch (b)
	in arm. */
	
	/* beq, bne, blt, bgt instrs are the same. We have some additional
	instrs which are like shortened pseudo-instructions, for example 
	ADDEQ which means add if equal, SUBNE which means subtract if not 
	equal, ADDLT which means add if less than, etc. */
	
	/* loops explained. */


//Lab task
.global _start
_start:
	
	mov r0, #2 //mov r0, #2 //r0 is A
	mov r1, #3 //mov r1, #3 //r1 is B
	mov r2, #18 //r2 is C
	mov r3, #20 //r3 is D
	
	add r4, r0, r1 //r4 is E. E = A+B
	mov r5, #10 //r5 is temporary variable 10
	mul r4, r4, r5 //E = (A+B)*10
	lsr r4, #1 //E = (A+B)*10/2
	
	cmp r4, #100 //comparing E with 100
	blt L1 //branch to L1 is E<100
	
L2:	
	add r7, r0, r1 //r7 is S2. S2 = A+B
	sub r7, r7, r2 //S2 = A+B-C
	lsl r7, #1 //S2 = (A+B-C)*2
	lsr r7, #4 //S2 = (A+B-C)*2/16;
	b Done //skip L1 is L2 is executed
	
L1:	
	add r6, r0, r1 //r6 is S1. S1 = A+B
	mul r6, r6, r3 //S1 = (A+B)*D
	mul r6, r6, r2 //S1 = (A+B)*D*18
	lsr r6, r6, #2 //S1 = (A+B)*D*18/4
	
Done:
	
/* C code:
i) A=30, B=10, C=18, D=20
ii) A=2, B=3, C=18, D=20

E = (A+B) *10/2; //E=200 decimal.
if (E<100)
{
	S1 = (A+B)*D*18/4;
}
else 
{
	S2 = (A+B-C)*2/16;
}
*/
//Answers in decimal number system:
// i) S2 = 2.75 = 2
// ii) S1 = 450

