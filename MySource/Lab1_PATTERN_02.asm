.MODEL SMALL
.STACK 100H
.DATA
    
    MSG DB 'HELLO WORLD$',0
    
.CODE

MAIN PROC
    

    MOV AH,1H
    INT 21H
    SUB AL,48D
    MOV AH,0H
    MOV SI,AX
    MOV CX,1
    
OUTER: 
       MOV BX,1
       INNER: 
              
            MOV DX,02AH
            
            MOV AH,02H
            INT 21H
              
            INC BX
            CMP BX,CX
            JLE INNER
            
       MOV AH,02H
       MOV DX,0AH
       INT 21H
       MOV AH,02H
       MOV DX,0DH
       INT 21H
       
       
       
       
       
       INC CX
       CMP CX,SI
       JLE OUTER
    
    
        
       MAIN ENDP
END MAIN