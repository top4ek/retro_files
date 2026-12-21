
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

		push h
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
		lxi	h, palette+15
		mvi	c, 16
colorset1:	mov	a,c
		dcr	a
		out	2
		mov	a,m
		setcol
		setcol
		setcol
		setcol
op	h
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
rigбайт в строке (кратно 32 пиксела)
		shld	to32
		
		pop	h
		dad	h
		dad	h
		cmp	l		;кратно 8?
		jz	noproblem2	;если кратно, то нет проблем
		inr	h
noproblem2:	lda	to32
		sub	h               ;a=дополнение ширины до кратности 32
		sta	to32
		mov	a, h		;a:=hl/8, получили ширину в байтах
		sta	width

		pop	h
		push	h
		lxi	b, 22
		call	getword
		mov	b, l            ;получили высоту (в пикселах)

		pop	h
		push	d
		lxi	d, 62
		dad	d		;получили начало растровых данных
		xthl			;временно сохраняем и HL:=YX
		lxi	d, 0E000h	;1я плоскость
		dad	d
		xchg			;de:=куда
		pop	h		;hl:=откуда
		
newline:	push	d
		lda	width
		mov	c, a		;c:=ширина
nextbyte:	mov	a, m
		stax	d
		inx	h
		inr	d
		dcr	c
		jnz	nextbyte
		xchg
		lhld	to32
		dad	d
		pop	d
		inr	e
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

palette:	.db 0,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0
scroll:		.db 255
width:		.db 0
to32:		.dw 0
bmp:		.block 62+(32*256)	;слабоват tasm в математике

		.end
