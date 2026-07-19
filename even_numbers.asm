; Conditional Instructions Lab
; Task 1: Generate even numbers from 2 through 20

section .data
    newline db 10

section .bss
    output resb 2

section .text
    global _start

_start:
    mov ebx, 2              ; Begin with the first even number

even_loop:
    ; Convert the number into two ASCII digits
    mov eax, ebx
    xor edx, edx
    mov ecx, 10
    div ecx                 ; EAX = tens digit, EDX = ones digit

    cmp eax, 0
    je single_digit

    ; Store the tens digit
    add al, '0'
    mov [output], al

    ; Store the ones digit
    add dl, '0'
    mov [output + 1], dl

    ; Print two digits
    mov eax, 4
    mov ecx, output
    mov edx, 2
    mov edi, ebx
    mov ebx, 1
    int 0x80
    mov ebx, edi
    jmp print_newline

single_digit:
    ; Print only the ones digit
    add dl, '0'
    mov [output], dl

    mov eax, 4
    mov ecx, output
    mov edx, 1
    mov edi, ebx
    mov ebx, 1
    int 0x80
    mov ebx, edi

print_newline:
    mov eax, 4
    mov ecx, newline
    mov edx, 1
    mov edi, ebx
    mov ebx, 1
    int 0x80
    mov ebx, edi

    add ebx, 2              ; Move to the next even number
    cmp ebx, 20
    jle even_loop           ; Continue while number is 20 or less

exit_program:
    mov eax, 1
    xor ebx, ebx
    int 0x80