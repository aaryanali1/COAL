.model small
.stack 100h
.data
prompt1 DB "Input: $"
prompt2 DB 0dh, 0ah, "Output: $"
array DB 100 DUP(?)
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, prompt1
    int 21h  
    
    lea si, array
    mov bx, 0 
     
    inputloop:
    mov ah, 1
    int 21h
    
    cmp al, 0dh
    je exitloop
    
    mov [si], al
    inc si
    inc bx
    jmp inputloop
     
    exitloop:
    mov cx, bx
    jcxz exit
    
    lea si, array
    mov ah, 9
    lea dx, prompt2
    int 21h 
    
    printloop:
    mov ah, 2
    mov dl, [si]
    int 21h
    inc si
    loop printloop
    
    exit:
    mov ah, 4ch
    int 21h
    main endp
end main