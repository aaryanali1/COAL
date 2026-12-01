.model small
.stack 100h
.data
prompt1 DB "Enter three digits: $"
prompt2 DB 0dh, 0ah, "Greatest Number from the three: $"
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, prompt1
    int 21h
    
    mov ah, 1
    int 21h
    mov bl, al
    
    int 21h
    mov cl, al
    
    int 21h
    
    cmp bl, cl
    jae checkThird
    mov bl, cl

    checkThird:
    cmp bl, al
    jae display
    mov bl, al
    
    display:
    mov ah, 9
    lea dx, prompt2
    int 21h
    mov ah, 2
    mov dl, bl
    int 21h
    
    mov ah, 4ch
    int 21h     
    main endp
end main