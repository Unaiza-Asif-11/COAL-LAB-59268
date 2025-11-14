.model small
.stack 100h
.data
msg db 'enter a string: $'
msg2 db 0ah,0dh,'reversed string: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 9
    lea dx, msg
    int 21h

    mov cx, 0        ; character counter

input_loop:
    mov ah, 1        ; read a character
    int 21h
    cmp al, 13       ; check if enter pressed
    je print_reverse
    push ax          ; push character on stack
    inc cx
    jmp input_loop

print_reverse:
    mov ah, 9
    lea dx, msg2
    int 21h

print_loop:
    cmp cx, 0
    je end_program
    pop dx
    mov ah, 2
    int 21h
    dec cx
    jmp print_loop

end_program:
    mov ah, 4ch
    int 21h
main endp
end main
