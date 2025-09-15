.model small
.stack 100h
.data 

    arr db  10 dup(10)
    arr1 db 10 dup(10)
    arr2 db 10 dup(10)
    ;arr db 10 dup(0)
    total db 0
    count db 0
    sr db 0
    msg db "Found$"
    msg1 db "Not Found$"
    msg_ev db "Even Array$"
    msg_od db "Odd Array$"
    msg_both db "Both$"
    count_even db 0
    count_odd db 0

.code

main proc

    mov ax,@data
    mov ds,ax
    
    mov cx,5d
    mov bx,offset arr
    mov si,0h
    call arr_in
    
    mov cx,5d
    mov bx,offset arr1
    mov si,0h
    call arr_in
    


;mov bx,offset arr
mov si,0h
mov cx,5d
arr_sum:
          ;mov bx,offset arr
          mov al,[arr+si]
          mov total,al
          ;mov bx,offset arr1
          mov al,[arr1+si]
          add total,al
          ;mov bx,offset arr2
          mov al,total
          mov [arr2+si],al
          inc si
          loop arr_sum


mov bx,offset arr2
mov si,0h
mov cx,5d
arr_out:
          mov al,[bx+si]
          mov total,al
          call dec_out
          call new_line
          inc si
          loop arr_out
          

mov ah,4ch
int 21h      


arr_in proc
         call dec_inp
         mov al,total
         mov [bx+si],al
         call new_line
         inc si
         loop arr_in
         ret
arr_in endp

new_line proc 
    push dx
    mov dx,0ah
    mov ah,02h
    int 21h
    mov dx,0dh
    int 21h
    pop dx
    ret
    
new_line endp


;function for decimal output
dec_out proc
    push bx 
    push cx
    push dx
    mov count,0
    mov dx,0
    mov ax,0
    mov al,total
    
lab2: ;123 3 2 1
        mov bl,10
        mov ah,0
        div bl
        
        mov dl,ah
        push dx
        inc count
        
        cmp al,0
        jne lab2
        
        
        mov cx,0
        mov dx,0
        mov cl,count
        
l:
            pop dx
            add dl,'0'
            mov ah,02h
            int 21h
            loop l
            
        
        pop dx
        pop cx
        pop bx
        ret
    
dec_out endp


;function for decimal input

dec_inp proc 
       push bx
       mov bx,0
       mov total,0
       mov ah,01
       int 21h
       
lab:
            cmp al,0dh
            je exit
            sub al,'0'
            mov bl,al
            mov al,10
            mul total
            add al,bl
            mov total,al
            
            
            mov ah,01h
            int 21h
            jmp lab
         ;total = total*10+rem 
exit: 
       
       pop bx
       ret
    
dec_inp endp

fin_exit:

end main
