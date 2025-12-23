section .data

prompt1 db "Input First Number: ", 0x0a
prompt1_len equ $ - prompt1

prompt2 db "Imput Second Number: ", 0x0a
prompt2_len equ $ - prompt2

section .bss
    num1 resb 32
    num2 resb 32
    res resb 32
section .text
    global _start
_start:

;prompt1
mov eax, 4
mov ebx, 1
mov ecx, prompt1
mov edx, prompt1_len
int 80h
;get first num
mov eax, 3
mov ebx, 0
mov ecx, num1
mov edx, 32
int 80h
;prompt 2
mov eax, 4
mov ebx, 1
mov ecx, prompt2
mov edx, prompt2_len
int 80h
;get second num
mov eax, 3
mov ebx, 0
mov ecx, num2
mov edx, 32
int 80h
;

mov eax, [num1]
mov ebx, [num2]
add eax, ebx
add eax, '0'
aaa 
add eax, '0'
mov [res], eax

mov eax, 4
mov ebx, 1
mov ecx, res
mov edx, 32
int 80h


mov eax, 1
int 80h

