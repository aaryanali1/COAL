.model small
.stack 100h
.data
welcome DB "Welcome", 0dh, 0ah, "Karachi$"
prompt1 DB 0dh, 0ah, "Enter three-character code: $"
chars DB 3 DUP(?)
prompt2 DB 0dh, 0ah, "Code Saved$"
prompt3 DB 0dh, 0ah, "Enter one digit: $"
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, welcome
    int 21h
    
    lea dx, prompt1
    int 21h
    
    mov ah, 8
    int 21h
    mov chars, al
    
    int 21h
    mov [chars+1], al
    
    int 21h
    mov [chars+2], al
    
    mov ah, 9
    lea dx, prompt2
    int 21h
    
    lea si, chars
    
    mov ah, 2
    mov dl, 0dh
    int 21h
    
    mov dl, 0ah
    int 21h
    
    mov dl, [si]
    int 21h
    inc si
    
    mov dl, 0dh
    int 21h
    
    mov dl, 0ah
    int 21h
    
    mov dl, [si]
    int 21h
    inc si
    
    mov dl, 0dh
    int 21h
    
    mov dl, 0ah
    int 21h
    
    mov dl, [si]
    int 21h

    mov ah, 9
    lea dx, prompt3
    int 21h
    
    mov ah, 1
    int 21h
    sub al, 48
    mov bl, 9
    mul bl
    mov ah, 0
    aam
    
    mov bx, ax
    
    mov ah, 2
    mov dl, 0dh
    int 21h
    
    mov dl, 0ah
    int 21h
    
    mov dl, bh
    add dl, 48
    int 21h
    
    mov dl, bl
    add dl, 48
    int 21h
    
    mov ah, 4ch
    int 21h
    main endp
end main