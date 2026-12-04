//NAME: NAWSHEEN SADIA
//ID: 2231320642
//QUESTION: Grade assignment based on score using branch labels for all switch cases.
.global _start
_start:
	
	//Assuming that score is saved in register r0 and letter grade is in r2
	ldr r0, =9 //taking score=9 for example
	
	ldr r1, =10 //or mov r1, #10
	cmp r0, r1
	bne Score_nine
	mov r2,  #0x41 //assign grade = A
	b Next
	
Score_nine:
	ldr r1, =9
	cmp r0, r1
	bne Score_eight
	mov r2, #0x41//assign grade = A
	b Next
	
Score_eight:
	ldr r1, =8
	cmp r0, r1
	bne Score_seven
	mov r2, #0x42 //assign grade = B
	b Next
	
Score_seven:
	ldr r1, =7
	cmp r0, r1
	bne Score_six
	mov r2, #0x43 //assign grade = C
	b Next
	
Score_six:
	ldr r1, =6
	cmp r0, r1
	bne Score_lower_than_six
	mov r2, #0x44 //assign grade = D
	b Next
	
Score_lower_than_six:
	mov r2, 0x46 //assign grade = F
	
Next:

//QUESTION: Grade assignment based on score using branch instructions inside loop.
.global _start
_start:
	
	//Assuming that score is saved in register r0 
	ldr r0, =3
	ldr r3, =-1 //r3 fixed at -1
	ldr r4, =1 //r4 fixed at 1
	ldr r2, =0x41 //r2 initialized to ascii value of A
	
	ldr r1, =10 //or mov r1, #10
	
Loop:	
	cmp r0, r1
	beq Next
	addne r1, r3 //if r0 does not equal r1, decrement r1 by 1
	addne r2, r4 //if r0 does not equal r1, increment r2 by 1
	cmp r1, #9
	addeq r2, r3 //if new r1 is 9, r2 does not need to be incremented.
	cmp r1, #5
	addeq r2, r4 //if new r1 is 5, r2 is overall incremented twice
	beq Next
	b Loop
	
Next:

/*Explanation: We initialize r1 to 10, and r2 to 'A', before the loop starts.
As the loops starts, we compare r0 the score with r1. 
If the current r1 matches the given score, our program execution is done, and we branch to 'Next'.
If the current r1 does not match the score, we decrement r1 by 1 and increment r2 by 1.
This means that in the next loop cycle, the score will be compared with a lower value of r1, and if they match, then r2 will be set to a higher value.
We then check if the decremented value of r1 equals 9.
If it is 9, then we decrement r2, that is bring r2 to the original value it had at the start of that particular cycle of loop.
If our score is 9, then in the second cycle of the loop, r2 would've stayed incremented without this comparison.
Doing this comparison ensures that the letter grade assigned to 9 is A and not B.
Similarly, we then check if the decremented value of r1 is 5.
If it is 5, it means we won't be looping again -- we have made all the comparisons required to check the switch cases of score = 10, 9, 8, 7, 6.
None of the above switch cases were satisfied, so the score must satisfy the only remaining case: score<6.
Hence, if it is 5, we will branch to 'Next'.
Before this branching, we increment r2 by 1, to ensure that the letter grade assigned to score<6 is F, not E.
If the decremented value of r1 is not 5, then we branch back to 'Loop', to check the other switch cases. */


