.model small
.stack 100h
.data
details DB "AARYAN$"
prompt1 DB 0dh, 0ah, "Enter price of a notebook: $"
prompt2 DB 0dh, 0ah, "Enter price of a pen: $"
prompt3 DB 0dh, 0ah, "Total = $'"
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, details
    int 21h
    
    lea dx, prompt1
    int 21h
    
    mov ah, 1
    int 21h
    sub al, 48
    mov bl, al
    
    mov ah, 9
    lea dx, prompt2
    int 21h
    
    mov ah, 7
    int 21h
    sub al, 48
    
    add al, bl
    aam
    
    mov bx, ax
    
    mov ah, 9
    lea dx, prompt3
    int 21h
    
    mov ah, 2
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