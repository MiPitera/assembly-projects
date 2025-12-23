section .data
msg db 'Hello, world!', 0xa
size equ $ - msg

section .text
    global _start

_start:

mov edx, size
mov ecx, msg
mov ebx, 1
mov eax, 0x04
int 80h

mov eax, 0x01
int 80h