;Иван Городецкий 24.01.2001 ivagor ugatu.ac.ru
;Вывод 4х цветных BMP рисунков (16ти цветного формата) на экран
;(max 512*256, но на самом деле меньше, т.к. памяти не хватает)
;Пристыковать рисунок можно в любом эмуляторе/отладчике
;в котором есть операции Read/Write Data Block, например в TDV
;Загружаете TDV вместе с BMPDRW4H.OBJ,
;затем по F3 подгружаете с адреса 337h рисунок
;и по F2 выгружаете с адреса 100h длиной (337h+размер BMP файла).
;Получившийся ROM файл можно запускать в эмуляторах, корра Пантелеева.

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
		lxi	h, palette+15
		mvi	c, 16
cектно отображающих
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

		jz	noproblem	;если кратно, то нет проблем
		inr	h		;иначе округляем
noproblem:	mov	l, h
		mov	h, a		;обнуляем h
		dad	h
		dad	h		;hl:=байт в строке (кратно 32 пиксела)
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
		mov	b, hlt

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
		irebtpt:	push	d
		push	h
		push	psw
		mov	h, a
		mov	l, a
		mov	a, d
		rrc
		jc	rightprt
		ani	00011111b
		adi	0C0h		;2я плоскость (левые точки)
		mov	d, a
		ldax	d
		dad	h
		ral
		dad	h
		dad	h
		ral
		dad	h
		dad	h
		ral
		dad	h
		dad	h
		ral
		dad	h
		rlc
		rlc
		rlc
		rlc
		stax	d
		mov	a, d
		adi	-32		;3я плоскость (правые точки)
		mov	d, a
		ldax	d
		dad	h
		dad	h
		ral
		dad	h
		dad	h
		ral
		dad	h
		dad	h
		ral
		dad	h
		dad	h
		ral
		rlc
		rlc
		rlc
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
		call	bmpdrw4h	pop	d
		ret

palette:	.db 0,0,255,0,255,0,0,0,0,0,0,0,0,0,0,0
scroll:		.db 255
width:		.db 0
to32:		.dw 0
bmp:		.block 62+(64*256)	;слабоват tasm в математике

		.end

