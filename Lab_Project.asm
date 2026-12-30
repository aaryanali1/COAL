.model small
.stack 100h
.data
studentName DB 30 DUP(?)
studentReg DB 8 DUP(?)

promptName DB 0dh, 0ah, "Enter Student Name: $"
promptReg DB 0dh, 0ah, "Enter Registration ID: $"
msgInvalidReg DB 0dh, 0ah, "Invalid ID! Enter 7 digit ID.$"
msgInvalid DB 0dh, 0ah, "Invalid Marks! Enter a value between 0 and 100.$"

promptSub1 DB 0dh, 0ah, "Enter marks for Subject 1: $"
promptSub2 DB 0dh, 0ah, "Enter marks for Subject 2: $"
promptSub3 DB 0dh, 0ah, "Enter marks for Subject 3: $"
promptSub4 DB 0dh, 0ah, "Enter marks for Subject 4: $"
promptSub5 DB 0dh, 0ah, "Enter marks for Subject 5: $"

passPrompt DB 'PASS$'
failPrompt DB 'FAIL$'

header DB '========== STUDENT RESULT CARD ==========$'
line1 DB 0dh, 0ah, '-----------------------------------------$'
nameLabel DB 0dh, 0ah, 'Student Name: $'
regLabel DB 0dh, 0ah, 'Registration ID: $'

marksLabel DB 0dh, 0ah, 0dh, 0ah, 'SUBJECT MARKS$'
sub1 DB 0dh, 0ah, 'Subject 1: $'
sub2 DB 0dh, 0ah, 'Subject 2: $'
sub3 DB 0dh, 0ah, 'Subject 3: $'
sub4 DB 0dh, 0ah, 'Subject 4: $'
sub5 DB 0dh, 0ah, 'Subject 5: $'

totalLabel DB 0dh, 0ah, 0dh, 0ah, "Total Marks: $"
averageLabel DB 0dh, 0ah, "Average: $"
highestLabel DB 0dh, 0ah, "Highest: Subject $"
lowestLabel DB 0dh, 0ah, "Lowest: Subject $"
gradeLabel DB 0dh, 0ah, "Grade: $"
statusLabel DB 0dh, 0ah, "Result: $"

marks DW 5 DUP(0)
total DW 0
average DW 0
avgDecimal DB 0
highest DW 0
lowest DW 0

highestSub DW 1
lowestSub DW 1

grade DB 'F'
result DB 0

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 9
    lea dx, promptName
    int 21h

    call readName

    get_reg:
    mov ah, 9
    lea dx, promptReg
    int 21h

    call readReg

    cmp ax, 1
    je reg_valid

    mov ah, 9
    lea dx, msgInvalidReg
    int 21h
    jmp get_reg

    reg_valid:
    lea dx, promptSub1
    call ReadNumber
    mov marks, ax

    lea dx, promptSub2
    call ReadNumber
    mov marks+2, ax

    lea dx, promptSub3
    call ReadNumber
    mov marks+4, ax

    lea dx, promptSub4
    call ReadNumber
    mov marks+6, ax

    lea dx, promptSub5
    call ReadNumber
    mov marks+8, ax

    mov total, 0

    lea si, marks
    mov cx, 5

    calculate_total:
    mov ax, [si]
    add total, ax

    add si, 2
    loop calculate_total

    mov ax, total
    mov bx, 5
    xor dx, dx
    div bx

    mov average, ax
    add dx, dx
    mov avgDecimal, dl

    mov ax, marks
    mov highest, ax
    mov lowest, ax

    mov highestSub, 1
    mov lowestSub, 1

    mov si, offset marks+2
    mov cx, 4
    mov bx, 2

    compare_subjects:
    mov ax, [si]

    cmp ax, highest
    jbe check_lowest

    mov highest, ax
    mov highestSub, bx

    check_lowest:
    cmp ax, lowest
    jae next_subject

    mov lowest, ax
    mov lowestSub, bx

    next_subject:
    add si, 2
    inc bx
    loop compare_subjects

    mov ax, average

    cmp ax, 80
    jae grade_A

    cmp ax, 70
    jae grade_B

    cmp ax, 60
    jae grade_C

    cmp ax, 50
    jae grade_D

    mov grade, 'F'
    jmp decide_result

    grade_A:
    mov grade, 'A'
    jmp decide_result

    grade_B:
    mov grade, 'B'
    jmp decide_result

    grade_C:
    mov grade, 'C'
    jmp decide_result

    grade_D:
    mov grade, 'D'

    decide_result:
    mov ax, average

    cmp ax, 50
    jb student_fail

    mov result, 1
    jmp show_result_card

    student_fail:
    mov result, 0

    show_result_card:
    mov ax, 0003h
    int 10h

    mov ah, 9
    lea dx, header
    int 21h

    lea dx, line1
    int 21h

    lea dx, nameLabel
    int 21h

    lea dx, studentName
    int 21h

    lea dx, regLabel
    int 21h

    lea dx, studentReg
    int 21h

    lea dx, marksLabel
    int 21h

    lea dx, sub1
    mov ah, 9
    int 21h
    mov ax, marks
    call PrintNumber

    lea dx, sub2
    mov ah, 9
    int 21h
    mov ax, marks+2
    call PrintNumber

    lea dx, sub3
    mov ah, 9
    int 21h
    mov ax, marks+4
    call PrintNumber

    lea dx, sub4
    mov ah, 9
    int 21h
    mov ax, marks+6
    call PrintNumber

    lea dx, sub5
    mov ah, 9
    int 21h
    mov ax, marks+8
    call PrintNumber

    lea dx, totalLabel
    mov ah, 9
    int 21h
    mov ax, total
    call PrintNumber

    lea dx, averageLabel
    mov ah, 9
    int 21h
    mov ax, average
    call PrintNumber

    mov dl, '.'
    mov ah, 2
    int 21h

    mov dl, avgDecimal
    add dl, '0'
    int 21h

    lea dx, highestLabel
    mov ah, 9
    int 21h
    mov ax, highestSub
    call PrintNumber

    mov dl, ' '
    mov ah, 2
    int 21h

    mov dl, '-'
    int 21h

    mov dl, ' '
    int 21h

    mov ax, highest
    call PrintNumber

    lea dx, lowestLabel
    mov ah, 9
    int 21h
    mov ax, lowestSub
    call PrintNumber

    mov dl, ' '
    mov ah, 2
    int 21h

    mov dl, '-'
    int 21h

    mov dl, ' '
    int 21h

    mov ax, lowest
    call PrintNumber

    lea dx, gradeLabel
    mov ah, 9
    int 21h

    mov dl, grade
    mov ah, 2
    int 21h

    lea dx, statusLabel
    mov ah, 9
    int 21h

    cmp result, 1
    je print_pass

    lea dx, failPrompt
    jmp print_status

    print_pass:
    lea dx, passPrompt

    print_status:
    mov ah, 9
    int 21h

    lea dx, line1
    int 21h

    mov ah, 4ch
    int 21h
main endp

readName proc
    lea si, studentName
    mov cx, 29

    read_name:
    mov ah, 08h
    int 21h

    cmp al, 13
    je name_done

    cmp al, 8
    je erase_name

    cmp cx, 0
    je read_name

    mov [si], al
    inc si
    dec cx

    mov dl, al
    mov ah, 2
    int 21h

    jmp read_name

    erase_name:
    cmp cx, 29
    je read_name

    dec si
    inc cx
    call EraseChar
    jmp read_name

    name_done:
    cmp cx, 29
    je read_name
    mov byte ptr [si], '$'
    ret
readName endp

readReg proc
    lea si, studentReg
    xor cx, cx

    read_reg:
    mov ah, 08h
    int 21h

    cmp al, 13
    je check_reg

    cmp al, 8
    je erase_reg

    cmp al, '0'
    jb invalid_id

    cmp al, '9'
    ja invalid_id

    cmp cx, 7
    je invalid_id

    mov [si], al
    inc si
    inc cx

    mov dl, al
    mov ah, 2
    int 21h

    jmp read_reg

    erase_reg:
    cmp cx, 0
    je read_reg

    dec si
    dec cx
    call EraseChar
    jmp read_reg

    check_reg:
    cmp cx, 7
    jne invalid_id

    mov byte ptr [si], '$'

    mov ax, 1
    ret

    invalid_id:
    cmp al, 13
    je reg_fail

    skip_rest_of_id:
    mov ah, 08h
    int 21h

    cmp al, 13
    jne skip_rest_of_id

    reg_fail:
    mov ax, 0
    ret
readReg endp

ReadNumber proc
    mov si, dx

    read_again:
    mov dx, si
    mov ah, 9
    int 21h

    xor di, di
    xor cx, cx

    read_digit:
    mov ah, 08h
    int 21h

    cmp al, 13
    je check_marks

    cmp al, 8
    je fix_digit

    cmp al, '0'
    jb invalid_input

    cmp al, '9'
    ja invalid_input

    cmp cx, 3
    je invalid_input

    inc cx

    mov dl, al
    mov ah, 2
    int 21h

    sub al, '0'
    xor ah, ah
    mov bx, ax

    mov ax, di
    mov dx, 10
    mul dx

    add ax, bx
    mov di, ax

    jmp read_digit

    fix_digit:
    cmp cx, 0
    je read_digit

    mov ax, di
    xor dx, dx
    mov bx, 10
    div bx
    mov di, ax

    dec cx
    call EraseChar
    jmp read_digit

    check_marks:

    cmp cx, 0
    je invalid_input

    cmp di, 100
    ja invalid_input

    mov ax, di
    ret

    invalid_input:
    cmp al, 13
    je show_error

    skip_rest_of_marks:
    mov ah, 08h
    int 21h

    cmp al, 13
    jne skip_rest_of_marks

    show_error:
    mov ah, 9
    lea dx, msgInvalid
    int 21h
    jmp read_again
ReadNumber endp

EraseChar proc
    push ax
    push dx

    mov ah, 2
    mov dl, 8
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 8
    int 21h

    pop dx
    pop ax

    ret
EraseChar endp

PrintNumber proc
    push bx
    push cx
    push dx

    xor cx, cx
    mov bx, 10

    cmp ax, 0
    jne divide_number

    mov dl, '0'
    mov ah, 2
    int 21h

    jmp print_done

    divide_number:
    xor dx, dx
    div bx

    push dx
    inc cx

    cmp ax, 0
    jne divide_number

    print_digits:
    pop dx
    add dl, '0'
    mov ah, 2
    int 21h

    loop print_digits

    print_done:
    pop dx
    pop cx
    pop bx

    ret
PrintNumber endp

end main