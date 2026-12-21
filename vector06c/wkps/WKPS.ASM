; Пишется под ассемблер ASSM
;
	ORG	00100H
;
DATAIN	EQU	02000H
DATAOUT EQU	06000H
;
PRINT	EQU	0F809H
WRITE	EQU	0F818H
;
; Вывод заставок и инструкций
	LHLD	0006H
	SPHL
	LXI	H,MGDB
	CALL	WRITE
	LDA	0080H
	ANA	A
	JNZ	M1
	LXI	H,MGDB2
	CALL	WRITE
	JMP	00000H
M1:
	LDA	0005CH
	ANA	A
	JNZ	NIF
	MVI	C,019H
	CALL	0005H
	INR	A
	STA	0005CH
NIF:
	LXI	D,0005CH
	LXI	H,AFCBIN
	MVI	C,033
	CALL	MOVBLK
	LXI	D,0005CH
	LXI	H,AFCBOUT
	MVI	C,033
	CALL	MOVBLK
;
	LXI	H,AFCBOUT+9
	MVI	M,'B'
	INX	H
	MVI	M,'A'
	INX	H
	MVI	M,'K'
; Пошла программа
	MVI	C,013H	; Удаление BAK-файла
	LXI	D,AFCBOUT
	CALL	0005H
	INR	A
	JNZ	UF1
	ORA	H
	JZ	UF1
UF0:
	LXI	H,MOOD
	CALL	WRITE
	JMP	0000H
UF1:
	LXI	H,AFCBOUT+9
	MVI	M,'$'
	INX	H
	MVI	M,'$'
	INX	H
	MVI	M,'$'
;
	INX	H	;
	MVI	M,0	;	 STA	 AFCBOUT+12
	XRA	A
	STA	AFCBOUT+15
	STA	AFCBOUT+32
	MVI	C,016H
	LXI	D,AFCBOUT
	CALL	0005H
	INR	A
	JZ	UF0
;
LOOP1:
	CALL	INBYTE
	JC	EXPROG
LOOP2:
	MVI	A,01AH	; Конец файла
	CMP	C
	JZ	EXPROG
	MVI	A,00DH	; <ВК>
	CMP	C
	JZ	MWK
	MVI	A,00AH	; <ПС>
	CMP	C
	JZ	MPS
;
	CALL	OUTBYTE
	JMP	LOOP1
;
;==========================
EXPROG:
	LHLD	POUT
	DCX	H
LOOPEX:
	INX	H
	MVI	M,01AH
	MVI	A,07FH
	ANA	L
	JNZ	LOOPEX
	SHLD	OUTDSC+5
	CALL	WRBLK
;
	MVI	C,010H		; Закрыть файл
	LXI	D,AFCBOUT
	CALL	0005H
	INR	A
	JNZ	EP2
;
	LXI	H,MZF
	CALL	WRITE
	JMP	00000
;
EP2:
	LXI	D,AFCBIN
	LXI	H,AFCBOUT+16
	MVI	C,012
	CALL	MOVBLK
	LXI	D,AFCBIN
	LXI	H,AFCBIN+16
	MVI	C,009
	CALL	MOVBLK
	LXI	H,AFCBIN+16+9
	MVI	M,'B'
	INX	H
	MVI	M,'A'
	INX	H
	MVI	M,'K'
;
	MVI	C,017H
	LXI	D,AFCBIN
	CALL	0005H
;
	MVI	C,017H
	LXI	D,AFCBOUT
	CALL	0005H
;
	JMP	00000H
;
;==========================
;
MWK:				; Встречен код 00DH
	CALL	OUTBYTE
	CALL	INBYTE
; конец не проверяем
	MVI	A,00AH
	CMP	C
	JZ	MWK2
	PUSH	B
		MVI	C,00AH
		CALL	OUTBYTE
	POP	B
MWK2:
	CALL	OUTBYTE
	JMP	LOOP1
;
;
MPS:				; Встречен код 00AH
	MVI	C,00DH
	CALL	OUTBYTE
	MVI	C,00AH
	CALL	OUTBYTE
;
	CALL	INBYTE
	JC	EXPROG
	MVI	A,00DH
	CMP	C
	JNZ	LOOP2
	JMP	LOOP1

;
;
STRING:
	PUSH	H
	PUSH	B
		MOV	C,M
		CALL	PRINT
	POP	B
	POP	H
	INX	H
	DCR	C
	JNZ	STRING
	RET
;
;
OUTBYTE:
; Вход - C
; Флаг CY - ошибка записи
	LDA	FOR
	ANA	A
	JZ	$+5
	STC
	RET
;
	LHLD	POUT
	MOV	M,C
	INX	H
	SHLD	POUT
	LXI	D,-DATAOUT-4000H
	DAD	D
	RNC		; CY = 0
	LXI	H,DATAOUT
	SHLD	POUT
	LXI	H,DATAOUT+04000H
	SHLD	OUTDSC+5
WRBLK:
	LXI	H,DATAOUT
	SHLD	OUTDSC+3
	MVI	C,032H
	LXI	D,BBP2
	CALL	0005H
	ANA	A
	RZ
	STA	FOR
	LXI	H,MHZ
	JMP	ME
;
;
INBYTE:
; Возврат байта - C
; Флаг CY - конец файла, дальше читать нечего
	LDA	FR
	ANA	A
	CZ	RDBLK
	RC		; CY = 1
	LHLD	PIN
	MOV	C,M
	INX	H
	SHLD	PIN
	XCHG
	LHLD	INDSC+3
	MOV	A,D
	CMP	H
	CMC
	RNC		; CY = 0
	MOV	A,E
	CMP	L
	CMC
	RNC		; CY = 0
; Значения сравнялись
	XRA	A
	STA	FR	; Надо читать данные
	RET		; CY = 0
;
RDBLK:
	LDA	FPD
	ANA	A
	JZ	$+5
	STC
	RET
;
	LXI	H,DATAIN
	SHLD	INDSC+3
	LXI	H,DATAIN+04000H
	SHLD	INDSC+5
	MVI	C,032H
	LXI	D,BIOSBP
	CALL	0005H
	ANA	A
	JZ	RDBLK1
	CPI	002H
	JZ	RDBLK2
	LXI	H,MHD
ME:
	CALL	WRITE
	STC
	RET		; CY = 1
;
RDBLK2:
	STA	FPD
RDBLK1:
	LHLD	INDSC+3
	LXI	D,-DATAIN-2
	DAD	D
	CMC
	RC		; CY = 1
	LXI	H,DATAIN
	SHLD	PIN
	MVI	A,0FFH
	STA	FR
	RET		; CY = 0
;
MOVBLK:
	LDAX	D
	MOV	M,A
	INX	H
	INX	D
	DCR	C
	JNZ	MOVBLK
	RET
;
;
BIOSBP:
	DB	081H	; Прямой обмен с файлом
	DW	INDSC
INDSC:
	DB	000H
	DW	AFCBIN
	DW	DATAIN
	DW	DATAIN+04000H
;
BBP2:
	DB	081H
	DW	OUTDSC
OUTDSC:
	DB	0FFH	; Запись файла
	DW	AFCBOUT
	DW	DATAOUT
	DW	DATAOUT
;
AFCBIN: 	DS	33
AFCBOUT:	DS	33
CONBUF: 	DB	3,0,0,0,0
;
;
FR:	DB	0		; Флаг необходимости чтения
FPD:	DB	0		; Флаг того, что читать больше нечего
FOR:	DB	0		; Флаг ошибки при записи
PIN:	DW	DATAIN		; Указатель при чтении
POUT:	DW	DATAOUT 	; Указатель при записи
;
MENDF:
	DB	00DH,00AH,';',00DH,00AH,009H,'END',00DH,00AH
MENENDF:
;
MHD:	DB	00DH,00AH
	DB	'Ошибка чтения файла',0
MHZ:	DB	00DH,00AH
	DB	'Ошибка записи файла',0
MZF:	DB	00DH,00AH
	DB	'Ошибка закрытия файла',0
MOOD:	DB	00DH,00AH
	DB	'Ошибка обмена с диском',0
MGDB:	DB	01BH,05BH,00DH,00AH,00DH,00AH,00DH,00AH
	DB	'Программа подстановки кодов',00DH,00AH
	DB	'<ВК> <ПС> в текстовые файлы',00DH,00AH
	DB	'    (C) Терентьев С.В. 1999',00DH,00AH,0
MGDB2:	DB	00DH,00AH
	DB	'Формат командной строки:',00DH,00AH
	DB	'WKPS ИМЯ_ФАЙЛА',00DH,00AH,0
;
	END
