; Программа KODIR. Разработка начата 5.06.1994 г.
;
	ORG	0100H
;
MDOS:		EQU	00H
BDOS:		EQU	05H
PRER:		EQU	39H
KSREZ:		EQU	39H
PRER2:		EQU	3BH
KSSTART:	EQU	3DH
KSEND:		EQU	3FH
COLOR:		EQU	41H
KODSTART:	EQU	43H
KODEND:		EQU	45H
KEY2:		EQU	47H
KEY:		EQU	0F803H
KODTEK:		EQU	KEY+1
PRINT:		EQU	0F809H
HEX:		EQU	0F815H
PRINTT:		EQU	0F818H
;
;
OSN:
;--------------------------------------------------
BL1:	; не кодируется
;
	DB	0,0,0
	JMP	NAC
	JMP	EXIT
	JMP	NOWORK
	JMP	BUSREST
	JMP	KS
	JMP	KSSCREEN
	JMP	BUFKS
	JMP	PRNIND
	JMP	CLS
	JMP	RESTFILE
;
	DW	INDFILE
	DW	FILESTART
	DW	FILEEND
	DW	KSFILE
	DW	ZAST
;
TEKDISK:DB	0
SHRIFT:	DB	0
	DB	0,0
;
; блок управления файлом
BUF:
DISK:	DB	0		; диск
I1:	DB	'KODIR   '	; имя
F1:	DB	'COM'		; расшир.
K3:	DB	0		; 3K
C1:	DB	0		; C1
C2:	DB	0		; C2
C4:	DB	0		; C4
B0:	DB	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0	; B0 - B15
T3:	DB	0		; T3
;
CLSTXT:	DB	1BH,45H,0CH,0FH,0
;
	DW	INW
;
K33:	DB	0
K34:	DB	0
;
;
NAC:
	LXI	H,0
	DAD	SP
	SHLD	SHRIFT+1
	LXI	H,CLSTXT
	CALL	PRINTT
	HLT
	MVI	C,19H
	CALL	BDOS
	STA	TEKDISK	; запомнили начальный диск
; уст. прогр. самоуничтож.
	MVI	A,21H
	STA	000
	STA	005
	LXI	H,0B9AFH	; XRA A    CMP C
	SHLD	008
	LXI	H,10CAH		; JZ 10
	SHLD	00AH
	LXI	H,0E900H	; 00  PCHL
	SHLD	00CH
;
	LHLD	001
	SHLD	SBR2+1
	MVI	A,0D7H		; RST 2
	STA	003
	LHLD	6
	DCX	H
	SHLD	SBR+1
;
	LXI	H,SBR
	LXI	D,10H
	MVI	C,15
SBR1:	MOV	A,M
	STAX	D
	INX	H
	INX	D
	DCR	C
	JNZ	SBR1
	LXI	H,0
	SHLD	30H
	SHLD	32H
	SHLD	34H
	JMP	SBR3
;
SBR:
	LXI	H,0
	MVI	M,0
	DCX	H
	MOV	A,H
	ORA	A
	JNZ	13H
SBR2:
	JMP	MDOS
SBR3:
	JMP	FORMAT
;
; перенос 80H -> 0B680H
	LXI	H,80H
	LXI	D,0B680H
	MVI	C,07FH
PER:	MOV	A,M
	STAX	D
	INX	H
	INX	D
	DCR	C
	JNZ	PER
;
	LXI	SP,100H
;
	LXI	H,BL3
	PUSH	H
; инв. блок 2
INWER:
	LHLD	0FFBFH
	SHLD	COLOR
	LXI	H,0
	SHLD	0FFBFH
	HLT
	DI
INWER4:	MVI	C,0CH
	CALL	PRINT
	MVI	D,25
INWER3:	LXI	H,INWERTXT
	CALL	PRINTT
	DCR	D
	JNZ	INWER3
	XRA	A
	OUT	10H
	LXI	H,BL2
	LXI	D,0A100H
	LXI	B,BL2END-BL2-1
INWER1:
	LDAX	D
	CMA
	XRA	M
	MOV	M,A
	INX	H
	INX	D
	DCX	B
	MOV	A,B
	ORA	C
	JNZ	INWER1
	MVI	A,23H
	OUT	10H
	LXI	H,CLSTXT
	CALL	PRINTT
;
INWER2:	NOP	;RET
;
	INX	H
	MOV	E,M
	INX	H
	MOV	D,M
	PUSH	D
	LHLD	COLOR
	SHLD	0FFBFH
	EI
	HLT
	XRA	A
	STA	BR
	JMP	BUS
;	JMP	INW
;
INWERTXT:	DB	0DH,0AH,'KODIR!',0
KTEXT2:	DB	0DH,0AH,'Нет места на диске.',0
KTEXT3:	DB	0DH,0AH,'Нет места в оглавлении.',0
KTEXT4:	DB	0DH,0AH,'Ошибка записи на диск.',0
;
BL1END:
;------------------------------------------------
BL2:
;
NOTXT:	DB	0CH,1BH,59H,20H+12,20H+28,'В доступе отказано !!!',0
ENDTXT:	DB	1BH,59H,36H,20H,0
;
NOWORK:
	LXI	H,NOTXT
; выход
EXIT1:
	CALL	PRINTT
EXIT:
	LDA	TEKDISK
	MOV	E,A
	MVI	C,0EH
	CALL	BDOS	; восст. тек. диск
	CALL	BUSREST
	LXI	H,ENDTXT
	CALL	PRINTT
	RST	2
;
; изменение полей БУС
BUS:
	LDA	BR
	ORA	A
	RNZ
	DI
	LHLD	PRER
	SHLD	PRER2
	LHLD	KEY+1
	SHLD	KEY2
	MVI	A,0C9H
	STA	38H
	STA	BR
	LXI	D,B1
	CALL	BUSREST1
	STA	CONIN
	LXI	D,BR1
	CALL	BUSREST1
	LXI	D,B2
	CALL	BUSREST1
	STA	CONIN+1
	LXI	D,BR2
	CALL	BUSREST1
	LXI	D,B3
	CALL	BUSREST1
	STA	CONOUT
	LXI	D,BR3
	CALL	BUSREST1
	LXI	D,B4
	CALL	BUSREST1
	STA	CONOUT+1
	LXI	D,BR4
	CALL	BUSREST1
	LXI	H,3333H
	SHLD	36H
	RET
;
; реставрация полей БУС
BUSREST:
	LDA	BR
	ORA	A
	RZ
	XRA	A
	STA	BR
	DI
	MVI	A,0C3H
	STA	38H
	LHLD	PRER2
	SHLD	PRER
	LHLD	KEY2
	SHLD	KEY+1
	LDA	CONIN
	STA	BR1+2
	LXI	D,BR1
	CALL	BUSREST1
	LDA	CONIN+1
	STA	BR2+2
	LXI	D,BR2
	CALL	BUSREST1
	LDA	CONOUT
	STA	BR3+2
	LXI	D,BR3
	CALL	BUSREST1
	LDA	CONOUT+1
	STA	BR4+2
	LXI	D,BR4
	CALL	BUSREST1
	LXI	H,0
	SHLD	36H
	EI
	RET
BUSREST1:
	MVI	C,31H
	JMP	BDOS
;
CONIN:	DS	2
CONOUT:	DS	2
;
B1:	DB	22H,0
B2:	DB	23H,0
B3:	DB	24H,0
B4:	DB	25H,0
;
BR:	DB	0
BR1:	DB	22H,0FFH,0
BR2:	DB	23H,0FFH,0
BR3:	DB	24H,0FFH,0
BR4:	DB	25H,0FFH,0
;
; декодируем блок 4
INW1:	
	LXI	D,0B880H
	MVI	C,034H
INW2:	MOV	A,M
	MVI	M,0
	CMA
	RRC
	RRC
	RRC
	RRC
	STAX	D
	INX	H
	INX	D
	DCR	C
	JNZ	INW2
	RST	6
;
INW:
	LXI	H,DEKOD1
	CALL	INW1
	LXI	H,DEKOD2
	XRA	A
	OUT	10H
	CALL	INW1
	MVI	A,23H
	OUT	10H
	PUSH	H	; для продв. стека
;
; декод. BL3
	LHLD	CONIN
	SHLD	KODTEK
	LXI	H,BL3
	SHLD	KODSTART
	SHLD	KSSTART
	LXI	H,BL3END-1
	SHLD	KODEND
	SHLD	KSEND
	CALL	DEKOD
	CALL	KS
	LHLD	KSREZ
	XCHG
	LHLD	KSBL3
	CALL	SRAWN
	JNZ	NOWORK
;
	JMP	30H	; адр. BL3 в стеке JMP	BL3
;
KSBL3:	DB	0,0
;
; сравн. 2 слов в DE и HL
SRAWN:
	MOV	A,H
	CMP	D
	RNZ
	MOV	A,L
	CMP	E
	RET	
;
BL2END:
;---------------------------------------------------
BL3:	; дек. по коду CONIN
;
; дек. BL5 по коду CONOUT + ZAST + идентиф.
;
	CALL	CLS
	LXI	H,ZAST
	CALL	PRINTT
	INX	H
	MOV	E,M
	INX	H
	MOV	D,M
	PUSH	D
	CALL	PRNIND
	CALL	KSSCREEN
	XCHG
	LHLD	CONOUT
	DAD	D
	SHLD	KODTEK
;
	LXI	H,BL5
	SHLD	KSSTART
	SHLD	KODSTART
	LXI	H,BL5END-1
	SHLD	KSEND
	SHLD	KODEND
	POP	H
;
BL31:	RET
;
	PUSH	H
	CALL	DEKOD
	CALL	KS
	LHLD	KSREZ
	XCHG
	LHLD	KSBL5
	CALL	SRAWN
	JNZ	NOWORK
	RST	6; адр. BL5 в стеке	JMP	BL5
;
; подсчет контрольной суммы
; входные параметры:
; KSSTART - начало блока
; KSEND   - конец блока
; выходной параметр:
; KSREZ   - контрольная сумма
;
KS:
	DI
	CALL	STARTTIME
	LHLD	KSEND
	XCHG
	LHLD	KSSTART
	CALL	KS0
	CALL	STOPTIME
	DAD	B
	SHLD	KSREZ
	RST	6	; выход
;
KS0:	LXI	B,0
KS1:	MOV	A,M
	ADD	C
	MOV	C,A
	PUSH	PSW
	CALL	KS2
	JZ	KS3
	POP	PSW
	MOV	A,B
	ADC	M
	MOV	B,A
	CALL	KS2
	JNZ	KS4
KS2:	MOV	A,H
	CMP	D
	RNZ
	MOV	A,L
	CMP	E
	RST	6
KS3:	INX	SP
	INX	SP
	RST	6
KS4:	INX	H
	JMP	KS1
;
; запуск таймера
STARTTIME:
	MVI	A,00110100B	; 0
	OUT	008H
	MVI	A,0H
	OUT	00BH
	MVI	A,01H
	OUT	00BH
	RST	6
; остановка таймера, результат в BC
STOPTIME:
	MVI	A,00000100B	; 0
	OUT	008H
	IN	00BH
	MOV	L,A
	IN	00BH
	MOV	H,A
	MVI	A,00110100B
	OUT	8
	XRA	A
	OUT	0BH
	OUT	0BH
	RST	6
;
; очистка 2 плоскости видео-ОЗУ
CLS:
	XRA	A
	OUT	10H
	LXI	H,0C000H
CLS1:	MVI	M,0
	INX	H
	MOV	A,H
	CPI	0D0H
	JNZ	CLS1
	MVI	A,23H
	OUT	10H
	RST	6
;
; подсчет КС 2 плоскости
KSSCREEN:
	XRA	A
	OUT	10H
	LXI	H,0C000H
	SHLD	KSSTART
	LXI	H,0CF00H
	SHLD	KSEND
	CALL	KS
	LHLD	KSREZ
	MVI	A,23H
	OUT	10H
	RST	6
;
; вывод идентиф. файла
PRNIND:
	LXI	H,INDFILETXT
	JMP	PRINTT
;
ZAST:	DB	1BH,59H,23H,20H,'Сuстема защuты файлов KODIR.'
	DB	0DH,0AH,0AH,'    Автор Шернuн И. Г.'
	DB	0DH,0AH,0AH,'  18.11.94   г. Харьков.'
	DB	0DH,0AH,0AH,'     (0572) 63-22-61',0
;
	DW	BL5
;
INDFILETXT:
	DB	1BH,59H,2DH,21H,'Идентuфuкатор файла: '
INDFILE:
	DB	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	DB	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	DB	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
;
KSLOAD:	DS	2
KSBL5:	DS	2
;
BL3END:
;
;-----------------------------------
BL4:	; инв. с переносом
;
; декодирование
; входные параметры:
; KODTEK   - код, по которому будет декодир. блок
; KODSTART - начало блока
; KODEND   - конец блока
;
DEKOD:	EQU	0B883H
;
; 1 блок
DEKOD1:
	XRA	A
	OUT	10H
	PUSH	PSW
	PUSH	B
	PUSH	D
	PUSH	H
	LHLD	KODTEK
	MOV	B,L
	MOV	C,H
	CALL	0B880H
	MOV	B,C
	CALL	0B880H
	POP	H
	POP	D
	POP	B
	POP	PSW
	RET
; для обмана 12 байтов
	MOV	A,H
	CMP	D
	JNZ	KODIR
	MOV	A,L
	CMP	E
	JNZ	KODIR
	MOV	A,E
	CMP	B
;
	RET
; для обмана 3 байта
	MOV	A,H
	ORA	A
	RNZ
;
	MOV	A,H
	CMP	D
	JNZ	0B8AFH
	MOV	A,L
	CMP	E
	MVI	A,0
	OUT	10H
;
; 2 блок
DEKOD2:
	DB	0,0,0
	LHLD	KODEND
	XCHG
	LHLD	KODSTART
	MOV	A,M
	SUB	B
	XRI	3EH
	RRC
	MOV	B,M
	MOV	M,A
	INX	H
	MOV	A,M
	SUB	B
	XRI	72H
	RLC
	MOV	B,M
	MOV	M,A
	INX	H
	CALL	0B8A4H
	JC	0B88AH
	MVI	A,23H
	OUT	10H
	MVI	A,23H
	OUT	10H
; для обмана 11 байтов
	CALL	KS
	MOV	D,M
	INX	H
	MOV	E,M
	XRA	A
	MVI	C,5
	PUSH	D
	POP	H
;
	RET
	NOP
;
BL4END:
;-------------------------------------
BL5:	; декод. по ZAST + CONOUT + идент.
;
; проверяем код доступа
NODOST:
	LDA	PROWDOST ; количество доступов
	DCR	A
	STA	PROWDOST
	JZ	NOWORK
	LXI	H,KODDOST
	MOV	A,M
	ORA	A
	JZ	READ	; код дост. не установлен
	PUSH	H
	CALL	BUSREST
	LXI	H,KODDOSTTXT
	CALL	PRINTT
	POP	H
	LXI	B,0531H	; в В число сим. в С код числа
KDOST:	MOV	A,M
	ORA	A
	JZ	KDOST1	; код закончился
	CALL	KEY
	CMP	M
	JZ	KDOST2
	LXI	H,NODOSTTXT	; ошибка в вводе кода
	CALL	PRINTT
	JMP	NODOST
KDOST2:	CALL	PRINT
	INX	H
	INR	C
	DCR	B
	JNZ	KDOST	; пров. не закончена
KDOST1:
	LXI	H,KODDOSTTXT2
	CALL	PRINTT
	CALL	BUS
;
; чтение доп. блока
READ:
	LXI	D,LOAD
	MVI	C,1AH
	CALL	BDOS	; уст. ПДП
	LDA	TEKDISK
	DCR	A
	JNZ	RE1
	MVI	A,2
	JMP	RE2
RE1:
	MVI	A,1
RE2:
	STA	DISK	; выбр. диск А
	LDA	K33
	STA	K3
	MVI	C,0FH
	CALL	OBMEN2	; откр. файл
	INR	A
	JZ	NOWORK	; файла нет
	LDA	C4
	STA	K33
	LDA	K34
	STA	C4
	DCR	A
	STA	T3
	MVI	C,14H
	CALL	OBMEN2	; проч. доп. блок
;
; декод. LOAD
	LDA	K33
	STA	C4
	CALL	BUFKS	; КС БУФ
	SHLD	KODTEK
	LXI	H,LOAD
	SHLD	KODSTART
	SHLD	KSSTART
	LXI	H,LOADEND-1
	SHLD	KODEND
	SHLD	KSEND
	CALL	DEKOD
	CALL	KS	; КС LOAD
	LHLD	KSREZ
	XCHG
	LHLD	KSLOAD
	CALL	SRAWN
	JNZ	NOWORK
;
	LDA	TEKDISK
	DCR	A
	JNZ	RE3
	MVI	A,35H
	MVI	C,1
	JMP	RE4
;
RE3:
	MVI	A,34H
	MVI	C,0
RE4:
	STA	GOT+1
	CALL	LOAD
	JNZ	NOWORK	; нет доп. сектора
	LXI	H,0B700H
	PUSH	H
	CALL	KODDS
	POP	H
	PUSH	H
	CALL	DSKS
	XCHG
	LHLD	KSDS
	CALL	SRAWN
	JNZ	NOWORK
	POP	H
	PCHL		; переход на доп. сектор
;
BUFKS:
	LXI	H,0
	SHLD	C1
	LXI	H,I1
	SHLD	KSSTART
	LXI	H,T3
	SHLD	KSEND
	CALL	KS
	LHLD	KSREZ
	RST	6
;
; подготовка буфера
ERABUF2:
	MVI	A,21
	LXI	H,K3
ERA21:	MVI	M,0
	INX	H
	DCR	A
	JNZ	ERA21	; очистили БУФ
	RET
;
; обмен с файлом
OBMEN2:	LXI	D,BUF
	JMP	BDOS
;
RESTFILE:
	MVI	A,3
	STA	DISK
	CALL	ERABUF2
	LHLD	FILEEND
	INX	H
	SHLD	FEND
	LXI	D,BDOSBP
	MVI	C,32H
	CALL	BDOS	; записали
	PUSH	PSW
	MVI	C,10H
	CALL	OBMEN2	; закрыли
	POP	PSW
	ORA	A
	JZ	EXIT
; есть ошибка при записи
	DCR	A
	JNZ	RESTF1
	LXI	H,KTEXT3
	JMP	EXIT1
RESTF1:	DCR	A
	LXI	H,KTEXT4
	JNZ	EXIT1
	LXI	H,KTEXT2
	JMP	EXIT1
;
; расчет КС доп. сектора
DSKS:
	SHLD	KSSTART
	LXI	D,500
	DAD	D
	SHLD	KSEND
	CALL	KS
	LHLD	KSREZ
	RET
;
; проверка готовности
GOT:
	MVI	A,34H
	OUT	1CH
	IN	1BH
	RLC
	RNC
	JMP	GOT
;
; задержка
ZAD:
	MVI	A,80H
ZAD1:	DCR	A
	JNZ	ZAD1
	RET
;
; код/декод. доп. сектора
KODDS:
	MVI	B,250
KODDS1:	MOV	A,M
	XRI	3DH
	XRI	71H
	MOV	C,A
	INX	H
	MOV	A,M
	XRI	3DH
	XRI	71H
	DCX	H
	MOV	M,A
	INX	H
	MOV	M,C
	INX	H
	DCR	B
	JNZ	KODDS1
	RET
;
;
FILEEND:DB	0,0
KSFILE:	DB	0,0
KODDOST:DB	0,0,0,0,0,0
PROWDOST:	DB	4	; число ошиб.+1 при вводе кода дост.
KODDOSTTXT:
	DB	1BH,59H,20H+20,22H,7
	DB	'Код доступа?        ',8,8,8,8,8,8,8,0
KODDOSTTXT2:
	DB	07H,'  Принято.',0
NODOSTTXT:
	DB	1BH,59H,20H+20,2FH,'Ошибка.',7,7,7,0
;
; данные для опер. 50/129
BDOSBP:
	DB	129
	DW	EXDSC
EXDSC:
	DB	0FFH
	DW	BUF
	DW	FILESTART
FEND:	DW	FILEEND
;
KSDS:	DB	0,0	; КС доп. сектора
;
BL5END:
	DB	0,0
;--------------------------------------
BUFLOAD:
	ORG	BUFLOAD/128*128+128
;	Драйвер чтения с диска.
LOAD:	 ; декод. по BUF
	LDA	2
	STA	LO1+2
	STA	LO2+2
	STA	LO2+8
	STA	LO3+2
	STA	LO4+2
	STA	LO5+2
;
LO1:	CALL	0B91BH	; уст. диск
	LXI	B,82
LO2:	CALL	0B91EH	; уст. трек
	LXI	B,1
	CALL	0B921H	; уст. сектор
	LXI	B,0B800H
LO3:	CALL	0B924H	; уст.	ПДП
LO4:	CALL	0B927H	; прочитали
	LDA	TEKDISK
	MOV	C,A
LO5:	CALL	0B91BH	; восст. диск
;
	DI
	CALL	GOT	
	MVI	A,80H
	OUT	01AH	; уст. ном. дорожки
	MVI	A,94
	OUT	019H	; уст. номер сектора
	MVI	A,10000000B	; режим чтения
	OUT	01BH
	LXI	D,0B700H	; адрес буфера для считывания
	LXI	H,LOAD3
	PUSH	H
	LXI	H,LOAD2
	CALL	ZAD
; анализ регистра состояния
LOAD2:
	IN	01BH
	RRC
	RNC
	RRC
	JNC	LOAD2
	IN	018H
	STAX	D
	INX	D
	PCHL
; проверка ошибки чтения
LOAD3:
	LDA	GOT+1
	OUT	01CH
	IN	01BH
	PUSH	PSW
	MVI	A,29H
	OUT	1AH
	POP	PSW
	EI
	ANI	0FCH
	RET
;
LOADEND:
;
	DB	' ENDLOAD. '
;
;------------------------------------------
;
OSNEND:
;=============================================
	ORG	LOAD+128
;
FILESTART:
;
; Начало кодирования.
;
KODIR:
	LXI	SP,100H
	XRA	A
	STA	SBR3
	LXI	H,0
	SHLD	SBR3+1
	CALL	KOD0	; предварительная запись
;
; кодируем основной файл
	LXI	H,CLSTXT
	CALL	PRINTT
	LXI	H,ZAST
	CALL	PRINTT
	CALL	PRNIND
	LXI	H,INDDISKTXT
	CALL	PRINTT
	LXI	H,INDFILE
	CALL	PRINTT
	CALL	KSSCREEN
	PUSH	H
	CALL	BUFKS
	XCHG
	LHLD	INDFILE
	DAD	D
	XCHG
	POP	H
	DAD	D
	SHLD	KODTEK
	MOV	A,H
	ADD	L
	STA	KODIR3+1
	STA	KODIR4+1
	LXI	H,BUFFILE
	SHLD	KSSTART
	SHLD	KODSTART
	LHLD	PDP3
	DCX	H
	SHLD	KSEND
	SHLD	KODEND
	CALL	KS
	LHLD	KSREZ
	SHLD	KSFILE
	CALL	KODIROWKA
	XRA	A
	STA	KODIR3+1
	STA	KODIR4+1
;
; кодируем блок 4
	LXI	H,BL4
	LXI	B,BL4END-BL4
KR2:	MOV	A,M
	CMA
	RRC
	RRC
	RRC
	RRC
	MOV	M,A
	INX	H
	DCX	B
	MOV	A,B
	ORA	C
	JNZ	KR2
;
; кодируем LOAD
	LXI	H,LOAD
	SHLD	KSSTART
	SHLD	KODSTART
	LXI	H,LOADEND-1
	SHLD	KSEND
	SHLD	KODEND
	CALL	KS
	LHLD	KSREZ
	SHLD	KSLOAD
	CALL	BUFKS
	SHLD	KODTEK
	CALL	KODIROWKA
;
	LXI	H,LOAD
	LXI	D,0B880H
	LXI	B,REKLAMA
KR1:	MOV	A,M
	STAX	D
	LDAX	B
	MOV	M,A
	ORA	A
	JZ	KR3
	INX	H
	INX	D
	INX	B
	JNZ	KR1
KR3:
;
; кодир. BL5
	CALL	BL3
	XRA	A
	STA	BL31
	CALL	KS
	LHLD	KSREZ
	SHLD	KSBL5
	CALL	KODIROWKA
;
; кодир. BL3
	LXI	H,BL3
	SHLD	KSSTART
	SHLD	KODSTART
	LXI	H,BL3END-1
	SHLD	KSEND
	SHLD	KODEND
	CALL	KS
	LHLD	KSREZ
	SHLD	KSBL3
	LHLD	CONIN
	SHLD	KODTEK
	CALL	KODIROWKA
;
; кодируем BL2
	MVI	A,0C9H
	STA	INWER2
	CALL	INWER4
	XRA	A
	STA	INWER2
;
	CALL	KOD31
;
; декодир. BL2
	MVI	A,0C9H
	STA	INWER2
	CALL	INWER4
;
	JMP	EXIT
;

; начинаем читать файл
KOD0:
	MVI	C,0DH
	CALL	BDOS	; сброс системы
	LDA	TEKDISK
	MOV	E,A
	MVI	C,0EH
	CALL	BDOS	; установили тек. диск
	CALL	ERABUF
	MVI	C,0FH	; открыли файл
	CALL	OBMEN
	LXI	H,BUFFILE
	SHLD	PDP
KOD1:	XCHG
	MVI	C,1AH	; уст. ПДП
	CALL	BDOS
	MVI	C,14H	; посл. чтение
	CALL	OBMEN
	DCR	A
	JZ	KOD3	; нашли конец файла
	INR	A
	JZ	KOD2
	LXI	H,KTEXT
	JMP	EXIT1
KOD2:	LHLD	PDP
	LXI	D,128
	DAD	D
	SHLD	PDP
	LXI	D,0B880H
	MOV	A,H
	CMP	D
	JNZ	KOD1
	MOV	A,L
	CMP	E
	JNZ	KOD1
	LXI	H,KTEXT1
	JMP	EXIT1
KOD3:
	LHLD	PDP
	SHLD	PDP3
	LXI	D,BUFFILE
	MOV	A,L
	SUB	E
	MOV	L,A
	MOV	A,H
	SBB	D
	MOV	H,A
	JNC	DM2
	DCR	H
DM2:	LXI	D,KODIR-1
	DAD	D
	SHLD	FILEEND
	LDA	DISKTEK
	INR	A
	STA	DISK
;
; начало повторной записи
KOD31:
	CALL	ERABUF
	MVI	C,13H	; удалили
	CALL	OBMEN
	MVI	C,16H	; создали
	CALL	OBMEN
	LXI	H,KODIR
	SHLD	PDP2
	LXI	H,100H
	SHLD	PDP
	XCHG
	CALL	KOD4
	LHLD	PDP3
	SHLD	PDP2
	LXI	H,BUFFILE
	SHLD	PDP
	XCHG
	CALL	KOD4
	JMP	KOD7
;
; записываем
KOD4:
	MVI	C,1AH	; уст. ПДП
	CALL	BDOS
	MVI	C,15H	; посл. запись
	CALL	OBMEN
	ORA	A
	JZ	KOD6
	DCR	A
	JNZ	KOD5
	LXI	H,KTEXT2
	JMP	EXIT1
KOD5:	DCR	A
	JNZ	KOD51
	LXI	H,KTEXT3
	JMP	EXIT1
KOD51:	LXI	H,KTEXT4
	JMP	EXIT1
KOD6:	LHLD	PDP
	LXI	D,128
	DAD	D
	SHLD	PDP
	XCHG
	LHLD	PDP2
	MOV	A,H
	CMP	D
	JNZ	KOD4
	MOV	A,L
	CMP	E
	JNZ	KOD4
	RET
; записали файл
; форм. доп. сектор
KOD7:
	LXI	D,50H
	MVI	C,1AH
	CALL	BDOS
	LDA	C4
	STA	K33
KOD8:
	LXI	H,50H
	MVI	C,128
	LDA	C4
	MOV	B,A
KOD71:
	MOV	A,M
	ADD	B
	ADD	C
	MOV	M,A
	INX	H
	DCR	C
	JNZ	KOD71
	LDA	C4
	ANI	0FH
	CPI	0FH
	JZ	KOD9
	MVI	C,15H	; расширяем файл для последующ. обрезания
	CALL	OBMEN
	JMP	KOD8
KOD9:	LXI	D,0B880H
	MVI	C,1AH	; уст. ПДП
	CALL	BDOS
	MVI	C,15H	; записали посл. сектор
	CALL	OBMEN
	LDA	C4
	STA	K34
	LDA	K33
	STA	C4	; отрезали блок
	MVI	C,10H	; закрыли
	CALL	OBMEN
	LDA	K3
	STA	K33
	RET		; конец
;
; подготовка буфера
ERABUF:
	MVI	A,21
	LXI	H,K3
ERA1:	MVI	M,0
	INX	H
	DCR	A
	JNZ	ERA1	; очистили БУФ
	RET
;
; обмен с файлом
OBMEN:	LXI	D,BUF
	JMP	BDOS
;
;
; кодирование блока
; входные параметры:
; KODTEK   - код, по которому будет кодир. блок
; KODSTART - начало блока
; KODEND   - конец блока
;
KODIROWKA:
	PUSH	PSW
	PUSH	B
	PUSH	D
	PUSH	H
	LHLD	KODTEK
	PUSH	H
	POP	B
	CALL	KODIR1
	MOV	B,C
	CALL	KODIR1
	POP	H
	POP	D
	POP	B
	POP	PSW
	RET
;
KODIR1:	LHLD	KODEND
	XCHG
	LHLD	KODSTART
KODIR2:
	MOV	A,M
KODIR3:	SUI	0
	RLC
	XRI	3EH
	ADD	B
	MOV	B,A
	MOV	M,A
	INX	H
	MOV	A,M
KODIR4:	SUI	0
	RRC
	XRI	72H
	ADD	B
	MOV	B,A
	MOV	M,A
	INX	H
	CALL	SRAWN
	JC	KODIR2
	RET
;
;
KTEXT:	DB	0DH,0AH,0AH,0AH,'Файл не читается.',0DH,0AH,0AH,0
KTEXT1:	DB	0DH,0AH,0AH,0AH,'Мало памяти !!!',0DH,0AH,0AH,0
INDDISKTXT:
	DB	1BH,59H,2FH,21H,'Идентuфuкатор дuска: ',0
;
REKLAMA:
	DB	' Ну что, удалось'
	DB	'  "взломать" !? '
	DB	'Для приобретения'
	DB	'защиты,  обраща-'
	DB	'ться  по адресу:'
	DB	'310118, Харьков,'
	DB	'Салтовское шоссе'
	DB	' д.141, кв. 103',0
;
PDP:	DS	2
PDP2:	DS	2
PDP3:	DS	2
DISKTEK:DB	0
;
KODIREND:
;
;==================================================
	ORG	KODIREND/128*128+128
BUFFILE:
;
; Проверка и форматирование доп. сектора.
FORMAT:
;
SPACE5	EQU	28D
HEAD	EQU	10H+SPACE5
SPACE1	EQU	28D
SPACE3	EQU	01D
;
REPSEK	EQU	18D+SPACE1
REPSTOR	EQU	17D+SPACE1
REPDOR	EQU	16D+SPACE1
;
LONG	EQU	1084D+SPACE1+SPACE3
;
; обр. лог. строку
	LXI	H,ZAST
	CALL	PRINTT
	LXI	H,80H
	MOV	A,M
	ORA	A
	JZ	DUR1
	INX	H
	INX	H
	MOV	A,M
	MVI	C,0
	CPI	'A'
	JZ	R9
	MVI	C,1
	CPI	'B'
	JZ	R9
R12:	LXI	H,81H
	JMP	R10
R9:	INX	H
	MOV	A,M
	CPI	':'
	JNZ	R12
	INX	H
	MOV	A,M
	CPI	'='
	JNZ	R12
	MOV	A,C
	STA	DISKTEK
R10:	LXI	D,FILENAME
R11:	INX	H
	MOV	A,M
	STAX	D
	ORA	A
	JZ	R13
	INX	D
	CPI	20H
	JNZ	R11
	MVI	M,0
R23:	INX	H
	MOV	A,M
	ORA	A
	JZ	R13
	CPI	'/'
	JNZ	R23
; нашли /
R26:	INX	H
	MOV	A,M
	CPI	'K'
	JNZ	R22
	LXI	D,KODDOST
	MVI	C,5
R21:	INX	H
	MOV	A,M
	ORA	A
	JZ	R13
	CPI	20H
	JZ	R23
	CPI	'/'
	JZ	R26
	STAX	D
	INX	D
	DCR	C
	JNZ	R21
	JMP	R23
R22:	CPI	'7'
	JNZ	R24
	MVI	A,3
	STA	SHRIFT
R24:	CPI	'L'
	JNZ	R25
	MVI	A,6
	STA	SHRIFT
R25:	CPI	'R'
	JNZ	R23
	MVI	A,9
	STA	SHRIFT
	JMP	R23
;
; выводим код доступа
R13:
	LXI	H,KODDOST
	MOV	A,M
	ORA	A
	JZ	R131
	PUSH	H
	LXI	H,KDTXT
	CALL	PRINTT
	POP	H
	CALL	PRINTT
;
; подгот. БУФ
R131:
	LXI	D,PFCB
	MVI	C,98H
	CALL	BDOS
	LXI	D,6000H
	MVI	C,1AH
	CALL	BDOS	; подг. ПДП
	CALL	ERABUF	; подг. БУФ
	MVI	C,11H
	CALL	OBMEN	; поиск первого входа
	INR	A
	JNZ	R18
	LXI	H,MDUR1
	CALL	PRINTT
	LXI	H,MDUR3
	JMP	EXIT1
;
; проверяем доп. сектор
R18:
	CALL	DANREAD
;	JMP	L0100
R17:	MVI	C,2	; число проверок доп. сектора
R14:	CALL	GOT
	MVI	A,80H
	OUT	1AH	; регистр дорожки
	MVI	A,94
	OUT	19H	; регистр сектора
	LXI	D,8000H
	PUSH	B
	CALL	PROWERKA
	POP	B
	PUSH	PSW
	MVI	A,29H
	OUT	1AH
	POP	PSW
	JZ	R15	; сектор есть
	DCR	C
	JNZ	R14
	JMP	L0100	; сектора нет - формируем
;
; сектор есть, переносим имя диска
R15:
	CALL	BUS
	LXI	H,8000H
	PUSH	H
	CALL	KODDS
	POP	H
	CALL	DSKS
	SHLD	KSDS
	LXI	H,8003H
	LXI	D,INDFILE
	MVI	C,57
R16:	MOV	A,M
	STAX	D
	INX	H
	INX	D
	DCR	C
	JNZ	R16
	JMP	KODIR
;
; сохр. данных 82 трека
DANREAD:
	LDA	2
	STA	R1+2
	STA	R3+2
	STA	R4+2
	STA	R6+2
	STA	R7+2
	LDA	DISKTEK
	MOV	C,A
	ORA	A
	JZ	R1
	MVI	A,35H
	STA	GOT+1
R1:	CALL	0B91BH	;ВЫБРАЛИ ДИСК
	LXI	B,82
R6:	CALL	0B91EH	;ВЫБРАЛИ ТРЕК
R5:	LXI	H,KON
	SHLD	PDP
	MVI	A,1
	STA	SETSEK
R2:	PUSH	H
	POP	B
R7:	CALL	0B924H	;УСТАН. ПДП
	LDA	SETSEK
	MOV	C,A
	MVI	B,0
R3:	CALL	0B921H	;ВЫБРАЛИ СЕКТОР
R4:	CALL	0B927H	;ПРОЧИТАЛИ/ЗАПИСАЛИ
	ORA	A
	JNZ	R4
	LDA	SETSEK
	INR	A
	STA	SETSEK
	CPI	41
	RZ
	LXI	D,128
	LHLD	PDP
	DAD	D
	SHLD	PDP
	JMP	R2
;
;ЗАПИСЬ ДАННЫХ
DANWRITE:
	MVI	A,2AH
	STA	R4+1
	CALL	R5
;
; запись доп. сектора
	LXI	H,FTEXT
	CALL	PRINTT
	LXI	H,SODDOPSEKT+3
	MVI	D,57
DAN:
	CALL	KEY
	CPI	0DH
	JZ	DAN2
	CPI	8
	JZ	DAN1
	CPI	7FH
	JZ	DAN1
	MOV	C,A
	ANI	7FH
	CPI	20H
	JC	DAN
	MOV	A,D
	ORA	A
	JZ	DAN
	MOV	M,C
	CALL	PRINT
	INX	H
	DCR	D
	JMP	DAN
DAN1:	MOV	A,D
	CPI	57
	JZ	DAN
	INR	D
	DCX	H
	MVI	M,0
	PUSH	H
	LXI	H,FTEXT1
	CALL	PRINTT
	POP	H
	JMP	DAN
DAN2:
	MOV	A,D
	CPI	57
	JZ	DAN
	LXI	H,SODDOPSEKT
	CALL	KODDS
DAN3:
	DI
	CALL	GOT
;
; доп. задержка для раскрутки диска
	LXI	H,0
DAN4:
	DCX	H
	MOV	A,H
	ORA	L
	JNZ	DAN4
;
	LXI	D,SODDOPSEKT
	LXI	H,SAVE3
	PUSH	H
	LXI	H,SAVE1
	MVI	A,94
	OUT	019H
	MVI	A,80H
	OUT	1AH
	MVI	A,10100000B
	OUT	01BH
	MVI	C,002H
	CALL	ZAD
;
SAVE1:
	IN	01BH
	ANA	C
	JNZ	SAVE13
	IN	01BH
	ANA	C
	JNZ	SAVE13
	IN	01BH
	ANA	C
	JNZ	SAVE13
	IN	01BH
	ANA	C
	JNZ	SAVE13
	IN	01BH
	RRC
	RNC
	RRC
	JZ	SAVE1
;
SAVE13:
	LDAX	D
	OUT	018H
	INX	D
	PCHL
;
SAVE3:
	LDA	GOT+1
	OUT	1CH
	IN	1BH
	EI
	ANI	7FH
	JNZ	DAN3
	JMP	R17
;
L0100:
	MVI	B,005H
	LXI	H,BUFDOR
;
; ДАЛЬШЕ ПОЙДЕТ ЗАПИСЬ СОДЕРЖИМОГО РЕГИСТРА C
; ПОДРЯД DE РАЗ
;
	MVI	C,4EH	;ПЯТЫЙ ПРОБЕЛ
	MVI	E,SPACE5
	CALL	L0298
	MVI	C,000H	;
	MVI	E,12D
	CALL	L0298
	MVI	C,0F5H	;ЗАПИСЬ C2
	MVI	E,3
	CALL	L0298
	MVI	C,0FCH	;ИНДЕКСНАЯ МЕТКА
	MVI	E,1
	CALL	L0298
L0164: 
	MVI	C,4EH	;ПЕРВЫЙ ПРОБЕЛ
	MVI	E,SPACE1
	CALL	L0298
	MVI	C,000H	;
	MVI	E,12D
	CALL	L0298
	MVI	C,0F5H	;ЗАПИСЬ A1
	MVI	E,3
	CALL	L0298
	MVI	C,0FEH	;АДР МЕТКА ИНД ДАННЫХ
	MVI	E,1
	CALL	L0298
	MVI	C,029H	;НОМЕР ДОРОЖКИ
	MVI	E,1
	CALL	L0298
	MVI	C,000H	;НОМЕР СТОРОНЫ
	MVI	E,1
	CALL	L0298
	MVI	C,1	;НОМЕР СЕКТОРА
	MVI	E,1
	CALL	L0298
	MVI	C,3	;ДЛИНА СЕКТОРА 1024 БАЙТ
	MVI	E,1
	CALL	L0298
	MVI	C,0F7H	;ЗАПИСЬ 2 БАЙТОВ КК
	MVI	E,1
	CALL	L0298
	MVI	C,4EH	;ВТОРОЙ ПРОБЕЛ
	MVI	E,22D
	CALL	L0298
	MVI	C,000H	;
	MVI	E,12D
	CALL	L0298
	MVI	C,0F5H	;ЗАПИСЬ A1
	MVI	E,3
	CALL	L0298
	MVI	C,0FBH	;АДР МЕТКА ДАННЫХ
	MVI	E,1
	CALL	L0298
	MVI	C,0E5H	;ДАННЫЕ
	LXI	D,0400H
	CALL	L029A
	MVI	C,0F7H	;ЗАПИСЬ 2 БАЙТОВ КК
	MVI	E,1
	CALL	L0298
	MVI	C,4EH	;ТРЕТИЙ ПРОБЕЛ
	MVI	E,SPACE3
	CALL	L0298
	DCR	B
	JNZ	L0164
;
; ФОРМИРОВАНИЕ ДОП. СЕКТОРА
;
	MVI	C,4EH	;ПЕРВЫЙ ПРОБЕЛ
	MVI	E,SPACE1
	CALL	L0298
	MVI	C,000H	;
	MVI	E,12D
	CALL	L0298
	MVI	C,0F5H	;ЗАПИСЬ A1
	MVI	E,3
	CALL	L0298
	MVI	C,0FEH	;АДР МЕТКА ИНД ДАННЫХ
	MVI	E,1
	CALL	L0298
	MVI	C,080H	;НОМЕР ДОРОЖКИ
	MVI	E,1
	CALL	L0298
	MVI	C,000H	;НОМЕР СТОРОНЫ
	MVI	E,1
	CALL	L0298
	MVI	C,94	;НОМЕР СЕКТОРА
	MVI	E,1
	CALL	L0298
	MVI	C,2	;ДЛИНА СЕКТОРА 512 БАЙТ
	MVI	E,1
	CALL	L0298
	MVI	C,0F7H	;ЗАПИСЬ 2 БАЙТОВ КК
	MVI	E,1
	CALL	L0298
	MVI	C,4EH	;ВТОРОЙ ПРОБЕЛ
	MVI	E,22D
	CALL	L0298
	MVI	C,000H	;
	MVI	E,12D
	CALL	L0298
	MVI	C,0F5H	;ЗАПИСЬ A1
	MVI	E,3
	CALL	L0298
	MVI	C,0FBH	;АДР МЕТКА ДАННЫХ
	MVI	E,1
	CALL	L0298
	MVI	C,0E5H	; ДАННЫЕ
	LXI	D,0200H
	CALL	L029A
	MVI	C,0F7H	;ЗАПИСЬ 2 БАЙТОВ КК
	MVI	E,1
	CALL	L0298
	MVI	C,4EH	;ТРЕТИЙ ПРОБЕЛ
	MVI	E,SPACE3
	CALL	L0298
;
	MVI	C,4EH
	LXI	D,0100H
	CALL	L029A
;
;РАСПОЛОЖЕНИЕ СЕКТОРОВ 1-4-2-5-3-X
	MVI	A,4
	STA	BUFDOR+HEAD+REPSEK+LONG
	MVI	A,2
	STA	BUFDOR+HEAD+REPSEK+LONG*2
	MVI	A,5
	STA	BUFDOR+HEAD+REPSEK+LONG*3
	MVI	A,3
	STA	BUFDOR+HEAD+REPSEK+LONG*4
;
POWT:
	CALL	ZAPIS
;
	MVI	B,1
	MOV	A,B
L0228:
	OUT	19H	;РЕГИСТР СЕКТОРА
	LXI	D,8000H
	CALL	PROWERKA
	JNZ	POWT
	INR	B
	MOV	A,B
	CPI	6
	JNZ	L0228	;ПРОВЕРИЛИ 5 СЕКТ.
;
	LXI	D,8000H
	MVI	A,94
	OUT	019H
	MVI	A,80H
	OUT	1AH
	CALL	PROWERKA	; ПРОВЕРИЛИ ДОП. СЕКТ.
;
; КОНЕЦ ФОРМАТИРОВАНИЯ
	JZ	DANWRITE
	JMP	POWT
;
;ЗАПИСЬ В БУФЕР
L0298:
	MVI	D,0
L029A:
	MOV	M,C
	INX	H
	DCX	D
	MOV	A,D
	ORA	E
	JNZ	L029A
	RET
;
;
ZAPIS:
	DI
	CALL	GOT
	LXI	D,BUFDOR
	LXI	H,WRITE3
	PUSH	H
	LXI	H,WRITE1
	MVI	C,002H
	MVI	A,0F4H	;ЗАПИСЬ ДОРОЖКИ
	OUT	01BH
;
	MVI	A,080H
LOPA2:
	DCR	A
	JNZ	LOPA2
;
WRITE1:
;
	IN	01BH
	ANA	C
	JNZ	WRITE13
	IN	01BH
	ANA	C
	JNZ	WRITE13
	IN	01BH
	ANA	C
	JNZ	WRITE13
	IN	01BH
	ANA	C
	JNZ	WRITE13
	IN	01BH
	RRC
	RNC
	RRC
	JZ	WRITE1
;
WRITE13:
;
	LDAX	D
	OUT	018H
	INX	D
	PCHL
;
WRITE3:
;
	LDA	GOT+1
	OUT	1CH
;
	IN	1BH
	ANI	11100100B
	EI
	RET
;
PROWERKA:
	DI
	CALL	GOT
	MVI	A,80H	; ЧТЕНИЕ СЕКТОРA
	OUT	1BH
	LXI	H,READ3
	PUSH	H
	LXI	H,READ2
;
	MVI	A,080H
LOPA3:
	DCR	A
	JNZ	LOPA3
;
READ2:
	IN	01BH
	RRC
	RNC
	RRC
	JNC	READ2
	IN	018H
	STAX	D
	INX	D
	PCHL
;
; ПРОВЕРКА ОШИБКИ ЧТЕНИЯ
READ3:
	LDA	GOT+1
	OUT	1CH
;
	IN	1BH
	ANI	5CH
	EI
	RET
;
DUR1:	LXI	H,MDUR1
	CALL	PRINTT
	JMP	EXIT
;
MDUR1:	DB	0DH,0AH,0AH
	DB	'Командная строка: KODIR [B:=]FILENAME.TIP [опции]',0DH,0AH
	DB	0AH,' Опции:',0DH,0AH,9
	DB	'/L      - установить латинский знакогенератор;',0DH,0AH,9
	DB	'/7      - установить знакогенератор КОИ-7;',0DH,0AH,9
	DB	'/R      - установить русский знакогенератор;',0DH,0AH,0AH,9
	DB	'/K..... - задать код доступа (до 5 символов).',0DH,0AH,0AH
	DB	'  По умолчанию устанавливается знакогенератор КОИ-8,'
	DB	0DH,0AH,'код доступа не запрашивается.',0
MDUR3:	DB	0DH,0AH,0AH,'Файл не найден.',0
FTEXT:	DB	1BH,59H,20H+12,20H,'Введите код дискеты:  ',0
FTEXT1:	DB	8,20H,8,0
KDTXT:	DB	1BH,59H,20H+20,20H,'Код доступа: ',0
;
PFCB:	DW	FILENAME
	DW	BUF
;
SODDOPSEKT:	DS	512
PROGEND:
FILENAME:	DS	50
SETSEK:	DS	1
;
KON:
;
BUFDOR:	EQU	KON+5130
;
	END
