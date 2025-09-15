.MODEL SMALL
.STACK 100H
.DATA
    
    msg DB 'Enter n : $',0
    var1 db ?
    var2 db ?
    var3 db ?
    var4 db ?
    var5 db ?
    tmp  db ?
    
.CODE

MAIN PROC
     mov ax,@data
     mov ds,ax

     mov ah,09H
     lea dx,msg
     int 21H

     mov ah,01H
     int 21H
     sub al,'0'
     mov bl,al
     
     
     add al,al
     dec al
     mov var2,al
     mov var1,1h
     mov var3,1h
     mov var4,1h
     mov var5,1h

loop1:
         loop2: 
             mov ah,02h
             mov dx,023h
             int 21h
             inc var1
             mov cl,var1
             cmp cl,var3
             jle loop2
         
         loop3:
                mov ah,02h
                mov dx,020h
                int 21h
                inc var4
                mov cl,var4
                cmp cl,var2
                jle loop3

          mov al,var3  
          mov tmp,al
          cmp tmp,bl
          je M
          
          loop4:
                mov ah,02h
                mov dx,023h
                int 21h
                inc var5
                mov cl,var5
                cmp cl,tmp
                jle loop4
        
        inc var3
        cmp var3,bl
        jle loop1

M: dec tmp
    ret

E:    MAIN ENDP
END MAIN