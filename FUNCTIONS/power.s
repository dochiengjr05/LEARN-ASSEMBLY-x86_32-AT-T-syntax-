#PURPOSE:	ILLUSTRATES HOW FUNCTIONS WORK
#		This porgram will compute the value of:
#		(2^3) + (5^2)

.section .data
#	.section is a pseudo operation used to break the program up into sections
#	.data is a pseudo operation used to list any memory storage needed for data
#	.section .data starts the data section
#	EVERYTHING IN THE MAIN PROGRAM IS STORED IN REGISTERS SO THE DATA SECTION DOESNT HAVE ANYTHING

.section .text
#	.section .text starts the text section

.globl _start
#	.globl is a pseudo operation that instructs the assembler that the symbol _start is important to remember
#	_start is a symbol that means it is going to be replaced by something else either during assembly or linking

_start:
#	_start: is a label used to define the _start symbol value

	pushl $3
	#	push second arguement

	pushl $2
	#	push first arguement

	call power
	#	call the function

	addl $8, %esp
	#	moves the stack pointer back

	pushl %eax
	#	saves the first answer before calling the next function

	pushl $2
	#	push second arguement

	pushl $5
	#	push first arguement

	call power
	#	call the function

	addl $8, %esp
	#	move the stack pointer back

	popl %ebx
	#	the first answer is already in %eax which is already on the stack, so now we can just pop it out into %ebx

	addl %eax, %ebx
	#	adds them together, the result is in register ebx

	movl $1, %eax
	#	exit(%ebx is returned)

	int $0x80
