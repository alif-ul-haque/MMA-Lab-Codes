.model small
.stack 100h
.data
a db ?
b db ?
ans db ?
i db ?
j db ?
crg db 0dh,0ah,'$'

.code
main proc 

mov dx,@data
mov ds,dx

; giving decimal output for a^2+2ab+b^2 

mov ah,1h
int 21h
sub al,'0'
mov a,al

mov ah,9h
lea dx,crg
int 21h

mov ah,1h
int 21h
sub al,'0'
mov b,al

mov ah,9h
lea dx,crg
int 21h

mov al,a
mul a
mov ans,al

mov al,2
mul a
mul b
add ans,al

mov al,b
mul b
add ans,al

mov i,10d
mov j,0h
mov cx,0h
mov al,ans
output:    cmp al,0h
           je print
           mov al,ans
           mov ah,0h
           div i
           mov ans,al
           push ax
           inc cx
           jmp output
           


print: 
        pop bx
        mov ah,2h
        mov dh,0h
        mov dl,bh
        add dl,'0'
        int 21h
        loop print



; mov ah,4ch
; int 21h

main endp
end main



