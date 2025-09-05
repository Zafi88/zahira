.MODEL SMALL  pasar a minuscula ;angy rivera 2420231060 
;;
.CODE         

ORG     100H
BEGIN:  JMP     MAIN

TITLEX  DB      'ELECTRONICA DIGITAL'

MAIN    PROC    NEAR
        LEA     BX,TITLEX        ;Primer carácter a cambiar
        MOV     CX,19              ;No. de caracteres a cambiar

B20:    
        MOV     AH,[BX]            ;Carácter de TITLEX
        CMP     AH,41H             ;Es
        JB      B30                ; letra
        CMP     AH,5AH             ; minuscula
        JA      B30                ; ¿letra?
        ADD     AH,20H       ;Si - convertirla
        MOV     [BX],AH            ;Restaurar en TITLEX

B30:
        INC     BX                 ;Establecer para siguiente carácter
        LOOP    B20                ;Iterar 26 veces
        MOV     AX,4C00H           ;Hecho -- salida
        INT     21H
MAIN    ENDP
        END     BEGIN