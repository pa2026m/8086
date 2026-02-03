.MODEL small
.STACK 100h
.DATA
    msg1 db 'Enter first number (0-9): $'
    msg2 db 'Enter second number (0-9): $'
    msg3 db 'Enter third number (0-9): $'
    msgLargest db 'Largest number is: $'

.CODE

print_num PROC
    add al,30h
    mov dl,al
    mov ah,02h
    int 21h
    ret
print_num ENDP

print_string PROC
    mov ah,09h
    int 21h
    ret
print_string ENDP

newline PROC
    mov dl,0Dh
    mov ah,02h
    int 21h
    mov dl,0Ah
    mov ah,02h
    int 21h
    ret
newline ENDP

Main PROC
    mov ax,@data
    mov ds,ax
    lea dx,msg1
    call print_string
    mov ah,01h
    int 21h
    sub al,30h
    mov bl,al
    call newline
    lea dx,msg2
    call print_string
    mov ah,01h
    int 21h
    sub al,30h
    mov bh,al
    call newline
    lea dx,msg3
    call print_string
    mov ah,01h
    int 21h
    sub al,30h
    mov cl,al
    call newline
    mov al,bl
    cmp bh,al
    jle skip1
    mov al,bh
skip1:
    cmp cl,al
    jle skip2
    mov al,cl
skip2:
    lea dx,msgLargest
    call print_string
    call print_num

    mov ah,4Ch
    int 21h
Main ENDP
END Main


