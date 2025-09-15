;linear search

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
    
    ; mov cl,arr[5]
    ; mov total,cl
    ; call dec_out
    ; call dec_inp
    ; call new_line
    ; call dec_out
    
    ;Array Input 
    mov bx,offset arr ; storing the base addr of array 
    mov si,0h
    mov cx,5d
    call input_arr
    call new_line
    mov bx,offset arr1 ; storing the base addr of array 
    mov si,0h
    mov cx,5d
    call input_arr
    input_arr:
         pp:
         call dec_inp
         mov dh,0h  
         mov dl,total
         mov [bx+si],dl
         call new_line
         inc si
         loop pp
    
    call new_line
    ; mov bx,offset arr ; storing the base addr of array 
    ; mov si,0h
    ; mov cx,10d
    ; print_arr:
    ;      mov dh,0h  
    ;      mov dl,[bx+si]
    ;      ;inc dl
    ;      mov total,dl
    ;      call dec_out
    ;      call new_line
    ;      inc si
    ;      ;inc si
    ;      loop print_arr

    
    ; call dec_inp
    ; mov cl,total
    ; mov sr,cl
    ; call new_line
    ; mov bx,offset arr ; storing the base addr of array 
    ; mov si,0h
    ; mov cx,10d
    ; search: 
    ;       mov dh,0h
    ;       mov dl,[bx+si]
    ;       mov total,dl
    ;       mov bl,sr
    ;       cmp bl,total
    ;       je found
    ;       inc si
    ;       loop search
          
    ; not_found:
    ;          mov ah,9h
    ;          lea dx,msg1
    ;          int 21h
    ;          mov ah,4ch
    ;          int 21h
    ; found:
    ;        mov ah,9h
    ;        lea dx,msg
    ;        int 21h


    ;      call new_line
    ;      mov bx,offset arr ; storing the base addr of array 
    ;      mov si,0h
    ;      mov cx,10d
    ;      mov count_even,0h
    ;      mov count_odd,0h
    ; find_odd:    
    ;             mov dh,0h
    ;             mov dl,[bx+si]
    ;             mov bl,1h
    ;             and bl,dl
    ;             test dl,1h
    ;             jz count_even1
    ;             call count_odd1
    ;             ll: 
    ;             inc si
    ;             loop find_odd
    
    ; mov cl,count_even
    ; cmp cl,count_odd
    ; jg print_even
    ; je print_both
    ; jmp print_odd
    ; count_even1: 
    ;               inc count_even
    ;               jmp ll
    
    ; count_odd1:   inc count_odd
    ;                ret

    ; print_even:  
    ;             mov ah,9h
    ;             lea dx,msg_ev
    ;             int 21h
    ;             mov ah,4ch
    ;             int 21h        
    ; print_odd:
    ;              mov ah,9h
    ;              lea dx,msg_od
    ;              int 21h
    ;              mov ah,4ch
    ;              int 21h
                 
    ; print_both:
    ;             mov ah,9h
    ;             lea dx,msg_both
    ;             int 21h
    ;             mov ah,4ch
    ;             int 21h
    
    mov bx,offset arr; storing the base addr of array 
    mov ax,offset arr1
    mov di,offset arr2
    mov si,0h
    mov cx,5d
    sum:
         mov dh,0h
         mov dl,[bx+si]
         mov total,dl
         mov dl,[ax+si]
         add total,dl
         mov [di+si],total
         in si
         loop sum
    
    mov bx,offset arr2 ; storing the base addr of array 
    mov si,0h
    mov cx,5d
    print_arr:
         mov dh,0h  
         mov dl,[bx+si]
         ;inc dl
         mov total,dl
         call dec_out
         call new_line
         inc si
         ;inc si
         loop print_arr
         
         
         
          
    ;enter array elements
    
   
    
    ;enter the number you want to search
   
    
    
    ;printing array elements
    
   
    
    
    jmp fin_exit
    
main endp

;function for searching




;function to print newline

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
    
lab2:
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
            
exit: 
       
       pop bx
       ret
    
dec_inp endp

fin_exit:

end main
