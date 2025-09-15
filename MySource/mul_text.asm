.model small
.stack 100h
.data
    var   dw 0
    total dw 0
.code

main proc
    mov dx, @data
    mov ds, dx

    mov ax, 69d
    mov bx, 69d
    mul bx
    mov total, ax
    call dec_outp

    mov ah, 4ch
    int 21h
main endp

dec_outp proc
    push bx
    push cx
    push dx

    mov ax, total    ; Load the number to convert
    mov bx, 10d      ; Divisor (10)
    mov cx, 0        ; Counter for number of digits

lab1:   
    xor dx, dx       ; Clear DX for division
    div bx           ; Divide AX by 10, quotient in AX, remainder in DX
    push dx          ; Push remainder (0-9) onto stack
    inc cx           ; Increment digit counter
    cmp ax, 0        ; Check if quotient is 0
    jg lab1          ; Continue if quotient > 0

lab1_end:   
    pop dx           ; Pop a digit
    add dl, '0'      ; Convert to ASCII
    mov ah, 2h       ; DOS function to print character
    int 21h          ; Print the digit
    loop lab1_end    ; Repeat until CX = 0

    pop dx
    pop cx
    pop bx
    ret
dec_outp endp

end main