.model small
.stack 100h

.data
item_names DB "Keyboard$   ", "Mouse$      ", "Monitor$    ", "Printer$    ", "Headphones$ ", "Webcam$     ", "USB Drive$  ", "Router$     ", "HDMI Cable$ ", "Speakers$   "
              
quantities DW 45, 80, 12, 6, 35, 8, 150, 25, 200, 5
prices DW 1500, 800, 25000, 35000, 2500, 4000, 1200, 5500, 500, 3000              
current_items DW 10
flagged_quantity DW 10

menu_msg DB 0dh, 0ah, "===== Warehouse Stock System =====", 0dh, 0ah, "1. View Stock", 0dh, 0ah, "2. Add Stock", 0dh, 0ah, "3. Remove Stock", 0dh, 0ah, "4. Total Summary", 0dh, 0ah, "5. Low Stock Report", 0dh, 0ah, "6. Exit", 0dh, 0ah, "Enter your Choice: $"         
header_msg DB 0dh, 0ah, "ID    Item        Quantity    Price", 0dh, 0ah, "---------------------------------------", 0dh, 0ah, "$"
tab DB "    $"
price_msg DB "    Rs $"
low_label DB "    <-- LOW$"
ask_item_msg DB 0dh, 0ah, "Item number: $"
ask_quantity_msg DB 0dh, 0ah, "Quantity: $"
invalid_msg DB 0dh, 0ah, "Invalid item number$"
invalid_choice_msg DB 0dh, 0ah, "Invalid choice. Try again.$"
added_msg DB 0dh, 0ah, "Stock added$"
removed_msg DB 0dh, 0ah, "Stock removed$"
limit_msg DB 0dh, 0ah, "Stock limit reached$"
exceeds_msg DB 0dh, 0ah, "Removal value exceeds existing stock quantity$"
total_units_msg DB 0dh, 0ah, "Total units in warehouse: $"
total_value_msg DB 0dh, 0ah, "Total stock value (Rs): $"
low_msg DB 0dh, 0ah, "----- Item(s) Needing Restocking -----$"
no_low_msg DB 0dh, 0ah, "No item flagged$"
exit_msg DB 0dh, 0ah, "Goodbye!$"
newline DB 0dh, 0ah, "$"         

.code
main proc
    mov ax, @data
    mov ds, ax

    menu:
    lea dx, menu_msg
    call print_string
    call read_num

    cmp ax, 1
    je do_view              
    cmp ax, 2
    je do_add               
    cmp ax, 3
    je do_remove            
    cmp ax, 4
    je do_total            
    cmp ax, 5
    je do_low               
    cmp ax, 6
    je do_exit              

    lea dx, invalid_choice_msg
    call print_string
    jmp menu

    do_view:
    call show_stock
    jmp menu
    
    do_add:
    call add_stock
    jmp menu
    
    do_remove:
    call remove_stock       
    jmp menu
    
    do_total:
    call total_summary      
    jmp menu
    
    do_low:
    call low_report    
    jmp menu
    
    do_exit:
    lea dx, exit_msg
    call print_string
    mov ah, 4ch
    int 21h
main endp

print_string proc
    push ax
    mov ah, 9
    int 21h
    pop ax
    ret
print_string endp

print_char proc
    push ax
    mov ah, 2
    int 21h
    pop ax
    ret
print_char endp

new_line proc
    push dx
    lea dx, newline
    call print_string
    pop dx
    ret
new_line endp

read_num proc
    push bx
    push cx                
    push dx

    mov cx, 0               

    read_loop:
    mov ah, 1
    int 21h
    cmp al, 0dh
    je read_done
    sub al, 48
    cmp al, 9
    ja read_bad           

    mov ah, 0
    mov bx, ax             
    mov ax, cx
    mov dx, 10
    mul dx
    jc read_bad                  
    add ax, bx
    jc read_bad
    mov cx, ax
    jmp read_loop
    
    read_bad:
    mov ah, 1
    int 21h
    cmp al, 0dh
    jne read_bad
    mov cx, 65535
    
    read_done:
    mov ax, cx
    call new_line
    pop dx
    pop cx
    pop bx
    ret
    read_num endp

print_num proc
    push ax
    push bx
    push cx
    push dx

    mov cx, 0
    mov bx, 10

    digit:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne digit

    print_digit:
    pop dx
    add dl, 48
    call print_char
    loop print_digit

    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_num endp

print_num_32 proc
    push ax
    push bx
    push cx
    push dx
    push si
    
    mov cx, 0
    mov bx, 10
    
    digit_32:
    mov si, ax
    mov ax, dx
    mov dx, 0
    div bx
    xchg ax, si
    div bx
    push dx
    inc cx
    mov dx, si
    mov si, ax
    or si, dx
    jnz digit_32
    
    print_digit_32:
    pop dx
    add dl, 48
    call print_char
    loop print_digit_32
    
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    print_num_32 endp

print_num_padded proc
    push ax
    push cx
    push dx
    
    mov cx, 8
    cmp ax, 10
    jb padding
    dec cx
    cmp ax, 100
    jb padding
    dec cx
    cmp ax, 1000
    jb padding
    dec cx
    cmp ax, 10000
    jb padding
    dec cx
    
    padding:
    mov dl, ' '
    
    padding_loop:
    call print_char
    loop padding_loop
    
    pop dx
    pop cx
    pop ax
    call print_num
    ret
    print_num_padded endp

print_row proc
    push ax
    push cx
    push dx
    push si
    
    mov ax, bx
    inc ax
    cmp ax, 10
    jae row_no_space
    mov dl, ' '
    call print_char
    
    row_no_space:
    call print_num
    lea dx, tab
    call print_string
    
    mov ax, bx
    mov dx, 12
    mul dx
    add ax, offset item_names
    mov dx, ax
    call print_string
    
    mov si, dx
    mov cx, 11
    
    name_length:
    cmp byte ptr [si], '$'
    je name_padded
    inc si
    dec cx
    jmp name_length
    
    name_padded:
    jcxz name_done
    mov dl, ' '
    name_padding_loop:
    call print_char
    loop name_padding_loop
    
    name_done:
    mov si, bx
    add si, si
    mov ax, quantities[si]
    call print_num_padded
    
    lea dx, price_msg
    call print_string
    mov ax, prices[si]
    call print_num
    
    mov ax, quantities[si]
    cmp ax, flagged_quantity
    jae row_done
    lea dx, low_label
    call print_string
    
    row_done:
    call new_line
    pop si
    pop dx
    pop cx
    pop ax
    ret
    print_row endp

show_stock proc
    push bx
    push cx
    push dx
    
    lea dx, header_msg
    call print_string
    mov bx, 0
    mov cx, current_items
    
    show:
    call print_row
    inc bx
    loop show
    
    pop dx
    pop cx
    pop bx
    ret
    show_stock endp

ask_item proc
    push ax
    push dx
    
    lea dx, ask_item_msg
    call print_string
    call read_num
    cmp ax, 1
    jb invalid_item
    cmp ax, current_items
    ja invalid_item
    dec ax
    mov bx, ax
    pop dx
    pop ax
    ret
    
    invalid_item:
    lea dx, invalid_msg
    call print_string
    mov bx, 65535
    pop dx
    pop ax
    ret
    ask_item endp

add_stock proc
    push ax
    push bx
    push dx
    push si
    
    call ask_item
    cmp bx, 65535
    je add_done
    
    lea dx, ask_quantity_msg
    call print_string
    call read_num
    cmp ax, 65535
    je add_exceeds
    
    mov si, bx
    add si, si
    mov dx, quantities[si]
    add dx, ax
    jc add_exceeds
    mov quantities[si], dx
    
    lea dx, added_msg
    call print_string
    jmp add_done
    
    add_exceeds:
    lea dx, limit_msg
    call print_string
    
    add_done:
    pop si
    pop dx
    pop bx
    pop ax
    ret
    add_stock endp

remove_stock proc
    push ax
    push bx
    push dx
    push si
    
    call ask_item
    cmp bx, 65535
    je remove_done
    
    lea dx, ask_quantity_msg
    call print_string
    call read_num
    cmp ax, 65535
    je remove_exceeds
    
    mov si, bx
    add si, si
    cmp quantities[si], ax
    jb remove_exceeds
    sub quantities[si], ax
    
    lea dx, removed_msg
    call print_string
    jmp remove_done
    
    remove_exceeds:
    lea dx, exceeds_msg
    call print_string
    
    remove_done:
    pop si
    pop dx
    pop bx
    pop ax
    ret
    remove_stock endp

total_summary proc
    push ax
    push bx
    push cx
    push dx
    push si
    
    mov ax, 0
    mov dx, 0
    mov si, 0
    mov cx, current_items
    
    units_loop:
    add ax, quantities[si]
    jnc units_no_carry
    inc dx
    units_no_carry:
    add si, 2
    loop units_loop
    
    push ax
    push dx
    lea dx, total_units_msg
    call print_string
    pop dx
    pop ax
    call print_num_32
    call new_line
    
    mov cx, 0
    mov bx, 0
    mov si, current_items
    add si, si
    jz value_done
    
    value_loop:
    sub si, 2
    mov ax, quantities[si]
    mul word ptr prices[si]
    add cx, ax
    jnc value_no_carry
    inc bx
    value_no_carry:
    add bx, dx
    test si, si
    jnz value_loop
    value_done:
    lea dx, total_value_msg
    call print_string
    mov ax, cx
    mov dx, bx
    call print_num_32
    call new_line
    
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    total_summary endp

low_report proc
    push ax
    push bx
    push cx
    push dx
    push si
    
    lea dx, low_msg
    call print_string
    call new_line
    lea dx, header_msg
    call print_string
    
    mov bx, 0
    xor ax, ax
    push ax
    mov cx, current_items
    
    low_loop:
    mov si, bx
    add si, si
    mov ax, quantities[si]
    cmp ax, flagged_quantity
    jae low_next
    call print_row
    pop ax
    inc ax
    push ax
    low_next:
    inc bx
    loop low_loop
    
    pop ax
    or ax, ax
    jnz low_done
    lea dx, no_low_msg
    call print_string
    call new_line
    
    low_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    low_report endp
end main