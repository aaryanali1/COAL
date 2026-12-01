.model small
.stack 100h
.data
prompt1 DB "Enter 6 digits: $"
prompt2 DB 0dh, 0ah, "Below 5: $"
prompt3 DB 0dh, 0ah, "Equal to 5: $"
prompt4 DB 0dh, 0ah, "Above 5: $"
below DB 0
equal DB 0
above DB 0
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, prompt1
    int 21h
    
    mov cx, 6
    
    input:
    mov ah, 1
    int 21h
    
    sub al, '5'
    
    js belowLabel
    
    jz equalLabel
    
    inc above
    jmp next
    
    belowLabel:
    inc below
    jmp next
    
    equalLabel:
    inc equal
    jmp next
    
    next:
    loop input
    
    mov ah, 9
    lea dx, prompt2
    int 21h
    
    mov ah, 2
    mov dl, below
    add dl, 48
    int 21h
    
    mov ah, 9
    lea dx, prompt3
    int 21h
    
    mov ah, 2
    mov dl, equal
    add dl, 48
    int 21h
    
    mov ah, 9
    lea dx, prompt4
    int 21h
    
    mov ah, 2
    mov dl, above
    add dl, 48
    int 21h
    
    mov ah, 4ch
    int 21h 
    main endp
end main