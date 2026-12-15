;Оптимизатор ProTracker-овских музонов.
ORG 0100H 
LXI H,0
DAD SP
SHLD SUHA+1
LXI SP,1000H
CALL CLS
;Проверили,есть-ли файл в командной строке.
CALL COMSTR
;Переходим дальше.
;Открываем некий файл.
CALL OPEN
LXI D,1000H
PUSH D
CALL ADBUF
;Последовательное чтение.
CALL READ
LXI D,NOPCX
;Переход куда-то (на ошибку?).
JNZ SUHA 
KUNF: POP H
LXI D,0080H
DAD D
MOV A,H
CPI 0A0H
JNC BORG
PUSH H
SHLD ADK+1 ;Адрес конца+1.
XCHG
CALL ADBUF
;Продолжаем последовательное чтение.
CALL READ
JZ KUNF 
JMP START
BORG: PUSH H
XCHG
CALL ADBUF
CALL READ
LXI D,NOMEM
JNZ START
JMP SUHA
;Обработка командной строки,а именно выяснение имени файла.
COMSTR: LDA 0081H
ORA A
LXI D,NOST
JZ SUHA
;Списать имя в буфер.
LXI H,005CH
LXI D,NAME
NXB: MVI C,12
MOVE: MOV A,M
STAX D
INX H
INX D
DCR C
JNZ MOVE
RET
;Перенести имя в буфер.
RAXE: LXI H,0068H
MVI C,18H
RAXE0: MOV M,H
INR L
DCR C
JNZ RAXE0
LXI H,NAME
LXI D,005CH
JMP NXB
;Открытие файла.
OPEN: MVI C,0FH
CALL C55
INR A
LXI D,NEA
RNZ
SUHA: LXI SP,0
PRINT: MVI C,9
JMP 5
NOST: DB 'Нет файла в командной строке!',0AH,'$'
NEA: DB 'Файл с указанным именем не найден!',0AH,'$'
NCLS: DB 1FH,0AH,0AH,1BH,5BH,1BH,61H,'$'
NOPCX: DB 'Файл не содержит никакой информации!',0AH,'$'
NOMEM: DB 'Sorry! Файл слишком длинный!',0AH,'$'
DOUL: DB 0DH,0AH,0AH,'Bye!',0DH,0AH,'$'
MOZ: DB 'Оптимизатор-отсекатель лишнего от музонов ProTrack v1.2 by S.E.S!$'
SAVEI: DB 0DH,0AH,'Save file... in normal size!$'
;Уст.адреса буфера прямого доступа.
ADBUF: MVI C,1AH
JMP 5
;Очистка экрана.
CLS: LXI D,NCLS
JMP PRINT
;Последовательное чтение.
;JNZ-Файл закончился.
READ: MVI C,14H
C55: LXI D,5CH
CALL 5
ORA A
RET
NAME: DB 0,'           '
START: CALL CLS
LXI D,0080H
CALL ADBUF
LXI D,MOZ
CALL PRINT
;Подготовим имя музона к выводу.
LXI H,1065H
LXI D,NBUFF
MVI C,30
TALED: MOV A,M
CPI 20H
JNC TALED0
MVI A,20H
TALED0: STAX D
INX H
INX D
DCR C
JNZ TALED
LXI D,XFILES
CALL PRINT
CALL OAKM
RMUZ: LXI B,0
LXI H,1000H
PUSH H
DAD B
;Определяем адрес конца файла.
XRA A
CMP L
JZ NAIDA ;Он найден.
INNER: MOV M,A
INR L
JNZ INNER
INR H
NAIDA: MOV A,H
SUI 10H
;Получаем длину файла в 256 килобайтных блоках.
MOV L,A
MVI H,0H
DAD H
MOV B,H
MOV C,L
POP H
;Готовы к записи.
PUSH H
PUSH B
LXI D,SAVEI
CALL PRINT
POP B
POP H
CALL SAVE
LXI D,DOUL
JMP SUHA
;П/П Определения адреса конца музона.
;При использовании данной п/п в других прогах,следует иметь в виду,что
;младший байт адреса начала музона должен быть равен нулю!
;Очевидно,последним элементом музона являются орнаменты,которые идут
;после сэмплов (если уж орнаментов нет,то сэмплы-то уж всяко есть).
;Сэмплы (смещения на них) идут с +0003 по +0042.
;Орнаменты (смещения) идут с +0043 по +0062.
;Формат орнамента:
;Длина (1б),затем что-то еще,затем тело орнамента.
;Для того,дабы узнать конец орнамента,надо к его длине прибавить 2 и тогда по
;лучим его истинный размер.
;Элементы орнамента,похоже,состоят из одного байта.
;Формат сэмпла:
;Длина (1б),затем что-то еще (наверное для зацикливания),затем элементы сэмпла
;по 3 байта на элемент.
;Истинный размер сэмпла=(Длина*3)+2.
OAKM: LXI H,1003H
PUSH H ;Запомнили адрес сравниваемого слова.
RAIDL: XTHL
MOV E,M
INX H
MOV D,M
RAIDL1: INX H ;Занесли смещение в регистр DE (указывает либо на сэмпл,либо на орнамент)
MVI A,63H
CMP L
JZ FKS ;Достигнут конец таблицы.
INX H
MOV A,D
CMP M
DCX H
JC RAIDL
JNZ RAIDL0
MOV A,E
CMP M
JC RAIDL
RAIDL0: INX H
JMP RAIDL1
FKS: LXI H,1000H
MOV B,L
DAD D
;Стоим на элементе.
POP D
MOV A,E
CPI 43H
MOV C,M
JNC ETOORN ;Это орнамент.
;Это сэмпл.
DAD B
DAD B
;Это орнамент.
ETOORN: DAD B
INX H
;Сидим на адресе конца файла.
ADK: LXI D,0H
MOV A,H
CMP D
JC WELL ;Порядок.
JNZ NOTWEL ;Непорядок - музон присутствует не весь!
MOV A,E
CMP L
JC NOTWEL ;Непорядок - музон присутствует не весь!
WELL: INX H ;Адрес конца музона+1.
MOV A,H
SUI 10H
MOV H,A
;Размер музона получен - он занимает HL байт.
SHLD RMUZ+1
;Далее идет вывод размер музона.
LXI D,RZMUZ
PUSH H
PUSH H
CALL PRINT
POP H
MOV A,H
CALL 0F815H
POP H
MOV A,L
CALL 0F815H
LXI D,RZMUZ2
JMP PRINT
NTW: DB 0DH,0AH,'Музон присутствует не полностью!$'
RZMUZ: DB 0DH,0AH,'Размер музона: $'
RZMUZ2: DB '(hex) байт.$'
XFILES: DB 0DH,0AH,'Title: '
NBUFF: DW 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
DB '$'
NOTWEL: LXI D,NTW
JMP SUHA
DIRFU: DB 0AH,0AH,'Нет места в директории!$'
DISFU: DB 0AH,0AH,'Нет места на диске!$'
FIL: DB 0AH,0AH,'Диск защищен от записи!$'
;Стирание предыдущего и открытие (создание) нужного файла.
PODG: CALL RAXE
MVI C,13H
CALL C55
CALL RAXE
MVI C,16H
CALL C55
LXI D,DIRFU
INR A
JZ SUHA
RET
;Запись одного сектора (вх:HL-сектор).
SSECT: PUSH H
XCHG
CALL ADBUF
MVI C,15H
CALL C55
LXI D,DISFU
JNZ SUHA
POP H
LXI D,0080H
DAD D
RET
;Закрытие файла и установка прежнего буфера.
ZAKR: MVI C,10H
CALL C55
INR A
LXI D,FIL
JZ SUHA
LXI D,0080H
JMP ADBUF
;Запись файла (HL-начало,BC-размер в 128-ых блоках).
SAVE: PUSH H
PUSH B
CALL PODG
POP B
POP H
SAVE0: PUSH B
CALL SSECT
POP B
DCX B
MOV A,B
ORA C
JNZ SAVE0
JMP ZAKR
END
