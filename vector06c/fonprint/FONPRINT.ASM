;
; Программа постановки на фоновую печать
; для ДОС с БСВВ Т-61
;
; Транслировать ассемблером ASSM !
;
;
PDP0	EQU	00F00H
DATA	EQU	01000H
WRITE	EQU	0F818H
;
;
	ORG	00100H
;
	LHLD	0006H
	SPHL
;
	LXI	H,HELLO
	CALL	WRITE
	LDA	00080H
	ANA	A
	JNZ	M1
;
	LXI	H,INSTR
M0:
	CALL	WRITE
	JMP	00000H
;
M1:
; Проверка версии БСВВ
	LXI	H,NOWERS
	LDA	0F7FDH
	CPI	'Т'
	JNZ	M0
	LDA	0F7FEH
	CPI	'6'
	JC	M0
; Установка явного диска
	LDA	0005CH
	ANA	A
	JNZ	M2
; Диск был задан как текущий
	MVI	C,019H
	CALL	0005H
	INR	A
	STA	0005CH
M2:
;	STA	BUFTOK		; Пока пишем только на C:
; Чистим поле деятельности
	LXI	H,DATA
	LXI	B,DATA+0400H
	MVI	E,000H
LOOPC1:
	MOV	A,C
LOOPC2:
	MOV	M,E
	INX	H
	CMP	L
	JNZ	LOOPC2
	MOV	A,B
	CMP	H
	JNZ	LOOPC1
; Коллекционирование блоков файла
	CALL	MAKEARRAY
; Запишем служебный файл
; Для этого его сначала удаляем
	LXI	D,BUFTOK
	MVI	C,013H
	CALL	0005H
	INR	A
	JNZ	M3
	ORA	H
	LXI	H,ERR
	JNZ	M0
M3:
; Теперь создаем
	LXI	D,BUFTOK
	MVI	C,016H
	CALL	0005H
	INR	A
	LXI	H,ERR
	JZ	M0
; Теперь пишем
	MVI	C,032H
	LXI	D,XBDOSBP
	CALL	0005H
	ANA	A
	LXI	H,ERRWR
	JNZ	M0
; Считаем, что блок один
	LDA	BUFTOK+16
	STA	SAVEBLOCK
; Теперь закрываем
	LXI	D,BUFTOK
	MVI	C,010H
	CALL	0005H
	INR	A
	LXI	H,ERRWR
	JZ	M0
;
; Отключение штатного драйвера печати
	MVI	A,0C3H
	STA	0F80FH
; Программирование принтера
	MVI	A,081H
	OUT	004H
	MVI	A,0FFH
	OUT	005H
; Перемещение драйвера по рабочим адресам
	DI
	LXI	H,FON
	LXI	D,FON0
	LXI	B,ENDFON-FON
LOOPMOVPROG:
	LDAX	D
	MOV	M,A
	INX	H
	INX	D
	DCX	B
	MOV	A,B
	ORA	C
	JNZ	LOOPMOVPROG
;
	LDA	SAVEBLOCK
	STA	BLOCKTOK
;
	EI
; До свидания
	LXI	H,MOK
	CALL	WRITE
	JMP	0000H
;
;
MAKEARRAY:
; Установка ПДП
	LXI	D,PDP0
	MVI	C,01AH
	CALL	0005H
; Обнаружение файла
	LXI	H,0005CH+012
	CALL	NULL
	MVI	C,011H
LMA1:
	LXI	D,0005CH
	CALL	0005H	; Поиск первого входа
	ANA	A
	LXI	H,ERR
	JM	M0
; Запись данных в массив
	ANI	003H
	RRC
	RRC
	RRC
	MOV	E,A
	MVI	D,000H
	LXI	H,PDP0+00FH
	DAD	D
	XCHG
	LHLD	EXEND
	LDAX	D
	PUSH	PSW
		MVI	C,010H
LMMA1:
		INX	D
		INX	H
		LDAX	D
		MOV	M,A
		DCR	C
		JNZ	LMMA1
	POP	PSW
	SHLD	EXEND
; Проверка на конец файла
	CPI	080H
	RNZ
; Поиск следующего входа
	LXI	H,0005CH+12
	INR	M
	MVI	C,012H
	JMP	LMA1
;
;
NULL:
	MVI	C,021
	XRA	A
LOOPNULL:
	MOV	M,A
	INX	H
	DCR	C
	JNZ	LOOPNULL
	RET
;
;
XBDOSBP:
	DB	081H
	DW	EXDSC
;
EXDSC:
OPER:		DB	0FFH	; запись
AFCB:		DW	BUFTOK
EXSTART:	DW	DATA
EXEND:		DW	DATA-1
;
BUFTOK:
	DB	003H
	DB	'FONPRINTTOK'
	DB	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
;
SAVEBLOCK:	DB	000H
;
;
HELLO:
	DB	01BH,05BH,00DH,00AH
	DB	'Фоновая печать',0
INSTR:
	DB	00DH,00AH
	DB	'Формат командной строки:',00DH,00AH
	DB	'FONPRINT ИМЯ_ФАЙЛА',0
NOWERS:
	DB	00DH,00AH
	DB	'Версия ДОС младше Т-61',00DH,00AH
	DB	'или не окончена фоновая печать',0
ERR:
	DB	00DH,00AH
	DB	'Ошибка имени или диска',0
ERRWR:
	DB	00DH,00AH
	DB	'Ошибка записи',0
MOK:
	DB	00DH,00AH
	DB	'Заходите к нам еще',0
;
;
FON0:
;
	ORG	0F600H
;
DISK	EQU	0E212H
PDP	EQU	0F780H
;
FON:	NOP
	LDA	0C000H
	CPI	0C3H
	RNZ		; Отбой во время отключенного подэкр. ОЗУ
;
PR1:	JMP	READ	; или WYWOD
;
READ:
; Убедимся, что сейчас не операция ДОС
	LXI	H,-000BH
	DAD	SP
	MOV	A,M
	CPI	0C0H
	RNC
;
PR2:	JMP	READ1	; или READ2
;
READ1:			; Чтение служебных данных
	LDA	BLOCKTOK
	STA	TRACK
	LDA	SECTTOK
	INR	A
	STA	SECTOR
	LXI	H,DISKDSC
	CALL	DISK
	DI
	JNZ	KONEC
; Будет чтение с 0-го сектора
	STA	SECTREAD
	LXI	H,UKAZ
	MOV	C,M
	MVI	B,000H
	LXI	H,PDP
	DAD	B
	MOV	A,M
; Номер блока определяется указателем
	ANA	A
	JZ	KONEC
	STA	BLOCKREAD
;
	LXI	H,READ2
	SHLD	PR2+1
	RET
;
;
READ2:
; Читаем непосредственно данные для печати
	LDA	BLOCKREAD
	STA	TRACK
	LDA	SECTREAD
	INR	A
	STA	SECTOR
	LXI	H,DISKDSC
	CALL	DISK
	DI
	JNZ	KONEC
	LXI	H,PDP
	SHLD	POINTER
	LXI	H,COUNTER
	MVI	M,080H
	LXI	H,WYWOD
	SHLD	PR1+1
	RET
;
;
KONEC:
	MVI	A,0C9H
	STA	FON
	MVI	A,0C3H
	STA	0F80FH
	LXI	H,0F7FDH
	MVI	M,'Т'
	INX	H
	MVI	M,'6'
	INX	H
	MVI	M,'1'
	RET
;
;
WYWOD:
	LXI	H,COUNTER
	MOV	C,M
	LHLD	POINTER
WYWOD1:
	IN	005H
	RRC
	JC	EXITWYWOD
;
	MOV	A,M
	OUT	007H
	CPI	01AH
	JZ	KONEC
	MVI	A,0EFH
	OUT	005H
	MVI	A,0FFH
	OUT	005H
	INX	H
	DCR	C
	JNZ	WYWOD1
;
	LXI	H,READ
	SHLD	PR1+1
;
	LDA	SECTREAD
	INR	A
	ANI	007H
	STA	SECTREAD
	RNZ
;
	LXI	H,READ1
	SHLD	PR2+1
	LDA	UKAZ
	INR	A
	ANI	07FH
	STA	UKAZ
	RNZ
;
	LXI	H,SECTTOK
	INR	M
	RET	
;
;
EXITWYWOD:
	SHLD	POINTER
	LXI	H,COUNTER
	MOV	M,C
	RET
;
;
BLOCKTOK:	DB	000H
SECTTOK:	DB	000H
UKAZ:		DB	000H
BLOCKREAD:	DB	000H
SECTREAD:	DB	000H
;
;
DISKDSC:
	DB	002H	; Электронный диск
	DB	000H	; Управляющее слово
	DB	004H	; Функция (чтение)
	DB	001H	; Секторов
TRACK:	DB	000H	; Дорожка
SECTOR:	DB	000H	; Сектор
	DW	PDP
;
;
POINTER:	DW	00000H
COUNTER:	DB	000H
;
ENDFON:
;
	END
