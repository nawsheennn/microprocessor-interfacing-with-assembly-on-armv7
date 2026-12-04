//NAWSHEEN SADIA, 2231320
/*if 7th digit of id is even, sum even elements of array */
.global _start
.equ lb, 0xaaaaaaaa
_start:
	
	//find out the sum of odd numbers
	
	ldr r0, =list //r0 stores array address
	ldr r1, [r0] //r1 is first element of array.
	mov r2, #0 //r2 is sum. initialized to 0
	ldr r3, =lb /*load lb into r3. USE EQUAL TO, NOT HASHTAG
	AND USE LDR NOT MOV OMG */
	
	TST r1, #1 //check if first array element is even/odd. eq even, ne odd
	ADDEQ r2, r2, r1 //if even, add to variable sum
	
 sum_even:
	ldr r4, [r0, #4]! //loading each element of array into r4
	cmp r4, r3 //comparing arr[i] with lb
	BEQ exit //if lb is reached, break loop
	TST r4, #1 //checking if each element r4 is even
	ADDEQ r2, r2, r4 //if even, add add to variable sum
	B sum_even //return to loop
	
exit:	
	
	.data
	list: .word 1, 2, 4, 4, 5, 6, 7, 8, 9, 10, 11, 12
	
/* 
int sum=0;
for (int i=0; arr[i]!=aaaaaaaa; i++){
	if (arr[i]%2==0){
		sum = sum + arr[i];
	}
}
*/

/* Note that "ldr r4, [r0, #4]" means you're loading arr[0] into r4.
If you want to load arr[i] into a register, the number in #number has to
be a multiple of 4, because this number represents the byte number.
Because each int is 32 bits wide, and each byte has 8 bits, that means
a word has 4 bytes. So #number means arr[n/4]. Vice versa, arr[i] means
#number*4, where i is obviously indexed 0. */

/* Also note that in "ldr r4, [r0, #4]!", the exclamation mark means post
incrementing. So every time the current element of the array is loaded
into r4, the position of the array index is incremented by doing "r0=r0+4"
right after it. */

/* Lastly note that, because this "ldr r4, [r0, #4]!" instruction means
we start comparing from arr[1] and then move onwards, we separately checked
arr[0] before entering into the loop. This could have been done differently
by starting from arr[0] within the loop, the way I did back in cse332. That way,
you start the loop by verifying whether or not to break loop, then do your
given commands, then increment the loop counter, and finally loop back; so
lengthier process. */


