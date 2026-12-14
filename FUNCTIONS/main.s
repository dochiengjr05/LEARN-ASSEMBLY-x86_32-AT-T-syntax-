#	PURPOSE:	This function is used to compute the value of a number raised to a power

#	INPUT:		The first arguement		-	The base number
#			The second arguement		-	The power to raise it to

#	OUTPUT:		Gives the result as a return value

#	The power must be one or greater

#	VARIABLES:
#			%ebx		-	Holds the base number
#			%ecx		-	Holds the power
#			-4(%ebp)	-	Holds the current result
#			%eax		-	Used for temporary storage

.globl power

.type power, @function

power:

	pushl %ebp
	#	Saves old base pointer

	movl %esp, %ebp
	#	Make stack pointer the base pointer

	subl $4, %esp
	#	Reserves a 4 byte space on the stack

	movl 8(%ebp), %ebx
	#	Puts the first arguement in %eax

	movl 12(%ebp), %ecx
	#	Puts the second arguement in %ecx

	movl %ebx, -4(%ebp)
	#	Stores the current result

	power_loop_start:

	cmpl $1, %ecx
	je end_power
	#	Compare the power which is held in %ecx to one and if it does equal to 1 we are done

	movl -4(%ebp), %eax
	#	Moves the current result into %eax

	imull %ebx, %eax
	#	Multiplies the current result by the base number

	movl %eax, -4(%ebp)
	#	Stores the current result

	decl %ecx
	#	Decrease the power

	jmp power_loop_start
	#	Run for the next power

end_power:

	movl -4(%ebp), %eax
	#	return value goes into %eax

	movl %ebp, %esp
	#	restores the stack pointer

	popl %ebp
	#	restore the base pointer

	ret
	#	returns control to where it was called
