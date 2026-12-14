;
	EXTRN	@INIT, @EXIT, @PLTR, @IDOS, @EDOS
;
DATA:	EQU	01000H
;----------------------------------------------------------------
	JMP	START
;
	DB	' VTXT512F  310082 Украина г. Харьков пр. Московский дом 198/2'
	DB	' кв. 8 Третьяков Андрей Леонидович. ??.12.1997г. '
;
START:	LXI	SP,00100H
	LXI	H,TXTBEG
	CALL	0F818H
;
	LDA	00007H
	LXI	H,TXTDOS
	CPI	0C0H
	JC	EXIT0
;
	LXI	H,0005CH+9
	MVI	A,'Z'
	CMP	M
	JNZ	ERROR
	INX	H
	MVI	A,'G'
	CMP	M
	JNZ	ERROR
	INX	H
	MVI	A,'4'
	CMP	M
	JZ	NORMA
;
ERROR:	LXI	H,TXTHLP
;
EXIT0:	CALL	0F818H
	CALL	0F803H
	JMP	00000H
;
TXTBEG: DB	00DH,00AH,'Программа для отображения текстовых'
	DB	00DH,00AH,' файлов знакогенератором типа  ZG4'
	DB	00DH,00AH,'	в режиме  512x256 точек.'
	DB	00DH,00AH,' (C) Третьяков А. Л.  23.10.1997г.'
	DB	00DH,00AH,0
;
TXTDOS: DB	00DH,00AH,'Работает только в ДОС Т-34',0
;
TXTHLP: DB	00DH,00AH,'Формат командной строки:'
	DB	00DH,00AH,'VTXT512 имя_знакогенератора имя_текстового_файла'
	DB	00DH,00AH
	DB	00DH,00AH,'Управление:'
	DB	00DH,00AH,'УС - выход в ДОС'
	DB	00DH,00AH,'СС - переход к следующей странице'
	DB	00DH,00AH,'РУС/LAT - выгрузить содержимое экрана в'
	DB	'формате SPR',0
;----------------
NORMA:
; сохранить имя TXT
	LXI	B,0006CH
	LXI	D,BAKNAME
	MVI	L,12
	CALL	PEREN
; загрузить ZG4
	LXI	H,DATA
	CALL	LOAD
; загрузить TXT
	LXI	B,BAKNAME
	LXI	D,0005CH
	MVI	L,12
	CALL	PEREN
;
	CALL	ENDZG4
	SHLD	ADDRES
	CALL	LOAD
;
	LXI	D,00100H
	CALL	@INIT
	LXI	D,PALIT
	CALL	@PLTR
	HLT
	DI
	MVI	A,010H
	OUT	2
;
; максимальный Y
	MVI	D,0
	LXI	H,DATA
	MVI	C,255
MAX1:	MVI	A,1
	CMP	M
	JZ	MAX3
	INX	H
	LDA	MAXY
	CMP	M
	JNC	MAX2
	MOV	A,M
	STA	MAXY
MAX2:	DCX	H
MAX3:	MOV	E,M
	DAD	D
	DCR	C
	JNZ	MAX1
;
	JMP	BEGGIN
;================================================================
NEWLST: IN	1
	ANI	01000000B
	JZ	EXIT
	IN	1
	ANI	00100000B
	JNZ	NEWLST
; новая страница
BEGGIN: LDA	MAXY
	CMA
	STA	CURY
	LXI	H,00000H
	SHLD	CURX
	LXI	H,08000H
	XRA	A
CLSSCR: MOV	M,A
	INX	H
	CMP	H
	JNZ	CLSSCR
	JMP	ZERRO0
;----------------
NEWSTR: LDA	CURY
	LXI	H,MAXY
	SUB	M
	JC	NEWLST	; весь экран заполнен
	STA	CURY
	LXI	H,00000H
	SHLD	CURX
; обнуление массива пустот
ZERRO0: LXI	H,MPUSTO
	XRA	A
ZERRO:	MVI	M,0
	INX	H
	DCR	A
	JNZ	ZERRO
;----------------
; перенос в буфер символов
	LXI	H,MSYMBL
	MVI	M,00DH
	SHLD	ADDRMS
	LXI	H,00000H
	SHLD	POISK4+1
	LHLD	ADDRES
; убрать пробел вначале строки
	MVI	A,' '
	CMP	M
	JNZ	POISK1
	INX	H
;
POISK1: MOV	A,M
	CPI	01AH	; конец
	JZ	POISK0
	CPI	00DH	; вк
	JNZ	POISK2
	INX	H
	INX	H
	MOV	A,M
	DCX	H
	CPI	'	'
	MVI	A,' '
	JNZ	POISK2
	INX	H	; не форматировать
POISK0: SHLD	ADDRES
	LHLD	ADDRMS
	MVI	M,00DH
	JMP	WRTSTR
;
POISK2: PUSH	H
		CPI	' '
		JNZ	POISK3
; обнаружено начало слова
		SHLD	ADDRES
		LHLD	POISK4+1
		SHLD	BAKDLN
		LHLD	ADDRMS
		SHLD	BAKAMS
; перенести символ
POISK3: 	LHLD	ADDRMS
		MOV	M,A
		INX	H
		SHLD	ADDRMS
; определить ширину символа
		CALL	ADRSYM
		INX	H
		INX	H
		MOV	E,M
		MVI	D,0
POISK4: 	LXI	H,00000H
		DAD	D
		MVI	A,2
		CMP	H
		SHLD	POISK4+1
	POP	H
	INX	H
	JNZ	POISK1
; строка закончилась
; проверяем куда вставлять пустоты
	LHLD	BAKAMS
	MVI	M,00DH
; кол-во пустот
	LHLD	BAKDLN
	MOV	A,L
	CMA
	MOV	C,A
	ANA	A
	JZ	WRTSTR
; распределение пустот
PUSTO1: LXI	H,MPUSTO-1
	LXI	D,MSYMBL-1
PUSTO2: INX	D
	INX	H
	LDAX	D
	CPI	00DH
	JZ	PUSTO1
	CPI	' '
	JNZ	PUSTO2
	INR	M
	DCR	C
	JNZ	PUSTO2
;
;--------------------------------ВЫВОД СТРОКИ----------------
WRTSTR: LXI	H,MSYMBL
	SHLD	ADDRMS
	LXI	H,MPUSTO
	SHLD	ADDRMP
;
; вывод строки
NEWSYM: LHLD	ADDRMS
	MOV	A,M
	STA	SYMBOL
	INX	H
	SHLD	ADDRMS
	CPI	00DH	; вк
	JZ	NEWSTR
	CALL	PUT
; сколько пустот вставлять
	LHLD	ADDRMP
	MOV	C,M
	INX	H
	SHLD	ADDRMP
; СМЕСТИТЬ КУРСОР ВПРАВО
	LDA	SYMBOL
	CALL	ADRSYM
	MVI	A,1
	CMP	M
	JZ	NEWSYM
	INX	H
	INX	H
	MOV	A,M
	ADD	C
	MOV	E,A
	MVI	D,0
	LHLD	CURX
	DAD	D
	SHLD	CURX
	JMP	NEWSYM
;
;--------------------------------АДРЕС СИМВОЛА----------------
; A - код символа
ADRSYM: LXI	H,DATA
	ANA	A
	RZ
	MVI	D,0
ADRS1:	MOV	E,M
	DAD	D
	DCR	A
	JNZ	ADRS1
	RET
;
ENDZG4: MVI	A,255
	CALL	ADRSYM
	MOV	E,M
	DAD	D
	RET
;================================PUT================
PUT:	CALL	ADRSYM
	MVI	A,1
	CMP	M
	RZ
;
	INX	H
	MOV	C,M	; размер по Y
	INX	H
	MOV	B,M	; размер по X
	MOV	A,M
	STA	PUT2+1
	SHLD	ADRCOL
	MVI	A,1
	STA	PUT1+1
	LDA	CURY
	MOV	E,A
	LHLD	CURX
;----------------
PUT1:	MVI	A,1
	RRC
	STA	PUT1+1
	JNC	PUTT1
	PUSH	H
		LHLD	ADRCOL
		INX	H
		SHLD	ADRCOL
		MOV	A,M
	POP	H
	JMP	PUTT2
PUTT1:	MVI	A,0
PUTT2:	RLC
	STA	PUTT1+1
	JNC	PUT3
;
	PUSH	B
		PUSH	D
			PUSH	H
				CALL	PLOT1
			POP	H
		POP	D
	POP	B
PUT3:	INX	H
	DCR	B
	JNZ	PUT1
	LHLD	CURX
PUT2:	MVI	B,0
	INR	E
	DCR	C
	JNZ	PUT1
	RET
;----------------
EXIT:	CALL	@EXIT
	JMP	00000H
;================================LOAD================
; HL - куда
LOAD:	SHLD	EXDSC+3
	LXI	H,0807FH
	SHLD	EXDSC+5
;
	CALL	FILL0
;
	MVI	C,032H
	LXI	D,BIOSBP
	CALL	00005H
; Обработать ошибки
;----------------
FILL0:
	LXI	H,0005CH+012
	XRA	A
	MVI	C,022
LOOPFIL0:
	MOV	M,A
	INX	H
	DCR	C
	JNZ	LOOPFIL0
	RET
;
;--------------------------------ПЕРЕНЕСТИ ЧЕГО НИБУДЬ----------------
; BC - ОТКУДА
; DE - КУДА
; L  - СКОЛЬКО
PEREN:	LDAX	B
	STAX	D
	INX	B
	INX	D
	DCR	L
	JNZ	PEREN
	RET
;----------------
; Нарисовать точку
; E  - Y (0-255)
; HL - X (0-511)
PLOT1:	MOV	A,H
	RRC
	MOV	A,L
	RAR
	MVI	D,0E0H	; четная
	JNC	CETNYJ
	MVI	D,0A0H	; нечетная
CETNYJ: MOV	L,A
	ANI	11111000B
	RRC
	RRC
	RRC
	ADD	D
	MOV	D,A
;
	MVI	A,00000111B
	ANA	L
	MOV	L,A
	MVI	H,0
	LXI	B,BIT
	DAD	B
	MOV	A,M
;
	XCHG
	ORA	M
	MOV	M,A
	RET
;
BIT:	DB	10000000B
	DB	01000000B
	DB	00100000B
	DB	00010000B
	DB	00001000B
	DB	00000100B
	DB	00000010B
	DB	00000001B
;
;================================================================
PALIT:	DB	0,255,0,0,255,0,0,0,0,0,0,0,0,0,0,0
BAKNAME:
	DS	12
;
MAXY:	DB	0
CURY:	DB	0
CURX:	DB	0,0
;
ADRCOL: DB	0,0
ADDRES: DB	0,0
SYMBOL: DB	0
;
RAZMX:	DB	0
RAZMY:	DB	0
;
BAKDLN: DB	0,0
;
ADDRMP: DW	MPUSTO
MPUSTO: DS	256
ADDRMS: DW	MSYMBL
BAKAMS: DW	MSYMBL
MSYMBL: DS	256
;
BIOSBP: DB	129	; Прямой обмен с файлом
	DW	EXDSC	; Дескриптор операции
EXDSC:	DB	000H	; Чтение
	DW	0005CH
	DW	DATA
	DW	0807FH
;
	END
