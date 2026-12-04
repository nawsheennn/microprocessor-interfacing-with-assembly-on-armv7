//Nawsheen Sadia, 2231320642.
//Q7a: Find maximum of 20 integer numbers and store the result in register r8.
.data
arr: .word 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
arr_len: .word 20

.text
.global _start
_start:
	
	mov r0, #0 //r0 = sum. initialize sum to 0.
	
	ldr r1, =arr_len //load address of arr_len into r1
	ldr r1, [r1] //load value of arr_len[0] to r1. so, r1 = 20
	
	ldr r2, =arr //load address of arr into r2
	
	ldr r8, [r2] //load first element of arr into r8. r8 = arr[0].
	
loop:
	ldr r3, [r2], #4 /*post-index syntax. load value from the
	memory address stored in r2 into r3. increment the address in r2
	by 4 bytes */
	
	cmp r3, r8 //compare r3 with r8
	
	movgt r8, r3 //if r3 is greater than r8, then move r3 into r8.
	
	subs r1, r1, #1 //decrement r1 by 1 and update status registers.
	
	bne loop /* When the zero flag in the status register is asserted,
	equal condition is fulfilled. So, as long as r1 does not reach 0,
	flag won't be asserted and loop will continue running.*/
	
exit: 
	//at the end of the loop, r8 will hold the maximum element of the array.
	







//Nawsheen Sadia, 2231320642.
//Q7b: Find minimum of the same 20 integer numbers and store the result in reg r9.
.data
arr: .word 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
arr_len: .word 20

.text
.global _start
_start:
	
	mov r0, #0 //r0 = sum. initialize sum to 0.
	
	ldr r1, =arr_len //load address of arr_len into r1
	ldr r1, [r1] //load value of arr_len[0] to r1. so, r1 = 20
	
	ldr r2, =arr //load address of arr into r2
	
	ldr r9, [r2] //load first element of arr into r9. r9 = arr[0].
	
loop:
	ldr r3, [r2], #4 /*post-index syntax. load value from the
	memory address stored in r2 into r3. increment the address in r2
	by 4 bytes */
	
	cmp r3, r9 //compare r3 with r9
	
	movlt r9, r3 //if r3 is less than r9, then move r3 into r9.
	
	subs r1, r1, #1 //decrement r1 by 1 and update status registers.
	
	bne loop /* When the zero flag in the status register is asserted,
	equal condition is fulfilled. So, as long as r1 does not reach 0,
	flag won't be asserted and loop will continue running.*/
	
exit: 
	//at the end of the loop, r9 will hold the minimum element of the array.
	
