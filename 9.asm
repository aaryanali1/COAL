.model small
.stack 100h
.data
prompt1 DB "Enter a letter: $"
prompt2 DB 0dh, 0ah, "Not a letter$"
prompt3 DB 0dh, 0ah, "Result: $"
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
    
    cmp bl, 'A'
    jae upper
    jmp lower
    
    upper:
    cmp bl, 'Z'
    jbe convertUpper
    jmp lower
    
    convertUpper:
    mov ah, 9
    lea dx, prompt3
    int 21h
    mov ah, 2   
    mov dl, bl
    add dl, 32
    int 21h
    jmp exit
    
    lower:
    cmp bl, 'a'
    jae lowerCheck
    jmp notLetter
    
    lowerCheck:
    cmp bl, 'z'
    jbe convertLower
    jmp notLetter
    
    convertLower:
    mov ah, 9
    lea dx, prompt3
    int 21h 
    mov ah, 2
    mov dl, bl
    sub dl, 32
    int 21h
    jmp exit
    
    notLetter:
    mov ah, 9
    lea dx, prompt2
    int 21h
    
    exit:
    mov ah, 4ch
    int 21h 
    main endp
end main