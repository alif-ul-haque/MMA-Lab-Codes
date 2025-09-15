
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

.DATA

T DB 'TRUE$'
F DB 'FALSE$' 
   
.CODE

MAIN PROC

       MOV AH,1H
       INT 21H
       MOV VAR1,AH
       MOV AH,1H
       INT 21H
       MOV VAR2,AH

L:     
       
       MOV BL,VAR1
       MOV BH,VAR2
             

MAIN ENDP
END MAIN




