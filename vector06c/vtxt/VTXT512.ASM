;
	EXTRN	@INIT, @EXIT, @PLTR, @IDOS, @EDOS
;
DATA:	EQU	01000H
;----------------------------------------------------------------
	JMP	START
;
	DB	' VTXT512 версия от 16.02.1997г. 310082 Украина г. Харьков'
	DB	' пр. Московский дом 198/2 кв. 8 Третьяков Андрей Леонидович. '
;
START:	LXI	SP,00100H
	MVI	C,009H
	LXI	D,TXTBEG
	CALL	00005H
;
	LDA	00007H
	CPI	0C0H
	LXI	D,TXTDOS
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
ERROR:	LXI	D,TXTHLP
EXIT0:	MVI	C,009H
	CALL	00005H
	JMP	00000H
;
TXTBEG: DB	00DH,00AH,'  Утилита отображения текстовых'
	DB	00DH,00AH,'файлов знакогенератором типа  ZG4'
	DB	00DH,00AH,'	в режиме  512x256 точек.'
	DB	00DH,00AH,'(C) Третьяков А. Л.	16.02.1998г.'
	DB	00DH,00AH,'$'
;
TXTDOS: DB	00DH,00AH,'Работает только в ДОС Т-34',7,7,7,'$'
;
TXTHLP: DB	00DH,00AH,'Формат командной строки:'
	DB	00DH,00AH,'VTXT512 имя_знакогенератора имя_текстового_файла'
	DB	00DH,00AH
	DB	00DH,00AH,'Управление:'
	DB	00DH,00AH,'УС - выход в ДОС'
	DB	00DH,00AH,'СС - переход к следующей странице'
	DB	00DH,00AH,'РУС/LAT - выгрузить содержимое экрана в'
	DB	' формате SPR',7,7,7,'$'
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
	LDA	MAXY
	CMA
	STA	CURY
;----------------
; генерация матрицы точек
	LXI	H,00F00H
	MVI	A,10000000B
GENMAT: MOV	M,A
	RRC
	INR	L
	JNZ	GENMAT
;
	JMP	BEGIN
;
;================================ВЫВОД ТЕКСТА================
NEWSYM: LHLD	ADDRES
	MOV	A,M
	STA	SYMBOL
	INX	H
	SHLD	ADDRES
;
	LDA	SYMBOL
	CPI	00DH	;	ВК
	JZ	NEWSTR
	CPI	01AH	;	КОНЕЦ
	JZ	PAUSE
	CALL	ADRSYM	;	ПЕРЕНОС СТРОКИ
	INX	H
	INX	H
	MOV	E,M
	MVI	D,0
	LHLD	CURX
	DAD	D
	MVI	A,1
	CMP	H
	JNC	WRITE
;				ВОЗВРАТ КАРЕТКИ
NEWSTR: LDA	CURY
	LXI	H,MAXY
	SUB	M
	JC	PAUSE
	STA	CURY
	LXI	H,00000H
	SHLD	CURX
;				ВЫВОД СИМВОЛА
WRITE:	LDA	SYMBOL
	CALL	ADRSYM
	MVI	A,1
	CMP	M
	JZ	CURP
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
;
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
				MOV	A,H	; установка точки
				RRC
				MOV	A,L
				RAR
				MVI	D,0E0H	; четная
				JNC	CETNYJ
				MVI	D,0A0H	; нечетная
CETNYJ: 			MOV	L,A
				ANI	11111000B
				RRC
				RRC
				RRC
				ADD	D
				MOV	D,A
;
				MVI	H,00FH
				LDAX	D
				ORA	M
				STAX	D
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
;
; СМЕСТИТЬ КУРСОР ВПРАВО
CURP:	LDA	SYMBOL
	CALL	ADRSYM
	MVI	A,1
	CMP	M
	JZ	NEWSYM
	INX	H
	INX	H
	MOV	E,M
	MVI	D,0
	LHLD	CURX
	DAD	D
	SHLD	CURX
	JMP	NEWSYM
;
;--------------------------------АДРЕС СИМВОЛА----------------
;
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
;----------------
NEWLST: LDA	MAXY
	CMA
	STA	CURY
	LXI	H,00000H
	SHLD	CURX
BEGIN:	LXI	H,08000H
	XRA	A
CLSSCR: MOV	M,A
	INX	H
	CMP	H
	JNZ	CLSSCR
	JMP	WRITE
;
;================================================================
PAUSE:	IN	1
	ANI	00100000B
	JZ	NEWLST
	IN	1
	ANI	01000000B
	JZ	EXIT
	IN	1
	ANI	10000000B
	JNZ	PAUSE
;
;--------------------------------ЗАПОМИНАНИЕ В ФОРМАТЕ SPR----------------
;
GETSPR: LXI	B,PALSPR
	LXI	D,DATA
	MVI	L,16
	CALL	PEREN
;
; Паковка графики в формате SPR
; Первые 10H байт палитры заносятся внешней программой!
; На входе в DE - адрес начала области,
; куда помещать пакованные данные.
; На выходе в HL - адрес следующего за последним
; байта данных.
;
SPRPACK:
	LXI	H,08000H	; Начало непакованных данных
	XRA	A
	STAX	D
	INX	D
	STAX	D
	INX	D
;
SPRLOOP1:
	XRA	A
	ORA	H
	JZ	SPRTUTU
;
	MOV	A,M
	INX	H
	CMP	M
	DCX	H
	JNZ	SPRARRAY
;
SPRFILL:
	MVI	C,081H
SPRLOOP2:
	INR	L
	JNZ	SPRPM1
	INR	H
	JZ	SPREXFILL
SPRPM1:
	CMP	M
	JNZ	SPREXFILL
	INR	C
	JM	SPRLOOP2
	DCR	C
SPREXFILL:
	STAX	D
	INX	D
	MOV	A,C
	STAX	D
	INX	D
	JMP	SPRLOOP1
;
SPRARRAY:
	MVI	C,000H
SPRLOOP3:
;	В HL - источник
;	В DE - приемник
	MOV	A,M
	STAX	D
	INX	D
	INR	C
	INR	L
	JNZ	SPRPM2
	INR	H
	JZ	SPREXARR
SPRPM2:
	MVI	A,07FH
	CMP	C
	JZ	SPREXARR
;
	MOV	A,M
	INX	H
	CMP	M
	DCX	H
	JNZ	SPRLOOP3
;
SPREXARR:
	MOV	A,C
	STAX	D
	INX	D
	JMP	SPRLOOP1
;
SPRTUTU:
	XCHG
	PUSH	H
		MVI	C,080H
		XRA	A
A0F7F:
		MOV	M,A
		INX	H
		DCR	C
		JNZ	A0F7F
	POP	H
	LXI	B,TIPSPR
;
;================================ВЫГРУЗКА================
;	HL - ПОСЛЕДНИЙ БАЙТ ФАЙЛА
;	BC - ТИП ФАЙЛА
SAVE:	SHLD	EXDSC+5
	LXI	H,01000H
	SHLD	EXDSC+3
;
	LXI	D,0005CH+9
	MVI	L,3
	CALL	PEREN

;
	CALL	FILL0
	CALL	@IDOS
; Удаление файла
	LXI	D,0005CH
	MVI	C,013H
	CALL	0005H
; Создание файла
	LXI	D,0005CH
	MVI	C,16H
	CALL	0005H
;
	CALL	FILL0
	MVI	A,0FFH
	STA	EXDSC
;
	LXI	D,BIOSBP
	MVI	C,032H
	CALL	0005H
;
	LXI	D,0005CH
	MVI	C,010H		; Закрытие файла
	CALL	0005H
; Обработки ошибок ?
	CALL	@EDOS
;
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
;================================================================
PALIT:	DB	0,255,0,0,255,0,0,0,0,0,0,0,0,0,0,0
PALSPR: DB	0,164,255,255,164,255,255,255,255,255,255,255,255,255,255,255
TIPSPR: DB	'SPR'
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
BIOSBP: DB	129	; Прямой обмен с файлом
	DW	EXDSC	; Дескриптор операции
EXDSC:	DB	000H	; Чтение
	DW	0005CH
	DW	DATA
	DW	0807FH
;
	END
