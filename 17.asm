.model small
.stack 100h
.data
.code
main proc
    call readChar
    call toLower
    call printChar
    
    call newLine
    call newLine
    
    call readChar
    call toLower
    call printChar
    
    call newLine
    call newLine
    
    call readChar
    call toLower
    call printChar
    
    call newLine
    call newLine
    
    call readChar
    call toLower
    call printChar
    
    call newLine
    call newLine
    
    call readChar
    call toLower
    call printChar
    
    mov ah, 4ch
    int 21h
    main endp

readChar proc
    mov ah, 1
    int 21h
    ret
    readChar endp

printChar proc
    mov bl, al
    mov ah, 2
    mov dl, 0dh
    int 21h
    mov dl, 0ah
    int 21h
    mov dl, bl
    int 21h
    ret
    printChar endp

toLower proc
    cmp al, 'A'
    jb return
    
    cmp al, 'Z'
    ja return
    
    add al, 32
    
    return:
    ret
    toLower endp

newLine proc
    push ax
    push dx
    
    mov ah, 2
    mov dl, 0dh
    int 21h
    
    mov dl, 0ah
    int 21h
    
    pop dx 
    pop ax
    ret
    newLine endp
end main