;Иван Городецкий 21.01.2001 ivagor ugatu.ac.ru
;Последние изменения 24.01.2001
;Вывод 16ти цветных BMP рисунков на экран (max 256*256, но на самом деле меньше)
;Пристыковать рисунок можно в любом эмуляторе/отладчике
;в котором есть операции Read/Write Data Block, например в TDV
;Загружаете TDV вместе с BMPDRW16.OBJ,
;затем по F3 подгружаете с адреса 293h рисунок
;и по F2 выгружаете с адреса 100h длиной (193h+размер BMP файла).
;Получившийся ROM файл можно запускать в любом эмуляторе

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
		lxi	h, bmp+36h
		mvi	b, 0
		mvi	c, 16
colorset1:	mov	a, b
		out	2
		inr	b
		mov	d, m		;синий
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
		setcol
		setcol
		setcol
		setcol
		setcol			;20 раз должно быть достаточно
		dcr	c
		jnz	colorset1
		xra	a
		out	2
;скроллинг
		lda	scroll
		out	3

begin:		lxi	h, bmp
		mvi	d, 0		;координата X (в пикселах)
		mvi	e, 0		;координата Y (в пикселах)
		call	bmpdrw16
neverend:	jmp	neverend

bmpdrw16:	push	h
		lxi	b, 18
		call	getword		;ширина
		mov	a, l
		sta	width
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
		mov	b, l            ;получили высоту (в пикселах)

		pop	h
		push	d
		lxi	d, 76h
		dad	d		;получили начало растровых данных
		pop	d
		xchg			;hl:=XY
					;de:=откуда

newline:	push	h
		lda	width
		mov	c, a		;c:=ширина
		mvi	a, 10101010b	;признак четности/нечетности пикселов
		sta	pixoddev
nextpixel:	lda	pixoddev
		rrc
		sta	pixoddev
		ldax	d
		jc	rightpix
		rrc
		rrc
		rrc
		rrc
		call	pointLo
		jmp	common
rightpix:	call	pointLo
		inx	d
common:		inr	h
		dcr	c
		jnz	nextpixel
		lhld	to4
		dad	d
		xchg
		pop	h
		inr	l
		dcr	b
		jnz	newline
		ret

getword:	dad	b
		mov	c, m            ;младший байт
		inx	h
		mov	b, m
		mov	l, c            ;старший байт
		mov	h, b
		ret

;H-X (0-255), L-Y (0-255), A-цвет (0-15)
pointLo:	push	b
		push	d
		push	h
		mov	b, a
		mov	a, h
		ani	00000111b
		mov	c, a
		mvi	a, 10000000b
		jz	pointLo4
pointLo1:	rrc
		dcr	c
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
		mov	m, a
pointLo6:	pop	h
		pop	d
		pop	b
		ret

scroll:		.db 255
width:		.db 0
to4:		.dw 0
pixoddev	.db 0
bmp:		.db 0

		.end

