
section .data
prompt db "Enter Number: ", 0x0a
len_prmopt equ $ - prompt
prompt2 db "Your Number is: "
len_prmopt2 equ $ - prompt2

section .bss
    number resb 10
section .text
    global _start

_start:

mov eax, 4
mov ebx, 1
mov edx, len_prmopt
mov ecx, prompt
int 80h

mov eax, 3
mov ebx, 2
mov ecx, number
mov edx, 10
int 80h

mov eax, 4
mov ebx, 1
mov edx, len_prmopt2
mov ecx, prompt2
int 80h

mov eax, 4
mov ebx, 1
mov ecx, number
mov edx, 10
int 80h

mov eax,1
int 80h
