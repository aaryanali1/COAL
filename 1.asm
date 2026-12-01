.model small
.stack 100h
.code
main proc
    mov ah,2
    
    mov dl, 41h
    int 21h
    
    mov dl, 41h
    int 21h
    
    mov dl, 52h
    int 21h    
    
    mov dl, 59h
    int 21h    
    
    mov dl, 41h
    int 21h
    
    mov dl, 4Eh
    int 21h
    
    mov ah, 4ch
    int 21h 
    main endp
end main