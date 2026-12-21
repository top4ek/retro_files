;Иван Городецкий 24.01.2001 ivagor ugatu.ac.ru
;Вывод 4х цветных BMP рисунков (16ти цветного формата) на экран
;(max 512*256, но на самом деле меньше, т.к. памяти не хватает)
;Пристыковать рисунок можно в любом эмуляторе/отладчике
;в котором есть операции Read/Write Data Block, например в TDV
;Загружаете TDV вместе с BMPDRW4H.OBJ,
;затем по F3 подгружаете с адреса 337h рисунок
;и по F2 выгружаете с адреса 100h длиной (337h+размер BMP файла).
;Получившийся ROM файл можно запускать в эмуляторах, корректно отображающих
;режим высокого разрешения, например в эмуляторе Романа Пантелеева

#DEFINE	push8	push h\ push h\ push h\ push h\ push h\ push h\ push h\ push h
#DEFINE setcol	out 0Ch\ out 0Dh\ out 0Eh\ out 0Fh

		.org 100h

start:		di
		xra	a
		out	10h
		mvi	a, 0C3h		;jmp
		sta	0
		lxi	h, start
		shld	1
		mvi	a, 0C9h		;ret
		sta	38h

		lxi	h, 0
		mov	b, l
		sphl
cls:		push8
		push8
		push8
		push8
		push8
		push8
		push8
		push8
		dcr	b
		jnz	cls

		lxi	sp, 100h
		ei
		hlt

colorset:	mvi	a, 88h
		out	0
		mvi	b, 15
		mov	a, b

colorset2:	out	2
		xra	a
		setcol
		setcol
		setcol
		setcol
		setcol
		mov	a, b
		sui	1
		mov	b, a
		jp	colorset2

		lxi	h, bmp+36h
		lxi	b, coldecod
		mvi	a, 4
		sta	colcount
colorset1:	mov	d, m		;синий
		xchg
		dad	h
		ral
		dad	h
		ral
		xchg
		inx	h
		mov	d, m		;зеленый
		xchg
		dad	h
		ral
		dad	h
		ral
		dad	h
		ral
		xchg
		inx	h
		mov	d, m		;красный
		xchg
		dad	h
		ral
		dad	h
		ral
		dad	h
		ral
		xchg
		inx	h
		inx	h

		sta	colortmp
		ldax	b
		out	2
		inx	b
		lda	colortmp
		setcol
		setcol
		setcol
		setcol
		setcol			;20 раз должно быть достаточно
		ldax	b
		out	2
		inx	b
		lda	colortmp
		setcol
		setcol
		setcol
		setcol
		setcol
		lda	colcount
		dcr	a
		sta	colcount
		jnz	colorset1

		mvi	a, 00010000b
		out	2
;скроллинг
		lda	scroll
		out	3

begin:		lxi	h, bmp
		lxi	d, 0		;координата X (в пикселах)
		mvi	a, 0		;координата Y (в пикселах)
		call	bmpdrw4h
neverend:	jmp	neverend

bmpdrw4h:	push	h
		sta	y
		lxi	b, 18
		call	getword		;ширина
		shld	width
		dad	h
		dad	h
		dad	h
		dad	h
		dad	h
		push	h
		xra	a
		cmp	l		;кратно 4м байтам?
		jz	noproblem	;если кратно, то нет проблем
		inr	h		;иначе округляем
noproblem:	mov	l, h
		mov	h, a		;обнуляем h
		dad	h
		dad	h		;hl:=байт в строке (кратно 4м байтам)
		shld	to4

		pop	h
		dad	h
		dad	h
		lda	to4
		sub	h               ;a:=дополнение ширины до кратности 4м байтам
		sta	to4

		pop	h
		push	h
		lxi	b, 22
		call	getword
		mov	a, l            ;получили высоту (в пикселах)
		sta	height

		pop	h
		push	d
		lxi	d, 76h
		dad	d		;получили начало растровых данных
		pop	d
		xchg			;hl:=X
					;de:=откуда
		shld	x
		lda	y
		mov	c, a		;c:=Y

newline:	lhld	width
		shld	widthtmp
		lhld	x
		mvi	b, 10101010b	;признак вывода четных/нечетных пикселов
nextpixel:	mov	a, b
		rrc
		mov	b, a
		ldax	d
		jc	rightpix
		rrc
		rrc
		rrc
		rrc
		call	pointHi
		jmp	common
rightpix:	call	pointHi
		inx	d		;следующий байт BMP
common:		inx	h		;следующая (более правая) точка
		push	h
		lhld	widthtmp
		dcx	h
		shld	widthtmp
		mov	a,h
		ora	l
		pop	h
		jnz	nextpixel
		lhld	to4
		dad	d
		xchg
		inr	c
		lda	height
		dcr	a
		sta	height
		jnz	newline
		ret

getword:	dad	b
		mov	c, m            ;младший байт
		inx	h
		mov	b, m
		mov	l, c            ;старший байт
		mov	h, b
		ret

;HL-X (0-511), C-Y (0-255), A-цвет (0-3)
pointHi:	ani	00000011b	;если цвет 0, то не рисуем
		rz			;(подразумевается, что вывод на очищенный экран)
		sta	pntHcol
		push	b
		push	d
		push	h
		mov	a, l
		rar
		ani	00000111b
		mov	b, a
		mvi	a, 10000000b
		jz	pointHi4
pointHi1:	rrc
		dcr	b
		jnz	pointHi1
pointHi4:	mov	b, a		;маска для вывода точки
		mov	a, l
		rrc
		jc	pointHi5	;если координата X нечетная, то переход
		lxi	d, 0E000h
		jmp	pointHi6
pointHi5:	lxi	d, 0A000h
pointHi6:
		mvi	a, 11110000b
		ana	l
		ora	h
		rrc

		rrc
		rrc
		rrc
		mov	h, a
		movr	c
		jnz	pointLo1
pointLo4:	mov	c, a		;маска для вывода точки
		mov	a, h
		rrc
		rrc
		rrc
		ani	00011111b
		mov	h, a
		lxi	d, 0E000h
		dad	d
		lxi	d, -8192
		mov	a, b
		rar
		jnc	pointLo2
		mov	a, m
		ora	c
		mov	m, a
pointLo2:	dad	d
		mvi	a, 00000010b
		ana	b
		jz	pointLo3
		mov	a, m
		ora	c
		mov	m, a
pointLo3:	dad	d
		mvi	a, 00000100b
		ana	b
		jz	pointLo5
		mov	a, m
		ora	c
		mov	m, a
pointLo5:	dad	d
		mvi	a, 00001000b
		ana	b
		jz	pointLo6
		mov	a, m
		ora	c
		mo	.db 0

		.end

