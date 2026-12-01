.model small
.stack 100h
.code
main proc
    mov ah, 1
    int 21h
    sub al, 48
    mov bl, al
    
    mov ah, 1
    int 21h
    sub al, 48
    
    add al, bl
    aam
    
    mov bx, ax
    
    mov dl, 0dh
    mov ah, 2
    int 21h
    
    mov dl, 0ah
    int 21h
    
    mov dl, bh
    add dl, 48
    int 21h
    
    mov dl, bl
    add dl, 48
    mov ah, 2
    int 21h
    
    mov ah, 4ch
    int 21h
    main endp
end main