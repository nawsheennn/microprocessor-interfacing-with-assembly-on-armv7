.global _start
_start:
	mov r0, #2 //r0 is A
	mov r1, #3 //r1 is B
	mov r2, #4 //r0 is C
	mov r3, #5 //r0 is D
	
	mul r4, r0, r1 //r4 is S1. S1 = A*B
	mul r4, r4, r2 //S1 = A*B*C
	mul r4, r4, r3 //S1 = A*B*C*D
	
	add r5, r2, r3 //r5 = C+D
	sub r4, r4, r5 //r4 = A*B*C*D - (C+D)
	//S1 DONE
	
	mul r6, r1, r2 //r6 = B*C
	add r6, r6, #15 //r6 is S2. r6 = B*C+15
	//S2 DONE
	
	add r7, r0, r1 //r7 = A+B
	sub r7, r7, #2 //r7 is S3. r7 = A+B-2
	//S3 DONE
	
	and r8, r4, r6 //r8 = S1 && S2
	orr r8, r8, r7 //r8 is S. r8 = (S1&&S2)||S3
	
	//s1 = 111, s2 = 27, s3 = 3,
	//1101111 && 0011011 = 0001011
	//1011 || 0011 = 1011 = 11 decimal
