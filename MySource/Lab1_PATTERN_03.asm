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
    MOV AH,02H
    MOV DX,0AH
    INT 21H
    MOV AH,02H
    MOV DX,0DH
    INT 21H
    
OUTER:
       MOV DI,SI
       SUB SI,CX
       INC SI
       MOV BX,SI
       MOV SI,DI
       INNER: 
              
            MOV DX,BX
            ADD DX,48D
            MOV AH,02H
            INT 21H
              
            DEC BX
            CMP BX,CX
            JGE INNER
            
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