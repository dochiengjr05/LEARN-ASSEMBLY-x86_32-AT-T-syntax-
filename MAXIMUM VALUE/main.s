#	A PROGRAM USED TO FIND THE MAXIMUM VALUE IN A GIVEN LIST

#	VARIABLES:
		#	%edi	-	Holds the index of the data item being examined

		#	%ebx	-	Holds the largest data item found

		#	%eax	-	Holds the current data value being examined

#	MEMORY LOCATIONS:

		#	data_items	-	Contains the item data
		#			-	A 0 is used to terminate the data

.section .data		#	Tells the assembler that this is the data section

data_items:
	.long 25, 67, 98, 46, 2, 0

.section .text		#	Tells the assembler this is the text section

.globl _start		#	Tells the assembler that this symbol should NOT be discarded after assembly because the linker will need it

_start:			#	This is a label that tells the linker where the program begins

	movl $0, %edi			#	Moves 0 into the register %edi using immediate addressing mode

	movl data_items(, %edi, 4), %eax			#	Loads the first item of data and moves through the list a word at a time

	movl %eax, %ebx			#	Since the current value is the first item on the list, it is the biggest and is moved to register %ebx

start_loop:			#	Starts loop
	cmpl $0, %eax			#	Checks to see if we have reached the end
	je loop_exit			#	If we have then we exit the loop

	incl %edi			#	Increments the value of %edi by 1 to load the next value

	movl data_items(, %edi, 4), %eax			#	Loads the value in the current index to %eax

	cmpl %ebx, %eax			#	Compare the value in %ebx against the value in %eax
	jle start_loop			#	Jump to the loop beginning if the new number isnt bigger than %ebx

	movl %eax, %ebx			#	Moves the value from %eax to %ebx to become the new largest number
	jmp start_loop			#	Jumps to the start of the loop in order to load a new value into %eax and compare it to %ebx again

loop_exit:
#	%ebx is the status code for the exit system call, and it already has the maximum number
#	1 is the system call

	movl $1, %eax
	int $0x80
