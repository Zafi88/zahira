page 60,132
TITLE P09CTRMN (EXE) Acepta nombres y los centra en la pantalla
;--------------------------------------------------------------------
.MODEL SMALL
.STACK 64
;--------------------------------------------------------------------
.DATA
NAMEPAR LABEL BYTE       ; Lista de parámetros nombre:
MAXLEN  DB 20            ; longitud máxima de nombre
NAMELEN DB 0             ; no. de caracteres introducidos
NAMEFLD DB 21 DUP(' ')   ; nombre introducido
PROMPT  DB 'Name? ', '$'
;--------------------------------------------------------------------
.CODE
BEGIN PROC FAR
        MOV AX,@data     ; Iniciar registros
        MOV DS,AX        ; de segmento
        MOV ES,AX
        CALL Q10CLR      ; Despejar pantalla
A20LOOP:
        MOV DX,0000
        CALL Q20CURS     ; Fijar cursor en 00,00
        CALL B10PRMP     ; Exhibir indicador
        CALL D10INPT     ; Proporciona entradas del nombre
        CALL Q10CLR      ; Despejar pantalla
        CMP NAMELEN,00   ; ¿Se ingresó el nombre?
        JE A30           ; no, salida
        CALL E10CODE     ; Fijar campana y '$'
        CALL F10CENT     ; Centra y exhibe el nombre
        JMP A20LOOP
A30:    
        MOV AX,4C00H     ; Salir a DOS
        INT 21H
BEGIN ENDP

; -------------------
; Exhibe indicador:
; -------------------
B10PRMP PROC NEAR
        MOV AH,09H       ; Petición de exhibición
        LEA DX,PROMPT
        INT 21H
        RET
B10PRMP ENDP

; -------------------
; Acepta entrada de nombre:
; -------------------
D10INPT PROC NEAR
        MOV AH,0AH       ; Petición de teclado
        LEA DX,NAMEPAR   ; entrada
        INT 21H
        RET
D10INPT ENDP

; -------------------
; Fijar campana y delimitador ‘$’
; -------------------
E10CODE PROC NEAR
        MOV BX,00        ; Reemplaza carácter Enter (0D)
        MOV BL,NAMELEN   ; con el de la campana (07)
        MOV NAMEFLD[BX],07
        MOV NAMEFLD[BX+1],'$' ; Pone el delimitador de exhibición
        RET
E10CODE ENDP

; -------------------
; Centrar y exhibir nombre
; -------------------
F10CENT PROC NEAR
        MOV DL,NAMELEN   ; Localiza columna central:
        SHR DL,1         ; divide longitud en 2,
        NEG DL           ; invierte el seguro
        ADD DL,40        ; suma 40
        MOV DH,12        ; Centra hilera
        CALL Q20CURS     ; Fija cursor
        MOV AH,09H
        LEA DX,NAMEFLD   ; Exhibe nombre
        INT 21H
        RET
F10CENT ENDP

; -------------------
; Despejar pantalla
; -------------------
Q10CLR PROC NEAR
        MOV AX,0600H     ; Petición de recorrido de pantalla
        MOV BH,30        ; Color (07 para Blanco y Negro)
        MOV CX,0000      ; De 00,00
        MOV DX,184FH     ; A 24,79
        INT 10H
        RET
Q10CLR ENDP

; -------------------
; Fijar hilera/columna de cursor
; -------------------
Q20CURS PROC NEAR
        ; ......... DX fija en entrada
        MOV AH,02H       ; Petición de ubicar cursor
        MOV BH,00        ; Página 0
        INT 10H
        RET
Q20CURS ENDP

END BEGIN
