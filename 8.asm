.model small
.stack 100h
.data
prompt1 DB 0dh, 0ah, "Pass$"
prompt2 DB 0dh, 0ah, "Fail$"
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 1
    int 21h
    sub al, 48
    cmp al, 4
    
    ja fail
    mov ah, 9
    lea dx, prompt2
    int 21h
    jmp exit
    
    fail:
    mov ah, 9
    lea dx, prompt1
    int 21h
    
    exit:
    mov ah, 4ch
    int 21h
    main endp
end main