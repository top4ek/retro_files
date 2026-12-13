;;	Библиотека подпрограмм, отсутствующих кодов
;;			Z-80
;
;
@EXX:		; Переключение активного набора регистров
	PUSH	H	;■■■■▐
	PUSH	B	;■■■▐┐
	PUSH	D	;■■▐┐┐
	LHLD	EXXQ1	;  ┐┐┐
	XCHG		;  ┐┐┐		DE-DE'
	LHLD	EXXQ2	;  ┐┐┐		BC-BC'
	PUSH	H	;■▐┐┐┐		HL-HL'
	POP	B	;■╘┐┐┐
	LHLD	EXXQ3	;  ┐┐┐
	SHLD	EXXQ4	;  ┐┐┐
	POP	H	;■■╘┐┐
	SHLD	EXXQ1	;   ┐┐
	POP	H	;■■■╘┐
	SHLD	EXXQ2	;    ┐
	POP	H	;■■■■╘
	SHLD	EXXQ3	;
	LHLD	EXXQ4	;
	RET		;
EXXQ1:	DB	0,0	;	E,D
EXXQ2:	DB	0,0	;	C,B
EXXQ3:	DB	0,0	;	L,H
EXXQ4:	DB	0,0	;	L,H
;;
;;
;;
@EXAF:		; Переключение регистров A и F на альтернативные
	PUSH	H	;■■▐
	PUSH	PSW	;■▐┐
	LHLD	AFQ1	; ┐┐
	SHLD	AFQ2	; ┐┐
	POP	H	;■╘┐		AF-AF'
	SHLD	AFQ1	;  ┐
	LHLD	AFQ2	;  ┐
	PUSH	H	;■▐┐
	POP	PSW	;■╘┐
	POP	H	;■■╘
	RET
AFQ1:	DB	0,0	;	F,A
AFQ2:	DB	0,0	;	F,A
;;
;;
;;
@LDI:		; Пересылка содержимого ячейки памяти с инкрементом
	MOV	A,M
	STAX	D
	INX	H
	INX	D
	DCX	B
	RET
;;
;;
;;
@LDD:		; Пересылка содержимого ячейки памяти с декрементом
	MOV	A,M
	STAX	D
	DCX	H
	DCX	D
	DCX	B
	RET
;;
;;
;;
@LDIR:		; Пересылка блока памяти с инкрементом
	CALL	@LDI
	MOV	A,B
	ORA 	C
	JNZ 	@LDIR
	RET
;;
;;
;;
@LDDR:		; Пересылка блока памяти с декрементом
	CALL	@LDD
	MOV	A,B
	ORA 	C
	JNZ	@LDDR
	RET
;;
;;
;;