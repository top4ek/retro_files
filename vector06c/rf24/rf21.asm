;--------------------------------------------------------
;	programma obsluviwaniq ~teniq/zapisi		!
;	mikroshem rf2,rf4a,rf5,rf6a,2764,27128,27256	!
;--------------------------------------------------------
;--- ustanowki dlq programmy 	-----------
ORG 100H
MACLIB MACRO
	JMP NACH
BUF:	EQU 1000H
END2:	DW 17FFH
END3:	DW 2FFFH
END4:	DW 4FFFH
END5:	DW 8FFFH
PRTA:	EQU 7
PRTB:	EQU 6
PRTC:	EQU 5
PRTR:	EQU 4
DOS
;------------
LOADBL:	;----- p/pr wywoda nomera bloka pri ~tenii ------
	PUSH H
	PUSH B
	PUSH D
	PUSH PSW
	PUSH B
	LXI D,SO4
	CALL PRINT
	POP B
	MOV A,B
	CALL NEX
	POP PSW
	POP D
	POP B
	POP H
	RET
;--------
NEX:	;----- p/pr wywoda akk w {estnadcater. wide -----
	PUSH PSW
	RRC
	RRC
	RRC
	RRC
	CALL NEX1
	POP PSW
NEX1:	ANI 0FH
	CPI 0AH
	JM NEX2
	ADI 7H
NEX2:	ADI 30H
	MOV E,A
	JMP WYW
;-------
ENDMS:	;p/p opredeleniq konca bufera	-----------------
	LDA MS
	SUI 31H
	LXI H,0
	MOV L,A
	DAD H
	LXI D,END2
	DAD D
	MOV E,M
	INX H
	MOV D,M
	RET
;--------
MICRO:	;----- p/p wywoda tipow m/s i wybora	---------
	LXI D,SO2
	CALL PRINT
MICRO1:	CALL WW
MICRO11:CPI 1BH
	RZ
	CPI 0DH
	JZ MICRO22	;BK
	CPI 19H		;strelka wwerh
	JNZ MICRO3
	LDA MS
	DCR A
	JMP MICRO4
MICRO3:	CPI 1AH		;str.wniz
	JNZ MICRO4
	LDA MS
	INR A
MICRO4:	CPI 31H
	JM MICRO1
        CPI 39H
	JP MICRO1
MICRO12:STA MS
	LXI D,SO21
	CALL PRINT
	LXI D,SO62H
	CALL PRINT
	LDA MS
	CPI 31H
	LXI D,SO21
	JZ MICRO2
	LXI D,SO22
	CPI 32H
	JZ MICRO2
	CPI 33H
	LXI D,SO23
	JZ MICRO2
	LXI D,SO24
MICRO2:	CALL PRINT
	CALL WW
	CPI 1BH
	RZ
	CPI 0DH
	JNZ MICRO11
MICRO22:LXI D,SO2X
	CALL PRINT
	XRA A
	INR A
	RET
;----------
FUNKC:	;----- p/p wywoda/wybora funkcii programmatora --
	LXI D,SO3
	CALL PRINT
FUNK1:	CALL WW
	CPI 1BH
	RZ
	CPI 31H
	JM FUNK1
        CPI 39H
	JP FUNK1
	PUSH PSW
	MOV E,A
	CALL WYW
	POP PSW
	RET
;----------
PAUZE:	;----- p/p pauza --------------------------------
	PUSH D
	PUSH PSW
	LXI H,0A000H
PAUZE1:	INX H
	MOV A,L
	CPI 0FFH
	JNZ PAUZE1
	MOV A,H
	CPI 0FFH
	JNZ PAUZE1
	POP PSW
	POP H
	RET
;==========
SO0:	DB 1BH,59H,2CH,20H,'brak -----> :    ',8,8,8,24H
SO01:	DB 0DH,'                        ',24H
SO1:	DB 1BH,5CH,0CH,1BH,62H,1BH,5DH;
	DB ' ***  programmator rpzu-uf  *** ';
	DB 0DH,0AH,'* rf2,4a,5,6a,2764,27128,27256 *',1BH,5EH,1BH,61H;
        DB 0DH,0AH,'241000 brqnsk a/q 288 pallo kirill ',24H
SO2:	DB 1BH,62H;
SO21:	DB 1BH,59H,25H,20H,'<1> - 573rf2,5',1BH,61H;
SO22:	DB 1BH,59H,26H,20H,'<2> - 573rf4,6, 2764',1BH,61H;
SO23:	DB 1BH,59H,27H,20H,'<3> - 27128',1BH,61H;
SO24:	DB 1BH,59H,28H,20H,'<4> - 27256',1BH,61H;
SO25:	DB 1BH,59H,29H,20H,'<ESC> - wyhod w dos';
	DB 1BH,59H,2aH,20H,' SELECT & "BK":   ',8,8,24H
SO2X:	DB 1BH,59H,2AH,20H,'                  ',24H	
SO62H:	DB 1BH,62H,24H
SO3:    DB 1BH,59H,25H,40H,'<1> - pzu --> bufer';
        DB 1BH,59H,26H,40H,'<2> - fajl --> bufer';
        DB 1BH,59H,27H,40H,'<3> - bufer --> fajl';
        DB 1BH,59H,28H,40H,'<4> - bufer --> |kran';
        DB 1BH,59H,29H,40H,'<5> - bufer --> pzu';
        DB 1BH,59H,2AH,40H,'<6> - srawnenie pzu <-> bufer';
        DB 1BH,59H,2BH,40H,'<7> - o~istka bufera';
        DB 1BH,59H,2CH,40H,'<8> - kontrolxnaq summa CRC';
        DB 1BH,59H,2DH,40H,'    SELECT:   ',8,8,24H
SO4:    DB 1BH,59H,2EH,20H,'pro~itan blok:    ',8,8,8,24H
SO41:   DB 1BH,59H,2EH,20H,'                  ',24H
SO5:    DB 1BH,59H,2EH,40H,'konec ~teniq, CRC:     ',8,8,8,8,24H;
        DB 1BH,59H,2EH,40H,'                    ',19H,8,8,8,8,8,24H
SO51:   DB 1BH,59H,2EH,40H,'                       ',24H
SO6:    DB 1BH,59H,2EH,20H,'zapisan blok:     ',8,8,8,8,24H
SO7:    DB 1BH,59H,2EH,40H,'konec zapisi ';
        DB 1BH,59H,2EH,40H,'wykl. U-progr.',24H
SO71:   DB 1BH,59H,2EH,20H,'                  ';
        DB 1BH,59H,2EH,40H,'             ';
        DB 1BH,59H,2EH,40H,'              ',24H
SO9:    DB 1BH,59H,2EH,40H,'na~alo zapisi';
        DB 1BH,59H,2EH,40H,'wkl. U-progr. ',24H
SO91:   DB 1BH,59H,2EH,40H,'             ';
        DB 1BH,59H,2EH,40H,'              ',24H
SOWYH:  DB 1BH,59H,2EH,20H,'wyjti w dos? (Y/N)',24H
MS:	DB 31H
CRC:	DB 0
UPRAVL:	DB 0
;==========
;	na~alo programmy
;1=========
NACH:	LXI D,SO1
	CALL PRINT
	MVI A,82H
	OUT PRTR
NACH1:	LDA MS
	CALL MICRO4
	JNZ NACH2
	LXI D,SOWYH
	CALL PRINT
	CALL WW
	CPI 'Y'
	JNZ NACH1
	MVI E,0CH
	CALL WYW
	JMP 0
NACH2:	CALL FUNKC
	CPI 1BH
	JZ NACH1
	CPI 31H
	JZ FUNC1
	CPI 32H
	JZ FUNC2
	CPI 33H
	JZ FUNC3
	CPI 34H
	JZ FUNC4
	CPI 35H
	JZ FUNC5
	CPI 36H
	JZ FUNC6
        CPI 037H
        JZ FUNC7
        CPI 038H
        JZ FUNC8
	JMP NACH2
;-----------
;	-------- progr. obsluviwaniq funkcii 1 ----------
;	-------- ~tenie iz rpzu w bufer		---------
FUNC1:	MVI A,82H
	OUT PRTR
	CALL ENDMS
	LXI H,BUF
	LXI B,0
	MVI A,0FFH
	STA CRC
;-- cikl ~teniq --
FUNC11:	CALL WRADR
	IN PRTB
	MOV M,A
	PUSH H
	LXI H,CRC
	ANA M
	MOV M,A
	POP H
	MOV A,L
	CPI 0FFH
	CZ LOADBL
	CALL SR
	INX H
	INX B
	JNZ FUNC11
	LXI D,SO5
	CALL PRINT
	LDA CRC
	CALL NEX
	CALL WW
	LXI D,SO51
	CALL PRINT
	LXI D,SO41
	CALL PRINT
	JMP NACH2
;--------------
;	programma poddervki zapisi rpzu 573rf2,5,4,6
;	i 2764,27128,27256 na kompx`tere wektor -06c
;	~erez ppa 580bb55a (D27)	2,1,93g
;--------------
MAX:	EQU 50
FL1:	DB 0
FL2:	DB 0
ST:	DB 0
INPRT7:	DB 0
;===========
FUNC5:	;---- zapisx bloka w rpzu	----
N1:	MVI A,82H
	OUT PRTR
	XRA A
	OUT PRTA
	STA UPRAVL
	CALL ENDMS
	XCHG
	SHLD ENDBUF
R2:	CALL WHOD
	XCHG
	LHLD ENDBUF
	XCHG
RF2:	XRA A
	STA ST
PROG1:	CALL IK55
	IN PRTB
	STA INPRT7
	CMP M
	JZ FIX
	MVI A,0
	STA FL1
	CALL DOP
	CPI MAX
	JNZ PROG1
BR:	PUSH B
	PUSH D
	PUSH H
	PUSH B
	LXI D,SO0
	CALL PRINT
	POP B
	MOV A,B
	PUSH B
	CALL NEX
	POP B
	MOV A,C
	CALL NEX
	MVI E,20H
	CALL WYW
	POP H
	PUSH H
	MOV A,M
	CALL NEX
	MVI E,':'
	CALL WYW
	LDA INPRT7
	CALL NEX
	CALL WW
	CPI 0DH
	POP H
	POP D
	POP B
	JZ PROG2
	LXI D,SO01
	CALL PRINT
	MVI A,0
	OUT PRTC
	JMP WYH1
;---------------
FIX:	LDA ST
	ADD A
	ADD A
	STA ST
	JZ PROG2
POWT:	MVI A,1H
	STA FL1
	CALL DOP
	LDA ST
	DCR A
	STA ST
	JNZ POWT
PROG2:	CALL SR
	JZ NOR
	MOV A,L
	CPI 0FFH
	CZ BLOC
	INX H
	INX B
	JMP RF2
;--------------
SR:	MOV A,D
	CMP H
	RNZ
	MOV A,E
	CMP L
	RET
;----------
IK55:	MVI A,82H
	OUT PRTR
	CALL WRADR
	RET
;----------
WRADR:	MOV A,B
	OUT PRTC
	LDA UPRAVL
	ORI 10000000B
	OUT PRTA
	ANI 01111110B
	OUT PRTA
	MOV A,C
	OUT PRTC
	RET
;---------
WHOD:	LXI D,SO91
	CALL PRINT
	MVI E,0FFH
	MVI C,6
	CALL 5
	CPI 1BH
	JZ NACH2
	CPI 0DH
	JZ WHOD1
	CALL PAUZE
	LXI D,SO9
	CALL PRINT
	CALL PAUZE
	JMP WHOD
WHOD1:	LXI H,BUF
	LXI B,0
	RET
;----------
DOP:	MVI A,80H
	OUT PRTR
	MOV A,M
	OUT PRTB
	CALL WRADR
	LDA UPRAVL
	ORI 00000001B
	OUT PRTA
	STA UPRAVL
	MVI A,8H
	DI
	DCR A
	JNZ $-1
	EI
	LDA UPRAVL
	ORI 00000010B
	OUT PRTA
	MVI A,85H
	DI
	DCR A
	JNZ $-1
	EI
	LDA UPRAVL
	ANI 11111101B
	OUT PRTA
	LDA FL1
	CPI 1H
	RZ
	LDA ST
	INR A
	STA ST
	RET
;----------
BLOC:	PUSH B
	PUSH D
	PUSH H
	PUSH B
	LXI D,SO6
	CALL PRINT
	POP B
	MOV A,B
	CALL NEX
	POP H
	POP D
	POP B
	RET
;----------
NOR:	PUSH B
	LXI D,SO6
	CALL PRINT
	POP B
	MOV A,B
	CALL NEX
	XRA A
	OUT PRTA
	STA UPRAVL
WYH:	LXI D,SO7
	CALL PRINT
	CALL WW
WYH1:	LXI D,SO71
	CALL PRINT
	JMP NACH2
;----------------
;	programma obsluviwaniq funkcii 4
;	wywoda sodervimogo bufera na |kran
;----------------
FUNC4:	LXI H,1000H
	SHLD HLDUMP
FUN41:	CALL DUMP
FUN43:	CALL WW
	LHLD HLDUMP
	CPI 1aH
	JNZ FUN44
	LXI D,80H
	DAD D
	SHLD HLDUMP
	JMP FUN41
FUN44:	CPI 19H
	JNZ FUN42
	LXI D,0FF80H
	DAD D
	SHLD HLDUMP
	JMP FUN41
FUN42:	CPI 0CH
	JZ FUNC4
	CPI 1BH
	JZ NACH2
	CPI 0DH
	JZ NACH2
	CPI 8
	JNZ FUN45
	LXI D,0-1000H
	DAD D
	SHLD HLDUMP
	JMP FUN41
FUN45:	CPI 18H
	JNZ FUN43
	LXI D,1000H
	DAD D
	SHLD HLDUMP
	JMP FUN41
;----------
DADR:	DW 1000H
HLDUMP:	DW 1000H
ASII:	DW 1000H
SO43:	DB 1BH,59H,2FH,20H,'DUMP :',24H
SO42:	DB 0DH,0AH,24H
;-----	p/p wywoda dampa na |kran w neh kode ------
DUMP:	SHLD DADR
	SHLD ASII
DUMP0:	LXI D,SO43
	CALL PRINT
DUMP1:	LXI D,SO42
	CALL PRINT
	LHLD DADR
	MOV A,H
	CALL NEX
	LHLD DADR
	MOV A,L
	CALL NEX
	MVI E,3AH
	CALL WYW
	MVI E,20H
	CALL WYW
DUMP2:	LHLD DADR
	MOV A,M
	CALL NEX
	MVI E,' '
	CALL WYW
	LHLD DADR
	INX H
	SHLD DADR
	MOV A,L
	ANI 0FH
	JZ DUMP3
	JMP DUMP2
DUMP3:	LHLD ASII
	MOV A,M
	MOV E,A
	CPI 20H
	JM DUMP31
	CPI 7FH
	JP DUMP31
	JMP DUMP32
DUMP31:	MVI E,2EH
DUMP32:	CALL WYW
	LHLD ASII
	INX H
	SHLD ASII
	MOV A,L
	CPI 80H
	RZ
	CPI 0
	RZ
	ANI 0FH
	JZ DUMP1
	JMP DUMP3
;----------------
;	programma obsluviwaniq funkcii 6
;	srawnenie bufera pamqti s rpzu
;----------------
ERROR:	DB 0
SO61:	DB 1BH,59H,2CH,40H,'razli~ij:    ',8,8,8,24H
SO62:	DB 1BH,59H,2CH,40H,'             ',24H
;-----------
FUNC6:	MVI A,82H
	OUT PRTR
	CALL ENDMS
	LXI H,BUF
	LXI B,0
	XRA A
	STA ERROR
FUN61:	CALL WRADR
	IN PRTB
	CMP M
	JZ FUN62
	LDA ERROR
	CPI 99H
	JZ FUN62
	INR A
	STC
	CMC
 	DAA
	STA ERROR
FUN62:	INX H
	INX B
	CALL SR
	JNZ FUN61
	LXI D,SO61
	CALL PRINT
	LDA ERROR
	CALL NEX
	CALL WW
	LXI D,SO62
	CALL PRINT
	JMP NACH2
;----------------------------------
;	programma ~teniq fajla s diska
;----------------------------------
ABUF:	DW 0		;adres buf
APDP:	DW 0		;adres teku}ego pdp
TIP:	DB '.PZU',24H	;tip fajlow dlq hraneniq dannyh
TIPIN:	DB 'PZU',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0;
BLUF:	DB 0,'           ';
	DW 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0;
	DW 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
NAME8:	DB 0
ZABOJ:	DB 8,20H,8,24H	;stiranie odnogo simwola
LOADTXT:DB 1BH,59H,2CH,20H,'wwedite imq fajla:     ',8,8,8,8,24H
STXT:	DB 1BH,59H,2CH,20H,'                                 ',24H
ERFILE:	DB 1BH,59H,2CH,20H,'fajl ne najden na teku}em diske  ',24H
DISKOW:	DB 1
;---------------------
FUNC2:	LXI H,BUF	;ustanowitx na~alxnyj
	SHLD APDP	;adres bufera ~teniq 
	CALL KONSOL	;priem w bufer konsoli
	LXI D,BLUF	;adres buf
        MVI C,011H
        CALL 0005H
        CPI 04
        JNC NONLOAD
        LXI D,YVNGZH
        MVI C,032H
        CALL 0005H
        LXI D,BLUF
        MVI C,010H
        CALL 0005H
	JMP NACH2
YVNGZH: DB 081H
        DW KEITOR
KEITOR: DB 00
        DW BLUF
        DW BUF
JSKEN:  DB 00,90,00,00,00
NONLOAD:LXI D,ERFILE	;ne sy}estwuet fajl
	CALL PRINT
	CALL WW
	LXI D,STXT	;steretx
	CALL PRINT
	JMP NACH2	;w osnownu` programmu
;------------------------
;----p/p wwoda s klawiatury i formarowaniq ------
;---- imeni fajla dlq ~teniq s diska ------------
KONSOL:	LXI H,BLUF	;ustanowka adresa
	INX H		;posla nomera diskowoda
	SHLD ABUF	;bufera priema s klaw.
	MVI A,8		;s~et~ik 
	STA NAME8	;bukw imeni
	LXI D,LOADTXT	;
	CALL PRINT
	LDA DISKOW
	ADI 40H
	MOV E,A
	CALL WYW
	MVI E,'>'
	CALL WYW
KON1:	CALL WW		;wwod simwola
	CPI 8
	JZ ZAB		;klawi{a <--.
	CPI '-'
	JZ KON2
	CPI 7FH
	JZ ZAB		;klawi{a 'zab'
	CPI '.'
	JZ EXTENT	;konec imeni fajla
	CPI 0DH		;wk
	JZ EXTENT
	CPI 1BH
	JZ NACH2
	CPI '0'
	JM KON1		;bolx{e 0
	CPI ':'
	JZ NDISK
	JM KON2		;wwedena cifra
	CPI 'A'
	JM KON1		;nedopust. simwol
	CPI 'Z'+1
	JP KON1		;bolx{e simwola Z
KON2:	LHLD ABUF	;teku}ij adres buf
	MOV M,A		;simwol w buf
	INX H		;prodwinutx ukazatelx
	SHLD ABUF	;zapomnitx
	MOV E,A		;wwedennyj simwol
	CALL WYW	;wywesti na |kran
	LDA NAME8	
	DCR A		;e}e estx mesto
	STA NAME8
	JNZ KON1	;w imeni fajla
KON3:	CALL WW		;ovidatx to~ku ili zaboj
	CPI '.'
	JZ EXTENT	;na wwod ras{ireniq
	CPI 0DH
	JZ EXTENT
	CPI 1BH
	JZ NACH2
	CPI 7FH		;zaboj?
	JNZ KON3	;net
ZAB:	LDA NAME8
	CPI 8
	JZ KON1		;na perwom simwole imeni
	INR A		;
	STA NAME8
	LXI D,ZABOJ	;steretx
	CALL PRINT
	LHLD ABUF	;adr.buf
	DCX H		;peredwinutx
	SHLD ABUF 	;nazad
	JMP KON1	;prodolvitx wwod
NDISK:	MOV E,A
	CALL WYW
	LHLD ABUF
	DCX H
	MOV A,M
	SUI 40H
	STA DISKOW
	LXI H,BLUF
	MOV M,A
	JMP KONSOL
EXTENT:	LDA NAME8	;s~et~ik bukw imeni
	LHLD ABUF	;ukazatelx na buf
EXT2:	ANA A		;ustanowitx flagi
	JZ EXT3		;imq nabrano
	DCR A
	MVI E,' '	;zapolnenie
	MOV M,E		;probelami
	INX H		;do 8 bukw
	JMP EXT2
EXT3:	LXI H,BLUF
	LXI D,9
	DAD D		;adres buf na ras{irenie
	LXI D,TIPIN	;tekst 'pzu'
	MVI C,27	;27 bukw
EXT4:	LDAX D		;wzqtx
	MOV M,A
	INX H		;perenesti
	INX D		;ras{irenie
	DCR C		;w buf
	JNZ EXT4
	LXI D,TIP
	CALL PRINT	;wywesti tip na |kran
	RET
;-----------------------
;	programma obsluviwaniq funkcii 3
;	- zapisi fajla na disk
;-----------------------
SO31:	DB 1BH,59H,2CH,20H,'fajl uve su}estwuet           ',24H
SO32:	DB 1BH,59H,2CH,20H,'net mesta na diske            ',24H
ENDBUF:	DW 1000H
;-----------
FUNC3:	LXI H,BUF
	SHLD APDP
	CALL ENDMS
	XCHG
        SHLD ENDCUZ
	CALL KONSOL
	LXI D,BLUF
	CALL NEW
	CPI 0FFH
	JNZ F31
	MOV A,D
	CPI 8
	JNZ ZAPISAN
	LXI D,SO31
	CALL PRINT
	CALL WW
	LXI D,STXT
	CALL PRINT	;steretx
	JMP NACH2
F31:	LHLD APDP	;adres pdp
	XCHG		;w DE
	CALL PDP	;ustanowitx adr. zapisywaemogo bloka
	LXI D,BLUF
        LXI D,YVECRO    ;zapisatx blok w fajl
        MVI C,032H
        CALL 0005H
ZAPISAN:LXI D,BLUF
	CALL CLOSE	;zakrytx fajl
	LXI D,STXT	;steretx
	CALL PRINT	;soob}.
	JMP NACH2
YVECRO: DB 081H
        DW SMKEGO
SMKEGO: DB 0FFH
        DW BLUF
        DB 00,010H
ENDCUZ: DB 00,00,00,00,00,00,00
FUNC7:  CALL ENDMS
        LXI H,01000H
MFULL5: MVI A,00
        MOV M,A
        INX H
        DCX D
        MOV A,E
        ORA D
        JNZ MFULL5
        JMP NACH2
CRC1:   DB 00,00,00
FUNC8:  LXI B,0000
        LXI H,01000H
        LXI D,017FFH
FUNC81: MOV A,M
        ADD C
        MOV C,A
        PUSH PSW
        CALL ADF9B1
        JZ ADF9C0
        POP PSW
        MOV A,B
        ADC B
        MOV B,A
        CALL ADF9BA
        JMP FUNC81
ADF9B1: MOV A,H
        CMP D
        RNZ
        MOV A,L
        CMP E
        RET
ADF9BA: CALL ADF9B1
        JNZ ADF9C3
ADF9C0: INX SP
        INX SP
        JMP FUNC82
ADF9C3: INX H
        RET
FUNC82: MOV A,B
        STA CRC1
        MOV A,C
        STA CRC1+1
        MVI C,09
        LXI D,TXTCRC
        CALL 5
        LDA CRC1
        CALL NEX
        LDA CRC1+1
        CALL NEX
        JMP NACH2
TXTCRC: DB 0DH,0AH,'CRC =',24H

