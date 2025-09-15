.MODEL SMALL
.STACK 100H
.DATA
    
    MSG DB 'HELLO WORLD$',0
    
.CODE

MAIN PROC
    

    MOV AH,1H
    INT 21H
    SUB AL,48D
    MOV BH,AL
    MOV BL,1H
    MOV CL,BH
    MOV CH,0H
    MOV AH,02H
    MOV DX,02AH
    MOV DX,0AH
    INT 21H
    MOV DX,0DH
    INT 21H
    
L:  
    PUSH CX
    MOV CL,BL
    MOV DX,02AH
    L1: INT 21H
        LOOP L1
        
    MOV DX,0AH
    INT 21H
    MOV DX,0DH
    INT 21H
    POP CX
    INC BL
    LOOP L
    
        
E:     MAIN ENDP
END MAIN