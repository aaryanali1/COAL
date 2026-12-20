.model small
.stack 100h
.data
prompt1 DB "Input: $"
prompt2 DB 0dh, 0ah, "Output: $"
array DB 10 DUP(?)
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, prompt1
    int 21h
    
    mov cx, 10
    lea si, array
    
    inputloop:
    mov ah, 1
    int 21h
    
    mov [si], al
    inc si
    loop inputloop
    
    mov ah, 9
    lea dx, prompt2
    int 21h
        
    mov cx, 10
    lea si, array
    
    printloop:
    mov ah, 2
    mov dl, [si]
    inc si
    int 21h
    loop printloop
    
    mov ah, 4ch
    int 21h
    main endp
end main