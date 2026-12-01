.model small
.stack 100h
.data
prompt1 DB "Enter 8 characters: $"
prompt2 DB 0dh, 0ah, "No uppercase letters$"
prompt3 DB 0dh, 0ah, "Uppercase count: $"
prompt4 DB 0dh, 0ah, "More uppercase letters than digits$"
prompt5 DB 0dh, 0ah, "Digits are equal or more$"
uppercase DB 0
digit DB 0
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 9
    lea dx, prompt1
    int 21h
    
    mov cx, 8
    
    input:
    mov ah, 1
    int 21h
    
    cmp al, 'A'
    jb notUpper
    
    cmp al, 'Z'
    ja notUpper
    
    inc uppercase
    jmp next
    
    notUpper:
    cmp al, '0'
    jb next
    
    cmp al, '9'
    ja next
    
    inc digit
    
    next:
    loop input
    
    cmp uppercase, 0
    jz noUpper
    
    mov ah, 9
    lea dx, prompt3
    int 21h
    
    mov ah, 2
    mov dl, uppercase
    add dl, 48
    int 21h
    jmp compareCounts
    
    noUpper:
    mov ah, 9
    lea dx, prompt2
    int 21h
    
    compareCounts:
    mov al, uppercase
    cmp al, digit
    ja moreUpper
    jbe moreDigit
    
    moreUpper:
    mov ah, 9
    lea dx, prompt4
    int 21h
    jmp exit
    
    moreDigit:
    mov ah, 9
    lea dx, prompt5
    int 21h
    
    exit:
    mov ah, 4ch
    int 21h
    main endp
end main