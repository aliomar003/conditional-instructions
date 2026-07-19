; Conditional Instructions Lab
; Task 2: Find the largest of five initialized integers
; Expected largest value: 42

section .data
    num1 dd 17
    num2 dd 42
    num3 dd 8
    num4 dd 31
    num5 dd 25

section .bss
    largest resd 1

section .text
    global _start

_start:
    mov eax, [num1]         ; Assume num1 is the largest
    mov [largest], eax

check_num2:
    mov ebx, [num2]
    cmp ebx, [largest]
    jle check_num3
    mov [largest], ebx

check_num3:
    mov ebx, [num3]
    cmp ebx, [largest]
    jle check_num4
    mov [largest], ebx

check_num4:
    mov ebx, [num4]
    cmp ebx, [largest]
    jle check_num5
    mov [largest], ebx

check_num5:
    mov ebx, [num5]
    cmp ebx, [largest]
    jle exit_program
    mov [largest], ebx

exit_program:
    mov eax, 1
    xor ebx, ebx
    int 0x80