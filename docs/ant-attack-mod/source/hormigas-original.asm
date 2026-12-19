; z80dasm 1.1.6
; command line: z80dasm -a -l -t -g 0x5C00 -o docs/ant-attack-mod/source/hormigas-original.asm docs/ant-attack-mod/source/hormigas-original.bin

	org	05c00h

	rst 38h			;5c00	ff 	. 
	nop			;5c01	00 	. 
	inc e			;5c02	1c 	. 
	jr nz,l5c12h		;5c03	20 0d 	  . 
	dec b			;5c05	05 	. 
	ld (00d0dh),hl		;5c06	22 0d 0d 	" . . 
	inc hl			;5c09	23 	# 
	dec b			;5c0a	05 	. 
	nop			;5c0b	00 	. 
	nop			;5c0c	00 	. 
	nop			;5c0d	00 	. 
	inc d			;5c0e	14 	. 
	jr nz,l5c12h		;5c0f	20 01 	  . 
	nop			;5c11	00 	. 
l5c12h:
	ld b,000h		;5c12	06 00 	. . 
	dec bc			;5c14	0b 	. 
	nop			;5c15	00 	. 
	ld bc,00100h		;5c16	01 00 01 	. . . 
	nop			;5c19	00 	. 
	ld b,000h		;5c1a	06 00 	. . 
	djnz l5c1eh		;5c1c	10 00 	. . 
l5c1eh:
	nop			;5c1e	00 	. 
	nop			;5c1f	00 	. 
	nop			;5c20	00 	. 
	nop			;5c21	00 	. 
	nop			;5c22	00 	. 
	nop			;5c23	00 	. 
	nop			;5c24	00 	. 
	nop			;5c25	00 	. 
	nop			;5c26	00 	. 
	nop			;5c27	00 	. 
	nop			;5c28	00 	. 
	nop			;5c29	00 	. 
	nop			;5c2a	00 	. 
	nop			;5c2b	00 	. 
	nop			;5c2c	00 	. 
	nop			;5c2d	00 	. 
	nop			;5c2e	00 	. 
	nop			;5c2f	00 	. 
	nop			;5c30	00 	. 
	nop			;5c31	00 	. 
	nop			;5c32	00 	. 
	nop			;5c33	00 	. 
	nop			;5c34	00 	. 
	nop			;5c35	00 	. 
	nop			;5c36	00 	. 
	inc a			;5c37	3c 	< 
	ld b,b			;5c38	40 	@ 
	nop			;5c39	00 	. 
l5c3ah:
	rst 38h			;5c3a	ff 	. 
	call z,sub_fc01h		;5c3b	cc 01 fc 	. . . 
	ld a,a			;5c3e	7f 	 
	call m,0007fh		;5c3f	fc 7f 00 	.  . 
	ld (hl),b			;5c42	70 	p 
	rla			;5c43	17 	. 
	rst 38h			;5c44	ff 	. 
	cp 0ffh		;5c45	fe ff 	. . 
	ld bc,00007h		;5c47	01 07 00 	. . . 
	nop			;5c4a	00 	. 
	or c			;5c4b	b1 	. 
	ld a,l			;5c4c	7d 	} 
	or c			;5c4d	b1 	. 
	ld a,l			;5c4e	7d 	} 
	or (hl)			;5c4f	b6 	. 
	ld e,h			;5c50	5c 	\ 
	or (hl)			;5c51	b6 	. 
	ld e,h			;5c52	5c 	\ 
	bit 3,h		;5c53	cb 5c 	. \ 
	ret nz			;5c55	c0 	. 
	ld a,l			;5c56	7d 	} 
	jp z,lb25ch		;5c57	ca 5c b2 	. \ . 
	ld a,l			;5c5a	7d 	} 
	cp c			;5c5b	b9 	. 
	ld a,l			;5c5c	7d 	} 
	cp a			;5c5d	bf 	. 
	ld a,l			;5c5e	7d 	} 
	cp a			;5c5f	bf 	. 
	nop			;5c60	00 	. 
	pop bc			;5c61	c1 	. 
	ld a,l			;5c62	7d 	} 
	pop bc			;5c63	c1 	. 
	ld a,l			;5c64	7d 	} 
	pop bc			;5c65	c1 	. 
	ld a,l			;5c66	7d 	} 
	dec l			;5c67	2d 	- 
	sub d			;5c68	92 	. 
	ld e,h			;5c69	5c 	\ 
	jr $+4		;5c6a	18 02 	. . 
	inc h			;5c6c	24 	$ 
	ld c,0feh		;5c6d	0e fe 	. . 
	rst 38h			;5c6f	ff 	. 
	ld bc,l6900h		;5c70	01 00 69 	. . i 
	jp nc,01ab6h		;5c73	d2 b6 1a 	. . . 
l5c76h:
	ld c,000h		;5c76	0e 00 	. . 
	ld l,09ch		;5c78	2e 9c 	. . 
	ld b,h			;5c7a	44 	D 
	ld e,b			;5c7b	58 	X 
	rst 38h			;5c7c	ff 	. 
	nop			;5c7d	00 	. 
	nop			;5c7e	00 	. 
	ld hl,05b00h		;5c7f	21 00 5b 	! . [ 
	ld hl,lc017h		;5c82	21 17 c0 	! . . 
	ld d,b			;5c85	50 	P 
	ret po			;5c86	e0 	. 
	ld d,b			;5c87	50 	P 
	ld hl,02102h		;5c88	21 02 21 	! . ! 
	rla			;5c8b	17 	. 
	rla			;5c8c	17 	. 
	jr c,l5c8fh		;5c8d	38 00 	8 . 
l5c8fh:
	rlca			;5c8f	07 	. 
	nop			;5c90	00 	. 
	nop			;5c91	00 	. 
	nop			;5c92	00 	. 
	nop			;5c93	00 	. 
	nop			;5c94	00 	. 
	nop			;5c95	00 	. 
	nop			;5c96	00 	. 
	nop			;5c97	00 	. 
	nop			;5c98	00 	. 
	sbc a,b			;5c99	98 	. 
	rla			;5c9a	17 	. 
	nop			;5c9b	00 	. 
	nop			;5c9c	00 	. 
	nop			;5c9d	00 	. 
	ld a,(bc)			;5c9e	0a 	. 
	nop			;5c9f	00 	. 
	nop			;5ca0	00 	. 
	ld (bc),a			;5ca1	02 	. 
	ld (bc),a			;5ca2	02 	. 
	nop			;5ca3	00 	. 
	nop			;5ca4	00 	. 
	nop			;5ca5	00 	. 
	nop			;5ca6	00 	. 
	nop			;5ca7	00 	. 
	nop			;5ca8	00 	. 
	nop			;5ca9	00 	. 
	ld (bc),a			;5caa	02 	. 
	ld (bc),a			;5cab	02 	. 
	ld (bc),a			;5cac	02 	. 
	nop			;5cad	00 	. 
	nop			;5cae	00 	. 
	nop			;5caf	00 	. 
	nop			;5cb0	00 	. 
	nop			;5cb1	00 	. 
	rst 38h			;5cb2	ff 	. 
	ld a,a			;5cb3	7f 	 
	rst 38h			;5cb4	ff 	. 
	rst 38h			;5cb5	ff 	. 
	call p,0a809h		;5cb6	f4 09 a8 	. . . 
	djnz l5d06h		;5cb9	10 4b 	. K 
	call p,sub_c409h		;5cbb	f4 09 c4 	. . . 
	dec d			;5cbe	15 	. 
	ld d,e			;5cbf	53 	S 
	add a,c			;5cc0	81 	. 
	rrca			;5cc1	0f 	. 
	call nz,05215h		;5cc2	c4 15 52 	. . R 
	call p,sub_c409h		;5cc5	f4 09 c4 	. . . 
	dec d			;5cc8	15 	. 
	ld d,b			;5cc9	50 	P 
	add a,b			;5cca	80 	. 
	nop			;5ccb	00 	. 
	ld a,(bc)			;5ccc	0a 	. 
	add a,c			;5ccd	81 	. 
	nop			;5cce	00 	. 
	exx			;5ccf	d9 	. 
	jr nc,l5ce0h		;5cd0	30 0e 	0 . 
	nop			;5cd2	00 	. 
	nop			;5cd3	00 	. 
	nop			;5cd4	00 	. 
	nop			;5cd5	00 	. 
	nop			;5cd6	00 	. 
	ld a,(036dah)		;5cd7	3a da 36 	: . 6 
	ld c,000h		;5cda	0e 00 	. . 
	nop			;5cdc	00 	. 
	ld b,000h		;5cdd	06 00 	. . 
	nop			;5cdf	00 	. 
l5ce0h:
	ld a,(l77f1h)		;5ce0	3a f1 77 	: . w 
	dec a			;5ce3	3d 	= 
	inc (hl)			;5ce4	34 	4 
	ld (hl),032h		;5ce5	36 32 	6 2 
	inc sp			;5ce7	33 	3 
	scf			;5ce8	37 	7 
	ld c,000h		;5ce9	0e 00 	. . 
	nop			;5ceb	00 	. 
	sbc a,l			;5cec	9d 	. 
	or h			;5ced	b4 	. 
	nop			;5cee	00 	. 
	ld a,(l72f1h)		;5cef	3a f1 72 	: . r 
	dec a			;5cf2	3d 	= 
	jr nc,l5d03h		;5cf3	30 0e 	0 . 
	nop			;5cf5	00 	. 
	nop			;5cf6	00 	. 
	nop			;5cf7	00 	. 
	nop			;5cf8	00 	. 
	nop			;5cf9	00 	. 
	ld a,(069f1h)		;5cfa	3a f1 69 	: . i 
	ld l,(hl)			;5cfd	6e 	n 
	ld l,e			;5cfe	6b 	k 
	dec a			;5cff	3d 	= 
	jr nc,l5d10h		;5d00	30 0e 	0 . 
	nop			;5d02	00 	. 
l5d03h:
	nop			;5d03	00 	. 
	nop			;5d04	00 	. 
	nop			;5d05	00 	. 
l5d06h:
	nop			;5d06	00 	. 
	ld a,(l73f1h)		;5d07	3a f1 73 	: . s 
	ld (hl),b			;5d0a	70 	p 
	dec a			;5d0b	3d 	= 
	ld (0000eh),a		;5d0c	32 0e 00 	2 . . 
	nop			;5d0f	00 	. 
l5d10h:
	ld (bc),a			;5d10	02 	. 
	nop			;5d11	00 	. 
	nop			;5d12	00 	. 
	ld a,(l66f1h)		;5d13	3a f1 66 	: . f 
	ld l,c			;5d16	69 	i 
	ld l,(hl)			;5d17	6e 	n 
	dec a			;5d18	3d 	= 
	ld sp,00e30h		;5d19	31 30 0e 	1 0 . 
	nop			;5d1c	00 	. 
	nop			;5d1d	00 	. 
	ld a,(bc)			;5d1e	0a 	. 
	nop			;5d1f	00 	. 
	nop			;5d20	00 	. 
	ld a,(l73f1h)		;5d21	3a f1 73 	: . s 
	ld h,l			;5d24	65 	e 
	dec a			;5d25	3d 	= 
	jr nc,l5d36h		;5d26	30 0e 	0 . 
	nop			;5d28	00 	. 
	nop			;5d29	00 	. 
	nop			;5d2a	00 	. 
	nop			;5d2b	00 	. 
	nop			;5d2c	00 	. 
	ld a,(l73f1h)		;5d2d	3a f1 73 	: . s 
	ld h,a			;5d30	67 	g 
	dec a			;5d31	3d 	= 
	jr nc,l5d42h		;5d32	30 0e 	0 . 
	nop			;5d34	00 	. 
	nop			;5d35	00 	. 
l5d36h:
	nop			;5d36	00 	. 
	nop			;5d37	00 	. 
	nop			;5d38	00 	. 
	ld a,(l77f4h)		;5d39	3a f4 77 	: . w 
	inc l			;5d3c	2c 	, 
	jr nc,l5d4dh		;5d3d	30 0e 	0 . 
	nop			;5d3f	00 	. 
	nop			;5d40	00 	. 
	nop			;5d41	00 	. 
l5d42h:
	nop			;5d42	00 	. 
	nop			;5d43	00 	. 
	ld a,(036edh)		;5d44	3a ed 36 	: . 6 
	jr nc,l5d79h		;5d47	30 30 	0 0 
	ld c,000h		;5d49	0e 00 	. . 
	nop			;5d4b	00 	. 
	ld e,b			;5d4c	58 	X 
l5d4dh:
	ld (bc),a			;5d4d	02 	. 
	nop			;5d4e	00 	. 
	dec c			;5d4f	0d 	. 
	nop			;5d50	00 	. 
	inc d			;5d51	14 	. 
	scf			;5d52	37 	7 
	nop			;5d53	00 	. 
	defb 0edh;next byte illegal after ed		;5d54	ed 	. 
	scf			;5d55	37 	7 
	dec (hl)			;5d56	35 	5 
	jr nc,$+16		;5d57	30 0e 	0 . 
	nop			;5d59	00 	. 
	nop			;5d5a	00 	. 
	xor 002h		;5d5b	ee 02 	. . 
	nop			;5d5d	00 	. 
	ld a,(038edh)		;5d5e	3a ed 38 	: . 8 
	jr nc,$+50		;5d61	30 30 	0 0 
	ld c,000h		;5d63	0e 00 	. . 
	nop			;5d65	00 	. 
	jr nz,$+5		;5d66	20 03 	  . 
	nop			;5d68	00 	. 
	ld a,(039edh)		;5d69	3a ed 39 	: . 9 
	jr nc,$+50		;5d6c	30 30 	0 0 
	ld c,000h		;5d6e	0e 00 	. . 
	nop			;5d70	00 	. 
	add a,h			;5d71	84 	. 
	inc bc			;5d72	03 	. 
	nop			;5d73	00 	. 
	ld a,(033edh)		;5d74	3a ed 33 	: . 3 
	jr nc,l5da9h		;5d77	30 30 	0 0 
l5d79h:
	ld c,000h		;5d79	0e 00 	. . 
	nop			;5d7b	00 	. 
	inc l			;5d7c	2c 	, 
	ld bc,03a00h		;5d7d	01 00 3a 	. . : 
	defb 0edh;next byte illegal after ed		;5d80	ed 	. 
	scf			;5d81	37 	7 
	jr nc,l5db4h		;5d82	30 30 	0 0 
	ld c,000h		;5d84	0e 00 	. . 
	nop			;5d86	00 	. 
	cp h			;5d87	bc 	. 
	ld (bc),a			;5d88	02 	. 
	nop			;5d89	00 	. 
	dec c			;5d8a	0d 	. 
	nop			;5d8b	00 	. 
	inc a			;5d8c	3c 	< 
	ld e,(hl)			;5d8d	5e 	^ 
	nop			;5d8e	00 	. 
	jp m,034beh		;5d8f	fa be 34 	. . 4 
	ld (hl),031h		;5d92	36 31 	6 1 
	inc sp			;5d94	33 	3 
	inc (hl)			;5d95	34 	4 
	ld c,000h		;5d96	0e 00 	. . 
	nop			;5d98	00 	. 
	ld (hl),0b4h		;5d99	36 b4 	6 . 
	nop			;5d9b	00 	. 
	dec a			;5d9c	3d 	= 
	jr nc,l5dadh		;5d9d	30 0e 	0 . 
	nop			;5d9f	00 	. 
	nop			;5da0	00 	. 
	nop			;5da1	00 	. 
	nop			;5da2	00 	. 
	nop			;5da3	00 	. 
	add a,0beh		;5da4	c6 be 	. . 
	inc (hl)			;5da6	34 	4 
	ld (hl),031h		;5da7	36 31 	6 1 
l5da9h:
	inc sp			;5da9	33 	3 
	dec (hl)			;5daa	35 	5 
	ld c,000h		;5dab	0e 00 	. . 
l5dadh:
	nop			;5dad	00 	. 
	scf			;5dae	37 	7 
	or h			;5daf	b4 	. 
	nop			;5db0	00 	. 
	dec a			;5db1	3d 	= 
	jr nc,l5dc2h		;5db2	30 0e 	0 . 
l5db4h:
	nop			;5db4	00 	. 
	nop			;5db5	00 	. 
	nop			;5db6	00 	. 
	nop			;5db7	00 	. 
	nop			;5db8	00 	. 
	add a,0beh		;5db9	c6 be 	. . 
	ld (hl),a			;5dbb	77 	w 
	ret			;5dbc	c9 	. 
	ld (0000eh),a		;5dbd	32 0e 00 	2 . . 
	nop			;5dc0	00 	. 
	ld (bc),a			;5dc1	02 	. 
l5dc2h:
	nop			;5dc2	00 	. 
	nop			;5dc3	00 	. 
	set 5,l		;5dc4	cb ed 	. . 
	inc sp			;5dc6	33 	3 
	ld (03030h),a		;5dc7	32 30 30 	2 0 0 
	ld c,000h		;5dca	0e 00 	. . 
	nop			;5dcc	00 	. 
	add a,b			;5dcd	80 	. 
	inc c			;5dce	0c 	. 
	nop			;5dcf	00 	. 
	ld a,(032edh)		;5dd0	3a ed 32 	: . 2 
	ld (hl),030h		;5dd3	36 30 	6 0 
	jr nc,$+16		;5dd5	30 0e 	0 . 
	nop			;5dd7	00 	. 
	nop			;5dd8	00 	. 
	jr z,$+12		;5dd9	28 0a 	( . 
	nop			;5ddb	00 	. 
	ld a,(lc0f9h)		;5ddc	3a f9 c0 	: . . 
	inc sp			;5ddf	33 	3 
	ld (03139h),a		;5de0	32 39 31 	2 9 1 
	add hl,sp			;5de3	39 	9 
	ld c,000h		;5de4	0e 00 	. . 
	nop			;5de6	00 	. 
	sub a			;5de7	97 	. 
	add a,b			;5de8	80 	. 
	nop			;5de9	00 	. 
	ld a,(00df7h)		;5dea	3a f7 0d 	: . . 
	nop			;5ded	00 	. 
	ld b,(hl)			;5dee	46 	F 
	ld e,b			;5def	58 	X 
	nop			;5df0	00 	. 
	jp m,l77beh		;5df1	fa be 77 	. . w 
	ret			;5df4	c9 	. 
	ld (0000eh),a		;5df5	32 0e 00 	2 . . 
	nop			;5df8	00 	. 
	ld (bc),a			;5df9	02 	. 
	nop			;5dfa	00 	. 
	nop			;5dfb	00 	. 
	set 5,l		;5dfc	cb ed 	. . 
	inc (hl)			;5dfe	34 	4 
	jr nc,l5e31h		;5dff	30 30 	0 0 
	ld c,000h		;5e01	0e 00 	. . 
	nop			;5e03	00 	. 
	sub b			;5e04	90 	. 
	ld bc,03a00h		;5e05	01 00 3a 	. . : 
	defb 0edh;next byte illegal after ed		;5e08	ed 	. 
	jr c,l5e3bh		;5e09	38 30 	8 0 
	jr nc,l5e1bh		;5e0b	30 0e 	0 . 
	nop			;5e0d	00 	. 
	nop			;5e0e	00 	. 
	jr nz,$+5		;5e0f	20 03 	  . 
	nop			;5e11	00 	. 
	ld a,(031edh)		;5e12	3a ed 31 	: . 1 
	jr nc,l5e47h		;5e15	30 30 	0 0 
	ld c,000h		;5e17	0e 00 	. . 
	nop			;5e19	00 	. 
	ld h,h			;5e1a	64 	d 
l5e1bh:
	nop			;5e1b	00 	. 
	nop			;5e1c	00 	. 
	ld a,(032edh)		;5e1d	3a ed 32 	: . 2 
	jr nc,l5e52h		;5e20	30 30 	0 0 
	ld c,000h		;5e22	0e 00 	. . 
	nop			;5e24	00 	. 
	ret z			;5e25	c8 	. 
	nop			;5e26	00 	. 
	nop			;5e27	00 	. 
	ld a,(033edh)		;5e28	3a ed 33 	: . 3 
	jr nc,$+50		;5e2b	30 30 	0 0 
	ld c,000h		;5e2d	0e 00 	. . 
	nop			;5e2f	00 	. 
	inc l			;5e30	2c 	, 
l5e31h:
	ld bc,03a00h		;5e31	01 00 3a 	. . : 
	defb 0edh;next byte illegal after ed		;5e34	ed 	. 
	scf			;5e35	37 	7 
	jr nc,$+50		;5e36	30 30 	0 0 
	ld c,000h		;5e38	0e 00 	. . 
	nop			;5e3a	00 	. 
l5e3bh:
	cp h			;5e3b	bc 	. 
	ld (bc),a			;5e3c	02 	. 
	nop			;5e3d	00 	. 
	ld a,(036ech)		;5e3e	3a ec 36 	: . 6 
	jr nc,l5e51h		;5e41	30 0e 	0 . 
	nop			;5e43	00 	. 
	nop			;5e44	00 	. 
	inc a			;5e45	3c 	< 
	nop			;5e46	00 	. 
l5e47h:
	nop			;5e47	00 	. 
	dec c			;5e48	0d 	. 
	nop			;5e49	00 	. 
	ld e,d			;5e4a	5a 	Z 
	ld (hl),a			;5e4b	77 	w 
	nop			;5e4c	00 	. 
	pop af			;5e4d	f1 	. 
	ld (hl),e			;5e4e	73 	s 
	ld h,a			;5e4f	67 	g 
	dec a			;5e50	3d 	= 
l5e51h:
	ld (hl),e			;5e51	73 	s 
l5e52h:
	ld h,a			;5e52	67 	g 
	dec hl			;5e53	2b 	+ 
	ld sp,0000eh		;5e54	31 0e 00 	1 . . 
	nop			;5e57	00 	. 
	ld bc,00000h		;5e58	01 00 00 	. . . 
	ld a,(l74f1h)		;5e5b	3a f1 74 	: . t 
	ld l,c			;5e5e	69 	i 
l5e5fh:
	ld l,l			;5e5f	6d 	m 
	dec a			;5e60	3d 	= 
	cp (hl)			;5e61	be 	. 
	inc (hl)			;5e62	34 	4 
	ld (hl),031h		;5e63	36 31 	6 1 
	inc sp			;5e65	33 	3 
	dec (hl)			;5e66	35 	5 
	ld c,000h		;5e67	0e 00 	. . 
	nop			;5e69	00 	. 
	scf			;5e6a	37 	7 
	or h			;5e6b	b4 	. 
	nop			;5e6c	00 	. 
	dec hl			;5e6d	2b 	+ 
	jr z,$-64		;5e6e	28 be 	( . 
	inc (hl)			;5e70	34 	4 
	ld (hl),031h		;5e71	36 31 	6 1 
	inc sp			;5e73	33 	3 
	inc (hl)			;5e74	34 	4 
	ld c,000h		;5e75	0e 00 	. . 
	nop			;5e77	00 	. 
	ld (hl),0b4h		;5e78	36 b4 	6 . 
	nop			;5e7a	00 	. 
	add hl,hl			;5e7b	29 	) 
	ld hl,(03532h)		;5e7c	2a 32 35 	* 2 5 
	ld (hl),00eh		;5e7f	36 0e 	6 . 
	nop			;5e81	00 	. 
	nop			;5e82	00 	. 
	nop			;5e83	00 	. 
	ld bc,03a00h		;5e84	01 00 3a 	. . : 
	pop af			;5e87	f1 	. 
	ld (hl),e			;5e88	73 	s 
	ld h,e			;5e89	63 	c 
	ld (hl),d			;5e8a	72 	r 
	dec a			;5e8b	3d 	= 
	ld (hl),h			;5e8c	74 	t 
	ld l,c			;5e8d	69 	i 
	ld l,l			;5e8e	6d 	m 
	ld hl,(l6773h)		;5e8f	2a 73 67 	* s g 
	ld a,(l73f1h)		;5e92	3a f1 73 	: . s 
	ld h,l			;5e95	65 	e 
	dec a			;5e96	3d 	= 
	ld (hl),e			;5e97	73 	s 
	ld h,l			;5e98	65 	e 
	dec hl			;5e99	2b 	+ 
	ld (hl),e			;5e9a	73 	s 
	ld h,e			;5e9b	63 	c 
	ld (hl),d			;5e9c	72 	r 
	ld a,(073fah)		;5e9d	3a fa 73 	: . s 
	ld h,a			;5ea0	67 	g 
	ret z			;5ea1	c8 	. 
	inc (hl)			;5ea2	34 	4 
	ld c,000h		;5ea3	0e 00 	. . 
	nop			;5ea5	00 	. 
	inc b			;5ea6	04 	. 
	nop			;5ea7	00 	. 
	nop			;5ea8	00 	. 
	set 6,c		;5ea9	cb f1 	. . 
	ld (hl),e			;5eab	73 	s 
	ld (hl),b			;5eac	70 	p 
	dec a			;5ead	3d 	= 
	ld (0000eh),a		;5eae	32 0e 00 	2 . . 
	nop			;5eb1	00 	. 
	ld (bc),a			;5eb2	02 	. 
	nop			;5eb3	00 	. 
	nop			;5eb4	00 	. 
	dec hl			;5eb5	2b 	+ 
	cp d			;5eb6	ba 	. 
	jr z,l5f2ch		;5eb7	28 73 	( s 
	ld h,a			;5eb9	67 	g 
	cpl			;5eba	2f 	/ 
	inc (hl)			;5ebb	34 	4 
	ld c,000h		;5ebc	0e 00 	. . 
	nop			;5ebe	00 	. 
	inc b			;5ebf	04 	. 
	nop			;5ec0	00 	. 
	nop			;5ec1	00 	. 
	add hl,hl			;5ec2	29 	) 
	dec c			;5ec3	0d 	. 
	nop			;5ec4	00 	. 
	ld e,a			;5ec5	5f 	_ 
	dec sp			;5ec6	3b 	; 
	nop			;5ec7	00 	. 
	jp m,l6773h		;5ec8	fa 73 67 	. s g 
	ret z			;5ecb	c8 	. 
	ld h,(hl)			;5ecc	66 	f 
	ld l,c			;5ecd	69 	i 
	ld l,(hl)			;5ece	6e 	n 
	set 5,l		;5ecf	cb ed 	. . 
	inc sp			;5ed1	33 	3 
	ld (hl),030h		;5ed2	36 30 	6 0 
	jr nc,$+16		;5ed4	30 0e 	0 . 
	nop			;5ed6	00 	. 
	nop			;5ed7	00 	. 
	djnz $+16		;5ed8	10 0e 	. . 
	nop			;5eda	00 	. 
	ld a,(035f2h)		;5edb	3a f2 35 	: . 5 
	jr nc,l5f10h		;5ede	30 30 	0 0 
	ld c,000h		;5ee0	0e 00 	. . 
	nop			;5ee2	00 	. 
	call p,00001h		;5ee3	f4 01 00 	. . . 
	ld a,(032edh)		;5ee6	3a ed 32 	: . 2 
	ld (hl),030h		;5ee9	36 30 	6 0 
	jr nc,$+16		;5eeb	30 0e 	0 . 
	nop			;5eed	00 	. 
	nop			;5eee	00 	. 
	jr z,$+12		;5eef	28 0a 	( . 
	nop			;5ef1	00 	. 
	ld a,(lc0f9h)		;5ef2	3a f9 c0 	: . . 
	inc sp			;5ef5	33 	3 
	ld (03139h),a		;5ef6	32 39 31 	2 9 1 
	add hl,sp			;5ef9	39 	9 
	ld c,000h		;5efa	0e 00 	. . 
	nop			;5efc	00 	. 
	sub a			;5efd	97 	. 
	add a,b			;5efe	80 	. 
	nop			;5eff	00 	. 
	ld a,(00df7h)		;5f00	3a f7 0d 	: . . 
	nop			;5f03	00 	. 
	ld h,e			;5f04	63 	c 
	ld a,(bc)			;5f05	0a 	. 
	nop			;5f06	00 	. 
	call pe,03032h		;5f07	ec 32 30 	. 2 0 
	ld c,000h		;5f0a	0e 00 	. . 
	nop			;5f0c	00 	. 
	inc d			;5f0d	14 	. 
	nop			;5f0e	00 	. 
	nop			;5f0f	00 	. 
l5f10h:
	dec c			;5f10	0d 	. 
	nop			;5f11	00 	. 
	ld h,h			;5f12	64 	d 
	ld c,d			;5f13	4a 	J 
	nop			;5f14	00 	. 
	push hl			;5f15	e5 	. 
	ld sp,03030h		;5f16	31 30 30 	1 0 0 
	ld c,000h		;5f19	0e 00 	. . 
	nop			;5f1b	00 	. 
	ld h,h			;5f1c	64 	d 
	nop			;5f1d	00 	. 
	nop			;5f1e	00 	. 
	ld a,(l69ebh)		;5f1f	3a eb 69 	: . i 
	dec a			;5f22	3d 	= 
	inc (hl)			;5f23	34 	4 
	ld (hl),032h		;5f24	36 32 	6 2 
	jr nc,l5f60h		;5f26	30 38 	0 8 
	ld c,000h		;5f28	0e 00 	. . 
	nop			;5f2a	00 	. 
	add a,b			;5f2b	80 	. 
l5f2ch:
	or h			;5f2c	b4 	. 
	nop			;5f2d	00 	. 
	call z,03634h		;5f2e	cc 34 36 	. 4 6 
	ld (03730h),a		;5f31	32 30 37 	2 0 7 
	ld c,000h		;5f34	0e 00 	. . 
	nop			;5f36	00 	. 
	ld a,a			;5f37	7f 	 
	or h			;5f38	b4 	. 
	nop			;5f39	00 	. 
	dec hl			;5f3a	2b 	+ 
	ld sp,00e36h		;5f3b	31 36 0e 	1 6 . 
	nop			;5f3e	00 	. 
	nop			;5f3f	00 	. 
	djnz l5f42h		;5f40	10 00 	. . 
l5f42h:
	nop			;5f42	00 	. 
	ld hl,(00e38h)		;5f43	2a 38 0e 	* 8 . 
	nop			;5f46	00 	. 
	nop			;5f47	00 	. 
	ex af,af'			;5f48	08 	. 
	nop			;5f49	00 	. 
	nop			;5f4a	00 	. 
	ld a,(070e3h)		;5f4b	3a e3 70 	: . p 
	ld a,(l70fah)		;5f4e	3a fa 70 	: . p 
	ret z			;5f51	c8 	. 
	jr nc,l5f62h		;5f52	30 0e 	0 . 
	nop			;5f54	00 	. 
	nop			;5f55	00 	. 
	nop			;5f56	00 	. 
	nop			;5f57	00 	. 
	nop			;5f58	00 	. 
	set 6,h		;5f59	cb f4 	. . 
	ld l,c			;5f5b	69 	i 
	inc l			;5f5c	2c 	, 
	ld (hl),b			;5f5d	70 	p 
	dec c			;5f5e	0d 	. 
	nop			;5f5f	00 	. 
l5f60h:
	ld l,c			;5f60	69 	i 
	inc bc			;5f61	03 	. 
l5f62h:
	nop			;5f62	00 	. 
	di			;5f63	f3 	. 
	ld l,c			;5f64	69 	i 
	dec c			;5f65	0d 	. 
	nop			;5f66	00 	. 
	ld l,(hl)			;5f67	6e 	n 
	add a,h			;5f68	84 	. 
	nop			;5f69	00 	. 
	call po,00e30h		;5f6a	e4 30 0e 	. 0 . 
	nop			;5f6d	00 	. 
	nop			;5f6e	00 	. 
	nop			;5f6f	00 	. 
	nop			;5f70	00 	. 
	nop			;5f71	00 	. 
	inc l			;5f72	2c 	, 
	jr nc,l5f83h		;5f73	30 0e 	0 . 
	nop			;5f75	00 	. 
	nop			;5f76	00 	. 
	nop			;5f77	00 	. 
	nop			;5f78	00 	. 
	nop			;5f79	00 	. 
	inc l			;5f7a	2c 	, 
	jr nc,l5f8bh		;5f7b	30 0e 	0 . 
	nop			;5f7d	00 	. 
	nop			;5f7e	00 	. 
	nop			;5f7f	00 	. 
	nop			;5f80	00 	. 
	nop			;5f81	00 	. 
	inc l			;5f82	2c 	, 
l5f83h:
	dec l			;5f83	2d 	- 
	ld sp,0000eh		;5f84	31 0e 00 	1 . . 
	nop			;5f87	00 	. 
	ld bc,00000h		;5f88	01 00 00 	. . . 
l5f8bh:
	inc l			;5f8b	2c 	, 
	ld (0000eh),a		;5f8c	32 0e 00 	2 . . 
	nop			;5f8f	00 	. 
	ld (bc),a			;5f90	02 	. 
	nop			;5f91	00 	. 
	nop			;5f92	00 	. 
	inc l			;5f93	2c 	, 
	jr nc,l5fa4h		;5f94	30 0e 	0 . 
	nop			;5f96	00 	. 
	nop			;5f97	00 	. 
	nop			;5f98	00 	. 
	nop			;5f99	00 	. 
	nop			;5f9a	00 	. 
	inc l			;5f9b	2c 	, 
	jr nc,l5fach		;5f9c	30 0e 	0 . 
	nop			;5f9e	00 	. 
	nop			;5f9f	00 	. 
	nop			;5fa0	00 	. 
	nop			;5fa1	00 	. 
	nop			;5fa2	00 	. 
	inc l			;5fa3	2c 	, 
l5fa4h:
	ld sp,0000eh		;5fa4	31 0e 00 	1 . . 
	nop			;5fa7	00 	. 
	ld bc,00000h		;5fa8	01 00 00 	. . . 
	inc l			;5fab	2c 	, 
l5fach:
	jr nc,l5fbch		;5fac	30 0e 	0 . 
	nop			;5fae	00 	. 
	nop			;5faf	00 	. 
	nop			;5fb0	00 	. 
	nop			;5fb1	00 	. 
	nop			;5fb2	00 	. 
	inc l			;5fb3	2c 	, 
	ld sp,0000eh		;5fb4	31 0e 00 	1 . . 
	nop			;5fb7	00 	. 
	ld bc,00000h		;5fb8	01 00 00 	. . . 
	inc l			;5fbb	2c 	, 
l5fbch:
	ld sp,03538h		;5fbc	31 38 35 	1 8 5 
	ld c,000h		;5fbf	0e 00 	. . 
	nop			;5fc1	00 	. 
	cp c			;5fc2	b9 	. 
	nop			;5fc3	00 	. 
	nop			;5fc4	00 	. 
	inc l			;5fc5	2c 	, 
	inc (hl)			;5fc6	34 	4 
	ld c,000h		;5fc7	0e 00 	. . 
	nop			;5fc9	00 	. 
	inc b			;5fca	04 	. 
	nop			;5fcb	00 	. 
	nop			;5fcc	00 	. 
	inc l			;5fcd	2c 	, 
	jr nc,l5fdeh		;5fce	30 0e 	0 . 
	nop			;5fd0	00 	. 
	nop			;5fd1	00 	. 
	nop			;5fd2	00 	. 
	nop			;5fd3	00 	. 
	nop			;5fd4	00 	. 
	inc l			;5fd5	2c 	, 
	jr nc,l5fe6h		;5fd6	30 0e 	0 . 
	nop			;5fd8	00 	. 
	nop			;5fd9	00 	. 
	nop			;5fda	00 	. 
	nop			;5fdb	00 	. 
	nop			;5fdc	00 	. 
	inc l			;5fdd	2c 	, 
l5fdeh:
	jr nc,l5feeh		;5fde	30 0e 	0 . 
	nop			;5fe0	00 	. 
	nop			;5fe1	00 	. 
	nop			;5fe2	00 	. 
	nop			;5fe3	00 	. 
	nop			;5fe4	00 	. 
	inc l			;5fe5	2c 	, 
l5fe6h:
	jr nc,$+16		;5fe6	30 0e 	0 . 
	nop			;5fe8	00 	. 
	nop			;5fe9	00 	. 
	nop			;5fea	00 	. 
	nop			;5feb	00 	. 
	nop			;5fec	00 	. 
	dec c			;5fed	0d 	. 
l5feeh:
	nop			;5fee	00 	. 
	ld a,b			;5fef	78 	x 
	add a,(hl)			;5ff0	86 	. 
	nop			;5ff1	00 	. 
	call po,0312dh		;5ff2	e4 2d 31 	. - 1 
	ld c,000h		;5ff5	0e 00 	. . 
	nop			;5ff7	00 	. 
	ld bc,00000h		;5ff8	01 00 00 	. . . 
	inc l			;5ffb	2c 	, 
	dec l			;5ffc	2d 	- 
	ld sp,0000eh		;5ffd	31 0e 00 	1 . . 
	nop			;6000	00 	. 
	ld bc,00000h		;6001	01 00 00 	. . . 
	inc l			;6004	2c 	, 
	dec l			;6005	2d 	- 
	ld sp,0000eh		;6006	31 0e 00 	1 . . 
	nop			;6009	00 	. 
	ld bc,00000h		;600a	01 00 00 	. . . 
	inc l			;600d	2c 	, 
	dec l			;600e	2d 	- 
	ld sp,0000eh		;600f	31 0e 00 	1 . . 
	nop			;6012	00 	. 
	ld bc,00000h		;6013	01 00 00 	. . . 
	inc l			;6016	2c 	, 
	jr nc,l6027h		;6017	30 0e 	0 . 
	nop			;6019	00 	. 
	nop			;601a	00 	. 
	nop			;601b	00 	. 
	nop			;601c	00 	. 
	nop			;601d	00 	. 
	inc l			;601e	2c 	, 
	jr nc,l602fh		;601f	30 0e 	0 . 
	nop			;6021	00 	. 
	nop			;6022	00 	. 
	nop			;6023	00 	. 
	nop			;6024	00 	. 
	nop			;6025	00 	. 
	inc l			;6026	2c 	, 
l6027h:
	inc (hl)			;6027	34 	4 
	ld c,000h		;6028	0e 00 	. . 
	nop			;602a	00 	. 
	inc b			;602b	04 	. 
	nop			;602c	00 	. 
	nop			;602d	00 	. 
	inc l			;602e	2c 	, 
l602fh:
	ld sp,00e37h		;602f	31 37 0e 	1 7 . 
	nop			;6032	00 	. 
	nop			;6033	00 	. 
	ld de,00000h		;6034	11 00 00 	. . . 
	inc l			;6037	2c 	, 
	inc sp			;6038	33 	3 
	ld c,000h		;6039	0e 00 	. . 
	nop			;603b	00 	. 
	inc bc			;603c	03 	. 
	nop			;603d	00 	. 
	nop			;603e	00 	. 
	inc l			;603f	2c 	, 
	jr nc,l6050h		;6040	30 0e 	0 . 
	nop			;6042	00 	. 
	nop			;6043	00 	. 
	nop			;6044	00 	. 
	nop			;6045	00 	. 
	nop			;6046	00 	. 
	inc l			;6047	2c 	, 
	jr nc,l6058h		;6048	30 0e 	0 . 
	nop			;604a	00 	. 
	nop			;604b	00 	. 
	nop			;604c	00 	. 
	nop			;604d	00 	. 
	nop			;604e	00 	. 
	inc l			;604f	2c 	, 
l6050h:
	jr nc,l6060h		;6050	30 0e 	0 . 
	nop			;6052	00 	. 
	nop			;6053	00 	. 
	nop			;6054	00 	. 
	nop			;6055	00 	. 
	nop			;6056	00 	. 
	inc l			;6057	2c 	, 
l6058h:
	jr nc,l6068h		;6058	30 0e 	0 . 
	nop			;605a	00 	. 
	nop			;605b	00 	. 
	nop			;605c	00 	. 
	nop			;605d	00 	. 
	nop			;605e	00 	. 
	inc l			;605f	2c 	, 
l6060h:
	jr nc,l6070h		;6060	30 0e 	0 . 
	nop			;6062	00 	. 
	nop			;6063	00 	. 
	nop			;6064	00 	. 
	nop			;6065	00 	. 
	nop			;6066	00 	. 
	inc l			;6067	2c 	, 
l6068h:
	jr nc,l6078h		;6068	30 0e 	0 . 
	nop			;606a	00 	. 
	nop			;606b	00 	. 
	nop			;606c	00 	. 
	nop			;606d	00 	. 
	nop			;606e	00 	. 
	inc l			;606f	2c 	, 
l6070h:
	jr nc,l6080h		;6070	30 0e 	0 . 
	nop			;6072	00 	. 
	nop			;6073	00 	. 
	nop			;6074	00 	. 
	nop			;6075	00 	. 
	nop			;6076	00 	. 
	dec c			;6077	0d 	. 
l6078h:
	nop			;6078	00 	. 
	add a,d			;6079	82 	. 
	add a,l			;607a	85 	. 
	nop			;607b	00 	. 
	call po,00e30h		;607c	e4 30 0e 	. 0 . 
	nop			;607f	00 	. 
l6080h:
	nop			;6080	00 	. 
	nop			;6081	00 	. 
	nop			;6082	00 	. 
	nop			;6083	00 	. 
	inc l			;6084	2c 	, 
	jr nc,l6095h		;6085	30 0e 	0 . 
	nop			;6087	00 	. 
	nop			;6088	00 	. 
	nop			;6089	00 	. 
	nop			;608a	00 	. 
	nop			;608b	00 	. 
	inc l			;608c	2c 	, 
	jr nc,l609dh		;608d	30 0e 	0 . 
	nop			;608f	00 	. 
	nop			;6090	00 	. 
	nop			;6091	00 	. 
	nop			;6092	00 	. 
	nop			;6093	00 	. 
	inc l			;6094	2c 	, 
l6095h:
	ld sp,03430h		;6095	31 30 34 	1 0 4 
	ld c,000h		;6098	0e 00 	. . 
	nop			;609a	00 	. 
	ld l,b			;609b	68 	h 
	nop			;609c	00 	. 
l609dh:
	nop			;609d	00 	. 
	inc l			;609e	2c 	, 
	jr nc,l60afh		;609f	30 0e 	0 . 
	nop			;60a1	00 	. 
	nop			;60a2	00 	. 
	nop			;60a3	00 	. 
	nop			;60a4	00 	. 
	nop			;60a5	00 	. 
	inc l			;60a6	2c 	, 
	jr nc,l60b7h		;60a7	30 0e 	0 . 
	nop			;60a9	00 	. 
	nop			;60aa	00 	. 
	nop			;60ab	00 	. 
	nop			;60ac	00 	. 
	nop			;60ad	00 	. 
	inc l			;60ae	2c 	, 
l60afh:
	jr nc,l60bfh		;60af	30 0e 	0 . 
	nop			;60b1	00 	. 
	nop			;60b2	00 	. 
	nop			;60b3	00 	. 
	nop			;60b4	00 	. 
	nop			;60b5	00 	. 
	inc l			;60b6	2c 	, 
l60b7h:
	ld sp,00e36h		;60b7	31 36 0e 	1 6 . 
	nop			;60ba	00 	. 
	nop			;60bb	00 	. 
	djnz l60beh		;60bc	10 00 	. . 
l60beh:
	nop			;60be	00 	. 
l60bfh:
	inc l			;60bf	2c 	, 
	jr nc,l60d0h		;60c0	30 0e 	0 . 
	nop			;60c2	00 	. 
	nop			;60c3	00 	. 
	nop			;60c4	00 	. 
	nop			;60c5	00 	. 
	nop			;60c6	00 	. 
	inc l			;60c7	2c 	, 
	ld sp,0000eh		;60c8	31 0e 00 	1 . . 
	nop			;60cb	00 	. 
	ld bc,00000h		;60cc	01 00 00 	. . . 
	inc l			;60cf	2c 	, 
l60d0h:
	jr nc,l60e0h		;60d0	30 0e 	0 . 
	nop			;60d2	00 	. 
	nop			;60d3	00 	. 
	nop			;60d4	00 	. 
	nop			;60d5	00 	. 
	nop			;60d6	00 	. 
	inc l			;60d7	2c 	, 
	ld (hl),034h		;60d8	36 34 	6 4 
	ld c,000h		;60da	0e 00 	. . 
	nop			;60dc	00 	. 
	ld b,b			;60dd	40 	@ 
	nop			;60de	00 	. 
	nop			;60df	00 	. 
l60e0h:
	inc l			;60e0	2c 	, 
	jr nc,l60f1h		;60e1	30 0e 	0 . 
	nop			;60e3	00 	. 
	nop			;60e4	00 	. 
	nop			;60e5	00 	. 
	nop			;60e6	00 	. 
	nop			;60e7	00 	. 
	inc l			;60e8	2c 	, 
	jr nc,l60f9h		;60e9	30 0e 	0 . 
	nop			;60eb	00 	. 
	nop			;60ec	00 	. 
	nop			;60ed	00 	. 
	nop			;60ee	00 	. 
	nop			;60ef	00 	. 
	inc l			;60f0	2c 	, 
l60f1h:
	jr nc,l6101h		;60f1	30 0e 	0 . 
	nop			;60f3	00 	. 
	nop			;60f4	00 	. 
	nop			;60f5	00 	. 
	nop			;60f6	00 	. 
	nop			;60f7	00 	. 
	inc l			;60f8	2c 	, 
l60f9h:
	jr nc,$+16		;60f9	30 0e 	0 . 
	nop			;60fb	00 	. 
	nop			;60fc	00 	. 
	nop			;60fd	00 	. 
	nop			;60fe	00 	. 
	nop			;60ff	00 	. 
	dec c			;6100	0d 	. 
l6101h:
	nop			;6101	00 	. 
	adc a,h			;6102	8c 	. 
	adc a,e			;6103	8b 	. 
	nop			;6104	00 	. 
	call po,0312dh		;6105	e4 2d 31 	. - 1 
	ld c,000h		;6108	0e 00 	. . 
	nop			;610a	00 	. 
	ld bc,00000h		;610b	01 00 00 	. . . 
	inc l			;610e	2c 	, 
	dec l			;610f	2d 	- 
	ld sp,0000eh		;6110	31 0e 00 	1 . . 
	nop			;6113	00 	. 
	ld bc,00000h		;6114	01 00 00 	. . . 
	inc l			;6117	2c 	, 
	dec l			;6118	2d 	- 
	ld sp,0000eh		;6119	31 0e 00 	1 . . 
	nop			;611c	00 	. 
	ld bc,00000h		;611d	01 00 00 	. . . 
	inc l			;6120	2c 	, 
	ld (03834h),a		;6121	32 34 38 	2 4 8 
	ld c,000h		;6124	0e 00 	. . 
	nop			;6126	00 	. 
	ret m			;6127	f8 	. 
	nop			;6128	00 	. 
	nop			;6129	00 	. 
	inc l			;612a	2c 	, 
	jr nc,l613bh		;612b	30 0e 	0 . 
	nop			;612d	00 	. 
	nop			;612e	00 	. 
	nop			;612f	00 	. 
	nop			;6130	00 	. 
	nop			;6131	00 	. 
	inc l			;6132	2c 	, 
	jr nc,l6143h		;6133	30 0e 	0 . 
	nop			;6135	00 	. 
	nop			;6136	00 	. 
	nop			;6137	00 	. 
	nop			;6138	00 	. 
	nop			;6139	00 	. 
	inc l			;613a	2c 	, 
l613bh:
	jr nc,l614bh		;613b	30 0e 	0 . 
	nop			;613d	00 	. 
	nop			;613e	00 	. 
	nop			;613f	00 	. 
	nop			;6140	00 	. 
	nop			;6141	00 	. 
	inc l			;6142	2c 	, 
l6143h:
	inc (hl)			;6143	34 	4 
	ld c,000h		;6144	0e 00 	. . 
	nop			;6146	00 	. 
	inc b			;6147	04 	. 
	nop			;6148	00 	. 
	nop			;6149	00 	. 
	inc l			;614a	2c 	, 
l614bh:
	jr nc,l615bh		;614b	30 0e 	0 . 
	nop			;614d	00 	. 
	nop			;614e	00 	. 
	nop			;614f	00 	. 
	nop			;6150	00 	. 
	nop			;6151	00 	. 
	inc l			;6152	2c 	, 
l6153h:
	ld sp,0000eh		;6153	31 0e 00 	1 . . 
	nop			;6156	00 	. 
	ld bc,00000h		;6157	01 00 00 	. . . 
	inc l			;615a	2c 	, 
l615bh:
	ld sp,03638h		;615b	31 38 36 	1 8 6 
	ld c,000h		;615e	0e 00 	. . 
	nop			;6160	00 	. 
	cp d			;6161	ba 	. 
	nop			;6162	00 	. 
	nop			;6163	00 	. 
	inc l			;6164	2c 	, 
	ld sp,03836h		;6165	31 36 38 	1 6 8 
	ld c,000h		;6168	0e 00 	. . 
	nop			;616a	00 	. 
	xor b			;616b	a8 	. 
	nop			;616c	00 	. 
	nop			;616d	00 	. 
	inc l			;616e	2c 	, 
	jr nc,l617fh		;616f	30 0e 	0 . 
	nop			;6171	00 	. 
	nop			;6172	00 	. 
	nop			;6173	00 	. 
	nop			;6174	00 	. 
	nop			;6175	00 	. 
	inc l			;6176	2c 	, 
	ld (00e30h),a		;6177	32 30 0e 	2 0 . 
	nop			;617a	00 	. 
	nop			;617b	00 	. 
	inc d			;617c	14 	. 
	nop			;617d	00 	. 
	nop			;617e	00 	. 
l617fh:
	inc l			;617f	2c 	, 
	ld sp,0000eh		;6180	31 0e 00 	1 . . 
	nop			;6183	00 	. 
	ld bc,00000h		;6184	01 00 00 	. . . 
	inc l			;6187	2c 	, 
	jr nc,$+16		;6188	30 0e 	0 . 
	nop			;618a	00 	. 
	nop			;618b	00 	. 
	nop			;618c	00 	. 
	nop			;618d	00 	. 
	nop			;618e	00 	. 
	dec c			;618f	0d 	. 
	nop			;6190	00 	. 
	sub (hl)			;6191	96 	. 
	adc a,d			;6192	8a 	. 
	nop			;6193	00 	. 
	call po,0312dh		;6194	e4 2d 31 	. - 1 
	ld c,000h		;6197	0e 00 	. . 
	nop			;6199	00 	. 
	ld bc,00000h		;619a	01 00 00 	. . . 
	inc l			;619d	2c 	, 
	dec l			;619e	2d 	- 
	ld sp,0000eh		;619f	31 0e 00 	1 . . 
	nop			;61a2	00 	. 
	ld bc,00000h		;61a3	01 00 00 	. . . 
	inc l			;61a6	2c 	, 
	dec l			;61a7	2d 	- 
	ld sp,0000eh		;61a8	31 0e 00 	1 . . 
	nop			;61ab	00 	. 
	ld bc,00000h		;61ac	01 00 00 	. . . 
	inc l			;61af	2c 	, 
	ld (03834h),a		;61b0	32 34 38 	2 4 8 
	ld c,000h		;61b3	0e 00 	. . 
	nop			;61b5	00 	. 
	ret m			;61b6	f8 	. 
	nop			;61b7	00 	. 
	nop			;61b8	00 	. 
	inc l			;61b9	2c 	, 
	jr nc,l61cah		;61ba	30 0e 	0 . 
	nop			;61bc	00 	. 
	nop			;61bd	00 	. 
	nop			;61be	00 	. 
	nop			;61bf	00 	. 
	nop			;61c0	00 	. 
	inc l			;61c1	2c 	, 
	jr nc,l61d2h		;61c2	30 0e 	0 . 
	nop			;61c4	00 	. 
	nop			;61c5	00 	. 
	nop			;61c6	00 	. 
	nop			;61c7	00 	. 
	nop			;61c8	00 	. 
	inc l			;61c9	2c 	, 
l61cah:
	jr nc,l61dah		;61ca	30 0e 	0 . 
	nop			;61cc	00 	. 
	nop			;61cd	00 	. 
	nop			;61ce	00 	. 
	nop			;61cf	00 	. 
	nop			;61d0	00 	. 
	inc l			;61d1	2c 	, 
l61d2h:
	inc (hl)			;61d2	34 	4 
	ld c,000h		;61d3	0e 00 	. . 
	nop			;61d5	00 	. 
	inc b			;61d6	04 	. 
	nop			;61d7	00 	. 
	nop			;61d8	00 	. 
	inc l			;61d9	2c 	, 
l61dah:
	jr nc,l61eah		;61da	30 0e 	0 . 
	nop			;61dc	00 	. 
	nop			;61dd	00 	. 
	nop			;61de	00 	. 
	nop			;61df	00 	. 
	nop			;61e0	00 	. 
	inc l			;61e1	2c 	, 
	ld sp,0000eh		;61e2	31 0e 00 	1 . . 
	nop			;61e5	00 	. 
	ld bc,00000h		;61e6	01 00 00 	. . . 
	inc l			;61e9	2c 	, 
l61eah:
	ld sp,03438h		;61ea	31 38 34 	1 8 4 
	ld c,000h		;61ed	0e 00 	. . 
	nop			;61ef	00 	. 
	cp b			;61f0	b8 	. 
	nop			;61f1	00 	. 
	nop			;61f2	00 	. 
	inc l			;61f3	2c 	, 
	ld sp,03836h		;61f4	31 36 38 	1 6 8 
	ld c,000h		;61f7	0e 00 	. . 
	nop			;61f9	00 	. 
	xor b			;61fa	a8 	. 
	nop			;61fb	00 	. 
	nop			;61fc	00 	. 
	inc l			;61fd	2c 	, 
	jr nc,l620eh		;61fe	30 0e 	0 . 
	nop			;6200	00 	. 
	nop			;6201	00 	. 
	nop			;6202	00 	. 
	nop			;6203	00 	. 
	nop			;6204	00 	. 
	inc l			;6205	2c 	, 
	ld (0000eh),a		;6206	32 0e 00 	2 . . 
	nop			;6209	00 	. 
	ld (bc),a			;620a	02 	. 
	nop			;620b	00 	. 
	nop			;620c	00 	. 
	inc l			;620d	2c 	, 
l620eh:
	inc (hl)			;620e	34 	4 
	ld c,000h		;620f	0e 00 	. . 
	nop			;6211	00 	. 
	inc b			;6212	04 	. 
	nop			;6213	00 	. 
	nop			;6214	00 	. 
	inc l			;6215	2c 	, 
	jr nc,$+16		;6216	30 0e 	0 . 
	nop			;6218	00 	. 
	nop			;6219	00 	. 
	nop			;621a	00 	. 
	nop			;621b	00 	. 
	nop			;621c	00 	. 
	dec c			;621d	0d 	. 
	nop			;621e	00 	. 
	and b			;621f	a0 	. 
	adc a,d			;6220	8a 	. 
	nop			;6221	00 	. 
	call po,0312dh		;6222	e4 2d 31 	. - 1 
	ld c,000h		;6225	0e 00 	. . 
	nop			;6227	00 	. 
	ld bc,00000h		;6228	01 00 00 	. . . 
	inc l			;622b	2c 	, 
	dec l			;622c	2d 	- 
	ld sp,0000eh		;622d	31 0e 00 	1 . . 
	nop			;6230	00 	. 
	ld bc,00000h		;6231	01 00 00 	. . . 
	inc l			;6234	2c 	, 
	dec l			;6235	2d 	- 
	ld sp,0000eh		;6236	31 0e 00 	1 . . 
	nop			;6239	00 	. 
	ld bc,00000h		;623a	01 00 00 	. . . 
	inc l			;623d	2c 	, 
	ld (03834h),a		;623e	32 34 38 	2 4 8 
	ld c,000h		;6241	0e 00 	. . 
	nop			;6243	00 	. 
	ret m			;6244	f8 	. 
	nop			;6245	00 	. 
	nop			;6246	00 	. 
	inc l			;6247	2c 	, 
	jr nc,l6258h		;6248	30 0e 	0 . 
	nop			;624a	00 	. 
	nop			;624b	00 	. 
	nop			;624c	00 	. 
	nop			;624d	00 	. 
	nop			;624e	00 	. 
	inc l			;624f	2c 	, 
	jr nc,l6260h		;6250	30 0e 	0 . 
	nop			;6252	00 	. 
	nop			;6253	00 	. 
	nop			;6254	00 	. 
	nop			;6255	00 	. 
	nop			;6256	00 	. 
	inc l			;6257	2c 	, 
l6258h:
	jr nc,l6268h		;6258	30 0e 	0 . 
	nop			;625a	00 	. 
	nop			;625b	00 	. 
	nop			;625c	00 	. 
	nop			;625d	00 	. 
	nop			;625e	00 	. 
	inc l			;625f	2c 	, 
l6260h:
	inc (hl)			;6260	34 	4 
	ld c,000h		;6261	0e 00 	. . 
	nop			;6263	00 	. 
	inc b			;6264	04 	. 
	nop			;6265	00 	. 
	nop			;6266	00 	. 
	inc l			;6267	2c 	, 
l6268h:
	jr nc,l6278h		;6268	30 0e 	0 . 
	nop			;626a	00 	. 
	nop			;626b	00 	. 
	nop			;626c	00 	. 
	nop			;626d	00 	. 
	nop			;626e	00 	. 
	inc l			;626f	2c 	, 
	ld sp,0000eh		;6270	31 0e 00 	1 . . 
	nop			;6273	00 	. 
	ld bc,00000h		;6274	01 00 00 	. . . 
	inc l			;6277	2c 	, 
l6278h:
	ld sp,03238h		;6278	31 38 32 	1 8 2 
	ld c,000h		;627b	0e 00 	. . 
	nop			;627d	00 	. 
	or (hl)			;627e	b6 	. 
	nop			;627f	00 	. 
	nop			;6280	00 	. 
	inc l			;6281	2c 	, 
	ld sp,03836h		;6282	31 36 38 	1 6 8 
	ld c,000h		;6285	0e 00 	. . 
	nop			;6287	00 	. 
	xor b			;6288	a8 	. 
	nop			;6289	00 	. 
	nop			;628a	00 	. 
	inc l			;628b	2c 	, 
	jr nc,l629ch		;628c	30 0e 	0 . 
	nop			;628e	00 	. 
	nop			;628f	00 	. 
	nop			;6290	00 	. 
	nop			;6291	00 	. 
	nop			;6292	00 	. 
	inc l			;6293	2c 	, 
	ld (0000eh),a		;6294	32 0e 00 	2 . . 
	nop			;6297	00 	. 
	ld (bc),a			;6298	02 	. 
	nop			;6299	00 	. 
	nop			;629a	00 	. 
	inc l			;629b	2c 	, 
l629ch:
	inc sp			;629c	33 	3 
	ld c,000h		;629d	0e 00 	. . 
	nop			;629f	00 	. 
	inc bc			;62a0	03 	. 
	nop			;62a1	00 	. 
	nop			;62a2	00 	. 
	inc l			;62a3	2c 	, 
	jr nc,$+16		;62a4	30 0e 	0 . 
	nop			;62a6	00 	. 
	nop			;62a7	00 	. 
	nop			;62a8	00 	. 
	nop			;62a9	00 	. 
	nop			;62aa	00 	. 
	dec c			;62ab	0d 	. 
	nop			;62ac	00 	. 
	xor d			;62ad	aa 	. 
	adc a,d			;62ae	8a 	. 
	nop			;62af	00 	. 
	call po,0312dh		;62b0	e4 2d 31 	. - 1 
	ld c,000h		;62b3	0e 00 	. . 
	nop			;62b5	00 	. 
	ld bc,00000h		;62b6	01 00 00 	. . . 
	inc l			;62b9	2c 	, 
	dec l			;62ba	2d 	- 
	ld sp,0000eh		;62bb	31 0e 00 	1 . . 
	nop			;62be	00 	. 
	ld bc,00000h		;62bf	01 00 00 	. . . 
	inc l			;62c2	2c 	, 
	dec l			;62c3	2d 	- 
	ld sp,0000eh		;62c4	31 0e 00 	1 . . 
	nop			;62c7	00 	. 
	ld bc,00000h		;62c8	01 00 00 	. . . 
	inc l			;62cb	2c 	, 
	ld (03834h),a		;62cc	32 34 38 	2 4 8 
	ld c,000h		;62cf	0e 00 	. . 
	nop			;62d1	00 	. 
	ret m			;62d2	f8 	. 
	nop			;62d3	00 	. 
	nop			;62d4	00 	. 
	inc l			;62d5	2c 	, 
	jr nc,l62e6h		;62d6	30 0e 	0 . 
	nop			;62d8	00 	. 
	nop			;62d9	00 	. 
	nop			;62da	00 	. 
	nop			;62db	00 	. 
	nop			;62dc	00 	. 
	inc l			;62dd	2c 	, 
	jr nc,l62eeh		;62de	30 0e 	0 . 
	nop			;62e0	00 	. 
	nop			;62e1	00 	. 
	nop			;62e2	00 	. 
	nop			;62e3	00 	. 
	nop			;62e4	00 	. 
	inc l			;62e5	2c 	, 
l62e6h:
	jr nc,l62f6h		;62e6	30 0e 	0 . 
	nop			;62e8	00 	. 
	nop			;62e9	00 	. 
	nop			;62ea	00 	. 
	nop			;62eb	00 	. 
	nop			;62ec	00 	. 
	inc l			;62ed	2c 	, 
l62eeh:
	inc (hl)			;62ee	34 	4 
	ld c,000h		;62ef	0e 00 	. . 
	nop			;62f1	00 	. 
	inc b			;62f2	04 	. 
	nop			;62f3	00 	. 
	nop			;62f4	00 	. 
	inc l			;62f5	2c 	, 
l62f6h:
	jr nc,l6306h		;62f6	30 0e 	0 . 
	nop			;62f8	00 	. 
	nop			;62f9	00 	. 
	nop			;62fa	00 	. 
	nop			;62fb	00 	. 
	nop			;62fc	00 	. 
	inc l			;62fd	2c 	, 
	ld sp,0000eh		;62fe	31 0e 00 	1 . . 
	nop			;6301	00 	. 
	ld bc,00000h		;6302	01 00 00 	. . . 
	inc l			;6305	2c 	, 
l6306h:
	ld sp,03038h		;6306	31 38 30 	1 8 0 
	ld c,000h		;6309	0e 00 	. . 
	nop			;630b	00 	. 
	or h			;630c	b4 	. 
	nop			;630d	00 	. 
	nop			;630e	00 	. 
	inc l			;630f	2c 	, 
	ld sp,03836h		;6310	31 36 38 	1 6 8 
	ld c,000h		;6313	0e 00 	. . 
	nop			;6315	00 	. 
	xor b			;6316	a8 	. 
	nop			;6317	00 	. 
	nop			;6318	00 	. 
	inc l			;6319	2c 	, 
	jr nc,l632ah		;631a	30 0e 	0 . 
	nop			;631c	00 	. 
	nop			;631d	00 	. 
	nop			;631e	00 	. 
	nop			;631f	00 	. 
	nop			;6320	00 	. 
	inc l			;6321	2c 	, 
	ld (0000eh),a		;6322	32 0e 00 	2 . . 
	nop			;6325	00 	. 
	ld (bc),a			;6326	02 	. 
	nop			;6327	00 	. 
	nop			;6328	00 	. 
	inc l			;6329	2c 	, 
l632ah:
	ld (0000eh),a		;632a	32 0e 00 	2 . . 
	nop			;632d	00 	. 
	ld (bc),a			;632e	02 	. 
	nop			;632f	00 	. 
	nop			;6330	00 	. 
	inc l			;6331	2c 	, 
	jr nc,$+16		;6332	30 0e 	0 . 
	nop			;6334	00 	. 
	nop			;6335	00 	. 
	nop			;6336	00 	. 
	nop			;6337	00 	. 
	nop			;6338	00 	. 
	dec c			;6339	0d 	. 
	nop			;633a	00 	. 
	or h			;633b	b4 	. 
	adc a,d			;633c	8a 	. 
	nop			;633d	00 	. 
	call po,0312dh		;633e	e4 2d 31 	. - 1 
l6341h:
	ld c,000h		;6341	0e 00 	. . 
	nop			;6343	00 	. 
	ld bc,00000h		;6344	01 00 00 	. . . 
	inc l			;6347	2c 	, 
	dec l			;6348	2d 	- 
	ld sp,0000eh		;6349	31 0e 00 	1 . . 
	nop			;634c	00 	. 
	ld bc,00000h		;634d	01 00 00 	. . . 
	inc l			;6350	2c 	, 
	dec l			;6351	2d 	- 
	ld sp,0000eh		;6352	31 0e 00 	1 . . 
	nop			;6355	00 	. 
	ld bc,00000h		;6356	01 00 00 	. . . 
	inc l			;6359	2c 	, 
	ld (03834h),a		;635a	32 34 38 	2 4 8 
	ld c,000h		;635d	0e 00 	. . 
	nop			;635f	00 	. 
	ret m			;6360	f8 	. 
	nop			;6361	00 	. 
	nop			;6362	00 	. 
	inc l			;6363	2c 	, 
	jr nc,l6374h		;6364	30 0e 	0 . 
	nop			;6366	00 	. 
	nop			;6367	00 	. 
	nop			;6368	00 	. 
	nop			;6369	00 	. 
	nop			;636a	00 	. 
	inc l			;636b	2c 	, 
	jr nc,l637ch		;636c	30 0e 	0 . 
	nop			;636e	00 	. 
	nop			;636f	00 	. 
	nop			;6370	00 	. 
	nop			;6371	00 	. 
	nop			;6372	00 	. 
	inc l			;6373	2c 	, 
l6374h:
	jr nc,l6384h		;6374	30 0e 	0 . 
	nop			;6376	00 	. 
	nop			;6377	00 	. 
	nop			;6378	00 	. 
	nop			;6379	00 	. 
	nop			;637a	00 	. 
	inc l			;637b	2c 	, 
l637ch:
	inc (hl)			;637c	34 	4 
	ld c,000h		;637d	0e 00 	. . 
	nop			;637f	00 	. 
	inc b			;6380	04 	. 
	nop			;6381	00 	. 
	nop			;6382	00 	. 
	inc l			;6383	2c 	, 
l6384h:
	jr nc,l6394h		;6384	30 0e 	0 . 
	nop			;6386	00 	. 
	nop			;6387	00 	. 
	nop			;6388	00 	. 
	nop			;6389	00 	. 
	nop			;638a	00 	. 
	inc l			;638b	2c 	, 
	ld sp,0000eh		;638c	31 0e 00 	1 . . 
	nop			;638f	00 	. 
	ld bc,00000h		;6390	01 00 00 	. . . 
	inc l			;6393	2c 	, 
l6394h:
	ld sp,03837h		;6394	31 37 38 	1 7 8 
	ld c,000h		;6397	0e 00 	. . 
	nop			;6399	00 	. 
	or d			;639a	b2 	. 
	nop			;639b	00 	. 
	nop			;639c	00 	. 
	inc l			;639d	2c 	, 
	ld sp,03836h		;639e	31 36 38 	1 6 8 
	ld c,000h		;63a1	0e 00 	. . 
	nop			;63a3	00 	. 
	xor b			;63a4	a8 	. 
	nop			;63a5	00 	. 
	nop			;63a6	00 	. 
	inc l			;63a7	2c 	, 
	jr nc,l63b8h		;63a8	30 0e 	0 . 
	nop			;63aa	00 	. 
	nop			;63ab	00 	. 
	nop			;63ac	00 	. 
	nop			;63ad	00 	. 
	nop			;63ae	00 	. 
	inc l			;63af	2c 	, 
	ld (0000eh),a		;63b0	32 0e 00 	2 . . 
	nop			;63b3	00 	. 
	ld (bc),a			;63b4	02 	. 
	nop			;63b5	00 	. 
	nop			;63b6	00 	. 
	inc l			;63b7	2c 	, 
l63b8h:
	ld sp,0000eh		;63b8	31 0e 00 	1 . . 
	nop			;63bb	00 	. 
	ld bc,00000h		;63bc	01 00 00 	. . . 
	inc l			;63bf	2c 	, 
	jr nc,$+16		;63c0	30 0e 	0 . 
	nop			;63c2	00 	. 
	nop			;63c3	00 	. 
	nop			;63c4	00 	. 
	nop			;63c5	00 	. 
	nop			;63c6	00 	. 
	dec c			;63c7	0d 	. 
	nop			;63c8	00 	. 
	cp (hl)			;63c9	be 	. 
	ld b,d			;63ca	42 	B 
	nop			;63cb	00 	. 
	call p,03634h		;63cc	f4 34 36 	. 4 6 
	ld (03538h),a		;63cf	32 38 35 	2 8 5 
	ld c,000h		;63d2	0e 00 	. . 
	nop			;63d4	00 	. 
	call 000b4h		;63d5	cd b4 00 	. . . 
	inc l			;63d8	2c 	, 
	ld (hl),e			;63d9	73 	s 
	ld (hl),b			;63da	70 	p 
	ld a,(034f4h)		;63db	3a f4 34 	: . 4 
l63deh:
	ld (hl),033h		;63de	36 33 	6 3 
	jr nc,l6413h		;63e0	30 31 	0 1 
	ld c,000h		;63e2	0e 00 	. . 
	nop			;63e4	00 	. 
	defb 0ddh,0b4h	;or ixh		;63e5	dd b4 	. . 
	nop			;63e7	00 	. 
	inc l			;63e8	2c 	, 
	ld (hl),e			;63e9	73 	s 
l63eah:
	ld (hl),b			;63ea	70 	p 
	ld a,(034f4h)		;63eb	3a f4 34 	: . 4 
	ld (hl),033h		;63ee	36 33 	6 3 
	ld sp,00e37h		;63f0	31 37 0e 	1 7 . 
	nop			;63f3	00 	. 
	nop			;63f4	00 	. 
	defb 0edh;next byte illegal after ed		;63f5	ed 	. 
	or h			;63f6	b4 	. 
	nop			;63f7	00 	. 
	inc l			;63f8	2c 	, 
	ld (hl),e			;63f9	73 	s 
	ld (hl),b			;63fa	70 	p 
	ld a,(034f4h)		;63fb	3a f4 34 	: . 4 
	ld (hl),033h		;63fe	36 33 	6 3 
	inc sp			;6400	33 	3 
	inc sp			;6401	33 	3 
	ld c,000h		;6402	0e 00 	. . 
	nop			;6404	00 	. 
	defb 0fdh,0b4h	;or iyh		;6405	fd b4 	. . 
	nop			;6407	00 	. 
	inc l			;6408	2c 	, 
	ld (hl),e			;6409	73 	s 
	ld (hl),b			;640a	70 	p 
	ld a,(00dfeh)		;640b	3a fe 0d 	: . . 
	nop			;640e	00 	. 
	ret z			;640f	c8 	. 
	add hl,sp			;6410	39 	9 
	nop			;6411	00 	. 
	push hl			;6412	e5 	. 
l6413h:
	ld (03030h),a		;6413	32 30 30 	2 0 0 
	ld c,000h		;6416	0e 00 	. . 
	nop			;6418	00 	. 
	ret z			;6419	c8 	. 
	nop			;641a	00 	. 
	nop			;641b	00 	. 
	ld a,(l69ebh)		;641c	3a eb 69 	: . i 
	dec a			;641f	3d 	= 
	inc (hl)			;6420	34 	4 
	ld (hl),031h		;6421	36 31 	6 1 
	ld sp,00e32h		;6423	31 32 0e 	1 2 . 
	nop			;6426	00 	. 
	nop			;6427	00 	. 
	jr nz,l63deh		;6428	20 b4 	  . 
	nop			;642a	00 	. 
	call z,03634h		;642b	cc 34 36 	. 4 6 
	ld sp,03633h		;642e	31 33 36 	1 3 6 
	ld c,000h		;6431	0e 00 	. . 
	nop			;6433	00 	. 
	jr c,l63eah		;6434	38 b4 	8 . 
	nop			;6436	00 	. 
	ld a,(070e3h)		;6437	3a e3 70 	: . p 
	ld a,(l70fah)		;643a	3a fa 70 	: . p 
	ret z			;643d	c8 	. 
	jr nc,$+16		;643e	30 0e 	0 . 
	nop			;6440	00 	. 
	nop			;6441	00 	. 
	nop			;6442	00 	. 
	nop			;6443	00 	. 
	nop			;6444	00 	. 
	set 6,h		;6445	cb f4 	. . 
	ld l,c			;6447	69 	i 
	inc l			;6448	2c 	, 
	ld (hl),b			;6449	70 	p 
	dec c			;644a	0d 	. 
	nop			;644b	00 	. 
	call 00003h		;644c	cd 03 00 	. . . 
	di			;644f	f3 	. 
	ld l,c			;6450	69 	i 
	dec c			;6451	0d 	. 
	nop			;6452	00 	. 
	jp nc,00075h		;6453	d2 75 00 	. u . 
	call po,03831h		;6456	e4 31 38 	. 1 8 
	dec (hl)			;6459	35 	5 
	ld c,000h		;645a	0e 00 	. . 
	nop			;645c	00 	. 
	cp c			;645d	b9 	. 
	nop			;645e	00 	. 
	nop			;645f	00 	. 
	inc l			;6460	2c 	, 
	ld (03733h),a		;6461	32 33 37 	2 3 7 
	ld c,000h		;6464	0e 00 	. . 
	nop			;6466	00 	. 
	defb 0edh;next byte illegal after ed		;6467	ed 	. 
	nop			;6468	00 	. 
	nop			;6469	00 	. 
	inc l			;646a	2c 	, 
	jr nc,l647bh		;646b	30 0e 	0 . 
	nop			;646d	00 	. 
	nop			;646e	00 	. 
	nop			;646f	00 	. 
	nop			;6470	00 	. 
	nop			;6471	00 	. 
	inc l			;6472	2c 	, 
	ld sp,0000eh		;6473	31 0e 00 	1 . . 
	nop			;6476	00 	. 
	ld bc,00000h		;6477	01 00 00 	. . . 
	inc l			;647a	2c 	, 
l647bh:
	ld sp,0000eh		;647b	31 0e 00 	1 . . 
	nop			;647e	00 	. 
	ld bc,00000h		;647f	01 00 00 	. . . 
	inc l			;6482	2c 	, 
	ld sp,0000eh		;6483	31 0e 00 	1 . . 
	nop			;6486	00 	. 
	ld bc,00000h		;6487	01 00 00 	. . . 
	inc l			;648a	2c 	, 
	ld sp,0000eh		;648b	31 0e 00 	1 . . 
	nop			;648e	00 	. 
	ld bc,00000h		;648f	01 00 00 	. . . 
	inc l			;6492	2c 	, 
	ld sp,0000eh		;6493	31 0e 00 	1 . . 
	nop			;6496	00 	. 
	ld bc,00000h		;6497	01 00 00 	. . . 
	inc l			;649a	2c 	, 
	ld sp,0000eh		;649b	31 0e 00 	1 . . 
	nop			;649e	00 	. 
	ld bc,00000h		;649f	01 00 00 	. . . 
	inc l			;64a2	2c 	, 
	ld sp,0000eh		;64a3	31 0e 00 	1 . . 
	nop			;64a6	00 	. 
	ld bc,00000h		;64a7	01 00 00 	. . . 
	inc l			;64aa	2c 	, 
	ld sp,0000eh		;64ab	31 0e 00 	1 . . 
	nop			;64ae	00 	. 
	ld bc,00000h		;64af	01 00 00 	. . . 
	inc l			;64b2	2c 	, 
	ld sp,0000eh		;64b3	31 0e 00 	1 . . 
	nop			;64b6	00 	. 
	ld bc,00000h		;64b7	01 00 00 	. . . 
	inc l			;64ba	2c 	, 
	jr nc,l64cbh		;64bb	30 0e 	0 . 
	nop			;64bd	00 	. 
	nop			;64be	00 	. 
	nop			;64bf	00 	. 
	nop			;64c0	00 	. 
	nop			;64c1	00 	. 
	inc l			;64c2	2c 	, 
	jr nc,l64d3h		;64c3	30 0e 	0 . 
	nop			;64c5	00 	. 
	nop			;64c6	00 	. 
	nop			;64c7	00 	. 
	nop			;64c8	00 	. 
	nop			;64c9	00 	. 
	dec c			;64ca	0d 	. 
l64cbh:
	nop			;64cb	00 	. 
	call c,0005eh		;64cc	dc 5e 00 	. ^ . 
	call po,00e30h		;64cf	e4 30 0e 	. 0 . 
	nop			;64d2	00 	. 
l64d3h:
	nop			;64d3	00 	. 
	nop			;64d4	00 	. 
	nop			;64d5	00 	. 
	nop			;64d6	00 	. 
	inc l			;64d7	2c 	, 
	jr nc,l64e8h		;64d8	30 0e 	0 . 
	nop			;64da	00 	. 
	nop			;64db	00 	. 
	nop			;64dc	00 	. 
	nop			;64dd	00 	. 
	nop			;64de	00 	. 
	inc l			;64df	2c 	, 
	ld (00e30h),a		;64e0	32 30 0e 	2 0 . 
	nop			;64e3	00 	. 
	nop			;64e4	00 	. 
	inc d			;64e5	14 	. 
	nop			;64e6	00 	. 
	nop			;64e7	00 	. 
l64e8h:
	inc l			;64e8	2c 	, 
	jr nc,l64f9h		;64e9	30 0e 	0 . 
	nop			;64eb	00 	. 
	nop			;64ec	00 	. 
	nop			;64ed	00 	. 
	nop			;64ee	00 	. 
	nop			;64ef	00 	. 
	inc l			;64f0	2c 	, 
	ld (00e30h),a		;64f1	32 30 0e 	2 0 . 
	nop			;64f4	00 	. 
	nop			;64f5	00 	. 
	inc d			;64f6	14 	. 
	nop			;64f7	00 	. 
	nop			;64f8	00 	. 
l64f9h:
	inc l			;64f9	2c 	, 
	jr nc,l650ah		;64fa	30 0e 	0 . 
	nop			;64fc	00 	. 
	nop			;64fd	00 	. 
	nop			;64fe	00 	. 
l64ffh:
	nop			;64ff	00 	. 
	nop			;6500	00 	. 
	inc l			;6501	2c 	, 
	ld (00e30h),a		;6502	32 30 0e 	2 0 . 
	nop			;6505	00 	. 
	nop			;6506	00 	. 
	inc d			;6507	14 	. 
	nop			;6508	00 	. 
	nop			;6509	00 	. 
l650ah:
	inc l			;650a	2c 	, 
	ld sp,0000eh		;650b	31 0e 00 	1 . . 
	nop			;650e	00 	. 
	ld bc,00000h		;650f	01 00 00 	. . . 
	inc l			;6512	2c 	, 
	dec l			;6513	2d 	- 
	ld sp,0000eh		;6514	31 0e 00 	1 . . 
	nop			;6517	00 	. 
	ld bc,00000h		;6518	01 00 00 	. . . 
	inc l			;651b	2c 	, 
	dec l			;651c	2d 	- 
	ld sp,0000eh		;651d	31 0e 00 	1 . . 
	nop			;6520	00 	. 
	ld bc,00000h		;6521	01 00 00 	. . . 
	inc l			;6524	2c 	, 
	ld sp,0000eh		;6525	31 0e 00 	1 . . 
	nop			;6528	00 	. 
	ld bc,00000h		;6529	01 00 00 	. . . 
	dec c			;652c	0d 	. 
	nop			;652d	00 	. 
	and 002h		;652e	e6 02 	. . 
	nop			;6530	00 	. 
	cp 00dh		;6531	fe 0d 	. . 
	ld bc,l6b2ch		;6533	01 2c 6b 	. , k 
	nop			;6536	00 	. 
	jp c,00e37h		;6537	da 37 0e 	. 7 . 
	nop			;653a	00 	. 
	nop			;653b	00 	. 
	rlca			;653c	07 	. 
	nop			;653d	00 	. 
	nop			;653e	00 	. 
	ld a,(030d9h)		;653f	3a d9 30 	: . 0 
	ld c,000h		;6542	0e 00 	. . 
l6544h:
	nop			;6544	00 	. 
	nop			;6545	00 	. 
	nop			;6546	00 	. 
	nop			;6547	00 	. 
	ld a,(030e7h)		;6548	3a e7 30 	: . 0 
	ld c,000h		;654b	0e 00 	. . 
	nop			;654d	00 	. 
	nop			;654e	00 	. 
	nop			;654f	00 	. 
	nop			;6550	00 	. 
	ld a,(03afbh)		;6551	3a fb 3a 	: . : 
	defb 0edh;next byte illegal after ed		;6554	ed 	. 
	inc sp			;6555	33 	3 
	dec (hl)			;6556	35 	5 
	jr nc,l6567h		;6557	30 0e 	0 . 
	nop			;6559	00 	. 
	nop			;655a	00 	. 
	ld e,(hl)			;655b	5e 	^ 
	ld bc,03a00h		;655c	01 00 3a 	. . : 
	defb 0edh;next byte illegal after ed		;655f	ed 	. 
	inc sp			;6560	33 	3 
	dec (hl)			;6561	35 	5 
	jr nc,$+16		;6562	30 0e 	0 . 
	nop			;6564	00 	. 
	nop			;6565	00 	. 
	ld e,(hl)			;6566	5e 	^ 
l6567h:
	ld bc,03a00h		;6567	01 00 3a 	. . : 
	push af			;656a	f5 	. 
	ld (0228fh),hl		;656b	22 8f 22 	" . " 
	dec sp			;656e	3b 	; 
	xor l			;656f	ad 	. 
	inc sp			;6570	33 	3 
	ld sp,0000eh		;6571	31 0e 00 	1 . . 
	nop			;6574	00 	. 
	rra			;6575	1f 	. 
	nop			;6576	00 	. 
	nop			;6577	00 	. 
	dec sp			;6578	3b 	; 
	ld a,(l69ebh)		;6579	3a eb 69 	: . i 
	dec a			;657c	3d 	= 
	ld sp,0000eh		;657d	31 0e 00 	1 . . 
	nop			;6580	00 	. 
	ld bc,00000h		;6581	01 00 00 	. . . 
	call z,03331h		;6584	cc 31 33 	. 1 3 
	ld c,000h		;6587	0e 00 	. . 
	nop			;6589	00 	. 
	dec c			;658a	0d 	. 
	nop			;658b	00 	. 
	nop			;658c	00 	. 
	ld a,(022f5h)		;658d	3a f5 22 	: . " 
	adc a,a			;6590	8f 	. 
	adc a,a			;6591	8f 	. 
	ld (lad3bh),hl		;6592	22 3b ad 	" ; . 
	inc sp			;6595	33 	3 
	ld sp,0000eh		;6596	31 0e 00 	1 . . 
	nop			;6599	00 	. 
	rra			;659a	1f 	. 
	nop			;659b	00 	. 
	nop			;659c	00 	. 
	dec sp			;659d	3b 	; 
	ld a,(069f3h)		;659e	3a f3 69 	: . i 
	dec c			;65a1	0d 	. 
	ld bc,0332eh		;65a2	01 2e 33 	. . 3 
	nop			;65a5	00 	. 
	defb 0edh;next byte illegal after ed		;65a6	ed 	. 
	inc sp			;65a7	33 	3 
	dec (hl)			;65a8	35 	5 
	jr nc,l65b9h		;65a9	30 0e 	0 . 
	nop			;65ab	00 	. 
	nop			;65ac	00 	. 
	ld e,(hl)			;65ad	5e 	^ 
	ld bc,03a00h		;65ae	01 00 3a 	. . : 
	push af			;65b1	f5 	. 
	ld (0228fh),hl		;65b2	22 8f 22 	" . " 
	dec sp			;65b5	3b 	; 
	ld a,(l69ebh)		;65b6	3a eb 69 	: . i 
l65b9h:
	dec a			;65b9	3d 	= 
	ld sp,0000eh		;65ba	31 0e 00 	1 . . 
	nop			;65bd	00 	. 
	ld bc,00000h		;65be	01 00 00 	. . . 
	call z,00e35h		;65c1	cc 35 0e 	. 5 . 
	nop			;65c4	00 	. 
	nop			;65c5	00 	. 
	dec b			;65c6	05 	. 
	nop			;65c7	00 	. 
	nop			;65c8	00 	. 
	ld a,(033edh)		;65c9	3a ed 33 	: . 3 
	dec (hl)			;65cc	35 	5 
	jr nc,l65ddh		;65cd	30 0e 	0 . 
	nop			;65cf	00 	. 
	nop			;65d0	00 	. 
	ld e,(hl)			;65d1	5e 	^ 
	ld bc,03a00h		;65d2	01 00 3a 	. . : 
	ld a,(069f3h)		;65d5	3a f3 69 	: . i 
	dec c			;65d8	0d 	. 
	ld bc,05631h		;65d9	01 31 56 	. 1 V 
	nop			;65dc	00 	. 
l65ddh:
	push af			;65dd	f5 	. 
	xor h			;65de	ac 	. 
	jr nc,l65efh		;65df	30 0e 	0 . 
	nop			;65e1	00 	. 
	nop			;65e2	00 	. 
	nop			;65e3	00 	. 
	nop			;65e4	00 	. 
	nop			;65e5	00 	. 
	inc l			;65e6	2c 	, 
	ld (0000eh),a		;65e7	32 0e 00 	2 . . 
	nop			;65ea	00 	. 
	ld (bc),a			;65eb	02 	. 
	nop			;65ec	00 	. 
	nop			;65ed	00 	. 
	dec sp			;65ee	3b 	; 
l65efh:
	jp c,00e30h		;65ef	da 30 0e 	. 0 . 
	nop			;65f2	00 	. 
	nop			;65f3	00 	. 
	nop			;65f4	00 	. 
	nop			;65f5	00 	. 
	nop			;65f6	00 	. 
	dec sp			;65f7	3b 	; 
	exx			;65f8	d9 	. 
	scf			;65f9	37 	7 
	ld c,000h		;65fa	0e 00 	. . 
	nop			;65fc	00 	. 
	rlca			;65fd	07 	. 
	nop			;65fe	00 	. 
	nop			;65ff	00 	. 
	dec sp			;6600	3b 	; 
	ld (05550h),hl		;6601	22 50 55 	" P U 
	ld c,(hl)			;6604	4e 	N 
	ld d,h			;6605	54 	T 
	ld c,a			;6606	4f 	O 
	ld d,e			;6607	53 	S 
	ld a,(03b22h)		;6608	3a 22 3b 	: " ; 
	ld (hl),e			;660b	73 	s 
	ld h,l			;660c	65 	e 
	dec sp			;660d	3b 	; 
	xor h			;660e	ac 	. 
	jr nc,l661fh		;660f	30 0e 	0 . 
	nop			;6611	00 	. 
	nop			;6612	00 	. 
	nop			;6613	00 	. 
	nop			;6614	00 	. 
	nop			;6615	00 	. 
	inc l			;6616	2c 	, 
	ld sp,00e38h		;6617	31 38 0e 	1 8 . 
	nop			;661a	00 	. 
	nop			;661b	00 	. 
	ld (de),a			;661c	12 	. 
	nop			;661d	00 	. 
	nop			;661e	00 	. 
l661fh:
	dec sp			;661f	3b 	; 
	ld (06552h),hl		;6620	22 52 65 	" R e 
	ld (hl),e			;6623	73 	s 
	ld h,e			;6624	63 	c 
	ld h,c			;6625	61 	a 
	ld (hl),h			;6626	74 	t 
	ld h,c			;6627	61 	a 
	ld h,h			;6628	64 	d 
	ld l,a			;6629	6f 	o 
	ld (hl),e			;662a	73 	s 
	jr nz,l6667h		;662b	20 3a 	  : 
	ld (l733bh),hl		;662d	22 3b 73 	" ; s 
	ld h,a			;6630	67 	g 
	dec sp			;6631	3b 	; 
	dec c			;6632	0d 	. 
	ld bc,l7d36h		;6633	01 36 7d 	. 6 } 
	nop			;6636	00 	. 
	push af			;6637	f5 	. 
	xor h			;6638	ac 	. 
	ld sp,00e37h		;6639	31 37 0e 	1 7 . 
	nop			;663c	00 	. 
	nop			;663d	00 	. 
	ld de,00000h		;663e	11 00 00 	. . . 
	inc l			;6641	2c 	, 
	ld sp,0000eh		;6642	31 0e 00 	1 . . 
	nop			;6645	00 	. 
	ld bc,00000h		;6646	01 00 00 	. . . 
	dec sp			;6649	3b 	; 
	jp c,00e33h		;664a	da 33 0e 	. 3 . 
	nop			;664d	00 	. 
	nop			;664e	00 	. 
	inc bc			;664f	03 	. 
	nop			;6650	00 	. 
	nop			;6651	00 	. 
	dec sp			;6652	3b 	; 
	exx			;6653	d9 	. 
	scf			;6654	37 	7 
	ld c,000h		;6655	0e 00 	. . 
	nop			;6657	00 	. 
	rlca			;6658	07 	. 
	nop			;6659	00 	. 
	nop			;665a	00 	. 
	dec sp			;665b	3b 	; 
	ld (02020h),hl		;665c	22 20 20 	"     
	jr nz,l6681h		;665f	20 20 	    
	jr nz,l6683h		;6661	20 20 	    
	jr nz,l6685h		;6663	20 20 	    
	jr nz,l6687h		;6665	20 20 	    
l6667h:
	jr nz,$+34		;6667	20 20 	    
	jr nz,l668bh		;6669	20 20 	    
	jr nz,$+34		;666b	20 20 	    
	jr nz,l668fh		;666d	20 20 	    
	jr nz,$+34		;666f	20 20 	    
	jr nz,l6693h		;6671	20 20 	    
	jr nz,l6695h		;6673	20 20 	    
	jr nz,$+34		;6675	20 20 	    
	jr nz,l6699h		;6677	20 20 	    
	jr nz,l669bh		;6679	20 20 	    
	ld (lac3bh),hl		;667b	22 3b ac 	" ; . 
	ld (00e31h),a		;667e	32 31 0e 	2 1 . 
l6681h:
	nop			;6681	00 	. 
	nop			;6682	00 	. 
l6683h:
	dec d			;6683	15 	. 
	nop			;6684	00 	. 
l6685h:
	nop			;6685	00 	. 
	inc l			;6686	2c 	, 
l6687h:
	ld sp,0000eh		;6687	31 0e 00 	1 . . 
	nop			;668a	00 	. 
l668bh:
	ld bc,00000h		;668b	01 00 00 	. . . 
	dec sp			;668e	3b 	; 
l668fh:
	ld (04f42h),hl		;668f	22 42 4f 	" B O 
	ld c,l			;6692	4d 	M 
l6693h:
	ld b,d			;6693	42 	B 
	ld b,c			;6694	41 	A 
l6695h:
	ld d,e			;6695	53 	S 
	jr nz,l66bah		;6696	20 22 	  " 
	dec sp			;6698	3b 	; 
l6699h:
	ld h,d			;6699	62 	b 
	inc h			;669a	24 	$ 
l669bh:
	dec sp			;669b	3b 	; 
	ld (02020h),hl		;669c	22 20 20 	"     
	ld (l673bh),hl		;669f	22 3b 67 	" ; g 
	inc h			;66a2	24 	$ 
	dec sp			;66a3	3b 	; 
	ld (05420h),hl		;66a4	22 20 54 	"   T 
	ld c,c			;66a7	49 	I 
	ld b,l			;66a8	45 	E 
	ld c,l			;66a9	4d 	M 
	ld d,b			;66aa	50 	P 
	ld c,a			;66ab	4f 	O 
	jr nz,$+84		;66ac	20 52 	  R 
	ld d,l			;66ae	55 	U 
	ld d,h			;66af	54 	T 
	ld b,c			;66b0	41 	A 
	jr nz,$+36		;66b1	20 22 	  " 
	dec c			;66b3	0d 	. 
	ld bc,03840h		;66b4	01 40 38 	. @ 8 
	nop			;66b7	00 	. 
	push af			;66b8	f5 	. 
	xor h			;66b9	ac 	. 
l66bah:
	ld sp,00e38h		;66ba	31 38 0e 	1 8 . 
	nop			;66bd	00 	. 
	nop			;66be	00 	. 
	ld (de),a			;66bf	12 	. 
	nop			;66c0	00 	. 
	nop			;66c1	00 	. 
	inc l			;66c2	2c 	, 
	ld sp,0000eh		;66c3	31 0e 00 	1 . . 
	nop			;66c6	00 	. 
	ld bc,00000h		;66c7	01 00 00 	. . . 
	dec sp			;66ca	3b 	; 
	jp c,00e31h		;66cb	da 31 0e 	. 1 . 
	nop			;66ce	00 	. 
	nop			;66cf	00 	. 
	ld bc,00000h		;66d0	01 00 00 	. . . 
	dec sp			;66d3	3b 	; 
	ld (l808fh),hl		;66d4	22 8f 80 	" . . 
	add a,b			;66d7	80 	. 
	add a,b			;66d8	80 	. 
	add a,b			;66d9	80 	. 
	adc a,a			;66da	8f 	. 
	adc a,a			;66db	8f 	. 
	add a,b			;66dc	80 	. 
	add a,b			;66dd	80 	. 
	add a,b			;66de	80 	. 
	add a,b			;66df	80 	. 
	adc a,a			;66e0	8f 	. 
	adc a,a			;66e1	8f 	. 
	add a,b			;66e2	80 	. 
	add a,b			;66e3	80 	. 
	add a,b			;66e4	80 	. 
	add a,b			;66e5	80 	. 
	adc a,a			;66e6	8f 	. 
	adc a,a			;66e7	8f 	. 
	jr nz,l670ah		;66e8	20 20 	    
	jr nz,l670ch		;66ea	20 20 	    
	adc a,a			;66ec	8f 	. 
	adc a,a			;66ed	8f 	. 
	ld (0010dh),hl		;66ee	22 0d 01 	" . . 
l66f1h:
	ld c,d			;66f1	4a 	J 
	ld a,(lf500h)		;66f2	3a 00 f5 	: . . 
	xor h			;66f5	ac 	. 
	ld (00e30h),a		;66f6	32 30 0e 	2 0 . 
	nop			;66f9	00 	. 
	nop			;66fa	00 	. 
	inc d			;66fb	14 	. 
	nop			;66fc	00 	. 
	nop			;66fd	00 	. 
	inc l			;66fe	2c 	, 
	ld sp,0000eh		;66ff	31 0e 00 	1 . . 
	nop			;6702	00 	. 
	ld bc,00000h		;6703	01 00 00 	. . . 
	dec sp			;6706	3b 	; 
	jp c,00e31h		;6707	da 31 0e 	. 1 . 
l670ah:
	nop			;670a	00 	. 
	nop			;670b	00 	. 
l670ch:
	ld bc,00000h		;670c	01 00 00 	. . . 
	dec sp			;670f	3b 	; 
	ld (l808fh),hl		;6710	22 8f 80 	" . . 
	add a,b			;6713	80 	. 
	add a,b			;6714	80 	. 
	add a,b			;6715	80 	. 
	adc a,a			;6716	8f 	. 
	adc a,a			;6717	8f 	. 
	add a,b			;6718	80 	. 
	add a,b			;6719	80 	. 
	add a,b			;671a	80 	. 
	add a,b			;671b	80 	. 
	adc a,a			;671c	8f 	. 
	adc a,a			;671d	8f 	. 
	add a,b			;671e	80 	. 
	add a,b			;671f	80 	. 
	add a,b			;6720	80 	. 
	add a,b			;6721	80 	. 
	adc a,a			;6722	8f 	. 
	adc a,a			;6723	8f 	. 
	jr nz,l6746h		;6724	20 20 	    
	jr nz,l6748h		;6726	20 20 	    
	adc a,a			;6728	8f 	. 
	adc a,a			;6729	8f 	. 
	ld (lfe3ah),hl		;672a	22 3a fe 	" : . 
	dec c			;672d	0d 	. 
	ld bc,0275eh		;672e	01 5e 27 	. ^ ' 
	nop			;6731	00 	. 
	push af			;6732	f5 	. 
	ld (l8f8eh+1),hl		;6733	22 8f 8f 	" . . 
	adc a,a			;6736	8f 	. 
	adc a,a			;6737	8f 	. 
	adc a,a			;6738	8f 	. 
	adc a,a			;6739	8f 	. 
	adc a,a			;673a	8f 	. 
l673bh:
	adc a,a			;673b	8f 	. 
	adc a,a			;673c	8f 	. 
	adc a,a			;673d	8f 	. 
	adc a,a			;673e	8f 	. 
	adc a,a			;673f	8f 	. 
	adc a,a			;6740	8f 	. 
	adc a,a			;6741	8f 	. 
	adc a,a			;6742	8f 	. 
	adc a,a			;6743	8f 	. 
	adc a,a			;6744	8f 	. 
	adc a,a			;6745	8f 	. 
l6746h:
	adc a,a			;6746	8f 	. 
	adc a,a			;6747	8f 	. 
l6748h:
	adc a,a			;6748	8f 	. 
	adc a,a			;6749	8f 	. 
	adc a,a			;674a	8f 	. 
	adc a,a			;674b	8f 	. 
	adc a,a			;674c	8f 	. 
	adc a,a			;674d	8f 	. 
	adc a,a			;674e	8f 	. 
	adc a,a			;674f	8f 	. 
	adc a,a			;6750	8f 	. 
	adc a,a			;6751	8f 	. 
	adc a,a			;6752	8f 	. 
	adc a,a			;6753	8f 	. 
	ld (03a3bh),hl		;6754	22 3b 3a 	" ; : 
	cp 00dh		;6757	fe 0d 	. . 
	ld bc,l8790h		;6759	01 90 87 	. . . 
	nop			;675c	00 	. 
	push af			;675d	f5 	. 
	xor h			;675e	ac 	. 
	ld (hl),00eh		;675f	36 0e 	6 . 
	nop			;6761	00 	. 
	nop			;6762	00 	. 
	ld b,000h		;6763	06 00 	. . 
	nop			;6765	00 	. 
	inc l			;6766	2c 	, 
	scf			;6767	37 	7 
	ld c,000h		;6768	0e 00 	. . 
	nop			;676a	00 	. 
	rlca			;676b	07 	. 
	nop			;676c	00 	. 
	nop			;676d	00 	. 
	dec sp			;676e	3b 	; 
	in a,(031h)		;676f	db 31 	. 1 
	ld c,000h		;6771	0e 00 	. . 
l6773h:
	nop			;6773	00 	. 
	ld bc,00000h		;6774	01 00 00 	. . . 
	dec sp			;6777	3b 	; 
	jp c,00e36h		;6778	da 36 0e 	. 6 . 
	nop			;677b	00 	. 
	nop			;677c	00 	. 
	ld b,000h		;677d	06 00 	. . 
	nop			;677f	00 	. 
	dec sp			;6780	3b 	; 
	ld (02020h),hl		;6781	22 20 20 	"     
	jr nz,$+81		;6784	20 4f 	  O 
	ld (hl),h			;6786	74 	t 
	ld (hl),d			;6787	72 	r 
	ld l,a			;6788	6f 	o 
	jr nz,$+34		;6789	20 20 	    
	ld l,d			;678b	6a 	j 
	ld (hl),l			;678c	75 	u 
	ld h,l			;678d	65 	e 
	ld h,a			;678e	67 	g 
	ld l,a			;678f	6f 	o 
	ld hl,02021h		;6790	21 21 20 	! !   
	jr nz,$+36		;6793	20 22 	  " 
	dec sp			;6795	3b 	; 
	xor h			;6796	ac 	. 
	scf			;6797	37 	7 
	ld c,000h		;6798	0e 00 	. . 
	nop			;679a	00 	. 
	rlca			;679b	07 	. 
	nop			;679c	00 	. 
	nop			;679d	00 	. 
	inc l			;679e	2c 	, 
	scf			;679f	37 	7 
	ld c,000h		;67a0	0e 00 	. . 
	nop			;67a2	00 	. 
	rlca			;67a3	07 	. 
	nop			;67a4	00 	. 
	nop			;67a5	00 	. 
	dec sp			;67a6	3b 	; 
	ld (02020h),hl		;67a7	22 20 20 	"     
	jr nz,l67cch		;67aa	20 20 	    
	jr nz,$+34		;67ac	20 20 	    
	jr nz,l67d0h		;67ae	20 20 	    
	jr nz,l67d2h		;67b0	20 20 	    
	jr nz,l67d4h		;67b2	20 20 	    
	jr nz,l67d6h		;67b4	20 20 	    
	jr nz,l67d8h		;67b6	20 20 	    
	jr nz,l67dah		;67b8	20 20 	    
	ld (lac3bh),hl		;67ba	22 3b ac 	" ; . 
	dec (hl)			;67bd	35 	5 
	ld c,000h		;67be	0e 00 	. . 
	nop			;67c0	00 	. 
	dec b			;67c1	05 	. 
	nop			;67c2	00 	. 
	nop			;67c3	00 	. 
	inc l			;67c4	2c 	, 
	scf			;67c5	37 	7 
	ld c,000h		;67c6	0e 00 	. . 
	nop			;67c8	00 	. 
	rlca			;67c9	07 	. 
	nop			;67ca	00 	. 
	nop			;67cb	00 	. 
l67cch:
	dec sp			;67cc	3b 	; 
	ld (02020h),hl		;67cd	22 20 20 	"     
l67d0h:
	jr nz,l67f2h		;67d0	20 20 	    
l67d2h:
	jr nz,l67f4h		;67d2	20 20 	    
l67d4h:
	jr nz,l67f6h		;67d4	20 20 	    
l67d6h:
	jr nz,l67f8h		;67d6	20 20 	    
l67d8h:
	jr nz,l67fah		;67d8	20 20 	    
l67dah:
	jr nz,l67fch		;67da	20 20 	    
	jr nz,l67feh		;67dc	20 20 	    
	jr nz,$+34		;67de	20 20 	    
	ld (lfe3ah),hl		;67e0	22 3a fe 	" : . 
	dec c			;67e3	0d 	. 
	ld (bc),a			;67e4	02 	. 
	ld e,b			;67e5	58 	X 
	inc c			;67e6	0c 	. 
	nop			;67e7	00 	. 
	defb 0edh;next byte illegal after ed		;67e8	ed 	. 
	inc sp			;67e9	33 	3 
	ld sp,03030h		;67ea	31 30 30 	1 0 0 
	ld c,000h		;67ed	0e 00 	. . 
	nop			;67ef	00 	. 
	inc e			;67f0	1c 	. 
	inc c			;67f1	0c 	. 
l67f2h:
	nop			;67f2	00 	. 
	dec c			;67f3	0d 	. 
l67f4h:
	ld (bc),a			;67f4	02 	. 
	ld h,d			;67f5	62 	b 
l67f6h:
	ld h,h			;67f6	64 	d 
	nop			;67f7	00 	. 
l67f8h:
	pop af			;67f8	f1 	. 
	ld (hl),e			;67f9	73 	s 
l67fah:
	ld a,b			;67fa	78 	x 
	dec a			;67fb	3d 	= 
l67fch:
	ret nz			;67fc	c0 	. 
	inc sp			;67fd	33 	3 
l67feh:
	ld (03139h),a		;67fe	32 39 31 	2 9 1 
	ld (0000eh),a		;6801	32 0e 00 	2 . . 
	nop			;6804	00 	. 
	sub b			;6805	90 	. 
	add a,b			;6806	80 	. 
	nop			;6807	00 	. 
	ld a,(073fah)		;6808	3a fa 73 	: . s 
	ld a,b			;680b	78 	x 
	dec a			;680c	3d 	= 
	ld (00e36h),a		;680d	32 36 0e 	2 6 . 
	nop			;6810	00 	. 
	nop			;6811	00 	. 
	ld a,(de)			;6812	1a 	. 
	nop			;6813	00 	. 
	nop			;6814	00 	. 
	set 6,c		;6815	cb f1 	. . 
	ld h,d			;6817	62 	b 
	inc h			;6818	24 	$ 
	dec a			;6819	3d 	= 
	ld (0494eh),hl		;681a	22 4e 49 	" N I 
	ld c,(hl)			;681d	4e 	N 
	ld c,a			;681e	4f 	O 
	ld (lf13ah),hl		;681f	22 3a f1 	" : . 
	ld h,a			;6822	67 	g 
	inc h			;6823	24 	$ 
	dec a			;6824	3d 	= 
	ld (0494eh),hl		;6825	22 4e 49 	" N I 
	ld c,(hl)			;6828	4e 	N 
	ld b,c			;6829	41 	A 
	ld (0f43ah),hl		;682a	22 3a f4 	" : . 
	inc (hl)			;682d	34 	4 
	ld (hl),032h		;682e	36 32 	6 2 
	ld sp,00e31h		;6830	31 31 0e 	1 1 . 
	nop			;6833	00 	. 
	nop			;6834	00 	. 
	add a,e			;6835	83 	. 
	or h			;6836	b4 	. 
	nop			;6837	00 	. 
	inc l			;6838	2c 	, 
	ld (03032h),a		;6839	32 32 30 	2 2 0 
	ld c,000h		;683c	0e 00 	. . 
	nop			;683e	00 	. 
	call c,00000h		;683f	dc 00 00 	. . . 
	ld a,(034f4h)		;6842	3a f4 34 	: . 4 
	ld (hl),032h		;6845	36 32 	6 2 
	ld (00e37h),a		;6847	32 37 0e 	2 7 . 
	nop			;684a	00 	. 
	nop			;684b	00 	. 
	sub e			;684c	93 	. 
	or h			;684d	b4 	. 
	nop			;684e	00 	. 
	inc l			;684f	2c 	, 
	ld sp,03830h		;6850	31 30 38 	1 0 8 
	ld c,000h		;6853	0e 00 	. . 
	nop			;6855	00 	. 
	ld l,h			;6856	6c 	l 
	nop			;6857	00 	. 
	nop			;6858	00 	. 
	ld a,(00dfeh)		;6859	3a fe 0d 	: . . 
	ld (bc),a			;685c	02 	. 
	ld l,h			;685d	6c 	l 
	ld d,e			;685e	53 	S 
	nop			;685f	00 	. 
	jp m,l7873h		;6860	fa 73 78 	. s x 
	dec a			;6863	3d 	= 
	inc sp			;6864	33 	3 
	jr c,l6875h		;6865	38 0e 	8 . 
	nop			;6867	00 	. 
	nop			;6868	00 	. 
	ld h,000h		;6869	26 00 	& . 
	nop			;686b	00 	. 
	set 6,c		;686c	cb f1 	. . 
	ld h,d			;686e	62 	b 
	inc h			;686f	24 	$ 
	dec a			;6870	3d 	= 
	ld (0494eh),hl		;6871	22 4e 49 	" N I 
	ld c,(hl)			;6874	4e 	N 
l6875h:
	ld b,c			;6875	41 	A 
	ld (lf13ah),hl		;6876	22 3a f1 	" : . 
	ld h,a			;6879	67 	g 
	inc h			;687a	24 	$ 
	dec a			;687b	3d 	= 
	ld (0494eh),hl		;687c	22 4e 49 	" N I 
	ld c,(hl)			;687f	4e 	N 
	ld c,a			;6880	4f 	O 
	ld (0f43ah),hl		;6881	22 3a f4 	" : . 
	inc (hl)			;6884	34 	4 
l6885h:
	ld (hl),032h		;6885	36 32 	6 2 
	ld sp,00e31h		;6887	31 31 0e 	1 1 . 
	nop			;688a	00 	. 
	nop			;688b	00 	. 
	add a,e			;688c	83 	. 
	or h			;688d	b4 	. 
	nop			;688e	00 	. 
	inc l			;688f	2c 	, 
	ld sp,03830h		;6890	31 30 38 	1 0 8 
	ld c,000h		;6893	0e 00 	. . 
	nop			;6895	00 	. 
	ld l,h			;6896	6c 	l 
	nop			;6897	00 	. 
	nop			;6898	00 	. 
	ld a,(034f4h)		;6899	3a f4 34 	: . 4 
	ld (hl),032h		;689c	36 32 	6 2 
	ld (00e37h),a		;689e	32 37 0e 	2 7 . 
	nop			;68a1	00 	. 
	nop			;68a2	00 	. 
	sub e			;68a3	93 	. 
	or h			;68a4	b4 	. 
	nop			;68a5	00 	. 
	inc l			;68a6	2c 	, 
	ld (03032h),a		;68a7	32 32 30 	2 2 0 
	ld c,000h		;68aa	0e 00 	. . 
	nop			;68ac	00 	. 
	call c,00000h		;68ad	dc 00 00 	. . . 
	ld a,(00dfeh)		;68b0	3a fe 0d 	: . . 
	ld (bc),a			;68b3	02 	. 
	halt			;68b4	76 	v 
	dec bc			;68b5	0b 	. 
	nop			;68b6	00 	. 
	call pe,03136h		;68b7	ec 36 31 	. 6 1 
	jr nc,$+16		;68ba	30 0e 	0 . 
	nop			;68bc	00 	. 
	nop			;68bd	00 	. 
	ld h,d			;68be	62 	b 
	ld (bc),a			;68bf	02 	. 
	nop			;68c0	00 	. 
	dec c			;68c1	0d 	. 
	ld (bc),a			;68c2	02 	. 
	cp h			;68c3	bc 	. 
	ld e,a			;68c4	5f 	_ 
	nop			;68c5	00 	. 
	call p,03634h		;68c6	f4 34 36 	. 4 6 
	ld sp,03633h		;68c9	31 33 36 	1 3 6 
	ld c,000h		;68cc	0e 00 	. . 
	nop			;68ce	00 	. 
	jr c,l6885h		;68cf	38 b4 	8 . 
	nop			;68d1	00 	. 
	inc l			;68d2	2c 	, 
	ld (0000eh),a		;68d3	32 0e 00 	2 . . 
	nop			;68d6	00 	. 
	ld (bc),a			;68d7	02 	. 
	nop			;68d8	00 	. 
	nop			;68d9	00 	. 
	ld a,(lc0f9h)		;68da	3a f9 c0 	: . . 
	inc sp			;68dd	33 	3 
	ld (03637h),a		;68de	32 37 36 	2 7 6 
	jr c,$+16		;68e1	38 0e 	8 . 
	nop			;68e3	00 	. 
	nop			;68e4	00 	. 
	nop			;68e5	00 	. 
	add a,b			;68e6	80 	. 
	nop			;68e7	00 	. 
	ld a,(lacf5h)		;68e8	3a f5 ac 	: . . 
	ld sp,00e37h		;68eb	31 37 0e 	1 7 . 
	nop			;68ee	00 	. 
	nop			;68ef	00 	. 
	ld de,00000h		;68f0	11 00 00 	. . . 
	inc l			;68f3	2c 	, 
	ld (hl),00eh		;68f4	36 0e 	6 . 
	nop			;68f6	00 	. 
	nop			;68f7	00 	. 
	ld b,000h		;68f8	06 00 	. . 
	nop			;68fa	00 	. 
	dec sp			;68fb	3b 	; 
	jp c,00e36h		;68fc	da 36 0e 	. 6 . 
	nop			;68ff	00 	. 
l6900h:
	nop			;6900	00 	. 
	ld b,000h		;6901	06 00 	. . 
	nop			;6903	00 	. 
	dec sp			;6904	3b 	; 
	in a,(031h)		;6905	db 31 	. 1 
	ld c,000h		;6907	0e 00 	. . 
	nop			;6909	00 	. 
	ld bc,00000h		;690a	01 00 00 	. . . 
	dec sp			;690d	3b 	; 
	ld (04520h),hl		;690e	22 20 45 	"   E 
	ld d,e			;6911	53 	S 
	ld d,h			;6912	54 	T 
	ld b,c			;6913	41 	A 
	ld d,e			;6914	53 	S 
	jr nz,l6937h		;6915	20 20 	    
	ld d,b			;6917	50 	P 
	ld d,d			;6918	52 	R 
	ld b,l			;6919	45 	E 
	ld d,b			;691a	50 	P 
	ld b,c			;691b	41 	A 
	ld d,d			;691c	52 	R 
	ld b,c			;691d	41 	A 
	ld b,h			;691e	44 	D 
	ld c,a			;691f	4f 	O 
	jr nz,$+65		;6920	20 3f 	  ? 
	jr nz,l6946h		;6922	20 22 	  " 
	dec c			;6924	0d 	. 
	ld (bc),a			;6925	02 	. 
	add a,00eh		;6926	c6 0e 	. . 
	nop			;6928	00 	. 
	ld sp,hl			;6929	f9 	. 
	ret nz			;692a	c0 	. 
	inc sp			;692b	33 	3 
	ld (03139h),a		;692c	32 39 31 	2 9 1 
	add hl,sp			;692f	39 	9 
	ld c,000h		;6930	0e 00 	. . 
	nop			;6932	00 	. 
	sub a			;6933	97 	. 
	add a,b			;6934	80 	. 
	nop			;6935	00 	. 
	dec c			;6936	0d 	. 
l6937h:
	ld (bc),a			;6937	02 	. 
	ret nc			;6938	d0 	. 
	ld c,l			;6939	4d 	M 
	nop			;693a	00 	. 
	push af			;693b	f5 	. 
	xor h			;693c	ac 	. 
	ld sp,00e37h		;693d	31 37 0e 	1 7 . 
	nop			;6940	00 	. 
	nop			;6941	00 	. 
l6942h:
	ld de,00000h		;6942	11 00 00 	. . . 
	inc l			;6945	2c 	, 
l6946h:
	ld sp,0000eh		;6946	31 0e 00 	1 . . 
	nop			;6949	00 	. 
	ld bc,00000h		;694a	01 00 00 	. . . 
	dec sp			;694d	3b 	; 
	jp c,00e33h		;694e	da 33 0e 	. 3 . 
	nop			;6951	00 	. 
	nop			;6952	00 	. 
	inc bc			;6953	03 	. 
	nop			;6954	00 	. 
	nop			;6955	00 	. 
	dec sp			;6956	3b 	; 
	ld (02020h),hl		;6957	22 20 20 	"     
	jr nz,$+34		;695a	20 20 	    
	jr nz,l697eh		;695c	20 20 	    
	jr nz,l6980h		;695e	20 20 	    
	jr nz,l6982h		;6960	20 20 	    
	jr nz,l6984h		;6962	20 20 	    
	jr nz,$+34		;6964	20 20 	    
	jr nz,l6988h		;6966	20 20 	    
	jr nz,$+34		;6968	20 20 	    
	jr nz,l698ch		;696a	20 20 	    
	jr nz,$+34		;696c	20 20 	    
	jr nz,$+34		;696e	20 20 	    
	jr nz,l6992h		;6970	20 20 	    
	jr nz,l6994h		;6972	20 20 	    
	jr nz,$+34		;6974	20 20 	    
	ld (0f93ah),hl		;6976	22 3a f9 	" : . 
	ret nz			;6979	c0 	. 
	inc sp			;697a	33 	3 
	ld (03637h),a		;697b	32 37 36 	2 7 6 
l697eh:
	jr c,$+16		;697e	38 0e 	8 . 
l6980h:
	nop			;6980	00 	. 
	nop			;6981	00 	. 
l6982h:
	nop			;6982	00 	. 
	add a,b			;6983	80 	. 
l6984h:
	nop			;6984	00 	. 
	ld a,(00dfeh)		;6985	3a fe 0d 	: . . 
l6988h:
	ld (bc),a			;6988	02 	. 
	xor 02eh		;6989	ee 2e 	. . 
	nop			;698b	00 	. 
l698ch:
	call p,03634h		;698c	f4 34 36 	. 4 6 
	ld sp,03433h		;698f	31 33 34 	1 3 4 
l6992h:
	ld c,000h		;6992	0e 00 	. . 
l6994h:
	nop			;6994	00 	. 
	ld (hl),0b4h		;6995	36 b4 	6 . 
	nop			;6997	00 	. 
	inc l			;6998	2c 	, 
	inc sp			;6999	33 	3 
	ld c,000h		;699a	0e 00 	. . 
	nop			;699c	00 	. 
	inc bc			;699d	03 	. 
	nop			;699e	00 	. 
	nop			;699f	00 	. 
	ld a,(034f4h)		;69a0	3a f4 34 	: . 4 
	ld (hl),031h		;69a3	36 31 	6 1 
	inc sp			;69a5	33 	3 
	dec (hl)			;69a6	35 	5 
	ld c,000h		;69a7	0e 00 	. . 
	nop			;69a9	00 	. 
	scf			;69aa	37 	7 
	or h			;69ab	b4 	. 
	nop			;69ac	00 	. 
	inc l			;69ad	2c 	, 
	ld (03333h),a		;69ae	32 33 33 	2 3 3 
	ld c,000h		;69b1	0e 00 	. . 
	nop			;69b3	00 	. 
	jp (hl)			;69b4	e9 	. 
	nop			;69b5	00 	. 
	nop			;69b6	00 	. 
	ld a,(00dfeh)		;69b7	3a fe 0d 	: . . 
	inc bc			;69ba	03 	. 
	jr nz,$+108		;69bb	20 6a 	  j 
	nop			;69bd	00 	. 
	pop af			;69be	f1 	. 
	ld h,e			;69bf	63 	c 
	inc h			;69c0	24 	$ 
	dec a			;69c1	3d 	= 
	ld (03a22h),hl		;69c2	22 22 3a 	" " : 
	pop af			;69c5	f1 	. 
	ld (hl),h			;69c6	74 	t 
	dec a			;69c7	3d 	= 
	ld (hl),e			;69c8	73 	s 
	ld h,a			;69c9	67 	g 
	ld hl,(03031h)		;69ca	2a 31 30 	* 1 0 
	ld c,000h		;69cd	0e 00 	. . 
	nop			;69cf	00 	. 
	ld a,(bc)			;69d0	0a 	. 
	nop			;69d1	00 	. 
	nop			;69d2	00 	. 
	dec hl			;69d3	2b 	+ 
	ld sp,03030h		;69d4	31 30 30 	1 0 0 
	jr nc,l69e7h		;69d7	30 0e 	0 . 
	nop			;69d9	00 	. 
	nop			;69da	00 	. 
	ret pe			;69db	e8 	. 
	inc bc			;69dc	03 	. 
	nop			;69dd	00 	. 
	ld a,(l74e5h)		;69de	3a e5 74 	: . t 
	ld a,(074edh)		;69e1	3a ed 74 	: . t 
	ld a,(038edh)		;69e4	3a ed 38 	: . 8 
l69e7h:
	dec (hl)			;69e7	35 	5 
	jr nc,$+16		;69e8	30 0e 	0 . 
	nop			;69ea	00 	. 
l69ebh:
	nop			;69eb	00 	. 
	ld d,d			;69ec	52 	R 
	inc bc			;69ed	03 	. 
	nop			;69ee	00 	. 
	ld a,(l74e3h)		;69ef	3a e3 74 	: . t 
	ld a,(034f4h)		;69f2	3a f4 34 	: . 4 
	ld (hl),032h		;69f5	36 32 	6 2 
	ld (00e34h),a		;69f7	32 34 0e 	2 4 . 
	nop			;69fa	00 	. 
	nop			;69fb	00 	. 
	sub b			;69fc	90 	. 
	or h			;69fd	b4 	. 
	nop			;69fe	00 	. 
	inc l			;69ff	2c 	, 
	ld (hl),h			;6a00	74 	t 
	ld a,(l74e3h)		;6a01	3a e3 74 	: . t 
	ld a,(034f4h)		;6a04	3a f4 34 	: . 4 
	ld (hl),032h		;6a07	36 32 	6 2 
	ld (00e35h),a		;6a09	32 35 0e 	2 5 . 
	nop			;6a0c	00 	. 
	nop			;6a0d	00 	. 
	sub c			;6a0e	91 	. 
	or h			;6a0f	b4 	. 
	nop			;6a10	00 	. 
	inc l			;6a11	2c 	, 
	ld (hl),h			;6a12	74 	t 
	ld a,(l74e3h)		;6a13	3a e3 74 	: . t 
	ld a,(034f4h)		;6a16	3a f4 34 	: . 4 
	ld (hl),032h		;6a19	36 32 	6 2 
	ld (00e36h),a		;6a1b	32 36 0e 	2 6 . 
	nop			;6a1e	00 	. 
	nop			;6a1f	00 	. 
	sub d			;6a20	92 	. 
	or h			;6a21	b4 	. 
	nop			;6a22	00 	. 
	inc l			;6a23	2c 	, 
	ld (hl),h			;6a24	74 	t 
	ld a,(00dfeh)		;6a25	3a fe 0d 	: . . 
	inc bc			;6a28	03 	. 
	ld d,d			;6a29	52 	R 
	ld (hl),000h		;6a2a	36 00 	6 . 
	jp m,034beh		;6a2c	fa be 34 	. . 4 
	ld (hl),032h		;6a2f	36 32 	6 2 
	inc sp			;6a31	33 	3 
	scf			;6a32	37 	7 
	ld c,000h		;6a33	0e 00 	. . 
	nop			;6a35	00 	. 
	sbc a,l			;6a36	9d 	. 
	or h			;6a37	b4 	. 
	nop			;6a38	00 	. 
	dec a			;6a39	3d 	= 
	ld (0000eh),a		;6a3a	32 0e 00 	2 . . 
	nop			;6a3d	00 	. 
	ld (bc),a			;6a3e	02 	. 
	nop			;6a3f	00 	. 
	nop			;6a40	00 	. 
	set 6,c		;6a41	cb f1 	. . 
	ld (hl),d			;6a43	72 	r 
	dec a			;6a44	3d 	= 
	ld (hl),h			;6a45	74 	t 
	ld l,c			;6a46	69 	i 
	ld l,l			;6a47	6d 	m 
	dec l			;6a48	2d 	- 
	jr z,$-68		;6a49	28 ba 	( . 
	jr z,$+118		;6a4b	28 74 	( t 
	ld l,c			;6a4d	69 	i 
	ld l,l			;6a4e	6d 	m 
	cpl			;6a4f	2f 	/ 
	inc (hl)			;6a50	34 	4 
	ld c,000h		;6a51	0e 00 	. . 
	nop			;6a53	00 	. 
	inc b			;6a54	04 	. 
	nop			;6a55	00 	. 
	nop			;6a56	00 	. 
	add hl,hl			;6a57	29 	) 
	add hl,hl			;6a58	29 	) 
	ld hl,(00e34h)		;6a59	2a 34 0e 	* 4 . 
	nop			;6a5c	00 	. 
	nop			;6a5d	00 	. 
	inc b			;6a5e	04 	. 
	nop			;6a5f	00 	. 
	nop			;6a60	00 	. 
	dec c			;6a61	0d 	. 
	inc bc			;6a62	03 	. 
	ld e,h			;6a63	5c 	\ 
	ld h,000h		;6a64	26 00 	& . 
	jp m,lc972h		;6a66	fa 72 c9 	. r . 
	jr nc,$+16		;6a69	30 0e 	0 . 
	nop			;6a6b	00 	. 
	nop			;6a6c	00 	. 
	nop			;6a6d	00 	. 
	nop			;6a6e	00 	. 
	nop			;6a6f	00 	. 
	set 5,e		;6a70	cb eb 	. . 
	ld l,c			;6a72	69 	i 
	dec a			;6a73	3d 	= 
	ld sp,0000eh		;6a74	31 0e 00 	1 . . 
	nop			;6a77	00 	. 
	ld bc,00000h		;6a78	01 00 00 	. . . 
	call z,03a72h		;6a7b	cc 72 3a 	. r : 
	ex (sp),hl			;6a7e	e3 	. 
	ld (hl),h			;6a7f	74 	t 
	ld a,(l74e3h)		;6a80	3a e3 74 	: . t 
	ld a,(l74e3h)		;6a83	3a e3 74 	: . t 
	ld a,(069f3h)		;6a86	3a f3 69 	: . i 
	ld a,(00dfeh)		;6a89	3a fe 0d 	: . . 
	inc bc			;6a8c	03 	. 
	ld h,(hl)			;6a8d	66 	f 
	ld (bc),a			;6a8e	02 	. 
	nop			;6a8f	00 	. 
	cp 00dh		;6a90	fe 0d 	. . 
	inc bc			;6a92	03 	. 
	add a,h			;6a93	84 	. 
	add a,l			;6a94	85 	. 
	nop			;6a95	00 	. 
	defb 0edh;next byte illegal after ed		;6a96	ed 	. 
	ld (03030h),a		;6a97	32 30 30 	2 0 0 
	jr nc,l6aaah		;6a9a	30 0e 	0 . 
	nop			;6a9c	00 	. 
	nop			;6a9d	00 	. 
	ret nc			;6a9e	d0 	. 
	rlca			;6a9f	07 	. 
	nop			;6aa0	00 	. 
	ld a,(073fah)		;6aa1	3a fa 73 	: . s 
	ld h,a			;6aa4	67 	g 
	dec a			;6aa5	3d 	= 
	jr nc,l6ab6h		;6aa6	30 0e 	0 . 
	nop			;6aa8	00 	. 
	nop			;6aa9	00 	. 
l6aaah:
	nop			;6aaa	00 	. 
	nop			;6aab	00 	. 
	nop			;6aac	00 	. 
	set 6,l		;6aad	cb f5 	. . 
	xor h			;6aaf	ac 	. 
	ld (0000eh),a		;6ab0	32 0e 00 	2 . . 
	nop			;6ab3	00 	. 
	ld (bc),a			;6ab4	02 	. 
	nop			;6ab5	00 	. 
l6ab6h:
	nop			;6ab6	00 	. 
	inc l			;6ab7	2c 	, 
	ld (0000eh),a		;6ab8	32 0e 00 	2 . . 
	nop			;6abb	00 	. 
	ld (bc),a			;6abc	02 	. 
	nop			;6abd	00 	. 
	nop			;6abe	00 	. 
	dec sp			;6abf	3b 	; 
	ld (04942h),hl		;6ac0	22 42 49 	" B I 
	ld b,l			;6ac3	45 	E 
	ld c,(hl)			;6ac4	4e 	N 
	ld d,(hl)			;6ac5	56 	V 
	ld b,l			;6ac6	45 	E 
	ld c,(hl)			;6ac7	4e 	N 
	ld c,c			;6ac8	49 	I 
	ld b,h			;6ac9	44 	D 
	ld c,a			;6aca	4f 	O 
	jr nz,l6b0eh		;6acb	20 41 	  A 
	jr nz,$+48		;6acd	20 2e 	  . 
	ld l,02eh		;6acf	2e 2e 	. . 
	ld (lac3bh),hl		;6ad1	22 3b ac 	" ; . 
	dec (hl)			;6ad4	35 	5 
	ld c,000h		;6ad5	0e 00 	. . 
	nop			;6ad7	00 	. 
	dec b			;6ad8	05 	. 
	nop			;6ad9	00 	. 
	nop			;6ada	00 	. 
	inc l			;6adb	2c 	, 
	ld (0000eh),a		;6adc	32 0e 00 	2 . . 
	nop			;6adf	00 	. 
	ld (bc),a			;6ae0	02 	. 
	nop			;6ae1	00 	. 
	nop			;6ae2	00 	. 
	dec sp			;6ae3	3b 	; 
	ld a,(033edh)		;6ae4	3a ed 33 	: . 3 
	jr nc,l6b19h		;6ae7	30 30 	0 0 
	jr nc,l6af9h		;6ae9	30 0e 	0 . 
	nop			;6aeb	00 	. 
	nop			;6aec	00 	. 
	cp b			;6aed	b8 	. 
	dec bc			;6aee	0b 	. 
	nop			;6aef	00 	. 
	ld a,(lacf5h)		;6af0	3a f5 ac 	: . . 
l6af3h:
	ld sp,00e31h		;6af3	31 31 0e 	1 1 . 
	nop			;6af6	00 	. 
	nop			;6af7	00 	. 
	dec bc			;6af8	0b 	. 
l6af9h:
	nop			;6af9	00 	. 
	nop			;6afa	00 	. 
	inc l			;6afb	2c 	, 
	ld (0000eh),a		;6afc	32 0e 00 	2 . . 
	nop			;6aff	00 	. 
	ld (bc),a			;6b00	02 	. 
	nop			;6b01	00 	. 
	nop			;6b02	00 	. 
	dec sp			;6b03	3b 	; 
	jp c,00e38h		;6b04	da 38 0e 	. 8 . 
	nop			;6b07	00 	. 
	nop			;6b08	00 	. 
	ex af,af'			;6b09	08 	. 
	nop			;6b0a	00 	. 
	nop			;6b0b	00 	. 
	dec sp			;6b0c	3b 	; 
	ld h,e			;6b0d	63 	c 
l6b0eh:
	inc h			;6b0e	24 	$ 
	ld a,(039ech)		;6b0f	3a ec 39 	: . 9 
	ld (hl),030h		;6b12	36 30 	6 0 
	ld c,000h		;6b14	0e 00 	. . 
	nop			;6b16	00 	. 
	ret nz			;6b17	c0 	. 
	inc bc			;6b18	03 	. 
l6b19h:
	nop			;6b19	00 	. 
	dec c			;6b1a	0d 	. 
	inc bc			;6b1b	03 	. 
	adc a,(hl)			;6b1c	8e 	. 
	adc a,000h		;6b1d	ce 00 	. . 
	push af			;6b1f	f5 	. 
	dec sp			;6b20	3b 	; 
	xor h			;6b21	ac 	. 
	ld (0000eh),a		;6b22	32 0e 00 	2 . . 
	nop			;6b25	00 	. 
	ld (bc),a			;6b26	02 	. 
	nop			;6b27	00 	. 
	nop			;6b28	00 	. 
	inc l			;6b29	2c 	, 
	ld (hl),00eh		;6b2a	36 0e 	6 . 
l6b2ch:
	nop			;6b2c	00 	. 
	nop			;6b2d	00 	. 
	ld b,000h		;6b2e	06 00 	. . 
	nop			;6b30	00 	. 
	dec sp			;6b31	3b 	; 
	jp c,00e30h		;6b32	da 30 0e 	. 0 . 
	nop			;6b35	00 	. 
	nop			;6b36	00 	. 
	nop			;6b37	00 	. 
	nop			;6b38	00 	. 
	nop			;6b39	00 	. 
	dec sp			;6b3a	3b 	; 
	exx			;6b3b	d9 	. 
	scf			;6b3c	37 	7 
	ld c,000h		;6b3d	0e 00 	. . 
	nop			;6b3f	00 	. 
	rlca			;6b40	07 	. 
	nop			;6b41	00 	. 
	nop			;6b42	00 	. 
	dec sp			;6b43	3b 	; 
	ld (02a2ah),hl		;6b44	22 2a 2a 	" * * 
	ld hl,(0202ah)		;6b47	2a 2a 20 	* *   
	ld b,c			;6b4a	41 	A 
	ld c,(hl)			;6b4b	4e 	N 
	ld d,h			;6b4c	54 	T 
	jr nz,l6b90h		;6b4d	20 41 	  A 
	ld d,h			;6b4f	54 	T 
	ld d,h			;6b50	54 	T 
	ld b,c			;6b51	41 	A 
	ld b,e			;6b52	43 	C 
	ld c,e			;6b53	4b 	K 
	jr nz,$+44		;6b54	20 2a 	  * 
	ld hl,(02a2ah)		;6b56	2a 2a 2a 	* * * 
	ld (lac3bh),hl		;6b59	22 3b ac 	" ; . 
	inc sp			;6b5c	33 	3 
	ld c,000h		;6b5d	0e 00 	. . 
	nop			;6b5f	00 	. 
	inc bc			;6b60	03 	. 
	nop			;6b61	00 	. 
	nop			;6b62	00 	. 
	inc l			;6b63	2c 	, 
	ld (hl),00eh		;6b64	36 0e 	6 . 
	nop			;6b66	00 	. 
	nop			;6b67	00 	. 
	ld b,000h		;6b68	06 00 	. . 
	nop			;6b6a	00 	. 
	dec sp			;6b6b	3b 	; 
	ld (02a2ah),hl		;6b6c	22 2a 2a 	" * * 
	ld hl,(0202ah)		;6b6f	2a 2a 20 	* *   
	ld d,b			;6b72	50 	P 
	ld d,l			;6b73	55 	U 
	ld c,(hl)			;6b74	4e 	N 
	ld d,h			;6b75	54 	T 
	ld d,l			;6b76	55 	U 
	ld b,c			;6b77	41 	A 
	ld b,e			;6b78	43 	C 
	ld c,c			;6b79	49 	I 
	ld c,a			;6b7a	4f 	O 
	ld c,(hl)			;6b7b	4e 	N 
	jr nz,l6ba8h		;6b7c	20 2a 	  * 
	ld hl,(02a2ah)		;6b7e	2a 2a 2a 	* * * 
	ld (lf53ah),hl		;6b81	22 3a f5 	" : . 
	xor h			;6b84	ac 	. 
	ld (hl),00eh		;6b85	36 0e 	6 . 
	nop			;6b87	00 	. 
	nop			;6b88	00 	. 
	ld b,000h		;6b89	06 00 	. . 
	nop			;6b8b	00 	. 
	inc l			;6b8c	2c 	, 
	ld (0000eh),a		;6b8d	32 0e 00 	2 . . 
l6b90h:
	nop			;6b90	00 	. 
	ld (bc),a			;6b91	02 	. 
	nop			;6b92	00 	. 
	nop			;6b93	00 	. 
	dec sp			;6b94	3b 	; 
	exx			;6b95	d9 	. 
	ld sp,0000eh		;6b96	31 0e 00 	1 . . 
	nop			;6b99	00 	. 
	ld bc,00000h		;6b9a	01 00 00 	. . . 
	dec sp			;6b9d	3b 	; 
	ld (05220h),hl		;6b9e	22 20 52 	"   R 
	ld b,l			;6ba1	45 	E 
	ld d,e			;6ba2	53 	S 
	ld b,e			;6ba3	43 	C 
	ld b,c			;6ba4	41 	A 
	ld d,h			;6ba5	54 	T 
	ld b,c			;6ba6	41 	A 
	ld b,h			;6ba7	44 	D 
l6ba8h:
	ld c,a			;6ba8	4f 	O 
	ld d,e			;6ba9	53 	S 
	jr nz,$+60		;6baa	20 3a 	  : 
	ld (lad3bh),hl		;6bac	22 3b ad 	" ; . 
	ld (00e34h),a		;6baf	32 34 0e 	2 4 . 
	nop			;6bb2	00 	. 
	nop			;6bb3	00 	. 
	jr l6bb6h		;6bb4	18 00 	. . 
l6bb6h:
	nop			;6bb6	00 	. 
	dec sp			;6bb7	3b 	; 
	ld (hl),e			;6bb8	73 	s 
	ld h,a			;6bb9	67 	g 
	dec sp			;6bba	3b 	; 
	xor h			;6bbb	ac 	. 
	add hl,sp			;6bbc	39 	9 
	ld c,000h		;6bbd	0e 00 	. . 
	nop			;6bbf	00 	. 
	add hl,bc			;6bc0	09 	. 
	nop			;6bc1	00 	. 
	nop			;6bc2	00 	. 
	inc l			;6bc3	2c 	, 
	ld (0000eh),a		;6bc4	32 0e 00 	2 . . 
	nop			;6bc7	00 	. 
	ld (bc),a			;6bc8	02 	. 
	nop			;6bc9	00 	. 
	nop			;6bca	00 	. 
	dec sp			;6bcb	3b 	; 
	ld (04954h),hl		;6bcc	22 54 49 	" T I 
	ld b,l			;6bcf	45 	E 
	ld c,l			;6bd0	4d 	M 
	ld d,b			;6bd1	50 	P 
	ld c,a			;6bd2	4f 	O 
	jr nz,l6c1ah		;6bd3	20 45 	  E 
	ld c,l			;6bd5	4d 	M 
	ld d,b			;6bd6	50 	P 
	ld c,h			;6bd7	4c 	L 
	ld b,l			;6bd8	45 	E 
	ld b,c			;6bd9	41 	A 
	ld b,h			;6bda	44 	D 
	ld c,a			;6bdb	4f 	O 
	ld a,(03b22h)		;6bdc	3a 22 3b 	: " ; 
	xor l			;6bdf	ad 	. 
	ld (00e34h),a		;6be0	32 34 0e 	2 4 . 
	nop			;6be3	00 	. 
	nop			;6be4	00 	. 
	jr l6be7h		;6be5	18 00 	. . 
l6be7h:
	nop			;6be7	00 	. 
	dec sp			;6be8	3b 	; 
	ld (hl),h			;6be9	74 	t 
	ld l,c			;6bea	69 	i 
	ld l,l			;6beb	6d 	m 
	dec c			;6bec	0d 	. 
	inc bc			;6bed	03 	. 
	sbc a,b			;6bee	98 	. 
	inc hl			;6bef	23 	# 
	nop			;6bf0	00 	. 
	push af			;6bf1	f5 	. 
	xor h			;6bf2	ac 	. 
	ld sp,00e33h		;6bf3	31 33 0e 	1 3 . 
	nop			;6bf6	00 	. 
	nop			;6bf7	00 	. 
	dec c			;6bf8	0d 	. 
	nop			;6bf9	00 	. 
	nop			;6bfa	00 	. 
	inc l			;6bfb	2c 	, 
	ld (0000eh),a		;6bfc	32 0e 00 	2 . . 
	nop			;6bff	00 	. 
	ld (bc),a			;6c00	02 	. 
	nop			;6c01	00 	. 
	nop			;6c02	00 	. 
	dec sp			;6c03	3b 	; 
	ld (05550h),hl		;6c04	22 50 55 	" P U 
	ld c,(hl)			;6c07	4e 	N 
	ld d,h			;6c08	54 	T 
	ld c,a			;6c09	4f 	O 
	ld d,e			;6c0a	53 	S 
	jr nz,l6c61h		;6c0b	20 54 	  T 
	ld c,a			;6c0d	4f 	O 
	ld d,h			;6c0e	54 	T 
	ld b,c			;6c0f	41 	A 
	ld c,h			;6c10	4c 	L 
	ld a,(00d22h)		;6c11	3a 22 0d 	: " . 
	inc bc			;6c14	03 	. 
	and d			;6c15	a2 	. 
	inc h			;6c16	24 	$ 
	nop			;6c17	00 	. 
	pop af			;6c18	f1 	. 
	ld a,b			;6c19	78 	x 
l6c1ah:
	dec a			;6c1a	3d 	= 
	ld sp,00e32h		;6c1b	31 32 0e 	1 2 . 
	nop			;6c1e	00 	. 
	nop			;6c1f	00 	. 
	inc c			;6c20	0c 	. 
	nop			;6c21	00 	. 
	nop			;6c22	00 	. 
	ld a,(l79f1h)		;6c23	3a f1 79 	: . y 
	dec a			;6c26	3d 	= 
	ld (00e33h),a		;6c27	32 33 0e 	2 3 . 
	nop			;6c2a	00 	. 
	nop			;6c2b	00 	. 
	rla			;6c2c	17 	. 
	nop			;6c2d	00 	. 
	nop			;6c2e	00 	. 
	ld a,(033edh)		;6c2f	3a ed 33 	: . 3 
	scf			;6c32	37 	7 
	jr nc,$+50		;6c33	30 30 	0 0 
	ld c,000h		;6c35	0e 00 	. . 
	nop			;6c37	00 	. 
	ld (hl),h			;6c38	74 	t 
	ld c,000h		;6c39	0e 00 	. . 
	dec c			;6c3b	0d 	. 
	inc bc			;6c3c	03 	. 
	or (hl)			;6c3d	b6 	. 
	rra			;6c3e	1f 	. 
	nop			;6c3f	00 	. 
	push af			;6c40	f5 	. 
	xor h			;6c41	ac 	. 
	ld sp,00e36h		;6c42	31 36 0e 	1 6 . 
	nop			;6c45	00 	. 
	nop			;6c46	00 	. 
	djnz l6c49h		;6c47	10 00 	. . 
l6c49h:
	nop			;6c49	00 	. 
	inc l			;6c4a	2c 	, 
	ld (0000eh),a		;6c4b	32 0e 00 	2 . . 
	nop			;6c4e	00 	. 
	ld (bc),a			;6c4f	02 	. 
	nop			;6c50	00 	. 
	nop			;6c51	00 	. 
	dec sp			;6c52	3b 	; 
	jp c,00e38h		;6c53	da 38 0e 	. 8 . 
	nop			;6c56	00 	. 
	nop			;6c57	00 	. 
	ex af,af'			;6c58	08 	. 
	nop			;6c59	00 	. 
	nop			;6c5a	00 	. 
	dec sp			;6c5b	3b 	; 
	ld h,e			;6c5c	63 	c 
	inc h			;6c5d	24 	$ 
	dec c			;6c5e	0d 	. 
	inc bc			;6c5f	03 	. 
	ret nz			;6c60	c0 	. 
l6c61h:
	ld (hl),c			;6c61	71 	q 
	nop			;6c62	00 	. 
	defb 0edh;next byte illegal after ed		;6c63	ed 	. 
	ld sp,03030h		;6c64	31 30 30 	1 0 0 
	ld c,000h		;6c67	0e 00 	. . 
	nop			;6c69	00 	. 
	ld h,h			;6c6a	64 	d 
	nop			;6c6b	00 	. 
	nop			;6c6c	00 	. 
	ld a,(032edh)		;6c6d	3a ed 32 	: . 2 
	jr nc,l6ca2h		;6c70	30 30 	0 0 
	ld c,000h		;6c72	0e 00 	. . 
	nop			;6c74	00 	. 
	ret z			;6c75	c8 	. 
	nop			;6c76	00 	. 
	nop			;6c77	00 	. 
	ld a,(lacf5h)		;6c78	3a f5 ac 	: . . 
	ld (00e31h),a		;6c7b	32 31 0e 	2 1 . 
	nop			;6c7e	00 	. 
	nop			;6c7f	00 	. 
	dec d			;6c80	15 	. 
	nop			;6c81	00 	. 
	nop			;6c82	00 	. 
	inc l			;6c83	2c 	, 
	jr c,l6c94h		;6c84	38 0e 	8 . 
	nop			;6c86	00 	. 
	nop			;6c87	00 	. 
	ex af,af'			;6c88	08 	. 
	nop			;6c89	00 	. 
	nop			;6c8a	00 	. 
	dec sp			;6c8b	3b 	; 
	jp c,00e30h		;6c8c	da 30 0e 	. 0 . 
	nop			;6c8f	00 	. 
	nop			;6c90	00 	. 
	nop			;6c91	00 	. 
	nop			;6c92	00 	. 
	nop			;6c93	00 	. 
l6c94h:
	dec sp			;6c94	3b 	; 
	exx			;6c95	d9 	. 
	scf			;6c96	37 	7 
	ld c,000h		;6c97	0e 00 	. . 
	nop			;6c99	00 	. 
	rlca			;6c9a	07 	. 
	nop			;6c9b	00 	. 
	nop			;6c9c	00 	. 
	dec sp			;6c9d	3b 	; 
	ld (05550h),hl		;6c9e	22 50 55 	" P U 
	ld c,h			;6ca1	4c 	L 
l6ca2h:
	ld d,e			;6ca2	53 	S 
	ld b,c			;6ca3	41 	A 
	jr nz,$+87		;6ca4	20 55 	  U 
	ld c,(hl)			;6ca6	4e 	N 
	ld b,c			;6ca7	41 	A 
	jr nz,l6cfeh		;6ca8	20 54 	  T 
	ld b,l			;6caa	45 	E 
	ld b,e			;6cab	43 	C 
	ld c,h			;6cac	4c 	L 
	ld b,c			;6cad	41 	A 
	ld (0f93ah),hl		;6cae	22 3a f9 	" : . 
	ret nz			;6cb1	c0 	. 
	inc sp			;6cb2	33 	3 
	ld (03139h),a		;6cb3	32 39 31 	2 9 1 
	add hl,sp			;6cb6	39 	9 
	ld c,000h		;6cb7	0e 00 	. . 
	nop			;6cb9	00 	. 
	sub a			;6cba	97 	. 
	add a,b			;6cbb	80 	. 
	nop			;6cbc	00 	. 
	ld a,(02ed7h)		;6cbd	3a d7 2e 	: . . 
	jr nc,l6cf3h		;6cc0	30 31 	0 1 
	ld c,07ah		;6cc2	0e 7a 	. z 
	inc hl			;6cc4	23 	# 
	rst 10h			;6cc5	d7 	. 
	ld a,(bc)			;6cc6	0a 	. 
	dec a			;6cc7	3d 	= 
	inc l			;6cc8	2c 	, 
	inc (hl)			;6cc9	34 	4 
	jr nc,l6cdah		;6cca	30 0e 	0 . 
	nop			;6ccc	00 	. 
	nop			;6ccd	00 	. 
	jr z,l6cd0h		;6cce	28 00 	( . 
l6cd0h:
	nop			;6cd0	00 	. 
	ld a,(00dfeh)		;6cd1	3a fe 0d 	: . . 
	inc bc			;6cd4	03 	. 
	ret pe			;6cd5	e8 	. 
	di			;6cd6	f3 	. 
	nop			;6cd7	00 	. 
	pop af			;6cd8	f1 	. 
	ld h,e			;6cd9	63 	c 
l6cdah:
	inc h			;6cda	24 	$ 
	dec a			;6cdb	3d 	= 
	ld (l6544h),hl		;6cdc	22 44 65 	" D e 
	ld (hl),e			;6cdf	73 	s 
	ld (hl),b			;6ce0	70 	p 
	ld (hl),l			;6ce1	75 	u 
	ld h,l			;6ce2	65 	e 
	ld (hl),e			;6ce3	73 	s 
	jr nz,l6d4ah		;6ce4	20 64 	  d 
	ld h,l			;6ce6	65 	e 
	jr nz,l6d5eh		;6ce7	20 75 	  u 
	ld l,(hl)			;6ce9	6e 	n 
	jr nz,$+110		;6cea	20 6c 	  l 
	ld h,c			;6cec	61 	a 
	ld (hl),d			;6ced	72 	r 
	ld h,a			;6cee	67 	g 
	ld l,a			;6cef	6f 	o 
	jr nz,$+120		;6cf0	20 76 	  v 
	ld l,c			;6cf2	69 	i 
l6cf3h:
	ld h,c			;6cf3	61 	a 
	ld l,d			;6cf4	6a 	j 
	ld h,l			;6cf5	65 	e 
	jr nz,l6d6eh		;6cf6	20 76 	  v 
	ld h,l			;6cf8	65 	e 
	dec l			;6cf9	2d 	- 
	jr nz,l6d1ch		;6cfa	20 20 	    
	ld (hl),d			;6cfc	72 	r 
	ld h,c			;6cfd	61 	a 
l6cfeh:
	ld (hl),e			;6cfe	73 	s 
	jr nz,l6d75h		;6cff	20 74 	  t 
	ld (hl),l			;6d01	75 	u 
	jr nz,$+102		;6d02	20 64 	  d 
	ld h,l			;6d04	65 	e 
	ld (hl),e			;6d05	73 	s 
	ld (hl),h			;6d06	74 	t 
	ld l,c			;6d07	69 	i 
	ld l,(hl)			;6d08	6e 	n 
	ld l,a			;6d09	6f 	o 
	ld l,020h		;6d0a	2e 20 	.   
	ld c,h			;6d0c	4c 	L 
	ld h,c			;6d0d	61 	a 
	jr nz,l6d77h		;6d0e	20 67 	  g 
	ld (hl),d			;6d10	72 	r 
	ld h,c			;6d11	61 	a 
	ld l,(hl)			;6d12	6e 	n 
	jr nz,l6d78h		;6d13	20 63 	  c 
	ld l,c			;6d15	69 	i 
	ld (hl),l			;6d16	75 	u 
	ld h,h			;6d17	64 	d 
	ld h,c			;6d18	61 	a 
	ld h,h			;6d19	64 	d 
	jr nz,l6d3ch		;6d1a	20 20 	    
l6d1ch:
	ld h,c			;6d1c	61 	a 
	ld l,l			;6d1d	6d 	m 
	ld (hl),l			;6d1e	75 	u 
	ld (hl),d			;6d1f	72 	r 
	ld h,c			;6d20	61 	a 
	ld l,h			;6d21	6c 	l 
	ld l,h			;6d22	6c 	l 
	ld h,c			;6d23	61 	a 
	ld h,h			;6d24	64 	d 
	ld h,c			;6d25	61 	a 
	jr nz,l6d8ch		;6d26	20 64 	  d 
	ld h,l			;6d28	65 	e 
	jr nz,l6d73h		;6d29	20 48 	  H 
	ld l,a			;6d2b	6f 	o 
	ld (hl),d			;6d2c	72 	r 
	ld l,l			;6d2d	6d 	m 
	ld l,c			;6d2e	69 	i 
	ld h,a			;6d2f	67 	g 
	ld l,a			;6d30	6f 	o 
	ld (hl),b			;6d31	70 	p 
	ld l,a			;6d32	6f 	o 
	ld l,h			;6d33	6c 	l 
	ld l,c			;6d34	69 	i 
	ld (hl),e			;6d35	73 	s 
	ld l,020h		;6d36	2e 20 	.   
	jr nz,$+34		;6d38	20 20 	    
	jr nz,$+34		;6d3a	20 20 	    
l6d3ch:
	ld b,c			;6d3c	41 	A 
	ld l,h			;6d3d	6c 	l 
	jr nz,l6dach		;6d3e	20 6c 	  l 
	ld l,h			;6d40	6c 	l 
	ld h,l			;6d41	65 	e 
	ld h,a			;6d42	67 	g 
	ld h,c			;6d43	61 	a 
	ld (hl),d			;6d44	72 	r 
	jr nz,l6da8h		;6d45	20 61 	  a 
	jr nz,l6db5h		;6d47	20 6c 	  l 
	ld h,c			;6d49	61 	a 
l6d4ah:
	jr nz,$+114		;6d4a	20 70 	  p 
	ld (hl),l			;6d4c	75 	u 
	ld h,l			;6d4d	65 	e 
	ld (hl),d			;6d4e	72 	r 
	ld (hl),h			;6d4f	74 	t 
	ld h,c			;6d50	61 	a 
	jr nz,l6dc2h		;6d51	20 6f 	  o 
	ld l,c			;6d53	69 	i 
	ld (hl),d			;6d54	72 	r 
	ld h,c			;6d55	61 	a 
	ld (hl),e			;6d56	73 	s 
	jr nz,l6d79h		;6d57	20 20 	    
	jr nz,$+34		;6d59	20 20 	    
	jr nz,l6dd2h		;6d5b	20 75 	  u 
	ld l,(hl)			;6d5d	6e 	n 
l6d5eh:
	jr nz,l6dc7h		;6d5e	20 67 	  g 
	ld (hl),d			;6d60	72 	r 
	ld l,c			;6d61	69 	i 
	ld (hl),h			;6d62	74 	t 
	ld l,a			;6d63	6f 	o 
	jr nz,l6dcah		;6d64	20 64 	  d 
	ld h,l			;6d66	65 	e 
	jr nz,l6dd9h		;6d67	20 70 	  p 
	ld h,c			;6d69	61 	a 
	ld l,(hl)			;6d6a	6e 	n 
	ld l,c			;6d6b	69 	i 
	ld h,e			;6d6c	63 	c 
	ld l,a			;6d6d	6f 	o 
l6d6eh:
	inc l			;6d6e	2c 	, 
	jr nz,l6ddah		;6d6f	20 69 	  i 
	ld l,(hl)			;6d71	6e 	n 
	ld h,l			;6d72	65 	e 
l6d73h:
	ld l,h			;6d73	6c 	l 
	ld (hl),l			;6d74	75 	u 
l6d75h:
	ld h,h			;6d75	64 	d 
	ld l,c			;6d76	69 	i 
l6d77h:
	ld h,d			;6d77	62 	b 
l6d78h:
	ld l,h			;6d78	6c 	l 
l6d79h:
	ld h,l			;6d79	65 	e 
	jr nz,$+34		;6d7a	20 20 	    
	ld (hl),b			;6d7c	70 	p 
	ld h,c			;6d7d	61 	a 
	ld (hl),d			;6d7e	72 	r 
	ld h,c			;6d7f	61 	a 
	jr nz,l6df7h		;6d80	20 75 	  u 
	ld l,(hl)			;6d82	6e 	n 
	jr nz,l6dcdh		;6d83	20 48 	  H 
	ld b,l			;6d85	45 	E 
	ld d,d			;6d86	52 	R 
	ld c,a			;6d87	4f 	O 
	ld b,l			;6d88	45 	E 
	jr nz,$+101		;6d89	20 63 	  c 
	ld l,a			;6d8b	6f 	o 
l6d8ch:
	ld l,l			;6d8c	6d 	m 
	ld l,a			;6d8d	6f 	o 
	jr nz,l6e04h		;6d8e	20 74 	  t 
	ld (hl),l			;6d90	75 	u 
	ld l,020h		;6d91	2e 20 	.   
	jr nz,l6db5h		;6d93	20 20 	    
	jr nz,l6db7h		;6d95	20 20 	    
	jr nz,l6db9h		;6d97	20 20 	    
	jr nz,l6dbbh		;6d99	20 20 	    
	jr nz,$+84		;6d9b	20 52 	  R 
	ld h,l			;6d9d	65 	e 
	ld (hl),e			;6d9e	73 	s 
	ld h,e			;6d9f	63 	c 
	ld h,c			;6da0	61 	a 
	ld (hl),h			;6da1	74 	t 
	ld h,c			;6da2	61 	a 
	jr nz,l6e06h		;6da3	20 61 	  a 
	jr nz,$+110		;6da5	20 6c 	  l 
	ld h,c			;6da7	61 	a 
l6da8h:
	jr nz,l6e1ah		;6da8	20 70 	  p 
	ld l,a			;6daa	6f 	o 
	ld h,d			;6dab	62 	b 
l6dach:
	ld (hl),d			;6dac	72 	r 
	ld h,l			;6dad	65 	e 
	jr nz,$+101		;6dae	20 63 	  c 
	ld (hl),d			;6db0	72 	r 
	ld l,c			;6db1	69 	i 
	ld h,c			;6db2	61 	a 
	ld (hl),h			;6db3	74 	t 
	ld (hl),l			;6db4	75 	u 
l6db5h:
	ld (hl),d			;6db5	72 	r 
	ld h,c			;6db6	61 	a 
l6db7h:
	ld l,020h		;6db7	2e 20 	.   
l6db9h:
	jr nz,$+34		;6db9	20 20 	    
l6dbbh:
	jr nz,$+35		;6dbb	20 21 	  ! 
	ld hl,l7553h		;6dbd	21 53 75 	! S u 
	ld h,l			;6dc0	65 	e 
	ld (hl),d			;6dc1	72 	r 
l6dc2h:
	ld (hl),h			;6dc2	74 	t 
	ld h,l			;6dc3	65 	e 
	ld hl,02021h		;6dc4	21 21 20 	! !   
l6dc7h:
	ld (lfe3ah),hl		;6dc7	22 3a fe 	" : . 
l6dcah:
	dec c			;6dca	0d 	. 
	inc bc			;6dcb	03 	. 
	jp (hl)			;6dcc	e9 	. 
l6dcdh:
	dec e			;6dcd	1d 	. 
	nop			;6dce	00 	. 
	call po,03831h		;6dcf	e4 31 38 	. 1 8 
l6dd2h:
	ld (0000eh),a		;6dd2	32 0e 00 	2 . . 
	nop			;6dd5	00 	. 
	or (hl)			;6dd6	b6 	. 
	nop			;6dd7	00 	. 
	nop			;6dd8	00 	. 
l6dd9h:
	inc l			;6dd9	2c 	, 
l6ddah:
	ld (03334h),a		;6dda	32 34 33 	2 4 3 
	ld c,000h		;6ddd	0e 00 	. . 
	nop			;6ddf	00 	. 
	di			;6de0	f3 	. 
	nop			;6de1	00 	. 
	nop			;6de2	00 	. 
	inc l			;6de3	2c 	, 
	ld sp,0000eh		;6de4	31 0e 00 	1 . . 
	nop			;6de7	00 	. 
	ld bc,00000h		;6de8	01 00 00 	. . . 
	dec c			;6deb	0d 	. 
	inc bc			;6dec	03 	. 
	jp p,0004fh		;6ded	f2 4f 00 	. O . 
	pop af			;6df0	f1 	. 
	ld h,e			;6df1	63 	c 
	inc h			;6df2	24 	$ 
	dec a			;6df3	3d 	= 
	ld (l6942h),hl		;6df4	22 42 69 	" B i 
l6df7h:
	ld h,l			;6df7	65 	e 
	ld l,(hl)			;6df8	6e 	n 
	jr nz,l6e63h		;6df9	20 68 	  h 
	ld h,l			;6dfb	65 	e 
	ld h,e			;6dfc	63 	c 
	ld l,b			;6dfd	68 	h 
	ld l,a			;6dfe	6f 	o 
	inc l			;6dff	2c 	, 
	ld (hl),b			;6e00	70 	p 
	ld h,l			;6e01	65 	e 
	ld (hl),d			;6e02	72 	r 
	ld l,a			;6e03	6f 	o 
l6e04h:
	jr nz,$+103		;6e04	20 65 	  e 
l6e06h:
	ld (hl),d			;6e06	72 	r 
	ld h,c			;6e07	61 	a 
	jr nz,l6e77h		;6e08	20 6d 	  m 
	ld (hl),l			;6e0a	75 	u 
	ld a,c			;6e0b	79 	y 
	jr nz,l6e74h		;6e0c	20 66 	  f 
	ld h,c			;6e0e	61 	a 
	ld h,e			;6e0f	63 	c 
	ld l,c			;6e10	69 	i 
	ld l,h			;6e11	6c 	l 
	jr nz,$+34		;6e12	20 20 	    
l6e14h:
	jr nz,l6e57h		;6e14	20 41 	  A 
	ld l,b			;6e16	68 	h 
	ld l,a			;6e17	6f 	o 
	ld (hl),d			;6e18	72 	r 
	ld h,c			;6e19	61 	a 
l6e1ah:
	jr nz,$+102		;6e1a	20 64 	  d 
	ld h,l			;6e1c	65 	e 
	ld h,d			;6e1d	62 	b 
	ld h,l			;6e1e	65 	e 
	ld (hl),e			;6e1f	73 	s 
	jr nz,$+117		;6e20	20 73 	  s 
	ld h,c			;6e22	61 	a 
	ld l,h			;6e23	6c 	l 
	halt			;6e24	76 	v 
	ld h,c			;6e25	61 	a 
	ld (hl),d			;6e26	72 	r 
	jr nz,$+99		;6e27	20 61 	  a 
	jr nz,l6e8ch		;6e29	20 61 	  a 
	ld l,h			;6e2b	6c 	l 
	ld h,a			;6e2c	67 	g 
	ld (hl),l			;6e2d	75 	u 
	ld l,c			;6e2e	69 	i 
	ld h,l			;6e2f	65 	e 
	ld l,(hl)			;6e30	6e 	n 
	jr nz,l6e53h		;6e31	20 20 	    
	jr nz,l6e55h		;6e33	20 20 	    
	ld l,l			;6e35	6d 	m 
	ld h,c			;6e36	61 	a 
	ld (hl),e			;6e37	73 	s 
	jr nz,$+34		;6e38	20 20 	    
	ld hl,03a22h		;6e3a	21 22 3a 	! " : 
	cp 00dh		;6e3d	fe 0d 	. . 
	inc bc			;6e3f	03 	. 
	di			;6e40	f3 	. 
	ld (hl),c			;6e41	71 	q 
	nop			;6e42	00 	. 
	call po,03032h		;6e43	e4 32 30 	. 2 0 
	jr nc,l6e56h		;6e46	30 0e 	0 . 
	nop			;6e48	00 	. 
	nop			;6e49	00 	. 
	ret z			;6e4a	c8 	. 
	nop			;6e4b	00 	. 
	nop			;6e4c	00 	. 
	inc l			;6e4d	2c 	, 
	ld (03331h),a		;6e4e	32 31 33 	2 1 3 
	ld c,000h		;6e51	0e 00 	. . 
l6e53h:
	nop			;6e53	00 	. 
	push de			;6e54	d5 	. 
l6e55h:
	nop			;6e55	00 	. 
l6e56h:
	nop			;6e56	00 	. 
l6e57h:
	inc l			;6e57	2c 	, 
	inc sp			;6e58	33 	3 
	ld c,000h		;6e59	0e 00 	. . 
	nop			;6e5b	00 	. 
	inc bc			;6e5c	03 	. 
	nop			;6e5d	00 	. 
	nop			;6e5e	00 	. 
	inc l			;6e5f	2c 	, 
	ld sp,03839h		;6e60	31 39 38 	1 9 8 
l6e63h:
	ld c,000h		;6e63	0e 00 	. . 
	nop			;6e65	00 	. 
	add a,000h		;6e66	c6 00 	. . 
	nop			;6e68	00 	. 
	inc l			;6e69	2c 	, 
	ld (03433h),a		;6e6a	32 33 34 	2 3 4 
	ld c,000h		;6e6d	0e 00 	. . 
	nop			;6e6f	00 	. 
	jp pe,00000h		;6e70	ea 00 00 	. . . 
	inc l			;6e73	2c 	, 
l6e74h:
	ld sp,0000eh		;6e74	31 0e 00 	1 . . 
l6e77h:
	nop			;6e77	00 	. 
	ld bc,00000h		;6e78	01 00 00 	. . . 
	inc l			;6e7b	2c 	, 
	ld (03231h),a		;6e7c	32 31 32 	2 1 2 
	ld c,000h		;6e7f	0e 00 	. . 
	nop			;6e81	00 	. 
	call nc,00000h		;6e82	d4 00 00 	. . . 
	inc l			;6e85	2c 	, 
	ld sp,03539h		;6e86	31 39 35 	1 9 5 
	ld c,000h		;6e89	0e 00 	. . 
	nop			;6e8b	00 	. 
l6e8ch:
	jp 00000h		;6e8c	c3 00 00 	. . . 
	inc l			;6e8f	2c 	, 
	ld sp,0000eh		;6e90	31 0e 00 	1 . . 
	nop			;6e93	00 	. 
	ld bc,00000h		;6e94	01 00 00 	. . . 
	inc l			;6e97	2c 	, 
	ld sp,03134h		;6e98	31 34 31 	1 4 1 
	ld c,000h		;6e9b	0e 00 	. . 
	nop			;6e9d	00 	. 
	adc a,l			;6e9e	8d 	. 
	nop			;6e9f	00 	. 
	nop			;6ea0	00 	. 
	inc l			;6ea1	2c 	, 
	ld (03732h),a		;6ea2	32 32 37 	2 2 7 
	ld c,000h		;6ea5	0e 00 	. . 
	nop			;6ea7	00 	. 
	ex (sp),hl			;6ea8	e3 	. 
	nop			;6ea9	00 	. 
	nop			;6eaa	00 	. 
	inc l			;6eab	2c 	, 
	ld sp,0000eh		;6eac	31 0e 00 	1 . . 
	nop			;6eaf	00 	. 
	ld bc,00000h		;6eb0	01 00 00 	. . . 
	dec c			;6eb3	0d 	. 
	inc bc			;6eb4	03 	. 
	call m,00057h		;6eb5	fc 57 00 	. W . 
	pop af			;6eb8	f1 	. 
	ld h,e			;6eb9	63 	c 
	inc h			;6eba	24 	$ 
	dec a			;6ebb	3d 	= 
	ld (06f50h),hl		;6ebc	22 50 6f 	" P o 
	ld (hl),d			;6ebf	72 	r 
	jr nz,l6f23h		;6ec0	20 61 	  a 
	ld l,b			;6ec2	68 	h 
	ld l,a			;6ec3	6f 	o 
	ld (hl),d			;6ec4	72 	r 
	ld h,c			;6ec5	61 	a 
	jr nz,$+118		;6ec6	20 74 	  t 
	ld l,a			;6ec8	6f 	o 
	ld h,h			;6ec9	64 	d 
	ld l,a			;6eca	6f 	o 
	jr nz,l6f43h		;6ecb	20 76 	  v 
	ld h,c			;6ecd	61 	a 
	jr nz,$+100		;6ece	20 62 	  b 
	ld l,c			;6ed0	69 	i 
	ld h,l			;6ed1	65 	e 
	ld l,(hl)			;6ed2	6e 	n 
	ld l,044h		;6ed3	2e 44 	. D 
	ld h,l			;6ed5	65 	e 
	jr nz,l6f48h		;6ed6	20 70 	  p 
	ld l,c			;6ed8	69 	i 
	ld h,l			;6ed9	65 	e 
	jr nz,l6efch		;6eda	20 20 	    
	jr nz,$+113		;6edc	20 6f 	  o 
	ld (hl),h			;6ede	74 	t 
	ld (hl),d			;6edf	72 	r 
	ld h,c			;6ee0	61 	a 
	jr nz,l6f59h		;6ee1	20 76 	  v 
	ld h,l			;6ee3	65 	e 
	ld a,d			;6ee4	7a 	z 
	ld l,02eh		;6ee5	2e 2e 	. . 
	jr nz,$+112		;6ee7	20 6e 	  n 
	ld l,a			;6ee9	6f 	o 
	jr nz,l6f54h		;6eea	20 68 	  h 
	ld h,c			;6eec	61 	a 
	ld a,c			;6eed	79 	y 
	jr nz,l6f64h		;6eee	20 74 	  t 
	ld l,c			;6ef0	69 	i 
	ld h,l			;6ef1	65 	e 
	ld l,l			;6ef2	6d 	m 
	ld (hl),b			;6ef3	70 	p 
	ld l,a			;6ef4	6f 	o 
	jr nz,l6f67h		;6ef5	20 70 	  p 
	ld h,c			;6ef7	61 	a 
	ld (hl),d			;6ef8	72 	r 
	ld h,c			;6ef9	61 	a 
	jr nz,l6f1ch		;6efa	20 20 	    
l6efch:
	jr nz,l6f72h		;6efc	20 74 	  t 
	ld l,a			;6efe	6f 	o 
	ld l,l			;6eff	6d 	m 
	ld h,c			;6f00	61 	a 
	ld (hl),d			;6f01	72 	r 
	jr nz,l6f67h		;6f02	20 63 	  c 
	ld h,c			;6f04	61 	a 
	ld h,(hl)			;6f05	66 	f 
	ld h,l			;6f06	65 	e 
	jr nz,$+35		;6f07	20 21 	  ! 
	ld hl,02220h		;6f09	21 20 22 	!   " 
	ld a,(00dfeh)		;6f0c	3a fe 0d 	: . . 
	inc bc			;6f0f	03 	. 
	ld (iy+000h),c		;6f10	fd 71 00 	. q . 
	call po,03432h		;6f13	e4 32 34 	. 2 4 
	jr nc,l6f26h		;6f16	30 0e 	0 . 
	nop			;6f18	00 	. 
	nop			;6f19	00 	. 
	ret p			;6f1a	f0 	. 
	nop			;6f1b	00 	. 
l6f1ch:
	nop			;6f1c	00 	. 
	inc l			;6f1d	2c 	, 
	ld (03332h),a		;6f1e	32 32 33 	2 2 3 
	ld c,000h		;6f21	0e 00 	. . 
l6f23h:
	nop			;6f23	00 	. 
	rst 18h			;6f24	df 	. 
	nop			;6f25	00 	. 
l6f26h:
	nop			;6f26	00 	. 
	inc l			;6f27	2c 	, 
	dec (hl)			;6f28	35 	5 
	ld c,000h		;6f29	0e 00 	. . 
	nop			;6f2b	00 	. 
	dec b			;6f2c	05 	. 
	nop			;6f2d	00 	. 
	nop			;6f2e	00 	. 
	inc l			;6f2f	2c 	, 
	ld sp,03239h		;6f30	31 39 32 	1 9 2 
	ld c,000h		;6f33	0e 00 	. . 
	nop			;6f35	00 	. 
	ret nz			;6f36	c0 	. 
	nop			;6f37	00 	. 
	nop			;6f38	00 	. 
	inc l			;6f39	2c 	, 
	ld sp,03838h		;6f3a	31 38 38 	1 8 8 
	ld c,000h		;6f3d	0e 00 	. . 
	nop			;6f3f	00 	. 
	cp h			;6f40	bc 	. 
	nop			;6f41	00 	. 
	nop			;6f42	00 	. 
l6f43h:
	inc l			;6f43	2c 	, 
	dec (hl)			;6f44	35 	5 
	ld c,000h		;6f45	0e 00 	. . 
	nop			;6f47	00 	. 
l6f48h:
	dec b			;6f48	05 	. 
	nop			;6f49	00 	. 
	nop			;6f4a	00 	. 
	inc l			;6f4b	2c 	, 
l6f4ch:
	ld sp,03438h		;6f4c	31 38 34 	1 8 4 
	ld c,000h		;6f4f	0e 00 	. . 
	nop			;6f51	00 	. 
	cp b			;6f52	b8 	. 
l6f53h:
	nop			;6f53	00 	. 
l6f54h:
	nop			;6f54	00 	. 
	inc l			;6f55	2c 	, 
	ld sp,03735h		;6f56	31 35 37 	1 5 7 
l6f59h:
	ld c,000h		;6f59	0e 00 	. . 
	nop			;6f5b	00 	. 
	sbc a,l			;6f5c	9d 	. 
	nop			;6f5d	00 	. 
	nop			;6f5e	00 	. 
	inc l			;6f5f	2c 	, 
	ld (0000eh),a		;6f60	32 0e 00 	2 . . 
	nop			;6f63	00 	. 
l6f64h:
	ld (bc),a			;6f64	02 	. 
	nop			;6f65	00 	. 
	nop			;6f66	00 	. 
l6f67h:
	inc l			;6f67	2c 	, 
	ld sp,03138h		;6f68	31 38 31 	1 8 1 
	ld c,000h		;6f6b	0e 00 	. . 
	nop			;6f6d	00 	. 
	or l			;6f6e	b5 	. 
	nop			;6f6f	00 	. 
	nop			;6f70	00 	. 
	inc l			;6f71	2c 	, 
l6f72h:
	ld sp,03437h		;6f72	31 37 34 	1 7 4 
	ld c,000h		;6f75	0e 00 	. . 
	nop			;6f77	00 	. 
	xor (hl)			;6f78	ae 	. 
	nop			;6f79	00 	. 
	nop			;6f7a	00 	. 
	inc l			;6f7b	2c 	, 
	ld (hl),00eh		;6f7c	36 0e 	6 . 
	nop			;6f7e	00 	. 
	nop			;6f7f	00 	. 
	ld b,000h		;6f80	06 00 	. . 
	nop			;6f82	00 	. 
	dec c			;6f83	0d 	. 
	inc b			;6f84	04 	. 
	ld b,05bh		;6f85	06 5b 	. [ 
	nop			;6f87	00 	. 
	pop af			;6f88	f1 	. 
	ld h,e			;6f89	63 	c 
	inc h			;6f8a	24 	$ 
	dec a			;6f8b	3d 	= 
	ld (07245h),hl		;6f8c	22 45 72 	" E r 
	ld h,l			;6f8f	65 	e 
	ld (hl),e			;6f90	73 	s 
	jr nz,l7007h		;6f91	20 74 	  t 
	ld h,c			;6f93	61 	a 
	ld l,(hl)			;6f94	6e 	n 
	jr nz,l700dh		;6f95	20 76 	  v 
	ld h,c			;6f97	61 	a 
	ld l,h			;6f98	6c 	l 
	ld l,c			;6f99	69 	i 
	ld h,l			;6f9a	65 	e 
	ld l,(hl)			;6f9b	6e 	n 
	ld (hl),h			;6f9c	74 	t 
	ld h,l			;6f9d	65 	e 
	jr nz,l7003h		;6f9e	20 63 	  c 
	ld l,a			;6fa0	6f 	o 
	ld l,l			;6fa1	6d 	m 
	ld l,a			;6fa2	6f 	o 
	jr nz,l7015h		;6fa3	20 70 	  p 
	ld h,c			;6fa5	61 	a 
	ld (hl),d			;6fa6	72 	r 
	ld h,c			;6fa7	61 	a 
	jr nz,l6fcah		;6fa8	20 20 	    
	jr nz,l6fcch		;6faa	20 20 	    
	jr nz,l7017h		;6fac	20 69 	  i 
	ld l,(hl)			;6fae	6e 	n 
	ld (hl),h			;6faf	74 	t 
	ld h,l			;6fb0	65 	e 
	ld l,(hl)			;6fb1	6e 	n 
	ld (hl),h			;6fb2	74 	t 
	ld h,c			;6fb3	61 	a 
	ld (hl),d			;6fb4	72 	r 
	ld l,h			;6fb5	6c 	l 
	ld l,a			;6fb6	6f 	o 
	jr nz,l7028h		;6fb7	20 6f 	  o 
	ld (hl),h			;6fb9	74 	t 
	ld (hl),d			;6fba	72 	r 
	ld h,c			;6fbb	61 	a 
	jr nz,l7034h		;6fbc	20 76 	  v 
	ld h,l			;6fbe	65 	e 
	ld a,d			;6fbf	7a 	z 
	jr nz,l7001h		;6fc0	20 3f 	  ? 
	jr nz,$+80		;6fc2	20 4e 	  N 
	ld c,a			;6fc4	4f 	O 
	jr nz,l7013h		;6fc5	20 4c 	  L 
	ld c,a			;6fc7	4f 	O 
	jr nz,l6feah		;6fc8	20 20 	    
l6fcah:
	jr nz,$+34		;6fca	20 20 	    
l6fcch:
	jr nz,l701eh		;6fcc	20 50 	  P 
	ld c,c			;6fce	49 	I 
	ld b,l			;6fcf	45 	E 
	ld c,(hl)			;6fd0	4e 	N 
	ld d,e			;6fd1	53 	S 
	ld b,l			;6fd2	45 	E 
	ld d,e			;6fd3	53 	S 
	jr nz,l701ah		;6fd4	20 44 	  D 
	ld b,l			;6fd6	45 	E 
	ld c,l			;6fd7	4d 	M 
	ld b,c			;6fd8	41 	A 
	ld d,e			;6fd9	53 	S 
	ld c,c			;6fda	49 	I 
	ld b,c			;6fdb	41 	A 
	ld b,h			;6fdc	44 	D 
	ld c,a			;6fdd	4f 	O 
	ld hl,03a22h		;6fde	21 22 3a 	! " : 
	cp 00dh		;6fe1	fe 0d 	. . 
	inc b			;6fe3	04 	. 
	rlca			;6fe4	07 	. 
	ld (hl),c			;6fe5	71 	q 
	nop			;6fe6	00 	. 
	call po,03032h		;6fe7	e4 32 30 	. 2 0 
l6feah:
	scf			;6fea	37 	7 
	ld c,000h		;6feb	0e 00 	. . 
	nop			;6fed	00 	. 
	rst 8			;6fee	cf 	. 
	nop			;6fef	00 	. 
	nop			;6ff0	00 	. 
	inc l			;6ff1	2c 	, 
	ld (03035h),a		;6ff2	32 35 30 	2 5 0 
	ld c,000h		;6ff5	0e 00 	. . 
	nop			;6ff7	00 	. 
	jp m,00000h		;6ff8	fa 00 00 	. . . 
	inc l			;6ffb	2c 	, 
	inc sp			;6ffc	33 	3 
	ld c,000h		;6ffd	0e 00 	. . 
	nop			;6fff	00 	. 
	inc bc			;7000	03 	. 
l7001h:
	nop			;7001	00 	. 
	nop			;7002	00 	. 
l7003h:
	inc l			;7003	2c 	, 
	ld (03134h),a		;7004	32 34 31 	2 4 1 
l7007h:
	ld c,000h		;7007	0e 00 	. . 
	nop			;7009	00 	. 
	pop af			;700a	f1 	. 
	nop			;700b	00 	. 
	nop			;700c	00 	. 
l700dh:
	inc l			;700d	2c 	, 
	ld (03334h),a		;700e	32 34 33 	2 4 3 
	ld c,000h		;7011	0e 00 	. . 
l7013h:
	nop			;7013	00 	. 
	di			;7014	f3 	. 
l7015h:
	nop			;7015	00 	. 
	nop			;7016	00 	. 
l7017h:
	inc l			;7017	2c 	, 
	ld (hl),00eh		;7018	36 0e 	6 . 
l701ah:
	nop			;701a	00 	. 
	nop			;701b	00 	. 
	ld b,000h		;701c	06 00 	. . 
l701eh:
	nop			;701e	00 	. 
	inc l			;701f	2c 	, 
	ld sp,03039h		;7020	31 39 30 	1 9 0 
	ld c,000h		;7023	0e 00 	. . 
	nop			;7025	00 	. 
	cp (hl)			;7026	be 	. 
	nop			;7027	00 	. 
l7028h:
	nop			;7028	00 	. 
	inc l			;7029	2c 	, 
	ld (03435h),a		;702a	32 35 34 	2 5 4 
	ld c,000h		;702d	0e 00 	. . 
	nop			;702f	00 	. 
	cp 000h		;7030	fe 00 	. . 
	nop			;7032	00 	. 
	inc l			;7033	2c 	, 
l7034h:
	ld sp,0000eh		;7034	31 0e 00 	1 . . 
	nop			;7037	00 	. 
	ld bc,00000h		;7038	01 00 00 	. . . 
	inc l			;703b	2c 	, 
	ld sp,03435h		;703c	31 35 34 	1 5 4 
	ld c,000h		;703f	0e 00 	. . 
	nop			;7041	00 	. 
	sbc a,d			;7042	9a 	. 
	nop			;7043	00 	. 
	nop			;7044	00 	. 
	inc l			;7045	2c 	, 
	ld (03233h),a		;7046	32 33 32 	2 3 2 
	ld c,000h		;7049	0e 00 	. . 
	nop			;704b	00 	. 
	ret pe			;704c	e8 	. 
	nop			;704d	00 	. 
	nop			;704e	00 	. 
	inc l			;704f	2c 	, 
	ld (0000eh),a		;7050	32 0e 00 	2 . . 
	nop			;7053	00 	. 
	ld (bc),a			;7054	02 	. 
	nop			;7055	00 	. 
	nop			;7056	00 	. 
	dec c			;7057	0d 	. 
	inc b			;7058	04 	. 
	djnz $+72		;7059	10 46 	. F 
	nop			;705b	00 	. 
	pop af			;705c	f1 	. 
	ld h,e			;705d	63 	c 
	inc h			;705e	24 	$ 
	dec a			;705f	3d 	= 
	ld (07245h),hl		;7060	22 45 72 	" E r 
	ld h,l			;7063	65 	e 
	ld (hl),e			;7064	73 	s 
	jr nz,l70cbh		;7065	20 64 	  d 
	ld h,l			;7067	65 	e 
	ld l,l			;7068	6d 	m 
	ld h,c			;7069	61 	a 
	ld (hl),e			;706a	73 	s 
	ld l,c			;706b	69 	i 
	ld h,c			;706c	61 	a 
	ld h,h			;706d	64 	d 
	ld l,a			;706e	6f 	o 
	jr nz,$+113		;706f	20 6f 	  o 
	ld (hl),e			;7071	73 	s 
	ld h,c			;7072	61 	a 
	ld h,h			;7073	64 	d 
	ld l,a			;7074	6f 	o 
	ld l,020h		;7075	2e 20 	.   
	ld d,l			;7077	55 	U 
	ld (hl),h			;7078	74 	t 
	ld l,c			;7079	69 	i 
	ld l,h			;707a	6c 	l 
	ld l,c			;707b	69 	i 
	ld a,d			;707c	7a 	z 
	ld h,c			;707d	61 	a 
	jr nz,$+34		;707e	20 20 	    
	jr nz,l70f6h		;7080	20 74 	  t 
	ld (hl),l			;7082	75 	u 
	jr nz,l70e8h		;7083	20 63 	  c 
	ld h,l			;7085	65 	e 
	ld (hl),d			;7086	72 	r 
	ld h,l			;7087	65 	e 
	ld h,d			;7088	62 	b 
	ld (hl),d			;7089	72 	r 
	ld l,a			;708a	6f 	o 
	jr nz,l70eeh		;708b	20 61 	  a 
	jr nz,$+114		;708d	20 70 	  p 
	ld h,c			;708f	61 	a 
	ld (hl),d			;7090	72 	r 
	ld (hl),h			;7091	74 	t 
	ld l,c			;7092	69 	i 
	ld (hl),d			;7093	72 	r 
	jr nz,l70fah		;7094	20 64 	  d 
	ld h,l			;7096	65 	e 
	jr nz,l70fah		;7097	20 61 	  a 
	ld l,b			;7099	68 	h 
	ld l,a			;709a	6f 	o 
	ld (hl),d			;709b	72 	r 
	ld h,c			;709c	61 	a 
	ld l,022h		;709d	2e 22 	. " 
	ld a,(00dfeh)		;709f	3a fe 0d 	: . . 
	inc b			;70a2	04 	. 
	ld de,00071h		;70a3	11 71 00 	. q . 
	call po,03432h		;70a6	e4 32 34 	. 2 4 
	ld sp,0000eh		;70a9	31 0e 00 	1 . . 
	nop			;70ac	00 	. 
	pop af			;70ad	f1 	. 
	nop			;70ae	00 	. 
	nop			;70af	00 	. 
	inc l			;70b0	2c 	, 
	ld sp,03338h		;70b1	31 38 33 	1 8 3 
	ld c,000h		;70b4	0e 00 	. . 
	nop			;70b6	00 	. 
	or a			;70b7	b7 	. 
	nop			;70b8	00 	. 
	nop			;70b9	00 	. 
	inc l			;70ba	2c 	, 
	ld sp,0000eh		;70bb	31 0e 00 	1 . . 
	nop			;70be	00 	. 
	ld bc,00000h		;70bf	01 00 00 	. . . 
	inc l			;70c2	2c 	, 
	ld (03432h),a		;70c3	32 32 34 	2 2 4 
	ld c,000h		;70c6	0e 00 	. . 
	nop			;70c8	00 	. 
	ret po			;70c9	e0 	. 
	nop			;70ca	00 	. 
l70cbh:
	nop			;70cb	00 	. 
	inc l			;70cc	2c 	, 
	ld sp,03835h		;70cd	31 35 38 	1 5 8 
	ld c,000h		;70d0	0e 00 	. . 
	nop			;70d2	00 	. 
	sbc a,(hl)			;70d3	9e 	. 
	nop			;70d4	00 	. 
	nop			;70d5	00 	. 
	inc l			;70d6	2c 	, 
	ld (0000eh),a		;70d7	32 0e 00 	2 . . 
	nop			;70da	00 	. 
	ld (bc),a			;70db	02 	. 
	nop			;70dc	00 	. 
	nop			;70dd	00 	. 
	inc l			;70de	2c 	, 
	ld sp,03934h		;70df	31 34 39 	1 4 9 
	ld c,000h		;70e2	0e 00 	. . 
	nop			;70e4	00 	. 
	sub l			;70e5	95 	. 
	nop			;70e6	00 	. 
	nop			;70e7	00 	. 
l70e8h:
	inc l			;70e8	2c 	, 
	ld sp,03637h		;70e9	31 37 36 	1 7 6 
	ld c,000h		;70ec	0e 00 	. . 
l70eeh:
	nop			;70ee	00 	. 
	or b			;70ef	b0 	. 
	nop			;70f0	00 	. 
	nop			;70f1	00 	. 
	inc l			;70f2	2c 	, 
	ld sp,0000eh		;70f3	31 0e 00 	1 . . 
l70f6h:
	nop			;70f6	00 	. 
	ld bc,00000h		;70f7	01 00 00 	. . . 
l70fah:
	inc l			;70fa	2c 	, 
	ld sp,03533h		;70fb	31 33 35 	1 3 5 
	ld c,000h		;70fe	0e 00 	. . 
	nop			;7100	00 	. 
	add a,a			;7101	87 	. 
	nop			;7102	00 	. 
	nop			;7103	00 	. 
	inc l			;7104	2c 	, 
	ld sp,03537h		;7105	31 37 35 	1 7 5 
	ld c,000h		;7108	0e 00 	. . 
	nop			;710a	00 	. 
	xor a			;710b	af 	. 
	nop			;710c	00 	. 
	nop			;710d	00 	. 
	inc l			;710e	2c 	, 
	ld (0000eh),a		;710f	32 0e 00 	2 . . 
	nop			;7112	00 	. 
	ld (bc),a			;7113	02 	. 
	nop			;7114	00 	. 
	nop			;7115	00 	. 
l7116h:
	dec c			;7116	0d 	. 
	inc b			;7117	04 	. 
	ld a,(de)			;7118	1a 	. 
	ld e,b			;7119	58 	X 
	nop			;711a	00 	. 
	pop af			;711b	f1 	. 
	ld h,e			;711c	63 	c 
	inc h			;711d	24 	$ 
	dec a			;711e	3d 	= 
	ld (l6153h),hl		;711f	22 53 61 	" S a 
	ld l,h			;7122	6c 	l 
	ld l,c			;7123	69 	i 
	ld (hl),e			;7124	73 	s 
	ld (hl),h			;7125	74 	t 
	ld h,l			;7126	65 	e 
	jr nz,l718ch		;7127	20 63 	  c 
	ld l,a			;7129	6f 	o 
	ld l,(hl)			;712a	6e 	n 
	jr nz,$+120		;712b	20 76 	  v 
	ld l,c			;712d	69 	i 
	ld h,h			;712e	64 	d 
	ld h,c			;712f	61 	a 
	ld hl,02021h		;7130	21 21 20 	! !   
	ld b,e			;7133	43 	C 
	ld (hl),d			;7134	72 	r 
	ld h,l			;7135	65 	e 
	ld h,l			;7136	65 	e 
	ld (hl),e			;7137	73 	s 
	jr nz,$+115		;7138	20 71 	  q 
	ld (hl),l			;713a	75 	u 
	ld h,l			;713b	65 	e 
	jr nz,l715eh		;713c	20 20 	    
	jr nz,l7160h		;713e	20 20 	    
	ld (hl),e			;7140	73 	s 
	ld l,a			;7141	6f 	o 
	ld h,d			;7142	62 	b 
	ld (hl),d			;7143	72 	r 
	ld h,l			;7144	65 	e 
	halt			;7145	76 	v 
	ld l,c			;7146	69 	i 
	halt			;7147	76 	v 
	ld l,c			;7148	69 	i 
	ld (hl),d			;7149	72 	r 
	ld h,c			;714a	61 	a 
	ld (hl),e			;714b	73 	s 
	jr nz,$+113		;714c	20 6f 	  o 
	ld (hl),h			;714e	74 	t 
	ld (hl),d			;714f	72 	r 
	ld h,c			;7150	61 	a 
	jr nz,l71c9h		;7151	20 76 	  v 
	ld h,l			;7153	65 	e 
	ld a,d			;7154	7a 	z 
	ccf			;7155	3f 	? 
	jr nz,$+34		;7156	20 20 	    
	jr nz,$+34		;7158	20 20 	    
	jr nz,l717ch		;715a	20 20 	    
	jr nz,l717eh		;715c	20 20 	    
l715eh:
	jr nz,l7180h		;715e	20 20 	    
l7160h:
	ld b,h			;7160	44 	D 
	ld b,l			;7161	45 	E 
	ld c,l			;7162	4d 	M 
	ld d,l			;7163	55 	U 
	ld b,l			;7164	45 	E 
	ld d,e			;7165	53 	S 
	ld d,h			;7166	54 	T 
	ld d,d			;7167	52 	R 
	ld b,c			;7168	41 	A 
	ld c,h			;7169	4c 	L 
	ld c,a			;716a	4f 	O 
	jr nz,$+35		;716b	20 21 	  ! 
	ld hl,02221h		;716d	21 21 22 	! ! " 
	ld a,(00dfeh)		;7170	3a fe 0d 	: . . 
	inc b			;7173	04 	. 
	dec de			;7174	1b 	. 
	ld (hl),d			;7175	72 	r 
	nop			;7176	00 	. 
	jr nz,$-26		;7177	20 e4 	  . 
	ld (03930h),a		;7179	32 30 39 	2 0 9 
l717ch:
	ld c,000h		;717c	0e 00 	. . 
l717eh:
	nop			;717e	00 	. 
	pop de			;717f	d1 	. 
l7180h:
	nop			;7180	00 	. 
	nop			;7181	00 	. 
	inc l			;7182	2c 	, 
	ld sp,03533h		;7183	31 33 35 	1 3 5 
	ld c,000h		;7186	0e 00 	. . 
	nop			;7188	00 	. 
	add a,a			;7189	87 	. 
	nop			;718a	00 	. 
	nop			;718b	00 	. 
l718ch:
	inc l			;718c	2c 	, 
	ld sp,0000eh		;718d	31 0e 00 	1 . . 
	nop			;7190	00 	. 
	ld bc,00000h		;7191	01 00 00 	. . . 
	inc l			;7194	2c 	, 
	ld sp,03538h		;7195	31 38 35 	1 8 5 
	ld c,000h		;7198	0e 00 	. . 
	nop			;719a	00 	. 
	cp c			;719b	b9 	. 
	nop			;719c	00 	. 
	nop			;719d	00 	. 
	inc l			;719e	2c 	, 
	ld sp,03134h		;719f	31 34 31 	1 4 1 
	ld c,000h		;71a2	0e 00 	. . 
	nop			;71a4	00 	. 
	adc a,l			;71a5	8d 	. 
	nop			;71a6	00 	. 
	nop			;71a7	00 	. 
	inc l			;71a8	2c 	, 
	ld sp,0000eh		;71a9	31 0e 00 	1 . . 
	nop			;71ac	00 	. 
	ld bc,00000h		;71ad	01 00 00 	. . . 
	inc l			;71b0	2c 	, 
	ld sp,03233h		;71b1	31 33 32 	1 3 2 
	ld c,000h		;71b4	0e 00 	. . 
	nop			;71b6	00 	. 
	add a,h			;71b7	84 	. 
	nop			;71b8	00 	. 
	nop			;71b9	00 	. 
	inc l			;71ba	2c 	, 
	ld sp,03034h		;71bb	31 34 30 	1 4 0 
	ld c,000h		;71be	0e 00 	. . 
	nop			;71c0	00 	. 
	adc a,h			;71c1	8c 	. 
	nop			;71c2	00 	. 
	nop			;71c3	00 	. 
	inc l			;71c4	2c 	, 
	inc sp			;71c5	33 	3 
	ld c,000h		;71c6	0e 00 	. . 
	nop			;71c8	00 	. 
l71c9h:
	inc bc			;71c9	03 	. 
	nop			;71ca	00 	. 
	nop			;71cb	00 	. 
	inc l			;71cc	2c 	, 
	ld (03030h),a		;71cd	32 30 30 	2 0 0 
	ld c,000h		;71d0	0e 00 	. . 
	nop			;71d2	00 	. 
	ret z			;71d3	c8 	. 
	nop			;71d4	00 	. 
	nop			;71d5	00 	. 
	inc l			;71d6	2c 	, 
	ld sp,03535h		;71d7	31 35 35 	1 5 5 
	ld c,000h		;71da	0e 00 	. . 
	nop			;71dc	00 	. 
	sbc a,e			;71dd	9b 	. 
	nop			;71de	00 	. 
	nop			;71df	00 	. 
	inc l			;71e0	2c 	, 
	ld (0000eh),a		;71e1	32 0e 00 	2 . . 
	nop			;71e4	00 	. 
	ld (bc),a			;71e5	02 	. 
	nop			;71e6	00 	. 
	nop			;71e7	00 	. 
	dec c			;71e8	0d 	. 
	inc b			;71e9	04 	. 
	inc h			;71ea	24 	$ 
	ld e,c			;71eb	59 	Y 
	nop			;71ec	00 	. 
	pop af			;71ed	f1 	. 
	ld h,e			;71ee	63 	c 
	inc h			;71ef	24 	$ 
	dec a			;71f0	3d 	= 
	ld (l6f4ch),hl		;71f1	22 4c 6f 	" L o 
	jr nz,l725eh		;71f4	20 68 	  h 
	ld h,c			;71f6	61 	a 
	ld (hl),e			;71f7	73 	s 
	jr nz,l7262h		;71f8	20 68 	  h 
	ld h,l			;71fa	65 	e 
	ld h,e			;71fb	63 	c 
	ld l,b			;71fc	68 	h 
	ld l,a			;71fd	6f 	o 
	jr nz,l7262h		;71fe	20 62 	  b 
	ld l,c			;7200	69 	i 
	ld h,l			;7201	65 	e 
	ld l,(hl)			;7202	6e 	n 
	ld l,020h		;7203	2e 20 	.   
	ld b,h			;7205	44 	D 
	ld h,l			;7206	65 	e 
	ld h,d			;7207	62 	b 
	ld h,l			;7208	65 	e 
	jr nz,$+106		;7209	20 68 	  h 
	ld h,c			;720b	61 	a 
	ld h,d			;720c	62 	b 
	ld h,l			;720d	65 	e 
	ld (hl),d			;720e	72 	r 
	jr nz,$+34		;720f	20 20 	    
	jr nz,l7286h		;7211	20 73 	  s 
	ld l,c			;7213	69 	i 
	ld h,h			;7214	64 	d 
	ld l,a			;7215	6f 	o 
	jr nz,$+102		;7216	20 64 	  d 
	ld h,l			;7218	65 	e 
	ld l,l			;7219	6d 	m 
	ld h,c			;721a	61 	a 
	ld (hl),e			;721b	73 	s 
	ld l,c			;721c	69 	i 
	ld h,c			;721d	61 	a 
	ld h,h			;721e	64 	d 
	ld l,a			;721f	6f 	o 
	jr nz,l7288h		;7220	20 66 	  f 
	ld h,c			;7222	61 	a 
	ld h,e			;7223	63 	c 
	ld l,c			;7224	69 	i 
	ld l,h			;7225	6c 	l 
	ld l,02eh		;7226	2e 2e 	. . 
	jr nz,l724ah		;7228	20 20 	    
	jr nz,$+34		;722a	20 20 	    
	jr nz,l724eh		;722c	20 20 	    
	jr nz,l7250h		;722e	20 20 	    
	jr nz,l7252h		;7230	20 20 	    
	ld d,b			;7232	50 	P 
	ld (hl),d			;7233	72 	r 
	ld (hl),l			;7234	75 	u 
	ld h,l			;7235	65 	e 
	ld h,d			;7236	62 	b 
	ld h,c			;7237	61 	a 
	jr nz,l72a9h		;7238	20 6f 	  o 
	ld (hl),h			;723a	74 	t 
	ld (hl),d			;723b	72 	r 
	ld h,c			;723c	61 	a 
	jr nz,$+120		;723d	20 76 	  v 
	ld h,l			;723f	65 	e 
	ld a,d			;7240	7a 	z 
	ld hl,03a22h		;7241	21 22 3a 	! " : 
	cp 00dh		;7244	fe 0d 	. . 
	inc b			;7246	04 	. 
	dec h			;7247	25 	% 
	ld (hl),c			;7248	71 	q 
	nop			;7249	00 	. 
l724ah:
	call po,03432h		;724a	e4 32 34 	. 2 4 
	dec (hl)			;724d	35 	5 
l724eh:
	ld c,000h		;724e	0e 00 	. . 
l7250h:
	nop			;7250	00 	. 
	push af			;7251	f5 	. 
l7252h:
	nop			;7252	00 	. 
	nop			;7253	00 	. 
	inc l			;7254	2c 	, 
	ld sp,03935h		;7255	31 35 39 	1 5 9 
	ld c,000h		;7258	0e 00 	. . 
	nop			;725a	00 	. 
	sbc a,a			;725b	9f 	. 
	nop			;725c	00 	. 
	nop			;725d	00 	. 
l725eh:
	inc l			;725e	2c 	, 
	ld (hl),00eh		;725f	36 0e 	6 . 
	nop			;7261	00 	. 
l7262h:
	nop			;7262	00 	. 
	ld b,000h		;7263	06 00 	. . 
	nop			;7265	00 	. 
	inc l			;7266	2c 	, 
	ld sp,03534h		;7267	31 34 35 	1 4 5 
	ld c,000h		;726a	0e 00 	. . 
	nop			;726c	00 	. 
	sub c			;726d	91 	. 
	nop			;726e	00 	. 
	nop			;726f	00 	. 
l7270h:
	inc l			;7270	2c 	, 
	ld sp,03637h		;7271	31 37 36 	1 7 6 
	ld c,000h		;7274	0e 00 	. . 
	nop			;7276	00 	. 
	or b			;7277	b0 	. 
	nop			;7278	00 	. 
	nop			;7279	00 	. 
	inc l			;727a	2c 	, 
	ld (hl),00eh		;727b	36 0e 	6 . 
	nop			;727d	00 	. 
	nop			;727e	00 	. 
	ld b,000h		;727f	06 00 	. . 
	nop			;7281	00 	. 
	inc l			;7282	2c 	, 
	ld sp,03939h		;7283	31 39 39 	1 9 9 
l7286h:
	ld c,000h		;7286	0e 00 	. . 
l7288h:
	nop			;7288	00 	. 
	rst 0			;7289	c7 	. 
	nop			;728a	00 	. 
	nop			;728b	00 	. 
	inc l			;728c	2c 	, 
	ld sp,03337h		;728d	31 37 33 	1 7 3 
	ld c,000h		;7290	0e 00 	. . 
	nop			;7292	00 	. 
	xor l			;7293	ad 	. 
	nop			;7294	00 	. 
	nop			;7295	00 	. 
	inc l			;7296	2c 	, 
	inc sp			;7297	33 	3 
	ld c,000h		;7298	0e 00 	. . 
	nop			;729a	00 	. 
	inc bc			;729b	03 	. 
	nop			;729c	00 	. 
	nop			;729d	00 	. 
	inc l			;729e	2c 	, 
	ld (03630h),a		;729f	32 30 36 	2 0 6 
	ld c,000h		;72a2	0e 00 	. . 
	nop			;72a4	00 	. 
	adc a,000h		;72a5	ce 00 	. . 
	nop			;72a7	00 	. 
	inc l			;72a8	2c 	, 
l72a9h:
	ld sp,03034h		;72a9	31 34 30 	1 4 0 
	ld c,000h		;72ac	0e 00 	. . 
	nop			;72ae	00 	. 
	adc a,h			;72af	8c 	. 
	nop			;72b0	00 	. 
	nop			;72b1	00 	. 
	inc l			;72b2	2c 	, 
	inc (hl)			;72b3	34 	4 
	ld c,000h		;72b4	0e 00 	. . 
	nop			;72b6	00 	. 
	inc b			;72b7	04 	. 
	nop			;72b8	00 	. 
	nop			;72b9	00 	. 
	dec c			;72ba	0d 	. 
	inc b			;72bb	04 	. 
	ld l,064h		;72bc	2e 64 	. d 
	nop			;72be	00 	. 
	pop af			;72bf	f1 	. 
	ld h,e			;72c0	63 	c 
	inc h			;72c1	24 	$ 
	dec a			;72c2	3d 	= 
	ld (l7551h),hl		;72c3	22 51 75 	" Q u 
	ld l,c			;72c6	69 	i 
	ld h,l			;72c7	65 	e 
	ld l,(hl)			;72c8	6e 	n 
	jr nz,$+106		;72c9	20 68 	  h 
	ld (hl),l			;72cb	75 	u 
	ld h,d			;72cc	62 	b 
	ld l,c			;72cd	69 	i 
	ld h,l			;72ce	65 	e 
	ld (hl),d			;72cf	72 	r 
	ld h,c			;72d0	61 	a 
	jr nz,l7343h		;72d1	20 70 	  p 
	ld h,l			;72d3	65 	e 
	ld l,(hl)			;72d4	6e 	n 
	ld (hl),e			;72d5	73 	s 
	ld h,c			;72d6	61 	a 
	ld h,h			;72d7	64 	d 
	ld l,a			;72d8	6f 	o 
	jr nz,$+115		;72d9	20 71 	  q 
	ld (hl),l			;72db	75 	u 
	ld h,l			;72dc	65 	e 
	jr nz,l72ffh		;72dd	20 20 	    
	jr nz,l7301h		;72df	20 20 	    
	jr nz,l7303h		;72e1	20 20 	    
	jr nz,l7351h		;72e3	20 6c 	  l 
	ld l,h			;72e5	6c 	l 
	ld h,l			;72e6	65 	e 
	ld h,a			;72e7	67 	g 
	ld h,c			;72e8	61 	a 
	ld (hl),d			;72e9	72 	r 
	ld l,c			;72ea	69 	i 
	ld h,c			;72eb	61 	a 
	ld (hl),e			;72ec	73 	s 
	jr nz,l7363h		;72ed	20 74 	  t 
	ld h,c			;72ef	61 	a 
	ld l,(hl)			;72f0	6e 	n 
l72f1h:
	jr nz,l735fh		;72f1	20 6c 	  l 
	ld h,l			;72f3	65 	e 
	ld l,d			;72f4	6a 	j 
	ld l,a			;72f5	6f 	o 
	ld (hl),e			;72f6	73 	s 
	jr nz,l731ah		;72f7	20 21 	  ! 
	jr nz,l733ch		;72f9	20 41 	  A 
	ld l,b			;72fb	68 	h 
	ld l,a			;72fc	6f 	o 
	ld (hl),d			;72fd	72 	r 
	ld h,c			;72fe	61 	a 
l72ffh:
	jr nz,$+34		;72ff	20 20 	    
l7301h:
	jr nz,l7323h		;7301	20 20 	    
l7303h:
	jr nz,l7373h		;7303	20 6e 	  n 
	ld l,a			;7305	6f 	o 
	jr nz,$+120		;7306	20 76 	  v 
	ld h,c			;7308	61 	a 
	ld a,c			;7309	79 	y 
	ld h,c			;730a	61 	a 
	ld (hl),e			;730b	73 	s 
	jr nz,l736fh		;730c	20 61 	  a 
	jr nz,l7378h		;730e	20 68 	  h 
	ld h,c			;7310	61 	a 
	ld h,e			;7311	63 	c 
	ld h,l			;7312	65 	e 
	ld (hl),d			;7313	72 	r 
	jr nz,$+118		;7314	20 74 	  t 
	ld l,a			;7316	6f 	o 
	ld l,(hl)			;7317	6e 	n 
	ld (hl),h			;7318	74 	t 
	ld h,l			;7319	65 	e 
l731ah:
	ld (hl),d			;731a	72 	r 
	ld l,c			;731b	69 	i 
	ld h,c			;731c	61 	a 
	ld (hl),e			;731d	73 	s 
	ld l,022h		;731e	2e 22 	. " 
	ld a,(00dfeh)		;7320	3a fe 0d 	: . . 
l7323h:
	inc b			;7323	04 	. 
	cpl			;7324	2f 	/ 
	ld (hl),c			;7325	71 	q 
	nop			;7326	00 	. 
	call po,03431h		;7327	e4 31 34 	. 1 4 
	jr nc,l733ah		;732a	30 0e 	0 . 
	nop			;732c	00 	. 
	nop			;732d	00 	. 
	adc a,h			;732e	8c 	. 
	nop			;732f	00 	. 
	nop			;7330	00 	. 
	inc l			;7331	2c 	, 
	ld sp,03035h		;7332	31 35 30 	1 5 0 
	ld c,000h		;7335	0e 00 	. . 
	nop			;7337	00 	. 
	sub (hl)			;7338	96 	. 
	nop			;7339	00 	. 
l733ah:
	nop			;733a	00 	. 
l733bh:
	inc l			;733b	2c 	, 
l733ch:
	inc sp			;733c	33 	3 
	ld c,000h		;733d	0e 00 	. . 
	nop			;733f	00 	. 
	inc bc			;7340	03 	. 
	nop			;7341	00 	. 
	nop			;7342	00 	. 
l7343h:
	inc l			;7343	2c 	, 
	ld (03132h),a		;7344	32 32 31 	2 2 1 
	ld c,000h		;7347	0e 00 	. . 
	nop			;7349	00 	. 
	defb 0ddh,000h,000h	;illegal sequence		;734a	dd 00 00 	. . . 
	inc l			;734d	2c 	, 
	ld sp,03733h		;734e	31 33 37 	1 3 7 
l7351h:
	ld c,000h		;7351	0e 00 	. . 
	nop			;7353	00 	. 
	adc a,c			;7354	89 	. 
	nop			;7355	00 	. 
	nop			;7356	00 	. 
	inc l			;7357	2c 	, 
	dec (hl)			;7358	35 	5 
	ld c,000h		;7359	0e 00 	. . 
	nop			;735b	00 	. 
	dec b			;735c	05 	. 
	nop			;735d	00 	. 
	nop			;735e	00 	. 
l735fh:
	inc l			;735f	2c 	, 
	ld sp,03438h		;7360	31 38 34 	1 8 4 
l7363h:
	ld c,000h		;7363	0e 00 	. . 
l7365h:
	nop			;7365	00 	. 
	cp b			;7366	b8 	. 
	nop			;7367	00 	. 
	nop			;7368	00 	. 
	inc l			;7369	2c 	, 
	ld sp,03734h		;736a	31 34 37 	1 4 7 
	ld c,000h		;736d	0e 00 	. . 
l736fh:
	nop			;736f	00 	. 
	sub e			;7370	93 	. 
	nop			;7371	00 	. 
	nop			;7372	00 	. 
l7373h:
	inc l			;7373	2c 	, 
	inc sp			;7374	33 	3 
	ld c,000h		;7375	0e 00 	. . 
	nop			;7377	00 	. 
l7378h:
	inc bc			;7378	03 	. 
	nop			;7379	00 	. 
	nop			;737a	00 	. 
	inc l			;737b	2c 	, 
	ld (03535h),a		;737c	32 35 35 	2 5 5 
	ld c,000h		;737f	0e 00 	. . 
	nop			;7381	00 	. 
	rst 38h			;7382	ff 	. 
	nop			;7383	00 	. 
	nop			;7384	00 	. 
	inc l			;7385	2c 	, 
	ld sp,03935h		;7386	31 35 39 	1 5 9 
	ld c,000h		;7389	0e 00 	. . 
	nop			;738b	00 	. 
	sbc a,a			;738c	9f 	. 
	nop			;738d	00 	. 
	nop			;738e	00 	. 
	inc l			;738f	2c 	, 
	ld (0000eh),a		;7390	32 0e 00 	2 . . 
	nop			;7393	00 	. 
	ld (bc),a			;7394	02 	. 
	nop			;7395	00 	. 
	nop			;7396	00 	. 
	dec c			;7397	0d 	. 
	inc b			;7398	04 	. 
	jr c,$+102		;7399	38 64 	8 d 
	nop			;739b	00 	. 
	pop af			;739c	f1 	. 
	ld h,e			;739d	63 	c 
	inc h			;739e	24 	$ 
	dec a			;739f	3d 	= 
	ld (07541h),hl		;73a0	22 41 75 	" A u 
	ld l,(hl)			;73a3	6e 	n 
	ld (hl),c			;73a4	71 	q 
	ld (hl),l			;73a5	75 	u 
	ld h,l			;73a6	65 	e 
	jr nz,l740eh		;73a7	20 65 	  e 
	ld (hl),e			;73a9	73 	s 
	ld (hl),h			;73aa	74 	t 
	ld h,l			;73ab	65 	e 
	ld (hl),e			;73ac	73 	s 
	jr nz,$+99		;73ad	20 61 	  a 
	ld h,a			;73af	67 	g 
	ld l,a			;73b0	6f 	o 
	ld (hl),h			;73b1	74 	t 
	ld h,c			;73b2	61 	a 
	ld h,h			;73b3	64 	d 
	ld l,a			;73b4	6f 	o 
	inc l			;73b5	2c 	, 
	ld l,l			;73b6	6d 	m 
	ld l,c			;73b7	69 	i 
	ld h,l			;73b8	65 	e 
	ld l,(hl)			;73b9	6e 	n 
	ld (hl),h			;73ba	74 	t 
	ld (hl),d			;73bb	72 	r 
	ld h,c			;73bc	61 	a 
	ld (hl),e			;73bd	73 	s 
	jr nz,l73e0h		;73be	20 20 	    
	jr nz,l7437h		;73c0	20 75 	  u 
	ld l,(hl)			;73c2	6e 	n 
	ld h,c			;73c3	61 	a 
	jr nz,l743ch		;73c4	20 76 	  v 
	ld l,c			;73c6	69 	i 
	ld h,h			;73c7	64 	d 
	ld h,c			;73c8	61 	a 
	jr nz,l7433h		;73c9	20 68 	  h 
	ld (hl),l			;73cb	75 	u 
	ld l,l			;73cc	6d 	m 
	ld h,c			;73cd	61 	a 
	ld l,(hl)			;73ce	6e 	n 
	ld h,c			;73cf	61 	a 
	jr nz,l7437h		;73d0	20 65 	  e 
	ld (hl),e			;73d2	73 	s 
	ld (hl),h			;73d3	74 	t 
	ld h,l			;73d4	65 	e 
	jr nz,l743ch		;73d5	20 65 	  e 
	ld l,(hl)			;73d7	6e 	n 
	jr nz,l744ah		;73d8	20 70 	  p 
	ld h,l			;73da	65 	e 
	ld l,h			;73db	6c 	l 
	ld l,c			;73dc	69 	i 
	dec l			;73dd	2d 	- 
	jr nz,l7400h		;73de	20 20 	    
l73e0h:
	jr nz,$+105		;73e0	20 67 	  g 
	ld (hl),d			;73e2	72 	r 
	ld l,a			;73e3	6f 	o 
	inc l			;73e4	2c 	, 
	jr nz,l7455h		;73e5	20 6e 	  n 
	ld l,a			;73e7	6f 	o 
	jr nz,$+114		;73e8	20 70 	  p 
	ld (hl),l			;73ea	75 	u 
	ld h,l			;73eb	65 	e 
	ld h,h			;73ec	64 	d 
	ld h,l			;73ed	65 	e 
	ld (hl),e			;73ee	73 	s 
	jr nz,l7455h		;73ef	20 64 	  d 
l73f1h:
	ld h,l			;73f1	65 	e 
	ld (hl),e			;73f2	73 	s 
	ld h,e			;73f3	63 	c 
	ld h,c			;73f4	61 	a 
	ld l,(hl)			;73f5	6e 	n 
	ld (hl),e			;73f6	73 	s 
	ld h,c			;73f7	61 	a 
	ld (hl),d			;73f8	72 	r 
	jr nz,l741ch		;73f9	20 21 	  ! 
	ld hl,03a22h		;73fb	21 22 3a 	! " : 
	cp 00dh		;73fe	fe 0d 	. . 
l7400h:
	inc b			;7400	04 	. 
	add hl,sp			;7401	39 	9 
	ld (hl),c			;7402	71 	q 
	nop			;7403	00 	. 
	call po,03431h		;7404	e4 31 34 	. 1 4 
	scf			;7407	37 	7 
	ld c,000h		;7408	0e 00 	. . 
	nop			;740a	00 	. 
	sub e			;740b	93 	. 
	nop			;740c	00 	. 
	nop			;740d	00 	. 
l740eh:
	inc l			;740e	2c 	, 
	ld (03534h),a		;740f	32 34 35 	2 4 5 
	ld c,000h		;7412	0e 00 	. . 
	nop			;7414	00 	. 
	push af			;7415	f5 	. 
	nop			;7416	00 	. 
	nop			;7417	00 	. 
	inc l			;7418	2c 	, 
	inc (hl)			;7419	34 	4 
	ld c,000h		;741a	0e 00 	. . 
l741ch:
	nop			;741c	00 	. 
	inc b			;741d	04 	. 
	nop			;741e	00 	. 
	nop			;741f	00 	. 
	inc l			;7420	2c 	, 
	ld sp,03435h		;7421	31 35 34 	1 5 4 
	ld c,000h		;7424	0e 00 	. . 
	nop			;7426	00 	. 
	sbc a,d			;7427	9a 	. 
	nop			;7428	00 	. 
	nop			;7429	00 	. 
	inc l			;742a	2c 	, 
	ld (03233h),a		;742b	32 33 32 	2 3 2 
	ld c,000h		;742e	0e 00 	. . 
	nop			;7430	00 	. 
	ret pe			;7431	e8 	. 
	nop			;7432	00 	. 
l7433h:
	nop			;7433	00 	. 
	inc l			;7434	2c 	, 
	ld (hl),00eh		;7435	36 0e 	6 . 
l7437h:
	nop			;7437	00 	. 
	nop			;7438	00 	. 
	ld b,000h		;7439	06 00 	. . 
	nop			;743b	00 	. 
l743ch:
	inc l			;743c	2c 	, 
	ld (03931h),a		;743d	32 31 39 	2 1 9 
	ld c,000h		;7440	0e 00 	. . 
	nop			;7442	00 	. 
	in a,(000h)		;7443	db 00 	. . 
	nop			;7445	00 	. 
	inc l			;7446	2c 	, 
	ld sp,03534h		;7447	31 34 35 	1 4 5 
l744ah:
	ld c,000h		;744a	0e 00 	. . 
	nop			;744c	00 	. 
	sub c			;744d	91 	. 
	nop			;744e	00 	. 
	nop			;744f	00 	. 
	inc l			;7450	2c 	, 
	ld (hl),00eh		;7451	36 0e 	6 . 
	nop			;7453	00 	. 
	nop			;7454	00 	. 
l7455h:
	ld b,000h		;7455	06 00 	. . 
	nop			;7457	00 	. 
	inc l			;7458	2c 	, 
	ld sp,03837h		;7459	31 37 38 	1 7 8 
	ld c,000h		;745c	0e 00 	. . 
	nop			;745e	00 	. 
	or d			;745f	b2 	. 
	nop			;7460	00 	. 
	nop			;7461	00 	. 
	inc l			;7462	2c 	, 
	ld sp,03433h		;7463	31 33 34 	1 3 4 
	ld c,000h		;7466	0e 00 	. . 
	nop			;7468	00 	. 
	add a,(hl)			;7469	86 	. 
	nop			;746a	00 	. 
	nop			;746b	00 	. 
	inc l			;746c	2c 	, 
	inc (hl)			;746d	34 	4 
	ld c,000h		;746e	0e 00 	. . 
	nop			;7470	00 	. 
	inc b			;7471	04 	. 
	nop			;7472	00 	. 
	nop			;7473	00 	. 
	dec c			;7474	0d 	. 
	inc b			;7475	04 	. 
	ld b,d			;7476	42 	B 
	ld h,e			;7477	63 	c 
	nop			;7478	00 	. 
	pop af			;7479	f1 	. 
	ld h,e			;747a	63 	c 
	inc h			;747b	24 	$ 
	dec a			;747c	3d 	= 
	ld (l6f53h),hl		;747d	22 53 6f 	" S o 
	ld l,h			;7480	6c 	l 
	ld l,a			;7481	6f 	o 
	jr nz,l74f5h		;7482	20 71 	  q 
	ld (hl),l			;7484	75 	u 
	ld h,l			;7485	65 	e 
	ld h,h			;7486	64 	d 
	ld h,c			;7487	61 	a 
	jr nz,$+119		;7488	20 75 	  u 
	ld l,(hl)			;748a	6e 	n 
	ld h,c			;748b	61 	a 
	jr nz,$+114		;748c	20 70 	  p 
	ld h,l			;748e	65 	e 
	ld (hl),d			;748f	72 	r 
	ld (hl),e			;7490	73 	s 
	ld l,a			;7491	6f 	o 
	ld l,(hl)			;7492	6e 	n 
	ld h,c			;7493	61 	a 
	jr nz,l74fbh		;7494	20 65 	  e 
	ld l,(hl)			;7496	6e 	n 
	jr nz,l7505h		;7497	20 6c 	  l 
	ld h,c			;7499	61 	a 
	jr nz,l74bch		;749a	20 20 	    
	jr nz,l74beh		;749c	20 20 	    
	ld h,e			;749e	63 	c 
	ld l,c			;749f	69 	i 
	ld (hl),l			;74a0	75 	u 
	ld h,h			;74a1	64 	d 
	ld h,c			;74a2	61 	a 
	ld h,h			;74a3	64 	d 
	ld l,054h		;74a4	2e 54 	. T 
	ld (hl),l			;74a6	75 	u 
	jr nz,l7516h		;74a7	20 6d 	  m 
	ld l,c			;74a9	69 	i 
	ld (hl),e			;74aa	73 	s 
	ld l,c			;74ab	69 	i 
	ld l,a			;74ac	6f 	o 
	ld l,(hl)			;74ad	6e 	n 
	jr nz,l7511h		;74ae	20 61 	  a 
	ld h,e			;74b0	63 	c 
	ld h,c			;74b1	61 	a 
	ld h,d			;74b2	62 	b 
	ld h,c			;74b3	61 	a 
	ld (hl),d			;74b4	72 	r 
	ld h,c			;74b5	61 	a 
	jr nz,l74d8h		;74b6	20 20 	    
	jr nz,$+34		;74b8	20 20 	    
	jr nz,l74dch		;74ba	20 20 	    
l74bch:
	jr nz,l74deh		;74bc	20 20 	    
l74beh:
	ld (hl),b			;74be	70 	p 
	ld (hl),d			;74bf	72 	r 
	ld l,a			;74c0	6f 	o 
	ld l,(hl)			;74c1	6e 	n 
	ld (hl),h			;74c2	74 	t 
	ld l,a			;74c3	6f 	o 
	ld l,02eh		;74c4	2e 2e 	. . 
	ld l,020h		;74c6	2e 20 	.   
	jr nz,l753dh		;74c8	20 73 	  s 
	ld l,c			;74ca	69 	i 
	jr nz,$+117		;74cb	20 73 	  s 
	ld l,a			;74cd	6f 	o 
	ld h,d			;74ce	62 	b 
	ld (hl),d			;74cf	72 	r 
	ld h,l			;74d0	65 	e 
	halt			;74d1	76 	v 
	ld l,c			;74d2	69 	i 
	halt			;74d3	76 	v 
	ld h,l			;74d4	65 	e 
	ld (hl),e			;74d5	73 	s 
	jr nz,l74f9h		;74d6	20 21 	  ! 
l74d8h:
	ld (lfe3ah),hl		;74d8	22 3a fe 	" : . 
	dec c			;74db	0d 	. 
l74dch:
	inc b			;74dc	04 	. 
	ld b,e			;74dd	43 	C 
l74deh:
	ld (hl),c			;74de	71 	q 
	nop			;74df	00 	. 
	call po,03331h		;74e0	e4 31 33 	. 1 3 
l74e3h:
	ld (hl),00eh		;74e3	36 0e 	6 . 
l74e5h:
	nop			;74e5	00 	. 
	nop			;74e6	00 	. 
	adc a,b			;74e7	88 	. 
	nop			;74e8	00 	. 
	nop			;74e9	00 	. 
	inc l			;74ea	2c 	, 
	ld (03931h),a		;74eb	32 31 39 	2 1 9 
	ld c,000h		;74ee	0e 00 	. . 
	nop			;74f0	00 	. 
l74f1h:
	in a,(000h)		;74f1	db 00 	. . 
	nop			;74f3	00 	. 
	inc l			;74f4	2c 	, 
l74f5h:
	inc sp			;74f5	33 	3 
	ld c,000h		;74f6	0e 00 	. . 
	nop			;74f8	00 	. 
l74f9h:
	inc bc			;74f9	03 	. 
	nop			;74fa	00 	. 
l74fbh:
	nop			;74fb	00 	. 
	inc l			;74fc	2c 	, 
	ld (03034h),a		;74fd	32 34 30 	2 4 0 
	ld c,000h		;7500	0e 00 	. . 
	nop			;7502	00 	. 
	ret p			;7503	f0 	. 
	nop			;7504	00 	. 
l7505h:
	nop			;7505	00 	. 
	inc l			;7506	2c 	, 
	ld sp,03833h		;7507	31 33 38 	1 3 8 
	ld c,000h		;750a	0e 00 	. . 
	nop			;750c	00 	. 
	adc a,d			;750d	8a 	. 
	nop			;750e	00 	. 
	nop			;750f	00 	. 
	inc l			;7510	2c 	, 
l7511h:
	dec (hl)			;7511	35 	5 
	ld c,000h		;7512	0e 00 	. . 
	nop			;7514	00 	. 
	dec b			;7515	05 	. 
l7516h:
	nop			;7516	00 	. 
	nop			;7517	00 	. 
	inc l			;7518	2c 	, 
	ld (03732h),a		;7519	32 32 37 	2 2 7 
	ld c,000h		;751c	0e 00 	. . 
	nop			;751e	00 	. 
	ex (sp),hl			;751f	e3 	. 
	nop			;7520	00 	. 
	nop			;7521	00 	. 
	inc l			;7522	2c 	, 
	ld (03532h),a		;7523	32 32 35 	2 2 5 
	ld c,000h		;7526	0e 00 	. . 
	nop			;7528	00 	. 
	pop hl			;7529	e1 	. 
	nop			;752a	00 	. 
	nop			;752b	00 	. 
	inc l			;752c	2c 	, 
	inc sp			;752d	33 	3 
	ld c,000h		;752e	0e 00 	. . 
	nop			;7530	00 	. 
	inc bc			;7531	03 	. 
	nop			;7532	00 	. 
	nop			;7533	00 	. 
	inc l			;7534	2c 	, 
	ld sp,03336h		;7535	31 36 33 	1 6 3 
	ld c,000h		;7538	0e 00 	. . 
	nop			;753a	00 	. 
	and e			;753b	a3 	. 
	nop			;753c	00 	. 
l753dh:
	nop			;753d	00 	. 
	inc l			;753e	2c 	, 
	ld sp,03739h		;753f	31 39 37 	1 9 7 
	ld c,000h		;7542	0e 00 	. . 
	nop			;7544	00 	. 
	push bc			;7545	c5 	. 
	nop			;7546	00 	. 
	nop			;7547	00 	. 
	inc l			;7548	2c 	, 
	ld (hl),00eh		;7549	36 0e 	6 . 
	nop			;754b	00 	. 
	nop			;754c	00 	. 
	ld b,000h		;754d	06 00 	. . 
	nop			;754f	00 	. 
	dec c			;7550	0d 	. 
l7551h:
	rlca			;7551	07 	. 
	ret nc			;7552	d0 	. 
l7553h:
	and e			;7553	a3 	. 
	nop			;7554	00 	. 
	rst 20h			;7555	e7 	. 
	dec (hl)			;7556	35 	5 
	ld c,000h		;7557	0e 00 	. . 
	nop			;7559	00 	. 
	dec b			;755a	05 	. 
	nop			;755b	00 	. 
	nop			;755c	00 	. 
	ld a,(036dah)		;755d	3a da 36 	: . 6 
	ld c,000h		;7560	0e 00 	. . 
	nop			;7562	00 	. 
	ld b,000h		;7563	06 00 	. . 
	nop			;7565	00 	. 
	ld a,(03afbh)		;7566	3a fb 3a 	: . : 
	push af			;7569	f5 	. 
	jp c,00e33h		;756a	da 33 0e 	. 3 . 
	nop			;756d	00 	. 
	nop			;756e	00 	. 
	inc bc			;756f	03 	. 
	nop			;7570	00 	. 
	nop			;7571	00 	. 
	dec sp			;7572	3b 	; 
	ld (02020h),hl		;7573	22 20 20 	"     
	jr nz,l7598h		;7576	20 20 	    
	jr nz,$+34		;7578	20 20 	    
	jr nz,l759ch		;757a	20 20 	    
	jr nz,l759eh		;757c	20 20 	    
	jr nz,l75a0h		;757e	20 20 	    
	jr nz,$+34		;7580	20 20 	    
	jr nz,$+34		;7582	20 20 	    
	jr nz,l75a6h		;7584	20 20 	    
	jr nz,l75a8h		;7586	20 20 	    
	jr nz,$+34		;7588	20 20 	    
	jr nz,l75ach		;758a	20 20 	    
	jr nz,$+34		;758c	20 20 	    
	jr nz,l75b0h		;758e	20 20 	    
	jr nz,l75b2h		;7590	20 20 	    
	jr nz,l75b6h		;7592	20 22 	  " 
	dec sp			;7594	3b 	; 
	ld a,(l69ebh)		;7595	3a eb 69 	: . i 
l7598h:
	dec a			;7598	3d 	= 
	jr nc,l75a9h		;7599	30 0e 	0 . 
	nop			;759b	00 	. 
l759ch:
	nop			;759c	00 	. 
	nop			;759d	00 	. 
l759eh:
	nop			;759e	00 	. 
	nop			;759f	00 	. 
l75a0h:
	call z,03032h		;75a0	cc 32 30 	. 2 0 
	ld c,000h		;75a3	0e 00 	. . 
	nop			;75a5	00 	. 
l75a6h:
	inc d			;75a6	14 	. 
	nop			;75a7	00 	. 
l75a8h:
	nop			;75a8	00 	. 
l75a9h:
	ld a,(03bf5h)		;75a9	3a f5 3b 	: . ; 
l75ach:
	jp c,00e33h		;75ac	da 33 0e 	. 3 . 
	nop			;75af	00 	. 
l75b0h:
	nop			;75b0	00 	. 
	inc bc			;75b1	03 	. 
l75b2h:
	nop			;75b2	00 	. 
	nop			;75b3	00 	. 
	dec sp			;75b4	3b 	; 
	xor h			;75b5	ac 	. 
l75b6h:
	ld l,c			;75b6	69 	i 
	inc l			;75b7	2c 	, 
	inc sp			;75b8	33 	3 
	ld sp,0000eh		;75b9	31 0e 00 	1 . . 
	nop			;75bc	00 	. 
	rra			;75bd	1f 	. 
	nop			;75be	00 	. 
	nop			;75bf	00 	. 
	dec sp			;75c0	3b 	; 
	ld (02020h),hl		;75c1	22 20 20 	"     
	ld (03a3bh),hl		;75c4	22 3b 3a 	" ; : 
	di			;75c7	f3 	. 
	ld l,c			;75c8	69 	i 
	ld a,(ldaf5h)		;75c9	3a f5 da 	: . . 
	inc sp			;75cc	33 	3 
	ld c,000h		;75cd	0e 00 	. . 
	nop			;75cf	00 	. 
	inc bc			;75d0	03 	. 
	nop			;75d1	00 	. 
	nop			;75d2	00 	. 
	dec sp			;75d3	3b 	; 
	ld (02020h),hl		;75d4	22 20 20 	"     
	jr nz,l75f9h		;75d7	20 20 	    
	jr nz,$+34		;75d9	20 20 	    
	jr nz,l75fdh		;75db	20 20 	    
	jr nz,$+34		;75dd	20 20 	    
	jr nz,l7601h		;75df	20 20 	    
	jr nz,$+34		;75e1	20 20 	    
	jr nz,l7605h		;75e3	20 20 	    
	jr nz,l7607h		;75e5	20 20 	    
	jr nz,l7609h		;75e7	20 20 	    
	jr nz,l760bh		;75e9	20 20 	    
	jr nz,l760dh		;75eb	20 20 	    
	jr nz,$+34		;75ed	20 20 	    
	jr nz,$+34		;75ef	20 20 	    
	jr nz,l7613h		;75f1	20 20 	    
	jr nz,l7617h		;75f3	20 22 	  " 
	ld a,(00dfeh)		;75f5	3a fe 0d 	: . . 
	add hl,bc			;75f8	09 	. 
l75f9h:
	call nz,00087h		;75f9	c4 87 00 	. . . 
	push af			;75fc	f5 	. 
l75fdh:
	xor h			;75fd	ac 	. 
	ld (hl),00eh		;75fe	36 0e 	6 . 
	nop			;7600	00 	. 
l7601h:
	nop			;7601	00 	. 
	ld b,000h		;7602	06 00 	. . 
	nop			;7604	00 	. 
l7605h:
	inc l			;7605	2c 	, 
	scf			;7606	37 	7 
l7607h:
	ld c,000h		;7607	0e 00 	. . 
l7609h:
	nop			;7609	00 	. 
	rlca			;760a	07 	. 
l760bh:
	nop			;760b	00 	. 
	nop			;760c	00 	. 
l760dh:
	dec sp			;760d	3b 	; 
	in a,(031h)		;760e	db 31 	. 1 
	ld c,000h		;7610	0e 00 	. . 
	nop			;7612	00 	. 
l7613h:
	ld bc,00000h		;7613	01 00 00 	. . . 
	dec sp			;7616	3b 	; 
l7617h:
	jp c,00e36h		;7617	da 36 0e 	. 6 . 
	nop			;761a	00 	. 
	nop			;761b	00 	. 
	ld b,000h		;761c	06 00 	. . 
	nop			;761e	00 	. 
	dec sp			;761f	3b 	; 
	ld (02020h),hl		;7620	22 20 20 	"     
	jr nz,$+81		;7623	20 4f 	  O 
	ld (hl),h			;7625	74 	t 
	ld (hl),d			;7626	72 	r 
	ld l,a			;7627	6f 	o 
	jr nz,$+34		;7628	20 20 	    
	ld l,d			;762a	6a 	j 
	ld (hl),l			;762b	75 	u 
	ld h,l			;762c	65 	e 
	ld h,a			;762d	67 	g 
	ld l,a			;762e	6f 	o 
	jr nz,$+35		;762f	20 21 	  ! 
	jr nz,l7653h		;7631	20 20 	    
	ld (lac3bh),hl		;7633	22 3b ac 	" ; . 
	scf			;7636	37 	7 
	ld c,000h		;7637	0e 00 	. . 
	nop			;7639	00 	. 
	rlca			;763a	07 	. 
	nop			;763b	00 	. 
	nop			;763c	00 	. 
	inc l			;763d	2c 	, 
	scf			;763e	37 	7 
	ld c,000h		;763f	0e 00 	. . 
	nop			;7641	00 	. 
	rlca			;7642	07 	. 
	nop			;7643	00 	. 
	nop			;7644	00 	. 
	dec sp			;7645	3b 	; 
	ld (02020h),hl		;7646	22 20 20 	"     
	jr nz,l766bh		;7649	20 20 	    
	jr nz,$+34		;764b	20 20 	    
	jr nz,l766fh		;764d	20 20 	    
	jr nz,l7671h		;764f	20 20 	    
	jr nz,l7673h		;7651	20 20 	    
l7653h:
	jr nz,l7675h		;7653	20 20 	    
	jr nz,l7677h		;7655	20 20 	    
	jr nz,l7679h		;7657	20 20 	    
	ld (lac3bh),hl		;7659	22 3b ac 	" ; . 
	dec (hl)			;765c	35 	5 
	ld c,000h		;765d	0e 00 	. . 
	nop			;765f	00 	. 
	dec b			;7660	05 	. 
	nop			;7661	00 	. 
	nop			;7662	00 	. 
	inc l			;7663	2c 	, 
	scf			;7664	37 	7 
	ld c,000h		;7665	0e 00 	. . 
	nop			;7667	00 	. 
	rlca			;7668	07 	. 
	nop			;7669	00 	. 
	nop			;766a	00 	. 
l766bh:
	dec sp			;766b	3b 	; 
	ld (02020h),hl		;766c	22 20 20 	"     
l766fh:
	jr nz,l7691h		;766f	20 20 	    
l7671h:
	jr nz,l7693h		;7671	20 20 	    
l7673h:
	jr nz,l7695h		;7673	20 20 	    
l7675h:
	jr nz,l7697h		;7675	20 20 	    
l7677h:
	jr nz,l7699h		;7677	20 20 	    
l7679h:
	jr nz,$+34		;7679	20 20 	    
	jr nz,l769dh		;767b	20 20 	    
	jr nz,l769fh		;767d	20 20 	    
	ld (lfe3ah),hl		;767f	22 3a fe 	" : . 
	dec c			;7682	0d 	. 
	ld a,(bc)			;7683	0a 	. 
	jr z,l76cah		;7684	28 44 	( D 
	nop			;7686	00 	. 
	push af			;7687	f5 	. 
	xor h			;7688	ac 	. 
	ld (00e31h),a		;7689	32 31 0e 	2 1 . 
l768ch:
	nop			;768c	00 	. 
	nop			;768d	00 	. 
	dec d			;768e	15 	. 
	nop			;768f	00 	. 
l7690h:
	nop			;7690	00 	. 
l7691h:
	inc l			;7691	2c 	, 
	inc sp			;7692	33 	3 
l7693h:
	ld c,000h		;7693	0e 00 	. . 
l7695h:
	nop			;7695	00 	. 
	inc bc			;7696	03 	. 
l7697h:
	nop			;7697	00 	. 
l7698h:
	nop			;7698	00 	. 
l7699h:
	dec sp			;7699	3b 	; 
	jp c,00e37h		;769a	da 37 0e 	. 7 . 
l769dh:
	nop			;769d	00 	. 
	nop			;769e	00 	. 
l769fh:
	rlca			;769f	07 	. 
	nop			;76a0	00 	. 
	nop			;76a1	00 	. 
	dec sp			;76a2	3b 	; 
	in a,(031h)		;76a3	db 31 	. 1 
	ld c,000h		;76a5	0e 00 	. . 
	nop			;76a7	00 	. 
	ld bc,00000h		;76a8	01 00 00 	. . . 
	dec sp			;76ab	3b 	; 
	ld (05550h),hl		;76ac	22 50 55 	" P U 
	ld c,h			;76af	4c 	L 
	ld d,e			;76b0	53 	S 
	ld b,c			;76b1	41 	A 
l76b2h:
	jr nz,l7709h		;76b2	20 55 	  U 
	ld c,(hl)			;76b4	4e 	N 
	ld b,c			;76b5	41 	A 
l76b6h:
	jr nz,l770ch		;76b6	20 54 	  T 
	ld b,l			;76b8	45 	E 
	ld b,e			;76b9	43 	C 
	ld c,h			;76ba	4c 	L 
	ld b,c			;76bb	41 	A 
	jr nz,l770eh		;76bc	20 50 	  P 
l76beh:
	ld b,c			;76be	41 	A 
	ld d,d			;76bf	52 	R 
	ld b,c			;76c0	41 	A 
	jr nz,$+76		;76c1	20 4a 	  J 
l76c3h:
	ld d,l			;76c3	55 	U 
	ld b,a			;76c4	47 	G 
	ld b,c			;76c5	41 	A 
	ld d,d			;76c6	52 	R 
l76c7h:
	ld (lfe3ah),hl		;76c7	22 3a fe 	" : . 
l76cah:
	dec c			;76ca	0d 	. 
	dec bc			;76cb	0b 	. 
	cp b			;76cc	b8 	. 
	adc a,a			;76cd	8f 	. 
	nop			;76ce	00 	. 
	push af			;76cf	f5 	. 
	jp c,00e38h		;76d0	da 38 0e 	. 8 . 
	nop			;76d3	00 	. 
l76d4h:
	nop			;76d4	00 	. 
	ex af,af'			;76d5	08 	. 
	nop			;76d6	00 	. 
	nop			;76d7	00 	. 
	dec sp			;76d8	3b 	; 
	exx			;76d9	d9 	. 
	ld l,c			;76da	69 	i 
	ld l,(hl)			;76db	6e 	n 
	ld l,e			;76dc	6b 	k 
	dec sp			;76dd	3b 	; 
	ld (l8520h),hl		;76de	22 20 85 	"   . 
	adc a,b			;76e1	88 	. 
l76e2h:
	add a,l			;76e2	85 	. 
	adc a,b			;76e3	88 	. 
	adc a,d			;76e4	8a 	. 
	add a,e			;76e5	83 	. 
	add a,a			;76e6	87 	. 
	add a,e			;76e7	83 	. 
	add a,d			;76e8	82 	. 
	jr nz,l770bh		;76e9	20 20 	    
	adc a,d			;76eb	8a 	. 
	add a,e			;76ec	83 	. 
	add a,a			;76ed	87 	. 
	add a,e			;76ee	83 	. 
	add a,c			;76ef	81 	. 
	add a,a			;76f0	87 	. 
	add a,e			;76f1	83 	. 
	add a,d			;76f2	82 	. 
	adc a,l			;76f3	8d 	. 
	adc a,b			;76f4	88 	. 
	add a,h			;76f5	84 	. 
	add a,e			;76f6	83 	. 
	add a,(hl)			;76f7	86 	. 
	add a,l			;76f8	85 	. 
	jr nz,$-121		;76f9	20 85 	  . 
	jr nz,l771dh		;76fb	20 20 	    
	jr nz,l771fh		;76fd	20 20 	    
	jr nz,$-116		;76ff	20 8a 	  . 
	adc a,d			;7701	8a 	. 
	add a,l			;7702	85 	. 
	adc a,d			;7703	8a 	. 
	add a,a			;7704	87 	. 
	jr nz,l768ch		;7705	20 85 	  . 
	jr nz,l7729h		;7707	20 20 	    
l7709h:
	jr nz,l7690h		;7709	20 85 	  . 
l770bh:
	add a,a			;770b	87 	. 
l770ch:
	jr nz,l7693h		;770c	20 85 	  . 
l770eh:
	jr nz,l7730h		;770e	20 20 	    
	add a,l			;7710	85 	. 
	jr nz,l7698h		;7711	20 85 	  . 
	add a,d			;7713	82 	. 
	adc a,d			;7714	8a 	. 
	adc a,d			;7715	8a 	. 
	jr nz,l7738h		;7716	20 20 	    
	add a,l			;7718	85 	. 
	adc a,l			;7719	8d 	. 
	add a,d			;771a	82 	. 
	jr nz,l773dh		;771b	20 20 	    
l771dh:
	jr nz,l773fh		;771d	20 20 	    
l771fh:
	adc a,l			;771f	8d 	. 
	add a,e			;7720	83 	. 
	adc a,(hl)			;7721	8e 	. 
	add a,l			;7722	85 	. 
	add a,a			;7723	87 	. 
	add a,l			;7724	85 	. 
	jr nz,l76b2h		;7725	20 8b 	  . 
	jr nz,l7749h		;7727	20 20 	    
l7729h:
	jr nz,l76b6h		;7729	20 8b 	  . 
	add a,e			;772b	83 	. 
	adc a,d			;772c	8a 	. 
	add a,l			;772d	85 	. 
	jr nz,l7750h		;772e	20 20 	    
l7730h:
	adc a,e			;7730	8b 	. 
	jr nz,l76beh		;7731	20 8b 	  . 
	add a,e			;7733	83 	. 
	adc a,(hl)			;7734	8e 	. 
	add a,(hl)			;7735	86 	. 
	jr nz,l7758h		;7736	20 20 	    
l7738h:
	add a,l			;7738	85 	. 
	add a,a			;7739	87 	. 
	adc a,b			;773a	88 	. 
	jr nz,$+34		;773b	20 20 	    
l773dh:
	jr nz,l76c3h		;773d	20 84 	  . 
l773fh:
	adc a,d			;773f	8a 	. 
	jr nz,l76c7h		;7740	20 85 	  . 
	add a,l			;7742	85 	. 
	add a,c			;7743	81 	. 
	adc a,a			;7744	8f 	. 
	jr nz,$-116		;7745	20 8a 	  . 
	jr nz,l7769h		;7747	20 20 	    
l7749h:
	add a,l			;7749	85 	. 
	add a,d			;774a	82 	. 
	jr nz,l76d4h		;774b	20 87 	  . 
	add a,l			;774d	85 	. 
	jr nz,l7770h		;774e	20 20 	    
l7750h:
	adc a,d			;7750	8a 	. 
	add a,l			;7751	85 	. 
	jr nz,$+34		;7752	20 20 	    
	add a,l			;7754	85 	. 
	add a,c			;7755	81 	. 
	adc a,h			;7756	8c 	. 
	adc a,c			;7757	89 	. 
l7758h:
	add a,l			;7758	85 	. 
	jr nz,l76e2h		;7759	20 87 	  . 
	adc a,b			;775b	88 	. 
	ld (00b0dh),hl		;775c	22 0d 0b 	" . . 
	jp nz,00002h		;775f	c2 02 00 	. . . 
	cp 00dh		;7762	fe 0d 	. . 
	inc c			;7764	0c 	. 
	inc e			;7765	1c 	. 
	ld d,e			;7766	53 	S 
	nop			;7767	00 	. 
	defb 0edh;next byte illegal after ed		;7768	ed 	. 
l7769h:
	ld (03030h),a		;7769	32 30 30 	2 0 0 
	jr nc,l777ch		;776c	30 0e 	0 . 
	nop			;776e	00 	. 
	nop			;776f	00 	. 
l7770h:
	ret nc			;7770	d0 	. 
	rlca			;7771	07 	. 
	nop			;7772	00 	. 
	ld a,(lacf5h)		;7773	3a f5 ac 	: . . 
	ld (0000eh),a		;7776	32 0e 00 	2 . . 
	nop			;7779	00 	. 
	ld (bc),a			;777a	02 	. 
	nop			;777b	00 	. 
l777ch:
	nop			;777c	00 	. 
	inc l			;777d	2c 	, 
	inc sp			;777e	33 	3 
	ld c,000h		;777f	0e 00 	. . 
	nop			;7781	00 	. 
	inc bc			;7782	03 	. 
	nop			;7783	00 	. 
	nop			;7784	00 	. 
	dec sp			;7785	3b 	; 
	exx			;7786	d9 	. 
	ld sp,0000eh		;7787	31 0e 00 	1 . . 
	nop			;778a	00 	. 
	ld bc,00000h		;778b	01 00 00 	. . . 
	dec sp			;778e	3b 	; 
	ld (04e49h),hl		;778f	22 49 4e 	" I N 
	ld b,h			;7792	44 	D 
	ld b,l			;7793	45 	E 
	ld d,e			;7794	53 	S 
	ld b,e			;7795	43 	C 
	ld c,a			;7796	4f 	O 
	ld c,l			;7797	4d 	M 
	ld d,b			;7798	50 	P 
	ld (lac3bh),hl		;7799	22 3b ac 	" ; . 
	inc (hl)			;779c	34 	4 
	ld c,000h		;779d	0e 00 	. . 
	nop			;779f	00 	. 
	inc b			;77a0	04 	. 
	nop			;77a1	00 	. 
	nop			;77a2	00 	. 
	inc l			;77a3	2c 	, 
	ld sp,00e30h		;77a4	31 30 0e 	1 0 . 
	nop			;77a7	00 	. 
	nop			;77a8	00 	. 
	ld a,(bc)			;77a9	0a 	. 
	nop			;77aa	00 	. 
	nop			;77ab	00 	. 
	dec sp			;77ac	3b 	; 
	ld (l7270h),hl		;77ad	22 70 72 	" p r 
	ld h,l			;77b0	65 	e 
	ld (hl),e			;77b1	73 	s 
	ld h,l			;77b2	65 	e 
	ld l,(hl)			;77b3	6e 	n 
	ld (hl),h			;77b4	74 	t 
	ld h,c			;77b5	61 	a 
	jr nz,$+48		;77b6	20 2e 	  . 
	ld l,022h		;77b8	2e 22 	. " 
	dec c			;77ba	0d 	. 
	inc c			;77bb	0c 	. 
	ld h,0d3h		;77bc	26 d3 	& . 
l77beh:
	nop			;77be	00 	. 
	push af			;77bf	f5 	. 
	xor h			;77c0	ac 	. 
	ld sp,00e32h		;77c1	31 32 0e 	1 2 . 
	nop			;77c4	00 	. 
	nop			;77c5	00 	. 
	inc c			;77c6	0c 	. 
	nop			;77c7	00 	. 
	nop			;77c8	00 	. 
	inc l			;77c9	2c 	, 
	ld (hl),00eh		;77ca	36 0e 	6 . 
	nop			;77cc	00 	. 
	nop			;77cd	00 	. 
	ld b,000h		;77ce	06 00 	. . 
	nop			;77d0	00 	. 
	dec sp			;77d1	3b 	; 
	ld (0207fh),hl		;77d2	22 7f 20 	"    
	ld d,e			;77d5	53 	S 
	ld b,c			;77d6	41 	A 
	ld c,(hl)			;77d7	4e 	N 
	ld b,h			;77d8	44 	D 
	ld e,c			;77d9	59 	Y 
	jr nz,$+89		;77da	20 57 	  W 
	ld c,b			;77dc	48 	H 
	ld c,c			;77dd	49 	I 
	ld d,h			;77de	54 	T 
	ld b,l			;77df	45 	E 
	jr nz,l7813h		;77e0	20 31 	  1 
	add hl,sp			;77e2	39 	9 
	jr c,l7818h		;77e3	38 33 	8 3 
	ld (lac3bh),hl		;77e5	22 3b ac 	" ; . 
	ld sp,00e36h		;77e8	31 36 0e 	1 6 . 
	nop			;77eb	00 	. 
	nop			;77ec	00 	. 
	djnz l77efh		;77ed	10 00 	. . 
l77efh:
	nop			;77ef	00 	. 
	inc l			;77f0	2c 	, 
l77f1h:
	inc sp			;77f1	33 	3 
	ld c,000h		;77f2	0e 00 	. . 
l77f4h:
	nop			;77f4	00 	. 
	inc bc			;77f5	03 	. 
	nop			;77f6	00 	. 
	nop			;77f7	00 	. 
	dec sp			;77f8	3b 	; 
	exx			;77f9	d9 	. 
	ld (0000eh),a		;77fa	32 0e 00 	2 . . 
	nop			;77fd	00 	. 
	ld (bc),a			;77fe	02 	. 
	nop			;77ff	00 	. 
	nop			;7800	00 	. 
	dec sp			;7801	3b 	; 
	ld (04f53h),hl		;7802	22 53 4f 	" S O 
	ld b,(hl)			;7805	46 	F 
	ld d,h			;7806	54 	T 
	jr nz,l785ch		;7807	20 53 	  S 
	ld c,a			;7809	4f 	O 
	ld c,h			;780a	4c 	L 
	ld c,c			;780b	49 	I 
	ld b,h			;780c	44 	D 
	jr nz,l7842h		;780d	20 33 	  3 
	dec l			;780f	2d 	- 
	ld b,h			;7810	44 	D 
	jr nz,l7863h		;7811	20 50 	  P 
l7813h:
	ld h,c			;7813	61 	a 
	ld (hl),h			;7814	74 	t 
	ld l,050h		;7815	2e 50 	. P 
	ld h,l			;7817	65 	e 
l7818h:
	ld l,(hl)			;7818	6e 	n 
	ld h,h			;7819	64 	d 
	ld l,c			;781a	69 	i 
	ld l,(hl)			;781b	6e 	n 
	ld h,a			;781c	67 	g 
	ld (leb3ah),hl		;781d	22 3a eb 	" : . 
	ld l,d			;7820	6a 	j 
	dec a			;7821	3d 	= 
	ld sp,0000eh		;7822	31 0e 00 	1 . . 
	nop			;7825	00 	. 
	ld bc,00000h		;7826	01 00 00 	. . . 
	call z,00e35h		;7829	cc 35 0e 	. 5 . 
	nop			;782c	00 	. 
	nop			;782d	00 	. 
	dec b			;782e	05 	. 
	nop			;782f	00 	. 
	nop			;7830	00 	. 
	ld a,(l69ebh)		;7831	3a eb 69 	: . i 
	dec a			;7834	3d 	= 
	scf			;7835	37 	7 
	ld c,000h		;7836	0e 00 	. . 
	nop			;7838	00 	. 
	rlca			;7839	07 	. 
	nop			;783a	00 	. 
	nop			;783b	00 	. 
	call z,00e30h		;783c	cc 30 0e 	. 0 . 
	nop			;783f	00 	. 
	nop			;7840	00 	. 
	nop			;7841	00 	. 
l7842h:
	nop			;7842	00 	. 
	nop			;7843	00 	. 
	call 0312dh		;7844	cd 2d 31 	. - 1 
	ld c,000h		;7847	0e 00 	. . 
	nop			;7849	00 	. 
	ld bc,00000h		;784a	01 00 00 	. . . 
	ld a,(02ed7h)		;784d	3a d7 2e 	: . . 
	jr nc,l7887h		;7850	30 35 	0 5 
	ld c,07ch		;7852	0e 7c 	. | 
	ld c,h			;7854	4c 	L 
	call z,sub_cccch		;7855	cc cc cc 	. . . 
	inc l			;7858	2c 	, 
	cp d			;7859	ba 	. 
	jr z,$+107		;785a	28 69 	( i 
l785ch:
	cpl			;785c	2f 	/ 
	inc (hl)			;785d	34 	4 
	ld c,000h		;785e	0e 00 	. . 
	nop			;7860	00 	. 
	inc b			;7861	04 	. 
	nop			;7862	00 	. 
l7863h:
	nop			;7863	00 	. 
	add hl,hl			;7864	29 	) 
	ld a,(lacf5h)		;7865	3a f5 ac 	: . . 
	scf			;7868	37 	7 
	ld c,000h		;7869	0e 00 	. . 
	nop			;786b	00 	. 
	rlca			;786c	07 	. 
	nop			;786d	00 	. 
	nop			;786e	00 	. 
	inc l			;786f	2c 	, 
	ld (0000eh),a		;7870	32 0e 00 	2 . . 
l7873h:
	nop			;7873	00 	. 
	ld (bc),a			;7874	02 	. 
	nop			;7875	00 	. 
	nop			;7876	00 	. 
	dec sp			;7877	3b 	; 
	ld a,(069f1h)		;7878	3a f1 69 	: . i 
	ld l,(hl)			;787b	6e 	n 
	ld l,e			;787c	6b 	k 
	dec a			;787d	3d 	= 
	ld l,c			;787e	69 	i 
	ld a,(033edh)		;787f	3a ed 33 	: . 3 
	jr nc,l78b4h		;7882	30 30 	0 0 
	jr nc,$+16		;7884	30 0e 	0 . 
	nop			;7886	00 	. 
l7887h:
	nop			;7887	00 	. 
	cp b			;7888	b8 	. 
	dec bc			;7889	0b 	. 
	nop			;788a	00 	. 
	ld a,(069f3h)		;788b	3a f3 69 	: . i 
	ld a,(l6af3h)		;788e	3a f3 6a 	: . j 
	dec c			;7891	0d 	. 
	inc c			;7892	0c 	. 
	jr nc,l78feh		;7893	30 69 	0 i 
	nop			;7895	00 	. 
	ex de,hl			;7896	eb 	. 
	ld l,c			;7897	69 	i 
	dec a			;7898	3d 	= 
	jr nc,l78a9h		;7899	30 0e 	0 . 
	nop			;789b	00 	. 
	nop			;789c	00 	. 
	nop			;789d	00 	. 
	nop			;789e	00 	. 
	nop			;789f	00 	. 
	call z,03036h		;78a0	cc 36 30 	. 6 0 
	ld c,000h		;78a3	0e 00 	. . 
	nop			;78a5	00 	. 
	inc a			;78a6	3c 	< 
	nop			;78a7	00 	. 
	nop			;78a8	00 	. 
l78a9h:
	call 00e33h		;78a9	cd 33 0e 	. 3 . 
	nop			;78ac	00 	. 
	nop			;78ad	00 	. 
	inc bc			;78ae	03 	. 
	nop			;78af	00 	. 
	nop			;78b0	00 	. 
	ld a,(02ed7h)		;78b1	3a d7 2e 	: . . 
l78b4h:
	jr nc,$+52		;78b4	30 32 	0 2 
	ld c,07bh		;78b6	0e 7b 	. { 
	inc hl			;78b8	23 	# 
	rst 10h			;78b9	d7 	. 
	ld a,(bc)			;78ba	0a 	. 
	dec a			;78bb	3d 	= 
	inc l			;78bc	2c 	, 
	ld l,c			;78bd	69 	i 
	ld a,(069f3h)		;78be	3a f3 69 	: . i 
	ld a,(lacf5h)		;78c1	3a f5 ac 	: . . 
	ld (00e31h),a		;78c4	32 31 0e 	2 1 . 
	nop			;78c7	00 	. 
	nop			;78c8	00 	. 
	dec d			;78c9	15 	. 
	nop			;78ca	00 	. 
	nop			;78cb	00 	. 
l78cch:
	inc l			;78cc	2c 	, 
	ld (hl),00eh		;78cd	36 0e 	6 . 
	nop			;78cf	00 	. 
	nop			;78d0	00 	. 
	ld b,000h		;78d1	06 00 	. . 
	nop			;78d3	00 	. 
	dec sp			;78d4	3b 	; 
l78d5h:
	in a,(031h)		;78d5	db 31 	. 1 
	ld c,000h		;78d7	0e 00 	. . 
	nop			;78d9	00 	. 
	ld bc,00000h		;78da	01 00 00 	. . . 
	dec sp			;78dd	3b 	; 
	call c,00e31h		;78de	dc 31 0e 	. 1 . 
	nop			;78e1	00 	. 
	nop			;78e2	00 	. 
	ld bc,00000h		;78e3	01 00 00 	. . . 
	dec sp			;78e6	3b 	; 
l78e7h:
	ld (04e20h),hl		;78e7	22 20 4e 	"   N 
	ld l,c			;78ea	69 	i 
l78ebh:
	ld l,(hl)			;78eb	6e 	n 
	ld l,a			;78ec	6f 	o 
l78edh:
	jr nz,l795eh		;78ed	20 6f 	  o 
l78efh:
	jr nz,l793fh		;78ef	20 4e 	  N 
l78f1h:
	ld l,c			;78f1	69 	i 
	ld l,(hl)			;78f2	6e 	n 
	ld h,c			;78f3	61 	a 
	jr nz,l791eh		;78f4	20 28 	  ( 
	ld l,a			;78f6	6f 	o 
	cpl			;78f7	2f 	/ 
	ld h,c			;78f8	61 	a 
	add hl,hl			;78f9	29 	) 
	ccf			;78fa	3f 	? 
	ld (lfe3ah),hl		;78fb	22 3a fe 	" : . 
l78feh:
	dec c			;78fe	0d 	. 
	inc c			;78ff	0c 	. 
	add a,b			;7900	80 	. 
l7901h:
	rlc b		;7901	cb 00 	. . 
	defb 0edh;next byte illegal after ed		;7903	ed 	. 
	ld (03030h),a		;7904	32 30 30 	2 0 0 
	jr nc,l7917h		;7907	30 0e 	0 . 
	nop			;7909	00 	. 
	nop			;790a	00 	. 
	ret nc			;790b	d0 	. 
	rlca			;790c	07 	. 
	nop			;790d	00 	. 
	ld a,(ldaf5h)		;790e	3a f5 da 	: . . 
	jr c,l7921h		;7911	38 0e 	8 . 
	nop			;7913	00 	. 
	nop			;7914	00 	. 
	ex af,af'			;7915	08 	. 
	nop			;7916	00 	. 
l7917h:
	nop			;7917	00 	. 
	dec sp			;7918	3b 	; 
	xor h			;7919	ac 	. 
	ld (0000eh),a		;791a	32 0e 00 	2 . . 
	nop			;791d	00 	. 
l791eh:
	ld (bc),a			;791e	02 	. 
	nop			;791f	00 	. 
	nop			;7920	00 	. 
l7921h:
	inc l			;7921	2c 	, 
	inc sp			;7922	33 	3 
	ld c,000h		;7923	0e 00 	. . 
	nop			;7925	00 	. 
	inc bc			;7926	03 	. 
l7927h:
	nop			;7927	00 	. 
	nop			;7928	00 	. 
l7929h:
	dec sp			;7929	3b 	; 
	ld (l8f8eh+1),hl		;792a	22 8f 8f 	" . . 
l792dh:
	adc a,a			;792d	8f 	. 
	add a,b			;792e	80 	. 
	adc a,a			;792f	8f 	. 
	add a,b			;7930	80 	. 
	adc a,a			;7931	8f 	. 
	adc a,a			;7932	8f 	. 
	adc a,a			;7933	8f 	. 
l7934h:
	add a,b			;7934	80 	. 
	adc a,a			;7935	8f 	. 
	adc a,(hl)			;7936	8e 	. 
	jr nz,$-113		;7937	20 8d 	  . 
	adc a,a			;7939	8f 	. 
	add a,b			;793a	80 	. 
	adc a,a			;793b	8f 	. 
	adc a,a			;793c	8f 	. 
	adc a,a			;793d	8f 	. 
	add a,b			;793e	80 	. 
l793fh:
	adc a,a			;793f	8f 	. 
	adc a,a			;7940	8f 	. 
	adc a,a			;7941	8f 	. 
	add a,b			;7942	80 	. 
	adc a,a			;7943	8f 	. 
	add a,b			;7944	80 	. 
	add a,b			;7945	80 	. 
	add a,b			;7946	80 	. 
l7947h:
	add a,b			;7947	80 	. 
	jr nz,$+34		;7948	20 20 	    
	jr nz,l78cch		;794a	20 80 	  . 
	adc a,a			;794c	8f 	. 
l794dh:
	add a,b			;794d	80 	. 
	add a,b			;794e	80 	. 
	adc a,a			;794f	8f 	. 
	add a,b			;7950	80 	. 
	adc a,a			;7951	8f 	. 
	add a,b			;7952	80 	. 
	jr nz,l78d5h		;7953	20 80 	  . 
	adc a,a			;7955	8f 	. 
	adc a,a			;7956	8f 	. 
	adc a,h			;7957	8c 	. 
	adc a,a			;7958	8f 	. 
	adc a,a			;7959	8f 	. 
	jr nz,l78ebh		;795a	20 8f 	  . 
	jr nz,l78edh		;795c	20 8f 	  . 
l795eh:
	jr nz,l78efh		;795e	20 8f 	  . 
	jr nz,l78f1h		;7960	20 8f 	  . 
	add a,b			;7962	80 	. 
	adc a,a			;7963	8f 	. 
	add a,b			;7964	80 	. 
	jr nz,l78e7h		;7965	20 80 	  . 
	jr nz,$-126		;7967	20 80 	  . 
	jr nz,l78ebh		;7969	20 80 	  . 
	jr nz,$-111		;796b	20 8f 	  . 
	add a,b			;796d	80 	. 
	add a,b			;796e	80 	. 
	adc a,a			;796f	8f 	. 
	jr nz,l7901h		;7970	20 8f 	  . 
	adc a,a			;7972	8f 	. 
	add a,b			;7973	80 	. 
	add a,b			;7974	80 	. 
	adc a,a			;7975	8f 	. 
	inc d			;7976	14 	. 
	ld bc,0148eh		;7977	01 8e 14 	. . . 
	nop			;797a	00 	. 
	adc a,a			;797b	8f 	. 
	inc d			;797c	14 	. 
	ld bc,0148dh		;797d	01 8d 14 	. . . 
	nop			;7980	00 	. 
	adc a,a			;7981	8f 	. 
	add a,b			;7982	80 	. 
	adc a,a			;7983	8f 	. 
	adc a,a			;7984	8f 	. 
	adc a,a			;7985	8f 	. 
	jr nz,l7917h		;7986	20 8f 	  . 
	add a,b			;7988	80 	. 
	adc a,a			;7989	8f 	. 
	add a,b			;798a	80 	. 
	adc a,a			;798b	8f 	. 
	add a,b			;798c	80 	. 
	add a,b			;798d	80 	. 
	add a,b			;798e	80 	. 
	add a,b			;798f	80 	. 
	add a,b			;7990	80 	. 
	jr nz,$+34		;7991	20 20 	    
	add a,b			;7993	80 	. 
	adc a,a			;7994	8f 	. 
	add a,b			;7995	80 	. 
	jr nz,l7927h		;7996	20 8f 	  . 
	jr nz,l7929h		;7998	20 8f 	  . 
	add a,b			;799a	80 	. 
	jr nz,$+34		;799b	20 20 	    
	adc a,a			;799d	8f 	. 
	add a,b			;799e	80 	. 
	add a,b			;799f	80 	. 
	add a,b			;79a0	80 	. 
	adc a,a			;79a1	8f 	. 
	add a,b			;79a2	80 	. 
	adc a,a			;79a3	8f 	. 
	add a,b			;79a4	80 	. 
	add a,b			;79a5	80 	. 
	add a,b			;79a6	80 	. 
	adc a,a			;79a7	8f 	. 
	add a,b			;79a8	80 	. 
	adc a,a			;79a9	8f 	. 
	add a,b			;79aa	80 	. 
	jr nz,l792dh		;79ab	20 80 	  . 
	add a,b			;79ad	80 	. 
	add a,b			;79ae	80 	. 
	add a,b			;79af	80 	. 
	add a,b			;79b0	80 	. 
	add a,b			;79b1	80 	. 
	jr nz,l7934h		;79b2	20 80 	  . 
	adc a,a			;79b4	8f 	. 
	add a,b			;79b5	80 	. 
	jr nz,l7947h		;79b6	20 8f 	  . 
	add a,b			;79b8	80 	. 
	adc a,a			;79b9	8f 	. 
	adc a,a			;79ba	8f 	. 
	adc a,a			;79bb	8f 	. 
	jr nz,l794dh		;79bc	20 8f 	  . 
	add a,b			;79be	80 	. 
	add a,b			;79bf	80 	. 
	add a,b			;79c0	80 	. 
	adc a,a			;79c1	8f 	. 
	add a,b			;79c2	80 	. 
	adc a,a			;79c3	8f 	. 
	add a,b			;79c4	80 	. 
	add a,b			;79c5	80 	. 
	add a,b			;79c6	80 	. 
	adc a,a			;79c7	8f 	. 
	adc a,a			;79c8	8f 	. 
	adc a,a			;79c9	8f 	. 
	add a,b			;79ca	80 	. 
	adc a,a			;79cb	8f 	. 
	ld (00c0dh),hl		;79cc	22 0d 0c 	" . . 
	adc a,d			;79cf	8a 	. 
	sub l			;79d0	95 	. 
	nop			;79d1	00 	. 
	push af			;79d2	f5 	. 
	xor h			;79d3	ac 	. 
	add hl,sp			;79d4	39 	9 
	ld c,000h		;79d5	0e 00 	. . 
	nop			;79d7	00 	. 
	add hl,bc			;79d8	09 	. 
	nop			;79d9	00 	. 
	nop			;79da	00 	. 
	inc l			;79db	2c 	, 
	ld (0000eh),a		;79dc	32 0e 00 	2 . . 
	nop			;79df	00 	. 
	ld (bc),a			;79e0	02 	. 
	nop			;79e1	00 	. 
	nop			;79e2	00 	. 
	dec sp			;79e3	3b 	; 
	jp c,00e38h		;79e4	da 38 0e 	. 8 . 
	nop			;79e7	00 	. 
	nop			;79e8	00 	. 
	ex af,af'			;79e9	08 	. 
	nop			;79ea	00 	. 
	nop			;79eb	00 	. 
	dec sp			;79ec	3b 	; 
	ld (0554dh),hl		;79ed	22 4d 55 	" M U 
	ld e,c			;79f0	59 	Y 
l79f1h:
	jr nz,l7a3fh		;79f1	20 4c 	  L 
	ld b,l			;79f3	45 	E 
	ld c,(hl)			;79f4	4e 	N 
	ld d,h			;79f5	54 	T 
	ld c,a			;79f6	4f 	O 
	jr nz,l7a1ah		;79f7	20 21 	  ! 
	jr nz,l7a4eh		;79f9	20 53 	  S 
	ld b,l			;79fb	45 	E 
	jr nz,l7a52h		;79fc	20 54 	  T 
	ld b,l			;79fe	45 	E 
	jr nz,$+67		;79ff	20 41 	  A 
	ld b,e			;7a01	43 	C 
	ld b,c			;7a02	41 	A 
	ld b,d			;7a03	42 	B 
	ld c,a			;7a04	4f 	O 
	jr nz,l7a4ch		;7a05	20 45 	  E 
	ld c,h			;7a07	4c 	L 
	jr nz,l7a2ah		;7a08	20 20 	    
	jr nz,l7a2ch		;7a0a	20 20 	    
	jr nz,l7a2eh		;7a0c	20 20 	    
	jr nz,l7a64h		;7a0e	20 54 	  T 
	ld c,c			;7a10	49 	I 
	ld b,l			;7a11	45 	E 
	ld c,l			;7a12	4d 	M 
	ld d,b			;7a13	50 	P 
	ld c,a			;7a14	4f 	O 
	jr nz,l7a38h		;7a15	20 21 	  ! 
	ld (led3ah),hl		;7a17	22 3a ed 	" : . 
l7a1ah:
	inc sp			;7a1a	33 	3 
	dec (hl)			;7a1b	35 	5 
	jr nc,l7a4eh		;7a1c	30 30 	0 0 
	ld c,000h		;7a1e	0e 00 	. . 
	nop			;7a20	00 	. 
	xor h			;7a21	ac 	. 
	dec c			;7a22	0d 	. 
	nop			;7a23	00 	. 
	ld a,(lacf5h)		;7a24	3a f5 ac 	: . . 
	ld sp,00e38h		;7a27	31 38 0e 	1 8 . 
l7a2ah:
	nop			;7a2a	00 	. 
	nop			;7a2b	00 	. 
l7a2ch:
	ld (de),a			;7a2c	12 	. 
	nop			;7a2d	00 	. 
l7a2eh:
	nop			;7a2e	00 	. 
	inc l			;7a2f	2c 	, 
	ld (0000eh),a		;7a30	32 0e 00 	2 . . 
	nop			;7a33	00 	. 
	ld (bc),a			;7a34	02 	. 
	nop			;7a35	00 	. 
	nop			;7a36	00 	. 
	dec sp			;7a37	3b 	; 
l7a38h:
	jp c,00e38h		;7a38	da 38 0e 	. 8 . 
	nop			;7a3b	00 	. 
	nop			;7a3c	00 	. 
	ex af,af'			;7a3d	08 	. 
	nop			;7a3e	00 	. 
l7a3fh:
	nop			;7a3f	00 	. 
	dec sp			;7a40	3b 	; 
	ld (04553h),hl		;7a41	22 53 45 	" S E 
	ld b,a			;7a44	47 	G 
	ld d,l			;7a45	55 	U 
	ld d,d			;7a46	52 	R 
	ld c,a			;7a47	4f 	O 
	jr nz,l7a9bh		;7a48	20 51 	  Q 
	ld d,l			;7a4a	55 	U 
	ld b,l			;7a4b	45 	E 
l7a4ch:
	jr nz,l7a9ah		;7a4c	20 4c 	  L 
l7a4eh:
	ld c,a			;7a4e	4f 	O 
	jr nz,$+82		;7a4f	20 50 	  P 
	ld d,l			;7a51	55 	U 
l7a52h:
	ld b,l			;7a52	45 	E 
	ld b,h			;7a53	44 	D 
	ld b,l			;7a54	45 	E 
	ld d,e			;7a55	53 	S 
	jr nz,$+74		;7a56	20 48 	  H 
	ld b,c			;7a58	41 	A 
	ld b,e			;7a59	43 	C 
	ld b,l			;7a5a	45 	E 
	ld d,d			;7a5b	52 	R 
	jr nz,l7aabh		;7a5c	20 4d 	  M 
	ld b,l			;7a5e	45 	E 
	jr nz,l7a81h		;7a5f	20 20 	    
	jr nz,l7aadh		;7a61	20 4a 	  J 
	ld c,a			;7a63	4f 	O 
l7a64h:
	ld d,d			;7a64	52 	R 
	ld (00c0dh),hl		;7a65	22 0d 0c 	" . . 
	sub h			;7a68	94 	. 
	ld l,000h		;7a69	2e 00 	. . 
	ex de,hl			;7a6b	eb 	. 
	ld l,c			;7a6c	69 	i 
	dec a			;7a6d	3d 	= 
	inc (hl)			;7a6e	34 	4 
	jr nc,$+16		;7a6f	30 0e 	0 . 
	nop			;7a71	00 	. 
	nop			;7a72	00 	. 
	jr z,l7a75h		;7a73	28 00 	( . 
l7a75h:
	nop			;7a75	00 	. 
	call z,00e30h		;7a76	cc 30 0e 	. 0 . 
	nop			;7a79	00 	. 
	nop			;7a7a	00 	. 
	nop			;7a7b	00 	. 
	nop			;7a7c	00 	. 
	nop			;7a7d	00 	. 
	call 0332dh		;7a7e	cd 2d 33 	. - 3 
l7a81h:
	ld c,000h		;7a81	0e 00 	. . 
	nop			;7a83	00 	. 
	inc bc			;7a84	03 	. 
	nop			;7a85	00 	. 
	nop			;7a86	00 	. 
	ld a,(02ed7h)		;7a87	3a d7 2e 	: . . 
	ld (l7e0eh),a		;7a8a	32 0e 7e 	2 . ~ 
	ld c,h			;7a8d	4c 	L 
	call z,sub_cccch		;7a8e	cc cc cc 	. . . 
	inc l			;7a91	2c 	, 
	ld l,c			;7a92	69 	i 
	ld a,(069f3h)		;7a93	3a f3 69 	: . i 
	ld a,(00dfeh)		;7a96	3a fe 0d 	: . . 
	dec c			;7a99	0d 	. 
l7a9ah:
	xor h			;7a9a	ac 	. 
l7a9bh:
	ld (hl),000h		;7a9b	36 00 	6 . 
	push af			;7a9d	f5 	. 
	xor h			;7a9e	ac 	. 
	ld sp,00e32h		;7a9f	31 32 0e 	1 2 . 
	nop			;7aa2	00 	. 
	nop			;7aa3	00 	. 
	inc c			;7aa4	0c 	. 
	nop			;7aa5	00 	. 
	nop			;7aa6	00 	. 
	inc l			;7aa7	2c 	, 
	ld (0000eh),a		;7aa8	32 0e 00 	2 . . 
l7aabh:
	nop			;7aab	00 	. 
	ld (bc),a			;7aac	02 	. 
l7aadh:
	nop			;7aad	00 	. 
	nop			;7aae	00 	. 
	dec sp			;7aaf	3b 	; 
	ld (04956h),hl		;7ab0	22 56 49 	" V I 
	ld b,h			;7ab3	44 	D 
	ld b,c			;7ab4	41 	A 
	ld d,e			;7ab5	53 	S 
	jr nz,l7b0bh		;7ab6	20 53 	  S 
	ld b,c			;7ab8	41 	A 
	ld c,h			;7ab9	4c 	L 
	ld d,(hl)			;7aba	56 	V 
	ld b,c			;7abb	41 	A 
	ld b,h			;7abc	44 	D 
	ld b,c			;7abd	41 	A 
	ld d,e			;7abe	53 	S 
	jr nz,l7aefh		;7abf	20 2e 	  . 
	ld l,02eh		;7ac1	2e 2e 	. . 
	ld l,022h		;7ac3	2e 22 	. " 
	dec sp			;7ac5	3b 	; 
	xor l			;7ac6	ad 	. 
	ld (00e34h),a		;7ac7	32 34 0e 	2 4 . 
	nop			;7aca	00 	. 
	nop			;7acb	00 	. 
	jr l7aceh		;7acc	18 00 	. . 
l7aceh:
	nop			;7ace	00 	. 
	dec sp			;7acf	3b 	; 
	ld (hl),e			;7ad0	73 	s 
	ld h,a			;7ad1	67 	g 
	dec c			;7ad2	0d 	. 
	dec c			;7ad3	0d 	. 
	or (hl)			;7ad4	b6 	. 
	ld c,a			;7ad5	4f 	O 
	nop			;7ad6	00 	. 
	push af			;7ad7	f5 	. 
	xor h			;7ad8	ac 	. 
	ld sp,00e35h		;7ad9	31 35 0e 	1 5 . 
	nop			;7adc	00 	. 
	nop			;7add	00 	. 
	rrca			;7ade	0f 	. 
	nop			;7adf	00 	. 
	nop			;7ae0	00 	. 
	inc l			;7ae1	2c 	, 
	ld (0000eh),a		;7ae2	32 0e 00 	2 . . 
	nop			;7ae5	00 	. 
	ld (bc),a			;7ae6	02 	. 
	nop			;7ae7	00 	. 
	nop			;7ae8	00 	. 
	dec sp			;7ae9	3b 	; 
	ld (05550h),hl		;7aea	22 50 55 	" P U 
	ld c,(hl)			;7aed	4e 	N 
	ld d,h			;7aee	54 	T 
l7aefh:
	ld c,a			;7aef	4f 	O 
	ld d,e			;7af0	53 	S 
	jr nz,l7b13h		;7af1	20 20 	    
	ld l,02eh		;7af3	2e 2e 	. . 
	ld l,02eh		;7af5	2e 2e 	. . 
	ld l,02eh		;7af7	2e 2e 	. . 
	ld l,02eh		;7af9	2e 2e 	. . 
	ld l,02eh		;7afb	2e 2e 	. . 
	ld l,022h		;7afd	2e 22 	. " 
	ld a,(l78f1h)		;7aff	3a f1 78 	: . x 
	dec a			;7b02	3d 	= 
	ld sp,00e34h		;7b03	31 34 0e 	1 4 . 
	nop			;7b06	00 	. 
	nop			;7b07	00 	. 
	ld c,000h		;7b08	0e 00 	. . 
	nop			;7b0a	00 	. 
l7b0bh:
	ld a,(l79f1h)		;7b0b	3a f1 79 	: . y 
	dec a			;7b0e	3d 	= 
	ld (00e33h),a		;7b0f	32 33 0e 	2 3 . 
	nop			;7b12	00 	. 
l7b13h:
	nop			;7b13	00 	. 
	rla			;7b14	17 	. 
	nop			;7b15	00 	. 
	nop			;7b16	00 	. 
	ld a,(033edh)		;7b17	3a ed 33 	: . 3 
	scf			;7b1a	37 	7 
	jr nc,l7b4dh		;7b1b	30 30 	0 0 
	ld c,000h		;7b1d	0e 00 	. . 
	nop			;7b1f	00 	. 
	ld (hl),h			;7b20	74 	t 
	ld c,000h		;7b21	0e 00 	. . 
	ld a,(00dfeh)		;7b23	3a fe 0d 	: . . 
	ld c,010h		;7b26	0e 10 	. . 
	cpl			;7b28	2f 	/ 
	nop			;7b29	00 	. 
	defb 0edh;next byte illegal after ed		;7b2a	ed 	. 
	ld (03030h),a		;7b2b	32 30 30 	2 0 0 
	jr nc,l7b3eh		;7b2e	30 0e 	0 . 
	nop			;7b30	00 	. 
	nop			;7b31	00 	. 
	ret nc			;7b32	d0 	. 
	rlca			;7b33	07 	. 
	nop			;7b34	00 	. 
	ld a,(034f4h)		;7b35	3a f4 34 	: . 4 
	ld (hl),031h		;7b38	36 31 	6 1 
	ld (00e34h),a		;7b3a	32 34 0e 	2 4 . 
	nop			;7b3d	00 	. 
l7b3eh:
	nop			;7b3e	00 	. 
	inc l			;7b3f	2c 	, 
	or h			;7b40	b4 	. 
	nop			;7b41	00 	. 
	inc l			;7b42	2c 	, 
	dec (hl)			;7b43	35 	5 
	ld c,000h		;7b44	0e 00 	. . 
	nop			;7b46	00 	. 
	dec b			;7b47	05 	. 
	nop			;7b48	00 	. 
	nop			;7b49	00 	. 
	ld a,(lc0f9h)		;7b4a	3a f9 c0 	: . . 
l7b4dh:
	inc sp			;7b4d	33 	3 
	ld (hl),035h		;7b4e	36 35 	6 5 
	add hl,sp			;7b50	39 	9 
	inc (hl)			;7b51	34 	4 
	ld c,000h		;7b52	0e 00 	. . 
	nop			;7b54	00 	. 
	jp p,0008eh		;7b55	f2 8e 00 	. . . 
	dec c			;7b58	0d 	. 
	ld c,01ah		;7b59	0e 1a 	. . 
	add a,l			;7b5b	85 	. 
	nop			;7b5c	00 	. 
	exx			;7b5d	d9 	. 
	ld (0000eh),a		;7b5e	32 0e 00 	2 . . 
	nop			;7b61	00 	. 
	ld (bc),a			;7b62	02 	. 
	nop			;7b63	00 	. 
	nop			;7b64	00 	. 
	ld a,(l69ebh)		;7b65	3a eb 69 	: . i 
	dec a			;7b68	3d 	= 
	ld (00e32h),a		;7b69	32 32 0e 	2 2 . 
	nop			;7b6c	00 	. 
	nop			;7b6d	00 	. 
	ld d,000h		;7b6e	16 00 	. . 
	nop			;7b70	00 	. 
	call z,03832h		;7b71	cc 32 38 	. 2 8 
	ld c,000h		;7b74	0e 00 	. . 
	nop			;7b76	00 	. 
	inc e			;7b77	1c 	. 
	nop			;7b78	00 	. 
	nop			;7b79	00 	. 
	ld a,(031d8h)		;7b7a	3a d8 31 	: . 1 
	jr nc,l7bafh		;7b7d	30 30 	0 0 
	ld c,000h		;7b7f	0e 00 	. . 
	nop			;7b81	00 	. 
	ld h,h			;7b82	64 	d 
	nop			;7b83	00 	. 
	nop			;7b84	00 	. 
	inc l			;7b85	2c 	, 
	inc (hl)			;7b86	34 	4 
	jr nc,l7b97h		;7b87	30 0e 	0 . 
	nop			;7b89	00 	. 
	nop			;7b8a	00 	. 
	jr z,l7b8dh		;7b8b	28 00 	( . 
l7b8dh:
	nop			;7b8d	00 	. 
	inc l			;7b8e	2c 	, 
	ld l,c			;7b8f	69 	i 
	ld a,(069f3h)		;7b90	3a f3 69 	: . i 
	ld a,(l69ebh)		;7b93	3a eb 69 	: . i 
	dec a			;7b96	3d 	= 
l7b97h:
	scf			;7b97	37 	7 
	jr nc,l7ba8h		;7b98	30 0e 	0 . 
	nop			;7b9a	00 	. 
	nop			;7b9b	00 	. 
	ld b,(hl)			;7b9c	46 	F 
	nop			;7b9d	00 	. 
	nop			;7b9e	00 	. 
	call z,03531h		;7b9f	cc 31 35 	. 1 5 
	dec (hl)			;7ba2	35 	5 
	ld c,000h		;7ba3	0e 00 	. . 
	nop			;7ba5	00 	. 
	sbc a,e			;7ba6	9b 	. 
	nop			;7ba7	00 	. 
l7ba8h:
	nop			;7ba8	00 	. 
	call 00e35h		;7ba9	cd 35 0e 	. 5 . 
	nop			;7bac	00 	. 
	nop			;7bad	00 	. 
	dec b			;7bae	05 	. 
l7bafh:
	nop			;7baf	00 	. 
	nop			;7bb0	00 	. 
	ld a,(031d8h)		;7bb1	3a d8 31 	: . 1 
	scf			;7bb4	37 	7 
	jr nc,l7bc5h		;7bb5	30 0e 	0 . 
	nop			;7bb7	00 	. 
	nop			;7bb8	00 	. 
	xor d			;7bb9	aa 	. 
	nop			;7bba	00 	. 
	nop			;7bbb	00 	. 
	dec l			;7bbc	2d 	- 
	ld l,c			;7bbd	69 	i 
	inc l			;7bbe	2c 	, 
	ld l,c			;7bbf	69 	i 
	inc l			;7bc0	2c 	, 
	inc sp			;7bc1	33 	3 
	ld c,000h		;7bc2	0e 00 	. . 
	nop			;7bc4	00 	. 
l7bc5h:
	inc bc			;7bc5	03 	. 
	nop			;7bc6	00 	. 
	nop			;7bc7	00 	. 
	ld a,(033d8h)		;7bc8	3a d8 33 	: . 3 
	jr nc,l7bdbh		;7bcb	30 0e 	0 . 
	nop			;7bcd	00 	. 
	nop			;7bce	00 	. 
	ld e,000h		;7bcf	1e 00 	. . 
	nop			;7bd1	00 	. 
	dec hl			;7bd2	2b 	+ 
	ld l,c			;7bd3	69 	i 
	inc l			;7bd4	2c 	, 
	ld l,c			;7bd5	69 	i 
	inc l			;7bd6	2c 	, 
	inc sp			;7bd7	33 	3 
	ld c,000h		;7bd8	0e 00 	. . 
	nop			;7bda	00 	. 
l7bdbh:
	inc bc			;7bdb	03 	. 
	nop			;7bdc	00 	. 
	nop			;7bdd	00 	. 
	ld a,(069f3h)		;7bde	3a f3 69 	: . i 
	dec c			;7be1	0d 	. 
	ld c,024h		;7be2	0e 24 	. $ 
	ld l,a			;7be4	6f 	o 
	nop			;7be5	00 	. 
	push af			;7be6	f5 	. 
	xor h			;7be7	ac 	. 
	ld sp,00e35h		;7be8	31 35 0e 	1 5 . 
	nop			;7beb	00 	. 
	nop			;7bec	00 	. 
	rrca			;7bed	0f 	. 
	nop			;7bee	00 	. 
	nop			;7bef	00 	. 
	inc l			;7bf0	2c 	, 
	ld sp,00e31h		;7bf1	31 31 0e 	1 1 . 
	nop			;7bf4	00 	. 
	nop			;7bf5	00 	. 
	dec bc			;7bf6	0b 	. 
	nop			;7bf7	00 	. 
	nop			;7bf8	00 	. 
	dec sp			;7bf9	3b 	; 
	ld (02020h),hl		;7bfa	22 20 20 	"     
	jr nz,$+36		;7bfd	20 22 	  " 
	dec sp			;7bff	3b 	; 
	xor h			;7c00	ac 	. 
	ld sp,00e36h		;7c01	31 36 0e 	1 6 . 
	nop			;7c04	00 	. 
	nop			;7c05	00 	. 
	djnz l7c08h		;7c06	10 00 	. . 
l7c08h:
	nop			;7c08	00 	. 
	inc l			;7c09	2c 	, 
	ld sp,00e30h		;7c0a	31 30 0e 	1 0 . 
	nop			;7c0d	00 	. 
	nop			;7c0e	00 	. 
	ld a,(bc)			;7c0f	0a 	. 
	nop			;7c10	00 	. 
	nop			;7c11	00 	. 
	dec sp			;7c12	3b 	; 
	ld (04944h),hl		;7c13	22 44 49 	" D I 
	ld b,l			;7c16	45 	E 
	ld e,d			;7c17	5a 	Z 
	ld (lac3bh),hl		;7c18	22 3b ac 	" ; . 
	ld sp,00e37h		;7c1b	31 37 0e 	1 7 . 
	nop			;7c1e	00 	. 
	nop			;7c1f	00 	. 
	ld de,00000h		;7c20	11 00 00 	. . . 
	inc l			;7c23	2c 	, 
	ld sp,00e30h		;7c24	31 30 0e 	1 0 . 
	nop			;7c27	00 	. 
	nop			;7c28	00 	. 
	ld a,(bc)			;7c29	0a 	. 
	nop			;7c2a	00 	. 
	nop			;7c2b	00 	. 
	dec sp			;7c2c	3b 	; 
	ld (04956h),hl		;7c2d	22 56 49 	" V I 
	ld b,h			;7c30	44 	D 
	ld b,c			;7c31	41 	A 
	ld d,e			;7c32	53 	S 
	ld (lac3bh),hl		;7c33	22 3b ac 	" ; . 
	ld sp,00e38h		;7c36	31 38 0e 	1 8 . 
	nop			;7c39	00 	. 
	nop			;7c3a	00 	. 
	ld (de),a			;7c3b	12 	. 
	nop			;7c3c	00 	. 
	nop			;7c3d	00 	. 
	inc l			;7c3e	2c 	, 
	ld sp,00e32h		;7c3f	31 32 0e 	1 2 . 
	nop			;7c42	00 	. 
	nop			;7c43	00 	. 
	inc c			;7c44	0c 	. 
	nop			;7c45	00 	. 
	nop			;7c46	00 	. 
	dec sp			;7c47	3b 	; 
	ld (02221h),hl		;7c48	22 21 22 	" ! " 
	ld a,(030d9h)		;7c4b	3a d9 30 	: . 0 
	ld c,000h		;7c4e	0e 00 	. . 
	nop			;7c50	00 	. 
	nop			;7c51	00 	. 
	nop			;7c52	00 	. 
	nop			;7c53	00 	. 
	dec c			;7c54	0d 	. 
	ld c,02eh		;7c55	0e 2e 	. . 
	sub 000h		;7c57	d6 00 	. . 
	push af			;7c59	f5 	. 
	xor h			;7c5a	ac 	. 
	ld sp,00e35h		;7c5b	31 35 0e 	1 5 . 
	nop			;7c5e	00 	. 
	nop			;7c5f	00 	. 
	rrca			;7c60	0f 	. 
	nop			;7c61	00 	. 
	nop			;7c62	00 	. 
	inc l			;7c63	2c 	, 
	ld (0000eh),a		;7c64	32 0e 00 	2 . . 
	nop			;7c67	00 	. 
	ld (bc),a			;7c68	02 	. 
	nop			;7c69	00 	. 
	nop			;7c6a	00 	. 
	dec sp			;7c6b	3b 	; 
	ld (05550h),hl		;7c6c	22 50 55 	" P U 
	ld c,(hl)			;7c6f	4e 	N 
	ld d,h			;7c70	54 	T 
	ld c,a			;7c71	4f 	O 
	ld d,e			;7c72	53 	S 
	ld (lac3bh),hl		;7c73	22 3b ac 	" ; . 
	ld sp,00e36h		;7c76	31 36 0e 	1 6 . 
	nop			;7c79	00 	. 
	nop			;7c7a	00 	. 
	djnz l7c7dh		;7c7b	10 00 	. . 
l7c7dh:
	nop			;7c7d	00 	. 
	inc l			;7c7e	2c 	, 
	ld (0000eh),a		;7c7f	32 0e 00 	2 . . 
	nop			;7c82	00 	. 
	ld (bc),a			;7c83	02 	. 
	nop			;7c84	00 	. 
	nop			;7c85	00 	. 
	dec sp			;7c86	3b 	; 
	ld (04f54h),hl		;7c87	22 54 4f 	" T O 
	ld d,h			;7c8a	54 	T 
	ld b,c			;7c8b	41 	A 
	ld c,h			;7c8c	4c 	L 
	ld a,(03b22h)		;7c8d	3a 22 3b 	: " ; 
	xor h			;7c90	ac 	. 
	ld sp,00e35h		;7c91	31 35 0e 	1 5 . 
	nop			;7c94	00 	. 
	nop			;7c95	00 	. 
	rrca			;7c96	0f 	. 
	nop			;7c97	00 	. 
	nop			;7c98	00 	. 
	inc l			;7c99	2c 	, 
	ld sp,00e37h		;7c9a	31 37 0e 	1 7 . 
	nop			;7c9d	00 	. 
	nop			;7c9e	00 	. 
	ld de,00000h		;7c9f	11 00 00 	. . . 
	dec sp			;7ca2	3b 	; 
	ld (l6341h),hl		;7ca3	22 41 63 	" A c 
	ld h,l			;7ca6	65 	e 
	ld (hl),b			;7ca7	70 	p 
	ld (hl),h			;7ca8	74 	t 
	ld h,c			;7ca9	61 	a 
	jr nz,$+36		;7caa	20 22 	  " 
	dec sp			;7cac	3b 	; 
	xor h			;7cad	ac 	. 
	ld sp,00e36h		;7cae	31 36 0e 	1 6 . 
	nop			;7cb1	00 	. 
	nop			;7cb2	00 	. 
	djnz l7cb5h		;7cb3	10 00 	. . 
l7cb5h:
	nop			;7cb5	00 	. 
	inc l			;7cb6	2c 	, 
	ld sp,00e37h		;7cb7	31 37 0e 	1 7 . 
	nop			;7cba	00 	. 
	nop			;7cbb	00 	. 
	ld de,00000h		;7cbc	11 00 00 	. . . 
	dec sp			;7cbf	3b 	; 
	ld (l7365h),hl		;7cc0	22 65 73 	" e s 
	ld (hl),h			;7cc3	74 	t 
	ld h,c			;7cc4	61 	a 
	ld (lac3bh),hl		;7cc5	22 3b ac 	" ; . 
	ld sp,00e37h		;7cc8	31 37 0e 	1 7 . 
	nop			;7ccb	00 	. 
	nop			;7ccc	00 	. 
	ld de,00000h		;7ccd	11 00 00 	. . . 
	inc l			;7cd0	2c 	, 
	ld sp,00e37h		;7cd1	31 37 0e 	1 7 . 
	nop			;7cd4	00 	. 
	nop			;7cd5	00 	. 
	ld de,00000h		;7cd6	11 00 00 	. . . 
	dec sp			;7cd9	3b 	; 
	ld (00114h),hl		;7cda	22 14 01 	" . . 
	ld c,l			;7cdd	4d 	M 
	ld b,l			;7cde	45 	E 
	ld b,h			;7cdf	44 	D 
	ld b,c			;7ce0	41 	A 
	ld c,h			;7ce1	4c 	L 
	ld c,h			;7ce2	4c 	L 
	ld b,c			;7ce3	41 	A 
	jr nz,l7d2ah		;7ce4	20 44 	  D 
	ld b,l			;7ce6	45 	E 
	inc d			;7ce7	14 	. 
	nop			;7ce8	00 	. 
	ld (lac3bh),hl		;7ce9	22 3b ac 	" ; . 
	ld sp,00e38h		;7cec	31 38 0e 	1 8 . 
	nop			;7cef	00 	. 
	nop			;7cf0	00 	. 
	ld (de),a			;7cf1	12 	. 
	nop			;7cf2	00 	. 
	nop			;7cf3	00 	. 
	inc l			;7cf4	2c 	, 
	ld sp,00e37h		;7cf5	31 37 0e 	1 7 . 
	nop			;7cf8	00 	. 
	nop			;7cf9	00 	. 
	ld de,00000h		;7cfa	11 00 00 	. . . 
	dec sp			;7cfd	3b 	; 
	ld (00114h),hl		;7cfe	22 14 01 	" . . 
	ld c,a			;7d01	4f 	O 
	ld d,d			;7d02	52 	R 
	ld c,a			;7d03	4f 	O 
	inc d			;7d04	14 	. 
	nop			;7d05	00 	. 
	jr nz,l7d29h		;7d06	20 21 	  ! 
	ld (lf13ah),hl		;7d08	22 3a f1 	" : . 
	ld a,b			;7d0b	78 	x 
	dec a			;7d0c	3d 	= 
	ld sp,00e37h		;7d0d	31 37 0e 	1 7 . 
	nop			;7d10	00 	. 
	nop			;7d11	00 	. 
	ld de,00000h		;7d12	11 00 00 	. . . 
	ld a,(l79f1h)		;7d15	3a f1 79 	: . y 
	dec a			;7d18	3d 	= 
	ld (0000eh),a		;7d19	32 0e 00 	2 . . 
	nop			;7d1c	00 	. 
	ld (bc),a			;7d1d	02 	. 
	nop			;7d1e	00 	. 
	nop			;7d1f	00 	. 
	ld a,(033edh)		;7d20	3a ed 33 	: . 3 
	scf			;7d23	37 	7 
	jr nc,l7d56h		;7d24	30 30 	0 0 
	ld c,000h		;7d26	0e 00 	. . 
	nop			;7d28	00 	. 
l7d29h:
	ld (hl),h			;7d29	74 	t 
l7d2ah:
	ld c,000h		;7d2a	0e 00 	. . 
	ld a,(00dfeh)		;7d2c	3a fe 0d 	: . . 
	ld c,074h		;7d2f	0e 74 	. t 
	ld a,(hl)			;7d31	7e 	~ 
	nop			;7d32	00 	. 
	push af			;7d33	f5 	. 
	xor h			;7d34	ac 	. 
	ld a,b			;7d35	78 	x 
l7d36h:
	inc l			;7d36	2c 	, 
	ld a,c			;7d37	79 	y 
	dec sp			;7d38	3b 	; 
	exx			;7d39	d9 	. 
	dec (hl)			;7d3a	35 	5 
	ld c,000h		;7d3b	0e 00 	. . 
	nop			;7d3d	00 	. 
	dec b			;7d3e	05 	. 
	nop			;7d3f	00 	. 
	nop			;7d40	00 	. 
	dec sp			;7d41	3b 	; 
	in a,(031h)		;7d42	db 31 	. 1 
	ld c,000h		;7d44	0e 00 	. . 
	nop			;7d46	00 	. 
	ld bc,00000h		;7d47	01 00 00 	. . . 
	dec sp			;7d4a	3b 	; 
	ld (02020h),hl		;7d4b	22 20 20 	"     
	jr nz,l7d70h		;7d4e	20 20 	    
	jr nz,l7d72h		;7d50	20 20 	    
	jr nz,l7d76h		;7d52	20 22 	  " 
	dec sp			;7d54	3b 	; 
	xor h			;7d55	ac 	. 
l7d56h:
	ld a,b			;7d56	78 	x 
	dec hl			;7d57	2b 	+ 
	ld sp,0000eh		;7d58	31 0e 00 	1 . . 
	nop			;7d5b	00 	. 
	ld bc,00000h		;7d5c	01 00 00 	. . . 
	inc l			;7d5f	2c 	, 
	ld a,c			;7d60	79 	y 
	dec sp			;7d61	3b 	; 
	ld (02220h),hl		;7d62	22 20 22 	"   " 
	dec sp			;7d65	3b 	; 
	xor h			;7d66	ac 	. 
	ld a,b			;7d67	78 	x 
	dec hl			;7d68	2b 	+ 
	ld sp,0000eh		;7d69	31 0e 00 	1 . . 
	nop			;7d6c	00 	. 
	ld bc,00000h		;7d6d	01 00 00 	. . . 
l7d70h:
	inc l			;7d70	2c 	, 
	ld a,c			;7d71	79 	y 
l7d72h:
	dec hl			;7d72	2b 	+ 
	ld (hl),00eh		;7d73	36 0e 	6 . 
	nop			;7d75	00 	. 
l7d76h:
	nop			;7d76	00 	. 
	ld b,000h		;7d77	06 00 	. . 
	nop			;7d79	00 	. 
	dec sp			;7d7a	3b 	; 
	ld (02220h),hl		;7d7b	22 20 22 	"   " 
	dec sp			;7d7e	3b 	; 
	xor h			;7d7f	ac 	. 
l7d80h:
	ld a,b			;7d80	78 	x 
	dec hl			;7d81	2b 	+ 
	ld (0000eh),a		;7d82	32 0e 00 	2 . . 
	nop			;7d85	00 	. 
	ld (bc),a			;7d86	02 	. 
	nop			;7d87	00 	. 
	nop			;7d88	00 	. 
	inc l			;7d89	2c 	, 
	ld a,c			;7d8a	79 	y 
	dec sp			;7d8b	3b 	; 
	ld (02020h),hl		;7d8c	22 20 20 	"     
	jr nz,l7db1h		;7d8f	20 20 	    
	jr nz,l7db3h		;7d91	20 20 	    
	jr nz,l7db7h		;7d93	20 22 	  " 
	ld a,(lacf5h)		;7d95	3a f5 ac 	: . . 
	ld a,b			;7d98	78 	x 
	dec hl			;7d99	2b 	+ 
	ld sp,0000eh		;7d9a	31 0e 00 	1 . . 
	nop			;7d9d	00 	. 
	ld bc,00000h		;7d9e	01 00 00 	. . . 
	inc l			;7da1	2c 	, 
	ld a,c			;7da2	79 	y 
	dec hl			;7da3	2b 	+ 
	ld sp,0000eh		;7da4	31 0e 00 	1 . . 
	nop			;7da7	00 	. 
	ld bc,00000h		;7da8	01 00 00 	. . . 
	dec sp			;7dab	3b 	; 
	ld (hl),e			;7dac	73 	s 
	ld h,l			;7dad	65 	e 
	ld a,(00dfeh)		;7dae	3a fe 0d 	: . . 
l7db1h:
	add a,b			;7db1	80 	. 
	ld sp,hl			;7db2	f9 	. 
l7db3h:
	ret nz			;7db3	c0 	. 
	ld (03433h),a		;7db4	32 33 34 	2 3 4 
l7db7h:
	jr nc,l7de9h		;7db7	30 30 	0 0 
	ld c,000h		;7db9	0e 00 	. . 
	nop			;7dbb	00 	. 
	ld l,b			;7dbc	68 	h 
	ld e,e			;7dbd	5b 	[ 
	nop			;7dbe	00 	. 
	dec c			;7dbf	0d 	. 
	add a,b			;7dc0	80 	. 
	nop			;7dc1	00 	. 
	nop			;7dc2	00 	. 
	ld l,b			;7dc3	68 	h 
	ld e,e			;7dc4	5b 	[ 
	nop			;7dc5	00 	. 
	nop			;7dc6	00 	. 
	ld a,(bc)			;7dc7	0a 	. 
	nop			;7dc8	00 	. 
	nop			;7dc9	00 	. 
	jp (hl)			;7dca	e9 	. 
	ld a,l			;7dcb	7d 	} 
	nop			;7dcc	00 	. 
	nop			;7dcd	00 	. 
	nop			;7dce	00 	. 
	nop			;7dcf	00 	. 
	ld (hl),b			;7dd0	70 	p 
	rla			;7dd1	17 	. 
	nop			;7dd2	00 	. 
	dec c			;7dd3	0d 	. 
	add a,b			;7dd4	80 	. 
	ld d,03bh		;7dd5	16 3b 	. ; 
	jp (hl)			;7dd7	e9 	. 
	nop			;7dd8	00 	. 
	ld (hl),b			;7dd9	70 	p 
	rla			;7dda	17 	. 
	nop			;7ddb	00 	. 
	dec c			;7ddc	0d 	. 
	add a,b			;7ddd	80 	. 
	ld d,03bh		;7dde	16 3b 	. ; 
	jp (hl)			;7de0	e9 	. 
	ld a,l			;7de1	7d 	} 
	ld (bc),a			;7de2	02 	. 
	nop			;7de3	00 	. 
	inc sp			;7de4	33 	3 
	nop			;7de5	00 	. 
	nop			;7de6	00 	. 
	nop			;7de7	00 	. 
	nop			;7de8	00 	. 
l7de9h:
	nop			;7de9	00 	. 
	ld (hl),b			;7dea	70 	p 
	rla			;7deb	17 	. 
	nop			;7dec	00 	. 
	dec c			;7ded	0d 	. 
	add a,b			;7dee	80 	. 
	ld d,03bh		;7def	16 3b 	. ; 
	jp (hl)			;7df1	e9 	. 
	ld a,l			;7df2	7d 	} 
	ld (bc),a			;7df3	02 	. 
	nop			;7df4	00 	. 
	inc sp			;7df5	33 	3 
	nop			;7df6	00 	. 
	nop			;7df7	00 	. 
	nop			;7df8	00 	. 
	nop			;7df9	00 	. 
	ld (hl),b			;7dfa	70 	p 
	rla			;7dfb	17 	. 
	nop			;7dfc	00 	. 
	dec c			;7dfd	0d 	. 
	add a,b			;7dfe	80 	. 
	ld d,03bh		;7dff	16 3b 	. ; 
	jp (hl)			;7e01	e9 	. 
	ld a,l			;7e02	7d 	} 
	ld (bc),a			;7e03	02 	. 
	nop			;7e04	00 	. 
	ld (hl),b			;7e05	70 	p 
	rla			;7e06	17 	. 
	nop			;7e07	00 	. 
	dec c			;7e08	0d 	. 
	add a,b			;7e09	80 	. 
	ld d,03bh		;7e0a	16 3b 	. ; 
	jp (hl)			;7e0c	e9 	. 
	ld a,l			;7e0d	7d 	} 
l7e0eh:
	ld (bc),a			;7e0e	02 	. 
	nop			;7e0f	00 	. 
	inc sp			;7e10	33 	3 
	nop			;7e11	00 	. 
	nop			;7e12	00 	. 
	nop			;7e13	00 	. 
	nop			;7e14	00 	. 
	ld (hl),b			;7e15	70 	p 
	rla			;7e16	17 	. 
	nop			;7e17	00 	. 
	dec c			;7e18	0d 	. 
	add a,b			;7e19	80 	. 
	ld d,03bh		;7e1a	16 3b 	. ; 
	jp (hl)			;7e1c	e9 	. 
	ld a,l			;7e1d	7d 	} 
	ld (bc),a			;7e1e	02 	. 
	nop			;7e1f	00 	. 
	inc sp			;7e20	33 	3 
	nop			;7e21	00 	. 
	nop			;7e22	00 	. 
	nop			;7e23	00 	. 
	nop			;7e24	00 	. 
	nop			;7e25	00 	. 
	nop			;7e26	00 	. 
	nop			;7e27	00 	. 
	nop			;7e28	00 	. 
	nop			;7e29	00 	. 
	sub d			;7e2a	92 	. 
	nop			;7e2b	00 	. 
	dec c			;7e2c	0d 	. 
	add a,b			;7e2d	80 	. 
	nop			;7e2e	00 	. 
	nop			;7e2f	00 	. 
	scf			;7e30	37 	7 
	sub d			;7e31	92 	. 
	nop			;7e32	00 	. 
	ld (hl),b			;7e33	70 	p 
	rla			;7e34	17 	. 
	nop			;7e35	00 	. 
	dec c			;7e36	0d 	. 
	add a,b			;7e37	80 	. 
	ld d,03bh		;7e38	16 3b 	. ; 
	jp (hl)			;7e3a	e9 	. 
	ld a,l			;7e3b	7d 	} 
	ld (bc),a			;7e3c	02 	. 
	nop			;7e3d	00 	. 
	inc sp			;7e3e	33 	3 
	nop			;7e3f	00 	. 
	nop			;7e40	00 	. 
	nop			;7e41	00 	. 
	nop			;7e42	00 	. 
	nop			;7e43	00 	. 
	nop			;7e44	00 	. 
	nop			;7e45	00 	. 
	nop			;7e46	00 	. 
	nop			;7e47	00 	. 
	sub d			;7e48	92 	. 
	nop			;7e49	00 	. 
	dec c			;7e4a	0d 	. 
	add a,b			;7e4b	80 	. 
	nop			;7e4c	00 	. 
	nop			;7e4d	00 	. 
	scf			;7e4e	37 	7 
	sub d			;7e4f	92 	. 
	nop			;7e50	00 	. 
	nop			;7e51	00 	. 
	ld (hl),b			;7e52	70 	p 
	rla			;7e53	17 	. 
	nop			;7e54	00 	. 
	dec c			;7e55	0d 	. 
	add a,b			;7e56	80 	. 
	ld d,03bh		;7e57	16 3b 	. ; 
	jp (hl)			;7e59	e9 	. 
	ld a,l			;7e5a	7d 	} 
	ld (bc),a			;7e5b	02 	. 
	nop			;7e5c	00 	. 
	inc sp			;7e5d	33 	3 
	nop			;7e5e	00 	. 
	nop			;7e5f	00 	. 
	nop			;7e60	00 	. 
	nop			;7e61	00 	. 
	nop			;7e62	00 	. 
	nop			;7e63	00 	. 
	nop			;7e64	00 	. 
	nop			;7e65	00 	. 
	nop			;7e66	00 	. 
	sub d			;7e67	92 	. 
	nop			;7e68	00 	. 
	dec c			;7e69	0d 	. 
	add a,b			;7e6a	80 	. 
	nop			;7e6b	00 	. 
	nop			;7e6c	00 	. 
	scf			;7e6d	37 	7 
	sub d			;7e6e	92 	. 
	nop			;7e6f	00 	. 
	nop			;7e70	00 	. 
	ld a,(bc)			;7e71	0a 	. 
	nop			;7e72	00 	. 
	nop			;7e73	00 	. 
	nop			;7e74	00 	. 
	nop			;7e75	00 	. 
	nop			;7e76	00 	. 
	nop			;7e77	00 	. 
	nop			;7e78	00 	. 
	nop			;7e79	00 	. 
	nop			;7e7a	00 	. 
	nop			;7e7b	00 	. 
	nop			;7e7c	00 	. 
	inc sp			;7e7d	33 	3 
	nop			;7e7e	00 	. 
	nop			;7e7f	00 	. 
	nop			;7e80	00 	. 
	nop			;7e81	00 	. 
	nop			;7e82	00 	. 
	nop			;7e83	00 	. 
	nop			;7e84	00 	. 
	nop			;7e85	00 	. 
	nop			;7e86	00 	. 
	nop			;7e87	00 	. 
	nop			;7e88	00 	. 
	nop			;7e89	00 	. 
	nop			;7e8a	00 	. 
	nop			;7e8b	00 	. 
	nop			;7e8c	00 	. 
	nop			;7e8d	00 	. 
	nop			;7e8e	00 	. 
	nop			;7e8f	00 	. 
	dec c			;7e90	0d 	. 
	add a,b			;7e91	80 	. 
	nop			;7e92	00 	. 
	nop			;7e93	00 	. 
	jp pe,00090h		;7e94	ea 90 00 	. . . 
	nop			;7e97	00 	. 
	ld a,(bc)			;7e98	0a 	. 
	nop			;7e99	00 	. 
	nop			;7e9a	00 	. 
	nop			;7e9b	00 	. 
	inc sp			;7e9c	33 	3 
	nop			;7e9d	00 	. 
	nop			;7e9e	00 	. 
	nop			;7e9f	00 	. 
	nop			;7ea0	00 	. 
	nop			;7ea1	00 	. 
	nop			;7ea2	00 	. 
	nop			;7ea3	00 	. 
	nop			;7ea4	00 	. 
	nop			;7ea5	00 	. 
	nop			;7ea6	00 	. 
	nop			;7ea7	00 	. 
	nop			;7ea8	00 	. 
	nop			;7ea9	00 	. 
	nop			;7eaa	00 	. 
	nop			;7eab	00 	. 
	nop			;7eac	00 	. 
	nop			;7ead	00 	. 
	nop			;7eae	00 	. 
	dec c			;7eaf	0d 	. 
	add a,b			;7eb0	80 	. 
	nop			;7eb1	00 	. 
	nop			;7eb2	00 	. 
	jp pe,00090h		;7eb3	ea 90 00 	. . . 
	nop			;7eb6	00 	. 
	ld a,(bc)			;7eb7	0a 	. 
	nop			;7eb8	00 	. 
	nop			;7eb9	00 	. 
	nop			;7eba	00 	. 
	in a,(002h)		;7ebb	db 02 	. . 
	ld c,l			;7ebd	4d 	M 
	nop			;7ebe	00 	. 
	jp pe,01652h		;7ebf	ea 52 16 	. R . 
	nop			;7ec2	00 	. 
	jp (hl)			;7ec3	e9 	. 
	ld d,d			;7ec4	52 	R 
	ret po			;7ec5	e0 	. 
	ld d,a			;7ec6	57 	W 
	di			;7ec7	f3 	. 
	dec c			;7ec8	0d 	. 
	adc a,00bh		;7ec9	ce 0b 	. . 
	ex (sp),hl			;7ecb	e3 	. 
	ld d,b			;7ecc	50 	P 
	di			;7ecd	f3 	. 
	dec c			;7ece	0d 	. 
	adc a,00bh		;7ecf	ce 0b 	. . 
	jp po,lce50h		;7ed1	e2 50 ce 	. P . 
	dec bc			;7ed4	0b 	. 
	in a,(002h)		;7ed5	db 02 	. . 
	ld c,l			;7ed7	4d 	M 
	nop			;7ed8	00 	. 
	nop			;7ed9	00 	. 
	adc a,00bh		;7eda	ce 0b 	. . 
	adc a,00bh		;7edc	ce 0b 	. . 
	adc a,00bh		;7ede	ce 0b 	. . 
	adc a,00bh		;7ee0	ce 0b 	. . 
	adc a,00bh		;7ee2	ce 0b 	. . 
	ret c			;7ee4	d8 	. 
	ld c,b			;7ee5	48 	H 
	add hl,bc			;7ee6	09 	. 
	ld a,(bc)			;7ee7	0a 	. 
	call c,sub_fe0ah		;7ee8	dc 0a fe 	. . . 
	in a,(002h)		;7eeb	db 02 	. . 
	ld c,l			;7eed	4d 	M 
	nop			;7eee	00 	. 
	dec bc			;7eef	0b 	. 
	ld a,(hl)			;7ef0	7e 	~ 
	inc (hl)			;7ef1	34 	4 
	inc (hl)			;7ef2	34 	4 
	dec hl			;7ef3	2b 	+ 
	ld h,07fh		;7ef4	26 7f 	&  
	ld (lbb7fh),hl		;7ef6	22 7f bb 	"  . 
	ld a,(0165dh)		;7ef9	3a 5d 16 	: ] . 
	in a,(02bh)		;7efc	db 2b 	. + 
	add hl,hl			;7efe	29 	) 
l7effh:
	ld a,a			;7eff	7f 	 
sub_7f00h:
	rra			;7f00	1f 	. 
	ld a,(hl)			;7f01	7e 	~ 
	ld (de),a			;7f02	12 	. 
	ld (de),a			;7f03	12 	. 
sub_7f04h:
	di			;7f04	f3 	. 
	add hl,de			;7f05	19 	. 
	rra			;7f06	1f 	. 
	ld a,(hl)			;7f07	7e 	~ 
	ld d,d			;7f08	52 	R 
	inc e			;7f09	1c 	. 
	halt			;7f0a	76 	v 
	dec de			;7f0b	1b 	. 
sub_7f0ch:
	inc bc			;7f0c	03 	. 
	inc de			;7f0d	13 	. 
	inc d			;7f0e	14 	. 
	nop			;7f0f	00 	. 
	inc bc			;7f10	03 	. 
	nop			;7f11	00 	. 
	ld a,0f3h		;7f12	3e f3 	> . 
	ld hl,lb469h		;7f14	21 69 b4 	! i . 
	ld (hl),0ffh		;7f17	36 ff 	6 . 
	call sub_81e4h		;7f19	cd e4 81 	. . . 
	ld bc,lf7feh		;7f1c	01 fe f7 	. . . 
	in a,(c)		;7f1f	ed 78 	. x 
	bit 0,a		;7f21	cb 47 	. G 
	jr nz,l7f27h		;7f23	20 02 	  . 
	ei			;7f25	fb 	. 
	ret			;7f26	c9 	. 
l7f27h:
	call sub_8e80h		;7f27	cd 80 8e 	. . . 
	nop			;7f2a	00 	. 
	nop			;7f2b	00 	. 
	nop			;7f2c	00 	. 
	jp (hl)			;7f2d	e9 	. 
	nop			;7f2e	00 	. 
	nop			;7f2f	00 	. 
	ret			;7f30	c9 	. 
	call 0028eh		;7f31	cd 8e 02 	. . . 
	ld b,000h		;7f34	06 00 	. . 
	ld c,e			;7f36	4b 	K 
	ret			;7f37	c9 	. 
l7f38h:
	call 0028eh		;7f38	cd 8e 02 	. . . 
	ld a,0ffh		;7f3b	3e ff 	> . 
	cp e			;7f3d	bb 	. 
	jr z,l7f38h		;7f3e	28 f8 	( . 
	ret			;7f40	c9 	. 
	push bc			;7f41	c5 	. 
	ld c,e			;7f42	4b 	K 
	ld b,d			;7f43	42 	B 
	ld a,(ix+000h)		;7f44	dd 7e 00 	. ~ . 
	inc ix		;7f47	dd 23 	. # 
	ld e,000h		;7f49	1e 00 	. . 
	rra			;7f4b	1f 	. 
	rr e		;7f4c	cb 1b 	. . 
	rra			;7f4e	1f 	. 
	rr e		;7f4f	cb 1b 	. . 
	and 03fh		;7f51	e6 3f 	. ? 
	add a,080h		;7f53	c6 80 	. . 
	ld d,a			;7f55	57 	W 
	call sub_8130h		;7f56	cd 30 81 	. 0 . 
	ld a,010h		;7f59	3e 10 	> . 
l7f5bh:
	push af			;7f5b	f5 	. 
	ex de,hl			;7f5c	eb 	. 
	ld a,(de)			;7f5d	1a 	. 
	and (hl)			;7f5e	a6 	. 
	inc hl			;7f5f	23 	# 
	or (hl)			;7f60	b6 	. 
	inc hl			;7f61	23 	# 
	ld (de),a			;7f62	12 	. 
	inc e			;7f63	1c 	. 
sub_7f64h:
	ld a,(de)			;7f64	1a 	. 
	and (hl)			;7f65	a6 	. 
	inc hl			;7f66	23 	# 
	or (hl)			;7f67	b6 	. 
	inc hl			;7f68	23 	# 
	ld (de),a			;7f69	12 	. 
	ex de,hl			;7f6a	eb 	. 
	add hl,bc			;7f6b	09 	. 
	pop af			;7f6c	f1 	. 
	dec a			;7f6d	3d 	= 
	jr nz,l7f5bh		;7f6e	20 eb 	  . 
	ld e,c			;7f70	59 	Y 
	ld d,b			;7f71	50 	P 
	pop bc			;7f72	c1 	. 
	ret			;7f73	c9 	. 
	ld ix,lb4b0h		;7f74	dd 21 b0 b4 	. ! . . 
	ld iy,lb480h		;7f78	fd 21 80 b4 	. ! . . 
	call sub_8a5dh		;7f7c	cd 5d 8a 	. ] . 
	ld ix,0b4c0h		;7f7f	dd 21 c0 b4 	. ! . . 
	ld iy,lb480h		;7f83	fd 21 80 b4 	. ! . . 
	call sub_8a5dh		;7f87	cd 5d 8a 	. ] . 
	defb 0ddh,000h,000h	;illegal sequence		;7f8a	dd 00 00 	. . . 
	nop			;7f8d	00 	. 
	nop			;7f8e	00 	. 
	nop			;7f8f	00 	. 
	nop			;7f90	00 	. 
	nop			;7f91	00 	. 
	nop			;7f92	00 	. 
	nop			;7f93	00 	. 
	nop			;7f94	00 	. 
	nop			;7f95	00 	. 
	nop			;7f96	00 	. 
	nop			;7f97	00 	. 
	nop			;7f98	00 	. 
	nop			;7f99	00 	. 
	nop			;7f9a	00 	. 
	in a,(002h)		;7f9b	db 02 	. . 
	ld c,l			;7f9d	4d 	M 
	nop			;7f9e	00 	. 
	pop af			;7f9f	f1 	. 
	in a,(002h)		;7fa0	db 02 	. . 
	ld c,l			;7fa2	4d 	M 
	nop			;7fa3	00 	. 
	add a,h			;7fa4	84 	. 
	ld b,(hl)			;7fa5	46 	F 
	ld e,h			;7fa6	5c 	\ 
	nop			;7fa7	00 	. 
	in a,(002h)		;7fa8	db 02 	. . 
	ld c,l			;7faa	4d 	M 
	nop			;7fab	00 	. 
	ret po			;7fac	e0 	. 
	ld d,a			;7fad	57 	W 
	di			;7fae	f3 	. 
	dec c			;7faf	0d 	. 
	in a,(002h)		;7fb0	db 02 	. . 
	in a,(002h)		;7fb2	db 02 	. . 
	in a,(002h)		;7fb4	db 02 	. . 
	in a,(002h)		;7fb6	db 02 	. . 
	ld c,l			;7fb8	4d 	M 
	nop			;7fb9	00 	. 
	jp p,00053h		;7fba	f2 53 00 	. S . 
	nop			;7fbd	00 	. 
	and e			;7fbe	a3 	. 
	ld a,0f3h		;7fbf	3e f3 	> . 
	dec c			;7fc1	0d 	. 
	adc a,00bh		;7fc2	ce 0b 	. . 
	call pe,lce50h		;7fc4	ec 50 ce 	. P . 
	dec bc			;7fc7	0b 	. 
	in d,(c)		;7fc8	ed 50 	. P 
	inc d			;7fca	14 	. 
	rla			;7fcb	17 	. 
	call c,0ce0ah		;7fcc	dc 0a ce 	. . . 
	dec bc			;7fcf	0b 	. 
	di			;7fd0	f3 	. 
	ld d,b			;7fd1	50 	P 
	ld c,017h		;7fd2	0e 17 	. . 
	call c,0b10ah		;7fd4	dc 0a b1 	. . . 
	inc sp			;7fd7	33 	3 
	push bc			;7fd8	c5 	. 
	ld a,l			;7fd9	7d 	} 
	dec b			;7fda	05 	. 
	nop			;7fdb	00 	. 
	or c			;7fdc	b1 	. 
	inc sp			;7fdd	33 	3 
	push bc			;7fde	c5 	. 
	ld a,l			;7fdf	7d 	} 
	or a			;7fe0	b7 	. 
	dec l			;7fe1	2d 	- 
	pop bc			;7fe2	c1 	. 
	ld a,l			;7fe3	7d 	} 
	ccf			;7fe4	3f 	? 
	dec b			;7fe5	05 	. 
	ld (hl),l			;7fe6	75 	u 
	ld e,e			;7fe7	5b 	[ 
	dec hl			;7fe8	2b 	+ 
	dec l			;7fe9	2d 	- 
	ld h,l			;7fea	65 	e 
	inc sp			;7feb	33 	3 
	ld e,b			;7fec	58 	X 
	daa			;7fed	27 	' 
	defb 0edh;next byte illegal after ed		;7fee	ed 	. 
	djnz l7ffeh		;7fef	10 0d 	. . 
	nop			;7ff1	00 	. 
	add hl,bc			;7ff2	09 	. 
	nop			;7ff3	00 	. 
	add a,l			;7ff4	85 	. 
	inc e			;7ff5	1c 	. 
	djnz l8014h		;7ff6	10 1c 	. . 
	ld d,d			;7ff8	52 	R 
	dec de			;7ff9	1b 	. 
	halt			;7ffa	76 	v 
	dec de			;7ffb	1b 	. 
	inc bc			;7ffc	03 	. 
	inc de			;7ffd	13 	. 
l7ffeh:
	nop			;7ffe	00 	. 
	ld a,0f3h		;7fff	3e f3 	> . 
	ld hl,lb469h		;8001	21 69 b4 	! i . 
	ld (hl),0ffh		;8004	36 ff 	6 . 
	call sub_81e4h		;8006	cd e4 81 	. . . 
l8009h:
	ld bc,lf7feh		;8009	01 fe f7 	. . . 
	in a,(c)		;800c	ed 78 	. x 
	bit 0,a		;800e	cb 47 	. G 
	jr nz,l8014h		;8010	20 02 	  . 
	ei			;8012	fb 	. 
	ret			;8013	c9 	. 
l8014h:
	call sub_8e80h		;8014	cd 80 8e 	. . . 
	call sub_8ea0h		;8017	cd a0 8e 	. . . 
	call sub_8ed0h		;801a	cd d0 8e 	. . . 
	ld a,(lb438h)		;801d	3a 38 b4 	: 8 . 
	cp 0ffh		;8020	fe ff 	. . 
	jp z,l8009h		;8022	ca 09 80 	. . . 
	dec a			;8025	3d 	= 
	ld (lb438h),a		;8026	32 38 b4 	2 8 . 
	jp nz,l8009h		;8029	c2 09 80 	. . . 
	ld a,(0b428h)		;802c	3a 28 b4 	: ( . 
	ld (l5c76h),a		;802f	32 76 5c 	2 v \ 
	ei			;8032	fb 	. 
	ret			;8033	c9 	. 
	ld h,h			;8034	64 	d 
	ld a,c			;8035	79 	y 
	ld d,a			;8036	57 	W 
	ld l,b			;8037	68 	h 
	ld l,c			;8038	69 	i 
	ld (hl),h			;8039	74 	t 
	ld h,l			;803a	65 	e 
	ld sp,03839h		;803b	31 39 38 	1 9 8 
	inc sp			;803e	33 	3 
	ld a,a			;803f	7f 	 
	ld d,e			;8040	53 	S 
	ld h,c			;8041	61 	a 
	ld l,(hl)			;8042	6e 	n 
	ld h,h			;8043	64 	d 
	ld a,c			;8044	79 	y 
	ld d,a			;8045	57 	W 
	ld l,b			;8046	68 	h 
	ld l,c			;8047	69 	i 
	ld (hl),h			;8048	74 	t 
	ld h,l			;8049	65 	e 
	ld sp,03839h		;804a	31 39 38 	1 9 8 
	inc sp			;804d	33 	3 
	ld a,a			;804e	7f 	 
	ld d,e			;804f	53 	S 
	ld h,c			;8050	61 	a 
	ld l,(hl)			;8051	6e 	n 
	ld h,h			;8052	64 	d 
	ld a,c			;8053	79 	y 
	ld d,a			;8054	57 	W 
	ld l,b			;8055	68 	h 
	ld l,c			;8056	69 	i 
	ld (hl),h			;8057	74 	t 
	ld h,l			;8058	65 	e 
	ld sp,03839h		;8059	31 39 38 	1 9 8 
	inc sp			;805c	33 	3 
	rst 38h			;805d	ff 	. 
	rst 38h			;805e	ff 	. 
	rst 38h			;805f	ff 	. 
sub_8060h:
	ld bc,lfefeh		;8060	01 fe fe 	. . . 
	in a,(c)		;8063	ed 78 	. x 
	cpl			;8065	2f 	/ 
	and 018h		;8066	e6 18 	. . 
	rrca			;8068	0f 	. 
	rrca			;8069	0f 	. 
	ld e,a			;806a	5f 	_ 
	ld a,(ix+007h)		;806b	dd 7e 07 	. ~ . 
	and 0f9h		;806e	e6 f9 	. . 
	or e			;8070	b3 	. 
	ld (ix+007h),a		;8071	dd 77 07 	. w . 
	ld a,(ix+006h)		;8074	dd 7e 06 	. ~ . 
	and a			;8077	a7 	. 
	ret nz			;8078	c0 	. 
	ld b,07fh		;8079	06 7f 	.  
	in a,(c)		;807b	ed 78 	. x 
	cpl			;807d	2f 	/ 
	and 006h		;807e	e6 06 	. . 
	cp 002h		;8080	fe 02 	. . 
	jr nz,l8088h		;8082	20 04 	  . 
	dec (ix+004h)		;8084	dd 35 04 	. 5 . 
	ret			;8087	c9 	. 
l8088h:
	cp 004h		;8088	fe 04 	. . 
	jr nz,l808fh		;808a	20 03 	  . 
	inc (ix+004h)		;808c	dd 34 04 	. 4 . 
l808fh:
	ret			;808f	c9 	. 
	call 0028eh		;8090	cd 8e 02 	. . . 
	ld b,000h		;8093	06 00 	. . 
	ld c,e			;8095	4b 	K 
	ret			;8096	c9 	. 
l8097h:
	call 0028eh		;8097	cd 8e 02 	. . . 
	ld a,0ffh		;809a	3e ff 	> . 
	cp e			;809c	bb 	. 
	jr z,l8097h		;809d	28 f8 	( . 
	ret			;809f	c9 	. 
sub_80a0h:
	push bc			;80a0	c5 	. 
	ld c,e			;80a1	4b 	K 
	ld b,d			;80a2	42 	B 
	ld a,(ix+000h)		;80a3	dd 7e 00 	. ~ . 
	inc ix		;80a6	dd 23 	. # 
	ld e,000h		;80a8	1e 00 	. . 
	rra			;80aa	1f 	. 
	rr e		;80ab	cb 1b 	. . 
	rra			;80ad	1f 	. 
	rr e		;80ae	cb 1b 	. . 
	and 03fh		;80b0	e6 3f 	. ? 
	add a,080h		;80b2	c6 80 	. . 
	ld d,a			;80b4	57 	W 
	call sub_8130h		;80b5	cd 30 81 	. 0 . 
	ld a,010h		;80b8	3e 10 	> . 
l80bah:
	push af			;80ba	f5 	. 
	ex de,hl			;80bb	eb 	. 
	ld a,(de)			;80bc	1a 	. 
	and (hl)			;80bd	a6 	. 
	inc hl			;80be	23 	# 
	or (hl)			;80bf	b6 	. 
	inc hl			;80c0	23 	# 
	ld (de),a			;80c1	12 	. 
	inc e			;80c2	1c 	. 
	ld a,(de)			;80c3	1a 	. 
	and (hl)			;80c4	a6 	. 
	inc hl			;80c5	23 	# 
	or (hl)			;80c6	b6 	. 
	inc hl			;80c7	23 	# 
	ld (de),a			;80c8	12 	. 
	ex de,hl			;80c9	eb 	. 
	add hl,bc			;80ca	09 	. 
	pop af			;80cb	f1 	. 
	dec a			;80cc	3d 	= 
	jr nz,l80bah		;80cd	20 eb 	  . 
	ld e,c			;80cf	59 	Y 
	ld d,b			;80d0	50 	P 
	pop bc			;80d1	c1 	. 
	ret			;80d2	c9 	. 
sub_80d3h:
	ld ix,lb4b0h		;80d3	dd 21 b0 b4 	. ! . . 
	ld iy,lb480h		;80d7	fd 21 80 b4 	. ! . . 
	call sub_8a5dh		;80db	cd 5d 8a 	. ] . 
	ld ix,0b4c0h		;80de	dd 21 c0 b4 	. ! . . 
	ld iy,lb480h		;80e2	fd 21 80 b4 	. ! . . 
	call sub_8a5dh		;80e6	cd 5d 8a 	. ] . 
	ld ix,0b4d0h		;80e9	dd 21 d0 b4 	. ! . . 
	call sub_8a5dh		;80ed	cd 5d 8a 	. ] . 
	ld ix,0b4e0h		;80f0	dd 21 e0 b4 	. ! . . 
	call sub_8a5dh		;80f4	cd 5d 8a 	. ] . 
	ld ix,0b4f0h		;80f7	dd 21 f0 b4 	. ! . . 
	call sub_8a5dh		;80fb	cd 5d 8a 	. ] . 
	ret			;80fe	c9 	. 
l80ffh:
	rst 38h			;80ff	ff 	. 
sub_8100h:
	ld hl,0a180h		;8100	21 80 a1 	! . . 
	ld de,04421h		;8103	11 21 44 	. ! D 
	ld b,000h		;8106	06 00 	. . 
	ld a,002h		;8108	3e 02 	> . 
l810ah:
	push af			;810a	f5 	. 
	jr l8112h		;810b	18 05 	. . 
l810dh:
	ld c,0e2h		;810d	0e e2 	. . 
	ex de,hl			;810f	eb 	. 
	add hl,bc			;8110	09 	. 
	ex de,hl			;8111	eb 	. 
l8112h:
	ld c,01eh		;8112	0e 1e 	. . 
	inc hl			;8114	23 	# 
	ldir		;8115	ed b0 	. . 
	inc hl			;8117	23 	# 
	ld a,l			;8118	7d 	} 
	and 0e0h		;8119	e6 e0 	. . 
	jr nz,l810dh		;811b	20 f0 	  . 
	inc de			;811d	13 	. 
	inc de			;811e	13 	. 
	ld a,h			;811f	7c 	| 
	and 007h		;8120	e6 07 	. . 
	jr z,l812ah		;8122	28 06 	( . 
	ld a,d			;8124	7a 	z 
	add a,0f9h		;8125	c6 f9 	. . 
	ld d,a			;8127	57 	W 
	jr l8112h		;8128	18 e8 	. . 
l812ah:
	pop af			;812a	f1 	. 
	dec a			;812b	3d 	= 
	jr nz,l810ah		;812c	20 dc 	  . 
	ret			;812e	c9 	. 
	rst 38h			;812f	ff 	. 
sub_8130h:
	ld a,l			;8130	7d 	} 
	rla			;8131	17 	. 
	rl h		;8132	cb 14 	. . 
	rla			;8134	17 	. 
	rl h		;8135	cb 14 	. . 
	rla			;8137	17 	. 
	rl h		;8138	cb 14 	. . 
	rlca			;813a	07 	. 
	rl l		;813b	cb 15 	. . 
	rl l		;813d	cb 15 	. . 
	rra			;813f	1f 	. 
	ld a,l			;8140	7d 	} 
	rra			;8141	1f 	. 
	and 09fh		;8142	e6 9f 	. . 
	ld l,a			;8144	6f 	o 
	ld a,h			;8145	7c 	| 
	sub 008h		;8146	d6 08 	. . 
	ld h,a			;8148	67 	g 
	ret			;8149	c9 	. 
	rst 38h			;814a	ff 	. 
	rst 38h			;814b	ff 	. 
	rst 38h			;814c	ff 	. 
	rst 38h			;814d	ff 	. 
	rst 38h			;814e	ff 	. 
	rst 38h			;814f	ff 	. 
	rst 38h			;8150	ff 	. 
	rst 38h			;8151	ff 	. 
	rst 38h			;8152	ff 	. 
	rst 38h			;8153	ff 	. 
	rst 38h			;8154	ff 	. 
	rst 38h			;8155	ff 	. 
	rst 38h			;8156	ff 	. 
	rst 38h			;8157	ff 	. 
	rst 38h			;8158	ff 	. 
	rst 38h			;8159	ff 	. 
	rst 38h			;815a	ff 	. 
	rst 38h			;815b	ff 	. 
	rst 38h			;815c	ff 	. 
	rst 38h			;815d	ff 	. 
	rst 38h			;815e	ff 	. 
	rst 38h			;815f	ff 	. 
sub_8160h:
	ld bc,040ffh		;8160	01 ff 40 	. . @ 
	ld hl,0b500h		;8163	21 00 b5 	! . . 
l8166h:
	ld (hl),c			;8166	71 	q 
	inc l			;8167	2c 	, 
	ld (hl),c			;8168	71 	q 
	inc l			;8169	2c 	, 
	ld (hl),c			;816a	71 	q 
	inc l			;816b	2c 	, 
	ld (hl),c			;816c	71 	q 
	inc l			;816d	2c 	, 
	ld (hl),c			;816e	71 	q 
	inc l			;816f	2c 	, 
	ld (hl),c			;8170	71 	q 
	inc l			;8171	2c 	, 
	ld (hl),c			;8172	71 	q 
	inc l			;8173	2c 	, 
	ld (hl),c			;8174	71 	q 
	inc hl			;8175	23 	# 
	djnz l8166h		;8176	10 ee 	. . 
	ret			;8178	c9 	. 
	rst 38h			;8179	ff 	. 
	rst 38h			;817a	ff 	. 
	rst 38h			;817b	ff 	. 
	rst 38h			;817c	ff 	. 
	rst 38h			;817d	ff 	. 
	rst 38h			;817e	ff 	. 
	rst 38h			;817f	ff 	. 
sub_8180h:
	ld b,080h		;8180	06 80 	. . 
	ld hl,0b500h		;8182	21 00 b5 	! . . 
l8185h:
	ld a,(de)			;8185	1a 	. 
	and c			;8186	a1 	. 
	jr z,l818ah		;8187	28 01 	( . 
	ld (hl),c			;8189	71 	q 
l818ah:
	inc l			;818a	2c 	, 
	inc e			;818b	1c 	. 
	ld a,(de)			;818c	1a 	. 
	and c			;818d	a1 	. 
	jr z,l8191h		;818e	28 01 	( . 
	ld (hl),c			;8190	71 	q 
l8191h:
	inc l			;8191	2c 	, 
	inc e			;8192	1c 	. 
	ld a,(de)			;8193	1a 	. 
	and c			;8194	a1 	. 
	jr z,l8198h		;8195	28 01 	( . 
	ld (hl),c			;8197	71 	q 
l8198h:
	inc l			;8198	2c 	, 
	inc e			;8199	1c 	. 
	ld a,(de)			;819a	1a 	. 
	and c			;819b	a1 	. 
	jr z,l819fh		;819c	28 01 	( . 
	ld (hl),c			;819e	71 	q 
l819fh:
	inc hl			;819f	23 	# 
	inc de			;81a0	13 	. 
	djnz l8185h		;81a1	10 e2 	. . 
	ret			;81a3	c9 	. 
	rst 38h			;81a4	ff 	. 
	rst 38h			;81a5	ff 	. 
	rst 38h			;81a6	ff 	. 
	rst 38h			;81a7	ff 	. 
	rst 38h			;81a8	ff 	. 
	rst 38h			;81a9	ff 	. 
	rst 38h			;81aa	ff 	. 
	rst 38h			;81ab	ff 	. 
	rst 38h			;81ac	ff 	. 
	rst 38h			;81ad	ff 	. 
	rst 38h			;81ae	ff 	. 
	rst 38h			;81af	ff 	. 
sub_81b0h:
	call sub_8160h		;81b0	cd 60 81 	. ` . 
	ld c,001h		;81b3	0e 01 	. . 
	ld de,0b180h		;81b5	11 80 b1 	. . . 
	call sub_8180h		;81b8	cd 80 81 	. . . 
	ld c,002h		;81bb	0e 02 	. . 
	ld de,lb1a0h		;81bd	11 a0 b1 	. . . 
	call sub_8180h		;81c0	cd 80 81 	. . . 
	ld c,004h		;81c3	0e 04 	. . 
	ld de,lb1c0h		;81c5	11 c0 b1 	. . . 
	call sub_8180h		;81c8	cd 80 81 	. . . 
	ld c,008h		;81cb	0e 08 	. . 
	ld de,lb1e0h		;81cd	11 e0 b1 	. . . 
	call sub_8180h		;81d0	cd 80 81 	. . . 
	ld c,010h		;81d3	0e 10 	. . 
	ld de,lb200h		;81d5	11 00 b2 	. . . 
	call sub_8180h		;81d8	cd 80 81 	. . . 
	ld c,020h		;81db	0e 20 	.   
	ld de,lb220h		;81dd	11 20 b2 	.   . 
	call sub_8180h		;81e0	cd 80 81 	. . . 
	ret			;81e3	c9 	. 
sub_81e4h:
	ld a,004h		;81e4	3e 04 	> . 
	call sub_8e02h		;81e6	cd 02 8e 	. . . 
	ld a,008h		;81e9	3e 08 	> . 
	call sub_8e02h		;81eb	cd 02 8e 	. . . 
	ld a,00bh		;81ee	3e 0b 	> . 
	call sub_8e02h		;81f0	cd 02 8e 	. . . 
	ret			;81f3	c9 	. 
	rst 38h			;81f4	ff 	. 
	rst 38h			;81f5	ff 	. 
	rst 38h			;81f6	ff 	. 
	rst 38h			;81f7	ff 	. 
	rst 38h			;81f8	ff 	. 
	rst 38h			;81f9	ff 	. 
	rst 38h			;81fa	ff 	. 
	rst 38h			;81fb	ff 	. 
	rst 38h			;81fc	ff 	. 
	rst 38h			;81fd	ff 	. 
	rst 38h			;81fe	ff 	. 
	rst 38h			;81ff	ff 	. 
	ld de,0001fh		;8200	11 1f 00 	. . . 
l8203h:
	call sub_8130h		;8203	cd 30 81 	. 0 . 
	ld a,(hl)			;8206	7e 	~ 
	or 001h		;8207	f6 01 	. . 
	ld (hl),a			;8209	77 	w 
	inc h			;820a	24 	$ 
	ld (hl),0aah		;820b	36 aa 	6 . 
	inc l			;820d	2c 	, 
	ld (hl),0bbh		;820e	36 bb 	6 . 
	dec h			;8210	25 	% 
	ld a,(hl)			;8211	7e 	~ 
	and 07fh		;8212	e6 7f 	.  
	ld (hl),a			;8214	77 	w 
	add hl,de			;8215	19 	. 
	ld a,(hl)			;8216	7e 	~ 
	and 0f8h		;8217	e6 f8 	. . 
	or 004h		;8219	f6 04 	. . 
	ld (hl),a			;821b	77 	w 
	inc h			;821c	24 	$ 
	ld (hl),055h		;821d	36 55 	6 U 
	inc l			;821f	2c 	, 
	ld (hl),0eeh		;8220	36 ee 	6 . 
	dec h			;8222	25 	% 
	ld a,(hl)			;8223	7e 	~ 
	and 01fh		;8224	e6 1f 	. . 
	or 040h		;8226	f6 40 	. @ 
	ld (hl),a			;8228	77 	w 
	add hl,de			;8229	19 	. 
	ld a,(hl)			;822a	7e 	~ 
	and 0e0h		;822b	e6 e0 	. . 
	or 011h		;822d	f6 11 	. . 
	ld (hl),a			;822f	77 	w 
	inc h			;8230	24 	$ 
	ld (hl),0aah		;8231	36 aa 	6 . 
	inc l			;8233	2c 	, 
	ld (hl),0bbh		;8234	36 bb 	6 . 
	dec h			;8236	25 	% 
	ld a,(hl)			;8237	7e 	~ 
	and 007h		;8238	e6 07 	. . 
	or 010h		;823a	f6 10 	. . 
	ld (hl),a			;823c	77 	w 
	add hl,de			;823d	19 	. 
	ld a,(hl)			;823e	7e 	~ 
	and 080h		;823f	e6 80 	. . 
	or 044h		;8241	f6 44 	. D 
	ld (hl),a			;8243	77 	w 
	inc h			;8244	24 	$ 
	ld (hl),055h		;8245	36 55 	6 U 
	inc l			;8247	2c 	, 
	ld (hl),0eeh		;8248	36 ee 	6 . 
	dec h			;824a	25 	% 
	ld a,(hl)			;824b	7e 	~ 
	and 001h		;824c	e6 01 	. . 
	or 044h		;824e	f6 44 	. D 
	ld (hl),a			;8250	77 	w 
	add hl,de			;8251	19 	. 
	ld (hl),091h		;8252	36 91 	6 . 
	inc h			;8254	24 	$ 
	ld a,(hl)			;8255	7e 	~ 
	and 080h		;8256	e6 80 	. . 
	or 02ah		;8258	f6 2a 	. * 
	ld (hl),a			;825a	77 	w 
	inc l			;825b	2c 	, 
	ld a,(hl)			;825c	7e 	~ 
	and 001h		;825d	e6 01 	. . 
	or 0bah		;825f	f6 ba 	. . 
	ld (hl),a			;8261	77 	w 
	dec h			;8262	25 	% 
	ld (hl),011h		;8263	36 11 	6 . 
	add hl,de			;8265	19 	. 
	ld (hl),044h		;8266	36 44 	6 D 
	inc h			;8268	24 	$ 
	ld a,(hl)			;8269	7e 	~ 
	and 0e0h		;826a	e6 e0 	. . 
	or 015h		;826c	f6 15 	. . 
	ld (hl),a			;826e	77 	w 
	inc l			;826f	2c 	, 
	ld a,(hl)			;8270	7e 	~ 
	and 007h		;8271	e6 07 	. . 
	or 0e8h		;8273	f6 e8 	. . 
	ld (hl),a			;8275	77 	w 
	dec h			;8276	25 	% 
	ld (hl),046h		;8277	36 46 	6 F 
	add hl,de			;8279	19 	. 
	ld (hl),0a9h		;827a	36 a9 	6 . 
	inc h			;827c	24 	$ 
	ld a,(hl)			;827d	7e 	~ 
	and 0f8h		;827e	e6 f8 	. . 
	or 002h		;8280	f6 02 	. . 
	ld (hl),a			;8282	77 	w 
	inc l			;8283	2c 	, 
	ld a,(hl)			;8284	7e 	~ 
	and 01fh		;8285	e6 1f 	. . 
	or 0a0h		;8287	f6 a0 	. . 
	ld (hl),a			;8289	77 	w 
	dec h			;828a	25 	% 
	ld (hl),01bh		;828b	36 1b 	6 . 
	add hl,de			;828d	19 	. 
	ld (hl),054h		;828e	36 54 	6 T 
	inc h			;8290	24 	$ 
	ld a,(hl)			;8291	7e 	~ 
	or 001h		;8292	f6 01 	. . 
	ld (hl),a			;8294	77 	w 
	inc l			;8295	2c 	, 
	ld a,(hl)			;8296	7e 	~ 
	or 080h		;8297	f6 80 	. . 
	ld (hl),a			;8299	77 	w 
	dec h			;829a	25 	% 
	ld (hl),06eh		;829b	36 6e 	6 n 
	jp l852bh		;829d	c3 2b 85 	. + . 
sub_82a0h:
	ld a,(iy+004h)		;82a0	fd 7e 04 	. ~ . 
	ld (ix+004h),a		;82a3	dd 77 04 	. w . 
	ld a,(iy+000h)		;82a6	fd 7e 00 	. ~ . 
	ld (ix+000h),a		;82a9	dd 77 00 	. w . 
	ld a,(iy+001h)		;82ac	fd 7e 01 	. ~ . 
	ld (ix+001h),a		;82af	dd 77 01 	. w . 
	ld a,(iy+002h)		;82b2	fd 7e 02 	. ~ . 
	ld (ix+002h),a		;82b5	dd 77 02 	. w . 
	ret			;82b8	c9 	. 
	rst 38h			;82b9	ff 	. 
	rst 38h			;82ba	ff 	. 
	rst 38h			;82bb	ff 	. 
	rst 38h			;82bc	ff 	. 
	rst 38h			;82bd	ff 	. 
	rst 38h			;82be	ff 	. 
	rst 38h			;82bf	ff 	. 
sub_82c0h:
	ld ix,lb480h		;82c0	dd 21 80 b4 	. ! . . 
	ld iy,lb490h		;82c4	fd 21 90 b4 	. ! . . 
	call sub_8060h		;82c8	cd 60 80 	. ` . 
	call sub_89d0h		;82cb	cd d0 89 	. . . 
	call sub_8980h		;82ce	cd 80 89 	. . . 
	ret			;82d1	c9 	. 
	rst 38h			;82d2	ff 	. 
	rst 38h			;82d3	ff 	. 
	rst 38h			;82d4	ff 	. 
	rst 38h			;82d5	ff 	. 
	rst 38h			;82d6	ff 	. 
	rst 38h			;82d7	ff 	. 
	rst 38h			;82d8	ff 	. 
	rst 38h			;82d9	ff 	. 
	rst 38h			;82da	ff 	. 
	rst 38h			;82db	ff 	. 
	rst 38h			;82dc	ff 	. 
	rst 38h			;82dd	ff 	. 
	rst 38h			;82de	ff 	. 
	rst 38h			;82df	ff 	. 
sub_82e0h:
	ld a,(ix+009h)		;82e0	dd 7e 09 	. ~ . 
	and a			;82e3	a7 	. 
	ret z			;82e4	c8 	. 
	and 003h		;82e5	e6 03 	. . 
	add a,0f4h		;82e7	c6 f4 	. . 
	ld (ix+008h),a		;82e9	dd 77 08 	. w . 
	ret			;82ec	c9 	. 
	rst 38h			;82ed	ff 	. 
	rst 38h			;82ee	ff 	. 
	rst 38h			;82ef	ff 	. 
	rst 38h			;82f0	ff 	. 
	rst 38h			;82f1	ff 	. 
	rst 38h			;82f2	ff 	. 
	rst 38h			;82f3	ff 	. 
	rst 38h			;82f4	ff 	. 
	rst 38h			;82f5	ff 	. 
	rst 38h			;82f6	ff 	. 
	rst 38h			;82f7	ff 	. 
	rst 38h			;82f8	ff 	. 
	rst 38h			;82f9	ff 	. 
	rst 38h			;82fa	ff 	. 
	rst 38h			;82fb	ff 	. 
	rst 38h			;82fc	ff 	. 
	rst 38h			;82fd	ff 	. 
	rst 38h			;82fe	ff 	. 
	rst 38h			;82ff	ff 	. 
sub_8300h:
	ld de,00061h		;8300	11 61 00 	. a . 
	ld h,0a1h		;8303	26 a1 	& . 
	ld bc,01d00h		;8305	01 00 1d 	. . . 
	ld a,(lb44fh)		;8308	3a 4f b4 	: O . 
	add a,020h		;830b	c6 20 	.   
	and 060h		;830d	e6 60 	. ` 
	ld (lb44fh),a		;830f	32 4f b4 	2 O . 
	add a,080h		;8312	c6 80 	. . 
	ld l,a			;8314	6f 	o 
l8315h:
	ld (hl),c			;8315	71 	q 
	inc l			;8316	2c 	, 
	ld (hl),c			;8317	71 	q 
	inc l			;8318	2c 	, 
	ld (hl),c			;8319	71 	q 
	inc l			;831a	2c 	, 
	ld (hl),c			;831b	71 	q 
	inc l			;831c	2c 	, 
	ld (hl),c			;831d	71 	q 
	inc l			;831e	2c 	, 
	ld (hl),c			;831f	71 	q 
	inc l			;8320	2c 	, 
	ld (hl),c			;8321	71 	q 
	inc l			;8322	2c 	, 
	ld (hl),c			;8323	71 	q 
	inc l			;8324	2c 	, 
	ld (hl),c			;8325	71 	q 
	inc l			;8326	2c 	, 
	ld (hl),c			;8327	71 	q 
	inc l			;8328	2c 	, 
	ld (hl),c			;8329	71 	q 
	inc l			;832a	2c 	, 
	ld (hl),c			;832b	71 	q 
	inc l			;832c	2c 	, 
	ld (hl),c			;832d	71 	q 
	inc l			;832e	2c 	, 
	ld (hl),c			;832f	71 	q 
	inc l			;8330	2c 	, 
	ld (hl),c			;8331	71 	q 
	inc l			;8332	2c 	, 
	ld (hl),c			;8333	71 	q 
	inc l			;8334	2c 	, 
	ld (hl),c			;8335	71 	q 
	inc l			;8336	2c 	, 
	ld (hl),c			;8337	71 	q 
	inc l			;8338	2c 	, 
	ld (hl),c			;8339	71 	q 
	inc l			;833a	2c 	, 
	ld (hl),c			;833b	71 	q 
	inc l			;833c	2c 	, 
	ld (hl),c			;833d	71 	q 
	inc l			;833e	2c 	, 
	ld (hl),c			;833f	71 	q 
	inc l			;8340	2c 	, 
	ld (hl),c			;8341	71 	q 
	inc l			;8342	2c 	, 
	ld (hl),c			;8343	71 	q 
	inc l			;8344	2c 	, 
	ld (hl),c			;8345	71 	q 
	inc l			;8346	2c 	, 
	ld (hl),c			;8347	71 	q 
	inc l			;8348	2c 	, 
	ld (hl),c			;8349	71 	q 
	inc l			;834a	2c 	, 
	ld (hl),c			;834b	71 	q 
	inc l			;834c	2c 	, 
	ld (hl),c			;834d	71 	q 
	inc l			;834e	2c 	, 
	ld (hl),c			;834f	71 	q 
	inc l			;8350	2c 	, 
	ld (hl),c			;8351	71 	q 
	inc l			;8352	2c 	, 
	ld (hl),c			;8353	71 	q 
	add hl,de			;8354	19 	. 
	djnz l8315h		;8355	10 be 	. . 
	ret			;8357	c9 	. 
	rst 38h			;8358	ff 	. 
	rst 38h			;8359	ff 	. 
	rst 38h			;835a	ff 	. 
	rst 38h			;835b	ff 	. 
	rst 38h			;835c	ff 	. 
	rst 38h			;835d	ff 	. 
	rst 38h			;835e	ff 	. 
	rst 38h			;835f	ff 	. 
sub_8360h:
	ld hl,0b428h		;8360	21 28 b4 	! ( . 
	ld a,(hl)			;8363	7e 	~ 
	rla			;8364	17 	. 
	rla			;8365	17 	. 
	rla			;8366	17 	. 
	xor (hl)			;8367	ae 	. 
	rla			;8368	17 	. 
	rla			;8369	17 	. 
	ld hl,lb42bh		;836a	21 2b b4 	! + . 
	rl (hl)		;836d	cb 16 	. . 
	dec hl			;836f	2b 	+ 
	rl (hl)		;8370	cb 16 	. . 
	dec hl			;8372	2b 	+ 
	rl (hl)		;8373	cb 16 	. . 
	dec hl			;8375	2b 	+ 
	rl (hl)		;8376	cb 16 	. . 
	ret			;8378	c9 	. 
	rst 38h			;8379	ff 	. 
	rst 38h			;837a	ff 	. 
	rst 38h			;837b	ff 	. 
	rst 38h			;837c	ff 	. 
	rst 38h			;837d	ff 	. 
	rst 38h			;837e	ff 	. 
	rst 38h			;837f	ff 	. 
sub_8380h:
	ld h,d			;8380	62 	b 
	bit 7,h		;8381	cb 7c 	. | 
l8383h:
	jr z,l8394h		;8383	28 0f 	( . 
	ld a,e			;8385	7b 	{ 
	rla			;8386	17 	. 
	jr nc,l8394h		;8387	30 0b 	0 . 
	rr h		;8389	cb 1c 	. . 
	rra			;838b	1f 	. 
	ld l,a			;838c	6f 	o 
	ld a,(hl)			;838d	7e 	~ 
	ld (ix+000h),a		;838e	dd 77 00 	. w . 
	inc ix		;8391	dd 23 	. # 
	ret			;8393	c9 	. 
l8394h:
	xor a			;8394	af 	. 
	ld (ix+000h),a		;8395	dd 77 00 	. w . 
	inc ix		;8398	dd 23 	. # 
	ret			;839a	c9 	. 
	rst 38h			;839b	ff 	. 
	rst 38h			;839c	ff 	. 
	rst 38h			;839d	ff 	. 
	rst 38h			;839e	ff 	. 
	rst 38h			;839f	ff 	. 
	rst 38h			;83a0	ff 	. 
	rst 38h			;83a1	ff 	. 
	rst 38h			;83a2	ff 	. 
	rst 38h			;83a3	ff 	. 
	rst 38h			;83a4	ff 	. 
	rst 38h			;83a5	ff 	. 
	rst 38h			;83a6	ff 	. 
	rst 38h			;83a7	ff 	. 
	rst 38h			;83a8	ff 	. 
	rst 38h			;83a9	ff 	. 
	rst 38h			;83aa	ff 	. 
	rst 38h			;83ab	ff 	. 
	rst 38h			;83ac	ff 	. 
	rst 38h			;83ad	ff 	. 
	rst 38h			;83ae	ff 	. 
	rst 38h			;83af	ff 	. 
sub_83b0h:
	ld a,(lb422h)		;83b0	3a 22 b4 	: " . 
	and 003h		;83b3	e6 03 	. . 
	rrca			;83b5	0f 	. 
	rrca			;83b6	0f 	. 
	rrca			;83b7	0f 	. 
	or 081h		;83b8	f6 81 	. . 
	ld l,a			;83ba	6f 	o 
	ld h,086h		;83bb	26 86 	& . 
	ld de,(lb420h)		;83bd	ed 5b 20 b4 	. [   . 
	ld ix,0b180h		;83c1	dd 21 80 b1 	. ! . . 
	ld a,015h		;83c5	3e 15 	> . 
	jp (hl)			;83c7	e9 	. 
	rst 38h			;83c8	ff 	. 
	rst 38h			;83c9	ff 	. 
	rst 38h			;83ca	ff 	. 
	rst 38h			;83cb	ff 	. 
	rst 38h			;83cc	ff 	. 
	rst 38h			;83cd	ff 	. 
	rst 38h			;83ce	ff 	. 
	rst 38h			;83cf	ff 	. 
	rst 38h			;83d0	ff 	. 
	rst 38h			;83d1	ff 	. 
	rst 38h			;83d2	ff 	. 
	rst 38h			;83d3	ff 	. 
	rst 38h			;83d4	ff 	. 
	rst 38h			;83d5	ff 	. 
	rst 38h			;83d6	ff 	. 
	rst 38h			;83d7	ff 	. 
	rst 38h			;83d8	ff 	. 
	rst 38h			;83d9	ff 	. 
	rst 38h			;83da	ff 	. 
	rst 38h			;83db	ff 	. 
	rst 38h			;83dc	ff 	. 
	rst 38h			;83dd	ff 	. 
	rst 38h			;83de	ff 	. 
	rst 38h			;83df	ff 	. 
sub_83e0h:
	ld ix,lb4a0h		;83e0	dd 21 a0 b4 	. ! . . 
	ld iy,lb480h		;83e4	fd 21 80 b4 	. ! . . 
	call sub_8d00h		;83e8	cd 00 8d 	. . . 
	call sub_89d0h		;83eb	cd d0 89 	. . . 
	call sub_82e0h		;83ee	cd e0 82 	. . . 
	call sub_8d9ah		;83f1	cd 9a 8d 	. . . 
	ret			;83f4	c9 	. 
	rst 38h			;83f5	ff 	. 
	rst 38h			;83f6	ff 	. 
	rst 38h			;83f7	ff 	. 
	rst 38h			;83f8	ff 	. 
	rst 38h			;83f9	ff 	. 
	rst 38h			;83fa	ff 	. 
	rst 38h			;83fb	ff 	. 
	rst 38h			;83fc	ff 	. 
	rst 38h			;83fd	ff 	. 
	rst 38h			;83fe	ff 	. 
	rst 38h			;83ff	ff 	. 
sub_8400h:
	ld bc,leffeh		;8400	01 fe ef 	. . . 
	ld l,0ffh		;8403	2e ff 	. . 
	in a,(c)		;8405	ed 78 	. x 
	rra			;8407	1f 	. 
	jr c,l840fh		;8408	38 05 	8 . 
	ld l,003h		;840a	2e 03 	. . 
	ld de,00312h		;840c	11 12 03 	. . . 
l840fh:
	ld b,0dfh		;840f	06 df 	. . 
	in a,(c)		;8411	ed 78 	. x 
	rra			;8413	1f 	. 
	jr c,l841bh		;8414	38 05 	8 . 
	ld l,002h		;8416	2e 02 	. . 
	ld de,lee03h		;8418	11 03 ee 	. . . 
l841bh:
	ld b,0bfh		;841b	06 bf 	. . 
	in a,(c)		;841d	ed 78 	. x 
	rra			;841f	1f 	. 
	jr c,l8427h		;8420	38 05 	8 . 
	ld l,001h		;8422	2e 01 	. . 
	ld de,lfdeeh		;8424	11 ee fd 	. . . 
l8427h:
	ld b,07fh		;8427	06 7f 	.  
	in a,(c)		;8429	ed 78 	. x 
	rra			;842b	1f 	. 
	jr c,l8433h		;842c	38 05 	8 . 
	ld l,000h		;842e	2e 00 	. . 
	ld de,012fdh		;8430	11 fd 12 	. . . 
l8433h:
	ld a,l			;8433	7d 	} 
	cp 0ffh		;8434	fe ff 	. . 
	jr z,l8447h		;8436	28 0f 	( . 
	ld (lb422h),a		;8438	32 22 b4 	2 " . 
	ld hl,(lb480h)		;843b	2a 80 b4 	* . . 
	ld a,h			;843e	7c 	| 
	sub d			;843f	92 	. 
	ld h,a			;8440	67 	g 
	ld a,l			;8441	7d 	} 
	sub e			;8442	93 	. 
	ld l,a			;8443	6f 	o 
	ld (lb420h),hl		;8444	22 20 b4 	"   . 
l8447h:
	ret			;8447	c9 	. 
	rst 38h			;8448	ff 	. 
	rst 38h			;8449	ff 	. 
	rst 38h			;844a	ff 	. 
	rst 38h			;844b	ff 	. 
	rst 38h			;844c	ff 	. 
	rst 38h			;844d	ff 	. 
	rst 38h			;844e	ff 	. 
	rst 38h			;844f	ff 	. 
	ld a,a			;8450	7f 	 
	ld d,e			;8451	53 	S 
	ld h,c			;8452	61 	a 
	ld l,(hl)			;8453	6e 	n 
	ld h,h			;8454	64 	d 
	ld a,c			;8455	79 	y 
	ld d,a			;8456	57 	W 
	ld l,b			;8457	68 	h 
	ld l,c			;8458	69 	i 
	ld (hl),h			;8459	74 	t 
	ld h,l			;845a	65 	e 
	ld sp,03839h		;845b	31 39 38 	1 9 8 
	inc sp			;845e	33 	3 
	rst 38h			;845f	ff 	. 
sub_8460h:
	ld de,(lb465h)		;8460	ed 5b 65 b4 	. [ e . 
	ld a,d			;8464	7a 	z 
	inc a			;8465	3c 	< 
	ret z			;8466	c8 	. 
	dec de			;8467	1b 	. 
	ld a,e			;8468	7b 	{ 
	sub 004h		;8469	d6 04 	. . 
	and 00fh		;846b	e6 0f 	. . 
	cp 008h		;846d	fe 08 	. . 
	jr nc,l847fh		;846f	30 0e 	0 . 
	ld a,e			;8471	7b 	{ 
	rr d		;8472	cb 1a 	. . 
	rra			;8474	1f 	. 
	rra			;8475	1f 	. 
	rra			;8476	1f 	. 
	rra			;8477	1f 	. 
	sub 008h		;8478	d6 08 	. . 
	and 01fh		;847a	e6 1f 	. . 
	cp 010h		;847c	fe 10 	. . 
	ret c			;847e	d8 	. 
l847fh:
	ld hl,(lb420h)		;847f	2a 20 b4 	*   . 
	ld a,(lb487h)		;8482	3a 87 b4 	: . . 
l8485h:
	bit 1,a		;8485	cb 4f 	. O 
	ret nz			;8487	c0 	. 
	ld a,(lb485h)		;8488	3a 85 b4 	: . . 
	and a			;848b	a7 	. 
	ret nz			;848c	c0 	. 
	ld a,(lb484h)		;848d	3a 84 b4 	: . . 
	call sub_8900h		;8490	cd 00 89 	. . . 
	ld (lb420h),hl		;8493	22 20 b4 	"   . 
	ret			;8496	c9 	. 
	rst 38h			;8497	ff 	. 
	rst 38h			;8498	ff 	. 
	rst 38h			;8499	ff 	. 
	rst 38h			;849a	ff 	. 
	rst 38h			;849b	ff 	. 
	rst 38h			;849c	ff 	. 
	rst 38h			;849d	ff 	. 
	rst 38h			;849e	ff 	. 
	rst 38h			;849f	ff 	. 
sub_84a0h:
	call sub_83b0h		;84a0	cd b0 83 	. . . 
	call sub_81b0h		;84a3	cd b0 81 	. . . 
	call sub_8300h		;84a6	cd 00 83 	. . . 
	call sub_8300h		;84a9	cd 00 83 	. . . 
	call sub_8300h		;84ac	cd 00 83 	. . . 
	call sub_8300h		;84af	cd 00 83 	. . . 
	call sub_8600h		;84b2	cd 00 86 	. . . 
	call sub_8460h		;84b5	cd 60 84 	. ` . 
	call sub_8580h		;84b8	cd 80 85 	. . . 
	call sub_85d0h		;84bb	cd d0 85 	. . . 
	call sub_8570h		;84be	cd 70 85 	. p . 
	call sub_8500h		;84c1	cd 00 85 	. . . 
	call sub_8100h		;84c4	cd 00 81 	. . . 
	ret			;84c7	c9 	. 
	rst 38h			;84c8	ff 	. 
	rst 38h			;84c9	ff 	. 
	rst 38h			;84ca	ff 	. 
	rst 38h			;84cb	ff 	. 
	rst 38h			;84cc	ff 	. 
	rst 38h			;84cd	ff 	. 
	rst 38h			;84ce	ff 	. 
	rst 38h			;84cf	ff 	. 
sub_84d0h:
	ld a,(ix+002h)		;84d0	dd 7e 02 	. ~ . 
	sub (iy+002h)		;84d3	fd 96 02 	. . . 
	jp p,l84dbh		;84d6	f2 db 84 	. . . 
	cpl			;84d9	2f 	/ 
	inc a			;84da	3c 	< 
l84dbh:
	cp 002h		;84db	fe 02 	. . 
	ret nc			;84dd	d0 	. 
	ld a,(ix+000h)		;84de	dd 7e 00 	. ~ . 
	cp (iy+000h)		;84e1	fd be 00 	. . . 
	ret nz			;84e4	c0 	. 
	ld a,(ix+001h)		;84e5	dd 7e 01 	. ~ . 
	cp (iy+001h)		;84e8	fd be 01 	. . . 
	ret nz			;84eb	c0 	. 
	xor a			;84ec	af 	. 
	ld (ix+006h),a		;84ed	dd 77 06 	. w . 
	ld (iy+006h),a		;84f0	fd 77 06 	. w . 
	ld (iy+005h),a		;84f3	fd 77 05 	. w . 
	nop			;84f6	00 	. 
	nop			;84f7	00 	. 
	nop			;84f8	00 	. 
	ret			;84f9	c9 	. 
	rst 38h			;84fa	ff 	. 
	rst 38h			;84fb	ff 	. 
	rst 38h			;84fc	ff 	. 
	rst 38h			;84fd	ff 	. 
	rst 38h			;84fe	ff 	. 
	rst 38h			;84ff	ff 	. 
sub_8500h:
	ld ix,lb450h		;8500	dd 21 50 b4 	. ! P . 
	call sub_8550h		;8504	cd 50 85 	. P . 
	ld de,0001fh		;8507	11 1f 00 	. . . 
	ld a,001h		;850a	3e 01 	> . 
	ld hl,lb6ffh		;850c	21 ff b6 	! . . 
	jr l8517h		;850f	18 06 	. . 
l8511h:
	ex af,af'			;8511	08 	. 
	rlca			;8512	07 	. 
	cp 080h		;8513	fe 80 	. . 
	ret z			;8515	c8 	. 
	dec hl			;8516	2b 	+ 
l8517h:
	ld (hl),a			;8517	77 	w 
	ld hl,0b500h		;8518	21 00 b5 	! . . 
l851bh:
	cpir		;851b	ed b1 	. . 
	jp po,l852fh		;851d	e2 2f 85 	. / . 
l8520h:
	ex af,af'			;8520	08 	. 
	ld a,h			;8521	7c 	| 
	cp 0b7h		;8522	fe b7 	. . 
	jr z,l8511h		;8524	28 eb 	( . 
	push hl			;8526	e5 	. 
	dec hl			;8527	2b 	+ 
	jp (iy)		;8528	fd e9 	. . 
	nop			;852a	00 	. 
l852bh:
	pop hl			;852b	e1 	. 
	ex af,af'			;852c	08 	. 
	jr l851bh		;852d	18 ec 	. . 
l852fh:
	ex af,af'			;852f	08 	. 
	push hl			;8530	e5 	. 
	dec hl			;8531	2b 	+ 
	call sub_80a0h		;8532	cd a0 80 	. . . 
	pop hl			;8535	e1 	. 
	call sub_8550h		;8536	cd 50 85 	. P . 
	ld a,h			;8539	7c 	| 
	cp 0b7h		;853a	fe b7 	. . 
	jr z,l8511h		;853c	28 d3 	( . 
	ex af,af'			;853e	08 	. 
	jr l851bh		;853f	18 da 	. . 
	rst 38h			;8541	ff 	. 
	rst 38h			;8542	ff 	. 
	rst 38h			;8543	ff 	. 
	rst 38h			;8544	ff 	. 
	rst 38h			;8545	ff 	. 
	rst 38h			;8546	ff 	. 
	rst 38h			;8547	ff 	. 
	rst 38h			;8548	ff 	. 
	rst 38h			;8549	ff 	. 
	rst 38h			;854a	ff 	. 
	rst 38h			;854b	ff 	. 
	rst 38h			;854c	ff 	. 
	rst 38h			;854d	ff 	. 
	rst 38h			;854e	ff 	. 
	rst 38h			;854f	ff 	. 
sub_8550h:
	ld c,(ix+000h)		;8550	dd 4e 00 	. N . 
	inc ix		;8553	dd 23 	. # 
	ld b,(ix+000h)		;8555	dd 46 00 	. F . 
	inc ix		;8558	dd 23 	. # 
	ld a,c			;855a	79 	y 
	or b			;855b	b0 	. 
	ret nz			;855c	c0 	. 
	inc ix		;855d	dd 23 	. # 
	jr sub_8550h		;855f	18 ef 	. . 
	rst 38h			;8561	ff 	. 
	rst 38h			;8562	ff 	. 
	rst 38h			;8563	ff 	. 
	rst 38h			;8564	ff 	. 
	rst 38h			;8565	ff 	. 
	rst 38h			;8566	ff 	. 
	rst 38h			;8567	ff 	. 
	rst 38h			;8568	ff 	. 
	rst 38h			;8569	ff 	. 
	rst 38h			;856a	ff 	. 
	rst 38h			;856b	ff 	. 
	rst 38h			;856c	ff 	. 
	rst 38h			;856d	ff 	. 
	rst 38h			;856e	ff 	. 
	rst 38h			;856f	ff 	. 
sub_8570h:
	ld a,(lb422h)		;8570	3a 22 b4 	: " . 
	rra			;8573	1f 	. 
	jr c,l857bh		;8574	38 05 	8 . 
	ld iy,l8203h		;8576	fd 21 03 82 	. ! . . 
	ret			;857a	c9 	. 
l857bh:
	ld iy,l8703h		;857b	fd 21 03 87 	. ! . . 
	ret			;857f	c9 	. 
sub_8580h:
	ld c,000h		;8580	0e 00 	. . 
l8582h:
	ld b,007h		;8582	06 07 	. . 
	ld ix,lb450h		;8584	dd 21 50 b4 	. ! P . 
l8588h:
	ld l,(ix+000h)		;8588	dd 6e 00 	. n . 
	ld h,(ix+001h)		;858b	dd 66 01 	. f . 
	ld e,(ix+003h)		;858e	dd 5e 03 	. ^ . 
	ld d,(ix+004h)		;8591	dd 56 04 	. V . 
	ld a,d			;8594	7a 	z 
	cp h			;8595	bc 	. 
	jr nz,l859ah		;8596	20 02 	  . 
	ld a,e			;8598	7b 	{ 
	cp l			;8599	bd 	. 
l859ah:
	jr nc,l85b6h		;859a	30 1a 	0 . 
	ld (ix+000h),e		;859c	dd 73 00 	. s . 
	ld (ix+001h),d		;859f	dd 72 01 	. r . 
	ld (ix+003h),l		;85a2	dd 75 03 	. u . 
	ld (ix+004h),h		;85a5	dd 74 04 	. t . 
	ld c,(ix+002h)		;85a8	dd 4e 02 	. N . 
	ld a,(ix+005h)		;85ab	dd 7e 05 	. ~ . 
	ld (ix+002h),a		;85ae	dd 77 02 	. w . 
	ld (ix+005h),c		;85b1	dd 71 05 	. q . 
	ld c,001h		;85b4	0e 01 	. . 
l85b6h:
	inc ix		;85b6	dd 23 	. # 
	inc ix		;85b8	dd 23 	. # 
	inc ix		;85ba	dd 23 	. # 
	djnz l8588h		;85bc	10 ca 	. . 
	dec c			;85be	0d 	. 
	jr z,l8582h		;85bf	28 c1 	( . 
	ret			;85c1	c9 	. 
	rst 38h			;85c2	ff 	. 
	rst 38h			;85c3	ff 	. 
	rst 38h			;85c4	ff 	. 
	rst 38h			;85c5	ff 	. 
	rst 38h			;85c6	ff 	. 
	rst 38h			;85c7	ff 	. 
	rst 38h			;85c8	ff 	. 
	rst 38h			;85c9	ff 	. 
	rst 38h			;85ca	ff 	. 
	rst 38h			;85cb	ff 	. 
	rst 38h			;85cc	ff 	. 
sub_85cdh:
	rst 38h			;85cd	ff 	. 
	rst 38h			;85ce	ff 	. 
	rst 38h			;85cf	ff 	. 
sub_85d0h:
	ld b,007h		;85d0	06 07 	. . 
	ld ix,lb462h		;85d2	dd 21 62 b4 	. ! b . 
	ld l,(ix+003h)		;85d6	dd 6e 03 	. n . 
	ld h,(ix+004h)		;85d9	dd 66 04 	. f . 
	jr l85e5h		;85dc	18 07 	. . 
l85deh:
	dec ix		;85de	dd 2b 	. + 
	dec ix		;85e0	dd 2b 	. + 
	dec ix		;85e2	dd 2b 	. + 
	ex de,hl			;85e4	eb 	. 
l85e5h:
	ld e,(ix+000h)		;85e5	dd 5e 00 	. ^ . 
	ld d,(ix+001h)		;85e8	dd 56 01 	. V . 
	and a			;85eb	a7 	. 
	sbc hl,de		;85ec	ed 52 	. R 
	ld (ix+003h),l		;85ee	dd 75 03 	. u . 
	ld (ix+004h),h		;85f1	dd 74 04 	. t . 
	djnz l85deh		;85f4	10 e8 	. . 
	ret			;85f6	c9 	. 
	rst 38h			;85f7	ff 	. 
	rst 38h			;85f8	ff 	. 
	rst 38h			;85f9	ff 	. 
l85fah:
	ld b,0ffh		;85fa	06 ff 	. . 
	jr l865ah		;85fc	18 5c 	. \ 
	rst 38h			;85fe	ff 	. 
	rst 38h			;85ff	ff 	. 
sub_8600h:
	ld ix,0b4f0h		;8600	dd 21 f0 b4 	. ! . . 
	ld de,(lb420h)		;8604	ed 5b 20 b4 	. [   . 
	ld a,008h		;8608	3e 08 	> . 
	ld hl,lb450h		;860a	21 50 b4 	! P . 
l860dh:
	ex af,af'			;860d	08 	. 
	push hl			;860e	e5 	. 
	ld b,(ix+002h)		;860f	dd 46 02 	. F . 
	ld a,(ix+000h)		;8612	dd 7e 00 	. ~ . 
	sub e			;8615	93 	. 
	ld l,a			;8616	6f 	o 
	ld a,(ix+001h)		;8617	dd 7e 01 	. ~ . 
	sub d			;861a	92 	. 
	ld h,a			;861b	67 	g 
	ld a,(lb422h)		;861c	3a 22 b4 	: " . 
	rra			;861f	1f 	. 
	jr nc,l862dh		;8620	30 0b 	0 . 
	ld c,h			;8622	4c 	L 
	ld h,l			;8623	65 	e 
	ld l,c			;8624	69 	i 
	rra			;8625	1f 	. 
	jr nc,l8633h		;8626	30 0b 	0 . 
	xor a			;8628	af 	. 
	sub l			;8629	95 	. 
	ld l,a			;862a	6f 	o 
	jr l8637h		;862b	18 0a 	. . 
l862dh:
	rra			;862d	1f 	. 
	jr nc,l8636h		;862e	30 06 	0 . 
	xor a			;8630	af 	. 
	sub l			;8631	95 	. 
	ld l,a			;8632	6f 	o 
l8633h:
	xor a			;8633	af 	. 
	sub h			;8634	94 	. 
	ld h,a			;8635	67 	g 
l8636h:
	ld a,l			;8636	7d 	} 
l8637h:
	add a,b			;8637	80 	. 
	ld l,a			;8638	6f 	o 
	ld a,h			;8639	7c 	| 
	sub b			;863a	90 	. 
	ld h,a			;863b	67 	g 
	sub l			;863c	95 	. 
	jp pe,l85fah		;863d	ea fa 85 	. . . 
	cp 020h		;8640	fe 20 	.   
	jr nc,l85fah		;8642	30 b6 	0 . 
	rlca			;8644	07 	. 
	rlca			;8645	07 	. 
	rlca			;8646	07 	. 
	sla a		;8647	cb 27 	. ' 
	rl b		;8649	cb 10 	. . 
	ld c,a			;864b	4f 	O 
	ld a,l			;864c	7d 	} 
	add a,h			;864d	84 	. 
	jp pe,l85fah		;864e	ea fa 85 	. . . 
	cp 020h		;8651	fe 20 	.   
	jr nc,l85fah		;8653	30 a5 	0 . 
	and a			;8655	a7 	. 
	rra			;8656	1f 	. 
	or c			;8657	b1 	. 
	ld c,a			;8658	4f 	O 
	inc bc			;8659	03 	. 
l865ah:
	pop hl			;865a	e1 	. 
	ld (hl),c			;865b	71 	q 
	inc hl			;865c	23 	# 
	ld (hl),b			;865d	70 	p 
	inc hl			;865e	23 	# 
	ld a,(lb422h)		;865f	3a 22 b4 	: " . 
	add a,(ix+004h)		;8662	dd 86 04 	. . . 
	and 003h		;8665	e6 03 	. . 
	ld c,a			;8667	4f 	O 
	ld a,(ix+008h)		;8668	dd 7e 08 	. ~ . 
	and a			;866b	a7 	. 
	jp m,l8675h		;866c	fa 75 86 	. u . 
	rlca			;866f	07 	. 
	rlca			;8670	07 	. 
	add a,(ix+003h)		;8671	dd 86 03 	. . . 
	add a,c			;8674	81 	. 
l8675h:
	ld (hl),a			;8675	77 	w 
	inc hl			;8676	23 	# 
	ld bc,lfff0h		;8677	01 f0 ff 	. . . 
	add ix,bc		;867a	dd 09 	. . 
	ex af,af'			;867c	08 	. 
	dec a			;867d	3d 	= 
	jr nz,l860dh		;867e	20 8d 	  . 
	ret			;8680	c9 	. 
l8681h:
	ex af,af'			;8681	08 	. 
	push de			;8682	d5 	. 
	ld b,010h		;8683	06 10 	. . 
l8685h:
	call sub_8380h		;8685	cd 80 83 	. . . 
	inc e			;8688	1c 	. 
	inc d			;8689	14 	. 
	djnz l8685h		;868a	10 f9 	. . 
	pop de			;868c	d1 	. 
	inc d			;868d	14 	. 
	push de			;868e	d5 	. 
	ld b,010h		;868f	06 10 	. . 
l8691h:
	call sub_8380h		;8691	cd 80 83 	. . . 
	inc e			;8694	1c 	. 
	inc d			;8695	14 	. 
	djnz l8691h		;8696	10 f9 	. . 
	pop de			;8698	d1 	. 
	dec e			;8699	1d 	. 
	ex af,af'			;869a	08 	. 
	dec a			;869b	3d 	= 
	jr nz,l8681h		;869c	20 e3 	  . 
	ret			;869e	c9 	. 
	rst 38h			;869f	ff 	. 
	rst 38h			;86a0	ff 	. 
l86a1h:
	ex af,af'			;86a1	08 	. 
	push de			;86a2	d5 	. 
	ld b,010h		;86a3	06 10 	. . 
l86a5h:
	call sub_8380h		;86a5	cd 80 83 	. . . 
	dec e			;86a8	1d 	. 
	inc d			;86a9	14 	. 
	djnz l86a5h		;86aa	10 f9 	. . 
	pop de			;86ac	d1 	. 
	dec e			;86ad	1d 	. 
	push de			;86ae	d5 	. 
	ld b,010h		;86af	06 10 	. . 
l86b1h:
	call sub_8380h		;86b1	cd 80 83 	. . . 
	dec e			;86b4	1d 	. 
	inc d			;86b5	14 	. 
	djnz l86b1h		;86b6	10 f9 	. . 
	pop de			;86b8	d1 	. 
	dec d			;86b9	15 	. 
	ex af,af'			;86ba	08 	. 
	dec a			;86bb	3d 	= 
	jr nz,l86a1h		;86bc	20 e3 	  . 
	ret			;86be	c9 	. 
	rst 38h			;86bf	ff 	. 
	rst 38h			;86c0	ff 	. 
l86c1h:
	ex af,af'			;86c1	08 	. 
	push de			;86c2	d5 	. 
	ld b,010h		;86c3	06 10 	. . 
l86c5h:
	call sub_8380h		;86c5	cd 80 83 	. . . 
	dec e			;86c8	1d 	. 
	dec d			;86c9	15 	. 
	djnz l86c5h		;86ca	10 f9 	. . 
	pop de			;86cc	d1 	. 
	dec d			;86cd	15 	. 
	push de			;86ce	d5 	. 
	ld b,010h		;86cf	06 10 	. . 
l86d1h:
	call sub_8380h		;86d1	cd 80 83 	. . . 
	dec e			;86d4	1d 	. 
	dec d			;86d5	15 	. 
	djnz l86d1h		;86d6	10 f9 	. . 
	pop de			;86d8	d1 	. 
	inc e			;86d9	1c 	. 
	ex af,af'			;86da	08 	. 
	dec a			;86db	3d 	= 
	jr nz,l86c1h		;86dc	20 e3 	  . 
	ret			;86de	c9 	. 
	rst 38h			;86df	ff 	. 
	rst 38h			;86e0	ff 	. 
l86e1h:
	ex af,af'			;86e1	08 	. 
	push de			;86e2	d5 	. 
	ld b,010h		;86e3	06 10 	. . 
l86e5h:
	call sub_8380h		;86e5	cd 80 83 	. . . 
	inc e			;86e8	1c 	. 
	dec d			;86e9	15 	. 
	djnz l86e5h		;86ea	10 f9 	. . 
	pop de			;86ec	d1 	. 
	inc e			;86ed	1c 	. 
	push de			;86ee	d5 	. 
	ld b,010h		;86ef	06 10 	. . 
l86f1h:
	call sub_8380h		;86f1	cd 80 83 	. . . 
	inc e			;86f4	1c 	. 
	dec d			;86f5	15 	. 
	djnz l86f1h		;86f6	10 f9 	. . 
	pop de			;86f8	d1 	. 
	inc d			;86f9	14 	. 
	ex af,af'			;86fa	08 	. 
	dec a			;86fb	3d 	= 
	jr nz,l86e1h		;86fc	20 e3 	  . 
	ret			;86fe	c9 	. 
l86ffh:
	rst 38h			;86ff	ff 	. 
	ld de,0001fh		;8700	11 1f 00 	. . . 
l8703h:
	call sub_8130h		;8703	cd 30 81 	. 0 . 
	ld a,(hl)			;8706	7e 	~ 
	and 0feh		;8707	e6 fe 	. . 
	ld (hl),a			;8709	77 	w 
	inc h			;870a	24 	$ 
	ld (hl),0ddh		;870b	36 dd 	6 . 
	inc l			;870d	2c 	, 
	ld (hl),055h		;870e	36 55 	6 U 
	dec h			;8710	25 	% 
	ld a,(hl)			;8711	7e 	~ 
	or 080h		;8712	f6 80 	. . 
	ld (hl),a			;8714	77 	w 
	add hl,de			;8715	19 	. 
	ld a,(hl)			;8716	7e 	~ 
	and 0fah		;8717	e6 fa 	. . 
	or 002h		;8719	f6 02 	. . 
	ld (hl),a			;871b	77 	w 
	inc h			;871c	24 	$ 
	ld (hl),077h		;871d	36 77 	6 w 
	inc l			;871f	2c 	, 
	ld (hl),0aah		;8720	36 aa 	6 . 
	dec h			;8722	25 	% 
	ld a,(hl)			;8723	7e 	~ 
	and 03fh		;8724	e6 3f 	. ? 
	or 020h		;8726	f6 20 	.   
	ld (hl),a			;8728	77 	w 
	add hl,de			;8729	19 	. 
	ld a,(hl)			;872a	7e 	~ 
	and 0e8h		;872b	e6 e8 	. . 
	or 008h		;872d	f6 08 	. . 
	ld (hl),a			;872f	77 	w 
	inc h			;8730	24 	$ 
	ld (hl),0ddh		;8731	36 dd 	6 . 
	inc l			;8733	2c 	, 
	ld (hl),055h		;8734	36 55 	6 U 
	dec h			;8736	25 	% 
	ld a,(hl)			;8737	7e 	~ 
	and 08fh		;8738	e6 8f 	. . 
	or 088h		;873a	f6 88 	. . 
	ld (hl),a			;873c	77 	w 
	add hl,de			;873d	19 	. 
	ld a,(hl)			;873e	7e 	~ 
	and 0a2h		;873f	e6 a2 	. . 
	or 022h		;8741	f6 22 	. " 
	ld (hl),a			;8743	77 	w 
	inc h			;8744	24 	$ 
	ld (hl),077h		;8745	36 77 	6 w 
	inc l			;8747	2c 	, 
	ld (hl),0aah		;8748	36 aa 	6 . 
	dec h			;874a	25 	% 
	ld a,(hl)			;874b	7e 	~ 
	and 023h		;874c	e6 23 	. # 
	or 022h		;874e	f6 22 	. " 
	ld (hl),a			;8750	77 	w 
	add hl,de			;8751	19 	. 
	ld (hl),088h		;8752	36 88 	6 . 
	inc h			;8754	24 	$ 
	ld a,(hl)			;8755	7e 	~ 
	and 0ddh		;8756	e6 dd 	. . 
	or 05dh		;8758	f6 5d 	. ] 
	ld (hl),a			;875a	77 	w 
	inc l			;875b	2c 	, 
	ld a,(hl)			;875c	7e 	~ 
	and 055h		;875d	e6 55 	. U 
	or 054h		;875f	f6 54 	. T 
	ld (hl),a			;8761	77 	w 
	dec h			;8762	25 	% 
	ld (hl),089h		;8763	36 89 	6 . 
	add hl,de			;8765	19 	. 
	ld (hl),062h		;8766	36 62 	6 b 
	inc h			;8768	24 	$ 
	ld a,(hl)			;8769	7e 	~ 
	and 0f7h		;876a	e6 f7 	. . 
	or 017h		;876c	f6 17 	. . 
	ld (hl),a			;876e	77 	w 
	inc l			;876f	2c 	, 
	ld a,(hl)			;8770	7e 	~ 
	and 0afh		;8771	e6 af 	. . 
	or 0a8h		;8773	f6 a8 	. . 
	ld (hl),a			;8775	77 	w 
	dec h			;8776	25 	% 
	ld (hl),022h		;8777	36 22 	6 " 
	add hl,de			;8779	19 	. 
	ld (hl),0d8h		;877a	36 d8 	6 . 
	inc h			;877c	24 	$ 
	ld a,(hl)			;877d	7e 	~ 
	and 0fdh		;877e	e6 fd 	. . 
	or 005h		;8780	f6 05 	. . 
	ld (hl),a			;8782	77 	w 
	inc l			;8783	2c 	, 
	ld a,(hl)			;8784	7e 	~ 
	and 05fh		;8785	e6 5f 	. _ 
	or 040h		;8787	f6 40 	. @ 
	ld (hl),a			;8789	77 	w 
	dec h			;878a	25 	% 
	ld (hl),095h		;878b	36 95 	6 . 
	add hl,de			;878d	19 	. 
	ld (hl),076h		;878e	36 76 	6 v 
l8790h:
	inc h			;8790	24 	$ 
	ld a,(hl)			;8791	7e 	~ 
	or 001h		;8792	f6 01 	. . 
	ld (hl),a			;8794	77 	w 
	inc l			;8795	2c 	, 
	ld a,(hl)			;8796	7e 	~ 
	or 080h		;8797	f6 80 	. . 
	ld (hl),a			;8799	77 	w 
	dec h			;879a	25 	% 
	ld (hl),02ah		;879b	36 2a 	6 * 
	jp l852bh		;879d	c3 2b 85 	. + . 
sub_87a0h:
	ld a,(iy+002h)		;87a0	fd 7e 02 	. ~ . 
	cp c			;87a3	b9 	. 
	ret nz			;87a4	c0 	. 
	ld a,(iy+009h)		;87a5	fd 7e 09 	. ~ . 
	and a			;87a8	a7 	. 
	ret nz			;87a9	c0 	. 
	ld e,(iy+000h)		;87aa	fd 5e 00 	. ^ . 
	ld d,(iy+001h)		;87ad	fd 56 01 	. V . 
	call sub_8a80h		;87b0	cd 80 8a 	. . . 
	cp 008h		;87b3	fe 08 	. . 
	ret nc			;87b5	d0 	. 
	cp 005h		;87b6	fe 05 	. . 
	jr c,l87bfh		;87b8	38 05 	8 . 
	ld (iy+006h),018h		;87ba	fd 36 06 18 	. 6 . . 
	ret			;87be	c9 	. 
l87bfh:
	ld (iy+009h),005h		;87bf	fd 36 09 05 	. 6 . . 
l87c3h:
	ld (iy+006h),000h		;87c3	fd 36 06 00 	. 6 . . 
	ld a,(lb42dh)		;87c7	3a 2d b4 	: - . 
	or 004h		;87ca	f6 04 	. . 
	ld (lb42dh),a		;87cc	32 2d b4 	2 - . 
	ret			;87cf	c9 	. 
sub_87d0h:
	jr c,l87d6h		;87d0	38 04 	8 . 
	ld a,002h		;87d2	3e 02 	> . 
	jr l87d8h		;87d4	18 02 	. . 
l87d6h:
	ld a,004h		;87d6	3e 04 	> . 
l87d8h:
	ld hl,05a5ah		;87d8	21 5a 5a 	! Z Z 
	ld (hl),a			;87db	77 	w 
	inc hl			;87dc	23 	# 
	ld (hl),a			;87dd	77 	w 
	inc hl			;87de	23 	# 
	ld (hl),a			;87df	77 	w 
	inc hl			;87e0	23 	# 
	ld (hl),a			;87e1	77 	w 
	ld l,07ah		;87e2	2e 7a 	. z 
	ld (hl),a			;87e4	77 	w 
	inc hl			;87e5	23 	# 
	ld (hl),a			;87e6	77 	w 
	inc hl			;87e7	23 	# 
	ld (hl),a			;87e8	77 	w 
	inc hl			;87e9	23 	# 
	ld (hl),a			;87ea	77 	w 
	ld l,09ah		;87eb	2e 9a 	. . 
	ld (hl),a			;87ed	77 	w 
	inc hl			;87ee	23 	# 
	ld (hl),a			;87ef	77 	w 
	inc hl			;87f0	23 	# 
	ld (hl),a			;87f1	77 	w 
	inc hl			;87f2	23 	# 
	ld (hl),a			;87f3	77 	w 
	ret			;87f4	c9 	. 
	rst 38h			;87f5	ff 	. 
	rst 38h			;87f6	ff 	. 
	rst 38h			;87f7	ff 	. 
	rst 38h			;87f8	ff 	. 
	rst 38h			;87f9	ff 	. 
	rst 38h			;87fa	ff 	. 
	rst 38h			;87fb	ff 	. 
	rst 38h			;87fc	ff 	. 
	rst 38h			;87fd	ff 	. 
	rst 38h			;87fe	ff 	. 
	rst 38h			;87ff	ff 	. 
sub_8800h:
	ld l,(ix+000h)		;8800	dd 6e 00 	. n . 
	ld h,(ix+001h)		;8803	dd 66 01 	. f . 
	ld c,(ix+002h)		;8806	dd 4e 02 	. N . 
	ld d,h			;8809	54 	T 
	ld e,l			;880a	5d 	] 
	ld a,c			;880b	79 	y 
	dec a			;880c	3d 	= 
	call sub_895dh		;880d	cd 5d 89 	. ] . 
	jp nc,l8880h		;8810	d2 80 88 	. . . 
l8813h:
	ld d,h			;8813	54 	T 
	ld e,l			;8814	5d 	] 
	ld a,c			;8815	79 	y 
	call sub_8920h		;8816	cd 20 89 	.   . 
	jp c,l88a0h		;8819	da a0 88 	. . . 
	ld a,(ix+006h)		;881c	dd 7e 06 	. ~ . 
	and a			;881f	a7 	. 
	jp nz,l88b0h		;8820	c2 b0 88 	. . . 
	ld a,(ix+005h)		;8823	dd 7e 05 	. ~ . 
	cp 002h		;8826	fe 02 	. . 
	jp nc,l8860h		;8828	d2 60 88 	. ` . 
	xor a			;882b	af 	. 
	ld (ix+005h),a		;882c	dd 77 05 	. w . 
	bit 1,(ix+007h)		;882f	dd cb 07 4e 	. . . N 
	jp nz,l88d0h		;8833	c2 d0 88 	. . . 
l8836h:
	bit 2,(ix+007h)		;8836	dd cb 07 56 	. . . V 
	jp z,l8856h		;883a	ca 56 88 	. V . 
	ld a,(ix+004h)		;883d	dd 7e 04 	. ~ . 
	call sub_8900h		;8840	cd 00 89 	. . . 
	ld d,h			;8843	54 	T 
	ld e,l			;8844	5d 	] 
	ld a,c			;8845	79 	y 
	call sub_8920h		;8846	cd 20 89 	.   . 
	jp c,l88e0h		;8849	da e0 88 	. . . 
	ld (ix+000h),l		;884c	dd 75 00 	. u . 
	ld (ix+001h),h		;884f	dd 74 01 	. t . 
	ld (ix+00fh),001h		;8852	dd 36 0f 01 	. 6 . . 
l8856h:
	ret			;8856	c9 	. 
	rst 38h			;8857	ff 	. 
	rst 38h			;8858	ff 	. 
	rst 38h			;8859	ff 	. 
	rst 38h			;885a	ff 	. 
	rst 38h			;885b	ff 	. 
	rst 38h			;885c	ff 	. 
	rst 38h			;885d	ff 	. 
	rst 38h			;885e	ff 	. 
	rst 38h			;885f	ff 	. 
l8860h:
	ld c,001h		;8860	0e 01 	. . 
	cp 005h		;8862	fe 05 	. . 
	jr c,l886fh		;8864	38 09 	8 . 
	rlca			;8866	07 	. 
	rlca			;8867	07 	. 
	rlca			;8868	07 	. 
	ld c,002h		;8869	0e 02 	. . 
	ld (ix+005h),000h		;886b	dd 36 05 00 	. 6 . . 
l886fh:
	ld (ix+006h),a		;886f	dd 77 06 	. w . 
	ld (ix+00fh),c		;8872	dd 71 0f 	. q . 
	ld a,(ix+002h)		;8875	dd 7e 02 	. ~ . 
	cp 001h		;8878	fe 01 	. . 
	ret nz			;887a	c0 	. 
	call sub_8bd1h		;887b	cd d1 8b 	. . . 
	ret			;887e	c9 	. 
	rst 38h			;887f	ff 	. 
l8880h:
	bit 3,(ix+007h)		;8880	dd cb 07 5e 	. . . ^ 
	jr z,l888dh		;8884	28 07 	( . 
	xor a			;8886	af 	. 
	ld (ix+005h),a		;8887	dd 77 05 	. w . 
	jp l8813h		;888a	c3 13 88 	. . . 
l888dh:
	ld a,(ix+005h)		;888d	dd 7e 05 	. ~ . 
	inc a			;8890	3c 	< 
	ld (ix+005h),a		;8891	dd 77 05 	. w . 
	dec a			;8894	3d 	= 
	jp z,l8836h		;8895	ca 36 88 	. 6 . 
	dec c			;8898	0d 	. 
	ld (ix+002h),c		;8899	dd 71 02 	. q . 
	ret			;889c	c9 	. 
	rst 38h			;889d	ff 	. 
	rst 38h			;889e	ff 	. 
	rst 38h			;889f	ff 	. 
l88a0h:
	ld (ix+00fh),004h		;88a0	dd 36 0f 04 	. 6 . . 
	jp l88d0h		;88a4	c3 d0 88 	. . . 
	rst 38h			;88a7	ff 	. 
	rst 38h			;88a8	ff 	. 
	rst 38h			;88a9	ff 	. 
	rst 38h			;88aa	ff 	. 
	rst 38h			;88ab	ff 	. 
	rst 38h			;88ac	ff 	. 
	rst 38h			;88ad	ff 	. 
	rst 38h			;88ae	ff 	. 
	rst 38h			;88af	ff 	. 
l88b0h:
	dec a			;88b0	3d 	= 
	ld (ix+006h),a		;88b1	dd 77 06 	. w . 
	xor a			;88b4	af 	. 
	ld (ix+005h),a		;88b5	dd 77 05 	. w . 
	ret			;88b8	c9 	. 
	rst 38h			;88b9	ff 	. 
	rst 38h			;88ba	ff 	. 
	rst 38h			;88bb	ff 	. 
	rst 38h			;88bc	ff 	. 
	rst 38h			;88bd	ff 	. 
	rst 38h			;88be	ff 	. 
	rst 38h			;88bf	ff 	. 
sub_88c0h:
	ld c,(iy+004h)		;88c0	fd 4e 04 	. N . 
	ld a,(ix+002h)		;88c3	dd 7e 02 	. ~ . 
	nop			;88c6	00 	. 
	cp (iy+002h)		;88c7	fd be 02 	. . . 
	ret nc			;88ca	d0 	. 
	res 2,(ix+007h)		;88cb	dd cb 07 96 	. . . . 
	ret			;88cf	c9 	. 
l88d0h:
	ld d,h			;88d0	54 	T 
	ld e,l			;88d1	5d 	] 
	ld a,c			;88d2	79 	y 
	inc a			;88d3	3c 	< 
	call sub_8920h		;88d4	cd 20 89 	.   . 
	jp c,l8836h		;88d7	da 36 88 	. 6 . 
	inc c			;88da	0c 	. 
	ld (ix+002h),c		;88db	dd 71 02 	. q . 
	ret			;88de	c9 	. 
	rst 38h			;88df	ff 	. 
l88e0h:
	bit 4,(ix+007h)		;88e0	dd cb 07 66 	. . . f 
	ret z			;88e4	c8 	. 
	ld e,(ix+000h)		;88e5	dd 5e 00 	. ^ . 
	ld d,(ix+001h)		;88e8	dd 56 01 	. V . 
	inc c			;88eb	0c 	. 
	ld a,c			;88ec	79 	y 
	call sub_8920h		;88ed	cd 20 89 	.   . 
	ret c			;88f0	d8 	. 
	ld (ix+002h),c		;88f1	dd 71 02 	. q . 
	ret			;88f4	c9 	. 
	rst 38h			;88f5	ff 	. 
	rst 38h			;88f6	ff 	. 
	rst 38h			;88f7	ff 	. 
	rst 38h			;88f8	ff 	. 
	rst 38h			;88f9	ff 	. 
	rst 38h			;88fa	ff 	. 
	rst 38h			;88fb	ff 	. 
	rst 38h			;88fc	ff 	. 
	rst 38h			;88fd	ff 	. 
	rst 38h			;88fe	ff 	. 
l88ffh:
	rst 38h			;88ff	ff 	. 
sub_8900h:
	and 003h		;8900	e6 03 	. . 
	jr z,l8912h		;8902	28 0e 	( . 
	cp 001h		;8904	fe 01 	. . 
	jr z,l8910h		;8906	28 08 	( . 
	cp 002h		;8908	fe 02 	. . 
	jr z,l890eh		;890a	28 02 	( . 
	dec l			;890c	2d 	- 
	ret			;890d	c9 	. 
l890eh:
	dec h			;890e	25 	% 
	ret			;890f	c9 	. 
l8910h:
	inc l			;8910	2c 	, 
	ret			;8911	c9 	. 
l8912h:
	inc h			;8912	24 	$ 
	ret			;8913	c9 	. 
	rst 38h			;8914	ff 	. 
	rst 38h			;8915	ff 	. 
	rst 38h			;8916	ff 	. 
	rst 38h			;8917	ff 	. 
	rst 38h			;8918	ff 	. 
	rst 38h			;8919	ff 	. 
	rst 38h			;891a	ff 	. 
	rst 38h			;891b	ff 	. 
	rst 38h			;891c	ff 	. 
	rst 38h			;891d	ff 	. 
	rst 38h			;891e	ff 	. 
	rst 38h			;891f	ff 	. 
sub_8920h:
	cp 006h		;8920	fe 06 	. . 
	jr nc,l8938h		;8922	30 14 	0 . 
	inc a			;8924	3c 	< 
	ld b,a			;8925	47 	G 
	bit 7,d		;8926	cb 7a 	. z 
	jr z,l8936h		;8928	28 0c 	( . 
	ld a,e			;892a	7b 	{ 
	rla			;892b	17 	. 
	ret nc			;892c	d0 	. 
	rr d		;892d	cb 1a 	. . 
	rra			;892f	1f 	. 
	ld e,a			;8930	5f 	_ 
	ld a,(de)			;8931	1a 	. 
l8932h:
	rrca			;8932	0f 	. 
	djnz l8932h		;8933	10 fd 	. . 
	ret			;8935	c9 	. 
l8936h:
	and a			;8936	a7 	. 
	ret			;8937	c9 	. 
l8938h:
	ret z			;8938	c8 	. 
	ccf			;8939	3f 	? 
	ret			;893a	c9 	. 
	rst 38h			;893b	ff 	. 
	rst 38h			;893c	ff 	. 
	rst 38h			;893d	ff 	. 
	rst 38h			;893e	ff 	. 
	rst 38h			;893f	ff 	. 
sub_8940h:
	cp 006h		;8940	fe 06 	. . 
	ret nc			;8942	d0 	. 
	inc a			;8943	3c 	< 
	ld b,a			;8944	47 	G 
	bit 7,d		;8945	cb 7a 	. z 
	ret z			;8947	c8 	. 
	ld a,e			;8948	7b 	{ 
	rla			;8949	17 	. 
	ret nc			;894a	d0 	. 
	rr d		;894b	cb 1a 	. . 
	rra			;894d	1f 	. 
	ld e,a			;894e	5f 	_ 
	ld a,080h		;894f	3e 80 	> . 
l8951h:
	rlca			;8951	07 	. 
	djnz l8951h		;8952	10 fd 	. . 
	ld b,a			;8954	47 	G 
	ld a,(de)			;8955	1a 	. 
	xor b			;8956	a8 	. 
	ld (de),a			;8957	12 	. 
	ret			;8958	c9 	. 
	rst 38h			;8959	ff 	. 
	rst 38h			;895a	ff 	. 
	rst 38h			;895b	ff 	. 
	rst 38h			;895c	ff 	. 
sub_895dh:
	bit 0,(ix+007h)		;895d	dd cb 07 46 	. . . F 
	jr z,l8976h		;8961	28 13 	( . 
	ld b,a			;8963	47 	G 
	cp (iy+002h)		;8964	fd be 02 	. . . 
	jr nz,l8976h		;8967	20 0d 	  . 
	ld a,d			;8969	7a 	z 
	cp (iy+001h)		;896a	fd be 01 	. . . 
	jr nz,l8975h		;896d	20 06 	  . 
	ld a,e			;896f	7b 	{ 
	cp (iy+000h)		;8970	fd be 00 	. . . 
	jr z,l897ah		;8973	28 05 	( . 
l8975h:
	ld a,b			;8975	78 	x 
l8976h:
	call sub_8920h		;8976	cd 20 89 	.   . 
	ret			;8979	c9 	. 
l897ah:
	ccf			;897a	3f 	? 
	ret			;897b	c9 	. 
	rst 38h			;897c	ff 	. 
	rst 38h			;897d	ff 	. 
	rst 38h			;897e	ff 	. 
	rst 38h			;897f	ff 	. 
sub_8980h:
	ld a,(ix+009h)		;8980	dd 7e 09 	. ~ . 
	and a			;8983	a7 	. 
	jr z,l898eh		;8984	28 08 	( . 
	and 003h		;8986	e6 03 	. . 
	add a,0f4h		;8988	c6 f4 	. . 
	ld (ix+008h),a		;898a	dd 77 08 	. w . 
	ret			;898d	c9 	. 
l898eh:
	ld a,(ix+006h)		;898e	dd 7e 06 	. ~ . 
	cp 005h		;8991	fe 05 	. . 
	jr c,l89a0h		;8993	38 0b 	8 . 
	ld a,(ix+005h)		;8995	dd 7e 05 	. ~ . 
	and a			;8998	a7 	. 
	jr nz,l89a3h		;8999	20 08 	  . 
	ld (ix+008h),003h		;899b	dd 36 08 03 	. 6 . . 
	ret			;899f	c9 	. 
l89a0h:
	and a			;89a0	a7 	. 
	jr z,l89a8h		;89a1	28 05 	( . 
l89a3h:
	ld (ix+008h),002h		;89a3	dd 36 08 02 	. 6 . . 
	ret			;89a7	c9 	. 
l89a8h:
	ld a,(ix+005h)		;89a8	dd 7e 05 	. ~ . 
	cp 002h		;89ab	fe 02 	. . 
	jr c,l89b4h		;89ad	38 05 	8 . 
	ld (ix+008h),004h		;89af	dd 36 08 04 	. 6 . . 
	ret			;89b3	c9 	. 
l89b4h:
	bit 2,(ix+007h)		;89b4	dd cb 07 56 	. . . V 
	jr nz,l89bfh		;89b8	20 05 	  . 
	ld (ix+008h),000h		;89ba	dd 36 08 00 	. 6 . . 
	ret			;89be	c9 	. 
l89bfh:
	ld a,(ix+008h)		;89bf	dd 7e 08 	. ~ . 
	inc a			;89c2	3c 	< 
	and 001h		;89c3	e6 01 	. . 
	ld (ix+008h),a		;89c5	dd 77 08 	. w . 
	ret			;89c8	c9 	. 
	rst 38h			;89c9	ff 	. 
	rst 38h			;89ca	ff 	. 
	rst 38h			;89cb	ff 	. 
	rst 38h			;89cc	ff 	. 
	rst 38h			;89cd	ff 	. 
	rst 38h			;89ce	ff 	. 
	rst 38h			;89cf	ff 	. 
sub_89d0h:
	ld a,(ix+009h)		;89d0	dd 7e 09 	. ~ . 
	and a			;89d3	a7 	. 
	jr nz,l89dah		;89d4	20 04 	  . 
	call sub_8800h		;89d6	cd 00 88 	. . . 
	ret			;89d9	c9 	. 
l89dah:
	dec a			;89da	3d 	= 
	ld (ix+009h),a		;89db	dd 77 09 	. w . 
	ret nz			;89de	c0 	. 
	ld a,(ix+00ah)		;89df	dd 7e 0a 	. ~ . 
	ld (ix+000h),a		;89e2	dd 77 00 	. w . 
	ld a,(ix+00bh)		;89e5	dd 7e 0b 	. ~ . 
	ld (ix+001h),a		;89e8	dd 77 01 	. w . 
	ld a,(ix+00ch)		;89eb	dd 7e 0c 	. ~ . 
	ld (ix+002h),a		;89ee	dd 77 02 	. w . 
	xor a			;89f1	af 	. 
	ld (ix+005h),a		;89f2	dd 77 05 	. w . 
	ld (ix+006h),a		;89f5	dd 77 06 	. w . 
	ld (ix+008h),a		;89f8	dd 77 08 	. w . 
	ret			;89fb	c9 	. 
	rst 38h			;89fc	ff 	. 
	rst 38h			;89fd	ff 	. 
	rst 38h			;89fe	ff 	. 
	rst 38h			;89ff	ff 	. 
sub_8a00h:
	ld d,(ix+001h)		;8a00	dd 56 01 	. V . 
	ld e,(ix+000h)		;8a03	dd 5e 00 	. ^ . 
	push de			;8a06	d5 	. 
	ld a,(ix+002h)		;8a07	dd 7e 02 	. ~ . 
	call sub_8940h		;8a0a	cd 40 89 	. @ . 
	call sub_89d0h		;8a0d	cd d0 89 	. . . 
	ld h,(ix+001h)		;8a10	dd 66 01 	. f . 
	ld l,(ix+000h)		;8a13	dd 6e 00 	. n . 
	ld d,h			;8a16	54 	T 
	ld e,l			;8a17	5d 	] 
	ld a,(ix+002h)		;8a18	dd 7e 02 	. ~ . 
	call sub_8940h		;8a1b	cd 40 89 	. @ . 
	ld d,(iy+001h)		;8a1e	fd 56 01 	. V . 
	ld e,(iy+000h)		;8a21	fd 5e 00 	. ^ . 
	call sub_8a80h		;8a24	cd 80 8a 	. . . 
	ld c,a			;8a27	4f 	O 
	pop hl			;8a28	e1 	. 
	call sub_8a80h		;8a29	cd 80 8a 	. . . 
	ld b,a			;8a2c	47 	G 
	ld a,c			;8a2d	79 	y 
	cp b			;8a2e	b8 	. 
	jr nc,l8a4bh		;8a2f	30 1a 	0 . 
	ld a,(ix+008h)		;8a31	dd 7e 08 	. ~ . 
	inc a			;8a34	3c 	< 
	and 001h		;8a35	e6 01 	. . 
	ld (ix+008h),a		;8a37	dd 77 08 	. w . 
	ld a,c			;8a3a	79 	y 
	cp 004h		;8a3b	fe 04 	. . 
	ret nc			;8a3d	d0 	. 
	ld h,(ix+001h)		;8a3e	dd 66 01 	. f . 
	ld l,(ix+000h)		;8a41	dd 6e 00 	. n . 
	call sub_8a91h		;8a44	cd 91 8a 	. . . 
	ld (ix+004h),a		;8a47	dd 77 04 	. w . 
	ret			;8a4a	c9 	. 
l8a4bh:
	ld (ix+008h),000h		;8a4b	dd 36 08 00 	. 6 . . 
	call sub_8360h		;8a4f	cd 60 83 	. ` . 
	jr c,l8a58h		;8a52	38 04 	8 . 
	inc (ix+004h)		;8a54	dd 34 04 	. 4 . 
	ret			;8a57	c9 	. 
l8a58h:
	dec (ix+004h)		;8a58	dd 35 04 	. 5 . 
	ret			;8a5b	c9 	. 
	rst 38h			;8a5c	ff 	. 
sub_8a5dh:
	ld a,(ix+006h)		;8a5d	dd 7e 06 	. ~ . 
	cp 0ffh		;8a60	fe ff 	. . 
	ret z			;8a62	c8 	. 
	call sub_82e0h		;8a63	cd e0 82 	. . . 
	dec (ix+00eh)		;8a66	dd 35 0e 	. 5 . 
	jr z,l8a6fh		;8a69	28 04 	( . 
	call sub_8a00h		;8a6b	cd 00 8a 	. . . 
	ret			;8a6e	c9 	. 
l8a6fh:
	ld a,(ix+00dh)		;8a6f	dd 7e 0d 	. ~ . 
	ld (ix+00eh),a		;8a72	dd 77 0e 	. w . 
	ret			;8a75	c9 	. 
	rst 38h			;8a76	ff 	. 
	rst 38h			;8a77	ff 	. 
	rst 38h			;8a78	ff 	. 
	rst 38h			;8a79	ff 	. 
	rst 38h			;8a7a	ff 	. 
	rst 38h			;8a7b	ff 	. 
	rst 38h			;8a7c	ff 	. 
	rst 38h			;8a7d	ff 	. 
	rst 38h			;8a7e	ff 	. 
	rst 38h			;8a7f	ff 	. 
sub_8a80h:
	ld a,e			;8a80	7b 	{ 
	sub l			;8a81	95 	. 
	jp p,l8a87h		;8a82	f2 87 8a 	. . . 
	cpl			;8a85	2f 	/ 
	inc a			;8a86	3c 	< 
l8a87h:
	ld b,a			;8a87	47 	G 
	ld a,d			;8a88	7a 	z 
	sub h			;8a89	94 	. 
	jp p,l8a8fh		;8a8a	f2 8f 8a 	. . . 
	cpl			;8a8d	2f 	/ 
	inc a			;8a8e	3c 	< 
l8a8fh:
	add a,b			;8a8f	80 	. 
	ret			;8a90	c9 	. 
sub_8a91h:
	ld a,h			;8a91	7c 	| 
	sub d			;8a92	92 	. 
	jr z,l8aabh		;8a93	28 16 	( . 
	rlca			;8a95	07 	. 
	and 001h		;8a96	e6 01 	. . 
	ld b,a			;8a98	47 	G 
	ld a,l			;8a99	7d 	} 
	sub e			;8a9a	93 	. 
	jr z,l8aa6h		;8a9b	28 09 	( . 
	rlca			;8a9d	07 	. 
	and 001h		;8a9e	e6 01 	. . 
	xor b			;8aa0	a8 	. 
	rlc b		;8aa1	cb 00 	. . 
	or b			;8aa3	b0 	. 
	cpl			;8aa4	2f 	/ 
	ret			;8aa5	c9 	. 
l8aa6h:
	ld a,b			;8aa6	78 	x 
	rlca			;8aa7	07 	. 
	xor 002h		;8aa8	ee 02 	. . 
	ret			;8aaa	c9 	. 
l8aabh:
	ld a,l			;8aab	7d 	} 
	sub e			;8aac	93 	. 
	jp p,l8ab3h		;8aad	f2 b3 8a 	. . . 
	ld a,001h		;8ab0	3e 01 	> . 
	ret			;8ab2	c9 	. 
l8ab3h:
	ld a,003h		;8ab3	3e 03 	> . 
	ret			;8ab5	c9 	. 
sub_8ab6h:
	ld a,(ix+006h)		;8ab6	dd 7e 06 	. ~ . 
	and a			;8ab9	a7 	. 
	ret nz			;8aba	c0 	. 
	ld e,(iy+000h)		;8abb	fd 5e 00 	. ^ . 
	ld d,(iy+001h)		;8abe	fd 56 01 	. V . 
	ld l,(ix+000h)		;8ac1	dd 6e 00 	. n . 
	ld h,(ix+001h)		;8ac4	dd 66 01 	. f . 
	ld c,(ix+004h)		;8ac7	dd 4e 04 	. N . 
	call sub_8a80h		;8aca	cd 80 8a 	. . . 
	set 2,(ix+007h)		;8acd	dd cb 07 d6 	. . . . 
	cp 006h		;8ad1	fe 06 	. . 
	jr nc,l8af7h		;8ad3	30 22 	0 " 
	cp 001h		;8ad5	fe 01 	. . 
	jr z,l8af7h		;8ad7	28 1e 	( . 
	and a			;8ad9	a7 	. 
	jr nz,l8adfh		;8ada	20 03 	  . 
	call sub_88c0h		;8adc	cd c0 88 	. . . 
l8adfh:
	ld a,c			;8adf	79 	y 
	call sub_8900h		;8ae0	cd 00 89 	. . . 
	call sub_8a80h		;8ae3	cd 80 8a 	. . . 
	dec a			;8ae6	3d 	= 
	jr z,l8af3h		;8ae7	28 0a 	( . 
	ld l,(ix+000h)		;8ae9	dd 6e 00 	. n . 
	ld h,(ix+001h)		;8aec	dd 66 01 	. f . 
	call sub_8a91h		;8aef	cd 91 8a 	. . . 
	ld c,a			;8af2	4f 	O 
l8af3h:
	ld (ix+004h),c		;8af3	dd 71 04 	. q . 
	ret			;8af6	c9 	. 
l8af7h:
	res 2,(ix+007h)		;8af7	dd cb 07 96 	. . . . 
	ret			;8afb	c9 	. 
	rst 38h			;8afc	ff 	. 
	rst 38h			;8afd	ff 	. 
	rst 38h			;8afe	ff 	. 
	rst 38h			;8aff	ff 	. 
sub_8b00h:
	ld hl,05821h		;8b00	21 21 58 	! ! X 
	ld b,00fh		;8b03	06 0f 	. . 
l8b05h:
	ld (hl),a			;8b05	77 	w 
	inc hl			;8b06	23 	# 
	ld (hl),a			;8b07	77 	w 
	inc hl			;8b08	23 	# 
	ld (hl),a			;8b09	77 	w 
	inc hl			;8b0a	23 	# 
	ld (hl),a			;8b0b	77 	w 
	inc hl			;8b0c	23 	# 
	ld (hl),a			;8b0d	77 	w 
	inc hl			;8b0e	23 	# 
	ld (hl),a			;8b0f	77 	w 
	inc hl			;8b10	23 	# 
	ld (hl),a			;8b11	77 	w 
	inc hl			;8b12	23 	# 
	ld (hl),a			;8b13	77 	w 
	inc hl			;8b14	23 	# 
	ld (hl),a			;8b15	77 	w 
	inc hl			;8b16	23 	# 
	ld (hl),a			;8b17	77 	w 
	inc hl			;8b18	23 	# 
	ld (hl),a			;8b19	77 	w 
	inc hl			;8b1a	23 	# 
	ld (hl),a			;8b1b	77 	w 
	inc hl			;8b1c	23 	# 
	ld (hl),a			;8b1d	77 	w 
	inc hl			;8b1e	23 	# 
	ld (hl),a			;8b1f	77 	w 
l8b20h:
	inc hl			;8b20	23 	# 
	ld (hl),a			;8b21	77 	w 
	inc hl			;8b22	23 	# 
	ld (hl),a			;8b23	77 	w 
	inc hl			;8b24	23 	# 
	ld (hl),a			;8b25	77 	w 
	inc hl			;8b26	23 	# 
	ld (hl),a			;8b27	77 	w 
	inc hl			;8b28	23 	# 
	ld (hl),a			;8b29	77 	w 
	inc hl			;8b2a	23 	# 
	ld (hl),a			;8b2b	77 	w 
	inc hl			;8b2c	23 	# 
	ld (hl),a			;8b2d	77 	w 
	inc hl			;8b2e	23 	# 
	ld (hl),a			;8b2f	77 	w 
	inc hl			;8b30	23 	# 
	ld (hl),a			;8b31	77 	w 
	inc hl			;8b32	23 	# 
	ld (hl),a			;8b33	77 	w 
	inc hl			;8b34	23 	# 
	ld (hl),a			;8b35	77 	w 
	inc hl			;8b36	23 	# 
	ld (hl),a			;8b37	77 	w 
	inc hl			;8b38	23 	# 
	ld (hl),a			;8b39	77 	w 
	inc hl			;8b3a	23 	# 
	ld (hl),a			;8b3b	77 	w 
	inc hl			;8b3c	23 	# 
	ld (hl),a			;8b3d	77 	w 
	inc hl			;8b3e	23 	# 
	ld (hl),a			;8b3f	77 	w 
	inc hl			;8b40	23 	# 
	inc hl			;8b41	23 	# 
	inc hl			;8b42	23 	# 
	djnz l8b05h		;8b43	10 c0 	. . 
	ret			;8b45	c9 	. 
	rst 38h			;8b46	ff 	. 
	rst 38h			;8b47	ff 	. 
	rst 38h			;8b48	ff 	. 
	rst 38h			;8b49	ff 	. 
sub_8b4ah:
	ld a,(lb42ch)		;8b4a	3a 2c b4 	: , . 
	and 007h		;8b4d	e6 07 	. . 
	or 018h		;8b4f	f6 18 	. . 
	ld c,a			;8b51	4f 	O 
l8b52h:
	call sub_8360h		;8b52	cd 60 83 	. ` . 
	and 010h		;8b55	e6 10 	. . 
	xor c			;8b57	a9 	. 
	out (0feh),a		;8b58	d3 fe 	. . 
	djnz l8b52h		;8b5a	10 f6 	. . 
	ld a,c			;8b5c	79 	y 
	out (0feh),a		;8b5d	d3 fe 	. . 
	ret			;8b5f	c9 	. 
	ld d,00fh		;8b60	16 0f 	. . 
	inc c			;8b62	0c 	. 
	ld c,a			;8b63	4f 	O 
	sbc a,a			;8b64	9f 	. 
	adc a,a			;8b65	8f 	. 
	add a,e			;8b66	83 	. 
	adc a,h			;8b67	8c 	. 
	ld d,a			;8b68	57 	W 
	add a,c			;8b69	81 	. 
	add a,l			;8b6a	85 	. 
	sbc a,a			;8b6b	9f 	. 
	add a,e			;8b6c	83 	. 
	add a,h			;8b6d	84 	. 
	ld b,e			;8b6e	43 	C 
	adc a,d			;8b6f	8a 	. 
	adc a,l			;8b70	8d 	. 
	adc a,(hl)			;8b71	8e 	. 
	rst 38h			;8b72	ff 	. 
	add a,e			;8b73	83 	. 
	ld c,b			;8b74	48 	H 
	add a,c			;8b75	81 	. 
	add a,l			;8b76	85 	. 
	adc a,e			;8b77	8b 	. 
	adc a,b			;8b78	88 	. 
	ld hl,l8485h+1		;8b79	21 86 84 	! . . 
	add a,c			;8b7c	81 	. 
	nop			;8b7d	00 	. 
	rst 38h			;8b7e	ff 	. 
	rst 38h			;8b7f	ff 	. 
sub_8b80h:
	and 01fh		;8b80	e6 1f 	. . 
	rla			;8b82	17 	. 
	add a,0b1h		;8b83	c6 b1 	. . 
	ld l,a			;8b85	6f 	o 
	ld h,08bh		;8b86	26 8b 	& . 
	ld a,(lb42ch)		;8b88	3a 2c b4 	: , . 
	and 007h		;8b8b	e6 07 	. . 
	or 018h		;8b8d	f6 18 	. . 
	ld c,a			;8b8f	4f 	O 
	ld e,(hl)			;8b90	5e 	^ 
	inc hl			;8b91	23 	# 
	ld b,(hl)			;8b92	46 	F 
l8b93h:
	ld a,e			;8b93	7b 	{ 
l8b94h:
	dec a			;8b94	3d 	= 
	jp nz,l8b94h		;8b95	c2 94 8b 	. . . 
	nop			;8b98	00 	. 
	nop			;8b99	00 	. 
	nop			;8b9a	00 	. 
	nop			;8b9b	00 	. 
	nop			;8b9c	00 	. 
	nop			;8b9d	00 	. 
	nop			;8b9e	00 	. 
	nop			;8b9f	00 	. 
	nop			;8ba0	00 	. 
	nop			;8ba1	00 	. 
	ld a,c			;8ba2	79 	y 
	xor 010h		;8ba3	ee 10 	. . 
	ld c,a			;8ba5	4f 	O 
	out (0feh),a		;8ba6	d3 fe 	. . 
	dec b			;8ba8	05 	. 
	jp nz,l8b93h		;8ba9	c2 93 8b 	. . . 
	and 0efh		;8bac	e6 ef 	. . 
	out (0feh),a		;8bae	d3 fe 	. . 
	ret			;8bb0	c9 	. 
	nop			;8bb1	00 	. 
	dec h			;8bb2	25 	% 
	pop af			;8bb3	f1 	. 
	daa			;8bb4	27 	' 
	ex (sp),hl			;8bb5	e3 	. 
	add hl,hl			;8bb6	29 	) 
	sub 02ch		;8bb7	d6 2c 	. , 
	ret			;8bb9	c9 	. 
	cpl			;8bba	2f 	/ 
	cp (hl)			;8bbb	be 	. 
	ld sp,034b3h		;8bbc	31 b3 34 	1 . 4 
	xor b			;8bbf	a8 	. 
	jr c,$-95		;8bc0	38 9f 	8 . 
	dec sp			;8bc2	3b 	; 
	sub l			;8bc3	95 	. 
	ccf			;8bc4	3f 	? 
	adc a,l			;8bc5	8d 	. 
	ld b,e			;8bc6	43 	C 
	add a,h			;8bc7	84 	. 
	ld b,a			;8bc8	47 	G 
	ld a,h			;8bc9	7c 	| 
	ld c,h			;8bca	4c 	L 
	ld (hl),l			;8bcb	75 	u 
	ld d,b			;8bcc	50 	P 
	ld l,(hl)			;8bcd	6e 	n 
	ld d,(hl)			;8bce	56 	V 
	ld l,b			;8bcf	68 	h 
	ld e,e			;8bd0	5b 	[ 
sub_8bd1h:
	ld de,00010h		;8bd1	11 10 00 	. . . 
	ld iy,lb4b0h		;8bd4	fd 21 b0 b4 	. ! . . 
	ld b,005h		;8bd8	06 05 	. . 
l8bdah:
	ld a,(iy+000h)		;8bda	fd 7e 00 	. ~ . 
	cp l			;8bdd	bd 	. 
	jr nz,l8be6h		;8bde	20 06 	  . 
	ld a,(iy+001h)		;8be0	fd 7e 01 	. ~ . 
	cp h			;8be3	bc 	. 
	jr z,l8bebh		;8be4	28 05 	( . 
l8be6h:
	add iy,de		;8be6	fd 19 	. . 
	djnz l8bdah		;8be8	10 f0 	. . 
	ret			;8bea	c9 	. 
l8bebh:
	ld a,(iy+009h)		;8beb	fd 7e 09 	. ~ . 
	and a			;8bee	a7 	. 
	ret nz			;8bef	c0 	. 
	ld a,0ffh		;8bf0	3e ff 	> . 
	cp (iy+006h)		;8bf2	fd be 06 	. . . 
	ret z			;8bf5	c8 	. 
	ld (iy+006h),a		;8bf6	fd 77 06 	. w . 
	ld a,010h		;8bf9	3e 10 	> . 
	call sub_8e02h		;8bfb	cd 02 8e 	. . . 
	ret			;8bfe	c9 	. 
	rst 38h			;8bff	ff 	. 
	ld c,000h		;8c00	0e 00 	. . 
	ld a,(0b425h)		;8c02	3a 25 b4 	: % . 
	ld c,000h		;8c05	0e 00 	. . 
	ld a,(0b425h)		;8c07	3a 25 b4 	: % . 
	ld c,000h		;8c0a	0e 00 	. . 
	ld a,(0b425h)		;8c0c	3a 25 b4 	: % . 
	ld c,000h		;8c0f	0e 00 	. . 
	ld a,(0b425h)		;8c11	3a 25 b4 	: % . 
	ld c,000h		;8c14	0e 00 	. . 
	ld a,(0b425h)		;8c16	3a 25 b4 	: % . 
	ld c,000h		;8c19	0e 00 	. . 
	ld a,(0b425h)		;8c1b	3a 25 b4 	: % . 
	ld c,000h		;8c1e	0e 00 	. . 
	ld a,(0b425h)		;8c20	3a 25 b4 	: % . 
	ld c,000h		;8c23	0e 00 	. . 
	ld a,(0b425h)		;8c25	3a 25 b4 	: % . 
	ld c,000h		;8c28	0e 00 	. . 
	ld a,(0b425h)		;8c2a	3a 25 b4 	: % . 
	ld c,000h		;8c2d	0e 00 	. . 
	ld a,(0b425h)		;8c2f	3a 25 b4 	: % . 
	ld c,000h		;8c32	0e 00 	. . 
	ld a,(0b425h)		;8c34	3a 25 b4 	: % . 
	ld c,000h		;8c37	0e 00 	. . 
	ld a,(0b425h)		;8c39	3a 25 b4 	: % . 
	ld c,000h		;8c3c	0e 00 	. . 
	ld a,(0b425h)		;8c3e	3a 25 b4 	: % . 
	ld c,000h		;8c41	0e 00 	. . 
	ld a,(0b425h)		;8c43	3a 25 b4 	: % . 
	ld c,000h		;8c46	0e 00 	. . 
	ld a,(0b425h)		;8c48	3a 25 b4 	: % . 
	ld c,000h		;8c4b	0e 00 	. . 
	ld a,(0b425h)		;8c4d	3a 25 b4 	: % . 
	ld c,000h		;8c50	0e 00 	. . 
	ld a,(0b425h)		;8c52	3a 25 b4 	: % . 
	ld c,000h		;8c55	0e 00 	. . 
	ld a,(0b425h)		;8c57	3a 25 b4 	: % . 
	ld c,000h		;8c5a	0e 00 	. . 
	ld a,(0b425h)		;8c5c	3a 25 b4 	: % . 
	ld c,000h		;8c5f	0e 00 	. . 
	ld a,(0b425h)		;8c61	3a 25 b4 	: % . 
	ld c,000h		;8c64	0e 00 	. . 
	ld a,(0b425h)		;8c66	3a 25 b4 	: % . 
	ld c,000h		;8c69	0e 00 	. . 
	ld a,(0b425h)		;8c6b	3a 25 b4 	: % . 
	ld c,000h		;8c6e	0e 00 	. . 
	ld a,(0b425h)		;8c70	3a 25 b4 	: % . 
	ld c,000h		;8c73	0e 00 	. . 
	ld a,(0b425h)		;8c75	3a 25 b4 	: % . 
	ld c,000h		;8c78	0e 00 	. . 
	ld a,(0b425h)		;8c7a	3a 25 b4 	: % . 
	ld c,000h		;8c7d	0e 00 	. . 
	ld a,(0b425h)		;8c7f	3a 25 b4 	: % . 
	ld c,000h		;8c82	0e 00 	. . 
	ld a,(0b425h)		;8c84	3a 25 b4 	: % . 
	ld c,000h		;8c87	0e 00 	. . 
	ld a,(0b425h)		;8c89	3a 25 b4 	: % . 
	ld c,000h		;8c8c	0e 00 	. . 
	ld a,(0b425h)		;8c8e	3a 25 b4 	: % . 
	ld c,000h		;8c91	0e 00 	. . 
	ld a,(0b425h)		;8c93	3a 25 b4 	: % . 
	ld c,000h		;8c96	0e 00 	. . 
	ld a,(0b425h)		;8c98	3a 25 b4 	: % . 
	ld c,000h		;8c9b	0e 00 	. . 
	ld a,(0b425h)		;8c9d	3a 25 b4 	: % . 
	ld c,000h		;8ca0	0e 00 	. . 
	ld a,(0b425h)		;8ca2	3a 25 b4 	: % . 
	ld c,000h		;8ca5	0e 00 	. . 
	ld a,(0b425h)		;8ca7	3a 25 b4 	: % . 
	ld c,000h		;8caa	0e 00 	. . 
	ld a,(0b425h)		;8cac	3a 25 b4 	: % . 
	ld c,000h		;8caf	0e 00 	. . 
	ld a,(0b425h)		;8cb1	3a 25 b4 	: % . 
	ld c,000h		;8cb4	0e 00 	. . 
	ld a,(0b425h)		;8cb6	3a 25 b4 	: % . 
	ld c,000h		;8cb9	0e 00 	. . 
	ld a,(0b425h)		;8cbb	3a 25 b4 	: % . 
	ld c,000h		;8cbe	0e 00 	. . 
	ld a,(0b425h)		;8cc0	3a 25 b4 	: % . 
	ld c,000h		;8cc3	0e 00 	. . 
	ld a,(0b425h)		;8cc5	3a 25 b4 	: % . 
	ld c,000h		;8cc8	0e 00 	. . 
	ld a,(0b425h)		;8cca	3a 25 b4 	: % . 
	ld c,000h		;8ccd	0e 00 	. . 
	ld a,(0b425h)		;8ccf	3a 25 b4 	: % . 
	ld c,000h		;8cd2	0e 00 	. . 
	ld a,(0b425h)		;8cd4	3a 25 b4 	: % . 
	ld c,000h		;8cd7	0e 00 	. . 
	ld a,(0b425h)		;8cd9	3a 25 b4 	: % . 
	ld c,000h		;8cdc	0e 00 	. . 
	ld a,(0b425h)		;8cde	3a 25 b4 	: % . 
	ld c,000h		;8ce1	0e 00 	. . 
	ld a,(0b425h)		;8ce3	3a 25 b4 	: % . 
	ld c,000h		;8ce6	0e 00 	. . 
	ld a,(0b425h)		;8ce8	3a 25 b4 	: % . 
	ld c,000h		;8ceb	0e 00 	. . 
	ld a,(0b425h)		;8ced	3a 25 b4 	: % . 
	ld c,000h		;8cf0	0e 00 	. . 
	ld a,(0b425h)		;8cf2	3a 25 b4 	: % . 
	ld c,000h		;8cf5	0e 00 	. . 
	ld a,(0b425h)		;8cf7	3a 25 b4 	: % . 
	ret			;8cfa	c9 	. 
	rst 38h			;8cfb	ff 	. 
	rst 38h			;8cfc	ff 	. 
	rst 38h			;8cfd	ff 	. 
	rst 38h			;8cfe	ff 	. 
l8cffh:
	rst 38h			;8cff	ff 	. 
sub_8d00h:
	ld a,(lb42eh)		;8d00	3a 2e b4 	: . . 
	and a			;8d03	a7 	. 
	jr nz,l8d37h		;8d04	20 31 	  1 
	ld a,(ix+009h)		;8d06	dd 7e 09 	. ~ . 
	and a			;8d09	a7 	. 
	ret nz			;8d0a	c0 	. 
	ld bc,lfdfeh		;8d0b	01 fe fd 	. . . 
	in a,(c)		;8d0e	ed 78 	. x 
	cpl			;8d10	2f 	/ 
	and 01eh		;8d11	e6 1e 	. . 
	ret z			;8d13	c8 	. 
	ld c,a			;8d14	4f 	O 
	ld a,(lb430h)		;8d15	3a 30 b4 	: 0 . 
	and a			;8d18	a7 	. 
	ret z			;8d19	c8 	. 
	dec a			;8d1a	3d 	= 
	ld (lb430h),a		;8d1b	32 30 b4 	2 0 . 
	ld a,c			;8d1e	79 	y 
	ld (lb42eh),a		;8d1f	32 2e b4 	2 . . 
	ld (iy+008h),002h		;8d22	fd 36 08 02 	. 6 . . 
	set 2,(ix+007h)		;8d26	dd cb 07 d6 	. . . . 
	call sub_82a0h		;8d2a	cd a0 82 	. . . 
	ld a,001h		;8d2d	3e 01 	> . 
	ld (lb42dh),a		;8d2f	32 2d b4 	2 - . 
	ld (ix+008h),0f4h		;8d32	dd 36 08 f4 	. 6 . . 
	ret			;8d36	c9 	. 
l8d37h:
	dec a			;8d37	3d 	= 
	ld (lb42eh),a		;8d38	32 2e b4 	2 . . 
	jr nz,l8d4bh		;8d3b	20 0e 	  . 
	ld a,002h		;8d3d	3e 02 	> . 
	ld (lb42dh),a		;8d3f	32 2d b4 	2 - . 
	ld (ix+009h),005h		;8d42	dd 36 09 05 	. 6 . . 
	res 2,(ix+007h)		;8d46	dd cb 07 96 	. . . . 
	nop			;8d4a	00 	. 
l8d4bh:
	ld a,(ix+000h)		;8d4b	dd 7e 00 	. ~ . 
	cp (iy+000h)		;8d4e	fd be 00 	. . . 
	jr nz,l8d74h		;8d51	20 21 	  ! 
	ld a,(ix+001h)		;8d53	dd 7e 01 	. ~ . 
	cp (iy+001h)		;8d56	fd be 01 	. . . 
	jr nz,l8d71h		;8d59	20 16 	  . 
	ld a,(ix+002h)		;8d5b	dd 7e 02 	. ~ . 
	cp (iy+002h)		;8d5e	fd be 02 	. . . 
	jr nz,l8d71h		;8d61	20 0e 	  . 
	ld a,(iy+009h)		;8d63	fd 7e 09 	. ~ . 
	and a			;8d66	a7 	. 
	ret nz			;8d67	c0 	. 
	ld (iy+009h),005h		;8d68	fd 36 09 05 	. 6 . . 
	ld (iy+00fh),008h		;8d6c	fd 36 0f 08 	. 6 . . 
	ret			;8d70	c9 	. 
l8d71h:
	ld a,(ix+000h)		;8d71	dd 7e 00 	. ~ . 
l8d74h:
	cp (iy+010h)		;8d74	fd be 10 	. . . 
	ret nz			;8d77	c0 	. 
	ld a,(ix+001h)		;8d78	dd 7e 01 	. ~ . 
	cp (iy+011h)		;8d7b	fd be 11 	. . . 
	ret nz			;8d7e	c0 	. 
	ld a,(ix+002h)		;8d7f	dd 7e 02 	. ~ . 
	cp (iy+012h)		;8d82	fd be 12 	. . . 
	ret nz			;8d85	c0 	. 
	ld a,(iy+019h)		;8d86	fd 7e 19 	. ~ . 
	and a			;8d89	a7 	. 
	ret nz			;8d8a	c0 	. 
	ld (iy+019h),005h		;8d8b	fd 36 19 05 	. 6 . . 
	ld (iy+01fh),008h		;8d8f	fd 36 1f 08 	. 6 . . 
	ret			;8d93	c9 	. 
	rst 38h			;8d94	ff 	. 
	rst 38h			;8d95	ff 	. 
	rst 38h			;8d96	ff 	. 
	rst 38h			;8d97	ff 	. 
	rst 38h			;8d98	ff 	. 
	rst 38h			;8d99	ff 	. 
sub_8d9ah:
	ld a,(ix+009h)		;8d9a	dd 7e 09 	. ~ . 
	and a			;8d9d	a7 	. 
	ret z			;8d9e	c8 	. 
	ld l,(ix+000h)		;8d9f	dd 6e 00 	. n . 
	ld h,(ix+001h)		;8da2	dd 66 01 	. f . 
	ld c,(ix+002h)		;8da5	dd 4e 02 	. N . 
	ld iy,lb4b0h		;8da8	fd 21 b0 b4 	. ! . . 
	call sub_87a0h		;8dac	cd a0 87 	. . . 
	ld iy,0b4c0h		;8daf	fd 21 c0 b4 	. ! . . 
	call sub_87a0h		;8db3	cd a0 87 	. . . 
	ld iy,0b4d0h		;8db6	fd 21 d0 b4 	. ! . . 
	call sub_87a0h		;8dba	cd a0 87 	. . . 
	ld iy,0b4e0h		;8dbd	fd 21 e0 b4 	. ! . . 
	call sub_87a0h		;8dc1	cd a0 87 	. . . 
	ld iy,0b4f0h		;8dc4	fd 21 f0 b4 	. ! . . 
	call sub_87a0h		;8dc8	cd a0 87 	. . . 
	ret			;8dcb	c9 	. 
	rst 38h			;8dcc	ff 	. 
	rst 38h			;8dcd	ff 	. 
	rst 38h			;8dce	ff 	. 
	rst 38h			;8dcf	ff 	. 
sub_8dd0h:
	ld hl,lb435h		;8dd0	21 35 b4 	! 5 . 
	dec (hl)			;8dd3	35 	5 
	ret nz			;8dd4	c0 	. 
	ld (hl),003h		;8dd5	36 03 	6 . 
	inc hl			;8dd7	23 	# 
	ld b,(hl)			;8dd8	46 	F 
	inc hl			;8dd9	23 	# 
	ld c,(hl)			;8dda	4e 	N 
	ld a,b			;8ddb	78 	x 
	or c			;8ddc	b1 	. 
	jr z,l8de4h		;8ddd	28 05 	( . 
	dec (hl)			;8ddf	35 	5 
	dec bc			;8de0	0b 	. 
	ld (hl),c			;8de1	71 	q 
	dec hl			;8de2	2b 	+ 
	ld (hl),b			;8de3	70 	p 
l8de4h:
	ld iy,l5c3ah		;8de4	fd 21 3a 5c 	. ! : \ 
	ld a,002h		;8de8	3e 02 	> . 
	call 01601h		;8dea	cd 01 16 	. . . 
	ld a,016h		;8ded	3e 16 	> . 
	rst 10h			;8def	d7 	. 
	ld a,013h		;8df0	3e 13 	> . 
	rst 10h			;8df2	d7 	. 
	ld a,014h		;8df3	3e 14 	> . 
	rst 10h			;8df5	d7 	. 
	ld hl,lb435h+1		;8df6	21 36 b4 	! 6 . 
	call 01a28h		;8df9	cd 28 1a 	. ( . 
	ret			;8dfc	c9 	. 
	rst 38h			;8dfd	ff 	. 
	rst 38h			;8dfe	ff 	. 
	rst 38h			;8dff	ff 	. 
sub_8e00h:
	ld a,001h		;8e00	3e 01 	> . 
sub_8e02h:
	ld d,a			;8e02	57 	W 
	push ix		;8e03	dd e5 	. . 
	call sub_8e0dh		;8e05	cd 0d 8e 	. . . 
	pop ix		;8e08	dd e1 	. . 
	ret			;8e0a	c9 	. 
	rst 38h			;8e0b	ff 	. 
	rst 38h			;8e0c	ff 	. 
sub_8e0dh:
	ld iy,l5c3ah		;8e0d	fd 21 3a 5c 	. ! : \ 
	ld hl,l9000h		;8e11	21 00 90 	! . . 
	ld bc,00800h		;8e14	01 00 08 	. . . 
	ld a,0ffh		;8e17	3e ff 	> . 
l8e19h:
	cpir		;8e19	ed b1 	. . 
	ret po			;8e1b	e0 	. 
	dec d			;8e1c	15 	. 
	jr nz,l8e19h		;8e1d	20 fa 	  . 
	push hl			;8e1f	e5 	. 
	pop ix		;8e20	dd e1 	. . 
	ld a,(ix+000h)		;8e22	dd 7e 00 	. ~ . 
	inc ix		;8e25	dd 23 	. # 
	dec a			;8e27	3d 	= 
	cp 002h		;8e28	fe 02 	. . 
	ret nc			;8e2a	d0 	. 
	inc a			;8e2b	3c 	< 
	call 01601h		;8e2c	cd 01 16 	. . . 
l8e2fh:
	ld a,(ix+000h)		;8e2f	dd 7e 00 	. ~ . 
	inc ix		;8e32	dd 23 	. # 
	cp 0ffh		;8e34	fe ff 	. . 
	ret z			;8e36	c8 	. 
	and a			;8e37	a7 	. 
	jp p,l8e5fh		;8e38	f2 5f 8e 	. _ . 
	ld b,a			;8e3b	47 	G 
	and 070h		;8e3c	e6 70 	. p 
	rlca			;8e3e	07 	. 
	rlca			;8e3f	07 	. 
	rlca			;8e40	07 	. 
	rlca			;8e41	07 	. 
	inc a			;8e42	3c 	< 
	ld d,a			;8e43	57 	W 
	ld a,b			;8e44	78 	x 
	and 00fh		;8e45	e6 0f 	. . 
	cp 00fh		;8e47	fe 0f 	. . 
	jr z,l8e55h		;8e49	28 0a 	( . 
l8e4bh:
	push af			;8e4b	f5 	. 
	call sub_8b80h		;8e4c	cd 80 8b 	. . . 
	pop af			;8e4f	f1 	. 
	dec d			;8e50	15 	. 
	jr nz,l8e4bh		;8e51	20 f8 	  . 
	jr l8e2fh		;8e53	18 da 	. . 
l8e55h:
	ld b,000h		;8e55	06 00 	. . 
	call sub_8b4ah		;8e57	cd 4a 8b 	. J . 
	dec d			;8e5a	15 	. 
	jr nz,l8e55h		;8e5b	20 f8 	  . 
	jr l8e2fh		;8e5d	18 d0 	. . 
l8e5fh:
	cp 07eh		;8e5f	fe 7e 	. ~ 
	jr z,l8e74h		;8e61	28 11 	( . 
	cp 07dh		;8e63	fe 7d 	. } 
	jr z,l8e6ah		;8e65	28 03 	( . 
	rst 10h			;8e67	d7 	. 
	jr l8e2fh		;8e68	18 c5 	. . 
l8e6ah:
	ld a,(ix+000h)		;8e6a	dd 7e 00 	. ~ . 
	inc ix		;8e6d	dd 23 	. # 
	call sub_8b00h		;8e6f	cd 00 8b 	. . . 
	jr l8e2fh		;8e72	18 bb 	. . 
l8e74h:
	ld l,(ix+000h)		;8e74	dd 6e 00 	. n . 
	inc ix		;8e77	dd 23 	. # 
	ld h,0b4h		;8e79	26 b4 	& . 
	call 01a28h		;8e7b	cd 28 1a 	. ( . 
	jr l8e2fh		;8e7e	18 af 	. . 
sub_8e80h:
	call sub_82c0h		;8e80	cd c0 82 	. . . 
	call sub_8f80h		;8e83	cd 80 8f 	. . . 
	call sub_83e0h		;8e86	cd e0 83 	. . . 
	call sub_80d3h		;8e89	cd d3 80 	. . . 
l8e8ch:
	call sub_8400h		;8e8c	cd 00 84 	. . . 
	call sub_84a0h		;8e8f	cd a0 84 	. . . 
	call sub_8f00h		;8e92	cd 00 8f 	. . . 
	call sub_8fd0h		;8e95	cd d0 8f 	. . . 
	call sub_8dd0h		;8e98	cd d0 8d 	. . . 
	ret			;8e9b	c9 	. 
	rst 38h			;8e9c	ff 	. 
	rst 38h			;8e9d	ff 	. 
	rst 38h			;8e9e	ff 	. 
	rst 38h			;8e9f	ff 	. 
sub_8ea0h:
	ld hl,lb480h		;8ea0	21 80 b4 	! . . 
	ld a,(hl)			;8ea3	7e 	~ 
	inc hl			;8ea4	23 	# 
	and (hl)			;8ea5	a6 	. 
	ret m			;8ea6	f8 	. 
	ld l,090h		;8ea7	2e 90 	. . 
	ld a,(hl)			;8ea9	7e 	~ 
	inc hl			;8eaa	23 	# 
	and (hl)			;8eab	a6 	. 
	ret m			;8eac	f8 	. 
	ld a,(lb49dh)		;8ead	3a 9d b4 	: . . 
	cp 002h		;8eb0	fe 02 	. . 
	ret z			;8eb2	c8 	. 
	ld a,002h		;8eb3	3e 02 	> . 
	ld (lb49dh),a		;8eb5	32 9d b4 	2 . . 
	ld a,00dh		;8eb8	3e 0d 	> . 
	call sub_8e02h		;8eba	cd 02 8e 	. . . 
	ld a,001h		;8ebd	3e 01 	> . 
	ld (lb438h),a		;8ebf	32 38 b4 	2 8 . 
	ld (lb435h),a		;8ec2	32 35 b4 	2 5 . 
	ret			;8ec5	c9 	. 
	rst 38h			;8ec6	ff 	. 
	rst 38h			;8ec7	ff 	. 
	rst 38h			;8ec8	ff 	. 
	rst 38h			;8ec9	ff 	. 
	rst 38h			;8eca	ff 	. 
	rst 38h			;8ecb	ff 	. 
	rst 38h			;8ecc	ff 	. 
	rst 38h			;8ecd	ff 	. 
	rst 38h			;8ece	ff 	. 
	rst 38h			;8ecf	ff 	. 
sub_8ed0h:
	ld hl,lb432h		;8ed0	21 32 b4 	! 2 . 
	ld a,(hl)			;8ed3	7e 	~ 
	and a			;8ed4	a7 	. 
	jr z,l8ee3h		;8ed5	28 0c 	( . 
	ld l,034h		;8ed7	2e 34 	. 4 
	ld a,(hl)			;8ed9	7e 	~ 
	and a			;8eda	a7 	. 
	jr z,l8ee3h		;8edb	28 06 	( . 
	ld l,036h		;8edd	2e 36 	. 6 
	ld a,(hl)			;8edf	7e 	~ 
	inc hl			;8ee0	23 	# 
	or (hl)			;8ee1	b6 	. 
	ret nz			;8ee2	c0 	. 
l8ee3h:
	ld a,(lb438h)		;8ee3	3a 38 b4 	: 8 . 
	cp 0ffh		;8ee6	fe ff 	. . 
	ret nz			;8ee8	c0 	. 
	ld a,005h		;8ee9	3e 05 	> . 
	ld (lb438h),a		;8eeb	32 38 b4 	2 8 . 
	ld (lb435h),a		;8eee	32 35 b4 	2 5 . 
	ret			;8ef1	c9 	. 
	di			;8ef2	f3 	. 
	ld a,011h		;8ef3	3e 11 	> . 
	call sub_8e02h		;8ef5	cd 02 8e 	. . . 
	ei			;8ef8	fb 	. 
	ret			;8ef9	c9 	. 
	rst 38h			;8efa	ff 	. 
	rst 38h			;8efb	ff 	. 
	rst 38h			;8efc	ff 	. 
	rst 38h			;8efd	ff 	. 
	rst 38h			;8efe	ff 	. 
	rst 38h			;8eff	ff 	. 
sub_8f00h:
	xor a			;8f00	af 	. 
	ld hl,lb48fh		;8f01	21 8f b4 	! . . 
	ld e,(hl)			;8f04	5e 	^ 
	ld (hl),a			;8f05	77 	w 
	ld l,09fh		;8f06	2e 9f 	. . 
	ld d,(hl)			;8f08	56 	V 
	ld (hl),a			;8f09	77 	w 
	ld a,d			;8f0a	7a 	z 
	or e			;8f0b	b3 	. 
	ret z			;8f0c	c8 	. 
	dec a			;8f0d	3d 	= 
	jr nz,l8f16h		;8f0e	20 06 	  . 
	ld b,005h		;8f10	06 05 	. . 
	call sub_8b4ah		;8f12	cd 4a 8b 	. J . 
	ret			;8f15	c9 	. 
l8f16h:
	ld a,002h		;8f16	3e 02 	> . 
	cp e			;8f18	bb 	. 
	jr nz,l8f20h		;8f19	20 05 	  . 
	call sub_8e00h		;8f1b	cd 00 8e 	. . . 
	ld a,002h		;8f1e	3e 02 	> . 
l8f20h:
	cp d			;8f20	ba 	. 
	jr nz,l8f27h		;8f21	20 04 	  . 
	call sub_8e02h		;8f23	cd 02 8e 	. . . 
	ret			;8f26	c9 	. 
l8f27h:
	push de			;8f27	d5 	. 
	ld hl,lb432h		;8f28	21 32 b4 	! 2 . 
	ld a,e			;8f2b	7b 	{ 
	cp 008h		;8f2c	fe 08 	. . 
	jr nz,l8f39h		;8f2e	20 09 	  . 
	ld (hl),000h		;8f30	36 00 	6 . 
	ld a,006h		;8f32	3e 06 	> . 
	call sub_8e02h		;8f34	cd 02 8e 	. . . 
	jr l8f4bh		;8f37	18 12 	. . 
l8f39h:
	cp 004h		;8f39	fe 04 	. . 
	jr nz,l8f50h		;8f3b	20 13 	  . 
	ld a,(hl)			;8f3d	7e 	~ 
	and a			;8f3e	a7 	. 
	jr z,l8f4bh		;8f3f	28 0a 	( . 
	dec (hl)			;8f41	35 	5 
	ld a,00eh		;8f42	3e 0e 	> . 
	jr z,l8f48h		;8f44	28 02 	( . 
	ld a,007h		;8f46	3e 07 	> . 
l8f48h:
	call sub_8e02h		;8f48	cd 02 8e 	. . . 
l8f4bh:
	ld a,008h		;8f4b	3e 08 	> . 
	call sub_8e02h		;8f4d	cd 02 8e 	. . . 
l8f50h:
	pop de			;8f50	d1 	. 
	ld hl,lb434h		;8f51	21 34 b4 	! 4 . 
	ld a,d			;8f54	7a 	z 
	cp 008h		;8f55	fe 08 	. . 
	jr nz,l8f62h		;8f57	20 09 	  . 
	ld (hl),000h		;8f59	36 00 	6 . 
	ld a,009h		;8f5b	3e 09 	> . 
	call sub_8e02h		;8f5d	cd 02 8e 	. . . 
	jr l8f74h		;8f60	18 12 	. . 
l8f62h:
	cp 004h		;8f62	fe 04 	. . 
	jr nz,l8f79h		;8f64	20 13 	  . 
	ld a,(hl)			;8f66	7e 	~ 
	and a			;8f67	a7 	. 
	jr z,l8f74h		;8f68	28 0a 	( . 
	dec (hl)			;8f6a	35 	5 
	ld a,00fh		;8f6b	3e 0f 	> . 
	jr z,l8f71h		;8f6d	28 02 	( . 
	ld a,00ah		;8f6f	3e 0a 	> . 
l8f71h:
	call sub_8e02h		;8f71	cd 02 8e 	. . . 
l8f74h:
	ld a,00bh		;8f74	3e 0b 	> . 
	call sub_8e02h		;8f76	cd 02 8e 	. . . 
l8f79h:
	ret			;8f79	c9 	. 
	rst 38h			;8f7a	ff 	. 
	rst 38h			;8f7b	ff 	. 
	rst 38h			;8f7c	ff 	. 
	rst 38h			;8f7d	ff 	. 
	rst 38h			;8f7e	ff 	. 
	rst 38h			;8f7f	ff 	. 
sub_8f80h:
	ld ix,lb490h		;8f80	dd 21 90 b4 	. ! . . 
	ld iy,lb480h		;8f84	fd 21 80 b4 	. ! . . 
	ld a,(ix+00dh)		;8f88	dd 7e 0d 	. ~ . 
	and a			;8f8b	a7 	. 
	jr z,l8f9bh		;8f8c	28 0d 	( . 
l8f8eh:
	call sub_84d0h		;8f8e	cd d0 84 	. . . 
	call sub_8ab6h		;8f91	cd b6 8a 	. . . 
	call sub_89d0h		;8f94	cd d0 89 	. . . 
	call sub_8980h		;8f97	cd 80 89 	. . . 
	ret			;8f9a	c9 	. 
l8f9bh:
	ld l,(ix+000h)		;8f9b	dd 6e 00 	. n . 
	ld h,(ix+001h)		;8f9e	dd 66 01 	. f . 
	ld e,(iy+000h)		;8fa1	fd 5e 00 	. ^ . 
	ld d,(iy+001h)		;8fa4	fd 56 01 	. V . 
	call sub_8a80h		;8fa7	cd 80 8a 	. . . 
	ld c,a			;8faa	4f 	O 
	cp (ix+00eh)		;8fab	dd be 0e 	. . . 
	ld (ix+00eh),a		;8fae	dd 77 0e 	. w . 
	call sub_87d0h		;8fb1	cd d0 87 	. . . 
	ld a,c			;8fb4	79 	y 
	cp 004h		;8fb5	fe 04 	. . 
	ret nc			;8fb7	d0 	. 
	ld a,(ix+002h)		;8fb8	dd 7e 02 	. ~ . 
	cp (iy+002h)		;8fbb	fd be 02 	. . . 
	ret nz			;8fbe	c0 	. 
	ld (ix+00dh),001h		;8fbf	dd 36 0d 01 	. 6 . . 
l8fc3h:
	call sub_87d0h		;8fc3	cd d0 87 	. . . 
	ld a,00ch		;8fc6	3e 0c 	> . 
	call sub_8e02h		;8fc8	cd 02 8e 	. . . 
	ret			;8fcb	c9 	. 
	rst 38h			;8fcc	ff 	. 
	rst 38h			;8fcd	ff 	. 
	rst 38h			;8fce	ff 	. 
	rst 38h			;8fcf	ff 	. 
sub_8fd0h:
	ld hl,lb42dh		;8fd0	21 2d b4 	! - . 
	ld a,(hl)			;8fd3	7e 	~ 
	and a			;8fd4	a7 	. 
	ret z			;8fd5	c8 	. 
	push af			;8fd6	f5 	. 
	ld (hl),000h		;8fd7	36 00 	6 . 
	bit 0,a		;8fd9	cb 47 	. G 
	jr z,l8fe1h		;8fdb	28 04 	( . 
	ld a,004h		;8fdd	3e 04 	> . 
	jr l8fe7h		;8fdf	18 06 	. . 
l8fe1h:
	bit 1,a		;8fe1	cb 4f 	. O 
	jr z,l8feah		;8fe3	28 05 	( . 
	ld a,005h		;8fe5	3e 05 	> . 
l8fe7h:
	call sub_8e02h		;8fe7	cd 02 8e 	. . . 
l8feah:
	pop af			;8fea	f1 	. 
	bit 2,a		;8feb	cb 57 	. W 
	ret z			;8fed	c8 	. 
	ld a,003h		;8fee	3e 03 	> . 
	call sub_8e02h		;8ff0	cd 02 8e 	. . . 
	ret			;8ff3	c9 	. 
	rst 38h			;8ff4	ff 	. 
	rst 38h			;8ff5	ff 	. 
	rst 38h			;8ff6	ff 	. 
	rst 38h			;8ff7	ff 	. 
	rst 38h			;8ff8	ff 	. 
	rst 38h			;8ff9	ff 	. 
	rst 38h			;8ffa	ff 	. 
	rst 38h			;8ffb	ff 	. 
	rst 38h			;8ffc	ff 	. 
	rst 38h			;8ffd	ff 	. 
	rst 38h			;8ffe	ff 	. 
	rst 38h			;8fff	ff 	. 
l9000h:
	rst 38h			;9000	ff 	. 
	ld (bc),a			;9001	02 	. 
l9002h:
	ld d,00fh		;9002	16 0f 	. . 
	ld a,(bc)			;9004	0a 	. 
	ld b,a			;9005	47 	G 
	ld d,d			;9006	52 	R 
	ld b,c			;9007	41 	A 
	ld d,(hl)			;9008	56 	V 
	ld b,l			;9009	45 	E 
	jr nz,l904fh		;900a	20 43 	  C 
	ld b,c			;900c	41 	A 
	ld c,c			;900d	49 	I 
	ld b,h			;900e	44 	D 
	ld b,c			;900f	41 	A 
	jr nz,$-112		;9010	20 8e 	  . 
	adc a,l			;9012	8d 	. 
	adc a,e			;9013	8b 	. 
	adc a,c			;9014	89 	. 
	add a,a			;9015	87 	. 
	add a,h			;9016	84 	. 
	add a,d			;9017	82 	. 
	rst 38h			;9018	ff 	. 
	ld (bc),a			;9019	02 	. 
	ld d,00fh		;901a	16 0f 	. . 
	ld a,(bc)			;901c	0a 	. 
	ld (04120h),hl		;901d	22 20 41 	"   A 
	ld e,c			;9020	59 	Y 
	ld d,l			;9021	55 	U 
	ld b,h			;9022	44 	D 
	ld b,c			;9023	41 	A 
	ld c,l			;9024	4d 	M 
	ld b,l			;9025	45 	E 
	ld b,l			;9026	45 	E 
	jr nz,$+35		;9027	20 21 	  ! 
	jr nz,l904bh		;9029	20 20 	    
	ld (l8485h),hl		;902b	22 85 84 	" . . 
	add a,e			;902e	83 	. 
	add a,d			;902f	82 	. 
	adc a,(hl)			;9030	8e 	. 
	adc a,l			;9031	8d 	. 
	adc a,h			;9032	8c 	. 
	adc a,e			;9033	8b 	. 
	rst 38h			;9034	ff 	. 
	ld (bc),a			;9035	02 	. 
	ld d,00fh		;9036	16 0f 	. . 
	ld a,(bc)			;9038	0a 	. 
	ld de,l9002h		;9039	11 02 90 	. . . 
	xor a			;903c	af 	. 
	ld b,d			;903d	42 	B 
	ld d,l			;903e	55 	U 
	ld a,l			;903f	7d 	} 
	jr nz,l9087h		;9040	20 45 	  E 
	ld c,(hl)			;9042	4e 	N 
	jr nz,$+86		;9043	20 54 	  T 
	ld c,c			;9045	49 	I 
	ld d,d			;9046	52 	R 
	ld c,a			;9047	4f 	O 
	ld hl,l7d80h		;9048	21 80 7d 	! . } 
l904bh:
	ld l,b			;904b	68 	h 
	add a,h			;904c	84 	. 
	ld a,l			;904d	7d 	} 
	ld a,b			;904e	78 	x 
l904fh:
	add a,a			;904f	87 	. 
	adc a,h			;9050	8c 	. 
	add a,c			;9051	81 	. 
	add a,l			;9052	85 	. 
	adc a,b			;9053	88 	. 
	ld a,l			;9054	7d 	} 
	ld l,b			;9055	68 	h 
	adc a,l			;9056	8d 	. 
	rst 28h			;9057	ef 	. 
	ld a,l			;9058	7d 	} 
	jr c,$+1		;9059	38 ff 	8 . 
	ld (bc),a			;905b	02 	. 
	ld d,013h		;905c	16 13 	. . 
	ld (bc),a			;905e	02 	. 
	ld a,(hl)			;905f	7e 	~ 
	cpl			;9060	2f 	/ 
	adc a,h			;9061	8c 	. 
	rst 38h			;9062	ff 	. 
	ld (bc),a			;9063	02 	. 
	cp a			;9064	bf 	. 
	rst 38h			;9065	ff 	. 
	ld (bc),a			;9066	02 	. 
	ld d,00dh		;9067	16 0d 	. . 
	ex af,af'			;9069	08 	. 
	djnz $+4		;906a	10 02 	. . 
	ld hl,05020h		;906c	21 20 50 	!   P 
	ld b,l			;906f	45 	E 
	ld d,d			;9070	52 	R 
	ld c,a			;9071	4f 	O 
	jr nz,l9094h		;9072	20 20 	    
	ld d,h			;9074	54 	T 
	ld c,a			;9075	4f 	O 
	ld c,(hl)			;9076	4e 	N 
	ld d,h			;9077	54 	T 
	ld c,a			;9078	4f 	O 
	jr nz,l909ch		;9079	20 21 	  ! 
	ld d,00eh		;907b	16 0e 	. . 
	ld a,(bc)			;907d	0a 	. 
	ld c,b			;907e	48 	H 
	ld b,c			;907f	41 	A 
	ld d,e			;9080	53 	S 
	jr nz,$+84		;9081	20 52 	  R 
	ld b,l			;9083	45 	E 
	ld d,(hl)			;9084	56 	V 
	ld b,l			;9085	45 	E 
	ld c,(hl)			;9086	4e 	N 
l9087h:
	ld d,h			;9087	54 	T 
	ld b,c			;9088	41 	A 
	ld b,h			;9089	44 	D 
	ld c,a			;908a	4f 	O 
	jp p,lf4f5h		;908b	f2 f5 f4 	. . . 
	jp p,lf2e1h		;908e	f2 e1 f2 	. . . 
	ld a,l			;9091	7d 	} 
	jr c,$+1		;9092	38 ff 	8 . 
l9094h:
	ld (bc),a			;9094	02 	. 
	ld d,00eh		;9095	16 0e 	. . 
	inc c			;9097	0c 	. 
	ld de,02006h		;9098	11 06 20 	. .   
	ld b,a			;909b	47 	G 
l909ch:
	ld c,(hl)			;909c	4e 	N 
	ld b,c			;909d	41 	A 
	ld c,e			;909e	4b 	K 
	ld b,c			;909f	41 	A 
	jr nz,l90c3h		;90a0	20 21 	  ! 
	add a,b			;90a2	80 	. 
	adc a,a			;90a3	8f 	. 
	adc a,h			;90a4	8c 	. 
	rst 28h			;90a5	ef 	. 
	ld a,l			;90a6	7d 	} 
	jr c,$+1		;90a7	38 ff 	8 . 
	ld (bc),a			;90a9	02 	. 
	ld d,013h		;90aa	16 13 	. . 
	ex af,af'			;90ac	08 	. 
	ld a,(hl)			;90ad	7e 	~ 
	ld sp,002ffh		;90ae	31 ff 02 	1 . . 
	ld de,01605h		;90b1	11 05 16 	. . . 
	inc bc			;90b4	03 	. 
	add hl,bc			;90b5	09 	. 
	ld (04f43h),hl		;90b6	22 43 4f 	" C O 
	ld c,l			;90b9	4d 	M 
	ld c,a			;90ba	4f 	O 
	jr nz,l9105h		;90bb	20 48 	  H 
	ld b,c			;90bd	41 	A 
	ld d,e			;90be	53 	S 
	jr nz,$+82		;90bf	20 50 	  P 
	ld c,a			;90c1	4f 	O 
	ld b,h			;90c2	44 	D 
l90c3h:
	ld c,c			;90c3	49 	I 
	ld b,h			;90c4	44 	D 
	ld c,a			;90c5	4f 	O 
	ld hl,00516h		;90c6	21 16 05 	! . . 
	add hl,bc			;90c9	09 	. 
	ld b,h			;90ca	44 	D 
	ld b,l			;90cb	45 	E 
	ld d,e			;90cc	53 	S 
	ld d,b			;90cd	50 	P 
	ld d,l			;90ce	55 	U 
	ld b,l			;90cf	45 	E 
	ld d,e			;90d0	53 	S 
	jr nz,l9117h		;90d1	20 44 	  D 
	ld b,l			;90d3	45 	E 
	jr nz,l912ah		;90d4	20 54 	  T 
	ld c,a			;90d6	4f 	O 
	ld b,h			;90d7	44 	D 
	ld c,a			;90d8	4f 	O 
	ld d,007h		;90d9	16 07 	. . 
	add hl,bc			;90db	09 	. 
	jr nz,l912ah		;90dc	20 4c 	  L 
	ld c,a			;90de	4f 	O 
	jr nz,l9134h		;90df	20 53 	  S 
	ld d,l			;90e1	55 	U 
	ld b,(hl)			;90e2	46 	F 
	ld d,d			;90e3	52 	R 
	ld c,c			;90e4	49 	I 
	ld b,h			;90e5	44 	D 
	ld c,a			;90e6	4f 	O 
	jr nz,l9109h		;90e7	20 20 	    
	ld hl,lef22h		;90e9	21 22 ef 	! " . 
	adc a,l			;90ec	8d 	. 
	adc a,h			;90ed	8c 	. 
	adc a,e			;90ee	8b 	. 
	jp p,lf4f5h		;90ef	f2 f5 f4 	. . . 
	jp p,lf2e1h		;90f2	f2 e1 f2 	. . . 
	ld a,l			;90f5	7d 	} 
	jr c,$+1		;90f6	38 ff 	8 . 
	ld (bc),a			;90f8	02 	. 
	ld d,003h		;90f9	16 03 	. . 
	ld a,(bc)			;90fb	0a 	. 
	ld de,02206h		;90fc	11 06 22 	. . " 
l90ffh:
	ld c,l			;90ff	4d 	M 
	ld b,l			;9100	45 	E 
	jr nz,$+82		;9101	20 50 	  P 
	ld c,c			;9103	49 	I 
	ld c,h			;9104	4c 	L 
l9105h:
	ld c,h			;9105	4c 	L 
	ld b,c			;9106	41 	A 
	ld d,d			;9107	52 	R 
	ld c,a			;9108	4f 	O 
l9109h:
	ld c,(hl)			;9109	4e 	N 
	ld (l8f8eh),hl		;910a	22 8e 8f 	" . . 
	adc a,l			;910d	8d 	. 
	rst 28h			;910e	ef 	. 
	ld a,l			;910f	7d 	} 
	jr c,$+1		;9110	38 ff 	8 . 
	ld (bc),a			;9112	02 	. 
	ld d,013h		;9113	16 13 	. . 
l9115h:
	ld c,07eh		;9115	0e 7e 	. ~ 
l9117h:
	inc sp			;9117	33 	3 
	rst 38h			;9118	ff 	. 
	ld (bc),a			;9119	02 	. 
	ld d,00eh		;911a	16 0e 	. . 
	ld a,(bc)			;911c	0a 	. 
	djnz $+4		;911d	10 02 	. . 
	ld (0494dh),hl		;911f	22 4d 49 	" M I 
	jr nz,l9115h		;9122	20 f1 	  . 
	ld c,b			;9124	48 	H 
	defb 0fdh,045h	;ld b,iyl		;9125	fd 45 	. E 
	or l			;9127	b5 	. 
	ld d,d			;9128	52 	R 
	or (hl)			;9129	b6 	. 
l912ah:
	ld c,a			;912a	4f 	O 
	cp b			;912b	b8 	. 
	ld b,l			;912c	45 	E 
	ld (lb1b3h),hl		;912d	22 b3 b1 	" . . 
	or 016h		;9130	f6 16 	. . 
	inc b			;9132	04 	. 
	ld a,(bc)			;9133	0a 	. 
l9134h:
	ld (02020h),hl		;9134	22 20 20 	"     
	ld d,e			;9137	53 	S 
	ld b,c			;9138	41 	A 
	ld b,e			;9139	43 	C 
	ld b,c			;913a	41 	A 
	ld c,l			;913b	4d 	M 
	ld b,l			;913c	45 	E 
	jr nz,l9183h		;913d	20 44 	  D 
	ld b,l			;913f	45 	E 
	jr nz,l9158h		;9140	20 16 	  . 
	ld b,00ah		;9142	06 0a 	. . 
	djnz l9148h		;9144	10 02 	. . 
	jr nz,l9189h		;9146	20 41 	  A 
l9148h:
	ld d,c			;9148	51 	Q 
	ld d,l			;9149	55 	U 
	ld c,c			;914a	49 	I 
	jr nz,l919dh		;914b	20 50 	  P 
	ld d,d			;914d	52 	R 
	ld c,a			;914e	4f 	O 
	ld c,(hl)			;914f	4e 	N 
	ld d,h			;9150	54 	T 
	ld c,a			;9151	4f 	O 
	jr nz,l9175h		;9152	20 21 	  ! 
	ld hl,lb322h		;9154	21 22 b3 	! " . 
	or l			;9157	b5 	. 
l9158h:
	jp p,lfafah		;9158	f2 fa fa 	. . . 
	pop af			;915b	f1 	. 
	ret p			;915c	f0 	. 
	ret p			;915d	f0 	. 
	ld a,l			;915e	7d 	} 
	jr c,$+1		;915f	38 ff 	8 . 
	ld (bc),a			;9161	02 	. 
	ld d,00eh		;9162	16 0e 	. . 
	ex af,af'			;9164	08 	. 
	ld (de),a			;9165	12 	. 
	ld bc,045a2h		;9166	01 a2 45 	. . E 
	add a,e			;9169	83 	. 
	ld c,(hl)			;916a	4e 	N 
	add a,a			;916b	87 	. 
	djnz l9170h		;916c	10 02 	. . 
	cp l			;916e	bd 	. 
	ld c,b			;916f	48 	H 
l9170h:
	add a,h			;9170	84 	. 
	ld c,a			;9171	4f 	O 
	djnz l9178h		;9172	10 04 	. . 
	adc a,c			;9174	89 	. 
l9175h:
	ld d,d			;9175	52 	R 
	add a,e			;9176	83 	. 
	ld b,c			;9177	41 	A 
l9178h:
	add a,h			;9178	84 	. 
	djnz l9181h		;9179	10 06 	. . 
	ld b,d			;917b	42 	B 
	add a,l			;917c	85 	. 
	ld d,l			;917d	55 	U 
	adc a,h			;917e	8c 	. 
	djnz l9186h		;917f	10 05 	. . 
l9181h:
	ld b,l			;9181	45 	E 
	xor h			;9182	ac 	. 
l9183h:
	ld c,(hl)			;9183	4e 	N 
	djnz l918ah		;9184	10 04 	. . 
l9186h:
	adc a,(hl)			;9186	8e 	. 
	ld b,c			;9187	41 	A 
	add a,l			;9188	85 	. 
l9189h:
	ld b,c			;9189	41 	A 
l918ah:
	adc a,(hl)			;918a	8e 	. 
	ld b,c			;918b	41 	A 
	jr nz,l91afh		;918c	20 21 	  ! 
	ld hl,0a021h		;918e	21 21 a0 	! ! . 
	and c			;9191	a1 	. 
	and d			;9192	a2 	. 
	and e			;9193	a3 	. 
l9194h:
	and h			;9194	a4 	. 
	and l			;9195	a5 	. 
	add a,b			;9196	80 	. 
	add a,c			;9197	81 	. 
l9198h:
	add a,d			;9198	82 	. 
	ld a,l			;9199	7d 	} 
	ex af,af'			;919a	08 	. 
	ret p			;919b	f0 	. 
l919ch:
	ld a,l			;919c	7d 	} 
l919dh:
	djnz $-13		;919d	10 f1 	. . 
	ld a,l			;919f	7d 	} 
l91a0h:
	jr l9194h		;91a0	18 f2 	. . 
	ld a,l			;91a2	7d 	} 
	jr nz,l9198h		;91a3	20 f3 	  . 
	ld a,l			;91a5	7d 	} 
	jr z,l919ch		;91a6	28 f4 	( . 
	ld a,l			;91a8	7d 	} 
	jr nc,l91a0h		;91a9	30 f5 	0 . 
	add a,(hl)			;91ab	86 	. 
l91ach:
	adc a,b			;91ac	88 	. 
	adc a,d			;91ad	8a 	. 
l91aeh:
	adc a,h			;91ae	8c 	. 
l91afh:
	adc a,(hl)			;91af	8e 	. 
	ld a,l			;91b0	7d 	} 
	sub h			;91b1	94 	. 
	rst 38h			;91b2	ff 	. 
	ld (bc),a			;91b3	02 	. 
	ld d,00eh		;91b4	16 0e 	. . 
	ld a,(bc)			;91b6	0a 	. 
	ld de,02005h		;91b7	11 05 20 	. .   
	ld b,h			;91ba	44 	D 
	ld b,l			;91bb	45 	E 
	ld d,(hl)			;91bc	56 	V 
	ld c,a			;91bd	4f 	O 
	ld d,d			;91be	52 	R 
	ld b,c			;91bf	41 	A 
	ld b,h			;91c0	44 	D 
	ld c,a			;91c1	4f 	O 
	jr nz,$+35		;91c2	20 21 	  ! 
	rst 28h			;91c4	ef 	. 
	call po,sub_f0e2h		;91c5	e4 e2 f0 	. . . 
	ld a,l			;91c8	7d 	} 
	jr c,$+1		;91c9	38 ff 	8 . 
	ld (bc),a			;91cb	02 	. 
	ld d,003h		;91cc	16 03 	. . 
	ex af,af'			;91ce	08 	. 
l91cfh:
	ld de,02105h		;91cf	11 05 21 	. . ! 
	jr nz,l9221h		;91d2	20 4d 	  M 
	ld b,l			;91d4	45 	E 
l91d5h:
	jr nz,l91f7h		;91d5	20 20 	    
l91d7h:
	ld c,b			;91d7	48 	H 
	ld b,c			;91d8	41 	A 
	ld c,(hl)			;91d9	4e 	N 
	jr nz,l91fch		;91da	20 20 	    
	ld b,e			;91dc	43 	C 
l91ddh:
	ld c,a			;91dd	4f 	O 
	ld c,l			;91de	4d 	M 
l91dfh:
	ld c,c			;91df	49 	I 
	ld b,h			;91e0	44 	D 
	ld c,a			;91e1	4f 	O 
	jr nz,$+35		;91e2	20 21 	  ! 
	jr nz,l91d5h		;91e4	20 ef 	  . 
	call po,sub_f0e2h		;91e6	e4 e2 f0 	. . . 
	ld a,l			;91e9	7d 	} 
	jr c,$+1		;91ea	38 ff 	8 . 
	ld (bc),a			;91ec	02 	. 
	ld d,00eh		;91ed	16 0e 	. . 
	ex af,af'			;91ef	08 	. 
	ld de,04806h		;91f0	11 06 48 	. . H 
	ld c,a			;91f3	4f 	O 
	ld d,d			;91f4	52 	R 
	ld c,l			;91f5	4d 	M 
	ld c,c			;91f6	49 	I 
l91f7h:
	ld b,a			;91f7	47 	G 
	ld b,c			;91f8	41 	A 
	jr nz,l923ch		;91f9	20 41 	  A 
	ld d,b			;91fb	50 	P 
l91fch:
	ld c,h			;91fc	4c 	L 
	ld b,c			;91fd	41 	A 
	ld d,e			;91fe	53 	S 
l91ffh:
	ld d,h			;91ff	54 	T 
	ld b,c			;9200	41 	A 
	ld b,h			;9201	44 	D 
	ld b,c			;9202	41 	A 
l9203h:
	ld hl,le48fh		;9203	21 8f e4 	! . . 
	adc a,a			;9206	8f 	. 
l9207h:
	rst 20h			;9207	e7 	. 
	adc a,a			;9208	8f 	. 
	jp pe,led8fh		;9209	ea 8f ed 	. . . 
l920ch:
	adc a,a			;920c	8f 	. 
	ld a,l			;920d	7d 	} 
	jr c,$+1		;920e	38 ff 	8 . 
	ld (bc),a			;9210	02 	. 
	ld d,002h		;9211	16 02 	. . 
l9213h:
	ld (bc),a			;9213	02 	. 
	djnz l9216h		;9214	10 00 	. . 
l9216h:
	jr nz,$-73		;9216	20 b5 	  . 
	jr nz,l91cfh		;9218	20 b5 	  . 
	jr nz,l91ach		;921a	20 90 	  . 
	jr nz,l91aeh		;921c	20 90 	  . 
	ld c,l			;921e	4d 	M 
	sub l			;921f	95 	. 
	ld d,l			;9220	55 	U 
l9221h:
	sub l			;9221	95 	. 
	ld e,c			;9222	59 	Y 
	cp c			;9223	b9 	. 
	jr nz,l91dfh		;9224	20 b9 	  . 
	jr nz,l91ddh		;9226	20 b5 	  . 
	ld b,d			;9228	42 	B 
	or l			;9229	b5 	. 
	ld c,c			;922a	49 	I 
	cp c			;922b	b9 	. 
	ld b,l			;922c	45 	E 
	cp c			;922d	b9 	. 
	ld c,(hl)			;922e	4e 	N 
	sub l			;922f	95 	. 
	jr nz,$-105		;9230	20 95 	  . 
	ld d,004h		;9232	16 04 	. . 
	ex af,af'			;9234	08 	. 
	ld de,02002h		;9235	11 02 20 	. .   
l9238h:
	sbc a,c			;9238	99 	. 
	ld d,004h		;9239	16 04 	. . 
	ld a,(bc)			;923b	0a 	. 
l923ch:
	jr nz,l91d7h		;923c	20 99 	  . 
	ld d,004h		;923e	16 04 	. . 
	inc c			;9240	0c 	. 
	jr nz,l91ffh		;9241	20 bc 	  . 
l9243h:
	ld d,004h		;9243	16 04 	. . 
	dec c			;9245	0d 	. 
	jr nz,l9203h		;9246	20 bb 	  . 
	ld d,004h		;9248	16 04 	. . 
	ld c,020h		;924a	0e 20 	.   
l924ch:
	cp c			;924c	b9 	. 
	ld d,005h		;924d	16 05 	. . 
	ex af,af'			;924f	08 	. 
	jr nz,$-69		;9250	20 b9 	  . 
	ld d,006h		;9252	16 06 	. . 
	ex af,af'			;9254	08 	. 
l9255h:
	jr nz,l9213h		;9255	20 bc 	  . 
	ld d,006h		;9257	16 06 	. . 
	djnz $+34		;9259	10 20 	.   
	cp h			;925b	bc 	. 
	ld d,005h		;925c	16 05 	. . 
	inc d			;925e	14 	. 
	jr nz,$-101		;925f	20 99 	  . 
l9261h:
	ld d,006h		;9261	16 06 	. . 
	inc d			;9263	14 	. 
	jr nz,l91ffh		;9264	20 99 	  . 
	ld d,004h		;9266	16 04 	. . 
	dec d			;9268	15 	. 
l9269h:
	jr nz,l9207h		;9269	20 9c 	  . 
	ld d,004h		;926b	16 04 	. . 
l926dh:
	ld (de),a			;926d	12 	. 
l926eh:
	jr nz,l920ch		;926e	20 9c 	  . 
	ld d,005h		;9270	16 05 	. . 
	ld (de),a			;9272	12 	. 
l9273h:
	jr nz,l9269h		;9273	20 f4 	  . 
	ld d,008h		;9275	16 08 	. . 
	inc c			;9277	0c 	. 
	jr nz,l926eh		;9278	20 f4 	  . 
	ld d,006h		;927a	16 06 	. . 
	ld a,(bc)			;927c	0a 	. 
	jr nz,l9238h		;927d	20 b9 	  . 
l927fh:
	ld d,006h		;927f	16 06 	. . 
	dec c			;9281	0d 	. 
	jr nz,$-69		;9282	20 b9 	  . 
	ld d,008h		;9284	16 08 	. . 
	ld d,020h		;9286	16 20 	.   
	sub h			;9288	94 	. 
	ld d,008h		;9289	16 08 	. . 
l928bh:
	djnz $+34		;928b	10 20 	.   
	sub h			;928d	94 	. 
	ld d,004h		;928e	16 04 	. . 
	djnz $+34		;9290	10 20 	.   
	sbc a,c			;9292	99 	. 
	ld d,007h		;9293	16 07 	. . 
	ld d,020h		;9295	16 20 	.   
	sbc a,c			;9297	99 	. 
	ld d,008h		;9298	16 08 	. . 
l929ah:
	inc d			;929a	14 	. 
	jr nz,l929ah		;929b	20 fd 	  . 
	ld d,005h		;929d	16 05 	. . 
l929fh:
	ld a,(bc)			;929f	0a 	. 
l92a0h:
	jr nz,l929fh		;92a0	20 fd 	  . 
	ld d,008h		;92a2	16 08 	. . 
	ex af,af'			;92a4	08 	. 
l92a5h:
	jr nz,$-114		;92a5	20 8c 	  . 
	ld d,007h		;92a7	16 07 	. . 
	djnz $+34		;92a9	10 20 	.   
	adc a,e			;92ab	8b 	. 
	ld d,004h		;92ac	16 04 	. . 
	ld d,020h		;92ae	16 20 	.   
	adc a,d			;92b0	8a 	. 
	ld d,005h		;92b1	16 05 	. . 
	inc c			;92b3	0c 	. 
	jr nz,$-117		;92b4	20 89 	  . 
	ld d,006h		;92b6	16 06 	. . 
	add hl,bc			;92b8	09 	. 
	jr nz,l9243h		;92b9	20 88 	  . 
	ld d,005h		;92bb	16 05 	. . 
	ld d,020h		;92bd	16 20 	.   
	add a,(hl)			;92bf	86 	. 
l92c0h:
	ld d,008h		;92c0	16 08 	. . 
	ld c,020h		;92c2	0e 20 	.   
	add a,h			;92c4	84 	. 
	ld d,007h		;92c5	16 07 	. . 
	ld a,(bc)			;92c7	0a 	. 
	jr nz,l924ch		;92c8	20 82 	  . 
	ld d,006h		;92ca	16 06 	. . 
	ld d,020h		;92cc	16 20 	.   
	add a,b			;92ce	80 	. 
	ld d,007h		;92cf	16 07 	. . 
	inc c			;92d1	0c 	. 
	jr nz,l9255h		;92d2	20 81 	  . 
	ld d,005h		;92d4	16 05 	. . 
	djnz $+34		;92d6	10 20 	.   
	add a,d			;92d8	82 	. 
	ld d,004h		;92d9	16 04 	. . 
	inc c			;92db	0c 	. 
	jr nz,l9261h		;92dc	20 83 	  . 
	ld d,008h		;92de	16 08 	. . 
	inc d			;92e0	14 	. 
	jr nz,$-122		;92e1	20 84 	  . 
	ld d,007h		;92e3	16 07 	. . 
	ex af,af'			;92e5	08 	. 
	jr nz,l926dh		;92e6	20 85 	  . 
	ld d,008h		;92e8	16 08 	. . 
	dec c			;92ea	0d 	. 
	jr nz,l9273h		;92eb	20 86 	  . 
	ld d,008h		;92ed	16 08 	. . 
	dec d			;92ef	15 	. 
	jr nz,$-119		;92f0	20 87 	  . 
	ld d,004h		;92f2	16 04 	. . 
	inc d			;92f4	14 	. 
	jr nz,l927fh		;92f5	20 88 	  . 
	ld d,006h		;92f7	16 06 	. . 
	inc c			;92f9	0c 	. 
	jr nz,$-117		;92fa	20 89 	  . 
	ld d,008h		;92fc	16 08 	. . 
	ld a,(bc)			;92fe	0a 	. 
	jr nz,l928bh		;92ff	20 8a 	  . 
	ld d,004h		;9301	16 04 	. . 
	ld de,l8b20h		;9303	11 20 8b 	.   . 
	ld d,007h		;9306	16 07 	. . 
	inc d			;9308	14 	. 
	jr nz,l928bh		;9309	20 80 	  . 
	add a,d			;930b	82 	. 
	add a,h			;930c	84 	. 
	ld de,01606h		;930d	11 06 16 	. . . 
	ld a,(bc)			;9310	0a 	. 
	ld (bc),a			;9311	02 	. 
	jr nz,l929ah		;9312	20 86 	  . 
	ld d,b			;9314	50 	P 
	adc a,b			;9315	88 	. 
	ld c,a			;9316	4f 	O 
	adc a,d			;9317	8a 	. 
	ld d,d			;9318	52 	R 
	add a,c			;9319	81 	. 
	jr nz,l92a0h		;931a	20 84 	  . 
	ld b,(hl)			;931c	46 	F 
	add a,a			;931d	87 	. 
	ld c,c			;931e	49 	I 
	adc a,d			;931f	8a 	. 
	ld c,(hl)			;9320	4e 	N 
	adc a,l			;9321	8d 	. 
	jr nz,l92a5h		;9322	20 81 	  . 
	ld b,c			;9324	41 	A 
l9325h:
	add a,e			;9325	83 	. 
	ld b,e			;9326	43 	C 
	add a,l			;9327	85 	. 
	ld b,c			;9328	41 	A 
	add a,a			;9329	87 	. 
	ld b,d			;932a	42 	B 
	adc a,c			;932b	89 	. 
	ld b,c			;932c	41 	A 
	adc a,e			;932d	8b 	. 
	ld d,e			;932e	53 	S 
	add a,d			;932f	82 	. 
	ld d,h			;9330	54 	T 
	add a,l			;9331	85 	. 
	ld b,l			;9332	45 	E 
	adc a,b			;9333	88 	. 
	jr nz,$-115		;9334	20 8b 	  . 
	ld d,h			;9336	54 	T 
	adc a,(hl)			;9337	8e 	. 
	ld d,l			;9338	55 	U 
	add a,d			;9339	82 	. 
	jr nz,l92c0h		;933a	20 84 	  . 
	ld c,l			;933c	4d 	M 
	add a,(hl)			;933d	86 	. 
	ld c,c			;933e	49 	I 
	adc a,b			;933f	88 	. 
	ld d,e			;9340	53 	S 
	adc a,d			;9341	8a 	. 
	ld c,c			;9342	49 	I 
	adc a,h			;9343	8c 	. 
	ld c,a			;9344	4f 	O 
	add a,e			;9345	83 	. 
	ld c,(hl)			;9346	4e 	N 
	add a,(hl)			;9347	86 	. 
	jr nz,$-117		;9348	20 89 	  . 
	ld hl,l8e8ch		;934a	21 8c 8e 	! . . 
	ld d,00bh		;934d	16 0b 	. . 
	ld (bc),a			;934f	02 	. 
	add a,e			;9350	83 	. 
	ld d,h			;9351	54 	T 
	add a,l			;9352	85 	. 
	ld d,l			;9353	55 	U 
	add a,a			;9354	87 	. 
	ld d,e			;9355	53 	S 
	adc a,c			;9356	89 	. 
	jr nz,$-115		;9357	20 8b 	  . 
	ld c,(hl)			;9359	4e 	N 
	adc a,l			;935a	8d 	. 
	ld d,l			;935b	55 	U 
	add a,h			;935c	84 	. 
	ld b,l			;935d	45 	E 
	add a,a			;935e	87 	. 
	ld d,(hl)			;935f	56 	V 
	adc a,d			;9360	8a 	. 
	ld c,a			;9361	4f 	O 
	adc a,l			;9362	8d 	. 
	ld d,e			;9363	53 	S 
	add a,b			;9364	80 	. 
	jr nz,$-126		;9365	20 80 	  . 
	ld b,c			;9367	41 	A 
	add a,b			;9368	80 	. 
	ld c,l			;9369	4d 	M 
	add a,e			;936a	83 	. 
	ld c,c			;936b	49 	I 
	add a,l			;936c	85 	. 
	ld b,a			;936d	47 	G 
	add a,a			;936e	87 	. 
	ld c,a			;936f	4f 	O 
	adc a,c			;9370	89 	. 
	ld d,e			;9371	53 	S 
	adc a,e			;9372	8b 	. 
	jr nz,$-113		;9373	20 8d 	  . 
	ld d,c			;9375	51 	Q 
	add a,h			;9376	84 	. 
	ld d,l			;9377	55 	U 
	add a,a			;9378	87 	. 
	ld c,c			;9379	49 	I 
	adc a,d			;937a	8a 	. 
	ld b,l			;937b	45 	E 
	adc a,l			;937c	8d 	. 
	ld d,d			;937d	52 	R 
	add a,h			;937e	84 	. 
	ld b,l			;937f	45 	E 
	add a,l			;9380	85 	. 
	ld c,(hl)			;9381	4e 	N 
	add a,(hl)			;9382	86 	. 
	ld d,00ch		;9383	16 0c 	. . 
	ld (bc),a			;9385	02 	. 
	ld d,00ch		;9386	16 0c 	. . 
	ld (bc),a			;9388	02 	. 
	ld b,h			;9389	44 	D 
	ld b,c			;938a	41 	A 
	ld d,d			;938b	52 	R 
	ld d,h			;938c	54 	T 
	ld b,l			;938d	45 	E 
	jr nz,l93dch		;938e	20 4c 	  L 
	ld b,c			;9390	41 	A 
	ld d,e			;9391	53 	S 
	jr nz,l93dbh		;9392	20 47 	  G 
	ld d,d			;9394	52 	R 
	adc a,l			;9395	8d 	. 
	ld b,c			;9396	41 	A 
	ld b,e			;9397	43 	C 
	ld c,c			;9398	49 	I 
	ld b,c			;9399	41 	A 
	ld d,e			;939a	53 	S 
	jr nz,l9325h		;939b	20 88 	  . 
	ld d,b			;939d	50 	P 
	ld c,a			;939e	4f 	O 
	ld d,d			;939f	52 	R 
	jr nz,l93f6h		;93a0	20 54 	  T 
	add a,b			;93a2	80 	. 
	ld c,a			;93a3	4f 	O 
	ld b,h			;93a4	44 	D 
	ld c,a			;93a5	4f 	O 
	ld d,00dh		;93a6	16 0d 	. . 
	ld (bc),a			;93a8	02 	. 
	jr nz,l93cbh		;93a9	20 20 	    
	jr nz,l93cdh		;93ab	20 20 	    
	jr nz,l93cfh		;93ad	20 20 	    
	add a,l			;93af	85 	. 
	adc a,b			;93b0	88 	. 
	adc a,e			;93b1	8b 	. 
	adc a,(hl)			;93b2	8e 	. 
	xor 0eeh		;93b3	ee ee 	. . 
	xor 0adh		;93b5	ee ad 	. . 
	sbc a,h			;93b7	9c 	. 
	adc a,e			;93b8	8b 	. 
	rst 38h			;93b9	ff 	. 
	ld (bc),a			;93ba	02 	. 
	ld (bc),a			;93bb	02 	. 
	ld (bc),a			;93bc	02 	. 
	ld (bc),a			;93bd	02 	. 
	ld (bc),a			;93be	02 	. 
	ld (bc),a			;93bf	02 	. 
	ld (bc),a			;93c0	02 	. 
	ld (bc),a			;93c1	02 	. 
	ld (bc),a			;93c2	02 	. 
	ld (bc),a			;93c3	02 	. 
	ld (bc),a			;93c4	02 	. 
	ld (bc),a			;93c5	02 	. 
	ld (bc),a			;93c6	02 	. 
	ld (bc),a			;93c7	02 	. 
	ld (bc),a			;93c8	02 	. 
	ld (bc),a			;93c9	02 	. 
	ld (bc),a			;93ca	02 	. 
l93cbh:
	ld (bc),a			;93cb	02 	. 
	ld (bc),a			;93cc	02 	. 
l93cdh:
	ld (bc),a			;93cd	02 	. 
	ld (bc),a			;93ce	02 	. 
l93cfh:
	ld (bc),a			;93cf	02 	. 
	ld (bc),a			;93d0	02 	. 
	ld (bc),a			;93d1	02 	. 
	ld (bc),a			;93d2	02 	. 
	ld (bc),a			;93d3	02 	. 
	ld (bc),a			;93d4	02 	. 
	ld (bc),a			;93d5	02 	. 
	ld (bc),a			;93d6	02 	. 
	ld (bc),a			;93d7	02 	. 
	ld (bc),a			;93d8	02 	. 
	ld (bc),a			;93d9	02 	. 
	ld (bc),a			;93da	02 	. 
l93dbh:
	ld (bc),a			;93db	02 	. 
l93dch:
	ld (bc),a			;93dc	02 	. 
	ld (bc),a			;93dd	02 	. 
	ld (bc),a			;93de	02 	. 
	ld (bc),a			;93df	02 	. 
	ld (bc),a			;93e0	02 	. 
	ld (bc),a			;93e1	02 	. 
	ld (bc),a			;93e2	02 	. 
	ld (bc),a			;93e3	02 	. 
	ld (bc),a			;93e4	02 	. 
	ld (bc),a			;93e5	02 	. 
	ld (bc),a			;93e6	02 	. 
	ld (bc),a			;93e7	02 	. 
	ld (bc),a			;93e8	02 	. 
	ld (bc),a			;93e9	02 	. 
	ld (bc),a			;93ea	02 	. 
	ld (bc),a			;93eb	02 	. 
	ld (bc),a			;93ec	02 	. 
	ld (bc),a			;93ed	02 	. 
	ld (bc),a			;93ee	02 	. 
	ld (bc),a			;93ef	02 	. 
	ld (bc),a			;93f0	02 	. 
	ld (bc),a			;93f1	02 	. 
	ld (bc),a			;93f2	02 	. 
	ld (bc),a			;93f3	02 	. 
	ld (bc),a			;93f4	02 	. 
	ld (bc),a			;93f5	02 	. 
l93f6h:
	ld (bc),a			;93f6	02 	. 
	ld (bc),a			;93f7	02 	. 
	ld (bc),a			;93f8	02 	. 
	ld (bc),a			;93f9	02 	. 
	ld (bc),a			;93fa	02 	. 
	ld (bc),a			;93fb	02 	. 
	ld (bc),a			;93fc	02 	. 
	ld (bc),a			;93fd	02 	. 
	ld (bc),a			;93fe	02 	. 
	ld (bc),a			;93ff	02 	. 
	ld (bc),a			;9400	02 	. 
	ld (bc),a			;9401	02 	. 
	ld (bc),a			;9402	02 	. 
	ld (bc),a			;9403	02 	. 
	ld (bc),a			;9404	02 	. 
	ld (bc),a			;9405	02 	. 
	ld (bc),a			;9406	02 	. 
	ld (bc),a			;9407	02 	. 
	ld (bc),a			;9408	02 	. 
	ld (bc),a			;9409	02 	. 
	ld (bc),a			;940a	02 	. 
	ld (bc),a			;940b	02 	. 
	ld (bc),a			;940c	02 	. 
	ld (bc),a			;940d	02 	. 
	ld (bc),a			;940e	02 	. 
	ld (bc),a			;940f	02 	. 
	ld (bc),a			;9410	02 	. 
	ld (bc),a			;9411	02 	. 
	ld (bc),a			;9412	02 	. 
	ld (bc),a			;9413	02 	. 
	ld (bc),a			;9414	02 	. 
	ld (bc),a			;9415	02 	. 
	ld (bc),a			;9416	02 	. 
	ld (bc),a			;9417	02 	. 
	ld (bc),a			;9418	02 	. 
	ld (bc),a			;9419	02 	. 
	ld (bc),a			;941a	02 	. 
	ld (bc),a			;941b	02 	. 
	ld (bc),a			;941c	02 	. 
	ld (bc),a			;941d	02 	. 
	ld (bc),a			;941e	02 	. 
	ld (bc),a			;941f	02 	. 
	ld (bc),a			;9420	02 	. 
	ld (bc),a			;9421	02 	. 
	ld (bc),a			;9422	02 	. 
	ld (bc),a			;9423	02 	. 
	ld (bc),a			;9424	02 	. 
	ld (bc),a			;9425	02 	. 
	ld (bc),a			;9426	02 	. 
	ld (bc),a			;9427	02 	. 
	ld (bc),a			;9428	02 	. 
	ld (bc),a			;9429	02 	. 
	ld (bc),a			;942a	02 	. 
	ld (bc),a			;942b	02 	. 
	ld (bc),a			;942c	02 	. 
	ld (bc),a			;942d	02 	. 
	ld (bc),a			;942e	02 	. 
	ld (bc),a			;942f	02 	. 
	ld (bc),a			;9430	02 	. 
	ld (bc),a			;9431	02 	. 
	ld (bc),a			;9432	02 	. 
	ld (bc),a			;9433	02 	. 
	ld (bc),a			;9434	02 	. 
	ld (bc),a			;9435	02 	. 
	ld (bc),a			;9436	02 	. 
	ld (bc),a			;9437	02 	. 
	ld (bc),a			;9438	02 	. 
	ld (bc),a			;9439	02 	. 
	ld (bc),a			;943a	02 	. 
	ld (bc),a			;943b	02 	. 
	ld (bc),a			;943c	02 	. 
	ld (bc),a			;943d	02 	. 
	ld (bc),a			;943e	02 	. 
	ld (bc),a			;943f	02 	. 
	ld (bc),a			;9440	02 	. 
	ld (bc),a			;9441	02 	. 
	ld (bc),a			;9442	02 	. 
	ld (bc),a			;9443	02 	. 
	ld (bc),a			;9444	02 	. 
	ld (bc),a			;9445	02 	. 
	ld (bc),a			;9446	02 	. 
	ld (bc),a			;9447	02 	. 
	ld (bc),a			;9448	02 	. 
	ld (bc),a			;9449	02 	. 
	ld (bc),a			;944a	02 	. 
	ld (bc),a			;944b	02 	. 
	ld (bc),a			;944c	02 	. 
	ld (bc),a			;944d	02 	. 
	ld (bc),a			;944e	02 	. 
	ld (bc),a			;944f	02 	. 
	ld (bc),a			;9450	02 	. 
	ld (bc),a			;9451	02 	. 
	ld (bc),a			;9452	02 	. 
	ld (bc),a			;9453	02 	. 
	ld (bc),a			;9454	02 	. 
	ld (bc),a			;9455	02 	. 
	ld (bc),a			;9456	02 	. 
	ld (bc),a			;9457	02 	. 
	ld (bc),a			;9458	02 	. 
	ld (bc),a			;9459	02 	. 
	ld (bc),a			;945a	02 	. 
	ld (bc),a			;945b	02 	. 
	ld (bc),a			;945c	02 	. 
	ld (bc),a			;945d	02 	. 
	ld (bc),a			;945e	02 	. 
	ld (bc),a			;945f	02 	. 
	ld (bc),a			;9460	02 	. 
	ld (bc),a			;9461	02 	. 
	ld (bc),a			;9462	02 	. 
	ld (bc),a			;9463	02 	. 
	ld (bc),a			;9464	02 	. 
	ld (bc),a			;9465	02 	. 
	ld (bc),a			;9466	02 	. 
	ld (bc),a			;9467	02 	. 
	ld (bc),a			;9468	02 	. 
	ld (bc),a			;9469	02 	. 
	ld (bc),a			;946a	02 	. 
	ld (bc),a			;946b	02 	. 
	ld (bc),a			;946c	02 	. 
	ld (bc),a			;946d	02 	. 
	ld (bc),a			;946e	02 	. 
	ld (bc),a			;946f	02 	. 
	ld (bc),a			;9470	02 	. 
	ld (bc),a			;9471	02 	. 
	ld (bc),a			;9472	02 	. 
	ld (bc),a			;9473	02 	. 
	ld (bc),a			;9474	02 	. 
	ld (bc),a			;9475	02 	. 
	ld (bc),a			;9476	02 	. 
	ld (bc),a			;9477	02 	. 
	ld (bc),a			;9478	02 	. 
	ld (bc),a			;9479	02 	. 
	ld (bc),a			;947a	02 	. 
	ld (bc),a			;947b	02 	. 
	ld (bc),a			;947c	02 	. 
	ld (bc),a			;947d	02 	. 
	ld (bc),a			;947e	02 	. 
	ld (bc),a			;947f	02 	. 
	ld (bc),a			;9480	02 	. 
	ld (bc),a			;9481	02 	. 
	ld (bc),a			;9482	02 	. 
	ld (bc),a			;9483	02 	. 
	ld (bc),a			;9484	02 	. 
	ld (bc),a			;9485	02 	. 
	ld (bc),a			;9486	02 	. 
	ld (bc),a			;9487	02 	. 
	ld (bc),a			;9488	02 	. 
	ld (bc),a			;9489	02 	. 
	ld (bc),a			;948a	02 	. 
	ld (bc),a			;948b	02 	. 
	ld (bc),a			;948c	02 	. 
	ld (bc),a			;948d	02 	. 
	ld (bc),a			;948e	02 	. 
	ld (bc),a			;948f	02 	. 
	ld (bc),a			;9490	02 	. 
	ld (bc),a			;9491	02 	. 
	ld (bc),a			;9492	02 	. 
	ld (bc),a			;9493	02 	. 
	ld (bc),a			;9494	02 	. 
	ld (bc),a			;9495	02 	. 
	ld (bc),a			;9496	02 	. 
	ld (bc),a			;9497	02 	. 
	ld (bc),a			;9498	02 	. 
	ld (bc),a			;9499	02 	. 
	ld (bc),a			;949a	02 	. 
	ld (bc),a			;949b	02 	. 
	ld (bc),a			;949c	02 	. 
	ld (bc),a			;949d	02 	. 
	ld (bc),a			;949e	02 	. 
	ld (bc),a			;949f	02 	. 
	ld (bc),a			;94a0	02 	. 
	ld (bc),a			;94a1	02 	. 
	ld (bc),a			;94a2	02 	. 
	ld (bc),a			;94a3	02 	. 
	ld (bc),a			;94a4	02 	. 
	ld (bc),a			;94a5	02 	. 
	ld (bc),a			;94a6	02 	. 
	ld (bc),a			;94a7	02 	. 
	ld (bc),a			;94a8	02 	. 
	ld (bc),a			;94a9	02 	. 
	ld (bc),a			;94aa	02 	. 
	ld (bc),a			;94ab	02 	. 
	ld (bc),a			;94ac	02 	. 
	ld (bc),a			;94ad	02 	. 
	ld (bc),a			;94ae	02 	. 
	ld (bc),a			;94af	02 	. 
	ld (bc),a			;94b0	02 	. 
	ld (bc),a			;94b1	02 	. 
	ld (bc),a			;94b2	02 	. 
	ld (bc),a			;94b3	02 	. 
	ld (bc),a			;94b4	02 	. 
	ld (bc),a			;94b5	02 	. 
	ld (bc),a			;94b6	02 	. 
	ld (bc),a			;94b7	02 	. 
	ld (bc),a			;94b8	02 	. 
	ld (bc),a			;94b9	02 	. 
	ld (bc),a			;94ba	02 	. 
	ld (bc),a			;94bb	02 	. 
	ld (bc),a			;94bc	02 	. 
	ld (bc),a			;94bd	02 	. 
	ld (bc),a			;94be	02 	. 
	ld (bc),a			;94bf	02 	. 
	ld (bc),a			;94c0	02 	. 
	ld (bc),a			;94c1	02 	. 
	ld (bc),a			;94c2	02 	. 
	ld (bc),a			;94c3	02 	. 
	ld (bc),a			;94c4	02 	. 
	ld (bc),a			;94c5	02 	. 
	ld (bc),a			;94c6	02 	. 
	ld (bc),a			;94c7	02 	. 
	ld (bc),a			;94c8	02 	. 
	ld (bc),a			;94c9	02 	. 
	ld (bc),a			;94ca	02 	. 
	ld (bc),a			;94cb	02 	. 
	ld (bc),a			;94cc	02 	. 
	ld (bc),a			;94cd	02 	. 
	ld (bc),a			;94ce	02 	. 
	ld (bc),a			;94cf	02 	. 
	ld (bc),a			;94d0	02 	. 
	ld (bc),a			;94d1	02 	. 
	ld (bc),a			;94d2	02 	. 
	ld (bc),a			;94d3	02 	. 
	ld (bc),a			;94d4	02 	. 
	ld (bc),a			;94d5	02 	. 
	ld (bc),a			;94d6	02 	. 
	ld (bc),a			;94d7	02 	. 
	ld (bc),a			;94d8	02 	. 
	ld (bc),a			;94d9	02 	. 
	ld (bc),a			;94da	02 	. 
	ld (bc),a			;94db	02 	. 
	ld (bc),a			;94dc	02 	. 
	ld (bc),a			;94dd	02 	. 
	ld (bc),a			;94de	02 	. 
	ld (bc),a			;94df	02 	. 
	ld (bc),a			;94e0	02 	. 
	ld (bc),a			;94e1	02 	. 
	ld (bc),a			;94e2	02 	. 
	ld (bc),a			;94e3	02 	. 
	ld (bc),a			;94e4	02 	. 
	ld (bc),a			;94e5	02 	. 
	ld (bc),a			;94e6	02 	. 
	ld (bc),a			;94e7	02 	. 
	ld (bc),a			;94e8	02 	. 
	ld (bc),a			;94e9	02 	. 
	ld (bc),a			;94ea	02 	. 
	ld (bc),a			;94eb	02 	. 
	ld (bc),a			;94ec	02 	. 
	ld (bc),a			;94ed	02 	. 
	ld (bc),a			;94ee	02 	. 
	ld (bc),a			;94ef	02 	. 
	ld (bc),a			;94f0	02 	. 
	ld (bc),a			;94f1	02 	. 
	ld (bc),a			;94f2	02 	. 
	ld (bc),a			;94f3	02 	. 
	ld (bc),a			;94f4	02 	. 
	ld (bc),a			;94f5	02 	. 
	ld (bc),a			;94f6	02 	. 
	ld (bc),a			;94f7	02 	. 
	ld (bc),a			;94f8	02 	. 
	ld (bc),a			;94f9	02 	. 
	ld (bc),a			;94fa	02 	. 
	ld (bc),a			;94fb	02 	. 
	ld (bc),a			;94fc	02 	. 
	ld (bc),a			;94fd	02 	. 
	ld (bc),a			;94fe	02 	. 
	ld (bc),a			;94ff	02 	. 
	ld (bc),a			;9500	02 	. 
	ld (bc),a			;9501	02 	. 
	ld (bc),a			;9502	02 	. 
	ld (bc),a			;9503	02 	. 
	ld (bc),a			;9504	02 	. 
	ld (bc),a			;9505	02 	. 
	ld (bc),a			;9506	02 	. 
	ld (bc),a			;9507	02 	. 
	ld (bc),a			;9508	02 	. 
	ld (bc),a			;9509	02 	. 
	ld (bc),a			;950a	02 	. 
	ld (bc),a			;950b	02 	. 
	ld (bc),a			;950c	02 	. 
	ld (bc),a			;950d	02 	. 
	ld (bc),a			;950e	02 	. 
	ld (bc),a			;950f	02 	. 
	ld (bc),a			;9510	02 	. 
	ld (bc),a			;9511	02 	. 
	ld (bc),a			;9512	02 	. 
	ld (bc),a			;9513	02 	. 
	ld (bc),a			;9514	02 	. 
	ld (bc),a			;9515	02 	. 
	ld (bc),a			;9516	02 	. 
	ld (bc),a			;9517	02 	. 
	ld (bc),a			;9518	02 	. 
	ld (bc),a			;9519	02 	. 
	ld (bc),a			;951a	02 	. 
	ld (bc),a			;951b	02 	. 
	ld (bc),a			;951c	02 	. 
	ld (bc),a			;951d	02 	. 
	ld (bc),a			;951e	02 	. 
	ld (bc),a			;951f	02 	. 
	ld (bc),a			;9520	02 	. 
	ld (bc),a			;9521	02 	. 
	ld (bc),a			;9522	02 	. 
	ld (bc),a			;9523	02 	. 
	ld (bc),a			;9524	02 	. 
	ld (bc),a			;9525	02 	. 
	ld (bc),a			;9526	02 	. 
	ld (bc),a			;9527	02 	. 
	ld (bc),a			;9528	02 	. 
	ld (bc),a			;9529	02 	. 
	ld (bc),a			;952a	02 	. 
	ld (bc),a			;952b	02 	. 
	ld (bc),a			;952c	02 	. 
	ld (bc),a			;952d	02 	. 
	ld (bc),a			;952e	02 	. 
	ld (bc),a			;952f	02 	. 
	ld (bc),a			;9530	02 	. 
	ld (bc),a			;9531	02 	. 
	ld (bc),a			;9532	02 	. 
	ld (bc),a			;9533	02 	. 
	ld (bc),a			;9534	02 	. 
	ld (bc),a			;9535	02 	. 
	ld (bc),a			;9536	02 	. 
	ld (bc),a			;9537	02 	. 
	ld (bc),a			;9538	02 	. 
	ld (bc),a			;9539	02 	. 
	ld (bc),a			;953a	02 	. 
	ld (bc),a			;953b	02 	. 
	ld (bc),a			;953c	02 	. 
	ld (bc),a			;953d	02 	. 
	ld (bc),a			;953e	02 	. 
	ld (bc),a			;953f	02 	. 
	ld (bc),a			;9540	02 	. 
	ld (bc),a			;9541	02 	. 
	ld (bc),a			;9542	02 	. 
	ld (bc),a			;9543	02 	. 
	ld (bc),a			;9544	02 	. 
	ld (bc),a			;9545	02 	. 
	ld (bc),a			;9546	02 	. 
	ld (bc),a			;9547	02 	. 
	ld (bc),a			;9548	02 	. 
	ld (bc),a			;9549	02 	. 
	ld (bc),a			;954a	02 	. 
	ld (bc),a			;954b	02 	. 
	ld (bc),a			;954c	02 	. 
	ld (bc),a			;954d	02 	. 
	ld (bc),a			;954e	02 	. 
	ld (bc),a			;954f	02 	. 
	ld (bc),a			;9550	02 	. 
	ld (bc),a			;9551	02 	. 
	ld (bc),a			;9552	02 	. 
	ld (bc),a			;9553	02 	. 
	ld (bc),a			;9554	02 	. 
	ld (bc),a			;9555	02 	. 
	ld (bc),a			;9556	02 	. 
	ld (bc),a			;9557	02 	. 
	ld (bc),a			;9558	02 	. 
	ld (bc),a			;9559	02 	. 
	ld (bc),a			;955a	02 	. 
	ld (bc),a			;955b	02 	. 
	ld (bc),a			;955c	02 	. 
	ld (bc),a			;955d	02 	. 
	ld (bc),a			;955e	02 	. 
	ld (bc),a			;955f	02 	. 
	ld (bc),a			;9560	02 	. 
	ld (bc),a			;9561	02 	. 
	ld (bc),a			;9562	02 	. 
	ld (bc),a			;9563	02 	. 
	ld (bc),a			;9564	02 	. 
	ld (bc),a			;9565	02 	. 
	ld (bc),a			;9566	02 	. 
	ld (bc),a			;9567	02 	. 
	ld (bc),a			;9568	02 	. 
	ld (bc),a			;9569	02 	. 
	ld (bc),a			;956a	02 	. 
	ld (bc),a			;956b	02 	. 
	ld (bc),a			;956c	02 	. 
	ld (bc),a			;956d	02 	. 
	ld (bc),a			;956e	02 	. 
	ld (bc),a			;956f	02 	. 
	ld (bc),a			;9570	02 	. 
	ld (bc),a			;9571	02 	. 
	ld (bc),a			;9572	02 	. 
	ld (bc),a			;9573	02 	. 
	ld (bc),a			;9574	02 	. 
	ld (bc),a			;9575	02 	. 
	ld (bc),a			;9576	02 	. 
	ld (bc),a			;9577	02 	. 
	ld (bc),a			;9578	02 	. 
	ld (bc),a			;9579	02 	. 
	ld (bc),a			;957a	02 	. 
	ld (bc),a			;957b	02 	. 
	ld (bc),a			;957c	02 	. 
	ld (bc),a			;957d	02 	. 
	ld (bc),a			;957e	02 	. 
	ld (bc),a			;957f	02 	. 
	ld (bc),a			;9580	02 	. 
	ld (bc),a			;9581	02 	. 
	ld (bc),a			;9582	02 	. 
	ld (bc),a			;9583	02 	. 
	ld (bc),a			;9584	02 	. 
	ld (bc),a			;9585	02 	. 
	ld (bc),a			;9586	02 	. 
	ld (bc),a			;9587	02 	. 
	ld (bc),a			;9588	02 	. 
	ld (bc),a			;9589	02 	. 
	ld (bc),a			;958a	02 	. 
	ld (bc),a			;958b	02 	. 
	ld (bc),a			;958c	02 	. 
	ld (bc),a			;958d	02 	. 
	ld (bc),a			;958e	02 	. 
	ld (bc),a			;958f	02 	. 
	ld (bc),a			;9590	02 	. 
	ld (bc),a			;9591	02 	. 
	ld (bc),a			;9592	02 	. 
	ld (bc),a			;9593	02 	. 
	ld (bc),a			;9594	02 	. 
	ld (bc),a			;9595	02 	. 
	ld (bc),a			;9596	02 	. 
	ld (bc),a			;9597	02 	. 
	ld (bc),a			;9598	02 	. 
	ld (bc),a			;9599	02 	. 
	ld (bc),a			;959a	02 	. 
	ld (bc),a			;959b	02 	. 
	ld (bc),a			;959c	02 	. 
	ld (bc),a			;959d	02 	. 
	ld (bc),a			;959e	02 	. 
	ld (bc),a			;959f	02 	. 
	ld (bc),a			;95a0	02 	. 
	ld (bc),a			;95a1	02 	. 
	ld (bc),a			;95a2	02 	. 
	ld (bc),a			;95a3	02 	. 
	ld (bc),a			;95a4	02 	. 
	ld (bc),a			;95a5	02 	. 
	ld (bc),a			;95a6	02 	. 
	ld (bc),a			;95a7	02 	. 
	ld (bc),a			;95a8	02 	. 
	ld (bc),a			;95a9	02 	. 
	ld (bc),a			;95aa	02 	. 
	ld (bc),a			;95ab	02 	. 
	ld (bc),a			;95ac	02 	. 
	ld (bc),a			;95ad	02 	. 
	ld (bc),a			;95ae	02 	. 
	ld (bc),a			;95af	02 	. 
	ld (bc),a			;95b0	02 	. 
	ld (bc),a			;95b1	02 	. 
	ld (bc),a			;95b2	02 	. 
	ld (bc),a			;95b3	02 	. 
	ld (bc),a			;95b4	02 	. 
	ld (bc),a			;95b5	02 	. 
	ld (bc),a			;95b6	02 	. 
	ld (bc),a			;95b7	02 	. 
	ld (bc),a			;95b8	02 	. 
	ld (bc),a			;95b9	02 	. 
	ld (bc),a			;95ba	02 	. 
	ld (bc),a			;95bb	02 	. 
	ld (bc),a			;95bc	02 	. 
	ld (bc),a			;95bd	02 	. 
	ld (bc),a			;95be	02 	. 
	ld (bc),a			;95bf	02 	. 
	ld (bc),a			;95c0	02 	. 
	ld (bc),a			;95c1	02 	. 
	ld (bc),a			;95c2	02 	. 
	ld (bc),a			;95c3	02 	. 
	ld (bc),a			;95c4	02 	. 
	ld (bc),a			;95c5	02 	. 
	ld (bc),a			;95c6	02 	. 
	ld (bc),a			;95c7	02 	. 
	ld (bc),a			;95c8	02 	. 
	ld (bc),a			;95c9	02 	. 
	ld (bc),a			;95ca	02 	. 
	ld (bc),a			;95cb	02 	. 
	ld (bc),a			;95cc	02 	. 
	ld (bc),a			;95cd	02 	. 
	ld (bc),a			;95ce	02 	. 
	ld (bc),a			;95cf	02 	. 
	ld (bc),a			;95d0	02 	. 
	ld (bc),a			;95d1	02 	. 
	ld (bc),a			;95d2	02 	. 
	ld (bc),a			;95d3	02 	. 
	ld (bc),a			;95d4	02 	. 
	ld (bc),a			;95d5	02 	. 
	ld (bc),a			;95d6	02 	. 
	ld (bc),a			;95d7	02 	. 
	ld (bc),a			;95d8	02 	. 
	ld (bc),a			;95d9	02 	. 
	ld (bc),a			;95da	02 	. 
	ld (bc),a			;95db	02 	. 
	ld (bc),a			;95dc	02 	. 
	ld (bc),a			;95dd	02 	. 
	ld (bc),a			;95de	02 	. 
	ld (bc),a			;95df	02 	. 
	ld (bc),a			;95e0	02 	. 
	ld (bc),a			;95e1	02 	. 
	ld (bc),a			;95e2	02 	. 
	ld (bc),a			;95e3	02 	. 
	ld (bc),a			;95e4	02 	. 
	ld (bc),a			;95e5	02 	. 
	ld (bc),a			;95e6	02 	. 
	ld (bc),a			;95e7	02 	. 
	ld (bc),a			;95e8	02 	. 
	ld (bc),a			;95e9	02 	. 
	ld (bc),a			;95ea	02 	. 
	ld (bc),a			;95eb	02 	. 
	ld (bc),a			;95ec	02 	. 
	ld (bc),a			;95ed	02 	. 
	ld (bc),a			;95ee	02 	. 
	ld (bc),a			;95ef	02 	. 
	ld (bc),a			;95f0	02 	. 
	ld (bc),a			;95f1	02 	. 
	ld (bc),a			;95f2	02 	. 
	ld (bc),a			;95f3	02 	. 
	ld (bc),a			;95f4	02 	. 
	ld (bc),a			;95f5	02 	. 
	ld (bc),a			;95f6	02 	. 
	ld (bc),a			;95f7	02 	. 
	ld (bc),a			;95f8	02 	. 
	ld (bc),a			;95f9	02 	. 
	ld (bc),a			;95fa	02 	. 
	ld (bc),a			;95fb	02 	. 
	ld (bc),a			;95fc	02 	. 
	ld (bc),a			;95fd	02 	. 
	ld (bc),a			;95fe	02 	. 
	ld (bc),a			;95ff	02 	. 
	ld (bc),a			;9600	02 	. 
	ld (bc),a			;9601	02 	. 
	ld (bc),a			;9602	02 	. 
	ld (bc),a			;9603	02 	. 
	ld (bc),a			;9604	02 	. 
	ld (bc),a			;9605	02 	. 
	ld (bc),a			;9606	02 	. 
	ld (bc),a			;9607	02 	. 
	ld (bc),a			;9608	02 	. 
	ld (bc),a			;9609	02 	. 
	ld (bc),a			;960a	02 	. 
	ld (bc),a			;960b	02 	. 
	ld (bc),a			;960c	02 	. 
	ld (bc),a			;960d	02 	. 
	ld (bc),a			;960e	02 	. 
	ld (bc),a			;960f	02 	. 
	ld (bc),a			;9610	02 	. 
	ld (bc),a			;9611	02 	. 
	ld (bc),a			;9612	02 	. 
	ld (bc),a			;9613	02 	. 
	ld (bc),a			;9614	02 	. 
	ld (bc),a			;9615	02 	. 
	ld (bc),a			;9616	02 	. 
	ld (bc),a			;9617	02 	. 
	ld (bc),a			;9618	02 	. 
	ld (bc),a			;9619	02 	. 
	ld (bc),a			;961a	02 	. 
	ld (bc),a			;961b	02 	. 
	ld (bc),a			;961c	02 	. 
	ld (bc),a			;961d	02 	. 
	ld (bc),a			;961e	02 	. 
	ld (bc),a			;961f	02 	. 
	ld (bc),a			;9620	02 	. 
	ld (bc),a			;9621	02 	. 
	ld (bc),a			;9622	02 	. 
	ld (bc),a			;9623	02 	. 
	ld (bc),a			;9624	02 	. 
	ld (bc),a			;9625	02 	. 
	ld (bc),a			;9626	02 	. 
	ld (bc),a			;9627	02 	. 
	ld (bc),a			;9628	02 	. 
	ld (bc),a			;9629	02 	. 
	ld (bc),a			;962a	02 	. 
	ld (bc),a			;962b	02 	. 
	ld (bc),a			;962c	02 	. 
	ld (bc),a			;962d	02 	. 
	ld (bc),a			;962e	02 	. 
	ld (bc),a			;962f	02 	. 
	ld (bc),a			;9630	02 	. 
	ld (bc),a			;9631	02 	. 
	ld (bc),a			;9632	02 	. 
	ld (bc),a			;9633	02 	. 
	ld (bc),a			;9634	02 	. 
	ld (bc),a			;9635	02 	. 
	ld (bc),a			;9636	02 	. 
	ld (bc),a			;9637	02 	. 
	ld (bc),a			;9638	02 	. 
	ld (bc),a			;9639	02 	. 
	ld (bc),a			;963a	02 	. 
	ld (bc),a			;963b	02 	. 
	ld (bc),a			;963c	02 	. 
	ld (bc),a			;963d	02 	. 
	ld (bc),a			;963e	02 	. 
	ld (bc),a			;963f	02 	. 
	ld (bc),a			;9640	02 	. 
	ld (bc),a			;9641	02 	. 
	ld (bc),a			;9642	02 	. 
	ld (bc),a			;9643	02 	. 
	ld (bc),a			;9644	02 	. 
	ld (bc),a			;9645	02 	. 
	ld (bc),a			;9646	02 	. 
	ld (bc),a			;9647	02 	. 
	ld (bc),a			;9648	02 	. 
	ld (bc),a			;9649	02 	. 
	ld (bc),a			;964a	02 	. 
	ld (bc),a			;964b	02 	. 
	ld (bc),a			;964c	02 	. 
	ld (bc),a			;964d	02 	. 
	ld (bc),a			;964e	02 	. 
	ld (bc),a			;964f	02 	. 
	ld (bc),a			;9650	02 	. 
	ld (bc),a			;9651	02 	. 
	ld (bc),a			;9652	02 	. 
	ld (bc),a			;9653	02 	. 
	ld (bc),a			;9654	02 	. 
	ld (bc),a			;9655	02 	. 
	ld (bc),a			;9656	02 	. 
	ld (bc),a			;9657	02 	. 
	ld (bc),a			;9658	02 	. 
	ld (bc),a			;9659	02 	. 
	ld (bc),a			;965a	02 	. 
	ld (bc),a			;965b	02 	. 
	ld (bc),a			;965c	02 	. 
	ld (bc),a			;965d	02 	. 
	ld (bc),a			;965e	02 	. 
	ld (bc),a			;965f	02 	. 
	ld (bc),a			;9660	02 	. 
	ld (bc),a			;9661	02 	. 
	ld (bc),a			;9662	02 	. 
	ld (bc),a			;9663	02 	. 
	ld (bc),a			;9664	02 	. 
	ld (bc),a			;9665	02 	. 
	ld (bc),a			;9666	02 	. 
	ld (bc),a			;9667	02 	. 
	ld (bc),a			;9668	02 	. 
	ld (bc),a			;9669	02 	. 
	ld (bc),a			;966a	02 	. 
	ld (bc),a			;966b	02 	. 
	ld (bc),a			;966c	02 	. 
	ld (bc),a			;966d	02 	. 
	ld (bc),a			;966e	02 	. 
	ld (bc),a			;966f	02 	. 
	ld (bc),a			;9670	02 	. 
	ld (bc),a			;9671	02 	. 
	ld (bc),a			;9672	02 	. 
	ld (bc),a			;9673	02 	. 
	ld (bc),a			;9674	02 	. 
	ld (bc),a			;9675	02 	. 
	ld (bc),a			;9676	02 	. 
	ld (bc),a			;9677	02 	. 
	ld (bc),a			;9678	02 	. 
	ld (bc),a			;9679	02 	. 
	ld (bc),a			;967a	02 	. 
	ld (bc),a			;967b	02 	. 
	ld (bc),a			;967c	02 	. 
	ld (bc),a			;967d	02 	. 
	ld (bc),a			;967e	02 	. 
	ld (bc),a			;967f	02 	. 
	ld (bc),a			;9680	02 	. 
	ld (bc),a			;9681	02 	. 
	ld (bc),a			;9682	02 	. 
	ld (bc),a			;9683	02 	. 
	ld (bc),a			;9684	02 	. 
	ld (bc),a			;9685	02 	. 
	ld (bc),a			;9686	02 	. 
	ld (bc),a			;9687	02 	. 
	ld (bc),a			;9688	02 	. 
	ld (bc),a			;9689	02 	. 
	ld (bc),a			;968a	02 	. 
	ld (bc),a			;968b	02 	. 
	ld (bc),a			;968c	02 	. 
	ld (bc),a			;968d	02 	. 
	ld (bc),a			;968e	02 	. 
	ld (bc),a			;968f	02 	. 
	ld (bc),a			;9690	02 	. 
	ld (bc),a			;9691	02 	. 
	ld (bc),a			;9692	02 	. 
	ld (bc),a			;9693	02 	. 
	ld (bc),a			;9694	02 	. 
	ld (bc),a			;9695	02 	. 
	ld (bc),a			;9696	02 	. 
	ld (bc),a			;9697	02 	. 
	ld (bc),a			;9698	02 	. 
	ld (bc),a			;9699	02 	. 
	ld (bc),a			;969a	02 	. 
	ld (bc),a			;969b	02 	. 
	ld (bc),a			;969c	02 	. 
	ld (bc),a			;969d	02 	. 
	ld (bc),a			;969e	02 	. 
	ld (bc),a			;969f	02 	. 
	ld (bc),a			;96a0	02 	. 
	ld (bc),a			;96a1	02 	. 
	ld (bc),a			;96a2	02 	. 
	ld (bc),a			;96a3	02 	. 
	ld (bc),a			;96a4	02 	. 
	ld (bc),a			;96a5	02 	. 
	ld (bc),a			;96a6	02 	. 
	ld (bc),a			;96a7	02 	. 
	ld (bc),a			;96a8	02 	. 
	ld (bc),a			;96a9	02 	. 
	ld (bc),a			;96aa	02 	. 
	ld (bc),a			;96ab	02 	. 
	ld (bc),a			;96ac	02 	. 
	ld (bc),a			;96ad	02 	. 
	ld (bc),a			;96ae	02 	. 
	ld (bc),a			;96af	02 	. 
	ld (bc),a			;96b0	02 	. 
	ld (bc),a			;96b1	02 	. 
	ld (bc),a			;96b2	02 	. 
	ld (bc),a			;96b3	02 	. 
	ld (bc),a			;96b4	02 	. 
	ld (bc),a			;96b5	02 	. 
	ld (bc),a			;96b6	02 	. 
	ld (bc),a			;96b7	02 	. 
	ld (bc),a			;96b8	02 	. 
	ld (bc),a			;96b9	02 	. 
	ld (bc),a			;96ba	02 	. 
	ld (bc),a			;96bb	02 	. 
	ld (bc),a			;96bc	02 	. 
	ld (bc),a			;96bd	02 	. 
	ld (bc),a			;96be	02 	. 
	ld (bc),a			;96bf	02 	. 
	ld (bc),a			;96c0	02 	. 
	ld (bc),a			;96c1	02 	. 
	ld (bc),a			;96c2	02 	. 
	ld (bc),a			;96c3	02 	. 
	ld (bc),a			;96c4	02 	. 
	ld (bc),a			;96c5	02 	. 
	ld (bc),a			;96c6	02 	. 
	ld (bc),a			;96c7	02 	. 
	ld (bc),a			;96c8	02 	. 
	ld (bc),a			;96c9	02 	. 
	ld (bc),a			;96ca	02 	. 
	ld (bc),a			;96cb	02 	. 
	ld (bc),a			;96cc	02 	. 
	ld (bc),a			;96cd	02 	. 
	ld (bc),a			;96ce	02 	. 
	ld (bc),a			;96cf	02 	. 
	ld (bc),a			;96d0	02 	. 
	ld (bc),a			;96d1	02 	. 
	ld (bc),a			;96d2	02 	. 
	ld (bc),a			;96d3	02 	. 
	ld (bc),a			;96d4	02 	. 
	ld (bc),a			;96d5	02 	. 
	ld (bc),a			;96d6	02 	. 
	ld (bc),a			;96d7	02 	. 
	ld (bc),a			;96d8	02 	. 
	ld (bc),a			;96d9	02 	. 
	ld (bc),a			;96da	02 	. 
	ld (bc),a			;96db	02 	. 
	ld (bc),a			;96dc	02 	. 
	ld (bc),a			;96dd	02 	. 
	ld (bc),a			;96de	02 	. 
	ld (bc),a			;96df	02 	. 
	ld (bc),a			;96e0	02 	. 
	ld (bc),a			;96e1	02 	. 
	ld (bc),a			;96e2	02 	. 
	ld (bc),a			;96e3	02 	. 
	ld (bc),a			;96e4	02 	. 
	ld (bc),a			;96e5	02 	. 
	ld (bc),a			;96e6	02 	. 
	ld (bc),a			;96e7	02 	. 
	ld (bc),a			;96e8	02 	. 
	ld (bc),a			;96e9	02 	. 
	ld (bc),a			;96ea	02 	. 
	ld (bc),a			;96eb	02 	. 
	ld (bc),a			;96ec	02 	. 
	ld (bc),a			;96ed	02 	. 
	ld (bc),a			;96ee	02 	. 
	ld (bc),a			;96ef	02 	. 
	ld (bc),a			;96f0	02 	. 
	ld (bc),a			;96f1	02 	. 
	ld (bc),a			;96f2	02 	. 
	ld (bc),a			;96f3	02 	. 
	ld (bc),a			;96f4	02 	. 
	ld (bc),a			;96f5	02 	. 
	ld (bc),a			;96f6	02 	. 
	ld (bc),a			;96f7	02 	. 
	ld (bc),a			;96f8	02 	. 
	ld (bc),a			;96f9	02 	. 
	ld (bc),a			;96fa	02 	. 
	ld (bc),a			;96fb	02 	. 
	ld (bc),a			;96fc	02 	. 
	ld (bc),a			;96fd	02 	. 
	ld (bc),a			;96fe	02 	. 
	ld (bc),a			;96ff	02 	. 
	jp nc,00000h		;9700	d2 00 00 	. . . 
	ld a,d			;9703	7a 	z 
	or e			;9704	b3 	. 
	jp nz,00000h		;9705	c2 00 00 	. . . 
	ld a,098h		;9708	3e 98 	> . 
	ld i,a		;970a	ed 47 	. G 
	im 2		;970c	ed 5e 	. ^ 
	di			;970e	f3 	. 
	jp l97a0h		;970f	c3 a0 97 	. . . 
	nop			;9712	00 	. 
	nop			;9713	00 	. 
	nop			;9714	00 	. 
	nop			;9715	00 	. 
	nop			;9716	00 	. 
	nop			;9717	00 	. 
	nop			;9718	00 	. 
	nop			;9719	00 	. 
	nop			;971a	00 	. 
	nop			;971b	00 	. 
	nop			;971c	00 	. 
	nop			;971d	00 	. 
	nop			;971e	00 	. 
	nop			;971f	00 	. 
	nop			;9720	00 	. 
	nop			;9721	00 	. 
	nop			;9722	00 	. 
	nop			;9723	00 	. 
	nop			;9724	00 	. 
	nop			;9725	00 	. 
	nop			;9726	00 	. 
	nop			;9727	00 	. 
	nop			;9728	00 	. 
	nop			;9729	00 	. 
	nop			;972a	00 	. 
	nop			;972b	00 	. 
	nop			;972c	00 	. 
	nop			;972d	00 	. 
	ld (bc),a			;972e	02 	. 
	ld (bc),a			;972f	02 	. 
	ld (bc),a			;9730	02 	. 
	ld (bc),a			;9731	02 	. 
	ld (bc),a			;9732	02 	. 
	ld (bc),a			;9733	02 	. 
	ld (bc),a			;9734	02 	. 
	ld (bc),a			;9735	02 	. 
	ld (bc),a			;9736	02 	. 
	ld (bc),a			;9737	02 	. 
	ld (bc),a			;9738	02 	. 
	ld (bc),a			;9739	02 	. 
	ld (bc),a			;973a	02 	. 
	ld (bc),a			;973b	02 	. 
	ld (bc),a			;973c	02 	. 
	ld (bc),a			;973d	02 	. 
	ld (bc),a			;973e	02 	. 
	ld (bc),a			;973f	02 	. 
	ld (bc),a			;9740	02 	. 
	ld (bc),a			;9741	02 	. 
	ld (bc),a			;9742	02 	. 
	ld (bc),a			;9743	02 	. 
	ld (bc),a			;9744	02 	. 
	ld (bc),a			;9745	02 	. 
	ld (bc),a			;9746	02 	. 
	ld (bc),a			;9747	02 	. 
	ld (bc),a			;9748	02 	. 
	ld (bc),a			;9749	02 	. 
	ld (bc),a			;974a	02 	. 
	ld (bc),a			;974b	02 	. 
	ld (bc),a			;974c	02 	. 
	ld (bc),a			;974d	02 	. 
	ld (bc),a			;974e	02 	. 
	ld (bc),a			;974f	02 	. 
	ld (bc),a			;9750	02 	. 
	ld (bc),a			;9751	02 	. 
	ld (bc),a			;9752	02 	. 
	ld (bc),a			;9753	02 	. 
	ld (bc),a			;9754	02 	. 
	ld (bc),a			;9755	02 	. 
	ld (bc),a			;9756	02 	. 
	ld (bc),a			;9757	02 	. 
	ld (bc),a			;9758	02 	. 
	ld (bc),a			;9759	02 	. 
	ld (bc),a			;975a	02 	. 
	ld (bc),a			;975b	02 	. 
	ld (bc),a			;975c	02 	. 
	ld (bc),a			;975d	02 	. 
	ld (bc),a			;975e	02 	. 
	ld (bc),a			;975f	02 	. 
	ld (bc),a			;9760	02 	. 
	ld (bc),a			;9761	02 	. 
	ld (bc),a			;9762	02 	. 
	ld (bc),a			;9763	02 	. 
	ld (bc),a			;9764	02 	. 
	ld (bc),a			;9765	02 	. 
	ld (bc),a			;9766	02 	. 
	ld (bc),a			;9767	02 	. 
	ld (bc),a			;9768	02 	. 
	ld (bc),a			;9769	02 	. 
	ld (bc),a			;976a	02 	. 
	ld (bc),a			;976b	02 	. 
	ld (bc),a			;976c	02 	. 
	ld (bc),a			;976d	02 	. 
	ld (bc),a			;976e	02 	. 
	ld (bc),a			;976f	02 	. 
	ld (bc),a			;9770	02 	. 
	ld (bc),a			;9771	02 	. 
	ld (bc),a			;9772	02 	. 
	ld (bc),a			;9773	02 	. 
	ld (bc),a			;9774	02 	. 
	ld (bc),a			;9775	02 	. 
	ld (bc),a			;9776	02 	. 
	ld (bc),a			;9777	02 	. 
	ld (bc),a			;9778	02 	. 
	ld (bc),a			;9779	02 	. 
	ld (bc),a			;977a	02 	. 
	ld (bc),a			;977b	02 	. 
	ld (bc),a			;977c	02 	. 
	ld (bc),a			;977d	02 	. 
	ld (bc),a			;977e	02 	. 
	ld (bc),a			;977f	02 	. 
	ld (bc),a			;9780	02 	. 
	ld (bc),a			;9781	02 	. 
	ld (bc),a			;9782	02 	. 
	ld (bc),a			;9783	02 	. 
	ld (bc),a			;9784	02 	. 
	ld (bc),a			;9785	02 	. 
	ld (bc),a			;9786	02 	. 
	ld (bc),a			;9787	02 	. 
	ld (bc),a			;9788	02 	. 
	ld (bc),a			;9789	02 	. 
	ld (bc),a			;978a	02 	. 
	ld (bc),a			;978b	02 	. 
	ld (bc),a			;978c	02 	. 
	ld (bc),a			;978d	02 	. 
	ld (bc),a			;978e	02 	. 
	ld (bc),a			;978f	02 	. 
	ld a,098h		;9790	3e 98 	> . 
	ld i,a		;9792	ed 47 	. G 
	im 2		;9794	ed 5e 	. ^ 
	nop			;9796	00 	. 
	di			;9797	f3 	. 
	push af			;9798	f5 	. 
	ld a,(l5c3ah)		;9799	3a 3a 5c 	: : \ 
	cp 0ffh		;979c	fe ff 	. . 
	jr z,l97b7h		;979e	28 17 	( . 
l97a0h:
	ld a,0ffh		;97a0	3e ff 	> . 
	ld (l5c3ah),a		;97a2	32 3a 5c 	2 : \ 
	ld sp,(05c3dh)		;97a5	ed 7b 3d 5c 	. { = \ 
	ld hl,(05c59h)		;97a9	2a 59 5c 	* Y \ 
	ld a,0f7h		;97ac	3e f7 	> . 
	ld (hl),a			;97ae	77 	w 
	inc hl			;97af	23 	# 
	ld a,00dh		;97b0	3e 0d 	> . 
	ld (hl),a			;97b2	77 	w 
	ei			;97b3	fb 	. 
	jp 012b4h		;97b4	c3 b4 12 	. . . 
l97b7h:
	pop af			;97b7	f1 	. 
	jp 00038h		;97b8	c3 38 00 	. 8 . 
	ld (bc),a			;97bb	02 	. 
	ld (bc),a			;97bc	02 	. 
	ld (bc),a			;97bd	02 	. 
	ld (bc),a			;97be	02 	. 
	ld (bc),a			;97bf	02 	. 
	ld (bc),a			;97c0	02 	. 
	ld (bc),a			;97c1	02 	. 
	ld (bc),a			;97c2	02 	. 
	ld (bc),a			;97c3	02 	. 
	ld (bc),a			;97c4	02 	. 
	ld (bc),a			;97c5	02 	. 
	ld (bc),a			;97c6	02 	. 
	ld (bc),a			;97c7	02 	. 
	ld (bc),a			;97c8	02 	. 
	ld (bc),a			;97c9	02 	. 
	ld (bc),a			;97ca	02 	. 
	ld (bc),a			;97cb	02 	. 
	ld (bc),a			;97cc	02 	. 
	ld (bc),a			;97cd	02 	. 
	ld (bc),a			;97ce	02 	. 
	ld (bc),a			;97cf	02 	. 
	ld (bc),a			;97d0	02 	. 
	ld (bc),a			;97d1	02 	. 
	ld (bc),a			;97d2	02 	. 
	ld (bc),a			;97d3	02 	. 
	ld (bc),a			;97d4	02 	. 
	ld (bc),a			;97d5	02 	. 
	ld (bc),a			;97d6	02 	. 
	ld (bc),a			;97d7	02 	. 
	ld (bc),a			;97d8	02 	. 
	ld (bc),a			;97d9	02 	. 
	ld (bc),a			;97da	02 	. 
	ld (bc),a			;97db	02 	. 
	ld (bc),a			;97dc	02 	. 
	ld (bc),a			;97dd	02 	. 
	ld (bc),a			;97de	02 	. 
	ld (bc),a			;97df	02 	. 
	ld (bc),a			;97e0	02 	. 
	ld (bc),a			;97e1	02 	. 
	ld (bc),a			;97e2	02 	. 
	ld (bc),a			;97e3	02 	. 
	ld (bc),a			;97e4	02 	. 
	ld (bc),a			;97e5	02 	. 
	ld (bc),a			;97e6	02 	. 
	ld (bc),a			;97e7	02 	. 
	ld (bc),a			;97e8	02 	. 
	ld (bc),a			;97e9	02 	. 
	ld (bc),a			;97ea	02 	. 
	ld (bc),a			;97eb	02 	. 
	ld (bc),a			;97ec	02 	. 
	ld (bc),a			;97ed	02 	. 
	ld (bc),a			;97ee	02 	. 
	ld (bc),a			;97ef	02 	. 
	ld (bc),a			;97f0	02 	. 
	ld (bc),a			;97f1	02 	. 
	ld (bc),a			;97f2	02 	. 
	ld (bc),a			;97f3	02 	. 
	ld (bc),a			;97f4	02 	. 
	ld (bc),a			;97f5	02 	. 
	ld (bc),a			;97f6	02 	. 
	ld (bc),a			;97f7	02 	. 
	ld (bc),a			;97f8	02 	. 
	ld (bc),a			;97f9	02 	. 
	ld (bc),a			;97fa	02 	. 
	ld (bc),a			;97fb	02 	. 
	ld (bc),a			;97fc	02 	. 
	ld (bc),a			;97fd	02 	. 
	ld (bc),a			;97fe	02 	. 
	ld (bc),a			;97ff	02 	. 
	sub a			;9800	97 	. 
	sub a			;9801	97 	. 
	sub a			;9802	97 	. 
	sub a			;9803	97 	. 
	sub a			;9804	97 	. 
	sub a			;9805	97 	. 
	sub a			;9806	97 	. 
	sub a			;9807	97 	. 
	sub a			;9808	97 	. 
	sub a			;9809	97 	. 
	sub a			;980a	97 	. 
	sub a			;980b	97 	. 
	sub a			;980c	97 	. 
	sub a			;980d	97 	. 
	sub a			;980e	97 	. 
	sub a			;980f	97 	. 
	sub a			;9810	97 	. 
	sub a			;9811	97 	. 
	sub a			;9812	97 	. 
	sub a			;9813	97 	. 
	sub a			;9814	97 	. 
	sub a			;9815	97 	. 
	sub a			;9816	97 	. 
	sub a			;9817	97 	. 
	sub a			;9818	97 	. 
	sub a			;9819	97 	. 
	sub a			;981a	97 	. 
	sub a			;981b	97 	. 
	sub a			;981c	97 	. 
	sub a			;981d	97 	. 
	sub a			;981e	97 	. 
	sub a			;981f	97 	. 
	sub a			;9820	97 	. 
	sub a			;9821	97 	. 
	sub a			;9822	97 	. 
	sub a			;9823	97 	. 
	sub a			;9824	97 	. 
	sub a			;9825	97 	. 
	sub a			;9826	97 	. 
	sub a			;9827	97 	. 
	sub a			;9828	97 	. 
	sub a			;9829	97 	. 
	sub a			;982a	97 	. 
	sub a			;982b	97 	. 
	sub a			;982c	97 	. 
	sub a			;982d	97 	. 
	sub a			;982e	97 	. 
	sub a			;982f	97 	. 
	sub a			;9830	97 	. 
	sub a			;9831	97 	. 
	sub a			;9832	97 	. 
	sub a			;9833	97 	. 
	sub a			;9834	97 	. 
	sub a			;9835	97 	. 
	sub a			;9836	97 	. 
	sub a			;9837	97 	. 
	sub a			;9838	97 	. 
	sub a			;9839	97 	. 
	sub a			;983a	97 	. 
	sub a			;983b	97 	. 
	sub a			;983c	97 	. 
	sub a			;983d	97 	. 
	sub a			;983e	97 	. 
	sub a			;983f	97 	. 
	sub a			;9840	97 	. 
	sub a			;9841	97 	. 
	sub a			;9842	97 	. 
	sub a			;9843	97 	. 
	sub a			;9844	97 	. 
	sub a			;9845	97 	. 
	sub a			;9846	97 	. 
	sub a			;9847	97 	. 
	sub a			;9848	97 	. 
	sub a			;9849	97 	. 
	sub a			;984a	97 	. 
	sub a			;984b	97 	. 
	sub a			;984c	97 	. 
	sub a			;984d	97 	. 
	sub a			;984e	97 	. 
	sub a			;984f	97 	. 
	sub a			;9850	97 	. 
	sub a			;9851	97 	. 
	sub a			;9852	97 	. 
	sub a			;9853	97 	. 
	sub a			;9854	97 	. 
	sub a			;9855	97 	. 
	sub a			;9856	97 	. 
	sub a			;9857	97 	. 
	sub a			;9858	97 	. 
	sub a			;9859	97 	. 
	sub a			;985a	97 	. 
	sub a			;985b	97 	. 
	sub a			;985c	97 	. 
	sub a			;985d	97 	. 
	sub a			;985e	97 	. 
	sub a			;985f	97 	. 
	sub a			;9860	97 	. 
	sub a			;9861	97 	. 
	sub a			;9862	97 	. 
	sub a			;9863	97 	. 
	sub a			;9864	97 	. 
	sub a			;9865	97 	. 
	sub a			;9866	97 	. 
	sub a			;9867	97 	. 
	sub a			;9868	97 	. 
	sub a			;9869	97 	. 
	sub a			;986a	97 	. 
	sub a			;986b	97 	. 
	sub a			;986c	97 	. 
	sub a			;986d	97 	. 
	sub a			;986e	97 	. 
	sub a			;986f	97 	. 
	sub a			;9870	97 	. 
	sub a			;9871	97 	. 
	sub a			;9872	97 	. 
	sub a			;9873	97 	. 
	sub a			;9874	97 	. 
	sub a			;9875	97 	. 
	sub a			;9876	97 	. 
	sub a			;9877	97 	. 
	sub a			;9878	97 	. 
	sub a			;9879	97 	. 
	sub a			;987a	97 	. 
	sub a			;987b	97 	. 
	sub a			;987c	97 	. 
	sub a			;987d	97 	. 
	sub a			;987e	97 	. 
	sub a			;987f	97 	. 
	sub a			;9880	97 	. 
	sub a			;9881	97 	. 
	sub a			;9882	97 	. 
	sub a			;9883	97 	. 
	sub a			;9884	97 	. 
	sub a			;9885	97 	. 
	sub a			;9886	97 	. 
	sub a			;9887	97 	. 
	sub a			;9888	97 	. 
	sub a			;9889	97 	. 
	sub a			;988a	97 	. 
	sub a			;988b	97 	. 
	sub a			;988c	97 	. 
	sub a			;988d	97 	. 
	sub a			;988e	97 	. 
	sub a			;988f	97 	. 
	sub a			;9890	97 	. 
	sub a			;9891	97 	. 
	sub a			;9892	97 	. 
	sub a			;9893	97 	. 
	sub a			;9894	97 	. 
	sub a			;9895	97 	. 
	sub a			;9896	97 	. 
	sub a			;9897	97 	. 
	sub a			;9898	97 	. 
	sub a			;9899	97 	. 
	sub a			;989a	97 	. 
	sub a			;989b	97 	. 
	sub a			;989c	97 	. 
	sub a			;989d	97 	. 
	sub a			;989e	97 	. 
	sub a			;989f	97 	. 
	sub a			;98a0	97 	. 
	sub a			;98a1	97 	. 
	sub a			;98a2	97 	. 
	sub a			;98a3	97 	. 
	sub a			;98a4	97 	. 
	sub a			;98a5	97 	. 
	sub a			;98a6	97 	. 
	sub a			;98a7	97 	. 
	sub a			;98a8	97 	. 
	sub a			;98a9	97 	. 
	sub a			;98aa	97 	. 
	sub a			;98ab	97 	. 
	sub a			;98ac	97 	. 
	sub a			;98ad	97 	. 
	sub a			;98ae	97 	. 
	sub a			;98af	97 	. 
	sub a			;98b0	97 	. 
	sub a			;98b1	97 	. 
	sub a			;98b2	97 	. 
	sub a			;98b3	97 	. 
	sub a			;98b4	97 	. 
	sub a			;98b5	97 	. 
	sub a			;98b6	97 	. 
	sub a			;98b7	97 	. 
	sub a			;98b8	97 	. 
	sub a			;98b9	97 	. 
	sub a			;98ba	97 	. 
	sub a			;98bb	97 	. 
	sub a			;98bc	97 	. 
	sub a			;98bd	97 	. 
	sub a			;98be	97 	. 
	sub a			;98bf	97 	. 
	sub a			;98c0	97 	. 
	sub a			;98c1	97 	. 
	sub a			;98c2	97 	. 
	sub a			;98c3	97 	. 
	sub a			;98c4	97 	. 
	sub a			;98c5	97 	. 
	sub a			;98c6	97 	. 
	sub a			;98c7	97 	. 
	sub a			;98c8	97 	. 
	sub a			;98c9	97 	. 
	sub a			;98ca	97 	. 
	sub a			;98cb	97 	. 
	sub a			;98cc	97 	. 
	sub a			;98cd	97 	. 
	sub a			;98ce	97 	. 
	sub a			;98cf	97 	. 
	sub a			;98d0	97 	. 
	sub a			;98d1	97 	. 
	sub a			;98d2	97 	. 
	sub a			;98d3	97 	. 
	sub a			;98d4	97 	. 
	sub a			;98d5	97 	. 
	sub a			;98d6	97 	. 
	sub a			;98d7	97 	. 
	sub a			;98d8	97 	. 
	sub a			;98d9	97 	. 
	sub a			;98da	97 	. 
	sub a			;98db	97 	. 
	sub a			;98dc	97 	. 
	sub a			;98dd	97 	. 
	sub a			;98de	97 	. 
	sub a			;98df	97 	. 
	sub a			;98e0	97 	. 
	sub a			;98e1	97 	. 
	sub a			;98e2	97 	. 
	sub a			;98e3	97 	. 
	sub a			;98e4	97 	. 
	sub a			;98e5	97 	. 
	sub a			;98e6	97 	. 
	sub a			;98e7	97 	. 
	sub a			;98e8	97 	. 
	sub a			;98e9	97 	. 
	sub a			;98ea	97 	. 
	sub a			;98eb	97 	. 
	sub a			;98ec	97 	. 
	sub a			;98ed	97 	. 
	sub a			;98ee	97 	. 
	sub a			;98ef	97 	. 
	sub a			;98f0	97 	. 
	sub a			;98f1	97 	. 
	sub a			;98f2	97 	. 
	sub a			;98f3	97 	. 
	sub a			;98f4	97 	. 
	sub a			;98f5	97 	. 
	sub a			;98f6	97 	. 
	sub a			;98f7	97 	. 
	sub a			;98f8	97 	. 
	sub a			;98f9	97 	. 
	sub a			;98fa	97 	. 
	sub a			;98fb	97 	. 
	sub a			;98fc	97 	. 
	sub a			;98fd	97 	. 
	sub a			;98fe	97 	. 
l98ffh:
	sub a			;98ff	97 	. 
	sub a			;9900	97 	. 
	sub a			;9901	97 	. 
	ld (bc),a			;9902	02 	. 
	ld (bc),a			;9903	02 	. 
	ld (bc),a			;9904	02 	. 
	ld (bc),a			;9905	02 	. 
	ld (bc),a			;9906	02 	. 
	ld (bc),a			;9907	02 	. 
	ld (bc),a			;9908	02 	. 
	ld (bc),a			;9909	02 	. 
	ld (bc),a			;990a	02 	. 
	ld (bc),a			;990b	02 	. 
	ld (bc),a			;990c	02 	. 
	ld (bc),a			;990d	02 	. 
	ld (bc),a			;990e	02 	. 
	ld (bc),a			;990f	02 	. 
	ld (bc),a			;9910	02 	. 
	ld (bc),a			;9911	02 	. 
	ld (bc),a			;9912	02 	. 
	ld (bc),a			;9913	02 	. 
	ld (bc),a			;9914	02 	. 
	ld (bc),a			;9915	02 	. 
	ld (bc),a			;9916	02 	. 
	ld (bc),a			;9917	02 	. 
	ld (bc),a			;9918	02 	. 
	ld (bc),a			;9919	02 	. 
	ld (bc),a			;991a	02 	. 
	ld (bc),a			;991b	02 	. 
	ld (bc),a			;991c	02 	. 
	ld (bc),a			;991d	02 	. 
	ld (bc),a			;991e	02 	. 
	ld (bc),a			;991f	02 	. 
	ld (bc),a			;9920	02 	. 
	ld (bc),a			;9921	02 	. 
	ld (bc),a			;9922	02 	. 
	ld (bc),a			;9923	02 	. 
	ld (bc),a			;9924	02 	. 
	ld (bc),a			;9925	02 	. 
	ld (bc),a			;9926	02 	. 
	ld (bc),a			;9927	02 	. 
	ld (bc),a			;9928	02 	. 
	ld (bc),a			;9929	02 	. 
	ld (bc),a			;992a	02 	. 
	ld (bc),a			;992b	02 	. 
	ld (bc),a			;992c	02 	. 
	ld (bc),a			;992d	02 	. 
	ld (bc),a			;992e	02 	. 
	ld (bc),a			;992f	02 	. 
	ld (bc),a			;9930	02 	. 
	ld (bc),a			;9931	02 	. 
	ld (bc),a			;9932	02 	. 
	ld (bc),a			;9933	02 	. 
	ld (bc),a			;9934	02 	. 
	ld (bc),a			;9935	02 	. 
	ld (bc),a			;9936	02 	. 
	ld (bc),a			;9937	02 	. 
	ld (bc),a			;9938	02 	. 
	ld (bc),a			;9939	02 	. 
	ld (bc),a			;993a	02 	. 
	ld (bc),a			;993b	02 	. 
	ld (bc),a			;993c	02 	. 
	ld (bc),a			;993d	02 	. 
	ld (bc),a			;993e	02 	. 
	ld (bc),a			;993f	02 	. 
	ld (bc),a			;9940	02 	. 
	ld (bc),a			;9941	02 	. 
	ld (bc),a			;9942	02 	. 
	ld (bc),a			;9943	02 	. 
	ld (bc),a			;9944	02 	. 
	ld (bc),a			;9945	02 	. 
	ld (bc),a			;9946	02 	. 
	ld (bc),a			;9947	02 	. 
	ld (bc),a			;9948	02 	. 
	ld (bc),a			;9949	02 	. 
	ld (bc),a			;994a	02 	. 
	ld (bc),a			;994b	02 	. 
	ld (bc),a			;994c	02 	. 
	ld (bc),a			;994d	02 	. 
	ld (bc),a			;994e	02 	. 
	ld (bc),a			;994f	02 	. 
	ld (bc),a			;9950	02 	. 
	ld (bc),a			;9951	02 	. 
	ld (bc),a			;9952	02 	. 
	ld (bc),a			;9953	02 	. 
	ld (bc),a			;9954	02 	. 
	ld (bc),a			;9955	02 	. 
	ld (bc),a			;9956	02 	. 
	ld (bc),a			;9957	02 	. 
	ld (bc),a			;9958	02 	. 
	ld (bc),a			;9959	02 	. 
	ld (bc),a			;995a	02 	. 
	ld (bc),a			;995b	02 	. 
	ld (bc),a			;995c	02 	. 
	ld (bc),a			;995d	02 	. 
	ld (bc),a			;995e	02 	. 
	ld (bc),a			;995f	02 	. 
	ld (bc),a			;9960	02 	. 
	ld (bc),a			;9961	02 	. 
	ld (bc),a			;9962	02 	. 
	ld (bc),a			;9963	02 	. 
	ld (bc),a			;9964	02 	. 
	ld (bc),a			;9965	02 	. 
	ld (bc),a			;9966	02 	. 
	ld (bc),a			;9967	02 	. 
	ld (bc),a			;9968	02 	. 
	ld (bc),a			;9969	02 	. 
	ld (bc),a			;996a	02 	. 
	ld (bc),a			;996b	02 	. 
	ld (bc),a			;996c	02 	. 
	ld (bc),a			;996d	02 	. 
	ld (bc),a			;996e	02 	. 
	ld (bc),a			;996f	02 	. 
	ld (bc),a			;9970	02 	. 
	ld (bc),a			;9971	02 	. 
	ld (bc),a			;9972	02 	. 
	ld (bc),a			;9973	02 	. 
	ld (bc),a			;9974	02 	. 
	ld (bc),a			;9975	02 	. 
	ld (bc),a			;9976	02 	. 
	ld (bc),a			;9977	02 	. 
	ld (bc),a			;9978	02 	. 
	ld (bc),a			;9979	02 	. 
	ld (bc),a			;997a	02 	. 
	ld (bc),a			;997b	02 	. 
	ld (bc),a			;997c	02 	. 
	ld (bc),a			;997d	02 	. 
	ld (bc),a			;997e	02 	. 
	ld (bc),a			;997f	02 	. 
	ld (bc),a			;9980	02 	. 
	ld (bc),a			;9981	02 	. 
	ld (bc),a			;9982	02 	. 
	ld (bc),a			;9983	02 	. 
	ld (bc),a			;9984	02 	. 
	ld (bc),a			;9985	02 	. 
	ld (bc),a			;9986	02 	. 
	ld (bc),a			;9987	02 	. 
	ld (bc),a			;9988	02 	. 
	ld (bc),a			;9989	02 	. 
	ld (bc),a			;998a	02 	. 
	ld (bc),a			;998b	02 	. 
	ld (bc),a			;998c	02 	. 
	ld (bc),a			;998d	02 	. 
	ld (bc),a			;998e	02 	. 
	ld (bc),a			;998f	02 	. 
	ld (bc),a			;9990	02 	. 
	ld (bc),a			;9991	02 	. 
	ld (bc),a			;9992	02 	. 
	ld (bc),a			;9993	02 	. 
	ld (bc),a			;9994	02 	. 
	ld (bc),a			;9995	02 	. 
	ld (bc),a			;9996	02 	. 
	ld (bc),a			;9997	02 	. 
	ld (bc),a			;9998	02 	. 
	ld (bc),a			;9999	02 	. 
	ld (bc),a			;999a	02 	. 
	ld (bc),a			;999b	02 	. 
	ld (bc),a			;999c	02 	. 
	ld (bc),a			;999d	02 	. 
	ld (bc),a			;999e	02 	. 
	ld (bc),a			;999f	02 	. 
	ld (bc),a			;99a0	02 	. 
	ld (bc),a			;99a1	02 	. 
	ld (bc),a			;99a2	02 	. 
	ld (bc),a			;99a3	02 	. 
	ld (bc),a			;99a4	02 	. 
	ld (bc),a			;99a5	02 	. 
	ld (bc),a			;99a6	02 	. 
	ld (bc),a			;99a7	02 	. 
	ld (bc),a			;99a8	02 	. 
	ld (bc),a			;99a9	02 	. 
	ld (bc),a			;99aa	02 	. 
	ld (bc),a			;99ab	02 	. 
	ld (bc),a			;99ac	02 	. 
	ld (bc),a			;99ad	02 	. 
	ld (bc),a			;99ae	02 	. 
	ld (bc),a			;99af	02 	. 
	ld (bc),a			;99b0	02 	. 
	ld (bc),a			;99b1	02 	. 
	ld (bc),a			;99b2	02 	. 
	ld (bc),a			;99b3	02 	. 
	ld (bc),a			;99b4	02 	. 
	ld (bc),a			;99b5	02 	. 
	ld (bc),a			;99b6	02 	. 
	ld (bc),a			;99b7	02 	. 
	ld (bc),a			;99b8	02 	. 
	ld (bc),a			;99b9	02 	. 
	ld (bc),a			;99ba	02 	. 
	ld (bc),a			;99bb	02 	. 
	ld (bc),a			;99bc	02 	. 
	ld (bc),a			;99bd	02 	. 
	ld (bc),a			;99be	02 	. 
	ld (bc),a			;99bf	02 	. 
	ld (bc),a			;99c0	02 	. 
	ld (bc),a			;99c1	02 	. 
	ld (bc),a			;99c2	02 	. 
	ld (bc),a			;99c3	02 	. 
	ld (bc),a			;99c4	02 	. 
	ld (bc),a			;99c5	02 	. 
	ld (bc),a			;99c6	02 	. 
	ld (bc),a			;99c7	02 	. 
	ld (bc),a			;99c8	02 	. 
	ld (bc),a			;99c9	02 	. 
	ld (bc),a			;99ca	02 	. 
	ld (bc),a			;99cb	02 	. 
	ld (bc),a			;99cc	02 	. 
	ld (bc),a			;99cd	02 	. 
	ld (bc),a			;99ce	02 	. 
	ld (bc),a			;99cf	02 	. 
	ld (bc),a			;99d0	02 	. 
	ld (bc),a			;99d1	02 	. 
	ld (bc),a			;99d2	02 	. 
	ld (bc),a			;99d3	02 	. 
	ld (bc),a			;99d4	02 	. 
	ld (bc),a			;99d5	02 	. 
	ld (bc),a			;99d6	02 	. 
	ld (bc),a			;99d7	02 	. 
	ld (bc),a			;99d8	02 	. 
	ld (bc),a			;99d9	02 	. 
	ld (bc),a			;99da	02 	. 
	ld (bc),a			;99db	02 	. 
	ld (bc),a			;99dc	02 	. 
	ld (bc),a			;99dd	02 	. 
	ld (bc),a			;99de	02 	. 
	ld (bc),a			;99df	02 	. 
	ld (bc),a			;99e0	02 	. 
	ld (bc),a			;99e1	02 	. 
	ld (bc),a			;99e2	02 	. 
	ld (bc),a			;99e3	02 	. 
	ld (bc),a			;99e4	02 	. 
	ld (bc),a			;99e5	02 	. 
	ld (bc),a			;99e6	02 	. 
	ld (bc),a			;99e7	02 	. 
	ld (bc),a			;99e8	02 	. 
	ld (bc),a			;99e9	02 	. 
	ld (bc),a			;99ea	02 	. 
	ld (bc),a			;99eb	02 	. 
	ld (bc),a			;99ec	02 	. 
	ld (bc),a			;99ed	02 	. 
	ld (bc),a			;99ee	02 	. 
	ld (bc),a			;99ef	02 	. 
	ld (bc),a			;99f0	02 	. 
	ld (bc),a			;99f1	02 	. 
	ld (bc),a			;99f2	02 	. 
	ld (bc),a			;99f3	02 	. 
	ld (bc),a			;99f4	02 	. 
	ld (bc),a			;99f5	02 	. 
	ld (bc),a			;99f6	02 	. 
	ld (bc),a			;99f7	02 	. 
	ld (bc),a			;99f8	02 	. 
	ld (bc),a			;99f9	02 	. 
	ld (bc),a			;99fa	02 	. 
	ld (bc),a			;99fb	02 	. 
	ld (bc),a			;99fc	02 	. 
	ld (bc),a			;99fd	02 	. 
	ld (bc),a			;99fe	02 	. 
	ld (bc),a			;99ff	02 	. 
	rst 38h			;9a00	ff 	. 
	nop			;9a01	00 	. 
	rst 38h			;9a02	ff 	. 
	nop			;9a03	00 	. 
	rst 38h			;9a04	ff 	. 
	rlca			;9a05	07 	. 
	rst 38h			;9a06	ff 	. 
	ret po			;9a07	e0 	. 
	rst 38h			;9a08	ff 	. 
	rra			;9a09	1f 	. 
	rst 38h			;9a0a	ff 	. 
	ret m			;9a0b	f8 	. 
	defb 0fdh,03dh,0ffh	;illegal sequence		;9a0c	fd 3d ff 	. = . 
	call m,047c7h		;9a0f	fc c7 47 	. . G 
	ex (sp),hl			;9a12	e3 	. 
	jp po,lfbfbh		;9a13	e2 fb fb 	. . . 
	pop bc			;9a16	c1 	. 
	pop bc			;9a17	c1 	. 
	call sub_85cdh		;9a18	cd cd 85 	. . . 
	add a,l			;9a1b	85 	. 
	rst 10h			;9a1c	d7 	. 
	rst 10h			;9a1d	d7 	. 
	dec b			;9a1e	05 	. 
	dec b			;9a1f	05 	. 
	in a,(0dbh)		;9a20	db db 	. . 
	dec l			;9a22	2d 	- 
	dec l			;9a23	2d 	- 
	set 1,e		;9a24	cb cb 	. . 
	dec (hl)			;9a26	35 	5 
	dec (hl)			;9a27	35 	5 
	out (0d3h),a		;9a28	d3 d3 	. . 
	dec h			;9a2a	25 	% 
	dec h			;9a2b	25 	% 
	ei			;9a2c	fb 	. 
	ld a,e			;9a2d	7b 	{ 
	inc hl			;9a2e	23 	# 
	ld (03bfbh),hl		;9a2f	22 fb 3b 	" . ; 
	daa			;9a32	27 	' 
	inc h			;9a33	24 	$ 
	rst 38h			;9a34	ff 	. 
	rra			;9a35	1f 	. 
	sbc a,a			;9a36	9f 	. 
	sbc a,b			;9a37	98 	. 
	rst 38h			;9a38	ff 	. 
	rlca			;9a39	07 	. 
	rst 38h			;9a3a	ff 	. 
	ret po			;9a3b	e0 	. 
	rst 38h			;9a3c	ff 	. 
	nop			;9a3d	00 	. 
	rst 38h			;9a3e	ff 	. 
	nop			;9a3f	00 	. 
	rst 38h			;9a40	ff 	. 
	nop			;9a41	00 	. 
	rst 38h			;9a42	ff 	. 
	nop			;9a43	00 	. 
	rst 38h			;9a44	ff 	. 
	rlca			;9a45	07 	. 
	rst 38h			;9a46	ff 	. 
	ret po			;9a47	e0 	. 
	rst 38h			;9a48	ff 	. 
	rra			;9a49	1f 	. 
	rst 38h			;9a4a	ff 	. 
	ret m			;9a4b	f8 	. 
	rst 38h			;9a4c	ff 	. 
	ccf			;9a4d	3f 	? 
	cp a			;9a4e	bf 	. 
	cp h			;9a4f	bc 	. 
	rst 0			;9a50	c7 	. 
	ld b,a			;9a51	47 	G 
l9a52h:
	ex (sp),hl			;9a52	e3 	. 
	jp po,l8383h		;9a53	e2 83 83 	. . . 
	rst 18h			;9a56	df 	. 
	rst 18h			;9a57	df 	. 
	or c			;9a58	b1 	. 
	or c			;9a59	b1 	. 
	or e			;9a5a	b3 	. 
	or e			;9a5b	b3 	. 
	xor b			;9a5c	a8 	. 
	xor b			;9a5d	a8 	. 
	ld l,e			;9a5e	6b 	k 
	ld l,e			;9a5f	6b 	k 
	and h			;9a60	a4 	. 
	and h			;9a61	a4 	. 
	in a,(0dbh)		;9a62	db db 	. . 
	and h			;9a64	a4 	. 
	and h			;9a65	a4 	. 
	out (0d3h),a		;9a66	d3 d3 	. . 
	or h			;9a68	b4 	. 
	or h			;9a69	b4 	. 
	set 1,e		;9a6a	cb cb 	. . 
	call z,sub_df4ch		;9a6c	cc 4c df 	. L . 
	sbc a,0e0h		;9a6f	de e0 	. . 
	jr nz,l9a52h		;9a71	20 df 	  . 
	call c,019f9h		;9a73	dc f9 19 	. . . 
	rst 38h			;9a76	ff 	. 
	ret m			;9a77	f8 	. 
	rst 38h			;9a78	ff 	. 
	rlca			;9a79	07 	. 
	rst 38h			;9a7a	ff 	. 
	ret po			;9a7b	e0 	. 
	rst 38h			;9a7c	ff 	. 
	nop			;9a7d	00 	. 
	rst 38h			;9a7e	ff 	. 
	nop			;9a7f	00 	. 
	rst 38h			;9a80	ff 	. 
	nop			;9a81	00 	. 
	rst 38h			;9a82	ff 	. 
	nop			;9a83	00 	. 
	rst 38h			;9a84	ff 	. 
	rlca			;9a85	07 	. 
	rst 38h			;9a86	ff 	. 
	ret po			;9a87	e0 	. 
	rst 38h			;9a88	ff 	. 
	rra			;9a89	1f 	. 
	cp a			;9a8a	bf 	. 
	cp b			;9a8b	b8 	. 
	rst 38h			;9a8c	ff 	. 
	ccf			;9a8d	3f 	? 
	rst 38h			;9a8e	ff 	. 
	call m,047c7h		;9a8f	fc c7 47 	. . G 
	ex (sp),hl			;9a92	e3 	. 
	jp po,lfbfbh		;9a93	e2 fb fb 	. . . 
	pop bc			;9a96	c1 	. 
	pop bc			;9a97	c1 	. 
	defb 0ddh,0ddh,089h	;illegal sequence		;9a98	dd dd 89 	. . . 
	adc a,c			;9a9b	89 	. 
	sbc a,0deh		;9a9c	de de 	. . 
	dec d			;9a9e	15 	. 
	dec d			;9a9f	15 	. 
	set 1,e		;9aa0	cb cb 	. . 
	dec h			;9aa2	25 	% 
	dec h			;9aa3	25 	% 
	out (0d3h),a		;9aa4	d3 d3 	. . 
	dec h			;9aa6	25 	% 
	dec h			;9aa7	25 	% 
	in a,(0dbh)		;9aa8	db db 	. . 
	dec l			;9aaa	2d 	- 
	dec l			;9aab	2d 	- 
	ei			;9aac	fb 	. 
	ld a,e			;9aad	7b 	{ 
	inc sp			;9aae	33 	3 
	ld (03bfbh),a		;9aaf	32 fb 3b 	2 . ; 
	rlca			;9ab2	07 	. 
	inc b			;9ab3	04 	. 
	rst 38h			;9ab4	ff 	. 
	rra			;9ab5	1f 	. 
	sbc a,a			;9ab6	9f 	. 
	sbc a,b			;9ab7	98 	. 
	rst 38h			;9ab8	ff 	. 
	rlca			;9ab9	07 	. 
	rst 38h			;9aba	ff 	. 
	ret po			;9abb	e0 	. 
	rst 38h			;9abc	ff 	. 
	nop			;9abd	00 	. 
	rst 38h			;9abe	ff 	. 
	nop			;9abf	00 	. 
	rst 38h			;9ac0	ff 	. 
	nop			;9ac1	00 	. 
	rst 38h			;9ac2	ff 	. 
	nop			;9ac3	00 	. 
	rst 38h			;9ac4	ff 	. 
	rlca			;9ac5	07 	. 
	rst 38h			;9ac6	ff 	. 
	ret po			;9ac7	e0 	. 
	defb 0fdh,01dh,0ffh	;illegal sequence		;9ac8	fd 1d ff 	. . . 
	ret m			;9acb	f8 	. 
	rst 38h			;9acc	ff 	. 
	ccf			;9acd	3f 	? 
	rst 38h			;9ace	ff 	. 
	call m,047c7h		;9acf	fc c7 47 	. . G 
	ex (sp),hl			;9ad2	e3 	. 
	jp po,l8383h		;9ad3	e2 83 83 	. . . 
	rst 18h			;9ad6	df 	. 
	rst 18h			;9ad7	df 	. 
	and c			;9ad8	a1 	. 
	and c			;9ad9	a1 	. 
	cp e			;9ada	bb 	. 
	cp e			;9adb	bb 	. 
	and b			;9adc	a0 	. 
	and b			;9add	a0 	. 
	ld a,e			;9ade	7b 	{ 
	ld a,e			;9adf	7b 	{ 
	or h			;9ae0	b4 	. 
	or h			;9ae1	b4 	. 
	out (0d3h),a		;9ae2	d3 d3 	. . 
	xor h			;9ae4	ac 	. 
	xor h			;9ae5	ac 	. 
	set 1,e		;9ae6	cb cb 	. . 
	and h			;9ae8	a4 	. 
	and h			;9ae9	a4 	. 
	in a,(0dbh)		;9aea	db db 	. . 
	call nz,sub_df44h		;9aec	c4 44 df 	. D . 
	sbc a,0e4h		;9aef	de e4 	. . 
	inc h			;9af1	24 	$ 
	rst 18h			;9af2	df 	. 
	call c,019f9h		;9af3	dc f9 19 	. . . 
	rst 38h			;9af6	ff 	. 
	ret m			;9af7	f8 	. 
	rst 38h			;9af8	ff 	. 
	rlca			;9af9	07 	. 
	rst 38h			;9afa	ff 	. 
	ret po			;9afb	e0 	. 
	rst 38h			;9afc	ff 	. 
	nop			;9afd	00 	. 
	rst 38h			;9afe	ff 	. 
	nop			;9aff	00 	. 
	rst 38h			;9b00	ff 	. 
	ld bc,l80ffh		;9b01	01 ff 80 	. . . 
	cp 002h		;9b04	fe 02 	. . 
	ld a,a			;9b06	7f 	 
	ld b,b			;9b07	40 	@ 
	cp 006h		;9b08	fe 06 	. . 
	ld a,a			;9b0a	7f 	 
	ld b,b			;9b0b	40 	@ 
	rst 38h			;9b0c	ff 	. 
	ld bc,l80ffh		;9b0d	01 ff 80 	. . . 
	rst 38h			;9b10	ff 	. 
	inc bc			;9b11	03 	. 
	rst 38h			;9b12	ff 	. 
	ret nz			;9b13	c0 	. 
	cp 006h		;9b14	fe 06 	. . 
	cp a			;9b16	bf 	. 
	add a,b			;9b17	80 	. 
	rst 38h			;9b18	ff 	. 
	rlca			;9b19	07 	. 
	rst 38h			;9b1a	ff 	. 
	ret nz			;9b1b	c0 	. 
	rst 38h			;9b1c	ff 	. 
	dec b			;9b1d	05 	. 
	rst 38h			;9b1e	ff 	. 
	ret nz			;9b1f	c0 	. 
	rst 38h			;9b20	ff 	. 
	rrca			;9b21	0f 	. 
	rst 38h			;9b22	ff 	. 
	ret nz			;9b23	c0 	. 
	rst 38h			;9b24	ff 	. 
	rrca			;9b25	0f 	. 
	rst 38h			;9b26	ff 	. 
	ret po			;9b27	e0 	. 
	push af			;9b28	f5 	. 
	dec b			;9b29	05 	. 
	ld e,a			;9b2a	5f 	_ 
	ld d,b			;9b2b	50 	P 
	rst 38h			;9b2c	ff 	. 
	ld bc,l80ffh		;9b2d	01 ff 80 	. . . 
	rst 38h			;9b30	ff 	. 
	inc bc			;9b31	03 	. 
	rst 38h			;9b32	ff 	. 
	add a,b			;9b33	80 	. 
	rst 38h			;9b34	ff 	. 
	inc bc			;9b35	03 	. 
	rst 38h			;9b36	ff 	. 
	add a,b			;9b37	80 	. 
	rst 38h			;9b38	ff 	. 
	ld bc,lc0ffh		;9b39	01 ff c0 	. . . 
	rst 38h			;9b3c	ff 	. 
	nop			;9b3d	00 	. 
	rst 38h			;9b3e	ff 	. 
	nop			;9b3f	00 	. 
	rst 38h			;9b40	ff 	. 
	ld bc,l80ffh		;9b41	01 ff 80 	. . . 
	rst 38h			;9b44	ff 	. 
	inc bc			;9b45	03 	. 
	rst 38h			;9b46	ff 	. 
	ret nz			;9b47	c0 	. 
	rst 38h			;9b48	ff 	. 
	rlca			;9b49	07 	. 
	rst 38h			;9b4a	ff 	. 
	ret nz			;9b4b	c0 	. 
	rst 38h			;9b4c	ff 	. 
	ld bc,l80ffh		;9b4d	01 ff 80 	. . . 
	rst 38h			;9b50	ff 	. 
	inc bc			;9b51	03 	. 
	rst 38h			;9b52	ff 	. 
	ret nz			;9b53	c0 	. 
	rst 38h			;9b54	ff 	. 
	rlca			;9b55	07 	. 
	rst 38h			;9b56	ff 	. 
	ret nz			;9b57	c0 	. 
	rst 38h			;9b58	ff 	. 
	rlca			;9b59	07 	. 
	rst 38h			;9b5a	ff 	. 
	ret nz			;9b5b	c0 	. 
	rst 38h			;9b5c	ff 	. 
	dec b			;9b5d	05 	. 
	rst 38h			;9b5e	ff 	. 
	ret nz			;9b5f	c0 	. 
	rst 38h			;9b60	ff 	. 
	rrca			;9b61	0f 	. 
	rst 38h			;9b62	ff 	. 
	ret po			;9b63	e0 	. 
	rst 38h			;9b64	ff 	. 
	rrca			;9b65	0f 	. 
	rst 38h			;9b66	ff 	. 
	ret po			;9b67	e0 	. 
	push af			;9b68	f5 	. 
	dec b			;9b69	05 	. 
	ld e,a			;9b6a	5f 	_ 
	ld d,b			;9b6b	50 	P 
	rst 38h			;9b6c	ff 	. 
	ld bc,l80ffh		;9b6d	01 ff 80 	. . . 
	rst 38h			;9b70	ff 	. 
	inc bc			;9b71	03 	. 
	rst 38h			;9b72	ff 	. 
	add a,b			;9b73	80 	. 
	rst 38h			;9b74	ff 	. 
	inc bc			;9b75	03 	. 
	rst 38h			;9b76	ff 	. 
	ret nz			;9b77	c0 	. 
	rst 38h			;9b78	ff 	. 
	inc bc			;9b79	03 	. 
	rst 38h			;9b7a	ff 	. 
	add a,b			;9b7b	80 	. 
	rst 38h			;9b7c	ff 	. 
	nop			;9b7d	00 	. 
	rst 38h			;9b7e	ff 	. 
	nop			;9b7f	00 	. 
	rst 38h			;9b80	ff 	. 
	ld bc,l80ffh		;9b81	01 ff 80 	. . . 
	rst 38h			;9b84	ff 	. 
	inc bc			;9b85	03 	. 
	rst 38h			;9b86	ff 	. 
	ret nz			;9b87	c0 	. 
	rst 38h			;9b88	ff 	. 
	inc bc			;9b89	03 	. 
	rst 38h			;9b8a	ff 	. 
	ret po			;9b8b	e0 	. 
	rst 38h			;9b8c	ff 	. 
	ld bc,l80ffh		;9b8d	01 ff 80 	. . . 
	rst 38h			;9b90	ff 	. 
	inc bc			;9b91	03 	. 
	rst 38h			;9b92	ff 	. 
	ret po			;9b93	e0 	. 
	rst 38h			;9b94	ff 	. 
	inc bc			;9b95	03 	. 
	rst 38h			;9b96	ff 	. 
	ret po			;9b97	e0 	. 
	rst 38h			;9b98	ff 	. 
	inc bc			;9b99	03 	. 
	rst 38h			;9b9a	ff 	. 
	ret po			;9b9b	e0 	. 
	rst 38h			;9b9c	ff 	. 
	inc bc			;9b9d	03 	. 
	rst 38h			;9b9e	ff 	. 
	and b			;9b9f	a0 	. 
	rst 38h			;9ba0	ff 	. 
	rlca			;9ba1	07 	. 
	rst 38h			;9ba2	ff 	. 
	ret p			;9ba3	f0 	. 
	rst 38h			;9ba4	ff 	. 
	rlca			;9ba5	07 	. 
	rst 38h			;9ba6	ff 	. 
	ret p			;9ba7	f0 	. 
	jp m,laf0ah		;9ba8	fa 0a af 	. . . 
	and b			;9bab	a0 	. 
	rst 38h			;9bac	ff 	. 
	ld bc,l80ffh		;9bad	01 ff 80 	. . . 
	rst 38h			;9bb0	ff 	. 
	ld bc,lc0ffh		;9bb1	01 ff c0 	. . . 
	rst 38h			;9bb4	ff 	. 
	inc bc			;9bb5	03 	. 
	rst 38h			;9bb6	ff 	. 
	ret nz			;9bb7	c0 	. 
	rst 38h			;9bb8	ff 	. 
	ld bc,lc0ffh		;9bb9	01 ff c0 	. . . 
	rst 38h			;9bbc	ff 	. 
	nop			;9bbd	00 	. 
	rst 38h			;9bbe	ff 	. 
	nop			;9bbf	00 	. 
	rst 38h			;9bc0	ff 	. 
	ld bc,l80ffh		;9bc1	01 ff 80 	. . . 
	cp 002h		;9bc4	fe 02 	. . 
	ld a,a			;9bc6	7f 	 
	ld b,b			;9bc7	40 	@ 
	cp 002h		;9bc8	fe 02 	. . 
	ld a,a			;9bca	7f 	 
	ld h,b			;9bcb	60 	` 
	rst 38h			;9bcc	ff 	. 
	ld bc,l80ffh		;9bcd	01 ff 80 	. . . 
	rst 38h			;9bd0	ff 	. 
	inc bc			;9bd1	03 	. 
	rst 38h			;9bd2	ff 	. 
	ret po			;9bd3	e0 	. 
	defb 0fdh,001h,07fh	;illegal sequence		;9bd4	fd 01 7f 	. .  
	ld h,b			;9bd7	60 	` 
	rst 38h			;9bd8	ff 	. 
	inc bc			;9bd9	03 	. 
	rst 38h			;9bda	ff 	. 
	ret po			;9bdb	e0 	. 
	rst 38h			;9bdc	ff 	. 
	inc bc			;9bdd	03 	. 
	rst 38h			;9bde	ff 	. 
	and b			;9bdf	a0 	. 
	rst 38h			;9be0	ff 	. 
	inc bc			;9be1	03 	. 
	rst 38h			;9be2	ff 	. 
	ret p			;9be3	f0 	. 
	rst 38h			;9be4	ff 	. 
	rlca			;9be5	07 	. 
	rst 38h			;9be6	ff 	. 
	ret p			;9be7	f0 	. 
	jp m,laf0ah		;9be8	fa 0a af 	. . . 
	and b			;9beb	a0 	. 
	rst 38h			;9bec	ff 	. 
	ld bc,l80ffh		;9bed	01 ff 80 	. . . 
	rst 38h			;9bf0	ff 	. 
	ld bc,lc0ffh		;9bf1	01 ff c0 	. . . 
	rst 38h			;9bf4	ff 	. 
	ld bc,lc0ffh		;9bf5	01 ff c0 	. . . 
	rst 38h			;9bf8	ff 	. 
	inc bc			;9bf9	03 	. 
	rst 38h			;9bfa	ff 	. 
	add a,b			;9bfb	80 	. 
	rst 38h			;9bfc	ff 	. 
	nop			;9bfd	00 	. 
	rst 38h			;9bfe	ff 	. 
	nop			;9bff	00 	. 
	rst 38h			;9c00	ff 	. 
	ld bc,l80ffh		;9c01	01 ff 80 	. . . 
	cp 002h		;9c04	fe 02 	. . 
	ld a,a			;9c06	7f 	 
	ld b,b			;9c07	40 	@ 
	cp 006h		;9c08	fe 06 	. . 
	ld a,a			;9c0a	7f 	 
	ld b,b			;9c0b	40 	@ 
	rst 38h			;9c0c	ff 	. 
	ld bc,l80ffh		;9c0d	01 ff 80 	. . . 
	cp 006h		;9c10	fe 06 	. . 
	cp a			;9c12	bf 	. 
	and b			;9c13	a0 	. 
	rst 38h			;9c14	ff 	. 
	rrca			;9c15	0f 	. 
	rst 38h			;9c16	ff 	. 
	ret p			;9c17	f0 	. 
	rst 38h			;9c18	ff 	. 
	dec de			;9c19	1b 	. 
	rst 38h			;9c1a	ff 	. 
	ret c			;9c1b	d8 	. 
	rst 38h			;9c1c	ff 	. 
	ld de,l88ffh		;9c1d	11 ff 88 	. . . 
	rst 38h			;9c20	ff 	. 
	inc sp			;9c21	33 	3 
	rst 38h			;9c22	ff 	. 
	ret z			;9c23	c8 	. 
	rst 38h			;9c24	ff 	. 
	rlca			;9c25	07 	. 
	rst 18h			;9c26	df 	. 
	ret nz			;9c27	c0 	. 
	push af			;9c28	f5 	. 
	dec b			;9c29	05 	. 
	ld a,a			;9c2a	7f 	 
	ld (hl),b			;9c2b	70 	p 
	rst 38h			;9c2c	ff 	. 
	ld e,0ffh		;9c2d	1e ff 	. . 
	ret nz			;9c2f	c0 	. 
	rst 38h			;9c30	ff 	. 
	djnz $+1		;9c31	10 ff 	. . 
	ld b,b			;9c33	40 	@ 
	rst 38h			;9c34	ff 	. 
	jr $+1		;9c35	18 ff 	. . 
	ld (hl),b			;9c37	70 	p 
	rst 38h			;9c38	ff 	. 
	nop			;9c39	00 	. 
	rst 38h			;9c3a	ff 	. 
	ld h,b			;9c3b	60 	` 
	rst 38h			;9c3c	ff 	. 
	nop			;9c3d	00 	. 
	rst 38h			;9c3e	ff 	. 
	nop			;9c3f	00 	. 
	rst 38h			;9c40	ff 	. 
	ld bc,l80ffh		;9c41	01 ff 80 	. . . 
	rst 38h			;9c44	ff 	. 
	inc bc			;9c45	03 	. 
	rst 38h			;9c46	ff 	. 
	ret nz			;9c47	c0 	. 
	rst 38h			;9c48	ff 	. 
	rlca			;9c49	07 	. 
	rst 38h			;9c4a	ff 	. 
	ret nz			;9c4b	c0 	. 
	rst 38h			;9c4c	ff 	. 
	ld bc,l80ffh		;9c4d	01 ff 80 	. . . 
	rst 38h			;9c50	ff 	. 
	rlca			;9c51	07 	. 
	rst 38h			;9c52	ff 	. 
	ret po			;9c53	e0 	. 
	rst 38h			;9c54	ff 	. 
	rrca			;9c55	0f 	. 
	rst 38h			;9c56	ff 	. 
	ret p			;9c57	f0 	. 
	rst 38h			;9c58	ff 	. 
	dec de			;9c59	1b 	. 
	rst 38h			;9c5a	ff 	. 
	ret nc			;9c5b	d0 	. 
	rst 38h			;9c5c	ff 	. 
	ld de,l98ffh		;9c5d	11 ff 98 	. . . 
	rst 38h			;9c60	ff 	. 
	inc de			;9c61	13 	. 
	rst 38h			;9c62	ff 	. 
	call z,007ffh		;9c63	cc ff 07 	. . . 
	rst 38h			;9c66	ff 	. 
	ret po			;9c67	e0 	. 
	rst 30h			;9c68	f7 	. 
	rlca			;9c69	07 	. 
	cp a			;9c6a	bf 	. 
	and b			;9c6b	a0 	. 
	defb 0fdh,00dh,07fh	;illegal sequence		;9c6c	fd 0d 7f 	. .  
	ld (hl),b			;9c6f	70 	p 
	rst 38h			;9c70	ff 	. 
	jr $+1		;9c71	18 ff 	. . 
	inc e			;9c73	1c 	. 
	rst 38h			;9c74	ff 	. 
	jr $+1		;9c75	18 ff 	. . 
	jr $+1		;9c77	18 ff 	. . 
	inc c			;9c79	0c 	. 
	rst 38h			;9c7a	ff 	. 
	nop			;9c7b	00 	. 
	rst 38h			;9c7c	ff 	. 
	nop			;9c7d	00 	. 
	rst 38h			;9c7e	ff 	. 
	nop			;9c7f	00 	. 
	rst 38h			;9c80	ff 	. 
	ld bc,l80ffh		;9c81	01 ff 80 	. . . 
	rst 38h			;9c84	ff 	. 
	inc bc			;9c85	03 	. 
	rst 38h			;9c86	ff 	. 
	ret nz			;9c87	c0 	. 
	rst 38h			;9c88	ff 	. 
	inc bc			;9c89	03 	. 
	rst 38h			;9c8a	ff 	. 
	ret po			;9c8b	e0 	. 
	rst 38h			;9c8c	ff 	. 
	ld bc,l80ffh		;9c8d	01 ff 80 	. . . 
	rst 38h			;9c90	ff 	. 
	rlca			;9c91	07 	. 
	rst 38h			;9c92	ff 	. 
	ret po			;9c93	e0 	. 
	rst 38h			;9c94	ff 	. 
	rrca			;9c95	0f 	. 
	rst 38h			;9c96	ff 	. 
	ret m			;9c97	f8 	. 
	rst 38h			;9c98	ff 	. 
	dec bc			;9c99	0b 	. 
	rst 38h			;9c9a	ff 	. 
	call z,019ffh		;9c9b	cc ff 19 	. . . 
	rst 38h			;9c9e	ff 	. 
	add a,h			;9c9f	84 	. 
	rst 38h			;9ca0	ff 	. 
	inc sp			;9ca1	33 	3 
	rst 38h			;9ca2	ff 	. 
	ret nz			;9ca3	c0 	. 
	rst 38h			;9ca4	ff 	. 
	rlca			;9ca5	07 	. 
	rst 38h			;9ca6	ff 	. 
	ret po			;9ca7	e0 	. 
	ei			;9ca8	fb 	. 
	inc de			;9ca9	13 	. 
	rst 28h			;9caa	ef 	. 
	ret po			;9cab	e0 	. 
	cp 01eh		;9cac	fe 1e 	. . 
	cp a			;9cae	bf 	. 
	and b			;9caf	a0 	. 
	rst 38h			;9cb0	ff 	. 
	add hl,de			;9cb1	19 	. 
	rst 38h			;9cb2	ff 	. 
	ret p			;9cb3	f0 	. 
	rst 38h			;9cb4	ff 	. 
	nop			;9cb5	00 	. 
	rst 38h			;9cb6	ff 	. 
	jr $+1		;9cb7	18 ff 	. . 
	nop			;9cb9	00 	. 
	rst 38h			;9cba	ff 	. 
	jr c,$+1		;9cbb	38 ff 	8 . 
	nop			;9cbd	00 	. 
	rst 38h			;9cbe	ff 	. 
	nop			;9cbf	00 	. 
	rst 38h			;9cc0	ff 	. 
	ld bc,l80ffh		;9cc1	01 ff 80 	. . . 
	cp 002h		;9cc4	fe 02 	. . 
	ld a,a			;9cc6	7f 	 
	ld b,b			;9cc7	40 	@ 
	cp 002h		;9cc8	fe 02 	. . 
	ld a,a			;9cca	7f 	 
	ld h,b			;9ccb	60 	` 
	rst 38h			;9ccc	ff 	. 
	ld bc,l80ffh		;9ccd	01 ff 80 	. . . 
	defb 0fdh,005h,07fh	;illegal sequence		;9cd0	fd 05 7f 	. .  
	ld h,b			;9cd3	60 	` 
	rst 38h			;9cd4	ff 	. 
	rrca			;9cd5	0f 	. 
	rst 38h			;9cd6	ff 	. 
	ret p			;9cd7	f0 	. 
	rst 38h			;9cd8	ff 	. 
	dec bc			;9cd9	0b 	. 
	rst 38h			;9cda	ff 	. 
	ret c			;9cdb	d8 	. 
	rst 38h			;9cdc	ff 	. 
	add hl,de			;9cdd	19 	. 
	rst 38h			;9cde	ff 	. 
	adc a,b			;9cdf	88 	. 
	rst 38h			;9ce0	ff 	. 
	inc bc			;9ce1	03 	. 
	rst 38h			;9ce2	ff 	. 
	ret z			;9ce3	c8 	. 
	ei			;9ce4	fb 	. 
	inc bc			;9ce5	03 	. 
	rst 38h			;9ce6	ff 	. 
	ret po			;9ce7	e0 	. 
	cp 00eh		;9ce8	fe 0e 	. . 
	xor a			;9cea	af 	. 
	and b			;9ceb	a0 	. 
	rst 38h			;9cec	ff 	. 
	inc bc			;9ced	03 	. 
	rst 38h			;9cee	ff 	. 
	ld a,h			;9cef	7c 	| 
	rst 38h			;9cf0	ff 	. 
	ld (bc),a			;9cf1	02 	. 
	rst 38h			;9cf2	ff 	. 
	inc c			;9cf3	0c 	. 
	rst 38h			;9cf4	ff 	. 
	ld c,0ffh		;9cf5	0e ff 	. . 
	ex af,af'			;9cf7	08 	. 
	rst 38h			;9cf8	ff 	. 
	ld b,0ffh		;9cf9	06 ff 	. . 
	nop			;9cfb	00 	. 
	rst 38h			;9cfc	ff 	. 
	nop			;9cfd	00 	. 
	rst 38h			;9cfe	ff 	. 
	nop			;9cff	00 	. 
	rst 38h			;9d00	ff 	. 
	nop			;9d01	00 	. 
	rst 38h			;9d02	ff 	. 
	nop			;9d03	00 	. 
	rst 38h			;9d04	ff 	. 
	nop			;9d05	00 	. 
	rst 38h			;9d06	ff 	. 
	nop			;9d07	00 	. 
	rst 38h			;9d08	ff 	. 
	ld bc,l80ffh		;9d09	01 ff 80 	. . . 
	cp 002h		;9d0c	fe 02 	. . 
	ld a,a			;9d0e	7f 	 
	ld b,b			;9d0f	40 	@ 
	cp 006h		;9d10	fe 06 	. . 
	ld a,a			;9d12	7f 	 
	ld b,b			;9d13	40 	@ 
	rst 38h			;9d14	ff 	. 
	ld bc,l8cffh		;9d15	01 ff 8c 	. . . 
	rst 38h			;9d18	ff 	. 
	scf			;9d19	37 	7 
	cp a			;9d1a	bf 	. 
	cp h			;9d1b	bc 	. 
	cp 03eh		;9d1c	fe 3e 	. > 
	rst 38h			;9d1e	ff 	. 
	ret p			;9d1f	f0 	. 
	rst 38h			;9d20	ff 	. 
	inc bc			;9d21	03 	. 
	xor a			;9d22	af 	. 
	and b			;9d23	a0 	. 
	cp 000h		;9d24	fe 00 	. . 
	rst 38h			;9d26	ff 	. 
	ret m			;9d27	f8 	. 
	rst 30h			;9d28	f7 	. 
	rla			;9d29	17 	. 
	rst 38h			;9d2a	ff 	. 
	ret m			;9d2b	f8 	. 
	rst 38h			;9d2c	ff 	. 
	inc bc			;9d2d	03 	. 
	rst 38h			;9d2e	ff 	. 
	ret p			;9d2f	f0 	. 
	rst 38h			;9d30	ff 	. 
	rrca			;9d31	0f 	. 
	rst 38h			;9d32	ff 	. 
	ret po			;9d33	e0 	. 
	rst 38h			;9d34	ff 	. 
	inc b			;9d35	04 	. 
	rst 38h			;9d36	ff 	. 
	add a,b			;9d37	80 	. 
	rst 38h			;9d38	ff 	. 
	ld b,0ffh		;9d39	06 ff 	. . 
	ret nz			;9d3b	c0 	. 
	rst 38h			;9d3c	ff 	. 
	nop			;9d3d	00 	. 
	rst 38h			;9d3e	ff 	. 
	nop			;9d3f	00 	. 
	rst 38h			;9d40	ff 	. 
	nop			;9d41	00 	. 
	rst 38h			;9d42	ff 	. 
	nop			;9d43	00 	. 
	rst 38h			;9d44	ff 	. 
	nop			;9d45	00 	. 
	rst 38h			;9d46	ff 	. 
	nop			;9d47	00 	. 
	rst 38h			;9d48	ff 	. 
	ld bc,l80ffh		;9d49	01 ff 80 	. . . 
	rst 38h			;9d4c	ff 	. 
	inc bc			;9d4d	03 	. 
	rst 38h			;9d4e	ff 	. 
	ret nz			;9d4f	c0 	. 
	rst 38h			;9d50	ff 	. 
	rlca			;9d51	07 	. 
	rst 38h			;9d52	ff 	. 
	ret nz			;9d53	c0 	. 
	rst 38h			;9d54	ff 	. 
	ld sp,l86ffh		;9d55	31 ff 86 	1 . . 
	rst 38h			;9d58	ff 	. 
	ccf			;9d59	3f 	? 
	rst 38h			;9d5a	ff 	. 
	cp 0ffh		;9d5b	fe ff 	. . 
	rlca			;9d5d	07 	. 
	rst 18h			;9d5e	df 	. 
	ret nc			;9d5f	d0 	. 
	rst 38h			;9d60	ff 	. 
	ld bc,le0efh		;9d61	01 ef e0 	. . . 
	cp 002h		;9d64	fe 02 	. . 
	cp a			;9d66	bf 	. 
	cp b			;9d67	b8 	. 
	rst 30h			;9d68	f7 	. 
	rla			;9d69	17 	. 
	rst 38h			;9d6a	ff 	. 
	ret m			;9d6b	f8 	. 
	rst 38h			;9d6c	ff 	. 
	inc bc			;9d6d	03 	. 
	rst 38h			;9d6e	ff 	. 
	ret p			;9d6f	f0 	. 
	rst 38h			;9d70	ff 	. 
	rrca			;9d71	0f 	. 
	rst 38h			;9d72	ff 	. 
	ret po			;9d73	e0 	. 
	rst 38h			;9d74	ff 	. 
	inc b			;9d75	04 	. 
	rst 38h			;9d76	ff 	. 
	add a,b			;9d77	80 	. 
	rst 38h			;9d78	ff 	. 
	ld b,0ffh		;9d79	06 ff 	. . 
	ret nz			;9d7b	c0 	. 
	rst 38h			;9d7c	ff 	. 
	nop			;9d7d	00 	. 
	rst 38h			;9d7e	ff 	. 
	nop			;9d7f	00 	. 
	rst 38h			;9d80	ff 	. 
	nop			;9d81	00 	. 
	rst 38h			;9d82	ff 	. 
	nop			;9d83	00 	. 
	rst 38h			;9d84	ff 	. 
	nop			;9d85	00 	. 
	rst 38h			;9d86	ff 	. 
	nop			;9d87	00 	. 
	rst 38h			;9d88	ff 	. 
	ld bc,l80ffh		;9d89	01 ff 80 	. . . 
	rst 38h			;9d8c	ff 	. 
	inc bc			;9d8d	03 	. 
	cp 0c0h		;9d8e	fe c0 	. . 
	rst 38h			;9d90	ff 	. 
	inc bc			;9d91	03 	. 
	rst 38h			;9d92	ff 	. 
	ret po			;9d93	e0 	. 
	rst 38h			;9d94	ff 	. 
	ld sp,l8cffh		;9d95	31 ff 8c 	1 . . 
	rst 38h			;9d98	ff 	. 
	ccf			;9d99	3f 	? 
	rst 38h			;9d9a	ff 	. 
	call m,00dfdh		;9d9b	fc fd 0d 	. . . 
	rst 38h			;9d9e	ff 	. 
	ret p			;9d9f	f0 	. 
	rst 30h			;9da0	f7 	. 
	rlca			;9da1	07 	. 
	rst 38h			;9da2	ff 	. 
	add a,b			;9da3	80 	. 
	cp 01eh		;9da4	fe 1e 	. . 
	rst 18h			;9da6	df 	. 
	ret nz			;9da7	c0 	. 
	rst 38h			;9da8	ff 	. 
	rra			;9da9	1f 	. 
	rst 30h			;9daa	f7 	. 
	call p,00fffh		;9dab	f4 ff 0f 	. . . 
	rst 38h			;9dae	ff 	. 
	ret po			;9daf	e0 	. 
	rst 38h			;9db0	ff 	. 
	rlca			;9db1	07 	. 
	rst 38h			;9db2	ff 	. 
	ret nz			;9db3	c0 	. 
	rst 38h			;9db4	ff 	. 
	ld (bc),a			;9db5	02 	. 
	rst 38h			;9db6	ff 	. 
	ld h,b			;9db7	60 	` 
	rst 38h			;9db8	ff 	. 
	ld b,0ffh		;9db9	06 ff 	. . 
	ret nz			;9dbb	c0 	. 
	rst 38h			;9dbc	ff 	. 
	nop			;9dbd	00 	. 
	rst 38h			;9dbe	ff 	. 
	nop			;9dbf	00 	. 
	rst 38h			;9dc0	ff 	. 
	nop			;9dc1	00 	. 
	rst 38h			;9dc2	ff 	. 
	nop			;9dc3	00 	. 
	rst 38h			;9dc4	ff 	. 
	nop			;9dc5	00 	. 
	rst 38h			;9dc6	ff 	. 
	nop			;9dc7	00 	. 
	rst 38h			;9dc8	ff 	. 
	ld bc,l80ffh		;9dc9	01 ff 80 	. . . 
	cp 002h		;9dcc	fe 02 	. . 
	ld a,a			;9dce	7f 	 
	ld b,b			;9dcf	40 	@ 
	cp 002h		;9dd0	fe 02 	. . 
	ld a,a			;9dd2	7f 	 
	ld h,b			;9dd3	60 	` 
	rst 38h			;9dd4	ff 	. 
	add hl,de			;9dd5	19 	. 
	rst 38h			;9dd6	ff 	. 
	adc a,h			;9dd7	8c 	. 
	defb 0fdh,01dh,0ffh	;illegal sequence		;9dd8	fd 1d ff 	. . . 
	call m,007ffh		;9ddb	fc ff 07 	. . . 
	ld a,a			;9dde	7f 	 
	ld (hl),b			;9ddf	70 	p 
	push af			;9de0	f5 	. 
	dec b			;9de1	05 	. 
	rst 38h			;9de2	ff 	. 
	ret nz			;9de3	c0 	. 
	rst 38h			;9de4	ff 	. 
	rrca			;9de5	0f 	. 
	ld a,a			;9de6	7f 	 
	nop			;9de7	00 	. 
	rst 38h			;9de8	ff 	. 
	rra			;9de9	1f 	. 
	rst 28h			;9dea	ef 	. 
	ret pe			;9deb	e8 	. 
	rst 38h			;9dec	ff 	. 
	rrca			;9ded	0f 	. 
	rst 38h			;9dee	ff 	. 
	ret nz			;9def	c0 	. 
	rst 38h			;9df0	ff 	. 
	rlca			;9df1	07 	. 
	rst 38h			;9df2	ff 	. 
	ret p			;9df3	f0 	. 
	rst 38h			;9df4	ff 	. 
	ld bc,020ffh		;9df5	01 ff 20 	. .   
	rst 38h			;9df8	ff 	. 
	inc bc			;9df9	03 	. 
	rst 38h			;9dfa	ff 	. 
	ld h,b			;9dfb	60 	` 
	rst 38h			;9dfc	ff 	. 
	nop			;9dfd	00 	. 
	rst 38h			;9dfe	ff 	. 
	nop			;9dff	00 	. 
	rst 38h			;9e00	ff 	. 
	nop			;9e01	00 	. 
	rst 38h			;9e02	ff 	. 
	nop			;9e03	00 	. 
	rst 38h			;9e04	ff 	. 
	nop			;9e05	00 	. 
	rst 38h			;9e06	ff 	. 
	nop			;9e07	00 	. 
	rst 38h			;9e08	ff 	. 
	nop			;9e09	00 	. 
	rst 38h			;9e0a	ff 	. 
	nop			;9e0b	00 	. 
	rst 38h			;9e0c	ff 	. 
	nop			;9e0d	00 	. 
	rst 38h			;9e0e	ff 	. 
	nop			;9e0f	00 	. 
	rst 38h			;9e10	ff 	. 
	nop			;9e11	00 	. 
	rst 38h			;9e12	ff 	. 
	nop			;9e13	00 	. 
	rst 38h			;9e14	ff 	. 
	nop			;9e15	00 	. 
	rst 38h			;9e16	ff 	. 
	nop			;9e17	00 	. 
	rst 38h			;9e18	ff 	. 
	nop			;9e19	00 	. 
	rst 38h			;9e1a	ff 	. 
	nop			;9e1b	00 	. 
	rst 38h			;9e1c	ff 	. 
	nop			;9e1d	00 	. 
	rst 38h			;9e1e	ff 	. 
	nop			;9e1f	00 	. 
	rst 38h			;9e20	ff 	. 
	ld a,b			;9e21	78 	x 
	rst 38h			;9e22	ff 	. 
	nop			;9e23	00 	. 
	rst 8			;9e24	cf 	. 
	ld c,a			;9e25	4f 	O 
	rst 38h			;9e26	ff 	. 
	ret nz			;9e27	c0 	. 
	defb 0ddh,05dh	;ld e,ixl		;9e28	dd 5d 	. ] 
	rst 38h			;9e2a	ff 	. 
	ret po			;9e2b	e0 	. 
	rst 30h			;9e2c	f7 	. 
	rst 30h			;9e2d	f7 	. 
	rra			;9e2e	1f 	. 
	inc d			;9e2f	14 	. 
	rst 38h			;9e30	ff 	. 
	rra			;9e31	1f 	. 
	rra			;9e32	1f 	. 
	inc d			;9e33	14 	. 
	cp 01ah		;9e34	fe 1a 	. . 
	ld a,a			;9e36	7f 	 
	ld a,h			;9e37	7c 	| 
	cp 00eh		;9e38	fe 0e 	. . 
	rst 38h			;9e3a	ff 	. 
	ret m			;9e3b	f8 	. 
	rst 38h			;9e3c	ff 	. 
	dec b			;9e3d	05 	. 
	rst 38h			;9e3e	ff 	. 
	add a,b			;9e3f	80 	. 
	rst 38h			;9e40	ff 	. 
	nop			;9e41	00 	. 
	rst 38h			;9e42	ff 	. 
	nop			;9e43	00 	. 
	rst 38h			;9e44	ff 	. 
	nop			;9e45	00 	. 
	rst 38h			;9e46	ff 	. 
	nop			;9e47	00 	. 
	rst 38h			;9e48	ff 	. 
	nop			;9e49	00 	. 
	rst 38h			;9e4a	ff 	. 
	nop			;9e4b	00 	. 
	rst 38h			;9e4c	ff 	. 
	nop			;9e4d	00 	. 
	rst 38h			;9e4e	ff 	. 
	nop			;9e4f	00 	. 
	rst 38h			;9e50	ff 	. 
	nop			;9e51	00 	. 
	rst 38h			;9e52	ff 	. 
	nop			;9e53	00 	. 
	rst 38h			;9e54	ff 	. 
	nop			;9e55	00 	. 
	rst 38h			;9e56	ff 	. 
	nop			;9e57	00 	. 
	rst 38h			;9e58	ff 	. 
	nop			;9e59	00 	. 
	rst 38h			;9e5a	ff 	. 
	nop			;9e5b	00 	. 
	rst 38h			;9e5c	ff 	. 
	nop			;9e5d	00 	. 
	rst 38h			;9e5e	ff 	. 
	ex af,af'			;9e5f	08 	. 
	rst 38h			;9e60	ff 	. 
	ld bc,lbcbfh		;9e61	01 bf bc 	. . . 
	rst 38h			;9e64	ff 	. 
	inc sp			;9e65	33 	3 
	rst 18h			;9e66	df 	. 
	call c,03bfbh		;9e67	dc fb 3b 	. . ; 
	rst 28h			;9e6a	ef 	. 
	ret pe			;9e6b	e8 	. 
	cp 01eh		;9e6c	fe 1e 	. . 
	rst 38h			;9e6e	ff 	. 
	ret m			;9e6f	f8 	. 
	rst 20h			;9e70	e7 	. 
	daa			;9e71	27 	' 
	rst 30h			;9e72	f7 	. 
	ret p			;9e73	f0 	. 
	rst 20h			;9e74	e7 	. 
	ld h,a			;9e75	67 	g 
	rst 38h			;9e76	ff 	. 
	ret p			;9e77	f0 	. 
	rst 38h			;9e78	ff 	. 
	ld a,0ffh		;9e79	3e ff 	> . 
	ret p			;9e7b	f0 	. 
	rst 38h			;9e7c	ff 	. 
	inc c			;9e7d	0c 	. 
	rst 38h			;9e7e	ff 	. 
	nop			;9e7f	00 	. 
	rst 38h			;9e80	ff 	. 
	nop			;9e81	00 	. 
	rst 38h			;9e82	ff 	. 
	nop			;9e83	00 	. 
	rst 38h			;9e84	ff 	. 
	nop			;9e85	00 	. 
	rst 38h			;9e86	ff 	. 
	nop			;9e87	00 	. 
	rst 38h			;9e88	ff 	. 
	nop			;9e89	00 	. 
	rst 38h			;9e8a	ff 	. 
	nop			;9e8b	00 	. 
	rst 38h			;9e8c	ff 	. 
	nop			;9e8d	00 	. 
	rst 38h			;9e8e	ff 	. 
	nop			;9e8f	00 	. 
	rst 38h			;9e90	ff 	. 
	nop			;9e91	00 	. 
	rst 38h			;9e92	ff 	. 
	nop			;9e93	00 	. 
	rst 38h			;9e94	ff 	. 
	nop			;9e95	00 	. 
	rst 38h			;9e96	ff 	. 
	nop			;9e97	00 	. 
	rst 38h			;9e98	ff 	. 
	nop			;9e99	00 	. 
	rst 38h			;9e9a	ff 	. 
	nop			;9e9b	00 	. 
	rst 38h			;9e9c	ff 	. 
	djnz $+1		;9e9d	10 ff 	. . 
	nop			;9e9f	00 	. 
	defb 0fdh,03dh,0ffh	;illegal sequence		;9ea0	fd 3d ff 	. = . 
	add a,b			;9ea3	80 	. 
	ei			;9ea4	fb 	. 
	dec sp			;9ea5	3b 	; 
	rst 38h			;9ea6	ff 	. 
	call z,017f7h		;9ea7	cc f7 17 	. . . 
	rst 18h			;9eaa	df 	. 
	call c,01fffh		;9eab	dc ff 1f 	. . . 
	ld a,a			;9eae	7f 	 
	ld a,b			;9eaf	78 	x 
	rst 28h			;9eb0	ef 	. 
	rrca			;9eb1	0f 	. 
	rst 20h			;9eb2	e7 	. 
	call po,00fffh		;9eb3	e4 ff 0f 	. . . 
	rst 20h			;9eb6	e7 	. 
	and 0ffh		;9eb7	e6 ff 	. . 
	rrca			;9eb9	0f 	. 
	rst 38h			;9eba	ff 	. 
	ld a,h			;9ebb	7c 	| 
	rst 38h			;9ebc	ff 	. 
	nop			;9ebd	00 	. 
	rst 38h			;9ebe	ff 	. 
	jr nc,$+1		;9ebf	30 ff 	0 . 
	nop			;9ec1	00 	. 
	rst 38h			;9ec2	ff 	. 
	nop			;9ec3	00 	. 
	rst 38h			;9ec4	ff 	. 
	nop			;9ec5	00 	. 
	rst 38h			;9ec6	ff 	. 
	nop			;9ec7	00 	. 
	rst 38h			;9ec8	ff 	. 
	nop			;9ec9	00 	. 
	rst 38h			;9eca	ff 	. 
	nop			;9ecb	00 	. 
	rst 38h			;9ecc	ff 	. 
	nop			;9ecd	00 	. 
	rst 38h			;9ece	ff 	. 
	nop			;9ecf	00 	. 
	rst 38h			;9ed0	ff 	. 
	nop			;9ed1	00 	. 
	rst 38h			;9ed2	ff 	. 
	nop			;9ed3	00 	. 
	rst 38h			;9ed4	ff 	. 
	nop			;9ed5	00 	. 
	rst 38h			;9ed6	ff 	. 
	nop			;9ed7	00 	. 
	rst 38h			;9ed8	ff 	. 
	nop			;9ed9	00 	. 
	rst 38h			;9eda	ff 	. 
	nop			;9edb	00 	. 
	rst 38h			;9edc	ff 	. 
	nop			;9edd	00 	. 
l9edeh:
	rst 38h			;9ede	ff 	. 
	nop			;9edf	00 	. 
	rst 38h			;9ee0	ff 	. 
	nop			;9ee1	00 	. 
	rst 38h			;9ee2	ff 	. 
	ld e,0ffh		;9ee3	1e ff 	. . 
	inc bc			;9ee5	03 	. 
	di			;9ee6	f3 	. 
	jp p,007ffh		;9ee7	f2 ff 07 	. . . 
	cp e			;9eea	bb 	. 
	cp d			;9eeb	ba 	. 
	ret m			;9eec	f8 	. 
	jr z,l9edeh		;9eed	28 ef 	( . 
	rst 28h			;9eef	ef 	. 
	ret m			;9ef0	f8 	. 
	jr z,$+1		;9ef1	28 ff 	( . 
	ret m			;9ef3	f8 	. 
	cp 03eh		;9ef4	fe 3e 	. > 
	ld a,a			;9ef6	7f 	 
	ld e,b			;9ef7	58 	X 
	rst 38h			;9ef8	ff 	. 
	rra			;9ef9	1f 	. 
	ld a,a			;9efa	7f 	 
	ld (hl),b			;9efb	70 	p 
	rst 38h			;9efc	ff 	. 
	ld bc,la0ffh		;9efd	01 ff a0 	. . . 
	rst 38h			;9f00	ff 	. 
	ld bc,l80ffh		;9f01	01 ff 80 	. . . 
	cp 002h		;9f04	fe 02 	. . 
	ld a,a			;9f06	7f 	 
	ld b,b			;9f07	40 	@ 
	cp 006h		;9f08	fe 06 	. . 
	ld a,a			;9f0a	7f 	 
	ld b,b			;9f0b	40 	@ 
	rst 38h			;9f0c	ff 	. 
	ld bc,l80ffh		;9f0d	01 ff 80 	. . . 
	rst 38h			;9f10	ff 	. 
	daa			;9f11	27 	' 
	rst 38h			;9f12	ff 	. 
	ret z			;9f13	c8 	. 
	sbc a,01eh		;9f14	de 1e 	. . 
	cp a			;9f16	bf 	. 
	cp b			;9f17	b8 	. 
	ei			;9f18	fb 	. 
	dec de			;9f19	1b 	. 
	rst 30h			;9f1a	f7 	. 
	ret p			;9f1b	f0 	. 
	rst 38h			;9f1c	ff 	. 
	rrca			;9f1d	0f 	. 
	ld a,a			;9f1e	7f 	 
	ld (hl),b			;9f1f	70 	p 
	jp m,ldf02h		;9f20	fa 02 df 	. . . 
	ret nz			;9f23	c0 	. 
	call m,03f00h		;9f24	fc 00 3f 	. . ? 
	nop			;9f27	00 	. 
	cp 000h		;9f28	fe 00 	. . 
	cp a			;9f2a	bf 	. 
	nop			;9f2b	00 	. 
	cp 000h		;9f2c	fe 00 	. . 
	cp a			;9f2e	bf 	. 
	nop			;9f2f	00 	. 
	rst 38h			;9f30	ff 	. 
	inc bc			;9f31	03 	. 
	rst 38h			;9f32	ff 	. 
	ret nz			;9f33	c0 	. 
	rst 38h			;9f34	ff 	. 
	ld bc,040ffh		;9f35	01 ff 40 	. . @ 
	rst 38h			;9f38	ff 	. 
	ld bc,040ffh		;9f39	01 ff 40 	. . @ 
	rst 38h			;9f3c	ff 	. 
	nop			;9f3d	00 	. 
	rst 38h			;9f3e	ff 	. 
	nop			;9f3f	00 	. 
	rst 38h			;9f40	ff 	. 
	ld bc,l80ffh		;9f41	01 ff 80 	. . . 
	rst 38h			;9f44	ff 	. 
	inc bc			;9f45	03 	. 
	rst 38h			;9f46	ff 	. 
	ret nz			;9f47	c0 	. 
	rst 38h			;9f48	ff 	. 
	rlca			;9f49	07 	. 
	rst 38h			;9f4a	ff 	. 
	ret nz			;9f4b	c0 	. 
	rst 38h			;9f4c	ff 	. 
	ld bc,l80ffh		;9f4d	01 ff 80 	. . . 
	rst 38h			;9f50	ff 	. 
	daa			;9f51	27 	' 
	rst 38h			;9f52	ff 	. 
	ret z			;9f53	c8 	. 
	rst 18h			;9f54	df 	. 
	rra			;9f55	1f 	. 
	rst 38h			;9f56	ff 	. 
	ret m			;9f57	f8 	. 
	ei			;9f58	fb 	. 
	dec de			;9f59	1b 	. 
	rst 30h			;9f5a	f7 	. 
	ret p			;9f5b	f0 	. 
	rst 38h			;9f5c	ff 	. 
	rrca			;9f5d	0f 	. 
	ld a,a			;9f5e	7f 	 
	ld (hl),b			;9f5f	70 	p 
	jp m,ldf0ah		;9f60	fa 0a df 	. . . 
	ret nz			;9f63	c0 	. 
	call m,03f00h		;9f64	fc 00 3f 	. . ? 
	nop			;9f67	00 	. 
	cp 000h		;9f68	fe 00 	. . 
	cp a			;9f6a	bf 	. 
	nop			;9f6b	00 	. 
	cp 000h		;9f6c	fe 00 	. . 
	cp a			;9f6e	bf 	. 
	nop			;9f6f	00 	. 
	rst 38h			;9f70	ff 	. 
	inc bc			;9f71	03 	. 
	rst 38h			;9f72	ff 	. 
	ret nz			;9f73	c0 	. 
	rst 38h			;9f74	ff 	. 
	ld bc,040ffh		;9f75	01 ff 40 	. . @ 
	rst 38h			;9f78	ff 	. 
	ld bc,040ffh		;9f79	01 ff 40 	. . @ 
	rst 38h			;9f7c	ff 	. 
	nop			;9f7d	00 	. 
	rst 38h			;9f7e	ff 	. 
	nop			;9f7f	00 	. 
	rst 38h			;9f80	ff 	. 
	ld bc,l80ffh		;9f81	01 ff 80 	. . . 
	rst 38h			;9f84	ff 	. 
	inc bc			;9f85	03 	. 
	rst 38h			;9f86	ff 	. 
	ret nz			;9f87	c0 	. 
	rst 38h			;9f88	ff 	. 
	inc bc			;9f89	03 	. 
	rst 38h			;9f8a	ff 	. 
	ret po			;9f8b	e0 	. 
	rst 38h			;9f8c	ff 	. 
	ld bc,l80ffh		;9f8d	01 ff 80 	. . . 
	rst 38h			;9f90	ff 	. 
	daa			;9f91	27 	' 
	rst 38h			;9f92	ff 	. 
	ret z			;9f93	c8 	. 
	rst 18h			;9f94	df 	. 
	rra			;9f95	1f 	. 
	rst 38h			;9f96	ff 	. 
	call m,01bfbh		;9f97	fc fb 1b 	. . . 
	ex de,hl			;9f9a	eb 	. 
	ret pe			;9f9b	e8 	. 
	rst 38h			;9f9c	ff 	. 
	rrca			;9f9d	0f 	. 
	ld a,a			;9f9e	7f 	 
	ld (hl),b			;9f9f	70 	p 
	jp m,ldf02h		;9fa0	fa 02 df 	. . . 
	ret nc			;9fa3	d0 	. 
	call m,03f00h		;9fa4	fc 00 3f 	. . ? 
	nop			;9fa7	00 	. 
	cp 000h		;9fa8	fe 00 	. . 
	cp a			;9faa	bf 	. 
	nop			;9fab	00 	. 
	cp 000h		;9fac	fe 00 	. . 
	cp a			;9fae	bf 	. 
	nop			;9faf	00 	. 
	rst 38h			;9fb0	ff 	. 
	ld bc,le0ffh		;9fb1	01 ff e0 	. . . 
	rst 38h			;9fb4	ff 	. 
	ld bc,040ffh		;9fb5	01 ff 40 	. . @ 
	rst 38h			;9fb8	ff 	. 
	ld bc,040ffh		;9fb9	01 ff 40 	. . @ 
	rst 38h			;9fbc	ff 	. 
	nop			;9fbd	00 	. 
	rst 38h			;9fbe	ff 	. 
	nop			;9fbf	00 	. 
	rst 38h			;9fc0	ff 	. 
	ld bc,l80ffh		;9fc1	01 ff 80 	. . . 
	cp 002h		;9fc4	fe 02 	. . 
	ld a,a			;9fc6	7f 	 
	ld b,b			;9fc7	40 	@ 
	cp 002h		;9fc8	fe 02 	. . 
	ld a,a			;9fca	7f 	 
	ld h,b			;9fcb	60 	` 
	rst 38h			;9fcc	ff 	. 
	ld bc,l80ffh		;9fcd	01 ff 80 	. . . 
	rst 38h			;9fd0	ff 	. 
	dec hl			;9fd1	2b 	+ 
	rst 38h			;9fd2	ff 	. 
	ret pe			;9fd3	e8 	. 
	defb 0ddh,01dh,07fh	;illegal sequence		;9fd4	dd 1d 7f 	. .  
	ld a,b			;9fd7	78 	x 
	rst 30h			;9fd8	f7 	. 
	rla			;9fd9	17 	. 
	rst 30h			;9fda	f7 	. 
	ret p			;9fdb	f0 	. 
	rst 38h			;9fdc	ff 	. 
	rrca			;9fdd	0f 	. 
	cp a			;9fde	bf 	. 
	or b			;9fdf	b0 	. 
	call m,sub_df04h		;9fe0	fc 04 df 	. . . 
	ret nz			;9fe3	c0 	. 
	cp 000h		;9fe4	fe 00 	. . 
	rra			;9fe6	1f 	. 
	nop			;9fe7	00 	. 
	cp 000h		;9fe8	fe 00 	. . 
	cp a			;9fea	bf 	. 
	nop			;9feb	00 	. 
	cp 000h		;9fec	fe 00 	. . 
	cp a			;9fee	bf 	. 
	nop			;9fef	00 	. 
	rst 38h			;9ff0	ff 	. 
	ld bc,le0ffh		;9ff1	01 ff e0 	. . . 
	rst 38h			;9ff4	ff 	. 
	ld bc,040ffh		;9ff5	01 ff 40 	. . @ 
	rst 38h			;9ff8	ff 	. 
	ld bc,040ffh		;9ff9	01 ff 40 	. . @ 
	rst 38h			;9ffc	ff 	. 
	nop			;9ffd	00 	. 
	rst 38h			;9ffe	ff 	. 
	nop			;9fff	00 	. 
	ld b,l			;a000	45 	E 
	ld (bc),a			;a001	02 	. 
	inc bc			;a002	03 	. 
	ld (bc),a			;a003	02 	. 
	inc bc			;a004	03 	. 
	ld b,003h		;a005	06 03 	. . 
	ld b,013h		;a007	06 13 	. . 
	ld e,003h		;a009	1e 03 	. . 
	ld (bc),a			;a00b	02 	. 
	inc bc			;a00c	03 	. 
	ld b,003h		;a00d	06 03 	. . 
	ld (bc),a			;a00f	02 	. 
	inc bc			;a010	03 	. 
	ld (bc),a			;a011	02 	. 
	inc bc			;a012	03 	. 
	ld e,(hl)			;a013	5e 	^ 
	inc bc			;a014	03 	. 
	ld l,003h		;a015	2e 03 	. . 
	ld b,003h		;a017	06 03 	. . 
	ld (bc),a			;a019	02 	. 
	inc bc			;a01a	03 	. 
	ld b,003h		;a01b	06 03 	. . 
	ld (bc),a			;a01d	02 	. 
	dec de			;a01e	1b 	. 
	ld de,04211h		;a01f	11 11 42 	. . B 
	inc b			;a022	04 	. 
	ld b,d			;a023	42 	B 
	inc d			;a024	14 	. 
	ld c,e			;a025	4b 	K 
	inc d			;a026	14 	. 
	ld c,e			;a027	4b 	K 
	inc (hl)			;a028	34 	4 
	ld e,e			;a029	5b 	[ 
	inc b			;a02a	04 	. 
	ld b,d			;a02b	42 	B 
	inc d			;a02c	14 	. 
	ld c,e			;a02d	4b 	K 
	inc b			;a02e	04 	. 
	ld b,d			;a02f	42 	B 
	inc b			;a030	04 	. 
	ld b,d			;a031	42 	B 
	inc c			;a032	0c 	. 
	ld e,a			;a033	5f 	_ 
	call p,0345bh		;a034	f4 5b 34 	. [ 4 
	ld c,e			;a037	4b 	K 
	inc b			;a038	04 	. 
	ld b,d			;a039	42 	B 
	inc d			;a03a	14 	. 
	ld c,e			;a03b	4b 	K 
	inc b			;a03c	04 	. 
	ld b,d			;a03d	42 	B 
	inc e			;a03e	1c 	. 
	ld b,h			;a03f	44 	D 
	ld b,(hl)			;a040	46 	F 
	ld d,011h		;a041	16 11 	. . 
	ld d,071h		;a043	16 71 	. q 
	rla			;a045	17 	. 
	ld (hl),c			;a046	71 	q 
	rla			;a047	17 	. 
	pop af			;a048	f1 	. 
	rla			;a049	17 	. 
	ld de,l7116h		;a04a	11 16 71 	. . q 
	ld de,01271h		;a04d	11 71 12 	. q . 
	ld (hl),c			;a050	71 	q 
	ld (de),a			;a051	12 	. 
	ld (hl),c			;a052	71 	q 
	inc d			;a053	14 	. 
	ld (hl),c			;a054	71 	q 
	ld de,01171h		;a055	11 71 11 	. q . 
	ld (hl),c			;a058	71 	q 
	ld (de),a			;a059	12 	. 
	ld (hl),c			;a05a	71 	q 
	ld de,01271h		;a05b	11 71 12 	. q . 
	ld (hl),c			;a05e	71 	q 
	ld de,0441bh		;a05f	11 1b 44 	. . D 
	ld b,h			;a062	44 	D 
	ld b,h			;a063	44 	D 
	ld b,h			;a064	44 	D 
	ld b,l			;a065	45 	E 
	ld b,h			;a066	44 	D 
	ld b,l			;a067	45 	E 
	ld b,h			;a068	44 	D 
	ld b,l			;a069	45 	E 
	ld b,h			;a06a	44 	D 
	ld b,h			;a06b	44 	D 
	ld b,h			;a06c	44 	D 
	ld b,h			;a06d	44 	D 
	ld b,h			;a06e	44 	D 
	ld b,h			;a06f	44 	D 
	ld b,h			;a070	44 	D 
	ld b,h			;a071	44 	D 
	ld b,h			;a072	44 	D 
	ld b,l			;a073	45 	E 
	ld b,h			;a074	44 	D 
	ld b,l			;a075	45 	E 
	ld b,h			;a076	44 	D 
	ld b,l			;a077	45 	E 
	ld b,h			;a078	44 	D 
	ld b,h			;a079	44 	D 
	ld b,h			;a07a	44 	D 
	ld b,l			;a07b	45 	E 
	ld b,h			;a07c	44 	D 
	ld b,h			;a07d	44 	D 
	ld b,h			;a07e	44 	D 
	ld b,h			;a07f	44 	D 
	ld l,(hl)			;a080	6e 	n 
	ld de,01191h		;a081	11 91 11 	. . . 
	ld de,01111h		;a084	11 11 11 	. . . 
	ld de,01191h		;a087	11 91 11 	. . . 
	ld de,01111h		;a08a	11 11 11 	. . . 
	ld de,01191h		;a08d	11 91 11 	. . . 
	sub c			;a090	91 	. 
	ld de,01191h		;a091	11 91 11 	. . . 
	sub c			;a094	91 	. 
	ld de,01111h		;a095	11 11 11 	. . . 
	sub c			;a098	91 	. 
	ld de,01191h		;a099	11 91 11 	. . . 
	ld de,01111h		;a09c	11 11 11 	. . . 
	ld de,04444h		;a09f	11 44 44 	. D D 
	ld b,h			;a0a2	44 	D 
	ld b,h			;a0a3	44 	D 
	ld b,h			;a0a4	44 	D 
	ld b,h			;a0a5	44 	D 
	ld b,h			;a0a6	44 	D 
	ld b,h			;a0a7	44 	D 
	ld b,h			;a0a8	44 	D 
	ld b,h			;a0a9	44 	D 
	ld b,h			;a0aa	44 	D 
	ld b,(hl)			;a0ab	46 	F 
	ld b,h			;a0ac	44 	D 
	ld b,(hl)			;a0ad	46 	F 
	ld b,h			;a0ae	44 	D 
	ld b,h			;a0af	44 	D 
	ld b,h			;a0b0	44 	D 
	ld b,h			;a0b1	44 	D 
	ld b,h			;a0b2	44 	D 
	ld b,h			;a0b3	44 	D 
	ld b,h			;a0b4	44 	D 
	ld b,h			;a0b5	44 	D 
	ld b,h			;a0b6	44 	D 
	ld b,h			;a0b7	44 	D 
	ld b,h			;a0b8	44 	D 
	ld b,h			;a0b9	44 	D 
	ld b,h			;a0ba	44 	D 
la0bbh:
	ld b,h			;a0bb	44 	D 
	ld b,h			;a0bc	44 	D 
	ld b,h			;a0bd	44 	D 
	ld b,h			;a0be	44 	D 
	ld b,(hl)			;a0bf	46 	F 
	ld c,c			;a0c0	49 	I 
	ld de,011a9h		;a0c1	11 a9 11 	. . . 
	ld de,01111h		;a0c4	11 11 11 	. . . 
	ld de,011a9h		;a0c7	11 a9 11 	. . . 
	ld de,0111bh		;a0ca	11 1b 11 	. . . 
	dec de			;a0cd	1b 	. 
	xor c			;a0ce	a9 	. 
	ld de,011a9h		;a0cf	11 a9 11 	. . . 
	xor c			;a0d2	a9 	. 
	ld de,011a9h		;a0d3	11 a9 11 	. . . 
	ld de,la911h		;a0d6	11 11 a9 	. . . 
	ld de,011a9h		;a0d9	11 a9 11 	. . . 
	ld de,01111h		;a0dc	11 11 11 	. . . 
	dec de			;a0df	1b 	. 
	inc d			;a0e0	14 	. 
	ld b,h			;a0e1	44 	D 
	ld d,h			;a0e2	54 	T 
	ld b,h			;a0e3	44 	D 
	ld b,h			;a0e4	44 	D 
	ld b,h			;a0e5	44 	D 
	ld b,h			;a0e6	44 	D 
	ld b,h			;a0e7	44 	D 
	ld d,h			;a0e8	54 	T 
	ld b,h			;a0e9	44 	D 
	ld b,h			;a0ea	44 	D 
	ld l,(hl)			;a0eb	6e 	n 
	ld b,h			;a0ec	44 	D 
	ld l,(hl)			;a0ed	6e 	n 
	ld d,h			;a0ee	54 	T 
	ld b,h			;a0ef	44 	D 
	ld d,h			;a0f0	54 	T 
	ld b,h			;a0f1	44 	D 
	ld d,h			;a0f2	54 	T 
	ld b,h			;a0f3	44 	D 
	ld d,h			;a0f4	54 	T 
	ld b,h			;a0f5	44 	D 
	ld b,h			;a0f6	44 	D 
	ld b,h			;a0f7	44 	D 
	ld d,h			;a0f8	54 	T 
	ld b,h			;a0f9	44 	D 
	ld d,h			;a0fa	54 	T 
	ld b,h			;a0fb	44 	D 
	ld b,h			;a0fc	44 	D 
	ld b,h			;a0fd	44 	D 
	ld b,h			;a0fe	44 	D 
la0ffh:
	ld l,(hl)			;a0ff	6e 	n 
	xor 011h		;a100	ee 11 	. . 
	xor d			;a102	aa 	. 
	sub c			;a103	91 	. 
	ld de,01111h		;a104	11 11 11 	. . . 
	sub c			;a107	91 	. 
	xor e			;a108	ab 	. 
	ld de,lbb11h		;a109	11 11 bb 	. . . 
	ld de,laabbh		;a10c	11 bb aa 	. . . 
	sub c			;a10f	91 	. 
	xor d			;a110	aa 	. 
	sub c			;a111	91 	. 
	xor d			;a112	aa 	. 
	sub c			;a113	91 	. 
	xor d			;a114	aa 	. 
	sub c			;a115	91 	. 
	ld de,laa11h		;a116	11 11 aa 	. . . 
	sub c			;a119	91 	. 
	xor d			;a11a	aa 	. 
	sub c			;a11b	91 	. 
	ld de,01111h		;a11c	11 11 11 	. . . 
	cp e			;a11f	bb 	. 
	cp e			;a120	bb 	. 
	ld b,h			;a121	44 	D 
	ld d,l			;a122	55 	U 
	ld b,h			;a123	44 	D 
	ld b,h			;a124	44 	D 
	ld b,h			;a125	44 	D 
	ld b,h			;a126	44 	D 
	ld b,h			;a127	44 	D 
	ld d,h			;a128	54 	T 
	ld b,h			;a129	44 	D 
	ld b,(hl)			;a12a	46 	F 
	xor 046h		;a12b	ee 46 	. F 
	xor 055h		;a12d	ee 55 	. U 
	ld b,h			;a12f	44 	D 
	ld d,l			;a130	55 	U 
	ld b,h			;a131	44 	D 
	ld d,l			;a132	55 	U 
	ld b,h			;a133	44 	D 
	ld d,l			;a134	55 	U 
	ld b,h			;a135	44 	D 
	ld b,h			;a136	44 	D 
	ld b,h			;a137	44 	D 
	ld d,l			;a138	55 	U 
	ld b,h			;a139	44 	D 
	ld d,l			;a13a	55 	U 
	ld b,h			;a13b	44 	D 
	ld b,h			;a13c	44 	D 
	ld b,h			;a13d	44 	D 
	ld b,(hl)			;a13e	46 	F 
	xor 0eeh		;a13f	ee ee 	. . 
	ld de,0a9aah		;a141	11 aa a9 	. . . 
	ld de,01111h		;a144	11 11 11 	. . . 
	xor c			;a147	a9 	. 
	or c			;a148	b1 	. 
	ld de,lbb1bh		;a149	11 1b bb 	. . . 
	dec de			;a14c	1b 	. 
	cp e			;a14d	bb 	. 
	xor d			;a14e	aa 	. 
	xor c			;a14f	a9 	. 
	xor d			;a150	aa 	. 
	xor c			;a151	a9 	. 
	xor d			;a152	aa 	. 
	xor c			;a153	a9 	. 
	xor d			;a154	aa 	. 
	xor c			;a155	a9 	. 
	ld de,laa11h		;a156	11 11 aa 	. . . 
	xor c			;a159	a9 	. 
	xor d			;a15a	aa 	. 
	xor c			;a15b	a9 	. 
	ld de,01b11h		;a15c	11 11 1b 	. . . 
	cp e			;a15f	bb 	. 
	cp e			;a160	bb 	. 
	ld b,h			;a161	44 	D 
	ld d,l			;a162	55 	U 
	ld d,h			;a163	54 	T 
	ld b,h			;a164	44 	D 
	ld b,h			;a165	44 	D 
	ld b,h			;a166	44 	D 
	ld d,h			;a167	54 	T 
	ld b,h			;a168	44 	D 
	ld b,h			;a169	44 	D 
	ld l,(hl)			;a16a	6e 	n 
	xor 06eh		;a16b	ee 6e 	. n 
	xor 055h		;a16d	ee 55 	. U 
	ld d,h			;a16f	54 	T 
	ld d,l			;a170	55 	U 
	ld d,h			;a171	54 	T 
	ld d,l			;a172	55 	U 
	ld d,h			;a173	54 	T 
	ld d,l			;a174	55 	U 
	ld d,h			;a175	54 	T 
	ld b,h			;a176	44 	D 
	ld b,h			;a177	44 	D 
	ld d,l			;a178	55 	U 
	ld d,h			;a179	54 	T 
	ld d,l			;a17a	55 	U 
	ld d,h			;a17b	54 	T 
	ld b,h			;a17c	44 	D 
	ld b,h			;a17d	44 	D 
	ld l,(hl)			;a17e	6e 	n 
	xor 000h		;a17f	ee 00 	. . 
	nop			;a181	00 	. 
	nop			;a182	00 	. 
	nop			;a183	00 	. 
	nop			;a184	00 	. 
	ld bc,00100h		;a185	01 00 01 	. . . 
	ld de,lbb11h		;a188	11 11 bb 	. . . 
	cp e			;a18b	bb 	. 
	cp e			;a18c	bb 	. 
	cp d			;a18d	ba 	. 
	nop			;a18e	00 	. 
	nop			;a18f	00 	. 
	nop			;a190	00 	. 
	nop			;a191	00 	. 
	ld hl,(laaaah)		;a192	2a aa aa 	* . . 
	xor d			;a195	aa 	. 
	sub c			;a196	91 	. 
	ld de,00000h		;a197	11 00 00 	. . . 
	ld hl,(091aah)		;a19a	2a aa 91 	* . . 
	ld de,lbabbh		;a19d	11 bb ba 	. . . 
	nop			;a1a0	00 	. 
	nop			;a1a1	00 	. 
	nop			;a1a2	00 	. 
	nop			;a1a3	00 	. 
	nop			;a1a4	00 	. 
	inc b			;a1a5	04 	. 
	ld b,b			;a1a6	40 	@ 
	inc b			;a1a7	04 	. 
	ld b,h			;a1a8	44 	D 
	ld b,(hl)			;a1a9	46 	F 
	xor 0eeh		;a1aa	ee ee 	. . 
	xor 0e8h		;a1ac	ee e8 	. . 
	nop			;a1ae	00 	. 
	nop			;a1af	00 	. 
	nop			;a1b0	00 	. 
	nop			;a1b1	00 	. 
	dec d			;a1b2	15 	. 
	ld d,l			;a1b3	55 	U 
	ld d,l			;a1b4	55 	U 
	ld d,l			;a1b5	55 	U 
	ld b,h			;a1b6	44 	D 
	ld b,h			;a1b7	44 	D 
	ld b,b			;a1b8	40 	@ 
	nop			;a1b9	00 	. 
	dec d			;a1ba	15 	. 
	ld d,l			;a1bb	55 	U 
	ld b,h			;a1bc	44 	D 
	ld b,(hl)			;a1bd	46 	F 
	xor 0e8h		;a1be	ee e8 	. . 
	nop			;a1c0	00 	. 
	nop			;a1c1	00 	. 
	nop			;a1c2	00 	. 
	nop			;a1c3	00 	. 
	nop			;a1c4	00 	. 
	ld de,01110h		;a1c5	11 10 11 	. . . 
	ld de,lbb1bh		;a1c8	11 1b bb 	. . . 
	cp e			;a1cb	bb 	. 
	cp e			;a1cc	bb 	. 
	and b			;a1cd	a0 	. 
	nop			;a1ce	00 	. 
	nop			;a1cf	00 	. 
	nop			;a1d0	00 	. 
	nop			;a1d1	00 	. 
	ld (bc),a			;a1d2	02 	. 
	xor d			;a1d3	aa 	. 
	xor d			;a1d4	aa 	. 
	xor d			;a1d5	aa 	. 
	xor c			;a1d6	a9 	. 
	ld de,00010h		;a1d7	11 10 00 	. . . 
	ld (bc),a			;a1da	02 	. 
	xor d			;a1db	aa 	. 
	xor c			;a1dc	a9 	. 
	dec de			;a1dd	1b 	. 
	cp e			;a1de	bb 	. 
	and b			;a1df	a0 	. 
	nop			;a1e0	00 	. 
	nop			;a1e1	00 	. 
	nop			;a1e2	00 	. 
	nop			;a1e3	00 	. 
	nop			;a1e4	00 	. 
	ld b,h			;a1e5	44 	D 
	ld b,h			;a1e6	44 	D 
	ld b,h			;a1e7	44 	D 
	ld b,h			;a1e8	44 	D 
	ld l,(hl)			;a1e9	6e 	n 
	xor 0eeh		;a1ea	ee ee 	. . 
	xor 080h		;a1ec	ee 80 	. . 
	nop			;a1ee	00 	. 
	nop			;a1ef	00 	. 
	nop			;a1f0	00 	. 
	nop			;a1f1	00 	. 
	ld bc,05555h		;a1f2	01 55 55 	. U U 
	ld d,l			;a1f5	55 	U 
	ld d,h			;a1f6	54 	T 
	ld b,h			;a1f7	44 	D 
	ld b,h			;a1f8	44 	D 
	nop			;a1f9	00 	. 
	ld bc,05455h		;a1fa	01 55 54 	. U T 
	ld l,(hl)			;a1fd	6e 	n 
	xor 080h		;a1fe	ee 80 	. . 
	nop			;a200	00 	. 
	nop			;a201	00 	. 
	nop			;a202	00 	. 
	nop			;a203	00 	. 
	nop			;a204	00 	. 
	sub c			;a205	91 	. 
	ld de,01111h		;a206	11 11 11 	. . . 
	cp e			;a209	bb 	. 
	cp e			;a20a	bb 	. 
	cp e			;a20b	bb 	. 
	cp d			;a20c	ba 	. 
	nop			;a20d	00 	. 
	nop			;a20e	00 	. 
	nop			;a20f	00 	. 
	nop			;a210	00 	. 
	nop			;a211	00 	. 
	nop			;a212	00 	. 
	ld hl,(laaaah)		;a213	2a aa aa 	* . . 
	xor d			;a216	aa 	. 
	sub c			;a217	91 	. 
	ld de,00000h		;a218	11 00 00 	. . . 
	ld hl,(lbbaah)		;a21b	2a aa bb 	* . . 
	cp d			;a21e	ba 	. 
	nop			;a21f	00 	. 
	nop			;a220	00 	. 
	nop			;a221	00 	. 
	nop			;a222	00 	. 
	nop			;a223	00 	. 
	nop			;a224	00 	. 
	ld b,h			;a225	44 	D 
	ld b,(hl)			;a226	46 	F 
	ld b,h			;a227	44 	D 
	ld b,(hl)			;a228	46 	F 
	xor 0eeh		;a229	ee ee 	. . 
	xor 0e8h		;a22b	ee e8 	. . 
	nop			;a22d	00 	. 
	nop			;a22e	00 	. 
	nop			;a22f	00 	. 
	nop			;a230	00 	. 
	nop			;a231	00 	. 
	nop			;a232	00 	. 
	dec d			;a233	15 	. 
	ld d,l			;a234	55 	U 
	ld d,l			;a235	55 	U 
	ld d,l			;a236	55 	U 
	ld b,h			;a237	44 	D 
	ld b,h			;a238	44 	D 
	ld b,b			;a239	40 	@ 
	nop			;a23a	00 	. 
	dec d			;a23b	15 	. 
	ld d,l			;a23c	55 	U 
	xor 0e8h		;a23d	ee e8 	. . 
	nop			;a23f	00 	. 
	nop			;a240	00 	. 
	nop			;a241	00 	. 
	nop			;a242	00 	. 
	nop			;a243	00 	. 
	nop			;a244	00 	. 
	xor c			;a245	a9 	. 
	dec de			;a246	1b 	. 
	ld de,lbb1bh		;a247	11 1b bb 	. . . 
	cp e			;a24a	bb 	. 
	cp e			;a24b	bb 	. 
	and b			;a24c	a0 	. 
	nop			;a24d	00 	. 
	nop			;a24e	00 	. 
	nop			;a24f	00 	. 
	nop			;a250	00 	. 
	nop			;a251	00 	. 
	nop			;a252	00 	. 
	ld (bc),a			;a253	02 	. 
	xor d			;a254	aa 	. 
	xor d			;a255	aa 	. 
	xor d			;a256	aa 	. 
	xor c			;a257	a9 	. 
	ld de,00010h		;a258	11 10 00 	. . . 
	ld (bc),a			;a25b	02 	. 
	xor d			;a25c	aa 	. 
	cp e			;a25d	bb 	. 
	and b			;a25e	a0 	. 
	nop			;a25f	00 	. 
	nop			;a260	00 	. 
	nop			;a261	00 	. 
	nop			;a262	00 	. 
	nop			;a263	00 	. 
	nop			;a264	00 	. 
	ld d,h			;a265	54 	T 
	ld l,(hl)			;a266	6e 	n 
	ld b,h			;a267	44 	D 
	ld l,(hl)			;a268	6e 	n 
	xor 0eeh		;a269	ee ee 	. . 
	xor 080h		;a26b	ee 80 	. . 
	nop			;a26d	00 	. 
	nop			;a26e	00 	. 
	nop			;a26f	00 	. 
	nop			;a270	00 	. 
	nop			;a271	00 	. 
	nop			;a272	00 	. 
	ld bc,05555h		;a273	01 55 55 	. U U 
	ld d,l			;a276	55 	U 
	ld d,h			;a277	54 	T 
	ld b,h			;a278	44 	D 
	ld b,h			;a279	44 	D 
	nop			;a27a	00 	. 
	ld bc,lee55h		;a27b	01 55 ee 	. U . 
	add a,b			;a27e	80 	. 
	nop			;a27f	00 	. 
	nop			;a280	00 	. 
	nop			;a281	00 	. 
	nop			;a282	00 	. 
	nop			;a283	00 	. 
	nop			;a284	00 	. 
	xor d			;a285	aa 	. 
	cp e			;a286	bb 	. 
	ld de,lbbbbh		;a287	11 bb bb 	. . . 
	cp e			;a28a	bb 	. 
	cp d			;a28b	ba 	. 
	nop			;a28c	00 	. 
	nop			;a28d	00 	. 
	nop			;a28e	00 	. 
	nop			;a28f	00 	. 
	nop			;a290	00 	. 
	ld bc,00000h		;a291	01 00 00 	. . . 
	ld hl,(laaaah)		;a294	2a aa aa 	* . . 
	xor d			;a297	aa 	. 
	sub c			;a298	91 	. 
	ld de,00000h		;a299	11 00 00 	. . . 
	ld hl,(000bah)		;a29c	2a ba 00 	* . . 
	nop			;a29f	00 	. 
	nop			;a2a0	00 	. 
	nop			;a2a1	00 	. 
	nop			;a2a2	00 	. 
	nop			;a2a3	00 	. 
	nop			;a2a4	00 	. 
	ld d,l			;a2a5	55 	U 
	xor 046h		;a2a6	ee 46 	. F 
	xor 0eeh		;a2a8	ee ee 	. . 
	xor 0e8h		;a2aa	ee e8 	. . 
	nop			;a2ac	00 	. 
	nop			;a2ad	00 	. 
	nop			;a2ae	00 	. 
	nop			;a2af	00 	. 
	nop			;a2b0	00 	. 
	inc b			;a2b1	04 	. 
	ld b,b			;a2b2	40 	@ 
	nop			;a2b3	00 	. 
	dec d			;a2b4	15 	. 
	ld d,l			;a2b5	55 	U 
	ld d,l			;a2b6	55 	U 
	ld d,l			;a2b7	55 	U 
	ld b,h			;a2b8	44 	D 
	ld b,h			;a2b9	44 	D 
	ld b,b			;a2ba	40 	@ 
	nop			;a2bb	00 	. 
	dec d			;a2bc	15 	. 
	ret pe			;a2bd	e8 	. 
	nop			;a2be	00 	. 
	nop			;a2bf	00 	. 
	nop			;a2c0	00 	. 
	nop			;a2c1	00 	. 
	nop			;a2c2	00 	. 
	nop			;a2c3	00 	. 
	nop			;a2c4	00 	. 
	xor d			;a2c5	aa 	. 
	cp e			;a2c6	bb 	. 
	dec de			;a2c7	1b 	. 
	cp e			;a2c8	bb 	. 
	cp e			;a2c9	bb 	. 
	cp e			;a2ca	bb 	. 
	and b			;a2cb	a0 	. 
	nop			;a2cc	00 	. 
	nop			;a2cd	00 	. 
	nop			;a2ce	00 	. 
	ld (hl),b			;a2cf	70 	p 
	nop			;a2d0	00 	. 
	ld de,00010h		;a2d1	11 10 00 	. . . 
	ld (bc),a			;a2d4	02 	. 
	xor d			;a2d5	aa 	. 
	xor d			;a2d6	aa 	. 
	xor d			;a2d7	aa 	. 
	xor c			;a2d8	a9 	. 
	ld de,00010h		;a2d9	11 10 00 	. . . 
	ld (bc),a			;a2dc	02 	. 
	and b			;a2dd	a0 	. 
	nop			;a2de	00 	. 
	nop			;a2df	00 	. 
	nop			;a2e0	00 	. 
	nop			;a2e1	00 	. 
	nop			;a2e2	00 	. 
	nop			;a2e3	00 	. 
	nop			;a2e4	00 	. 
	ld d,l			;a2e5	55 	U 
	xor 06eh		;a2e6	ee 6e 	. n 
	xor 0eeh		;a2e8	ee ee 	. . 
	xor 080h		;a2ea	ee 80 	. . 
	nop			;a2ec	00 	. 
	nop			;a2ed	00 	. 
	nop			;a2ee	00 	. 
	ld e,h			;a2ef	5c 	\ 
	nop			;a2f0	00 	. 
	ld b,h			;a2f1	44 	D 
	ld b,h			;a2f2	44 	D 
	nop			;a2f3	00 	. 
	ld bc,05555h		;a2f4	01 55 55 	. U U 
	ld d,l			;a2f7	55 	U 
	ld d,h			;a2f8	54 	T 
	ld b,h			;a2f9	44 	D 
	ld b,h			;a2fa	44 	D 
	nop			;a2fb	00 	. 
	ld bc,00080h		;a2fc	01 80 00 	. . . 
	nop			;a2ff	00 	. 
	nop			;a300	00 	. 
	nop			;a301	00 	. 
	ld bc,00100h		;a302	01 00 01 	. . . 
	ld hl,(lbbbbh)		;a305	2a bb bb 	* . . 
	cp e			;a308	bb 	. 
	cp e			;a309	bb 	. 
	cp d			;a30a	ba 	. 
	nop			;a30b	00 	. 
	nop			;a30c	00 	. 
	nop			;a30d	00 	. 
	nop			;a30e	00 	. 
	ld a,h			;a30f	7c 	| 
	ld bc,01191h		;a310	01 91 11 	. . . 
	nop			;a313	00 	. 
	nop			;a314	00 	. 
	ld hl,(laaaah)		;a315	2a aa aa 	* . . 
	xor d			;a318	aa 	. 
	sub c			;a319	91 	. 
	ld de,00000h		;a31a	11 00 00 	. . . 
	nop			;a31d	00 	. 
	nop			;a31e	00 	. 
	nop			;a31f	00 	. 
	nop			;a320	00 	. 
	nop			;a321	00 	. 
	inc b			;a322	04 	. 
	ld b,b			;a323	40 	@ 
	inc b			;a324	04 	. 
	ld d,l			;a325	55 	U 
	xor 0eeh		;a326	ee ee 	. . 
	xor 0eeh		;a328	ee ee 	. . 
	ret pe			;a32a	e8 	. 
	nop			;a32b	00 	. 
	nop			;a32c	00 	. 
	nop			;a32d	00 	. 
	nop			;a32e	00 	. 
	ccf			;a32f	3f 	? 
	call nz,04444h		;a330	c4 44 44 	. D D 
	ld b,b			;a333	40 	@ 
	nop			;a334	00 	. 
	dec d			;a335	15 	. 
	ld d,l			;a336	55 	U 
	ld d,l			;a337	55 	U 
	ld d,l			;a338	55 	U 
	ld b,h			;a339	44 	D 
	ld b,h			;a33a	44 	D 
	ld b,b			;a33b	40 	@ 
	nop			;a33c	00 	. 
	nop			;a33d	00 	. 
	nop			;a33e	00 	. 
	nop			;a33f	00 	. 
	nop			;a340	00 	. 
	nop			;a341	00 	. 
	ld de,01110h		;a342	11 10 11 	. . . 
	ld (de),a			;a345	12 	. 
	cp e			;a346	bb 	. 
	cp e			;a347	bb 	. 
	cp e			;a348	bb 	. 
	cp e			;a349	bb 	. 
	and b			;a34a	a0 	. 
	nop			;a34b	00 	. 
	nop			;a34c	00 	. 
	nop			;a34d	00 	. 
	nop			;a34e	00 	. 
	ccf			;a34f	3f 	? 
	pop de			;a350	d1 	. 
	xor c			;a351	a9 	. 
	ld de,00010h		;a352	11 10 00 	. . . 
	ld (bc),a			;a355	02 	. 
	xor d			;a356	aa 	. 
	xor d			;a357	aa 	. 
	xor d			;a358	aa 	. 
	xor c			;a359	a9 	. 
	ld de,00010h		;a35a	11 10 00 	. . . 
	nop			;a35d	00 	. 
	nop			;a35e	00 	. 
	nop			;a35f	00 	. 
	nop			;a360	00 	. 
	nop			;a361	00 	. 
	ld b,h			;a362	44 	D 
	ld b,h			;a363	44 	D 
	ld b,h			;a364	44 	D 
	ld b,l			;a365	45 	E 
	xor 0eeh		;a366	ee ee 	. . 
	xor 0eeh		;a368	ee ee 	. . 
	add a,b			;a36a	80 	. 
	nop			;a36b	00 	. 
	nop			;a36c	00 	. 
	nop			;a36d	00 	. 
	nop			;a36e	00 	. 
	and a			;a36f	a7 	. 
	call nz,04454h		;a370	c4 54 44 	. T D 
	ld b,h			;a373	44 	D 
	nop			;a374	00 	. 
	ld bc,05555h		;a375	01 55 55 	. U U 
	ld d,l			;a378	55 	U 
	ld d,h			;a379	54 	T 
	ld b,h			;a37a	44 	D 
	ld b,h			;a37b	44 	D 
	nop			;a37c	00 	. 
	nop			;a37d	00 	. 
	nop			;a37e	00 	. 
	nop			;a37f	00 	. 
	nop			;a380	00 	. 
	nop			;a381	00 	. 
	sub c			;a382	91 	. 
	ld de,01111h		;a383	11 11 11 	. . . 
	cp e			;a386	bb 	. 
	cp e			;a387	bb 	. 
	cp e			;a388	bb 	. 
	cp d			;a389	ba 	. 
	nop			;a38a	00 	. 
	nop			;a38b	00 	. 
	nop			;a38c	00 	. 
	nop			;a38d	00 	. 
	nop			;a38e	00 	. 
	ld a,e			;a38f	7b 	{ 
	sub c			;a390	91 	. 
	xor d			;a391	aa 	. 
	sub c			;a392	91 	. 
	ld de,00000h		;a393	11 00 00 	. . . 
	ld hl,(laaaah)		;a396	2a aa aa 	* . . 
	xor d			;a399	aa 	. 
	sub c			;a39a	91 	. 
	ld de,00000h		;a39b	11 00 00 	. . . 
	nop			;a39e	00 	. 
	nop			;a39f	00 	. 
	nop			;a3a0	00 	. 
	nop			;a3a1	00 	. 
	ld b,h			;a3a2	44 	D 
	ld b,(hl)			;a3a3	46 	F 
	ld b,h			;a3a4	44 	D 
	ld b,(hl)			;a3a5	46 	F 
	xor 0eeh		;a3a6	ee ee 	. . 
	xor 0e8h		;a3a8	ee e8 	. . 
	nop			;a3aa	00 	. 
	nop			;a3ab	00 	. 
	nop			;a3ac	00 	. 
	nop			;a3ad	00 	. 
	nop			;a3ae	00 	. 
	cp h			;a3af	bc 	. 
	ld b,h			;a3b0	44 	D 
	ld d,l			;a3b1	55 	U 
	ld b,h			;a3b2	44 	D 
	ld b,(hl)			;a3b3	46 	F 
	nop			;a3b4	00 	. 
	nop			;a3b5	00 	. 
	dec d			;a3b6	15 	. 
	ld d,l			;a3b7	55 	U 
	ld d,l			;a3b8	55 	U 
	ld d,l			;a3b9	55 	U 
	ld b,h			;a3ba	44 	D 
	ld b,h			;a3bb	44 	D 
	ld b,b			;a3bc	40 	@ 
	nop			;a3bd	00 	. 
	nop			;a3be	00 	. 
	nop			;a3bf	00 	. 
	nop			;a3c0	00 	. 
	nop			;a3c1	00 	. 
	xor c			;a3c2	a9 	. 
	dec de			;a3c3	1b 	. 
	ld de,lbb1bh		;a3c4	11 1b bb 	. . . 
	cp e			;a3c7	bb 	. 
	cp e			;a3c8	bb 	. 
	and b			;a3c9	a0 	. 
	nop			;a3ca	00 	. 
	nop			;a3cb	00 	. 
	nop			;a3cc	00 	. 
	nop			;a3cd	00 	. 
	nop			;a3ce	00 	. 
	ld (hl),c			;a3cf	71 	q 
	xor c			;a3d0	a9 	. 
	xor d			;a3d1	aa 	. 
	xor c			;a3d2	a9 	. 
	dec de			;a3d3	1b 	. 
	nop			;a3d4	00 	. 
	nop			;a3d5	00 	. 
	ld (bc),a			;a3d6	02 	. 
	xor d			;a3d7	aa 	. 
	xor d			;a3d8	aa 	. 
	xor d			;a3d9	aa 	. 
	xor c			;a3da	a9 	. 
	ld de,00010h		;a3db	11 10 00 	. . . 
	nop			;a3de	00 	. 
	nop			;a3df	00 	. 
	nop			;a3e0	00 	. 
	nop			;a3e1	00 	. 
	ld d,h			;a3e2	54 	T 
	ld l,(hl)			;a3e3	6e 	n 
	ld b,h			;a3e4	44 	D 
	ld l,(hl)			;a3e5	6e 	n 
	xor 0eeh		;a3e6	ee ee 	. . 
	xor 080h		;a3e8	ee 80 	. . 
	nop			;a3ea	00 	. 
	nop			;a3eb	00 	. 
	nop			;a3ec	00 	. 
	nop			;a3ed	00 	. 
	nop			;a3ee	00 	. 
	ld b,h			;a3ef	44 	D 
	ld d,h			;a3f0	54 	T 
	ld d,l			;a3f1	55 	U 
	ld d,h			;a3f2	54 	T 
	ld l,(hl)			;a3f3	6e 	n 
	nop			;a3f4	00 	. 
	nop			;a3f5	00 	. 
	ld bc,05555h		;a3f6	01 55 55 	. U U 
	ld d,l			;a3f9	55 	U 
	ld d,h			;a3fa	54 	T 
	ld b,h			;a3fb	44 	D 
	ld b,h			;a3fc	44 	D 
	nop			;a3fd	00 	. 
	nop			;a3fe	00 	. 
	nop			;a3ff	00 	. 
	nop			;a400	00 	. 
	nop			;a401	00 	. 
	xor d			;a402	aa 	. 
	cp e			;a403	bb 	. 
	ld de,lbbbbh		;a404	11 bb bb 	. . . 
	cp e			;a407	bb 	. 
	cp d			;a408	ba 	. 
	nop			;a409	00 	. 
	nop			;a40a	00 	. 
	nop			;a40b	00 	. 
	ld bc,00100h		;a40c	01 00 01 	. . . 
	sub c			;a40f	91 	. 
	xor d			;a410	aa 	. 
	xor d			;a411	aa 	. 
	xor d			;a412	aa 	. 
	cp e			;a413	bb 	. 
	ld bc,00000h		;a414	01 00 00 	. . . 
	ld hl,(laaaah)		;a417	2a aa aa 	* . . 
	xor d			;a41a	aa 	. 
	sub c			;a41b	91 	. 
	ld de,00000h		;a41c	11 00 00 	. . . 
	nop			;a41f	00 	. 
	nop			;a420	00 	. 
	nop			;a421	00 	. 
	ld d,l			;a422	55 	U 
	xor 046h		;a423	ee 46 	. F 
	xor 0eeh		;a425	ee ee 	. . 
	xor 0e8h		;a427	ee e8 	. . 
	nop			;a429	00 	. 
	nop			;a42a	00 	. 
	nop			;a42b	00 	. 
	inc b			;a42c	04 	. 
	ld b,b			;a42d	40 	@ 
	inc b			;a42e	04 	. 
	ld b,h			;a42f	44 	D 
	ld d,l			;a430	55 	U 
	ld d,l			;a431	55 	U 
	ld d,l			;a432	55 	U 
	xor 004h		;a433	ee 04 	. . 
	ld b,b			;a435	40 	@ 
	nop			;a436	00 	. 
	dec d			;a437	15 	. 
	ld d,l			;a438	55 	U 
	ld d,l			;a439	55 	U 
	ld d,l			;a43a	55 	U 
	ld b,h			;a43b	44 	D 
	ld b,h			;a43c	44 	D 
	ld b,b			;a43d	40 	@ 
	nop			;a43e	00 	. 
	nop			;a43f	00 	. 
	nop			;a440	00 	. 
	nop			;a441	00 	. 
	xor d			;a442	aa 	. 
	cp e			;a443	bb 	. 
	dec de			;a444	1b 	. 
	cp e			;a445	bb 	. 
	cp e			;a446	bb 	. 
	cp e			;a447	bb 	. 
	and b			;a448	a0 	. 
	nop			;a449	00 	. 
	nop			;a44a	00 	. 
	nop			;a44b	00 	. 
	ld de,01110h		;a44c	11 10 11 	. . . 
	xor c			;a44f	a9 	. 
	xor d			;a450	aa 	. 
	xor d			;a451	aa 	. 
	xor d			;a452	aa 	. 
	cp e			;a453	bb 	. 
	ld de,00010h		;a454	11 10 00 	. . . 
	ld (bc),a			;a457	02 	. 
	xor d			;a458	aa 	. 
	xor d			;a459	aa 	. 
	xor d			;a45a	aa 	. 
	xor c			;a45b	a9 	. 
	ld de,00010h		;a45c	11 10 00 	. . . 
	nop			;a45f	00 	. 
	nop			;a460	00 	. 
	nop			;a461	00 	. 
	ld d,l			;a462	55 	U 
	xor 06eh		;a463	ee 6e 	. n 
	xor 0eeh		;a465	ee ee 	. . 
	xor 080h		;a467	ee 80 	. . 
	nop			;a469	00 	. 
	nop			;a46a	00 	. 
	nop			;a46b	00 	. 
	ld b,h			;a46c	44 	D 
	ld b,h			;a46d	44 	D 
	ld b,h			;a46e	44 	D 
	ld d,h			;a46f	54 	T 
	ld d,l			;a470	55 	U 
	ld d,l			;a471	55 	U 
	ld d,l			;a472	55 	U 
	xor 044h		;a473	ee 44 	. D 
	ld b,h			;a475	44 	D 
	nop			;a476	00 	. 
	ld bc,05555h		;a477	01 55 55 	. U U 
	ld d,l			;a47a	55 	U 
	ld d,h			;a47b	54 	T 
	ld b,h			;a47c	44 	D 
	ld b,h			;a47d	44 	D 
	nop			;a47e	00 	. 
	nop			;a47f	00 	. 
	nop			;a480	00 	. 
	ld bc,lbb2ah		;a481	01 2a bb 	. * . 
	cp e			;a484	bb 	. 
	cp e			;a485	bb 	. 
	cp e			;a486	bb 	. 
	cp d			;a487	ba 	. 
	nop			;a488	00 	. 
	nop			;a489	00 	. 
	nop			;a48a	00 	. 
	nop			;a48b	00 	. 
	sub c			;a48c	91 	. 
	ld de,laa91h		;a48d	11 91 aa 	. . . 
	xor d			;a490	aa 	. 
	xor d			;a491	aa 	. 
	xor d			;a492	aa 	. 
	cp e			;a493	bb 	. 
	sub c			;a494	91 	. 
	ld de,00000h		;a495	11 00 00 	. . . 
	ld hl,(laaaah)		;a498	2a aa aa 	* . . 
	xor d			;a49b	aa 	. 
	sub c			;a49c	91 	. 
	ld de,00000h		;a49d	11 00 00 	. . . 
	nop			;a4a0	00 	. 
	inc b			;a4a1	04 	. 
	ld d,l			;a4a2	55 	U 
	xor 0eeh		;a4a3	ee ee 	. . 
	xor 0eeh		;a4a5	ee ee 	. . 
	ret pe			;a4a7	e8 	. 
	nop			;a4a8	00 	. 
	nop			;a4a9	00 	. 
	nop			;a4aa	00 	. 
	nop			;a4ab	00 	. 
	ld b,h			;a4ac	44 	D 
	ld b,h			;a4ad	44 	D 
	ld b,h			;a4ae	44 	D 
	ld d,l			;a4af	55 	U 
	ld d,l			;a4b0	55 	U 
	ld d,l			;a4b1	55 	U 
	ld d,l			;a4b2	55 	U 
	xor 044h		;a4b3	ee 44 	. D 
	ld b,h			;a4b5	44 	D 
	ld b,b			;a4b6	40 	@ 
	nop			;a4b7	00 	. 
	dec d			;a4b8	15 	. 
	ld d,l			;a4b9	55 	U 
	ld d,l			;a4ba	55 	U 
	ld d,l			;a4bb	55 	U 
	ld b,h			;a4bc	44 	D 
	ld b,h			;a4bd	44 	D 
	ld b,b			;a4be	40 	@ 
	nop			;a4bf	00 	. 
	nop			;a4c0	00 	. 
	ld de,lbb12h		;a4c1	11 12 bb 	. . . 
	cp e			;a4c4	bb 	. 
	cp e			;a4c5	bb 	. 
	cp e			;a4c6	bb 	. 
	and b			;a4c7	a0 	. 
	nop			;a4c8	00 	. 
	nop			;a4c9	00 	. 
	nop			;a4ca	00 	. 
	nop			;a4cb	00 	. 
	xor c			;a4cc	a9 	. 
	ld de,laaa9h		;a4cd	11 a9 aa 	. . . 
	xor d			;a4d0	aa 	. 
	xor d			;a4d1	aa 	. 
	xor d			;a4d2	aa 	. 
	cp e			;a4d3	bb 	. 
	xor c			;a4d4	a9 	. 
	ld de,00010h		;a4d5	11 10 00 	. . . 
	ld (bc),a			;a4d8	02 	. 
	xor d			;a4d9	aa 	. 
	xor d			;a4da	aa 	. 
	xor d			;a4db	aa 	. 
	xor c			;a4dc	a9 	. 
	ld de,00010h		;a4dd	11 10 00 	. . . 
	nop			;a4e0	00 	. 
	ld b,h			;a4e1	44 	D 
	ld b,l			;a4e2	45 	E 
	xor 0eeh		;a4e3	ee ee 	. . 
	xor 0eeh		;a4e5	ee ee 	. . 
	add a,b			;a4e7	80 	. 
	nop			;a4e8	00 	. 
	nop			;a4e9	00 	. 
	nop			;a4ea	00 	. 
	nop			;a4eb	00 	. 
	ld d,h			;a4ec	54 	T 
	ld b,h			;a4ed	44 	D 
	ld d,h			;a4ee	54 	T 
	ld d,l			;a4ef	55 	U 
	ld d,l			;a4f0	55 	U 
	ld d,l			;a4f1	55 	U 
	ld d,l			;a4f2	55 	U 
	xor 054h		;a4f3	ee 54 	. T 
	ld b,h			;a4f5	44 	D 
	ld b,h			;a4f6	44 	D 
	nop			;a4f7	00 	. 
	ld bc,05555h		;a4f8	01 55 55 	. U U 
	ld d,l			;a4fb	55 	U 
	ld d,h			;a4fc	54 	T 
	ld b,h			;a4fd	44 	D 
	ld b,h			;a4fe	44 	D 
	nop			;a4ff	00 	. 
	ld b,l			;a500	45 	E 
	ld de,lbb11h		;a501	11 11 bb 	. . . 
	cp e			;a504	bb 	. 
	cp e			;a505	bb 	. 
	cp d			;a506	ba 	. 
	nop			;a507	00 	. 
	nop			;a508	00 	. 
	nop			;a509	00 	. 
	ld bc,laa80h		;a50a	01 80 aa 	. . . 
	sub c			;a50d	91 	. 
	xor d			;a50e	aa 	. 
	xor d			;a50f	aa 	. 
	xor d			;a510	aa 	. 
	xor d			;a511	aa 	. 
	xor d			;a512	aa 	. 
	cp e			;a513	bb 	. 
	xor d			;a514	aa 	. 
	sub c			;a515	91 	. 
	ld de,00000h		;a516	11 00 00 	. . . 
	ld hl,(laaaah)		;a519	2a aa aa 	* . . 
	xor d			;a51c	aa 	. 
	sub c			;a51d	91 	. 
	ld de,01191h		;a51e	11 91 11 	. . . 
	ld b,h			;a521	44 	D 
	ld b,(hl)			;a522	46 	F 
	xor 0eeh		;a523	ee ee 	. . 
	xor 0e8h		;a525	ee e8 	. . 
	nop			;a527	00 	. 
	nop			;a528	00 	. 
	nop			;a529	00 	. 
	inc bc			;a52a	03 	. 
	ret nz			;a52b	c0 	. 
	ld d,l			;a52c	55 	U 
	ld b,h			;a52d	44 	D 
	ld d,l			;a52e	55 	U 
	ld d,l			;a52f	55 	U 
	ld d,l			;a530	55 	U 
	ld d,l			;a531	55 	U 
	ld d,l			;a532	55 	U 
	xor 055h		;a533	ee 55 	. U 
	ld b,h			;a535	44 	D 
	ld b,h			;a536	44 	D 
	ld b,b			;a537	40 	@ 
	nop			;a538	00 	. 
	dec d			;a539	15 	. 
	ld d,l			;a53a	55 	U 
	ld d,l			;a53b	55 	U 
	ld d,l			;a53c	55 	U 
	ld b,h			;a53d	44 	D 
	ld b,h			;a53e	44 	D 
	ld b,h			;a53f	44 	D 
	ld b,(hl)			;a540	46 	F 
	ld de,lbb1bh		;a541	11 1b bb 	. . . 
	cp e			;a544	bb 	. 
	cp e			;a545	bb 	. 
	and b			;a546	a0 	. 
	nop			;a547	00 	. 
	nop			;a548	00 	. 
	nop			;a549	00 	. 
	inc bc			;a54a	03 	. 
	ret po			;a54b	e0 	. 
	xor d			;a54c	aa 	. 
	xor c			;a54d	a9 	. 
	xor d			;a54e	aa 	. 
	xor d			;a54f	aa 	. 
	xor d			;a550	aa 	. 
	xor d			;a551	aa 	. 
	xor d			;a552	aa 	. 
	cp e			;a553	bb 	. 
	xor d			;a554	aa 	. 
	xor c			;a555	a9 	. 
	ld de,00010h		;a556	11 10 00 	. . . 
	ld (bc),a			;a559	02 	. 
	xor d			;a55a	aa 	. 
	xor d			;a55b	aa 	. 
	xor d			;a55c	aa 	. 
	xor c			;a55d	a9 	. 
	ld de,01ba9h		;a55e	11 a9 1b 	. . . 
	ld b,h			;a561	44 	D 
	ld l,(hl)			;a562	6e 	n 
	xor 0eeh		;a563	ee ee 	. . 
	xor 080h		;a565	ee 80 	. . 
	nop			;a567	00 	. 
	nop			;a568	00 	. 
	nop			;a569	00 	. 
	ld bc,05580h		;a56a	01 80 55 	. . U 
	ld d,h			;a56d	54 	T 
	ld d,l			;a56e	55 	U 
	ld d,l			;a56f	55 	U 
	ld d,l			;a570	55 	U 
	ld d,l			;a571	55 	U 
	ld d,l			;a572	55 	U 
	xor 055h		;a573	ee 55 	. U 
	ld d,h			;a575	54 	T 
	ld b,h			;a576	44 	D 
	ld b,h			;a577	44 	D 
	nop			;a578	00 	. 
	ld bc,05555h		;a579	01 55 55 	. U U 
	ld d,l			;a57c	55 	U 
	ld d,h			;a57d	54 	T 
	ld b,h			;a57e	44 	D 
	ld d,h			;a57f	54 	T 
	ld l,(hl)			;a580	6e 	n 
	ld de,lbbbbh		;a581	11 bb bb 	. . . 
	cp e			;a584	bb 	. 
	cp d			;a585	ba 	. 
	nop			;a586	00 	. 
	nop			;a587	00 	. 
	nop			;a588	00 	. 
	nop			;a589	00 	. 
	inc bc			;a58a	03 	. 
	ret po			;a58b	e0 	. 
	xor d			;a58c	aa 	. 
	xor d			;a58d	aa 	. 
	xor d			;a58e	aa 	. 
	xor d			;a58f	aa 	. 
	xor d			;a590	aa 	. 
	xor d			;a591	aa 	. 
	xor d			;a592	aa 	. 
	cp e			;a593	bb 	. 
	ld hl,(091aah)		;a594	2a aa 91 	* . . 
	ld de,00000h		;a597	11 00 00 	. . . 
	ld hl,(laaaah)		;a59a	2a aa aa 	* . . 
	xor d			;a59d	aa 	. 
	sub c			;a59e	91 	. 
	ld de,04644h		;a59f	11 44 46 	. D F 
	xor 0eeh		;a5a2	ee ee 	. . 
	xor 0e8h		;a5a4	ee e8 	. . 
	nop			;a5a6	00 	. 
	nop			;a5a7	00 	. 
	nop			;a5a8	00 	. 
	nop			;a5a9	00 	. 
	inc bc			;a5aa	03 	. 
	ret po			;a5ab	e0 	. 
	ld d,l			;a5ac	55 	U 
	ld d,l			;a5ad	55 	U 
	ld d,l			;a5ae	55 	U 
	ld d,l			;a5af	55 	U 
	ld d,l			;a5b0	55 	U 
	ld d,l			;a5b1	55 	U 
	ld d,l			;a5b2	55 	U 
	xor 015h		;a5b3	ee 15 	. . 
	ld d,l			;a5b5	55 	U 
	ld b,h			;a5b6	44 	D 
	ld b,h			;a5b7	44 	D 
	ld b,b			;a5b8	40 	@ 
	nop			;a5b9	00 	. 
	dec d			;a5ba	15 	. 
	ld d,l			;a5bb	55 	U 
	ld d,l			;a5bc	55 	U 
	ld d,l			;a5bd	55 	U 
	ld b,h			;a5be	44 	D 
	ld b,h			;a5bf	44 	D 
	ld c,c			;a5c0	49 	I 
	dec de			;a5c1	1b 	. 
	cp e			;a5c2	bb 	. 
	cp e			;a5c3	bb 	. 
	cp e			;a5c4	bb 	. 
	and b			;a5c5	a0 	. 
	nop			;a5c6	00 	. 
	nop			;a5c7	00 	. 
	nop			;a5c8	00 	. 
	nop			;a5c9	00 	. 
	inc bc			;a5ca	03 	. 
	ret po			;a5cb	e0 	. 
	xor d			;a5cc	aa 	. 
	xor d			;a5cd	aa 	. 
	xor d			;a5ce	aa 	. 
	xor d			;a5cf	aa 	. 
	xor d			;a5d0	aa 	. 
	xor d			;a5d1	aa 	. 
	xor d			;a5d2	aa 	. 
	cp e			;a5d3	bb 	. 
	ld (bc),a			;a5d4	02 	. 
	xor d			;a5d5	aa 	. 
	xor c			;a5d6	a9 	. 
	ld de,00010h		;a5d7	11 10 00 	. . . 
	ld (bc),a			;a5da	02 	. 
	xor d			;a5db	aa 	. 
	xor d			;a5dc	aa 	. 
	xor d			;a5dd	aa 	. 
	xor c			;a5de	a9 	. 
	ld de,l6e14h		;a5df	11 14 6e 	. . n 
	xor 0eeh		;a5e2	ee ee 	. . 
	xor 080h		;a5e4	ee 80 	. . 
	nop			;a5e6	00 	. 
	nop			;a5e7	00 	. 
	nop			;a5e8	00 	. 
	nop			;a5e9	00 	. 
	inc bc			;a5ea	03 	. 
	and b			;a5eb	a0 	. 
	ld d,l			;a5ec	55 	U 
	ld d,l			;a5ed	55 	U 
	ld d,l			;a5ee	55 	U 
	ld d,l			;a5ef	55 	U 
	ld d,l			;a5f0	55 	U 
	ld d,l			;a5f1	55 	U 
	ld d,l			;a5f2	55 	U 
	xor 001h		;a5f3	ee 01 	. . 
	ld d,l			;a5f5	55 	U 
	ld d,h			;a5f6	54 	T 
	ld b,h			;a5f7	44 	D 
	ld b,h			;a5f8	44 	D 
	nop			;a5f9	00 	. 
	ld bc,05555h		;a5fa	01 55 55 	. U U 
	ld d,l			;a5fd	55 	U 
	ld d,h			;a5fe	54 	T 
	ld b,h			;a5ff	44 	D 
	xor 0bbh		;a600	ee bb 	. . 
	cp e			;a602	bb 	. 
	cp e			;a603	bb 	. 
	cp d			;a604	ba 	. 
	nop			;a605	00 	. 
	ld bc,00000h		;a606	01 00 00 	. . . 
	nop			;a609	00 	. 
	rlca			;a60a	07 	. 
	ret p			;a60b	f0 	. 
	xor d			;a60c	aa 	. 
	xor d			;a60d	aa 	. 
	xor d			;a60e	aa 	. 
	xor d			;a60f	aa 	. 
	xor d			;a610	aa 	. 
	xor d			;a611	aa 	. 
	xor d			;a612	aa 	. 
	cp e			;a613	bb 	. 
	nop			;a614	00 	. 
	ld hl,(091aah)		;a615	2a aa 91 	* . . 
	ld de,00000h		;a618	11 00 00 	. . . 
	ld hl,(laaaah)		;a61b	2a aa aa 	* . . 
	xor d			;a61e	aa 	. 
	xor d			;a61f	aa 	. 
	cp e			;a620	bb 	. 
	xor 0eeh		;a621	ee ee 	. . 
	xor 0e8h		;a623	ee e8 	. . 
	nop			;a625	00 	. 
	inc b			;a626	04 	. 
	ld b,b			;a627	40 	@ 
	nop			;a628	00 	. 
	nop			;a629	00 	. 
	rlca			;a62a	07 	. 
	ret p			;a62b	f0 	. 
	ld d,l			;a62c	55 	U 
	ld d,l			;a62d	55 	U 
	ld d,l			;a62e	55 	U 
	push af			;a62f	f5 	. 
	ld d,l			;a630	55 	U 
	push af			;a631	f5 	. 
	ld d,l			;a632	55 	U 
	xor 000h		;a633	ee 00 	. . 
	dec d			;a635	15 	. 
	ld d,l			;a636	55 	U 
	ld b,h			;a637	44 	D 
	ld b,h			;a638	44 	D 
	ld b,b			;a639	40 	@ 
	nop			;a63a	00 	. 
	dec d			;a63b	15 	. 
	ld d,l			;a63c	55 	U 
	ld d,l			;a63d	55 	U 
	ld d,l			;a63e	55 	U 
	push af			;a63f	f5 	. 
	jp pe,lbbbbh		;a640	ea bb bb 	. . . 
	cp e			;a643	bb 	. 
	and b			;a644	a0 	. 
	nop			;a645	00 	. 
	ld de,00010h		;a646	11 10 00 	. . . 
	nop			;a649	00 	. 
	ld a,(bc)			;a64a	0a 	. 
	and b			;a64b	a0 	. 
	xor d			;a64c	aa 	. 
	xor d			;a64d	aa 	. 
	xor d			;a64e	aa 	. 
	cp d			;a64f	ba 	. 
	xor d			;a650	aa 	. 
	cp d			;a651	ba 	. 
	xor d			;a652	aa 	. 
	cp e			;a653	bb 	. 
	nop			;a654	00 	. 
	ld (bc),a			;a655	02 	. 
	xor d			;a656	aa 	. 
	xor c			;a657	a9 	. 
	ld de,00010h		;a658	11 10 00 	. . . 
	ld (bc),a			;a65b	02 	. 
	xor d			;a65c	aa 	. 
	xor d			;a65d	aa 	. 
	xor d			;a65e	aa 	. 
	cp d			;a65f	ba 	. 
	or l			;a660	b5 	. 
	xor 0eeh		;a661	ee ee 	. . 
	xor 080h		;a663	ee 80 	. . 
	nop			;a665	00 	. 
	ld b,h			;a666	44 	D 
	ld b,h			;a667	44 	D 
	nop			;a668	00 	. 
	nop			;a669	00 	. 
	ld bc,05580h		;a66a	01 80 55 	. . U 
	ld d,l			;a66d	55 	U 
	ld d,l			;a66e	55 	U 
	rst 28h			;a66f	ef 	. 
	ld d,l			;a670	55 	U 
	rst 28h			;a671	ef 	. 
	ld d,l			;a672	55 	U 
	xor 000h		;a673	ee 00 	. . 
	ld bc,05455h		;a675	01 55 54 	. U T 
	ld b,h			;a678	44 	D 
	ld b,h			;a679	44 	D 
	nop			;a67a	00 	. 
	ld bc,05555h		;a67b	01 55 55 	. U U 
	ld d,l			;a67e	55 	U 
	rst 28h			;a67f	ef 	. 
	xor d			;a680	aa 	. 
	cp e			;a681	bb 	. 
	cp e			;a682	bb 	. 
	cp d			;a683	ba 	. 
	nop			;a684	00 	. 
	nop			;a685	00 	. 
	sub c			;a686	91 	. 
	ld de,00000h		;a687	11 00 00 	. . . 
	ld bc,02ac0h		;a68a	01 c0 2a 	. . * 
	xor d			;a68d	aa 	. 
	xor d			;a68e	aa 	. 
	cp e			;a68f	bb 	. 
	xor d			;a690	aa 	. 
	cp e			;a691	bb 	. 
	xor d			;a692	aa 	. 
	cp e			;a693	bb 	. 
	nop			;a694	00 	. 
	nop			;a695	00 	. 
	xor d			;a696	aa 	. 
	xor d			;a697	aa 	. 
	sub c			;a698	91 	. 
	ld de,00000h		;a699	11 00 00 	. . . 
	ld hl,(laaaah)		;a69c	2a aa aa 	* . . 
	xor d			;a69f	aa 	. 
	cp e			;a6a0	bb 	. 
	xor 0eeh		;a6a1	ee ee 	. . 
	ret pe			;a6a3	e8 	. 
	nop			;a6a4	00 	. 
	nop			;a6a5	00 	. 
	ld b,h			;a6a6	44 	D 
	ld b,(hl)			;a6a7	46 	F 
	nop			;a6a8	00 	. 
	nop			;a6a9	00 	. 
	inc bc			;a6aa	03 	. 
	ret nz			;a6ab	c0 	. 
	dec d			;a6ac	15 	. 
	ld d,l			;a6ad	55 	U 
	ld d,l			;a6ae	55 	U 
	xor 055h		;a6af	ee 55 	. U 
	xor 055h		;a6b1	ee 55 	. U 
	xor 000h		;a6b3	ee 00 	. . 
	nop			;a6b5	00 	. 
	ld d,l			;a6b6	55 	U 
	ld d,l			;a6b7	55 	U 
	ld b,h			;a6b8	44 	D 
	ld b,h			;a6b9	44 	D 
	ld b,b			;a6ba	40 	@ 
	nop			;a6bb	00 	. 
	dec d			;a6bc	15 	. 
	ld d,l			;a6bd	55 	U 
	ld d,l			;a6be	55 	U 
	ld d,l			;a6bf	55 	U 
	xor 0bbh		;a6c0	ee bb 	. . 
	cp e			;a6c2	bb 	. 
	and b			;a6c3	a0 	. 
	nop			;a6c4	00 	. 
	nop			;a6c5	00 	. 
	xor c			;a6c6	a9 	. 
	dec de			;a6c7	1b 	. 
	nop			;a6c8	00 	. 
	nop			;a6c9	00 	. 
	ld bc,002c0h		;a6ca	01 c0 02 	. . . 
	xor d			;a6cd	aa 	. 
	xor d			;a6ce	aa 	. 
	cp e			;a6cf	bb 	. 
	xor d			;a6d0	aa 	. 
	cp e			;a6d1	bb 	. 
	xor d			;a6d2	aa 	. 
	cp e			;a6d3	bb 	. 
	nop			;a6d4	00 	. 
	nop			;a6d5	00 	. 
	xor d			;a6d6	aa 	. 
	xor d			;a6d7	aa 	. 
	xor c			;a6d8	a9 	. 
	ld de,00010h		;a6d9	11 10 00 	. . . 
	ld (bc),a			;a6dc	02 	. 
	xor d			;a6dd	aa 	. 
	xor d			;a6de	aa 	. 
	xor d			;a6df	aa 	. 
	cp e			;a6e0	bb 	. 
	xor 0eeh		;a6e1	ee ee 	. . 
	add a,b			;a6e3	80 	. 
	nop			;a6e4	00 	. 
	nop			;a6e5	00 	. 
	ld d,h			;a6e6	54 	T 
	ld l,(hl)			;a6e7	6e 	n 
	nop			;a6e8	00 	. 
	nop			;a6e9	00 	. 
	nop			;a6ea	00 	. 
	nop			;a6eb	00 	. 
	ld bc,05555h		;a6ec	01 55 55 	. U U 
	xor 055h		;a6ef	ee 55 	. U 
	xor 055h		;a6f1	ee 55 	. U 
	xor 000h		;a6f3	ee 00 	. . 
	nop			;a6f5	00 	. 
	ld d,l			;a6f6	55 	U 
	ld d,l			;a6f7	55 	U 
	ld d,h			;a6f8	54 	T 
	ld b,h			;a6f9	44 	D 
	ld b,h			;a6fa	44 	D 
	nop			;a6fb	00 	. 
	ld bc,05555h		;a6fc	01 55 55 	. U U 
	ld d,l			;a6ff	55 	U 
	xor 0bbh		;a700	ee bb 	. . 
	cp d			;a702	ba 	. 
	nop			;a703	00 	. 
	nop			;a704	00 	. 
	nop			;a705	00 	. 
	xor d			;a706	aa 	. 
	cp e			;a707	bb 	. 
	nop			;a708	00 	. 
	nop			;a709	00 	. 
	nop			;a70a	00 	. 
	nop			;a70b	00 	. 
	nop			;a70c	00 	. 
	ld hl,(lbbaah)		;a70d	2a aa bb 	* . . 
	xor d			;a710	aa 	. 
	cp e			;a711	bb 	. 
	xor d			;a712	aa 	. 
	cp e			;a713	bb 	. 
	nop			;a714	00 	. 
	nop			;a715	00 	. 
	xor d			;a716	aa 	. 
	xor d			;a717	aa 	. 
	xor d			;a718	aa 	. 
	sub c			;a719	91 	. 
	ld de,00000h		;a71a	11 00 00 	. . . 
	ld hl,(laaaah)		;a71d	2a aa aa 	* . . 
	cp e			;a720	bb 	. 
	xor 0e8h		;a721	ee e8 	. . 
	nop			;a723	00 	. 
	nop			;a724	00 	. 
	nop			;a725	00 	. 
	ld d,l			;a726	55 	U 
	xor 000h		;a727	ee 00 	. . 
	nop			;a729	00 	. 
	nop			;a72a	00 	. 
	nop			;a72b	00 	. 
	nop			;a72c	00 	. 
	dec d			;a72d	15 	. 
	ld d,l			;a72e	55 	U 
	xor 055h		;a72f	ee 55 	. U 
	xor 055h		;a731	ee 55 	. U 
	xor 000h		;a733	ee 00 	. . 
	nop			;a735	00 	. 
	ld d,l			;a736	55 	U 
	push af			;a737	f5 	. 
	ld d,l			;a738	55 	U 
	ld b,h			;a739	44 	D 
	ld b,h			;a73a	44 	D 
	ld b,b			;a73b	40 	@ 
	nop			;a73c	00 	. 
	dec d			;a73d	15 	. 
	ld d,l			;a73e	55 	U 
	push af			;a73f	f5 	. 
	jp pe,la0bbh		;a740	ea bb a0 	. . . 
	nop			;a743	00 	. 
	nop			;a744	00 	. 
	nop			;a745	00 	. 
	xor d			;a746	aa 	. 
	cp e			;a747	bb 	. 
	nop			;a748	00 	. 
	nop			;a749	00 	. 
	nop			;a74a	00 	. 
	nop			;a74b	00 	. 
	nop			;a74c	00 	. 
	ld (bc),a			;a74d	02 	. 
	xor d			;a74e	aa 	. 
	cp e			;a74f	bb 	. 
	xor d			;a750	aa 	. 
	cp e			;a751	bb 	. 
	xor d			;a752	aa 	. 
	cp e			;a753	bb 	. 
	nop			;a754	00 	. 
	nop			;a755	00 	. 
	xor d			;a756	aa 	. 
	cp d			;a757	ba 	. 
	xor d			;a758	aa 	. 
	xor c			;a759	a9 	. 
	ld de,00010h		;a75a	11 10 00 	. . . 
	ld (bc),a			;a75d	02 	. 
	xor d			;a75e	aa 	. 
	cp d			;a75f	ba 	. 
	or l			;a760	b5 	. 
	xor 080h		;a761	ee 80 	. . 
	nop			;a763	00 	. 
	nop			;a764	00 	. 
	nop			;a765	00 	. 
	ld d,l			;a766	55 	U 
	xor 000h		;a767	ee 00 	. . 
	nop			;a769	00 	. 
	nop			;a76a	00 	. 
	nop			;a76b	00 	. 
	nop			;a76c	00 	. 
	ld bc,lee55h		;a76d	01 55 ee 	. U . 
	ld d,l			;a770	55 	U 
	xor 055h		;a771	ee 55 	. U 
	xor 000h		;a773	ee 00 	. . 
	nop			;a775	00 	. 
	ld d,l			;a776	55 	U 
	rst 28h			;a777	ef 	. 
	ld d,l			;a778	55 	U 
	ld d,h			;a779	54 	T 
	ld b,h			;a77a	44 	D 
	ld b,h			;a77b	44 	D 
	nop			;a77c	00 	. 
	ld bc,lef55h		;a77d	01 55 ef 	. U . 
	xor d			;a780	aa 	. 
	cp d			;a781	ba 	. 
	nop			;a782	00 	. 
	nop			;a783	00 	. 
	nop			;a784	00 	. 
	nop			;a785	00 	. 
	xor d			;a786	aa 	. 
	cp e			;a787	bb 	. 
	nop			;a788	00 	. 
	nop			;a789	00 	. 
	nop			;a78a	00 	. 
	nop			;a78b	00 	. 
	nop			;a78c	00 	. 
	nop			;a78d	00 	. 
	ld hl,(laabah)		;a78e	2a ba aa 	* . . 
	cp e			;a791	bb 	. 
	xor d			;a792	aa 	. 
	cp e			;a793	bb 	. 
	nop			;a794	00 	. 
	nop			;a795	00 	. 
	xor d			;a796	aa 	. 
	cp e			;a797	bb 	. 
	xor d			;a798	aa 	. 
	xor d			;a799	aa 	. 
	sub c			;a79a	91 	. 
	ld de,00000h		;a79b	11 00 00 	. . . 
	ld hl,(lbbaah)		;a79e	2a aa bb 	* . . 
	ret pe			;a7a1	e8 	. 
	nop			;a7a2	00 	. 
	nop			;a7a3	00 	. 
	nop			;a7a4	00 	. 
	nop			;a7a5	00 	. 
	ld d,l			;a7a6	55 	U 
	xor 000h		;a7a7	ee 00 	. . 
	nop			;a7a9	00 	. 
	nop			;a7aa	00 	. 
	nop			;a7ab	00 	. 
	nop			;a7ac	00 	. 
	nop			;a7ad	00 	. 
	dec d			;a7ae	15 	. 
	ret pe			;a7af	e8 	. 
	ld d,l			;a7b0	55 	U 
	xor 055h		;a7b1	ee 55 	. U 
	xor 000h		;a7b3	ee 00 	. . 
	nop			;a7b5	00 	. 
	ld d,l			;a7b6	55 	U 
	xor 055h		;a7b7	ee 55 	. U 
	ld d,l			;a7b9	55 	U 
	ld b,h			;a7ba	44 	D 
	ld b,(hl)			;a7bb	46 	F 
	nop			;a7bc	00 	. 
	nop			;a7bd	00 	. 
	dec d			;a7be	15 	. 
	ld d,l			;a7bf	55 	U 
	xor 0a0h		;a7c0	ee a0 	. . 
	nop			;a7c2	00 	. 
	nop			;a7c3	00 	. 
	nop			;a7c4	00 	. 
	nop			;a7c5	00 	. 
	xor d			;a7c6	aa 	. 
	cp e			;a7c7	bb 	. 
	nop			;a7c8	00 	. 
	nop			;a7c9	00 	. 
	nop			;a7ca	00 	. 
	nop			;a7cb	00 	. 
	nop			;a7cc	00 	. 
	nop			;a7cd	00 	. 
	ld (bc),a			;a7ce	02 	. 
	and b			;a7cf	a0 	. 
	xor d			;a7d0	aa 	. 
	cp e			;a7d1	bb 	. 
	xor d			;a7d2	aa 	. 
	cp e			;a7d3	bb 	. 
	nop			;a7d4	00 	. 
	nop			;a7d5	00 	. 
	xor d			;a7d6	aa 	. 
	cp e			;a7d7	bb 	. 
	xor d			;a7d8	aa 	. 
	xor d			;a7d9	aa 	. 
	xor c			;a7da	a9 	. 
	dec de			;a7db	1b 	. 
	nop			;a7dc	00 	. 
	nop			;a7dd	00 	. 
	ld (bc),a			;a7de	02 	. 
	xor d			;a7df	aa 	. 
	cp e			;a7e0	bb 	. 
	add a,b			;a7e1	80 	. 
	nop			;a7e2	00 	. 
	nop			;a7e3	00 	. 
	nop			;a7e4	00 	. 
	nop			;a7e5	00 	. 
	ld d,l			;a7e6	55 	U 
	xor 000h		;a7e7	ee 00 	. . 
	nop			;a7e9	00 	. 
	nop			;a7ea	00 	. 
	nop			;a7eb	00 	. 
	nop			;a7ec	00 	. 
	nop			;a7ed	00 	. 
	ld bc,05580h		;a7ee	01 80 55 	. . U 
	xor 055h		;a7f1	ee 55 	. U 
	xor 000h		;a7f3	ee 00 	. . 
	nop			;a7f5	00 	. 
	ld d,l			;a7f6	55 	U 
	xor 055h		;a7f7	ee 55 	. U 
	ld d,l			;a7f9	55 	U 
	ld d,h			;a7fa	54 	T 
	ld l,(hl)			;a7fb	6e 	n 
	nop			;a7fc	00 	. 
	nop			;a7fd	00 	. 
	ld bc,00055h		;a7fe	01 55 00 	. U . 
	nop			;a801	00 	. 
	nop			;a802	00 	. 
	nop			;a803	00 	. 
	nop			;a804	00 	. 
	nop			;a805	00 	. 
	xor d			;a806	aa 	. 
	cp e			;a807	bb 	. 
	ld bc,00000h		;a808	01 00 00 	. . . 
	nop			;a80b	00 	. 
	nop			;a80c	00 	. 
	nop			;a80d	00 	. 
	ld bc,laa00h		;a80e	01 00 aa 	. . . 
	cp e			;a811	bb 	. 
	xor d			;a812	aa 	. 
	cp e			;a813	bb 	. 
	nop			;a814	00 	. 
	nop			;a815	00 	. 
	xor d			;a816	aa 	. 
	cp e			;a817	bb 	. 
	xor d			;a818	aa 	. 
	xor d			;a819	aa 	. 
	xor d			;a81a	aa 	. 
	cp e			;a81b	bb 	. 
	nop			;a81c	00 	. 
	nop			;a81d	00 	. 
	nop			;a81e	00 	. 
	nop			;a81f	00 	. 
	nop			;a820	00 	. 
	nop			;a821	00 	. 
	nop			;a822	00 	. 
	nop			;a823	00 	. 
	nop			;a824	00 	. 
	nop			;a825	00 	. 
	ld d,l			;a826	55 	U 
	xor 004h		;a827	ee 04 	. . 
	ld b,b			;a829	40 	@ 
	nop			;a82a	00 	. 
	nop			;a82b	00 	. 
	nop			;a82c	00 	. 
	nop			;a82d	00 	. 
	inc b			;a82e	04 	. 
	ld b,b			;a82f	40 	@ 
	ld d,l			;a830	55 	U 
	xor 055h		;a831	ee 55 	. U 
	xor 000h		;a833	ee 00 	. . 
	nop			;a835	00 	. 
	ld d,l			;a836	55 	U 
	xor 055h		;a837	ee 55 	. U 
	push af			;a839	f5 	. 
	ld d,l			;a83a	55 	U 
	xor 000h		;a83b	ee 00 	. . 
	nop			;a83d	00 	. 
	nop			;a83e	00 	. 
	nop			;a83f	00 	. 
	nop			;a840	00 	. 
	nop			;a841	00 	. 
	nop			;a842	00 	. 
	nop			;a843	00 	. 
	nop			;a844	00 	. 
	nop			;a845	00 	. 
	xor d			;a846	aa 	. 
	cp e			;a847	bb 	. 
	ld de,00010h		;a848	11 10 00 	. . . 
	nop			;a84b	00 	. 
	nop			;a84c	00 	. 
	nop			;a84d	00 	. 
	ld de,laa10h		;a84e	11 10 aa 	. . . 
	cp e			;a851	bb 	. 
	xor d			;a852	aa 	. 
	cp e			;a853	bb 	. 
	nop			;a854	00 	. 
	nop			;a855	00 	. 
	xor d			;a856	aa 	. 
	cp e			;a857	bb 	. 
	xor d			;a858	aa 	. 
	cp d			;a859	ba 	. 
	xor d			;a85a	aa 	. 
	cp e			;a85b	bb 	. 
	nop			;a85c	00 	. 
	nop			;a85d	00 	. 
	nop			;a85e	00 	. 
	nop			;a85f	00 	. 
	nop			;a860	00 	. 
	nop			;a861	00 	. 
	nop			;a862	00 	. 
	nop			;a863	00 	. 
	nop			;a864	00 	. 
	nop			;a865	00 	. 
	ld d,l			;a866	55 	U 
	xor 044h		;a867	ee 44 	. D 
	ld b,h			;a869	44 	D 
	nop			;a86a	00 	. 
	nop			;a86b	00 	. 
	nop			;a86c	00 	. 
	nop			;a86d	00 	. 
	ld b,h			;a86e	44 	D 
	ld b,h			;a86f	44 	D 
	ld d,l			;a870	55 	U 
	xor 055h		;a871	ee 55 	. U 
	xor 000h		;a873	ee 00 	. . 
	nop			;a875	00 	. 
	ld d,l			;a876	55 	U 
	xor 055h		;a877	ee 55 	. U 
	rst 28h			;a879	ef 	. 
	ld d,l			;a87a	55 	U 
	xor 000h		;a87b	ee 00 	. . 
	nop			;a87d	00 	. 
	nop			;a87e	00 	. 
	nop			;a87f	00 	. 
	nop			;a880	00 	. 
	nop			;a881	00 	. 
	nop			;a882	00 	. 
	nop			;a883	00 	. 
	nop			;a884	00 	. 
	nop			;a885	00 	. 
	xor d			;a886	aa 	. 
	cp e			;a887	bb 	. 
	sub c			;a888	91 	. 
	ld de,00000h		;a889	11 00 00 	. . . 
	nop			;a88c	00 	. 
	nop			;a88d	00 	. 
	sub c			;a88e	91 	. 
	ld de,lba2ah		;a88f	11 2a ba 	. * . 
	xor d			;a892	aa 	. 
	cp e			;a893	bb 	. 
	nop			;a894	00 	. 
	nop			;a895	00 	. 
	xor d			;a896	aa 	. 
	cp e			;a897	bb 	. 
	xor d			;a898	aa 	. 
	cp e			;a899	bb 	. 
	xor d			;a89a	aa 	. 
	cp e			;a89b	bb 	. 
	nop			;a89c	00 	. 
	nop			;a89d	00 	. 
	nop			;a89e	00 	. 
	nop			;a89f	00 	. 
	nop			;a8a0	00 	. 
	nop			;a8a1	00 	. 
	nop			;a8a2	00 	. 
	nop			;a8a3	00 	. 
	nop			;a8a4	00 	. 
	nop			;a8a5	00 	. 
	ld d,l			;a8a6	55 	U 
	xor 044h		;a8a7	ee 44 	. D 
	ld b,(hl)			;a8a9	46 	F 
	ld b,b			;a8aa	40 	@ 
	nop			;a8ab	00 	. 
	nop			;a8ac	00 	. 
	nop			;a8ad	00 	. 
	ld b,h			;a8ae	44 	D 
	ld b,(hl)			;a8af	46 	F 
	dec d			;a8b0	15 	. 
	ret pe			;a8b1	e8 	. 
	ld d,l			;a8b2	55 	U 
	xor 000h		;a8b3	ee 00 	. . 
	nop			;a8b5	00 	. 
	ld d,l			;a8b6	55 	U 
	xor 055h		;a8b7	ee 55 	. U 
	xor 055h		;a8b9	ee 55 	. U 
	xor 000h		;a8bb	ee 00 	. . 
	nop			;a8bd	00 	. 
	nop			;a8be	00 	. 
	nop			;a8bf	00 	. 
	nop			;a8c0	00 	. 
	nop			;a8c1	00 	. 
	nop			;a8c2	00 	. 
	nop			;a8c3	00 	. 
	nop			;a8c4	00 	. 
	nop			;a8c5	00 	. 
	xor d			;a8c6	aa 	. 
	cp e			;a8c7	bb 	. 
	xor c			;a8c8	a9 	. 
	dec de			;a8c9	1b 	. 
	djnz la8cch		;a8ca	10 00 	. . 
la8cch:
	nop			;a8cc	00 	. 
	nop			;a8cd	00 	. 
	xor c			;a8ce	a9 	. 
	dec de			;a8cf	1b 	. 
	ld (bc),a			;a8d0	02 	. 
	and b			;a8d1	a0 	. 
	xor d			;a8d2	aa 	. 
	cp e			;a8d3	bb 	. 
	nop			;a8d4	00 	. 
	nop			;a8d5	00 	. 
	xor d			;a8d6	aa 	. 
	cp e			;a8d7	bb 	. 
	xor d			;a8d8	aa 	. 
	cp e			;a8d9	bb 	. 
	xor d			;a8da	aa 	. 
	cp e			;a8db	bb 	. 
	nop			;a8dc	00 	. 
	nop			;a8dd	00 	. 
	nop			;a8de	00 	. 
	nop			;a8df	00 	. 
	nop			;a8e0	00 	. 
	nop			;a8e1	00 	. 
	nop			;a8e2	00 	. 
	nop			;a8e3	00 	. 
	nop			;a8e4	00 	. 
	nop			;a8e5	00 	. 
	ld d,l			;a8e6	55 	U 
	xor 054h		;a8e7	ee 54 	. T 
	ld l,(hl)			;a8e9	6e 	n 
	ld b,h			;a8ea	44 	D 
	nop			;a8eb	00 	. 
	nop			;a8ec	00 	. 
	nop			;a8ed	00 	. 
	ld d,h			;a8ee	54 	T 
	ld l,(hl)			;a8ef	6e 	n 
	ld bc,05580h		;a8f0	01 80 55 	. . U 
	xor 000h		;a8f3	ee 00 	. . 
	nop			;a8f5	00 	. 
	ld d,l			;a8f6	55 	U 
	xor 055h		;a8f7	ee 55 	. U 
	xor 055h		;a8f9	ee 55 	. U 
	xor 000h		;a8fb	ee 00 	. . 
	nop			;a8fd	00 	. 
	nop			;a8fe	00 	. 
	nop			;a8ff	00 	. 
	nop			;a900	00 	. 
	nop			;a901	00 	. 
	nop			;a902	00 	. 
	nop			;a903	00 	. 
	nop			;a904	00 	. 
	nop			;a905	00 	. 
	xor d			;a906	aa 	. 
	cp e			;a907	bb 	. 
	xor d			;a908	aa 	. 
	cp e			;a909	bb 	. 
	ld de,00000h		;a90a	11 00 00 	. . . 
	nop			;a90d	00 	. 
	xor d			;a90e	aa 	. 
	cp e			;a90f	bb 	. 
	nop			;a910	00 	. 
la911h:
	nop			;a911	00 	. 
	xor d			;a912	aa 	. 
	cp e			;a913	bb 	. 
	nop			;a914	00 	. 
	nop			;a915	00 	. 
	xor d			;a916	aa 	. 
	cp e			;a917	bb 	. 
	xor d			;a918	aa 	. 
	cp e			;a919	bb 	. 
	xor d			;a91a	aa 	. 
	cp e			;a91b	bb 	. 
	nop			;a91c	00 	. 
	nop			;a91d	00 	. 
	nop			;a91e	00 	. 
	nop			;a91f	00 	. 
	nop			;a920	00 	. 
	nop			;a921	00 	. 
	nop			;a922	00 	. 
	nop			;a923	00 	. 
	nop			;a924	00 	. 
	nop			;a925	00 	. 
	ld d,l			;a926	55 	U 
	xor 055h		;a927	ee 55 	. U 
	xor 046h		;a929	ee 46 	. F 
	nop			;a92b	00 	. 
	nop			;a92c	00 	. 
	nop			;a92d	00 	. 
	ld d,l			;a92e	55 	U 
	xor 000h		;a92f	ee 00 	. . 
	nop			;a931	00 	. 
	ld d,l			;a932	55 	U 
	xor 000h		;a933	ee 00 	. . 
	nop			;a935	00 	. 
	ld d,l			;a936	55 	U 
	xor 055h		;a937	ee 55 	. U 
	xor 055h		;a939	ee 55 	. U 
	xor 000h		;a93b	ee 00 	. . 
	nop			;a93d	00 	. 
	nop			;a93e	00 	. 
	nop			;a93f	00 	. 
	nop			;a940	00 	. 
	nop			;a941	00 	. 
	nop			;a942	00 	. 
	nop			;a943	00 	. 
	nop			;a944	00 	. 
	nop			;a945	00 	. 
	xor d			;a946	aa 	. 
	cp e			;a947	bb 	. 
	xor d			;a948	aa 	. 
	cp e			;a949	bb 	. 
	dec de			;a94a	1b 	. 
	nop			;a94b	00 	. 
	nop			;a94c	00 	. 
	nop			;a94d	00 	. 
	xor d			;a94e	aa 	. 
	cp e			;a94f	bb 	. 
	nop			;a950	00 	. 
	nop			;a951	00 	. 
	xor d			;a952	aa 	. 
	cp e			;a953	bb 	. 
	nop			;a954	00 	. 
	nop			;a955	00 	. 
	xor d			;a956	aa 	. 
	cp e			;a957	bb 	. 
	xor d			;a958	aa 	. 
	cp e			;a959	bb 	. 
	xor d			;a95a	aa 	. 
	cp e			;a95b	bb 	. 
	nop			;a95c	00 	. 
	nop			;a95d	00 	. 
	nop			;a95e	00 	. 
	nop			;a95f	00 	. 
	nop			;a960	00 	. 
	nop			;a961	00 	. 
	nop			;a962	00 	. 
	nop			;a963	00 	. 
	nop			;a964	00 	. 
	nop			;a965	00 	. 
	ld d,l			;a966	55 	U 
	xor 055h		;a967	ee 55 	. U 
	xor 06eh		;a969	ee 6e 	. n 
	nop			;a96b	00 	. 
	nop			;a96c	00 	. 
	nop			;a96d	00 	. 
	ld d,l			;a96e	55 	U 
	xor 000h		;a96f	ee 00 	. . 
	nop			;a971	00 	. 
	ld d,l			;a972	55 	U 
	xor 000h		;a973	ee 00 	. . 
	nop			;a975	00 	. 
	ld d,l			;a976	55 	U 
	xor 055h		;a977	ee 55 	. U 
	xor 055h		;a979	ee 55 	. U 
	xor 000h		;a97b	ee 00 	. . 
	nop			;a97d	00 	. 
	nop			;a97e	00 	. 
	nop			;a97f	00 	. 
	nop			;a980	00 	. 
	nop			;a981	00 	. 
	nop			;a982	00 	. 
	nop			;a983	00 	. 
	nop			;a984	00 	. 
	nop			;a985	00 	. 
	xor d			;a986	aa 	. 
	cp e			;a987	bb 	. 
	xor d			;a988	aa 	. 
	cp e			;a989	bb 	. 
	cp e			;a98a	bb 	. 
	nop			;a98b	00 	. 
	nop			;a98c	00 	. 
	nop			;a98d	00 	. 
	xor d			;a98e	aa 	. 
	cp e			;a98f	bb 	. 
	nop			;a990	00 	. 
	nop			;a991	00 	. 
	ld hl,(000bah)		;a992	2a ba 00 	* . . 
	nop			;a995	00 	. 
	xor d			;a996	aa 	. 
	cp e			;a997	bb 	. 
	xor d			;a998	aa 	. 
	cp e			;a999	bb 	. 
	xor d			;a99a	aa 	. 
	cp e			;a99b	bb 	. 
	nop			;a99c	00 	. 
	nop			;a99d	00 	. 
	nop			;a99e	00 	. 
	nop			;a99f	00 	. 
	nop			;a9a0	00 	. 
	nop			;a9a1	00 	. 
	nop			;a9a2	00 	. 
	nop			;a9a3	00 	. 
	nop			;a9a4	00 	. 
	nop			;a9a5	00 	. 
	ld d,l			;a9a6	55 	U 
	xor 055h		;a9a7	ee 55 	. U 
	xor 0eeh		;a9a9	ee ee 	. . 
	nop			;a9ab	00 	. 
	nop			;a9ac	00 	. 
	nop			;a9ad	00 	. 
	ld d,l			;a9ae	55 	U 
	xor 000h		;a9af	ee 00 	. . 
	nop			;a9b1	00 	. 
	dec d			;a9b2	15 	. 
	ret pe			;a9b3	e8 	. 
	nop			;a9b4	00 	. 
	nop			;a9b5	00 	. 
	ld d,l			;a9b6	55 	U 
	xor 055h		;a9b7	ee 55 	. U 
	xor 055h		;a9b9	ee 55 	. U 
	xor 000h		;a9bb	ee 00 	. . 
	nop			;a9bd	00 	. 
	nop			;a9be	00 	. 
	nop			;a9bf	00 	. 
	nop			;a9c0	00 	. 
	nop			;a9c1	00 	. 
	nop			;a9c2	00 	. 
	nop			;a9c3	00 	. 
	nop			;a9c4	00 	. 
	nop			;a9c5	00 	. 
	xor d			;a9c6	aa 	. 
	cp e			;a9c7	bb 	. 
	xor d			;a9c8	aa 	. 
	cp e			;a9c9	bb 	. 
	cp e			;a9ca	bb 	. 
	nop			;a9cb	00 	. 
	nop			;a9cc	00 	. 
	nop			;a9cd	00 	. 
	xor d			;a9ce	aa 	. 
	cp e			;a9cf	bb 	. 
	nop			;a9d0	00 	. 
	nop			;a9d1	00 	. 
	ld (bc),a			;a9d2	02 	. 
	and b			;a9d3	a0 	. 
	nop			;a9d4	00 	. 
	nop			;a9d5	00 	. 
	xor d			;a9d6	aa 	. 
	cp e			;a9d7	bb 	. 
	xor d			;a9d8	aa 	. 
	cp e			;a9d9	bb 	. 
	xor d			;a9da	aa 	. 
	cp e			;a9db	bb 	. 
	nop			;a9dc	00 	. 
	nop			;a9dd	00 	. 
	nop			;a9de	00 	. 
	nop			;a9df	00 	. 
	nop			;a9e0	00 	. 
	nop			;a9e1	00 	. 
	nop			;a9e2	00 	. 
	nop			;a9e3	00 	. 
	nop			;a9e4	00 	. 
	nop			;a9e5	00 	. 
	ld d,l			;a9e6	55 	U 
	xor 055h		;a9e7	ee 55 	. U 
	xor 0eeh		;a9e9	ee ee 	. . 
	nop			;a9eb	00 	. 
	nop			;a9ec	00 	. 
	nop			;a9ed	00 	. 
	ld d,l			;a9ee	55 	U 
	xor 000h		;a9ef	ee 00 	. . 
	nop			;a9f1	00 	. 
	ld bc,00080h		;a9f2	01 80 00 	. . . 
	nop			;a9f5	00 	. 
	ld d,l			;a9f6	55 	U 
	xor 055h		;a9f7	ee 55 	. U 
	xor 055h		;a9f9	ee 55 	. U 
	xor 000h		;a9fb	ee 00 	. . 
	nop			;a9fd	00 	. 
	nop			;a9fe	00 	. 
	nop			;a9ff	00 	. 
laa00h:
	nop			;aa00	00 	. 
	nop			;aa01	00 	. 
	nop			;aa02	00 	. 
	nop			;aa03	00 	. 
	nop			;aa04	00 	. 
	nop			;aa05	00 	. 
	xor d			;aa06	aa 	. 
	cp e			;aa07	bb 	. 
	xor d			;aa08	aa 	. 
	cp e			;aa09	bb 	. 
	cp d			;aa0a	ba 	. 
	nop			;aa0b	00 	. 
	nop			;aa0c	00 	. 
	nop			;aa0d	00 	. 
	xor d			;aa0e	aa 	. 
	cp e			;aa0f	bb 	. 
laa10h:
	nop			;aa10	00 	. 
laa11h:
	nop			;aa11	00 	. 
	nop			;aa12	00 	. 
laa13h:
	nop			;aa13	00 	. 
	nop			;aa14	00 	. 
	nop			;aa15	00 	. 
	xor d			;aa16	aa 	. 
	cp e			;aa17	bb 	. 
	xor e			;aa18	ab 	. 
	dec sp			;aa19	3b 	; 
	xor d			;aa1a	aa 	. 
laa1bh:
	cp e			;aa1b	bb 	. 
	nop			;aa1c	00 	. 
	nop			;aa1d	00 	. 
	nop			;aa1e	00 	. 
	nop			;aa1f	00 	. 
	nop			;aa20	00 	. 
	nop			;aa21	00 	. 
	nop			;aa22	00 	. 
	nop			;aa23	00 	. 
	nop			;aa24	00 	. 
	nop			;aa25	00 	. 
	ld d,l			;aa26	55 	U 
	xor 055h		;aa27	ee 55 	. U 
	xor 0e8h		;aa29	ee e8 	. . 
	nop			;aa2b	00 	. 
	nop			;aa2c	00 	. 
	nop			;aa2d	00 	. 
	ld d,l			;aa2e	55 	U 
	xor 000h		;aa2f	ee 00 	. . 
	nop			;aa31	00 	. 
	nop			;aa32	00 	. 
	nop			;aa33	00 	. 
	nop			;aa34	00 	. 
	nop			;aa35	00 	. 
	ld d,l			;aa36	55 	U 
	xor 054h		;aa37	ee 54 	. T 
	ld c,(hl)			;aa39	4e 	N 
	ld d,l			;aa3a	55 	U 
laa3bh:
	xor 000h		;aa3b	ee 00 	. . 
	nop			;aa3d	00 	. 
	nop			;aa3e	00 	. 
	nop			;aa3f	00 	. 
	nop			;aa40	00 	. 
	nop			;aa41	00 	. 
	nop			;aa42	00 	. 
	nop			;aa43	00 	. 
	nop			;aa44	00 	. 
	nop			;aa45	00 	. 
	xor d			;aa46	aa 	. 
	cp e			;aa47	bb 	. 
	xor d			;aa48	aa 	. 
	cp e			;aa49	bb 	. 
	and b			;aa4a	a0 	. 
	nop			;aa4b	00 	. 
	nop			;aa4c	00 	. 
	nop			;aa4d	00 	. 
	xor d			;aa4e	aa 	. 
	cp e			;aa4f	bb 	. 
	nop			;aa50	00 	. 
	nop			;aa51	00 	. 
	nop			;aa52	00 	. 
	nop			;aa53	00 	. 
	nop			;aa54	00 	. 
	nop			;aa55	00 	. 
	xor d			;aa56	aa 	. 
	cp e			;aa57	bb 	. 
	or c			;aa58	b1 	. 
	inc de			;aa59	13 	. 
	xor d			;aa5a	aa 	. 
	cp e			;aa5b	bb 	. 
	nop			;aa5c	00 	. 
	nop			;aa5d	00 	. 
	nop			;aa5e	00 	. 
	nop			;aa5f	00 	. 
	nop			;aa60	00 	. 
	nop			;aa61	00 	. 
	nop			;aa62	00 	. 
	nop			;aa63	00 	. 
	nop			;aa64	00 	. 
	nop			;aa65	00 	. 
	ld d,l			;aa66	55 	U 
	xor 055h		;aa67	ee 55 	. U 
	xor 080h		;aa69	ee 80 	. . 
	nop			;aa6b	00 	. 
	nop			;aa6c	00 	. 
	nop			;aa6d	00 	. 
	ld d,l			;aa6e	55 	U 
	xor 000h		;aa6f	ee 00 	. . 
	nop			;aa71	00 	. 
	nop			;aa72	00 	. 
	nop			;aa73	00 	. 
	nop			;aa74	00 	. 
	nop			;aa75	00 	. 
	ld d,l			;aa76	55 	U 
	xor 044h		;aa77	ee 44 	. D 
	ld b,h			;aa79	44 	D 
	ld d,l			;aa7a	55 	U 
	xor 000h		;aa7b	ee 00 	. . 
	nop			;aa7d	00 	. 
	nop			;aa7e	00 	. 
	nop			;aa7f	00 	. 
laa80h:
	nop			;aa80	00 	. 
	ld bc,00000h		;aa81	01 00 00 	. . . 
	nop			;aa84	00 	. 
	nop			;aa85	00 	. 
	xor d			;aa86	aa 	. 
	cp e			;aa87	bb 	. 
	ld hl,(000bah)		;aa88	2a ba 00 	* . . 
	nop			;aa8b	00 	. 
	nop			;aa8c	00 	. 
	nop			;aa8d	00 	. 
	xor d			;aa8e	aa 	. 
	cp e			;aa8f	bb 	. 
	nop			;aa90	00 	. 
laa91h:
	nop			;aa91	00 	. 
	nop			;aa92	00 	. 
	nop			;aa93	00 	. 
	nop			;aa94	00 	. 
	nop			;aa95	00 	. 
	xor d			;aa96	aa 	. 
	cp e			;aa97	bb 	. 
	sub c			;aa98	91 	. 
	ld de,lbbaah		;aa99	11 aa bb 	. . . 
	nop			;aa9c	00 	. 
	nop			;aa9d	00 	. 
	nop			;aa9e	00 	. 
	nop			;aa9f	00 	. 
	nop			;aaa0	00 	. 
	inc b			;aaa1	04 	. 
	ld b,b			;aaa2	40 	@ 
	nop			;aaa3	00 	. 
	nop			;aaa4	00 	. 
	nop			;aaa5	00 	. 
	ld d,l			;aaa6	55 	U 
	xor 015h		;aaa7	ee 15 	. . 
laaa9h:
	ret pe			;aaa9	e8 	. 
laaaah:
	nop			;aaaa	00 	. 
	nop			;aaab	00 	. 
	nop			;aaac	00 	. 
	nop			;aaad	00 	. 
	ld d,l			;aaae	55 	U 
	xor 000h		;aaaf	ee 00 	. . 
	nop			;aab1	00 	. 
	nop			;aab2	00 	. 
	nop			;aab3	00 	. 
	nop			;aab4	00 	. 
	nop			;aab5	00 	. 
	ld d,l			;aab6	55 	U 
	xor 044h		;aab7	ee 44 	. D 
	ld b,(hl)			;aab9	46 	F 
laabah:
	ld d,l			;aaba	55 	U 
laabbh:
	xor 000h		;aabb	ee 00 	. . 
	nop			;aabd	00 	. 
	nop			;aabe	00 	. 
	nop			;aabf	00 	. 
	nop			;aac0	00 	. 
	ld de,00010h		;aac1	11 10 00 	. . . 
	nop			;aac4	00 	. 
	nop			;aac5	00 	. 
	xor d			;aac6	aa 	. 
	cp e			;aac7	bb 	. 
	ld (bc),a			;aac8	02 	. 
	and b			;aac9	a0 	. 
	nop			;aaca	00 	. 
	nop			;aacb	00 	. 
	nop			;aacc	00 	. 
	nop			;aacd	00 	. 
	xor d			;aace	aa 	. 
	cp e			;aacf	bb 	. 
	nop			;aad0	00 	. 
	nop			;aad1	00 	. 
	nop			;aad2	00 	. 
	nop			;aad3	00 	. 
	nop			;aad4	00 	. 
	nop			;aad5	00 	. 
	xor d			;aad6	aa 	. 
	cp e			;aad7	bb 	. 
	xor c			;aad8	a9 	. 
	dec de			;aad9	1b 	. 
	xor d			;aada	aa 	. 
	cp e			;aadb	bb 	. 
	nop			;aadc	00 	. 
	nop			;aadd	00 	. 
	nop			;aade	00 	. 
	nop			;aadf	00 	. 
	nop			;aae0	00 	. 
	ld b,h			;aae1	44 	D 
	ld b,h			;aae2	44 	D 
	nop			;aae3	00 	. 
	nop			;aae4	00 	. 
	nop			;aae5	00 	. 
	ld d,l			;aae6	55 	U 
	xor 001h		;aae7	ee 01 	. . 
	add a,b			;aae9	80 	. 
	nop			;aaea	00 	. 
	nop			;aaeb	00 	. 
	nop			;aaec	00 	. 
	nop			;aaed	00 	. 
	ld d,l			;aaee	55 	U 
	xor 000h		;aaef	ee 00 	. . 
	nop			;aaf1	00 	. 
	nop			;aaf2	00 	. 
	nop			;aaf3	00 	. 
	nop			;aaf4	00 	. 
	nop			;aaf5	00 	. 
	ld d,l			;aaf6	55 	U 
	xor 054h		;aaf7	ee 54 	. T 
	ld l,(hl)			;aaf9	6e 	n 
	ld d,l			;aafa	55 	U 
	xor 000h		;aafb	ee 00 	. . 
	nop			;aafd	00 	. 
	nop			;aafe	00 	. 
	nop			;aaff	00 	. 
	nop			;ab00	00 	. 
	sub c			;ab01	91 	. 
	ld de,00000h		;ab02	11 00 00 	. . . 
	nop			;ab05	00 	. 
	xor d			;ab06	aa 	. 
	cp e			;ab07	bb 	. 
	nop			;ab08	00 	. 
	nop			;ab09	00 	. 
	nop			;ab0a	00 	. 
	nop			;ab0b	00 	. 
	nop			;ab0c	00 	. 
	nop			;ab0d	00 	. 
	xor d			;ab0e	aa 	. 
	cp e			;ab0f	bb 	. 
	nop			;ab10	00 	. 
	nop			;ab11	00 	. 
	nop			;ab12	00 	. 
	nop			;ab13	00 	. 
	nop			;ab14	00 	. 
	nop			;ab15	00 	. 
	xor d			;ab16	aa 	. 
	cp e			;ab17	bb 	. 
	xor d			;ab18	aa 	. 
	cp e			;ab19	bb 	. 
	xor d			;ab1a	aa 	. 
	cp e			;ab1b	bb 	. 
	nop			;ab1c	00 	. 
	nop			;ab1d	00 	. 
	nop			;ab1e	00 	. 
	nop			;ab1f	00 	. 
	nop			;ab20	00 	. 
	ld b,h			;ab21	44 	D 
	ld b,(hl)			;ab22	46 	F 
	nop			;ab23	00 	. 
	nop			;ab24	00 	. 
	nop			;ab25	00 	. 
	ld d,l			;ab26	55 	U 
	xor 000h		;ab27	ee 00 	. . 
	nop			;ab29	00 	. 
	nop			;ab2a	00 	. 
	nop			;ab2b	00 	. 
	nop			;ab2c	00 	. 
	nop			;ab2d	00 	. 
	ld d,l			;ab2e	55 	U 
	xor 000h		;ab2f	ee 00 	. . 
	nop			;ab31	00 	. 
	nop			;ab32	00 	. 
	nop			;ab33	00 	. 
	nop			;ab34	00 	. 
	nop			;ab35	00 	. 
	ld d,l			;ab36	55 	U 
	xor 055h		;ab37	ee 55 	. U 
	xor 055h		;ab39	ee 55 	. U 
	xor 000h		;ab3b	ee 00 	. . 
	nop			;ab3d	00 	. 
	nop			;ab3e	00 	. 
	nop			;ab3f	00 	. 
	nop			;ab40	00 	. 
	xor c			;ab41	a9 	. 
	dec de			;ab42	1b 	. 
	nop			;ab43	00 	. 
	nop			;ab44	00 	. 
	nop			;ab45	00 	. 
	xor d			;ab46	aa 	. 
	cp e			;ab47	bb 	. 
	nop			;ab48	00 	. 
	nop			;ab49	00 	. 
	nop			;ab4a	00 	. 
	nop			;ab4b	00 	. 
	nop			;ab4c	00 	. 
	nop			;ab4d	00 	. 
	xor d			;ab4e	aa 	. 
	cp e			;ab4f	bb 	. 
	nop			;ab50	00 	. 
	nop			;ab51	00 	. 
	nop			;ab52	00 	. 
	nop			;ab53	00 	. 
	nop			;ab54	00 	. 
	nop			;ab55	00 	. 
	xor d			;ab56	aa 	. 
	cp e			;ab57	bb 	. 
	xor d			;ab58	aa 	. 
	cp e			;ab59	bb 	. 
	xor d			;ab5a	aa 	. 
	cp e			;ab5b	bb 	. 
	nop			;ab5c	00 	. 
	nop			;ab5d	00 	. 
	nop			;ab5e	00 	. 
	nop			;ab5f	00 	. 
	nop			;ab60	00 	. 
	ld d,h			;ab61	54 	T 
	ld l,(hl)			;ab62	6e 	n 
	nop			;ab63	00 	. 
	nop			;ab64	00 	. 
	nop			;ab65	00 	. 
	ld d,l			;ab66	55 	U 
	xor 000h		;ab67	ee 00 	. . 
	nop			;ab69	00 	. 
	nop			;ab6a	00 	. 
	nop			;ab6b	00 	. 
	nop			;ab6c	00 	. 
	nop			;ab6d	00 	. 
	ld d,l			;ab6e	55 	U 
	xor 000h		;ab6f	ee 00 	. . 
	nop			;ab71	00 	. 
	nop			;ab72	00 	. 
	nop			;ab73	00 	. 
	nop			;ab74	00 	. 
	nop			;ab75	00 	. 
	ld d,l			;ab76	55 	U 
	xor 055h		;ab77	ee 55 	. U 
	xor 055h		;ab79	ee 55 	. U 
	xor 000h		;ab7b	ee 00 	. . 
	nop			;ab7d	00 	. 
	nop			;ab7e	00 	. 
	nop			;ab7f	00 	. 
	nop			;ab80	00 	. 
	xor d			;ab81	aa 	. 
	cp e			;ab82	bb 	. 
	nop			;ab83	00 	. 
	nop			;ab84	00 	. 
	nop			;ab85	00 	. 
	ld hl,(000bah)		;ab86	2a ba 00 	* . . 
	nop			;ab89	00 	. 
	nop			;ab8a	00 	. 
	nop			;ab8b	00 	. 
	nop			;ab8c	00 	. 
	nop			;ab8d	00 	. 
	xor d			;ab8e	aa 	. 
	cp e			;ab8f	bb 	. 
	nop			;ab90	00 	. 
	nop			;ab91	00 	. 
	nop			;ab92	00 	. 
	nop			;ab93	00 	. 
	nop			;ab94	00 	. 
	nop			;ab95	00 	. 
	ld hl,(laabah)		;ab96	2a ba aa 	* . . 
	cp e			;ab99	bb 	. 
	xor d			;ab9a	aa 	. 
	cp e			;ab9b	bb 	. 
	nop			;ab9c	00 	. 
	nop			;ab9d	00 	. 
	nop			;ab9e	00 	. 
	nop			;ab9f	00 	. 
	nop			;aba0	00 	. 
	ld d,l			;aba1	55 	U 
	xor 000h		;aba2	ee 00 	. . 
	nop			;aba4	00 	. 
	nop			;aba5	00 	. 
	dec d			;aba6	15 	. 
	ret pe			;aba7	e8 	. 
	nop			;aba8	00 	. 
	nop			;aba9	00 	. 
	nop			;abaa	00 	. 
	nop			;abab	00 	. 
	nop			;abac	00 	. 
	nop			;abad	00 	. 
	ld d,l			;abae	55 	U 
	xor 000h		;abaf	ee 00 	. . 
	nop			;abb1	00 	. 
	nop			;abb2	00 	. 
	nop			;abb3	00 	. 
	nop			;abb4	00 	. 
	nop			;abb5	00 	. 
	dec d			;abb6	15 	. 
	ret pe			;abb7	e8 	. 
	ld d,l			;abb8	55 	U 
	xor 055h		;abb9	ee 55 	. U 
	xor 000h		;abbb	ee 00 	. . 
	nop			;abbd	00 	. 
	nop			;abbe	00 	. 
	nop			;abbf	00 	. 
	nop			;abc0	00 	. 
	xor d			;abc1	aa 	. 
	cp e			;abc2	bb 	. 
	nop			;abc3	00 	. 
	nop			;abc4	00 	. 
	nop			;abc5	00 	. 
	ld (bc),a			;abc6	02 	. 
	and b			;abc7	a0 	. 
	nop			;abc8	00 	. 
	nop			;abc9	00 	. 
	nop			;abca	00 	. 
	nop			;abcb	00 	. 
	nop			;abcc	00 	. 
	nop			;abcd	00 	. 
	xor d			;abce	aa 	. 
	cp e			;abcf	bb 	. 
	nop			;abd0	00 	. 
	nop			;abd1	00 	. 
	nop			;abd2	00 	. 
	nop			;abd3	00 	. 
	nop			;abd4	00 	. 
	nop			;abd5	00 	. 
	ld (bc),a			;abd6	02 	. 
	and b			;abd7	a0 	. 
	xor d			;abd8	aa 	. 
	cp e			;abd9	bb 	. 
	xor d			;abda	aa 	. 
	cp e			;abdb	bb 	. 
	nop			;abdc	00 	. 
	nop			;abdd	00 	. 
	nop			;abde	00 	. 
	nop			;abdf	00 	. 
	nop			;abe0	00 	. 
	ld d,l			;abe1	55 	U 
	xor 000h		;abe2	ee 00 	. . 
	nop			;abe4	00 	. 
	nop			;abe5	00 	. 
	ld bc,00080h		;abe6	01 80 00 	. . . 
	nop			;abe9	00 	. 
	nop			;abea	00 	. 
	nop			;abeb	00 	. 
	nop			;abec	00 	. 
	nop			;abed	00 	. 
	ld d,l			;abee	55 	U 
	xor 000h		;abef	ee 00 	. . 
	nop			;abf1	00 	. 
	nop			;abf2	00 	. 
	nop			;abf3	00 	. 
	nop			;abf4	00 	. 
	nop			;abf5	00 	. 
	ld bc,05580h		;abf6	01 80 55 	. . U 
	xor 055h		;abf9	ee 55 	. U 
	xor 000h		;abfb	ee 00 	. . 
	nop			;abfd	00 	. 
	nop			;abfe	00 	. 
	nop			;abff	00 	. 
	nop			;ac00	00 	. 
	xor d			;ac01	aa 	. 
	cp e			;ac02	bb 	. 
	nop			;ac03	00 	. 
	ld bc,00000h		;ac04	01 00 00 	. . . 
	nop			;ac07	00 	. 
	nop			;ac08	00 	. 
	nop			;ac09	00 	. 
	nop			;ac0a	00 	. 
	nop			;ac0b	00 	. 
	nop			;ac0c	00 	. 
	nop			;ac0d	00 	. 
	xor d			;ac0e	aa 	. 
	cp e			;ac0f	bb 	. 
	nop			;ac10	00 	. 
	nop			;ac11	00 	. 
	nop			;ac12	00 	. 
	nop			;ac13	00 	. 
	nop			;ac14	00 	. 
	nop			;ac15	00 	. 
	ld bc,laa00h		;ac16	01 00 aa 	. . . 
	cp e			;ac19	bb 	. 
	xor d			;ac1a	aa 	. 
	cp e			;ac1b	bb 	. 
	nop			;ac1c	00 	. 
	nop			;ac1d	00 	. 
	nop			;ac1e	00 	. 
	nop			;ac1f	00 	. 
	nop			;ac20	00 	. 
	ld d,l			;ac21	55 	U 
	xor 000h		;ac22	ee 00 	. . 
	inc b			;ac24	04 	. 
	ld b,b			;ac25	40 	@ 
	nop			;ac26	00 	. 
	nop			;ac27	00 	. 
	nop			;ac28	00 	. 
	nop			;ac29	00 	. 
	nop			;ac2a	00 	. 
	nop			;ac2b	00 	. 
	nop			;ac2c	00 	. 
	nop			;ac2d	00 	. 
	ld d,l			;ac2e	55 	U 
	xor 000h		;ac2f	ee 00 	. . 
	nop			;ac31	00 	. 
	nop			;ac32	00 	. 
	nop			;ac33	00 	. 
	nop			;ac34	00 	. 
	nop			;ac35	00 	. 
	inc b			;ac36	04 	. 
	ld b,b			;ac37	40 	@ 
	ld d,l			;ac38	55 	U 
	xor 055h		;ac39	ee 55 	. U 
lac3bh:
	xor 000h		;ac3b	ee 00 	. . 
	nop			;ac3d	00 	. 
	nop			;ac3e	00 	. 
	nop			;ac3f	00 	. 
	nop			;ac40	00 	. 
	xor d			;ac41	aa 	. 
	cp e			;ac42	bb 	. 
	nop			;ac43	00 	. 
	ld de,00010h		;ac44	11 10 00 	. . . 
	nop			;ac47	00 	. 
	nop			;ac48	00 	. 
	nop			;ac49	00 	. 
	nop			;ac4a	00 	. 
	nop			;ac4b	00 	. 
	nop			;ac4c	00 	. 
	nop			;ac4d	00 	. 
	xor d			;ac4e	aa 	. 
	cp e			;ac4f	bb 	. 
	nop			;ac50	00 	. 
	nop			;ac51	00 	. 
	nop			;ac52	00 	. 
	nop			;ac53	00 	. 
	nop			;ac54	00 	. 
	nop			;ac55	00 	. 
	ld de,laa10h		;ac56	11 10 aa 	. . . 
	cp e			;ac59	bb 	. 
	xor d			;ac5a	aa 	. 
	cp e			;ac5b	bb 	. 
	nop			;ac5c	00 	. 
	nop			;ac5d	00 	. 
	nop			;ac5e	00 	. 
	nop			;ac5f	00 	. 
	nop			;ac60	00 	. 
	ld d,l			;ac61	55 	U 
	xor 000h		;ac62	ee 00 	. . 
	ld b,h			;ac64	44 	D 
	ld b,h			;ac65	44 	D 
	nop			;ac66	00 	. 
	nop			;ac67	00 	. 
	nop			;ac68	00 	. 
	nop			;ac69	00 	. 
	nop			;ac6a	00 	. 
	nop			;ac6b	00 	. 
	nop			;ac6c	00 	. 
	nop			;ac6d	00 	. 
	ld d,l			;ac6e	55 	U 
	xor 000h		;ac6f	ee 00 	. . 
	nop			;ac71	00 	. 
	nop			;ac72	00 	. 
	nop			;ac73	00 	. 
	nop			;ac74	00 	. 
	nop			;ac75	00 	. 
	ld b,h			;ac76	44 	D 
	ld b,h			;ac77	44 	D 
	ld d,l			;ac78	55 	U 
	xor 055h		;ac79	ee 55 	. U 
	xor 000h		;ac7b	ee 00 	. . 
	nop			;ac7d	00 	. 
	nop			;ac7e	00 	. 
	nop			;ac7f	00 	. 
	nop			;ac80	00 	. 
	xor d			;ac81	aa 	. 
	cp e			;ac82	bb 	. 
	ld bc,01191h		;ac83	01 91 11 	. . . 
	nop			;ac86	00 	. 
	nop			;ac87	00 	. 
	nop			;ac88	00 	. 
	nop			;ac89	00 	. 
	nop			;ac8a	00 	. 
	nop			;ac8b	00 	. 
	nop			;ac8c	00 	. 
	ld bc,lbbaah		;ac8d	01 aa bb 	. . . 
	nop			;ac90	00 	. 
	nop			;ac91	00 	. 
	nop			;ac92	00 	. 
	nop			;ac93	00 	. 
	nop			;ac94	00 	. 
	nop			;ac95	00 	. 
	sub c			;ac96	91 	. 
	ld de,lbbaah		;ac97	11 aa bb 	. . . 
	xor d			;ac9a	aa 	. 
	cp e			;ac9b	bb 	. 
	nop			;ac9c	00 	. 
	nop			;ac9d	00 	. 
	nop			;ac9e	00 	. 
	nop			;ac9f	00 	. 
	nop			;aca0	00 	. 
	ld d,l			;aca1	55 	U 
	xor 004h		;aca2	ee 04 	. . 
	ld b,h			;aca4	44 	D 
	ld b,(hl)			;aca5	46 	F 
	nop			;aca6	00 	. 
	nop			;aca7	00 	. 
	nop			;aca8	00 	. 
	nop			;aca9	00 	. 
	nop			;acaa	00 	. 
	nop			;acab	00 	. 
	nop			;acac	00 	. 
	inc b			;acad	04 	. 
	ld d,l			;acae	55 	U 
	xor 040h		;acaf	ee 40 	. @ 
	nop			;acb1	00 	. 
	nop			;acb2	00 	. 
	nop			;acb3	00 	. 
	nop			;acb4	00 	. 
	nop			;acb5	00 	. 
	ld b,h			;acb6	44 	D 
	ld b,(hl)			;acb7	46 	F 
	ld d,l			;acb8	55 	U 
	xor 055h		;acb9	ee 55 	. U 
	xor 000h		;acbb	ee 00 	. . 
	nop			;acbd	00 	. 
	nop			;acbe	00 	. 
	nop			;acbf	00 	. 
	nop			;acc0	00 	. 
	xor d			;acc1	aa 	. 
	cp e			;acc2	bb 	. 
	ld de,01ba9h		;acc3	11 a9 1b 	. . . 
	nop			;acc6	00 	. 
	nop			;acc7	00 	. 
	nop			;acc8	00 	. 
	nop			;acc9	00 	. 
	nop			;acca	00 	. 
	nop			;accb	00 	. 
	nop			;accc	00 	. 
	ld de,lbbaah		;accd	11 aa bb 	. . . 
	djnz lacd2h		;acd0	10 00 	. . 
lacd2h:
	nop			;acd2	00 	. 
	nop			;acd3	00 	. 
	nop			;acd4	00 	. 
	nop			;acd5	00 	. 
	xor c			;acd6	a9 	. 
	dec de			;acd7	1b 	. 
	xor d			;acd8	aa 	. 
	cp e			;acd9	bb 	. 
	xor d			;acda	aa 	. 
	cp e			;acdb	bb 	. 
	nop			;acdc	00 	. 
	nop			;acdd	00 	. 
	nop			;acde	00 	. 
	nop			;acdf	00 	. 
	nop			;ace0	00 	. 
	ld d,l			;ace1	55 	U 
	xor 044h		;ace2	ee 44 	. D 
	ld d,h			;ace4	54 	T 
	ld l,(hl)			;ace5	6e 	n 
	nop			;ace6	00 	. 
	nop			;ace7	00 	. 
	nop			;ace8	00 	. 
	nop			;ace9	00 	. 
	nop			;acea	00 	. 
	nop			;aceb	00 	. 
	nop			;acec	00 	. 
	ld b,h			;aced	44 	D 
	ld d,l			;acee	55 	U 
	xor 044h		;acef	ee 44 	. D 
	nop			;acf1	00 	. 
	nop			;acf2	00 	. 
	nop			;acf3	00 	. 
	nop			;acf4	00 	. 
lacf5h:
	nop			;acf5	00 	. 
	ld d,h			;acf6	54 	T 
	ld l,(hl)			;acf7	6e 	n 
	ld d,l			;acf8	55 	U 
	xor 055h		;acf9	ee 55 	. U 
	xor 000h		;acfb	ee 00 	. . 
	nop			;acfd	00 	. 
	nop			;acfe	00 	. 
	nop			;acff	00 	. 
	ld bc,lbb2ah		;ad00	01 2a bb 	. * . 
	ld de,lbbaah		;ad03	11 aa bb 	. . . 
	nop			;ad06	00 	. 
	nop			;ad07	00 	. 
	nop			;ad08	00 	. 
	nop			;ad09	00 	. 
	nop			;ad0a	00 	. 
	nop			;ad0b	00 	. 
	ld bc,laa11h		;ad0c	01 11 aa 	. . . 
	cp e			;ad0f	bb 	. 
	ld de,00000h		;ad10	11 00 00 	. . . 
	nop			;ad13	00 	. 
	ld bc,laa00h		;ad14	01 00 aa 	. . . 
	cp e			;ad17	bb 	. 
	xor d			;ad18	aa 	. 
	cp e			;ad19	bb 	. 
	xor d			;ad1a	aa 	. 
	cp e			;ad1b	bb 	. 
	nop			;ad1c	00 	. 
	nop			;ad1d	00 	. 
	nop			;ad1e	00 	. 
	nop			;ad1f	00 	. 
	inc b			;ad20	04 	. 
	ld d,l			;ad21	55 	U 
	call pe,05544h		;ad22	ec 44 55 	. D U 
	xor 000h		;ad25	ee 00 	. . 
	nop			;ad27	00 	. 
	nop			;ad28	00 	. 
	nop			;ad29	00 	. 
	nop			;ad2a	00 	. 
	nop			;ad2b	00 	. 
	inc b			;ad2c	04 	. 
	ld b,h			;ad2d	44 	D 
	ld d,l			;ad2e	55 	U 
	xor 044h		;ad2f	ee 44 	. D 
	ld b,b			;ad31	40 	@ 
	nop			;ad32	00 	. 
	nop			;ad33	00 	. 
	inc b			;ad34	04 	. 
	ld b,b			;ad35	40 	@ 
	ld d,l			;ad36	55 	U 
	xor 055h		;ad37	ee 55 	. U 
	xor 055h		;ad39	ee 55 	. U 
lad3bh:
	xor 000h		;ad3b	ee 00 	. . 
	nop			;ad3d	00 	. 
	nop			;ad3e	00 	. 
	nop			;ad3f	00 	. 
	ld de,0b112h		;ad40	11 12 b1 	. . . 
	ld de,lbbaah		;ad43	11 aa bb 	. . . 
	nop			;ad46	00 	. 
	nop			;ad47	00 	. 
	nop			;ad48	00 	. 
	nop			;ad49	00 	. 
	nop			;ad4a	00 	. 
	nop			;ad4b	00 	. 
	ld de,laa11h		;ad4c	11 11 aa 	. . . 
	cp e			;ad4f	bb 	. 
	ld de,00010h		;ad50	11 10 00 	. . . 
	nop			;ad53	00 	. 
	ld de,laa10h		;ad54	11 10 aa 	. . . 
	cp e			;ad57	bb 	. 
	xor d			;ad58	aa 	. 
	cp e			;ad59	bb 	. 
	xor d			;ad5a	aa 	. 
	cp e			;ad5b	bb 	. 
	nop			;ad5c	00 	. 
	nop			;ad5d	00 	. 
	nop			;ad5e	00 	. 
	nop			;ad5f	00 	. 
	ld b,h			;ad60	44 	D 
	ld b,l			;ad61	45 	E 
	call nz,05544h		;ad62	c4 44 55 	. D U 
	xor 000h		;ad65	ee 00 	. . 
	nop			;ad67	00 	. 
	nop			;ad68	00 	. 
	nop			;ad69	00 	. 
	nop			;ad6a	00 	. 
	nop			;ad6b	00 	. 
	ld b,h			;ad6c	44 	D 
	ld b,h			;ad6d	44 	D 
	ld d,l			;ad6e	55 	U 
	xor 044h		;ad6f	ee 44 	. D 
	ld b,h			;ad71	44 	D 
	nop			;ad72	00 	. 
	nop			;ad73	00 	. 
	ld b,h			;ad74	44 	D 
	ld b,h			;ad75	44 	D 
	ld d,l			;ad76	55 	U 
	xor 055h		;ad77	ee 55 	. U 
	xor 055h		;ad79	ee 55 	. U 
	xor 000h		;ad7b	ee 00 	. . 
	nop			;ad7d	00 	. 
	nop			;ad7e	00 	. 
	nop			;ad7f	00 	. 
	sub c			;ad80	91 	. 
	ld de,01111h		;ad81	11 11 11 	. . . 
	xor d			;ad84	aa 	. 
	cp e			;ad85	bb 	. 
	nop			;ad86	00 	. 
	ld bc,00000h		;ad87	01 00 00 	. . . 
	nop			;ad8a	00 	. 
	nop			;ad8b	00 	. 
	sub c			;ad8c	91 	. 
	ld de,lbb2ah		;ad8d	11 2a bb 	. * . 
	ld de,00011h		;ad90	11 11 00 	. . . 
	nop			;ad93	00 	. 
	sub c			;ad94	91 	. 
	ld de,lbbaah		;ad95	11 aa bb 	. . . 
	xor d			;ad98	aa 	. 
	cp e			;ad99	bb 	. 
	ld hl,(000bah)		;ad9a	2a ba 00 	* . . 
	nop			;ad9d	00 	. 
	nop			;ad9e	00 	. 
	nop			;ad9f	00 	. 
	ld b,h			;ada0	44 	D 
	ld b,h			;ada1	44 	D 
	ld b,h			;ada2	44 	D 
	ld b,(hl)			;ada3	46 	F 
	ld d,l			;ada4	55 	U 
	xor 040h		;ada5	ee 40 	. @ 
	inc b			;ada7	04 	. 
	ld b,b			;ada8	40 	@ 
	nop			;ada9	00 	. 
	nop			;adaa	00 	. 
	nop			;adab	00 	. 
	ld b,h			;adac	44 	D 
	ld b,h			;adad	44 	D 
	ld d,l			;adae	55 	U 
	call pe,04644h		;adaf	ec 44 46 	. D F 
	nop			;adb2	00 	. 
	nop			;adb3	00 	. 
	ld b,h			;adb4	44 	D 
	ld b,(hl)			;adb5	46 	F 
	ld d,l			;adb6	55 	U 
	xor 055h		;adb7	ee 55 	. U 
	xor 015h		;adb9	ee 15 	. . 
	ret pe			;adbb	e8 	. 
	nop			;adbc	00 	. 
	nop			;adbd	00 	. 
	nop			;adbe	00 	. 
	nop			;adbf	00 	. 
	xor c			;adc0	a9 	. 
	ld de,01b11h		;adc1	11 11 1b 	. . . 
	xor d			;adc4	aa 	. 
	cp e			;adc5	bb 	. 
	djnz ladd9h		;adc6	10 11 	. . 
	djnz ladcah		;adc8	10 00 	. . 
ladcah:
	nop			;adca	00 	. 
	nop			;adcb	00 	. 
	xor c			;adcc	a9 	. 
	ld de,0b112h		;adcd	11 12 b1 	. . . 
	ld de,0001bh		;add0	11 1b 00 	. . . 
	nop			;add3	00 	. 
	xor c			;add4	a9 	. 
	dec de			;add5	1b 	. 
	xor d			;add6	aa 	. 
	cp e			;add7	bb 	. 
	xor d			;add8	aa 	. 
ladd9h:
	cp e			;add9	bb 	. 
	ld (bc),a			;adda	02 	. 
	and b			;addb	a0 	. 
	nop			;addc	00 	. 
	nop			;addd	00 	. 
	nop			;adde	00 	. 
	nop			;addf	00 	. 
	ld d,h			;ade0	54 	T 
	ld b,h			;ade1	44 	D 
	ld b,h			;ade2	44 	D 
	ld l,(hl)			;ade3	6e 	n 
	ld d,l			;ade4	55 	U 
	xor 044h		;ade5	ee 44 	. D 
	ld b,h			;ade7	44 	D 
	ld b,h			;ade8	44 	D 
	nop			;ade9	00 	. 
	nop			;adea	00 	. 
	nop			;adeb	00 	. 
	ld d,h			;adec	54 	T 
	ld b,h			;aded	44 	D 
	ld b,l			;adee	45 	E 
	call nz,06e44h		;adef	c4 44 6e 	. D n 
	nop			;adf2	00 	. 
	nop			;adf3	00 	. 
	ld d,h			;adf4	54 	T 
	ld l,(hl)			;adf5	6e 	n 
	ld d,l			;adf6	55 	U 
	xor 055h		;adf7	ee 55 	. U 
	xor 001h		;adf9	ee 01 	. . 
	add a,b			;adfb	80 	. 
	nop			;adfc	00 	. 
	nop			;adfd	00 	. 
	nop			;adfe	00 	. 
	nop			;adff	00 	. 
	xor d			;ae00	aa 	. 
	sub c			;ae01	91 	. 
	ld de,laabbh		;ae02	11 bb aa 	. . . 
	cp e			;ae05	bb 	. 
	ld de,01191h		;ae06	11 91 11 	. . . 
	nop			;ae09	00 	. 
	nop			;ae0a	00 	. 
	nop			;ae0b	00 	. 
	xor d			;ae0c	aa 	. 
	sub c			;ae0d	91 	. 
	ld de,01111h		;ae0e	11 11 11 	. . . 
	cp e			;ae11	bb 	. 
	ld (hl),c			;ae12	71 	q 
	nop			;ae13	00 	. 
	xor d			;ae14	aa 	. 
	cp e			;ae15	bb 	. 
	xor d			;ae16	aa 	. 
	cp e			;ae17	bb 	. 
	xor d			;ae18	aa 	. 
	cp e			;ae19	bb 	. 
	nop			;ae1a	00 	. 
	nop			;ae1b	00 	. 
	nop			;ae1c	00 	. 
	nop			;ae1d	00 	. 
	nop			;ae1e	00 	. 
	nop			;ae1f	00 	. 
	ld d,l			;ae20	55 	U 
	ld b,h			;ae21	44 	D 
	ld b,(hl)			;ae22	46 	F 
	xor 055h		;ae23	ee 55 	. U 
	xor 044h		;ae25	ee 44 	. D 
	ld b,h			;ae27	44 	D 
	ld b,(hl)			;ae28	46 	F 
	nop			;ae29	00 	. 
	nop			;ae2a	00 	. 
	nop			;ae2b	00 	. 
	ld d,l			;ae2c	55 	U 
	ld b,h			;ae2d	44 	D 
	ld b,h			;ae2e	44 	D 
	ld b,h			;ae2f	44 	D 
	ld b,(hl)			;ae30	46 	F 
	xor 04fh		;ae31	ee 4f 	. O 
	ret po			;ae33	e0 	. 
	ld d,l			;ae34	55 	U 
	xor 055h		;ae35	ee 55 	. U 
	xor 055h		;ae37	ee 55 	. U 
	xor 000h		;ae39	ee 00 	. . 
	nop			;ae3b	00 	. 
	nop			;ae3c	00 	. 
	nop			;ae3d	00 	. 
	nop			;ae3e	00 	. 
	nop			;ae3f	00 	. 
	xor d			;ae40	aa 	. 
	xor c			;ae41	a9 	. 
	dec de			;ae42	1b 	. 
	cp e			;ae43	bb 	. 
	xor d			;ae44	aa 	. 
	cp e			;ae45	bb 	. 
	ld de,01ba9h		;ae46	11 a9 1b 	. . . 
	nop			;ae49	00 	. 
	nop			;ae4a	00 	. 
	nop			;ae4b	00 	. 
	xor d			;ae4c	aa 	. 
	xor c			;ae4d	a9 	. 
	ld de,01b11h		;ae4e	11 11 1b 	. . . 
	cp e			;ae51	bb 	. 
	ld e,a			;ae52	5f 	_ 
	ret nc			;ae53	d0 	. 
	xor d			;ae54	aa 	. 
	cp e			;ae55	bb 	. 
	xor d			;ae56	aa 	. 
	cp e			;ae57	bb 	. 
	xor d			;ae58	aa 	. 
	cp e			;ae59	bb 	. 
	nop			;ae5a	00 	. 
	nop			;ae5b	00 	. 
	nop			;ae5c	00 	. 
	nop			;ae5d	00 	. 
	nop			;ae5e	00 	. 
	nop			;ae5f	00 	. 
	ld d,l			;ae60	55 	U 
	ld d,h			;ae61	54 	T 
	ld l,(hl)			;ae62	6e 	n 
	xor 055h		;ae63	ee 55 	. U 
	xor 044h		;ae65	ee 44 	. D 
	ld d,h			;ae67	54 	T 
	ld l,(hl)			;ae68	6e 	n 
	nop			;ae69	00 	. 
	nop			;ae6a	00 	. 
	nop			;ae6b	00 	. 
	ld d,l			;ae6c	55 	U 
	ld d,h			;ae6d	54 	T 
	ld b,h			;ae6e	44 	D 
	ld b,h			;ae6f	44 	D 
	ld l,(hl)			;ae70	6e 	n 
	xor 05fh		;ae71	ee 5f 	. _ 
	call po,lee55h		;ae73	e4 55 ee 	. U . 
	ld d,l			;ae76	55 	U 
	xor 055h		;ae77	ee 55 	. U 
	xor 000h		;ae79	ee 00 	. . 
	nop			;ae7b	00 	. 
	nop			;ae7c	00 	. 
	nop			;ae7d	00 	. 
	nop			;ae7e	00 	. 
	nop			;ae7f	00 	. 
	ld hl,(lbbaah)		;ae80	2a aa bb 	* . . 
	cp d			;ae83	ba 	. 
	xor d			;ae84	aa 	. 
	cp e			;ae85	bb 	. 
	ld de,lbbaah		;ae86	11 aa bb 	. . . 
	nop			;ae89	00 	. 
	nop			;ae8a	00 	. 
	nop			;ae8b	00 	. 
	ld hl,(091aah)		;ae8c	2a aa 91 	* . . 
	ld de,lbabbh		;ae8f	11 bb ba 	. . . 
	sbc a,a			;ae92	9f 	. 
	push af			;ae93	f5 	. 
	xor d			;ae94	aa 	. 
	cp e			;ae95	bb 	. 
	xor d			;ae96	aa 	. 
	cp e			;ae97	bb 	. 
	ld hl,(000bah)		;ae98	2a ba 00 	* . . 
	nop			;ae9b	00 	. 
	nop			;ae9c	00 	. 
	nop			;ae9d	00 	. 
	nop			;ae9e	00 	. 
	nop			;ae9f	00 	. 
	dec d			;aea0	15 	. 
	ld d,l			;aea1	55 	U 
	xor 0e8h		;aea2	ee e8 	. . 
	ld d,l			;aea4	55 	U 
	call pe,05544h		;aea5	ec 44 55 	. D U 
	xor 000h		;aea8	ee 00 	. . 
	nop			;aeaa	00 	. 
	nop			;aeab	00 	. 
	dec d			;aeac	15 	. 
	ld d,l			;aead	55 	U 
	ld b,h			;aeae	44 	D 
	ld b,(hl)			;aeaf	46 	F 
	xor 0e8h		;aeb0	ee e8 	. . 
	ld e,a			;aeb2	5f 	_ 
	cp 055h		;aeb3	fe 55 	. U 
	xor 055h		;aeb5	ee 55 	. U 
	xor 015h		;aeb7	ee 15 	. . 
	ret pe			;aeb9	e8 	. 
	nop			;aeba	00 	. 
	nop			;aebb	00 	. 
	nop			;aebc	00 	. 
	nop			;aebd	00 	. 
	nop			;aebe	00 	. 
	nop			;aebf	00 	. 
	ld (bc),a			;aec0	02 	. 
	xor d			;aec1	aa 	. 
	cp e			;aec2	bb 	. 
	and b			;aec3	a0 	. 
	xor d			;aec4	aa 	. 
	or c			;aec5	b1 	. 
	ld de,lbbaah		;aec6	11 aa bb 	. . . 
	nop			;aec9	00 	. 
	nop			;aeca	00 	. 
	nop			;aecb	00 	. 
	ld (bc),a			;aecc	02 	. 
	xor d			;aecd	aa 	. 
	xor c			;aece	a9 	. 
	dec de			;aecf	1b 	. 
	cp e			;aed0	bb 	. 
	and b			;aed1	a0 	. 
	xor l			;aed2	ad 	. 
	ld a,e			;aed3	7b 	{ 
	xor d			;aed4	aa 	. 
	cp e			;aed5	bb 	. 
	xor d			;aed6	aa 	. 
	cp e			;aed7	bb 	. 
	ld (bc),a			;aed8	02 	. 
	and b			;aed9	a0 	. 
	nop			;aeda	00 	. 
	nop			;aedb	00 	. 
	nop			;aedc	00 	. 
	nop			;aedd	00 	. 
	nop			;aede	00 	. 
	nop			;aedf	00 	. 
	ld bc,lee55h		;aee0	01 55 ee 	. U . 
	add a,b			;aee3	80 	. 
	ld d,l			;aee4	55 	U 
	call nz,05544h		;aee5	c4 44 55 	. D U 
	xor 000h		;aee8	ee 00 	. . 
	nop			;aeea	00 	. 
	nop			;aeeb	00 	. 
	ld bc,05455h		;aeec	01 55 54 	. U T 
laeefh:
	ld l,(hl)			;aeef	6e 	n 
	xor 080h		;aef0	ee 80 	. . 
	ld d,h			;aef2	54 	T 
	ld l,(hl)			;aef3	6e 	n 
	ld d,l			;aef4	55 	U 
	xor 055h		;aef5	ee 55 	. U 
	xor 001h		;aef7	ee 01 	. . 
	add a,b			;aef9	80 	. 
	nop			;aefa	00 	. 
	nop			;aefb	00 	. 
	nop			;aefc	00 	. 
	nop			;aefd	00 	. 
	nop			;aefe	00 	. 
	nop			;aeff	00 	. 
	nop			;af00	00 	. 
	xor d			;af01	aa 	. 
	cp e			;af02	bb 	. 
	nop			;af03	00 	. 
	xor e			;af04	ab 	. 
	ld de,laa11h		;af05	11 11 aa 	. . . 
	cp e			;af08	bb 	. 
	nop			;af09	00 	. 
laf0ah:
	ld bc,00000h		;af0a	01 00 00 	. . . 
	ld hl,(lbbaah)		;af0d	2a aa bb 	* . . 
	cp d			;af10	ba 	. 
	nop			;af11	00 	. 
	xor d			;af12	aa 	. 
	cp e			;af13	bb 	. 
	xor d			;af14	aa 	. 
	cp e			;af15	bb 	. 
	xor d			;af16	aa 	. 
	cp e			;af17	bb 	. 
	nop			;af18	00 	. 
	nop			;af19	00 	. 
	nop			;af1a	00 	. 
	nop			;af1b	00 	. 
	nop			;af1c	00 	. 
	nop			;af1d	00 	. 
	nop			;af1e	00 	. 
	nop			;af1f	00 	. 
	nop			;af20	00 	. 
	ld d,l			;af21	55 	U 
	xor 000h		;af22	ee 00 	. . 
	ld d,h			;af24	54 	T 
	ld b,h			;af25	44 	D 
	ld b,(hl)			;af26	46 	F 
	ld d,l			;af27	55 	U 
	xor 000h		;af28	ee 00 	. . 
	inc b			;af2a	04 	. 
	ld b,b			;af2b	40 	@ 
	nop			;af2c	00 	. 
	dec d			;af2d	15 	. 
	ld d,l			;af2e	55 	U 
	xor 0e8h		;af2f	ee e8 	. . 
	nop			;af31	00 	. 
	ld d,l			;af32	55 	U 
	xor 055h		;af33	ee 55 	. U 
	xor 055h		;af35	ee 55 	. U 
	xor 000h		;af37	ee 00 	. . 
	nop			;af39	00 	. 
	nop			;af3a	00 	. 
	nop			;af3b	00 	. 
	nop			;af3c	00 	. 
	nop			;af3d	00 	. 
	nop			;af3e	00 	. 
	nop			;af3f	00 	. 
	nop			;af40	00 	. 
	xor d			;af41	aa 	. 
	cp e			;af42	bb 	. 
	nop			;af43	00 	. 
	or c			;af44	b1 	. 
	ld de,laa1bh		;af45	11 1b aa 	. . . 
	cp e			;af48	bb 	. 
	nop			;af49	00 	. 
	ld de,00010h		;af4a	11 10 00 	. . . 
	ld (bc),a			;af4d	02 	. 
	xor d			;af4e	aa 	. 
	cp e			;af4f	bb 	. 
	and b			;af50	a0 	. 
	nop			;af51	00 	. 
	xor d			;af52	aa 	. 
	cp e			;af53	bb 	. 
sub_af54h:
	xor d			;af54	aa 	. 
	cp e			;af55	bb 	. 
	xor d			;af56	aa 	. 
	cp e			;af57	bb 	. 
	nop			;af58	00 	. 
	nop			;af59	00 	. 
	nop			;af5a	00 	. 
	nop			;af5b	00 	. 
	nop			;af5c	00 	. 
	nop			;af5d	00 	. 
	nop			;af5e	00 	. 
	nop			;af5f	00 	. 
	nop			;af60	00 	. 
	ld d,l			;af61	55 	U 
	xor 000h		;af62	ee 00 	. . 
	ld b,h			;af64	44 	D 
	ld b,h			;af65	44 	D 
	ld l,(hl)			;af66	6e 	n 
	ld d,l			;af67	55 	U 
	xor 000h		;af68	ee 00 	. . 
	ld b,h			;af6a	44 	D 
	ld b,h			;af6b	44 	D 
	nop			;af6c	00 	. 
	ld bc,lee55h		;af6d	01 55 ee 	. U . 
	add a,b			;af70	80 	. 
	nop			;af71	00 	. 
	ld d,l			;af72	55 	U 
	xor 055h		;af73	ee 55 	. U 
	xor 055h		;af75	ee 55 	. U 
	xor 000h		;af77	ee 00 	. . 
	nop			;af79	00 	. 
	nop			;af7a	00 	. 
	nop			;af7b	00 	. 
	nop			;af7c	00 	. 
	nop			;af7d	00 	. 
	nop			;af7e	00 	. 
	nop			;af7f	00 	. 
	nop			;af80	00 	. 
	xor d			;af81	aa 	. 
	cp e			;af82	bb 	. 
	nop			;af83	00 	. 
	sub c			;af84	91 	. 
	ld de,laa3bh		;af85	11 3b aa 	. ; . 
	cp e			;af88	bb 	. 
	ld bc,01191h		;af89	01 91 11 	. . . 
	nop			;af8c	00 	. 
	nop			;af8d	00 	. 
	ld hl,(000bah)		;af8e	2a ba 00 	* . . 
	nop			;af91	00 	. 
	xor d			;af92	aa 	. 
	cp e			;af93	bb 	. 
	xor d			;af94	aa 	. 
	cp e			;af95	bb 	. 
	ld hl,(000bah)		;af96	2a ba 00 	* . . 
	nop			;af99	00 	. 
	nop			;af9a	00 	. 
	nop			;af9b	00 	. 
	nop			;af9c	00 	. 
	nop			;af9d	00 	. 
	nop			;af9e	00 	. 
	nop			;af9f	00 	. 
	nop			;afa0	00 	. 
	ld d,l			;afa1	55 	U 
	xor 000h		;afa2	ee 00 	. . 
	ld b,h			;afa4	44 	D 
	ld b,h			;afa5	44 	D 
	ld c,(hl)			;afa6	4e 	N 
	ld d,l			;afa7	55 	U 
	xor 004h		;afa8	ee 04 	. . 
	ld b,h			;afaa	44 	D 
	ld b,(hl)			;afab	46 	F 
	nop			;afac	00 	. 
	nop			;afad	00 	. 
	dec d			;afae	15 	. 
	ret pe			;afaf	e8 	. 
	nop			;afb0	00 	. 
	nop			;afb1	00 	. 
	ld d,l			;afb2	55 	U 
	xor 055h		;afb3	ee 55 	. U 
	xor 015h		;afb5	ee 15 	. . 
	ret pe			;afb7	e8 	. 
	nop			;afb8	00 	. 
	nop			;afb9	00 	. 
	nop			;afba	00 	. 
	nop			;afbb	00 	. 
	nop			;afbc	00 	. 
	nop			;afbd	00 	. 
	nop			;afbe	00 	. 
	nop			;afbf	00 	. 
	nop			;afc0	00 	. 
	xor d			;afc1	aa 	. 
	cp e			;afc2	bb 	. 
	nop			;afc3	00 	. 
	xor c			;afc4	a9 	. 
	ld de,laa13h		;afc5	11 13 aa 	. . . 
	cp e			;afc8	bb 	. 
	ld de,01ba9h		;afc9	11 a9 1b 	. . . 
	nop			;afcc	00 	. 
	nop			;afcd	00 	. 
	ld (bc),a			;afce	02 	. 
	and b			;afcf	a0 	. 
	nop			;afd0	00 	. 
	nop			;afd1	00 	. 
	xor d			;afd2	aa 	. 
	cp e			;afd3	bb 	. 
	xor d			;afd4	aa 	. 
	cp e			;afd5	bb 	. 
	ld (bc),a			;afd6	02 	. 
	and b			;afd7	a0 	. 
	nop			;afd8	00 	. 
	nop			;afd9	00 	. 
	nop			;afda	00 	. 
	nop			;afdb	00 	. 
	nop			;afdc	00 	. 
	nop			;afdd	00 	. 
	nop			;afde	00 	. 
	nop			;afdf	00 	. 
	nop			;afe0	00 	. 
	ld d,l			;afe1	55 	U 
	xor 000h		;afe2	ee 00 	. . 
	ld d,h			;afe4	54 	T 
	ld b,h			;afe5	44 	D 
	ld b,h			;afe6	44 	D 
	ld d,l			;afe7	55 	U 
	xor 044h		;afe8	ee 44 	. D 
	ld d,h			;afea	54 	T 
	ld l,(hl)			;afeb	6e 	n 
	nop			;afec	00 	. 
	nop			;afed	00 	. 
	ld bc,00080h		;afee	01 80 00 	. . . 
	nop			;aff1	00 	. 
	ld d,l			;aff2	55 	U 
	xor 055h		;aff3	ee 55 	. U 
	xor 001h		;aff5	ee 01 	. . 
	add a,b			;aff7	80 	. 
	nop			;aff8	00 	. 
	nop			;aff9	00 	. 
	nop			;affa	00 	. 
	nop			;affb	00 	. 
	nop			;affc	00 	. 
	nop			;affd	00 	. 
	nop			;affe	00 	. 
	nop			;afff	00 	. 
	xor d			;b000	aa 	. 
	xor d			;b001	aa 	. 
	cp e			;b002	bb 	. 
	sub c			;b003	91 	. 
	xor d			;b004	aa 	. 
	sub c			;b005	91 	. 
	ld de,lbbaah		;b006	11 aa bb 	. . . 
	sub c			;b009	91 	. 
	xor d			;b00a	aa 	. 
	cp e			;b00b	bb 	. 
	xor d			;b00c	aa 	. 
	xor d			;b00d	aa 	. 
	cp e			;b00e	bb 	. 
	sbc a,a			;b00f	9f 	. 
	xor d			;b010	aa 	. 
	xor d			;b011	aa 	. 
	xor d			;b012	aa 	. 
	cp e			;b013	bb 	. 
	xor d			;b014	aa 	. 
	cp e			;b015	bb 	. 
	cp e			;b016	bb 	. 
	sub c			;b017	91 	. 
	ld de,01191h		;b018	11 91 11 	. . . 
	sub c			;b01b	91 	. 
	ld de,01191h		;b01c	11 91 11 	. . . 
	cp e			;b01f	bb 	. 
	ld d,l			;b020	55 	U 
	ld d,l			;b021	55 	U 
	xor 044h		;b022	ee 44 	. D 
	ld d,l			;b024	55 	U 
	ld b,h			;b025	44 	D 
	ld b,(hl)			;b026	46 	F 
	ld d,l			;b027	55 	U 
	xor 044h		;b028	ee 44 	. D 
	ld d,l			;b02a	55 	U 
	xor 055h		;b02b	ee 55 	. U 
	push af			;b02d	f5 	. 
	rst 28h			;b02e	ef 	. 
	ld e,a			;b02f	5f 	_ 
	ld d,l			;b030	55 	U 
	ld d,l			;b031	55 	U 
	ld d,l			;b032	55 	U 
	xor 055h		;b033	ee 55 	. U 
	xor 0eeh		;b035	ee ee 	. . 
	ld b,h			;b037	44 	D 
	ld b,(hl)			;b038	46 	F 
	ld b,h			;b039	44 	D 
	ld b,(hl)			;b03a	46 	F 
	ld b,h			;b03b	44 	D 
	ld b,(hl)			;b03c	46 	F 
	ld b,h			;b03d	44 	D 
	ld b,(hl)			;b03e	46 	F 
	xor 0aah		;b03f	ee aa 	. . 
	xor d			;b041	aa 	. 
	cp e			;b042	bb 	. 
	xor c			;b043	a9 	. 
	xor d			;b044	aa 	. 
	xor c			;b045	a9 	. 
	dec de			;b046	1b 	. 
	xor d			;b047	aa 	. 
	cp e			;b048	bb 	. 
	xor c			;b049	a9 	. 
	xor d			;b04a	aa 	. 
	cp e			;b04b	bb 	. 
	xor d			;b04c	aa 	. 
	cp d			;b04d	ba 	. 
	cp a			;b04e	bf 	. 
	xor l			;b04f	ad 	. 
	xor d			;b050	aa 	. 
	xor d			;b051	aa 	. 
	xor d			;b052	aa 	. 
	cp e			;b053	bb 	. 
	xor d			;b054	aa 	. 
	cp e			;b055	bb 	. 
	cp e			;b056	bb 	. 
	xor c			;b057	a9 	. 
	dec de			;b058	1b 	. 
	xor c			;b059	a9 	. 
	dec de			;b05a	1b 	. 
	xor c			;b05b	a9 	. 
	dec de			;b05c	1b 	. 
	xor c			;b05d	a9 	. 
	dec de			;b05e	1b 	. 
	cp e			;b05f	bb 	. 
	ld d,l			;b060	55 	U 
	ld d,l			;b061	55 	U 
	xor 054h		;b062	ee 54 	. T 
	ld d,l			;b064	55 	U 
	ld d,h			;b065	54 	T 
	ld l,(hl)			;b066	6e 	n 
	ld d,l			;b067	55 	U 
	xor 054h		;b068	ee 54 	. T 
	ld d,l			;b06a	55 	U 
	xor 055h		;b06b	ee 55 	. U 
	rst 28h			;b06d	ef 	. 
	rst 38h			;b06e	ff 	. 
	ld d,h			;b06f	54 	T 
	ld d,l			;b070	55 	U 
	ld d,l			;b071	55 	U 
	ld d,l			;b072	55 	U 
	xor 055h		;b073	ee 55 	. U 
	xor 0eeh		;b075	ee ee 	. . 
	ld d,h			;b077	54 	T 
	ld l,(hl)			;b078	6e 	n 
	ld d,h			;b079	54 	T 
	ld l,(hl)			;b07a	6e 	n 
	ld d,h			;b07b	54 	T 
	ld l,(hl)			;b07c	6e 	n 
	ld d,h			;b07d	54 	T 
	ld l,(hl)			;b07e	6e 	n 
	xor 0aah		;b07f	ee aa 	. . 
	xor d			;b081	aa 	. 
	cp e			;b082	bb 	. 
	xor d			;b083	aa 	. 
	xor d			;b084	aa 	. 
	xor d			;b085	aa 	. 
	cp e			;b086	bb 	. 
	xor d			;b087	aa 	. 
	cp e			;b088	bb 	. 
	xor d			;b089	aa 	. 
	xor d			;b08a	aa 	. 
	cp d			;b08b	ba 	. 
	xor d			;b08c	aa 	. 
	cp d			;b08d	ba 	. 
	cp a			;b08e	bf 	. 
	xor d			;b08f	aa 	. 
	xor d			;b090	aa 	. 
	xor d			;b091	aa 	. 
	xor d			;b092	aa 	. 
	cp d			;b093	ba 	. 
	xor d			;b094	aa 	. 
	cp d			;b095	ba 	. 
	cp e			;b096	bb 	. 
	xor d			;b097	aa 	. 
	cp e			;b098	bb 	. 
	xor d			;b099	aa 	. 
	cp e			;b09a	bb 	. 
	xor d			;b09b	aa 	. 
	cp e			;b09c	bb 	. 
	xor d			;b09d	aa 	. 
	cp e			;b09e	bb 	. 
	cp e			;b09f	bb 	. 
	ld (hl),l			;b0a0	75 	u 
	ld d,l			;b0a1	55 	U 
	xor 055h		;b0a2	ee 55 	. U 
	push af			;b0a4	f5 	. 
	ld d,l			;b0a5	55 	U 
	xor 055h		;b0a6	ee 55 	. U 
	xor 055h		;b0a8	ee 55 	. U 
	push af			;b0aa	f5 	. 
	defb 0edh;next byte illegal after ed		;b0ab	ed 	. 
	push af			;b0ac	f5 	. 
	defb 0edh;next byte illegal after ed		;b0ad	ed 	. 
	rst 38h			;b0ae	ff 	. 
	ld d,l			;b0af	55 	U 
	push af			;b0b0	f5 	. 
	ld d,l			;b0b1	55 	U 
	push af			;b0b2	f5 	. 
	defb 0edh;next byte illegal after ed		;b0b3	ed 	. 
	push af			;b0b4	f5 	. 
	defb 0edh;next byte illegal after ed		;b0b5	ed 	. 
	xor 055h		;b0b6	ee 55 	. U 
	xor 055h		;b0b8	ee 55 	. U 
	xor 055h		;b0ba	ee 55 	. U 
	xor 055h		;b0bc	ee 55 	. U 
	xor 0eeh		;b0be	ee ee 	. . 
	ld a,(lbbaah)		;b0c0	3a aa bb 	: . . 
	xor d			;b0c3	aa 	. 
	cp d			;b0c4	ba 	. 
	xor d			;b0c5	aa 	. 
	cp e			;b0c6	bb 	. 
	xor d			;b0c7	aa 	. 
	cp e			;b0c8	bb 	. 
	xor d			;b0c9	aa 	. 
	cp d			;b0ca	ba 	. 
	xor d			;b0cb	aa 	. 
	cp d			;b0cc	ba 	. 
	xor d			;b0cd	aa 	. 
	cp a			;b0ce	bf 	. 
	xor d			;b0cf	aa 	. 
	cp d			;b0d0	ba 	. 
	xor d			;b0d1	aa 	. 
	cp d			;b0d2	ba 	. 
	xor d			;b0d3	aa 	. 
	cp d			;b0d4	ba 	. 
	xor d			;b0d5	aa 	. 
	cp e			;b0d6	bb 	. 
	xor d			;b0d7	aa 	. 
	cp e			;b0d8	bb 	. 
	xor d			;b0d9	aa 	. 
	cp e			;b0da	bb 	. 
	xor d			;b0db	aa 	. 
	cp e			;b0dc	bb 	. 
	xor d			;b0dd	aa 	. 
	cp e			;b0de	bb 	. 
	cp (hl)			;b0df	be 	. 
	rra			;b0e0	1f 	. 
	ld d,l			;b0e1	55 	U 
	xor 055h		;b0e2	ee 55 	. U 
	rst 28h			;b0e4	ef 	. 
	ld d,l			;b0e5	55 	U 
	xor 055h		;b0e6	ee 55 	. U 
	xor 055h		;b0e8	ee 55 	. U 
	rst 28h			;b0ea	ef 	. 
	push de			;b0eb	d5 	. 
	rst 28h			;b0ec	ef 	. 
	push de			;b0ed	d5 	. 
	xor 055h		;b0ee	ee 55 	. U 
	rst 28h			;b0f0	ef 	. 
	ld d,l			;b0f1	55 	U 
	rst 28h			;b0f2	ef 	. 
	push de			;b0f3	d5 	. 
	rst 28h			;b0f4	ef 	. 
	push de			;b0f5	d5 	. 
	xor 055h		;b0f6	ee 55 	. U 
	xor 055h		;b0f8	ee 55 	. U 
	xor 055h		;b0fa	ee 55 	. U 
	xor 055h		;b0fc	ee 55 	. U 
	xor 0f2h		;b0fe	ee f2 	. . 
	ld (bc),a			;b100	02 	. 
	ld hl,(02abbh)		;b101	2a bb 2a 	* . * 
	cp e			;b104	bb 	. 
	ld hl,(laabbh)		;b105	2a bb aa 	* . . 
	cp e			;b108	bb 	. 
	ld hl,(02abbh)		;b109	2a bb 2a 	* . * 
	cp e			;b10c	bb 	. 
	xor d			;b10d	aa 	. 
	cp e			;b10e	bb 	. 
	xor d			;b10f	aa 	. 
	cp e			;b110	bb 	. 
	ld hl,(02abbh)		;b111	2a bb 2a 	* . * 
	cp e			;b114	bb 	. 
	xor d			;b115	aa 	. 
	cp e			;b116	bb 	. 
	xor d			;b117	aa 	. 
	cp d			;b118	ba 	. 
	xor d			;b119	aa 	. 
	cp d			;b11a	ba 	. 
	xor d			;b11b	aa 	. 
	cp d			;b11c	ba 	. 
	xor d			;b11d	aa 	. 
	cp d			;b11e	ba 	. 
	ld (bc),a			;b11f	02 	. 
	ld (bc),a			;b120	02 	. 
	ld (hl),l			;b121	75 	u 
	xor 075h		;b122	ee 75 	. u 
	xor 075h		;b124	ee 75 	. u 
	xor 075h		;b126	ee 75 	. u 
	xor 075h		;b128	ee 75 	. u 
	xor 075h		;b12a	ee 75 	. u 
	xor 075h		;b12c	ee 75 	. u 
	xor 075h		;b12e	ee 75 	. u 
	xor 075h		;b130	ee 75 	. u 
	xor 075h		;b132	ee 75 	. u 
	xor 075h		;b134	ee 75 	. u 
	xor 075h		;b136	ee 75 	. u 
	xor 075h		;b138	ee 75 	. u 
	xor 075h		;b13a	ee 75 	. u 
	xor 075h		;b13c	ee 75 	. u 
	xor 002h		;b13e	ee 02 	. . 
	ld (bc),a			;b140	02 	. 
	ld a,(03abeh)		;b141	3a be 3a 	: . : 
	cp (hl)			;b144	be 	. 
	cp d			;b145	ba 	. 
	cp (hl)			;b146	be 	. 
	ld a,(lbabeh)		;b147	3a be ba 	: . . 
	cp (hl)			;b14a	be 	. 
	cp d			;b14b	ba 	. 
	cp (hl)			;b14c	be 	. 
	ld a,(lbabeh)		;b14d	3a be ba 	: . . 
	cp (hl)			;b150	be 	. 
	cp d			;b151	ba 	. 
	cp (hl)			;b152	be 	. 
	cp d			;b153	ba 	. 
	cp (hl)			;b154	be 	. 
	cp d			;b155	ba 	. 
	cp (hl)			;b156	be 	. 
	ld a,(lbabeh)		;b157	3a be ba 	: . . 
	cp (hl)			;b15a	be 	. 
	cp d			;b15b	ba 	. 
	cp (hl)			;b15c	be 	. 
	ld a,(002beh)		;b15d	3a be 02 	: . . 
	ld (bc),a			;b160	02 	. 
	rrca			;b161	0f 	. 
	jp p,lf20fh		;b162	f2 0f f2 	. . . 
	ld l,a			;b165	6f 	o 
	cp 01fh		;b166	fe 1f 	. . 
	jp p,lfe6fh		;b168	f2 6f fe 	. o . 
	ld l,a			;b16b	6f 	o 
	cp 01fh		;b16c	fe 1f 	. . 
	jp p,lfe7fh		;b16e	f2 7f fe 	.  . 
	ld a,a			;b171	7f 	 
	cp 07fh		;b172	fe 7f 	.  
	cp 07fh		;b174	fe 7f 	.  
	cp 01fh		;b176	fe 1f 	. . 
	jp p,lfe7fh		;b178	f2 7f fe 	.  . 
	ld a,a			;b17b	7f 	 
	cp 01fh		;b17c	fe 1f 	. . 
	jp p,00002h		;b17e	f2 02 00 	. . . 
	nop			;b181	00 	. 
	nop			;b182	00 	. 
	nop			;b183	00 	. 
	nop			;b184	00 	. 
	nop			;b185	00 	. 
	rlca			;b186	07 	. 
	nop			;b187	00 	. 
	nop			;b188	00 	. 
	inc bc			;b189	03 	. 
	nop			;b18a	00 	. 
	nop			;b18b	00 	. 
	nop			;b18c	00 	. 
	ld bc,0090fh		;b18d	01 0f 09 	. . . 
	nop			;b190	00 	. 
	nop			;b191	00 	. 
	nop			;b192	00 	. 
	nop			;b193	00 	. 
	nop			;b194	00 	. 
	inc bc			;b195	03 	. 
	nop			;b196	00 	. 
	nop			;b197	00 	. 
	nop			;b198	00 	. 
	inc bc			;b199	03 	. 
	nop			;b19a	00 	. 
	nop			;b19b	00 	. 
	nop			;b19c	00 	. 
	ld bc,00801h		;b19d	01 01 08 	. . . 
lb1a0h:
	nop			;b1a0	00 	. 
	nop			;b1a1	00 	. 
	nop			;b1a2	00 	. 
	nop			;b1a3	00 	. 
	nop			;b1a4	00 	. 
	inc bc			;b1a5	03 	. 
	nop			;b1a6	00 	. 
	nop			;b1a7	00 	. 
	nop			;b1a8	00 	. 
	nop			;b1a9	00 	. 
	inc bc			;b1aa	03 	. 
	nop			;b1ab	00 	. 
	nop			;b1ac	00 	. 
	nop			;b1ad	00 	. 
	ld bc,00000h		;b1ae	01 00 00 	. . . 
	nop			;b1b1	00 	. 
	nop			;b1b2	00 	. 
lb1b3h:
	nop			;b1b3	00 	. 
	rlca			;b1b4	07 	. 
	nop			;b1b5	00 	. 
	nop			;b1b6	00 	. 
	nop			;b1b7	00 	. 
	nop			;b1b8	00 	. 
	nop			;b1b9	00 	. 
	inc bc			;b1ba	03 	. 
	nop			;b1bb	00 	. 
	nop			;b1bc	00 	. 
	nop			;b1bd	00 	. 
	nop			;b1be	00 	. 
	nop			;b1bf	00 	. 
lb1c0h:
	nop			;b1c0	00 	. 
	nop			;b1c1	00 	. 
	nop			;b1c2	00 	. 
	nop			;b1c3	00 	. 
	inc bc			;b1c4	03 	. 
	nop			;b1c5	00 	. 
	nop			;b1c6	00 	. 
	nop			;b1c7	00 	. 
	nop			;b1c8	00 	. 
	nop			;b1c9	00 	. 
	nop			;b1ca	00 	. 
	inc bc			;b1cb	03 	. 
	nop			;b1cc	00 	. 
	nop			;b1cd	00 	. 
	nop			;b1ce	00 	. 
	nop			;b1cf	00 	. 
	nop			;b1d0	00 	. 
	nop			;b1d1	00 	. 
	nop			;b1d2	00 	. 
	inc bc			;b1d3	03 	. 
	nop			;b1d4	00 	. 
	nop			;b1d5	00 	. 
	nop			;b1d6	00 	. 
	ld bc,00000h		;b1d7	01 00 00 	. . . 
	nop			;b1da	00 	. 
	inc bc			;b1db	03 	. 
	nop			;b1dc	00 	. 
	nop			;b1dd	00 	. 
	nop			;b1de	00 	. 
	nop			;b1df	00 	. 
lb1e0h:
	nop			;b1e0	00 	. 
	nop			;b1e1	00 	. 
	nop			;b1e2	00 	. 
	inc bc			;b1e3	03 	. 
	nop			;b1e4	00 	. 
	nop			;b1e5	00 	. 
	nop			;b1e6	00 	. 
	nop			;b1e7	00 	. 
	nop			;b1e8	00 	. 
	nop			;b1e9	00 	. 
	nop			;b1ea	00 	. 
	nop			;b1eb	00 	. 
	inc bc			;b1ec	03 	. 
	nop			;b1ed	00 	. 
	nop			;b1ee	00 	. 
	nop			;b1ef	00 	. 
	nop			;b1f0	00 	. 
	nop			;b1f1	00 	. 
	rlca			;b1f2	07 	. 
	nop			;b1f3	00 	. 
	nop			;b1f4	00 	. 
	nop			;b1f5	00 	. 
	nop			;b1f6	00 	. 
	nop			;b1f7	00 	. 
	nop			;b1f8	00 	. 
	nop			;b1f9	00 	. 
	nop			;b1fa	00 	. 
	nop			;b1fb	00 	. 
	inc bc			;b1fc	03 	. 
	nop			;b1fd	00 	. 
	nop			;b1fe	00 	. 
	nop			;b1ff	00 	. 
lb200h:
	nop			;b200	00 	. 
	nop			;b201	00 	. 
	inc bc			;b202	03 	. 
	nop			;b203	00 	. 
	nop			;b204	00 	. 
	nop			;b205	00 	. 
	nop			;b206	00 	. 
	nop			;b207	00 	. 
	nop			;b208	00 	. 
	nop			;b209	00 	. 
	nop			;b20a	00 	. 
	nop			;b20b	00 	. 
	nop			;b20c	00 	. 
	inc bc			;b20d	03 	. 
	nop			;b20e	00 	. 
	nop			;b20f	00 	. 
	nop			;b210	00 	. 
	inc bc			;b211	03 	. 
	nop			;b212	00 	. 
	nop			;b213	00 	. 
	nop			;b214	00 	. 
	nop			;b215	00 	. 
	nop			;b216	00 	. 
	nop			;b217	00 	. 
	ld bc,00000h		;b218	01 00 00 	. . . 
	nop			;b21b	00 	. 
	nop			;b21c	00 	. 
	inc bc			;b21d	03 	. 
	nop			;b21e	00 	. 
	nop			;b21f	00 	. 
lb220h:
	nop			;b220	00 	. 
	rlca			;b221	07 	. 
	nop			;b222	00 	. 
	nop			;b223	00 	. 
	nop			;b224	00 	. 
	nop			;b225	00 	. 
	inc bc			;b226	03 	. 
	nop			;b227	00 	. 
	nop			;b228	00 	. 
	nop			;b229	00 	. 
	nop			;b22a	00 	. 
	ld bc,00000h		;b22b	01 00 00 	. . . 
	inc bc			;b22e	03 	. 
	nop			;b22f	00 	. 
	inc bc			;b230	03 	. 
	nop			;b231	00 	. 
	nop			;b232	00 	. 
	nop			;b233	00 	. 
	nop			;b234	00 	. 
	nop			;b235	00 	. 
	inc bc			;b236	03 	. 
	nop			;b237	00 	. 
	nop			;b238	00 	. 
	nop			;b239	00 	. 
	nop			;b23a	00 	. 
	nop			;b23b	00 	. 
	nop			;b23c	00 	. 
	nop			;b23d	00 	. 
	inc bc			;b23e	03 	. 
	nop			;b23f	00 	. 
	inc bc			;b240	03 	. 
	nop			;b241	00 	. 
	nop			;b242	00 	. 
	nop			;b243	00 	. 
	nop			;b244	00 	. 
	nop			;b245	00 	. 
	nop			;b246	00 	. 
	rlca			;b247	07 	. 
	nop			;b248	00 	. 
	nop			;b249	00 	. 
	nop			;b24a	00 	. 
	nop			;b24b	00 	. 
	nop			;b24c	00 	. 
	nop			;b24d	00 	. 
	nop			;b24e	00 	. 
	inc bc			;b24f	03 	. 
	nop			;b250	00 	. 
	nop			;b251	00 	. 
	nop			;b252	00 	. 
	nop			;b253	00 	. 
	nop			;b254	00 	. 
	nop			;b255	00 	. 
	nop			;b256	00 	. 
	inc c			;b257	0c 	. 
	nop			;b258	00 	. 
	nop			;b259	00 	. 
	nop			;b25a	00 	. 
	nop			;b25b	00 	. 
lb25ch:
	nop			;b25c	00 	. 
	nop			;b25d	00 	. 
	nop			;b25e	00 	. 
	inc bc			;b25f	03 	. 
	nop			;b260	00 	. 
	nop			;b261	00 	. 
	nop			;b262	00 	. 
	nop			;b263	00 	. 
	nop			;b264	00 	. 
	nop			;b265	00 	. 
	nop			;b266	00 	. 
	nop			;b267	00 	. 
	rra			;b268	1f 	. 
	nop			;b269	00 	. 
	nop			;b26a	00 	. 
	nop			;b26b	00 	. 
	nop			;b26c	00 	. 
	nop			;b26d	00 	. 
	nop			;b26e	00 	. 
	nop			;b26f	00 	. 
	nop			;b270	00 	. 
	nop			;b271	00 	. 
	nop			;b272	00 	. 
	nop			;b273	00 	. 
	nop			;b274	00 	. 
	nop			;b275	00 	. 
	nop			;b276	00 	. 
	nop			;b277	00 	. 
	jr c,lb27ah		;b278	38 00 	8 . 
lb27ah:
	nop			;b27a	00 	. 
	nop			;b27b	00 	. 
	nop			;b27c	00 	. 
	nop			;b27d	00 	. 
	nop			;b27e	00 	. 
	nop			;b27f	00 	. 
	nop			;b280	00 	. 
	nop			;b281	00 	. 
	nop			;b282	00 	. 
	nop			;b283	00 	. 
	nop			;b284	00 	. 
	nop			;b285	00 	. 
	nop			;b286	00 	. 
	nop			;b287	00 	. 
	nop			;b288	00 	. 
	ccf			;b289	3f 	? 
	nop			;b28a	00 	. 
	nop			;b28b	00 	. 
	nop			;b28c	00 	. 
	nop			;b28d	00 	. 
	nop			;b28e	00 	. 
	nop			;b28f	00 	. 
	nop			;b290	00 	. 
	nop			;b291	00 	. 
	nop			;b292	00 	. 
	nop			;b293	00 	. 
	ld bc,00000h		;b294	01 00 00 	. . . 
	nop			;b297	00 	. 
	nop			;b298	00 	. 
	nop			;b299	00 	. 
	nop			;b29a	00 	. 
	nop			;b29b	00 	. 
	ld bc,00000h		;b29c	01 00 00 	. . . 
	nop			;b29f	00 	. 
	nop			;b2a0	00 	. 
	nop			;b2a1	00 	. 
	nop			;b2a2	00 	. 
	nop			;b2a3	00 	. 
	inc bc			;b2a4	03 	. 
	nop			;b2a5	00 	. 
	nop			;b2a6	00 	. 
	nop			;b2a7	00 	. 
	nop			;b2a8	00 	. 
	nop			;b2a9	00 	. 
	jr nz,lb2ach		;b2aa	20 00 	  . 
lb2ach:
	nop			;b2ac	00 	. 
	nop			;b2ad	00 	. 
	nop			;b2ae	00 	. 
	nop			;b2af	00 	. 
	nop			;b2b0	00 	. 
	nop			;b2b1	00 	. 
	nop			;b2b2	00 	. 
	nop			;b2b3	00 	. 
	nop			;b2b4	00 	. 
	nop			;b2b5	00 	. 
	nop			;b2b6	00 	. 
	nop			;b2b7	00 	. 
	nop			;b2b8	00 	. 
	nop			;b2b9	00 	. 
	jr nz,lb2bch		;b2ba	20 00 	  . 
lb2bch:
	nop			;b2bc	00 	. 
	nop			;b2bd	00 	. 
	nop			;b2be	00 	. 
	nop			;b2bf	00 	. 
	nop			;b2c0	00 	. 
	nop			;b2c1	00 	. 
	nop			;b2c2	00 	. 
	rra			;b2c3	1f 	. 
	nop			;b2c4	00 	. 
	nop			;b2c5	00 	. 
	nop			;b2c6	00 	. 
	nop			;b2c7	00 	. 
	nop			;b2c8	00 	. 
	nop			;b2c9	00 	. 
	nop			;b2ca	00 	. 
	ccf			;b2cb	3f 	? 
	nop			;b2cc	00 	. 
	nop			;b2cd	00 	. 
	nop			;b2ce	00 	. 
	nop			;b2cf	00 	. 
	nop			;b2d0	00 	. 
	nop			;b2d1	00 	. 
	nop			;b2d2	00 	. 
	nop			;b2d3	00 	. 
	nop			;b2d4	00 	. 
	nop			;b2d5	00 	. 
	nop			;b2d6	00 	. 
	nop			;b2d7	00 	. 
	nop			;b2d8	00 	. 
	nop			;b2d9	00 	. 
	nop			;b2da	00 	. 
	jr nz,lb2ddh		;b2db	20 00 	  . 
lb2ddh:
	nop			;b2dd	00 	. 
	nop			;b2de	00 	. 
	nop			;b2df	00 	. 
	nop			;b2e0	00 	. 
	nop			;b2e1	00 	. 
	nop			;b2e2	00 	. 
	nop			;b2e3	00 	. 
	nop			;b2e4	00 	. 
	nop			;b2e5	00 	. 
	nop			;b2e6	00 	. 
	nop			;b2e7	00 	. 
	nop			;b2e8	00 	. 
	nop			;b2e9	00 	. 
	nop			;b2ea	00 	. 
	nop			;b2eb	00 	. 
	ccf			;b2ec	3f 	? 
	nop			;b2ed	00 	. 
	nop			;b2ee	00 	. 
	nop			;b2ef	00 	. 
	nop			;b2f0	00 	. 
	nop			;b2f1	00 	. 
	nop			;b2f2	00 	. 
	nop			;b2f3	00 	. 
	nop			;b2f4	00 	. 
	nop			;b2f5	00 	. 
	nop			;b2f6	00 	. 
	nop			;b2f7	00 	. 
	nop			;b2f8	00 	. 
	nop			;b2f9	00 	. 
	nop			;b2fa	00 	. 
	nop			;b2fb	00 	. 
	jr nz,lb2feh		;b2fc	20 00 	  . 
lb2feh:
	nop			;b2fe	00 	. 
	nop			;b2ff	00 	. 
	nop			;b300	00 	. 
	nop			;b301	00 	. 
	nop			;b302	00 	. 
	nop			;b303	00 	. 
	nop			;b304	00 	. 
	nop			;b305	00 	. 
	nop			;b306	00 	. 
	ld bc,00000h		;b307	01 00 00 	. . . 
	nop			;b30a	00 	. 
	nop			;b30b	00 	. 
	nop			;b30c	00 	. 
	ccf			;b30d	3f 	? 
	nop			;b30e	00 	. 
	nop			;b30f	00 	. 
	nop			;b310	00 	. 
	nop			;b311	00 	. 
	nop			;b312	00 	. 
	nop			;b313	00 	. 
	nop			;b314	00 	. 
	nop			;b315	00 	. 
	ld bc,00001h		;b316	01 01 00 	. . . 
	nop			;b319	00 	. 
	nop			;b31a	00 	. 
	nop			;b31b	00 	. 
	nop			;b31c	00 	. 
	nop			;b31d	00 	. 
	nop			;b31e	00 	. 
	nop			;b31f	00 	. 
	nop			;b320	00 	. 
	nop			;b321	00 	. 
lb322h:
	nop			;b322	00 	. 
	nop			;b323	00 	. 
	nop			;b324	00 	. 
	nop			;b325	00 	. 
	ld bc,0013fh		;b326	01 3f 01 	. ? . 
	nop			;b329	00 	. 
	nop			;b32a	00 	. 
	nop			;b32b	00 	. 
	rrca			;b32c	0f 	. 
	nop			;b32d	00 	. 
	nop			;b32e	00 	. 
	nop			;b32f	00 	. 
	nop			;b330	00 	. 
	nop			;b331	00 	. 
	nop			;b332	00 	. 
	nop			;b333	00 	. 
	nop			;b334	00 	. 
	nop			;b335	00 	. 
	ld bc,00001h		;b336	01 01 00 	. . . 
	nop			;b339	00 	. 
	nop			;b33a	00 	. 
	nop			;b33b	00 	. 
	nop			;b33c	00 	. 
	nop			;b33d	00 	. 
	nop			;b33e	00 	. 
	nop			;b33f	00 	. 
	nop			;b340	00 	. 
	nop			;b341	00 	. 
	nop			;b342	00 	. 
	nop			;b343	00 	. 
	nop			;b344	00 	. 
	nop			;b345	00 	. 
	nop			;b346	00 	. 
	ld bc,00000h		;b347	01 00 00 	. . . 
	nop			;b34a	00 	. 
	rlca			;b34b	07 	. 
	nop			;b34c	00 	. 
	nop			;b34d	00 	. 
	nop			;b34e	00 	. 
	nop			;b34f	00 	. 
	nop			;b350	00 	. 
	nop			;b351	00 	. 
	nop			;b352	00 	. 
	nop			;b353	00 	. 
	nop			;b354	00 	. 
	nop			;b355	00 	. 
	nop			;b356	00 	. 
	nop			;b357	00 	. 
	nop			;b358	00 	. 
	nop			;b359	00 	. 
	nop			;b35a	00 	. 
	nop			;b35b	00 	. 
	nop			;b35c	00 	. 
	nop			;b35d	00 	. 
	nop			;b35e	00 	. 
	nop			;b35f	00 	. 
	nop			;b360	00 	. 
	nop			;b361	00 	. 
	nop			;b362	00 	. 
	nop			;b363	00 	. 
	nop			;b364	00 	. 
	nop			;b365	00 	. 
	nop			;b366	00 	. 
	nop			;b367	00 	. 
	nop			;b368	00 	. 
	nop			;b369	00 	. 
	rlca			;b36a	07 	. 
	nop			;b36b	00 	. 
	nop			;b36c	00 	. 
	nop			;b36d	00 	. 
	nop			;b36e	00 	. 
	nop			;b36f	00 	. 
	ccf			;b370	3f 	? 
	ex af,af'			;b371	08 	. 
	nop			;b372	00 	. 
	nop			;b373	00 	. 
	nop			;b374	00 	. 
	nop			;b375	00 	. 
	nop			;b376	00 	. 
	nop			;b377	00 	. 
	nop			;b378	00 	. 
	nop			;b379	00 	. 
	nop			;b37a	00 	. 
	nop			;b37b	00 	. 
	nop			;b37c	00 	. 
	nop			;b37d	00 	. 
	nop			;b37e	00 	. 
	nop			;b37f	00 	. 
	ex af,af'			;b380	08 	. 
	ex af,af'			;b381	08 	. 
	ex af,af'			;b382	08 	. 
	nop			;b383	00 	. 
	nop			;b384	00 	. 
	nop			;b385	00 	. 
	nop			;b386	00 	. 
	nop			;b387	00 	. 
	nop			;b388	00 	. 
	rlca			;b389	07 	. 
	nop			;b38a	00 	. 
	nop			;b38b	00 	. 
	nop			;b38c	00 	. 
	nop			;b38d	00 	. 
	nop			;b38e	00 	. 
	nop			;b38f	00 	. 
	ex af,af'			;b390	08 	. 
	nop			;b391	00 	. 
	ex af,af'			;b392	08 	. 
	nop			;b393	00 	. 
	nop			;b394	00 	. 
	nop			;b395	00 	. 
	nop			;b396	00 	. 
	nop			;b397	00 	. 
	nop			;b398	00 	. 
	nop			;b399	00 	. 
	nop			;b39a	00 	. 
	nop			;b39b	00 	. 
	nop			;b39c	00 	. 
	nop			;b39d	00 	. 
	nop			;b39e	00 	. 
	nop			;b39f	00 	. 
	nop			;b3a0	00 	. 
	nop			;b3a1	00 	. 
	ccf			;b3a2	3f 	? 
	ex af,af'			;b3a3	08 	. 
	nop			;b3a4	00 	. 
	nop			;b3a5	00 	. 
	nop			;b3a6	00 	. 
	nop			;b3a7	00 	. 
	nop			;b3a8	00 	. 
	nop			;b3a9	00 	. 
	nop			;b3aa	00 	. 
	nop			;b3ab	00 	. 
	nop			;b3ac	00 	. 
	nop			;b3ad	00 	. 
	nop			;b3ae	00 	. 
	nop			;b3af	00 	. 
	nop			;b3b0	00 	. 
	nop			;b3b1	00 	. 
	ex af,af'			;b3b2	08 	. 
	nop			;b3b3	00 	. 
	nop			;b3b4	00 	. 
	nop			;b3b5	00 	. 
	nop			;b3b6	00 	. 
	nop			;b3b7	00 	. 
	nop			;b3b8	00 	. 
	nop			;b3b9	00 	. 
	nop			;b3ba	00 	. 
	nop			;b3bb	00 	. 
	nop			;b3bc	00 	. 
	nop			;b3bd	00 	. 
	nop			;b3be	00 	. 
	nop			;b3bf	00 	. 
	nop			;b3c0	00 	. 
	nop			;b3c1	00 	. 
	ex af,af'			;b3c2	08 	. 
	nop			;b3c3	00 	. 
	nop			;b3c4	00 	. 
	nop			;b3c5	00 	. 
	nop			;b3c6	00 	. 
	nop			;b3c7	00 	. 
	nop			;b3c8	00 	. 
	nop			;b3c9	00 	. 
	nop			;b3ca	00 	. 
	nop			;b3cb	00 	. 
	nop			;b3cc	00 	. 
	nop			;b3cd	00 	. 
	nop			;b3ce	00 	. 
	nop			;b3cf	00 	. 
	nop			;b3d0	00 	. 
	nop			;b3d1	00 	. 
	ex af,af'			;b3d2	08 	. 
	ccf			;b3d3	3f 	? 
	ex af,af'			;b3d4	08 	. 
	nop			;b3d5	00 	. 
	nop			;b3d6	00 	. 
	nop			;b3d7	00 	. 
	nop			;b3d8	00 	. 
	nop			;b3d9	00 	. 
	nop			;b3da	00 	. 
	nop			;b3db	00 	. 
	nop			;b3dc	00 	. 
	nop			;b3dd	00 	. 
	nop			;b3de	00 	. 
	ld bc,00000h		;b3df	01 00 00 	. . . 
	nop			;b3e2	00 	. 
	ex af,af'			;b3e3	08 	. 
	ex af,af'			;b3e4	08 	. 
	ex af,af'			;b3e5	08 	. 
	nop			;b3e6	00 	. 
	nop			;b3e7	00 	. 
	nop			;b3e8	00 	. 
	nop			;b3e9	00 	. 
	nop			;b3ea	00 	. 
	nop			;b3eb	00 	. 
	nop			;b3ec	00 	. 
	nop			;b3ed	00 	. 
	nop			;b3ee	00 	. 
	ld bc,00000h		;b3ef	01 00 00 	. . . 
	nop			;b3f2	00 	. 
	ex af,af'			;b3f3	08 	. 
	nop			;b3f4	00 	. 
	ex af,af'			;b3f5	08 	. 
	nop			;b3f6	00 	. 
	nop			;b3f7	00 	. 
	nop			;b3f8	00 	. 
	nop			;b3f9	00 	. 
	nop			;b3fa	00 	. 
	nop			;b3fb	00 	. 
	nop			;b3fc	00 	. 
	nop			;b3fd	00 	. 
	ld bc,00003h		;b3fe	01 03 00 	. . . 
	nop			;b401	00 	. 
	nop			;b402	00 	. 
	nop			;b403	00 	. 
	nop			;b404	00 	. 
	ccf			;b405	3f 	? 
	ex af,af'			;b406	08 	. 
	nop			;b407	00 	. 
	nop			;b408	00 	. 
	nop			;b409	00 	. 
	nop			;b40a	00 	. 
	nop			;b40b	00 	. 
	nop			;b40c	00 	. 
	nop			;b40d	00 	. 
	ld bc,00003h		;b40e	01 03 00 	. . . 
	nop			;b411	00 	. 
	nop			;b412	00 	. 
	nop			;b413	00 	. 
	nop			;b414	00 	. 
	ex af,af'			;b415	08 	. 
	nop			;b416	00 	. 
	nop			;b417	00 	. 
	nop			;b418	00 	. 
	nop			;b419	00 	. 
	nop			;b41a	00 	. 
	nop			;b41b	00 	. 
	nop			;b41c	00 	. 
	ld bc,00703h		;b41d	01 03 07 	. . . 
lb420h:
	cp a			;b420	bf 	. 
	ld a,d			;b421	7a 	z 
lb422h:
	nop			;b422	00 	. 
	ld bc,00101h		;b423	01 01 01 	. . . 
	ld bc,04501h		;b426	01 01 45 	. . E 
	ld b,d			;b429	42 	B 
	inc (hl)			;b42a	34 	4 
lb42bh:
	add a,h			;b42b	84 	. 
lb42ch:
	nop			;b42c	00 	. 
lb42dh:
	nop			;b42d	00 	. 
lb42eh:
	nop			;b42e	00 	. 
	nop			;b42f	00 	. 
lb430h:
	inc d			;b430	14 	. 
	nop			;b431	00 	. 
lb432h:
	djnz lb434h		;b432	10 00 	. . 
lb434h:
	inc d			;b434	14 	. 
lb435h:
	ld bc,00000h		;b435	01 00 00 	. . . 
lb438h:
	nop			;b438	00 	. 
	nop			;b439	00 	. 
	nop			;b43a	00 	. 
	nop			;b43b	00 	. 
	nop			;b43c	00 	. 
	nop			;b43d	00 	. 
	nop			;b43e	00 	. 
	nop			;b43f	00 	. 
	nop			;b440	00 	. 
	nop			;b441	00 	. 
	nop			;b442	00 	. 
	nop			;b443	00 	. 
	nop			;b444	00 	. 
	nop			;b445	00 	. 
	nop			;b446	00 	. 
	nop			;b447	00 	. 
	nop			;b448	00 	. 
	nop			;b449	00 	. 
	nop			;b44a	00 	. 
	nop			;b44b	00 	. 
	nop			;b44c	00 	. 
	nop			;b44d	00 	. 
	nop			;b44e	00 	. 
lb44fh:
	nop			;b44f	00 	. 
lb450h:
	ld e,b			;b450	58 	X 
	nop			;b451	00 	. 
	cp 041h		;b452	fe 41 	. A 
	nop			;b454	00 	. 
	cp 00dh		;b455	fe 0d 	. . 
	nop			;b457	00 	. 
	ld l,(hl)			;b458	6e 	n 
	ld b,000h		;b459	06 00 	. . 
	cp 071h		;b45b	fe 71 	. q 
	nop			;b45d	00 	. 
	jp m,0068dh		;b45e	fa 8d 06 	. . . 
	ret pe			;b461	e8 	. 
lb462h:
	ld b,(hl)			;b462	46 	F 
	ret m			;b463	f8 	. 
	ei			;b464	fb 	. 
lb465h:
	nop			;b465	00 	. 
	nop			;b466	00 	. 
	ld l,b			;b467	68 	h 
	nop			;b468	00 	. 
lb469h:
	rst 38h			;b469	ff 	. 
	nop			;b46a	00 	. 
	nop			;b46b	00 	. 
	nop			;b46c	00 	. 
	nop			;b46d	00 	. 
	nop			;b46e	00 	. 
	nop			;b46f	00 	. 
	nop			;b470	00 	. 
	nop			;b471	00 	. 
	nop			;b472	00 	. 
	nop			;b473	00 	. 
	nop			;b474	00 	. 
	nop			;b475	00 	. 
	nop			;b476	00 	. 
	nop			;b477	00 	. 
	nop			;b478	00 	. 
	nop			;b479	00 	. 
	nop			;b47a	00 	. 
	nop			;b47b	00 	. 
	nop			;b47c	00 	. 
	nop			;b47d	00 	. 
	nop			;b47e	00 	. 
	nop			;b47f	00 	. 
lb480h:
	cp a			;b480	bf 	. 
	add a,h			;b481	84 	. 
	nop			;b482	00 	. 
	ld l,h			;b483	6c 	l 
lb484h:
	ld (bc),a			;b484	02 	. 
lb485h:
	nop			;b485	00 	. 
	nop			;b486	00 	. 
lb487h:
	ld bc,00000h		;b487	01 00 00 	. . . 
	cp c			;b48a	b9 	. 
	inc b			;b48b	04 	. 
	nop			;b48c	00 	. 
	nop			;b48d	00 	. 
	nop			;b48e	00 	. 
lb48fh:
	nop			;b48f	00 	. 
lb490h:
	cp b			;b490	b8 	. 
	sub e			;b491	93 	. 
	inc bc			;b492	03 	. 
	call c,00000h		;b493	dc 00 00 	. . . 
	inc b			;b496	04 	. 
	ld de,00003h		;b497	11 03 00 	. . . 
	nop			;b49a	00 	. 
	nop			;b49b	00 	. 
	nop			;b49c	00 	. 
lb49dh:
	nop			;b49d	00 	. 
	ld d,000h		;b49e	16 00 	. . 
lb4a0h:
	nop			;b4a0	00 	. 
	ld b,b			;b4a1	40 	@ 
	nop			;b4a2	00 	. 
	ld l,b			;b4a3	68 	h 
	nop			;b4a4	00 	. 
	nop			;b4a5	00 	. 
	nop			;b4a6	00 	. 
	djnz lb4a9h		;b4a7	10 00 	. . 
lb4a9h:
	nop			;b4a9	00 	. 
	nop			;b4aa	00 	. 
	ld b,b			;b4ab	40 	@ 
	nop			;b4ac	00 	. 
	nop			;b4ad	00 	. 
	nop			;b4ae	00 	. 
	nop			;b4af	00 	. 
lb4b0h:
	call nz,00084h		;b4b0	c4 84 00 	. . . 
	ret m			;b4b3	f8 	. 
	ld (00000h),hl		;b4b4	22 00 00 	" . . 
	inc b			;b4b7	04 	. 
	ld bc,lba00h		;b4b8	01 00 ba 	. . . 
	xor b			;b4bb	a8 	. 
	nop			;b4bc	00 	. 
	inc d			;b4bd	14 	. 
	ld (de),a			;b4be	12 	. 
	ld bc,08ac5h		;b4bf	01 c5 8a 	. . . 
	nop			;b4c2	00 	. 
	ret m			;b4c3	f8 	. 
	ld c,000h		;b4c4	0e 00 	. . 
	nop			;b4c6	00 	. 
	inc b			;b4c7	04 	. 
	ld bc,lb800h		;b4c8	01 00 b8 	. . . 
	xor b			;b4cb	a8 	. 
	nop			;b4cc	00 	. 
	inc bc			;b4cd	03 	. 
	ld (bc),a			;b4ce	02 	. 
	ld bc,l87c3h		;b4cf	01 c3 87 	. . . 
	nop			;b4d2	00 	. 
	ret m			;b4d3	f8 	. 
	ld (bc),a			;b4d4	02 	. 
	nop			;b4d5	00 	. 
	nop			;b4d6	00 	. 
	inc b			;b4d7	04 	. 
	ld bc,lb600h		;b4d8	01 00 b6 	. . . 
	xor b			;b4db	a8 	. 
	nop			;b4dc	00 	. 
	inc bc			;b4dd	03 	. 
	ld bc,lc201h		;b4de	01 01 c2 	. . . 
	cp l			;b4e1	bd 	. 
	nop			;b4e2	00 	. 
	ret m			;b4e3	f8 	. 
	inc bc			;b4e4	03 	. 
	nop			;b4e5	00 	. 
	nop			;b4e6	00 	. 
	inc b			;b4e7	04 	. 
	nop			;b4e8	00 	. 
	nop			;b4e9	00 	. 
	or h			;b4ea	b4 	. 
	xor b			;b4eb	a8 	. 
	nop			;b4ec	00 	. 
	inc bc			;b4ed	03 	. 
	inc bc			;b4ee	03 	. 
	ld bc,l8fc3h		;b4ef	01 c3 8f 	. . . 
	nop			;b4f2	00 	. 
	ret m			;b4f3	f8 	. 
	ld b,000h		;b4f4	06 00 	. . 
	nop			;b4f6	00 	. 
	inc b			;b4f7	04 	. 
	nop			;b4f8	00 	. 
	nop			;b4f9	00 	. 
	or d			;b4fa	b2 	. 
	xor b			;b4fb	a8 	. 
	nop			;b4fc	00 	. 
	inc bc			;b4fd	03 	. 
	ld (bc),a			;b4fe	02 	. 
	ld bc,lffffh		;b4ff	01 ff ff 	. . . 
	rst 38h			;b502	ff 	. 
	rst 38h			;b503	ff 	. 
	rst 38h			;b504	ff 	. 
	ld (bc),a			;b505	02 	. 
	ld bc,lffffh		;b506	01 ff ff 	. . . 
	ld bc,lff02h		;b509	01 02 ff 	. . . 
	rst 38h			;b50c	ff 	. 
	ld bc,00101h		;b50d	01 01 01 	. . . 
	rst 38h			;b510	ff 	. 
	rst 38h			;b511	ff 	. 
	rst 38h			;b512	ff 	. 
	rst 38h			;b513	ff 	. 
	ld (bc),a			;b514	02 	. 
	ld bc,lffffh		;b515	01 ff ff 	. . . 
	rst 38h			;b518	ff 	. 
	ld bc,lff02h		;b519	01 02 ff 	. . . 
	rst 38h			;b51c	ff 	. 
	ld bc,lff01h		;b51d	01 01 ff 	. . . 
	rst 38h			;b520	ff 	. 
	rst 38h			;b521	ff 	. 
	rst 38h			;b522	ff 	. 
	rst 38h			;b523	ff 	. 
	ld (bc),a			;b524	02 	. 
	ld bc,lffffh		;b525	01 ff ff 	. . . 
	rst 38h			;b528	ff 	. 
	rst 38h			;b529	ff 	. 
	ld bc,lff02h		;b52a	01 02 ff 	. . . 
	rst 38h			;b52d	ff 	. 
	ld bc,lffffh		;b52e	01 ff ff 	. . . 
	rst 38h			;b531	ff 	. 
	inc b			;b532	04 	. 
	ld (bc),a			;b533	02 	. 
	ld bc,lffffh		;b534	01 ff ff 	. . . 
	rst 38h			;b537	ff 	. 
	rst 38h			;b538	ff 	. 
	rst 38h			;b539	ff 	. 
	ld bc,lff02h		;b53a	01 02 ff 	. . . 
	rst 38h			;b53d	ff 	. 
	rst 38h			;b53e	ff 	. 
	rst 38h			;b53f	ff 	. 
	rst 38h			;b540	ff 	. 
	rst 38h			;b541	ff 	. 
	rst 38h			;b542	ff 	. 
	ld (bc),a			;b543	02 	. 
	ld bc,lffffh		;b544	01 ff ff 	. . . 
	rst 38h			;b547	ff 	. 
	rst 38h			;b548	ff 	. 
	rst 38h			;b549	ff 	. 
	rst 38h			;b54a	ff 	. 
	ld bc,lff02h		;b54b	01 02 ff 	. . . 
	rst 38h			;b54e	ff 	. 
	rst 38h			;b54f	ff 	. 
	rst 38h			;b550	ff 	. 
	rst 38h			;b551	ff 	. 
	ld (bc),a			;b552	02 	. 
	ld bc,lffffh		;b553	01 ff ff 	. . . 
	rst 38h			;b556	ff 	. 
	ld bc,lff20h		;b557	01 20 ff 	.   . 
	rst 38h			;b55a	ff 	. 
	ld bc,lff02h		;b55b	01 02 ff 	. . . 
	rst 38h			;b55e	ff 	. 
	rst 38h			;b55f	ff 	. 
	rst 38h			;b560	ff 	. 
	inc b			;b561	04 	. 
	ld (bc),a			;b562	02 	. 
	ld bc,lffffh		;b563	01 ff ff 	. . . 
	rst 38h			;b566	ff 	. 
	rst 38h			;b567	ff 	. 
	djnz $+34		;b568	10 20 	.   
	rst 38h			;b56a	ff 	. 
	rst 38h			;b56b	ff 	. 
	ld bc,lff02h		;b56c	01 02 ff 	. . . 
	rst 38h			;b56f	ff 	. 
	rst 38h			;b570	ff 	. 
	ld (bc),a			;b571	02 	. 
	ld bc,lffffh		;b572	01 ff ff 	. . . 
	rst 38h			;b575	ff 	. 
	rst 38h			;b576	ff 	. 
	ex af,af'			;b577	08 	. 
	djnz $+1		;b578	10 ff 	. . 
	rst 38h			;b57a	ff 	. 
	rst 38h			;b57b	ff 	. 
	ld bc,lff02h		;b57c	01 02 ff 	. . . 
	rst 38h			;b57f	ff 	. 
	rst 38h			;b580	ff 	. 
	ld (bc),a			;b581	02 	. 
	ld bc,lffffh		;b582	01 ff ff 	. . . 
	rst 38h			;b585	ff 	. 
	ld (bc),a			;b586	02 	. 
	inc b			;b587	04 	. 
	ex af,af'			;b588	08 	. 
	djnz lb5abh		;b589	10 20 	.   
	rst 38h			;b58b	ff 	. 
	rst 38h			;b58c	ff 	. 
	ld bc,lff02h		;b58d	01 02 ff 	. . . 
	ld (bc),a			;b590	02 	. 
	ld bc,lffffh		;b591	01 ff ff 	. . . 
	rst 38h			;b594	ff 	. 
	rst 38h			;b595	ff 	. 
	ld (bc),a			;b596	02 	. 
	inc b			;b597	04 	. 
	ex af,af'			;b598	08 	. 
	rst 38h			;b599	ff 	. 
	jr nz,$+1		;b59a	20 ff 	  . 
	rst 38h			;b59c	ff 	. 
	ld bc,lff02h		;b59d	01 02 ff 	. . . 
	ld (bc),a			;b5a0	02 	. 
	ld bc,lffffh		;b5a1	01 ff ff 	. . . 
	rst 38h			;b5a4	ff 	. 
	rst 38h			;b5a5	ff 	. 
	ld bc,00402h		;b5a6	01 02 04 	. . . 
	ex af,af'			;b5a9	08 	. 
	rst 38h			;b5aa	ff 	. 
lb5abh:
	jr nz,$+1		;b5ab	20 ff 	  . 
	rst 38h			;b5ad	ff 	. 
	ld bc,00102h		;b5ae	01 02 01 	. . . 
	rst 38h			;b5b1	ff 	. 
	rst 38h			;b5b2	ff 	. 
	rst 38h			;b5b3	ff 	. 
	rst 38h			;b5b4	ff 	. 
	rst 38h			;b5b5	ff 	. 
	ld bc,lffffh		;b5b6	01 ff ff 	. . . 
	rst 38h			;b5b9	ff 	. 
	rst 38h			;b5ba	ff 	. 
	jr nz,$+1		;b5bb	20 ff 	  . 
	rst 38h			;b5bd	ff 	. 
	ld bc,00102h		;b5be	01 02 01 	. . . 
	rst 38h			;b5c1	ff 	. 
	rst 38h			;b5c2	ff 	. 
	djnz $+1		;b5c3	10 ff 	. . 
	rst 38h			;b5c5	ff 	. 
	rst 38h			;b5c6	ff 	. 
	ld bc,00402h		;b5c7	01 02 04 	. . . 
	rst 38h			;b5ca	ff 	. 
	djnz $+34		;b5cb	10 20 	.   
	rst 38h			;b5cd	ff 	. 
	rst 38h			;b5ce	ff 	. 
	ld bc,lffffh		;b5cf	01 ff ff 	. . . 
	rst 38h			;b5d2	ff 	. 
	rst 38h			;b5d3	ff 	. 
	rst 38h			;b5d4	ff 	. 
	rst 38h			;b5d5	ff 	. 
	rst 38h			;b5d6	ff 	. 
	rst 38h			;b5d7	ff 	. 
	rst 38h			;b5d8	ff 	. 
	rst 38h			;b5d9	ff 	. 
	rst 38h			;b5da	ff 	. 
	rst 38h			;b5db	ff 	. 
	jr nz,$+1		;b5dc	20 ff 	  . 
	rst 38h			;b5de	ff 	. 
	ld bc,lffffh		;b5df	01 ff ff 	. . . 
	rst 38h			;b5e2	ff 	. 
	ex af,af'			;b5e3	08 	. 
	rst 38h			;b5e4	ff 	. 
	rst 38h			;b5e5	ff 	. 
	rst 38h			;b5e6	ff 	. 
	rst 38h			;b5e7	ff 	. 
	ld bc,lff02h		;b5e8	01 02 ff 	. . . 
	ex af,af'			;b5eb	08 	. 
	djnz $+34		;b5ec	10 20 	.   
	rst 38h			;b5ee	ff 	. 
	rst 38h			;b5ef	ff 	. 
	rst 38h			;b5f0	ff 	. 
	rst 38h			;b5f1	ff 	. 
	rst 38h			;b5f2	ff 	. 
	rst 38h			;b5f3	ff 	. 
	rst 38h			;b5f4	ff 	. 
	rst 38h			;b5f5	ff 	. 
	rst 38h			;b5f6	ff 	. 
	rst 38h			;b5f7	ff 	. 
	rst 38h			;b5f8	ff 	. 
	rst 38h			;b5f9	ff 	. 
	rst 38h			;b5fa	ff 	. 
	rst 38h			;b5fb	ff 	. 
	rst 38h			;b5fc	ff 	. 
	rst 38h			;b5fd	ff 	. 
	rst 38h			;b5fe	ff 	. 
	rst 38h			;b5ff	ff 	. 
lb600h:
	rst 38h			;b600	ff 	. 
	rst 38h			;b601	ff 	. 
	rst 38h			;b602	ff 	. 
	inc b			;b603	04 	. 
	ld (bc),a			;b604	02 	. 
	rst 38h			;b605	ff 	. 
	rst 38h			;b606	ff 	. 
	jr nz,$+1		;b607	20 ff 	  . 
	ld bc,004ffh		;b609	01 ff 04 	. . . 
	ex af,af'			;b60c	08 	. 
	djnz $+1		;b60d	10 ff 	. . 
	rst 38h			;b60f	ff 	. 
	rst 38h			;b610	ff 	. 
	rst 38h			;b611	ff 	. 
	rst 38h			;b612	ff 	. 
	rst 38h			;b613	ff 	. 
	ld bc,lffffh		;b614	01 ff ff 	. . . 
	rst 38h			;b617	ff 	. 
	rst 38h			;b618	ff 	. 
	rst 38h			;b619	ff 	. 
	rst 38h			;b61a	ff 	. 
	rst 38h			;b61b	ff 	. 
	ld bc,lffffh		;b61c	01 ff ff 	. . . 
	rst 38h			;b61f	ff 	. 
	rst 38h			;b620	ff 	. 
	rst 38h			;b621	ff 	. 
	rst 38h			;b622	ff 	. 
	ld (bc),a			;b623	02 	. 
	ld bc,lffffh		;b624	01 ff ff 	. . . 
	djnz $+1		;b627	10 ff 	. . 
	rst 38h			;b629	ff 	. 
	rst 38h			;b62a	ff 	. 
	ld (bc),a			;b62b	02 	. 
	inc b			;b62c	04 	. 
	ex af,af'			;b62d	08 	. 
	rst 38h			;b62e	ff 	. 
	rst 38h			;b62f	ff 	. 
	rst 38h			;b630	ff 	. 
	rst 38h			;b631	ff 	. 
	rst 38h			;b632	ff 	. 
	rst 38h			;b633	ff 	. 
	rst 38h			;b634	ff 	. 
	rst 38h			;b635	ff 	. 
	rst 38h			;b636	ff 	. 
	rst 38h			;b637	ff 	. 
	rst 38h			;b638	ff 	. 
	rst 38h			;b639	ff 	. 
	rst 38h			;b63a	ff 	. 
	rst 38h			;b63b	ff 	. 
	rst 38h			;b63c	ff 	. 
	rst 38h			;b63d	ff 	. 
	rst 38h			;b63e	ff 	. 
	rst 38h			;b63f	ff 	. 
	rst 38h			;b640	ff 	. 
	rst 38h			;b641	ff 	. 
	rst 38h			;b642	ff 	. 
	ld bc,lffffh		;b643	01 ff ff 	. . . 
	rst 38h			;b646	ff 	. 
	ex af,af'			;b647	08 	. 
	rst 38h			;b648	ff 	. 
	rst 38h			;b649	ff 	. 
	rst 38h			;b64a	ff 	. 
	ld bc,00408h		;b64b	01 08 04 	. . . 
	rst 38h			;b64e	ff 	. 
	rst 38h			;b64f	ff 	. 
	jr nz,$+1		;b650	20 ff 	  . 
	rst 38h			;b652	ff 	. 
	rst 38h			;b653	ff 	. 
	rst 38h			;b654	ff 	. 
	rst 38h			;b655	ff 	. 
	rst 38h			;b656	ff 	. 
	rst 38h			;b657	ff 	. 
	rst 38h			;b658	ff 	. 
	rst 38h			;b659	ff 	. 
	rst 38h			;b65a	ff 	. 
	rst 38h			;b65b	ff 	. 
	rst 38h			;b65c	ff 	. 
	rst 38h			;b65d	ff 	. 
	rst 38h			;b65e	ff 	. 
	rst 38h			;b65f	ff 	. 
	rst 38h			;b660	ff 	. 
	rst 38h			;b661	ff 	. 
	rst 38h			;b662	ff 	. 
	rst 38h			;b663	ff 	. 
	rst 38h			;b664	ff 	. 
	rst 38h			;b665	ff 	. 
	rst 38h			;b666	ff 	. 
	inc b			;b667	04 	. 
	rst 38h			;b668	ff 	. 
	rst 38h			;b669	ff 	. 
	rst 38h			;b66a	ff 	. 
	rst 38h			;b66b	ff 	. 
	inc b			;b66c	04 	. 
	ld (bc),a			;b66d	02 	. 
	rst 38h			;b66e	ff 	. 
	rst 38h			;b66f	ff 	. 
	djnz $+1		;b670	10 ff 	. . 
	rst 38h			;b672	ff 	. 
	rst 38h			;b673	ff 	. 
	rst 38h			;b674	ff 	. 
	rst 38h			;b675	ff 	. 
	rst 38h			;b676	ff 	. 
	rst 38h			;b677	ff 	. 
	rst 38h			;b678	ff 	. 
	rst 38h			;b679	ff 	. 
	rst 38h			;b67a	ff 	. 
	rst 38h			;b67b	ff 	. 
	rst 38h			;b67c	ff 	. 
	rst 38h			;b67d	ff 	. 
	rst 38h			;b67e	ff 	. 
	rst 38h			;b67f	ff 	. 
	rst 38h			;b680	ff 	. 
	rst 38h			;b681	ff 	. 
	jr nz,$+1		;b682	20 ff 	  . 
	rst 38h			;b684	ff 	. 
	rst 38h			;b685	ff 	. 
	rst 38h			;b686	ff 	. 
	ld (bc),a			;b687	02 	. 
	rst 38h			;b688	ff 	. 
	rst 38h			;b689	ff 	. 
	rst 38h			;b68a	ff 	. 
	inc b			;b68b	04 	. 
	ld (bc),a			;b68c	02 	. 
	ld bc,lffffh		;b68d	01 ff ff 	. . . 
	ex af,af'			;b690	08 	. 
	ex af,af'			;b691	08 	. 
	rst 38h			;b692	ff 	. 
	rst 38h			;b693	ff 	. 
	rst 38h			;b694	ff 	. 
	rst 38h			;b695	ff 	. 
	ld bc,lff01h		;b696	01 01 ff 	. . . 
	rst 38h			;b699	ff 	. 
	rst 38h			;b69a	ff 	. 
	rst 38h			;b69b	ff 	. 
	rst 38h			;b69c	ff 	. 
	rst 38h			;b69d	ff 	. 
	rst 38h			;b69e	ff 	. 
	rst 38h			;b69f	ff 	. 
	ex af,af'			;b6a0	08 	. 
	ex af,af'			;b6a1	08 	. 
	djnz $+1		;b6a2	10 ff 	. . 
	rst 38h			;b6a4	ff 	. 
	rst 38h			;b6a5	ff 	. 
	ld bc,00101h		;b6a6	01 01 01 	. . . 
	rst 38h			;b6a9	ff 	. 
	inc b			;b6aa	04 	. 
	ld (bc),a			;b6ab	02 	. 
	ld bc,lffffh		;b6ac	01 ff ff 	. . . 
	rst 38h			;b6af	ff 	. 
	ex af,af'			;b6b0	08 	. 
	rst 38h			;b6b1	ff 	. 
	ex af,af'			;b6b2	08 	. 
	jr nz,$+1		;b6b3	20 ff 	  . 
	rst 38h			;b6b5	ff 	. 
	ld bc,lff01h		;b6b6	01 01 ff 	. . . 
	rst 38h			;b6b9	ff 	. 
	rst 38h			;b6ba	ff 	. 
	rst 38h			;b6bb	ff 	. 
	rst 38h			;b6bc	ff 	. 
	rst 38h			;b6bd	ff 	. 
	rst 38h			;b6be	ff 	. 
	rst 38h			;b6bf	ff 	. 
	rst 38h			;b6c0	ff 	. 
	rst 38h			;b6c1	ff 	. 
	ex af,af'			;b6c2	08 	. 
	ex af,af'			;b6c3	08 	. 
	rst 38h			;b6c4	ff 	. 
	rst 38h			;b6c5	ff 	. 
	rst 38h			;b6c6	ff 	. 
	ld bc,004ffh		;b6c7	01 ff 04 	. . . 
	ld (bc),a			;b6ca	02 	. 
	ld bc,lffffh		;b6cb	01 ff ff 	. . . 
	rst 38h			;b6ce	ff 	. 
	rst 38h			;b6cf	ff 	. 
	ld (bc),a			;b6d0	02 	. 
	rst 38h			;b6d1	ff 	. 
	ex af,af'			;b6d2	08 	. 
	djnz $+1		;b6d3	10 ff 	. . 
	rst 38h			;b6d5	ff 	. 
	rst 38h			;b6d6	ff 	. 
	rst 38h			;b6d7	ff 	. 
	rst 38h			;b6d8	ff 	. 
	rst 38h			;b6d9	ff 	. 
	rst 38h			;b6da	ff 	. 
	rst 38h			;b6db	ff 	. 
	rst 38h			;b6dc	ff 	. 
	rst 38h			;b6dd	ff 	. 
	rst 38h			;b6de	ff 	. 
	rst 38h			;b6df	ff 	. 
	rst 38h			;b6e0	ff 	. 
	rst 38h			;b6e1	ff 	. 
	ex af,af'			;b6e2	08 	. 
	rst 38h			;b6e3	ff 	. 
	rst 38h			;b6e4	ff 	. 
	jr nz,$+1		;b6e5	20 ff 	  . 
	rst 38h			;b6e7	ff 	. 
	rst 38h			;b6e8	ff 	. 
	ld (bc),a			;b6e9	02 	. 
	ld bc,lffffh		;b6ea	01 ff ff 	. . . 
	rst 38h			;b6ed	ff 	. 
	rst 38h			;b6ee	ff 	. 
	rst 38h			;b6ef	ff 	. 
	ld bc,008ffh		;b6f0	01 ff 08 	. . . 
	ex af,af'			;b6f3	08 	. 
	ex af,af'			;b6f4	08 	. 
	rst 38h			;b6f5	ff 	. 
	rst 38h			;b6f6	ff 	. 
	rst 38h			;b6f7	ff 	. 
	rst 38h			;b6f8	ff 	. 
	rst 38h			;b6f9	ff 	. 
	rst 38h			;b6fa	ff 	. 
	rst 38h			;b6fb	ff 	. 
	rst 38h			;b6fc	ff 	. 
	rst 38h			;b6fd	ff 	. 
	rst 38h			;b6fe	ff 	. 
lb6ffh:
	ld b,b			;b6ff	40 	@ 
	rst 38h			;b700	ff 	. 
	ld bc,l80ffh		;b701	01 ff 80 	. . . 
	cp 002h		;b704	fe 02 	. . 
	ld a,a			;b706	7f 	 
	ld b,b			;b707	40 	@ 
	cp 002h		;b708	fe 02 	. . 
	ld a,a			;b70a	7f 	 
	ld b,b			;b70b	40 	@ 
	rst 38h			;b70c	ff 	. 
	ld bc,l80ffh		;b70d	01 ff 80 	. . . 
	rst 38h			;b710	ff 	. 
	inc bc			;b711	03 	. 
	rst 38h			;b712	ff 	. 
	ret nz			;b713	c0 	. 
	rst 38h			;b714	ff 	. 
	rlca			;b715	07 	. 
	rst 38h			;b716	ff 	. 
	ret nz			;b717	c0 	. 
	rst 38h			;b718	ff 	. 
	rlca			;b719	07 	. 
	rst 38h			;b71a	ff 	. 
	ret nz			;b71b	c0 	. 
	cp 004h		;b71c	fe 04 	. . 
	ccf			;b71e	3f 	? 
	nop			;b71f	00 	. 
	rst 38h			;b720	ff 	. 
	rlca			;b721	07 	. 
	rst 38h			;b722	ff 	. 
	ret nz			;b723	c0 	. 
	rst 38h			;b724	ff 	. 
	rlca			;b725	07 	. 
	rst 38h			;b726	ff 	. 
	ret nz			;b727	c0 	. 
	rst 38h			;b728	ff 	. 
	ld bc,lc0ffh		;b729	01 ff c0 	. . . 
	rst 38h			;b72c	ff 	. 
	ld bc,l80ffh		;b72d	01 ff 80 	. . . 
	rst 38h			;b730	ff 	. 
	inc bc			;b731	03 	. 
	rst 38h			;b732	ff 	. 
	add a,b			;b733	80 	. 
	rst 38h			;b734	ff 	. 
	inc bc			;b735	03 	. 
	rst 38h			;b736	ff 	. 
	add a,b			;b737	80 	. 
	rst 38h			;b738	ff 	. 
	ld bc,lc0ffh		;b739	01 ff c0 	. . . 
	rst 38h			;b73c	ff 	. 
	nop			;b73d	00 	. 
	rst 38h			;b73e	ff 	. 
	nop			;b73f	00 	. 
	rst 38h			;b740	ff 	. 
	ld bc,l80ffh		;b741	01 ff 80 	. . . 
	rst 38h			;b744	ff 	. 
	inc bc			;b745	03 	. 
	rst 38h			;b746	ff 	. 
	ret nz			;b747	c0 	. 
	rst 38h			;b748	ff 	. 
	inc bc			;b749	03 	. 
	rst 38h			;b74a	ff 	. 
	ret nz			;b74b	c0 	. 
	rst 38h			;b74c	ff 	. 
	ld bc,l80ffh		;b74d	01 ff 80 	. . . 
	rst 38h			;b750	ff 	. 
	inc bc			;b751	03 	. 
	rst 38h			;b752	ff 	. 
	ret nz			;b753	c0 	. 
	rst 38h			;b754	ff 	. 
	rlca			;b755	07 	. 
	rst 38h			;b756	ff 	. 
	ret nz			;b757	c0 	. 
	rst 38h			;b758	ff 	. 
	rlca			;b759	07 	. 
	rst 38h			;b75a	ff 	. 
	ret nz			;b75b	c0 	. 
	cp 004h		;b75c	fe 04 	. . 
	ccf			;b75e	3f 	? 
	nop			;b75f	00 	. 
	rst 38h			;b760	ff 	. 
	rlca			;b761	07 	. 
	rst 38h			;b762	ff 	. 
	ret nz			;b763	c0 	. 
	rst 38h			;b764	ff 	. 
	rlca			;b765	07 	. 
	rst 38h			;b766	ff 	. 
	ret nz			;b767	c0 	. 
	rst 38h			;b768	ff 	. 
	inc bc			;b769	03 	. 
	rst 38h			;b76a	ff 	. 
	ret nz			;b76b	c0 	. 
	rst 38h			;b76c	ff 	. 
	ld bc,l80ffh		;b76d	01 ff 80 	. . . 
	rst 38h			;b770	ff 	. 
	inc bc			;b771	03 	. 
	rst 38h			;b772	ff 	. 
	add a,b			;b773	80 	. 
	rst 38h			;b774	ff 	. 
	inc bc			;b775	03 	. 
	rst 38h			;b776	ff 	. 
	ret nz			;b777	c0 	. 
	rst 38h			;b778	ff 	. 
	inc bc			;b779	03 	. 
	rst 38h			;b77a	ff 	. 
	add a,b			;b77b	80 	. 
	rst 38h			;b77c	ff 	. 
	nop			;b77d	00 	. 
	rst 38h			;b77e	ff 	. 
	nop			;b77f	00 	. 
	rst 38h			;b780	ff 	. 
	ld bc,l80ffh		;b781	01 ff 80 	. . . 
	rst 38h			;b784	ff 	. 
	inc bc			;b785	03 	. 
	rst 38h			;b786	ff 	. 
	ret nz			;b787	c0 	. 
	rst 38h			;b788	ff 	. 
	inc bc			;b789	03 	. 
	rst 38h			;b78a	ff 	. 
	ret nz			;b78b	c0 	. 
	rst 38h			;b78c	ff 	. 
	ld bc,l80ffh		;b78d	01 ff 80 	. . . 
	rst 38h			;b790	ff 	. 
	inc bc			;b791	03 	. 
	rst 38h			;b792	ff 	. 
	ret po			;b793	e0 	. 
	rst 38h			;b794	ff 	. 
	inc bc			;b795	03 	. 
	rst 38h			;b796	ff 	. 
	ret po			;b797	e0 	. 
	rst 38h			;b798	ff 	. 
	inc bc			;b799	03 	. 
	rst 38h			;b79a	ff 	. 
	ret po			;b79b	e0 	. 
	call m,sub_7f00h		;b79c	fc 00 7f 	. .  
	jr nz,$+1		;b79f	20 ff 	  . 
	inc bc			;b7a1	03 	. 
	rst 38h			;b7a2	ff 	. 
	and b			;b7a3	a0 	. 
	rst 38h			;b7a4	ff 	. 
	inc bc			;b7a5	03 	. 
	rst 38h			;b7a6	ff 	. 
	ret po			;b7a7	e0 	. 
	rst 38h			;b7a8	ff 	. 
	ld bc,lc0ffh		;b7a9	01 ff c0 	. . . 
	rst 38h			;b7ac	ff 	. 
	ld bc,l80ffh		;b7ad	01 ff 80 	. . . 
	rst 38h			;b7b0	ff 	. 
	ld bc,lc0ffh		;b7b1	01 ff c0 	. . . 
	rst 38h			;b7b4	ff 	. 
	inc bc			;b7b5	03 	. 
	rst 38h			;b7b6	ff 	. 
	ret nz			;b7b7	c0 	. 
	rst 38h			;b7b8	ff 	. 
	ld bc,lc0ffh		;b7b9	01 ff c0 	. . . 
	rst 38h			;b7bc	ff 	. 
	nop			;b7bd	00 	. 
	rst 38h			;b7be	ff 	. 
	nop			;b7bf	00 	. 
	rst 38h			;b7c0	ff 	. 
	ld bc,l80ffh		;b7c1	01 ff 80 	. . . 
	cp 002h		;b7c4	fe 02 	. . 
	ld a,a			;b7c6	7f 	 
	ld b,b			;b7c7	40 	@ 
	cp 002h		;b7c8	fe 02 	. . 
	ld a,a			;b7ca	7f 	 
	ld b,b			;b7cb	40 	@ 
	rst 38h			;b7cc	ff 	. 
	ld bc,l80ffh		;b7cd	01 ff 80 	. . . 
	rst 38h			;b7d0	ff 	. 
	inc bc			;b7d1	03 	. 
	rst 38h			;b7d2	ff 	. 
	ret po			;b7d3	e0 	. 
	rst 38h			;b7d4	ff 	. 
	inc bc			;b7d5	03 	. 
	rst 38h			;b7d6	ff 	. 
	ret po			;b7d7	e0 	. 
	rst 38h			;b7d8	ff 	. 
	inc bc			;b7d9	03 	. 
	rst 38h			;b7da	ff 	. 
	ret po			;b7db	e0 	. 
	call m,sub_7f00h		;b7dc	fc 00 7f 	. .  
	jr nz,$+1		;b7df	20 ff 	  . 
	inc bc			;b7e1	03 	. 
	rst 38h			;b7e2	ff 	. 
	ret po			;b7e3	e0 	. 
	rst 38h			;b7e4	ff 	. 
	inc bc			;b7e5	03 	. 
	rst 38h			;b7e6	ff 	. 
	ret po			;b7e7	e0 	. 
	rst 38h			;b7e8	ff 	. 
	inc bc			;b7e9	03 	. 
	rst 38h			;b7ea	ff 	. 
	add a,b			;b7eb	80 	. 
	rst 38h			;b7ec	ff 	. 
	ld bc,l80ffh		;b7ed	01 ff 80 	. . . 
	rst 38h			;b7f0	ff 	. 
	ld bc,lc0ffh		;b7f1	01 ff c0 	. . . 
	rst 38h			;b7f4	ff 	. 
	ld bc,lc0ffh		;b7f5	01 ff c0 	. . . 
	rst 38h			;b7f8	ff 	. 
	inc bc			;b7f9	03 	. 
	rst 38h			;b7fa	ff 	. 
	add a,b			;b7fb	80 	. 
	rst 38h			;b7fc	ff 	. 
	nop			;b7fd	00 	. 
	rst 38h			;b7fe	ff 	. 
	nop			;b7ff	00 	. 
lb800h:
	rst 38h			;b800	ff 	. 
	ld bc,l80ffh		;b801	01 ff 80 	. . . 
	cp 002h		;b804	fe 02 	. . 
	ld a,a			;b806	7f 	 
	ld b,b			;b807	40 	@ 
	cp 002h		;b808	fe 02 	. . 
	ld a,a			;b80a	7f 	 
	ld b,b			;b80b	40 	@ 
	rst 38h			;b80c	ff 	. 
	ld bc,l80ffh		;b80d	01 ff 80 	. . . 
	rst 38h			;b810	ff 	. 
	rlca			;b811	07 	. 
	rst 38h			;b812	ff 	. 
	ret po			;b813	e0 	. 
	rst 38h			;b814	ff 	. 
	rrca			;b815	0f 	. 
	rst 38h			;b816	ff 	. 
	ret p			;b817	f0 	. 
	rst 38h			;b818	ff 	. 
	dec de			;b819	1b 	. 
	rst 38h			;b81a	ff 	. 
	ret c			;b81b	d8 	. 
	call m,03f10h		;b81c	fc 10 3f 	. . ? 
	ex af,af'			;b81f	08 	. 
	rst 38h			;b820	ff 	. 
	inc sp			;b821	33 	3 
	rst 38h			;b822	ff 	. 
	ret z			;b823	c8 	. 
	rst 38h			;b824	ff 	. 
	inc bc			;b825	03 	. 
	rst 38h			;b826	ff 	. 
	ret nz			;b827	c0 	. 
	rst 38h			;b828	ff 	. 
	rlca			;b829	07 	. 
	rst 38h			;b82a	ff 	. 
	ret nz			;b82b	c0 	. 
	rst 38h			;b82c	ff 	. 
	ld e,0ffh		;b82d	1e ff 	. . 
	ret nz			;b82f	c0 	. 
	rst 38h			;b830	ff 	. 
	djnz $+1		;b831	10 ff 	. . 
	ld b,b			;b833	40 	@ 
	rst 38h			;b834	ff 	. 
	jr $+1		;b835	18 ff 	. . 
	ld (hl),b			;b837	70 	p 
	rst 38h			;b838	ff 	. 
	nop			;b839	00 	. 
	rst 38h			;b83a	ff 	. 
	ld h,b			;b83b	60 	` 
	rst 38h			;b83c	ff 	. 
	nop			;b83d	00 	. 
	rst 38h			;b83e	ff 	. 
	nop			;b83f	00 	. 
	rst 38h			;b840	ff 	. 
	ld bc,l80ffh		;b841	01 ff 80 	. . . 
	rst 38h			;b844	ff 	. 
	inc bc			;b845	03 	. 
	rst 38h			;b846	ff 	. 
	ret nz			;b847	c0 	. 
	rst 38h			;b848	ff 	. 
	inc bc			;b849	03 	. 
	rst 38h			;b84a	ff 	. 
	ret nz			;b84b	c0 	. 
	rst 38h			;b84c	ff 	. 
	ld bc,l80ffh		;b84d	01 ff 80 	. . . 
	rst 38h			;b850	ff 	. 
	rlca			;b851	07 	. 
	rst 38h			;b852	ff 	. 
	ret po			;b853	e0 	. 
	rst 38h			;b854	ff 	. 
	rrca			;b855	0f 	. 
	rst 38h			;b856	ff 	. 
	ret p			;b857	f0 	. 
	rst 38h			;b858	ff 	. 
	dec de			;b859	1b 	. 
	rst 38h			;b85a	ff 	. 
	ret nc			;b85b	d0 	. 
	call m,03f10h		;b85c	fc 10 3f 	. . ? 
	jr $+1		;b85f	18 ff 	. . 
	inc de			;b861	13 	. 
	rst 38h			;b862	ff 	. 
	call z,007ffh		;b863	cc ff 07 	. . . 
	rst 38h			;b866	ff 	. 
	ret po			;b867	e0 	. 
	rst 38h			;b868	ff 	. 
	rlca			;b869	07 	. 
	rst 38h			;b86a	ff 	. 
	ld h,b			;b86b	60 	` 
	rst 38h			;b86c	ff 	. 
	inc c			;b86d	0c 	. 
	rst 38h			;b86e	ff 	. 
	jr nc,$+1		;b86f	30 ff 	0 . 
	jr $+1		;b871	18 ff 	. . 
	inc e			;b873	1c 	. 
	rst 38h			;b874	ff 	. 
	jr $+1		;b875	18 ff 	. . 
	jr $+1		;b877	18 ff 	. . 
	inc c			;b879	0c 	. 
	rst 38h			;b87a	ff 	. 
	nop			;b87b	00 	. 
	rst 38h			;b87c	ff 	. 
	nop			;b87d	00 	. 
	rst 38h			;b87e	ff 	. 
	nop			;b87f	00 	. 
	rst 38h			;b880	ff 	. 
	ld bc,l80ffh		;b881	01 ff 80 	. . . 
	rst 38h			;b884	ff 	. 
	inc bc			;b885	03 	. 
	rst 38h			;b886	ff 	. 
	ret nz			;b887	c0 	. 
	rst 38h			;b888	ff 	. 
	inc bc			;b889	03 	. 
	rst 38h			;b88a	ff 	. 
	ret nz			;b88b	c0 	. 
	rst 38h			;b88c	ff 	. 
	ld bc,l80ffh		;b88d	01 ff 80 	. . . 
	rst 38h			;b890	ff 	. 
	rlca			;b891	07 	. 
	rst 38h			;b892	ff 	. 
	ret po			;b893	e0 	. 
	rst 38h			;b894	ff 	. 
	rrca			;b895	0f 	. 
	rst 38h			;b896	ff 	. 
	ret m			;b897	f8 	. 
	rst 38h			;b898	ff 	. 
	dec bc			;b899	0b 	. 
	rst 38h			;b89a	ff 	. 
	call z,018fch		;b89b	cc fc 18 	. . . 
	ccf			;b89e	3f 	? 
	inc b			;b89f	04 	. 
	rst 38h			;b8a0	ff 	. 
	ld sp,lc0ffh		;b8a1	31 ff c0 	1 . . 
	rst 38h			;b8a4	ff 	. 
	inc bc			;b8a5	03 	. 
	rst 38h			;b8a6	ff 	. 
	ret nz			;b8a7	c0 	. 
	rst 38h			;b8a8	ff 	. 
	rla			;b8a9	17 	. 
	rst 38h			;b8aa	ff 	. 
	ret po			;b8ab	e0 	. 
	rst 38h			;b8ac	ff 	. 
	ld e,0ffh		;b8ad	1e ff 	. . 
	ret po			;b8af	e0 	. 
	rst 38h			;b8b0	ff 	. 
	jr $+1		;b8b1	18 ff 	. . 
	ld (hl),b			;b8b3	70 	p 
	rst 38h			;b8b4	ff 	. 
	nop			;b8b5	00 	. 
	rst 38h			;b8b6	ff 	. 
	jr $+1		;b8b7	18 ff 	. . 
	nop			;b8b9	00 	. 
	rst 38h			;b8ba	ff 	. 
	jr c,$+1		;b8bb	38 ff 	8 . 
	nop			;b8bd	00 	. 
	rst 38h			;b8be	ff 	. 
	nop			;b8bf	00 	. 
	rst 38h			;b8c0	ff 	. 
	ld bc,l80ffh		;b8c1	01 ff 80 	. . . 
	cp 002h		;b8c4	fe 02 	. . 
	ld a,a			;b8c6	7f 	 
	ld b,b			;b8c7	40 	@ 
	cp 002h		;b8c8	fe 02 	. . 
	ld a,a			;b8ca	7f 	 
	ld b,b			;b8cb	40 	@ 
	rst 38h			;b8cc	ff 	. 
	ld bc,l80ffh		;b8cd	01 ff 80 	. . . 
	rst 38h			;b8d0	ff 	. 
	rlca			;b8d1	07 	. 
	rst 38h			;b8d2	ff 	. 
	ret po			;b8d3	e0 	. 
	rst 38h			;b8d4	ff 	. 
	rrca			;b8d5	0f 	. 
	rst 38h			;b8d6	ff 	. 
	ret p			;b8d7	f0 	. 
	rst 38h			;b8d8	ff 	. 
	dec bc			;b8d9	0b 	. 
	rst 38h			;b8da	ff 	. 
	ret c			;b8db	d8 	. 
	call m,03f18h		;b8dc	fc 18 3f 	. . ? 
	ex af,af'			;b8df	08 	. 
	rst 38h			;b8e0	ff 	. 
	inc bc			;b8e1	03 	. 
	rst 38h			;b8e2	ff 	. 
	ret z			;b8e3	c8 	. 
	rst 38h			;b8e4	ff 	. 
	inc bc			;b8e5	03 	. 
	rst 38h			;b8e6	ff 	. 
	ret po			;b8e7	e0 	. 
	rst 38h			;b8e8	ff 	. 
	inc bc			;b8e9	03 	. 
	rst 38h			;b8ea	ff 	. 
	ret po			;b8eb	e0 	. 
	rst 38h			;b8ec	ff 	. 
	inc bc			;b8ed	03 	. 
	rst 38h			;b8ee	ff 	. 
	ld a,h			;b8ef	7c 	| 
	rst 38h			;b8f0	ff 	. 
	ld (bc),a			;b8f1	02 	. 
	rst 38h			;b8f2	ff 	. 
	inc c			;b8f3	0c 	. 
	rst 38h			;b8f4	ff 	. 
	ld c,0ffh		;b8f5	0e ff 	. . 
	ex af,af'			;b8f7	08 	. 
	rst 38h			;b8f8	ff 	. 
	ld b,0ffh		;b8f9	06 ff 	. . 
	nop			;b8fb	00 	. 
	rst 38h			;b8fc	ff 	. 
	nop			;b8fd	00 	. 
	rst 38h			;b8fe	ff 	. 
lb8ffh:
	nop			;b8ff	00 	. 
	rst 38h			;b900	ff 	. 
	nop			;b901	00 	. 
	rst 38h			;b902	ff 	. 
	nop			;b903	00 	. 
	rst 38h			;b904	ff 	. 
	nop			;b905	00 	. 
	rst 38h			;b906	ff 	. 
	nop			;b907	00 	. 
	rst 38h			;b908	ff 	. 
	ld bc,l80ffh		;b909	01 ff 80 	. . . 
	cp 002h		;b90c	fe 02 	. . 
	ld a,a			;b90e	7f 	 
	ld b,b			;b90f	40 	@ 
	cp 002h		;b910	fe 02 	. . 
	ld a,a			;b912	7f 	 
	ld b,b			;b913	40 	@ 
	rst 38h			;b914	ff 	. 
	ld de,l8cffh		;b915	11 ff 8c 	. . . 
	rst 38h			;b918	ff 	. 
	rra			;b919	1f 	. 
	rst 38h			;b91a	ff 	. 
	call m,01fffh		;b91b	fc ff 1f 	. . . 
	rst 38h			;b91e	ff 	. 
	ret po			;b91f	e0 	. 
	rst 38h			;b920	ff 	. 
	inc bc			;b921	03 	. 
	rst 38h			;b922	ff 	. 
	ret nz			;b923	c0 	. 
	call m,03f00h		;b924	fc 00 3f 	. . ? 
	nop			;b927	00 	. 
	rst 38h			;b928	ff 	. 
	inc bc			;b929	03 	. 
	rst 38h			;b92a	ff 	. 
	ret po			;b92b	e0 	. 
	rst 38h			;b92c	ff 	. 
	rlca			;b92d	07 	. 
	rst 38h			;b92e	ff 	. 
	ret p			;b92f	f0 	. 
	rst 38h			;b930	ff 	. 
	rlca			;b931	07 	. 
	rst 38h			;b932	ff 	. 
	ret p			;b933	f0 	. 
	rst 38h			;b934	ff 	. 
	ld b,0ffh		;b935	06 ff 	. . 
	ret p			;b937	f0 	. 
	rst 38h			;b938	ff 	. 
	ld b,0ffh		;b939	06 ff 	. . 
	nop			;b93b	00 	. 
	rst 38h			;b93c	ff 	. 
	nop			;b93d	00 	. 
	rst 38h			;b93e	ff 	. 
	nop			;b93f	00 	. 
	rst 38h			;b940	ff 	. 
	nop			;b941	00 	. 
	rst 38h			;b942	ff 	. 
	nop			;b943	00 	. 
	rst 38h			;b944	ff 	. 
	nop			;b945	00 	. 
	rst 38h			;b946	ff 	. 
	nop			;b947	00 	. 
	rst 38h			;b948	ff 	. 
	ld bc,l80ffh		;b949	01 ff 80 	. . . 
	rst 38h			;b94c	ff 	. 
	inc bc			;b94d	03 	. 
	rst 38h			;b94e	ff 	. 
	ret nz			;b94f	c0 	. 
	rst 38h			;b950	ff 	. 
	inc bc			;b951	03 	. 
	rst 38h			;b952	ff 	. 
	ret nz			;b953	c0 	. 
	rst 38h			;b954	ff 	. 
	ld sp,l86ffh		;b955	31 ff 86 	1 . . 
	rst 38h			;b958	ff 	. 
	ccf			;b959	3f 	? 
	rst 38h			;b95a	ff 	. 
	cp 0ffh		;b95b	fe ff 	. . 
	rrca			;b95d	0f 	. 
	rst 38h			;b95e	ff 	. 
	ret m			;b95f	f8 	. 
	rst 38h			;b960	ff 	. 
	inc bc			;b961	03 	. 
	rst 38h			;b962	ff 	. 
	ret nz			;b963	c0 	. 
	call m,03f00h		;b964	fc 00 3f 	. . ? 
	jr nc,$+1		;b967	30 ff 	0 . 
	inc bc			;b969	03 	. 
	rst 38h			;b96a	ff 	. 
	ret p			;b96b	f0 	. 
	rst 38h			;b96c	ff 	. 
	rlca			;b96d	07 	. 
	rst 38h			;b96e	ff 	. 
	ret p			;b96f	f0 	. 
	rst 38h			;b970	ff 	. 
	rlca			;b971	07 	. 
	rst 38h			;b972	ff 	. 
	ld h,b			;b973	60 	` 
	rst 38h			;b974	ff 	. 
	ld b,0ffh		;b975	06 ff 	. . 
	ret po			;b977	e0 	. 
	rst 38h			;b978	ff 	. 
	nop			;b979	00 	. 
	rst 38h			;b97a	ff 	. 
	ret nz			;b97b	c0 	. 
	rst 38h			;b97c	ff 	. 
	nop			;b97d	00 	. 
	rst 38h			;b97e	ff 	. 
	nop			;b97f	00 	. 
	rst 38h			;b980	ff 	. 
	nop			;b981	00 	. 
	rst 38h			;b982	ff 	. 
	nop			;b983	00 	. 
	rst 38h			;b984	ff 	. 
	nop			;b985	00 	. 
	rst 38h			;b986	ff 	. 
	nop			;b987	00 	. 
	rst 38h			;b988	ff 	. 
	ld bc,l80ffh		;b989	01 ff 80 	. . . 
	rst 38h			;b98c	ff 	. 
	inc bc			;b98d	03 	. 
	rst 38h			;b98e	ff 	. 
	ret nz			;b98f	c0 	. 
	rst 38h			;b990	ff 	. 
	inc bc			;b991	03 	. 
	rst 38h			;b992	ff 	. 
	ret nz			;b993	c0 	. 
	rst 38h			;b994	ff 	. 
	ld sp,l8cffh		;b995	31 ff 8c 	1 . . 
	rst 38h			;b998	ff 	. 
	ccf			;b999	3f 	? 
	rst 38h			;b99a	ff 	. 
	call m,00fffh		;b99b	fc ff 0f 	. . . 
	rst 38h			;b99e	ff 	. 
	ret p			;b99f	f0 	. 
	rst 38h			;b9a0	ff 	. 
	inc bc			;b9a1	03 	. 
	rst 38h			;b9a2	ff 	. 
	add a,b			;b9a3	80 	. 
	call m,sub_7f0ch		;b9a4	fc 0c 7f 	. .  
	nop			;b9a7	00 	. 
	rst 38h			;b9a8	ff 	. 
	rrca			;b9a9	0f 	. 
	rst 38h			;b9aa	ff 	. 
	add a,b			;b9ab	80 	. 
	rst 38h			;b9ac	ff 	. 
	rrca			;b9ad	0f 	. 
	rst 38h			;b9ae	ff 	. 
	ret nz			;b9af	c0 	. 
	rst 38h			;b9b0	ff 	. 
	rlca			;b9b1	07 	. 
	rst 38h			;b9b2	ff 	. 
	ret nz			;b9b3	c0 	. 
	rst 38h			;b9b4	ff 	. 
	ld b,0ffh		;b9b5	06 ff 	. . 
	ret nz			;b9b7	c0 	. 
	rst 38h			;b9b8	ff 	. 
	ld b,0ffh		;b9b9	06 ff 	. . 
	ret nz			;b9bb	c0 	. 
	rst 38h			;b9bc	ff 	. 
	nop			;b9bd	00 	. 
	rst 38h			;b9be	ff 	. 
	nop			;b9bf	00 	. 
	rst 38h			;b9c0	ff 	. 
	nop			;b9c1	00 	. 
	rst 38h			;b9c2	ff 	. 
	nop			;b9c3	00 	. 
	rst 38h			;b9c4	ff 	. 
	nop			;b9c5	00 	. 
	rst 38h			;b9c6	ff 	. 
	nop			;b9c7	00 	. 
	rst 38h			;b9c8	ff 	. 
	ld bc,l80ffh		;b9c9	01 ff 80 	. . . 
	cp 002h		;b9cc	fe 02 	. . 
	ld a,a			;b9ce	7f 	 
	ld b,b			;b9cf	40 	@ 
	cp 002h		;b9d0	fe 02 	. . 
	ld a,a			;b9d2	7f 	 
	ld b,b			;b9d3	40 	@ 
	rst 38h			;b9d4	ff 	. 
	ld sp,l80ffh		;b9d5	31 ff 80 	1 . . 
	rst 38h			;b9d8	ff 	. 
	ccf			;b9d9	3f 	? 
	rst 38h			;b9da	ff 	. 
	ret m			;b9db	f8 	. 
	rst 38h			;b9dc	ff 	. 
	rrca			;b9dd	0f 	. 
	rst 38h			;b9de	ff 	. 
	call m,003ffh		;b9df	fc ff 03 	. . . 
	rst 38h			;b9e2	ff 	. 
	call z,000fch		;b9e3	cc fc 00 	. . . 
	ccf			;b9e6	3f 	? 
	nop			;b9e7	00 	. 
	rst 38h			;b9e8	ff 	. 
	rrca			;b9e9	0f 	. 
	rst 38h			;b9ea	ff 	. 
	ret nz			;b9eb	c0 	. 
	rst 38h			;b9ec	ff 	. 
	rrca			;b9ed	0f 	. 
	rst 38h			;b9ee	ff 	. 
	ret po			;b9ef	e0 	. 
	rst 38h			;b9f0	ff 	. 
	rrca			;b9f1	0f 	. 
	rst 38h			;b9f2	ff 	. 
	ret po			;b9f3	e0 	. 
	rst 38h			;b9f4	ff 	. 
	inc bc			;b9f5	03 	. 
	rst 38h			;b9f6	ff 	. 
	ld h,b			;b9f7	60 	` 
	rst 38h			;b9f8	ff 	. 
	nop			;b9f9	00 	. 
	rst 38h			;b9fa	ff 	. 
	ld h,b			;b9fb	60 	` 
	rst 38h			;b9fc	ff 	. 
	nop			;b9fd	00 	. 
	rst 38h			;b9fe	ff 	. 
	nop			;b9ff	00 	. 
lba00h:
	rst 38h			;ba00	ff 	. 
	nop			;ba01	00 	. 
	rst 38h			;ba02	ff 	. 
	nop			;ba03	00 	. 
	rst 38h			;ba04	ff 	. 
	nop			;ba05	00 	. 
	rst 38h			;ba06	ff 	. 
	nop			;ba07	00 	. 
	rst 38h			;ba08	ff 	. 
	nop			;ba09	00 	. 
	rst 38h			;ba0a	ff 	. 
	nop			;ba0b	00 	. 
	rst 38h			;ba0c	ff 	. 
	nop			;ba0d	00 	. 
	rst 38h			;ba0e	ff 	. 
	nop			;ba0f	00 	. 
	rst 38h			;ba10	ff 	. 
	nop			;ba11	00 	. 
	rst 38h			;ba12	ff 	. 
	nop			;ba13	00 	. 
	rst 38h			;ba14	ff 	. 
	nop			;ba15	00 	. 
	rst 38h			;ba16	ff 	. 
	nop			;ba17	00 	. 
	rst 38h			;ba18	ff 	. 
	nop			;ba19	00 	. 
	rst 38h			;ba1a	ff 	. 
	nop			;ba1b	00 	. 
	rst 38h			;ba1c	ff 	. 
	nop			;ba1d	00 	. 
	rst 38h			;ba1e	ff 	. 
	nop			;ba1f	00 	. 
	rst 38h			;ba20	ff 	. 
	ld (hl),b			;ba21	70 	p 
	rst 38h			;ba22	ff 	. 
	nop			;ba23	00 	. 
	rst 8			;ba24	cf 	. 
	ld c,a			;ba25	4f 	O 
	rst 38h			;ba26	ff 	. 
	ret po			;ba27	e0 	. 
	rst 18h			;ba28	df 	. 
	ld e,a			;ba29	5f 	_ 
lba2ah:
	rst 38h			;ba2a	ff 	. 
	ret nz			;ba2b	c0 	. 
	rst 38h			;ba2c	ff 	. 
	rra			;ba2d	1f 	. 
	rst 38h			;ba2e	ff 	. 
	call po,01fffh		;ba2f	e4 ff 1f 	. . . 
	rst 38h			;ba32	ff 	. 
	call p,01bffh		;ba33	f4 ff 1b 	. . . 
	rst 38h			;ba36	ff 	. 
	call m,00cffh		;ba37	fc ff 0c 	. . . 
	rst 38h			;ba3a	ff 	. 
	ld a,b			;ba3b	78 	x 
	rst 38h			;ba3c	ff 	. 
	inc b			;ba3d	04 	. 
	rst 38h			;ba3e	ff 	. 
	nop			;ba3f	00 	. 
	rst 38h			;ba40	ff 	. 
	nop			;ba41	00 	. 
	rst 38h			;ba42	ff 	. 
	nop			;ba43	00 	. 
	rst 38h			;ba44	ff 	. 
	nop			;ba45	00 	. 
	rst 38h			;ba46	ff 	. 
	nop			;ba47	00 	. 
	rst 38h			;ba48	ff 	. 
	nop			;ba49	00 	. 
	rst 38h			;ba4a	ff 	. 
	nop			;ba4b	00 	. 
	rst 38h			;ba4c	ff 	. 
	nop			;ba4d	00 	. 
	rst 38h			;ba4e	ff 	. 
	nop			;ba4f	00 	. 
	rst 38h			;ba50	ff 	. 
	nop			;ba51	00 	. 
	rst 38h			;ba52	ff 	. 
	nop			;ba53	00 	. 
	rst 38h			;ba54	ff 	. 
	nop			;ba55	00 	. 
	rst 38h			;ba56	ff 	. 
	nop			;ba57	00 	. 
	rst 38h			;ba58	ff 	. 
	nop			;ba59	00 	. 
	rst 38h			;ba5a	ff 	. 
	nop			;ba5b	00 	. 
	rst 38h			;ba5c	ff 	. 
	nop			;ba5d	00 	. 
	rst 38h			;ba5e	ff 	. 
	ex af,af'			;ba5f	08 	. 
	rst 38h			;ba60	ff 	. 
	nop			;ba61	00 	. 
	rst 38h			;ba62	ff 	. 
	ld a,h			;ba63	7c 	| 
	rst 38h			;ba64	ff 	. 
	inc sp			;ba65	33 	3 
	rst 38h			;ba66	ff 	. 
	call m,03fffh		;ba67	fc ff 3f 	. . ? 
	rst 38h			;ba6a	ff 	. 
	ret m			;ba6b	f8 	. 
	rst 38h			;ba6c	ff 	. 
	rra			;ba6d	1f 	. 
	rst 38h			;ba6e	ff 	. 
	ret po			;ba6f	e0 	. 
	rst 20h			;ba70	e7 	. 
	daa			;ba71	27 	' 
	rst 38h			;ba72	ff 	. 
	ret nz			;ba73	c0 	. 
	rst 20h			;ba74	e7 	. 
	daa			;ba75	27 	' 
	rst 38h			;ba76	ff 	. 
	ret p			;ba77	f0 	. 
	rst 38h			;ba78	ff 	. 
	inc a			;ba79	3c 	< 
	rst 38h			;ba7a	ff 	. 
	ret p			;ba7b	f0 	. 
	rst 38h			;ba7c	ff 	. 
	nop			;ba7d	00 	. 
	rst 38h			;ba7e	ff 	. 
	nop			;ba7f	00 	. 
	rst 38h			;ba80	ff 	. 
	nop			;ba81	00 	. 
	rst 38h			;ba82	ff 	. 
	nop			;ba83	00 	. 
	rst 38h			;ba84	ff 	. 
	nop			;ba85	00 	. 
	rst 38h			;ba86	ff 	. 
	nop			;ba87	00 	. 
	rst 38h			;ba88	ff 	. 
	nop			;ba89	00 	. 
	rst 38h			;ba8a	ff 	. 
	nop			;ba8b	00 	. 
	rst 38h			;ba8c	ff 	. 
	nop			;ba8d	00 	. 
	rst 38h			;ba8e	ff 	. 
	nop			;ba8f	00 	. 
	rst 38h			;ba90	ff 	. 
	nop			;ba91	00 	. 
	rst 38h			;ba92	ff 	. 
	nop			;ba93	00 	. 
	rst 38h			;ba94	ff 	. 
	nop			;ba95	00 	. 
	rst 38h			;ba96	ff 	. 
	nop			;ba97	00 	. 
	rst 38h			;ba98	ff 	. 
	nop			;ba99	00 	. 
	rst 38h			;ba9a	ff 	. 
	nop			;ba9b	00 	. 
	rst 38h			;ba9c	ff 	. 
	djnz $+1		;ba9d	10 ff 	. . 
	nop			;ba9f	00 	. 
	rst 38h			;baa0	ff 	. 
	ld a,0ffh		;baa1	3e ff 	> . 
	nop			;baa3	00 	. 
	rst 38h			;baa4	ff 	. 
	ccf			;baa5	3f 	? 
	rst 38h			;baa6	ff 	. 
	call z,01fffh		;baa7	cc ff 1f 	. . . 
	rst 38h			;baaa	ff 	. 
	call m,007ffh		;baab	fc ff 07 	. . . 
	rst 38h			;baae	ff 	. 
	ret m			;baaf	f8 	. 
	rst 38h			;bab0	ff 	. 
	inc bc			;bab1	03 	. 
	rst 20h			;bab2	e7 	. 
	call po,00fffh		;bab3	e4 ff 0f 	. . . 
	rst 20h			;bab6	e7 	. 
	call po,00fffh		;bab7	e4 ff 0f 	. . . 
	rst 38h			;baba	ff 	. 
lbabbh:
	inc a			;babb	3c 	< 
	rst 38h			;babc	ff 	. 
	nop			;babd	00 	. 
lbabeh:
	rst 38h			;babe	ff 	. 
	nop			;babf	00 	. 
	rst 38h			;bac0	ff 	. 
	nop			;bac1	00 	. 
	rst 38h			;bac2	ff 	. 
	nop			;bac3	00 	. 
	rst 38h			;bac4	ff 	. 
	nop			;bac5	00 	. 
	rst 38h			;bac6	ff 	. 
	nop			;bac7	00 	. 
	rst 38h			;bac8	ff 	. 
	nop			;bac9	00 	. 
	rst 38h			;baca	ff 	. 
	nop			;bacb	00 	. 
	rst 38h			;bacc	ff 	. 
	nop			;bacd	00 	. 
	rst 38h			;bace	ff 	. 
	nop			;bacf	00 	. 
	rst 38h			;bad0	ff 	. 
	nop			;bad1	00 	. 
	rst 38h			;bad2	ff 	. 
	nop			;bad3	00 	. 
	rst 38h			;bad4	ff 	. 
	nop			;bad5	00 	. 
	rst 38h			;bad6	ff 	. 
	nop			;bad7	00 	. 
	rst 38h			;bad8	ff 	. 
	nop			;bad9	00 	. 
	rst 38h			;bada	ff 	. 
	nop			;badb	00 	. 
	rst 38h			;badc	ff 	. 
	nop			;badd	00 	. 
	rst 38h			;bade	ff 	. 
	nop			;badf	00 	. 
	rst 38h			;bae0	ff 	. 
	nop			;bae1	00 	. 
	rst 38h			;bae2	ff 	. 
	ld c,0ffh		;bae3	0e ff 	. . 
	rlca			;bae5	07 	. 
	di			;bae6	f3 	. 
	jp p,003ffh		;bae7	f2 ff 03 	. . . 
	ei			;baea	fb 	. 
	jp m,027ffh		;baeb	fa ff 27 	. . ' 
	rst 38h			;baee	ff 	. 
	ret m			;baef	f8 	. 
	rst 38h			;baf0	ff 	. 
	cpl			;baf1	2f 	/ 
	rst 38h			;baf2	ff 	. 
	ret m			;baf3	f8 	. 
	rst 38h			;baf4	ff 	. 
	ccf			;baf5	3f 	? 
	rst 38h			;baf6	ff 	. 
	ret c			;baf7	d8 	. 
	rst 38h			;baf8	ff 	. 
	ld e,0ffh		;baf9	1e ff 	. . 
	jr nc,$+1		;bafb	30 ff 	0 . 
	nop			;bafd	00 	. 
	rst 38h			;bafe	ff 	. 
	jr nz,$+1		;baff	20 ff 	  . 
	inc bc			;bb01	03 	. 
	rst 38h			;bb02	ff 	. 
	ret c			;bb03	d8 	. 
	cp 01ah		;bb04	fe 1a 	. . 
	ld a,a			;bb06	7f 	 
	ld e,b			;bb07	58 	X 
	cp 018h		;bb08	fe 18 	. . 
	ld a,a			;bb0a	7f 	 
	djnz $+1		;bb0b	10 ff 	. . 
	add hl,bc			;bb0d	09 	. 
	rst 38h			;bb0e	ff 	. 
	sub b			;bb0f	90 	. 
	rst 38h			;bb10	ff 	. 
lbb11h:
	rrca			;bb11	0f 	. 
lbb12h:
	rst 38h			;bb12	ff 	. 
	ret p			;bb13	f0 	. 
	rst 38h			;bb14	ff 	. 
	rlca			;bb15	07 	. 
	rst 38h			;bb16	ff 	. 
	ret po			;bb17	e0 	. 
	rst 38h			;bb18	ff 	. 
	inc bc			;bb19	03 	. 
	rst 38h			;bb1a	ff 	. 
lbb1bh:
	ret nz			;bb1b	c0 	. 
	defb 0fdh,001h,0bfh	;illegal sequence		;bb1c	fd 01 bf 	. . . 
	add a,b			;bb1f	80 	. 
	cp 002h		;bb20	fe 02 	. . 
	ld a,a			;bb22	7f 	 
	ld b,b			;bb23	40 	@ 
	rst 38h			;bb24	ff 	. 
	inc bc			;bb25	03 	. 
	rst 38h			;bb26	ff 	. 
	ret nz			;bb27	c0 	. 
	rst 38h			;bb28	ff 	. 
	rlca			;bb29	07 	. 
lbb2ah:
	rst 38h			;bb2a	ff 	. 
	ret nz			;bb2b	c0 	. 
	rst 38h			;bb2c	ff 	. 
	ld c,0ffh		;bb2d	0e ff 	. . 
	ret p			;bb2f	f0 	. 
	rst 38h			;bb30	ff 	. 
	jr $+1		;bb31	18 ff 	. . 
	ld (hl),b			;bb33	70 	p 
	rst 38h			;bb34	ff 	. 
	jr $+1		;bb35	18 ff 	. . 
	ld h,b			;bb37	60 	` 
	rst 38h			;bb38	ff 	. 
	nop			;bb39	00 	. 
	rst 38h			;bb3a	ff 	. 
	nop			;bb3b	00 	. 
	rst 38h			;bb3c	ff 	. 
	nop			;bb3d	00 	. 
	rst 38h			;bb3e	ff 	. 
	nop			;bb3f	00 	. 
	rst 38h			;bb40	ff 	. 
	inc bc			;bb41	03 	. 
	rst 38h			;bb42	ff 	. 
	ret nz			;bb43	c0 	. 
	rst 38h			;bb44	ff 	. 
	dec bc			;bb45	0b 	. 
	rst 38h			;bb46	ff 	. 
	ret nc			;bb47	d0 	. 
	rst 38h			;bb48	ff 	. 
	add hl,bc			;bb49	09 	. 
	rst 38h			;bb4a	ff 	. 
	sub b			;bb4b	90 	. 
	rst 38h			;bb4c	ff 	. 
	add hl,bc			;bb4d	09 	. 
	rst 38h			;bb4e	ff 	. 
	sub b			;bb4f	90 	. 
	rst 38h			;bb50	ff 	. 
	rrca			;bb51	0f 	. 
	rst 38h			;bb52	ff 	. 
	ret nc			;bb53	d0 	. 
	rst 38h			;bb54	ff 	. 
	rlca			;bb55	07 	. 
	rst 38h			;bb56	ff 	. 
	ret p			;bb57	f0 	. 
	rst 38h			;bb58	ff 	. 
	inc bc			;bb59	03 	. 
	rst 38h			;bb5a	ff 	. 
	ret po			;bb5b	e0 	. 
	defb 0fdh,001h,0bfh	;illegal sequence		;bb5c	fd 01 bf 	. . . 
	add a,b			;bb5f	80 	. 
	cp 002h		;bb60	fe 02 	. . 
	ld a,a			;bb62	7f 	 
	ld b,b			;bb63	40 	@ 
	rst 38h			;bb64	ff 	. 
	inc bc			;bb65	03 	. 
	rst 38h			;bb66	ff 	. 
	ret nz			;bb67	c0 	. 
	rst 38h			;bb68	ff 	. 
	inc bc			;bb69	03 	. 
	rst 38h			;bb6a	ff 	. 
	ret nz			;bb6b	c0 	. 
	rst 38h			;bb6c	ff 	. 
	ld c,0ffh		;bb6d	0e ff 	. . 
	ld h,b			;bb6f	60 	` 
	rst 38h			;bb70	ff 	. 
	inc c			;bb71	0c 	. 
	rst 38h			;bb72	ff 	. 
	jr nc,$+1		;bb73	30 ff 	0 . 
	ex af,af'			;bb75	08 	. 
	rst 38h			;bb76	ff 	. 
	jr nc,$+1		;bb77	30 ff 	0 . 
	nop			;bb79	00 	. 
	rst 38h			;bb7a	ff 	. 
	jr nz,$+1		;bb7b	20 ff 	  . 
	nop			;bb7d	00 	. 
	rst 38h			;bb7e	ff 	. 
lbb7fh:
	nop			;bb7f	00 	. 
	rst 38h			;bb80	ff 	. 
	inc bc			;bb81	03 	. 
	rst 38h			;bb82	ff 	. 
	ret nc			;bb83	d0 	. 
	rst 38h			;bb84	ff 	. 
	dec bc			;bb85	0b 	. 
	rst 38h			;bb86	ff 	. 
	ret nc			;bb87	d0 	. 
	rst 38h			;bb88	ff 	. 
	add hl,bc			;bb89	09 	. 
	rst 38h			;bb8a	ff 	. 
	sub b			;bb8b	90 	. 
	rst 38h			;bb8c	ff 	. 
	add hl,bc			;bb8d	09 	. 
	rst 38h			;bb8e	ff 	. 
	sub b			;bb8f	90 	. 
	rst 38h			;bb90	ff 	. 
	rrca			;bb91	0f 	. 
	rst 38h			;bb92	ff 	. 
	ret p			;bb93	f0 	. 
	rst 38h			;bb94	ff 	. 
	rlca			;bb95	07 	. 
	rst 38h			;bb96	ff 	. 
	ret po			;bb97	e0 	. 
	rst 38h			;bb98	ff 	. 
	inc bc			;bb99	03 	. 
	rst 38h			;bb9a	ff 	. 
	ret nz			;bb9b	c0 	. 
	defb 0fdh,001h,0bfh	;illegal sequence		;bb9c	fd 01 bf 	. . . 
	add a,b			;bb9f	80 	. 
	cp 002h		;bba0	fe 02 	. . 
	ld a,a			;bba2	7f 	 
	ld b,b			;bba3	40 	@ 
	rst 38h			;bba4	ff 	. 
	inc bc			;bba5	03 	. 
	rst 38h			;bba6	ff 	. 
	ret nz			;bba7	c0 	. 
	rst 38h			;bba8	ff 	. 
	inc bc			;bba9	03 	. 
lbbaah:
	rst 38h			;bbaa	ff 	. 
	ret nz			;bbab	c0 	. 
	rst 38h			;bbac	ff 	. 
	ld b,0ffh		;bbad	06 ff 	. . 
	ld h,b			;bbaf	60 	` 
	rst 38h			;bbb0	ff 	. 
	inc c			;bbb1	0c 	. 
	rst 38h			;bbb2	ff 	. 
	jr nc,$+1		;bbb3	30 ff 	0 . 
	inc c			;bbb5	0c 	. 
	rst 38h			;bbb6	ff 	. 
	jr nc,$+1		;bbb7	30 ff 	0 . 
	inc b			;bbb9	04 	. 
	rst 38h			;bbba	ff 	. 
lbbbbh:
	nop			;bbbb	00 	. 
	rst 38h			;bbbc	ff 	. 
	nop			;bbbd	00 	. 
	rst 38h			;bbbe	ff 	. 
	nop			;bbbf	00 	. 
	rst 38h			;bbc0	ff 	. 
	dec de			;bbc1	1b 	. 
	rst 38h			;bbc2	ff 	. 
	ret nz			;bbc3	c0 	. 
	cp 01ah		;bbc4	fe 1a 	. . 
	ld a,a			;bbc6	7f 	 
	ld e,b			;bbc7	58 	X 
	cp 008h		;bbc8	fe 08 	. . 
	ld a,a			;bbca	7f 	 
	jr $+1		;bbcb	18 ff 	. . 
	add hl,bc			;bbcd	09 	. 
	rst 38h			;bbce	ff 	. 
	sub b			;bbcf	90 	. 
	rst 38h			;bbd0	ff 	. 
	rrca			;bbd1	0f 	. 
	rst 38h			;bbd2	ff 	. 
	ret p			;bbd3	f0 	. 
	rst 38h			;bbd4	ff 	. 
	rlca			;bbd5	07 	. 
	rst 38h			;bbd6	ff 	. 
	ret po			;bbd7	e0 	. 
	rst 38h			;bbd8	ff 	. 
	inc bc			;bbd9	03 	. 
	rst 38h			;bbda	ff 	. 
	ret nz			;bbdb	c0 	. 
	defb 0fdh,001h,0bfh	;illegal sequence		;bbdc	fd 01 bf 	. . . 
	add a,b			;bbdf	80 	. 
	cp 002h		;bbe0	fe 02 	. . 
	ld a,a			;bbe2	7f 	 
	ld b,b			;bbe3	40 	@ 
	rst 38h			;bbe4	ff 	. 
	inc bc			;bbe5	03 	. 
	rst 38h			;bbe6	ff 	. 
	ret nz			;bbe7	c0 	. 
	rst 38h			;bbe8	ff 	. 
	rlca			;bbe9	07 	. 
	rst 38h			;bbea	ff 	. 
	ret po			;bbeb	e0 	. 
	rst 38h			;bbec	ff 	. 
	ld b,0ffh		;bbed	06 ff 	. . 
	ld h,b			;bbef	60 	` 
	rst 38h			;bbf0	ff 	. 
	inc b			;bbf1	04 	. 
	rst 38h			;bbf2	ff 	. 
	ld h,b			;bbf3	60 	` 
	rst 38h			;bbf4	ff 	. 
	inc e			;bbf5	1c 	. 
	rst 38h			;bbf6	ff 	. 
	ld b,b			;bbf7	40 	@ 
	rst 38h			;bbf8	ff 	. 
	nop			;bbf9	00 	. 
	rst 38h			;bbfa	ff 	. 
	nop			;bbfb	00 	. 
	rst 38h			;bbfc	ff 	. 
	nop			;bbfd	00 	. 
	rst 38h			;bbfe	ff 	. 
	nop			;bbff	00 	. 
	rst 38h			;bc00	ff 	. 
	nop			;bc01	00 	. 
	rst 38h			;bc02	ff 	. 
	nop			;bc03	00 	. 
	rst 38h			;bc04	ff 	. 
	jr c,$+1		;bc05	38 ff 	8 . 
	nop			;bc07	00 	. 
	rst 30h			;bc08	f7 	. 
	ld (hl),0ffh		;bc09	36 ff 	6 . 
	nop			;bc0b	00 	. 
	push af			;bc0c	f5 	. 
	dec (hl)			;bc0d	35 	5 
	rst 38h			;bc0e	ff 	. 
	ld c,0f7h		;bc0f	0e f7 	. . 
	ld (hl),0f1h		;bc11	36 f1 	6 . 
	ld de,041c1h		;bc13	11 c1 41 	. . A 
	pop hl			;bc16	e1 	. 
	and c			;bc17	a1 	. 
	ret c			;bc18	d8 	. 
	ret c			;bc19	d8 	. 
	ld (hl),e			;bc1a	73 	s 
	ld (hl),d			;bc1b	72 	r 
	call m,sub_7f64h		;bc1c	fc 64 7f 	. d  
	ld a,h			;bc1f	7c 	| 
	rst 38h			;bc20	ff 	. 
	inc bc			;bc21	03 	. 
	ld a,a			;bc22	7f 	 
	ld a,h			;bc23	7c 	| 
	cp 00eh		;bc24	fe 0e 	. . 
	dec de			;bc26	1b 	. 
	ld a,(de)			;bc27	1a 	. 
	ret p			;bc28	f0 	. 
	jr nc,$+37		;bc29	30 23 	0 # 
	ld (040c0h),hl		;bc2b	22 c0 40 	" . @ 
	ex (sp),hl			;bc2e	e3 	. 
	jp po,023e3h		;bc2f	e2 e3 23 	. . # 
	rst 38h			;bc32	ff 	. 
	ld e,0ffh		;bc33	1e ff 	. . 
	inc e			;bc35	1c 	. 
	rst 38h			;bc36	ff 	. 
	nop			;bc37	00 	. 
	rst 38h			;bc38	ff 	. 
	nop			;bc39	00 	. 
	rst 38h			;bc3a	ff 	. 
	nop			;bc3b	00 	. 
	rst 38h			;bc3c	ff 	. 
	nop			;bc3d	00 	. 
	rst 38h			;bc3e	ff 	. 
	nop			;bc3f	00 	. 
	rst 38h			;bc40	ff 	. 
	nop			;bc41	00 	. 
	rst 38h			;bc42	ff 	. 
	nop			;bc43	00 	. 
	rst 38h			;bc44	ff 	. 
	ex af,af'			;bc45	08 	. 
	rst 38h			;bc46	ff 	. 
	nop			;bc47	00 	. 
	rst 30h			;bc48	f7 	. 
	ld d,0ffh		;bc49	16 ff 	. . 
	nop			;bc4b	00 	. 
	pop hl			;bc4c	e1 	. 
	ld hl,09effh		;bc4d	21 ff 9e 	! . . 
	ret p			;bc50	f0 	. 
	jr nc,lbcc6h		;bc51	30 73 	0 s 
	ld (hl),d			;bc53	72 	r 
	call m,sub_fb0ch		;bc54	fc 0c fb 	. . . 
	jp m,073ffh		;bc57	fa ff 73 	. . s 
	ei			;bc5a	fb 	. 
	jp m,lceceh		;bc5b	fa ce ce 	. . . 
	ld h,a			;bc5e	67 	g 
	ld h,h			;bc5f	64 	d 
	ret z			;bc60	c8 	. 
	ret z			;bc61	c8 	. 
	inc bc			;bc62	03 	. 
	ld (bc),a			;bc63	02 	. 
	ret nz			;bc64	c0 	. 
	ret nz			;bc65	c0 	. 
	pop hl			;bc66	e1 	. 
	pop hl			;bc67	e1 	. 
	rst 8			;bc68	cf 	. 
	rst 8			;bc69	cf 	. 
	pop af			;bc6a	f1 	. 
	ld de,024e7h		;bc6b	11 e7 24 	. . $ 
	ld sp,hl			;bc6e	f9 	. 
	add hl,bc			;bc6f	09 	. 
	di			;bc70	f3 	. 
	ld (de),a			;bc71	12 	. 
	rst 38h			;bc72	ff 	. 
	ld b,0ffh		;bc73	06 ff 	. . 
	inc c			;bc75	0c 	. 
	rst 38h			;bc76	ff 	. 
	nop			;bc77	00 	. 
lbc78h:
	rst 38h			;bc78	ff 	. 
	nop			;bc79	00 	. 
	rst 38h			;bc7a	ff 	. 
	nop			;bc7b	00 	. 
	rst 38h			;bc7c	ff 	. 
	nop			;bc7d	00 	. 
	rst 38h			;bc7e	ff 	. 
	nop			;bc7f	00 	. 
	rst 38h			;bc80	ff 	. 
	nop			;bc81	00 	. 
	rst 38h			;bc82	ff 	. 
	nop			;bc83	00 	. 
	rst 38h			;bc84	ff 	. 
	nop			;bc85	00 	. 
	rst 38h			;bc86	ff 	. 
	djnz $+1		;bc87	10 ff 	. . 
	nop			;bc89	00 	. 
	rst 28h			;bc8a	ef 	. 
	ld l,b			;bc8b	68 	h 
	rst 38h			;bc8c	ff 	. 
	ld a,c			;bc8d	79 	y 
	add a,a			;bc8e	87 	. 
	add a,h			;bc8f	84 	. 
	adc a,04eh		;bc90	ce 4e 	. N 
	rrca			;bc92	0f 	. 
	inc c			;bc93	0c 	. 
	rst 18h			;bc94	df 	. 
	ld e,a			;bc95	5f 	_ 
	ccf			;bc96	3f 	? 
	jr nc,lbc78h		;bc97	30 df 	0 . 
	ld e,a			;bc99	5f 	_ 
	rst 38h			;bc9a	ff 	. 
	adc a,0e6h		;bc9b	ce e6 	. . 
	ld h,073h		;bc9d	26 73 	& s 
	ld (hl),e			;bc9f	73 	s 
	ret nz			;bca0	c0 	. 
	ld b,b			;bca1	40 	@ 
	inc de			;bca2	13 	. 
	inc de			;bca3	13 	. 
	add a,a			;bca4	87 	. 
	add a,a			;bca5	87 	. 
	inc bc			;bca6	03 	. 
	inc bc			;bca7	03 	. 
	adc a,a			;bca8	8f 	. 
	adc a,b			;bca9	88 	. 
	di			;bcaa	f3 	. 
	di			;bcab	f3 	. 
	sbc a,a			;bcac	9f 	. 
	sub b			;bcad	90 	. 
	rst 20h			;bcae	e7 	. 
	inc h			;bcaf	24 	$ 
	rst 38h			;bcb0	ff 	. 
	ld h,b			;bcb1	60 	` 
	rst 8			;bcb2	cf 	. 
	ld c,b			;bcb3	48 	H 
	rst 38h			;bcb4	ff 	. 
	nop			;bcb5	00 	. 
	rst 38h			;bcb6	ff 	. 
	jr nc,$+1		;bcb7	30 ff 	0 . 
	nop			;bcb9	00 	. 
	rst 38h			;bcba	ff 	. 
	nop			;bcbb	00 	. 
	rst 38h			;bcbc	ff 	. 
	nop			;bcbd	00 	. 
	rst 38h			;bcbe	ff 	. 
lbcbfh:
	nop			;bcbf	00 	. 
	rst 38h			;bcc0	ff 	. 
	nop			;bcc1	00 	. 
	rst 38h			;bcc2	ff 	. 
	nop			;bcc3	00 	. 
	rst 38h			;bcc4	ff 	. 
	nop			;bcc5	00 	. 
lbcc6h:
	rst 38h			;bcc6	ff 	. 
	inc e			;bcc7	1c 	. 
	rst 38h			;bcc8	ff 	. 
	nop			;bcc9	00 	. 
	rst 28h			;bcca	ef 	. 
	ld l,h			;bccb	6c 	l 
	rst 38h			;bccc	ff 	. 
	ld (hl),b			;bccd	70 	p 
	xor a			;bcce	af 	. 
	xor h			;bccf	ac 	. 
	adc a,a			;bcd0	8f 	. 
	adc a,b			;bcd1	88 	. 
	rst 28h			;bcd2	ef 	. 
	ld l,h			;bcd3	6c 	l 
	add a,a			;bcd4	87 	. 
	add a,l			;bcd5	85 	. 
	add a,e			;bcd6	83 	. 
	add a,d			;bcd7	82 	. 
	adc a,04eh		;bcd8	ce 4e 	. N 
	dec de			;bcda	1b 	. 
	dec de			;bcdb	1b 	. 
	cp 03eh		;bcdc	fe 3e 	. > 
	ccf			;bcde	3f 	? 
	ld h,0feh		;bcdf	26 fe 	& . 
	ld a,0ffh		;bce1	3e ff 	> . 
	ret nz			;bce3	c0 	. 
	ret c			;bce4	d8 	. 
	ld e,b			;bce5	58 	X 
	ld a,a			;bce6	7f 	 
	ld (hl),b			;bce7	70 	p 
	call nz,00f44h		;bce8	c4 44 0f 	. D . 
	inc c			;bceb	0c 	. 
	rst 0			;bcec	c7 	. 
	ld b,a			;bced	47 	G 
	inc bc			;bcee	03 	. 
	ld (bc),a			;bcef	02 	. 
	rst 38h			;bcf0	ff 	. 
	ld a,b			;bcf1	78 	x 
	rst 0			;bcf2	c7 	. 
	call nz,000ffh		;bcf3	c4 ff 00 	. . . 
	rst 38h			;bcf6	ff 	. 
	jr c,$+1		;bcf7	38 ff 	8 . 
	nop			;bcf9	00 	. 
	rst 38h			;bcfa	ff 	. 
	nop			;bcfb	00 	. 
	rst 38h			;bcfc	ff 	. 
	nop			;bcfd	00 	. 
	rst 38h			;bcfe	ff 	. 
	nop			;bcff	00 	. 
	rst 38h			;bd00	ff 	. 
	nop			;bd01	00 	. 
	rst 38h			;bd02	ff 	. 
	nop			;bd03	00 	. 
	rst 38h			;bd04	ff 	. 
	nop			;bd05	00 	. 
	rst 38h			;bd06	ff 	. 
	nop			;bd07	00 	. 
	rst 38h			;bd08	ff 	. 
	nop			;bd09	00 	. 
	rst 38h			;bd0a	ff 	. 
	nop			;bd0b	00 	. 
	rst 38h			;bd0c	ff 	. 
	nop			;bd0d	00 	. 
	rst 38h			;bd0e	ff 	. 
	nop			;bd0f	00 	. 
	rst 38h			;bd10	ff 	. 
	nop			;bd11	00 	. 
	rst 38h			;bd12	ff 	. 
	nop			;bd13	00 	. 
	rst 38h			;bd14	ff 	. 
	ld bc,l80ffh		;bd15	01 ff 80 	. . . 
	cp 002h		;bd18	fe 02 	. . 
	ld a,a			;bd1a	7f 	 
	ld b,b			;bd1b	40 	@ 
	call m,sub_7f04h		;bd1c	fc 04 7f 	. .  
	ld h,b			;bd1f	60 	` 
	cp 002h		;bd20	fe 02 	. . 
	rst 38h			;bd22	ff 	. 
	ret nz			;bd23	c0 	. 
	rst 38h			;bd24	ff 	. 
	ld bc,l80ffh		;bd25	01 ff 80 	. . . 
	rst 38h			;bd28	ff 	. 
	nop			;bd29	00 	. 
	rst 38h			;bd2a	ff 	. 
	nop			;bd2b	00 	. 
	rst 38h			;bd2c	ff 	. 
	nop			;bd2d	00 	. 
	rst 38h			;bd2e	ff 	. 
	nop			;bd2f	00 	. 
	rst 38h			;bd30	ff 	. 
	nop			;bd31	00 	. 
	rst 38h			;bd32	ff 	. 
	nop			;bd33	00 	. 
	rst 38h			;bd34	ff 	. 
	nop			;bd35	00 	. 
	rst 38h			;bd36	ff 	. 
	nop			;bd37	00 	. 
	rst 38h			;bd38	ff 	. 
	nop			;bd39	00 	. 
	rst 38h			;bd3a	ff 	. 
	nop			;bd3b	00 	. 
	rst 38h			;bd3c	ff 	. 
	nop			;bd3d	00 	. 
	rst 38h			;bd3e	ff 	. 
	nop			;bd3f	00 	. 
	rst 38h			;bd40	ff 	. 
	nop			;bd41	00 	. 
lbd42h:
	rst 38h			;bd42	ff 	. 
	add a,(hl)			;bd43	86 	. 
	rst 38h			;bd44	ff 	. 
	djnz lbd42h		;bd45	10 fb 	. . 
	dec bc			;bd47	0b 	. 
	rst 20h			;bd48	e7 	. 
	inc h			;bd49	24 	$ 
	ld sp,hl			;bd4a	f9 	. 
	add hl,bc			;bd4b	09 	. 
	adc a,040h		;bd4c	ce 40 	. @ 
	rst 38h			;bd4e	ff 	. 
	ld c,(hl)			;bd4f	4e 	N 
	rst 8			;bd50	cf 	. 
	ld c,b			;bd51	48 	H 
lbd52h:
	rst 8			;bd52	cf 	. 
	nop			;bd53	00 	. 
	or 030h		;bd54	f6 30 	. 0 
	ei			;bd56	fb 	. 
	add a,b			;bd57	80 	. 
	rst 38h			;bd58	ff 	. 
	nop			;bd59	00 	. 
	ld a,a			;bd5a	7f 	 
lbd5bh:
	djnz lbd5bh		;bd5b	10 fe 	. . 
	inc b			;bd5d	04 	. 
	rst 38h			;bd5e	ff 	. 
	nop			;bd5f	00 	. 
	defb 0edh;next byte illegal after ed		;bd60	ed 	. 
	nop			;bd61	00 	. 
	rst 28h			;bd62	ef 	. 
	nop			;bd63	00 	. 
	rst 38h			;bd64	ff 	. 
	nop			;bd65	00 	. 
	rst 38h			;bd66	ff 	. 
	ld b,a			;bd67	47 	G 
	jp m,lbf48h		;bd68	fa 48 bf 	. H . 
	dec h			;bd6b	25 	% 
	rst 38h			;bd6c	ff 	. 
	nop			;bd6d	00 	. 
	rra			;bd6e	1f 	. 
	dec d			;bd6f	15 	. 
	rst 38h			;bd70	ff 	. 
	jr nc,lbd52h		;bd71	30 df 	0 . 
	ld d,d			;bd73	52 	R 
	rst 18h			;bd74	df 	. 
	ld d,l			;bd75	55 	U 
	rst 8			;bd76	cf 	. 
	ld c,b			;bd77	48 	H 
	sbc a,l			;bd78	9d 	. 
	sub b			;bd79	90 	. 
lbd7ah:
	rst 20h			;bd7a	e7 	. 
	inc h			;bd7b	24 	$ 
	rst 38h			;bd7c	ff 	. 
	ld h,b			;bd7d	60 	` 
	rst 38h			;bd7e	ff 	. 
	inc a			;bd7f	3c 	< 
	rst 38h			;bd80	ff 	. 
	nop			;bd81	00 	. 
	rst 38h			;bd82	ff 	. 
	nop			;bd83	00 	. 
	rst 28h			;bd84	ef 	. 
	inc b			;bd85	04 	. 
	rst 38h			;bd86	ff 	. 
	inc c			;bd87	0c 	. 
	rst 38h			;bd88	ff 	. 
	ld d,(hl)			;bd89	56 	V 
	or 034h		;bd8a	f6 34 	. 4 
	defb 0fdh,065h	;ld iyh,iyl		;bd8c	fd 65 	. e 
	rst 8			;bd8e	cf 	. 
	ld c,c			;bd8f	49 	I 
	call c,sub_af54h		;bd90	dc 54 af 	. T . 
	adc a,b			;bd93	88 	. 
	jp pe,03d2ah		;bd94	ea 2a 3d 	. * = 
	djnz lbd7ah		;bd97	10 e1 	. . 
	ld hl,l5e5fh		;bd99	21 5f 5e 	! _ ^ 
	jp p,lc112h		;bd9c	f2 12 c1 	. . . 
	pop bc			;bd9f	c1 	. 
	rst 20h			;bda0	e7 	. 
	daa			;bda1	27 	' 
	ld h,e			;bda2	63 	c 
	ld h,d			;bda3	62 	b 
	ret			;bda4	c9 	. 
	ld c,c			;bda5	49 	I 
	sbc a,a			;bda6	9f 	. 
	sbc a,h			;bda7	9c 	. 
	jp p,03ff2h		;bda8	f2 f2 3f 	. . ? 
	ld hl,009ffh		;bdab	21 ff 09 	! . . 
	sbc a,a			;bdae	9f 	. 
	sub b			;bdaf	90 	. 
	ld (hl),l			;bdb0	75 	u 
	ld de,052dfh		;bdb1	11 df 52 	. . R 
	defb 0edh;next byte illegal after ed		;bdb4	ed 	. 
	dec l			;bdb5	2d 	- 
	defb 0fdh,038h,0ffh	;illegal sequence		;bdb6	fd 38 ff 	. 8 . 
	ld (hl),c			;bdb9	71 	q 
	cp (hl)			;bdba	be 	. 
	jr $+1		;bdbb	18 ff 	. . 
	inc bc			;bdbd	03 	. 
	rst 38h			;bdbe	ff 	. 
	nop			;bdbf	00 	. 
	rst 38h			;bdc0	ff 	. 
	nop			;bdc1	00 	. 
	rst 38h			;bdc2	ff 	. 
	nop			;bdc3	00 	. 
	rst 38h			;bdc4	ff 	. 
	nop			;bdc5	00 	. 
	rst 38h			;bdc6	ff 	. 
	nop			;bdc7	00 	. 
	rst 38h			;bdc8	ff 	. 
	add hl,bc			;bdc9	09 	. 
	rst 38h			;bdca	ff 	. 
	nop			;bdcb	00 	. 
	rst 30h			;bdcc	f7 	. 
	rla			;bdcd	17 	. 
	rst 38h			;bdce	ff 	. 
	ld b,b			;bdcf	40 	@ 
	jp m,lff0ah		;bdd0	fa 0a ff 	. . . 
	ret p			;bdd3	f0 	. 
	ret m			;bdd4	f8 	. 
lbdd5h:
	ex af,af'			;bdd5	08 	. 
	ld a,a			;bdd6	7f 	 
	ld a,b			;bdd7	78 	x 
	call m,03f04h		;bdd8	fc 04 3f 	. . ? 
	jr nz,lbdd5h		;bddb	20 f8 	  . 
	ex af,af'			;bddd	08 	. 
	ccf			;bdde	3f 	? 
	jr nz,lbdd5h		;bddf	20 f4 	  . 
	inc d			;bde1	14 	. 
	rst 18h			;bde2	df 	. 
	ret nc			;bde3	d0 	. 
	xor 02ah		;bde4	ee 2a 	. * 
	rst 28h			;bde6	ef 	. 
	xor b			;bde7	a8 	. 
	rst 18h			;bde8	df 	. 
	ld de,l90ffh		;bde9	11 ff 90 	. . . 
	rst 38h			;bdec	ff 	. 
	ld bc,l80ffh		;bded	01 ff 80 	. . . 
	rst 38h			;bdf0	ff 	. 
	nop			;bdf1	00 	. 
	rst 38h			;bdf2	ff 	. 
	add a,b			;bdf3	80 	. 
	rst 38h			;bdf4	ff 	. 
	nop			;bdf5	00 	. 
	rst 38h			;bdf6	ff 	. 
	nop			;bdf7	00 	. 
lbdf8h:
	rst 38h			;bdf8	ff 	. 
	nop			;bdf9	00 	. 
	rst 38h			;bdfa	ff 	. 
	nop			;bdfb	00 	. 
	rst 38h			;bdfc	ff 	. 
	nop			;bdfd	00 	. 
	rst 38h			;bdfe	ff 	. 
	nop			;bdff	00 	. 
	rst 38h			;be00	ff 	. 
	nop			;be01	00 	. 
	rst 38h			;be02	ff 	. 
	nop			;be03	00 	. 
	rst 38h			;be04	ff 	. 
	nop			;be05	00 	. 
	rst 38h			;be06	ff 	. 
	nop			;be07	00 	. 
	rst 38h			;be08	ff 	. 
	ld e,0ffh		;be09	1e ff 	. . 
	nop			;be0b	00 	. 
	rst 38h			;be0c	ff 	. 
	ccf			;be0d	3f 	? 
	rst 38h			;be0e	ff 	. 
	jr nz,lbdf8h		;be0f	20 e7 	  . 
	ld h,a			;be11	67 	g 
	rst 38h			;be12	ff 	. 
	and b			;be13	a0 	. 
	rst 18h			;be14	df 	. 
	rst 18h			;be15	df 	. 
	rst 38h			;be16	ff 	. 
	ret m			;be17	f8 	. 
	rst 38h			;be18	ff 	. 
	rst 38h			;be19	ff 	. 
	rst 38h			;be1a	ff 	. 
	call nz,lffffh		;be1b	c4 ff ff 	. . . 
	rst 38h			;be1e	ff 	. 
	ret po			;be1f	e0 	. 
	rst 38h			;be20	ff 	. 
	ld a,a			;be21	7f 	 
	rst 38h			;be22	ff 	. 
	call m,039ffh		;be23	fc ff 39 	. . 9 
	rst 30h			;be26	f7 	. 
	or h			;be27	b4 	. 
	rst 38h			;be28	ff 	. 
	ld (laeefh),hl		;be29	22 ef ae 	" . . 
	rst 38h			;be2c	ff 	. 
	inc h			;be2d	24 	$ 
	rst 38h			;be2e	ff 	. 
	cp d			;be2f	ba 	. 
	rst 38h			;be30	ff 	. 
	ex af,af'			;be31	08 	. 
	rst 38h			;be32	ff 	. 
	sub d			;be33	92 	. 
	rst 38h			;be34	ff 	. 
	ex af,af'			;be35	08 	. 
	rst 38h			;be36	ff 	. 
	sbc a,b			;be37	98 	. 
	rst 38h			;be38	ff 	. 
	nop			;be39	00 	. 
	rst 38h			;be3a	ff 	. 
	add a,b			;be3b	80 	. 
	rst 38h			;be3c	ff 	. 
	nop			;be3d	00 	. 
	rst 38h			;be3e	ff 	. 
	nop			;be3f	00 	. 
	rst 38h			;be40	ff 	. 
	nop			;be41	00 	. 
	rst 38h			;be42	ff 	. 
	nop			;be43	00 	. 
	rst 38h			;be44	ff 	. 
	nop			;be45	00 	. 
	rst 38h			;be46	ff 	. 
	nop			;be47	00 	. 
	rst 38h			;be48	ff 	. 
	nop			;be49	00 	. 
	rst 38h			;be4a	ff 	. 
	nop			;be4b	00 	. 
	rst 38h			;be4c	ff 	. 
	nop			;be4d	00 	. 
	rst 38h			;be4e	ff 	. 
	jr nc,$+1		;be4f	30 ff 	0 . 
	ld bc,l64ffh		;be51	01 ff 64 	. . d 
	rst 38h			;be54	ff 	. 
	rlca			;be55	07 	. 
	rst 38h			;be56	ff 	. 
	ld a,h			;be57	7c 	| 
	rst 38h			;be58	ff 	. 
	dec a			;be59	3d 	= 
	rst 38h			;be5a	ff 	. 
	ret m			;be5b	f8 	. 
	rst 38h			;be5c	ff 	. 
	ld a,a			;be5d	7f 	 
	rst 38h			;be5e	ff 	. 
	ret m			;be5f	f8 	. 
	rst 20h			;be60	e7 	. 
	rst 20h			;be61	e7 	. 
	rst 38h			;be62	ff 	. 
	ret nz			;be63	c0 	. 
	rst 18h			;be64	df 	. 
	rst 18h			;be65	df 	. 
	rst 38h			;be66	ff 	. 
	ret m			;be67	f8 	. 
	rst 38h			;be68	ff 	. 
	rst 38h			;be69	ff 	. 
	rst 38h			;be6a	ff 	. 
	ret pe			;be6b	e8 	. 
	rst 38h			;be6c	ff 	. 
	rst 38h			;be6d	ff 	. 
	rst 38h			;be6e	ff 	. 
	and h			;be6f	a4 	. 
	rst 38h			;be70	ff 	. 
	ld a,a			;be71	7f 	 
	rst 38h			;be72	ff 	. 
	and h			;be73	a4 	. 
	rst 38h			;be74	ff 	. 
	ld e,0ffh		;be75	1e ff 	. . 
	and b			;be77	a0 	. 
	rst 38h			;be78	ff 	. 
	nop			;be79	00 	. 
	rst 38h			;be7a	ff 	. 
	and b			;be7b	a0 	. 
	rst 38h			;be7c	ff 	. 
	ld bc,000ffh		;be7d	01 ff 00 	. . . 
	rst 38h			;be80	ff 	. 
	nop			;be81	00 	. 
	rst 38h			;be82	ff 	. 
	nop			;be83	00 	. 
	rst 38h			;be84	ff 	. 
	nop			;be85	00 	. 
	rst 38h			;be86	ff 	. 
	nop			;be87	00 	. 
	rst 38h			;be88	ff 	. 
	nop			;be89	00 	. 
	rst 38h			;be8a	ff 	. 
	nop			;be8b	00 	. 
	rst 38h			;be8c	ff 	. 
	inc c			;be8d	0c 	. 
	rst 38h			;be8e	ff 	. 
	nop			;be8f	00 	. 
	rst 38h			;be90	ff 	. 
	ld h,0ffh		;be91	26 ff 	& . 
	add a,b			;be93	80 	. 
	rst 38h			;be94	ff 	. 
	ld a,0ffh		;be95	3e ff 	> . 
	ret po			;be97	e0 	. 
	rst 38h			;be98	ff 	. 
	rra			;be99	1f 	. 
	rst 38h			;be9a	ff 	. 
	cp h			;be9b	bc 	. 
	rst 38h			;be9c	ff 	. 
	rra			;be9d	1f 	. 
	rst 28h			;be9e	ef 	. 
	xor 0ffh		;be9f	ee ff 	. . 
	inc bc			;bea1	03 	. 
	rst 18h			;bea2	df 	. 
	rst 18h			;bea3	df 	. 
	rst 38h			;bea4	ff 	. 
	rra			;bea5	1f 	. 
	rst 38h			;bea6	ff 	. 
	rst 38h			;bea7	ff 	. 
	rst 38h			;bea8	ff 	. 
	rla			;bea9	17 	. 
	rst 38h			;beaa	ff 	. 
	rst 38h			;beab	ff 	. 
	rst 38h			;beac	ff 	. 
	dec h			;bead	25 	% 
	rst 38h			;beae	ff 	. 
	rst 38h			;beaf	ff 	. 
	rst 38h			;beb0	ff 	. 
	dec h			;beb1	25 	% 
	rst 38h			;beb2	ff 	. 
	cp 0ffh		;beb3	fe ff 	. . 
	dec b			;beb5	05 	. 
	rst 38h			;beb6	ff 	. 
	ld a,b			;beb7	78 	x 
	rst 38h			;beb8	ff 	. 
	dec b			;beb9	05 	. 
	rst 38h			;beba	ff 	. 
	nop			;bebb	00 	. 
	rst 38h			;bebc	ff 	. 
	nop			;bebd	00 	. 
	rst 38h			;bebe	ff 	. 
	add a,b			;bebf	80 	. 
	rst 38h			;bec0	ff 	. 
	nop			;bec1	00 	. 
	rst 38h			;bec2	ff 	. 
	nop			;bec3	00 	. 
	rst 38h			;bec4	ff 	. 
	nop			;bec5	00 	. 
	rst 38h			;bec6	ff 	. 
	nop			;bec7	00 	. 
	rst 38h			;bec8	ff 	. 
	nop			;bec9	00 	. 
	rst 38h			;beca	ff 	. 
	ld a,b			;becb	78 	x 
	rst 38h			;becc	ff 	. 
	nop			;becd	00 	. 
	rst 8			;bece	cf 	. 
	call z,005ffh		;becf	cc ff 05 	. . . 
	cp a			;bed2	bf 	. 
	cp (hl)			;bed3	be 	. 
	rst 38h			;bed4	ff 	. 
	inc sp			;bed5	33 	3 
	rst 38h			;bed6	ff 	. 
	rst 38h			;bed7	ff 	. 
	rst 38h			;bed8	ff 	. 
	ld c,a			;bed9	4f 	O 
	rst 38h			;beda	ff 	. 
	rst 38h			;bedb	ff 	. 
	rst 38h			;bedc	ff 	. 
	rlca			;bedd	07 	. 
	rst 38h			;bede	ff 	. 
	rst 38h			;bedf	ff 	. 
	rst 38h			;bee0	ff 	. 
	ccf			;bee1	3f 	? 
	rst 38h			;bee2	ff 	. 
	cp 0efh		;bee3	fe ef 	. . 
	dec l			;bee5	2d 	- 
	rst 38h			;bee6	ff 	. 
	sbc a,b			;bee7	98 	. 
	rst 30h			;bee8	f7 	. 
	ld (hl),l			;bee9	75 	u 
	rst 38h			;beea	ff 	. 
	ld b,h			;beeb	44 	D 
	rst 38h			;beec	ff 	. 
	ld e,l			;beed	5d 	] 
	rst 38h			;beee	ff 	. 
	inc h			;beef	24 	$ 
	rst 38h			;bef0	ff 	. 
	ld c,c			;bef1	49 	I 
	rst 38h			;bef2	ff 	. 
	djnz $+1		;bef3	10 ff 	. . 
	add hl,de			;bef5	19 	. 
	rst 38h			;bef6	ff 	. 
	djnz $+1		;bef7	10 ff 	. . 
	ld bc,000ffh		;bef9	01 ff 00 	. . . 
	rst 38h			;befc	ff 	. 
	nop			;befd	00 	. 
	rst 38h			;befe	ff 	. 
lbeffh:
	nop			;beff	00 	. 
	rst 38h			;bf00	ff 	. 
	nop			;bf01	00 	. 
	rst 38h			;bf02	ff 	. 
	nop			;bf03	00 	. 
	rst 38h			;bf04	ff 	. 
	nop			;bf05	00 	. 
	rst 38h			;bf06	ff 	. 
	nop			;bf07	00 	. 
	rst 38h			;bf08	ff 	. 
	nop			;bf09	00 	. 
	rst 38h			;bf0a	ff 	. 
	nop			;bf0b	00 	. 
	rst 38h			;bf0c	ff 	. 
	nop			;bf0d	00 	. 
	rst 38h			;bf0e	ff 	. 
	nop			;bf0f	00 	. 
	rst 38h			;bf10	ff 	. 
	inc a			;bf11	3c 	< 
	rst 38h			;bf12	ff 	. 
	nop			;bf13	00 	. 
	rst 38h			;bf14	ff 	. 
	ld a,(hl)			;bf15	7e 	~ 
	rst 38h			;bf16	ff 	. 
	nop			;bf17	00 	. 
	rst 38h			;bf18	ff 	. 
	rst 38h			;bf19	ff 	. 
	rst 38h			;bf1a	ff 	. 
	add a,b			;bf1b	80 	. 
	rst 18h			;bf1c	df 	. 
	rst 18h			;bf1d	df 	. 
	rst 38h			;bf1e	ff 	. 
	ret p			;bf1f	f0 	. 
	rst 28h			;bf20	ef 	. 
	rst 28h			;bf21	ef 	. 
	rst 38h			;bf22	ff 	. 
	cp 0ffh		;bf23	fe ff 	. . 
	rst 38h			;bf25	ff 	. 
	ei			;bf26	fb 	. 
	jp m,l7effh		;bf27	fa ff 7e 	. . ~ 
	rst 30h			;bf2a	f7 	. 
	rst 30h			;bf2b	f7 	. 
	rst 38h			;bf2c	ff 	. 
	ccf			;bf2d	3f 	? 
	rst 38h			;bf2e	ff 	. 
	defb 0fdh,0ffh,01dh	;illegal sequence		;bf2f	fd ff 1d 	. . . 
	rst 38h			;bf32	ff 	. 
	and a			;bf33	a7 	. 
	rst 38h			;bf34	ff 	. 
	ld bc,lb8ffh		;bf35	01 ff b8 	. . . 
	rst 38h			;bf38	ff 	. 
	ld (bc),a			;bf39	02 	. 
	rst 38h			;bf3a	ff 	. 
	ret p			;bf3b	f0 	. 
	rst 38h			;bf3c	ff 	. 
	nop			;bf3d	00 	. 
	rst 38h			;bf3e	ff 	. 
	ld b,b			;bf3f	40 	@ 
	rst 38h			;bf40	ff 	. 
	nop			;bf41	00 	. 
	rst 38h			;bf42	ff 	. 
	nop			;bf43	00 	. 
	rst 38h			;bf44	ff 	. 
	nop			;bf45	00 	. 
	rst 38h			;bf46	ff 	. 
	nop			;bf47	00 	. 
lbf48h:
	rst 38h			;bf48	ff 	. 
	nop			;bf49	00 	. 
	rst 38h			;bf4a	ff 	. 
	ld c,0ffh		;bf4b	0e ff 	. . 
	nop			;bf4d	00 	. 
	rst 38h			;bf4e	ff 	. 
	ld a,d			;bf4f	7a 	z 
	rst 38h			;bf50	ff 	. 
	ld bc,lbeffh		;bf51	01 ff be 	. . . 
	rst 38h			;bf54	ff 	. 
	inc bc			;bf55	03 	. 
	rst 38h			;bf56	ff 	. 
	cp h			;bf57	bc 	. 
	rst 38h			;bf58	ff 	. 
	inc bc			;bf59	03 	. 
	rst 38h			;bf5a	ff 	. 
	call m,00fffh		;bf5b	fc ff 0f 	. . . 
	rst 38h			;bf5e	ff 	. 
	push hl			;bf5f	e5 	. 
	rst 38h			;bf60	ff 	. 
	rra			;bf61	1f 	. 
	rst 38h			;bf62	ff 	. 
	sbc a,0ffh		;bf63	de ff 	. . 
	ccf			;bf65	3f 	? 
	rst 38h			;bf66	ff 	. 
	defb 0fdh,0e7h,067h	;illegal sequence		;bf67	fd e7 67 	. . g 
	rst 38h			;bf6a	ff 	. 
	cp 0efh		;bf6b	fe ef 	. . 
	ld l,a			;bf6d	6f 	o 
	rst 38h			;bf6e	ff 	. 
	adc a,b			;bf6f	88 	. 
	rst 38h			;bf70	ff 	. 
	ld a,a			;bf71	7f 	 
	rst 38h			;bf72	ff 	. 
	adc a,b			;bf73	88 	. 
	rst 38h			;bf74	ff 	. 
	ld a,a			;bf75	7f 	 
	rst 38h			;bf76	ff 	. 
	add a,b			;bf77	80 	. 
	rst 38h			;bf78	ff 	. 
	ccf			;bf79	3f 	? 
	rst 38h			;bf7a	ff 	. 
	nop			;bf7b	00 	. 
	rst 38h			;bf7c	ff 	. 
	ld c,0ffh		;bf7d	0e ff 	. . 
	nop			;bf7f	00 	. 
	rst 38h			;bf80	ff 	. 
	nop			;bf81	00 	. 
	rst 38h			;bf82	ff 	. 
	nop			;bf83	00 	. 
	rst 38h			;bf84	ff 	. 
	nop			;bf85	00 	. 
	rst 38h			;bf86	ff 	. 
	nop			;bf87	00 	. 
	rst 38h			;bf88	ff 	. 
	ld (hl),b			;bf89	70 	p 
	rst 38h			;bf8a	ff 	. 
	nop			;bf8b	00 	. 
	rst 38h			;bf8c	ff 	. 
	ld e,h			;bf8d	5c 	\ 
	rst 38h			;bf8e	ff 	. 
	nop			;bf8f	00 	. 
	rst 38h			;bf90	ff 	. 
	ld a,h			;bf91	7c 	| 
	rst 38h			;bf92	ff 	. 
	nop			;bf93	00 	. 
	rst 38h			;bf94	ff 	. 
	ccf			;bf95	3f 	? 
	rst 38h			;bf96	ff 	. 
	ret nz			;bf97	c0 	. 
	rst 38h			;bf98	ff 	. 
	ccf			;bf99	3f 	? 
	rst 38h			;bf9a	ff 	. 
	ret nz			;bf9b	c0 	. 
	rst 38h			;bf9c	ff 	. 
	and a			;bf9d	a7 	. 
	rst 38h			;bf9e	ff 	. 
	ret p			;bf9f	f0 	. 
	rst 38h			;bfa0	ff 	. 
	ld a,e			;bfa1	7b 	{ 
	rst 38h			;bfa2	ff 	. 
	ret m			;bfa3	f8 	. 
	rst 38h			;bfa4	ff 	. 
	cp a			;bfa5	bf 	. 
	sbc a,a			;bfa6	9f 	. 
	sbc a,h			;bfa7	9c 	. 
	rst 38h			;bfa8	ff 	. 
	ld a,a			;bfa9	7f 	 
	rst 38h			;bfaa	ff 	. 
	cp 0ffh		;bfab	fe ff 	. . 
	ld de,lfeffh		;bfad	11 ff fe 	. . . 
	rst 38h			;bfb0	ff 	. 
	ld de,lfeffh		;bfb1	11 ff fe 	. . . 
	rst 38h			;bfb4	ff 	. 
	ld bc,lfeffh		;bfb5	01 ff fe 	. . . 
	rst 38h			;bfb8	ff 	. 
	nop			;bfb9	00 	. 
	rst 38h			;bfba	ff 	. 
	call m,000ffh		;bfbb	fc ff 00 	. . . 
	rst 38h			;bfbe	ff 	. 
	ld (hl),b			;bfbf	70 	p 
	rst 38h			;bfc0	ff 	. 
	nop			;bfc1	00 	. 
	rst 38h			;bfc2	ff 	. 
	nop			;bfc3	00 	. 
	rst 38h			;bfc4	ff 	. 
	nop			;bfc5	00 	. 
	rst 38h			;bfc6	ff 	. 
	nop			;bfc7	00 	. 
	rst 38h			;bfc8	ff 	. 
	nop			;bfc9	00 	. 
	rst 38h			;bfca	ff 	. 
	nop			;bfcb	00 	. 
	rst 38h			;bfcc	ff 	. 
	nop			;bfcd	00 	. 
	rst 38h			;bfce	ff 	. 
	ld e,0ffh		;bfcf	1e ff 	. . 
	nop			;bfd1	00 	. 
	rst 30h			;bfd2	f7 	. 
	scf			;bfd3	37 	7 
	rst 38h			;bfd4	ff 	. 
	nop			;bfd5	00 	. 
	rst 28h			;bfd6	ef 	. 
	ld l,a			;bfd7	6f 	o 
	rst 38h			;bfd8	ff 	. 
	ld bc,lffffh		;bfd9	01 ff ff 	. . . 
	rst 38h			;bfdc	ff 	. 
	rlca			;bfdd	07 	. 
	rst 38h			;bfde	ff 	. 
	rst 38h			;bfdf	ff 	. 
	rst 38h			;bfe0	ff 	. 
	ld a,a			;bfe1	7f 	 
	rst 38h			;bfe2	ff 	. 
	rst 38h			;bfe3	ff 	. 
	rst 18h			;bfe4	df 	. 
	rst 18h			;bfe5	df 	. 
	rst 38h			;bfe6	ff 	. 
	cp 0efh		;bfe7	fe ef 	. . 
	ex de,hl			;bfe9	eb 	. 
	rst 38h			;bfea	ff 	. 
	ld a,h			;bfeb	7c 	| 
	rst 38h			;bfec	ff 	. 
	ld a,e			;bfed	7b 	{ 
	rst 38h			;bfee	ff 	. 
	nop			;bfef	00 	. 
	rst 38h			;bff0	ff 	. 
	rst 0			;bff1	c7 	. 
	rst 38h			;bff2	ff 	. 
	add a,b			;bff3	80 	. 
	rst 38h			;bff4	ff 	. 
	dec a			;bff5	3d 	= 
	rst 38h			;bff6	ff 	. 
	ld b,b			;bff7	40 	@ 
	rst 38h			;bff8	ff 	. 
	dec bc			;bff9	0b 	. 
	rst 38h			;bffa	ff 	. 
	ld b,b			;bffb	40 	@ 
	rst 38h			;bffc	ff 	. 
	ld d,0ffh		;bffd	16 ff 	. . 
	ld b,b			;bfff	40 	@ 
	ccf			;c000	3f 	? 
	rrca			;c001	0f 	. 
	rrca			;c002	0f 	. 
	rlca			;c003	07 	. 
	inc bc			;c004	03 	. 
	inc bc			;c005	03 	. 
	rlca			;c006	07 	. 
	inc bc			;c007	03 	. 
	inc bc			;c008	03 	. 
	inc bc			;c009	03 	. 
	rlca			;c00a	07 	. 
	inc bc			;c00b	03 	. 
	inc bc			;c00c	03 	. 
	rlca			;c00d	07 	. 
	inc bc			;c00e	03 	. 
	inc bc			;c00f	03 	. 
	rlca			;c010	07 	. 
	inc bc			;c011	03 	. 
	inc bc			;c012	03 	. 
	inc bc			;c013	03 	. 
	rlca			;c014	07 	. 
	inc bc			;c015	03 	. 
	inc bc			;c016	03 	. 
lc017h:
	inc bc			;c017	03 	. 
	rlca			;c018	07 	. 
	inc bc			;c019	03 	. 
	inc bc			;c01a	03 	. 
	rlca			;c01b	07 	. 
	inc bc			;c01c	03 	. 
	inc bc			;c01d	03 	. 
	rlca			;c01e	07 	. 
	inc bc			;c01f	03 	. 
	inc bc			;c020	03 	. 
	rlca			;c021	07 	. 
	inc bc			;c022	03 	. 
	inc bc			;c023	03 	. 
	rlca			;c024	07 	. 
	inc bc			;c025	03 	. 
	inc bc			;c026	03 	. 
	rlca			;c027	07 	. 
	rrca			;c028	0f 	. 
	rrca			;c029	0f 	. 
	rrca			;c02a	0f 	. 
	rrca			;c02b	0f 	. 
	rlca			;c02c	07 	. 
	inc bc			;c02d	03 	. 
	inc bc			;c02e	03 	. 
	rlca			;c02f	07 	. 
	inc bc			;c030	03 	. 
	inc bc			;c031	03 	. 
	rlca			;c032	07 	. 
	inc bc			;c033	03 	. 
	inc bc			;c034	03 	. 
	rlca			;c035	07 	. 
	inc bc			;c036	03 	. 
	inc bc			;c037	03 	. 
	rlca			;c038	07 	. 
	inc bc			;c039	03 	. 
	inc bc			;c03a	03 	. 
	rlca			;c03b	07 	. 
	inc bc			;c03c	03 	. 
	inc bc			;c03d	03 	. 
	rlca			;c03e	07 	. 
	inc bc			;c03f	03 	. 
	inc bc			;c040	03 	. 
	inc bc			;c041	03 	. 
	rlca			;c042	07 	. 
	inc bc			;c043	03 	. 
	inc bc			;c044	03 	. 
	rlca			;c045	07 	. 
	inc bc			;c046	03 	. 
	inc bc			;c047	03 	. 
	rlca			;c048	07 	. 
	inc bc			;c049	03 	. 
	inc bc			;c04a	03 	. 
	rlca			;c04b	07 	. 
	inc bc			;c04c	03 	. 
	inc bc			;c04d	03 	. 
	rlca			;c04e	07 	. 
	dec de			;c04f	1b 	. 
	dec de			;c050	1b 	. 
	rlca			;c051	07 	. 
	inc bc			;c052	03 	. 
	inc bc			;c053	03 	. 
	rlca			;c054	07 	. 
	inc bc			;c055	03 	. 
	inc bc			;c056	03 	. 
	rlca			;c057	07 	. 
	inc bc			;c058	03 	. 
	inc bc			;c059	03 	. 
	rlca			;c05a	07 	. 
	inc bc			;c05b	03 	. 
	inc bc			;c05c	03 	. 
	rlca			;c05d	07 	. 
	inc bc			;c05e	03 	. 
	inc bc			;c05f	03 	. 
	rrca			;c060	0f 	. 
	dec de			;c061	1b 	. 
	dec de			;c062	1b 	. 
	rrca			;c063	0f 	. 
	inc bc			;c064	03 	. 
	inc bc			;c065	03 	. 
	rlca			;c066	07 	. 
	inc bc			;c067	03 	. 
	inc bc			;c068	03 	. 
	rlca			;c069	07 	. 
	inc bc			;c06a	03 	. 
	inc bc			;c06b	03 	. 
	rra			;c06c	1f 	. 
	dec de			;c06d	1b 	. 
	dec sp			;c06e	3b 	; 
	dec de			;c06f	1b 	. 
	dec de			;c070	1b 	. 
	rra			;c071	1f 	. 
	inc bc			;c072	03 	. 
	inc bc			;c073	03 	. 
	rlca			;c074	07 	. 
	inc bc			;c075	03 	. 
	inc bc			;c076	03 	. 
	rlca			;c077	07 	. 
	inc bc			;c078	03 	. 
	inc bc			;c079	03 	. 
	rlca			;c07a	07 	. 
	inc bc			;c07b	03 	. 
	inc bc			;c07c	03 	. 
	rlca			;c07d	07 	. 
	rrca			;c07e	0f 	. 
	ccf			;c07f	3f 	? 
	rrca			;c080	0f 	. 
	nop			;c081	00 	. 
	nop			;c082	00 	. 
	nop			;c083	00 	. 
	nop			;c084	00 	. 
	nop			;c085	00 	. 
	nop			;c086	00 	. 
	nop			;c087	00 	. 
	nop			;c088	00 	. 
	nop			;c089	00 	. 
	nop			;c08a	00 	. 
	nop			;c08b	00 	. 
	nop			;c08c	00 	. 
	nop			;c08d	00 	. 
	nop			;c08e	00 	. 
	nop			;c08f	00 	. 
	nop			;c090	00 	. 
	nop			;c091	00 	. 
	nop			;c092	00 	. 
	nop			;c093	00 	. 
	nop			;c094	00 	. 
	nop			;c095	00 	. 
	nop			;c096	00 	. 
	nop			;c097	00 	. 
	nop			;c098	00 	. 
	nop			;c099	00 	. 
	nop			;c09a	00 	. 
	nop			;c09b	00 	. 
	nop			;c09c	00 	. 
	nop			;c09d	00 	. 
	nop			;c09e	00 	. 
	nop			;c09f	00 	. 
	nop			;c0a0	00 	. 
	nop			;c0a1	00 	. 
	nop			;c0a2	00 	. 
	nop			;c0a3	00 	. 
	nop			;c0a4	00 	. 
	nop			;c0a5	00 	. 
	nop			;c0a6	00 	. 
	nop			;c0a7	00 	. 
	inc bc			;c0a8	03 	. 
	nop			;c0a9	00 	. 
	nop			;c0aa	00 	. 
	nop			;c0ab	00 	. 
	nop			;c0ac	00 	. 
	nop			;c0ad	00 	. 
	nop			;c0ae	00 	. 
	nop			;c0af	00 	. 
	nop			;c0b0	00 	. 
	nop			;c0b1	00 	. 
	nop			;c0b2	00 	. 
	nop			;c0b3	00 	. 
	nop			;c0b4	00 	. 
	nop			;c0b5	00 	. 
	nop			;c0b6	00 	. 
	nop			;c0b7	00 	. 
	nop			;c0b8	00 	. 
	nop			;c0b9	00 	. 
	nop			;c0ba	00 	. 
	nop			;c0bb	00 	. 
	nop			;c0bc	00 	. 
	nop			;c0bd	00 	. 
	nop			;c0be	00 	. 
	nop			;c0bf	00 	. 
	nop			;c0c0	00 	. 
	nop			;c0c1	00 	. 
	nop			;c0c2	00 	. 
	nop			;c0c3	00 	. 
	nop			;c0c4	00 	. 
	nop			;c0c5	00 	. 
	nop			;c0c6	00 	. 
	nop			;c0c7	00 	. 
	inc bc			;c0c8	03 	. 
	nop			;c0c9	00 	. 
	nop			;c0ca	00 	. 
	nop			;c0cb	00 	. 
	nop			;c0cc	00 	. 
	nop			;c0cd	00 	. 
	nop			;c0ce	00 	. 
	nop			;c0cf	00 	. 
	nop			;c0d0	00 	. 
	nop			;c0d1	00 	. 
	nop			;c0d2	00 	. 
	nop			;c0d3	00 	. 
	nop			;c0d4	00 	. 
	nop			;c0d5	00 	. 
	nop			;c0d6	00 	. 
	nop			;c0d7	00 	. 
	nop			;c0d8	00 	. 
	nop			;c0d9	00 	. 
	nop			;c0da	00 	. 
	nop			;c0db	00 	. 
	nop			;c0dc	00 	. 
	nop			;c0dd	00 	. 
	nop			;c0de	00 	. 
	nop			;c0df	00 	. 
	nop			;c0e0	00 	. 
	nop			;c0e1	00 	. 
	nop			;c0e2	00 	. 
	nop			;c0e3	00 	. 
	nop			;c0e4	00 	. 
	nop			;c0e5	00 	. 
	nop			;c0e6	00 	. 
	nop			;c0e7	00 	. 
	nop			;c0e8	00 	. 
	nop			;c0e9	00 	. 
	nop			;c0ea	00 	. 
	nop			;c0eb	00 	. 
	nop			;c0ec	00 	. 
	nop			;c0ed	00 	. 
	nop			;c0ee	00 	. 
	nop			;c0ef	00 	. 
	nop			;c0f0	00 	. 
	nop			;c0f1	00 	. 
	nop			;c0f2	00 	. 
	nop			;c0f3	00 	. 
	nop			;c0f4	00 	. 
	nop			;c0f5	00 	. 
	nop			;c0f6	00 	. 
	nop			;c0f7	00 	. 
	nop			;c0f8	00 	. 
lc0f9h:
	nop			;c0f9	00 	. 
	nop			;c0fa	00 	. 
	nop			;c0fb	00 	. 
	nop			;c0fc	00 	. 
	nop			;c0fd	00 	. 
	nop			;c0fe	00 	. 
lc0ffh:
	rrca			;c0ff	0f 	. 
	rrca			;c100	0f 	. 
	nop			;c101	00 	. 
	nop			;c102	00 	. 
	nop			;c103	00 	. 
	nop			;c104	00 	. 
	nop			;c105	00 	. 
	nop			;c106	00 	. 
	nop			;c107	00 	. 
	nop			;c108	00 	. 
	nop			;c109	00 	. 
	nop			;c10a	00 	. 
	nop			;c10b	00 	. 
	nop			;c10c	00 	. 
	nop			;c10d	00 	. 
	nop			;c10e	00 	. 
	nop			;c10f	00 	. 
	nop			;c110	00 	. 
	nop			;c111	00 	. 
lc112h:
	nop			;c112	00 	. 
	nop			;c113	00 	. 
	nop			;c114	00 	. 
	nop			;c115	00 	. 
	nop			;c116	00 	. 
	nop			;c117	00 	. 
	nop			;c118	00 	. 
	nop			;c119	00 	. 
	nop			;c11a	00 	. 
	nop			;c11b	00 	. 
	nop			;c11c	00 	. 
	nop			;c11d	00 	. 
	nop			;c11e	00 	. 
	nop			;c11f	00 	. 
	nop			;c120	00 	. 
	nop			;c121	00 	. 
	nop			;c122	00 	. 
	nop			;c123	00 	. 
	nop			;c124	00 	. 
	nop			;c125	00 	. 
	nop			;c126	00 	. 
	nop			;c127	00 	. 
	inc bc			;c128	03 	. 
	nop			;c129	00 	. 
	nop			;c12a	00 	. 
	nop			;c12b	00 	. 
	nop			;c12c	00 	. 
	nop			;c12d	00 	. 
	nop			;c12e	00 	. 
	nop			;c12f	00 	. 
	nop			;c130	00 	. 
	nop			;c131	00 	. 
	nop			;c132	00 	. 
	nop			;c133	00 	. 
	nop			;c134	00 	. 
	nop			;c135	00 	. 
	nop			;c136	00 	. 
	nop			;c137	00 	. 
	nop			;c138	00 	. 
	nop			;c139	00 	. 
	nop			;c13a	00 	. 
	nop			;c13b	00 	. 
	nop			;c13c	00 	. 
	nop			;c13d	00 	. 
	nop			;c13e	00 	. 
	nop			;c13f	00 	. 
	nop			;c140	00 	. 
	nop			;c141	00 	. 
	nop			;c142	00 	. 
	nop			;c143	00 	. 
	nop			;c144	00 	. 
	nop			;c145	00 	. 
	nop			;c146	00 	. 
	nop			;c147	00 	. 
	inc bc			;c148	03 	. 
	nop			;c149	00 	. 
	nop			;c14a	00 	. 
	nop			;c14b	00 	. 
	nop			;c14c	00 	. 
	nop			;c14d	00 	. 
	nop			;c14e	00 	. 
	nop			;c14f	00 	. 
	nop			;c150	00 	. 
	nop			;c151	00 	. 
	nop			;c152	00 	. 
	nop			;c153	00 	. 
	nop			;c154	00 	. 
	nop			;c155	00 	. 
	nop			;c156	00 	. 
	nop			;c157	00 	. 
	nop			;c158	00 	. 
	nop			;c159	00 	. 
	nop			;c15a	00 	. 
	nop			;c15b	00 	. 
	nop			;c15c	00 	. 
	nop			;c15d	00 	. 
	nop			;c15e	00 	. 
	nop			;c15f	00 	. 
	nop			;c160	00 	. 
	nop			;c161	00 	. 
	nop			;c162	00 	. 
	nop			;c163	00 	. 
	nop			;c164	00 	. 
	nop			;c165	00 	. 
	nop			;c166	00 	. 
	nop			;c167	00 	. 
	nop			;c168	00 	. 
	nop			;c169	00 	. 
	nop			;c16a	00 	. 
	nop			;c16b	00 	. 
	nop			;c16c	00 	. 
	nop			;c16d	00 	. 
	nop			;c16e	00 	. 
	nop			;c16f	00 	. 
	nop			;c170	00 	. 
	nop			;c171	00 	. 
	nop			;c172	00 	. 
	nop			;c173	00 	. 
	nop			;c174	00 	. 
	nop			;c175	00 	. 
	nop			;c176	00 	. 
	nop			;c177	00 	. 
	nop			;c178	00 	. 
	nop			;c179	00 	. 
	nop			;c17a	00 	. 
	nop			;c17b	00 	. 
	nop			;c17c	00 	. 
	nop			;c17d	00 	. 
	nop			;c17e	00 	. 
	rlca			;c17f	07 	. 
	rlca			;c180	07 	. 
	nop			;c181	00 	. 
	nop			;c182	00 	. 
	nop			;c183	00 	. 
	nop			;c184	00 	. 
	nop			;c185	00 	. 
	nop			;c186	00 	. 
	nop			;c187	00 	. 
	nop			;c188	00 	. 
	nop			;c189	00 	. 
	nop			;c18a	00 	. 
	nop			;c18b	00 	. 
	nop			;c18c	00 	. 
	nop			;c18d	00 	. 
	nop			;c18e	00 	. 
	nop			;c18f	00 	. 
	nop			;c190	00 	. 
	nop			;c191	00 	. 
	nop			;c192	00 	. 
	nop			;c193	00 	. 
	nop			;c194	00 	. 
	nop			;c195	00 	. 
	nop			;c196	00 	. 
	nop			;c197	00 	. 
	nop			;c198	00 	. 
	nop			;c199	00 	. 
	nop			;c19a	00 	. 
	nop			;c19b	00 	. 
	nop			;c19c	00 	. 
	nop			;c19d	00 	. 
	nop			;c19e	00 	. 
	nop			;c19f	00 	. 
	nop			;c1a0	00 	. 
	nop			;c1a1	00 	. 
	nop			;c1a2	00 	. 
	nop			;c1a3	00 	. 
	nop			;c1a4	00 	. 
	nop			;c1a5	00 	. 
	nop			;c1a6	00 	. 
	nop			;c1a7	00 	. 
	inc bc			;c1a8	03 	. 
	nop			;c1a9	00 	. 
	nop			;c1aa	00 	. 
	nop			;c1ab	00 	. 
	nop			;c1ac	00 	. 
	nop			;c1ad	00 	. 
	nop			;c1ae	00 	. 
	nop			;c1af	00 	. 
	nop			;c1b0	00 	. 
	nop			;c1b1	00 	. 
	nop			;c1b2	00 	. 
	nop			;c1b3	00 	. 
	nop			;c1b4	00 	. 
	nop			;c1b5	00 	. 
	nop			;c1b6	00 	. 
	nop			;c1b7	00 	. 
	nop			;c1b8	00 	. 
	nop			;c1b9	00 	. 
	nop			;c1ba	00 	. 
	nop			;c1bb	00 	. 
	nop			;c1bc	00 	. 
	nop			;c1bd	00 	. 
	nop			;c1be	00 	. 
	nop			;c1bf	00 	. 
	nop			;c1c0	00 	. 
	nop			;c1c1	00 	. 
	nop			;c1c2	00 	. 
	nop			;c1c3	00 	. 
	nop			;c1c4	00 	. 
	nop			;c1c5	00 	. 
	nop			;c1c6	00 	. 
	nop			;c1c7	00 	. 
	inc bc			;c1c8	03 	. 
	nop			;c1c9	00 	. 
	nop			;c1ca	00 	. 
	nop			;c1cb	00 	. 
	nop			;c1cc	00 	. 
	nop			;c1cd	00 	. 
	nop			;c1ce	00 	. 
	nop			;c1cf	00 	. 
	nop			;c1d0	00 	. 
	nop			;c1d1	00 	. 
	nop			;c1d2	00 	. 
	nop			;c1d3	00 	. 
	nop			;c1d4	00 	. 
	nop			;c1d5	00 	. 
	nop			;c1d6	00 	. 
	nop			;c1d7	00 	. 
	nop			;c1d8	00 	. 
	nop			;c1d9	00 	. 
	nop			;c1da	00 	. 
	nop			;c1db	00 	. 
	nop			;c1dc	00 	. 
	nop			;c1dd	00 	. 
	nop			;c1de	00 	. 
	nop			;c1df	00 	. 
	nop			;c1e0	00 	. 
	nop			;c1e1	00 	. 
	nop			;c1e2	00 	. 
	nop			;c1e3	00 	. 
	nop			;c1e4	00 	. 
	nop			;c1e5	00 	. 
	nop			;c1e6	00 	. 
	nop			;c1e7	00 	. 
	nop			;c1e8	00 	. 
	nop			;c1e9	00 	. 
	nop			;c1ea	00 	. 
	nop			;c1eb	00 	. 
	nop			;c1ec	00 	. 
	nop			;c1ed	00 	. 
	nop			;c1ee	00 	. 
	nop			;c1ef	00 	. 
	nop			;c1f0	00 	. 
	nop			;c1f1	00 	. 
	nop			;c1f2	00 	. 
	nop			;c1f3	00 	. 
	nop			;c1f4	00 	. 
	nop			;c1f5	00 	. 
	nop			;c1f6	00 	. 
	nop			;c1f7	00 	. 
	nop			;c1f8	00 	. 
	nop			;c1f9	00 	. 
	nop			;c1fa	00 	. 
	nop			;c1fb	00 	. 
	nop			;c1fc	00 	. 
	nop			;c1fd	00 	. 
	nop			;c1fe	00 	. 
	inc bc			;c1ff	03 	. 
	inc bc			;c200	03 	. 
lc201h:
	nop			;c201	00 	. 
	nop			;c202	00 	. 
	nop			;c203	00 	. 
	nop			;c204	00 	. 
	nop			;c205	00 	. 
	nop			;c206	00 	. 
	nop			;c207	00 	. 
	nop			;c208	00 	. 
	nop			;c209	00 	. 
	nop			;c20a	00 	. 
	nop			;c20b	00 	. 
	nop			;c20c	00 	. 
	nop			;c20d	00 	. 
	nop			;c20e	00 	. 
	nop			;c20f	00 	. 
	nop			;c210	00 	. 
	ld bc,00101h		;c211	01 01 01 	. . . 
	ld bc,00101h		;c214	01 01 01 	. . . 
	nop			;c217	00 	. 
	nop			;c218	00 	. 
	ld bc,00101h		;c219	01 01 01 	. . . 
	nop			;c21c	00 	. 
	nop			;c21d	00 	. 
	ld bc,00000h		;c21e	01 00 00 	. . . 
	nop			;c221	00 	. 
	ld bc,00000h		;c222	01 00 00 	. . . 
	nop			;c225	00 	. 
	nop			;c226	00 	. 
	nop			;c227	00 	. 
	inc bc			;c228	03 	. 
	nop			;c229	00 	. 
	nop			;c22a	00 	. 
	nop			;c22b	00 	. 
	nop			;c22c	00 	. 
	nop			;c22d	00 	. 
	nop			;c22e	00 	. 
	nop			;c22f	00 	. 
	nop			;c230	00 	. 
	nop			;c231	00 	. 
	nop			;c232	00 	. 
	nop			;c233	00 	. 
	nop			;c234	00 	. 
	nop			;c235	00 	. 
	nop			;c236	00 	. 
	nop			;c237	00 	. 
	nop			;c238	00 	. 
	nop			;c239	00 	. 
	nop			;c23a	00 	. 
	nop			;c23b	00 	. 
	nop			;c23c	00 	. 
	nop			;c23d	00 	. 
	nop			;c23e	00 	. 
	nop			;c23f	00 	. 
	nop			;c240	00 	. 
	nop			;c241	00 	. 
	nop			;c242	00 	. 
	nop			;c243	00 	. 
	ld bc,00000h		;c244	01 00 00 	. . . 
	nop			;c247	00 	. 
	inc bc			;c248	03 	. 
	nop			;c249	00 	. 
	nop			;c24a	00 	. 
	nop			;c24b	00 	. 
	nop			;c24c	00 	. 
	nop			;c24d	00 	. 
	nop			;c24e	00 	. 
	nop			;c24f	00 	. 
	nop			;c250	00 	. 
	nop			;c251	00 	. 
	nop			;c252	00 	. 
	nop			;c253	00 	. 
	nop			;c254	00 	. 
	nop			;c255	00 	. 
	nop			;c256	00 	. 
	nop			;c257	00 	. 
	nop			;c258	00 	. 
	nop			;c259	00 	. 
	nop			;c25a	00 	. 
	nop			;c25b	00 	. 
	nop			;c25c	00 	. 
	nop			;c25d	00 	. 
	nop			;c25e	00 	. 
	nop			;c25f	00 	. 
	nop			;c260	00 	. 
	nop			;c261	00 	. 
	nop			;c262	00 	. 
	nop			;c263	00 	. 
	nop			;c264	00 	. 
	nop			;c265	00 	. 
	nop			;c266	00 	. 
	nop			;c267	00 	. 
	nop			;c268	00 	. 
	nop			;c269	00 	. 
	nop			;c26a	00 	. 
	nop			;c26b	00 	. 
	nop			;c26c	00 	. 
	nop			;c26d	00 	. 
	nop			;c26e	00 	. 
	nop			;c26f	00 	. 
	nop			;c270	00 	. 
	nop			;c271	00 	. 
	nop			;c272	00 	. 
	nop			;c273	00 	. 
	nop			;c274	00 	. 
	nop			;c275	00 	. 
	nop			;c276	00 	. 
	nop			;c277	00 	. 
	nop			;c278	00 	. 
	nop			;c279	00 	. 
	nop			;c27a	00 	. 
	nop			;c27b	00 	. 
	nop			;c27c	00 	. 
	nop			;c27d	00 	. 
	nop			;c27e	00 	. 
	inc bc			;c27f	03 	. 
	inc bc			;c280	03 	. 
	nop			;c281	00 	. 
	nop			;c282	00 	. 
	nop			;c283	00 	. 
	nop			;c284	00 	. 
	nop			;c285	00 	. 
	nop			;c286	00 	. 
	nop			;c287	00 	. 
	nop			;c288	00 	. 
	nop			;c289	00 	. 
	nop			;c28a	00 	. 
	nop			;c28b	00 	. 
	nop			;c28c	00 	. 
	nop			;c28d	00 	. 
	nop			;c28e	00 	. 
	nop			;c28f	00 	. 
	nop			;c290	00 	. 
	ld bc,00000h		;c291	01 00 00 	. . . 
	nop			;c294	00 	. 
	nop			;c295	00 	. 
	ld bc,00000h		;c296	01 00 00 	. . . 
	ld bc,00000h		;c299	01 00 00 	. . . 
	nop			;c29c	00 	. 
	nop			;c29d	00 	. 
	ld bc,00000h		;c29e	01 00 00 	. . . 
	nop			;c2a1	00 	. 
	ld bc,00000h		;c2a2	01 00 00 	. . . 
	nop			;c2a5	00 	. 
	nop			;c2a6	00 	. 
	nop			;c2a7	00 	. 
	inc bc			;c2a8	03 	. 
	nop			;c2a9	00 	. 
	nop			;c2aa	00 	. 
	nop			;c2ab	00 	. 
	nop			;c2ac	00 	. 
	nop			;c2ad	00 	. 
	nop			;c2ae	00 	. 
	nop			;c2af	00 	. 
	nop			;c2b0	00 	. 
	nop			;c2b1	00 	. 
	nop			;c2b2	00 	. 
	nop			;c2b3	00 	. 
	nop			;c2b4	00 	. 
	nop			;c2b5	00 	. 
	nop			;c2b6	00 	. 
	nop			;c2b7	00 	. 
	nop			;c2b8	00 	. 
	nop			;c2b9	00 	. 
	nop			;c2ba	00 	. 
	nop			;c2bb	00 	. 
	nop			;c2bc	00 	. 
	nop			;c2bd	00 	. 
	nop			;c2be	00 	. 
	nop			;c2bf	00 	. 
	inc bc			;c2c0	03 	. 
	nop			;c2c1	00 	. 
	nop			;c2c2	00 	. 
	nop			;c2c3	00 	. 
	nop			;c2c4	00 	. 
	nop			;c2c5	00 	. 
	nop			;c2c6	00 	. 
	nop			;c2c7	00 	. 
	inc bc			;c2c8	03 	. 
	nop			;c2c9	00 	. 
	nop			;c2ca	00 	. 
	nop			;c2cb	00 	. 
	ld bc,00101h		;c2cc	01 01 01 	. . . 
	ld bc,00101h		;c2cf	01 01 01 	. . . 
	nop			;c2d2	00 	. 
	nop			;c2d3	00 	. 
	nop			;c2d4	00 	. 
	nop			;c2d5	00 	. 
	nop			;c2d6	00 	. 
	nop			;c2d7	00 	. 
	nop			;c2d8	00 	. 
	nop			;c2d9	00 	. 
	inc bc			;c2da	03 	. 
	inc bc			;c2db	03 	. 
	rlca			;c2dc	07 	. 
	nop			;c2dd	00 	. 
	nop			;c2de	00 	. 
	nop			;c2df	00 	. 
	nop			;c2e0	00 	. 
	nop			;c2e1	00 	. 
	nop			;c2e2	00 	. 
	nop			;c2e3	00 	. 
	nop			;c2e4	00 	. 
	nop			;c2e5	00 	. 
	nop			;c2e6	00 	. 
	nop			;c2e7	00 	. 
	nop			;c2e8	00 	. 
	nop			;c2e9	00 	. 
	nop			;c2ea	00 	. 
	nop			;c2eb	00 	. 
	nop			;c2ec	00 	. 
	nop			;c2ed	00 	. 
	nop			;c2ee	00 	. 
	nop			;c2ef	00 	. 
	nop			;c2f0	00 	. 
	nop			;c2f1	00 	. 
	nop			;c2f2	00 	. 
	nop			;c2f3	00 	. 
	nop			;c2f4	00 	. 
	nop			;c2f5	00 	. 
	nop			;c2f6	00 	. 
	nop			;c2f7	00 	. 
	nop			;c2f8	00 	. 
	nop			;c2f9	00 	. 
	nop			;c2fa	00 	. 
	nop			;c2fb	00 	. 
	nop			;c2fc	00 	. 
	nop			;c2fd	00 	. 
	nop			;c2fe	00 	. 
	rlca			;c2ff	07 	. 
	rlca			;c300	07 	. 
	nop			;c301	00 	. 
	nop			;c302	00 	. 
	nop			;c303	00 	. 
	nop			;c304	00 	. 
	nop			;c305	00 	. 
	nop			;c306	00 	. 
	nop			;c307	00 	. 
	inc bc			;c308	03 	. 
	inc bc			;c309	03 	. 
	inc bc			;c30a	03 	. 
	inc bc			;c30b	03 	. 
	inc bc			;c30c	03 	. 
	nop			;c30d	00 	. 
	nop			;c30e	00 	. 
	nop			;c30f	00 	. 
	nop			;c310	00 	. 
	ld bc,00100h		;c311	01 00 01 	. . . 
	ld bc,00100h		;c314	01 00 01 	. . . 
	nop			;c317	00 	. 
	nop			;c318	00 	. 
	ld bc,00101h		;c319	01 01 01 	. . . 
	nop			;c31c	00 	. 
	nop			;c31d	00 	. 
	ld bc,00000h		;c31e	01 00 00 	. . . 
	nop			;c321	00 	. 
	ld bc,00000h		;c322	01 00 00 	. . . 
	nop			;c325	00 	. 
	nop			;c326	00 	. 
	nop			;c327	00 	. 
	inc bc			;c328	03 	. 
	nop			;c329	00 	. 
	nop			;c32a	00 	. 
	nop			;c32b	00 	. 
	nop			;c32c	00 	. 
	nop			;c32d	00 	. 
	nop			;c32e	00 	. 
	rrca			;c32f	0f 	. 
	ex af,af'			;c330	08 	. 
	ex af,af'			;c331	08 	. 
	rrca			;c332	0f 	. 
	nop			;c333	00 	. 
	nop			;c334	00 	. 
	nop			;c335	00 	. 
	nop			;c336	00 	. 
	nop			;c337	00 	. 
	nop			;c338	00 	. 
	nop			;c339	00 	. 
	nop			;c33a	00 	. 
	nop			;c33b	00 	. 
	nop			;c33c	00 	. 
	nop			;c33d	00 	. 
	nop			;c33e	00 	. 
	nop			;c33f	00 	. 
	inc bc			;c340	03 	. 
	nop			;c341	00 	. 
	nop			;c342	00 	. 
	nop			;c343	00 	. 
	nop			;c344	00 	. 
	nop			;c345	00 	. 
	nop			;c346	00 	. 
	nop			;c347	00 	. 
	inc bc			;c348	03 	. 
	nop			;c349	00 	. 
	nop			;c34a	00 	. 
	nop			;c34b	00 	. 
	ld bc,00f0fh		;c34c	01 0f 0f 	. . . 
	rrca			;c34f	0f 	. 
	rrca			;c350	0f 	. 
	ld bc,00000h		;c351	01 00 00 	. . . 
	nop			;c354	00 	. 
	nop			;c355	00 	. 
	nop			;c356	00 	. 
	nop			;c357	00 	. 
	nop			;c358	00 	. 
	nop			;c359	00 	. 
	nop			;c35a	00 	. 
	nop			;c35b	00 	. 
	dec c			;c35c	0d 	. 
	nop			;c35d	00 	. 
	nop			;c35e	00 	. 
	nop			;c35f	00 	. 
	nop			;c360	00 	. 
	nop			;c361	00 	. 
	nop			;c362	00 	. 
	nop			;c363	00 	. 
	nop			;c364	00 	. 
	nop			;c365	00 	. 
	nop			;c366	00 	. 
	nop			;c367	00 	. 
	nop			;c368	00 	. 
	nop			;c369	00 	. 
	nop			;c36a	00 	. 
	nop			;c36b	00 	. 
	nop			;c36c	00 	. 
	nop			;c36d	00 	. 
	nop			;c36e	00 	. 
	nop			;c36f	00 	. 
	nop			;c370	00 	. 
	nop			;c371	00 	. 
	nop			;c372	00 	. 
	nop			;c373	00 	. 
	nop			;c374	00 	. 
	nop			;c375	00 	. 
	nop			;c376	00 	. 
	nop			;c377	00 	. 
	nop			;c378	00 	. 
	nop			;c379	00 	. 
	nop			;c37a	00 	. 
	nop			;c37b	00 	. 
	nop			;c37c	00 	. 
	nop			;c37d	00 	. 
	nop			;c37e	00 	. 
	inc bc			;c37f	03 	. 
	inc bc			;c380	03 	. 
	nop			;c381	00 	. 
	nop			;c382	00 	. 
	nop			;c383	00 	. 
	nop			;c384	00 	. 
	nop			;c385	00 	. 
	nop			;c386	00 	. 
	nop			;c387	00 	. 
	nop			;c388	00 	. 
	nop			;c389	00 	. 
	nop			;c38a	00 	. 
	nop			;c38b	00 	. 
	ld (bc),a			;c38c	02 	. 
	nop			;c38d	00 	. 
	nop			;c38e	00 	. 
	nop			;c38f	00 	. 
	nop			;c390	00 	. 
	ld bc,00100h		;c391	01 00 01 	. . . 
	nop			;c394	00 	. 
	nop			;c395	00 	. 
	ld bc,00000h		;c396	01 00 00 	. . . 
	nop			;c399	00 	. 
	nop			;c39a	00 	. 
	ld bc,00000h		;c39b	01 00 00 	. . . 
	ld bc,00000h		;c39e	01 00 00 	. . . 
	nop			;c3a1	00 	. 
	ld bc,00000h		;c3a2	01 00 00 	. . . 
	nop			;c3a5	00 	. 
	nop			;c3a6	00 	. 
	nop			;c3a7	00 	. 
	nop			;c3a8	00 	. 
	nop			;c3a9	00 	. 
	nop			;c3aa	00 	. 
	nop			;c3ab	00 	. 
	nop			;c3ac	00 	. 
	nop			;c3ad	00 	. 
	nop			;c3ae	00 	. 
	ex af,af'			;c3af	08 	. 
	nop			;c3b0	00 	. 
	nop			;c3b1	00 	. 
	nop			;c3b2	00 	. 
	nop			;c3b3	00 	. 
	nop			;c3b4	00 	. 
	nop			;c3b5	00 	. 
	nop			;c3b6	00 	. 
	nop			;c3b7	00 	. 
	rra			;c3b8	1f 	. 
	nop			;c3b9	00 	. 
	inc bc			;c3ba	03 	. 
	ld bc,00000h		;c3bb	01 00 00 	. . . 
	nop			;c3be	00 	. 
	nop			;c3bf	00 	. 
	rlca			;c3c0	07 	. 
	nop			;c3c1	00 	. 
	nop			;c3c2	00 	. 
	ld bc,00000h		;c3c3	01 00 00 	. . . 
	nop			;c3c6	00 	. 
	nop			;c3c7	00 	. 
	inc bc			;c3c8	03 	. 
	nop			;c3c9	00 	. 
	nop			;c3ca	00 	. 
	nop			;c3cb	00 	. 
	ld bc,00301h		;c3cc	01 01 03 	. . . 
	rlca			;c3cf	07 	. 
	rrca			;c3d0	0f 	. 
	ld bc,00000h		;c3d1	01 00 00 	. . . 
	nop			;c3d4	00 	. 
	nop			;c3d5	00 	. 
	nop			;c3d6	00 	. 
	nop			;c3d7	00 	. 
	nop			;c3d8	00 	. 
	nop			;c3d9	00 	. 
	nop			;c3da	00 	. 
	nop			;c3db	00 	. 
	rra			;c3dc	1f 	. 
	djnz lc3efh		;c3dd	10 10 	. . 
	djnz lc3f1h		;c3df	10 10 	. . 
	djnz lc3f3h		;c3e1	10 10 	. . 
	djnz lc3f5h		;c3e3	10 10 	. . 
	rra			;c3e5	1f 	. 
	nop			;c3e6	00 	. 
	nop			;c3e7	00 	. 
	nop			;c3e8	00 	. 
	nop			;c3e9	00 	. 
	nop			;c3ea	00 	. 
	nop			;c3eb	00 	. 
	nop			;c3ec	00 	. 
	nop			;c3ed	00 	. 
	nop			;c3ee	00 	. 
lc3efh:
	nop			;c3ef	00 	. 
	nop			;c3f0	00 	. 
lc3f1h:
	nop			;c3f1	00 	. 
	nop			;c3f2	00 	. 
lc3f3h:
	nop			;c3f3	00 	. 
	nop			;c3f4	00 	. 
lc3f5h:
	nop			;c3f5	00 	. 
	nop			;c3f6	00 	. 
	nop			;c3f7	00 	. 
	nop			;c3f8	00 	. 
	nop			;c3f9	00 	. 
	nop			;c3fa	00 	. 
	nop			;c3fb	00 	. 
	nop			;c3fc	00 	. 
	nop			;c3fd	00 	. 
	nop			;c3fe	00 	. 
	inc bc			;c3ff	03 	. 
	inc bc			;c400	03 	. 
	nop			;c401	00 	. 
	nop			;c402	00 	. 
	nop			;c403	00 	. 
	nop			;c404	00 	. 
	nop			;c405	00 	. 
	nop			;c406	00 	. 
	nop			;c407	00 	. 
	nop			;c408	00 	. 
sub_c409h:
	nop			;c409	00 	. 
	nop			;c40a	00 	. 
	nop			;c40b	00 	. 
	ld (bc),a			;c40c	02 	. 
	nop			;c40d	00 	. 
	nop			;c40e	00 	. 
	nop			;c40f	00 	. 
	nop			;c410	00 	. 
	ld bc,00100h		;c411	01 00 01 	. . . 
	ld bc,00100h		;c414	01 00 01 	. . . 
	nop			;c417	00 	. 
	nop			;c418	00 	. 
	nop			;c419	00 	. 
	nop			;c41a	00 	. 
	ld bc,00000h		;c41b	01 00 00 	. . . 
	ld bc,00100h		;c41e	01 00 01 	. . . 
	nop			;c421	00 	. 
	ld bc,00000h		;c422	01 00 00 	. . . 
	nop			;c425	00 	. 
	nop			;c426	00 	. 
	nop			;c427	00 	. 
	nop			;c428	00 	. 
	nop			;c429	00 	. 
	nop			;c42a	00 	. 
	nop			;c42b	00 	. 
	nop			;c42c	00 	. 
	nop			;c42d	00 	. 
	nop			;c42e	00 	. 
	ex af,af'			;c42f	08 	. 
	nop			;c430	00 	. 
	nop			;c431	00 	. 
	nop			;c432	00 	. 
	nop			;c433	00 	. 
	nop			;c434	00 	. 
	nop			;c435	00 	. 
	nop			;c436	00 	. 
	nop			;c437	00 	. 
	nop			;c438	00 	. 
	nop			;c439	00 	. 
	nop			;c43a	00 	. 
	nop			;c43b	00 	. 
	nop			;c43c	00 	. 
	nop			;c43d	00 	. 
	nop			;c43e	00 	. 
	nop			;c43f	00 	. 
	inc c			;c440	0c 	. 
	nop			;c441	00 	. 
	nop			;c442	00 	. 
	nop			;c443	00 	. 
	nop			;c444	00 	. 
	nop			;c445	00 	. 
	nop			;c446	00 	. 
	nop			;c447	00 	. 
	inc bc			;c448	03 	. 
	nop			;c449	00 	. 
	nop			;c44a	00 	. 
	nop			;c44b	00 	. 
	ld bc,00f0fh		;c44c	01 0f 0f 	. . . 
	rrca			;c44f	0f 	. 
	rrca			;c450	0f 	. 
	ld bc,00000h		;c451	01 00 00 	. . . 
	nop			;c454	00 	. 
	nop			;c455	00 	. 
	nop			;c456	00 	. 
	nop			;c457	00 	. 
	nop			;c458	00 	. 
	nop			;c459	00 	. 
	nop			;c45a	00 	. 
	nop			;c45b	00 	. 
	jr nc,lc46eh		;c45c	30 10 	0 . 
	nop			;c45e	00 	. 
	djnz lc471h		;c45f	10 10 	. . 
	nop			;c461	00 	. 
	djnz lc474h		;c462	10 10 	. . 
	nop			;c464	00 	. 
	djnz lc467h		;c465	10 00 	. . 
lc467h:
	nop			;c467	00 	. 
	nop			;c468	00 	. 
	nop			;c469	00 	. 
	nop			;c46a	00 	. 
	nop			;c46b	00 	. 
	nop			;c46c	00 	. 
	nop			;c46d	00 	. 
lc46eh:
	nop			;c46e	00 	. 
	nop			;c46f	00 	. 
	nop			;c470	00 	. 
lc471h:
	nop			;c471	00 	. 
	nop			;c472	00 	. 
	nop			;c473	00 	. 
lc474h:
	nop			;c474	00 	. 
	nop			;c475	00 	. 
	nop			;c476	00 	. 
	nop			;c477	00 	. 
	nop			;c478	00 	. 
	nop			;c479	00 	. 
	nop			;c47a	00 	. 
	nop			;c47b	00 	. 
	nop			;c47c	00 	. 
	nop			;c47d	00 	. 
	nop			;c47e	00 	. 
	rlca			;c47f	07 	. 
	rlca			;c480	07 	. 
	nop			;c481	00 	. 
	nop			;c482	00 	. 
	nop			;c483	00 	. 
	nop			;c484	00 	. 
	nop			;c485	00 	. 
	nop			;c486	00 	. 
	nop			;c487	00 	. 
	nop			;c488	00 	. 
	nop			;c489	00 	. 
	nop			;c48a	00 	. 
	nop			;c48b	00 	. 
	inc bc			;c48c	03 	. 
	nop			;c48d	00 	. 
	nop			;c48e	00 	. 
	nop			;c48f	00 	. 
	nop			;c490	00 	. 
	ld bc,00000h		;c491	01 00 00 	. . . 
	nop			;c494	00 	. 
	nop			;c495	00 	. 
	ld bc,00000h		;c496	01 00 00 	. . . 
	ld bc,00101h		;c499	01 01 01 	. . . 
	nop			;c49c	00 	. 
	nop			;c49d	00 	. 
	ld bc,00101h		;c49e	01 01 01 	. . . 
	ld bc,00001h		;c4a1	01 01 00 	. . . 
	nop			;c4a4	00 	. 
	nop			;c4a5	00 	. 
	nop			;c4a6	00 	. 
	nop			;c4a7	00 	. 
	nop			;c4a8	00 	. 
	nop			;c4a9	00 	. 
	nop			;c4aa	00 	. 
	nop			;c4ab	00 	. 
	nop			;c4ac	00 	. 
	nop			;c4ad	00 	. 
	nop			;c4ae	00 	. 
	ex af,af'			;c4af	08 	. 
	nop			;c4b0	00 	. 
	nop			;c4b1	00 	. 
	nop			;c4b2	00 	. 
	nop			;c4b3	00 	. 
	nop			;c4b4	00 	. 
	nop			;c4b5	00 	. 
	nop			;c4b6	00 	. 
	nop			;c4b7	00 	. 
	nop			;c4b8	00 	. 
	nop			;c4b9	00 	. 
	nop			;c4ba	00 	. 
	nop			;c4bb	00 	. 
	nop			;c4bc	00 	. 
	nop			;c4bd	00 	. 
	nop			;c4be	00 	. 
	nop			;c4bf	00 	. 
	rra			;c4c0	1f 	. 
	nop			;c4c1	00 	. 
	nop			;c4c2	00 	. 
	nop			;c4c3	00 	. 
	nop			;c4c4	00 	. 
	nop			;c4c5	00 	. 
	nop			;c4c6	00 	. 
	nop			;c4c7	00 	. 
	inc bc			;c4c8	03 	. 
	nop			;c4c9	00 	. 
	nop			;c4ca	00 	. 
	nop			;c4cb	00 	. 
	ld bc,00901h		;c4cc	01 01 09 	. . . 
	add hl,bc			;c4cf	09 	. 
	ld bc,00001h		;c4d0	01 01 00 	. . . 
	nop			;c4d3	00 	. 
	nop			;c4d4	00 	. 
	nop			;c4d5	00 	. 
	nop			;c4d6	00 	. 
	nop			;c4d7	00 	. 
	nop			;c4d8	00 	. 
	nop			;c4d9	00 	. 
	nop			;c4da	00 	. 
	nop			;c4db	00 	. 
	jr nc,lc4eeh		;c4dc	30 10 	0 . 
	djnz lc4f0h		;c4de	10 10 	. . 
	nop			;c4e0	00 	. 
	djnz lc4e3h		;c4e1	10 00 	. . 
lc4e3h:
	djnz lc4f5h		;c4e3	10 10 	. . 
	djnz lc4e7h		;c4e5	10 00 	. . 
lc4e7h:
	nop			;c4e7	00 	. 
	nop			;c4e8	00 	. 
	nop			;c4e9	00 	. 
	nop			;c4ea	00 	. 
	nop			;c4eb	00 	. 
	nop			;c4ec	00 	. 
	nop			;c4ed	00 	. 
lc4eeh:
	nop			;c4ee	00 	. 
	nop			;c4ef	00 	. 
lc4f0h:
	nop			;c4f0	00 	. 
	nop			;c4f1	00 	. 
	nop			;c4f2	00 	. 
	rlca			;c4f3	07 	. 
	rlca			;c4f4	07 	. 
lc4f5h:
	rlca			;c4f5	07 	. 
	rlca			;c4f6	07 	. 
	nop			;c4f7	00 	. 
	nop			;c4f8	00 	. 
	nop			;c4f9	00 	. 
	nop			;c4fa	00 	. 
	nop			;c4fb	00 	. 
	nop			;c4fc	00 	. 
	nop			;c4fd	00 	. 
	nop			;c4fe	00 	. 
	inc bc			;c4ff	03 	. 
	inc bc			;c500	03 	. 
	nop			;c501	00 	. 
	nop			;c502	00 	. 
	nop			;c503	00 	. 
	ld bc,00000h		;c504	01 00 00 	. . . 
	nop			;c507	00 	. 
	nop			;c508	00 	. 
	nop			;c509	00 	. 
	nop			;c50a	00 	. 
	nop			;c50b	00 	. 
	inc bc			;c50c	03 	. 
	nop			;c50d	00 	. 
	nop			;c50e	00 	. 
	nop			;c50f	00 	. 
	nop			;c510	00 	. 
	ld bc,00101h		;c511	01 01 01 	. . . 
	ld bc,00101h		;c514	01 01 01 	. . . 
	nop			;c517	00 	. 
	nop			;c518	00 	. 
	ld bc,00101h		;c519	01 01 01 	. . . 
	nop			;c51c	00 	. 
	nop			;c51d	00 	. 
	ld bc,00101h		;c51e	01 01 01 	. . . 
	ld bc,00001h		;c521	01 01 00 	. . . 
	nop			;c524	00 	. 
	nop			;c525	00 	. 
	nop			;c526	00 	. 
	nop			;c527	00 	. 
	nop			;c528	00 	. 
	nop			;c529	00 	. 
	nop			;c52a	00 	. 
	nop			;c52b	00 	. 
	nop			;c52c	00 	. 
	nop			;c52d	00 	. 
	nop			;c52e	00 	. 
	ex af,af'			;c52f	08 	. 
	ccf			;c530	3f 	? 
	nop			;c531	00 	. 
	nop			;c532	00 	. 
	nop			;c533	00 	. 
	nop			;c534	00 	. 
	nop			;c535	00 	. 
	nop			;c536	00 	. 
	nop			;c537	00 	. 
	nop			;c538	00 	. 
	nop			;c539	00 	. 
	nop			;c53a	00 	. 
	nop			;c53b	00 	. 
	nop			;c53c	00 	. 
	nop			;c53d	00 	. 
	nop			;c53e	00 	. 
	nop			;c53f	00 	. 
	jr c,lc542h		;c540	38 00 	8 . 
lc542h:
	nop			;c542	00 	. 
	nop			;c543	00 	. 
	nop			;c544	00 	. 
	ld bc,00000h		;c545	01 00 00 	. . . 
	inc bc			;c548	03 	. 
	nop			;c549	00 	. 
	nop			;c54a	00 	. 
	nop			;c54b	00 	. 
	nop			;c54c	00 	. 
	nop			;c54d	00 	. 
	ex af,af'			;c54e	08 	. 
	ex af,af'			;c54f	08 	. 
	nop			;c550	00 	. 
	nop			;c551	00 	. 
	nop			;c552	00 	. 
	nop			;c553	00 	. 
	nop			;c554	00 	. 
	nop			;c555	00 	. 
	nop			;c556	00 	. 
	nop			;c557	00 	. 
	nop			;c558	00 	. 
	nop			;c559	00 	. 
	nop			;c55a	00 	. 
	nop			;c55b	00 	. 
	jr nc,lc56eh		;c55c	30 10 	0 . 
	nop			;c55e	00 	. 
	djnz lc571h		;c55f	10 10 	. . 
	djnz lc573h		;c561	10 10 	. . 
	djnz lc565h		;c563	10 00 	. . 
lc565h:
	djnz lc567h		;c565	10 00 	. . 
lc567h:
	nop			;c567	00 	. 
	nop			;c568	00 	. 
	nop			;c569	00 	. 
	nop			;c56a	00 	. 
	nop			;c56b	00 	. 
	nop			;c56c	00 	. 
	rra			;c56d	1f 	. 
lc56eh:
	rla			;c56e	17 	. 
	dec e			;c56f	1d 	. 
	rla			;c570	17 	. 
lc571h:
	dec e			;c571	1d 	. 
	rra			;c572	1f 	. 
lc573h:
	jr lc58fh		;c573	18 1a 	. . 
	ccf			;c575	3f 	? 
	rlca			;c576	07 	. 
	nop			;c577	00 	. 
	nop			;c578	00 	. 
	nop			;c579	00 	. 
	nop			;c57a	00 	. 
	nop			;c57b	00 	. 
	nop			;c57c	00 	. 
	nop			;c57d	00 	. 
	nop			;c57e	00 	. 
	inc bc			;c57f	03 	. 
	inc bc			;c580	03 	. 
	nop			;c581	00 	. 
	nop			;c582	00 	. 
	nop			;c583	00 	. 
	inc bc			;c584	03 	. 
	rra			;c585	1f 	. 
	rra			;c586	1f 	. 
	rra			;c587	1f 	. 
	nop			;c588	00 	. 
	nop			;c589	00 	. 
	nop			;c58a	00 	. 
	nop			;c58b	00 	. 
	rlca			;c58c	07 	. 
	nop			;c58d	00 	. 
	nop			;c58e	00 	. 
lc58fh:
	nop			;c58f	00 	. 
	nop			;c590	00 	. 
	nop			;c591	00 	. 
	nop			;c592	00 	. 
	nop			;c593	00 	. 
	nop			;c594	00 	. 
	nop			;c595	00 	. 
	nop			;c596	00 	. 
	nop			;c597	00 	. 
	nop			;c598	00 	. 
	nop			;c599	00 	. 
	nop			;c59a	00 	. 
	nop			;c59b	00 	. 
	nop			;c59c	00 	. 
	nop			;c59d	00 	. 
	nop			;c59e	00 	. 
	nop			;c59f	00 	. 
	nop			;c5a0	00 	. 
	nop			;c5a1	00 	. 
	nop			;c5a2	00 	. 
	nop			;c5a3	00 	. 
	nop			;c5a4	00 	. 
	nop			;c5a5	00 	. 
	nop			;c5a6	00 	. 
	nop			;c5a7	00 	. 
	inc bc			;c5a8	03 	. 
	nop			;c5a9	00 	. 
	nop			;c5aa	00 	. 
	nop			;c5ab	00 	. 
	nop			;c5ac	00 	. 
	nop			;c5ad	00 	. 
	nop			;c5ae	00 	. 
	ex af,af'			;c5af	08 	. 
	ex af,af'			;c5b0	08 	. 
	ex af,af'			;c5b1	08 	. 
	nop			;c5b2	00 	. 
	nop			;c5b3	00 	. 
	nop			;c5b4	00 	. 
	nop			;c5b5	00 	. 
	nop			;c5b6	00 	. 
	nop			;c5b7	00 	. 
	nop			;c5b8	00 	. 
	nop			;c5b9	00 	. 
	nop			;c5ba	00 	. 
	nop			;c5bb	00 	. 
	nop			;c5bc	00 	. 
	nop			;c5bd	00 	. 
	nop			;c5be	00 	. 
	nop			;c5bf	00 	. 
	ccf			;c5c0	3f 	? 
	nop			;c5c1	00 	. 
	nop			;c5c2	00 	. 
	nop			;c5c3	00 	. 
	nop			;c5c4	00 	. 
	nop			;c5c5	00 	. 
	nop			;c5c6	00 	. 
	nop			;c5c7	00 	. 
	inc bc			;c5c8	03 	. 
	nop			;c5c9	00 	. 
	nop			;c5ca	00 	. 
	nop			;c5cb	00 	. 
	nop			;c5cc	00 	. 
	nop			;c5cd	00 	. 
	ex af,af'			;c5ce	08 	. 
	ex af,af'			;c5cf	08 	. 
	nop			;c5d0	00 	. 
	nop			;c5d1	00 	. 
	nop			;c5d2	00 	. 
	nop			;c5d3	00 	. 
	nop			;c5d4	00 	. 
	nop			;c5d5	00 	. 
	nop			;c5d6	00 	. 
	nop			;c5d7	00 	. 
	nop			;c5d8	00 	. 
	nop			;c5d9	00 	. 
	nop			;c5da	00 	. 
	nop			;c5db	00 	. 
	rra			;c5dc	1f 	. 
	djnz lc5efh		;c5dd	10 10 	. . 
	djnz lc5f1h		;c5df	10 10 	. . 
	djnz lc5f3h		;c5e1	10 10 	. . 
	djnz lc5f5h		;c5e3	10 10 	. . 
	rra			;c5e5	1f 	. 
	nop			;c5e6	00 	. 
	nop			;c5e7	00 	. 
	nop			;c5e8	00 	. 
	nop			;c5e9	00 	. 
	nop			;c5ea	00 	. 
	nop			;c5eb	00 	. 
	nop			;c5ec	00 	. 
	nop			;c5ed	00 	. 
	nop			;c5ee	00 	. 
lc5efh:
	nop			;c5ef	00 	. 
	nop			;c5f0	00 	. 
lc5f1h:
	nop			;c5f1	00 	. 
	nop			;c5f2	00 	. 
lc5f3h:
	rrca			;c5f3	0f 	. 
	rlca			;c5f4	07 	. 
lc5f5h:
	scf			;c5f5	37 	7 
	rlca			;c5f6	07 	. 
	nop			;c5f7	00 	. 
	nop			;c5f8	00 	. 
	nop			;c5f9	00 	. 
	nop			;c5fa	00 	. 
	nop			;c5fb	00 	. 
	nop			;c5fc	00 	. 
	nop			;c5fd	00 	. 
	nop			;c5fe	00 	. 
	rlca			;c5ff	07 	. 
	rlca			;c600	07 	. 
	nop			;c601	00 	. 
	nop			;c602	00 	. 
	nop			;c603	00 	. 
	ld b,01ch		;c604	06 1c 	. . 
	djnz lc627h		;c606	10 1f 	. . 
	nop			;c608	00 	. 
	nop			;c609	00 	. 
	nop			;c60a	00 	. 
	nop			;c60b	00 	. 
	ld b,000h		;c60c	06 00 	. . 
	nop			;c60e	00 	. 
	nop			;c60f	00 	. 
	nop			;c610	00 	. 
	nop			;c611	00 	. 
	nop			;c612	00 	. 
	nop			;c613	00 	. 
	nop			;c614	00 	. 
	nop			;c615	00 	. 
	nop			;c616	00 	. 
	nop			;c617	00 	. 
	nop			;c618	00 	. 
	nop			;c619	00 	. 
	nop			;c61a	00 	. 
	nop			;c61b	00 	. 
	nop			;c61c	00 	. 
	nop			;c61d	00 	. 
	nop			;c61e	00 	. 
	nop			;c61f	00 	. 
	nop			;c620	00 	. 
	nop			;c621	00 	. 
	nop			;c622	00 	. 
	nop			;c623	00 	. 
	nop			;c624	00 	. 
	nop			;c625	00 	. 
	nop			;c626	00 	. 
lc627h:
	nop			;c627	00 	. 
	inc bc			;c628	03 	. 
	nop			;c629	00 	. 
	nop			;c62a	00 	. 
	nop			;c62b	00 	. 
	nop			;c62c	00 	. 
	nop			;c62d	00 	. 
	nop			;c62e	00 	. 
	nop			;c62f	00 	. 
	nop			;c630	00 	. 
	ex af,af'			;c631	08 	. 
	nop			;c632	00 	. 
	nop			;c633	00 	. 
	nop			;c634	00 	. 
	nop			;c635	00 	. 
	nop			;c636	00 	. 
	nop			;c637	00 	. 
	nop			;c638	00 	. 
	nop			;c639	00 	. 
	nop			;c63a	00 	. 
	nop			;c63b	00 	. 
	nop			;c63c	00 	. 
	nop			;c63d	00 	. 
	nop			;c63e	00 	. 
	nop			;c63f	00 	. 
	nop			;c640	00 	. 
	nop			;c641	00 	. 
	nop			;c642	00 	. 
	nop			;c643	00 	. 
	nop			;c644	00 	. 
	nop			;c645	00 	. 
	nop			;c646	00 	. 
	nop			;c647	00 	. 
	inc bc			;c648	03 	. 
	nop			;c649	00 	. 
	nop			;c64a	00 	. 
	nop			;c64b	00 	. 
	nop			;c64c	00 	. 
	nop			;c64d	00 	. 
	ex af,af'			;c64e	08 	. 
	ex af,af'			;c64f	08 	. 
	nop			;c650	00 	. 
	nop			;c651	00 	. 
	nop			;c652	00 	. 
	nop			;c653	00 	. 
	nop			;c654	00 	. 
	nop			;c655	00 	. 
	nop			;c656	00 	. 
	nop			;c657	00 	. 
	nop			;c658	00 	. 
	nop			;c659	00 	. 
	nop			;c65a	00 	. 
	nop			;c65b	00 	. 
	nop			;c65c	00 	. 
	nop			;c65d	00 	. 
	nop			;c65e	00 	. 
	nop			;c65f	00 	. 
	nop			;c660	00 	. 
	nop			;c661	00 	. 
	nop			;c662	00 	. 
	nop			;c663	00 	. 
	nop			;c664	00 	. 
	rra			;c665	1f 	. 
	nop			;c666	00 	. 
	nop			;c667	00 	. 
	nop			;c668	00 	. 
	nop			;c669	00 	. 
	nop			;c66a	00 	. 
	nop			;c66b	00 	. 
	nop			;c66c	00 	. 
	nop			;c66d	00 	. 
	nop			;c66e	00 	. 
	nop			;c66f	00 	. 
	nop			;c670	00 	. 
	nop			;c671	00 	. 
	nop			;c672	00 	. 
	nop			;c673	00 	. 
	nop			;c674	00 	. 
	ccf			;c675	3f 	? 
	nop			;c676	00 	. 
	nop			;c677	00 	. 
	nop			;c678	00 	. 
	nop			;c679	00 	. 
	nop			;c67a	00 	. 
	nop			;c67b	00 	. 
	nop			;c67c	00 	. 
	nop			;c67d	00 	. 
	nop			;c67e	00 	. 
	rrca			;c67f	0f 	. 
	inc bc			;c680	03 	. 
	nop			;c681	00 	. 
	nop			;c682	00 	. 
	nop			;c683	00 	. 
	inc bc			;c684	03 	. 
	rra			;c685	1f 	. 
	rra			;c686	1f 	. 
	rra			;c687	1f 	. 
	nop			;c688	00 	. 
	nop			;c689	00 	. 
	nop			;c68a	00 	. 
	nop			;c68b	00 	. 
	rlca			;c68c	07 	. 
	nop			;c68d	00 	. 
	nop			;c68e	00 	. 
	nop			;c68f	00 	. 
	nop			;c690	00 	. 
	nop			;c691	00 	. 
	nop			;c692	00 	. 
	nop			;c693	00 	. 
	nop			;c694	00 	. 
	nop			;c695	00 	. 
	nop			;c696	00 	. 
	nop			;c697	00 	. 
	nop			;c698	00 	. 
	nop			;c699	00 	. 
	nop			;c69a	00 	. 
	nop			;c69b	00 	. 
	nop			;c69c	00 	. 
	nop			;c69d	00 	. 
	nop			;c69e	00 	. 
	nop			;c69f	00 	. 
	nop			;c6a0	00 	. 
	nop			;c6a1	00 	. 
	nop			;c6a2	00 	. 
	nop			;c6a3	00 	. 
	nop			;c6a4	00 	. 
	nop			;c6a5	00 	. 
	nop			;c6a6	00 	. 
	nop			;c6a7	00 	. 
	inc bc			;c6a8	03 	. 
	nop			;c6a9	00 	. 
	nop			;c6aa	00 	. 
	nop			;c6ab	00 	. 
	nop			;c6ac	00 	. 
	nop			;c6ad	00 	. 
	nop			;c6ae	00 	. 
	nop			;c6af	00 	. 
	ccf			;c6b0	3f 	? 
	ex af,af'			;c6b1	08 	. 
	nop			;c6b2	00 	. 
	nop			;c6b3	00 	. 
	nop			;c6b4	00 	. 
	nop			;c6b5	00 	. 
	nop			;c6b6	00 	. 
	nop			;c6b7	00 	. 
	ld bc,00101h		;c6b8	01 01 01 	. . . 
	nop			;c6bb	00 	. 
	nop			;c6bc	00 	. 
	nop			;c6bd	00 	. 
	nop			;c6be	00 	. 
	nop			;c6bf	00 	. 
	jr nz,lc6c2h		;c6c0	20 00 	  . 
lc6c2h:
	nop			;c6c2	00 	. 
	nop			;c6c3	00 	. 
	nop			;c6c4	00 	. 
	nop			;c6c5	00 	. 
	nop			;c6c6	00 	. 
	nop			;c6c7	00 	. 
	inc bc			;c6c8	03 	. 
	nop			;c6c9	00 	. 
	nop			;c6ca	00 	. 
	nop			;c6cb	00 	. 
	nop			;c6cc	00 	. 
	nop			;c6cd	00 	. 
	ex af,af'			;c6ce	08 	. 
	ex af,af'			;c6cf	08 	. 
	nop			;c6d0	00 	. 
	nop			;c6d1	00 	. 
	nop			;c6d2	00 	. 
	nop			;c6d3	00 	. 
	nop			;c6d4	00 	. 
	nop			;c6d5	00 	. 
	nop			;c6d6	00 	. 
	nop			;c6d7	00 	. 
	nop			;c6d8	00 	. 
	nop			;c6d9	00 	. 
	nop			;c6da	00 	. 
	nop			;c6db	00 	. 
	nop			;c6dc	00 	. 
	nop			;c6dd	00 	. 
	nop			;c6de	00 	. 
	nop			;c6df	00 	. 
	nop			;c6e0	00 	. 
	nop			;c6e1	00 	. 
	nop			;c6e2	00 	. 
	nop			;c6e3	00 	. 
	nop			;c6e4	00 	. 
	rrca			;c6e5	0f 	. 
	nop			;c6e6	00 	. 
	nop			;c6e7	00 	. 
	nop			;c6e8	00 	. 
	nop			;c6e9	00 	. 
	nop			;c6ea	00 	. 
	nop			;c6eb	00 	. 
	nop			;c6ec	00 	. 
	nop			;c6ed	00 	. 
	nop			;c6ee	00 	. 
	nop			;c6ef	00 	. 
	nop			;c6f0	00 	. 
	nop			;c6f1	00 	. 
	nop			;c6f2	00 	. 
	nop			;c6f3	00 	. 
	nop			;c6f4	00 	. 
	ld (hl),000h		;c6f5	36 00 	6 . 
	nop			;c6f7	00 	. 
	nop			;c6f8	00 	. 
	nop			;c6f9	00 	. 
	nop			;c6fa	00 	. 
	nop			;c6fb	00 	. 
	nop			;c6fc	00 	. 
	nop			;c6fd	00 	. 
	nop			;c6fe	00 	. 
	rrca			;c6ff	0f 	. 
	inc bc			;c700	03 	. 
	nop			;c701	00 	. 
	nop			;c702	00 	. 
	nop			;c703	00 	. 
	nop			;c704	00 	. 
	nop			;c705	00 	. 
	nop			;c706	00 	. 
	nop			;c707	00 	. 
	nop			;c708	00 	. 
	nop			;c709	00 	. 
	nop			;c70a	00 	. 
	nop			;c70b	00 	. 
	inc bc			;c70c	03 	. 
	nop			;c70d	00 	. 
	nop			;c70e	00 	. 
	nop			;c70f	00 	. 
	nop			;c710	00 	. 
	nop			;c711	00 	. 
	nop			;c712	00 	. 
	nop			;c713	00 	. 
	nop			;c714	00 	. 
	nop			;c715	00 	. 
	nop			;c716	00 	. 
	nop			;c717	00 	. 
	nop			;c718	00 	. 
	nop			;c719	00 	. 
	nop			;c71a	00 	. 
	nop			;c71b	00 	. 
	nop			;c71c	00 	. 
	nop			;c71d	00 	. 
	nop			;c71e	00 	. 
	nop			;c71f	00 	. 
	nop			;c720	00 	. 
	nop			;c721	00 	. 
	nop			;c722	00 	. 
	nop			;c723	00 	. 
	nop			;c724	00 	. 
	nop			;c725	00 	. 
	nop			;c726	00 	. 
	nop			;c727	00 	. 
	inc bc			;c728	03 	. 
	nop			;c729	00 	. 
	nop			;c72a	00 	. 
	nop			;c72b	00 	. 
	nop			;c72c	00 	. 
	nop			;c72d	00 	. 
	nop			;c72e	00 	. 
	ex af,af'			;c72f	08 	. 
	ex af,af'			;c730	08 	. 
	ex af,af'			;c731	08 	. 
	nop			;c732	00 	. 
	nop			;c733	00 	. 
	nop			;c734	00 	. 
	nop			;c735	00 	. 
	nop			;c736	00 	. 
	nop			;c737	00 	. 
	ld bc,0013fh		;c738	01 3f 01 	. ? . 
	nop			;c73b	00 	. 
	nop			;c73c	00 	. 
	nop			;c73d	00 	. 
	nop			;c73e	00 	. 
	nop			;c73f	00 	. 
	jr nz,lc742h		;c740	20 00 	  . 
lc742h:
	nop			;c742	00 	. 
	nop			;c743	00 	. 
	nop			;c744	00 	. 
	nop			;c745	00 	. 
	nop			;c746	00 	. 
	nop			;c747	00 	. 
	inc bc			;c748	03 	. 
	nop			;c749	00 	. 
	nop			;c74a	00 	. 
	nop			;c74b	00 	. 
	nop			;c74c	00 	. 
	nop			;c74d	00 	. 
	ex af,af'			;c74e	08 	. 
	ex af,af'			;c74f	08 	. 
	nop			;c750	00 	. 
	nop			;c751	00 	. 
	nop			;c752	00 	. 
	nop			;c753	00 	. 
	nop			;c754	00 	. 
	nop			;c755	00 	. 
	nop			;c756	00 	. 
	nop			;c757	00 	. 
	nop			;c758	00 	. 
	nop			;c759	00 	. 
	nop			;c75a	00 	. 
	nop			;c75b	00 	. 
	nop			;c75c	00 	. 
	nop			;c75d	00 	. 
	nop			;c75e	00 	. 
	nop			;c75f	00 	. 
	nop			;c760	00 	. 
	nop			;c761	00 	. 
	nop			;c762	00 	. 
	inc bc			;c763	03 	. 
	inc bc			;c764	03 	. 
	rlca			;c765	07 	. 
	nop			;c766	00 	. 
	nop			;c767	00 	. 
	nop			;c768	00 	. 
	nop			;c769	00 	. 
	nop			;c76a	00 	. 
	nop			;c76b	00 	. 
	nop			;c76c	00 	. 
	nop			;c76d	00 	. 
	nop			;c76e	00 	. 
	nop			;c76f	00 	. 
	nop			;c770	00 	. 
	nop			;c771	00 	. 
	nop			;c772	00 	. 
	nop			;c773	00 	. 
	nop			;c774	00 	. 
	ccf			;c775	3f 	? 
	nop			;c776	00 	. 
	nop			;c777	00 	. 
	nop			;c778	00 	. 
	nop			;c779	00 	. 
	nop			;c77a	00 	. 
	nop			;c77b	00 	. 
	nop			;c77c	00 	. 
	nop			;c77d	00 	. 
	nop			;c77e	00 	. 
	rlca			;c77f	07 	. 
	rlca			;c780	07 	. 
	nop			;c781	00 	. 
	nop			;c782	00 	. 
	nop			;c783	00 	. 
	nop			;c784	00 	. 
	nop			;c785	00 	. 
	nop			;c786	00 	. 
	nop			;c787	00 	. 
	nop			;c788	00 	. 
	nop			;c789	00 	. 
	nop			;c78a	00 	. 
	nop			;c78b	00 	. 
	inc bc			;c78c	03 	. 
	nop			;c78d	00 	. 
	nop			;c78e	00 	. 
	nop			;c78f	00 	. 
	nop			;c790	00 	. 
	nop			;c791	00 	. 
	nop			;c792	00 	. 
	nop			;c793	00 	. 
	nop			;c794	00 	. 
	nop			;c795	00 	. 
	nop			;c796	00 	. 
	nop			;c797	00 	. 
	nop			;c798	00 	. 
	nop			;c799	00 	. 
	nop			;c79a	00 	. 
	nop			;c79b	00 	. 
	nop			;c79c	00 	. 
	nop			;c79d	00 	. 
	nop			;c79e	00 	. 
	nop			;c79f	00 	. 
	nop			;c7a0	00 	. 
	nop			;c7a1	00 	. 
	nop			;c7a2	00 	. 
	nop			;c7a3	00 	. 
	nop			;c7a4	00 	. 
	nop			;c7a5	00 	. 
	nop			;c7a6	00 	. 
	nop			;c7a7	00 	. 
	inc bc			;c7a8	03 	. 
	nop			;c7a9	00 	. 
	nop			;c7aa	00 	. 
	nop			;c7ab	00 	. 
	nop			;c7ac	00 	. 
	nop			;c7ad	00 	. 
	nop			;c7ae	00 	. 
	ex af,af'			;c7af	08 	. 
	nop			;c7b0	00 	. 
	nop			;c7b1	00 	. 
	nop			;c7b2	00 	. 
	nop			;c7b3	00 	. 
	nop			;c7b4	00 	. 
	nop			;c7b5	00 	. 
	nop			;c7b6	00 	. 
	nop			;c7b7	00 	. 
	ld bc,00101h		;c7b8	01 01 01 	. . . 
	nop			;c7bb	00 	. 
	nop			;c7bc	00 	. 
	nop			;c7bd	00 	. 
	nop			;c7be	00 	. 
	nop			;c7bf	00 	. 
	ccf			;c7c0	3f 	? 
	nop			;c7c1	00 	. 
	nop			;c7c2	00 	. 
	ld bc,00000h		;c7c3	01 00 00 	. . . 
	nop			;c7c6	00 	. 
	nop			;c7c7	00 	. 
	inc bc			;c7c8	03 	. 
	nop			;c7c9	00 	. 
	nop			;c7ca	00 	. 
	nop			;c7cb	00 	. 
	nop			;c7cc	00 	. 
	nop			;c7cd	00 	. 
	ex af,af'			;c7ce	08 	. 
	ex af,af'			;c7cf	08 	. 
	nop			;c7d0	00 	. 
	nop			;c7d1	00 	. 
	nop			;c7d2	00 	. 
	nop			;c7d3	00 	. 
	nop			;c7d4	00 	. 
	nop			;c7d5	00 	. 
	nop			;c7d6	00 	. 
	nop			;c7d7	00 	. 
	nop			;c7d8	00 	. 
	nop			;c7d9	00 	. 
	nop			;c7da	00 	. 
	nop			;c7db	00 	. 
	nop			;c7dc	00 	. 
	nop			;c7dd	00 	. 
	nop			;c7de	00 	. 
	nop			;c7df	00 	. 
	nop			;c7e0	00 	. 
	nop			;c7e1	00 	. 
	nop			;c7e2	00 	. 
	nop			;c7e3	00 	. 
	nop			;c7e4	00 	. 
	nop			;c7e5	00 	. 
	nop			;c7e6	00 	. 
	nop			;c7e7	00 	. 
	nop			;c7e8	00 	. 
	nop			;c7e9	00 	. 
	nop			;c7ea	00 	. 
	nop			;c7eb	00 	. 
	nop			;c7ec	00 	. 
	nop			;c7ed	00 	. 
	nop			;c7ee	00 	. 
	nop			;c7ef	00 	. 
	nop			;c7f0	00 	. 
	nop			;c7f1	00 	. 
	nop			;c7f2	00 	. 
	nop			;c7f3	00 	. 
	nop			;c7f4	00 	. 
	scf			;c7f5	37 	7 
	nop			;c7f6	00 	. 
	nop			;c7f7	00 	. 
	nop			;c7f8	00 	. 
	nop			;c7f9	00 	. 
	nop			;c7fa	00 	. 
	nop			;c7fb	00 	. 
	nop			;c7fc	00 	. 
	nop			;c7fd	00 	. 
	nop			;c7fe	00 	. 
	inc bc			;c7ff	03 	. 
	inc bc			;c800	03 	. 
	nop			;c801	00 	. 
	nop			;c802	00 	. 
	nop			;c803	00 	. 
	nop			;c804	00 	. 
	nop			;c805	00 	. 
	nop			;c806	00 	. 
	nop			;c807	00 	. 
	nop			;c808	00 	. 
	nop			;c809	00 	. 
	nop			;c80a	00 	. 
	nop			;c80b	00 	. 
	inc bc			;c80c	03 	. 
	nop			;c80d	00 	. 
	nop			;c80e	00 	. 
	nop			;c80f	00 	. 
	nop			;c810	00 	. 
	nop			;c811	00 	. 
	nop			;c812	00 	. 
	nop			;c813	00 	. 
	nop			;c814	00 	. 
	nop			;c815	00 	. 
	nop			;c816	00 	. 
	nop			;c817	00 	. 
	nop			;c818	00 	. 
	nop			;c819	00 	. 
	nop			;c81a	00 	. 
	nop			;c81b	00 	. 
	nop			;c81c	00 	. 
	nop			;c81d	00 	. 
	nop			;c81e	00 	. 
	nop			;c81f	00 	. 
	nop			;c820	00 	. 
	nop			;c821	00 	. 
	nop			;c822	00 	. 
	nop			;c823	00 	. 
	nop			;c824	00 	. 
	nop			;c825	00 	. 
	nop			;c826	00 	. 
	nop			;c827	00 	. 
	nop			;c828	00 	. 
	nop			;c829	00 	. 
	nop			;c82a	00 	. 
	nop			;c82b	00 	. 
	nop			;c82c	00 	. 
	nop			;c82d	00 	. 
	nop			;c82e	00 	. 
	ex af,af'			;c82f	08 	. 
	ccf			;c830	3f 	? 
	nop			;c831	00 	. 
	nop			;c832	00 	. 
	nop			;c833	00 	. 
	nop			;c834	00 	. 
	nop			;c835	00 	. 
	nop			;c836	00 	. 
	nop			;c837	00 	. 
	nop			;c838	00 	. 
	nop			;c839	00 	. 
	nop			;c83a	00 	. 
	nop			;c83b	00 	. 
	nop			;c83c	00 	. 
	nop			;c83d	00 	. 
	nop			;c83e	00 	. 
	nop			;c83f	00 	. 
	jr nz,lc842h		;c840	20 00 	  . 
lc842h:
	nop			;c842	00 	. 
	nop			;c843	00 	. 
	nop			;c844	00 	. 
	nop			;c845	00 	. 
	nop			;c846	00 	. 
	nop			;c847	00 	. 
	inc bc			;c848	03 	. 
	nop			;c849	00 	. 
	nop			;c84a	00 	. 
	nop			;c84b	00 	. 
	nop			;c84c	00 	. 
	nop			;c84d	00 	. 
	ex af,af'			;c84e	08 	. 
	ex af,af'			;c84f	08 	. 
	nop			;c850	00 	. 
	nop			;c851	00 	. 
	nop			;c852	00 	. 
	nop			;c853	00 	. 
	nop			;c854	00 	. 
	nop			;c855	00 	. 
	nop			;c856	00 	. 
	nop			;c857	00 	. 
	nop			;c858	00 	. 
	nop			;c859	00 	. 
	nop			;c85a	00 	. 
	ccf			;c85b	3f 	? 
	nop			;c85c	00 	. 
	nop			;c85d	00 	. 
	nop			;c85e	00 	. 
	nop			;c85f	00 	. 
	nop			;c860	00 	. 
	nop			;c861	00 	. 
	nop			;c862	00 	. 
	nop			;c863	00 	. 
	nop			;c864	00 	. 
	nop			;c865	00 	. 
	nop			;c866	00 	. 
	nop			;c867	00 	. 
	nop			;c868	00 	. 
	nop			;c869	00 	. 
	nop			;c86a	00 	. 
	nop			;c86b	00 	. 
	nop			;c86c	00 	. 
	nop			;c86d	00 	. 
	nop			;c86e	00 	. 
	nop			;c86f	00 	. 
	nop			;c870	00 	. 
	nop			;c871	00 	. 
	nop			;c872	00 	. 
	nop			;c873	00 	. 
	nop			;c874	00 	. 
	ccf			;c875	3f 	? 
	nop			;c876	00 	. 
	nop			;c877	00 	. 
	nop			;c878	00 	. 
	nop			;c879	00 	. 
	nop			;c87a	00 	. 
	nop			;c87b	00 	. 
	nop			;c87c	00 	. 
	nop			;c87d	00 	. 
	nop			;c87e	00 	. 
	inc bc			;c87f	03 	. 
	inc bc			;c880	03 	. 
	nop			;c881	00 	. 
	nop			;c882	00 	. 
	nop			;c883	00 	. 
	nop			;c884	00 	. 
	nop			;c885	00 	. 
	nop			;c886	00 	. 
	nop			;c887	00 	. 
	nop			;c888	00 	. 
	nop			;c889	00 	. 
	nop			;c88a	00 	. 
	nop			;c88b	00 	. 
	inc bc			;c88c	03 	. 
	nop			;c88d	00 	. 
	nop			;c88e	00 	. 
	nop			;c88f	00 	. 
	nop			;c890	00 	. 
	nop			;c891	00 	. 
	nop			;c892	00 	. 
	nop			;c893	00 	. 
	nop			;c894	00 	. 
	nop			;c895	00 	. 
	nop			;c896	00 	. 
	nop			;c897	00 	. 
	nop			;c898	00 	. 
	nop			;c899	00 	. 
	nop			;c89a	00 	. 
	nop			;c89b	00 	. 
	nop			;c89c	00 	. 
	nop			;c89d	00 	. 
	nop			;c89e	00 	. 
	nop			;c89f	00 	. 
	nop			;c8a0	00 	. 
	nop			;c8a1	00 	. 
	nop			;c8a2	00 	. 
	nop			;c8a3	00 	. 
	nop			;c8a4	00 	. 
	nop			;c8a5	00 	. 
	nop			;c8a6	00 	. 
	nop			;c8a7	00 	. 
	nop			;c8a8	00 	. 
	nop			;c8a9	00 	. 
	nop			;c8aa	00 	. 
	nop			;c8ab	00 	. 
	nop			;c8ac	00 	. 
	nop			;c8ad	00 	. 
	nop			;c8ae	00 	. 
	ex af,af'			;c8af	08 	. 
	ex af,af'			;c8b0	08 	. 
	ex af,af'			;c8b1	08 	. 
	nop			;c8b2	00 	. 
	nop			;c8b3	00 	. 
	nop			;c8b4	00 	. 
	nop			;c8b5	00 	. 
	nop			;c8b6	00 	. 
	nop			;c8b7	00 	. 
	nop			;c8b8	00 	. 
	nop			;c8b9	00 	. 
	nop			;c8ba	00 	. 
	nop			;c8bb	00 	. 
	nop			;c8bc	00 	. 
	nop			;c8bd	00 	. 
	nop			;c8be	00 	. 
	nop			;c8bf	00 	. 
	ccf			;c8c0	3f 	? 
	nop			;c8c1	00 	. 
	nop			;c8c2	00 	. 
	nop			;c8c3	00 	. 
	nop			;c8c4	00 	. 
	nop			;c8c5	00 	. 
	nop			;c8c6	00 	. 
	nop			;c8c7	00 	. 
	inc bc			;c8c8	03 	. 
	nop			;c8c9	00 	. 
	nop			;c8ca	00 	. 
	nop			;c8cb	00 	. 
	ld bc,00901h		;c8cc	01 01 09 	. . . 
	add hl,bc			;c8cf	09 	. 
	ld bc,00001h		;c8d0	01 01 00 	. . . 
	nop			;c8d3	00 	. 
	nop			;c8d4	00 	. 
	nop			;c8d5	00 	. 
	nop			;c8d6	00 	. 
	nop			;c8d7	00 	. 
	nop			;c8d8	00 	. 
	nop			;c8d9	00 	. 
	inc bc			;c8da	03 	. 
	dec sp			;c8db	3b 	; 
	ld (bc),a			;c8dc	02 	. 
	nop			;c8dd	00 	. 
	nop			;c8de	00 	. 
	nop			;c8df	00 	. 
	nop			;c8e0	00 	. 
	nop			;c8e1	00 	. 
	nop			;c8e2	00 	. 
	nop			;c8e3	00 	. 
	nop			;c8e4	00 	. 
	nop			;c8e5	00 	. 
	nop			;c8e6	00 	. 
	nop			;c8e7	00 	. 
	nop			;c8e8	00 	. 
	nop			;c8e9	00 	. 
	nop			;c8ea	00 	. 
	nop			;c8eb	00 	. 
	nop			;c8ec	00 	. 
	nop			;c8ed	00 	. 
	nop			;c8ee	00 	. 
	nop			;c8ef	00 	. 
	nop			;c8f0	00 	. 
	nop			;c8f1	00 	. 
	nop			;c8f2	00 	. 
	nop			;c8f3	00 	. 
	nop			;c8f4	00 	. 
	ld (hl),000h		;c8f5	36 00 	6 . 
	nop			;c8f7	00 	. 
	nop			;c8f8	00 	. 
	nop			;c8f9	00 	. 
	nop			;c8fa	00 	. 
	nop			;c8fb	00 	. 
	nop			;c8fc	00 	. 
	nop			;c8fd	00 	. 
	nop			;c8fe	00 	. 
	rlca			;c8ff	07 	. 
	rlca			;c900	07 	. 
	rlca			;c901	07 	. 
	inc bc			;c902	03 	. 
	inc bc			;c903	03 	. 
	inc bc			;c904	03 	. 
	inc bc			;c905	03 	. 
	rrca			;c906	0f 	. 
	nop			;c907	00 	. 
	nop			;c908	00 	. 
	nop			;c909	00 	. 
	nop			;c90a	00 	. 
	nop			;c90b	00 	. 
	inc bc			;c90c	03 	. 
	nop			;c90d	00 	. 
	nop			;c90e	00 	. 
	nop			;c90f	00 	. 
	nop			;c910	00 	. 
	nop			;c911	00 	. 
	nop			;c912	00 	. 
	nop			;c913	00 	. 
	nop			;c914	00 	. 
	nop			;c915	00 	. 
	nop			;c916	00 	. 
	nop			;c917	00 	. 
	nop			;c918	00 	. 
	nop			;c919	00 	. 
	nop			;c91a	00 	. 
	nop			;c91b	00 	. 
	nop			;c91c	00 	. 
	nop			;c91d	00 	. 
	nop			;c91e	00 	. 
	nop			;c91f	00 	. 
	nop			;c920	00 	. 
	nop			;c921	00 	. 
	nop			;c922	00 	. 
	nop			;c923	00 	. 
	nop			;c924	00 	. 
	nop			;c925	00 	. 
	nop			;c926	00 	. 
	nop			;c927	00 	. 
	nop			;c928	00 	. 
	nop			;c929	00 	. 
	nop			;c92a	00 	. 
	nop			;c92b	00 	. 
	nop			;c92c	00 	. 
	nop			;c92d	00 	. 
	nop			;c92e	00 	. 
	nop			;c92f	00 	. 
	nop			;c930	00 	. 
	ex af,af'			;c931	08 	. 
	nop			;c932	00 	. 
	nop			;c933	00 	. 
	nop			;c934	00 	. 
	nop			;c935	00 	. 
	nop			;c936	00 	. 
	nop			;c937	00 	. 
	nop			;c938	00 	. 
	nop			;c939	00 	. 
	nop			;c93a	00 	. 
	nop			;c93b	00 	. 
	nop			;c93c	00 	. 
	nop			;c93d	00 	. 
	nop			;c93e	00 	. 
	nop			;c93f	00 	. 
	jr nz,lc942h		;c940	20 00 	  . 
lc942h:
	nop			;c942	00 	. 
	nop			;c943	00 	. 
	nop			;c944	00 	. 
	nop			;c945	00 	. 
	nop			;c946	00 	. 
	nop			;c947	00 	. 
	inc bc			;c948	03 	. 
	nop			;c949	00 	. 
	nop			;c94a	00 	. 
	nop			;c94b	00 	. 
	ld bc,00f0fh		;c94c	01 0f 0f 	. . . 
	rrca			;c94f	0f 	. 
	rrca			;c950	0f 	. 
	ld bc,00000h		;c951	01 00 00 	. . . 
	nop			;c954	00 	. 
	nop			;c955	00 	. 
	nop			;c956	00 	. 
	nop			;c957	00 	. 
	nop			;c958	00 	. 
	nop			;c959	00 	. 
	inc bc			;c95a	03 	. 
	ccf			;c95b	3f 	? 
	inc b			;c95c	04 	. 
	nop			;c95d	00 	. 
	nop			;c95e	00 	. 
	nop			;c95f	00 	. 
	nop			;c960	00 	. 
	nop			;c961	00 	. 
	nop			;c962	00 	. 
	nop			;c963	00 	. 
	nop			;c964	00 	. 
	nop			;c965	00 	. 
	nop			;c966	00 	. 
	nop			;c967	00 	. 
	nop			;c968	00 	. 
	nop			;c969	00 	. 
	nop			;c96a	00 	. 
	nop			;c96b	00 	. 
	nop			;c96c	00 	. 
	nop			;c96d	00 	. 
	nop			;c96e	00 	. 
	nop			;c96f	00 	. 
	nop			;c970	00 	. 
	nop			;c971	00 	. 
lc972h:
	nop			;c972	00 	. 
	nop			;c973	00 	. 
	nop			;c974	00 	. 
	ccf			;c975	3f 	? 
	nop			;c976	00 	. 
	nop			;c977	00 	. 
	nop			;c978	00 	. 
	nop			;c979	00 	. 
	nop			;c97a	00 	. 
	nop			;c97b	00 	. 
	nop			;c97c	00 	. 
	nop			;c97d	00 	. 
	nop			;c97e	00 	. 
	inc bc			;c97f	03 	. 
	inc bc			;c980	03 	. 
	nop			;c981	00 	. 
	nop			;c982	00 	. 
	nop			;c983	00 	. 
	ld bc,00001h		;c984	01 01 00 	. . . 
	nop			;c987	00 	. 
	nop			;c988	00 	. 
	nop			;c989	00 	. 
	nop			;c98a	00 	. 
	nop			;c98b	00 	. 
	inc bc			;c98c	03 	. 
	nop			;c98d	00 	. 
	nop			;c98e	00 	. 
	nop			;c98f	00 	. 
	nop			;c990	00 	. 
	nop			;c991	00 	. 
	nop			;c992	00 	. 
	nop			;c993	00 	. 
	nop			;c994	00 	. 
	nop			;c995	00 	. 
	nop			;c996	00 	. 
	nop			;c997	00 	. 
	nop			;c998	00 	. 
	nop			;c999	00 	. 
	nop			;c99a	00 	. 
	nop			;c99b	00 	. 
	nop			;c99c	00 	. 
	nop			;c99d	00 	. 
	nop			;c99e	00 	. 
	nop			;c99f	00 	. 
	nop			;c9a0	00 	. 
	nop			;c9a1	00 	. 
	nop			;c9a2	00 	. 
	nop			;c9a3	00 	. 
	nop			;c9a4	00 	. 
	nop			;c9a5	00 	. 
	nop			;c9a6	00 	. 
	nop			;c9a7	00 	. 
	nop			;c9a8	00 	. 
	nop			;c9a9	00 	. 
	nop			;c9aa	00 	. 
	nop			;c9ab	00 	. 
	nop			;c9ac	00 	. 
	nop			;c9ad	00 	. 
	nop			;c9ae	00 	. 
	nop			;c9af	00 	. 
	ccf			;c9b0	3f 	? 
	ex af,af'			;c9b1	08 	. 
	nop			;c9b2	00 	. 
	nop			;c9b3	00 	. 
	nop			;c9b4	00 	. 
	nop			;c9b5	00 	. 
	nop			;c9b6	00 	. 
	nop			;c9b7	00 	. 
	rlca			;c9b8	07 	. 
	nop			;c9b9	00 	. 
	rlca			;c9ba	07 	. 
	nop			;c9bb	00 	. 
	rlca			;c9bc	07 	. 
	nop			;c9bd	00 	. 
	rrca			;c9be	0f 	. 
	nop			;c9bf	00 	. 
	ccf			;c9c0	3f 	? 
	nop			;c9c1	00 	. 
	nop			;c9c2	00 	. 
	nop			;c9c3	00 	. 
	nop			;c9c4	00 	. 
	nop			;c9c5	00 	. 
	nop			;c9c6	00 	. 
	nop			;c9c7	00 	. 
	inc bc			;c9c8	03 	. 
	nop			;c9c9	00 	. 
	nop			;c9ca	00 	. 
	nop			;c9cb	00 	. 
	ld bc,00301h		;c9cc	01 01 03 	. . . 
	rlca			;c9cf	07 	. 
	rrca			;c9d0	0f 	. 
	ld bc,00000h		;c9d1	01 00 00 	. . . 
	nop			;c9d4	00 	. 
	nop			;c9d5	00 	. 
	nop			;c9d6	00 	. 
	nop			;c9d7	00 	. 
	nop			;c9d8	00 	. 
	nop			;c9d9	00 	. 
	nop			;c9da	00 	. 
	ccf			;c9db	3f 	? 
	ex af,af'			;c9dc	08 	. 
	nop			;c9dd	00 	. 
	nop			;c9de	00 	. 
	nop			;c9df	00 	. 
	nop			;c9e0	00 	. 
	nop			;c9e1	00 	. 
	nop			;c9e2	00 	. 
	nop			;c9e3	00 	. 
	nop			;c9e4	00 	. 
	nop			;c9e5	00 	. 
	nop			;c9e6	00 	. 
	nop			;c9e7	00 	. 
	nop			;c9e8	00 	. 
	nop			;c9e9	00 	. 
	nop			;c9ea	00 	. 
	nop			;c9eb	00 	. 
	nop			;c9ec	00 	. 
	nop			;c9ed	00 	. 
	nop			;c9ee	00 	. 
	nop			;c9ef	00 	. 
	nop			;c9f0	00 	. 
	nop			;c9f1	00 	. 
	nop			;c9f2	00 	. 
	nop			;c9f3	00 	. 
	inc b			;c9f4	04 	. 
	scf			;c9f5	37 	7 
	inc bc			;c9f6	03 	. 
	inc bc			;c9f7	03 	. 
	nop			;c9f8	00 	. 
	nop			;c9f9	00 	. 
	nop			;c9fa	00 	. 
	nop			;c9fb	00 	. 
	nop			;c9fc	00 	. 
	nop			;c9fd	00 	. 
	nop			;c9fe	00 	. 
	inc bc			;c9ff	03 	. 
	inc bc			;ca00	03 	. 
	nop			;ca01	00 	. 
	nop			;ca02	00 	. 
	nop			;ca03	00 	. 
	nop			;ca04	00 	. 
	nop			;ca05	00 	. 
	nop			;ca06	00 	. 
	nop			;ca07	00 	. 
	nop			;ca08	00 	. 
	nop			;ca09	00 	. 
	nop			;ca0a	00 	. 
	nop			;ca0b	00 	. 
	inc bc			;ca0c	03 	. 
	nop			;ca0d	00 	. 
	nop			;ca0e	00 	. 
	nop			;ca0f	00 	. 
	nop			;ca10	00 	. 
	nop			;ca11	00 	. 
	nop			;ca12	00 	. 
	nop			;ca13	00 	. 
	nop			;ca14	00 	. 
	nop			;ca15	00 	. 
	nop			;ca16	00 	. 
	nop			;ca17	00 	. 
	nop			;ca18	00 	. 
	nop			;ca19	00 	. 
	nop			;ca1a	00 	. 
	nop			;ca1b	00 	. 
	nop			;ca1c	00 	. 
	nop			;ca1d	00 	. 
	nop			;ca1e	00 	. 
	nop			;ca1f	00 	. 
	nop			;ca20	00 	. 
	nop			;ca21	00 	. 
	nop			;ca22	00 	. 
	nop			;ca23	00 	. 
	nop			;ca24	00 	. 
	nop			;ca25	00 	. 
	nop			;ca26	00 	. 
	nop			;ca27	00 	. 
	nop			;ca28	00 	. 
	nop			;ca29	00 	. 
	nop			;ca2a	00 	. 
	nop			;ca2b	00 	. 
	inc bc			;ca2c	03 	. 
	inc bc			;ca2d	03 	. 
	ld b,00ch		;ca2e	06 0c 	. . 
	ex af,af'			;ca30	08 	. 
	ex af,af'			;ca31	08 	. 
	nop			;ca32	00 	. 
	nop			;ca33	00 	. 
	nop			;ca34	00 	. 
	nop			;ca35	00 	. 
	nop			;ca36	00 	. 
	nop			;ca37	00 	. 
	nop			;ca38	00 	. 
	nop			;ca39	00 	. 
	nop			;ca3a	00 	. 
	nop			;ca3b	00 	. 
	nop			;ca3c	00 	. 
	nop			;ca3d	00 	. 
	nop			;ca3e	00 	. 
	nop			;ca3f	00 	. 
	nop			;ca40	00 	. 
	nop			;ca41	00 	. 
	nop			;ca42	00 	. 
	nop			;ca43	00 	. 
	nop			;ca44	00 	. 
	nop			;ca45	00 	. 
	nop			;ca46	00 	. 
	nop			;ca47	00 	. 
	nop			;ca48	00 	. 
	nop			;ca49	00 	. 
	nop			;ca4a	00 	. 
	nop			;ca4b	00 	. 
	ld bc,00f0fh		;ca4c	01 0f 0f 	. . . 
	rrca			;ca4f	0f 	. 
	rrca			;ca50	0f 	. 
	ld bc,00000h		;ca51	01 00 00 	. . . 
	nop			;ca54	00 	. 
	nop			;ca55	00 	. 
	nop			;ca56	00 	. 
	nop			;ca57	00 	. 
	nop			;ca58	00 	. 
	nop			;ca59	00 	. 
	nop			;ca5a	00 	. 
	jr lca65h		;ca5b	18 08 	. . 
	nop			;ca5d	00 	. 
	nop			;ca5e	00 	. 
	nop			;ca5f	00 	. 
	nop			;ca60	00 	. 
	nop			;ca61	00 	. 
	nop			;ca62	00 	. 
	nop			;ca63	00 	. 
	nop			;ca64	00 	. 
lca65h:
	nop			;ca65	00 	. 
	nop			;ca66	00 	. 
	nop			;ca67	00 	. 
	nop			;ca68	00 	. 
	nop			;ca69	00 	. 
	nop			;ca6a	00 	. 
	nop			;ca6b	00 	. 
	nop			;ca6c	00 	. 
	rra			;ca6d	1f 	. 
	rla			;ca6e	17 	. 
	ld e,017h		;ca6f	1e 17 	. . 
	rra			;ca71	1f 	. 
	rla			;ca72	17 	. 
	ld e,017h		;ca73	1e 17 	. . 
	ccf			;ca75	3f 	? 
	nop			;ca76	00 	. 
	nop			;ca77	00 	. 
	nop			;ca78	00 	. 
	nop			;ca79	00 	. 
	nop			;ca7a	00 	. 
	nop			;ca7b	00 	. 
	nop			;ca7c	00 	. 
	nop			;ca7d	00 	. 
	nop			;ca7e	00 	. 
	rlca			;ca7f	07 	. 
	rlca			;ca80	07 	. 
	nop			;ca81	00 	. 
	nop			;ca82	00 	. 
	nop			;ca83	00 	. 
	nop			;ca84	00 	. 
	nop			;ca85	00 	. 
	nop			;ca86	00 	. 
	nop			;ca87	00 	. 
	nop			;ca88	00 	. 
	nop			;ca89	00 	. 
	nop			;ca8a	00 	. 
	nop			;ca8b	00 	. 
	rlca			;ca8c	07 	. 
	nop			;ca8d	00 	. 
	nop			;ca8e	00 	. 
	nop			;ca8f	00 	. 
	nop			;ca90	00 	. 
	nop			;ca91	00 	. 
	nop			;ca92	00 	. 
	nop			;ca93	00 	. 
	nop			;ca94	00 	. 
	nop			;ca95	00 	. 
	nop			;ca96	00 	. 
	nop			;ca97	00 	. 
	nop			;ca98	00 	. 
	nop			;ca99	00 	. 
	nop			;ca9a	00 	. 
	nop			;ca9b	00 	. 
	nop			;ca9c	00 	. 
	nop			;ca9d	00 	. 
	nop			;ca9e	00 	. 
	nop			;ca9f	00 	. 
	nop			;caa0	00 	. 
	nop			;caa1	00 	. 
	nop			;caa2	00 	. 
	nop			;caa3	00 	. 
	nop			;caa4	00 	. 
	nop			;caa5	00 	. 
	nop			;caa6	00 	. 
	nop			;caa7	00 	. 
	nop			;caa8	00 	. 
	nop			;caa9	00 	. 
	nop			;caaa	00 	. 
	nop			;caab	00 	. 
	nop			;caac	00 	. 
	nop			;caad	00 	. 
	nop			;caae	00 	. 
	nop			;caaf	00 	. 
	nop			;cab0	00 	. 
	nop			;cab1	00 	. 
	nop			;cab2	00 	. 
	nop			;cab3	00 	. 
	nop			;cab4	00 	. 
	nop			;cab5	00 	. 
	nop			;cab6	00 	. 
	nop			;cab7	00 	. 
	nop			;cab8	00 	. 
	nop			;cab9	00 	. 
	nop			;caba	00 	. 
	nop			;cabb	00 	. 
	nop			;cabc	00 	. 
	nop			;cabd	00 	. 
	nop			;cabe	00 	. 
	nop			;cabf	00 	. 
	nop			;cac0	00 	. 
	nop			;cac1	00 	. 
	nop			;cac2	00 	. 
	nop			;cac3	00 	. 
	nop			;cac4	00 	. 
	nop			;cac5	00 	. 
	nop			;cac6	00 	. 
	nop			;cac7	00 	. 
	nop			;cac8	00 	. 
	nop			;cac9	00 	. 
	nop			;caca	00 	. 
	nop			;cacb	00 	. 
	ld bc,00101h		;cacc	01 01 01 	. . . 
	ld bc,00101h		;cacf	01 01 01 	. . . 
	nop			;cad2	00 	. 
	nop			;cad3	00 	. 
	nop			;cad4	00 	. 
	nop			;cad5	00 	. 
	nop			;cad6	00 	. 
	nop			;cad7	00 	. 
	nop			;cad8	00 	. 
	nop			;cad9	00 	. 
	nop			;cada	00 	. 
	nop			;cadb	00 	. 
	nop			;cadc	00 	. 
	nop			;cadd	00 	. 
	nop			;cade	00 	. 
	nop			;cadf	00 	. 
	nop			;cae0	00 	. 
	nop			;cae1	00 	. 
	nop			;cae2	00 	. 
	nop			;cae3	00 	. 
	nop			;cae4	00 	. 
	nop			;cae5	00 	. 
	nop			;cae6	00 	. 
	rra			;cae7	1f 	. 
	nop			;cae8	00 	. 
	nop			;cae9	00 	. 
	nop			;caea	00 	. 
	nop			;caeb	00 	. 
	nop			;caec	00 	. 
	nop			;caed	00 	. 
	nop			;caee	00 	. 
	nop			;caef	00 	. 
	nop			;caf0	00 	. 
	nop			;caf1	00 	. 
	nop			;caf2	00 	. 
	rrca			;caf3	0f 	. 
	rlca			;caf4	07 	. 
	nop			;caf5	00 	. 
	nop			;caf6	00 	. 
	nop			;caf7	00 	. 
	nop			;caf8	00 	. 
	nop			;caf9	00 	. 
	nop			;cafa	00 	. 
	nop			;cafb	00 	. 
	nop			;cafc	00 	. 
	nop			;cafd	00 	. 
	nop			;cafe	00 	. 
	inc bc			;caff	03 	. 
	inc bc			;cb00	03 	. 
	nop			;cb01	00 	. 
	nop			;cb02	00 	. 
	nop			;cb03	00 	. 
	nop			;cb04	00 	. 
	nop			;cb05	00 	. 
	nop			;cb06	00 	. 
	nop			;cb07	00 	. 
	nop			;cb08	00 	. 
	nop			;cb09	00 	. 
	nop			;cb0a	00 	. 
	nop			;cb0b	00 	. 
	rlca			;cb0c	07 	. 
	nop			;cb0d	00 	. 
	nop			;cb0e	00 	. 
	nop			;cb0f	00 	. 
	nop			;cb10	00 	. 
	nop			;cb11	00 	. 
	nop			;cb12	00 	. 
	nop			;cb13	00 	. 
	nop			;cb14	00 	. 
	nop			;cb15	00 	. 
	nop			;cb16	00 	. 
	nop			;cb17	00 	. 
	nop			;cb18	00 	. 
	nop			;cb19	00 	. 
	nop			;cb1a	00 	. 
	nop			;cb1b	00 	. 
	nop			;cb1c	00 	. 
	nop			;cb1d	00 	. 
	nop			;cb1e	00 	. 
	nop			;cb1f	00 	. 
	nop			;cb20	00 	. 
	nop			;cb21	00 	. 
	nop			;cb22	00 	. 
	nop			;cb23	00 	. 
	nop			;cb24	00 	. 
	nop			;cb25	00 	. 
	nop			;cb26	00 	. 
	nop			;cb27	00 	. 
	nop			;cb28	00 	. 
	nop			;cb29	00 	. 
	nop			;cb2a	00 	. 
	nop			;cb2b	00 	. 
	nop			;cb2c	00 	. 
	nop			;cb2d	00 	. 
	nop			;cb2e	00 	. 
	nop			;cb2f	00 	. 
	nop			;cb30	00 	. 
	nop			;cb31	00 	. 
	nop			;cb32	00 	. 
	nop			;cb33	00 	. 
	nop			;cb34	00 	. 
	nop			;cb35	00 	. 
	nop			;cb36	00 	. 
	nop			;cb37	00 	. 
	nop			;cb38	00 	. 
	nop			;cb39	00 	. 
	nop			;cb3a	00 	. 
	nop			;cb3b	00 	. 
	nop			;cb3c	00 	. 
	nop			;cb3d	00 	. 
	nop			;cb3e	00 	. 
	nop			;cb3f	00 	. 
	nop			;cb40	00 	. 
	nop			;cb41	00 	. 
	nop			;cb42	00 	. 
	nop			;cb43	00 	. 
	nop			;cb44	00 	. 
	nop			;cb45	00 	. 
	nop			;cb46	00 	. 
	nop			;cb47	00 	. 
	nop			;cb48	00 	. 
	nop			;cb49	00 	. 
	nop			;cb4a	00 	. 
	nop			;cb4b	00 	. 
	nop			;cb4c	00 	. 
	nop			;cb4d	00 	. 
	nop			;cb4e	00 	. 
	nop			;cb4f	00 	. 
	nop			;cb50	00 	. 
	nop			;cb51	00 	. 
	nop			;cb52	00 	. 
	nop			;cb53	00 	. 
	nop			;cb54	00 	. 
	nop			;cb55	00 	. 
	nop			;cb56	00 	. 
	nop			;cb57	00 	. 
	nop			;cb58	00 	. 
	nop			;cb59	00 	. 
	nop			;cb5a	00 	. 
	nop			;cb5b	00 	. 
	nop			;cb5c	00 	. 
	nop			;cb5d	00 	. 
	nop			;cb5e	00 	. 
	nop			;cb5f	00 	. 
	nop			;cb60	00 	. 
	nop			;cb61	00 	. 
	nop			;cb62	00 	. 
	nop			;cb63	00 	. 
	nop			;cb64	00 	. 
	nop			;cb65	00 	. 
	rra			;cb66	1f 	. 
	rra			;cb67	1f 	. 
	nop			;cb68	00 	. 
	nop			;cb69	00 	. 
	nop			;cb6a	00 	. 
	nop			;cb6b	00 	. 
	nop			;cb6c	00 	. 
	nop			;cb6d	00 	. 
	nop			;cb6e	00 	. 
	nop			;cb6f	00 	. 
	nop			;cb70	00 	. 
	nop			;cb71	00 	. 
	nop			;cb72	00 	. 
	nop			;cb73	00 	. 
	nop			;cb74	00 	. 
	nop			;cb75	00 	. 
	nop			;cb76	00 	. 
	nop			;cb77	00 	. 
	nop			;cb78	00 	. 
	nop			;cb79	00 	. 
	nop			;cb7a	00 	. 
	nop			;cb7b	00 	. 
	nop			;cb7c	00 	. 
	nop			;cb7d	00 	. 
	nop			;cb7e	00 	. 
	inc bc			;cb7f	03 	. 
	inc bc			;cb80	03 	. 
	nop			;cb81	00 	. 
	nop			;cb82	00 	. 
	nop			;cb83	00 	. 
	nop			;cb84	00 	. 
	nop			;cb85	00 	. 
	nop			;cb86	00 	. 
	nop			;cb87	00 	. 
	nop			;cb88	00 	. 
	nop			;cb89	00 	. 
	nop			;cb8a	00 	. 
	nop			;cb8b	00 	. 
	rlca			;cb8c	07 	. 
	nop			;cb8d	00 	. 
	nop			;cb8e	00 	. 
	nop			;cb8f	00 	. 
	nop			;cb90	00 	. 
	nop			;cb91	00 	. 
	nop			;cb92	00 	. 
	nop			;cb93	00 	. 
	nop			;cb94	00 	. 
	nop			;cb95	00 	. 
	nop			;cb96	00 	. 
	nop			;cb97	00 	. 
	nop			;cb98	00 	. 
	nop			;cb99	00 	. 
	nop			;cb9a	00 	. 
	nop			;cb9b	00 	. 
	nop			;cb9c	00 	. 
	nop			;cb9d	00 	. 
	nop			;cb9e	00 	. 
	nop			;cb9f	00 	. 
	nop			;cba0	00 	. 
	nop			;cba1	00 	. 
	nop			;cba2	00 	. 
	nop			;cba3	00 	. 
	nop			;cba4	00 	. 
	nop			;cba5	00 	. 
	nop			;cba6	00 	. 
	nop			;cba7	00 	. 
	nop			;cba8	00 	. 
	nop			;cba9	00 	. 
	nop			;cbaa	00 	. 
	nop			;cbab	00 	. 
	nop			;cbac	00 	. 
	nop			;cbad	00 	. 
	nop			;cbae	00 	. 
	nop			;cbaf	00 	. 
	nop			;cbb0	00 	. 
	nop			;cbb1	00 	. 
	nop			;cbb2	00 	. 
	nop			;cbb3	00 	. 
	nop			;cbb4	00 	. 
	nop			;cbb5	00 	. 
	nop			;cbb6	00 	. 
	nop			;cbb7	00 	. 
	nop			;cbb8	00 	. 
	nop			;cbb9	00 	. 
	nop			;cbba	00 	. 
	nop			;cbbb	00 	. 
	nop			;cbbc	00 	. 
	nop			;cbbd	00 	. 
	nop			;cbbe	00 	. 
	nop			;cbbf	00 	. 
	nop			;cbc0	00 	. 
	nop			;cbc1	00 	. 
	nop			;cbc2	00 	. 
	nop			;cbc3	00 	. 
	nop			;cbc4	00 	. 
	nop			;cbc5	00 	. 
	nop			;cbc6	00 	. 
	nop			;cbc7	00 	. 
	nop			;cbc8	00 	. 
	nop			;cbc9	00 	. 
	nop			;cbca	00 	. 
	nop			;cbcb	00 	. 
	nop			;cbcc	00 	. 
	nop			;cbcd	00 	. 
	nop			;cbce	00 	. 
	nop			;cbcf	00 	. 
	nop			;cbd0	00 	. 
	nop			;cbd1	00 	. 
	nop			;cbd2	00 	. 
	nop			;cbd3	00 	. 
	nop			;cbd4	00 	. 
	nop			;cbd5	00 	. 
	nop			;cbd6	00 	. 
	nop			;cbd7	00 	. 
	nop			;cbd8	00 	. 
	nop			;cbd9	00 	. 
	nop			;cbda	00 	. 
	nop			;cbdb	00 	. 
	nop			;cbdc	00 	. 
	nop			;cbdd	00 	. 
	nop			;cbde	00 	. 
	nop			;cbdf	00 	. 
	nop			;cbe0	00 	. 
	nop			;cbe1	00 	. 
	nop			;cbe2	00 	. 
	nop			;cbe3	00 	. 
	nop			;cbe4	00 	. 
	nop			;cbe5	00 	. 
	nop			;cbe6	00 	. 
	nop			;cbe7	00 	. 
	nop			;cbe8	00 	. 
	nop			;cbe9	00 	. 
	nop			;cbea	00 	. 
	nop			;cbeb	00 	. 
	nop			;cbec	00 	. 
	nop			;cbed	00 	. 
	nop			;cbee	00 	. 
	nop			;cbef	00 	. 
	nop			;cbf0	00 	. 
	nop			;cbf1	00 	. 
	nop			;cbf2	00 	. 
	nop			;cbf3	00 	. 
	nop			;cbf4	00 	. 
	nop			;cbf5	00 	. 
	nop			;cbf6	00 	. 
	nop			;cbf7	00 	. 
	nop			;cbf8	00 	. 
	nop			;cbf9	00 	. 
	nop			;cbfa	00 	. 
	nop			;cbfb	00 	. 
	nop			;cbfc	00 	. 
	nop			;cbfd	00 	. 
	nop			;cbfe	00 	. 
	rlca			;cbff	07 	. 
	rlca			;cc00	07 	. 
	nop			;cc01	00 	. 
	nop			;cc02	00 	. 
	nop			;cc03	00 	. 
	nop			;cc04	00 	. 
	nop			;cc05	00 	. 
	nop			;cc06	00 	. 
	nop			;cc07	00 	. 
	nop			;cc08	00 	. 
	nop			;cc09	00 	. 
	nop			;cc0a	00 	. 
	nop			;cc0b	00 	. 
	nop			;cc0c	00 	. 
	nop			;cc0d	00 	. 
	nop			;cc0e	00 	. 
	nop			;cc0f	00 	. 
	nop			;cc10	00 	. 
	nop			;cc11	00 	. 
	nop			;cc12	00 	. 
	nop			;cc13	00 	. 
	nop			;cc14	00 	. 
	nop			;cc15	00 	. 
	nop			;cc16	00 	. 
	nop			;cc17	00 	. 
	nop			;cc18	00 	. 
	nop			;cc19	00 	. 
	nop			;cc1a	00 	. 
	nop			;cc1b	00 	. 
	nop			;cc1c	00 	. 
	nop			;cc1d	00 	. 
	nop			;cc1e	00 	. 
	nop			;cc1f	00 	. 
	nop			;cc20	00 	. 
	nop			;cc21	00 	. 
	nop			;cc22	00 	. 
	nop			;cc23	00 	. 
	nop			;cc24	00 	. 
	nop			;cc25	00 	. 
	nop			;cc26	00 	. 
	nop			;cc27	00 	. 
	nop			;cc28	00 	. 
	nop			;cc29	00 	. 
	nop			;cc2a	00 	. 
	nop			;cc2b	00 	. 
	nop			;cc2c	00 	. 
	nop			;cc2d	00 	. 
	nop			;cc2e	00 	. 
	nop			;cc2f	00 	. 
	nop			;cc30	00 	. 
	nop			;cc31	00 	. 
	nop			;cc32	00 	. 
	nop			;cc33	00 	. 
	nop			;cc34	00 	. 
	nop			;cc35	00 	. 
	nop			;cc36	00 	. 
	nop			;cc37	00 	. 
	nop			;cc38	00 	. 
	nop			;cc39	00 	. 
	nop			;cc3a	00 	. 
	nop			;cc3b	00 	. 
	nop			;cc3c	00 	. 
	nop			;cc3d	00 	. 
	nop			;cc3e	00 	. 
	nop			;cc3f	00 	. 
	nop			;cc40	00 	. 
	nop			;cc41	00 	. 
	nop			;cc42	00 	. 
	nop			;cc43	00 	. 
	nop			;cc44	00 	. 
	nop			;cc45	00 	. 
	nop			;cc46	00 	. 
	nop			;cc47	00 	. 
	nop			;cc48	00 	. 
	nop			;cc49	00 	. 
	nop			;cc4a	00 	. 
	nop			;cc4b	00 	. 
	nop			;cc4c	00 	. 
	nop			;cc4d	00 	. 
	nop			;cc4e	00 	. 
	nop			;cc4f	00 	. 
	nop			;cc50	00 	. 
	nop			;cc51	00 	. 
	nop			;cc52	00 	. 
	nop			;cc53	00 	. 
	nop			;cc54	00 	. 
	nop			;cc55	00 	. 
	nop			;cc56	00 	. 
	nop			;cc57	00 	. 
	nop			;cc58	00 	. 
	nop			;cc59	00 	. 
	nop			;cc5a	00 	. 
	nop			;cc5b	00 	. 
	nop			;cc5c	00 	. 
	nop			;cc5d	00 	. 
	nop			;cc5e	00 	. 
	nop			;cc5f	00 	. 
	nop			;cc60	00 	. 
	nop			;cc61	00 	. 
	nop			;cc62	00 	. 
	nop			;cc63	00 	. 
	nop			;cc64	00 	. 
	nop			;cc65	00 	. 
	nop			;cc66	00 	. 
	nop			;cc67	00 	. 
	nop			;cc68	00 	. 
	nop			;cc69	00 	. 
	nop			;cc6a	00 	. 
	nop			;cc6b	00 	. 
	nop			;cc6c	00 	. 
	nop			;cc6d	00 	. 
	nop			;cc6e	00 	. 
	nop			;cc6f	00 	. 
	nop			;cc70	00 	. 
	nop			;cc71	00 	. 
	nop			;cc72	00 	. 
	nop			;cc73	00 	. 
	nop			;cc74	00 	. 
	nop			;cc75	00 	. 
	nop			;cc76	00 	. 
	nop			;cc77	00 	. 
	nop			;cc78	00 	. 
	nop			;cc79	00 	. 
	nop			;cc7a	00 	. 
	nop			;cc7b	00 	. 
	nop			;cc7c	00 	. 
	nop			;cc7d	00 	. 
	nop			;cc7e	00 	. 
	inc bc			;cc7f	03 	. 
	rra			;cc80	1f 	. 
	nop			;cc81	00 	. 
	nop			;cc82	00 	. 
	nop			;cc83	00 	. 
	nop			;cc84	00 	. 
	nop			;cc85	00 	. 
	nop			;cc86	00 	. 
	nop			;cc87	00 	. 
	nop			;cc88	00 	. 
	nop			;cc89	00 	. 
	nop			;cc8a	00 	. 
	nop			;cc8b	00 	. 
	nop			;cc8c	00 	. 
	nop			;cc8d	00 	. 
	nop			;cc8e	00 	. 
	nop			;cc8f	00 	. 
	nop			;cc90	00 	. 
	nop			;cc91	00 	. 
	nop			;cc92	00 	. 
	nop			;cc93	00 	. 
	nop			;cc94	00 	. 
	nop			;cc95	00 	. 
	nop			;cc96	00 	. 
	nop			;cc97	00 	. 
	nop			;cc98	00 	. 
	nop			;cc99	00 	. 
	nop			;cc9a	00 	. 
	nop			;cc9b	00 	. 
	nop			;cc9c	00 	. 
	nop			;cc9d	00 	. 
	nop			;cc9e	00 	. 
	nop			;cc9f	00 	. 
	nop			;cca0	00 	. 
	nop			;cca1	00 	. 
	nop			;cca2	00 	. 
	nop			;cca3	00 	. 
	nop			;cca4	00 	. 
	nop			;cca5	00 	. 
	nop			;cca6	00 	. 
	nop			;cca7	00 	. 
	nop			;cca8	00 	. 
	nop			;cca9	00 	. 
	nop			;ccaa	00 	. 
	nop			;ccab	00 	. 
	nop			;ccac	00 	. 
	nop			;ccad	00 	. 
	nop			;ccae	00 	. 
	nop			;ccaf	00 	. 
	nop			;ccb0	00 	. 
	nop			;ccb1	00 	. 
	nop			;ccb2	00 	. 
	nop			;ccb3	00 	. 
	nop			;ccb4	00 	. 
	nop			;ccb5	00 	. 
	nop			;ccb6	00 	. 
	nop			;ccb7	00 	. 
	nop			;ccb8	00 	. 
	nop			;ccb9	00 	. 
	nop			;ccba	00 	. 
	nop			;ccbb	00 	. 
	nop			;ccbc	00 	. 
	nop			;ccbd	00 	. 
	nop			;ccbe	00 	. 
	nop			;ccbf	00 	. 
	nop			;ccc0	00 	. 
	nop			;ccc1	00 	. 
	nop			;ccc2	00 	. 
	nop			;ccc3	00 	. 
	nop			;ccc4	00 	. 
	nop			;ccc5	00 	. 
	nop			;ccc6	00 	. 
	nop			;ccc7	00 	. 
	nop			;ccc8	00 	. 
	nop			;ccc9	00 	. 
	nop			;ccca	00 	. 
	nop			;cccb	00 	. 
sub_cccch:
	nop			;cccc	00 	. 
	nop			;cccd	00 	. 
	nop			;ccce	00 	. 
	nop			;cccf	00 	. 
	nop			;ccd0	00 	. 
	nop			;ccd1	00 	. 
	nop			;ccd2	00 	. 
	nop			;ccd3	00 	. 
	nop			;ccd4	00 	. 
	nop			;ccd5	00 	. 
	nop			;ccd6	00 	. 
	nop			;ccd7	00 	. 
	nop			;ccd8	00 	. 
	nop			;ccd9	00 	. 
	nop			;ccda	00 	. 
	nop			;ccdb	00 	. 
	nop			;ccdc	00 	. 
	nop			;ccdd	00 	. 
	nop			;ccde	00 	. 
	nop			;ccdf	00 	. 
	nop			;cce0	00 	. 
	nop			;cce1	00 	. 
	nop			;cce2	00 	. 
	nop			;cce3	00 	. 
	nop			;cce4	00 	. 
	nop			;cce5	00 	. 
	nop			;cce6	00 	. 
	nop			;cce7	00 	. 
	nop			;cce8	00 	. 
	nop			;cce9	00 	. 
	nop			;ccea	00 	. 
	nop			;cceb	00 	. 
	nop			;ccec	00 	. 
	nop			;cced	00 	. 
	nop			;ccee	00 	. 
	nop			;ccef	00 	. 
	nop			;ccf0	00 	. 
	nop			;ccf1	00 	. 
	nop			;ccf2	00 	. 
	nop			;ccf3	00 	. 
	nop			;ccf4	00 	. 
	nop			;ccf5	00 	. 
	nop			;ccf6	00 	. 
	nop			;ccf7	00 	. 
	nop			;ccf8	00 	. 
	nop			;ccf9	00 	. 
	nop			;ccfa	00 	. 
	nop			;ccfb	00 	. 
	nop			;ccfc	00 	. 
	nop			;ccfd	00 	. 
	nop			;ccfe	00 	. 
	inc bc			;ccff	03 	. 
	dec sp			;cd00	3b 	; 
	nop			;cd01	00 	. 
	nop			;cd02	00 	. 
	nop			;cd03	00 	. 
	nop			;cd04	00 	. 
	nop			;cd05	00 	. 
	nop			;cd06	00 	. 
	nop			;cd07	00 	. 
	nop			;cd08	00 	. 
	nop			;cd09	00 	. 
	nop			;cd0a	00 	. 
	nop			;cd0b	00 	. 
	nop			;cd0c	00 	. 
	nop			;cd0d	00 	. 
	nop			;cd0e	00 	. 
	nop			;cd0f	00 	. 
	nop			;cd10	00 	. 
	nop			;cd11	00 	. 
	nop			;cd12	00 	. 
	nop			;cd13	00 	. 
	nop			;cd14	00 	. 
	nop			;cd15	00 	. 
	nop			;cd16	00 	. 
	nop			;cd17	00 	. 
	nop			;cd18	00 	. 
	nop			;cd19	00 	. 
	nop			;cd1a	00 	. 
	nop			;cd1b	00 	. 
	nop			;cd1c	00 	. 
	nop			;cd1d	00 	. 
	nop			;cd1e	00 	. 
	nop			;cd1f	00 	. 
	nop			;cd20	00 	. 
	nop			;cd21	00 	. 
	nop			;cd22	00 	. 
	nop			;cd23	00 	. 
	nop			;cd24	00 	. 
	nop			;cd25	00 	. 
	nop			;cd26	00 	. 
	nop			;cd27	00 	. 
	nop			;cd28	00 	. 
	nop			;cd29	00 	. 
	nop			;cd2a	00 	. 
	nop			;cd2b	00 	. 
	nop			;cd2c	00 	. 
	nop			;cd2d	00 	. 
	nop			;cd2e	00 	. 
	nop			;cd2f	00 	. 
	nop			;cd30	00 	. 
	nop			;cd31	00 	. 
	nop			;cd32	00 	. 
	nop			;cd33	00 	. 
	nop			;cd34	00 	. 
	nop			;cd35	00 	. 
	nop			;cd36	00 	. 
	nop			;cd37	00 	. 
	nop			;cd38	00 	. 
	nop			;cd39	00 	. 
	nop			;cd3a	00 	. 
	nop			;cd3b	00 	. 
	nop			;cd3c	00 	. 
	nop			;cd3d	00 	. 
	nop			;cd3e	00 	. 
	nop			;cd3f	00 	. 
	nop			;cd40	00 	. 
	nop			;cd41	00 	. 
	nop			;cd42	00 	. 
	nop			;cd43	00 	. 
	nop			;cd44	00 	. 
	nop			;cd45	00 	. 
	nop			;cd46	00 	. 
	nop			;cd47	00 	. 
	nop			;cd48	00 	. 
	nop			;cd49	00 	. 
	nop			;cd4a	00 	. 
	nop			;cd4b	00 	. 
	nop			;cd4c	00 	. 
	nop			;cd4d	00 	. 
	nop			;cd4e	00 	. 
	nop			;cd4f	00 	. 
	nop			;cd50	00 	. 
	nop			;cd51	00 	. 
	nop			;cd52	00 	. 
	nop			;cd53	00 	. 
	nop			;cd54	00 	. 
	nop			;cd55	00 	. 
	nop			;cd56	00 	. 
	nop			;cd57	00 	. 
	nop			;cd58	00 	. 
	nop			;cd59	00 	. 
	nop			;cd5a	00 	. 
	nop			;cd5b	00 	. 
	nop			;cd5c	00 	. 
	nop			;cd5d	00 	. 
	nop			;cd5e	00 	. 
	nop			;cd5f	00 	. 
	nop			;cd60	00 	. 
	nop			;cd61	00 	. 
	nop			;cd62	00 	. 
	nop			;cd63	00 	. 
	nop			;cd64	00 	. 
	nop			;cd65	00 	. 
	nop			;cd66	00 	. 
	nop			;cd67	00 	. 
	nop			;cd68	00 	. 
	nop			;cd69	00 	. 
	nop			;cd6a	00 	. 
	nop			;cd6b	00 	. 
	nop			;cd6c	00 	. 
	nop			;cd6d	00 	. 
	nop			;cd6e	00 	. 
	nop			;cd6f	00 	. 
	nop			;cd70	00 	. 
	nop			;cd71	00 	. 
	nop			;cd72	00 	. 
	nop			;cd73	00 	. 
	nop			;cd74	00 	. 
	nop			;cd75	00 	. 
	nop			;cd76	00 	. 
	nop			;cd77	00 	. 
	nop			;cd78	00 	. 
	nop			;cd79	00 	. 
	nop			;cd7a	00 	. 
	nop			;cd7b	00 	. 
	nop			;cd7c	00 	. 
	nop			;cd7d	00 	. 
	nop			;cd7e	00 	. 
	rlca			;cd7f	07 	. 
	dec sp			;cd80	3b 	; 
	nop			;cd81	00 	. 
	nop			;cd82	00 	. 
	nop			;cd83	00 	. 
	nop			;cd84	00 	. 
	nop			;cd85	00 	. 
	nop			;cd86	00 	. 
	nop			;cd87	00 	. 
	nop			;cd88	00 	. 
	nop			;cd89	00 	. 
	nop			;cd8a	00 	. 
	nop			;cd8b	00 	. 
	nop			;cd8c	00 	. 
	nop			;cd8d	00 	. 
	nop			;cd8e	00 	. 
	nop			;cd8f	00 	. 
	nop			;cd90	00 	. 
	nop			;cd91	00 	. 
	nop			;cd92	00 	. 
	nop			;cd93	00 	. 
	nop			;cd94	00 	. 
	nop			;cd95	00 	. 
	nop			;cd96	00 	. 
	nop			;cd97	00 	. 
	nop			;cd98	00 	. 
	nop			;cd99	00 	. 
	nop			;cd9a	00 	. 
	nop			;cd9b	00 	. 
	nop			;cd9c	00 	. 
	nop			;cd9d	00 	. 
	nop			;cd9e	00 	. 
	nop			;cd9f	00 	. 
	nop			;cda0	00 	. 
	nop			;cda1	00 	. 
	nop			;cda2	00 	. 
	nop			;cda3	00 	. 
	nop			;cda4	00 	. 
	nop			;cda5	00 	. 
	nop			;cda6	00 	. 
	nop			;cda7	00 	. 
	nop			;cda8	00 	. 
	nop			;cda9	00 	. 
	nop			;cdaa	00 	. 
	nop			;cdab	00 	. 
	nop			;cdac	00 	. 
	nop			;cdad	00 	. 
	nop			;cdae	00 	. 
	nop			;cdaf	00 	. 
	nop			;cdb0	00 	. 
	nop			;cdb1	00 	. 
	nop			;cdb2	00 	. 
	nop			;cdb3	00 	. 
	nop			;cdb4	00 	. 
	nop			;cdb5	00 	. 
	nop			;cdb6	00 	. 
	nop			;cdb7	00 	. 
	nop			;cdb8	00 	. 
	nop			;cdb9	00 	. 
	nop			;cdba	00 	. 
	nop			;cdbb	00 	. 
	nop			;cdbc	00 	. 
	nop			;cdbd	00 	. 
	nop			;cdbe	00 	. 
	nop			;cdbf	00 	. 
	nop			;cdc0	00 	. 
	nop			;cdc1	00 	. 
	nop			;cdc2	00 	. 
	nop			;cdc3	00 	. 
	nop			;cdc4	00 	. 
	nop			;cdc5	00 	. 
	nop			;cdc6	00 	. 
	nop			;cdc7	00 	. 
	inc bc			;cdc8	03 	. 
	ld bc,00001h		;cdc9	01 01 00 	. . . 
	nop			;cdcc	00 	. 
	nop			;cdcd	00 	. 
	nop			;cdce	00 	. 
	nop			;cdcf	00 	. 
	nop			;cdd0	00 	. 
	nop			;cdd1	00 	. 
	nop			;cdd2	00 	. 
	nop			;cdd3	00 	. 
	nop			;cdd4	00 	. 
	nop			;cdd5	00 	. 
	nop			;cdd6	00 	. 
	nop			;cdd7	00 	. 
	nop			;cdd8	00 	. 
	nop			;cdd9	00 	. 
	nop			;cdda	00 	. 
	nop			;cddb	00 	. 
	nop			;cddc	00 	. 
	nop			;cddd	00 	. 
	nop			;cdde	00 	. 
	nop			;cddf	00 	. 
	nop			;cde0	00 	. 
	nop			;cde1	00 	. 
	nop			;cde2	00 	. 
	nop			;cde3	00 	. 
	nop			;cde4	00 	. 
	nop			;cde5	00 	. 
	nop			;cde6	00 	. 
	nop			;cde7	00 	. 
	nop			;cde8	00 	. 
	nop			;cde9	00 	. 
	nop			;cdea	00 	. 
	nop			;cdeb	00 	. 
	nop			;cdec	00 	. 
	nop			;cded	00 	. 
	nop			;cdee	00 	. 
	nop			;cdef	00 	. 
	nop			;cdf0	00 	. 
	nop			;cdf1	00 	. 
	nop			;cdf2	00 	. 
	nop			;cdf3	00 	. 
	nop			;cdf4	00 	. 
	nop			;cdf5	00 	. 
	nop			;cdf6	00 	. 
	nop			;cdf7	00 	. 
	nop			;cdf8	00 	. 
	nop			;cdf9	00 	. 
	nop			;cdfa	00 	. 
	nop			;cdfb	00 	. 
	nop			;cdfc	00 	. 
	nop			;cdfd	00 	. 
	nop			;cdfe	00 	. 
	inc bc			;cdff	03 	. 
	rra			;ce00	1f 	. 
	nop			;ce01	00 	. 
	nop			;ce02	00 	. 
	nop			;ce03	00 	. 
	nop			;ce04	00 	. 
	nop			;ce05	00 	. 
	nop			;ce06	00 	. 
	inc bc			;ce07	03 	. 
	inc bc			;ce08	03 	. 
	ld bc,00001h		;ce09	01 01 00 	. . . 
	nop			;ce0c	00 	. 
	nop			;ce0d	00 	. 
	nop			;ce0e	00 	. 
	nop			;ce0f	00 	. 
	ld bc,00301h		;ce10	01 01 03 	. . . 
	inc bc			;ce13	03 	. 
	inc bc			;ce14	03 	. 
	nop			;ce15	00 	. 
	inc bc			;ce16	03 	. 
	inc bc			;ce17	03 	. 
	inc bc			;ce18	03 	. 
	inc bc			;ce19	03 	. 
	ld bc,00303h		;ce1a	01 03 03 	. . . 
	ld (bc),a			;ce1d	02 	. 
	inc bc			;ce1e	03 	. 
	nop			;ce1f	00 	. 
	nop			;ce20	00 	. 
	nop			;ce21	00 	. 
	nop			;ce22	00 	. 
	nop			;ce23	00 	. 
	nop			;ce24	00 	. 
	nop			;ce25	00 	. 
	nop			;ce26	00 	. 
	nop			;ce27	00 	. 
	nop			;ce28	00 	. 
	nop			;ce29	00 	. 
	nop			;ce2a	00 	. 
	nop			;ce2b	00 	. 
	ld bc,00101h		;ce2c	01 01 01 	. . . 
	ld bc,00101h		;ce2f	01 01 01 	. . . 
	ld bc,00101h		;ce32	01 01 01 	. . . 
	nop			;ce35	00 	. 
	ld bc,00101h		;ce36	01 01 01 	. . . 
	ld bc,00101h		;ce39	01 01 01 	. . . 
	ld bc,00101h		;ce3c	01 01 01 	. . . 
	ld bc,00101h		;ce3f	01 01 01 	. . . 
	nop			;ce42	00 	. 
	nop			;ce43	00 	. 
	nop			;ce44	00 	. 
	nop			;ce45	00 	. 
	nop			;ce46	00 	. 
	rra			;ce47	1f 	. 
	rra			;ce48	1f 	. 
	rra			;ce49	1f 	. 
	rra			;ce4a	1f 	. 
	nop			;ce4b	00 	. 
	nop			;ce4c	00 	. 
	nop			;ce4d	00 	. 
	nop			;ce4e	00 	. 
	nop			;ce4f	00 	. 
lce50h:
	nop			;ce50	00 	. 
	nop			;ce51	00 	. 
	nop			;ce52	00 	. 
	nop			;ce53	00 	. 
	nop			;ce54	00 	. 
	nop			;ce55	00 	. 
	nop			;ce56	00 	. 
	nop			;ce57	00 	. 
	nop			;ce58	00 	. 
	nop			;ce59	00 	. 
	nop			;ce5a	00 	. 
	nop			;ce5b	00 	. 
	nop			;ce5c	00 	. 
	nop			;ce5d	00 	. 
	nop			;ce5e	00 	. 
	nop			;ce5f	00 	. 
	nop			;ce60	00 	. 
	nop			;ce61	00 	. 
	nop			;ce62	00 	. 
	nop			;ce63	00 	. 
	nop			;ce64	00 	. 
	nop			;ce65	00 	. 
	nop			;ce66	00 	. 
	nop			;ce67	00 	. 
	nop			;ce68	00 	. 
	nop			;ce69	00 	. 
	nop			;ce6a	00 	. 
	nop			;ce6b	00 	. 
	nop			;ce6c	00 	. 
	nop			;ce6d	00 	. 
	nop			;ce6e	00 	. 
	nop			;ce6f	00 	. 
	nop			;ce70	00 	. 
	nop			;ce71	00 	. 
	nop			;ce72	00 	. 
	nop			;ce73	00 	. 
	nop			;ce74	00 	. 
	nop			;ce75	00 	. 
	nop			;ce76	00 	. 
	nop			;ce77	00 	. 
	nop			;ce78	00 	. 
	nop			;ce79	00 	. 
	nop			;ce7a	00 	. 
	nop			;ce7b	00 	. 
	nop			;ce7c	00 	. 
	nop			;ce7d	00 	. 
	nop			;ce7e	00 	. 
	inc bc			;ce7f	03 	. 
	rlca			;ce80	07 	. 
	nop			;ce81	00 	. 
	nop			;ce82	00 	. 
	nop			;ce83	00 	. 
	nop			;ce84	00 	. 
	nop			;ce85	00 	. 
	nop			;ce86	00 	. 
	inc bc			;ce87	03 	. 
	nop			;ce88	00 	. 
	nop			;ce89	00 	. 
	nop			;ce8a	00 	. 
	nop			;ce8b	00 	. 
	nop			;ce8c	00 	. 
	nop			;ce8d	00 	. 
	nop			;ce8e	00 	. 
	nop			;ce8f	00 	. 
	nop			;ce90	00 	. 
	nop			;ce91	00 	. 
	nop			;ce92	00 	. 
	nop			;ce93	00 	. 
	nop			;ce94	00 	. 
	nop			;ce95	00 	. 
	nop			;ce96	00 	. 
	nop			;ce97	00 	. 
	nop			;ce98	00 	. 
	nop			;ce99	00 	. 
	nop			;ce9a	00 	. 
	nop			;ce9b	00 	. 
	nop			;ce9c	00 	. 
	nop			;ce9d	00 	. 
	inc bc			;ce9e	03 	. 
	nop			;ce9f	00 	. 
	nop			;cea0	00 	. 
	nop			;cea1	00 	. 
	nop			;cea2	00 	. 
	nop			;cea3	00 	. 
	nop			;cea4	00 	. 
	nop			;cea5	00 	. 
	nop			;cea6	00 	. 
	nop			;cea7	00 	. 
	nop			;cea8	00 	. 
	nop			;cea9	00 	. 
	nop			;ceaa	00 	. 
	nop			;ceab	00 	. 
	inc bc			;ceac	03 	. 
	inc bc			;cead	03 	. 
	inc bc			;ceae	03 	. 
	inc bc			;ceaf	03 	. 
	inc bc			;ceb0	03 	. 
	inc bc			;ceb1	03 	. 
	inc bc			;ceb2	03 	. 
	inc bc			;ceb3	03 	. 
	inc bc			;ceb4	03 	. 
	ld (bc),a			;ceb5	02 	. 
	inc bc			;ceb6	03 	. 
	inc bc			;ceb7	03 	. 
	inc bc			;ceb8	03 	. 
	inc bc			;ceb9	03 	. 
	inc bc			;ceba	03 	. 
	inc bc			;cebb	03 	. 
	inc bc			;cebc	03 	. 
	inc bc			;cebd	03 	. 
	inc bc			;cebe	03 	. 
	inc bc			;cebf	03 	. 
	inc bc			;cec0	03 	. 
	inc bc			;cec1	03 	. 
	nop			;cec2	00 	. 
	nop			;cec3	00 	. 
	nop			;cec4	00 	. 
	nop			;cec5	00 	. 
	nop			;cec6	00 	. 
	nop			;cec7	00 	. 
	nop			;cec8	00 	. 
	nop			;cec9	00 	. 
	nop			;ceca	00 	. 
	nop			;cecb	00 	. 
	nop			;cecc	00 	. 
	nop			;cecd	00 	. 
lceceh:
	nop			;cece	00 	. 
	nop			;cecf	00 	. 
	nop			;ced0	00 	. 
	nop			;ced1	00 	. 
	nop			;ced2	00 	. 
	nop			;ced3	00 	. 
	nop			;ced4	00 	. 
	nop			;ced5	00 	. 
	nop			;ced6	00 	. 
	nop			;ced7	00 	. 
	nop			;ced8	00 	. 
	nop			;ced9	00 	. 
	nop			;ceda	00 	. 
	nop			;cedb	00 	. 
	nop			;cedc	00 	. 
	nop			;cedd	00 	. 
	nop			;cede	00 	. 
	nop			;cedf	00 	. 
	inc bc			;cee0	03 	. 
	nop			;cee1	00 	. 
	nop			;cee2	00 	. 
	nop			;cee3	00 	. 
	nop			;cee4	00 	. 
	nop			;cee5	00 	. 
	nop			;cee6	00 	. 
	rrca			;cee7	0f 	. 
	rrca			;cee8	0f 	. 
	dec bc			;cee9	0b 	. 
	rrca			;ceea	0f 	. 
	dec bc			;ceeb	0b 	. 
	rrca			;ceec	0f 	. 
	dec bc			;ceed	0b 	. 
	rrca			;ceee	0f 	. 
	dec bc			;ceef	0b 	. 
	rrca			;cef0	0f 	. 
	dec bc			;cef1	0b 	. 
	rrca			;cef2	0f 	. 
	dec bc			;cef3	0b 	. 
	rrca			;cef4	0f 	. 
	dec bc			;cef5	0b 	. 
	rrca			;cef6	0f 	. 
	dec bc			;cef7	0b 	. 
	rrca			;cef8	0f 	. 
	nop			;cef9	00 	. 
	nop			;cefa	00 	. 
	nop			;cefb	00 	. 
	nop			;cefc	00 	. 
	nop			;cefd	00 	. 
	nop			;cefe	00 	. 
	rlca			;ceff	07 	. 
	inc bc			;cf00	03 	. 
	nop			;cf01	00 	. 
	nop			;cf02	00 	. 
	nop			;cf03	00 	. 
	nop			;cf04	00 	. 
	nop			;cf05	00 	. 
	nop			;cf06	00 	. 
	inc bc			;cf07	03 	. 
	nop			;cf08	00 	. 
	nop			;cf09	00 	. 
	nop			;cf0a	00 	. 
	nop			;cf0b	00 	. 
	nop			;cf0c	00 	. 
	nop			;cf0d	00 	. 
	nop			;cf0e	00 	. 
	nop			;cf0f	00 	. 
	nop			;cf10	00 	. 
	nop			;cf11	00 	. 
	nop			;cf12	00 	. 
	nop			;cf13	00 	. 
	nop			;cf14	00 	. 
	nop			;cf15	00 	. 
	nop			;cf16	00 	. 
	nop			;cf17	00 	. 
	nop			;cf18	00 	. 
	nop			;cf19	00 	. 
	nop			;cf1a	00 	. 
	nop			;cf1b	00 	. 
	nop			;cf1c	00 	. 
	nop			;cf1d	00 	. 
	inc bc			;cf1e	03 	. 
	nop			;cf1f	00 	. 
	nop			;cf20	00 	. 
	nop			;cf21	00 	. 
	nop			;cf22	00 	. 
	nop			;cf23	00 	. 
	nop			;cf24	00 	. 
	nop			;cf25	00 	. 
	nop			;cf26	00 	. 
	nop			;cf27	00 	. 
	nop			;cf28	00 	. 
	nop			;cf29	00 	. 
	nop			;cf2a	00 	. 
	nop			;cf2b	00 	. 
	rlca			;cf2c	07 	. 
	rlca			;cf2d	07 	. 
	rlca			;cf2e	07 	. 
	rlca			;cf2f	07 	. 
	rlca			;cf30	07 	. 
	rlca			;cf31	07 	. 
	rlca			;cf32	07 	. 
	rlca			;cf33	07 	. 
	rlca			;cf34	07 	. 
	ld b,007h		;cf35	06 07 	. . 
	rlca			;cf37	07 	. 
	rlca			;cf38	07 	. 
	rlca			;cf39	07 	. 
	rlca			;cf3a	07 	. 
	rlca			;cf3b	07 	. 
	rlca			;cf3c	07 	. 
	rlca			;cf3d	07 	. 
	rlca			;cf3e	07 	. 
	rlca			;cf3f	07 	. 
	rlca			;cf40	07 	. 
	rlca			;cf41	07 	. 
	nop			;cf42	00 	. 
	nop			;cf43	00 	. 
	nop			;cf44	00 	. 
	nop			;cf45	00 	. 
	nop			;cf46	00 	. 
	nop			;cf47	00 	. 
	nop			;cf48	00 	. 
	nop			;cf49	00 	. 
	nop			;cf4a	00 	. 
	nop			;cf4b	00 	. 
	nop			;cf4c	00 	. 
	nop			;cf4d	00 	. 
	nop			;cf4e	00 	. 
	nop			;cf4f	00 	. 
	nop			;cf50	00 	. 
	nop			;cf51	00 	. 
	nop			;cf52	00 	. 
	nop			;cf53	00 	. 
	nop			;cf54	00 	. 
	nop			;cf55	00 	. 
	nop			;cf56	00 	. 
	nop			;cf57	00 	. 
	nop			;cf58	00 	. 
	nop			;cf59	00 	. 
	nop			;cf5a	00 	. 
	nop			;cf5b	00 	. 
	nop			;cf5c	00 	. 
	nop			;cf5d	00 	. 
	nop			;cf5e	00 	. 
	nop			;cf5f	00 	. 
	inc bc			;cf60	03 	. 
	nop			;cf61	00 	. 
	nop			;cf62	00 	. 
	nop			;cf63	00 	. 
	nop			;cf64	00 	. 
	nop			;cf65	00 	. 
	nop			;cf66	00 	. 
	ld e,010h		;cf67	1e 10 	. . 
	djnz lcf7bh		;cf69	10 10 	. . 
	djnz lcf7dh		;cf6b	10 10 	. . 
	djnz lcf7fh		;cf6d	10 10 	. . 
	djnz lcf81h		;cf6f	10 10 	. . 
	djnz lcf83h		;cf71	10 10 	. . 
	djnz lcf85h		;cf73	10 10 	. . 
	djnz lcf87h		;cf75	10 10 	. . 
	djnz lcf93h		;cf77	10 1a 	. . 
	nop			;cf79	00 	. 
	nop			;cf7a	00 	. 
lcf7bh:
	nop			;cf7b	00 	. 
	nop			;cf7c	00 	. 
lcf7dh:
	nop			;cf7d	00 	. 
	nop			;cf7e	00 	. 
lcf7fh:
	rrca			;cf7f	0f 	. 
	inc bc			;cf80	03 	. 
lcf81h:
	nop			;cf81	00 	. 
	nop			;cf82	00 	. 
lcf83h:
	nop			;cf83	00 	. 
	nop			;cf84	00 	. 
lcf85h:
	nop			;cf85	00 	. 
	nop			;cf86	00 	. 
lcf87h:
	inc bc			;cf87	03 	. 
	nop			;cf88	00 	. 
	nop			;cf89	00 	. 
	nop			;cf8a	00 	. 
	nop			;cf8b	00 	. 
	nop			;cf8c	00 	. 
	nop			;cf8d	00 	. 
	nop			;cf8e	00 	. 
	nop			;cf8f	00 	. 
	nop			;cf90	00 	. 
	nop			;cf91	00 	. 
	nop			;cf92	00 	. 
lcf93h:
	nop			;cf93	00 	. 
	nop			;cf94	00 	. 
	inc b			;cf95	04 	. 
	nop			;cf96	00 	. 
	nop			;cf97	00 	. 
	nop			;cf98	00 	. 
	nop			;cf99	00 	. 
	nop			;cf9a	00 	. 
	nop			;cf9b	00 	. 
	nop			;cf9c	00 	. 
	nop			;cf9d	00 	. 
	inc bc			;cf9e	03 	. 
	nop			;cf9f	00 	. 
	nop			;cfa0	00 	. 
	nop			;cfa1	00 	. 
	nop			;cfa2	00 	. 
	nop			;cfa3	00 	. 
	nop			;cfa4	00 	. 
	nop			;cfa5	00 	. 
	nop			;cfa6	00 	. 
	nop			;cfa7	00 	. 
	nop			;cfa8	00 	. 
	nop			;cfa9	00 	. 
	nop			;cfaa	00 	. 
	nop			;cfab	00 	. 
	nop			;cfac	00 	. 
	nop			;cfad	00 	. 
	nop			;cfae	00 	. 
	nop			;cfaf	00 	. 
	nop			;cfb0	00 	. 
	nop			;cfb1	00 	. 
	nop			;cfb2	00 	. 
	nop			;cfb3	00 	. 
	nop			;cfb4	00 	. 
	nop			;cfb5	00 	. 
	nop			;cfb6	00 	. 
	nop			;cfb7	00 	. 
	nop			;cfb8	00 	. 
	nop			;cfb9	00 	. 
	nop			;cfba	00 	. 
	nop			;cfbb	00 	. 
	nop			;cfbc	00 	. 
	nop			;cfbd	00 	. 
	nop			;cfbe	00 	. 
	nop			;cfbf	00 	. 
	nop			;cfc0	00 	. 
	nop			;cfc1	00 	. 
	nop			;cfc2	00 	. 
	nop			;cfc3	00 	. 
	nop			;cfc4	00 	. 
	nop			;cfc5	00 	. 
	nop			;cfc6	00 	. 
	nop			;cfc7	00 	. 
	nop			;cfc8	00 	. 
	nop			;cfc9	00 	. 
	nop			;cfca	00 	. 
	nop			;cfcb	00 	. 
	nop			;cfcc	00 	. 
	nop			;cfcd	00 	. 
	nop			;cfce	00 	. 
	nop			;cfcf	00 	. 
	nop			;cfd0	00 	. 
	nop			;cfd1	00 	. 
	nop			;cfd2	00 	. 
	nop			;cfd3	00 	. 
	nop			;cfd4	00 	. 
	nop			;cfd5	00 	. 
	nop			;cfd6	00 	. 
	nop			;cfd7	00 	. 
	nop			;cfd8	00 	. 
	nop			;cfd9	00 	. 
	nop			;cfda	00 	. 
	nop			;cfdb	00 	. 
	nop			;cfdc	00 	. 
	nop			;cfdd	00 	. 
	nop			;cfde	00 	. 
	nop			;cfdf	00 	. 
	inc bc			;cfe0	03 	. 
	nop			;cfe1	00 	. 
	nop			;cfe2	00 	. 
	nop			;cfe3	00 	. 
	nop			;cfe4	00 	. 
	nop			;cfe5	00 	. 
	nop			;cfe6	00 	. 
	scf			;cfe7	37 	7 
	jr nz,ld00ah		;cfe8	20 20 	    
	jr nz,ld00ch		;cfea	20 20 	    
	nop			;cfec	00 	. 
	jr nz,ld00fh		;cfed	20 20 	    
	jr nz,ld011h		;cfef	20 20 	    
	nop			;cff1	00 	. 
	jr nz,ld014h		;cff2	20 20 	    
	jr nz,ld016h		;cff4	20 20 	    
	jr nz,ld008h		;cff6	20 10 	  . 
	ld e,000h		;cff8	1e 00 	. . 
	nop			;cffa	00 	. 
	nop			;cffb	00 	. 
	nop			;cffc	00 	. 
	nop			;cffd	00 	. 
	nop			;cffe	00 	. 
	dec sp			;cfff	3b 	; 
	rlca			;d000	07 	. 
	nop			;d001	00 	. 
	nop			;d002	00 	. 
	nop			;d003	00 	. 
	nop			;d004	00 	. 
	nop			;d005	00 	. 
	nop			;d006	00 	. 
	inc bc			;d007	03 	. 
ld008h:
	nop			;d008	00 	. 
	nop			;d009	00 	. 
ld00ah:
	nop			;d00a	00 	. 
	nop			;d00b	00 	. 
ld00ch:
	nop			;d00c	00 	. 
	nop			;d00d	00 	. 
	nop			;d00e	00 	. 
ld00fh:
	nop			;d00f	00 	. 
	nop			;d010	00 	. 
ld011h:
	nop			;d011	00 	. 
	nop			;d012	00 	. 
	nop			;d013	00 	. 
ld014h:
	nop			;d014	00 	. 
	rrca			;d015	0f 	. 
ld016h:
	nop			;d016	00 	. 
	nop			;d017	00 	. 
	nop			;d018	00 	. 
	nop			;d019	00 	. 
	inc b			;d01a	04 	. 
	nop			;d01b	00 	. 
	nop			;d01c	00 	. 
	nop			;d01d	00 	. 
	inc bc			;d01e	03 	. 
	nop			;d01f	00 	. 
	nop			;d020	00 	. 
	nop			;d021	00 	. 
	nop			;d022	00 	. 
	nop			;d023	00 	. 
	nop			;d024	00 	. 
	nop			;d025	00 	. 
	nop			;d026	00 	. 
	nop			;d027	00 	. 
	nop			;d028	00 	. 
	nop			;d029	00 	. 
	nop			;d02a	00 	. 
	nop			;d02b	00 	. 
	nop			;d02c	00 	. 
	nop			;d02d	00 	. 
	nop			;d02e	00 	. 
	nop			;d02f	00 	. 
	nop			;d030	00 	. 
	nop			;d031	00 	. 
	nop			;d032	00 	. 
	nop			;d033	00 	. 
	nop			;d034	00 	. 
	nop			;d035	00 	. 
	nop			;d036	00 	. 
	nop			;d037	00 	. 
	nop			;d038	00 	. 
	nop			;d039	00 	. 
	nop			;d03a	00 	. 
	nop			;d03b	00 	. 
	nop			;d03c	00 	. 
	nop			;d03d	00 	. 
	nop			;d03e	00 	. 
	nop			;d03f	00 	. 
	nop			;d040	00 	. 
	nop			;d041	00 	. 
	nop			;d042	00 	. 
	nop			;d043	00 	. 
	nop			;d044	00 	. 
	nop			;d045	00 	. 
	nop			;d046	00 	. 
	nop			;d047	00 	. 
	nop			;d048	00 	. 
	nop			;d049	00 	. 
	nop			;d04a	00 	. 
	nop			;d04b	00 	. 
	nop			;d04c	00 	. 
	nop			;d04d	00 	. 
	nop			;d04e	00 	. 
	nop			;d04f	00 	. 
	nop			;d050	00 	. 
	nop			;d051	00 	. 
	nop			;d052	00 	. 
	nop			;d053	00 	. 
	nop			;d054	00 	. 
	nop			;d055	00 	. 
	nop			;d056	00 	. 
	nop			;d057	00 	. 
	nop			;d058	00 	. 
	nop			;d059	00 	. 
	nop			;d05a	00 	. 
	nop			;d05b	00 	. 
	nop			;d05c	00 	. 
	nop			;d05d	00 	. 
	nop			;d05e	00 	. 
	nop			;d05f	00 	. 
	inc bc			;d060	03 	. 
	nop			;d061	00 	. 
	nop			;d062	00 	. 
	nop			;d063	00 	. 
	nop			;d064	00 	. 
	nop			;d065	00 	. 
	nop			;d066	00 	. 
	ld a,021h		;d067	3e 21 	> ! 
	jr nz,ld08bh		;d069	20 20 	    
	jr nz,ld08dh		;d06b	20 20 	    
	jr nz,ld08fh		;d06d	20 20 	    
	jr nz,ld091h		;d06f	20 20 	    
	jr nz,ld093h		;d071	20 20 	    
	jr nz,ld095h		;d073	20 20 	    
	jr nz,ld097h		;d075	20 20 	    
	nop			;d077	00 	. 
	ld a,(de)			;d078	1a 	. 
	nop			;d079	00 	. 
	nop			;d07a	00 	. 
	nop			;d07b	00 	. 
	nop			;d07c	00 	. 
	nop			;d07d	00 	. 
	nop			;d07e	00 	. 
	dec sp			;d07f	3b 	; 
	inc bc			;d080	03 	. 
	nop			;d081	00 	. 
	nop			;d082	00 	. 
	nop			;d083	00 	. 
	nop			;d084	00 	. 
	nop			;d085	00 	. 
	nop			;d086	00 	. 
	inc bc			;d087	03 	. 
	nop			;d088	00 	. 
	nop			;d089	00 	. 
	nop			;d08a	00 	. 
ld08bh:
	nop			;d08b	00 	. 
	nop			;d08c	00 	. 
ld08dh:
	nop			;d08d	00 	. 
	nop			;d08e	00 	. 
ld08fh:
	nop			;d08f	00 	. 
	nop			;d090	00 	. 
ld091h:
	nop			;d091	00 	. 
	nop			;d092	00 	. 
ld093h:
	nop			;d093	00 	. 
	nop			;d094	00 	. 
ld095h:
	inc b			;d095	04 	. 
	nop			;d096	00 	. 
ld097h:
	nop			;d097	00 	. 
	nop			;d098	00 	. 
	nop			;d099	00 	. 
	rrca			;d09a	0f 	. 
	nop			;d09b	00 	. 
	nop			;d09c	00 	. 
	nop			;d09d	00 	. 
	inc bc			;d09e	03 	. 
	nop			;d09f	00 	. 
	nop			;d0a0	00 	. 
	nop			;d0a1	00 	. 
	nop			;d0a2	00 	. 
	nop			;d0a3	00 	. 
	nop			;d0a4	00 	. 
	nop			;d0a5	00 	. 
	nop			;d0a6	00 	. 
	nop			;d0a7	00 	. 
	nop			;d0a8	00 	. 
	nop			;d0a9	00 	. 
	nop			;d0aa	00 	. 
	nop			;d0ab	00 	. 
	nop			;d0ac	00 	. 
	nop			;d0ad	00 	. 
	nop			;d0ae	00 	. 
	nop			;d0af	00 	. 
	nop			;d0b0	00 	. 
	nop			;d0b1	00 	. 
	nop			;d0b2	00 	. 
	nop			;d0b3	00 	. 
	nop			;d0b4	00 	. 
	nop			;d0b5	00 	. 
	nop			;d0b6	00 	. 
	nop			;d0b7	00 	. 
	nop			;d0b8	00 	. 
	nop			;d0b9	00 	. 
	nop			;d0ba	00 	. 
	nop			;d0bb	00 	. 
	nop			;d0bc	00 	. 
	nop			;d0bd	00 	. 
	nop			;d0be	00 	. 
	nop			;d0bf	00 	. 
	nop			;d0c0	00 	. 
	nop			;d0c1	00 	. 
	nop			;d0c2	00 	. 
	nop			;d0c3	00 	. 
	nop			;d0c4	00 	. 
	nop			;d0c5	00 	. 
	nop			;d0c6	00 	. 
	nop			;d0c7	00 	. 
	inc bc			;d0c8	03 	. 
	inc bc			;d0c9	03 	. 
	inc bc			;d0ca	03 	. 
	rlca			;d0cb	07 	. 
	inc b			;d0cc	04 	. 
	rrca			;d0cd	0f 	. 
	dec c			;d0ce	0d 	. 
	rrca			;d0cf	0f 	. 
	rrca			;d0d0	0f 	. 
	dec c			;d0d1	0d 	. 
	rrca			;d0d2	0f 	. 
	inc b			;d0d3	04 	. 
	inc b			;d0d4	04 	. 
	rlca			;d0d5	07 	. 
	rlca			;d0d6	07 	. 
	rlca			;d0d7	07 	. 
	rlca			;d0d8	07 	. 
	rlca			;d0d9	07 	. 
	nop			;d0da	00 	. 
	nop			;d0db	00 	. 
	nop			;d0dc	00 	. 
	nop			;d0dd	00 	. 
	nop			;d0de	00 	. 
	nop			;d0df	00 	. 
	inc bc			;d0e0	03 	. 
	nop			;d0e1	00 	. 
	nop			;d0e2	00 	. 
	nop			;d0e3	00 	. 
	nop			;d0e4	00 	. 
	nop			;d0e5	00 	. 
	nop			;d0e6	00 	. 
	scf			;d0e7	37 	7 
	jr z,ld126h		;d0e8	28 3c 	( < 
	inc h			;d0ea	24 	$ 
	inc l			;d0eb	2c 	, 
	jr c,ld122h		;d0ec	38 34 	8 4 
	jr c,ld12ch		;d0ee	38 3c 	8 < 
	inc a			;d0f0	3c 	< 
	inc a			;d0f1	3c 	< 
	inc a			;d0f2	3c 	< 
	inc a			;d0f3	3c 	< 
	inc a			;d0f4	3c 	< 
	inc a			;d0f5	3c 	< 
	jr nc,ld130h		;d0f6	30 38 	0 8 
	ld e,000h		;d0f8	1e 00 	. . 
	nop			;d0fa	00 	. 
	nop			;d0fb	00 	. 
	nop			;d0fc	00 	. 
	nop			;d0fd	00 	. 
	nop			;d0fe	00 	. 
	rrca			;d0ff	0f 	. 
	inc bc			;d100	03 	. 
	nop			;d101	00 	. 
	nop			;d102	00 	. 
	nop			;d103	00 	. 
	nop			;d104	00 	. 
	nop			;d105	00 	. 
	nop			;d106	00 	. 
	inc bc			;d107	03 	. 
	nop			;d108	00 	. 
	nop			;d109	00 	. 
	nop			;d10a	00 	. 
	nop			;d10b	00 	. 
	nop			;d10c	00 	. 
	nop			;d10d	00 	. 
	nop			;d10e	00 	. 
	nop			;d10f	00 	. 
	nop			;d110	00 	. 
	nop			;d111	00 	. 
	nop			;d112	00 	. 
	nop			;d113	00 	. 
	nop			;d114	00 	. 
	nop			;d115	00 	. 
	nop			;d116	00 	. 
	nop			;d117	00 	. 
	nop			;d118	00 	. 
	nop			;d119	00 	. 
	inc b			;d11a	04 	. 
	nop			;d11b	00 	. 
	nop			;d11c	00 	. 
	nop			;d11d	00 	. 
	nop			;d11e	00 	. 
	nop			;d11f	00 	. 
	nop			;d120	00 	. 
	nop			;d121	00 	. 
ld122h:
	nop			;d122	00 	. 
	nop			;d123	00 	. 
	nop			;d124	00 	. 
	nop			;d125	00 	. 
ld126h:
	nop			;d126	00 	. 
	nop			;d127	00 	. 
	nop			;d128	00 	. 
	nop			;d129	00 	. 
	nop			;d12a	00 	. 
	nop			;d12b	00 	. 
ld12ch:
	nop			;d12c	00 	. 
	nop			;d12d	00 	. 
	nop			;d12e	00 	. 
	nop			;d12f	00 	. 
ld130h:
	nop			;d130	00 	. 
	nop			;d131	00 	. 
	nop			;d132	00 	. 
	nop			;d133	00 	. 
	nop			;d134	00 	. 
	nop			;d135	00 	. 
	nop			;d136	00 	. 
	nop			;d137	00 	. 
	nop			;d138	00 	. 
	nop			;d139	00 	. 
	nop			;d13a	00 	. 
	nop			;d13b	00 	. 
	nop			;d13c	00 	. 
	nop			;d13d	00 	. 
	nop			;d13e	00 	. 
	nop			;d13f	00 	. 
	nop			;d140	00 	. 
	nop			;d141	00 	. 
	nop			;d142	00 	. 
	nop			;d143	00 	. 
	nop			;d144	00 	. 
	nop			;d145	00 	. 
	nop			;d146	00 	. 
	nop			;d147	00 	. 
	nop			;d148	00 	. 
	nop			;d149	00 	. 
	nop			;d14a	00 	. 
	nop			;d14b	00 	. 
	nop			;d14c	00 	. 
	ex af,af'			;d14d	08 	. 
	jr nc,ld180h		;d14e	30 30 	0 0 
	jr nc,ld182h		;d150	30 30 	0 0 
	ex af,af'			;d152	08 	. 
	nop			;d153	00 	. 
	nop			;d154	00 	. 
	nop			;d155	00 	. 
	nop			;d156	00 	. 
	nop			;d157	00 	. 
	nop			;d158	00 	. 
	nop			;d159	00 	. 
	nop			;d15a	00 	. 
	nop			;d15b	00 	. 
	nop			;d15c	00 	. 
	nop			;d15d	00 	. 
	nop			;d15e	00 	. 
	nop			;d15f	00 	. 
	inc bc			;d160	03 	. 
	nop			;d161	00 	. 
	nop			;d162	00 	. 
	nop			;d163	00 	. 
	nop			;d164	00 	. 
	nop			;d165	00 	. 
	nop			;d166	00 	. 
	inc sp			;d167	33 	3 
	ccf			;d168	3f 	? 
	jr c,ld183h		;d169	38 18 	8 . 
	rrca			;d16b	0f 	. 
	rlca			;d16c	07 	. 
	inc c			;d16d	0c 	. 
	inc e			;d16e	1c 	. 
	rrca			;d16f	0f 	. 
	rlca			;d170	07 	. 
	inc c			;d171	0c 	. 
	inc c			;d172	0c 	. 
	rrca			;d173	0f 	. 
	rrca			;d174	0f 	. 
	inc c			;d175	0c 	. 
	inc c			;d176	0c 	. 
	rrca			;d177	0f 	. 
	rlca			;d178	07 	. 
	inc bc			;d179	03 	. 
	ld bc,00000h		;d17a	01 00 00 	. . . 
	nop			;d17d	00 	. 
	nop			;d17e	00 	. 
	rlca			;d17f	07 	. 
ld180h:
	rlca			;d180	07 	. 
	nop			;d181	00 	. 
ld182h:
	nop			;d182	00 	. 
ld183h:
	nop			;d183	00 	. 
	nop			;d184	00 	. 
	nop			;d185	00 	. 
	nop			;d186	00 	. 
	inc bc			;d187	03 	. 
	nop			;d188	00 	. 
	nop			;d189	00 	. 
	nop			;d18a	00 	. 
	nop			;d18b	00 	. 
	nop			;d18c	00 	. 
	nop			;d18d	00 	. 
	nop			;d18e	00 	. 
	nop			;d18f	00 	. 
	nop			;d190	00 	. 
	nop			;d191	00 	. 
	nop			;d192	00 	. 
	nop			;d193	00 	. 
	nop			;d194	00 	. 
	nop			;d195	00 	. 
	nop			;d196	00 	. 
	nop			;d197	00 	. 
	nop			;d198	00 	. 
	nop			;d199	00 	. 
	nop			;d19a	00 	. 
	nop			;d19b	00 	. 
	nop			;d19c	00 	. 
	nop			;d19d	00 	. 
	inc bc			;d19e	03 	. 
	nop			;d19f	00 	. 
	nop			;d1a0	00 	. 
	nop			;d1a1	00 	. 
	nop			;d1a2	00 	. 
	nop			;d1a3	00 	. 
	nop			;d1a4	00 	. 
	nop			;d1a5	00 	. 
	nop			;d1a6	00 	. 
	nop			;d1a7	00 	. 
	nop			;d1a8	00 	. 
	nop			;d1a9	00 	. 
	nop			;d1aa	00 	. 
	nop			;d1ab	00 	. 
	nop			;d1ac	00 	. 
	nop			;d1ad	00 	. 
	nop			;d1ae	00 	. 
	nop			;d1af	00 	. 
	nop			;d1b0	00 	. 
	nop			;d1b1	00 	. 
	nop			;d1b2	00 	. 
	nop			;d1b3	00 	. 
	nop			;d1b4	00 	. 
	nop			;d1b5	00 	. 
	nop			;d1b6	00 	. 
	nop			;d1b7	00 	. 
	nop			;d1b8	00 	. 
	nop			;d1b9	00 	. 
	nop			;d1ba	00 	. 
	nop			;d1bb	00 	. 
	nop			;d1bc	00 	. 
	nop			;d1bd	00 	. 
	nop			;d1be	00 	. 
	nop			;d1bf	00 	. 
	nop			;d1c0	00 	. 
	nop			;d1c1	00 	. 
	nop			;d1c2	00 	. 
	nop			;d1c3	00 	. 
	nop			;d1c4	00 	. 
	nop			;d1c5	00 	. 
	nop			;d1c6	00 	. 
	nop			;d1c7	00 	. 
	nop			;d1c8	00 	. 
	nop			;d1c9	00 	. 
	nop			;d1ca	00 	. 
	nop			;d1cb	00 	. 
	nop			;d1cc	00 	. 
	ex af,af'			;d1cd	08 	. 
	jr nz,ld1f0h		;d1ce	20 20 	    
	jr nz,ld1f2h		;d1d0	20 20 	    
	ex af,af'			;d1d2	08 	. 
	nop			;d1d3	00 	. 
	nop			;d1d4	00 	. 
	nop			;d1d5	00 	. 
	nop			;d1d6	00 	. 
	nop			;d1d7	00 	. 
	nop			;d1d8	00 	. 
	nop			;d1d9	00 	. 
	nop			;d1da	00 	. 
	nop			;d1db	00 	. 
	nop			;d1dc	00 	. 
	nop			;d1dd	00 	. 
	nop			;d1de	00 	. 
	nop			;d1df	00 	. 
	inc bc			;d1e0	03 	. 
	nop			;d1e1	00 	. 
	nop			;d1e2	00 	. 
	nop			;d1e3	00 	. 
	nop			;d1e4	00 	. 
	nop			;d1e5	00 	. 
	nop			;d1e6	00 	. 
	inc bc			;d1e7	03 	. 
	nop			;d1e8	00 	. 
	nop			;d1e9	00 	. 
	nop			;d1ea	00 	. 
	nop			;d1eb	00 	. 
	nop			;d1ec	00 	. 
	nop			;d1ed	00 	. 
	nop			;d1ee	00 	. 
	nop			;d1ef	00 	. 
ld1f0h:
	nop			;d1f0	00 	. 
	nop			;d1f1	00 	. 
ld1f2h:
	nop			;d1f2	00 	. 
	nop			;d1f3	00 	. 
	nop			;d1f4	00 	. 
	nop			;d1f5	00 	. 
	nop			;d1f6	00 	. 
	nop			;d1f7	00 	. 
	nop			;d1f8	00 	. 
	nop			;d1f9	00 	. 
	nop			;d1fa	00 	. 
	nop			;d1fb	00 	. 
	nop			;d1fc	00 	. 
	nop			;d1fd	00 	. 
	nop			;d1fe	00 	. 
	inc bc			;d1ff	03 	. 
	inc bc			;d200	03 	. 
	nop			;d201	00 	. 
	nop			;d202	00 	. 
	nop			;d203	00 	. 
	nop			;d204	00 	. 
	nop			;d205	00 	. 
	nop			;d206	00 	. 
	inc bc			;d207	03 	. 
	nop			;d208	00 	. 
	nop			;d209	00 	. 
	nop			;d20a	00 	. 
	nop			;d20b	00 	. 
	nop			;d20c	00 	. 
	nop			;d20d	00 	. 
	nop			;d20e	00 	. 
	nop			;d20f	00 	. 
	nop			;d210	00 	. 
	nop			;d211	00 	. 
	nop			;d212	00 	. 
	nop			;d213	00 	. 
	nop			;d214	00 	. 
	nop			;d215	00 	. 
	nop			;d216	00 	. 
	nop			;d217	00 	. 
	nop			;d218	00 	. 
	nop			;d219	00 	. 
	nop			;d21a	00 	. 
	nop			;d21b	00 	. 
	nop			;d21c	00 	. 
	nop			;d21d	00 	. 
	ld bc,00000h		;d21e	01 00 00 	. . . 
	nop			;d221	00 	. 
	nop			;d222	00 	. 
	nop			;d223	00 	. 
	nop			;d224	00 	. 
	nop			;d225	00 	. 
	nop			;d226	00 	. 
	nop			;d227	00 	. 
	nop			;d228	00 	. 
	nop			;d229	00 	. 
	nop			;d22a	00 	. 
	nop			;d22b	00 	. 
	nop			;d22c	00 	. 
	nop			;d22d	00 	. 
	nop			;d22e	00 	. 
	nop			;d22f	00 	. 
	nop			;d230	00 	. 
	nop			;d231	00 	. 
	nop			;d232	00 	. 
	nop			;d233	00 	. 
	nop			;d234	00 	. 
	nop			;d235	00 	. 
	nop			;d236	00 	. 
	nop			;d237	00 	. 
	nop			;d238	00 	. 
	nop			;d239	00 	. 
	nop			;d23a	00 	. 
	nop			;d23b	00 	. 
	nop			;d23c	00 	. 
	nop			;d23d	00 	. 
	nop			;d23e	00 	. 
	nop			;d23f	00 	. 
	rlca			;d240	07 	. 
	rlca			;d241	07 	. 
	rlca			;d242	07 	. 
	nop			;d243	00 	. 
	nop			;d244	00 	. 
	nop			;d245	00 	. 
	nop			;d246	00 	. 
	nop			;d247	00 	. 
	nop			;d248	00 	. 
	nop			;d249	00 	. 
	nop			;d24a	00 	. 
	nop			;d24b	00 	. 
	nop			;d24c	00 	. 
	ex af,af'			;d24d	08 	. 
	jr nc,ld270h		;d24e	30 20 	0   
	jr nz,ld282h		;d250	20 30 	  0 
	ex af,af'			;d252	08 	. 
	nop			;d253	00 	. 
	nop			;d254	00 	. 
	nop			;d255	00 	. 
	nop			;d256	00 	. 
	nop			;d257	00 	. 
	nop			;d258	00 	. 
	nop			;d259	00 	. 
	nop			;d25a	00 	. 
	nop			;d25b	00 	. 
	nop			;d25c	00 	. 
	nop			;d25d	00 	. 
	nop			;d25e	00 	. 
	nop			;d25f	00 	. 
	inc bc			;d260	03 	. 
	nop			;d261	00 	. 
	nop			;d262	00 	. 
	nop			;d263	00 	. 
	nop			;d264	00 	. 
	nop			;d265	00 	. 
	ld bc,00003h		;d266	01 03 00 	. . . 
	nop			;d269	00 	. 
	nop			;d26a	00 	. 
	nop			;d26b	00 	. 
	nop			;d26c	00 	. 
	nop			;d26d	00 	. 
	nop			;d26e	00 	. 
	nop			;d26f	00 	. 
ld270h:
	nop			;d270	00 	. 
	nop			;d271	00 	. 
	nop			;d272	00 	. 
	nop			;d273	00 	. 
	nop			;d274	00 	. 
	nop			;d275	00 	. 
	nop			;d276	00 	. 
	nop			;d277	00 	. 
	nop			;d278	00 	. 
	nop			;d279	00 	. 
	nop			;d27a	00 	. 
	nop			;d27b	00 	. 
	nop			;d27c	00 	. 
	nop			;d27d	00 	. 
	nop			;d27e	00 	. 
	inc bc			;d27f	03 	. 
	inc bc			;d280	03 	. 
	nop			;d281	00 	. 
ld282h:
	nop			;d282	00 	. 
	nop			;d283	00 	. 
	nop			;d284	00 	. 
	nop			;d285	00 	. 
	nop			;d286	00 	. 
	inc bc			;d287	03 	. 
	nop			;d288	00 	. 
	nop			;d289	00 	. 
	nop			;d28a	00 	. 
	nop			;d28b	00 	. 
	nop			;d28c	00 	. 
	nop			;d28d	00 	. 
	nop			;d28e	00 	. 
	nop			;d28f	00 	. 
	nop			;d290	00 	. 
	nop			;d291	00 	. 
	nop			;d292	00 	. 
	nop			;d293	00 	. 
	nop			;d294	00 	. 
	nop			;d295	00 	. 
	nop			;d296	00 	. 
	nop			;d297	00 	. 
	nop			;d298	00 	. 
	nop			;d299	00 	. 
	nop			;d29a	00 	. 
	nop			;d29b	00 	. 
	nop			;d29c	00 	. 
	nop			;d29d	00 	. 
	ld bc,00000h		;d29e	01 00 00 	. . . 
	nop			;d2a1	00 	. 
	nop			;d2a2	00 	. 
	nop			;d2a3	00 	. 
	nop			;d2a4	00 	. 
	nop			;d2a5	00 	. 
	nop			;d2a6	00 	. 
	nop			;d2a7	00 	. 
	nop			;d2a8	00 	. 
	nop			;d2a9	00 	. 
	nop			;d2aa	00 	. 
	nop			;d2ab	00 	. 
	nop			;d2ac	00 	. 
	nop			;d2ad	00 	. 
	nop			;d2ae	00 	. 
	nop			;d2af	00 	. 
	nop			;d2b0	00 	. 
	nop			;d2b1	00 	. 
	nop			;d2b2	00 	. 
	nop			;d2b3	00 	. 
	nop			;d2b4	00 	. 
	nop			;d2b5	00 	. 
	nop			;d2b6	00 	. 
	nop			;d2b7	00 	. 
	nop			;d2b8	00 	. 
	nop			;d2b9	00 	. 
	nop			;d2ba	00 	. 
	nop			;d2bb	00 	. 
	nop			;d2bc	00 	. 
	nop			;d2bd	00 	. 
	nop			;d2be	00 	. 
	nop			;d2bf	00 	. 
	rlca			;d2c0	07 	. 
	inc b			;d2c1	04 	. 
	rlca			;d2c2	07 	. 
	nop			;d2c3	00 	. 
	nop			;d2c4	00 	. 
	nop			;d2c5	00 	. 
	nop			;d2c6	00 	. 
	nop			;d2c7	00 	. 
	nop			;d2c8	00 	. 
	ld bc,00703h		;d2c9	01 03 07 	. . . 
	rrca			;d2cc	0f 	. 
	ex af,af'			;d2cd	08 	. 
	jr nz,ld2f0h		;d2ce	20 20 	    
	jr nz,ld2f2h		;d2d0	20 20 	    
	ex af,af'			;d2d2	08 	. 
	nop			;d2d3	00 	. 
	nop			;d2d4	00 	. 
	nop			;d2d5	00 	. 
	nop			;d2d6	00 	. 
	nop			;d2d7	00 	. 
	nop			;d2d8	00 	. 
	nop			;d2d9	00 	. 
	nop			;d2da	00 	. 
	nop			;d2db	00 	. 
	nop			;d2dc	00 	. 
	nop			;d2dd	00 	. 
	nop			;d2de	00 	. 
	nop			;d2df	00 	. 
	inc bc			;d2e0	03 	. 
	nop			;d2e1	00 	. 
	nop			;d2e2	00 	. 
	nop			;d2e3	00 	. 
	nop			;d2e4	00 	. 
	nop			;d2e5	00 	. 
	nop			;d2e6	00 	. 
	nop			;d2e7	00 	. 
	nop			;d2e8	00 	. 
	nop			;d2e9	00 	. 
	nop			;d2ea	00 	. 
	nop			;d2eb	00 	. 
	nop			;d2ec	00 	. 
	nop			;d2ed	00 	. 
	nop			;d2ee	00 	. 
	nop			;d2ef	00 	. 
ld2f0h:
	nop			;d2f0	00 	. 
	nop			;d2f1	00 	. 
ld2f2h:
	nop			;d2f2	00 	. 
	nop			;d2f3	00 	. 
	nop			;d2f4	00 	. 
	nop			;d2f5	00 	. 
	nop			;d2f6	00 	. 
	nop			;d2f7	00 	. 
	nop			;d2f8	00 	. 
	nop			;d2f9	00 	. 
	nop			;d2fa	00 	. 
	nop			;d2fb	00 	. 
	nop			;d2fc	00 	. 
	nop			;d2fd	00 	. 
	nop			;d2fe	00 	. 
	rlca			;d2ff	07 	. 
	rlca			;d300	07 	. 
	nop			;d301	00 	. 
	nop			;d302	00 	. 
	nop			;d303	00 	. 
	nop			;d304	00 	. 
	nop			;d305	00 	. 
	nop			;d306	00 	. 
	inc bc			;d307	03 	. 
	nop			;d308	00 	. 
	nop			;d309	00 	. 
	nop			;d30a	00 	. 
	ld bc,00000h		;d30b	01 00 00 	. . . 
	nop			;d30e	00 	. 
	nop			;d30f	00 	. 
	nop			;d310	00 	. 
	nop			;d311	00 	. 
	nop			;d312	00 	. 
	nop			;d313	00 	. 
	nop			;d314	00 	. 
	nop			;d315	00 	. 
	nop			;d316	00 	. 
	nop			;d317	00 	. 
	nop			;d318	00 	. 
	nop			;d319	00 	. 
	nop			;d31a	00 	. 
	nop			;d31b	00 	. 
	nop			;d31c	00 	. 
	nop			;d31d	00 	. 
	inc bc			;d31e	03 	. 
	nop			;d31f	00 	. 
	nop			;d320	00 	. 
	nop			;d321	00 	. 
	nop			;d322	00 	. 
	nop			;d323	00 	. 
	nop			;d324	00 	. 
	nop			;d325	00 	. 
	nop			;d326	00 	. 
	nop			;d327	00 	. 
	nop			;d328	00 	. 
	nop			;d329	00 	. 
	nop			;d32a	00 	. 
	nop			;d32b	00 	. 
	nop			;d32c	00 	. 
	nop			;d32d	00 	. 
	nop			;d32e	00 	. 
	nop			;d32f	00 	. 
	nop			;d330	00 	. 
	nop			;d331	00 	. 
	nop			;d332	00 	. 
	nop			;d333	00 	. 
	nop			;d334	00 	. 
	nop			;d335	00 	. 
	nop			;d336	00 	. 
	nop			;d337	00 	. 
	nop			;d338	00 	. 
	nop			;d339	00 	. 
	nop			;d33a	00 	. 
	nop			;d33b	00 	. 
	nop			;d33c	00 	. 
	nop			;d33d	00 	. 
	nop			;d33e	00 	. 
	nop			;d33f	00 	. 
	rlca			;d340	07 	. 
	dec b			;d341	05 	. 
	rlca			;d342	07 	. 
	nop			;d343	00 	. 
	nop			;d344	00 	. 
	nop			;d345	00 	. 
	nop			;d346	00 	. 
	nop			;d347	00 	. 
	nop			;d348	00 	. 
	nop			;d349	00 	. 
	nop			;d34a	00 	. 
	nop			;d34b	00 	. 
	nop			;d34c	00 	. 
	ex af,af'			;d34d	08 	. 
	jr nc,ld370h		;d34e	30 20 	0   
	jr nz,ld382h		;d350	20 30 	  0 
	ex af,af'			;d352	08 	. 
	nop			;d353	00 	. 
	nop			;d354	00 	. 
	nop			;d355	00 	. 
	nop			;d356	00 	. 
	nop			;d357	00 	. 
	nop			;d358	00 	. 
	nop			;d359	00 	. 
	nop			;d35a	00 	. 
	nop			;d35b	00 	. 
	nop			;d35c	00 	. 
	nop			;d35d	00 	. 
	nop			;d35e	00 	. 
	nop			;d35f	00 	. 
	inc bc			;d360	03 	. 
	nop			;d361	00 	. 
	nop			;d362	00 	. 
	nop			;d363	00 	. 
	nop			;d364	00 	. 
	nop			;d365	00 	. 
	nop			;d366	00 	. 
	nop			;d367	00 	. 
	nop			;d368	00 	. 
	nop			;d369	00 	. 
	nop			;d36a	00 	. 
	nop			;d36b	00 	. 
	nop			;d36c	00 	. 
	nop			;d36d	00 	. 
	nop			;d36e	00 	. 
	nop			;d36f	00 	. 
ld370h:
	nop			;d370	00 	. 
	nop			;d371	00 	. 
	nop			;d372	00 	. 
	nop			;d373	00 	. 
	nop			;d374	00 	. 
	nop			;d375	00 	. 
	nop			;d376	00 	. 
	nop			;d377	00 	. 
	nop			;d378	00 	. 
	nop			;d379	00 	. 
	nop			;d37a	00 	. 
	nop			;d37b	00 	. 
	nop			;d37c	00 	. 
	nop			;d37d	00 	. 
	nop			;d37e	00 	. 
	inc bc			;d37f	03 	. 
	inc bc			;d380	03 	. 
	nop			;d381	00 	. 
ld382h:
	nop			;d382	00 	. 
	nop			;d383	00 	. 
	nop			;d384	00 	. 
	nop			;d385	00 	. 
	nop			;d386	00 	. 
	inc bc			;d387	03 	. 
	nop			;d388	00 	. 
	nop			;d389	00 	. 
	nop			;d38a	00 	. 
	inc bc			;d38b	03 	. 
	nop			;d38c	00 	. 
	nop			;d38d	00 	. 
	nop			;d38e	00 	. 
	nop			;d38f	00 	. 
	nop			;d390	00 	. 
	nop			;d391	00 	. 
	nop			;d392	00 	. 
	nop			;d393	00 	. 
	nop			;d394	00 	. 
	nop			;d395	00 	. 
	nop			;d396	00 	. 
	nop			;d397	00 	. 
	nop			;d398	00 	. 
	nop			;d399	00 	. 
	nop			;d39a	00 	. 
	nop			;d39b	00 	. 
	nop			;d39c	00 	. 
	nop			;d39d	00 	. 
	inc bc			;d39e	03 	. 
	nop			;d39f	00 	. 
	nop			;d3a0	00 	. 
	nop			;d3a1	00 	. 
	nop			;d3a2	00 	. 
	nop			;d3a3	00 	. 
	nop			;d3a4	00 	. 
	nop			;d3a5	00 	. 
	nop			;d3a6	00 	. 
	nop			;d3a7	00 	. 
	nop			;d3a8	00 	. 
	nop			;d3a9	00 	. 
	nop			;d3aa	00 	. 
	nop			;d3ab	00 	. 
	nop			;d3ac	00 	. 
	nop			;d3ad	00 	. 
	nop			;d3ae	00 	. 
	ld bc,00001h		;d3af	01 01 00 	. . . 
	nop			;d3b2	00 	. 
	nop			;d3b3	00 	. 
	nop			;d3b4	00 	. 
	nop			;d3b5	00 	. 
	nop			;d3b6	00 	. 
	nop			;d3b7	00 	. 
	nop			;d3b8	00 	. 
	nop			;d3b9	00 	. 
	ld bc,00001h		;d3ba	01 01 00 	. . . 
	nop			;d3bd	00 	. 
	nop			;d3be	00 	. 
	nop			;d3bf	00 	. 
	nop			;d3c0	00 	. 
	nop			;d3c1	00 	. 
	nop			;d3c2	00 	. 
	nop			;d3c3	00 	. 
	nop			;d3c4	00 	. 
	nop			;d3c5	00 	. 
	nop			;d3c6	00 	. 
	nop			;d3c7	00 	. 
	nop			;d3c8	00 	. 
	nop			;d3c9	00 	. 
	nop			;d3ca	00 	. 
	nop			;d3cb	00 	. 
	nop			;d3cc	00 	. 
	ex af,af'			;d3cd	08 	. 
	jr nz,ld3f0h		;d3ce	20 20 	    
	jr nz,ld3f2h		;d3d0	20 20 	    
	ex af,af'			;d3d2	08 	. 
	rrca			;d3d3	0f 	. 
	rlca			;d3d4	07 	. 
	inc bc			;d3d5	03 	. 
	ld bc,00000h		;d3d6	01 00 00 	. . . 
	nop			;d3d9	00 	. 
	nop			;d3da	00 	. 
	nop			;d3db	00 	. 
	nop			;d3dc	00 	. 
	nop			;d3dd	00 	. 
	nop			;d3de	00 	. 
	nop			;d3df	00 	. 
	inc bc			;d3e0	03 	. 
	nop			;d3e1	00 	. 
	nop			;d3e2	00 	. 
	nop			;d3e3	00 	. 
	nop			;d3e4	00 	. 
	nop			;d3e5	00 	. 
	nop			;d3e6	00 	. 
	nop			;d3e7	00 	. 
	nop			;d3e8	00 	. 
	nop			;d3e9	00 	. 
	nop			;d3ea	00 	. 
	nop			;d3eb	00 	. 
	nop			;d3ec	00 	. 
	nop			;d3ed	00 	. 
	nop			;d3ee	00 	. 
	nop			;d3ef	00 	. 
ld3f0h:
	nop			;d3f0	00 	. 
	nop			;d3f1	00 	. 
ld3f2h:
	nop			;d3f2	00 	. 
	nop			;d3f3	00 	. 
	nop			;d3f4	00 	. 
	nop			;d3f5	00 	. 
	nop			;d3f6	00 	. 
	nop			;d3f7	00 	. 
	nop			;d3f8	00 	. 
	nop			;d3f9	00 	. 
	nop			;d3fa	00 	. 
	nop			;d3fb	00 	. 
	nop			;d3fc	00 	. 
	nop			;d3fd	00 	. 
	nop			;d3fe	00 	. 
	inc bc			;d3ff	03 	. 
	inc bc			;d400	03 	. 
	nop			;d401	00 	. 
	nop			;d402	00 	. 
	nop			;d403	00 	. 
	nop			;d404	00 	. 
	nop			;d405	00 	. 
	nop			;d406	00 	. 
	inc bc			;d407	03 	. 
	nop			;d408	00 	. 
	nop			;d409	00 	. 
	nop			;d40a	00 	. 
	rlca			;d40b	07 	. 
	nop			;d40c	00 	. 
	nop			;d40d	00 	. 
	nop			;d40e	00 	. 
	rra			;d40f	1f 	. 
	rra			;d410	1f 	. 
	rra			;d411	1f 	. 
	inc e			;d412	1c 	. 
	rra			;d413	1f 	. 
	rra			;d414	1f 	. 
	nop			;d415	00 	. 
	nop			;d416	00 	. 
	nop			;d417	00 	. 
	nop			;d418	00 	. 
	nop			;d419	00 	. 
	nop			;d41a	00 	. 
	nop			;d41b	00 	. 
	nop			;d41c	00 	. 
	nop			;d41d	00 	. 
	inc bc			;d41e	03 	. 
	nop			;d41f	00 	. 
	nop			;d420	00 	. 
	nop			;d421	00 	. 
	nop			;d422	00 	. 
	nop			;d423	00 	. 
	nop			;d424	00 	. 
	nop			;d425	00 	. 
	nop			;d426	00 	. 
	nop			;d427	00 	. 
	nop			;d428	00 	. 
	nop			;d429	00 	. 
	nop			;d42a	00 	. 
	nop			;d42b	00 	. 
	nop			;d42c	00 	. 
	nop			;d42d	00 	. 
	nop			;d42e	00 	. 
	ld bc,00203h		;d42f	01 03 02 	. . . 
	ld (bc),a			;d432	02 	. 
	ld (bc),a			;d433	02 	. 
	ld (bc),a			;d434	02 	. 
	ld (bc),a			;d435	02 	. 
	ld (bc),a			;d436	02 	. 
	ld (bc),a			;d437	02 	. 
	ld (bc),a			;d438	02 	. 
	ld (bc),a			;d439	02 	. 
	inc bc			;d43a	03 	. 
	ld bc,00000h		;d43b	01 00 00 	. . . 
	nop			;d43e	00 	. 
	nop			;d43f	00 	. 
	nop			;d440	00 	. 
	nop			;d441	00 	. 
	nop			;d442	00 	. 
	nop			;d443	00 	. 
	nop			;d444	00 	. 
	nop			;d445	00 	. 
	nop			;d446	00 	. 
	nop			;d447	00 	. 
	nop			;d448	00 	. 
	nop			;d449	00 	. 
	nop			;d44a	00 	. 
	nop			;d44b	00 	. 
	nop			;d44c	00 	. 
	ex af,af'			;d44d	08 	. 
	jr nc,ld470h		;d44e	30 20 	0   
	jr nz,ld482h		;d450	20 30 	  0 
	ex af,af'			;d452	08 	. 
	nop			;d453	00 	. 
	nop			;d454	00 	. 
	nop			;d455	00 	. 
	nop			;d456	00 	. 
	nop			;d457	00 	. 
	nop			;d458	00 	. 
	nop			;d459	00 	. 
	nop			;d45a	00 	. 
	nop			;d45b	00 	. 
	nop			;d45c	00 	. 
	nop			;d45d	00 	. 
	nop			;d45e	00 	. 
	nop			;d45f	00 	. 
	inc bc			;d460	03 	. 
	nop			;d461	00 	. 
	nop			;d462	00 	. 
	nop			;d463	00 	. 
	nop			;d464	00 	. 
	nop			;d465	00 	. 
	nop			;d466	00 	. 
	nop			;d467	00 	. 
	nop			;d468	00 	. 
	nop			;d469	00 	. 
	nop			;d46a	00 	. 
	nop			;d46b	00 	. 
	nop			;d46c	00 	. 
	nop			;d46d	00 	. 
	nop			;d46e	00 	. 
	nop			;d46f	00 	. 
ld470h:
	nop			;d470	00 	. 
	nop			;d471	00 	. 
	nop			;d472	00 	. 
	nop			;d473	00 	. 
	nop			;d474	00 	. 
	nop			;d475	00 	. 
	nop			;d476	00 	. 
	nop			;d477	00 	. 
	nop			;d478	00 	. 
	nop			;d479	00 	. 
	nop			;d47a	00 	. 
	nop			;d47b	00 	. 
	nop			;d47c	00 	. 
	nop			;d47d	00 	. 
	nop			;d47e	00 	. 
	rlca			;d47f	07 	. 
	rlca			;d480	07 	. 
	nop			;d481	00 	. 
ld482h:
	nop			;d482	00 	. 
	nop			;d483	00 	. 
	nop			;d484	00 	. 
	nop			;d485	00 	. 
	nop			;d486	00 	. 
	inc bc			;d487	03 	. 
	nop			;d488	00 	. 
	nop			;d489	00 	. 
	nop			;d48a	00 	. 
	rrca			;d48b	0f 	. 
	rra			;d48c	1f 	. 
	ccf			;d48d	3f 	? 
	ccf			;d48e	3f 	? 
	ld sp,02020h		;d48f	31 20 20 	1     
	jr nz,ld4b4h		;d492	20 20 	    
	ld de,00000h		;d494	11 00 00 	. . . 
	nop			;d497	00 	. 
	nop			;d498	00 	. 
	nop			;d499	00 	. 
	nop			;d49a	00 	. 
	nop			;d49b	00 	. 
	nop			;d49c	00 	. 
	nop			;d49d	00 	. 
	inc bc			;d49e	03 	. 
	nop			;d49f	00 	. 
	nop			;d4a0	00 	. 
	nop			;d4a1	00 	. 
	nop			;d4a2	00 	. 
	nop			;d4a3	00 	. 
	nop			;d4a4	00 	. 
	nop			;d4a5	00 	. 
	nop			;d4a6	00 	. 
	nop			;d4a7	00 	. 
	nop			;d4a8	00 	. 
	nop			;d4a9	00 	. 
	nop			;d4aa	00 	. 
	nop			;d4ab	00 	. 
	nop			;d4ac	00 	. 
	nop			;d4ad	00 	. 
	nop			;d4ae	00 	. 
	ld bc,00203h		;d4af	01 03 02 	. . . 
	ld (bc),a			;d4b2	02 	. 
	ld (bc),a			;d4b3	02 	. 
ld4b4h:
	ld (bc),a			;d4b4	02 	. 
	ld (bc),a			;d4b5	02 	. 
	ld (bc),a			;d4b6	02 	. 
	ld (bc),a			;d4b7	02 	. 
	inc bc			;d4b8	03 	. 
	ld (bc),a			;d4b9	02 	. 
	ld (bc),a			;d4ba	02 	. 
	ld bc,00000h		;d4bb	01 00 00 	. . . 
	nop			;d4be	00 	. 
	nop			;d4bf	00 	. 
	nop			;d4c0	00 	. 
	nop			;d4c1	00 	. 
	nop			;d4c2	00 	. 
	nop			;d4c3	00 	. 
	nop			;d4c4	00 	. 
	nop			;d4c5	00 	. 
	nop			;d4c6	00 	. 
	nop			;d4c7	00 	. 
	nop			;d4c8	00 	. 
	nop			;d4c9	00 	. 
	nop			;d4ca	00 	. 
	nop			;d4cb	00 	. 
	nop			;d4cc	00 	. 
	ex af,af'			;d4cd	08 	. 
	jr nz,ld4f0h		;d4ce	20 20 	    
	jr nz,ld4f2h		;d4d0	20 20 	    
	ex af,af'			;d4d2	08 	. 
	nop			;d4d3	00 	. 
	nop			;d4d4	00 	. 
	nop			;d4d5	00 	. 
	nop			;d4d6	00 	. 
	nop			;d4d7	00 	. 
	nop			;d4d8	00 	. 
	nop			;d4d9	00 	. 
	nop			;d4da	00 	. 
	nop			;d4db	00 	. 
	nop			;d4dc	00 	. 
	nop			;d4dd	00 	. 
	nop			;d4de	00 	. 
	inc bc			;d4df	03 	. 
	inc bc			;d4e0	03 	. 
	ld (bc),a			;d4e1	02 	. 
	ld (bc),a			;d4e2	02 	. 
	ld (bc),a			;d4e3	02 	. 
	ld (bc),a			;d4e4	02 	. 
	inc bc			;d4e5	03 	. 
	inc bc			;d4e6	03 	. 
	inc bc			;d4e7	03 	. 
	ld bc,00301h		;d4e8	01 01 03 	. . . 
	inc bc			;d4eb	03 	. 
	inc bc			;d4ec	03 	. 
	inc bc			;d4ed	03 	. 
	inc bc			;d4ee	03 	. 
	inc bc			;d4ef	03 	. 
ld4f0h:
	inc bc			;d4f0	03 	. 
	nop			;d4f1	00 	. 
ld4f2h:
	inc bc			;d4f2	03 	. 
	inc bc			;d4f3	03 	. 
	inc bc			;d4f4	03 	. 
	inc bc			;d4f5	03 	. 
	inc bc			;d4f6	03 	. 
	inc bc			;d4f7	03 	. 
	nop			;d4f8	00 	. 
	nop			;d4f9	00 	. 
	nop			;d4fa	00 	. 
	nop			;d4fb	00 	. 
	nop			;d4fc	00 	. 
	nop			;d4fd	00 	. 
	nop			;d4fe	00 	. 
	inc bc			;d4ff	03 	. 
	inc bc			;d500	03 	. 
	nop			;d501	00 	. 
	nop			;d502	00 	. 
	nop			;d503	00 	. 
	nop			;d504	00 	. 
	nop			;d505	00 	. 
	nop			;d506	00 	. 
	inc bc			;d507	03 	. 
	nop			;d508	00 	. 
	nop			;d509	00 	. 
	nop			;d50a	00 	. 
	nop			;d50b	00 	. 
	nop			;d50c	00 	. 
	nop			;d50d	00 	. 
	nop			;d50e	00 	. 
	rra			;d50f	1f 	. 
	jr nz,ld532h		;d510	20 20 	    
	jr nz,ld534h		;d512	20 20 	    
	rra			;d514	1f 	. 
	nop			;d515	00 	. 
	nop			;d516	00 	. 
	nop			;d517	00 	. 
	nop			;d518	00 	. 
	nop			;d519	00 	. 
	nop			;d51a	00 	. 
	nop			;d51b	00 	. 
	nop			;d51c	00 	. 
	nop			;d51d	00 	. 
	inc bc			;d51e	03 	. 
	nop			;d51f	00 	. 
	nop			;d520	00 	. 
	nop			;d521	00 	. 
	nop			;d522	00 	. 
	nop			;d523	00 	. 
	nop			;d524	00 	. 
	nop			;d525	00 	. 
	nop			;d526	00 	. 
	nop			;d527	00 	. 
	nop			;d528	00 	. 
	nop			;d529	00 	. 
	nop			;d52a	00 	. 
	nop			;d52b	00 	. 
	nop			;d52c	00 	. 
	nop			;d52d	00 	. 
	nop			;d52e	00 	. 
	nop			;d52f	00 	. 
	ld (bc),a			;d530	02 	. 
	ld (bc),a			;d531	02 	. 
ld532h:
	dec b			;d532	05 	. 
	inc b			;d533	04 	. 
ld534h:
	inc b			;d534	04 	. 
	inc b			;d535	04 	. 
	inc b			;d536	04 	. 
	inc b			;d537	04 	. 
	inc b			;d538	04 	. 
	ld (bc),a			;d539	02 	. 
	inc bc			;d53a	03 	. 
	ld bc,00000h		;d53b	01 00 00 	. . . 
	nop			;d53e	00 	. 
	nop			;d53f	00 	. 
	nop			;d540	00 	. 
	nop			;d541	00 	. 
	nop			;d542	00 	. 
	nop			;d543	00 	. 
	nop			;d544	00 	. 
	nop			;d545	00 	. 
	nop			;d546	00 	. 
	nop			;d547	00 	. 
	nop			;d548	00 	. 
	nop			;d549	00 	. 
	nop			;d54a	00 	. 
	nop			;d54b	00 	. 
	nop			;d54c	00 	. 
	ex af,af'			;d54d	08 	. 
	jr nc,ld570h		;d54e	30 20 	0   
	jr nz,ld582h		;d550	20 30 	  0 
	ex af,af'			;d552	08 	. 
	nop			;d553	00 	. 
	nop			;d554	00 	. 
	nop			;d555	00 	. 
	nop			;d556	00 	. 
	nop			;d557	00 	. 
	nop			;d558	00 	. 
	nop			;d559	00 	. 
	nop			;d55a	00 	. 
	nop			;d55b	00 	. 
	nop			;d55c	00 	. 
	nop			;d55d	00 	. 
	nop			;d55e	00 	. 
	ld (bc),a			;d55f	02 	. 
	nop			;d560	00 	. 
	nop			;d561	00 	. 
	nop			;d562	00 	. 
	nop			;d563	00 	. 
	nop			;d564	00 	. 
	nop			;d565	00 	. 
	nop			;d566	00 	. 
	nop			;d567	00 	. 
	nop			;d568	00 	. 
	nop			;d569	00 	. 
	nop			;d56a	00 	. 
	nop			;d56b	00 	. 
	nop			;d56c	00 	. 
	nop			;d56d	00 	. 
	nop			;d56e	00 	. 
	nop			;d56f	00 	. 
ld570h:
	nop			;d570	00 	. 
	nop			;d571	00 	. 
	nop			;d572	00 	. 
	nop			;d573	00 	. 
	nop			;d574	00 	. 
	nop			;d575	00 	. 
	nop			;d576	00 	. 
	ld (bc),a			;d577	02 	. 
	nop			;d578	00 	. 
	nop			;d579	00 	. 
	nop			;d57a	00 	. 
	nop			;d57b	00 	. 
	nop			;d57c	00 	. 
	nop			;d57d	00 	. 
	nop			;d57e	00 	. 
	inc bc			;d57f	03 	. 
	inc bc			;d580	03 	. 
	nop			;d581	00 	. 
ld582h:
	nop			;d582	00 	. 
	nop			;d583	00 	. 
	nop			;d584	00 	. 
	nop			;d585	00 	. 
	nop			;d586	00 	. 
	inc bc			;d587	03 	. 
	nop			;d588	00 	. 
	nop			;d589	00 	. 
	nop			;d58a	00 	. 
	nop			;d58b	00 	. 
	nop			;d58c	00 	. 
	nop			;d58d	00 	. 
	nop			;d58e	00 	. 
	ld de,00020h		;d58f	11 20 00 	.   . 
	nop			;d592	00 	. 
	jr nz,ld5a6h		;d593	20 11 	  . 
	nop			;d595	00 	. 
	nop			;d596	00 	. 
	nop			;d597	00 	. 
	nop			;d598	00 	. 
	nop			;d599	00 	. 
	nop			;d59a	00 	. 
	nop			;d59b	00 	. 
	nop			;d59c	00 	. 
	nop			;d59d	00 	. 
	inc bc			;d59e	03 	. 
	nop			;d59f	00 	. 
	nop			;d5a0	00 	. 
	nop			;d5a1	00 	. 
	nop			;d5a2	00 	. 
	nop			;d5a3	00 	. 
	nop			;d5a4	00 	. 
	nop			;d5a5	00 	. 
ld5a6h:
	nop			;d5a6	00 	. 
	nop			;d5a7	00 	. 
	nop			;d5a8	00 	. 
	nop			;d5a9	00 	. 
	nop			;d5aa	00 	. 
	nop			;d5ab	00 	. 
	nop			;d5ac	00 	. 
	nop			;d5ad	00 	. 
	nop			;d5ae	00 	. 
	nop			;d5af	00 	. 
	ld (bc),a			;d5b0	02 	. 
	ld (bc),a			;d5b1	02 	. 
	inc b			;d5b2	04 	. 
	ex af,af'			;d5b3	08 	. 
	add hl,bc			;d5b4	09 	. 
	ex af,af'			;d5b5	08 	. 
	add hl,bc			;d5b6	09 	. 
	ex af,af'			;d5b7	08 	. 
	dec b			;d5b8	05 	. 
	inc bc			;d5b9	03 	. 
	ld (bc),a			;d5ba	02 	. 
	ld bc,00000h		;d5bb	01 00 00 	. . . 
	nop			;d5be	00 	. 
	nop			;d5bf	00 	. 
	nop			;d5c0	00 	. 
	nop			;d5c1	00 	. 
	nop			;d5c2	00 	. 
	nop			;d5c3	00 	. 
	nop			;d5c4	00 	. 
	nop			;d5c5	00 	. 
	nop			;d5c6	00 	. 
	nop			;d5c7	00 	. 
	nop			;d5c8	00 	. 
	nop			;d5c9	00 	. 
	nop			;d5ca	00 	. 
	nop			;d5cb	00 	. 
	nop			;d5cc	00 	. 
	ex af,af'			;d5cd	08 	. 
	jr nz,ld5f0h		;d5ce	20 20 	    
	jr nz,ld5f2h		;d5d0	20 20 	    
	ex af,af'			;d5d2	08 	. 
	nop			;d5d3	00 	. 
	nop			;d5d4	00 	. 
	nop			;d5d5	00 	. 
	nop			;d5d6	00 	. 
	nop			;d5d7	00 	. 
	nop			;d5d8	00 	. 
	nop			;d5d9	00 	. 
	nop			;d5da	00 	. 
	nop			;d5db	00 	. 
	nop			;d5dc	00 	. 
	nop			;d5dd	00 	. 
	nop			;d5de	00 	. 
	inc bc			;d5df	03 	. 
	nop			;d5e0	00 	. 
	nop			;d5e1	00 	. 
	nop			;d5e2	00 	. 
	nop			;d5e3	00 	. 
	nop			;d5e4	00 	. 
	nop			;d5e5	00 	. 
	nop			;d5e6	00 	. 
	nop			;d5e7	00 	. 
	nop			;d5e8	00 	. 
	nop			;d5e9	00 	. 
	nop			;d5ea	00 	. 
	nop			;d5eb	00 	. 
	nop			;d5ec	00 	. 
	nop			;d5ed	00 	. 
	nop			;d5ee	00 	. 
	nop			;d5ef	00 	. 
ld5f0h:
	nop			;d5f0	00 	. 
	nop			;d5f1	00 	. 
ld5f2h:
	nop			;d5f2	00 	. 
	nop			;d5f3	00 	. 
	nop			;d5f4	00 	. 
	nop			;d5f5	00 	. 
	nop			;d5f6	00 	. 
	ld (bc),a			;d5f7	02 	. 
	nop			;d5f8	00 	. 
	nop			;d5f9	00 	. 
	nop			;d5fa	00 	. 
	nop			;d5fb	00 	. 
	nop			;d5fc	00 	. 
	nop			;d5fd	00 	. 
	nop			;d5fe	00 	. 
	rlca			;d5ff	07 	. 
	rlca			;d600	07 	. 
	nop			;d601	00 	. 
	nop			;d602	00 	. 
	nop			;d603	00 	. 
	nop			;d604	00 	. 
	nop			;d605	00 	. 
	nop			;d606	00 	. 
	inc bc			;d607	03 	. 
	nop			;d608	00 	. 
	nop			;d609	00 	. 
	nop			;d60a	00 	. 
	nop			;d60b	00 	. 
	nop			;d60c	00 	. 
	nop			;d60d	00 	. 
	nop			;d60e	00 	. 
	rra			;d60f	1f 	. 
	jr nz,ld632h		;d610	20 20 	    
	jr nz,ld634h		;d612	20 20 	    
	rra			;d614	1f 	. 
	nop			;d615	00 	. 
	nop			;d616	00 	. 
	nop			;d617	00 	. 
	nop			;d618	00 	. 
	nop			;d619	00 	. 
	nop			;d61a	00 	. 
	nop			;d61b	00 	. 
	nop			;d61c	00 	. 
	nop			;d61d	00 	. 
	nop			;d61e	00 	. 
	nop			;d61f	00 	. 
	nop			;d620	00 	. 
	nop			;d621	00 	. 
	nop			;d622	00 	. 
	nop			;d623	00 	. 
	nop			;d624	00 	. 
	nop			;d625	00 	. 
	nop			;d626	00 	. 
	nop			;d627	00 	. 
	nop			;d628	00 	. 
	nop			;d629	00 	. 
	nop			;d62a	00 	. 
	nop			;d62b	00 	. 
	nop			;d62c	00 	. 
	nop			;d62d	00 	. 
	nop			;d62e	00 	. 
	nop			;d62f	00 	. 
	ld (bc),a			;d630	02 	. 
	ld (bc),a			;d631	02 	. 
ld632h:
	inc b			;d632	04 	. 
	ex af,af'			;d633	08 	. 
ld634h:
	djnz ld646h		;d634	10 10 	. . 
	djnz ld640h		;d636	10 08 	. . 
	inc b			;d638	04 	. 
	ld (bc),a			;d639	02 	. 
	ld (bc),a			;d63a	02 	. 
	ld bc,00000h		;d63b	01 00 00 	. . . 
	nop			;d63e	00 	. 
	nop			;d63f	00 	. 
ld640h:
	nop			;d640	00 	. 
	nop			;d641	00 	. 
	nop			;d642	00 	. 
	nop			;d643	00 	. 
	nop			;d644	00 	. 
	nop			;d645	00 	. 
ld646h:
	nop			;d646	00 	. 
	nop			;d647	00 	. 
	nop			;d648	00 	. 
	nop			;d649	00 	. 
	nop			;d64a	00 	. 
	nop			;d64b	00 	. 
	nop			;d64c	00 	. 
	jr ld67fh		;d64d	18 30 	. 0 
	jr nc,ld681h		;d64f	30 30 	0 0 
	jr nc,ld65bh		;d651	30 08 	0 . 
	nop			;d653	00 	. 
	nop			;d654	00 	. 
	nop			;d655	00 	. 
	nop			;d656	00 	. 
	nop			;d657	00 	. 
	nop			;d658	00 	. 
	nop			;d659	00 	. 
	nop			;d65a	00 	. 
ld65bh:
	nop			;d65b	00 	. 
	nop			;d65c	00 	. 
	nop			;d65d	00 	. 
	nop			;d65e	00 	. 
	inc bc			;d65f	03 	. 
	nop			;d660	00 	. 
	nop			;d661	00 	. 
	nop			;d662	00 	. 
	nop			;d663	00 	. 
	nop			;d664	00 	. 
	nop			;d665	00 	. 
	nop			;d666	00 	. 
	nop			;d667	00 	. 
	nop			;d668	00 	. 
	nop			;d669	00 	. 
	nop			;d66a	00 	. 
	nop			;d66b	00 	. 
	nop			;d66c	00 	. 
	nop			;d66d	00 	. 
	nop			;d66e	00 	. 
	nop			;d66f	00 	. 
	nop			;d670	00 	. 
	nop			;d671	00 	. 
	nop			;d672	00 	. 
	nop			;d673	00 	. 
	nop			;d674	00 	. 
	nop			;d675	00 	. 
	nop			;d676	00 	. 
	inc bc			;d677	03 	. 
	nop			;d678	00 	. 
	nop			;d679	00 	. 
	nop			;d67a	00 	. 
	nop			;d67b	00 	. 
	nop			;d67c	00 	. 
	nop			;d67d	00 	. 
	nop			;d67e	00 	. 
ld67fh:
	inc bc			;d67f	03 	. 
	dec bc			;d680	0b 	. 
ld681h:
	nop			;d681	00 	. 
	nop			;d682	00 	. 
	nop			;d683	00 	. 
	nop			;d684	00 	. 
	nop			;d685	00 	. 
	nop			;d686	00 	. 
	inc bc			;d687	03 	. 
	nop			;d688	00 	. 
	nop			;d689	00 	. 
	nop			;d68a	00 	. 
	nop			;d68b	00 	. 
	nop			;d68c	00 	. 
	nop			;d68d	00 	. 
	nop			;d68e	00 	. 
	ld de,02020h		;d68f	11 20 20 	.     
	jr nz,ld6b4h		;d692	20 20 	    
	ld de,00000h		;d694	11 00 00 	. . . 
	nop			;d697	00 	. 
	nop			;d698	00 	. 
	nop			;d699	00 	. 
	nop			;d69a	00 	. 
	nop			;d69b	00 	. 
	nop			;d69c	00 	. 
	nop			;d69d	00 	. 
	nop			;d69e	00 	. 
	nop			;d69f	00 	. 
	nop			;d6a0	00 	. 
	nop			;d6a1	00 	. 
	nop			;d6a2	00 	. 
	nop			;d6a3	00 	. 
	nop			;d6a4	00 	. 
	nop			;d6a5	00 	. 
	nop			;d6a6	00 	. 
	nop			;d6a7	00 	. 
	nop			;d6a8	00 	. 
	nop			;d6a9	00 	. 
	nop			;d6aa	00 	. 
	nop			;d6ab	00 	. 
	nop			;d6ac	00 	. 
	nop			;d6ad	00 	. 
	nop			;d6ae	00 	. 
	nop			;d6af	00 	. 
	ld (bc),a			;d6b0	02 	. 
	ld (bc),a			;d6b1	02 	. 
	inc b			;d6b2	04 	. 
	ex af,af'			;d6b3	08 	. 
ld6b4h:
	djnz ld6d6h		;d6b4	10 20 	.   
	djnz ld6c0h		;d6b6	10 08 	. . 
	inc b			;d6b8	04 	. 
	ld (bc),a			;d6b9	02 	. 
	ld (bc),a			;d6ba	02 	. 
	ld bc,00000h		;d6bb	01 00 00 	. . . 
	nop			;d6be	00 	. 
	nop			;d6bf	00 	. 
ld6c0h:
	nop			;d6c0	00 	. 
	nop			;d6c1	00 	. 
	nop			;d6c2	00 	. 
	nop			;d6c3	00 	. 
	nop			;d6c4	00 	. 
	nop			;d6c5	00 	. 
	rlca			;d6c6	07 	. 
	rlca			;d6c7	07 	. 
	rlca			;d6c8	07 	. 
	rlca			;d6c9	07 	. 
	rlca			;d6ca	07 	. 
	inc b			;d6cb	04 	. 
	inc b			;d6cc	04 	. 
	rrca			;d6cd	0f 	. 
	dec c			;d6ce	0d 	. 
	rrca			;d6cf	0f 	. 
	rrca			;d6d0	0f 	. 
	dec c			;d6d1	0d 	. 
	rrca			;d6d2	0f 	. 
	inc b			;d6d3	04 	. 
	inc b			;d6d4	04 	. 
	rlca			;d6d5	07 	. 
ld6d6h:
	rlca			;d6d6	07 	. 
	rlca			;d6d7	07 	. 
	rlca			;d6d8	07 	. 
	rlca			;d6d9	07 	. 
	nop			;d6da	00 	. 
	nop			;d6db	00 	. 
	nop			;d6dc	00 	. 
	nop			;d6dd	00 	. 
	nop			;d6de	00 	. 
	inc bc			;d6df	03 	. 
	nop			;d6e0	00 	. 
	nop			;d6e1	00 	. 
	nop			;d6e2	00 	. 
	nop			;d6e3	00 	. 
	nop			;d6e4	00 	. 
	nop			;d6e5	00 	. 
	nop			;d6e6	00 	. 
	nop			;d6e7	00 	. 
	nop			;d6e8	00 	. 
	nop			;d6e9	00 	. 
	nop			;d6ea	00 	. 
	nop			;d6eb	00 	. 
	nop			;d6ec	00 	. 
	nop			;d6ed	00 	. 
	nop			;d6ee	00 	. 
	nop			;d6ef	00 	. 
	nop			;d6f0	00 	. 
	nop			;d6f1	00 	. 
	nop			;d6f2	00 	. 
	nop			;d6f3	00 	. 
	nop			;d6f4	00 	. 
	nop			;d6f5	00 	. 
	nop			;d6f6	00 	. 
	inc bc			;d6f7	03 	. 
	nop			;d6f8	00 	. 
	nop			;d6f9	00 	. 
	nop			;d6fa	00 	. 
	nop			;d6fb	00 	. 
	nop			;d6fc	00 	. 
	nop			;d6fd	00 	. 
	nop			;d6fe	00 	. 
	inc bc			;d6ff	03 	. 
	dec sp			;d700	3b 	; 
	nop			;d701	00 	. 
	nop			;d702	00 	. 
	nop			;d703	00 	. 
	nop			;d704	00 	. 
	nop			;d705	00 	. 
	nop			;d706	00 	. 
	inc bc			;d707	03 	. 
	nop			;d708	00 	. 
	nop			;d709	00 	. 
	nop			;d70a	00 	. 
	nop			;d70b	00 	. 
	nop			;d70c	00 	. 
	nop			;d70d	00 	. 
	nop			;d70e	00 	. 
	rra			;d70f	1f 	. 
	jr nz,ld732h		;d710	20 20 	    
	jr nz,ld734h		;d712	20 20 	    
	rra			;d714	1f 	. 
	nop			;d715	00 	. 
	nop			;d716	00 	. 
	nop			;d717	00 	. 
	nop			;d718	00 	. 
	nop			;d719	00 	. 
	nop			;d71a	00 	. 
	nop			;d71b	00 	. 
	nop			;d71c	00 	. 
	nop			;d71d	00 	. 
	nop			;d71e	00 	. 
	nop			;d71f	00 	. 
	nop			;d720	00 	. 
	nop			;d721	00 	. 
	nop			;d722	00 	. 
	nop			;d723	00 	. 
	nop			;d724	00 	. 
	nop			;d725	00 	. 
	nop			;d726	00 	. 
	nop			;d727	00 	. 
	nop			;d728	00 	. 
	nop			;d729	00 	. 
	nop			;d72a	00 	. 
	nop			;d72b	00 	. 
	nop			;d72c	00 	. 
	nop			;d72d	00 	. 
	nop			;d72e	00 	. 
	nop			;d72f	00 	. 
	ld (bc),a			;d730	02 	. 
	ld (bc),a			;d731	02 	. 
ld732h:
	inc b			;d732	04 	. 
	ex af,af'			;d733	08 	. 
ld734h:
	djnz ld756h		;d734	10 20 	.   
	djnz ld740h		;d736	10 08 	. . 
	inc b			;d738	04 	. 
	ld (bc),a			;d739	02 	. 
	ld (bc),a			;d73a	02 	. 
	nop			;d73b	00 	. 
	nop			;d73c	00 	. 
	nop			;d73d	00 	. 
	nop			;d73e	00 	. 
	nop			;d73f	00 	. 
ld740h:
	nop			;d740	00 	. 
	nop			;d741	00 	. 
	nop			;d742	00 	. 
	nop			;d743	00 	. 
	nop			;d744	00 	. 
	nop			;d745	00 	. 
	nop			;d746	00 	. 
	nop			;d747	00 	. 
	nop			;d748	00 	. 
	nop			;d749	00 	. 
	nop			;d74a	00 	. 
	nop			;d74b	00 	. 
	nop			;d74c	00 	. 
	nop			;d74d	00 	. 
	nop			;d74e	00 	. 
	nop			;d74f	00 	. 
	nop			;d750	00 	. 
	nop			;d751	00 	. 
	nop			;d752	00 	. 
	nop			;d753	00 	. 
	nop			;d754	00 	. 
	nop			;d755	00 	. 
ld756h:
	nop			;d756	00 	. 
	nop			;d757	00 	. 
	nop			;d758	00 	. 
	nop			;d759	00 	. 
	nop			;d75a	00 	. 
	nop			;d75b	00 	. 
	nop			;d75c	00 	. 
	nop			;d75d	00 	. 
	nop			;d75e	00 	. 
	inc bc			;d75f	03 	. 
	nop			;d760	00 	. 
	nop			;d761	00 	. 
	nop			;d762	00 	. 
	nop			;d763	00 	. 
	nop			;d764	00 	. 
	nop			;d765	00 	. 
	nop			;d766	00 	. 
	nop			;d767	00 	. 
	nop			;d768	00 	. 
	nop			;d769	00 	. 
	nop			;d76a	00 	. 
	nop			;d76b	00 	. 
	nop			;d76c	00 	. 
	nop			;d76d	00 	. 
	nop			;d76e	00 	. 
	nop			;d76f	00 	. 
	nop			;d770	00 	. 
	nop			;d771	00 	. 
	nop			;d772	00 	. 
	nop			;d773	00 	. 
	nop			;d774	00 	. 
	nop			;d775	00 	. 
	nop			;d776	00 	. 
	inc bc			;d777	03 	. 
	nop			;d778	00 	. 
	nop			;d779	00 	. 
	nop			;d77a	00 	. 
	nop			;d77b	00 	. 
	nop			;d77c	00 	. 
	nop			;d77d	00 	. 
	nop			;d77e	00 	. 
	rlca			;d77f	07 	. 
	dec bc			;d780	0b 	. 
	nop			;d781	00 	. 
	nop			;d782	00 	. 
	nop			;d783	00 	. 
	nop			;d784	00 	. 
	nop			;d785	00 	. 
	nop			;d786	00 	. 
	inc bc			;d787	03 	. 
	nop			;d788	00 	. 
	nop			;d789	00 	. 
	nop			;d78a	00 	. 
	nop			;d78b	00 	. 
	nop			;d78c	00 	. 
	nop			;d78d	00 	. 
	nop			;d78e	00 	. 
	ld de,02020h		;d78f	11 20 20 	.     
	jr nz,ld7b4h		;d792	20 20 	    
	ld de,00000h		;d794	11 00 00 	. . . 
	nop			;d797	00 	. 
	nop			;d798	00 	. 
	nop			;d799	00 	. 
	nop			;d79a	00 	. 
	nop			;d79b	00 	. 
	nop			;d79c	00 	. 
	nop			;d79d	00 	. 
	nop			;d79e	00 	. 
	nop			;d79f	00 	. 
	nop			;d7a0	00 	. 
	nop			;d7a1	00 	. 
	nop			;d7a2	00 	. 
	nop			;d7a3	00 	. 
	nop			;d7a4	00 	. 
	nop			;d7a5	00 	. 
	nop			;d7a6	00 	. 
	nop			;d7a7	00 	. 
	nop			;d7a8	00 	. 
	nop			;d7a9	00 	. 
	nop			;d7aa	00 	. 
	nop			;d7ab	00 	. 
	nop			;d7ac	00 	. 
	nop			;d7ad	00 	. 
	nop			;d7ae	00 	. 
	nop			;d7af	00 	. 
	ld (bc),a			;d7b0	02 	. 
	ld (bc),a			;d7b1	02 	. 
	inc b			;d7b2	04 	. 
	ex af,af'			;d7b3	08 	. 
ld7b4h:
	djnz ld7c6h		;d7b4	10 10 	. . 
	djnz ld7c0h		;d7b6	10 08 	. . 
	inc b			;d7b8	04 	. 
	ld (bc),a			;d7b9	02 	. 
	ld (bc),a			;d7ba	02 	. 
	nop			;d7bb	00 	. 
	nop			;d7bc	00 	. 
	nop			;d7bd	00 	. 
	nop			;d7be	00 	. 
	nop			;d7bf	00 	. 
ld7c0h:
	nop			;d7c0	00 	. 
	nop			;d7c1	00 	. 
	nop			;d7c2	00 	. 
	nop			;d7c3	00 	. 
	nop			;d7c4	00 	. 
	nop			;d7c5	00 	. 
ld7c6h:
	nop			;d7c6	00 	. 
	nop			;d7c7	00 	. 
	nop			;d7c8	00 	. 
	nop			;d7c9	00 	. 
	nop			;d7ca	00 	. 
	nop			;d7cb	00 	. 
	nop			;d7cc	00 	. 
	nop			;d7cd	00 	. 
	nop			;d7ce	00 	. 
	nop			;d7cf	00 	. 
	nop			;d7d0	00 	. 
	nop			;d7d1	00 	. 
	nop			;d7d2	00 	. 
	nop			;d7d3	00 	. 
	nop			;d7d4	00 	. 
	nop			;d7d5	00 	. 
	nop			;d7d6	00 	. 
	nop			;d7d7	00 	. 
	nop			;d7d8	00 	. 
	nop			;d7d9	00 	. 
	nop			;d7da	00 	. 
	nop			;d7db	00 	. 
	nop			;d7dc	00 	. 
	nop			;d7dd	00 	. 
	nop			;d7de	00 	. 
	ld bc,00000h		;d7df	01 00 00 	. . . 
	nop			;d7e2	00 	. 
	nop			;d7e3	00 	. 
	nop			;d7e4	00 	. 
	nop			;d7e5	00 	. 
	nop			;d7e6	00 	. 
	nop			;d7e7	00 	. 
	nop			;d7e8	00 	. 
	nop			;d7e9	00 	. 
	nop			;d7ea	00 	. 
	nop			;d7eb	00 	. 
	nop			;d7ec	00 	. 
	nop			;d7ed	00 	. 
	nop			;d7ee	00 	. 
	nop			;d7ef	00 	. 
	nop			;d7f0	00 	. 
	nop			;d7f1	00 	. 
	nop			;d7f2	00 	. 
	nop			;d7f3	00 	. 
	nop			;d7f4	00 	. 
	nop			;d7f5	00 	. 
	nop			;d7f6	00 	. 
	inc bc			;d7f7	03 	. 
	nop			;d7f8	00 	. 
	nop			;d7f9	00 	. 
	nop			;d7fa	00 	. 
	nop			;d7fb	00 	. 
	nop			;d7fc	00 	. 
	nop			;d7fd	00 	. 
	nop			;d7fe	00 	. 
	inc bc			;d7ff	03 	. 
	rlca			;d800	07 	. 
	nop			;d801	00 	. 
	nop			;d802	00 	. 
	nop			;d803	00 	. 
	nop			;d804	00 	. 
	nop			;d805	00 	. 
	nop			;d806	00 	. 
	inc bc			;d807	03 	. 
	nop			;d808	00 	. 
	nop			;d809	00 	. 
	nop			;d80a	00 	. 
	nop			;d80b	00 	. 
	nop			;d80c	00 	. 
	nop			;d80d	00 	. 
	nop			;d80e	00 	. 
	rra			;d80f	1f 	. 
	jr nz,ld832h		;d810	20 20 	    
	ld hl,01f20h		;d812	21 20 1f 	!   . 
	ld bc,00000h		;d815	01 00 00 	. . . 
	nop			;d818	00 	. 
	nop			;d819	00 	. 
	nop			;d81a	00 	. 
	nop			;d81b	00 	. 
	nop			;d81c	00 	. 
	nop			;d81d	00 	. 
	nop			;d81e	00 	. 
	nop			;d81f	00 	. 
	nop			;d820	00 	. 
	nop			;d821	00 	. 
	nop			;d822	00 	. 
	nop			;d823	00 	. 
	nop			;d824	00 	. 
	nop			;d825	00 	. 
	nop			;d826	00 	. 
	nop			;d827	00 	. 
	nop			;d828	00 	. 
	nop			;d829	00 	. 
	nop			;d82a	00 	. 
	nop			;d82b	00 	. 
	nop			;d82c	00 	. 
	nop			;d82d	00 	. 
	nop			;d82e	00 	. 
	nop			;d82f	00 	. 
	ld (bc),a			;d830	02 	. 
	inc bc			;d831	03 	. 
ld832h:
	dec b			;d832	05 	. 
	add hl,bc			;d833	09 	. 
	ex af,af'			;d834	08 	. 
	add hl,bc			;d835	09 	. 
	add hl,bc			;d836	09 	. 
	ex af,af'			;d837	08 	. 
	dec b			;d838	05 	. 
	inc bc			;d839	03 	. 
	inc bc			;d83a	03 	. 
	ld bc,00000h		;d83b	01 00 00 	. . . 
	nop			;d83e	00 	. 
	nop			;d83f	00 	. 
	nop			;d840	00 	. 
	nop			;d841	00 	. 
	nop			;d842	00 	. 
	nop			;d843	00 	. 
	nop			;d844	00 	. 
	nop			;d845	00 	. 
	nop			;d846	00 	. 
	nop			;d847	00 	. 
	nop			;d848	00 	. 
	nop			;d849	00 	. 
	nop			;d84a	00 	. 
	nop			;d84b	00 	. 
	nop			;d84c	00 	. 
	nop			;d84d	00 	. 
	nop			;d84e	00 	. 
	nop			;d84f	00 	. 
	nop			;d850	00 	. 
	nop			;d851	00 	. 
	nop			;d852	00 	. 
	nop			;d853	00 	. 
	nop			;d854	00 	. 
	nop			;d855	00 	. 
	nop			;d856	00 	. 
	nop			;d857	00 	. 
	nop			;d858	00 	. 
	nop			;d859	00 	. 
	nop			;d85a	00 	. 
	nop			;d85b	00 	. 
	nop			;d85c	00 	. 
	nop			;d85d	00 	. 
	nop			;d85e	00 	. 
	ld bc,00000h		;d85f	01 00 00 	. . . 
	nop			;d862	00 	. 
	nop			;d863	00 	. 
	nop			;d864	00 	. 
	nop			;d865	00 	. 
	nop			;d866	00 	. 
	nop			;d867	00 	. 
	nop			;d868	00 	. 
	nop			;d869	00 	. 
	nop			;d86a	00 	. 
	nop			;d86b	00 	. 
	nop			;d86c	00 	. 
	nop			;d86d	00 	. 
	nop			;d86e	00 	. 
	rlca			;d86f	07 	. 
	nop			;d870	00 	. 
	nop			;d871	00 	. 
	inc bc			;d872	03 	. 
	nop			;d873	00 	. 
	nop			;d874	00 	. 
	nop			;d875	00 	. 
	nop			;d876	00 	. 
	inc bc			;d877	03 	. 
	nop			;d878	00 	. 
	nop			;d879	00 	. 
	nop			;d87a	00 	. 
	nop			;d87b	00 	. 
	nop			;d87c	00 	. 
	nop			;d87d	00 	. 
	nop			;d87e	00 	. 
	inc bc			;d87f	03 	. 
	inc bc			;d880	03 	. 
	nop			;d881	00 	. 
	nop			;d882	00 	. 
	nop			;d883	00 	. 
	nop			;d884	00 	. 
	nop			;d885	00 	. 
	nop			;d886	00 	. 
	rlca			;d887	07 	. 
	nop			;d888	00 	. 
	nop			;d889	00 	. 
	nop			;d88a	00 	. 
	ccf			;d88b	3f 	? 
	ld hl,0213fh		;d88c	21 3f 21 	! ? ! 
	ccf			;d88f	3f 	? 
	ld a,021h		;d890	3e 21 	> ! 
	ld hl,03f3fh		;d892	21 3f 3f 	! ? ? 
	ld hl,0213fh		;d895	21 3f 21 	! ? ! 
	ccf			;d898	3f 	? 
	nop			;d899	00 	. 
	nop			;d89a	00 	. 
	nop			;d89b	00 	. 
	nop			;d89c	00 	. 
	nop			;d89d	00 	. 
	nop			;d89e	00 	. 
	nop			;d89f	00 	. 
	nop			;d8a0	00 	. 
	nop			;d8a1	00 	. 
	nop			;d8a2	00 	. 
	nop			;d8a3	00 	. 
	nop			;d8a4	00 	. 
	nop			;d8a5	00 	. 
	nop			;d8a6	00 	. 
	nop			;d8a7	00 	. 
	nop			;d8a8	00 	. 
	nop			;d8a9	00 	. 
	nop			;d8aa	00 	. 
	nop			;d8ab	00 	. 
	nop			;d8ac	00 	. 
	nop			;d8ad	00 	. 
	nop			;d8ae	00 	. 
	nop			;d8af	00 	. 
	ld (bc),a			;d8b0	02 	. 
	inc bc			;d8b1	03 	. 
	dec b			;d8b2	05 	. 
	dec b			;d8b3	05 	. 
	inc b			;d8b4	04 	. 
	dec b			;d8b5	05 	. 
	dec b			;d8b6	05 	. 
	inc b			;d8b7	04 	. 
	rlca			;d8b8	07 	. 
	inc bc			;d8b9	03 	. 
	ld (bc),a			;d8ba	02 	. 
	ld bc,00000h		;d8bb	01 00 00 	. . . 
	nop			;d8be	00 	. 
	nop			;d8bf	00 	. 
	nop			;d8c0	00 	. 
	nop			;d8c1	00 	. 
	nop			;d8c2	00 	. 
	nop			;d8c3	00 	. 
	nop			;d8c4	00 	. 
	nop			;d8c5	00 	. 
	nop			;d8c6	00 	. 
	nop			;d8c7	00 	. 
	nop			;d8c8	00 	. 
	nop			;d8c9	00 	. 
	nop			;d8ca	00 	. 
	nop			;d8cb	00 	. 
	nop			;d8cc	00 	. 
	nop			;d8cd	00 	. 
	nop			;d8ce	00 	. 
	nop			;d8cf	00 	. 
	nop			;d8d0	00 	. 
	nop			;d8d1	00 	. 
	nop			;d8d2	00 	. 
	nop			;d8d3	00 	. 
	nop			;d8d4	00 	. 
	nop			;d8d5	00 	. 
	nop			;d8d6	00 	. 
	nop			;d8d7	00 	. 
	nop			;d8d8	00 	. 
	nop			;d8d9	00 	. 
	nop			;d8da	00 	. 
	nop			;d8db	00 	. 
	nop			;d8dc	00 	. 
	nop			;d8dd	00 	. 
	nop			;d8de	00 	. 
	inc bc			;d8df	03 	. 
	nop			;d8e0	00 	. 
	nop			;d8e1	00 	. 
	nop			;d8e2	00 	. 
	nop			;d8e3	00 	. 
	nop			;d8e4	00 	. 
	nop			;d8e5	00 	. 
	nop			;d8e6	00 	. 
	nop			;d8e7	00 	. 
	jr z,ld8eah		;d8e8	28 00 	( . 
ld8eah:
	nop			;d8ea	00 	. 
	nop			;d8eb	00 	. 
	nop			;d8ec	00 	. 
	nop			;d8ed	00 	. 
	nop			;d8ee	00 	. 
	nop			;d8ef	00 	. 
	nop			;d8f0	00 	. 
	nop			;d8f1	00 	. 
	nop			;d8f2	00 	. 
	nop			;d8f3	00 	. 
	nop			;d8f4	00 	. 
	nop			;d8f5	00 	. 
	nop			;d8f6	00 	. 
	inc bc			;d8f7	03 	. 
	nop			;d8f8	00 	. 
	nop			;d8f9	00 	. 
	nop			;d8fa	00 	. 
	nop			;d8fb	00 	. 
	nop			;d8fc	00 	. 
	nop			;d8fd	00 	. 
	nop			;d8fe	00 	. 
	rlca			;d8ff	07 	. 
	inc bc			;d900	03 	. 
	nop			;d901	00 	. 
	nop			;d902	00 	. 
	nop			;d903	00 	. 
	nop			;d904	00 	. 
	nop			;d905	00 	. 
	nop			;d906	00 	. 
	nop			;d907	00 	. 
	nop			;d908	00 	. 
	nop			;d909	00 	. 
	nop			;d90a	00 	. 
	ccf			;d90b	3f 	? 
	ld hl,0213fh		;d90c	21 3f 21 	! ? ! 
	ccf			;d90f	3f 	? 
	ld hl,02121h		;d910	21 21 21 	! ! ! 
	ld hl,0213fh		;d913	21 3f 21 	! ? ! 
	ccf			;d916	3f 	? 
	ld hl,0003fh		;d917	21 3f 00 	! ? . 
	nop			;d91a	00 	. 
	nop			;d91b	00 	. 
	nop			;d91c	00 	. 
	nop			;d91d	00 	. 
	nop			;d91e	00 	. 
	nop			;d91f	00 	. 
	nop			;d920	00 	. 
	nop			;d921	00 	. 
	nop			;d922	00 	. 
	nop			;d923	00 	. 
	nop			;d924	00 	. 
	nop			;d925	00 	. 
	nop			;d926	00 	. 
	nop			;d927	00 	. 
	nop			;d928	00 	. 
	nop			;d929	00 	. 
	nop			;d92a	00 	. 
	nop			;d92b	00 	. 
	nop			;d92c	00 	. 
	nop			;d92d	00 	. 
	nop			;d92e	00 	. 
	nop			;d92f	00 	. 
	ld (bc),a			;d930	02 	. 
	inc bc			;d931	03 	. 
	inc bc			;d932	03 	. 
	inc bc			;d933	03 	. 
	ld (bc),a			;d934	02 	. 
	inc bc			;d935	03 	. 
	inc bc			;d936	03 	. 
	ld (bc),a			;d937	02 	. 
	inc bc			;d938	03 	. 
	inc bc			;d939	03 	. 
	ld (bc),a			;d93a	02 	. 
	ld bc,00000h		;d93b	01 00 00 	. . . 
	nop			;d93e	00 	. 
	nop			;d93f	00 	. 
	nop			;d940	00 	. 
	nop			;d941	00 	. 
	nop			;d942	00 	. 
	nop			;d943	00 	. 
	nop			;d944	00 	. 
	nop			;d945	00 	. 
	nop			;d946	00 	. 
	nop			;d947	00 	. 
	nop			;d948	00 	. 
	nop			;d949	00 	. 
	nop			;d94a	00 	. 
	nop			;d94b	00 	. 
	nop			;d94c	00 	. 
	nop			;d94d	00 	. 
	nop			;d94e	00 	. 
	nop			;d94f	00 	. 
	nop			;d950	00 	. 
	nop			;d951	00 	. 
	nop			;d952	00 	. 
	nop			;d953	00 	. 
	nop			;d954	00 	. 
	nop			;d955	00 	. 
	nop			;d956	00 	. 
	nop			;d957	00 	. 
	nop			;d958	00 	. 
	nop			;d959	00 	. 
	nop			;d95a	00 	. 
	nop			;d95b	00 	. 
	nop			;d95c	00 	. 
	nop			;d95d	00 	. 
	nop			;d95e	00 	. 
	inc bc			;d95f	03 	. 
	nop			;d960	00 	. 
	nop			;d961	00 	. 
	nop			;d962	00 	. 
	nop			;d963	00 	. 
	nop			;d964	00 	. 
	nop			;d965	00 	. 
	nop			;d966	00 	. 
	nop			;d967	00 	. 
	ccf			;d968	3f 	? 
	nop			;d969	00 	. 
	nop			;d96a	00 	. 
	nop			;d96b	00 	. 
	nop			;d96c	00 	. 
	nop			;d96d	00 	. 
	nop			;d96e	00 	. 
	nop			;d96f	00 	. 
	nop			;d970	00 	. 
	nop			;d971	00 	. 
	nop			;d972	00 	. 
	nop			;d973	00 	. 
	nop			;d974	00 	. 
	nop			;d975	00 	. 
	nop			;d976	00 	. 
	inc bc			;d977	03 	. 
	nop			;d978	00 	. 
	nop			;d979	00 	. 
	nop			;d97a	00 	. 
	nop			;d97b	00 	. 
	nop			;d97c	00 	. 
	nop			;d97d	00 	. 
	nop			;d97e	00 	. 
	rrca			;d97f	0f 	. 
	rlca			;d980	07 	. 
	nop			;d981	00 	. 
	nop			;d982	00 	. 
	nop			;d983	00 	. 
	nop			;d984	00 	. 
	nop			;d985	00 	. 
	nop			;d986	00 	. 
	nop			;d987	00 	. 
	nop			;d988	00 	. 
	nop			;d989	00 	. 
	nop			;d98a	00 	. 
	nop			;d98b	00 	. 
	nop			;d98c	00 	. 
	nop			;d98d	00 	. 
	nop			;d98e	00 	. 
	ld bc,00101h		;d98f	01 01 01 	. . . 
	ld bc,00101h		;d992	01 01 01 	. . . 
	nop			;d995	00 	. 
	nop			;d996	00 	. 
	nop			;d997	00 	. 
	nop			;d998	00 	. 
	nop			;d999	00 	. 
	nop			;d99a	00 	. 
	nop			;d99b	00 	. 
	nop			;d99c	00 	. 
	nop			;d99d	00 	. 
	inc bc			;d99e	03 	. 
	nop			;d99f	00 	. 
	nop			;d9a0	00 	. 
	nop			;d9a1	00 	. 
	nop			;d9a2	00 	. 
	nop			;d9a3	00 	. 
	nop			;d9a4	00 	. 
	nop			;d9a5	00 	. 
	nop			;d9a6	00 	. 
	nop			;d9a7	00 	. 
	nop			;d9a8	00 	. 
	nop			;d9a9	00 	. 
	nop			;d9aa	00 	. 
	nop			;d9ab	00 	. 
	nop			;d9ac	00 	. 
	nop			;d9ad	00 	. 
	nop			;d9ae	00 	. 
	ld bc,00302h		;d9af	01 02 03 	. . . 
	ld (bc),a			;d9b2	02 	. 
	ld (bc),a			;d9b3	02 	. 
	inc bc			;d9b4	03 	. 
	inc bc			;d9b5	03 	. 
	inc bc			;d9b6	03 	. 
	ld (bc),a			;d9b7	02 	. 
	ld (bc),a			;d9b8	02 	. 
	ld (bc),a			;d9b9	02 	. 
	inc bc			;d9ba	03 	. 
	ld bc,00000h		;d9bb	01 00 00 	. . . 
	nop			;d9be	00 	. 
	nop			;d9bf	00 	. 
	nop			;d9c0	00 	. 
	nop			;d9c1	00 	. 
	nop			;d9c2	00 	. 
	nop			;d9c3	00 	. 
	nop			;d9c4	00 	. 
	nop			;d9c5	00 	. 
	nop			;d9c6	00 	. 
	nop			;d9c7	00 	. 
	nop			;d9c8	00 	. 
	nop			;d9c9	00 	. 
	nop			;d9ca	00 	. 
	nop			;d9cb	00 	. 
	nop			;d9cc	00 	. 
	nop			;d9cd	00 	. 
	nop			;d9ce	00 	. 
	nop			;d9cf	00 	. 
	nop			;d9d0	00 	. 
	nop			;d9d1	00 	. 
	nop			;d9d2	00 	. 
	nop			;d9d3	00 	. 
	nop			;d9d4	00 	. 
	nop			;d9d5	00 	. 
	nop			;d9d6	00 	. 
	nop			;d9d7	00 	. 
	nop			;d9d8	00 	. 
	nop			;d9d9	00 	. 
	nop			;d9da	00 	. 
	nop			;d9db	00 	. 
	nop			;d9dc	00 	. 
	nop			;d9dd	00 	. 
	nop			;d9de	00 	. 
	inc bc			;d9df	03 	. 
	nop			;d9e0	00 	. 
	nop			;d9e1	00 	. 
	nop			;d9e2	00 	. 
	nop			;d9e3	00 	. 
	nop			;d9e4	00 	. 
	nop			;d9e5	00 	. 
	nop			;d9e6	00 	. 
	nop			;d9e7	00 	. 
	djnz ld9eah		;d9e8	10 00 	. . 
ld9eah:
	nop			;d9ea	00 	. 
	nop			;d9eb	00 	. 
	nop			;d9ec	00 	. 
	nop			;d9ed	00 	. 
	nop			;d9ee	00 	. 
	nop			;d9ef	00 	. 
	nop			;d9f0	00 	. 
	nop			;d9f1	00 	. 
	nop			;d9f2	00 	. 
	nop			;d9f3	00 	. 
	nop			;d9f4	00 	. 
	nop			;d9f5	00 	. 
	nop			;d9f6	00 	. 
	inc bc			;d9f7	03 	. 
	nop			;d9f8	00 	. 
	nop			;d9f9	00 	. 
	nop			;d9fa	00 	. 
	nop			;d9fb	00 	. 
	nop			;d9fc	00 	. 
	nop			;d9fd	00 	. 
	nop			;d9fe	00 	. 
	rrca			;d9ff	0f 	. 
	inc bc			;da00	03 	. 
	nop			;da01	00 	. 
	nop			;da02	00 	. 
	nop			;da03	00 	. 
	nop			;da04	00 	. 
	nop			;da05	00 	. 
	nop			;da06	00 	. 
	nop			;da07	00 	. 
	nop			;da08	00 	. 
	nop			;da09	00 	. 
	nop			;da0a	00 	. 
	nop			;da0b	00 	. 
	nop			;da0c	00 	. 
	nop			;da0d	00 	. 
	nop			;da0e	00 	. 
	nop			;da0f	00 	. 
	nop			;da10	00 	. 
	nop			;da11	00 	. 
	nop			;da12	00 	. 
	nop			;da13	00 	. 
	nop			;da14	00 	. 
	nop			;da15	00 	. 
	nop			;da16	00 	. 
	nop			;da17	00 	. 
	nop			;da18	00 	. 
	nop			;da19	00 	. 
	nop			;da1a	00 	. 
	nop			;da1b	00 	. 
	nop			;da1c	00 	. 
	nop			;da1d	00 	. 
	inc bc			;da1e	03 	. 
	nop			;da1f	00 	. 
	nop			;da20	00 	. 
	nop			;da21	00 	. 
	nop			;da22	00 	. 
	nop			;da23	00 	. 
	nop			;da24	00 	. 
	nop			;da25	00 	. 
	nop			;da26	00 	. 
	nop			;da27	00 	. 
	nop			;da28	00 	. 
	nop			;da29	00 	. 
	nop			;da2a	00 	. 
	nop			;da2b	00 	. 
	nop			;da2c	00 	. 
	nop			;da2d	00 	. 
	nop			;da2e	00 	. 
	ld bc,00101h		;da2f	01 01 01 	. . . 
	nop			;da32	00 	. 
	nop			;da33	00 	. 
	ld bc,00101h		;da34	01 01 01 	. . . 
	nop			;da37	00 	. 
	nop			;da38	00 	. 
	nop			;da39	00 	. 
	ld bc,00001h		;da3a	01 01 00 	. . . 
	nop			;da3d	00 	. 
	nop			;da3e	00 	. 
	nop			;da3f	00 	. 
	nop			;da40	00 	. 
	nop			;da41	00 	. 
	nop			;da42	00 	. 
	nop			;da43	00 	. 
	nop			;da44	00 	. 
	nop			;da45	00 	. 
	nop			;da46	00 	. 
	nop			;da47	00 	. 
	nop			;da48	00 	. 
	nop			;da49	00 	. 
	nop			;da4a	00 	. 
	nop			;da4b	00 	. 
	nop			;da4c	00 	. 
	nop			;da4d	00 	. 
	nop			;da4e	00 	. 
	nop			;da4f	00 	. 
	nop			;da50	00 	. 
	nop			;da51	00 	. 
	nop			;da52	00 	. 
	nop			;da53	00 	. 
	nop			;da54	00 	. 
	nop			;da55	00 	. 
	nop			;da56	00 	. 
	nop			;da57	00 	. 
	nop			;da58	00 	. 
	nop			;da59	00 	. 
	nop			;da5a	00 	. 
	nop			;da5b	00 	. 
	nop			;da5c	00 	. 
	nop			;da5d	00 	. 
	nop			;da5e	00 	. 
	inc bc			;da5f	03 	. 
	nop			;da60	00 	. 
	nop			;da61	00 	. 
	nop			;da62	00 	. 
	nop			;da63	00 	. 
	nop			;da64	00 	. 
	nop			;da65	00 	. 
	nop			;da66	00 	. 
	nop			;da67	00 	. 
	nop			;da68	00 	. 
	nop			;da69	00 	. 
	nop			;da6a	00 	. 
	nop			;da6b	00 	. 
	nop			;da6c	00 	. 
	ld bc,00101h		;da6d	01 01 01 	. . . 
	ld bc,00000h		;da70	01 00 00 	. . . 
	nop			;da73	00 	. 
	nop			;da74	00 	. 
	nop			;da75	00 	. 
	nop			;da76	00 	. 
	inc bc			;da77	03 	. 
	nop			;da78	00 	. 
	nop			;da79	00 	. 
	nop			;da7a	00 	. 
	nop			;da7b	00 	. 
	nop			;da7c	00 	. 
	nop			;da7d	00 	. 
	nop			;da7e	00 	. 
	rlca			;da7f	07 	. 
	inc bc			;da80	03 	. 
	nop			;da81	00 	. 
	nop			;da82	00 	. 
	nop			;da83	00 	. 
	nop			;da84	00 	. 
	nop			;da85	00 	. 
	nop			;da86	00 	. 
	nop			;da87	00 	. 
	nop			;da88	00 	. 
	nop			;da89	00 	. 
	nop			;da8a	00 	. 
	nop			;da8b	00 	. 
	nop			;da8c	00 	. 
	nop			;da8d	00 	. 
	nop			;da8e	00 	. 
	nop			;da8f	00 	. 
	nop			;da90	00 	. 
	nop			;da91	00 	. 
	nop			;da92	00 	. 
	nop			;da93	00 	. 
	nop			;da94	00 	. 
	nop			;da95	00 	. 
	nop			;da96	00 	. 
	nop			;da97	00 	. 
	nop			;da98	00 	. 
	nop			;da99	00 	. 
	nop			;da9a	00 	. 
	nop			;da9b	00 	. 
	nop			;da9c	00 	. 
	nop			;da9d	00 	. 
	inc bc			;da9e	03 	. 
	nop			;da9f	00 	. 
	nop			;daa0	00 	. 
	nop			;daa1	00 	. 
	nop			;daa2	00 	. 
	nop			;daa3	00 	. 
	nop			;daa4	00 	. 
	nop			;daa5	00 	. 
	nop			;daa6	00 	. 
	nop			;daa7	00 	. 
	nop			;daa8	00 	. 
	nop			;daa9	00 	. 
	nop			;daaa	00 	. 
	nop			;daab	00 	. 
	nop			;daac	00 	. 
	nop			;daad	00 	. 
	nop			;daae	00 	. 
	nop			;daaf	00 	. 
	nop			;dab0	00 	. 
	nop			;dab1	00 	. 
	nop			;dab2	00 	. 
	nop			;dab3	00 	. 
	nop			;dab4	00 	. 
	nop			;dab5	00 	. 
	nop			;dab6	00 	. 
	nop			;dab7	00 	. 
	nop			;dab8	00 	. 
	nop			;dab9	00 	. 
	nop			;daba	00 	. 
	nop			;dabb	00 	. 
	nop			;dabc	00 	. 
	nop			;dabd	00 	. 
	nop			;dabe	00 	. 
	nop			;dabf	00 	. 
	nop			;dac0	00 	. 
	nop			;dac1	00 	. 
	nop			;dac2	00 	. 
	nop			;dac3	00 	. 
	nop			;dac4	00 	. 
	nop			;dac5	00 	. 
	nop			;dac6	00 	. 
	nop			;dac7	00 	. 
	nop			;dac8	00 	. 
	nop			;dac9	00 	. 
	nop			;daca	00 	. 
	nop			;dacb	00 	. 
	nop			;dacc	00 	. 
	nop			;dacd	00 	. 
	nop			;dace	00 	. 
	nop			;dacf	00 	. 
	nop			;dad0	00 	. 
	nop			;dad1	00 	. 
	nop			;dad2	00 	. 
	nop			;dad3	00 	. 
	nop			;dad4	00 	. 
	nop			;dad5	00 	. 
	nop			;dad6	00 	. 
	nop			;dad7	00 	. 
	nop			;dad8	00 	. 
	nop			;dad9	00 	. 
	nop			;dada	00 	. 
	nop			;dadb	00 	. 
	nop			;dadc	00 	. 
	nop			;dadd	00 	. 
	nop			;dade	00 	. 
	inc bc			;dadf	03 	. 
	nop			;dae0	00 	. 
	nop			;dae1	00 	. 
	nop			;dae2	00 	. 
	nop			;dae3	00 	. 
	nop			;dae4	00 	. 
	nop			;dae5	00 	. 
	nop			;dae6	00 	. 
	nop			;dae7	00 	. 
	nop			;dae8	00 	. 
	nop			;dae9	00 	. 
	nop			;daea	00 	. 
	nop			;daeb	00 	. 
	nop			;daec	00 	. 
	ld bc,00101h		;daed	01 01 01 	. . . 
	ld bc,00101h		;daf0	01 01 01 	. . . 
	nop			;daf3	00 	. 
	nop			;daf4	00 	. 
ldaf5h:
	nop			;daf5	00 	. 
	nop			;daf6	00 	. 
	inc bc			;daf7	03 	. 
	nop			;daf8	00 	. 
	nop			;daf9	00 	. 
	nop			;dafa	00 	. 
	nop			;dafb	00 	. 
	nop			;dafc	00 	. 
	nop			;dafd	00 	. 
	nop			;dafe	00 	. 
	inc bc			;daff	03 	. 
	rlca			;db00	07 	. 
	nop			;db01	00 	. 
	nop			;db02	00 	. 
	nop			;db03	00 	. 
	nop			;db04	00 	. 
	nop			;db05	00 	. 
	nop			;db06	00 	. 
	nop			;db07	00 	. 
	nop			;db08	00 	. 
	nop			;db09	00 	. 
	nop			;db0a	00 	. 
	nop			;db0b	00 	. 
	nop			;db0c	00 	. 
	nop			;db0d	00 	. 
	nop			;db0e	00 	. 
	nop			;db0f	00 	. 
	nop			;db10	00 	. 
	nop			;db11	00 	. 
	nop			;db12	00 	. 
	nop			;db13	00 	. 
	nop			;db14	00 	. 
	nop			;db15	00 	. 
	nop			;db16	00 	. 
	nop			;db17	00 	. 
	inc b			;db18	04 	. 
	rrca			;db19	0f 	. 
	inc b			;db1a	04 	. 
	nop			;db1b	00 	. 
	nop			;db1c	00 	. 
	nop			;db1d	00 	. 
	inc bc			;db1e	03 	. 
	nop			;db1f	00 	. 
	nop			;db20	00 	. 
	nop			;db21	00 	. 
	nop			;db22	00 	. 
	nop			;db23	00 	. 
	nop			;db24	00 	. 
	nop			;db25	00 	. 
	nop			;db26	00 	. 
	nop			;db27	00 	. 
	nop			;db28	00 	. 
	nop			;db29	00 	. 
	nop			;db2a	00 	. 
	nop			;db2b	00 	. 
	nop			;db2c	00 	. 
	nop			;db2d	00 	. 
	nop			;db2e	00 	. 
	nop			;db2f	00 	. 
	nop			;db30	00 	. 
	nop			;db31	00 	. 
	nop			;db32	00 	. 
	nop			;db33	00 	. 
	nop			;db34	00 	. 
	nop			;db35	00 	. 
	nop			;db36	00 	. 
	nop			;db37	00 	. 
	nop			;db38	00 	. 
	nop			;db39	00 	. 
	nop			;db3a	00 	. 
	nop			;db3b	00 	. 
	nop			;db3c	00 	. 
	nop			;db3d	00 	. 
	nop			;db3e	00 	. 
	nop			;db3f	00 	. 
	nop			;db40	00 	. 
	nop			;db41	00 	. 
	nop			;db42	00 	. 
	nop			;db43	00 	. 
	nop			;db44	00 	. 
	nop			;db45	00 	. 
	nop			;db46	00 	. 
	nop			;db47	00 	. 
	nop			;db48	00 	. 
	nop			;db49	00 	. 
	nop			;db4a	00 	. 
	nop			;db4b	00 	. 
	nop			;db4c	00 	. 
	nop			;db4d	00 	. 
	nop			;db4e	00 	. 
	nop			;db4f	00 	. 
	nop			;db50	00 	. 
	nop			;db51	00 	. 
	nop			;db52	00 	. 
	nop			;db53	00 	. 
	nop			;db54	00 	. 
	nop			;db55	00 	. 
	nop			;db56	00 	. 
	nop			;db57	00 	. 
	nop			;db58	00 	. 
	nop			;db59	00 	. 
	nop			;db5a	00 	. 
	nop			;db5b	00 	. 
	nop			;db5c	00 	. 
	nop			;db5d	00 	. 
	nop			;db5e	00 	. 
	inc bc			;db5f	03 	. 
	nop			;db60	00 	. 
	nop			;db61	00 	. 
	nop			;db62	00 	. 
	nop			;db63	00 	. 
	nop			;db64	00 	. 
	nop			;db65	00 	. 
	nop			;db66	00 	. 
	nop			;db67	00 	. 
	ld bc,00100h		;db68	01 00 01 	. . . 
	ld bc,00101h		;db6b	01 01 01 	. . . 
	nop			;db6e	00 	. 
	ld bc,00101h		;db6f	01 01 01 	. . . 
	ld bc,00000h		;db72	01 00 00 	. . . 
	nop			;db75	00 	. 
	nop			;db76	00 	. 
	inc bc			;db77	03 	. 
	nop			;db78	00 	. 
	nop			;db79	00 	. 
	nop			;db7a	00 	. 
	nop			;db7b	00 	. 
	nop			;db7c	00 	. 
	nop			;db7d	00 	. 
	nop			;db7e	00 	. 
	inc bc			;db7f	03 	. 
	inc bc			;db80	03 	. 
	nop			;db81	00 	. 
	nop			;db82	00 	. 
	nop			;db83	00 	. 
	nop			;db84	00 	. 
	nop			;db85	00 	. 
	nop			;db86	00 	. 
	nop			;db87	00 	. 
	nop			;db88	00 	. 
	nop			;db89	00 	. 
	nop			;db8a	00 	. 
	nop			;db8b	00 	. 
	nop			;db8c	00 	. 
	nop			;db8d	00 	. 
	nop			;db8e	00 	. 
	nop			;db8f	00 	. 
	nop			;db90	00 	. 
	nop			;db91	00 	. 
	nop			;db92	00 	. 
	nop			;db93	00 	. 
	nop			;db94	00 	. 
	nop			;db95	00 	. 
	nop			;db96	00 	. 
	nop			;db97	00 	. 
	nop			;db98	00 	. 
	nop			;db99	00 	. 
	nop			;db9a	00 	. 
	nop			;db9b	00 	. 
	nop			;db9c	00 	. 
	nop			;db9d	00 	. 
	inc bc			;db9e	03 	. 
	nop			;db9f	00 	. 
	nop			;dba0	00 	. 
	nop			;dba1	00 	. 
	nop			;dba2	00 	. 
	nop			;dba3	00 	. 
	nop			;dba4	00 	. 
	nop			;dba5	00 	. 
	nop			;dba6	00 	. 
	nop			;dba7	00 	. 
	nop			;dba8	00 	. 
	nop			;dba9	00 	. 
	nop			;dbaa	00 	. 
	nop			;dbab	00 	. 
	nop			;dbac	00 	. 
	nop			;dbad	00 	. 
	nop			;dbae	00 	. 
	nop			;dbaf	00 	. 
	nop			;dbb0	00 	. 
	nop			;dbb1	00 	. 
	nop			;dbb2	00 	. 
	nop			;dbb3	00 	. 
	nop			;dbb4	00 	. 
	nop			;dbb5	00 	. 
	nop			;dbb6	00 	. 
	nop			;dbb7	00 	. 
	nop			;dbb8	00 	. 
	nop			;dbb9	00 	. 
	nop			;dbba	00 	. 
	nop			;dbbb	00 	. 
	nop			;dbbc	00 	. 
	nop			;dbbd	00 	. 
	nop			;dbbe	00 	. 
	nop			;dbbf	00 	. 
	ld bc,00000h		;dbc0	01 00 00 	. . . 
	nop			;dbc3	00 	. 
	nop			;dbc4	00 	. 
	nop			;dbc5	00 	. 
	nop			;dbc6	00 	. 
	nop			;dbc7	00 	. 
	nop			;dbc8	00 	. 
	nop			;dbc9	00 	. 
	nop			;dbca	00 	. 
	nop			;dbcb	00 	. 
	nop			;dbcc	00 	. 
	nop			;dbcd	00 	. 
	nop			;dbce	00 	. 
	nop			;dbcf	00 	. 
	nop			;dbd0	00 	. 
	nop			;dbd1	00 	. 
	nop			;dbd2	00 	. 
	nop			;dbd3	00 	. 
	nop			;dbd4	00 	. 
	nop			;dbd5	00 	. 
	nop			;dbd6	00 	. 
	nop			;dbd7	00 	. 
	nop			;dbd8	00 	. 
	nop			;dbd9	00 	. 
	nop			;dbda	00 	. 
	nop			;dbdb	00 	. 
	nop			;dbdc	00 	. 
	nop			;dbdd	00 	. 
	nop			;dbde	00 	. 
	inc bc			;dbdf	03 	. 
	nop			;dbe0	00 	. 
	nop			;dbe1	00 	. 
	nop			;dbe2	00 	. 
	nop			;dbe3	00 	. 
	nop			;dbe4	00 	. 
	nop			;dbe5	00 	. 
	nop			;dbe6	00 	. 
	ld bc,00101h		;dbe7	01 01 01 	. . . 
	ld bc,00101h		;dbea	01 01 01 	. . . 
	ld bc,00101h		;dbed	01 01 01 	. . . 
	ld bc,00101h		;dbf0	01 01 01 	. . . 
	nop			;dbf3	00 	. 
	nop			;dbf4	00 	. 
	nop			;dbf5	00 	. 
	nop			;dbf6	00 	. 
	inc bc			;dbf7	03 	. 
	nop			;dbf8	00 	. 
	nop			;dbf9	00 	. 
	nop			;dbfa	00 	. 
	nop			;dbfb	00 	. 
	nop			;dbfc	00 	. 
	nop			;dbfd	00 	. 
	nop			;dbfe	00 	. 
	rlca			;dbff	07 	. 
	inc bc			;dc00	03 	. 
	nop			;dc01	00 	. 
	nop			;dc02	00 	. 
	nop			;dc03	00 	. 
	nop			;dc04	00 	. 
	nop			;dc05	00 	. 
	nop			;dc06	00 	. 
	nop			;dc07	00 	. 
	nop			;dc08	00 	. 
	nop			;dc09	00 	. 
	nop			;dc0a	00 	. 
	nop			;dc0b	00 	. 
	nop			;dc0c	00 	. 
	nop			;dc0d	00 	. 
	nop			;dc0e	00 	. 
	nop			;dc0f	00 	. 
	nop			;dc10	00 	. 
	nop			;dc11	00 	. 
	nop			;dc12	00 	. 
	nop			;dc13	00 	. 
	nop			;dc14	00 	. 
	nop			;dc15	00 	. 
	nop			;dc16	00 	. 
	nop			;dc17	00 	. 
	nop			;dc18	00 	. 
	nop			;dc19	00 	. 
	nop			;dc1a	00 	. 
	nop			;dc1b	00 	. 
	nop			;dc1c	00 	. 
	nop			;dc1d	00 	. 
	inc bc			;dc1e	03 	. 
	nop			;dc1f	00 	. 
	nop			;dc20	00 	. 
	nop			;dc21	00 	. 
	nop			;dc22	00 	. 
	nop			;dc23	00 	. 
	nop			;dc24	00 	. 
	nop			;dc25	00 	. 
	nop			;dc26	00 	. 
	nop			;dc27	00 	. 
	nop			;dc28	00 	. 
	nop			;dc29	00 	. 
	nop			;dc2a	00 	. 
	nop			;dc2b	00 	. 
	nop			;dc2c	00 	. 
	nop			;dc2d	00 	. 
	nop			;dc2e	00 	. 
	nop			;dc2f	00 	. 
	nop			;dc30	00 	. 
	nop			;dc31	00 	. 
	nop			;dc32	00 	. 
	nop			;dc33	00 	. 
	nop			;dc34	00 	. 
	nop			;dc35	00 	. 
	nop			;dc36	00 	. 
	nop			;dc37	00 	. 
	nop			;dc38	00 	. 
	nop			;dc39	00 	. 
	nop			;dc3a	00 	. 
	nop			;dc3b	00 	. 
	nop			;dc3c	00 	. 
	nop			;dc3d	00 	. 
	nop			;dc3e	00 	. 
	nop			;dc3f	00 	. 
	inc bc			;dc40	03 	. 
	nop			;dc41	00 	. 
	nop			;dc42	00 	. 
	nop			;dc43	00 	. 
	nop			;dc44	00 	. 
	nop			;dc45	00 	. 
	nop			;dc46	00 	. 
	nop			;dc47	00 	. 
	nop			;dc48	00 	. 
	nop			;dc49	00 	. 
	nop			;dc4a	00 	. 
	nop			;dc4b	00 	. 
	nop			;dc4c	00 	. 
	nop			;dc4d	00 	. 
	nop			;dc4e	00 	. 
	nop			;dc4f	00 	. 
	nop			;dc50	00 	. 
	nop			;dc51	00 	. 
	nop			;dc52	00 	. 
	nop			;dc53	00 	. 
	nop			;dc54	00 	. 
	nop			;dc55	00 	. 
	nop			;dc56	00 	. 
	nop			;dc57	00 	. 
	nop			;dc58	00 	. 
	nop			;dc59	00 	. 
	nop			;dc5a	00 	. 
	nop			;dc5b	00 	. 
	nop			;dc5c	00 	. 
	nop			;dc5d	00 	. 
	nop			;dc5e	00 	. 
	nop			;dc5f	00 	. 
	nop			;dc60	00 	. 
	nop			;dc61	00 	. 
	nop			;dc62	00 	. 
	nop			;dc63	00 	. 
	nop			;dc64	00 	. 
	nop			;dc65	00 	. 
	nop			;dc66	00 	. 
	ld bc,00001h		;dc67	01 01 00 	. . . 
	ld bc,00101h		;dc6a	01 01 01 	. . . 
	ld bc,00101h		;dc6d	01 01 01 	. . . 
	ld bc,00101h		;dc70	01 01 01 	. . . 
	nop			;dc73	00 	. 
	nop			;dc74	00 	. 
	nop			;dc75	00 	. 
	nop			;dc76	00 	. 
	inc bc			;dc77	03 	. 
	nop			;dc78	00 	. 
	nop			;dc79	00 	. 
	nop			;dc7a	00 	. 
	nop			;dc7b	00 	. 
	nop			;dc7c	00 	. 
	nop			;dc7d	00 	. 
	nop			;dc7e	00 	. 
	inc bc			;dc7f	03 	. 
	rlca			;dc80	07 	. 
	nop			;dc81	00 	. 
	nop			;dc82	00 	. 
	nop			;dc83	00 	. 
	nop			;dc84	00 	. 
	nop			;dc85	00 	. 
	nop			;dc86	00 	. 
	nop			;dc87	00 	. 
	nop			;dc88	00 	. 
	nop			;dc89	00 	. 
	nop			;dc8a	00 	. 
	nop			;dc8b	00 	. 
	nop			;dc8c	00 	. 
	nop			;dc8d	00 	. 
	nop			;dc8e	00 	. 
	nop			;dc8f	00 	. 
	nop			;dc90	00 	. 
	nop			;dc91	00 	. 
	nop			;dc92	00 	. 
	nop			;dc93	00 	. 
	nop			;dc94	00 	. 
	nop			;dc95	00 	. 
	nop			;dc96	00 	. 
	nop			;dc97	00 	. 
	nop			;dc98	00 	. 
	nop			;dc99	00 	. 
	nop			;dc9a	00 	. 
	nop			;dc9b	00 	. 
	nop			;dc9c	00 	. 
	nop			;dc9d	00 	. 
	inc bc			;dc9e	03 	. 
	nop			;dc9f	00 	. 
	nop			;dca0	00 	. 
	nop			;dca1	00 	. 
	nop			;dca2	00 	. 
	nop			;dca3	00 	. 
	nop			;dca4	00 	. 
	nop			;dca5	00 	. 
	nop			;dca6	00 	. 
	nop			;dca7	00 	. 
	nop			;dca8	00 	. 
	nop			;dca9	00 	. 
	nop			;dcaa	00 	. 
	nop			;dcab	00 	. 
	nop			;dcac	00 	. 
	nop			;dcad	00 	. 
	nop			;dcae	00 	. 
	nop			;dcaf	00 	. 
	nop			;dcb0	00 	. 
	nop			;dcb1	00 	. 
	nop			;dcb2	00 	. 
	nop			;dcb3	00 	. 
	nop			;dcb4	00 	. 
	nop			;dcb5	00 	. 
	nop			;dcb6	00 	. 
	nop			;dcb7	00 	. 
	nop			;dcb8	00 	. 
	nop			;dcb9	00 	. 
	nop			;dcba	00 	. 
	nop			;dcbb	00 	. 
	nop			;dcbc	00 	. 
	nop			;dcbd	00 	. 
	nop			;dcbe	00 	. 
	nop			;dcbf	00 	. 
	rlca			;dcc0	07 	. 
	nop			;dcc1	00 	. 
	nop			;dcc2	00 	. 
	nop			;dcc3	00 	. 
	nop			;dcc4	00 	. 
	nop			;dcc5	00 	. 
	nop			;dcc6	00 	. 
	nop			;dcc7	00 	. 
	nop			;dcc8	00 	. 
	nop			;dcc9	00 	. 
	nop			;dcca	00 	. 
	nop			;dccb	00 	. 
	nop			;dccc	00 	. 
	nop			;dccd	00 	. 
	nop			;dcce	00 	. 
	nop			;dccf	00 	. 
	nop			;dcd0	00 	. 
	nop			;dcd1	00 	. 
	nop			;dcd2	00 	. 
	nop			;dcd3	00 	. 
	nop			;dcd4	00 	. 
	nop			;dcd5	00 	. 
	nop			;dcd6	00 	. 
	nop			;dcd7	00 	. 
	nop			;dcd8	00 	. 
	nop			;dcd9	00 	. 
	nop			;dcda	00 	. 
	nop			;dcdb	00 	. 
	nop			;dcdc	00 	. 
	nop			;dcdd	00 	. 
	nop			;dcde	00 	. 
	inc bc			;dcdf	03 	. 
	nop			;dce0	00 	. 
	nop			;dce1	00 	. 
	nop			;dce2	00 	. 
	nop			;dce3	00 	. 
	nop			;dce4	00 	. 
	nop			;dce5	00 	. 
	nop			;dce6	00 	. 
	ld bc,00101h		;dce7	01 01 01 	. . . 
	ld bc,00101h		;dcea	01 01 01 	. . . 
	ld bc,00101h		;dced	01 01 01 	. . . 
	ld bc,00101h		;dcf0	01 01 01 	. . . 
	nop			;dcf3	00 	. 
	nop			;dcf4	00 	. 
	nop			;dcf5	00 	. 
	nop			;dcf6	00 	. 
	nop			;dcf7	00 	. 
	nop			;dcf8	00 	. 
	nop			;dcf9	00 	. 
	nop			;dcfa	00 	. 
	nop			;dcfb	00 	. 
	nop			;dcfc	00 	. 
	nop			;dcfd	00 	. 
	nop			;dcfe	00 	. 
	inc bc			;dcff	03 	. 
	inc bc			;dd00	03 	. 
	nop			;dd01	00 	. 
	nop			;dd02	00 	. 
	nop			;dd03	00 	. 
	nop			;dd04	00 	. 
	nop			;dd05	00 	. 
	nop			;dd06	00 	. 
	nop			;dd07	00 	. 
	nop			;dd08	00 	. 
	nop			;dd09	00 	. 
	nop			;dd0a	00 	. 
	inc b			;dd0b	04 	. 
	rrca			;dd0c	0f 	. 
	inc b			;dd0d	04 	. 
	nop			;dd0e	00 	. 
	nop			;dd0f	00 	. 
	nop			;dd10	00 	. 
	nop			;dd11	00 	. 
	nop			;dd12	00 	. 
	nop			;dd13	00 	. 
	nop			;dd14	00 	. 
	nop			;dd15	00 	. 
	nop			;dd16	00 	. 
	nop			;dd17	00 	. 
	nop			;dd18	00 	. 
	nop			;dd19	00 	. 
	nop			;dd1a	00 	. 
	nop			;dd1b	00 	. 
	nop			;dd1c	00 	. 
	nop			;dd1d	00 	. 
	inc bc			;dd1e	03 	. 
	nop			;dd1f	00 	. 
	nop			;dd20	00 	. 
	nop			;dd21	00 	. 
	nop			;dd22	00 	. 
	nop			;dd23	00 	. 
	nop			;dd24	00 	. 
	nop			;dd25	00 	. 
	nop			;dd26	00 	. 
	nop			;dd27	00 	. 
	nop			;dd28	00 	. 
	nop			;dd29	00 	. 
	nop			;dd2a	00 	. 
	nop			;dd2b	00 	. 
	nop			;dd2c	00 	. 
	nop			;dd2d	00 	. 
	nop			;dd2e	00 	. 
	nop			;dd2f	00 	. 
	nop			;dd30	00 	. 
	nop			;dd31	00 	. 
	nop			;dd32	00 	. 
	nop			;dd33	00 	. 
	nop			;dd34	00 	. 
	nop			;dd35	00 	. 
	nop			;dd36	00 	. 
	nop			;dd37	00 	. 
	nop			;dd38	00 	. 
	nop			;dd39	00 	. 
	nop			;dd3a	00 	. 
	nop			;dd3b	00 	. 
	nop			;dd3c	00 	. 
	nop			;dd3d	00 	. 
	nop			;dd3e	00 	. 
	nop			;dd3f	00 	. 
	rrca			;dd40	0f 	. 
	nop			;dd41	00 	. 
	nop			;dd42	00 	. 
	nop			;dd43	00 	. 
	nop			;dd44	00 	. 
	nop			;dd45	00 	. 
	nop			;dd46	00 	. 
	nop			;dd47	00 	. 
	nop			;dd48	00 	. 
	nop			;dd49	00 	. 
	nop			;dd4a	00 	. 
	nop			;dd4b	00 	. 
	nop			;dd4c	00 	. 
	nop			;dd4d	00 	. 
	nop			;dd4e	00 	. 
	nop			;dd4f	00 	. 
	nop			;dd50	00 	. 
	nop			;dd51	00 	. 
	nop			;dd52	00 	. 
	nop			;dd53	00 	. 
	nop			;dd54	00 	. 
	nop			;dd55	00 	. 
	nop			;dd56	00 	. 
	nop			;dd57	00 	. 
	nop			;dd58	00 	. 
	nop			;dd59	00 	. 
	nop			;dd5a	00 	. 
	nop			;dd5b	00 	. 
	nop			;dd5c	00 	. 
	nop			;dd5d	00 	. 
	nop			;dd5e	00 	. 
	inc bc			;dd5f	03 	. 
	nop			;dd60	00 	. 
	nop			;dd61	00 	. 
	nop			;dd62	00 	. 
	nop			;dd63	00 	. 
	nop			;dd64	00 	. 
	nop			;dd65	00 	. 
	nop			;dd66	00 	. 
	nop			;dd67	00 	. 
	nop			;dd68	00 	. 
	ld bc,00101h		;dd69	01 01 01 	. . . 
	ld bc,00001h		;dd6c	01 01 00 	. . . 
	nop			;dd6f	00 	. 
	ld bc,00000h		;dd70	01 00 00 	. . . 
	nop			;dd73	00 	. 
	nop			;dd74	00 	. 
	nop			;dd75	00 	. 
	nop			;dd76	00 	. 
	nop			;dd77	00 	. 
	nop			;dd78	00 	. 
	nop			;dd79	00 	. 
	nop			;dd7a	00 	. 
	nop			;dd7b	00 	. 
	nop			;dd7c	00 	. 
	nop			;dd7d	00 	. 
	nop			;dd7e	00 	. 
	rlca			;dd7f	07 	. 
	inc bc			;dd80	03 	. 
	nop			;dd81	00 	. 
	nop			;dd82	00 	. 
	nop			;dd83	00 	. 
	nop			;dd84	00 	. 
	nop			;dd85	00 	. 
	nop			;dd86	00 	. 
	nop			;dd87	00 	. 
	nop			;dd88	00 	. 
	nop			;dd89	00 	. 
	nop			;dd8a	00 	. 
	nop			;dd8b	00 	. 
	nop			;dd8c	00 	. 
	nop			;dd8d	00 	. 
	nop			;dd8e	00 	. 
	nop			;dd8f	00 	. 
	nop			;dd90	00 	. 
	nop			;dd91	00 	. 
	nop			;dd92	00 	. 
	nop			;dd93	00 	. 
	nop			;dd94	00 	. 
	nop			;dd95	00 	. 
	nop			;dd96	00 	. 
	nop			;dd97	00 	. 
	nop			;dd98	00 	. 
	nop			;dd99	00 	. 
	nop			;dd9a	00 	. 
	nop			;dd9b	00 	. 
	nop			;dd9c	00 	. 
	nop			;dd9d	00 	. 
	inc bc			;dd9e	03 	. 
	nop			;dd9f	00 	. 
	nop			;dda0	00 	. 
	nop			;dda1	00 	. 
	nop			;dda2	00 	. 
	nop			;dda3	00 	. 
	nop			;dda4	00 	. 
	nop			;dda5	00 	. 
	nop			;dda6	00 	. 
	nop			;dda7	00 	. 
	nop			;dda8	00 	. 
	nop			;dda9	00 	. 
	nop			;ddaa	00 	. 
	nop			;ddab	00 	. 
	nop			;ddac	00 	. 
	nop			;ddad	00 	. 
	nop			;ddae	00 	. 
	nop			;ddaf	00 	. 
	nop			;ddb0	00 	. 
	nop			;ddb1	00 	. 
	nop			;ddb2	00 	. 
	nop			;ddb3	00 	. 
	nop			;ddb4	00 	. 
	nop			;ddb5	00 	. 
	nop			;ddb6	00 	. 
	nop			;ddb7	00 	. 
	nop			;ddb8	00 	. 
	nop			;ddb9	00 	. 
	nop			;ddba	00 	. 
	nop			;ddbb	00 	. 
	nop			;ddbc	00 	. 
	nop			;ddbd	00 	. 
	nop			;ddbe	00 	. 
	nop			;ddbf	00 	. 
	rra			;ddc0	1f 	. 
	nop			;ddc1	00 	. 
	nop			;ddc2	00 	. 
	nop			;ddc3	00 	. 
	nop			;ddc4	00 	. 
	nop			;ddc5	00 	. 
	nop			;ddc6	00 	. 
	nop			;ddc7	00 	. 
	nop			;ddc8	00 	. 
	nop			;ddc9	00 	. 
	nop			;ddca	00 	. 
	nop			;ddcb	00 	. 
	nop			;ddcc	00 	. 
	nop			;ddcd	00 	. 
	nop			;ddce	00 	. 
	nop			;ddcf	00 	. 
	nop			;ddd0	00 	. 
	nop			;ddd1	00 	. 
	nop			;ddd2	00 	. 
	nop			;ddd3	00 	. 
	nop			;ddd4	00 	. 
	nop			;ddd5	00 	. 
	nop			;ddd6	00 	. 
	nop			;ddd7	00 	. 
	nop			;ddd8	00 	. 
	nop			;ddd9	00 	. 
	nop			;ddda	00 	. 
	nop			;dddb	00 	. 
	nop			;dddc	00 	. 
	nop			;dddd	00 	. 
	nop			;ddde	00 	. 
	inc bc			;dddf	03 	. 
	nop			;dde0	00 	. 
	nop			;dde1	00 	. 
	nop			;dde2	00 	. 
	nop			;dde3	00 	. 
	nop			;dde4	00 	. 
	nop			;dde5	00 	. 
	nop			;dde6	00 	. 
	nop			;dde7	00 	. 
	nop			;dde8	00 	. 
	nop			;dde9	00 	. 
	ld bc,00001h		;ddea	01 01 00 	. . . 
	nop			;dded	00 	. 
	nop			;ddee	00 	. 
	nop			;ddef	00 	. 
	nop			;ddf0	00 	. 
	nop			;ddf1	00 	. 
	nop			;ddf2	00 	. 
	nop			;ddf3	00 	. 
	nop			;ddf4	00 	. 
	nop			;ddf5	00 	. 
	nop			;ddf6	00 	. 
	inc bc			;ddf7	03 	. 
	nop			;ddf8	00 	. 
	nop			;ddf9	00 	. 
	nop			;ddfa	00 	. 
	nop			;ddfb	00 	. 
	nop			;ddfc	00 	. 
	nop			;ddfd	00 	. 
	nop			;ddfe	00 	. 
	inc bc			;ddff	03 	. 
	rlca			;de00	07 	. 
	nop			;de01	00 	. 
	nop			;de02	00 	. 
	nop			;de03	00 	. 
	nop			;de04	00 	. 
	nop			;de05	00 	. 
	nop			;de06	00 	. 
	rlca			;de07	07 	. 
	nop			;de08	00 	. 
	nop			;de09	00 	. 
	nop			;de0a	00 	. 
	nop			;de0b	00 	. 
	nop			;de0c	00 	. 
	nop			;de0d	00 	. 
	nop			;de0e	00 	. 
	nop			;de0f	00 	. 
	nop			;de10	00 	. 
	nop			;de11	00 	. 
	nop			;de12	00 	. 
	nop			;de13	00 	. 
	nop			;de14	00 	. 
	nop			;de15	00 	. 
	nop			;de16	00 	. 
	nop			;de17	00 	. 
	nop			;de18	00 	. 
	nop			;de19	00 	. 
	nop			;de1a	00 	. 
	nop			;de1b	00 	. 
	nop			;de1c	00 	. 
	nop			;de1d	00 	. 
	rlca			;de1e	07 	. 
	nop			;de1f	00 	. 
	nop			;de20	00 	. 
	nop			;de21	00 	. 
	nop			;de22	00 	. 
	nop			;de23	00 	. 
	nop			;de24	00 	. 
	nop			;de25	00 	. 
	nop			;de26	00 	. 
	nop			;de27	00 	. 
	nop			;de28	00 	. 
	nop			;de29	00 	. 
	nop			;de2a	00 	. 
	nop			;de2b	00 	. 
	nop			;de2c	00 	. 
	nop			;de2d	00 	. 
	nop			;de2e	00 	. 
	nop			;de2f	00 	. 
	nop			;de30	00 	. 
	nop			;de31	00 	. 
	nop			;de32	00 	. 
	nop			;de33	00 	. 
	nop			;de34	00 	. 
	nop			;de35	00 	. 
	nop			;de36	00 	. 
	nop			;de37	00 	. 
	nop			;de38	00 	. 
	nop			;de39	00 	. 
	nop			;de3a	00 	. 
	ld bc,00703h		;de3b	01 03 07 	. . . 
	rrca			;de3e	0f 	. 
	rra			;de3f	1f 	. 
	djnz lde61h		;de40	10 1f 	. . 
	rrca			;de42	0f 	. 
	rlca			;de43	07 	. 
	inc bc			;de44	03 	. 
	ld bc,00000h		;de45	01 00 00 	. . . 
	nop			;de48	00 	. 
	nop			;de49	00 	. 
	nop			;de4a	00 	. 
	nop			;de4b	00 	. 
	nop			;de4c	00 	. 
	nop			;de4d	00 	. 
	nop			;de4e	00 	. 
	nop			;de4f	00 	. 
	nop			;de50	00 	. 
	nop			;de51	00 	. 
	nop			;de52	00 	. 
	nop			;de53	00 	. 
	nop			;de54	00 	. 
	nop			;de55	00 	. 
	nop			;de56	00 	. 
	nop			;de57	00 	. 
	nop			;de58	00 	. 
	nop			;de59	00 	. 
	nop			;de5a	00 	. 
	nop			;de5b	00 	. 
	nop			;de5c	00 	. 
	nop			;de5d	00 	. 
	nop			;de5e	00 	. 
	inc bc			;de5f	03 	. 
	nop			;de60	00 	. 
lde61h:
	nop			;de61	00 	. 
	nop			;de62	00 	. 
	nop			;de63	00 	. 
	nop			;de64	00 	. 
	nop			;de65	00 	. 
	nop			;de66	00 	. 
	nop			;de67	00 	. 
	nop			;de68	00 	. 
	nop			;de69	00 	. 
	nop			;de6a	00 	. 
	nop			;de6b	00 	. 
	nop			;de6c	00 	. 
	nop			;de6d	00 	. 
	nop			;de6e	00 	. 
	nop			;de6f	00 	. 
	nop			;de70	00 	. 
	nop			;de71	00 	. 
	nop			;de72	00 	. 
	nop			;de73	00 	. 
	nop			;de74	00 	. 
	nop			;de75	00 	. 
	nop			;de76	00 	. 
	inc bc			;de77	03 	. 
	nop			;de78	00 	. 
	nop			;de79	00 	. 
	nop			;de7a	00 	. 
	nop			;de7b	00 	. 
	nop			;de7c	00 	. 
	nop			;de7d	00 	. 
	nop			;de7e	00 	. 
	inc bc			;de7f	03 	. 
	inc bc			;de80	03 	. 
	nop			;de81	00 	. 
	nop			;de82	00 	. 
	nop			;de83	00 	. 
	nop			;de84	00 	. 
	nop			;de85	00 	. 
	nop			;de86	00 	. 
	inc bc			;de87	03 	. 
	nop			;de88	00 	. 
	nop			;de89	00 	. 
	nop			;de8a	00 	. 
	nop			;de8b	00 	. 
	nop			;de8c	00 	. 
	nop			;de8d	00 	. 
	nop			;de8e	00 	. 
	inc b			;de8f	04 	. 
	rrca			;de90	0f 	. 
	inc b			;de91	04 	. 
	nop			;de92	00 	. 
	nop			;de93	00 	. 
	nop			;de94	00 	. 
	inc b			;de95	04 	. 
	rrca			;de96	0f 	. 
	inc b			;de97	04 	. 
	nop			;de98	00 	. 
	nop			;de99	00 	. 
	nop			;de9a	00 	. 
	nop			;de9b	00 	. 
	nop			;de9c	00 	. 
	nop			;de9d	00 	. 
	nop			;de9e	00 	. 
	nop			;de9f	00 	. 
	nop			;dea0	00 	. 
	nop			;dea1	00 	. 
	nop			;dea2	00 	. 
	rlca			;dea3	07 	. 
	ld b,006h		;dea4	06 06 	. . 
	ld b,007h		;dea6	06 07 	. . 
	nop			;dea8	00 	. 
	rlca			;dea9	07 	. 
	nop			;deaa	00 	. 
	nop			;deab	00 	. 
	nop			;deac	00 	. 
	rlca			;dead	07 	. 
	nop			;deae	00 	. 
	rlca			;deaf	07 	. 
	nop			;deb0	00 	. 
	rlca			;deb1	07 	. 
	nop			;deb2	00 	. 
	rlca			;deb3	07 	. 
	nop			;deb4	00 	. 
	rlca			;deb5	07 	. 
	nop			;deb6	00 	. 
	nop			;deb7	00 	. 
	nop			;deb8	00 	. 
	nop			;deb9	00 	. 
	nop			;deba	00 	. 
	nop			;debb	00 	. 
	nop			;debc	00 	. 
	nop			;debd	00 	. 
	nop			;debe	00 	. 
	nop			;debf	00 	. 
	rra			;dec0	1f 	. 
	nop			;dec1	00 	. 
	ld bc,00000h		;dec2	01 00 00 	. . . 
	nop			;dec5	00 	. 
	nop			;dec6	00 	. 
	nop			;dec7	00 	. 
	nop			;dec8	00 	. 
	nop			;dec9	00 	. 
	nop			;deca	00 	. 
	nop			;decb	00 	. 
	nop			;decc	00 	. 
	nop			;decd	00 	. 
	nop			;dece	00 	. 
	nop			;decf	00 	. 
	nop			;ded0	00 	. 
	nop			;ded1	00 	. 
	nop			;ded2	00 	. 
	nop			;ded3	00 	. 
	nop			;ded4	00 	. 
	nop			;ded5	00 	. 
	nop			;ded6	00 	. 
	nop			;ded7	00 	. 
	nop			;ded8	00 	. 
	nop			;ded9	00 	. 
	nop			;deda	00 	. 
	nop			;dedb	00 	. 
	nop			;dedc	00 	. 
	nop			;dedd	00 	. 
	nop			;dede	00 	. 
	ld (bc),a			;dedf	02 	. 
	nop			;dee0	00 	. 
	nop			;dee1	00 	. 
	nop			;dee2	00 	. 
	nop			;dee3	00 	. 
	nop			;dee4	00 	. 
	nop			;dee5	00 	. 
	nop			;dee6	00 	. 
	nop			;dee7	00 	. 
	nop			;dee8	00 	. 
	nop			;dee9	00 	. 
	nop			;deea	00 	. 
	nop			;deeb	00 	. 
	nop			;deec	00 	. 
	nop			;deed	00 	. 
	nop			;deee	00 	. 
	nop			;deef	00 	. 
	nop			;def0	00 	. 
	nop			;def1	00 	. 
	nop			;def2	00 	. 
	nop			;def3	00 	. 
	nop			;def4	00 	. 
	nop			;def5	00 	. 
	nop			;def6	00 	. 
	inc bc			;def7	03 	. 
	nop			;def8	00 	. 
	nop			;def9	00 	. 
	nop			;defa	00 	. 
	nop			;defb	00 	. 
	nop			;defc	00 	. 
	nop			;defd	00 	. 
	nop			;defe	00 	. 
	rlca			;deff	07 	. 
	inc bc			;df00	03 	. 
	nop			;df01	00 	. 
ldf02h:
	nop			;df02	00 	. 
	nop			;df03	00 	. 
sub_df04h:
	nop			;df04	00 	. 
	nop			;df05	00 	. 
	nop			;df06	00 	. 
	nop			;df07	00 	. 
	nop			;df08	00 	. 
	nop			;df09	00 	. 
ldf0ah:
	nop			;df0a	00 	. 
	nop			;df0b	00 	. 
	nop			;df0c	00 	. 
	nop			;df0d	00 	. 
	nop			;df0e	00 	. 
	nop			;df0f	00 	. 
	nop			;df10	00 	. 
	nop			;df11	00 	. 
	nop			;df12	00 	. 
	nop			;df13	00 	. 
	nop			;df14	00 	. 
	nop			;df15	00 	. 
	nop			;df16	00 	. 
	nop			;df17	00 	. 
	nop			;df18	00 	. 
	nop			;df19	00 	. 
	nop			;df1a	00 	. 
	nop			;df1b	00 	. 
	nop			;df1c	00 	. 
	nop			;df1d	00 	. 
	nop			;df1e	00 	. 
	nop			;df1f	00 	. 
	nop			;df20	00 	. 
	nop			;df21	00 	. 
	nop			;df22	00 	. 
	rlca			;df23	07 	. 
	nop			;df24	00 	. 
	nop			;df25	00 	. 
	nop			;df26	00 	. 
	nop			;df27	00 	. 
	nop			;df28	00 	. 
	nop			;df29	00 	. 
	nop			;df2a	00 	. 
	nop			;df2b	00 	. 
	nop			;df2c	00 	. 
	nop			;df2d	00 	. 
	nop			;df2e	00 	. 
	nop			;df2f	00 	. 
	nop			;df30	00 	. 
	nop			;df31	00 	. 
	nop			;df32	00 	. 
	nop			;df33	00 	. 
	nop			;df34	00 	. 
	nop			;df35	00 	. 
	nop			;df36	00 	. 
	nop			;df37	00 	. 
	nop			;df38	00 	. 
	nop			;df39	00 	. 
	nop			;df3a	00 	. 
	nop			;df3b	00 	. 
	nop			;df3c	00 	. 
	nop			;df3d	00 	. 
	nop			;df3e	00 	. 
	nop			;df3f	00 	. 
	rrca			;df40	0f 	. 
	nop			;df41	00 	. 
	nop			;df42	00 	. 
	nop			;df43	00 	. 
sub_df44h:
	nop			;df44	00 	. 
	nop			;df45	00 	. 
	nop			;df46	00 	. 
	nop			;df47	00 	. 
	nop			;df48	00 	. 
	nop			;df49	00 	. 
	nop			;df4a	00 	. 
	nop			;df4b	00 	. 
sub_df4ch:
	nop			;df4c	00 	. 
	nop			;df4d	00 	. 
	nop			;df4e	00 	. 
	nop			;df4f	00 	. 
	nop			;df50	00 	. 
	nop			;df51	00 	. 
	nop			;df52	00 	. 
	nop			;df53	00 	. 
	nop			;df54	00 	. 
	nop			;df55	00 	. 
	nop			;df56	00 	. 
	nop			;df57	00 	. 
	nop			;df58	00 	. 
	nop			;df59	00 	. 
	nop			;df5a	00 	. 
	nop			;df5b	00 	. 
	nop			;df5c	00 	. 
	nop			;df5d	00 	. 
	nop			;df5e	00 	. 
	ld (bc),a			;df5f	02 	. 
	nop			;df60	00 	. 
	nop			;df61	00 	. 
	nop			;df62	00 	. 
	nop			;df63	00 	. 
	nop			;df64	00 	. 
	nop			;df65	00 	. 
	nop			;df66	00 	. 
	nop			;df67	00 	. 
	nop			;df68	00 	. 
	nop			;df69	00 	. 
	nop			;df6a	00 	. 
	nop			;df6b	00 	. 
	nop			;df6c	00 	. 
	nop			;df6d	00 	. 
	nop			;df6e	00 	. 
	nop			;df6f	00 	. 
	nop			;df70	00 	. 
	nop			;df71	00 	. 
	nop			;df72	00 	. 
	nop			;df73	00 	. 
	nop			;df74	00 	. 
	nop			;df75	00 	. 
	nop			;df76	00 	. 
	inc bc			;df77	03 	. 
	nop			;df78	00 	. 
	nop			;df79	00 	. 
	nop			;df7a	00 	. 
	nop			;df7b	00 	. 
	nop			;df7c	00 	. 
	nop			;df7d	00 	. 
	nop			;df7e	00 	. 
	inc bc			;df7f	03 	. 
	rlca			;df80	07 	. 
	nop			;df81	00 	. 
	nop			;df82	00 	. 
	nop			;df83	00 	. 
	nop			;df84	00 	. 
	nop			;df85	00 	. 
	nop			;df86	00 	. 
	inc bc			;df87	03 	. 
	nop			;df88	00 	. 
	nop			;df89	00 	. 
	nop			;df8a	00 	. 
	nop			;df8b	00 	. 
	nop			;df8c	00 	. 
	nop			;df8d	00 	. 
	nop			;df8e	00 	. 
	nop			;df8f	00 	. 
	nop			;df90	00 	. 
	nop			;df91	00 	. 
	nop			;df92	00 	. 
	nop			;df93	00 	. 
	nop			;df94	00 	. 
	nop			;df95	00 	. 
	nop			;df96	00 	. 
	nop			;df97	00 	. 
	nop			;df98	00 	. 
	nop			;df99	00 	. 
	nop			;df9a	00 	. 
	nop			;df9b	00 	. 
	nop			;df9c	00 	. 
	nop			;df9d	00 	. 
	nop			;df9e	00 	. 
	nop			;df9f	00 	. 
	nop			;dfa0	00 	. 
	nop			;dfa1	00 	. 
	nop			;dfa2	00 	. 
	rlca			;dfa3	07 	. 
	nop			;dfa4	00 	. 
	nop			;dfa5	00 	. 
	nop			;dfa6	00 	. 
	nop			;dfa7	00 	. 
	nop			;dfa8	00 	. 
	rlca			;dfa9	07 	. 
	nop			;dfaa	00 	. 
	nop			;dfab	00 	. 
	nop			;dfac	00 	. 
	rlca			;dfad	07 	. 
	nop			;dfae	00 	. 
	nop			;dfaf	00 	. 
	nop			;dfb0	00 	. 
	nop			;dfb1	00 	. 
	nop			;dfb2	00 	. 
	nop			;dfb3	00 	. 
	nop			;dfb4	00 	. 
	rlca			;dfb5	07 	. 
	nop			;dfb6	00 	. 
	nop			;dfb7	00 	. 
	nop			;dfb8	00 	. 
	nop			;dfb9	00 	. 
	nop			;dfba	00 	. 
	nop			;dfbb	00 	. 
	nop			;dfbc	00 	. 
	nop			;dfbd	00 	. 
	nop			;dfbe	00 	. 
	nop			;dfbf	00 	. 
	rlca			;dfc0	07 	. 
	nop			;dfc1	00 	. 
	nop			;dfc2	00 	. 
	nop			;dfc3	00 	. 
	nop			;dfc4	00 	. 
	nop			;dfc5	00 	. 
	nop			;dfc6	00 	. 
	nop			;dfc7	00 	. 
	nop			;dfc8	00 	. 
	nop			;dfc9	00 	. 
	nop			;dfca	00 	. 
	nop			;dfcb	00 	. 
	nop			;dfcc	00 	. 
	nop			;dfcd	00 	. 
	nop			;dfce	00 	. 
	nop			;dfcf	00 	. 
	nop			;dfd0	00 	. 
	nop			;dfd1	00 	. 
	nop			;dfd2	00 	. 
	nop			;dfd3	00 	. 
	nop			;dfd4	00 	. 
	nop			;dfd5	00 	. 
	nop			;dfd6	00 	. 
	nop			;dfd7	00 	. 
	nop			;dfd8	00 	. 
	nop			;dfd9	00 	. 
	nop			;dfda	00 	. 
	nop			;dfdb	00 	. 
	nop			;dfdc	00 	. 
	nop			;dfdd	00 	. 
	nop			;dfde	00 	. 
	inc bc			;dfdf	03 	. 
	nop			;dfe0	00 	. 
	nop			;dfe1	00 	. 
	nop			;dfe2	00 	. 
	nop			;dfe3	00 	. 
	nop			;dfe4	00 	. 
	nop			;dfe5	00 	. 
	nop			;dfe6	00 	. 
	nop			;dfe7	00 	. 
	nop			;dfe8	00 	. 
	nop			;dfe9	00 	. 
	ex af,af'			;dfea	08 	. 
	nop			;dfeb	00 	. 
	nop			;dfec	00 	. 
	nop			;dfed	00 	. 
	nop			;dfee	00 	. 
	nop			;dfef	00 	. 
	nop			;dff0	00 	. 
	nop			;dff1	00 	. 
	nop			;dff2	00 	. 
	nop			;dff3	00 	. 
	nop			;dff4	00 	. 
	nop			;dff5	00 	. 
	nop			;dff6	00 	. 
	inc bc			;dff7	03 	. 
	nop			;dff8	00 	. 
	nop			;dff9	00 	. 
	nop			;dffa	00 	. 
	nop			;dffb	00 	. 
	nop			;dffc	00 	. 
	nop			;dffd	00 	. 
	nop			;dffe	00 	. 
	inc bc			;dfff	03 	. 
	rra			;e000	1f 	. 
	nop			;e001	00 	. 
	nop			;e002	00 	. 
	nop			;e003	00 	. 
	nop			;e004	00 	. 
	nop			;e005	00 	. 
	nop			;e006	00 	. 
	inc bc			;e007	03 	. 
	nop			;e008	00 	. 
	nop			;e009	00 	. 
	nop			;e00a	00 	. 
	nop			;e00b	00 	. 
	nop			;e00c	00 	. 
	nop			;e00d	00 	. 
	nop			;e00e	00 	. 
	nop			;e00f	00 	. 
	nop			;e010	00 	. 
	nop			;e011	00 	. 
	nop			;e012	00 	. 
	nop			;e013	00 	. 
	nop			;e014	00 	. 
	nop			;e015	00 	. 
	nop			;e016	00 	. 
	nop			;e017	00 	. 
	nop			;e018	00 	. 
	nop			;e019	00 	. 
	nop			;e01a	00 	. 
	nop			;e01b	00 	. 
	nop			;e01c	00 	. 
	nop			;e01d	00 	. 
	nop			;e01e	00 	. 
	nop			;e01f	00 	. 
	nop			;e020	00 	. 
	nop			;e021	00 	. 
	nop			;e022	00 	. 
	ld b,000h		;e023	06 00 	. . 
	nop			;e025	00 	. 
	nop			;e026	00 	. 
	nop			;e027	00 	. 
	nop			;e028	00 	. 
	nop			;e029	00 	. 
	nop			;e02a	00 	. 
	nop			;e02b	00 	. 
	nop			;e02c	00 	. 
	nop			;e02d	00 	. 
	nop			;e02e	00 	. 
	nop			;e02f	00 	. 
	nop			;e030	00 	. 
	nop			;e031	00 	. 
	nop			;e032	00 	. 
	nop			;e033	00 	. 
	nop			;e034	00 	. 
	nop			;e035	00 	. 
	nop			;e036	00 	. 
	nop			;e037	00 	. 
	nop			;e038	00 	. 
	nop			;e039	00 	. 
	nop			;e03a	00 	. 
	nop			;e03b	00 	. 
	nop			;e03c	00 	. 
	nop			;e03d	00 	. 
	nop			;e03e	00 	. 
	nop			;e03f	00 	. 
	inc bc			;e040	03 	. 
	nop			;e041	00 	. 
	nop			;e042	00 	. 
	nop			;e043	00 	. 
	nop			;e044	00 	. 
	nop			;e045	00 	. 
	nop			;e046	00 	. 
	nop			;e047	00 	. 
	nop			;e048	00 	. 
	nop			;e049	00 	. 
	nop			;e04a	00 	. 
	nop			;e04b	00 	. 
	nop			;e04c	00 	. 
	nop			;e04d	00 	. 
	nop			;e04e	00 	. 
	nop			;e04f	00 	. 
	nop			;e050	00 	. 
	nop			;e051	00 	. 
	nop			;e052	00 	. 
	nop			;e053	00 	. 
	nop			;e054	00 	. 
	nop			;e055	00 	. 
	nop			;e056	00 	. 
	nop			;e057	00 	. 
	nop			;e058	00 	. 
	nop			;e059	00 	. 
	nop			;e05a	00 	. 
	nop			;e05b	00 	. 
	nop			;e05c	00 	. 
	nop			;e05d	00 	. 
	nop			;e05e	00 	. 
	inc bc			;e05f	03 	. 
	nop			;e060	00 	. 
	nop			;e061	00 	. 
	nop			;e062	00 	. 
	nop			;e063	00 	. 
	nop			;e064	00 	. 
	nop			;e065	00 	. 
	nop			;e066	00 	. 
	nop			;e067	00 	. 
	nop			;e068	00 	. 
	nop			;e069	00 	. 
	rrca			;e06a	0f 	. 
	ex af,af'			;e06b	08 	. 
	nop			;e06c	00 	. 
	nop			;e06d	00 	. 
	nop			;e06e	00 	. 
	nop			;e06f	00 	. 
	nop			;e070	00 	. 
	nop			;e071	00 	. 
	nop			;e072	00 	. 
	nop			;e073	00 	. 
	nop			;e074	00 	. 
	nop			;e075	00 	. 
	nop			;e076	00 	. 
	inc bc			;e077	03 	. 
	nop			;e078	00 	. 
	nop			;e079	00 	. 
	nop			;e07a	00 	. 
	nop			;e07b	00 	. 
	nop			;e07c	00 	. 
	nop			;e07d	00 	. 
	nop			;e07e	00 	. 
	rlca			;e07f	07 	. 
	dec sp			;e080	3b 	; 
	nop			;e081	00 	. 
	nop			;e082	00 	. 
	nop			;e083	00 	. 
	nop			;e084	00 	. 
	nop			;e085	00 	. 
	nop			;e086	00 	. 
	rlca			;e087	07 	. 
	inc bc			;e088	03 	. 
	inc bc			;e089	03 	. 
	ld (bc),a			;e08a	02 	. 
	inc bc			;e08b	03 	. 
	inc bc			;e08c	03 	. 
	inc bc			;e08d	03 	. 
	inc bc			;e08e	03 	. 
	inc bc			;e08f	03 	. 
	inc bc			;e090	03 	. 
	nop			;e091	00 	. 
	nop			;e092	00 	. 
	nop			;e093	00 	. 
	nop			;e094	00 	. 
	nop			;e095	00 	. 
	inc bc			;e096	03 	. 
	inc bc			;e097	03 	. 
	inc bc			;e098	03 	. 
	inc bc			;e099	03 	. 
	inc bc			;e09a	03 	. 
	inc bc			;e09b	03 	. 
	nop			;e09c	00 	. 
	nop			;e09d	00 	. 
	nop			;e09e	00 	. 
	nop			;e09f	00 	. 
	nop			;e0a0	00 	. 
	nop			;e0a1	00 	. 
	nop			;e0a2	00 	. 
	inc c			;e0a3	0c 	. 
	nop			;e0a4	00 	. 
	nop			;e0a5	00 	. 
	nop			;e0a6	00 	. 
	nop			;e0a7	00 	. 
	nop			;e0a8	00 	. 
	rlca			;e0a9	07 	. 
	nop			;e0aa	00 	. 
	rlca			;e0ab	07 	. 
	nop			;e0ac	00 	. 
	rlca			;e0ad	07 	. 
	nop			;e0ae	00 	. 
	nop			;e0af	00 	. 
	nop			;e0b0	00 	. 
	nop			;e0b1	00 	. 
	nop			;e0b2	00 	. 
	nop			;e0b3	00 	. 
	nop			;e0b4	00 	. 
	rlca			;e0b5	07 	. 
	nop			;e0b6	00 	. 
	nop			;e0b7	00 	. 
	nop			;e0b8	00 	. 
	nop			;e0b9	00 	. 
	nop			;e0ba	00 	. 
	nop			;e0bb	00 	. 
	nop			;e0bc	00 	. 
	nop			;e0bd	00 	. 
	nop			;e0be	00 	. 
	nop			;e0bf	00 	. 
	ld bc,00000h		;e0c0	01 00 00 	. . . 
	nop			;e0c3	00 	. 
	nop			;e0c4	00 	. 
	nop			;e0c5	00 	. 
	nop			;e0c6	00 	. 
	nop			;e0c7	00 	. 
	nop			;e0c8	00 	. 
	nop			;e0c9	00 	. 
	nop			;e0ca	00 	. 
	nop			;e0cb	00 	. 
	nop			;e0cc	00 	. 
	nop			;e0cd	00 	. 
	nop			;e0ce	00 	. 
	nop			;e0cf	00 	. 
	nop			;e0d0	00 	. 
	nop			;e0d1	00 	. 
	nop			;e0d2	00 	. 
	ld bc,00101h		;e0d3	01 01 01 	. . . 
	nop			;e0d6	00 	. 
	nop			;e0d7	00 	. 
	nop			;e0d8	00 	. 
	nop			;e0d9	00 	. 
	nop			;e0da	00 	. 
	nop			;e0db	00 	. 
	nop			;e0dc	00 	. 
	nop			;e0dd	00 	. 
	nop			;e0de	00 	. 
	inc bc			;e0df	03 	. 
	jr c,le112h		;e0e0	38 30 	8 0 
	nop			;e0e2	00 	. 
	nop			;e0e3	00 	. 
	nop			;e0e4	00 	. 
	nop			;e0e5	00 	. 
	nop			;e0e6	00 	. 
	nop			;e0e7	00 	. 
	nop			;e0e8	00 	. 
	nop			;e0e9	00 	. 
	nop			;e0ea	00 	. 
	nop			;e0eb	00 	. 
	nop			;e0ec	00 	. 
	nop			;e0ed	00 	. 
	nop			;e0ee	00 	. 
le0efh:
	nop			;e0ef	00 	. 
	nop			;e0f0	00 	. 
	nop			;e0f1	00 	. 
	nop			;e0f2	00 	. 
	nop			;e0f3	00 	. 
	nop			;e0f4	00 	. 
	nop			;e0f5	00 	. 
	nop			;e0f6	00 	. 
	inc bc			;e0f7	03 	. 
	nop			;e0f8	00 	. 
	nop			;e0f9	00 	. 
	nop			;e0fa	00 	. 
	nop			;e0fb	00 	. 
	nop			;e0fc	00 	. 
	nop			;e0fd	00 	. 
	nop			;e0fe	00 	. 
le0ffh:
	inc bc			;e0ff	03 	. 
	rra			;e100	1f 	. 
	nop			;e101	00 	. 
	nop			;e102	00 	. 
	nop			;e103	00 	. 
	nop			;e104	00 	. 
	nop			;e105	00 	. 
	nop			;e106	00 	. 
	nop			;e107	00 	. 
	nop			;e108	00 	. 
	nop			;e109	00 	. 
	nop			;e10a	00 	. 
	nop			;e10b	00 	. 
	nop			;e10c	00 	. 
	nop			;e10d	00 	. 
	nop			;e10e	00 	. 
	nop			;e10f	00 	. 
	nop			;e110	00 	. 
	nop			;e111	00 	. 
le112h:
	nop			;e112	00 	. 
	nop			;e113	00 	. 
	nop			;e114	00 	. 
	nop			;e115	00 	. 
	nop			;e116	00 	. 
	nop			;e117	00 	. 
	nop			;e118	00 	. 
	nop			;e119	00 	. 
	nop			;e11a	00 	. 
	nop			;e11b	00 	. 
	nop			;e11c	00 	. 
	nop			;e11d	00 	. 
	nop			;e11e	00 	. 
	nop			;e11f	00 	. 
	nop			;e120	00 	. 
	nop			;e121	00 	. 
	nop			;e122	00 	. 
	jr le125h		;e123	18 00 	. . 
le125h:
	nop			;e125	00 	. 
	nop			;e126	00 	. 
	nop			;e127	00 	. 
	nop			;e128	00 	. 
	nop			;e129	00 	. 
	nop			;e12a	00 	. 
	nop			;e12b	00 	. 
	nop			;e12c	00 	. 
	nop			;e12d	00 	. 
	nop			;e12e	00 	. 
	nop			;e12f	00 	. 
	nop			;e130	00 	. 
	nop			;e131	00 	. 
	nop			;e132	00 	. 
	nop			;e133	00 	. 
	nop			;e134	00 	. 
	nop			;e135	00 	. 
	nop			;e136	00 	. 
	nop			;e137	00 	. 
	nop			;e138	00 	. 
	nop			;e139	00 	. 
	nop			;e13a	00 	. 
	nop			;e13b	00 	. 
	nop			;e13c	00 	. 
	nop			;e13d	00 	. 
	nop			;e13e	00 	. 
	nop			;e13f	00 	. 
	nop			;e140	00 	. 
	nop			;e141	00 	. 
	nop			;e142	00 	. 
	nop			;e143	00 	. 
	nop			;e144	00 	. 
	nop			;e145	00 	. 
	nop			;e146	00 	. 
	nop			;e147	00 	. 
	nop			;e148	00 	. 
	nop			;e149	00 	. 
	nop			;e14a	00 	. 
	nop			;e14b	00 	. 
	nop			;e14c	00 	. 
	nop			;e14d	00 	. 
	nop			;e14e	00 	. 
	nop			;e14f	00 	. 
	nop			;e150	00 	. 
	nop			;e151	00 	. 
	nop			;e152	00 	. 
	ld bc,00101h		;e153	01 01 01 	. . . 
	nop			;e156	00 	. 
	nop			;e157	00 	. 
	nop			;e158	00 	. 
	nop			;e159	00 	. 
	nop			;e15a	00 	. 
	nop			;e15b	00 	. 
	nop			;e15c	00 	. 
	nop			;e15d	00 	. 
	nop			;e15e	00 	. 
	inc bc			;e15f	03 	. 
	ex af,af'			;e160	08 	. 
	ccf			;e161	3f 	? 
	jr nz,le164h		;e162	20 00 	  . 
le164h:
	nop			;e164	00 	. 
	nop			;e165	00 	. 
	nop			;e166	00 	. 
	nop			;e167	00 	. 
	nop			;e168	00 	. 
	nop			;e169	00 	. 
	nop			;e16a	00 	. 
	nop			;e16b	00 	. 
	nop			;e16c	00 	. 
	nop			;e16d	00 	. 
	nop			;e16e	00 	. 
	nop			;e16f	00 	. 
	nop			;e170	00 	. 
	nop			;e171	00 	. 
	nop			;e172	00 	. 
	nop			;e173	00 	. 
	nop			;e174	00 	. 
	nop			;e175	00 	. 
	nop			;e176	00 	. 
	inc bc			;e177	03 	. 
	nop			;e178	00 	. 
	nop			;e179	00 	. 
	nop			;e17a	00 	. 
	nop			;e17b	00 	. 
	nop			;e17c	00 	. 
	nop			;e17d	00 	. 
	nop			;e17e	00 	. 
	inc bc			;e17f	03 	. 
	rlca			;e180	07 	. 
	nop			;e181	00 	. 
	nop			;e182	00 	. 
	nop			;e183	00 	. 
	nop			;e184	00 	. 
	nop			;e185	00 	. 
	nop			;e186	00 	. 
	nop			;e187	00 	. 
	nop			;e188	00 	. 
	nop			;e189	00 	. 
	nop			;e18a	00 	. 
	nop			;e18b	00 	. 
	nop			;e18c	00 	. 
	nop			;e18d	00 	. 
	nop			;e18e	00 	. 
	nop			;e18f	00 	. 
	nop			;e190	00 	. 
	nop			;e191	00 	. 
	nop			;e192	00 	. 
	nop			;e193	00 	. 
	nop			;e194	00 	. 
	nop			;e195	00 	. 
	nop			;e196	00 	. 
	nop			;e197	00 	. 
	nop			;e198	00 	. 
	nop			;e199	00 	. 
	nop			;e19a	00 	. 
	nop			;e19b	00 	. 
	nop			;e19c	00 	. 
	nop			;e19d	00 	. 
	nop			;e19e	00 	. 
	nop			;e19f	00 	. 
	nop			;e1a0	00 	. 
	ccf			;e1a1	3f 	? 
	ccf			;e1a2	3f 	? 
	ccf			;e1a3	3f 	? 
	nop			;e1a4	00 	. 
	nop			;e1a5	00 	. 
	nop			;e1a6	00 	. 
	nop			;e1a7	00 	. 
	nop			;e1a8	00 	. 
	nop			;e1a9	00 	. 
	nop			;e1aa	00 	. 
	nop			;e1ab	00 	. 
	nop			;e1ac	00 	. 
	nop			;e1ad	00 	. 
	nop			;e1ae	00 	. 
	nop			;e1af	00 	. 
	nop			;e1b0	00 	. 
	nop			;e1b1	00 	. 
	nop			;e1b2	00 	. 
	nop			;e1b3	00 	. 
	nop			;e1b4	00 	. 
	rlca			;e1b5	07 	. 
	nop			;e1b6	00 	. 
	nop			;e1b7	00 	. 
	nop			;e1b8	00 	. 
	nop			;e1b9	00 	. 
	nop			;e1ba	00 	. 
	nop			;e1bb	00 	. 
	nop			;e1bc	00 	. 
	nop			;e1bd	00 	. 
	nop			;e1be	00 	. 
	nop			;e1bf	00 	. 
	nop			;e1c0	00 	. 
	nop			;e1c1	00 	. 
	nop			;e1c2	00 	. 
	nop			;e1c3	00 	. 
	nop			;e1c4	00 	. 
	nop			;e1c5	00 	. 
	nop			;e1c6	00 	. 
	nop			;e1c7	00 	. 
	nop			;e1c8	00 	. 
	nop			;e1c9	00 	. 
	nop			;e1ca	00 	. 
	nop			;e1cb	00 	. 
	nop			;e1cc	00 	. 
	nop			;e1cd	00 	. 
	nop			;e1ce	00 	. 
	nop			;e1cf	00 	. 
	nop			;e1d0	00 	. 
	nop			;e1d1	00 	. 
	nop			;e1d2	00 	. 
	ld bc,00101h		;e1d3	01 01 01 	. . . 
	nop			;e1d6	00 	. 
	nop			;e1d7	00 	. 
	nop			;e1d8	00 	. 
	nop			;e1d9	00 	. 
	nop			;e1da	00 	. 
	nop			;e1db	00 	. 
	nop			;e1dc	00 	. 
	nop			;e1dd	00 	. 
	nop			;e1de	00 	. 
	inc bc			;e1df	03 	. 
	nop			;e1e0	00 	. 
	nop			;e1e1	00 	. 
	nop			;e1e2	00 	. 
	nop			;e1e3	00 	. 
	nop			;e1e4	00 	. 
	nop			;e1e5	00 	. 
	nop			;e1e6	00 	. 
	nop			;e1e7	00 	. 
	nop			;e1e8	00 	. 
	nop			;e1e9	00 	. 
	nop			;e1ea	00 	. 
	nop			;e1eb	00 	. 
	djnz le1eeh		;e1ec	10 00 	. . 
le1eeh:
	nop			;e1ee	00 	. 
	nop			;e1ef	00 	. 
	nop			;e1f0	00 	. 
	nop			;e1f1	00 	. 
	nop			;e1f2	00 	. 
	nop			;e1f3	00 	. 
	nop			;e1f4	00 	. 
	nop			;e1f5	00 	. 
	nop			;e1f6	00 	. 
	inc bc			;e1f7	03 	. 
	nop			;e1f8	00 	. 
	nop			;e1f9	00 	. 
	nop			;e1fa	00 	. 
	nop			;e1fb	00 	. 
	nop			;e1fc	00 	. 
	nop			;e1fd	00 	. 
	nop			;e1fe	00 	. 
	rlca			;e1ff	07 	. 
	inc bc			;e200	03 	. 
	nop			;e201	00 	. 
	nop			;e202	00 	. 
	nop			;e203	00 	. 
	nop			;e204	00 	. 
	nop			;e205	00 	. 
	nop			;e206	00 	. 
	nop			;e207	00 	. 
	nop			;e208	00 	. 
	nop			;e209	00 	. 
	nop			;e20a	00 	. 
	nop			;e20b	00 	. 
	nop			;e20c	00 	. 
	nop			;e20d	00 	. 
	nop			;e20e	00 	. 
	nop			;e20f	00 	. 
	nop			;e210	00 	. 
	nop			;e211	00 	. 
	nop			;e212	00 	. 
	nop			;e213	00 	. 
	nop			;e214	00 	. 
	nop			;e215	00 	. 
	nop			;e216	00 	. 
	nop			;e217	00 	. 
	nop			;e218	00 	. 
	nop			;e219	00 	. 
	nop			;e21a	00 	. 
	nop			;e21b	00 	. 
	nop			;e21c	00 	. 
	nop			;e21d	00 	. 
	nop			;e21e	00 	. 
	nop			;e21f	00 	. 
	nop			;e220	00 	. 
	ccf			;e221	3f 	? 
	nop			;e222	00 	. 
	ccf			;e223	3f 	? 
	nop			;e224	00 	. 
	nop			;e225	00 	. 
	nop			;e226	00 	. 
	nop			;e227	00 	. 
	nop			;e228	00 	. 
	nop			;e229	00 	. 
	nop			;e22a	00 	. 
	nop			;e22b	00 	. 
	nop			;e22c	00 	. 
	nop			;e22d	00 	. 
	nop			;e22e	00 	. 
	nop			;e22f	00 	. 
	nop			;e230	00 	. 
	nop			;e231	00 	. 
	nop			;e232	00 	. 
	nop			;e233	00 	. 
	nop			;e234	00 	. 
	nop			;e235	00 	. 
	nop			;e236	00 	. 
	nop			;e237	00 	. 
	nop			;e238	00 	. 
	nop			;e239	00 	. 
	nop			;e23a	00 	. 
	nop			;e23b	00 	. 
	nop			;e23c	00 	. 
	nop			;e23d	00 	. 
	nop			;e23e	00 	. 
	nop			;e23f	00 	. 
	nop			;e240	00 	. 
	nop			;e241	00 	. 
	nop			;e242	00 	. 
	nop			;e243	00 	. 
	nop			;e244	00 	. 
	nop			;e245	00 	. 
	nop			;e246	00 	. 
	nop			;e247	00 	. 
	nop			;e248	00 	. 
	nop			;e249	00 	. 
	nop			;e24a	00 	. 
	nop			;e24b	00 	. 
	nop			;e24c	00 	. 
	nop			;e24d	00 	. 
	nop			;e24e	00 	. 
	nop			;e24f	00 	. 
	nop			;e250	00 	. 
	nop			;e251	00 	. 
	nop			;e252	00 	. 
	ld bc,00101h		;e253	01 01 01 	. . . 
	nop			;e256	00 	. 
	nop			;e257	00 	. 
	nop			;e258	00 	. 
	nop			;e259	00 	. 
	nop			;e25a	00 	. 
	nop			;e25b	00 	. 
	nop			;e25c	00 	. 
	nop			;e25d	00 	. 
	nop			;e25e	00 	. 
	inc bc			;e25f	03 	. 
	nop			;e260	00 	. 
	nop			;e261	00 	. 
	nop			;e262	00 	. 
	nop			;e263	00 	. 
	nop			;e264	00 	. 
	nop			;e265	00 	. 
	nop			;e266	00 	. 
	nop			;e267	00 	. 
	nop			;e268	00 	. 
	nop			;e269	00 	. 
	nop			;e26a	00 	. 
	djnz le2ach		;e26b	10 3f 	. ? 
	djnz le26fh		;e26d	10 00 	. . 
le26fh:
	nop			;e26f	00 	. 
	nop			;e270	00 	. 
	nop			;e271	00 	. 
	nop			;e272	00 	. 
	nop			;e273	00 	. 
	nop			;e274	00 	. 
	nop			;e275	00 	. 
	nop			;e276	00 	. 
	inc bc			;e277	03 	. 
	nop			;e278	00 	. 
	nop			;e279	00 	. 
	nop			;e27a	00 	. 
	nop			;e27b	00 	. 
	nop			;e27c	00 	. 
	nop			;e27d	00 	. 
	nop			;e27e	00 	. 
	rra			;e27f	1f 	. 
	inc bc			;e280	03 	. 
	nop			;e281	00 	. 
	nop			;e282	00 	. 
	nop			;e283	00 	. 
	nop			;e284	00 	. 
	nop			;e285	00 	. 
	nop			;e286	00 	. 
	nop			;e287	00 	. 
	nop			;e288	00 	. 
	nop			;e289	00 	. 
	nop			;e28a	00 	. 
	nop			;e28b	00 	. 
	nop			;e28c	00 	. 
	nop			;e28d	00 	. 
	nop			;e28e	00 	. 
	nop			;e28f	00 	. 
	nop			;e290	00 	. 
	nop			;e291	00 	. 
	nop			;e292	00 	. 
	nop			;e293	00 	. 
	nop			;e294	00 	. 
	nop			;e295	00 	. 
	nop			;e296	00 	. 
	nop			;e297	00 	. 
	nop			;e298	00 	. 
	nop			;e299	00 	. 
	nop			;e29a	00 	. 
	nop			;e29b	00 	. 
	nop			;e29c	00 	. 
	nop			;e29d	00 	. 
	nop			;e29e	00 	. 
	nop			;e29f	00 	. 
	nop			;e2a0	00 	. 
	ccf			;e2a1	3f 	? 
	ld a,03fh		;e2a2	3e 3f 	> ? 
	nop			;e2a4	00 	. 
	nop			;e2a5	00 	. 
	nop			;e2a6	00 	. 
	nop			;e2a7	00 	. 
	nop			;e2a8	00 	. 
	nop			;e2a9	00 	. 
	nop			;e2aa	00 	. 
	nop			;e2ab	00 	. 
le2ach:
	nop			;e2ac	00 	. 
	nop			;e2ad	00 	. 
	nop			;e2ae	00 	. 
	nop			;e2af	00 	. 
	nop			;e2b0	00 	. 
	nop			;e2b1	00 	. 
	nop			;e2b2	00 	. 
	nop			;e2b3	00 	. 
	nop			;e2b4	00 	. 
	rlca			;e2b5	07 	. 
	nop			;e2b6	00 	. 
	nop			;e2b7	00 	. 
	nop			;e2b8	00 	. 
	nop			;e2b9	00 	. 
	nop			;e2ba	00 	. 
	nop			;e2bb	00 	. 
	nop			;e2bc	00 	. 
	nop			;e2bd	00 	. 
	nop			;e2be	00 	. 
	nop			;e2bf	00 	. 
	nop			;e2c0	00 	. 
	nop			;e2c1	00 	. 
	nop			;e2c2	00 	. 
	nop			;e2c3	00 	. 
	nop			;e2c4	00 	. 
	nop			;e2c5	00 	. 
	nop			;e2c6	00 	. 
	nop			;e2c7	00 	. 
	nop			;e2c8	00 	. 
	nop			;e2c9	00 	. 
	nop			;e2ca	00 	. 
	nop			;e2cb	00 	. 
	nop			;e2cc	00 	. 
	nop			;e2cd	00 	. 
	nop			;e2ce	00 	. 
	nop			;e2cf	00 	. 
	nop			;e2d0	00 	. 
	nop			;e2d1	00 	. 
	nop			;e2d2	00 	. 
	nop			;e2d3	00 	. 
	nop			;e2d4	00 	. 
	nop			;e2d5	00 	. 
	nop			;e2d6	00 	. 
	nop			;e2d7	00 	. 
	nop			;e2d8	00 	. 
	nop			;e2d9	00 	. 
	nop			;e2da	00 	. 
	nop			;e2db	00 	. 
	nop			;e2dc	00 	. 
	nop			;e2dd	00 	. 
	nop			;e2de	00 	. 
	inc bc			;e2df	03 	. 
	nop			;e2e0	00 	. 
	nop			;e2e1	00 	. 
	nop			;e2e2	00 	. 
	nop			;e2e3	00 	. 
	nop			;e2e4	00 	. 
	nop			;e2e5	00 	. 
	nop			;e2e6	00 	. 
	nop			;e2e7	00 	. 
	nop			;e2e8	00 	. 
	nop			;e2e9	00 	. 
	nop			;e2ea	00 	. 
	nop			;e2eb	00 	. 
	djnz le2eeh		;e2ec	10 00 	. . 
le2eeh:
	nop			;e2ee	00 	. 
	nop			;e2ef	00 	. 
	nop			;e2f0	00 	. 
	nop			;e2f1	00 	. 
	nop			;e2f2	00 	. 
	nop			;e2f3	00 	. 
	nop			;e2f4	00 	. 
	nop			;e2f5	00 	. 
	nop			;e2f6	00 	. 
	inc bc			;e2f7	03 	. 
	nop			;e2f8	00 	. 
	nop			;e2f9	00 	. 
	nop			;e2fa	00 	. 
	nop			;e2fb	00 	. 
	nop			;e2fc	00 	. 
	nop			;e2fd	00 	. 
	nop			;e2fe	00 	. 
	dec sp			;e2ff	3b 	; 
	rlca			;e300	07 	. 
	nop			;e301	00 	. 
	nop			;e302	00 	. 
	nop			;e303	00 	. 
	nop			;e304	00 	. 
	nop			;e305	00 	. 
	nop			;e306	00 	. 
	nop			;e307	00 	. 
	nop			;e308	00 	. 
	nop			;e309	00 	. 
	nop			;e30a	00 	. 
	nop			;e30b	00 	. 
	nop			;e30c	00 	. 
	nop			;e30d	00 	. 
	nop			;e30e	00 	. 
	nop			;e30f	00 	. 
	nop			;e310	00 	. 
	nop			;e311	00 	. 
	nop			;e312	00 	. 
	nop			;e313	00 	. 
	nop			;e314	00 	. 
	nop			;e315	00 	. 
	nop			;e316	00 	. 
	nop			;e317	00 	. 
	nop			;e318	00 	. 
	nop			;e319	00 	. 
	nop			;e31a	00 	. 
	nop			;e31b	00 	. 
	nop			;e31c	00 	. 
	nop			;e31d	00 	. 
	nop			;e31e	00 	. 
	nop			;e31f	00 	. 
	nop			;e320	00 	. 
	nop			;e321	00 	. 
	nop			;e322	00 	. 
	nop			;e323	00 	. 
	nop			;e324	00 	. 
	nop			;e325	00 	. 
	nop			;e326	00 	. 
	nop			;e327	00 	. 
	nop			;e328	00 	. 
	nop			;e329	00 	. 
	nop			;e32a	00 	. 
	nop			;e32b	00 	. 
	nop			;e32c	00 	. 
	nop			;e32d	00 	. 
	nop			;e32e	00 	. 
	nop			;e32f	00 	. 
	nop			;e330	00 	. 
	nop			;e331	00 	. 
	nop			;e332	00 	. 
	nop			;e333	00 	. 
	nop			;e334	00 	. 
	nop			;e335	00 	. 
	nop			;e336	00 	. 
	nop			;e337	00 	. 
	nop			;e338	00 	. 
	nop			;e339	00 	. 
	nop			;e33a	00 	. 
	nop			;e33b	00 	. 
	nop			;e33c	00 	. 
	nop			;e33d	00 	. 
	nop			;e33e	00 	. 
	nop			;e33f	00 	. 
	nop			;e340	00 	. 
	nop			;e341	00 	. 
	nop			;e342	00 	. 
	nop			;e343	00 	. 
	nop			;e344	00 	. 
	nop			;e345	00 	. 
	nop			;e346	00 	. 
	nop			;e347	00 	. 
	nop			;e348	00 	. 
	nop			;e349	00 	. 
	nop			;e34a	00 	. 
	nop			;e34b	00 	. 
	nop			;e34c	00 	. 
	nop			;e34d	00 	. 
	nop			;e34e	00 	. 
	nop			;e34f	00 	. 
	nop			;e350	00 	. 
	nop			;e351	00 	. 
	nop			;e352	00 	. 
	nop			;e353	00 	. 
	nop			;e354	00 	. 
	nop			;e355	00 	. 
	nop			;e356	00 	. 
	nop			;e357	00 	. 
	nop			;e358	00 	. 
	nop			;e359	00 	. 
	nop			;e35a	00 	. 
	nop			;e35b	00 	. 
	nop			;e35c	00 	. 
	nop			;e35d	00 	. 
	nop			;e35e	00 	. 
	ld bc,00000h		;e35f	01 00 00 	. . . 
	nop			;e362	00 	. 
	nop			;e363	00 	. 
	nop			;e364	00 	. 
	nop			;e365	00 	. 
	nop			;e366	00 	. 
	nop			;e367	00 	. 
	nop			;e368	00 	. 
	nop			;e369	00 	. 
	nop			;e36a	00 	. 
	nop			;e36b	00 	. 
	nop			;e36c	00 	. 
	nop			;e36d	00 	. 
	nop			;e36e	00 	. 
	nop			;e36f	00 	. 
	nop			;e370	00 	. 
	nop			;e371	00 	. 
	nop			;e372	00 	. 
	nop			;e373	00 	. 
	nop			;e374	00 	. 
	nop			;e375	00 	. 
	nop			;e376	00 	. 
	inc bc			;e377	03 	. 
	nop			;e378	00 	. 
	nop			;e379	00 	. 
	nop			;e37a	00 	. 
	nop			;e37b	00 	. 
	nop			;e37c	00 	. 
	nop			;e37d	00 	. 
	nop			;e37e	00 	. 
	dec sp			;e37f	3b 	; 
	inc bc			;e380	03 	. 
	nop			;e381	00 	. 
	nop			;e382	00 	. 
	nop			;e383	00 	. 
	nop			;e384	00 	. 
	nop			;e385	00 	. 
	nop			;e386	00 	. 
	nop			;e387	00 	. 
	nop			;e388	00 	. 
	nop			;e389	00 	. 
	nop			;e38a	00 	. 
	nop			;e38b	00 	. 
	nop			;e38c	00 	. 
	nop			;e38d	00 	. 
	nop			;e38e	00 	. 
	nop			;e38f	00 	. 
	nop			;e390	00 	. 
	nop			;e391	00 	. 
	nop			;e392	00 	. 
	nop			;e393	00 	. 
	nop			;e394	00 	. 
	nop			;e395	00 	. 
	nop			;e396	00 	. 
	nop			;e397	00 	. 
	nop			;e398	00 	. 
	nop			;e399	00 	. 
	nop			;e39a	00 	. 
	nop			;e39b	00 	. 
	nop			;e39c	00 	. 
	nop			;e39d	00 	. 
	nop			;e39e	00 	. 
	nop			;e39f	00 	. 
	nop			;e3a0	00 	. 
	nop			;e3a1	00 	. 
	nop			;e3a2	00 	. 
	nop			;e3a3	00 	. 
	nop			;e3a4	00 	. 
	nop			;e3a5	00 	. 
	nop			;e3a6	00 	. 
	nop			;e3a7	00 	. 
	nop			;e3a8	00 	. 
	nop			;e3a9	00 	. 
	nop			;e3aa	00 	. 
	nop			;e3ab	00 	. 
	nop			;e3ac	00 	. 
	nop			;e3ad	00 	. 
	nop			;e3ae	00 	. 
	nop			;e3af	00 	. 
	nop			;e3b0	00 	. 
	nop			;e3b1	00 	. 
	nop			;e3b2	00 	. 
	nop			;e3b3	00 	. 
	nop			;e3b4	00 	. 
	rlca			;e3b5	07 	. 
	nop			;e3b6	00 	. 
	nop			;e3b7	00 	. 
	nop			;e3b8	00 	. 
	nop			;e3b9	00 	. 
	nop			;e3ba	00 	. 
	nop			;e3bb	00 	. 
	nop			;e3bc	00 	. 
	nop			;e3bd	00 	. 
	nop			;e3be	00 	. 
	nop			;e3bf	00 	. 
	nop			;e3c0	00 	. 
	nop			;e3c1	00 	. 
	nop			;e3c2	00 	. 
	nop			;e3c3	00 	. 
	nop			;e3c4	00 	. 
	nop			;e3c5	00 	. 
	nop			;e3c6	00 	. 
	nop			;e3c7	00 	. 
	nop			;e3c8	00 	. 
	nop			;e3c9	00 	. 
	nop			;e3ca	00 	. 
	nop			;e3cb	00 	. 
	nop			;e3cc	00 	. 
	nop			;e3cd	00 	. 
	nop			;e3ce	00 	. 
	nop			;e3cf	00 	. 
	nop			;e3d0	00 	. 
	nop			;e3d1	00 	. 
	nop			;e3d2	00 	. 
	nop			;e3d3	00 	. 
	nop			;e3d4	00 	. 
	nop			;e3d5	00 	. 
	nop			;e3d6	00 	. 
	nop			;e3d7	00 	. 
	nop			;e3d8	00 	. 
	nop			;e3d9	00 	. 
	nop			;e3da	00 	. 
	nop			;e3db	00 	. 
	nop			;e3dc	00 	. 
	nop			;e3dd	00 	. 
	nop			;e3de	00 	. 
	inc bc			;e3df	03 	. 
	nop			;e3e0	00 	. 
	nop			;e3e1	00 	. 
	nop			;e3e2	00 	. 
	nop			;e3e3	00 	. 
	nop			;e3e4	00 	. 
	nop			;e3e5	00 	. 
	nop			;e3e6	00 	. 
	nop			;e3e7	00 	. 
	nop			;e3e8	00 	. 
	nop			;e3e9	00 	. 
	nop			;e3ea	00 	. 
	nop			;e3eb	00 	. 
	nop			;e3ec	00 	. 
	nop			;e3ed	00 	. 
	nop			;e3ee	00 	. 
	nop			;e3ef	00 	. 
	nop			;e3f0	00 	. 
	nop			;e3f1	00 	. 
	nop			;e3f2	00 	. 
	nop			;e3f3	00 	. 
	nop			;e3f4	00 	. 
	nop			;e3f5	00 	. 
	nop			;e3f6	00 	. 
	inc bc			;e3f7	03 	. 
	nop			;e3f8	00 	. 
	nop			;e3f9	00 	. 
	nop			;e3fa	00 	. 
	nop			;e3fb	00 	. 
	nop			;e3fc	00 	. 
	nop			;e3fd	00 	. 
	nop			;e3fe	00 	. 
	rra			;e3ff	1f 	. 
	inc bc			;e400	03 	. 
	nop			;e401	00 	. 
	nop			;e402	00 	. 
	nop			;e403	00 	. 
	nop			;e404	00 	. 
	nop			;e405	00 	. 
	nop			;e406	00 	. 
	nop			;e407	00 	. 
	nop			;e408	00 	. 
	nop			;e409	00 	. 
	nop			;e40a	00 	. 
	nop			;e40b	00 	. 
	nop			;e40c	00 	. 
	nop			;e40d	00 	. 
	nop			;e40e	00 	. 
	nop			;e40f	00 	. 
	nop			;e410	00 	. 
	nop			;e411	00 	. 
	nop			;e412	00 	. 
	nop			;e413	00 	. 
	nop			;e414	00 	. 
	nop			;e415	00 	. 
	nop			;e416	00 	. 
	nop			;e417	00 	. 
	nop			;e418	00 	. 
	nop			;e419	00 	. 
	nop			;e41a	00 	. 
	nop			;e41b	00 	. 
	nop			;e41c	00 	. 
	nop			;e41d	00 	. 
	nop			;e41e	00 	. 
	nop			;e41f	00 	. 
	nop			;e420	00 	. 
	nop			;e421	00 	. 
	nop			;e422	00 	. 
	nop			;e423	00 	. 
	nop			;e424	00 	. 
	nop			;e425	00 	. 
	nop			;e426	00 	. 
	nop			;e427	00 	. 
	nop			;e428	00 	. 
	nop			;e429	00 	. 
	nop			;e42a	00 	. 
	nop			;e42b	00 	. 
	nop			;e42c	00 	. 
	nop			;e42d	00 	. 
	nop			;e42e	00 	. 
	nop			;e42f	00 	. 
	nop			;e430	00 	. 
	nop			;e431	00 	. 
	nop			;e432	00 	. 
	nop			;e433	00 	. 
	nop			;e434	00 	. 
	nop			;e435	00 	. 
	nop			;e436	00 	. 
	nop			;e437	00 	. 
	nop			;e438	00 	. 
	nop			;e439	00 	. 
	nop			;e43a	00 	. 
	nop			;e43b	00 	. 
	nop			;e43c	00 	. 
	nop			;e43d	00 	. 
	nop			;e43e	00 	. 
	nop			;e43f	00 	. 
	nop			;e440	00 	. 
	nop			;e441	00 	. 
	nop			;e442	00 	. 
	nop			;e443	00 	. 
	nop			;e444	00 	. 
	nop			;e445	00 	. 
	nop			;e446	00 	. 
	nop			;e447	00 	. 
	nop			;e448	00 	. 
	nop			;e449	00 	. 
	nop			;e44a	00 	. 
	nop			;e44b	00 	. 
	nop			;e44c	00 	. 
	nop			;e44d	00 	. 
	nop			;e44e	00 	. 
	nop			;e44f	00 	. 
	nop			;e450	00 	. 
	nop			;e451	00 	. 
	nop			;e452	00 	. 
	nop			;e453	00 	. 
	nop			;e454	00 	. 
	nop			;e455	00 	. 
	nop			;e456	00 	. 
	nop			;e457	00 	. 
	nop			;e458	00 	. 
	nop			;e459	00 	. 
	nop			;e45a	00 	. 
	nop			;e45b	00 	. 
	nop			;e45c	00 	. 
	nop			;e45d	00 	. 
	nop			;e45e	00 	. 
	inc bc			;e45f	03 	. 
	inc bc			;e460	03 	. 
	inc bc			;e461	03 	. 
	inc bc			;e462	03 	. 
	inc bc			;e463	03 	. 
	nop			;e464	00 	. 
	inc bc			;e465	03 	. 
	inc bc			;e466	03 	. 
	inc bc			;e467	03 	. 
	inc bc			;e468	03 	. 
	inc bc			;e469	03 	. 
	inc bc			;e46a	03 	. 
	inc bc			;e46b	03 	. 
	inc bc			;e46c	03 	. 
	inc bc			;e46d	03 	. 
	inc bc			;e46e	03 	. 
	nop			;e46f	00 	. 
	inc bc			;e470	03 	. 
	inc bc			;e471	03 	. 
	inc bc			;e472	03 	. 
	inc bc			;e473	03 	. 
	inc bc			;e474	03 	. 
	inc bc			;e475	03 	. 
	inc bc			;e476	03 	. 
	rlca			;e477	07 	. 
	nop			;e478	00 	. 
	nop			;e479	00 	. 
	nop			;e47a	00 	. 
	nop			;e47b	00 	. 
	nop			;e47c	00 	. 
	nop			;e47d	00 	. 
	nop			;e47e	00 	. 
	rlca			;e47f	07 	. 
	rlca			;e480	07 	. 
	inc bc			;e481	03 	. 
	inc bc			;e482	03 	. 
	rlca			;e483	07 	. 
	inc bc			;e484	03 	. 
	inc bc			;e485	03 	. 
	rlca			;e486	07 	. 
	inc bc			;e487	03 	. 
	inc bc			;e488	03 	. 
	rlca			;e489	07 	. 
	inc bc			;e48a	03 	. 
	inc bc			;e48b	03 	. 
	rlca			;e48c	07 	. 
	inc bc			;e48d	03 	. 
	inc bc			;e48e	03 	. 
le48fh:
	rlca			;e48f	07 	. 
	inc bc			;e490	03 	. 
	inc bc			;e491	03 	. 
	rlca			;e492	07 	. 
	rra			;e493	1f 	. 
	rrca			;e494	0f 	. 
	nop			;e495	00 	. 
	nop			;e496	00 	. 
	nop			;e497	00 	. 
	nop			;e498	00 	. 
	nop			;e499	00 	. 
	nop			;e49a	00 	. 
	nop			;e49b	00 	. 
	nop			;e49c	00 	. 
	nop			;e49d	00 	. 
	nop			;e49e	00 	. 
	nop			;e49f	00 	. 
	nop			;e4a0	00 	. 
	nop			;e4a1	00 	. 
	nop			;e4a2	00 	. 
	nop			;e4a3	00 	. 
	nop			;e4a4	00 	. 
	nop			;e4a5	00 	. 
	nop			;e4a6	00 	. 
	nop			;e4a7	00 	. 
	nop			;e4a8	00 	. 
	nop			;e4a9	00 	. 
	nop			;e4aa	00 	. 
	nop			;e4ab	00 	. 
	nop			;e4ac	00 	. 
	nop			;e4ad	00 	. 
	nop			;e4ae	00 	. 
	nop			;e4af	00 	. 
	nop			;e4b0	00 	. 
	nop			;e4b1	00 	. 
	nop			;e4b2	00 	. 
	rlca			;e4b3	07 	. 
	inc b			;e4b4	04 	. 
	inc b			;e4b5	04 	. 
	inc b			;e4b6	04 	. 
	rlca			;e4b7	07 	. 
	nop			;e4b8	00 	. 
	nop			;e4b9	00 	. 
	nop			;e4ba	00 	. 
	nop			;e4bb	00 	. 
	nop			;e4bc	00 	. 
	nop			;e4bd	00 	. 
	nop			;e4be	00 	. 
	nop			;e4bf	00 	. 
	nop			;e4c0	00 	. 
	nop			;e4c1	00 	. 
	nop			;e4c2	00 	. 
	nop			;e4c3	00 	. 
	nop			;e4c4	00 	. 
	nop			;e4c5	00 	. 
	nop			;e4c6	00 	. 
	nop			;e4c7	00 	. 
	nop			;e4c8	00 	. 
	nop			;e4c9	00 	. 
	nop			;e4ca	00 	. 
	nop			;e4cb	00 	. 
	nop			;e4cc	00 	. 
	nop			;e4cd	00 	. 
	nop			;e4ce	00 	. 
	nop			;e4cf	00 	. 
	nop			;e4d0	00 	. 
	nop			;e4d1	00 	. 
	nop			;e4d2	00 	. 
	nop			;e4d3	00 	. 
	nop			;e4d4	00 	. 
	nop			;e4d5	00 	. 
	nop			;e4d6	00 	. 
	nop			;e4d7	00 	. 
	nop			;e4d8	00 	. 
	nop			;e4d9	00 	. 
	nop			;e4da	00 	. 
	nop			;e4db	00 	. 
	nop			;e4dc	00 	. 
	nop			;e4dd	00 	. 
	nop			;e4de	00 	. 
	nop			;e4df	00 	. 
	nop			;e4e0	00 	. 
	nop			;e4e1	00 	. 
	nop			;e4e2	00 	. 
	nop			;e4e3	00 	. 
	nop			;e4e4	00 	. 
	nop			;e4e5	00 	. 
	nop			;e4e6	00 	. 
	nop			;e4e7	00 	. 
	nop			;e4e8	00 	. 
	nop			;e4e9	00 	. 
	nop			;e4ea	00 	. 
	nop			;e4eb	00 	. 
	nop			;e4ec	00 	. 
	nop			;e4ed	00 	. 
	nop			;e4ee	00 	. 
	nop			;e4ef	00 	. 
	nop			;e4f0	00 	. 
	nop			;e4f1	00 	. 
	nop			;e4f2	00 	. 
	nop			;e4f3	00 	. 
	nop			;e4f4	00 	. 
	nop			;e4f5	00 	. 
	nop			;e4f6	00 	. 
	nop			;e4f7	00 	. 
	nop			;e4f8	00 	. 
	nop			;e4f9	00 	. 
	nop			;e4fa	00 	. 
	nop			;e4fb	00 	. 
	nop			;e4fc	00 	. 
	nop			;e4fd	00 	. 
	nop			;e4fe	00 	. 
	inc bc			;e4ff	03 	. 
	inc bc			;e500	03 	. 
	nop			;e501	00 	. 
	nop			;e502	00 	. 
	nop			;e503	00 	. 
	nop			;e504	00 	. 
	nop			;e505	00 	. 
	nop			;e506	00 	. 
	nop			;e507	00 	. 
	nop			;e508	00 	. 
	nop			;e509	00 	. 
	nop			;e50a	00 	. 
	nop			;e50b	00 	. 
	nop			;e50c	00 	. 
	nop			;e50d	00 	. 
	nop			;e50e	00 	. 
	nop			;e50f	00 	. 
	nop			;e510	00 	. 
	nop			;e511	00 	. 
	nop			;e512	00 	. 
	nop			;e513	00 	. 
	nop			;e514	00 	. 
	nop			;e515	00 	. 
	nop			;e516	00 	. 
	nop			;e517	00 	. 
	nop			;e518	00 	. 
	nop			;e519	00 	. 
	nop			;e51a	00 	. 
	nop			;e51b	00 	. 
	nop			;e51c	00 	. 
	nop			;e51d	00 	. 
	nop			;e51e	00 	. 
	nop			;e51f	00 	. 
	nop			;e520	00 	. 
	nop			;e521	00 	. 
	nop			;e522	00 	. 
	nop			;e523	00 	. 
	nop			;e524	00 	. 
	nop			;e525	00 	. 
	nop			;e526	00 	. 
	nop			;e527	00 	. 
	nop			;e528	00 	. 
	nop			;e529	00 	. 
	nop			;e52a	00 	. 
	nop			;e52b	00 	. 
	nop			;e52c	00 	. 
	nop			;e52d	00 	. 
	nop			;e52e	00 	. 
	nop			;e52f	00 	. 
	nop			;e530	00 	. 
	nop			;e531	00 	. 
	nop			;e532	00 	. 
	inc b			;e533	04 	. 
	inc b			;e534	04 	. 
	inc b			;e535	04 	. 
	nop			;e536	00 	. 
	inc b			;e537	04 	. 
	inc b			;e538	04 	. 
	inc b			;e539	04 	. 
	rlca			;e53a	07 	. 
	rlca			;e53b	07 	. 
	rlca			;e53c	07 	. 
	nop			;e53d	00 	. 
	rlca			;e53e	07 	. 
	rlca			;e53f	07 	. 
	inc b			;e540	04 	. 
	inc b			;e541	04 	. 
	nop			;e542	00 	. 
	inc b			;e543	04 	. 
	inc b			;e544	04 	. 
	rlca			;e545	07 	. 
	inc bc			;e546	03 	. 
	inc bc			;e547	03 	. 
	inc bc			;e548	03 	. 
	nop			;e549	00 	. 
	nop			;e54a	00 	. 
	nop			;e54b	00 	. 
	nop			;e54c	00 	. 
	nop			;e54d	00 	. 
	nop			;e54e	00 	. 
	nop			;e54f	00 	. 
	nop			;e550	00 	. 
	nop			;e551	00 	. 
	nop			;e552	00 	. 
	nop			;e553	00 	. 
	nop			;e554	00 	. 
	nop			;e555	00 	. 
	nop			;e556	00 	. 
	nop			;e557	00 	. 
	nop			;e558	00 	. 
	nop			;e559	00 	. 
	nop			;e55a	00 	. 
	nop			;e55b	00 	. 
	nop			;e55c	00 	. 
	nop			;e55d	00 	. 
	nop			;e55e	00 	. 
	nop			;e55f	00 	. 
	nop			;e560	00 	. 
	nop			;e561	00 	. 
	nop			;e562	00 	. 
	nop			;e563	00 	. 
	nop			;e564	00 	. 
	nop			;e565	00 	. 
	nop			;e566	00 	. 
	nop			;e567	00 	. 
	nop			;e568	00 	. 
	nop			;e569	00 	. 
	nop			;e56a	00 	. 
	nop			;e56b	00 	. 
	nop			;e56c	00 	. 
	nop			;e56d	00 	. 
	nop			;e56e	00 	. 
	nop			;e56f	00 	. 
	nop			;e570	00 	. 
	nop			;e571	00 	. 
	nop			;e572	00 	. 
	nop			;e573	00 	. 
	nop			;e574	00 	. 
	nop			;e575	00 	. 
	nop			;e576	00 	. 
	nop			;e577	00 	. 
	nop			;e578	00 	. 
	nop			;e579	00 	. 
	nop			;e57a	00 	. 
	nop			;e57b	00 	. 
	nop			;e57c	00 	. 
	nop			;e57d	00 	. 
	nop			;e57e	00 	. 
	inc bc			;e57f	03 	. 
	inc bc			;e580	03 	. 
	nop			;e581	00 	. 
	nop			;e582	00 	. 
	nop			;e583	00 	. 
	nop			;e584	00 	. 
	nop			;e585	00 	. 
	nop			;e586	00 	. 
	nop			;e587	00 	. 
	nop			;e588	00 	. 
	nop			;e589	00 	. 
	nop			;e58a	00 	. 
	nop			;e58b	00 	. 
	nop			;e58c	00 	. 
	nop			;e58d	00 	. 
	nop			;e58e	00 	. 
	nop			;e58f	00 	. 
	nop			;e590	00 	. 
	nop			;e591	00 	. 
	nop			;e592	00 	. 
	nop			;e593	00 	. 
	nop			;e594	00 	. 
	nop			;e595	00 	. 
	nop			;e596	00 	. 
	nop			;e597	00 	. 
	nop			;e598	00 	. 
	nop			;e599	00 	. 
	nop			;e59a	00 	. 
	nop			;e59b	00 	. 
	nop			;e59c	00 	. 
	nop			;e59d	00 	. 
	nop			;e59e	00 	. 
	nop			;e59f	00 	. 
	nop			;e5a0	00 	. 
	nop			;e5a1	00 	. 
	nop			;e5a2	00 	. 
	nop			;e5a3	00 	. 
	nop			;e5a4	00 	. 
	nop			;e5a5	00 	. 
	nop			;e5a6	00 	. 
	nop			;e5a7	00 	. 
	nop			;e5a8	00 	. 
	nop			;e5a9	00 	. 
	nop			;e5aa	00 	. 
	nop			;e5ab	00 	. 
	nop			;e5ac	00 	. 
	nop			;e5ad	00 	. 
	nop			;e5ae	00 	. 
	nop			;e5af	00 	. 
	nop			;e5b0	00 	. 
	nop			;e5b1	00 	. 
	nop			;e5b2	00 	. 
	inc b			;e5b3	04 	. 
	nop			;e5b4	00 	. 
	inc b			;e5b5	04 	. 
	inc b			;e5b6	04 	. 
	inc b			;e5b7	04 	. 
	nop			;e5b8	00 	. 
	nop			;e5b9	00 	. 
	nop			;e5ba	00 	. 
	nop			;e5bb	00 	. 
	nop			;e5bc	00 	. 
	nop			;e5bd	00 	. 
	nop			;e5be	00 	. 
	nop			;e5bf	00 	. 
	nop			;e5c0	00 	. 
	nop			;e5c1	00 	. 
	nop			;e5c2	00 	. 
	nop			;e5c3	00 	. 
	nop			;e5c4	00 	. 
	nop			;e5c5	00 	. 
	nop			;e5c6	00 	. 
	nop			;e5c7	00 	. 
	nop			;e5c8	00 	. 
	nop			;e5c9	00 	. 
	nop			;e5ca	00 	. 
	nop			;e5cb	00 	. 
	nop			;e5cc	00 	. 
	nop			;e5cd	00 	. 
	nop			;e5ce	00 	. 
	nop			;e5cf	00 	. 
	nop			;e5d0	00 	. 
	nop			;e5d1	00 	. 
	nop			;e5d2	00 	. 
	nop			;e5d3	00 	. 
	nop			;e5d4	00 	. 
	nop			;e5d5	00 	. 
	nop			;e5d6	00 	. 
	nop			;e5d7	00 	. 
	nop			;e5d8	00 	. 
	nop			;e5d9	00 	. 
	nop			;e5da	00 	. 
	nop			;e5db	00 	. 
	nop			;e5dc	00 	. 
	nop			;e5dd	00 	. 
	nop			;e5de	00 	. 
	nop			;e5df	00 	. 
	nop			;e5e0	00 	. 
	nop			;e5e1	00 	. 
	nop			;e5e2	00 	. 
	nop			;e5e3	00 	. 
	nop			;e5e4	00 	. 
	nop			;e5e5	00 	. 
	nop			;e5e6	00 	. 
	nop			;e5e7	00 	. 
	nop			;e5e8	00 	. 
	nop			;e5e9	00 	. 
	nop			;e5ea	00 	. 
	nop			;e5eb	00 	. 
	nop			;e5ec	00 	. 
	nop			;e5ed	00 	. 
	nop			;e5ee	00 	. 
	nop			;e5ef	00 	. 
	nop			;e5f0	00 	. 
	nop			;e5f1	00 	. 
	nop			;e5f2	00 	. 
	nop			;e5f3	00 	. 
	nop			;e5f4	00 	. 
	nop			;e5f5	00 	. 
	nop			;e5f6	00 	. 
	nop			;e5f7	00 	. 
	nop			;e5f8	00 	. 
	nop			;e5f9	00 	. 
	nop			;e5fa	00 	. 
	nop			;e5fb	00 	. 
	nop			;e5fc	00 	. 
	nop			;e5fd	00 	. 
	nop			;e5fe	00 	. 
	rlca			;e5ff	07 	. 
	rlca			;e600	07 	. 
	nop			;e601	00 	. 
	nop			;e602	00 	. 
	nop			;e603	00 	. 
	nop			;e604	00 	. 
	nop			;e605	00 	. 
	nop			;e606	00 	. 
	nop			;e607	00 	. 
	nop			;e608	00 	. 
	nop			;e609	00 	. 
	nop			;e60a	00 	. 
	nop			;e60b	00 	. 
	nop			;e60c	00 	. 
	nop			;e60d	00 	. 
	nop			;e60e	00 	. 
	nop			;e60f	00 	. 
	nop			;e610	00 	. 
	nop			;e611	00 	. 
	nop			;e612	00 	. 
	nop			;e613	00 	. 
	nop			;e614	00 	. 
	nop			;e615	00 	. 
	nop			;e616	00 	. 
	nop			;e617	00 	. 
	nop			;e618	00 	. 
	nop			;e619	00 	. 
	nop			;e61a	00 	. 
	nop			;e61b	00 	. 
	nop			;e61c	00 	. 
	nop			;e61d	00 	. 
	nop			;e61e	00 	. 
	nop			;e61f	00 	. 
	nop			;e620	00 	. 
	nop			;e621	00 	. 
	nop			;e622	00 	. 
	nop			;e623	00 	. 
	nop			;e624	00 	. 
	nop			;e625	00 	. 
	nop			;e626	00 	. 
	nop			;e627	00 	. 
	nop			;e628	00 	. 
	nop			;e629	00 	. 
	nop			;e62a	00 	. 
	nop			;e62b	00 	. 
	nop			;e62c	00 	. 
	nop			;e62d	00 	. 
	nop			;e62e	00 	. 
	nop			;e62f	00 	. 
	nop			;e630	00 	. 
	nop			;e631	00 	. 
	nop			;e632	00 	. 
	inc b			;e633	04 	. 
	inc b			;e634	04 	. 
	inc b			;e635	04 	. 
	nop			;e636	00 	. 
	inc b			;e637	04 	. 
	nop			;e638	00 	. 
	nop			;e639	00 	. 
	nop			;e63a	00 	. 
	nop			;e63b	00 	. 
	nop			;e63c	00 	. 
	nop			;e63d	00 	. 
	nop			;e63e	00 	. 
	nop			;e63f	00 	. 
	nop			;e640	00 	. 
	nop			;e641	00 	. 
	nop			;e642	00 	. 
	nop			;e643	00 	. 
	nop			;e644	00 	. 
	nop			;e645	00 	. 
	nop			;e646	00 	. 
	nop			;e647	00 	. 
	nop			;e648	00 	. 
	nop			;e649	00 	. 
	nop			;e64a	00 	. 
	nop			;e64b	00 	. 
	nop			;e64c	00 	. 
	nop			;e64d	00 	. 
	nop			;e64e	00 	. 
	nop			;e64f	00 	. 
	nop			;e650	00 	. 
	nop			;e651	00 	. 
	nop			;e652	00 	. 
	nop			;e653	00 	. 
	nop			;e654	00 	. 
	nop			;e655	00 	. 
	nop			;e656	00 	. 
	nop			;e657	00 	. 
	nop			;e658	00 	. 
	nop			;e659	00 	. 
	nop			;e65a	00 	. 
	nop			;e65b	00 	. 
	nop			;e65c	00 	. 
	nop			;e65d	00 	. 
	nop			;e65e	00 	. 
	nop			;e65f	00 	. 
	nop			;e660	00 	. 
	nop			;e661	00 	. 
	nop			;e662	00 	. 
	nop			;e663	00 	. 
	nop			;e664	00 	. 
	nop			;e665	00 	. 
	nop			;e666	00 	. 
	nop			;e667	00 	. 
	nop			;e668	00 	. 
	nop			;e669	00 	. 
	nop			;e66a	00 	. 
	nop			;e66b	00 	. 
	nop			;e66c	00 	. 
	nop			;e66d	00 	. 
	nop			;e66e	00 	. 
	nop			;e66f	00 	. 
	nop			;e670	00 	. 
	nop			;e671	00 	. 
	nop			;e672	00 	. 
	nop			;e673	00 	. 
	nop			;e674	00 	. 
	nop			;e675	00 	. 
	nop			;e676	00 	. 
	nop			;e677	00 	. 
	nop			;e678	00 	. 
	nop			;e679	00 	. 
	nop			;e67a	00 	. 
	nop			;e67b	00 	. 
	nop			;e67c	00 	. 
	nop			;e67d	00 	. 
	nop			;e67e	00 	. 
	inc bc			;e67f	03 	. 
	inc bc			;e680	03 	. 
	nop			;e681	00 	. 
	nop			;e682	00 	. 
	nop			;e683	00 	. 
	nop			;e684	00 	. 
	nop			;e685	00 	. 
	nop			;e686	00 	. 
	nop			;e687	00 	. 
	nop			;e688	00 	. 
	nop			;e689	00 	. 
	nop			;e68a	00 	. 
	nop			;e68b	00 	. 
	nop			;e68c	00 	. 
	nop			;e68d	00 	. 
	nop			;e68e	00 	. 
	nop			;e68f	00 	. 
	nop			;e690	00 	. 
	nop			;e691	00 	. 
	nop			;e692	00 	. 
	nop			;e693	00 	. 
	nop			;e694	00 	. 
	nop			;e695	00 	. 
	nop			;e696	00 	. 
	nop			;e697	00 	. 
	nop			;e698	00 	. 
	nop			;e699	00 	. 
	nop			;e69a	00 	. 
	nop			;e69b	00 	. 
	nop			;e69c	00 	. 
	nop			;e69d	00 	. 
	nop			;e69e	00 	. 
	nop			;e69f	00 	. 
	nop			;e6a0	00 	. 
	nop			;e6a1	00 	. 
	nop			;e6a2	00 	. 
	nop			;e6a3	00 	. 
	nop			;e6a4	00 	. 
	nop			;e6a5	00 	. 
	nop			;e6a6	00 	. 
	nop			;e6a7	00 	. 
	nop			;e6a8	00 	. 
	nop			;e6a9	00 	. 
	nop			;e6aa	00 	. 
	nop			;e6ab	00 	. 
	nop			;e6ac	00 	. 
	nop			;e6ad	00 	. 
	nop			;e6ae	00 	. 
	nop			;e6af	00 	. 
	nop			;e6b0	00 	. 
	nop			;e6b1	00 	. 
	nop			;e6b2	00 	. 
	rlca			;e6b3	07 	. 
	inc b			;e6b4	04 	. 
	inc b			;e6b5	04 	. 
	inc b			;e6b6	04 	. 
	rlca			;e6b7	07 	. 
	nop			;e6b8	00 	. 
	nop			;e6b9	00 	. 
	nop			;e6ba	00 	. 
	nop			;e6bb	00 	. 
	nop			;e6bc	00 	. 
	nop			;e6bd	00 	. 
	nop			;e6be	00 	. 
	nop			;e6bf	00 	. 
	nop			;e6c0	00 	. 
	nop			;e6c1	00 	. 
	nop			;e6c2	00 	. 
	nop			;e6c3	00 	. 
	nop			;e6c4	00 	. 
	nop			;e6c5	00 	. 
	nop			;e6c6	00 	. 
	nop			;e6c7	00 	. 
	nop			;e6c8	00 	. 
	nop			;e6c9	00 	. 
	nop			;e6ca	00 	. 
	nop			;e6cb	00 	. 
	nop			;e6cc	00 	. 
	nop			;e6cd	00 	. 
	nop			;e6ce	00 	. 
	nop			;e6cf	00 	. 
	nop			;e6d0	00 	. 
	nop			;e6d1	00 	. 
	nop			;e6d2	00 	. 
	nop			;e6d3	00 	. 
	nop			;e6d4	00 	. 
	nop			;e6d5	00 	. 
	nop			;e6d6	00 	. 
	nop			;e6d7	00 	. 
	nop			;e6d8	00 	. 
	nop			;e6d9	00 	. 
	nop			;e6da	00 	. 
	nop			;e6db	00 	. 
	nop			;e6dc	00 	. 
	nop			;e6dd	00 	. 
	nop			;e6de	00 	. 
	nop			;e6df	00 	. 
	nop			;e6e0	00 	. 
	nop			;e6e1	00 	. 
	nop			;e6e2	00 	. 
	nop			;e6e3	00 	. 
	nop			;e6e4	00 	. 
	nop			;e6e5	00 	. 
	nop			;e6e6	00 	. 
	nop			;e6e7	00 	. 
	nop			;e6e8	00 	. 
	nop			;e6e9	00 	. 
	nop			;e6ea	00 	. 
	nop			;e6eb	00 	. 
	nop			;e6ec	00 	. 
	nop			;e6ed	00 	. 
	nop			;e6ee	00 	. 
	nop			;e6ef	00 	. 
	nop			;e6f0	00 	. 
	nop			;e6f1	00 	. 
	nop			;e6f2	00 	. 
	nop			;e6f3	00 	. 
	nop			;e6f4	00 	. 
	nop			;e6f5	00 	. 
	nop			;e6f6	00 	. 
	nop			;e6f7	00 	. 
	nop			;e6f8	00 	. 
	nop			;e6f9	00 	. 
	nop			;e6fa	00 	. 
	nop			;e6fb	00 	. 
	nop			;e6fc	00 	. 
	nop			;e6fd	00 	. 
	nop			;e6fe	00 	. 
	inc bc			;e6ff	03 	. 
	inc bc			;e700	03 	. 
	nop			;e701	00 	. 
	nop			;e702	00 	. 
	nop			;e703	00 	. 
	nop			;e704	00 	. 
	nop			;e705	00 	. 
	nop			;e706	00 	. 
	nop			;e707	00 	. 
	nop			;e708	00 	. 
	nop			;e709	00 	. 
	nop			;e70a	00 	. 
	nop			;e70b	00 	. 
	nop			;e70c	00 	. 
	nop			;e70d	00 	. 
	nop			;e70e	00 	. 
	nop			;e70f	00 	. 
	nop			;e710	00 	. 
	nop			;e711	00 	. 
	nop			;e712	00 	. 
	nop			;e713	00 	. 
	nop			;e714	00 	. 
	nop			;e715	00 	. 
	nop			;e716	00 	. 
	nop			;e717	00 	. 
	nop			;e718	00 	. 
	nop			;e719	00 	. 
	nop			;e71a	00 	. 
	nop			;e71b	00 	. 
	nop			;e71c	00 	. 
	nop			;e71d	00 	. 
	nop			;e71e	00 	. 
	nop			;e71f	00 	. 
	nop			;e720	00 	. 
	nop			;e721	00 	. 
	nop			;e722	00 	. 
	nop			;e723	00 	. 
	nop			;e724	00 	. 
	nop			;e725	00 	. 
	nop			;e726	00 	. 
	nop			;e727	00 	. 
	nop			;e728	00 	. 
	nop			;e729	00 	. 
	nop			;e72a	00 	. 
	nop			;e72b	00 	. 
	nop			;e72c	00 	. 
	nop			;e72d	00 	. 
	nop			;e72e	00 	. 
	nop			;e72f	00 	. 
	nop			;e730	00 	. 
	nop			;e731	00 	. 
	nop			;e732	00 	. 
	nop			;e733	00 	. 
	nop			;e734	00 	. 
	nop			;e735	00 	. 
	nop			;e736	00 	. 
	nop			;e737	00 	. 
	nop			;e738	00 	. 
	nop			;e739	00 	. 
	nop			;e73a	00 	. 
	nop			;e73b	00 	. 
	nop			;e73c	00 	. 
	nop			;e73d	00 	. 
	nop			;e73e	00 	. 
	nop			;e73f	00 	. 
	nop			;e740	00 	. 
	nop			;e741	00 	. 
	nop			;e742	00 	. 
	nop			;e743	00 	. 
	nop			;e744	00 	. 
	nop			;e745	00 	. 
	nop			;e746	00 	. 
	nop			;e747	00 	. 
	nop			;e748	00 	. 
	nop			;e749	00 	. 
	nop			;e74a	00 	. 
	nop			;e74b	00 	. 
	nop			;e74c	00 	. 
	nop			;e74d	00 	. 
	nop			;e74e	00 	. 
	nop			;e74f	00 	. 
	nop			;e750	00 	. 
	nop			;e751	00 	. 
	nop			;e752	00 	. 
	nop			;e753	00 	. 
	nop			;e754	00 	. 
	nop			;e755	00 	. 
	nop			;e756	00 	. 
	nop			;e757	00 	. 
	nop			;e758	00 	. 
	nop			;e759	00 	. 
	nop			;e75a	00 	. 
	nop			;e75b	00 	. 
	nop			;e75c	00 	. 
	nop			;e75d	00 	. 
	nop			;e75e	00 	. 
	nop			;e75f	00 	. 
	nop			;e760	00 	. 
	nop			;e761	00 	. 
	nop			;e762	00 	. 
	nop			;e763	00 	. 
	nop			;e764	00 	. 
	nop			;e765	00 	. 
	nop			;e766	00 	. 
	nop			;e767	00 	. 
	nop			;e768	00 	. 
	nop			;e769	00 	. 
	nop			;e76a	00 	. 
	nop			;e76b	00 	. 
	nop			;e76c	00 	. 
	nop			;e76d	00 	. 
	nop			;e76e	00 	. 
	nop			;e76f	00 	. 
	nop			;e770	00 	. 
	nop			;e771	00 	. 
	nop			;e772	00 	. 
	nop			;e773	00 	. 
	nop			;e774	00 	. 
	nop			;e775	00 	. 
	nop			;e776	00 	. 
	nop			;e777	00 	. 
	nop			;e778	00 	. 
	nop			;e779	00 	. 
	nop			;e77a	00 	. 
	nop			;e77b	00 	. 
	nop			;e77c	00 	. 
	nop			;e77d	00 	. 
	nop			;e77e	00 	. 
	rlca			;e77f	07 	. 
	rlca			;e780	07 	. 
	nop			;e781	00 	. 
	nop			;e782	00 	. 
	nop			;e783	00 	. 
	nop			;e784	00 	. 
	nop			;e785	00 	. 
	nop			;e786	00 	. 
	nop			;e787	00 	. 
	nop			;e788	00 	. 
	nop			;e789	00 	. 
	nop			;e78a	00 	. 
	nop			;e78b	00 	. 
	nop			;e78c	00 	. 
	nop			;e78d	00 	. 
	nop			;e78e	00 	. 
	nop			;e78f	00 	. 
	nop			;e790	00 	. 
	nop			;e791	00 	. 
	nop			;e792	00 	. 
	nop			;e793	00 	. 
	nop			;e794	00 	. 
	nop			;e795	00 	. 
	nop			;e796	00 	. 
	nop			;e797	00 	. 
	nop			;e798	00 	. 
	nop			;e799	00 	. 
	nop			;e79a	00 	. 
	nop			;e79b	00 	. 
	nop			;e79c	00 	. 
	nop			;e79d	00 	. 
	nop			;e79e	00 	. 
	nop			;e79f	00 	. 
	nop			;e7a0	00 	. 
	nop			;e7a1	00 	. 
	nop			;e7a2	00 	. 
	nop			;e7a3	00 	. 
	nop			;e7a4	00 	. 
	nop			;e7a5	00 	. 
	nop			;e7a6	00 	. 
	nop			;e7a7	00 	. 
	nop			;e7a8	00 	. 
	nop			;e7a9	00 	. 
	nop			;e7aa	00 	. 
	nop			;e7ab	00 	. 
	nop			;e7ac	00 	. 
	nop			;e7ad	00 	. 
	nop			;e7ae	00 	. 
	nop			;e7af	00 	. 
	nop			;e7b0	00 	. 
	nop			;e7b1	00 	. 
	nop			;e7b2	00 	. 
	nop			;e7b3	00 	. 
	nop			;e7b4	00 	. 
	nop			;e7b5	00 	. 
	nop			;e7b6	00 	. 
	nop			;e7b7	00 	. 
	nop			;e7b8	00 	. 
	nop			;e7b9	00 	. 
	nop			;e7ba	00 	. 
	nop			;e7bb	00 	. 
	nop			;e7bc	00 	. 
	nop			;e7bd	00 	. 
	nop			;e7be	00 	. 
	nop			;e7bf	00 	. 
	nop			;e7c0	00 	. 
	nop			;e7c1	00 	. 
	nop			;e7c2	00 	. 
	nop			;e7c3	00 	. 
	nop			;e7c4	00 	. 
	nop			;e7c5	00 	. 
	nop			;e7c6	00 	. 
	nop			;e7c7	00 	. 
	nop			;e7c8	00 	. 
	nop			;e7c9	00 	. 
	nop			;e7ca	00 	. 
	nop			;e7cb	00 	. 
	nop			;e7cc	00 	. 
	nop			;e7cd	00 	. 
	nop			;e7ce	00 	. 
	nop			;e7cf	00 	. 
	nop			;e7d0	00 	. 
	nop			;e7d1	00 	. 
	nop			;e7d2	00 	. 
	nop			;e7d3	00 	. 
	nop			;e7d4	00 	. 
	nop			;e7d5	00 	. 
	nop			;e7d6	00 	. 
	nop			;e7d7	00 	. 
	nop			;e7d8	00 	. 
	nop			;e7d9	00 	. 
	nop			;e7da	00 	. 
	nop			;e7db	00 	. 
	nop			;e7dc	00 	. 
	nop			;e7dd	00 	. 
	nop			;e7de	00 	. 
	nop			;e7df	00 	. 
	nop			;e7e0	00 	. 
	nop			;e7e1	00 	. 
	nop			;e7e2	00 	. 
	nop			;e7e3	00 	. 
	nop			;e7e4	00 	. 
	nop			;e7e5	00 	. 
	nop			;e7e6	00 	. 
	nop			;e7e7	00 	. 
	nop			;e7e8	00 	. 
	nop			;e7e9	00 	. 
	nop			;e7ea	00 	. 
	nop			;e7eb	00 	. 
	nop			;e7ec	00 	. 
	nop			;e7ed	00 	. 
	nop			;e7ee	00 	. 
	nop			;e7ef	00 	. 
	nop			;e7f0	00 	. 
	nop			;e7f1	00 	. 
	nop			;e7f2	00 	. 
	nop			;e7f3	00 	. 
	nop			;e7f4	00 	. 
	nop			;e7f5	00 	. 
	nop			;e7f6	00 	. 
	nop			;e7f7	00 	. 
	nop			;e7f8	00 	. 
	nop			;e7f9	00 	. 
	nop			;e7fa	00 	. 
	nop			;e7fb	00 	. 
	nop			;e7fc	00 	. 
	nop			;e7fd	00 	. 
	nop			;e7fe	00 	. 
	inc bc			;e7ff	03 	. 
	inc bc			;e800	03 	. 
	nop			;e801	00 	. 
	nop			;e802	00 	. 
	nop			;e803	00 	. 
	nop			;e804	00 	. 
	nop			;e805	00 	. 
	nop			;e806	00 	. 
	nop			;e807	00 	. 
	nop			;e808	00 	. 
	nop			;e809	00 	. 
	nop			;e80a	00 	. 
	nop			;e80b	00 	. 
	nop			;e80c	00 	. 
	nop			;e80d	00 	. 
	nop			;e80e	00 	. 
	nop			;e80f	00 	. 
	nop			;e810	00 	. 
	nop			;e811	00 	. 
	nop			;e812	00 	. 
	nop			;e813	00 	. 
	nop			;e814	00 	. 
	nop			;e815	00 	. 
	nop			;e816	00 	. 
	nop			;e817	00 	. 
	nop			;e818	00 	. 
	nop			;e819	00 	. 
	nop			;e81a	00 	. 
	nop			;e81b	00 	. 
	nop			;e81c	00 	. 
	nop			;e81d	00 	. 
	nop			;e81e	00 	. 
	nop			;e81f	00 	. 
	nop			;e820	00 	. 
	nop			;e821	00 	. 
	nop			;e822	00 	. 
	nop			;e823	00 	. 
	nop			;e824	00 	. 
	nop			;e825	00 	. 
	nop			;e826	00 	. 
	nop			;e827	00 	. 
	nop			;e828	00 	. 
	nop			;e829	00 	. 
	nop			;e82a	00 	. 
	nop			;e82b	00 	. 
	nop			;e82c	00 	. 
	nop			;e82d	00 	. 
	nop			;e82e	00 	. 
	nop			;e82f	00 	. 
	nop			;e830	00 	. 
	nop			;e831	00 	. 
	nop			;e832	00 	. 
	nop			;e833	00 	. 
	nop			;e834	00 	. 
	nop			;e835	00 	. 
	nop			;e836	00 	. 
	nop			;e837	00 	. 
	nop			;e838	00 	. 
	nop			;e839	00 	. 
	nop			;e83a	00 	. 
	nop			;e83b	00 	. 
	nop			;e83c	00 	. 
	nop			;e83d	00 	. 
	nop			;e83e	00 	. 
	nop			;e83f	00 	. 
	nop			;e840	00 	. 
	nop			;e841	00 	. 
	nop			;e842	00 	. 
	nop			;e843	00 	. 
	nop			;e844	00 	. 
	nop			;e845	00 	. 
	nop			;e846	00 	. 
	nop			;e847	00 	. 
	nop			;e848	00 	. 
	nop			;e849	00 	. 
	nop			;e84a	00 	. 
	nop			;e84b	00 	. 
	nop			;e84c	00 	. 
	nop			;e84d	00 	. 
	nop			;e84e	00 	. 
	nop			;e84f	00 	. 
	nop			;e850	00 	. 
	nop			;e851	00 	. 
	nop			;e852	00 	. 
	nop			;e853	00 	. 
	nop			;e854	00 	. 
	nop			;e855	00 	. 
	nop			;e856	00 	. 
	nop			;e857	00 	. 
	nop			;e858	00 	. 
	nop			;e859	00 	. 
	inc b			;e85a	04 	. 
	inc b			;e85b	04 	. 
	inc b			;e85c	04 	. 
	nop			;e85d	00 	. 
	nop			;e85e	00 	. 
	nop			;e85f	00 	. 
	nop			;e860	00 	. 
	nop			;e861	00 	. 
	nop			;e862	00 	. 
	nop			;e863	00 	. 
	nop			;e864	00 	. 
	nop			;e865	00 	. 
	ld (bc),a			;e866	02 	. 
	ld (bc),a			;e867	02 	. 
	nop			;e868	00 	. 
	nop			;e869	00 	. 
	nop			;e86a	00 	. 
	nop			;e86b	00 	. 
	nop			;e86c	00 	. 
	nop			;e86d	00 	. 
	nop			;e86e	00 	. 
	nop			;e86f	00 	. 
	nop			;e870	00 	. 
	nop			;e871	00 	. 
	nop			;e872	00 	. 
	nop			;e873	00 	. 
	nop			;e874	00 	. 
	nop			;e875	00 	. 
	nop			;e876	00 	. 
	nop			;e877	00 	. 
	nop			;e878	00 	. 
	nop			;e879	00 	. 
	nop			;e87a	00 	. 
	nop			;e87b	00 	. 
	nop			;e87c	00 	. 
	nop			;e87d	00 	. 
	nop			;e87e	00 	. 
	inc bc			;e87f	03 	. 
	inc bc			;e880	03 	. 
	nop			;e881	00 	. 
	nop			;e882	00 	. 
	nop			;e883	00 	. 
	nop			;e884	00 	. 
	nop			;e885	00 	. 
	nop			;e886	00 	. 
	nop			;e887	00 	. 
	nop			;e888	00 	. 
	nop			;e889	00 	. 
	nop			;e88a	00 	. 
	nop			;e88b	00 	. 
	nop			;e88c	00 	. 
	nop			;e88d	00 	. 
	nop			;e88e	00 	. 
	nop			;e88f	00 	. 
	nop			;e890	00 	. 
	nop			;e891	00 	. 
	nop			;e892	00 	. 
	nop			;e893	00 	. 
	nop			;e894	00 	. 
	nop			;e895	00 	. 
	nop			;e896	00 	. 
	nop			;e897	00 	. 
	nop			;e898	00 	. 
	nop			;e899	00 	. 
	nop			;e89a	00 	. 
	nop			;e89b	00 	. 
	nop			;e89c	00 	. 
	nop			;e89d	00 	. 
	nop			;e89e	00 	. 
	nop			;e89f	00 	. 
	nop			;e8a0	00 	. 
	nop			;e8a1	00 	. 
	nop			;e8a2	00 	. 
	nop			;e8a3	00 	. 
	nop			;e8a4	00 	. 
	nop			;e8a5	00 	. 
	nop			;e8a6	00 	. 
	nop			;e8a7	00 	. 
	nop			;e8a8	00 	. 
	nop			;e8a9	00 	. 
	nop			;e8aa	00 	. 
	nop			;e8ab	00 	. 
	nop			;e8ac	00 	. 
	nop			;e8ad	00 	. 
	nop			;e8ae	00 	. 
	nop			;e8af	00 	. 
	nop			;e8b0	00 	. 
	nop			;e8b1	00 	. 
	nop			;e8b2	00 	. 
	nop			;e8b3	00 	. 
	nop			;e8b4	00 	. 
	nop			;e8b5	00 	. 
	nop			;e8b6	00 	. 
	nop			;e8b7	00 	. 
	nop			;e8b8	00 	. 
	nop			;e8b9	00 	. 
	nop			;e8ba	00 	. 
	nop			;e8bb	00 	. 
	nop			;e8bc	00 	. 
	nop			;e8bd	00 	. 
	nop			;e8be	00 	. 
	nop			;e8bf	00 	. 
	nop			;e8c0	00 	. 
	nop			;e8c1	00 	. 
	nop			;e8c2	00 	. 
	nop			;e8c3	00 	. 
	nop			;e8c4	00 	. 
	nop			;e8c5	00 	. 
	nop			;e8c6	00 	. 
	nop			;e8c7	00 	. 
	nop			;e8c8	00 	. 
	nop			;e8c9	00 	. 
	nop			;e8ca	00 	. 
	nop			;e8cb	00 	. 
	nop			;e8cc	00 	. 
	nop			;e8cd	00 	. 
	nop			;e8ce	00 	. 
	nop			;e8cf	00 	. 
	nop			;e8d0	00 	. 
	nop			;e8d1	00 	. 
	nop			;e8d2	00 	. 
	nop			;e8d3	00 	. 
	nop			;e8d4	00 	. 
	nop			;e8d5	00 	. 
	nop			;e8d6	00 	. 
	nop			;e8d7	00 	. 
	nop			;e8d8	00 	. 
	nop			;e8d9	00 	. 
	inc b			;e8da	04 	. 
	ccf			;e8db	3f 	? 
	inc b			;e8dc	04 	. 
	inc b			;e8dd	04 	. 
	inc b			;e8de	04 	. 
	ld b,002h		;e8df	06 02 	. . 
	inc bc			;e8e1	03 	. 
	nop			;e8e2	00 	. 
	ld (bc),a			;e8e3	02 	. 
	rra			;e8e4	1f 	. 
	rra			;e8e5	1f 	. 
	dec de			;e8e6	1b 	. 
	dec de			;e8e7	1b 	. 
	rra			;e8e8	1f 	. 
	rra			;e8e9	1f 	. 
	nop			;e8ea	00 	. 
	nop			;e8eb	00 	. 
	nop			;e8ec	00 	. 
	nop			;e8ed	00 	. 
	nop			;e8ee	00 	. 
	nop			;e8ef	00 	. 
	nop			;e8f0	00 	. 
	nop			;e8f1	00 	. 
	nop			;e8f2	00 	. 
	nop			;e8f3	00 	. 
	nop			;e8f4	00 	. 
	nop			;e8f5	00 	. 
	nop			;e8f6	00 	. 
	nop			;e8f7	00 	. 
	nop			;e8f8	00 	. 
	nop			;e8f9	00 	. 
	nop			;e8fa	00 	. 
	nop			;e8fb	00 	. 
	nop			;e8fc	00 	. 
	nop			;e8fd	00 	. 
	nop			;e8fe	00 	. 
	rlca			;e8ff	07 	. 
	rlca			;e900	07 	. 
	nop			;e901	00 	. 
	nop			;e902	00 	. 
	nop			;e903	00 	. 
	nop			;e904	00 	. 
	nop			;e905	00 	. 
	nop			;e906	00 	. 
	nop			;e907	00 	. 
	nop			;e908	00 	. 
	nop			;e909	00 	. 
	nop			;e90a	00 	. 
	rlca			;e90b	07 	. 
	rlca			;e90c	07 	. 
	rlca			;e90d	07 	. 
	rlca			;e90e	07 	. 
	rlca			;e90f	07 	. 
	rrca			;e910	0f 	. 
	rra			;e911	1f 	. 
	nop			;e912	00 	. 
	nop			;e913	00 	. 
	nop			;e914	00 	. 
	nop			;e915	00 	. 
	nop			;e916	00 	. 
	nop			;e917	00 	. 
	nop			;e918	00 	. 
	nop			;e919	00 	. 
	nop			;e91a	00 	. 
	nop			;e91b	00 	. 
	nop			;e91c	00 	. 
	nop			;e91d	00 	. 
	nop			;e91e	00 	. 
	nop			;e91f	00 	. 
	nop			;e920	00 	. 
	nop			;e921	00 	. 
	nop			;e922	00 	. 
	nop			;e923	00 	. 
	nop			;e924	00 	. 
	nop			;e925	00 	. 
	nop			;e926	00 	. 
	nop			;e927	00 	. 
	nop			;e928	00 	. 
	nop			;e929	00 	. 
	nop			;e92a	00 	. 
	nop			;e92b	00 	. 
	nop			;e92c	00 	. 
	nop			;e92d	00 	. 
	nop			;e92e	00 	. 
	nop			;e92f	00 	. 
	nop			;e930	00 	. 
	nop			;e931	00 	. 
	nop			;e932	00 	. 
	nop			;e933	00 	. 
	nop			;e934	00 	. 
	nop			;e935	00 	. 
	nop			;e936	00 	. 
	nop			;e937	00 	. 
	nop			;e938	00 	. 
	nop			;e939	00 	. 
	nop			;e93a	00 	. 
	nop			;e93b	00 	. 
	nop			;e93c	00 	. 
	nop			;e93d	00 	. 
	nop			;e93e	00 	. 
	nop			;e93f	00 	. 
	nop			;e940	00 	. 
	nop			;e941	00 	. 
	nop			;e942	00 	. 
	nop			;e943	00 	. 
	nop			;e944	00 	. 
	nop			;e945	00 	. 
	nop			;e946	00 	. 
	nop			;e947	00 	. 
	nop			;e948	00 	. 
	nop			;e949	00 	. 
	nop			;e94a	00 	. 
	nop			;e94b	00 	. 
	nop			;e94c	00 	. 
	nop			;e94d	00 	. 
	nop			;e94e	00 	. 
	nop			;e94f	00 	. 
	nop			;e950	00 	. 
	nop			;e951	00 	. 
	nop			;e952	00 	. 
	nop			;e953	00 	. 
	nop			;e954	00 	. 
	nop			;e955	00 	. 
	nop			;e956	00 	. 
	nop			;e957	00 	. 
	nop			;e958	00 	. 
	nop			;e959	00 	. 
	inc b			;e95a	04 	. 
	ccf			;e95b	3f 	? 
	nop			;e95c	00 	. 
	nop			;e95d	00 	. 
	nop			;e95e	00 	. 
	nop			;e95f	00 	. 
	nop			;e960	00 	. 
	nop			;e961	00 	. 
	nop			;e962	00 	. 
	ld (bc),a			;e963	02 	. 
	rra			;e964	1f 	. 
	jr nz,le987h		;e965	20 20 	    
	jr nz,le989h		;e967	20 20 	    
	inc e			;e969	1c 	. 
	nop			;e96a	00 	. 
	nop			;e96b	00 	. 
	nop			;e96c	00 	. 
	nop			;e96d	00 	. 
	nop			;e96e	00 	. 
	nop			;e96f	00 	. 
	nop			;e970	00 	. 
	nop			;e971	00 	. 
	nop			;e972	00 	. 
	nop			;e973	00 	. 
	nop			;e974	00 	. 
	nop			;e975	00 	. 
	nop			;e976	00 	. 
	nop			;e977	00 	. 
	nop			;e978	00 	. 
	nop			;e979	00 	. 
	nop			;e97a	00 	. 
	nop			;e97b	00 	. 
	nop			;e97c	00 	. 
	nop			;e97d	00 	. 
	nop			;e97e	00 	. 
	inc bc			;e97f	03 	. 
	rrca			;e980	0f 	. 
	nop			;e981	00 	. 
	nop			;e982	00 	. 
	nop			;e983	00 	. 
	nop			;e984	00 	. 
	nop			;e985	00 	. 
	nop			;e986	00 	. 
le987h:
	nop			;e987	00 	. 
	nop			;e988	00 	. 
le989h:
	nop			;e989	00 	. 
	nop			;e98a	00 	. 
	inc b			;e98b	04 	. 
	nop			;e98c	00 	. 
	nop			;e98d	00 	. 
	nop			;e98e	00 	. 
	nop			;e98f	00 	. 
	nop			;e990	00 	. 
	rra			;e991	1f 	. 
	nop			;e992	00 	. 
	nop			;e993	00 	. 
	nop			;e994	00 	. 
	nop			;e995	00 	. 
	nop			;e996	00 	. 
	nop			;e997	00 	. 
	nop			;e998	00 	. 
	nop			;e999	00 	. 
	nop			;e99a	00 	. 
	nop			;e99b	00 	. 
	nop			;e99c	00 	. 
	nop			;e99d	00 	. 
	nop			;e99e	00 	. 
	nop			;e99f	00 	. 
	nop			;e9a0	00 	. 
	nop			;e9a1	00 	. 
	nop			;e9a2	00 	. 
	nop			;e9a3	00 	. 
	nop			;e9a4	00 	. 
	nop			;e9a5	00 	. 
	nop			;e9a6	00 	. 
	nop			;e9a7	00 	. 
	nop			;e9a8	00 	. 
	nop			;e9a9	00 	. 
	nop			;e9aa	00 	. 
	nop			;e9ab	00 	. 
	nop			;e9ac	00 	. 
	nop			;e9ad	00 	. 
	nop			;e9ae	00 	. 
	nop			;e9af	00 	. 
	nop			;e9b0	00 	. 
	nop			;e9b1	00 	. 
	nop			;e9b2	00 	. 
	nop			;e9b3	00 	. 
	nop			;e9b4	00 	. 
	nop			;e9b5	00 	. 
	nop			;e9b6	00 	. 
	nop			;e9b7	00 	. 
	nop			;e9b8	00 	. 
	nop			;e9b9	00 	. 
	nop			;e9ba	00 	. 
	nop			;e9bb	00 	. 
	nop			;e9bc	00 	. 
	nop			;e9bd	00 	. 
	nop			;e9be	00 	. 
	nop			;e9bf	00 	. 
	nop			;e9c0	00 	. 
	nop			;e9c1	00 	. 
	nop			;e9c2	00 	. 
	nop			;e9c3	00 	. 
	nop			;e9c4	00 	. 
	nop			;e9c5	00 	. 
	nop			;e9c6	00 	. 
	nop			;e9c7	00 	. 
	nop			;e9c8	00 	. 
	nop			;e9c9	00 	. 
	nop			;e9ca	00 	. 
	nop			;e9cb	00 	. 
	nop			;e9cc	00 	. 
	nop			;e9cd	00 	. 
	nop			;e9ce	00 	. 
	nop			;e9cf	00 	. 
	nop			;e9d0	00 	. 
	nop			;e9d1	00 	. 
	nop			;e9d2	00 	. 
	nop			;e9d3	00 	. 
	nop			;e9d4	00 	. 
	nop			;e9d5	00 	. 
	nop			;e9d6	00 	. 
	nop			;e9d7	00 	. 
	nop			;e9d8	00 	. 
	nop			;e9d9	00 	. 
	ex af,af'			;e9da	08 	. 
	ccf			;e9db	3f 	? 
	nop			;e9dc	00 	. 
	nop			;e9dd	00 	. 
	nop			;e9de	00 	. 
	nop			;e9df	00 	. 
	nop			;e9e0	00 	. 
	nop			;e9e1	00 	. 
	nop			;e9e2	00 	. 
	ld (bc),a			;e9e3	02 	. 
	inc de			;e9e4	13 	. 
	jr nz,lea07h		;e9e5	20 20 	    
	nop			;e9e7	00 	. 
	jr nz,lea06h		;e9e8	20 1c 	  . 
	nop			;e9ea	00 	. 
	nop			;e9eb	00 	. 
	nop			;e9ec	00 	. 
	nop			;e9ed	00 	. 
	nop			;e9ee	00 	. 
	nop			;e9ef	00 	. 
	nop			;e9f0	00 	. 
	nop			;e9f1	00 	. 
	nop			;e9f2	00 	. 
	nop			;e9f3	00 	. 
	nop			;e9f4	00 	. 
	nop			;e9f5	00 	. 
	nop			;e9f6	00 	. 
	nop			;e9f7	00 	. 
	nop			;e9f8	00 	. 
	nop			;e9f9	00 	. 
	nop			;e9fa	00 	. 
	nop			;e9fb	00 	. 
	nop			;e9fc	00 	. 
	nop			;e9fd	00 	. 
	nop			;e9fe	00 	. 
	inc bc			;e9ff	03 	. 
	rra			;ea00	1f 	. 
	nop			;ea01	00 	. 
	nop			;ea02	00 	. 
	nop			;ea03	00 	. 
	nop			;ea04	00 	. 
	nop			;ea05	00 	. 
lea06h:
	nop			;ea06	00 	. 
lea07h:
	nop			;ea07	00 	. 
	nop			;ea08	00 	. 
	nop			;ea09	00 	. 
	nop			;ea0a	00 	. 
	inc b			;ea0b	04 	. 
	nop			;ea0c	00 	. 
	nop			;ea0d	00 	. 
	nop			;ea0e	00 	. 
	nop			;ea0f	00 	. 
	nop			;ea10	00 	. 
	rra			;ea11	1f 	. 
	nop			;ea12	00 	. 
	nop			;ea13	00 	. 
	nop			;ea14	00 	. 
	nop			;ea15	00 	. 
	nop			;ea16	00 	. 
	nop			;ea17	00 	. 
	nop			;ea18	00 	. 
	nop			;ea19	00 	. 
	nop			;ea1a	00 	. 
	nop			;ea1b	00 	. 
	nop			;ea1c	00 	. 
	nop			;ea1d	00 	. 
	nop			;ea1e	00 	. 
	nop			;ea1f	00 	. 
	nop			;ea20	00 	. 
	nop			;ea21	00 	. 
	nop			;ea22	00 	. 
	nop			;ea23	00 	. 
	nop			;ea24	00 	. 
	nop			;ea25	00 	. 
	nop			;ea26	00 	. 
	nop			;ea27	00 	. 
	nop			;ea28	00 	. 
	rra			;ea29	1f 	. 
	inc e			;ea2a	1c 	. 
	inc e			;ea2b	1c 	. 
	inc e			;ea2c	1c 	. 
	inc e			;ea2d	1c 	. 
	inc e			;ea2e	1c 	. 
	rra			;ea2f	1f 	. 
	nop			;ea30	00 	. 
	nop			;ea31	00 	. 
	nop			;ea32	00 	. 
	nop			;ea33	00 	. 
	nop			;ea34	00 	. 
	nop			;ea35	00 	. 
	nop			;ea36	00 	. 
	nop			;ea37	00 	. 
	nop			;ea38	00 	. 
	nop			;ea39	00 	. 
	nop			;ea3a	00 	. 
	nop			;ea3b	00 	. 
	nop			;ea3c	00 	. 
	nop			;ea3d	00 	. 
	nop			;ea3e	00 	. 
	nop			;ea3f	00 	. 
	nop			;ea40	00 	. 
	nop			;ea41	00 	. 
	nop			;ea42	00 	. 
	nop			;ea43	00 	. 
	nop			;ea44	00 	. 
	nop			;ea45	00 	. 
	nop			;ea46	00 	. 
	nop			;ea47	00 	. 
	nop			;ea48	00 	. 
	nop			;ea49	00 	. 
	nop			;ea4a	00 	. 
	nop			;ea4b	00 	. 
	nop			;ea4c	00 	. 
	nop			;ea4d	00 	. 
	nop			;ea4e	00 	. 
	nop			;ea4f	00 	. 
	nop			;ea50	00 	. 
	nop			;ea51	00 	. 
	nop			;ea52	00 	. 
	nop			;ea53	00 	. 
	nop			;ea54	00 	. 
	nop			;ea55	00 	. 
	nop			;ea56	00 	. 
	nop			;ea57	00 	. 
	nop			;ea58	00 	. 
	nop			;ea59	00 	. 
	nop			;ea5a	00 	. 
	ccf			;ea5b	3f 	? 
	nop			;ea5c	00 	. 
	nop			;ea5d	00 	. 
	nop			;ea5e	00 	. 
	nop			;ea5f	00 	. 
	nop			;ea60	00 	. 
	nop			;ea61	00 	. 
	nop			;ea62	00 	. 
	nop			;ea63	00 	. 
	rra			;ea64	1f 	. 
	jr nz,lea87h		;ea65	20 20 	    
	jr nz,lea89h		;ea67	20 20 	    
	rra			;ea69	1f 	. 
	nop			;ea6a	00 	. 
	nop			;ea6b	00 	. 
	nop			;ea6c	00 	. 
	nop			;ea6d	00 	. 
	nop			;ea6e	00 	. 
	nop			;ea6f	00 	. 
	nop			;ea70	00 	. 
	nop			;ea71	00 	. 
	nop			;ea72	00 	. 
	nop			;ea73	00 	. 
	nop			;ea74	00 	. 
	nop			;ea75	00 	. 
	nop			;ea76	00 	. 
	nop			;ea77	00 	. 
	nop			;ea78	00 	. 
	nop			;ea79	00 	. 
	nop			;ea7a	00 	. 
	nop			;ea7b	00 	. 
	nop			;ea7c	00 	. 
	nop			;ea7d	00 	. 
	nop			;ea7e	00 	. 
	rlca			;ea7f	07 	. 
	rra			;ea80	1f 	. 
	nop			;ea81	00 	. 
	nop			;ea82	00 	. 
	nop			;ea83	00 	. 
	nop			;ea84	00 	. 
	nop			;ea85	00 	. 
	nop			;ea86	00 	. 
lea87h:
	nop			;ea87	00 	. 
	nop			;ea88	00 	. 
lea89h:
	nop			;ea89	00 	. 
	nop			;ea8a	00 	. 
	inc b			;ea8b	04 	. 
	nop			;ea8c	00 	. 
	nop			;ea8d	00 	. 
	nop			;ea8e	00 	. 
	nop			;ea8f	00 	. 
	nop			;ea90	00 	. 
	rra			;ea91	1f 	. 
	nop			;ea92	00 	. 
	nop			;ea93	00 	. 
	nop			;ea94	00 	. 
	nop			;ea95	00 	. 
	nop			;ea96	00 	. 
	nop			;ea97	00 	. 
	nop			;ea98	00 	. 
	nop			;ea99	00 	. 
	nop			;ea9a	00 	. 
	nop			;ea9b	00 	. 
	nop			;ea9c	00 	. 
	rlca			;ea9d	07 	. 
	inc b			;ea9e	04 	. 
	inc b			;ea9f	04 	. 
	inc b			;eaa0	04 	. 
	inc b			;eaa1	04 	. 
	inc b			;eaa2	04 	. 
	rlca			;eaa3	07 	. 
	nop			;eaa4	00 	. 
	rlca			;eaa5	07 	. 
	inc b			;eaa6	04 	. 
	inc b			;eaa7	04 	. 
	inc b			;eaa8	04 	. 
	inc d			;eaa9	14 	. 
	inc d			;eaaa	14 	. 
	inc d			;eaab	14 	. 
	inc d			;eaac	14 	. 
	inc d			;eaad	14 	. 
	inc d			;eaae	14 	. 
	inc d			;eaaf	14 	. 
	inc b			;eab0	04 	. 
	inc b			;eab1	04 	. 
	inc b			;eab2	04 	. 
	rlca			;eab3	07 	. 
	inc bc			;eab4	03 	. 
	inc bc			;eab5	03 	. 
	inc bc			;eab6	03 	. 
	inc bc			;eab7	03 	. 
	nop			;eab8	00 	. 
	nop			;eab9	00 	. 
	nop			;eaba	00 	. 
	nop			;eabb	00 	. 
	nop			;eabc	00 	. 
	nop			;eabd	00 	. 
	nop			;eabe	00 	. 
	nop			;eabf	00 	. 
	nop			;eac0	00 	. 
	nop			;eac1	00 	. 
	nop			;eac2	00 	. 
	nop			;eac3	00 	. 
	nop			;eac4	00 	. 
	nop			;eac5	00 	. 
	nop			;eac6	00 	. 
	nop			;eac7	00 	. 
	rlca			;eac8	07 	. 
	rlca			;eac9	07 	. 
	nop			;eaca	00 	. 
	nop			;eacb	00 	. 
	nop			;eacc	00 	. 
	nop			;eacd	00 	. 
	nop			;eace	00 	. 
	nop			;eacf	00 	. 
	nop			;ead0	00 	. 
	nop			;ead1	00 	. 
	nop			;ead2	00 	. 
	nop			;ead3	00 	. 
	nop			;ead4	00 	. 
	nop			;ead5	00 	. 
	nop			;ead6	00 	. 
	nop			;ead7	00 	. 
	nop			;ead8	00 	. 
	nop			;ead9	00 	. 
	inc b			;eada	04 	. 
	ccf			;eadb	3f 	? 
	nop			;eadc	00 	. 
	nop			;eadd	00 	. 
	nop			;eade	00 	. 
	nop			;eadf	00 	. 
	nop			;eae0	00 	. 
	nop			;eae1	00 	. 
	nop			;eae2	00 	. 
	nop			;eae3	00 	. 
	rra			;eae4	1f 	. 
	rra			;eae5	1f 	. 
	inc de			;eae6	13 	. 
	inc de			;eae7	13 	. 
	rra			;eae8	1f 	. 
	rra			;eae9	1f 	. 
	inc c			;eaea	0c 	. 
	ld b,003h		;eaeb	06 03 	. . 
	nop			;eaed	00 	. 
	nop			;eaee	00 	. 
	nop			;eaef	00 	. 
	nop			;eaf0	00 	. 
	nop			;eaf1	00 	. 
	nop			;eaf2	00 	. 
	nop			;eaf3	00 	. 
	nop			;eaf4	00 	. 
	nop			;eaf5	00 	. 
	nop			;eaf6	00 	. 
	nop			;eaf7	00 	. 
	nop			;eaf8	00 	. 
	nop			;eaf9	00 	. 
	nop			;eafa	00 	. 
	nop			;eafb	00 	. 
	nop			;eafc	00 	. 
	nop			;eafd	00 	. 
	nop			;eafe	00 	. 
	inc bc			;eaff	03 	. 
	rrca			;eb00	0f 	. 
	nop			;eb01	00 	. 
	nop			;eb02	00 	. 
	nop			;eb03	00 	. 
	nop			;eb04	00 	. 
	nop			;eb05	00 	. 
	nop			;eb06	00 	. 
	nop			;eb07	00 	. 
	nop			;eb08	00 	. 
	nop			;eb09	00 	. 
	nop			;eb0a	00 	. 
	inc b			;eb0b	04 	. 
	nop			;eb0c	00 	. 
	nop			;eb0d	00 	. 
	nop			;eb0e	00 	. 
	nop			;eb0f	00 	. 
	nop			;eb10	00 	. 
	rra			;eb11	1f 	. 
	nop			;eb12	00 	. 
	nop			;eb13	00 	. 
	nop			;eb14	00 	. 
	nop			;eb15	00 	. 
	nop			;eb16	00 	. 
	nop			;eb17	00 	. 
	nop			;eb18	00 	. 
	nop			;eb19	00 	. 
	nop			;eb1a	00 	. 
	nop			;eb1b	00 	. 
	nop			;eb1c	00 	. 
	inc b			;eb1d	04 	. 
	nop			;eb1e	00 	. 
	nop			;eb1f	00 	. 
	nop			;eb20	00 	. 
	nop			;eb21	00 	. 
	nop			;eb22	00 	. 
	nop			;eb23	00 	. 
	nop			;eb24	00 	. 
	nop			;eb25	00 	. 
	nop			;eb26	00 	. 
	nop			;eb27	00 	. 
	nop			;eb28	00 	. 
	rra			;eb29	1f 	. 
	inc e			;eb2a	1c 	. 
	inc e			;eb2b	1c 	. 
	inc e			;eb2c	1c 	. 
	inc e			;eb2d	1c 	. 
	inc e			;eb2e	1c 	. 
	rra			;eb2f	1f 	. 
	nop			;eb30	00 	. 
	nop			;eb31	00 	. 
	nop			;eb32	00 	. 
	nop			;eb33	00 	. 
	nop			;eb34	00 	. 
	nop			;eb35	00 	. 
	nop			;eb36	00 	. 
	nop			;eb37	00 	. 
	nop			;eb38	00 	. 
	nop			;eb39	00 	. 
leb3ah:
	nop			;eb3a	00 	. 
	nop			;eb3b	00 	. 
	nop			;eb3c	00 	. 
	nop			;eb3d	00 	. 
	nop			;eb3e	00 	. 
	nop			;eb3f	00 	. 
	nop			;eb40	00 	. 
	nop			;eb41	00 	. 
	nop			;eb42	00 	. 
	nop			;eb43	00 	. 
	nop			;eb44	00 	. 
	nop			;eb45	00 	. 
	nop			;eb46	00 	. 
	nop			;eb47	00 	. 
	rlca			;eb48	07 	. 
	rlca			;eb49	07 	. 
	nop			;eb4a	00 	. 
	nop			;eb4b	00 	. 
	nop			;eb4c	00 	. 
	nop			;eb4d	00 	. 
	nop			;eb4e	00 	. 
	nop			;eb4f	00 	. 
	nop			;eb50	00 	. 
	nop			;eb51	00 	. 
	nop			;eb52	00 	. 
	nop			;eb53	00 	. 
	nop			;eb54	00 	. 
	nop			;eb55	00 	. 
	nop			;eb56	00 	. 
	nop			;eb57	00 	. 
	nop			;eb58	00 	. 
	nop			;eb59	00 	. 
	inc b			;eb5a	04 	. 
	ccf			;eb5b	3f 	? 
	nop			;eb5c	00 	. 
	nop			;eb5d	00 	. 
	nop			;eb5e	00 	. 
	nop			;eb5f	00 	. 
	nop			;eb60	00 	. 
	nop			;eb61	00 	. 
	nop			;eb62	00 	. 
	nop			;eb63	00 	. 
	nop			;eb64	00 	. 
	nop			;eb65	00 	. 
	ld (bc),a			;eb66	02 	. 
	ld (bc),a			;eb67	02 	. 
	nop			;eb68	00 	. 
	nop			;eb69	00 	. 
	nop			;eb6a	00 	. 
	nop			;eb6b	00 	. 
	nop			;eb6c	00 	. 
	nop			;eb6d	00 	. 
	nop			;eb6e	00 	. 
	nop			;eb6f	00 	. 
	nop			;eb70	00 	. 
	nop			;eb71	00 	. 
	nop			;eb72	00 	. 
	nop			;eb73	00 	. 
	nop			;eb74	00 	. 
	nop			;eb75	00 	. 
	nop			;eb76	00 	. 
	nop			;eb77	00 	. 
	nop			;eb78	00 	. 
	nop			;eb79	00 	. 
	nop			;eb7a	00 	. 
	nop			;eb7b	00 	. 
	nop			;eb7c	00 	. 
	nop			;eb7d	00 	. 
	nop			;eb7e	00 	. 
	inc bc			;eb7f	03 	. 
	rlca			;eb80	07 	. 
	nop			;eb81	00 	. 
	nop			;eb82	00 	. 
	nop			;eb83	00 	. 
	nop			;eb84	00 	. 
	nop			;eb85	00 	. 
	nop			;eb86	00 	. 
	nop			;eb87	00 	. 
	inc b			;eb88	04 	. 
	inc b			;eb89	04 	. 
	inc b			;eb8a	04 	. 
	rlca			;eb8b	07 	. 
	nop			;eb8c	00 	. 
	nop			;eb8d	00 	. 
	nop			;eb8e	00 	. 
	nop			;eb8f	00 	. 
	nop			;eb90	00 	. 
	ccf			;eb91	3f 	? 
	nop			;eb92	00 	. 
	nop			;eb93	00 	. 
	nop			;eb94	00 	. 
	nop			;eb95	00 	. 
	nop			;eb96	00 	. 
	nop			;eb97	00 	. 
	nop			;eb98	00 	. 
	nop			;eb99	00 	. 
	nop			;eb9a	00 	. 
	nop			;eb9b	00 	. 
	nop			;eb9c	00 	. 
	inc b			;eb9d	04 	. 
	nop			;eb9e	00 	. 
	nop			;eb9f	00 	. 
	nop			;eba0	00 	. 
	nop			;eba1	00 	. 
	nop			;eba2	00 	. 
	nop			;eba3	00 	. 
	nop			;eba4	00 	. 
	nop			;eba5	00 	. 
	nop			;eba6	00 	. 
	nop			;eba7	00 	. 
	nop			;eba8	00 	. 
	nop			;eba9	00 	. 
	nop			;ebaa	00 	. 
	nop			;ebab	00 	. 
	nop			;ebac	00 	. 
	nop			;ebad	00 	. 
	nop			;ebae	00 	. 
	nop			;ebaf	00 	. 
	nop			;ebb0	00 	. 
	nop			;ebb1	00 	. 
	nop			;ebb2	00 	. 
	nop			;ebb3	00 	. 
	nop			;ebb4	00 	. 
	nop			;ebb5	00 	. 
	nop			;ebb6	00 	. 
	nop			;ebb7	00 	. 
	nop			;ebb8	00 	. 
	nop			;ebb9	00 	. 
	nop			;ebba	00 	. 
	nop			;ebbb	00 	. 
	nop			;ebbc	00 	. 
	nop			;ebbd	00 	. 
	nop			;ebbe	00 	. 
	nop			;ebbf	00 	. 
	nop			;ebc0	00 	. 
	nop			;ebc1	00 	. 
	nop			;ebc2	00 	. 
	nop			;ebc3	00 	. 
	nop			;ebc4	00 	. 
	nop			;ebc5	00 	. 
	nop			;ebc6	00 	. 
	nop			;ebc7	00 	. 
	inc bc			;ebc8	03 	. 
	nop			;ebc9	00 	. 
	nop			;ebca	00 	. 
	nop			;ebcb	00 	. 
	nop			;ebcc	00 	. 
	nop			;ebcd	00 	. 
	nop			;ebce	00 	. 
	nop			;ebcf	00 	. 
	nop			;ebd0	00 	. 
	nop			;ebd1	00 	. 
	nop			;ebd2	00 	. 
	nop			;ebd3	00 	. 
	nop			;ebd4	00 	. 
	nop			;ebd5	00 	. 
	nop			;ebd6	00 	. 
	nop			;ebd7	00 	. 
	nop			;ebd8	00 	. 
	nop			;ebd9	00 	. 
	ex af,af'			;ebda	08 	. 
	ccf			;ebdb	3f 	? 
	nop			;ebdc	00 	. 
	nop			;ebdd	00 	. 
	nop			;ebde	00 	. 
	nop			;ebdf	00 	. 
	nop			;ebe0	00 	. 
	nop			;ebe1	00 	. 
	nop			;ebe2	00 	. 
	nop			;ebe3	00 	. 
	nop			;ebe4	00 	. 
	nop			;ebe5	00 	. 
	nop			;ebe6	00 	. 
	nop			;ebe7	00 	. 
	nop			;ebe8	00 	. 
	nop			;ebe9	00 	. 
	nop			;ebea	00 	. 
	nop			;ebeb	00 	. 
	nop			;ebec	00 	. 
	nop			;ebed	00 	. 
	nop			;ebee	00 	. 
	nop			;ebef	00 	. 
	nop			;ebf0	00 	. 
	nop			;ebf1	00 	. 
	nop			;ebf2	00 	. 
	nop			;ebf3	00 	. 
	nop			;ebf4	00 	. 
	nop			;ebf5	00 	. 
	nop			;ebf6	00 	. 
	nop			;ebf7	00 	. 
	nop			;ebf8	00 	. 
	nop			;ebf9	00 	. 
	nop			;ebfa	00 	. 
	nop			;ebfb	00 	. 
	nop			;ebfc	00 	. 
	nop			;ebfd	00 	. 
	nop			;ebfe	00 	. 
	rlca			;ebff	07 	. 
	inc bc			;ec00	03 	. 
	nop			;ec01	00 	. 
	nop			;ec02	00 	. 
	nop			;ec03	00 	. 
	nop			;ec04	00 	. 
	nop			;ec05	00 	. 
	nop			;ec06	00 	. 
	nop			;ec07	00 	. 
	inc b			;ec08	04 	. 
	nop			;ec09	00 	. 
	nop			;ec0a	00 	. 
	nop			;ec0b	00 	. 
	nop			;ec0c	00 	. 
	nop			;ec0d	00 	. 
	nop			;ec0e	00 	. 
	nop			;ec0f	00 	. 
	nop			;ec10	00 	. 
	ccf			;ec11	3f 	? 
	ccf			;ec12	3f 	? 
	nop			;ec13	00 	. 
	ccf			;ec14	3f 	? 
	nop			;ec15	00 	. 
	ccf			;ec16	3f 	? 
	rra			;ec17	1f 	. 
	rrca			;ec18	0f 	. 
	inc b			;ec19	04 	. 
	inc b			;ec1a	04 	. 
	inc b			;ec1b	04 	. 
	inc b			;ec1c	04 	. 
	rlca			;ec1d	07 	. 
	nop			;ec1e	00 	. 
	nop			;ec1f	00 	. 
	nop			;ec20	00 	. 
	nop			;ec21	00 	. 
	nop			;ec22	00 	. 
	nop			;ec23	00 	. 
	nop			;ec24	00 	. 
	nop			;ec25	00 	. 
	nop			;ec26	00 	. 
	nop			;ec27	00 	. 
	nop			;ec28	00 	. 
	nop			;ec29	00 	. 
	nop			;ec2a	00 	. 
	nop			;ec2b	00 	. 
	nop			;ec2c	00 	. 
	nop			;ec2d	00 	. 
	nop			;ec2e	00 	. 
	nop			;ec2f	00 	. 
	nop			;ec30	00 	. 
	nop			;ec31	00 	. 
	nop			;ec32	00 	. 
	nop			;ec33	00 	. 
	nop			;ec34	00 	. 
	nop			;ec35	00 	. 
	nop			;ec36	00 	. 
	nop			;ec37	00 	. 
	nop			;ec38	00 	. 
	nop			;ec39	00 	. 
	nop			;ec3a	00 	. 
	nop			;ec3b	00 	. 
	nop			;ec3c	00 	. 
	nop			;ec3d	00 	. 
	nop			;ec3e	00 	. 
	nop			;ec3f	00 	. 
	nop			;ec40	00 	. 
	nop			;ec41	00 	. 
	nop			;ec42	00 	. 
	nop			;ec43	00 	. 
	nop			;ec44	00 	. 
	ld bc,00303h		;ec45	01 03 03 	. . . 
	inc bc			;ec48	03 	. 
	nop			;ec49	00 	. 
	nop			;ec4a	00 	. 
	nop			;ec4b	00 	. 
	nop			;ec4c	00 	. 
	nop			;ec4d	00 	. 
	nop			;ec4e	00 	. 
	nop			;ec4f	00 	. 
	nop			;ec50	00 	. 
	nop			;ec51	00 	. 
	nop			;ec52	00 	. 
	nop			;ec53	00 	. 
	nop			;ec54	00 	. 
	nop			;ec55	00 	. 
	nop			;ec56	00 	. 
	nop			;ec57	00 	. 
	nop			;ec58	00 	. 
	nop			;ec59	00 	. 
	djnz lec9bh		;ec5a	10 3f 	. ? 
	nop			;ec5c	00 	. 
	nop			;ec5d	00 	. 
	nop			;ec5e	00 	. 
	nop			;ec5f	00 	. 
	nop			;ec60	00 	. 
	nop			;ec61	00 	. 
	nop			;ec62	00 	. 
	nop			;ec63	00 	. 
	nop			;ec64	00 	. 
	nop			;ec65	00 	. 
	nop			;ec66	00 	. 
	nop			;ec67	00 	. 
	nop			;ec68	00 	. 
	nop			;ec69	00 	. 
	nop			;ec6a	00 	. 
	nop			;ec6b	00 	. 
	nop			;ec6c	00 	. 
	nop			;ec6d	00 	. 
	nop			;ec6e	00 	. 
	nop			;ec6f	00 	. 
	nop			;ec70	00 	. 
	nop			;ec71	00 	. 
	nop			;ec72	00 	. 
	nop			;ec73	00 	. 
	nop			;ec74	00 	. 
	nop			;ec75	00 	. 
	nop			;ec76	00 	. 
	nop			;ec77	00 	. 
	nop			;ec78	00 	. 
	nop			;ec79	00 	. 
	nop			;ec7a	00 	. 
	nop			;ec7b	00 	. 
	nop			;ec7c	00 	. 
	nop			;ec7d	00 	. 
	nop			;ec7e	00 	. 
	rra			;ec7f	1f 	. 
	inc bc			;ec80	03 	. 
	nop			;ec81	00 	. 
	nop			;ec82	00 	. 
	nop			;ec83	00 	. 
	nop			;ec84	00 	. 
	nop			;ec85	00 	. 
	nop			;ec86	00 	. 
	nop			;ec87	00 	. 
	inc b			;ec88	04 	. 
	nop			;ec89	00 	. 
	nop			;ec8a	00 	. 
	nop			;ec8b	00 	. 
	nop			;ec8c	00 	. 
	nop			;ec8d	00 	. 
	nop			;ec8e	00 	. 
	nop			;ec8f	00 	. 
	nop			;ec90	00 	. 
	nop			;ec91	00 	. 
	nop			;ec92	00 	. 
	nop			;ec93	00 	. 
	nop			;ec94	00 	. 
	nop			;ec95	00 	. 
	nop			;ec96	00 	. 
	nop			;ec97	00 	. 
	nop			;ec98	00 	. 
	nop			;ec99	00 	. 
	nop			;ec9a	00 	. 
lec9bh:
	nop			;ec9b	00 	. 
	nop			;ec9c	00 	. 
	nop			;ec9d	00 	. 
	nop			;ec9e	00 	. 
	nop			;ec9f	00 	. 
	nop			;eca0	00 	. 
	nop			;eca1	00 	. 
	nop			;eca2	00 	. 
	nop			;eca3	00 	. 
	nop			;eca4	00 	. 
	nop			;eca5	00 	. 
	nop			;eca6	00 	. 
	nop			;eca7	00 	. 
	nop			;eca8	00 	. 
	nop			;eca9	00 	. 
	nop			;ecaa	00 	. 
	nop			;ecab	00 	. 
	nop			;ecac	00 	. 
	nop			;ecad	00 	. 
	nop			;ecae	00 	. 
	nop			;ecaf	00 	. 
	nop			;ecb0	00 	. 
	nop			;ecb1	00 	. 
	nop			;ecb2	00 	. 
	nop			;ecb3	00 	. 
	nop			;ecb4	00 	. 
	nop			;ecb5	00 	. 
	nop			;ecb6	00 	. 
	nop			;ecb7	00 	. 
	nop			;ecb8	00 	. 
	nop			;ecb9	00 	. 
	nop			;ecba	00 	. 
	nop			;ecbb	00 	. 
	nop			;ecbc	00 	. 
	nop			;ecbd	00 	. 
	nop			;ecbe	00 	. 
	nop			;ecbf	00 	. 
	nop			;ecc0	00 	. 
	nop			;ecc1	00 	. 
	nop			;ecc2	00 	. 
	nop			;ecc3	00 	. 
	nop			;ecc4	00 	. 
	nop			;ecc5	00 	. 
	nop			;ecc6	00 	. 
	nop			;ecc7	00 	. 
	nop			;ecc8	00 	. 
	nop			;ecc9	00 	. 
	nop			;ecca	00 	. 
	nop			;eccb	00 	. 
	nop			;eccc	00 	. 
	nop			;eccd	00 	. 
	nop			;ecce	00 	. 
	nop			;eccf	00 	. 
	nop			;ecd0	00 	. 
	rra			;ecd1	1f 	. 
	djnz lecf3h		;ecd2	10 1f 	. . 
	nop			;ecd4	00 	. 
	nop			;ecd5	00 	. 
	nop			;ecd6	00 	. 
	nop			;ecd7	00 	. 
	nop			;ecd8	00 	. 
	nop			;ecd9	00 	. 
	nop			;ecda	00 	. 
	nop			;ecdb	00 	. 
	nop			;ecdc	00 	. 
	nop			;ecdd	00 	. 
	nop			;ecde	00 	. 
	nop			;ecdf	00 	. 
	nop			;ece0	00 	. 
	nop			;ece1	00 	. 
	nop			;ece2	00 	. 
	nop			;ece3	00 	. 
	nop			;ece4	00 	. 
	nop			;ece5	00 	. 
	nop			;ece6	00 	. 
	nop			;ece7	00 	. 
	nop			;ece8	00 	. 
	nop			;ece9	00 	. 
	nop			;ecea	00 	. 
	nop			;eceb	00 	. 
	nop			;ecec	00 	. 
	nop			;eced	00 	. 
	nop			;ecee	00 	. 
	nop			;ecef	00 	. 
	nop			;ecf0	00 	. 
	nop			;ecf1	00 	. 
	nop			;ecf2	00 	. 
lecf3h:
	nop			;ecf3	00 	. 
	nop			;ecf4	00 	. 
	nop			;ecf5	00 	. 
	nop			;ecf6	00 	. 
	nop			;ecf7	00 	. 
	nop			;ecf8	00 	. 
	nop			;ecf9	00 	. 
	nop			;ecfa	00 	. 
	nop			;ecfb	00 	. 
	nop			;ecfc	00 	. 
	nop			;ecfd	00 	. 
	nop			;ecfe	00 	. 
	rra			;ecff	1f 	. 
	rlca			;ed00	07 	. 
	nop			;ed01	00 	. 
	nop			;ed02	00 	. 
	nop			;ed03	00 	. 
	nop			;ed04	00 	. 
	nop			;ed05	00 	. 
	nop			;ed06	00 	. 
	rlca			;ed07	07 	. 
	rlca			;ed08	07 	. 
	nop			;ed09	00 	. 
	nop			;ed0a	00 	. 
	nop			;ed0b	00 	. 
	nop			;ed0c	00 	. 
	nop			;ed0d	00 	. 
	nop			;ed0e	00 	. 
	nop			;ed0f	00 	. 
	nop			;ed10	00 	. 
	nop			;ed11	00 	. 
	nop			;ed12	00 	. 
	nop			;ed13	00 	. 
	nop			;ed14	00 	. 
	nop			;ed15	00 	. 
	nop			;ed16	00 	. 
	nop			;ed17	00 	. 
	nop			;ed18	00 	. 
	nop			;ed19	00 	. 
	nop			;ed1a	00 	. 
	nop			;ed1b	00 	. 
	nop			;ed1c	00 	. 
	nop			;ed1d	00 	. 
	nop			;ed1e	00 	. 
	nop			;ed1f	00 	. 
	nop			;ed20	00 	. 
	nop			;ed21	00 	. 
	nop			;ed22	00 	. 
	nop			;ed23	00 	. 
	nop			;ed24	00 	. 
	nop			;ed25	00 	. 
	nop			;ed26	00 	. 
	nop			;ed27	00 	. 
	nop			;ed28	00 	. 
	nop			;ed29	00 	. 
	nop			;ed2a	00 	. 
	nop			;ed2b	00 	. 
	nop			;ed2c	00 	. 
	nop			;ed2d	00 	. 
	nop			;ed2e	00 	. 
	nop			;ed2f	00 	. 
	nop			;ed30	00 	. 
	nop			;ed31	00 	. 
	nop			;ed32	00 	. 
	nop			;ed33	00 	. 
	nop			;ed34	00 	. 
	nop			;ed35	00 	. 
	nop			;ed36	00 	. 
	nop			;ed37	00 	. 
	nop			;ed38	00 	. 
	nop			;ed39	00 	. 
led3ah:
	nop			;ed3a	00 	. 
	nop			;ed3b	00 	. 
	nop			;ed3c	00 	. 
	nop			;ed3d	00 	. 
	nop			;ed3e	00 	. 
	nop			;ed3f	00 	. 
	nop			;ed40	00 	. 
	nop			;ed41	00 	. 
	nop			;ed42	00 	. 
	nop			;ed43	00 	. 
	nop			;ed44	00 	. 
	nop			;ed45	00 	. 
	nop			;ed46	00 	. 
	nop			;ed47	00 	. 
	nop			;ed48	00 	. 
	nop			;ed49	00 	. 
	nop			;ed4a	00 	. 
	nop			;ed4b	00 	. 
	nop			;ed4c	00 	. 
	nop			;ed4d	00 	. 
	nop			;ed4e	00 	. 
	nop			;ed4f	00 	. 
	nop			;ed50	00 	. 
	nop			;ed51	00 	. 
	nop			;ed52	00 	. 
	nop			;ed53	00 	. 
	nop			;ed54	00 	. 
	nop			;ed55	00 	. 
	nop			;ed56	00 	. 
	nop			;ed57	00 	. 
	nop			;ed58	00 	. 
	nop			;ed59	00 	. 
	nop			;ed5a	00 	. 
	ccf			;ed5b	3f 	? 
	nop			;ed5c	00 	. 
	nop			;ed5d	00 	. 
	nop			;ed5e	00 	. 
	nop			;ed5f	00 	. 
	nop			;ed60	00 	. 
	nop			;ed61	00 	. 
	nop			;ed62	00 	. 
	nop			;ed63	00 	. 
	nop			;ed64	00 	. 
	nop			;ed65	00 	. 
	nop			;ed66	00 	. 
	nop			;ed67	00 	. 
	nop			;ed68	00 	. 
	nop			;ed69	00 	. 
	nop			;ed6a	00 	. 
	nop			;ed6b	00 	. 
	nop			;ed6c	00 	. 
	nop			;ed6d	00 	. 
	nop			;ed6e	00 	. 
	nop			;ed6f	00 	. 
	nop			;ed70	00 	. 
	nop			;ed71	00 	. 
	nop			;ed72	00 	. 
	nop			;ed73	00 	. 
	nop			;ed74	00 	. 
	nop			;ed75	00 	. 
	nop			;ed76	00 	. 
	nop			;ed77	00 	. 
	nop			;ed78	00 	. 
	nop			;ed79	00 	. 
	nop			;ed7a	00 	. 
	nop			;ed7b	00 	. 
	nop			;ed7c	00 	. 
	nop			;ed7d	00 	. 
	nop			;ed7e	00 	. 
	rlca			;ed7f	07 	. 
	inc bc			;ed80	03 	. 
	nop			;ed81	00 	. 
	nop			;ed82	00 	. 
	nop			;ed83	00 	. 
	nop			;ed84	00 	. 
	nop			;ed85	00 	. 
	nop			;ed86	00 	. 
	rlca			;ed87	07 	. 
	inc b			;ed88	04 	. 
	rlca			;ed89	07 	. 
	nop			;ed8a	00 	. 
	nop			;ed8b	00 	. 
	nop			;ed8c	00 	. 
	nop			;ed8d	00 	. 
	nop			;ed8e	00 	. 
led8fh:
	nop			;ed8f	00 	. 
	nop			;ed90	00 	. 
	nop			;ed91	00 	. 
	nop			;ed92	00 	. 
	nop			;ed93	00 	. 
	nop			;ed94	00 	. 
	nop			;ed95	00 	. 
	nop			;ed96	00 	. 
	nop			;ed97	00 	. 
	nop			;ed98	00 	. 
	nop			;ed99	00 	. 
	nop			;ed9a	00 	. 
	nop			;ed9b	00 	. 
	nop			;ed9c	00 	. 
	nop			;ed9d	00 	. 
	nop			;ed9e	00 	. 
	nop			;ed9f	00 	. 
	nop			;eda0	00 	. 
	nop			;eda1	00 	. 
	nop			;eda2	00 	. 
	nop			;eda3	00 	. 
	nop			;eda4	00 	. 
	nop			;eda5	00 	. 
	nop			;eda6	00 	. 
	nop			;eda7	00 	. 
	nop			;eda8	00 	. 
	nop			;eda9	00 	. 
	nop			;edaa	00 	. 
	nop			;edab	00 	. 
	nop			;edac	00 	. 
	nop			;edad	00 	. 
	nop			;edae	00 	. 
	nop			;edaf	00 	. 
	nop			;edb0	00 	. 
	nop			;edb1	00 	. 
	nop			;edb2	00 	. 
	nop			;edb3	00 	. 
	nop			;edb4	00 	. 
	nop			;edb5	00 	. 
	nop			;edb6	00 	. 
	nop			;edb7	00 	. 
	nop			;edb8	00 	. 
	nop			;edb9	00 	. 
	nop			;edba	00 	. 
	nop			;edbb	00 	. 
	nop			;edbc	00 	. 
	nop			;edbd	00 	. 
	nop			;edbe	00 	. 
	nop			;edbf	00 	. 
	nop			;edc0	00 	. 
	nop			;edc1	00 	. 
	nop			;edc2	00 	. 
	nop			;edc3	00 	. 
	nop			;edc4	00 	. 
	nop			;edc5	00 	. 
	nop			;edc6	00 	. 
	nop			;edc7	00 	. 
	nop			;edc8	00 	. 
	nop			;edc9	00 	. 
	nop			;edca	00 	. 
	nop			;edcb	00 	. 
	nop			;edcc	00 	. 
	nop			;edcd	00 	. 
	nop			;edce	00 	. 
	nop			;edcf	00 	. 
	nop			;edd0	00 	. 
	nop			;edd1	00 	. 
	nop			;edd2	00 	. 
	nop			;edd3	00 	. 
	nop			;edd4	00 	. 
	nop			;edd5	00 	. 
	nop			;edd6	00 	. 
	nop			;edd7	00 	. 
	nop			;edd8	00 	. 
	nop			;edd9	00 	. 
	nop			;edda	00 	. 
	nop			;eddb	00 	. 
	nop			;eddc	00 	. 
	nop			;eddd	00 	. 
	nop			;edde	00 	. 
	nop			;eddf	00 	. 
	nop			;ede0	00 	. 
	nop			;ede1	00 	. 
	nop			;ede2	00 	. 
	nop			;ede3	00 	. 
	nop			;ede4	00 	. 
	nop			;ede5	00 	. 
	nop			;ede6	00 	. 
	nop			;ede7	00 	. 
	nop			;ede8	00 	. 
	nop			;ede9	00 	. 
	nop			;edea	00 	. 
	nop			;edeb	00 	. 
	nop			;edec	00 	. 
	nop			;eded	00 	. 
	nop			;edee	00 	. 
	nop			;edef	00 	. 
	nop			;edf0	00 	. 
	nop			;edf1	00 	. 
	nop			;edf2	00 	. 
	nop			;edf3	00 	. 
	nop			;edf4	00 	. 
	nop			;edf5	00 	. 
	nop			;edf6	00 	. 
	nop			;edf7	00 	. 
	nop			;edf8	00 	. 
	nop			;edf9	00 	. 
	nop			;edfa	00 	. 
	nop			;edfb	00 	. 
	nop			;edfc	00 	. 
	nop			;edfd	00 	. 
	nop			;edfe	00 	. 
	inc bc			;edff	03 	. 
	inc bc			;ee00	03 	. 
	nop			;ee01	00 	. 
	nop			;ee02	00 	. 
lee03h:
	nop			;ee03	00 	. 
	nop			;ee04	00 	. 
	nop			;ee05	00 	. 
	nop			;ee06	00 	. 
	rlca			;ee07	07 	. 
	rlca			;ee08	07 	. 
	rlca			;ee09	07 	. 
	nop			;ee0a	00 	. 
	nop			;ee0b	00 	. 
	nop			;ee0c	00 	. 
	nop			;ee0d	00 	. 
	nop			;ee0e	00 	. 
	nop			;ee0f	00 	. 
	nop			;ee10	00 	. 
	nop			;ee11	00 	. 
	nop			;ee12	00 	. 
	nop			;ee13	00 	. 
	nop			;ee14	00 	. 
	nop			;ee15	00 	. 
	nop			;ee16	00 	. 
	nop			;ee17	00 	. 
	nop			;ee18	00 	. 
	nop			;ee19	00 	. 
	nop			;ee1a	00 	. 
	nop			;ee1b	00 	. 
	nop			;ee1c	00 	. 
	nop			;ee1d	00 	. 
	nop			;ee1e	00 	. 
	nop			;ee1f	00 	. 
	nop			;ee20	00 	. 
	nop			;ee21	00 	. 
	nop			;ee22	00 	. 
	nop			;ee23	00 	. 
	nop			;ee24	00 	. 
	nop			;ee25	00 	. 
	nop			;ee26	00 	. 
	nop			;ee27	00 	. 
	nop			;ee28	00 	. 
	nop			;ee29	00 	. 
	nop			;ee2a	00 	. 
	nop			;ee2b	00 	. 
	nop			;ee2c	00 	. 
	nop			;ee2d	00 	. 
	nop			;ee2e	00 	. 
	nop			;ee2f	00 	. 
	nop			;ee30	00 	. 
	nop			;ee31	00 	. 
	nop			;ee32	00 	. 
	nop			;ee33	00 	. 
	nop			;ee34	00 	. 
	nop			;ee35	00 	. 
	nop			;ee36	00 	. 
	nop			;ee37	00 	. 
	nop			;ee38	00 	. 
	nop			;ee39	00 	. 
	nop			;ee3a	00 	. 
	nop			;ee3b	00 	. 
	nop			;ee3c	00 	. 
	nop			;ee3d	00 	. 
	nop			;ee3e	00 	. 
	nop			;ee3f	00 	. 
	nop			;ee40	00 	. 
	nop			;ee41	00 	. 
	nop			;ee42	00 	. 
	nop			;ee43	00 	. 
	nop			;ee44	00 	. 
	nop			;ee45	00 	. 
	nop			;ee46	00 	. 
	nop			;ee47	00 	. 
	nop			;ee48	00 	. 
	nop			;ee49	00 	. 
	nop			;ee4a	00 	. 
	nop			;ee4b	00 	. 
	nop			;ee4c	00 	. 
	nop			;ee4d	00 	. 
	nop			;ee4e	00 	. 
	nop			;ee4f	00 	. 
	nop			;ee50	00 	. 
	nop			;ee51	00 	. 
	nop			;ee52	00 	. 
	nop			;ee53	00 	. 
	nop			;ee54	00 	. 
lee55h:
	nop			;ee55	00 	. 
	nop			;ee56	00 	. 
	nop			;ee57	00 	. 
	nop			;ee58	00 	. 
	nop			;ee59	00 	. 
	nop			;ee5a	00 	. 
	ccf			;ee5b	3f 	? 
	nop			;ee5c	00 	. 
	nop			;ee5d	00 	. 
	nop			;ee5e	00 	. 
	nop			;ee5f	00 	. 
	nop			;ee60	00 	. 
	nop			;ee61	00 	. 
	nop			;ee62	00 	. 
	nop			;ee63	00 	. 
	nop			;ee64	00 	. 
	nop			;ee65	00 	. 
	nop			;ee66	00 	. 
	nop			;ee67	00 	. 
	nop			;ee68	00 	. 
	nop			;ee69	00 	. 
	nop			;ee6a	00 	. 
	nop			;ee6b	00 	. 
	nop			;ee6c	00 	. 
	ld bc,00101h		;ee6d	01 01 01 	. . . 
	ld bc,00101h		;ee70	01 01 01 	. . . 
	nop			;ee73	00 	. 
	nop			;ee74	00 	. 
	nop			;ee75	00 	. 
	nop			;ee76	00 	. 
	nop			;ee77	00 	. 
	nop			;ee78	00 	. 
	nop			;ee79	00 	. 
	nop			;ee7a	00 	. 
	nop			;ee7b	00 	. 
	nop			;ee7c	00 	. 
	nop			;ee7d	00 	. 
	nop			;ee7e	00 	. 
	inc bc			;ee7f	03 	. 
	rlca			;ee80	07 	. 
	nop			;ee81	00 	. 
	nop			;ee82	00 	. 
	nop			;ee83	00 	. 
	nop			;ee84	00 	. 
	nop			;ee85	00 	. 
	nop			;ee86	00 	. 
	nop			;ee87	00 	. 
	nop			;ee88	00 	. 
	nop			;ee89	00 	. 
	nop			;ee8a	00 	. 
	nop			;ee8b	00 	. 
	nop			;ee8c	00 	. 
	nop			;ee8d	00 	. 
	nop			;ee8e	00 	. 
	nop			;ee8f	00 	. 
	nop			;ee90	00 	. 
	nop			;ee91	00 	. 
	nop			;ee92	00 	. 
	nop			;ee93	00 	. 
	nop			;ee94	00 	. 
	nop			;ee95	00 	. 
	nop			;ee96	00 	. 
	nop			;ee97	00 	. 
	nop			;ee98	00 	. 
	nop			;ee99	00 	. 
	nop			;ee9a	00 	. 
	nop			;ee9b	00 	. 
	nop			;ee9c	00 	. 
	nop			;ee9d	00 	. 
	nop			;ee9e	00 	. 
	nop			;ee9f	00 	. 
	nop			;eea0	00 	. 
	nop			;eea1	00 	. 
	nop			;eea2	00 	. 
	nop			;eea3	00 	. 
	nop			;eea4	00 	. 
	nop			;eea5	00 	. 
	nop			;eea6	00 	. 
	nop			;eea7	00 	. 
	nop			;eea8	00 	. 
	nop			;eea9	00 	. 
	nop			;eeaa	00 	. 
	nop			;eeab	00 	. 
	nop			;eeac	00 	. 
	nop			;eead	00 	. 
	nop			;eeae	00 	. 
	nop			;eeaf	00 	. 
	nop			;eeb0	00 	. 
	nop			;eeb1	00 	. 
	nop			;eeb2	00 	. 
	nop			;eeb3	00 	. 
	nop			;eeb4	00 	. 
	nop			;eeb5	00 	. 
	nop			;eeb6	00 	. 
	nop			;eeb7	00 	. 
	nop			;eeb8	00 	. 
	nop			;eeb9	00 	. 
	nop			;eeba	00 	. 
	nop			;eebb	00 	. 
	nop			;eebc	00 	. 
	nop			;eebd	00 	. 
	nop			;eebe	00 	. 
	nop			;eebf	00 	. 
	nop			;eec0	00 	. 
	nop			;eec1	00 	. 
	nop			;eec2	00 	. 
	nop			;eec3	00 	. 
	nop			;eec4	00 	. 
	nop			;eec5	00 	. 
	nop			;eec6	00 	. 
	nop			;eec7	00 	. 
	nop			;eec8	00 	. 
	nop			;eec9	00 	. 
	nop			;eeca	00 	. 
	nop			;eecb	00 	. 
	nop			;eecc	00 	. 
	nop			;eecd	00 	. 
	nop			;eece	00 	. 
	nop			;eecf	00 	. 
	nop			;eed0	00 	. 
	nop			;eed1	00 	. 
	nop			;eed2	00 	. 
	nop			;eed3	00 	. 
	nop			;eed4	00 	. 
	nop			;eed5	00 	. 
	nop			;eed6	00 	. 
	nop			;eed7	00 	. 
	nop			;eed8	00 	. 
	nop			;eed9	00 	. 
	nop			;eeda	00 	. 
	nop			;eedb	00 	. 
	nop			;eedc	00 	. 
	nop			;eedd	00 	. 
	nop			;eede	00 	. 
	nop			;eedf	00 	. 
	nop			;eee0	00 	. 
	nop			;eee1	00 	. 
	nop			;eee2	00 	. 
	nop			;eee3	00 	. 
	nop			;eee4	00 	. 
	nop			;eee5	00 	. 
	nop			;eee6	00 	. 
	nop			;eee7	00 	. 
	nop			;eee8	00 	. 
	nop			;eee9	00 	. 
	nop			;eeea	00 	. 
	nop			;eeeb	00 	. 
	nop			;eeec	00 	. 
	ld bc,00001h		;eeed	01 01 00 	. . . 
	nop			;eef0	00 	. 
	ld bc,00001h		;eef1	01 01 00 	. . . 
	nop			;eef4	00 	. 
	nop			;eef5	00 	. 
	nop			;eef6	00 	. 
	nop			;eef7	00 	. 
	nop			;eef8	00 	. 
	nop			;eef9	00 	. 
	nop			;eefa	00 	. 
	nop			;eefb	00 	. 
	nop			;eefc	00 	. 
	nop			;eefd	00 	. 
	nop			;eefe	00 	. 
	rlca			;eeff	07 	. 
	inc bc			;ef00	03 	. 
	nop			;ef01	00 	. 
	nop			;ef02	00 	. 
	nop			;ef03	00 	. 
	nop			;ef04	00 	. 
	nop			;ef05	00 	. 
	nop			;ef06	00 	. 
	nop			;ef07	00 	. 
	nop			;ef08	00 	. 
	nop			;ef09	00 	. 
	nop			;ef0a	00 	. 
	nop			;ef0b	00 	. 
	nop			;ef0c	00 	. 
	nop			;ef0d	00 	. 
	nop			;ef0e	00 	. 
	nop			;ef0f	00 	. 
	nop			;ef10	00 	. 
	nop			;ef11	00 	. 
	nop			;ef12	00 	. 
	nop			;ef13	00 	. 
	nop			;ef14	00 	. 
	nop			;ef15	00 	. 
	nop			;ef16	00 	. 
	nop			;ef17	00 	. 
	nop			;ef18	00 	. 
	nop			;ef19	00 	. 
	nop			;ef1a	00 	. 
	nop			;ef1b	00 	. 
	nop			;ef1c	00 	. 
	nop			;ef1d	00 	. 
	nop			;ef1e	00 	. 
	nop			;ef1f	00 	. 
	nop			;ef20	00 	. 
	nop			;ef21	00 	. 
lef22h:
	nop			;ef22	00 	. 
	nop			;ef23	00 	. 
	nop			;ef24	00 	. 
	nop			;ef25	00 	. 
	nop			;ef26	00 	. 
	nop			;ef27	00 	. 
	nop			;ef28	00 	. 
	nop			;ef29	00 	. 
	nop			;ef2a	00 	. 
	nop			;ef2b	00 	. 
	nop			;ef2c	00 	. 
	nop			;ef2d	00 	. 
	nop			;ef2e	00 	. 
	nop			;ef2f	00 	. 
	nop			;ef30	00 	. 
	nop			;ef31	00 	. 
	nop			;ef32	00 	. 
	nop			;ef33	00 	. 
	nop			;ef34	00 	. 
	nop			;ef35	00 	. 
	nop			;ef36	00 	. 
	nop			;ef37	00 	. 
	nop			;ef38	00 	. 
	nop			;ef39	00 	. 
	nop			;ef3a	00 	. 
	nop			;ef3b	00 	. 
	nop			;ef3c	00 	. 
	nop			;ef3d	00 	. 
	nop			;ef3e	00 	. 
	nop			;ef3f	00 	. 
	nop			;ef40	00 	. 
	nop			;ef41	00 	. 
	nop			;ef42	00 	. 
	nop			;ef43	00 	. 
	nop			;ef44	00 	. 
	nop			;ef45	00 	. 
	nop			;ef46	00 	. 
	nop			;ef47	00 	. 
	nop			;ef48	00 	. 
	nop			;ef49	00 	. 
	nop			;ef4a	00 	. 
	nop			;ef4b	00 	. 
	nop			;ef4c	00 	. 
	nop			;ef4d	00 	. 
	nop			;ef4e	00 	. 
	nop			;ef4f	00 	. 
	nop			;ef50	00 	. 
	nop			;ef51	00 	. 
	nop			;ef52	00 	. 
	nop			;ef53	00 	. 
	nop			;ef54	00 	. 
lef55h:
	nop			;ef55	00 	. 
	nop			;ef56	00 	. 
	nop			;ef57	00 	. 
	nop			;ef58	00 	. 
	nop			;ef59	00 	. 
	nop			;ef5a	00 	. 
	rra			;ef5b	1f 	. 
	nop			;ef5c	00 	. 
	nop			;ef5d	00 	. 
	nop			;ef5e	00 	. 
	nop			;ef5f	00 	. 
	nop			;ef60	00 	. 
	nop			;ef61	00 	. 
	nop			;ef62	00 	. 
	nop			;ef63	00 	. 
	nop			;ef64	00 	. 
	nop			;ef65	00 	. 
	nop			;ef66	00 	. 
	nop			;ef67	00 	. 
	nop			;ef68	00 	. 
	nop			;ef69	00 	. 
	nop			;ef6a	00 	. 
	nop			;ef6b	00 	. 
	nop			;ef6c	00 	. 
	ld bc,00001h		;ef6d	01 01 00 	. . . 
	nop			;ef70	00 	. 
	ld bc,00001h		;ef71	01 01 00 	. . . 
	nop			;ef74	00 	. 
	nop			;ef75	00 	. 
	nop			;ef76	00 	. 
	nop			;ef77	00 	. 
	nop			;ef78	00 	. 
	nop			;ef79	00 	. 
	nop			;ef7a	00 	. 
	nop			;ef7b	00 	. 
	nop			;ef7c	00 	. 
	nop			;ef7d	00 	. 
	nop			;ef7e	00 	. 
	inc bc			;ef7f	03 	. 
	inc bc			;ef80	03 	. 
	nop			;ef81	00 	. 
	nop			;ef82	00 	. 
	nop			;ef83	00 	. 
	nop			;ef84	00 	. 
	nop			;ef85	00 	. 
	nop			;ef86	00 	. 
	nop			;ef87	00 	. 
	nop			;ef88	00 	. 
	nop			;ef89	00 	. 
	nop			;ef8a	00 	. 
	nop			;ef8b	00 	. 
	nop			;ef8c	00 	. 
	nop			;ef8d	00 	. 
	nop			;ef8e	00 	. 
	nop			;ef8f	00 	. 
	nop			;ef90	00 	. 
	nop			;ef91	00 	. 
	nop			;ef92	00 	. 
	nop			;ef93	00 	. 
	nop			;ef94	00 	. 
	nop			;ef95	00 	. 
	nop			;ef96	00 	. 
	nop			;ef97	00 	. 
	nop			;ef98	00 	. 
	nop			;ef99	00 	. 
	nop			;ef9a	00 	. 
	nop			;ef9b	00 	. 
	nop			;ef9c	00 	. 
	nop			;ef9d	00 	. 
	nop			;ef9e	00 	. 
	nop			;ef9f	00 	. 
	nop			;efa0	00 	. 
	nop			;efa1	00 	. 
	nop			;efa2	00 	. 
	nop			;efa3	00 	. 
	nop			;efa4	00 	. 
	nop			;efa5	00 	. 
	nop			;efa6	00 	. 
	nop			;efa7	00 	. 
	nop			;efa8	00 	. 
	nop			;efa9	00 	. 
	nop			;efaa	00 	. 
	nop			;efab	00 	. 
	nop			;efac	00 	. 
	nop			;efad	00 	. 
	nop			;efae	00 	. 
	nop			;efaf	00 	. 
	nop			;efb0	00 	. 
	nop			;efb1	00 	. 
	nop			;efb2	00 	. 
	nop			;efb3	00 	. 
	nop			;efb4	00 	. 
	nop			;efb5	00 	. 
	nop			;efb6	00 	. 
	nop			;efb7	00 	. 
	nop			;efb8	00 	. 
	nop			;efb9	00 	. 
	nop			;efba	00 	. 
	nop			;efbb	00 	. 
	nop			;efbc	00 	. 
	nop			;efbd	00 	. 
	nop			;efbe	00 	. 
	nop			;efbf	00 	. 
	nop			;efc0	00 	. 
	nop			;efc1	00 	. 
	nop			;efc2	00 	. 
	nop			;efc3	00 	. 
	nop			;efc4	00 	. 
	nop			;efc5	00 	. 
	nop			;efc6	00 	. 
	nop			;efc7	00 	. 
	nop			;efc8	00 	. 
	nop			;efc9	00 	. 
	nop			;efca	00 	. 
	nop			;efcb	00 	. 
	nop			;efcc	00 	. 
	nop			;efcd	00 	. 
	nop			;efce	00 	. 
	nop			;efcf	00 	. 
	nop			;efd0	00 	. 
	nop			;efd1	00 	. 
	nop			;efd2	00 	. 
	nop			;efd3	00 	. 
	nop			;efd4	00 	. 
	rlca			;efd5	07 	. 
	nop			;efd6	00 	. 
	nop			;efd7	00 	. 
	nop			;efd8	00 	. 
	nop			;efd9	00 	. 
	nop			;efda	00 	. 
	nop			;efdb	00 	. 
	nop			;efdc	00 	. 
	nop			;efdd	00 	. 
	nop			;efde	00 	. 
	nop			;efdf	00 	. 
	nop			;efe0	00 	. 
	nop			;efe1	00 	. 
	nop			;efe2	00 	. 
	nop			;efe3	00 	. 
	nop			;efe4	00 	. 
	nop			;efe5	00 	. 
	nop			;efe6	00 	. 
	nop			;efe7	00 	. 
	nop			;efe8	00 	. 
	nop			;efe9	00 	. 
	nop			;efea	00 	. 
	nop			;efeb	00 	. 
	nop			;efec	00 	. 
	ld bc,01101h		;efed	01 01 11 	. . . 
	ld de,00101h		;eff0	11 01 01 	. . . 
	nop			;eff3	00 	. 
	nop			;eff4	00 	. 
	nop			;eff5	00 	. 
	nop			;eff6	00 	. 
	nop			;eff7	00 	. 
	nop			;eff8	00 	. 
	nop			;eff9	00 	. 
	nop			;effa	00 	. 
	nop			;effb	00 	. 
	nop			;effc	00 	. 
	nop			;effd	00 	. 
leffeh:
	nop			;effe	00 	. 
	inc bc			;efff	03 	. 
	rlca			;f000	07 	. 
	nop			;f001	00 	. 
	nop			;f002	00 	. 
	nop			;f003	00 	. 
	nop			;f004	00 	. 
	nop			;f005	00 	. 
	nop			;f006	00 	. 
	nop			;f007	00 	. 
	nop			;f008	00 	. 
	nop			;f009	00 	. 
	nop			;f00a	00 	. 
	nop			;f00b	00 	. 
	nop			;f00c	00 	. 
	nop			;f00d	00 	. 
	nop			;f00e	00 	. 
	nop			;f00f	00 	. 
	nop			;f010	00 	. 
	nop			;f011	00 	. 
	nop			;f012	00 	. 
	nop			;f013	00 	. 
	nop			;f014	00 	. 
	nop			;f015	00 	. 
	nop			;f016	00 	. 
	nop			;f017	00 	. 
	nop			;f018	00 	. 
	nop			;f019	00 	. 
	nop			;f01a	00 	. 
	nop			;f01b	00 	. 
	nop			;f01c	00 	. 
	nop			;f01d	00 	. 
	nop			;f01e	00 	. 
	nop			;f01f	00 	. 
	nop			;f020	00 	. 
	nop			;f021	00 	. 
	nop			;f022	00 	. 
	nop			;f023	00 	. 
	nop			;f024	00 	. 
	nop			;f025	00 	. 
	nop			;f026	00 	. 
	nop			;f027	00 	. 
	nop			;f028	00 	. 
	nop			;f029	00 	. 
	nop			;f02a	00 	. 
	nop			;f02b	00 	. 
	nop			;f02c	00 	. 
	nop			;f02d	00 	. 
	nop			;f02e	00 	. 
	nop			;f02f	00 	. 
	nop			;f030	00 	. 
	nop			;f031	00 	. 
	nop			;f032	00 	. 
	nop			;f033	00 	. 
	nop			;f034	00 	. 
	nop			;f035	00 	. 
	nop			;f036	00 	. 
	nop			;f037	00 	. 
	nop			;f038	00 	. 
	nop			;f039	00 	. 
	nop			;f03a	00 	. 
	nop			;f03b	00 	. 
	nop			;f03c	00 	. 
	nop			;f03d	00 	. 
	nop			;f03e	00 	. 
	nop			;f03f	00 	. 
	nop			;f040	00 	. 
	nop			;f041	00 	. 
	nop			;f042	00 	. 
	nop			;f043	00 	. 
	nop			;f044	00 	. 
	nop			;f045	00 	. 
	nop			;f046	00 	. 
	nop			;f047	00 	. 
	nop			;f048	00 	. 
	nop			;f049	00 	. 
	nop			;f04a	00 	. 
	nop			;f04b	00 	. 
	nop			;f04c	00 	. 
	nop			;f04d	00 	. 
	nop			;f04e	00 	. 
	nop			;f04f	00 	. 
	nop			;f050	00 	. 
	nop			;f051	00 	. 
	nop			;f052	00 	. 
	nop			;f053	00 	. 
	nop			;f054	00 	. 
	inc b			;f055	04 	. 
	nop			;f056	00 	. 
	nop			;f057	00 	. 
	nop			;f058	00 	. 
	nop			;f059	00 	. 
	nop			;f05a	00 	. 
	rrca			;f05b	0f 	. 
	nop			;f05c	00 	. 
	nop			;f05d	00 	. 
	nop			;f05e	00 	. 
	nop			;f05f	00 	. 
	nop			;f060	00 	. 
	nop			;f061	00 	. 
	nop			;f062	00 	. 
	rlca			;f063	07 	. 
	inc b			;f064	04 	. 
	rlca			;f065	07 	. 
	nop			;f066	00 	. 
	nop			;f067	00 	. 
	nop			;f068	00 	. 
	nop			;f069	00 	. 
	nop			;f06a	00 	. 
	nop			;f06b	00 	. 
	nop			;f06c	00 	. 
	nop			;f06d	00 	. 
	nop			;f06e	00 	. 
	ld de,00011h		;f06f	11 11 00 	. . . 
	nop			;f072	00 	. 
	nop			;f073	00 	. 
	nop			;f074	00 	. 
	nop			;f075	00 	. 
	nop			;f076	00 	. 
	nop			;f077	00 	. 
	nop			;f078	00 	. 
	nop			;f079	00 	. 
	nop			;f07a	00 	. 
	nop			;f07b	00 	. 
	nop			;f07c	00 	. 
	nop			;f07d	00 	. 
	nop			;f07e	00 	. 
	rlca			;f07f	07 	. 
	inc bc			;f080	03 	. 
	nop			;f081	00 	. 
	nop			;f082	00 	. 
	nop			;f083	00 	. 
	nop			;f084	00 	. 
	nop			;f085	00 	. 
	nop			;f086	00 	. 
	nop			;f087	00 	. 
	nop			;f088	00 	. 
	nop			;f089	00 	. 
	nop			;f08a	00 	. 
	nop			;f08b	00 	. 
	nop			;f08c	00 	. 
	nop			;f08d	00 	. 
	nop			;f08e	00 	. 
	nop			;f08f	00 	. 
	nop			;f090	00 	. 
	nop			;f091	00 	. 
	inc bc			;f092	03 	. 
	nop			;f093	00 	. 
	nop			;f094	00 	. 
	nop			;f095	00 	. 
	nop			;f096	00 	. 
	nop			;f097	00 	. 
	nop			;f098	00 	. 
	nop			;f099	00 	. 
	nop			;f09a	00 	. 
	nop			;f09b	00 	. 
	nop			;f09c	00 	. 
	nop			;f09d	00 	. 
	nop			;f09e	00 	. 
	nop			;f09f	00 	. 
	nop			;f0a0	00 	. 
	nop			;f0a1	00 	. 
	nop			;f0a2	00 	. 
	nop			;f0a3	00 	. 
	nop			;f0a4	00 	. 
	nop			;f0a5	00 	. 
	nop			;f0a6	00 	. 
	nop			;f0a7	00 	. 
	nop			;f0a8	00 	. 
	nop			;f0a9	00 	. 
	nop			;f0aa	00 	. 
	nop			;f0ab	00 	. 
	nop			;f0ac	00 	. 
	nop			;f0ad	00 	. 
	nop			;f0ae	00 	. 
	nop			;f0af	00 	. 
	nop			;f0b0	00 	. 
	nop			;f0b1	00 	. 
	nop			;f0b2	00 	. 
	nop			;f0b3	00 	. 
	nop			;f0b4	00 	. 
	nop			;f0b5	00 	. 
	nop			;f0b6	00 	. 
	nop			;f0b7	00 	. 
	nop			;f0b8	00 	. 
	nop			;f0b9	00 	. 
	nop			;f0ba	00 	. 
	nop			;f0bb	00 	. 
	nop			;f0bc	00 	. 
	nop			;f0bd	00 	. 
	nop			;f0be	00 	. 
	nop			;f0bf	00 	. 
	nop			;f0c0	00 	. 
	nop			;f0c1	00 	. 
	nop			;f0c2	00 	. 
	nop			;f0c3	00 	. 
	nop			;f0c4	00 	. 
	nop			;f0c5	00 	. 
	nop			;f0c6	00 	. 
	nop			;f0c7	00 	. 
	nop			;f0c8	00 	. 
	nop			;f0c9	00 	. 
	nop			;f0ca	00 	. 
	nop			;f0cb	00 	. 
	nop			;f0cc	00 	. 
	nop			;f0cd	00 	. 
	nop			;f0ce	00 	. 
	nop			;f0cf	00 	. 
	nop			;f0d0	00 	. 
	nop			;f0d1	00 	. 
	nop			;f0d2	00 	. 
	nop			;f0d3	00 	. 
	nop			;f0d4	00 	. 
	inc b			;f0d5	04 	. 
	nop			;f0d6	00 	. 
	nop			;f0d7	00 	. 
	nop			;f0d8	00 	. 
	nop			;f0d9	00 	. 
	nop			;f0da	00 	. 
	nop			;f0db	00 	. 
	nop			;f0dc	00 	. 
	nop			;f0dd	00 	. 
	nop			;f0de	00 	. 
	nop			;f0df	00 	. 
	nop			;f0e0	00 	. 
	nop			;f0e1	00 	. 
sub_f0e2h:
	nop			;f0e2	00 	. 
	inc b			;f0e3	04 	. 
	inc b			;f0e4	04 	. 
	inc b			;f0e5	04 	. 
	nop			;f0e6	00 	. 
	nop			;f0e7	00 	. 
	nop			;f0e8	00 	. 
	nop			;f0e9	00 	. 
	nop			;f0ea	00 	. 
	nop			;f0eb	00 	. 
	nop			;f0ec	00 	. 
	nop			;f0ed	00 	. 
	nop			;f0ee	00 	. 
	rra			;f0ef	1f 	. 
	rra			;f0f0	1f 	. 
	nop			;f0f1	00 	. 
	nop			;f0f2	00 	. 
	nop			;f0f3	00 	. 
	nop			;f0f4	00 	. 
	nop			;f0f5	00 	. 
	nop			;f0f6	00 	. 
	nop			;f0f7	00 	. 
	nop			;f0f8	00 	. 
	nop			;f0f9	00 	. 
	nop			;f0fa	00 	. 
	nop			;f0fb	00 	. 
	nop			;f0fc	00 	. 
	nop			;f0fd	00 	. 
	nop			;f0fe	00 	. 
	inc bc			;f0ff	03 	. 
	inc bc			;f100	03 	. 
	nop			;f101	00 	. 
	nop			;f102	00 	. 
	nop			;f103	00 	. 
	nop			;f104	00 	. 
	nop			;f105	00 	. 
	nop			;f106	00 	. 
	nop			;f107	00 	. 
	nop			;f108	00 	. 
	nop			;f109	00 	. 
	nop			;f10a	00 	. 
	nop			;f10b	00 	. 
	nop			;f10c	00 	. 
	nop			;f10d	00 	. 
	nop			;f10e	00 	. 
	nop			;f10f	00 	. 
	nop			;f110	00 	. 
	nop			;f111	00 	. 
	inc bc			;f112	03 	. 
	nop			;f113	00 	. 
	nop			;f114	00 	. 
	nop			;f115	00 	. 
	nop			;f116	00 	. 
	nop			;f117	00 	. 
	nop			;f118	00 	. 
	nop			;f119	00 	. 
	nop			;f11a	00 	. 
	nop			;f11b	00 	. 
	nop			;f11c	00 	. 
	nop			;f11d	00 	. 
	nop			;f11e	00 	. 
	nop			;f11f	00 	. 
	nop			;f120	00 	. 
	nop			;f121	00 	. 
	nop			;f122	00 	. 
	nop			;f123	00 	. 
	nop			;f124	00 	. 
	nop			;f125	00 	. 
	nop			;f126	00 	. 
	nop			;f127	00 	. 
	nop			;f128	00 	. 
	nop			;f129	00 	. 
	nop			;f12a	00 	. 
	nop			;f12b	00 	. 
	nop			;f12c	00 	. 
	nop			;f12d	00 	. 
	nop			;f12e	00 	. 
	nop			;f12f	00 	. 
	nop			;f130	00 	. 
	nop			;f131	00 	. 
	nop			;f132	00 	. 
	nop			;f133	00 	. 
	nop			;f134	00 	. 
	nop			;f135	00 	. 
	nop			;f136	00 	. 
	nop			;f137	00 	. 
	nop			;f138	00 	. 
	nop			;f139	00 	. 
lf13ah:
	nop			;f13a	00 	. 
	nop			;f13b	00 	. 
	nop			;f13c	00 	. 
	nop			;f13d	00 	. 
	nop			;f13e	00 	. 
	nop			;f13f	00 	. 
	nop			;f140	00 	. 
	nop			;f141	00 	. 
	nop			;f142	00 	. 
	nop			;f143	00 	. 
	nop			;f144	00 	. 
	nop			;f145	00 	. 
	nop			;f146	00 	. 
	nop			;f147	00 	. 
	nop			;f148	00 	. 
	nop			;f149	00 	. 
	nop			;f14a	00 	. 
	nop			;f14b	00 	. 
	nop			;f14c	00 	. 
	nop			;f14d	00 	. 
	nop			;f14e	00 	. 
	nop			;f14f	00 	. 
	nop			;f150	00 	. 
	nop			;f151	00 	. 
	nop			;f152	00 	. 
	nop			;f153	00 	. 
	nop			;f154	00 	. 
	rlca			;f155	07 	. 
	nop			;f156	00 	. 
	nop			;f157	00 	. 
	nop			;f158	00 	. 
	nop			;f159	00 	. 
	nop			;f15a	00 	. 
	rlca			;f15b	07 	. 
	nop			;f15c	00 	. 
	rlca			;f15d	07 	. 
	inc b			;f15e	04 	. 
	nop			;f15f	00 	. 
	nop			;f160	00 	. 
	nop			;f161	00 	. 
	nop			;f162	00 	. 
	inc b			;f163	04 	. 
	inc b			;f164	04 	. 
	inc b			;f165	04 	. 
	nop			;f166	00 	. 
	nop			;f167	00 	. 
	nop			;f168	00 	. 
	nop			;f169	00 	. 
	nop			;f16a	00 	. 
	nop			;f16b	00 	. 
	nop			;f16c	00 	. 
	nop			;f16d	00 	. 
	nop			;f16e	00 	. 
	rrca			;f16f	0f 	. 
	rrca			;f170	0f 	. 
	nop			;f171	00 	. 
	nop			;f172	00 	. 
	nop			;f173	00 	. 
	nop			;f174	00 	. 
	nop			;f175	00 	. 
	nop			;f176	00 	. 
	nop			;f177	00 	. 
	nop			;f178	00 	. 
	nop			;f179	00 	. 
	nop			;f17a	00 	. 
	nop			;f17b	00 	. 
	nop			;f17c	00 	. 
	nop			;f17d	00 	. 
	nop			;f17e	00 	. 
	inc bc			;f17f	03 	. 
	rlca			;f180	07 	. 
	nop			;f181	00 	. 
	nop			;f182	00 	. 
	nop			;f183	00 	. 
	nop			;f184	00 	. 
	ld b,006h		;f185	06 06 	. . 
	rlca			;f187	07 	. 
	rrca			;f188	0f 	. 
	nop			;f189	00 	. 
	rrca			;f18a	0f 	. 
	rrca			;f18b	0f 	. 
	rrca			;f18c	0f 	. 
	dec c			;f18d	0d 	. 
	rrca			;f18e	0f 	. 
	rrca			;f18f	0f 	. 
	ld c,00fh		;f190	0e 0f 	. . 
	rlca			;f192	07 	. 
	rrca			;f193	0f 	. 
	nop			;f194	00 	. 
	nop			;f195	00 	. 
	nop			;f196	00 	. 
	nop			;f197	00 	. 
	nop			;f198	00 	. 
	nop			;f199	00 	. 
	nop			;f19a	00 	. 
	nop			;f19b	00 	. 
	nop			;f19c	00 	. 
	nop			;f19d	00 	. 
	nop			;f19e	00 	. 
	nop			;f19f	00 	. 
	nop			;f1a0	00 	. 
	nop			;f1a1	00 	. 
	nop			;f1a2	00 	. 
	nop			;f1a3	00 	. 
	nop			;f1a4	00 	. 
	nop			;f1a5	00 	. 
	nop			;f1a6	00 	. 
	nop			;f1a7	00 	. 
	nop			;f1a8	00 	. 
	nop			;f1a9	00 	. 
	nop			;f1aa	00 	. 
	nop			;f1ab	00 	. 
	nop			;f1ac	00 	. 
	nop			;f1ad	00 	. 
	nop			;f1ae	00 	. 
	nop			;f1af	00 	. 
	nop			;f1b0	00 	. 
	nop			;f1b1	00 	. 
	nop			;f1b2	00 	. 
	nop			;f1b3	00 	. 
	nop			;f1b4	00 	. 
	nop			;f1b5	00 	. 
	nop			;f1b6	00 	. 
	nop			;f1b7	00 	. 
	nop			;f1b8	00 	. 
	nop			;f1b9	00 	. 
	nop			;f1ba	00 	. 
	nop			;f1bb	00 	. 
	nop			;f1bc	00 	. 
	nop			;f1bd	00 	. 
	nop			;f1be	00 	. 
	nop			;f1bf	00 	. 
	nop			;f1c0	00 	. 
	nop			;f1c1	00 	. 
	nop			;f1c2	00 	. 
	nop			;f1c3	00 	. 
	nop			;f1c4	00 	. 
	nop			;f1c5	00 	. 
	nop			;f1c6	00 	. 
	nop			;f1c7	00 	. 
	nop			;f1c8	00 	. 
	nop			;f1c9	00 	. 
	nop			;f1ca	00 	. 
	nop			;f1cb	00 	. 
	nop			;f1cc	00 	. 
	nop			;f1cd	00 	. 
	nop			;f1ce	00 	. 
	nop			;f1cf	00 	. 
	nop			;f1d0	00 	. 
	nop			;f1d1	00 	. 
	nop			;f1d2	00 	. 
	nop			;f1d3	00 	. 
	nop			;f1d4	00 	. 
	nop			;f1d5	00 	. 
	nop			;f1d6	00 	. 
	nop			;f1d7	00 	. 
	nop			;f1d8	00 	. 
	nop			;f1d9	00 	. 
	nop			;f1da	00 	. 
	nop			;f1db	00 	. 
	nop			;f1dc	00 	. 
	nop			;f1dd	00 	. 
	inc b			;f1de	04 	. 
	nop			;f1df	00 	. 
	nop			;f1e0	00 	. 
	nop			;f1e1	00 	. 
	nop			;f1e2	00 	. 
	rlca			;f1e3	07 	. 
	inc b			;f1e4	04 	. 
	rlca			;f1e5	07 	. 
	nop			;f1e6	00 	. 
	nop			;f1e7	00 	. 
	nop			;f1e8	00 	. 
	nop			;f1e9	00 	. 
	nop			;f1ea	00 	. 
	nop			;f1eb	00 	. 
	nop			;f1ec	00 	. 
	nop			;f1ed	00 	. 
	nop			;f1ee	00 	. 
	rlca			;f1ef	07 	. 
	rlca			;f1f0	07 	. 
	nop			;f1f1	00 	. 
	nop			;f1f2	00 	. 
	nop			;f1f3	00 	. 
	nop			;f1f4	00 	. 
	nop			;f1f5	00 	. 
	nop			;f1f6	00 	. 
	nop			;f1f7	00 	. 
	nop			;f1f8	00 	. 
	nop			;f1f9	00 	. 
	nop			;f1fa	00 	. 
	nop			;f1fb	00 	. 
	nop			;f1fc	00 	. 
	nop			;f1fd	00 	. 
	nop			;f1fe	00 	. 
	rlca			;f1ff	07 	. 
	inc bc			;f200	03 	. 
	nop			;f201	00 	. 
	nop			;f202	00 	. 
	nop			;f203	00 	. 
	nop			;f204	00 	. 
	ld b,000h		;f205	06 00 	. . 
	nop			;f207	00 	. 
	nop			;f208	00 	. 
	nop			;f209	00 	. 
	nop			;f20a	00 	. 
	nop			;f20b	00 	. 
	nop			;f20c	00 	. 
	nop			;f20d	00 	. 
	nop			;f20e	00 	. 
lf20fh:
	nop			;f20f	00 	. 
	nop			;f210	00 	. 
	nop			;f211	00 	. 
	inc bc			;f212	03 	. 
	nop			;f213	00 	. 
	nop			;f214	00 	. 
	nop			;f215	00 	. 
	nop			;f216	00 	. 
	nop			;f217	00 	. 
	nop			;f218	00 	. 
	nop			;f219	00 	. 
	nop			;f21a	00 	. 
	nop			;f21b	00 	. 
	nop			;f21c	00 	. 
	nop			;f21d	00 	. 
	nop			;f21e	00 	. 
	nop			;f21f	00 	. 
	nop			;f220	00 	. 
	nop			;f221	00 	. 
	nop			;f222	00 	. 
	nop			;f223	00 	. 
	nop			;f224	00 	. 
	nop			;f225	00 	. 
	nop			;f226	00 	. 
	nop			;f227	00 	. 
	nop			;f228	00 	. 
	nop			;f229	00 	. 
	nop			;f22a	00 	. 
	nop			;f22b	00 	. 
	nop			;f22c	00 	. 
	nop			;f22d	00 	. 
	nop			;f22e	00 	. 
	nop			;f22f	00 	. 
	nop			;f230	00 	. 
	nop			;f231	00 	. 
	nop			;f232	00 	. 
	nop			;f233	00 	. 
	nop			;f234	00 	. 
	nop			;f235	00 	. 
	nop			;f236	00 	. 
	nop			;f237	00 	. 
	nop			;f238	00 	. 
	nop			;f239	00 	. 
	nop			;f23a	00 	. 
	nop			;f23b	00 	. 
	nop			;f23c	00 	. 
	nop			;f23d	00 	. 
	nop			;f23e	00 	. 
	nop			;f23f	00 	. 
	nop			;f240	00 	. 
	nop			;f241	00 	. 
	nop			;f242	00 	. 
	nop			;f243	00 	. 
	nop			;f244	00 	. 
	nop			;f245	00 	. 
	nop			;f246	00 	. 
	nop			;f247	00 	. 
	nop			;f248	00 	. 
	nop			;f249	00 	. 
	nop			;f24a	00 	. 
	nop			;f24b	00 	. 
	nop			;f24c	00 	. 
	nop			;f24d	00 	. 
	nop			;f24e	00 	. 
	nop			;f24f	00 	. 
	nop			;f250	00 	. 
	nop			;f251	00 	. 
	nop			;f252	00 	. 
	nop			;f253	00 	. 
	nop			;f254	00 	. 
	nop			;f255	00 	. 
	nop			;f256	00 	. 
	nop			;f257	00 	. 
	nop			;f258	00 	. 
	nop			;f259	00 	. 
	nop			;f25a	00 	. 
	nop			;f25b	00 	. 
	nop			;f25c	00 	. 
	nop			;f25d	00 	. 
	inc b			;f25e	04 	. 
	nop			;f25f	00 	. 
	nop			;f260	00 	. 
	nop			;f261	00 	. 
	nop			;f262	00 	. 
	inc b			;f263	04 	. 
	nop			;f264	00 	. 
	nop			;f265	00 	. 
	nop			;f266	00 	. 
	nop			;f267	00 	. 
	nop			;f268	00 	. 
	nop			;f269	00 	. 
	nop			;f26a	00 	. 
	nop			;f26b	00 	. 
	nop			;f26c	00 	. 
	nop			;f26d	00 	. 
	nop			;f26e	00 	. 
	inc bc			;f26f	03 	. 
	inc bc			;f270	03 	. 
	nop			;f271	00 	. 
	nop			;f272	00 	. 
	nop			;f273	00 	. 
	nop			;f274	00 	. 
	nop			;f275	00 	. 
	nop			;f276	00 	. 
	nop			;f277	00 	. 
	nop			;f278	00 	. 
	nop			;f279	00 	. 
	nop			;f27a	00 	. 
	nop			;f27b	00 	. 
	nop			;f27c	00 	. 
	nop			;f27d	00 	. 
	nop			;f27e	00 	. 
	inc bc			;f27f	03 	. 
	inc bc			;f280	03 	. 
	nop			;f281	00 	. 
	nop			;f282	00 	. 
	nop			;f283	00 	. 
	nop			;f284	00 	. 
	rlca			;f285	07 	. 
	nop			;f286	00 	. 
	nop			;f287	00 	. 
	nop			;f288	00 	. 
	nop			;f289	00 	. 
	nop			;f28a	00 	. 
	nop			;f28b	00 	. 
	nop			;f28c	00 	. 
	nop			;f28d	00 	. 
	nop			;f28e	00 	. 
	nop			;f28f	00 	. 
	nop			;f290	00 	. 
	nop			;f291	00 	. 
	inc bc			;f292	03 	. 
	nop			;f293	00 	. 
	nop			;f294	00 	. 
	nop			;f295	00 	. 
	nop			;f296	00 	. 
	nop			;f297	00 	. 
	nop			;f298	00 	. 
	nop			;f299	00 	. 
	nop			;f29a	00 	. 
	nop			;f29b	00 	. 
	nop			;f29c	00 	. 
	nop			;f29d	00 	. 
	nop			;f29e	00 	. 
	nop			;f29f	00 	. 
	nop			;f2a0	00 	. 
	nop			;f2a1	00 	. 
	nop			;f2a2	00 	. 
	nop			;f2a3	00 	. 
	nop			;f2a4	00 	. 
	nop			;f2a5	00 	. 
	nop			;f2a6	00 	. 
	nop			;f2a7	00 	. 
	nop			;f2a8	00 	. 
	nop			;f2a9	00 	. 
	nop			;f2aa	00 	. 
	nop			;f2ab	00 	. 
	nop			;f2ac	00 	. 
	nop			;f2ad	00 	. 
	nop			;f2ae	00 	. 
	nop			;f2af	00 	. 
	nop			;f2b0	00 	. 
	ld bc,00101h		;f2b1	01 01 01 	. . . 
	ld bc,00101h		;f2b4	01 01 01 	. . . 
	ld bc,00001h		;f2b7	01 01 00 	. . . 
	nop			;f2ba	00 	. 
	nop			;f2bb	00 	. 
	nop			;f2bc	00 	. 
	nop			;f2bd	00 	. 
	nop			;f2be	00 	. 
	nop			;f2bf	00 	. 
	nop			;f2c0	00 	. 
	nop			;f2c1	00 	. 
	nop			;f2c2	00 	. 
	nop			;f2c3	00 	. 
	nop			;f2c4	00 	. 
	nop			;f2c5	00 	. 
	nop			;f2c6	00 	. 
	nop			;f2c7	00 	. 
	nop			;f2c8	00 	. 
	nop			;f2c9	00 	. 
	nop			;f2ca	00 	. 
	nop			;f2cb	00 	. 
	nop			;f2cc	00 	. 
	nop			;f2cd	00 	. 
	nop			;f2ce	00 	. 
	nop			;f2cf	00 	. 
	nop			;f2d0	00 	. 
	nop			;f2d1	00 	. 
	nop			;f2d2	00 	. 
	nop			;f2d3	00 	. 
	nop			;f2d4	00 	. 
	nop			;f2d5	00 	. 
	nop			;f2d6	00 	. 
	nop			;f2d7	00 	. 
	nop			;f2d8	00 	. 
	nop			;f2d9	00 	. 
	nop			;f2da	00 	. 
	nop			;f2db	00 	. 
	nop			;f2dc	00 	. 
	nop			;f2dd	00 	. 
	inc b			;f2de	04 	. 
	inc b			;f2df	04 	. 
	rlca			;f2e0	07 	. 
lf2e1h:
	inc b			;f2e1	04 	. 
	inc b			;f2e2	04 	. 
	inc b			;f2e3	04 	. 
	nop			;f2e4	00 	. 
	nop			;f2e5	00 	. 
	nop			;f2e6	00 	. 
	nop			;f2e7	00 	. 
	nop			;f2e8	00 	. 
	nop			;f2e9	00 	. 
	nop			;f2ea	00 	. 
	nop			;f2eb	00 	. 
	nop			;f2ec	00 	. 
	nop			;f2ed	00 	. 
	nop			;f2ee	00 	. 
	ld bc,00001h		;f2ef	01 01 00 	. . . 
	nop			;f2f2	00 	. 
	nop			;f2f3	00 	. 
	nop			;f2f4	00 	. 
	nop			;f2f5	00 	. 
	nop			;f2f6	00 	. 
	nop			;f2f7	00 	. 
	nop			;f2f8	00 	. 
	nop			;f2f9	00 	. 
	nop			;f2fa	00 	. 
	nop			;f2fb	00 	. 
	nop			;f2fc	00 	. 
	nop			;f2fd	00 	. 
	nop			;f2fe	00 	. 
	inc bc			;f2ff	03 	. 
	rlca			;f300	07 	. 
	nop			;f301	00 	. 
	nop			;f302	00 	. 
	nop			;f303	00 	. 
	nop			;f304	00 	. 
	rlca			;f305	07 	. 
	nop			;f306	00 	. 
	nop			;f307	00 	. 
	nop			;f308	00 	. 
	nop			;f309	00 	. 
	nop			;f30a	00 	. 
	nop			;f30b	00 	. 
	nop			;f30c	00 	. 
	nop			;f30d	00 	. 
	nop			;f30e	00 	. 
	nop			;f30f	00 	. 
	nop			;f310	00 	. 
	nop			;f311	00 	. 
	nop			;f312	00 	. 
	nop			;f313	00 	. 
	nop			;f314	00 	. 
	nop			;f315	00 	. 
	nop			;f316	00 	. 
	nop			;f317	00 	. 
	nop			;f318	00 	. 
	nop			;f319	00 	. 
	nop			;f31a	00 	. 
	nop			;f31b	00 	. 
	nop			;f31c	00 	. 
	nop			;f31d	00 	. 
	nop			;f31e	00 	. 
	nop			;f31f	00 	. 
	nop			;f320	00 	. 
	nop			;f321	00 	. 
	nop			;f322	00 	. 
	nop			;f323	00 	. 
	nop			;f324	00 	. 
	nop			;f325	00 	. 
	nop			;f326	00 	. 
	nop			;f327	00 	. 
	nop			;f328	00 	. 
	nop			;f329	00 	. 
	nop			;f32a	00 	. 
	nop			;f32b	00 	. 
	nop			;f32c	00 	. 
	nop			;f32d	00 	. 
	nop			;f32e	00 	. 
	nop			;f32f	00 	. 
	nop			;f330	00 	. 
	ld bc,00000h		;f331	01 00 00 	. . . 
	nop			;f334	00 	. 
	nop			;f335	00 	. 
	nop			;f336	00 	. 
	nop			;f337	00 	. 
	ld bc,00000h		;f338	01 00 00 	. . . 
	nop			;f33b	00 	. 
	nop			;f33c	00 	. 
	nop			;f33d	00 	. 
	nop			;f33e	00 	. 
	nop			;f33f	00 	. 
	nop			;f340	00 	. 
	nop			;f341	00 	. 
	nop			;f342	00 	. 
	nop			;f343	00 	. 
	nop			;f344	00 	. 
	nop			;f345	00 	. 
	nop			;f346	00 	. 
	nop			;f347	00 	. 
	nop			;f348	00 	. 
	nop			;f349	00 	. 
	nop			;f34a	00 	. 
	nop			;f34b	00 	. 
	nop			;f34c	00 	. 
	nop			;f34d	00 	. 
	nop			;f34e	00 	. 
	nop			;f34f	00 	. 
	nop			;f350	00 	. 
	nop			;f351	00 	. 
	nop			;f352	00 	. 
	nop			;f353	00 	. 
	nop			;f354	00 	. 
	nop			;f355	00 	. 
	nop			;f356	00 	. 
	nop			;f357	00 	. 
	nop			;f358	00 	. 
	nop			;f359	00 	. 
	nop			;f35a	00 	. 
	nop			;f35b	00 	. 
	nop			;f35c	00 	. 
	nop			;f35d	00 	. 
	nop			;f35e	00 	. 
	nop			;f35f	00 	. 
	nop			;f360	00 	. 
	nop			;f361	00 	. 
	nop			;f362	00 	. 
	nop			;f363	00 	. 
	nop			;f364	00 	. 
	nop			;f365	00 	. 
	nop			;f366	00 	. 
	nop			;f367	00 	. 
	nop			;f368	00 	. 
	nop			;f369	00 	. 
	nop			;f36a	00 	. 
	nop			;f36b	00 	. 
	nop			;f36c	00 	. 
	nop			;f36d	00 	. 
	nop			;f36e	00 	. 
	nop			;f36f	00 	. 
	nop			;f370	00 	. 
	nop			;f371	00 	. 
	nop			;f372	00 	. 
	nop			;f373	00 	. 
	nop			;f374	00 	. 
	nop			;f375	00 	. 
	nop			;f376	00 	. 
	nop			;f377	00 	. 
	nop			;f378	00 	. 
	nop			;f379	00 	. 
	nop			;f37a	00 	. 
	nop			;f37b	00 	. 
	nop			;f37c	00 	. 
	nop			;f37d	00 	. 
	nop			;f37e	00 	. 
	rlca			;f37f	07 	. 
	rrca			;f380	0f 	. 
	nop			;f381	00 	. 
	nop			;f382	00 	. 
	nop			;f383	00 	. 
	nop			;f384	00 	. 
	rlca			;f385	07 	. 
	nop			;f386	00 	. 
	nop			;f387	00 	. 
	nop			;f388	00 	. 
	nop			;f389	00 	. 
	nop			;f38a	00 	. 
	nop			;f38b	00 	. 
	nop			;f38c	00 	. 
	nop			;f38d	00 	. 
	nop			;f38e	00 	. 
	nop			;f38f	00 	. 
	nop			;f390	00 	. 
	nop			;f391	00 	. 
	nop			;f392	00 	. 
	nop			;f393	00 	. 
	nop			;f394	00 	. 
	nop			;f395	00 	. 
	nop			;f396	00 	. 
	nop			;f397	00 	. 
	nop			;f398	00 	. 
	nop			;f399	00 	. 
	nop			;f39a	00 	. 
	nop			;f39b	00 	. 
	nop			;f39c	00 	. 
	nop			;f39d	00 	. 
	nop			;f39e	00 	. 
	nop			;f39f	00 	. 
	nop			;f3a0	00 	. 
	nop			;f3a1	00 	. 
	nop			;f3a2	00 	. 
	nop			;f3a3	00 	. 
	nop			;f3a4	00 	. 
	nop			;f3a5	00 	. 
	nop			;f3a6	00 	. 
	nop			;f3a7	00 	. 
	nop			;f3a8	00 	. 
	nop			;f3a9	00 	. 
	nop			;f3aa	00 	. 
	nop			;f3ab	00 	. 
	nop			;f3ac	00 	. 
	nop			;f3ad	00 	. 
	nop			;f3ae	00 	. 
	nop			;f3af	00 	. 
	nop			;f3b0	00 	. 
	ld bc,00000h		;f3b1	01 00 00 	. . . 
	nop			;f3b4	00 	. 
	nop			;f3b5	00 	. 
	nop			;f3b6	00 	. 
	nop			;f3b7	00 	. 
	ld bc,00000h		;f3b8	01 00 00 	. . . 
	nop			;f3bb	00 	. 
	nop			;f3bc	00 	. 
	nop			;f3bd	00 	. 
	nop			;f3be	00 	. 
	nop			;f3bf	00 	. 
	nop			;f3c0	00 	. 
	nop			;f3c1	00 	. 
	nop			;f3c2	00 	. 
	nop			;f3c3	00 	. 
	nop			;f3c4	00 	. 
	nop			;f3c5	00 	. 
	nop			;f3c6	00 	. 
	nop			;f3c7	00 	. 
	nop			;f3c8	00 	. 
	nop			;f3c9	00 	. 
	nop			;f3ca	00 	. 
	nop			;f3cb	00 	. 
	nop			;f3cc	00 	. 
	nop			;f3cd	00 	. 
	nop			;f3ce	00 	. 
	nop			;f3cf	00 	. 
	nop			;f3d0	00 	. 
	nop			;f3d1	00 	. 
	nop			;f3d2	00 	. 
	nop			;f3d3	00 	. 
	nop			;f3d4	00 	. 
	nop			;f3d5	00 	. 
	nop			;f3d6	00 	. 
	nop			;f3d7	00 	. 
	nop			;f3d8	00 	. 
	nop			;f3d9	00 	. 
	nop			;f3da	00 	. 
	nop			;f3db	00 	. 
	nop			;f3dc	00 	. 
	nop			;f3dd	00 	. 
	nop			;f3de	00 	. 
	nop			;f3df	00 	. 
	nop			;f3e0	00 	. 
	nop			;f3e1	00 	. 
	nop			;f3e2	00 	. 
	nop			;f3e3	00 	. 
	nop			;f3e4	00 	. 
	nop			;f3e5	00 	. 
	nop			;f3e6	00 	. 
	nop			;f3e7	00 	. 
	nop			;f3e8	00 	. 
	nop			;f3e9	00 	. 
	nop			;f3ea	00 	. 
	nop			;f3eb	00 	. 
	nop			;f3ec	00 	. 
	nop			;f3ed	00 	. 
	nop			;f3ee	00 	. 
	nop			;f3ef	00 	. 
	nop			;f3f0	00 	. 
	nop			;f3f1	00 	. 
	nop			;f3f2	00 	. 
	nop			;f3f3	00 	. 
	nop			;f3f4	00 	. 
	nop			;f3f5	00 	. 
	nop			;f3f6	00 	. 
	nop			;f3f7	00 	. 
	nop			;f3f8	00 	. 
	nop			;f3f9	00 	. 
	nop			;f3fa	00 	. 
	nop			;f3fb	00 	. 
	nop			;f3fc	00 	. 
	nop			;f3fd	00 	. 
	nop			;f3fe	00 	. 
	inc bc			;f3ff	03 	. 
	rrca			;f400	0f 	. 
	nop			;f401	00 	. 
	nop			;f402	00 	. 
	nop			;f403	00 	. 
	nop			;f404	00 	. 
	inc bc			;f405	03 	. 
	nop			;f406	00 	. 
	nop			;f407	00 	. 
	nop			;f408	00 	. 
	nop			;f409	00 	. 
	nop			;f40a	00 	. 
	nop			;f40b	00 	. 
	nop			;f40c	00 	. 
	nop			;f40d	00 	. 
	nop			;f40e	00 	. 
	nop			;f40f	00 	. 
	nop			;f410	00 	. 
	nop			;f411	00 	. 
	nop			;f412	00 	. 
	nop			;f413	00 	. 
	nop			;f414	00 	. 
	nop			;f415	00 	. 
	nop			;f416	00 	. 
	nop			;f417	00 	. 
	nop			;f418	00 	. 
	inc bc			;f419	03 	. 
	dec hl			;f41a	2b 	+ 
	ld a,03eh		;f41b	3e 3e 	> > 
	dec hl			;f41d	2b 	+ 
	nop			;f41e	00 	. 
	nop			;f41f	00 	. 
	nop			;f420	00 	. 
	nop			;f421	00 	. 
	nop			;f422	00 	. 
	nop			;f423	00 	. 
	nop			;f424	00 	. 
	nop			;f425	00 	. 
	nop			;f426	00 	. 
	nop			;f427	00 	. 
	nop			;f428	00 	. 
	nop			;f429	00 	. 
	nop			;f42a	00 	. 
	nop			;f42b	00 	. 
	nop			;f42c	00 	. 
	nop			;f42d	00 	. 
	nop			;f42e	00 	. 
	nop			;f42f	00 	. 
	nop			;f430	00 	. 
	ld bc,00000h		;f431	01 00 00 	. . . 
	nop			;f434	00 	. 
	nop			;f435	00 	. 
	nop			;f436	00 	. 
	nop			;f437	00 	. 
	ld bc,00000h		;f438	01 00 00 	. . . 
	nop			;f43b	00 	. 
	nop			;f43c	00 	. 
	nop			;f43d	00 	. 
	nop			;f43e	00 	. 
	nop			;f43f	00 	. 
	nop			;f440	00 	. 
	nop			;f441	00 	. 
	nop			;f442	00 	. 
	nop			;f443	00 	. 
	nop			;f444	00 	. 
	nop			;f445	00 	. 
	nop			;f446	00 	. 
	nop			;f447	00 	. 
	nop			;f448	00 	. 
	nop			;f449	00 	. 
	nop			;f44a	00 	. 
	nop			;f44b	00 	. 
	nop			;f44c	00 	. 
	nop			;f44d	00 	. 
	nop			;f44e	00 	. 
	nop			;f44f	00 	. 
	nop			;f450	00 	. 
	nop			;f451	00 	. 
	nop			;f452	00 	. 
	nop			;f453	00 	. 
	nop			;f454	00 	. 
	nop			;f455	00 	. 
	nop			;f456	00 	. 
	nop			;f457	00 	. 
	nop			;f458	00 	. 
	nop			;f459	00 	. 
	nop			;f45a	00 	. 
	nop			;f45b	00 	. 
	nop			;f45c	00 	. 
	nop			;f45d	00 	. 
	nop			;f45e	00 	. 
	nop			;f45f	00 	. 
	nop			;f460	00 	. 
	nop			;f461	00 	. 
	nop			;f462	00 	. 
	nop			;f463	00 	. 
	nop			;f464	00 	. 
	nop			;f465	00 	. 
	nop			;f466	00 	. 
	nop			;f467	00 	. 
	nop			;f468	00 	. 
	nop			;f469	00 	. 
	nop			;f46a	00 	. 
	nop			;f46b	00 	. 
	nop			;f46c	00 	. 
	nop			;f46d	00 	. 
	nop			;f46e	00 	. 
	nop			;f46f	00 	. 
	nop			;f470	00 	. 
	nop			;f471	00 	. 
	nop			;f472	00 	. 
	nop			;f473	00 	. 
	nop			;f474	00 	. 
	nop			;f475	00 	. 
	nop			;f476	00 	. 
	nop			;f477	00 	. 
	nop			;f478	00 	. 
	nop			;f479	00 	. 
	nop			;f47a	00 	. 
	nop			;f47b	00 	. 
	nop			;f47c	00 	. 
	nop			;f47d	00 	. 
	nop			;f47e	00 	. 
	inc bc			;f47f	03 	. 
	rlca			;f480	07 	. 
	nop			;f481	00 	. 
	nop			;f482	00 	. 
	nop			;f483	00 	. 
	nop			;f484	00 	. 
	inc bc			;f485	03 	. 
	nop			;f486	00 	. 
	nop			;f487	00 	. 
	nop			;f488	00 	. 
	nop			;f489	00 	. 
	nop			;f48a	00 	. 
	nop			;f48b	00 	. 
	nop			;f48c	00 	. 
	nop			;f48d	00 	. 
	nop			;f48e	00 	. 
	nop			;f48f	00 	. 
	nop			;f490	00 	. 
	nop			;f491	00 	. 
	nop			;f492	00 	. 
	nop			;f493	00 	. 
	nop			;f494	00 	. 
	nop			;f495	00 	. 
	nop			;f496	00 	. 
	nop			;f497	00 	. 
	nop			;f498	00 	. 
	ld bc,0323eh		;f499	01 3e 32 	. > 2 
	jr nz,lf4dch		;f49c	20 3e 	  > 
	nop			;f49e	00 	. 
	nop			;f49f	00 	. 
	nop			;f4a0	00 	. 
	nop			;f4a1	00 	. 
	nop			;f4a2	00 	. 
	nop			;f4a3	00 	. 
	nop			;f4a4	00 	. 
	nop			;f4a5	00 	. 
	nop			;f4a6	00 	. 
	nop			;f4a7	00 	. 
	nop			;f4a8	00 	. 
	nop			;f4a9	00 	. 
	nop			;f4aa	00 	. 
	nop			;f4ab	00 	. 
	nop			;f4ac	00 	. 
	nop			;f4ad	00 	. 
	nop			;f4ae	00 	. 
	nop			;f4af	00 	. 
	nop			;f4b0	00 	. 
	ld bc,00101h		;f4b1	01 01 01 	. . . 
	ld bc,00101h		;f4b4	01 01 01 	. . . 
	ld bc,00001h		;f4b7	01 01 00 	. . . 
	nop			;f4ba	00 	. 
	nop			;f4bb	00 	. 
	nop			;f4bc	00 	. 
	nop			;f4bd	00 	. 
	nop			;f4be	00 	. 
	nop			;f4bf	00 	. 
	nop			;f4c0	00 	. 
	nop			;f4c1	00 	. 
	nop			;f4c2	00 	. 
	nop			;f4c3	00 	. 
	ld bc,00101h		;f4c4	01 01 01 	. . . 
	ld bc,00101h		;f4c7	01 01 01 	. . . 
	ld bc,00000h		;f4ca	01 00 00 	. . . 
	nop			;f4cd	00 	. 
	nop			;f4ce	00 	. 
	nop			;f4cf	00 	. 
	nop			;f4d0	00 	. 
	nop			;f4d1	00 	. 
	nop			;f4d2	00 	. 
	nop			;f4d3	00 	. 
	nop			;f4d4	00 	. 
	nop			;f4d5	00 	. 
	nop			;f4d6	00 	. 
	nop			;f4d7	00 	. 
	nop			;f4d8	00 	. 
	nop			;f4d9	00 	. 
	nop			;f4da	00 	. 
	nop			;f4db	00 	. 
lf4dch:
	nop			;f4dc	00 	. 
	nop			;f4dd	00 	. 
	nop			;f4de	00 	. 
	nop			;f4df	00 	. 
	nop			;f4e0	00 	. 
	nop			;f4e1	00 	. 
	nop			;f4e2	00 	. 
	nop			;f4e3	00 	. 
	nop			;f4e4	00 	. 
	nop			;f4e5	00 	. 
	nop			;f4e6	00 	. 
	nop			;f4e7	00 	. 
	nop			;f4e8	00 	. 
	nop			;f4e9	00 	. 
	nop			;f4ea	00 	. 
	nop			;f4eb	00 	. 
	nop			;f4ec	00 	. 
	nop			;f4ed	00 	. 
	nop			;f4ee	00 	. 
	nop			;f4ef	00 	. 
	nop			;f4f0	00 	. 
	nop			;f4f1	00 	. 
	nop			;f4f2	00 	. 
	nop			;f4f3	00 	. 
	nop			;f4f4	00 	. 
lf4f5h:
	nop			;f4f5	00 	. 
	nop			;f4f6	00 	. 
	nop			;f4f7	00 	. 
	nop			;f4f8	00 	. 
	nop			;f4f9	00 	. 
	nop			;f4fa	00 	. 
	nop			;f4fb	00 	. 
	nop			;f4fc	00 	. 
	nop			;f4fd	00 	. 
	nop			;f4fe	00 	. 
	rlca			;f4ff	07 	. 
lf500h:
	rlca			;f500	07 	. 
	nop			;f501	00 	. 
	nop			;f502	00 	. 
	nop			;f503	00 	. 
	nop			;f504	00 	. 
	inc bc			;f505	03 	. 
	nop			;f506	00 	. 
	nop			;f507	00 	. 
	nop			;f508	00 	. 
	nop			;f509	00 	. 
	nop			;f50a	00 	. 
	nop			;f50b	00 	. 
	nop			;f50c	00 	. 
	nop			;f50d	00 	. 
	nop			;f50e	00 	. 
	nop			;f50f	00 	. 
	nop			;f510	00 	. 
	nop			;f511	00 	. 
	nop			;f512	00 	. 
	nop			;f513	00 	. 
	nop			;f514	00 	. 
	nop			;f515	00 	. 
	nop			;f516	00 	. 
	nop			;f517	00 	. 
	nop			;f518	00 	. 
	nop			;f519	00 	. 
	dec hl			;f51a	2b 	+ 
	ld a,03eh		;f51b	3e 3e 	> > 
	dec hl			;f51d	2b 	+ 
	nop			;f51e	00 	. 
	nop			;f51f	00 	. 
	nop			;f520	00 	. 
	nop			;f521	00 	. 
	nop			;f522	00 	. 
	nop			;f523	00 	. 
	nop			;f524	00 	. 
	nop			;f525	00 	. 
	nop			;f526	00 	. 
	nop			;f527	00 	. 
	nop			;f528	00 	. 
	nop			;f529	00 	. 
	nop			;f52a	00 	. 
	nop			;f52b	00 	. 
	nop			;f52c	00 	. 
	nop			;f52d	00 	. 
	nop			;f52e	00 	. 
	nop			;f52f	00 	. 
	nop			;f530	00 	. 
	nop			;f531	00 	. 
	nop			;f532	00 	. 
	nop			;f533	00 	. 
	nop			;f534	00 	. 
	nop			;f535	00 	. 
	nop			;f536	00 	. 
	nop			;f537	00 	. 
	nop			;f538	00 	. 
	nop			;f539	00 	. 
lf53ah:
	nop			;f53a	00 	. 
	nop			;f53b	00 	. 
	nop			;f53c	00 	. 
	nop			;f53d	00 	. 
	nop			;f53e	00 	. 
	nop			;f53f	00 	. 
	nop			;f540	00 	. 
	nop			;f541	00 	. 
	nop			;f542	00 	. 
	nop			;f543	00 	. 
	ld bc,00101h		;f544	01 01 01 	. . . 
	ld bc,00101h		;f547	01 01 01 	. . . 
	ld bc,00000h		;f54a	01 00 00 	. . . 
	nop			;f54d	00 	. 
	nop			;f54e	00 	. 
	nop			;f54f	00 	. 
	nop			;f550	00 	. 
	nop			;f551	00 	. 
	nop			;f552	00 	. 
	nop			;f553	00 	. 
	nop			;f554	00 	. 
	nop			;f555	00 	. 
	nop			;f556	00 	. 
	nop			;f557	00 	. 
	nop			;f558	00 	. 
	nop			;f559	00 	. 
	nop			;f55a	00 	. 
	nop			;f55b	00 	. 
	nop			;f55c	00 	. 
	nop			;f55d	00 	. 
	nop			;f55e	00 	. 
	nop			;f55f	00 	. 
	nop			;f560	00 	. 
	nop			;f561	00 	. 
	nop			;f562	00 	. 
	nop			;f563	00 	. 
	nop			;f564	00 	. 
	nop			;f565	00 	. 
	nop			;f566	00 	. 
	nop			;f567	00 	. 
	nop			;f568	00 	. 
	nop			;f569	00 	. 
	nop			;f56a	00 	. 
	nop			;f56b	00 	. 
	nop			;f56c	00 	. 
	nop			;f56d	00 	. 
	nop			;f56e	00 	. 
	nop			;f56f	00 	. 
	nop			;f570	00 	. 
	nop			;f571	00 	. 
	nop			;f572	00 	. 
	nop			;f573	00 	. 
	nop			;f574	00 	. 
	nop			;f575	00 	. 
	nop			;f576	00 	. 
	nop			;f577	00 	. 
	nop			;f578	00 	. 
	nop			;f579	00 	. 
	nop			;f57a	00 	. 
	nop			;f57b	00 	. 
	nop			;f57c	00 	. 
	nop			;f57d	00 	. 
	nop			;f57e	00 	. 
	rra			;f57f	1f 	. 
	rlca			;f580	07 	. 
	nop			;f581	00 	. 
	nop			;f582	00 	. 
	nop			;f583	00 	. 
	nop			;f584	00 	. 
	inc bc			;f585	03 	. 
	nop			;f586	00 	. 
	nop			;f587	00 	. 
	nop			;f588	00 	. 
	nop			;f589	00 	. 
	nop			;f58a	00 	. 
	nop			;f58b	00 	. 
	nop			;f58c	00 	. 
	nop			;f58d	00 	. 
	nop			;f58e	00 	. 
	nop			;f58f	00 	. 
	nop			;f590	00 	. 
	nop			;f591	00 	. 
	nop			;f592	00 	. 
	nop			;f593	00 	. 
	nop			;f594	00 	. 
	nop			;f595	00 	. 
	nop			;f596	00 	. 
	nop			;f597	00 	. 
	nop			;f598	00 	. 
	nop			;f599	00 	. 
	nop			;f59a	00 	. 
	jr nz,lf59dh		;f59b	20 00 	  . 
lf59dh:
	nop			;f59d	00 	. 
	nop			;f59e	00 	. 
	nop			;f59f	00 	. 
	nop			;f5a0	00 	. 
	nop			;f5a1	00 	. 
	nop			;f5a2	00 	. 
	nop			;f5a3	00 	. 
	nop			;f5a4	00 	. 
	nop			;f5a5	00 	. 
	nop			;f5a6	00 	. 
	nop			;f5a7	00 	. 
	nop			;f5a8	00 	. 
	nop			;f5a9	00 	. 
	nop			;f5aa	00 	. 
	nop			;f5ab	00 	. 
	nop			;f5ac	00 	. 
	nop			;f5ad	00 	. 
	nop			;f5ae	00 	. 
	nop			;f5af	00 	. 
	nop			;f5b0	00 	. 
	nop			;f5b1	00 	. 
	nop			;f5b2	00 	. 
	nop			;f5b3	00 	. 
	nop			;f5b4	00 	. 
	nop			;f5b5	00 	. 
	nop			;f5b6	00 	. 
	nop			;f5b7	00 	. 
	nop			;f5b8	00 	. 
	nop			;f5b9	00 	. 
	nop			;f5ba	00 	. 
	nop			;f5bb	00 	. 
	nop			;f5bc	00 	. 
	nop			;f5bd	00 	. 
	nop			;f5be	00 	. 
	nop			;f5bf	00 	. 
	nop			;f5c0	00 	. 
	nop			;f5c1	00 	. 
	nop			;f5c2	00 	. 
	nop			;f5c3	00 	. 
	ld bc,00101h		;f5c4	01 01 01 	. . . 
	ld bc,00101h		;f5c7	01 01 01 	. . . 
	ld bc,00000h		;f5ca	01 00 00 	. . . 
	nop			;f5cd	00 	. 
	ld bc,00703h		;f5ce	01 03 07 	. . . 
	rrca			;f5d1	0f 	. 
	rra			;f5d2	1f 	. 
	ccf			;f5d3	3f 	? 
	ccf			;f5d4	3f 	? 
	nop			;f5d5	00 	. 
	nop			;f5d6	00 	. 
	nop			;f5d7	00 	. 
	nop			;f5d8	00 	. 
	nop			;f5d9	00 	. 
	nop			;f5da	00 	. 
	nop			;f5db	00 	. 
	nop			;f5dc	00 	. 
	nop			;f5dd	00 	. 
	nop			;f5de	00 	. 
	nop			;f5df	00 	. 
	nop			;f5e0	00 	. 
	nop			;f5e1	00 	. 
	nop			;f5e2	00 	. 
	nop			;f5e3	00 	. 
	nop			;f5e4	00 	. 
	nop			;f5e5	00 	. 
	nop			;f5e6	00 	. 
	nop			;f5e7	00 	. 
	nop			;f5e8	00 	. 
	nop			;f5e9	00 	. 
	nop			;f5ea	00 	. 
	nop			;f5eb	00 	. 
	nop			;f5ec	00 	. 
	nop			;f5ed	00 	. 
	nop			;f5ee	00 	. 
	nop			;f5ef	00 	. 
	nop			;f5f0	00 	. 
	nop			;f5f1	00 	. 
	nop			;f5f2	00 	. 
	nop			;f5f3	00 	. 
	nop			;f5f4	00 	. 
	nop			;f5f5	00 	. 
	nop			;f5f6	00 	. 
	nop			;f5f7	00 	. 
	nop			;f5f8	00 	. 
	nop			;f5f9	00 	. 
	nop			;f5fa	00 	. 
	nop			;f5fb	00 	. 
	nop			;f5fc	00 	. 
	nop			;f5fd	00 	. 
	nop			;f5fe	00 	. 
	dec sp			;f5ff	3b 	; 
	inc bc			;f600	03 	. 
	nop			;f601	00 	. 
	nop			;f602	00 	. 
	nop			;f603	00 	. 
	nop			;f604	00 	. 
	inc bc			;f605	03 	. 
	nop			;f606	00 	. 
	nop			;f607	00 	. 
	nop			;f608	00 	. 
	nop			;f609	00 	. 
	nop			;f60a	00 	. 
	nop			;f60b	00 	. 
	nop			;f60c	00 	. 
	nop			;f60d	00 	. 
	nop			;f60e	00 	. 
	nop			;f60f	00 	. 
	nop			;f610	00 	. 
	nop			;f611	00 	. 
	nop			;f612	00 	. 
	nop			;f613	00 	. 
	nop			;f614	00 	. 
	nop			;f615	00 	. 
	nop			;f616	00 	. 
	nop			;f617	00 	. 
	nop			;f618	00 	. 
	nop			;f619	00 	. 
	nop			;f61a	00 	. 
	jr nz,lf61dh		;f61b	20 00 	  . 
lf61dh:
	nop			;f61d	00 	. 
	nop			;f61e	00 	. 
	nop			;f61f	00 	. 
	nop			;f620	00 	. 
	nop			;f621	00 	. 
	nop			;f622	00 	. 
	nop			;f623	00 	. 
	nop			;f624	00 	. 
	nop			;f625	00 	. 
	nop			;f626	00 	. 
	nop			;f627	00 	. 
	nop			;f628	00 	. 
	nop			;f629	00 	. 
	nop			;f62a	00 	. 
	nop			;f62b	00 	. 
	nop			;f62c	00 	. 
	nop			;f62d	00 	. 
	nop			;f62e	00 	. 
	nop			;f62f	00 	. 
	nop			;f630	00 	. 
	nop			;f631	00 	. 
	nop			;f632	00 	. 
	nop			;f633	00 	. 
	nop			;f634	00 	. 
	nop			;f635	00 	. 
	nop			;f636	00 	. 
	nop			;f637	00 	. 
	nop			;f638	00 	. 
	nop			;f639	00 	. 
	nop			;f63a	00 	. 
	nop			;f63b	00 	. 
	nop			;f63c	00 	. 
	nop			;f63d	00 	. 
	nop			;f63e	00 	. 
	nop			;f63f	00 	. 
	nop			;f640	00 	. 
	nop			;f641	00 	. 
	nop			;f642	00 	. 
	nop			;f643	00 	. 
	nop			;f644	00 	. 
	nop			;f645	00 	. 
	nop			;f646	00 	. 
	nop			;f647	00 	. 
	nop			;f648	00 	. 
	nop			;f649	00 	. 
	nop			;f64a	00 	. 
	nop			;f64b	00 	. 
	nop			;f64c	00 	. 
	nop			;f64d	00 	. 
	ld bc,00402h		;f64e	01 02 04 	. . . 
	ex af,af'			;f651	08 	. 
	djnz lf674h		;f652	10 20 	.   
	ccf			;f654	3f 	? 
	nop			;f655	00 	. 
	nop			;f656	00 	. 
	nop			;f657	00 	. 
	nop			;f658	00 	. 
	nop			;f659	00 	. 
	nop			;f65a	00 	. 
	nop			;f65b	00 	. 
	nop			;f65c	00 	. 
	nop			;f65d	00 	. 
	nop			;f65e	00 	. 
	nop			;f65f	00 	. 
	nop			;f660	00 	. 
	nop			;f661	00 	. 
	nop			;f662	00 	. 
	nop			;f663	00 	. 
	nop			;f664	00 	. 
	nop			;f665	00 	. 
	nop			;f666	00 	. 
	nop			;f667	00 	. 
	nop			;f668	00 	. 
	nop			;f669	00 	. 
	nop			;f66a	00 	. 
	nop			;f66b	00 	. 
	nop			;f66c	00 	. 
	nop			;f66d	00 	. 
	nop			;f66e	00 	. 
	nop			;f66f	00 	. 
	nop			;f670	00 	. 
	nop			;f671	00 	. 
	nop			;f672	00 	. 
	nop			;f673	00 	. 
lf674h:
	nop			;f674	00 	. 
	nop			;f675	00 	. 
	nop			;f676	00 	. 
	nop			;f677	00 	. 
	nop			;f678	00 	. 
	nop			;f679	00 	. 
	nop			;f67a	00 	. 
	nop			;f67b	00 	. 
	nop			;f67c	00 	. 
	nop			;f67d	00 	. 
	nop			;f67e	00 	. 
	dec sp			;f67f	3b 	; 
	inc bc			;f680	03 	. 
	nop			;f681	00 	. 
	nop			;f682	00 	. 
	nop			;f683	00 	. 
	nop			;f684	00 	. 
	inc bc			;f685	03 	. 
	nop			;f686	00 	. 
	nop			;f687	00 	. 
	nop			;f688	00 	. 
	nop			;f689	00 	. 
	nop			;f68a	00 	. 
	nop			;f68b	00 	. 
	nop			;f68c	00 	. 
	nop			;f68d	00 	. 
	nop			;f68e	00 	. 
	nop			;f68f	00 	. 
	nop			;f690	00 	. 
	nop			;f691	00 	. 
	nop			;f692	00 	. 
	nop			;f693	00 	. 
	nop			;f694	00 	. 
	nop			;f695	00 	. 
	nop			;f696	00 	. 
	nop			;f697	00 	. 
	nop			;f698	00 	. 
	nop			;f699	00 	. 
	nop			;f69a	00 	. 
	jr nz,lf69dh		;f69b	20 00 	  . 
lf69dh:
	nop			;f69d	00 	. 
	nop			;f69e	00 	. 
	nop			;f69f	00 	. 
	nop			;f6a0	00 	. 
	nop			;f6a1	00 	. 
	nop			;f6a2	00 	. 
	nop			;f6a3	00 	. 
	nop			;f6a4	00 	. 
	nop			;f6a5	00 	. 
	nop			;f6a6	00 	. 
	nop			;f6a7	00 	. 
	nop			;f6a8	00 	. 
	nop			;f6a9	00 	. 
	nop			;f6aa	00 	. 
	nop			;f6ab	00 	. 
	nop			;f6ac	00 	. 
	nop			;f6ad	00 	. 
	nop			;f6ae	00 	. 
	nop			;f6af	00 	. 
	nop			;f6b0	00 	. 
	nop			;f6b1	00 	. 
	nop			;f6b2	00 	. 
	nop			;f6b3	00 	. 
	nop			;f6b4	00 	. 
	nop			;f6b5	00 	. 
	nop			;f6b6	00 	. 
	nop			;f6b7	00 	. 
	nop			;f6b8	00 	. 
	nop			;f6b9	00 	. 
	nop			;f6ba	00 	. 
	nop			;f6bb	00 	. 
	nop			;f6bc	00 	. 
	nop			;f6bd	00 	. 
	nop			;f6be	00 	. 
	nop			;f6bf	00 	. 
	nop			;f6c0	00 	. 
	nop			;f6c1	00 	. 
	nop			;f6c2	00 	. 
	nop			;f6c3	00 	. 
	nop			;f6c4	00 	. 
	nop			;f6c5	00 	. 
	nop			;f6c6	00 	. 
	nop			;f6c7	00 	. 
	nop			;f6c8	00 	. 
	nop			;f6c9	00 	. 
	nop			;f6ca	00 	. 
	nop			;f6cb	00 	. 
	nop			;f6cc	00 	. 
	nop			;f6cd	00 	. 
	ld bc,00402h		;f6ce	01 02 04 	. . . 
	ex af,af'			;f6d1	08 	. 
	djnz lf6f4h		;f6d2	10 20 	.   
	ccf			;f6d4	3f 	? 
	nop			;f6d5	00 	. 
	nop			;f6d6	00 	. 
	nop			;f6d7	00 	. 
	nop			;f6d8	00 	. 
	nop			;f6d9	00 	. 
	nop			;f6da	00 	. 
	nop			;f6db	00 	. 
	nop			;f6dc	00 	. 
	nop			;f6dd	00 	. 
	nop			;f6de	00 	. 
	nop			;f6df	00 	. 
	nop			;f6e0	00 	. 
	nop			;f6e1	00 	. 
	nop			;f6e2	00 	. 
	nop			;f6e3	00 	. 
	nop			;f6e4	00 	. 
	nop			;f6e5	00 	. 
	nop			;f6e6	00 	. 
	nop			;f6e7	00 	. 
	nop			;f6e8	00 	. 
	nop			;f6e9	00 	. 
	nop			;f6ea	00 	. 
	nop			;f6eb	00 	. 
	nop			;f6ec	00 	. 
	nop			;f6ed	00 	. 
	nop			;f6ee	00 	. 
	nop			;f6ef	00 	. 
	nop			;f6f0	00 	. 
	nop			;f6f1	00 	. 
	nop			;f6f2	00 	. 
	nop			;f6f3	00 	. 
lf6f4h:
	nop			;f6f4	00 	. 
	nop			;f6f5	00 	. 
	nop			;f6f6	00 	. 
	nop			;f6f7	00 	. 
	nop			;f6f8	00 	. 
	nop			;f6f9	00 	. 
	nop			;f6fa	00 	. 
	nop			;f6fb	00 	. 
	nop			;f6fc	00 	. 
	nop			;f6fd	00 	. 
	nop			;f6fe	00 	. 
	rra			;f6ff	1f 	. 
	rlca			;f700	07 	. 
	nop			;f701	00 	. 
	nop			;f702	00 	. 
	nop			;f703	00 	. 
	nop			;f704	00 	. 
	inc bc			;f705	03 	. 
	nop			;f706	00 	. 
	nop			;f707	00 	. 
	nop			;f708	00 	. 
	nop			;f709	00 	. 
	nop			;f70a	00 	. 
	nop			;f70b	00 	. 
	nop			;f70c	00 	. 
	nop			;f70d	00 	. 
	nop			;f70e	00 	. 
	nop			;f70f	00 	. 
	nop			;f710	00 	. 
	nop			;f711	00 	. 
	nop			;f712	00 	. 
	nop			;f713	00 	. 
	nop			;f714	00 	. 
	nop			;f715	00 	. 
	nop			;f716	00 	. 
	nop			;f717	00 	. 
	nop			;f718	00 	. 
	nop			;f719	00 	. 
	nop			;f71a	00 	. 
	jr nz,lf73dh		;f71b	20 20 	    
	jr nz,lf73fh		;f71d	20 20 	    
	nop			;f71f	00 	. 
	nop			;f720	00 	. 
	nop			;f721	00 	. 
	nop			;f722	00 	. 
	nop			;f723	00 	. 
	nop			;f724	00 	. 
	nop			;f725	00 	. 
	nop			;f726	00 	. 
	nop			;f727	00 	. 
	nop			;f728	00 	. 
	nop			;f729	00 	. 
	nop			;f72a	00 	. 
	nop			;f72b	00 	. 
	nop			;f72c	00 	. 
	nop			;f72d	00 	. 
	nop			;f72e	00 	. 
	nop			;f72f	00 	. 
	nop			;f730	00 	. 
	ld bc,00101h		;f731	01 01 01 	. . . 
	ld bc,00101h		;f734	01 01 01 	. . . 
	ld bc,00001h		;f737	01 01 00 	. . . 
	nop			;f73a	00 	. 
	nop			;f73b	00 	. 
	nop			;f73c	00 	. 
lf73dh:
	nop			;f73d	00 	. 
	nop			;f73e	00 	. 
lf73fh:
	nop			;f73f	00 	. 
	nop			;f740	00 	. 
	nop			;f741	00 	. 
	nop			;f742	00 	. 
	nop			;f743	00 	. 
	nop			;f744	00 	. 
	nop			;f745	00 	. 
	nop			;f746	00 	. 
	nop			;f747	00 	. 
	nop			;f748	00 	. 
	nop			;f749	00 	. 
	nop			;f74a	00 	. 
	nop			;f74b	00 	. 
	nop			;f74c	00 	. 
	nop			;f74d	00 	. 
	ld bc,00402h		;f74e	01 02 04 	. . . 
	ex af,af'			;f751	08 	. 
	djnz lf774h		;f752	10 20 	.   
	ccf			;f754	3f 	? 
	nop			;f755	00 	. 
	nop			;f756	00 	. 
	nop			;f757	00 	. 
	nop			;f758	00 	. 
	nop			;f759	00 	. 
	nop			;f75a	00 	. 
	nop			;f75b	00 	. 
	nop			;f75c	00 	. 
	nop			;f75d	00 	. 
	nop			;f75e	00 	. 
	nop			;f75f	00 	. 
	nop			;f760	00 	. 
	nop			;f761	00 	. 
	nop			;f762	00 	. 
	nop			;f763	00 	. 
	nop			;f764	00 	. 
	nop			;f765	00 	. 
	nop			;f766	00 	. 
	nop			;f767	00 	. 
	nop			;f768	00 	. 
	nop			;f769	00 	. 
	nop			;f76a	00 	. 
	nop			;f76b	00 	. 
	nop			;f76c	00 	. 
	nop			;f76d	00 	. 
	nop			;f76e	00 	. 
	nop			;f76f	00 	. 
	nop			;f770	00 	. 
	nop			;f771	00 	. 
	nop			;f772	00 	. 
	nop			;f773	00 	. 
lf774h:
	nop			;f774	00 	. 
	nop			;f775	00 	. 
	nop			;f776	00 	. 
	nop			;f777	00 	. 
	nop			;f778	00 	. 
	nop			;f779	00 	. 
	nop			;f77a	00 	. 
	nop			;f77b	00 	. 
	nop			;f77c	00 	. 
	nop			;f77d	00 	. 
	nop			;f77e	00 	. 
	rlca			;f77f	07 	. 
	inc bc			;f780	03 	. 
	nop			;f781	00 	. 
	nop			;f782	00 	. 
	nop			;f783	00 	. 
	nop			;f784	00 	. 
	inc bc			;f785	03 	. 
	nop			;f786	00 	. 
	nop			;f787	00 	. 
	nop			;f788	00 	. 
	nop			;f789	00 	. 
	nop			;f78a	00 	. 
	nop			;f78b	00 	. 
	nop			;f78c	00 	. 
	nop			;f78d	00 	. 
	nop			;f78e	00 	. 
	nop			;f78f	00 	. 
	nop			;f790	00 	. 
	nop			;f791	00 	. 
	nop			;f792	00 	. 
	nop			;f793	00 	. 
	nop			;f794	00 	. 
	nop			;f795	00 	. 
	nop			;f796	00 	. 
	nop			;f797	00 	. 
	nop			;f798	00 	. 
	nop			;f799	00 	. 
	nop			;f79a	00 	. 
	nop			;f79b	00 	. 
	nop			;f79c	00 	. 
	nop			;f79d	00 	. 
	jr nz,lf7a0h		;f79e	20 00 	  . 
lf7a0h:
	nop			;f7a0	00 	. 
	nop			;f7a1	00 	. 
	nop			;f7a2	00 	. 
	nop			;f7a3	00 	. 
	nop			;f7a4	00 	. 
	nop			;f7a5	00 	. 
	nop			;f7a6	00 	. 
	nop			;f7a7	00 	. 
	nop			;f7a8	00 	. 
	nop			;f7a9	00 	. 
	nop			;f7aa	00 	. 
	nop			;f7ab	00 	. 
	nop			;f7ac	00 	. 
	nop			;f7ad	00 	. 
	nop			;f7ae	00 	. 
	nop			;f7af	00 	. 
	nop			;f7b0	00 	. 
	ld bc,00000h		;f7b1	01 00 00 	. . . 
	nop			;f7b4	00 	. 
	nop			;f7b5	00 	. 
	nop			;f7b6	00 	. 
	nop			;f7b7	00 	. 
	ld bc,00000h		;f7b8	01 00 00 	. . . 
	nop			;f7bb	00 	. 
	nop			;f7bc	00 	. 
	nop			;f7bd	00 	. 
	nop			;f7be	00 	. 
	nop			;f7bf	00 	. 
	nop			;f7c0	00 	. 
	nop			;f7c1	00 	. 
	nop			;f7c2	00 	. 
	nop			;f7c3	00 	. 
	nop			;f7c4	00 	. 
	nop			;f7c5	00 	. 
	nop			;f7c6	00 	. 
	nop			;f7c7	00 	. 
	nop			;f7c8	00 	. 
	nop			;f7c9	00 	. 
	nop			;f7ca	00 	. 
	nop			;f7cb	00 	. 
	nop			;f7cc	00 	. 
	nop			;f7cd	00 	. 
	ld bc,00402h		;f7ce	01 02 04 	. . . 
	ex af,af'			;f7d1	08 	. 
	djnz lf7f4h		;f7d2	10 20 	.   
	ccf			;f7d4	3f 	? 
	nop			;f7d5	00 	. 
	nop			;f7d6	00 	. 
	nop			;f7d7	00 	. 
	nop			;f7d8	00 	. 
	nop			;f7d9	00 	. 
	nop			;f7da	00 	. 
	nop			;f7db	00 	. 
	nop			;f7dc	00 	. 
	nop			;f7dd	00 	. 
	nop			;f7de	00 	. 
	nop			;f7df	00 	. 
	nop			;f7e0	00 	. 
	nop			;f7e1	00 	. 
	nop			;f7e2	00 	. 
	nop			;f7e3	00 	. 
	nop			;f7e4	00 	. 
	nop			;f7e5	00 	. 
	nop			;f7e6	00 	. 
	nop			;f7e7	00 	. 
	nop			;f7e8	00 	. 
	nop			;f7e9	00 	. 
	nop			;f7ea	00 	. 
	nop			;f7eb	00 	. 
	nop			;f7ec	00 	. 
	nop			;f7ed	00 	. 
	nop			;f7ee	00 	. 
	nop			;f7ef	00 	. 
	nop			;f7f0	00 	. 
	nop			;f7f1	00 	. 
	nop			;f7f2	00 	. 
	nop			;f7f3	00 	. 
lf7f4h:
	nop			;f7f4	00 	. 
	nop			;f7f5	00 	. 
	nop			;f7f6	00 	. 
	nop			;f7f7	00 	. 
	nop			;f7f8	00 	. 
	nop			;f7f9	00 	. 
	nop			;f7fa	00 	. 
	nop			;f7fb	00 	. 
	nop			;f7fc	00 	. 
	nop			;f7fd	00 	. 
lf7feh:
	nop			;f7fe	00 	. 
	inc bc			;f7ff	03 	. 
	inc bc			;f800	03 	. 
	nop			;f801	00 	. 
	nop			;f802	00 	. 
	nop			;f803	00 	. 
	nop			;f804	00 	. 
	inc bc			;f805	03 	. 
	nop			;f806	00 	. 
	nop			;f807	00 	. 
	nop			;f808	00 	. 
	nop			;f809	00 	. 
	nop			;f80a	00 	. 
	nop			;f80b	00 	. 
	nop			;f80c	00 	. 
	nop			;f80d	00 	. 
	nop			;f80e	00 	. 
	nop			;f80f	00 	. 
	nop			;f810	00 	. 
	nop			;f811	00 	. 
	nop			;f812	00 	. 
	nop			;f813	00 	. 
	nop			;f814	00 	. 
	nop			;f815	00 	. 
	nop			;f816	00 	. 
	nop			;f817	00 	. 
	nop			;f818	00 	. 
	nop			;f819	00 	. 
	nop			;f81a	00 	. 
	nop			;f81b	00 	. 
	nop			;f81c	00 	. 
	nop			;f81d	00 	. 
	jr nz,lf820h		;f81e	20 00 	  . 
lf820h:
	nop			;f820	00 	. 
	nop			;f821	00 	. 
	nop			;f822	00 	. 
	nop			;f823	00 	. 
	nop			;f824	00 	. 
	nop			;f825	00 	. 
	nop			;f826	00 	. 
	nop			;f827	00 	. 
	nop			;f828	00 	. 
	nop			;f829	00 	. 
	nop			;f82a	00 	. 
	nop			;f82b	00 	. 
	nop			;f82c	00 	. 
	nop			;f82d	00 	. 
	nop			;f82e	00 	. 
	nop			;f82f	00 	. 
	nop			;f830	00 	. 
	ld bc,00000h		;f831	01 00 00 	. . . 
	nop			;f834	00 	. 
	nop			;f835	00 	. 
	nop			;f836	00 	. 
	nop			;f837	00 	. 
	ld bc,00000h		;f838	01 00 00 	. . . 
	nop			;f83b	00 	. 
	nop			;f83c	00 	. 
	nop			;f83d	00 	. 
	nop			;f83e	00 	. 
	nop			;f83f	00 	. 
	nop			;f840	00 	. 
	nop			;f841	00 	. 
	nop			;f842	00 	. 
	nop			;f843	00 	. 
	nop			;f844	00 	. 
	nop			;f845	00 	. 
	nop			;f846	00 	. 
	nop			;f847	00 	. 
	nop			;f848	00 	. 
	nop			;f849	00 	. 
	nop			;f84a	00 	. 
	nop			;f84b	00 	. 
	nop			;f84c	00 	. 
	nop			;f84d	00 	. 
	ld bc,00402h		;f84e	01 02 04 	. . . 
	ex af,af'			;f851	08 	. 
	djnz lf874h		;f852	10 20 	.   
	ccf			;f854	3f 	? 
	nop			;f855	00 	. 
	nop			;f856	00 	. 
	nop			;f857	00 	. 
	nop			;f858	00 	. 
	nop			;f859	00 	. 
	nop			;f85a	00 	. 
	nop			;f85b	00 	. 
	nop			;f85c	00 	. 
	nop			;f85d	00 	. 
	nop			;f85e	00 	. 
	nop			;f85f	00 	. 
	nop			;f860	00 	. 
	nop			;f861	00 	. 
	nop			;f862	00 	. 
	nop			;f863	00 	. 
	nop			;f864	00 	. 
	nop			;f865	00 	. 
	ld bc,00703h		;f866	01 03 07 	. . . 
	rlca			;f869	07 	. 
	rlca			;f86a	07 	. 
	rlca			;f86b	07 	. 
	rlca			;f86c	07 	. 
	rlca			;f86d	07 	. 
	rlca			;f86e	07 	. 
	rlca			;f86f	07 	. 
	rlca			;f870	07 	. 
	rlca			;f871	07 	. 
	rlca			;f872	07 	. 
	rlca			;f873	07 	. 
lf874h:
	rlca			;f874	07 	. 
	rlca			;f875	07 	. 
	nop			;f876	00 	. 
	nop			;f877	00 	. 
	nop			;f878	00 	. 
	nop			;f879	00 	. 
	nop			;f87a	00 	. 
	nop			;f87b	00 	. 
	nop			;f87c	00 	. 
	nop			;f87d	00 	. 
	nop			;f87e	00 	. 
	inc bc			;f87f	03 	. 
	rlca			;f880	07 	. 
	nop			;f881	00 	. 
	nop			;f882	00 	. 
	nop			;f883	00 	. 
	nop			;f884	00 	. 
	rlca			;f885	07 	. 
	nop			;f886	00 	. 
	nop			;f887	00 	. 
	nop			;f888	00 	. 
	nop			;f889	00 	. 
	nop			;f88a	00 	. 
	nop			;f88b	00 	. 
	nop			;f88c	00 	. 
	nop			;f88d	00 	. 
	nop			;f88e	00 	. 
	nop			;f88f	00 	. 
	nop			;f890	00 	. 
	nop			;f891	00 	. 
	nop			;f892	00 	. 
	nop			;f893	00 	. 
	nop			;f894	00 	. 
	nop			;f895	00 	. 
	nop			;f896	00 	. 
	nop			;f897	00 	. 
	nop			;f898	00 	. 
	nop			;f899	00 	. 
	nop			;f89a	00 	. 
	rlca			;f89b	07 	. 
	rra			;f89c	1f 	. 
	ld a,03fh		;f89d	3e 3f 	> ? 
	nop			;f89f	00 	. 
	nop			;f8a0	00 	. 
	nop			;f8a1	00 	. 
	nop			;f8a2	00 	. 
	nop			;f8a3	00 	. 
	nop			;f8a4	00 	. 
	nop			;f8a5	00 	. 
	nop			;f8a6	00 	. 
	nop			;f8a7	00 	. 
	nop			;f8a8	00 	. 
	nop			;f8a9	00 	. 
	nop			;f8aa	00 	. 
	nop			;f8ab	00 	. 
	nop			;f8ac	00 	. 
	nop			;f8ad	00 	. 
	nop			;f8ae	00 	. 
	nop			;f8af	00 	. 
	nop			;f8b0	00 	. 
	ld bc,00000h		;f8b1	01 00 00 	. . . 
	nop			;f8b4	00 	. 
	nop			;f8b5	00 	. 
	nop			;f8b6	00 	. 
	nop			;f8b7	00 	. 
	ld bc,00000h		;f8b8	01 00 00 	. . . 
	nop			;f8bb	00 	. 
	nop			;f8bc	00 	. 
	nop			;f8bd	00 	. 
	nop			;f8be	00 	. 
	nop			;f8bf	00 	. 
	nop			;f8c0	00 	. 
	nop			;f8c1	00 	. 
	nop			;f8c2	00 	. 
	nop			;f8c3	00 	. 
	nop			;f8c4	00 	. 
	nop			;f8c5	00 	. 
	nop			;f8c6	00 	. 
	nop			;f8c7	00 	. 
	nop			;f8c8	00 	. 
	nop			;f8c9	00 	. 
	nop			;f8ca	00 	. 
	nop			;f8cb	00 	. 
	nop			;f8cc	00 	. 
	nop			;f8cd	00 	. 
	ld bc,00402h		;f8ce	01 02 04 	. . . 
	ex af,af'			;f8d1	08 	. 
	djnz $+34		;f8d2	10 20 	.   
	ccf			;f8d4	3f 	? 
	nop			;f8d5	00 	. 
	nop			;f8d6	00 	. 
	nop			;f8d7	00 	. 
	nop			;f8d8	00 	. 
	nop			;f8d9	00 	. 
	nop			;f8da	00 	. 
	nop			;f8db	00 	. 
	nop			;f8dc	00 	. 
	nop			;f8dd	00 	. 
	nop			;f8de	00 	. 
	nop			;f8df	00 	. 
	nop			;f8e0	00 	. 
	nop			;f8e1	00 	. 
	nop			;f8e2	00 	. 
	nop			;f8e3	00 	. 
	nop			;f8e4	00 	. 
	nop			;f8e5	00 	. 
	ld bc,00402h		;f8e6	01 02 04 	. . . 
	jr c,lf903h		;f8e9	38 18 	8 . 
	jr lf905h		;f8eb	18 18 	. . 
	jr lf907h		;f8ed	18 18 	. . 
	jr lf909h		;f8ef	18 18 	. . 
	jr lf90bh		;f8f1	18 18 	. . 
	jr lf92dh		;f8f3	18 38 	. 8 
	rlca			;f8f5	07 	. 
	nop			;f8f6	00 	. 
	nop			;f8f7	00 	. 
	nop			;f8f8	00 	. 
	nop			;f8f9	00 	. 
	nop			;f8fa	00 	. 
	nop			;f8fb	00 	. 
	nop			;f8fc	00 	. 
	nop			;f8fd	00 	. 
	nop			;f8fe	00 	. 
	rlca			;f8ff	07 	. 
	inc bc			;f900	03 	. 
	nop			;f901	00 	. 
	nop			;f902	00 	. 
lf903h:
	nop			;f903	00 	. 
	nop			;f904	00 	. 
lf905h:
	rlca			;f905	07 	. 
	nop			;f906	00 	. 
lf907h:
	nop			;f907	00 	. 
	nop			;f908	00 	. 
lf909h:
	nop			;f909	00 	. 
	nop			;f90a	00 	. 
lf90bh:
	nop			;f90b	00 	. 
	nop			;f90c	00 	. 
	nop			;f90d	00 	. 
	nop			;f90e	00 	. 
	nop			;f90f	00 	. 
	nop			;f910	00 	. 
	nop			;f911	00 	. 
	nop			;f912	00 	. 
	nop			;f913	00 	. 
	nop			;f914	00 	. 
	nop			;f915	00 	. 
	nop			;f916	00 	. 
	nop			;f917	00 	. 
	nop			;f918	00 	. 
	nop			;f919	00 	. 
	nop			;f91a	00 	. 
	inc bc			;f91b	03 	. 
	ld a,03fh		;f91c	3e 3f 	> ? 
	rra			;f91e	1f 	. 
	nop			;f91f	00 	. 
	nop			;f920	00 	. 
	nop			;f921	00 	. 
	nop			;f922	00 	. 
	nop			;f923	00 	. 
	nop			;f924	00 	. 
	nop			;f925	00 	. 
	nop			;f926	00 	. 
	nop			;f927	00 	. 
	nop			;f928	00 	. 
	nop			;f929	00 	. 
	nop			;f92a	00 	. 
	nop			;f92b	00 	. 
	nop			;f92c	00 	. 
lf92dh:
	nop			;f92d	00 	. 
	nop			;f92e	00 	. 
	nop			;f92f	00 	. 
	nop			;f930	00 	. 
	ld bc,00000h		;f931	01 00 00 	. . . 
	nop			;f934	00 	. 
	nop			;f935	00 	. 
	nop			;f936	00 	. 
	nop			;f937	00 	. 
	ld bc,00000h		;f938	01 00 00 	. . . 
	nop			;f93b	00 	. 
	nop			;f93c	00 	. 
	nop			;f93d	00 	. 
	nop			;f93e	00 	. 
	nop			;f93f	00 	. 
	nop			;f940	00 	. 
	nop			;f941	00 	. 
	nop			;f942	00 	. 
	nop			;f943	00 	. 
	nop			;f944	00 	. 
	nop			;f945	00 	. 
	nop			;f946	00 	. 
	nop			;f947	00 	. 
	nop			;f948	00 	. 
	nop			;f949	00 	. 
	nop			;f94a	00 	. 
	nop			;f94b	00 	. 
	nop			;f94c	00 	. 
	nop			;f94d	00 	. 
	ld bc,00402h		;f94e	01 02 04 	. . . 
	ex af,af'			;f951	08 	. 
	djnz $+34		;f952	10 20 	.   
	ccf			;f954	3f 	? 
	nop			;f955	00 	. 
	nop			;f956	00 	. 
	nop			;f957	00 	. 
	nop			;f958	00 	. 
	nop			;f959	00 	. 
	nop			;f95a	00 	. 
	nop			;f95b	00 	. 
	nop			;f95c	00 	. 
	nop			;f95d	00 	. 
	nop			;f95e	00 	. 
	nop			;f95f	00 	. 
	nop			;f960	00 	. 
	nop			;f961	00 	. 
	nop			;f962	00 	. 
	nop			;f963	00 	. 
	nop			;f964	00 	. 
	nop			;f965	00 	. 
	ld bc,00402h		;f966	01 02 04 	. . . 
	jr lf98bh		;f969	18 20 	.   
	jr nz,lf98dh		;f96b	20 20 	    
	jr nz,lf98fh		;f96d	20 20 	    
	jr nz,lf991h		;f96f	20 20 	    
	jr nz,lf993h		;f971	20 20 	    
	jr nz,lf98dh		;f973	20 18 	  . 
	rlca			;f975	07 	. 
	nop			;f976	00 	. 
	nop			;f977	00 	. 
	nop			;f978	00 	. 
	nop			;f979	00 	. 
	nop			;f97a	00 	. 
	nop			;f97b	00 	. 
	nop			;f97c	00 	. 
	nop			;f97d	00 	. 
	nop			;f97e	00 	. 
	inc bc			;f97f	03 	. 
	inc bc			;f980	03 	. 
	nop			;f981	00 	. 
	nop			;f982	00 	. 
	nop			;f983	00 	. 
	nop			;f984	00 	. 
	rlca			;f985	07 	. 
	nop			;f986	00 	. 
	nop			;f987	00 	. 
	nop			;f988	00 	. 
	nop			;f989	00 	. 
	nop			;f98a	00 	. 
lf98bh:
	nop			;f98b	00 	. 
	nop			;f98c	00 	. 
lf98dh:
	nop			;f98d	00 	. 
	nop			;f98e	00 	. 
lf98fh:
	nop			;f98f	00 	. 
	nop			;f990	00 	. 
lf991h:
	nop			;f991	00 	. 
	nop			;f992	00 	. 
lf993h:
	nop			;f993	00 	. 
	nop			;f994	00 	. 
	nop			;f995	00 	. 
	nop			;f996	00 	. 
	nop			;f997	00 	. 
	nop			;f998	00 	. 
	nop			;f999	00 	. 
	nop			;f99a	00 	. 
	inc bc			;f99b	03 	. 
	inc bc			;f99c	03 	. 
	rlca			;f99d	07 	. 
	rrca			;f99e	0f 	. 
	nop			;f99f	00 	. 
	nop			;f9a0	00 	. 
	nop			;f9a1	00 	. 
	nop			;f9a2	00 	. 
	nop			;f9a3	00 	. 
	nop			;f9a4	00 	. 
	nop			;f9a5	00 	. 
	nop			;f9a6	00 	. 
	nop			;f9a7	00 	. 
	nop			;f9a8	00 	. 
	nop			;f9a9	00 	. 
	nop			;f9aa	00 	. 
	nop			;f9ab	00 	. 
	nop			;f9ac	00 	. 
	nop			;f9ad	00 	. 
	nop			;f9ae	00 	. 
	nop			;f9af	00 	. 
	nop			;f9b0	00 	. 
	ld bc,00101h		;f9b1	01 01 01 	. . . 
	ld bc,00101h		;f9b4	01 01 01 	. . . 
	ld bc,00001h		;f9b7	01 01 00 	. . . 
	nop			;f9ba	00 	. 
	nop			;f9bb	00 	. 
	nop			;f9bc	00 	. 
	nop			;f9bd	00 	. 
	nop			;f9be	00 	. 
	nop			;f9bf	00 	. 
	nop			;f9c0	00 	. 
	nop			;f9c1	00 	. 
	nop			;f9c2	00 	. 
	nop			;f9c3	00 	. 
	nop			;f9c4	00 	. 
	nop			;f9c5	00 	. 
	nop			;f9c6	00 	. 
	nop			;f9c7	00 	. 
	ld bc,00101h		;f9c8	01 01 01 	. . . 
	ld bc,00101h		;f9cb	01 01 01 	. . . 
	ld bc,00402h		;f9ce	01 02 04 	. . . 
	ex af,af'			;f9d1	08 	. 
	djnz $+34		;f9d2	10 20 	.   
	ccf			;f9d4	3f 	? 
	nop			;f9d5	00 	. 
	nop			;f9d6	00 	. 
	nop			;f9d7	00 	. 
	nop			;f9d8	00 	. 
	nop			;f9d9	00 	. 
	nop			;f9da	00 	. 
	nop			;f9db	00 	. 
	nop			;f9dc	00 	. 
	nop			;f9dd	00 	. 
	nop			;f9de	00 	. 
	nop			;f9df	00 	. 
	nop			;f9e0	00 	. 
	nop			;f9e1	00 	. 
	nop			;f9e2	00 	. 
	nop			;f9e3	00 	. 
	nop			;f9e4	00 	. 
	nop			;f9e5	00 	. 
	ld bc,00402h		;f9e6	01 02 04 	. . . 
	jr lfa0bh		;f9e9	18 20 	.   
	jr nz,lfa0dh		;f9eb	20 20 	    
	jr nz,lfa0fh		;f9ed	20 20 	    
	jr nz,lfa11h		;f9ef	20 20 	    
	jr nz,lfa13h		;f9f1	20 20 	    
	jr nc,lf9feh		;f9f3	30 09 	0 . 
	rlca			;f9f5	07 	. 
	nop			;f9f6	00 	. 
	nop			;f9f7	00 	. 
	nop			;f9f8	00 	. 
	nop			;f9f9	00 	. 
	nop			;f9fa	00 	. 
	nop			;f9fb	00 	. 
	nop			;f9fc	00 	. 
	nop			;f9fd	00 	. 
lf9feh:
	nop			;f9fe	00 	. 
	inc bc			;f9ff	03 	. 
	rlca			;fa00	07 	. 
	nop			;fa01	00 	. 
	nop			;fa02	00 	. 
	nop			;fa03	00 	. 
	nop			;fa04	00 	. 
	rlca			;fa05	07 	. 
	nop			;fa06	00 	. 
	nop			;fa07	00 	. 
	nop			;fa08	00 	. 
	nop			;fa09	00 	. 
	nop			;fa0a	00 	. 
lfa0bh:
	nop			;fa0b	00 	. 
	nop			;fa0c	00 	. 
lfa0dh:
	nop			;fa0d	00 	. 
	nop			;fa0e	00 	. 
lfa0fh:
	nop			;fa0f	00 	. 
	nop			;fa10	00 	. 
lfa11h:
	nop			;fa11	00 	. 
	nop			;fa12	00 	. 
lfa13h:
	nop			;fa13	00 	. 
	nop			;fa14	00 	. 
	nop			;fa15	00 	. 
	nop			;fa16	00 	. 
	nop			;fa17	00 	. 
	nop			;fa18	00 	. 
	nop			;fa19	00 	. 
	nop			;fa1a	00 	. 
	nop			;fa1b	00 	. 
	nop			;fa1c	00 	. 
	nop			;fa1d	00 	. 
	nop			;fa1e	00 	. 
	nop			;fa1f	00 	. 
	nop			;fa20	00 	. 
	nop			;fa21	00 	. 
	nop			;fa22	00 	. 
	nop			;fa23	00 	. 
	nop			;fa24	00 	. 
	nop			;fa25	00 	. 
	nop			;fa26	00 	. 
	nop			;fa27	00 	. 
	nop			;fa28	00 	. 
	nop			;fa29	00 	. 
	nop			;fa2a	00 	. 
	nop			;fa2b	00 	. 
	nop			;fa2c	00 	. 
	nop			;fa2d	00 	. 
	nop			;fa2e	00 	. 
	nop			;fa2f	00 	. 
	nop			;fa30	00 	. 
	nop			;fa31	00 	. 
	nop			;fa32	00 	. 
	nop			;fa33	00 	. 
	nop			;fa34	00 	. 
	nop			;fa35	00 	. 
	nop			;fa36	00 	. 
	nop			;fa37	00 	. 
	nop			;fa38	00 	. 
	nop			;fa39	00 	. 
	nop			;fa3a	00 	. 
	nop			;fa3b	00 	. 
	nop			;fa3c	00 	. 
	nop			;fa3d	00 	. 
	nop			;fa3e	00 	. 
	nop			;fa3f	00 	. 
	nop			;fa40	00 	. 
	nop			;fa41	00 	. 
	nop			;fa42	00 	. 
	nop			;fa43	00 	. 
	nop			;fa44	00 	. 
	nop			;fa45	00 	. 
	nop			;fa46	00 	. 
	nop			;fa47	00 	. 
	inc bc			;fa48	03 	. 
	ld (bc),a			;fa49	02 	. 
	ld (bc),a			;fa4a	02 	. 
	ld (bc),a			;fa4b	02 	. 
	ld (bc),a			;fa4c	02 	. 
	ld (bc),a			;fa4d	02 	. 
	ld (bc),a			;fa4e	02 	. 
	ld (bc),a			;fa4f	02 	. 
	inc b			;fa50	04 	. 
	ex af,af'			;fa51	08 	. 
	djnz $+34		;fa52	10 20 	.   
	ccf			;fa54	3f 	? 
	nop			;fa55	00 	. 
	nop			;fa56	00 	. 
	nop			;fa57	00 	. 
	nop			;fa58	00 	. 
	nop			;fa59	00 	. 
	nop			;fa5a	00 	. 
	nop			;fa5b	00 	. 
	nop			;fa5c	00 	. 
	nop			;fa5d	00 	. 
	nop			;fa5e	00 	. 
	nop			;fa5f	00 	. 
	nop			;fa60	00 	. 
	nop			;fa61	00 	. 
	nop			;fa62	00 	. 
	nop			;fa63	00 	. 
	nop			;fa64	00 	. 
	nop			;fa65	00 	. 
	ld bc,00402h		;fa66	01 02 04 	. . . 
	jr c,lfa83h		;fa69	38 18 	8 . 
	jr lfa85h		;fa6b	18 18 	. . 
	jr lfa87h		;fa6d	18 18 	. . 
	jr lfa89h		;fa6f	18 18 	. . 
	jr lfa8bh		;fa71	18 18 	. . 
	jr lfaadh		;fa73	18 38 	. 8 
	rlca			;fa75	07 	. 
	nop			;fa76	00 	. 
	nop			;fa77	00 	. 
	nop			;fa78	00 	. 
	nop			;fa79	00 	. 
	nop			;fa7a	00 	. 
	nop			;fa7b	00 	. 
	nop			;fa7c	00 	. 
	nop			;fa7d	00 	. 
	nop			;fa7e	00 	. 
	rlca			;fa7f	07 	. 
	inc bc			;fa80	03 	. 
	nop			;fa81	00 	. 
	nop			;fa82	00 	. 
lfa83h:
	nop			;fa83	00 	. 
	nop			;fa84	00 	. 
lfa85h:
	rlca			;fa85	07 	. 
	rlca			;fa86	07 	. 
lfa87h:
	rlca			;fa87	07 	. 
	rrca			;fa88	0f 	. 
lfa89h:
	rrca			;fa89	0f 	. 
	rrca			;fa8a	0f 	. 
lfa8bh:
	rrca			;fa8b	0f 	. 
	ld c,00fh		;fa8c	0e 0f 	. . 
	rrca			;fa8e	0f 	. 
	rrca			;fa8f	0f 	. 
	rrca			;fa90	0f 	. 
	ld c,00fh		;fa91	0e 0f 	. . 
	rrca			;fa93	0f 	. 
	rrca			;fa94	0f 	. 
	nop			;fa95	00 	. 
	nop			;fa96	00 	. 
	nop			;fa97	00 	. 
	nop			;fa98	00 	. 
	nop			;fa99	00 	. 
	nop			;fa9a	00 	. 
	nop			;fa9b	00 	. 
	nop			;fa9c	00 	. 
	nop			;fa9d	00 	. 
	nop			;fa9e	00 	. 
	nop			;fa9f	00 	. 
	nop			;faa0	00 	. 
	nop			;faa1	00 	. 
	nop			;faa2	00 	. 
	nop			;faa3	00 	. 
	nop			;faa4	00 	. 
	nop			;faa5	00 	. 
	nop			;faa6	00 	. 
	nop			;faa7	00 	. 
	nop			;faa8	00 	. 
	nop			;faa9	00 	. 
	nop			;faaa	00 	. 
	nop			;faab	00 	. 
	nop			;faac	00 	. 
lfaadh:
	nop			;faad	00 	. 
	nop			;faae	00 	. 
	nop			;faaf	00 	. 
	nop			;fab0	00 	. 
	nop			;fab1	00 	. 
	nop			;fab2	00 	. 
	nop			;fab3	00 	. 
	nop			;fab4	00 	. 
	nop			;fab5	00 	. 
	nop			;fab6	00 	. 
	nop			;fab7	00 	. 
	nop			;fab8	00 	. 
	nop			;fab9	00 	. 
	nop			;faba	00 	. 
	nop			;fabb	00 	. 
	nop			;fabc	00 	. 
	nop			;fabd	00 	. 
	nop			;fabe	00 	. 
	nop			;fabf	00 	. 
	nop			;fac0	00 	. 
	nop			;fac1	00 	. 
	nop			;fac2	00 	. 
	nop			;fac3	00 	. 
	nop			;fac4	00 	. 
	nop			;fac5	00 	. 
	nop			;fac6	00 	. 
	nop			;fac7	00 	. 
	rlca			;fac8	07 	. 
	inc b			;fac9	04 	. 
	inc b			;faca	04 	. 
	inc b			;facb	04 	. 
	inc b			;facc	04 	. 
	inc b			;facd	04 	. 
	inc b			;face	04 	. 
	inc b			;facf	04 	. 
	inc b			;fad0	04 	. 
	ex af,af'			;fad1	08 	. 
	djnz lfaf4h		;fad2	10 20 	.   
	scf			;fad4	37 	7 
	nop			;fad5	00 	. 
	nop			;fad6	00 	. 
	nop			;fad7	00 	. 
	nop			;fad8	00 	. 
	nop			;fad9	00 	. 
	nop			;fada	00 	. 
	nop			;fadb	00 	. 
	nop			;fadc	00 	. 
	nop			;fadd	00 	. 
	nop			;fade	00 	. 
	nop			;fadf	00 	. 
	nop			;fae0	00 	. 
	nop			;fae1	00 	. 
	nop			;fae2	00 	. 
	nop			;fae3	00 	. 
	nop			;fae4	00 	. 
	nop			;fae5	00 	. 
	ld bc,00703h		;fae6	01 03 07 	. . . 
	rlca			;fae9	07 	. 
	rlca			;faea	07 	. 
	rlca			;faeb	07 	. 
	rlca			;faec	07 	. 
	rlca			;faed	07 	. 
	rlca			;faee	07 	. 
	rlca			;faef	07 	. 
	rlca			;faf0	07 	. 
	rlca			;faf1	07 	. 
	rlca			;faf2	07 	. 
	rlca			;faf3	07 	. 
lfaf4h:
	rlca			;faf4	07 	. 
	rlca			;faf5	07 	. 
	nop			;faf6	00 	. 
	nop			;faf7	00 	. 
	nop			;faf8	00 	. 
	nop			;faf9	00 	. 
lfafah:
	nop			;fafa	00 	. 
	nop			;fafb	00 	. 
	nop			;fafc	00 	. 
	nop			;fafd	00 	. 
	nop			;fafe	00 	. 
	inc bc			;faff	03 	. 
	inc bc			;fb00	03 	. 
	nop			;fb01	00 	. 
	nop			;fb02	00 	. 
	nop			;fb03	00 	. 
	nop			;fb04	00 	. 
	nop			;fb05	00 	. 
	nop			;fb06	00 	. 
	nop			;fb07	00 	. 
	nop			;fb08	00 	. 
	nop			;fb09	00 	. 
	nop			;fb0a	00 	. 
	inc bc			;fb0b	03 	. 
sub_fb0ch:
	ld (bc),a			;fb0c	02 	. 
	inc bc			;fb0d	03 	. 
	nop			;fb0e	00 	. 
	nop			;fb0f	00 	. 
	nop			;fb10	00 	. 
	nop			;fb11	00 	. 
	nop			;fb12	00 	. 
	nop			;fb13	00 	. 
	nop			;fb14	00 	. 
	nop			;fb15	00 	. 
	nop			;fb16	00 	. 
	nop			;fb17	00 	. 
	nop			;fb18	00 	. 
	nop			;fb19	00 	. 
	nop			;fb1a	00 	. 
	nop			;fb1b	00 	. 
	nop			;fb1c	00 	. 
	nop			;fb1d	00 	. 
	nop			;fb1e	00 	. 
	nop			;fb1f	00 	. 
	nop			;fb20	00 	. 
	nop			;fb21	00 	. 
	nop			;fb22	00 	. 
	nop			;fb23	00 	. 
	nop			;fb24	00 	. 
	nop			;fb25	00 	. 
	nop			;fb26	00 	. 
	nop			;fb27	00 	. 
	nop			;fb28	00 	. 
	nop			;fb29	00 	. 
	nop			;fb2a	00 	. 
	nop			;fb2b	00 	. 
	nop			;fb2c	00 	. 
	nop			;fb2d	00 	. 
	nop			;fb2e	00 	. 
	nop			;fb2f	00 	. 
	nop			;fb30	00 	. 
	nop			;fb31	00 	. 
	nop			;fb32	00 	. 
	nop			;fb33	00 	. 
	nop			;fb34	00 	. 
	nop			;fb35	00 	. 
	nop			;fb36	00 	. 
	nop			;fb37	00 	. 
	nop			;fb38	00 	. 
	nop			;fb39	00 	. 
	nop			;fb3a	00 	. 
	nop			;fb3b	00 	. 
	nop			;fb3c	00 	. 
	nop			;fb3d	00 	. 
	nop			;fb3e	00 	. 
	nop			;fb3f	00 	. 
	nop			;fb40	00 	. 
	nop			;fb41	00 	. 
	nop			;fb42	00 	. 
	nop			;fb43	00 	. 
	nop			;fb44	00 	. 
	nop			;fb45	00 	. 
	nop			;fb46	00 	. 
	nop			;fb47	00 	. 
	rrca			;fb48	0f 	. 
	ex af,af'			;fb49	08 	. 
	ex af,af'			;fb4a	08 	. 
	ex af,af'			;fb4b	08 	. 
	ex af,af'			;fb4c	08 	. 
	inc b			;fb4d	04 	. 
	inc c			;fb4e	0c 	. 
	rrca			;fb4f	0f 	. 
	ex af,af'			;fb50	08 	. 
	ex af,af'			;fb51	08 	. 
	jr lfb74h		;fb52	18 20 	.   
	ccf			;fb54	3f 	? 
	nop			;fb55	00 	. 
	nop			;fb56	00 	. 
	nop			;fb57	00 	. 
	nop			;fb58	00 	. 
	nop			;fb59	00 	. 
	nop			;fb5a	00 	. 
	nop			;fb5b	00 	. 
	nop			;fb5c	00 	. 
	nop			;fb5d	00 	. 
	nop			;fb5e	00 	. 
	nop			;fb5f	00 	. 
	nop			;fb60	00 	. 
	nop			;fb61	00 	. 
	nop			;fb62	00 	. 
	nop			;fb63	00 	. 
	nop			;fb64	00 	. 
	nop			;fb65	00 	. 
	nop			;fb66	00 	. 
	nop			;fb67	00 	. 
	nop			;fb68	00 	. 
	nop			;fb69	00 	. 
	nop			;fb6a	00 	. 
	nop			;fb6b	00 	. 
	nop			;fb6c	00 	. 
	nop			;fb6d	00 	. 
	nop			;fb6e	00 	. 
	nop			;fb6f	00 	. 
	nop			;fb70	00 	. 
	nop			;fb71	00 	. 
	nop			;fb72	00 	. 
	nop			;fb73	00 	. 
lfb74h:
	nop			;fb74	00 	. 
	nop			;fb75	00 	. 
	nop			;fb76	00 	. 
	nop			;fb77	00 	. 
	nop			;fb78	00 	. 
	nop			;fb79	00 	. 
	nop			;fb7a	00 	. 
	nop			;fb7b	00 	. 
	nop			;fb7c	00 	. 
	nop			;fb7d	00 	. 
	nop			;fb7e	00 	. 
	inc bc			;fb7f	03 	. 
	rlca			;fb80	07 	. 
	nop			;fb81	00 	. 
	nop			;fb82	00 	. 
	nop			;fb83	00 	. 
	nop			;fb84	00 	. 
	nop			;fb85	00 	. 
	nop			;fb86	00 	. 
	nop			;fb87	00 	. 
	nop			;fb88	00 	. 
	nop			;fb89	00 	. 
	nop			;fb8a	00 	. 
	inc bc			;fb8b	03 	. 
	ld (bc),a			;fb8c	02 	. 
	inc bc			;fb8d	03 	. 
	nop			;fb8e	00 	. 
	nop			;fb8f	00 	. 
	nop			;fb90	00 	. 
	nop			;fb91	00 	. 
	nop			;fb92	00 	. 
	nop			;fb93	00 	. 
	nop			;fb94	00 	. 
	nop			;fb95	00 	. 
	nop			;fb96	00 	. 
	nop			;fb97	00 	. 
	nop			;fb98	00 	. 
	nop			;fb99	00 	. 
	nop			;fb9a	00 	. 
	nop			;fb9b	00 	. 
	nop			;fb9c	00 	. 
	nop			;fb9d	00 	. 
	nop			;fb9e	00 	. 
	nop			;fb9f	00 	. 
	nop			;fba0	00 	. 
	nop			;fba1	00 	. 
	nop			;fba2	00 	. 
	nop			;fba3	00 	. 
	nop			;fba4	00 	. 
	nop			;fba5	00 	. 
	nop			;fba6	00 	. 
	nop			;fba7	00 	. 
	nop			;fba8	00 	. 
	nop			;fba9	00 	. 
	nop			;fbaa	00 	. 
	nop			;fbab	00 	. 
	nop			;fbac	00 	. 
	nop			;fbad	00 	. 
	nop			;fbae	00 	. 
	nop			;fbaf	00 	. 
	nop			;fbb0	00 	. 
	nop			;fbb1	00 	. 
	nop			;fbb2	00 	. 
	nop			;fbb3	00 	. 
	nop			;fbb4	00 	. 
	nop			;fbb5	00 	. 
	nop			;fbb6	00 	. 
	nop			;fbb7	00 	. 
	nop			;fbb8	00 	. 
	nop			;fbb9	00 	. 
	nop			;fbba	00 	. 
	nop			;fbbb	00 	. 
	nop			;fbbc	00 	. 
	nop			;fbbd	00 	. 
	nop			;fbbe	00 	. 
	nop			;fbbf	00 	. 
	nop			;fbc0	00 	. 
	nop			;fbc1	00 	. 
	nop			;fbc2	00 	. 
	nop			;fbc3	00 	. 
	nop			;fbc4	00 	. 
	nop			;fbc5	00 	. 
	nop			;fbc6	00 	. 
	nop			;fbc7	00 	. 
	rra			;fbc8	1f 	. 
	djnz lfbdbh		;fbc9	10 10 	. . 
	djnz lfbe5h		;fbcb	10 18 	. . 
	inc d			;fbcd	14 	. 
	inc e			;fbce	1c 	. 
	inc e			;fbcf	1c 	. 
	jr lfbe2h		;fbd0	18 10 	. . 
	djnz lfbf4h		;fbd2	10 20 	.   
	ccf			;fbd4	3f 	? 
	nop			;fbd5	00 	. 
	nop			;fbd6	00 	. 
	nop			;fbd7	00 	. 
	nop			;fbd8	00 	. 
	nop			;fbd9	00 	. 
	nop			;fbda	00 	. 
lfbdbh:
	nop			;fbdb	00 	. 
	nop			;fbdc	00 	. 
	nop			;fbdd	00 	. 
	nop			;fbde	00 	. 
	nop			;fbdf	00 	. 
	nop			;fbe0	00 	. 
	nop			;fbe1	00 	. 
lfbe2h:
	nop			;fbe2	00 	. 
	nop			;fbe3	00 	. 
	nop			;fbe4	00 	. 
lfbe5h:
	nop			;fbe5	00 	. 
	nop			;fbe6	00 	. 
	nop			;fbe7	00 	. 
	nop			;fbe8	00 	. 
	nop			;fbe9	00 	. 
	nop			;fbea	00 	. 
	nop			;fbeb	00 	. 
	nop			;fbec	00 	. 
	nop			;fbed	00 	. 
	nop			;fbee	00 	. 
	nop			;fbef	00 	. 
	nop			;fbf0	00 	. 
	nop			;fbf1	00 	. 
	nop			;fbf2	00 	. 
	nop			;fbf3	00 	. 
lfbf4h:
	nop			;fbf4	00 	. 
	nop			;fbf5	00 	. 
	nop			;fbf6	00 	. 
	nop			;fbf7	00 	. 
	nop			;fbf8	00 	. 
	nop			;fbf9	00 	. 
	nop			;fbfa	00 	. 
lfbfbh:
	nop			;fbfb	00 	. 
	nop			;fbfc	00 	. 
	nop			;fbfd	00 	. 
	nop			;fbfe	00 	. 
	rlca			;fbff	07 	. 
	inc bc			;fc00	03 	. 
sub_fc01h:
	nop			;fc01	00 	. 
	nop			;fc02	00 	. 
	nop			;fc03	00 	. 
	nop			;fc04	00 	. 
	nop			;fc05	00 	. 
	nop			;fc06	00 	. 
	nop			;fc07	00 	. 
	nop			;fc08	00 	. 
	nop			;fc09	00 	. 
	nop			;fc0a	00 	. 
	nop			;fc0b	00 	. 
	nop			;fc0c	00 	. 
	nop			;fc0d	00 	. 
	nop			;fc0e	00 	. 
	nop			;fc0f	00 	. 
	nop			;fc10	00 	. 
	nop			;fc11	00 	. 
	nop			;fc12	00 	. 
	nop			;fc13	00 	. 
	nop			;fc14	00 	. 
	nop			;fc15	00 	. 
	nop			;fc16	00 	. 
	nop			;fc17	00 	. 
	nop			;fc18	00 	. 
	nop			;fc19	00 	. 
	nop			;fc1a	00 	. 
	nop			;fc1b	00 	. 
	nop			;fc1c	00 	. 
	nop			;fc1d	00 	. 
	nop			;fc1e	00 	. 
	nop			;fc1f	00 	. 
	nop			;fc20	00 	. 
	nop			;fc21	00 	. 
	nop			;fc22	00 	. 
	nop			;fc23	00 	. 
	nop			;fc24	00 	. 
	nop			;fc25	00 	. 
	nop			;fc26	00 	. 
	nop			;fc27	00 	. 
	nop			;fc28	00 	. 
	nop			;fc29	00 	. 
	nop			;fc2a	00 	. 
	nop			;fc2b	00 	. 
	nop			;fc2c	00 	. 
	nop			;fc2d	00 	. 
	nop			;fc2e	00 	. 
	nop			;fc2f	00 	. 
	nop			;fc30	00 	. 
	nop			;fc31	00 	. 
	nop			;fc32	00 	. 
	nop			;fc33	00 	. 
	nop			;fc34	00 	. 
	nop			;fc35	00 	. 
	nop			;fc36	00 	. 
	nop			;fc37	00 	. 
	nop			;fc38	00 	. 
	nop			;fc39	00 	. 
	nop			;fc3a	00 	. 
	nop			;fc3b	00 	. 
	nop			;fc3c	00 	. 
	nop			;fc3d	00 	. 
	nop			;fc3e	00 	. 
	nop			;fc3f	00 	. 
	nop			;fc40	00 	. 
	nop			;fc41	00 	. 
	nop			;fc42	00 	. 
	nop			;fc43	00 	. 
	nop			;fc44	00 	. 
	nop			;fc45	00 	. 
	nop			;fc46	00 	. 
	nop			;fc47	00 	. 
	ccf			;fc48	3f 	? 
	jr nz,lfc78h		;fc49	20 2d 	  - 
	jr nz,lfc85h		;fc4b	20 38 	  8 
	inc h			;fc4d	24 	$ 
	inc a			;fc4e	3c 	< 
	inc a			;fc4f	3c 	< 
	add hl,sp			;fc50	39 	9 
	jr nz,lfc73h		;fc51	20 20 	    
	jr nz,lfc94h		;fc53	20 3f 	  ? 
	nop			;fc55	00 	. 
	nop			;fc56	00 	. 
	nop			;fc57	00 	. 
	nop			;fc58	00 	. 
	nop			;fc59	00 	. 
	nop			;fc5a	00 	. 
	nop			;fc5b	00 	. 
	nop			;fc5c	00 	. 
	nop			;fc5d	00 	. 
	nop			;fc5e	00 	. 
	nop			;fc5f	00 	. 
	nop			;fc60	00 	. 
	nop			;fc61	00 	. 
	nop			;fc62	00 	. 
	nop			;fc63	00 	. 
	nop			;fc64	00 	. 
	nop			;fc65	00 	. 
	nop			;fc66	00 	. 
	nop			;fc67	00 	. 
	nop			;fc68	00 	. 
	nop			;fc69	00 	. 
	nop			;fc6a	00 	. 
	nop			;fc6b	00 	. 
	nop			;fc6c	00 	. 
	nop			;fc6d	00 	. 
	nop			;fc6e	00 	. 
	nop			;fc6f	00 	. 
	nop			;fc70	00 	. 
	nop			;fc71	00 	. 
	nop			;fc72	00 	. 
lfc73h:
	nop			;fc73	00 	. 
	nop			;fc74	00 	. 
	nop			;fc75	00 	. 
	nop			;fc76	00 	. 
	nop			;fc77	00 	. 
lfc78h:
	nop			;fc78	00 	. 
	nop			;fc79	00 	. 
	nop			;fc7a	00 	. 
	nop			;fc7b	00 	. 
	nop			;fc7c	00 	. 
	nop			;fc7d	00 	. 
	nop			;fc7e	00 	. 
	inc bc			;fc7f	03 	. 
	inc bc			;fc80	03 	. 
	nop			;fc81	00 	. 
	nop			;fc82	00 	. 
	nop			;fc83	00 	. 
	nop			;fc84	00 	. 
lfc85h:
	nop			;fc85	00 	. 
	nop			;fc86	00 	. 
	nop			;fc87	00 	. 
	nop			;fc88	00 	. 
	nop			;fc89	00 	. 
	nop			;fc8a	00 	. 
	nop			;fc8b	00 	. 
	nop			;fc8c	00 	. 
	nop			;fc8d	00 	. 
	nop			;fc8e	00 	. 
	nop			;fc8f	00 	. 
	nop			;fc90	00 	. 
	nop			;fc91	00 	. 
	nop			;fc92	00 	. 
	nop			;fc93	00 	. 
lfc94h:
	nop			;fc94	00 	. 
	nop			;fc95	00 	. 
	nop			;fc96	00 	. 
	nop			;fc97	00 	. 
	nop			;fc98	00 	. 
	nop			;fc99	00 	. 
	nop			;fc9a	00 	. 
	nop			;fc9b	00 	. 
	nop			;fc9c	00 	. 
	nop			;fc9d	00 	. 
	nop			;fc9e	00 	. 
	nop			;fc9f	00 	. 
	nop			;fca0	00 	. 
	nop			;fca1	00 	. 
	nop			;fca2	00 	. 
	nop			;fca3	00 	. 
	nop			;fca4	00 	. 
	nop			;fca5	00 	. 
	nop			;fca6	00 	. 
	nop			;fca7	00 	. 
	nop			;fca8	00 	. 
	nop			;fca9	00 	. 
	nop			;fcaa	00 	. 
	nop			;fcab	00 	. 
	nop			;fcac	00 	. 
	nop			;fcad	00 	. 
	nop			;fcae	00 	. 
	nop			;fcaf	00 	. 
	nop			;fcb0	00 	. 
	nop			;fcb1	00 	. 
	nop			;fcb2	00 	. 
	nop			;fcb3	00 	. 
	nop			;fcb4	00 	. 
	nop			;fcb5	00 	. 
	nop			;fcb6	00 	. 
	nop			;fcb7	00 	. 
	nop			;fcb8	00 	. 
	nop			;fcb9	00 	. 
	nop			;fcba	00 	. 
	nop			;fcbb	00 	. 
	nop			;fcbc	00 	. 
	nop			;fcbd	00 	. 
	nop			;fcbe	00 	. 
	nop			;fcbf	00 	. 
	nop			;fcc0	00 	. 
	nop			;fcc1	00 	. 
	nop			;fcc2	00 	. 
	nop			;fcc3	00 	. 
	nop			;fcc4	00 	. 
	nop			;fcc5	00 	. 
	nop			;fcc6	00 	. 
	nop			;fcc7	00 	. 
	ccf			;fcc8	3f 	? 
	ccf			;fcc9	3f 	? 
	ccf			;fcca	3f 	? 
	ccf			;fccb	3f 	? 
	ccf			;fccc	3f 	? 
	scf			;fccd	37 	7 
	ccf			;fcce	3f 	? 
	ccf			;fccf	3f 	? 
	ccf			;fcd0	3f 	? 
	ccf			;fcd1	3f 	? 
	ccf			;fcd2	3f 	? 
	ccf			;fcd3	3f 	? 
	ccf			;fcd4	3f 	? 
	nop			;fcd5	00 	. 
	nop			;fcd6	00 	. 
	nop			;fcd7	00 	. 
	nop			;fcd8	00 	. 
	nop			;fcd9	00 	. 
	nop			;fcda	00 	. 
	nop			;fcdb	00 	. 
	nop			;fcdc	00 	. 
	nop			;fcdd	00 	. 
	nop			;fcde	00 	. 
	nop			;fcdf	00 	. 
	nop			;fce0	00 	. 
	nop			;fce1	00 	. 
	nop			;fce2	00 	. 
	nop			;fce3	00 	. 
	nop			;fce4	00 	. 
	nop			;fce5	00 	. 
	nop			;fce6	00 	. 
	nop			;fce7	00 	. 
	nop			;fce8	00 	. 
	nop			;fce9	00 	. 
	nop			;fcea	00 	. 
	nop			;fceb	00 	. 
	nop			;fcec	00 	. 
	nop			;fced	00 	. 
	nop			;fcee	00 	. 
	nop			;fcef	00 	. 
	nop			;fcf0	00 	. 
	nop			;fcf1	00 	. 
	nop			;fcf2	00 	. 
	nop			;fcf3	00 	. 
	nop			;fcf4	00 	. 
	nop			;fcf5	00 	. 
	nop			;fcf6	00 	. 
	nop			;fcf7	00 	. 
	nop			;fcf8	00 	. 
	nop			;fcf9	00 	. 
	nop			;fcfa	00 	. 
	nop			;fcfb	00 	. 
	nop			;fcfc	00 	. 
	nop			;fcfd	00 	. 
	nop			;fcfe	00 	. 
	inc bc			;fcff	03 	. 
	rlca			;fd00	07 	. 
	nop			;fd01	00 	. 
	nop			;fd02	00 	. 
	nop			;fd03	00 	. 
	nop			;fd04	00 	. 
	nop			;fd05	00 	. 
	nop			;fd06	00 	. 
	nop			;fd07	00 	. 
	nop			;fd08	00 	. 
	nop			;fd09	00 	. 
	nop			;fd0a	00 	. 
	nop			;fd0b	00 	. 
	nop			;fd0c	00 	. 
	nop			;fd0d	00 	. 
	nop			;fd0e	00 	. 
	nop			;fd0f	00 	. 
	nop			;fd10	00 	. 
	nop			;fd11	00 	. 
	nop			;fd12	00 	. 
	nop			;fd13	00 	. 
	nop			;fd14	00 	. 
	nop			;fd15	00 	. 
	nop			;fd16	00 	. 
	nop			;fd17	00 	. 
	nop			;fd18	00 	. 
	nop			;fd19	00 	. 
	nop			;fd1a	00 	. 
	nop			;fd1b	00 	. 
	nop			;fd1c	00 	. 
	nop			;fd1d	00 	. 
	nop			;fd1e	00 	. 
	nop			;fd1f	00 	. 
	nop			;fd20	00 	. 
	nop			;fd21	00 	. 
	nop			;fd22	00 	. 
	nop			;fd23	00 	. 
	nop			;fd24	00 	. 
	nop			;fd25	00 	. 
	nop			;fd26	00 	. 
	nop			;fd27	00 	. 
	nop			;fd28	00 	. 
	nop			;fd29	00 	. 
	nop			;fd2a	00 	. 
	nop			;fd2b	00 	. 
	rrca			;fd2c	0f 	. 
	rlca			;fd2d	07 	. 
	rlca			;fd2e	07 	. 
	rlca			;fd2f	07 	. 
	rra			;fd30	1f 	. 
	rlca			;fd31	07 	. 
	ld bc,00101h		;fd32	01 01 01 	. . . 
	ld bc,00101h		;fd35	01 01 01 	. . . 
	rlca			;fd38	07 	. 
	rra			;fd39	1f 	. 
	rlca			;fd3a	07 	. 
	rlca			;fd3b	07 	. 
	rlca			;fd3c	07 	. 
	rrca			;fd3d	0f 	. 
	nop			;fd3e	00 	. 
	nop			;fd3f	00 	. 
	nop			;fd40	00 	. 
	nop			;fd41	00 	. 
	nop			;fd42	00 	. 
	nop			;fd43	00 	. 
	nop			;fd44	00 	. 
	nop			;fd45	00 	. 
	nop			;fd46	00 	. 
	nop			;fd47	00 	. 
	nop			;fd48	00 	. 
	nop			;fd49	00 	. 
	nop			;fd4a	00 	. 
	nop			;fd4b	00 	. 
	nop			;fd4c	00 	. 
	inc b			;fd4d	04 	. 
	inc b			;fd4e	04 	. 
	inc b			;fd4f	04 	. 
	nop			;fd50	00 	. 
	nop			;fd51	00 	. 
	nop			;fd52	00 	. 
	nop			;fd53	00 	. 
	nop			;fd54	00 	. 
	nop			;fd55	00 	. 
	nop			;fd56	00 	. 
	nop			;fd57	00 	. 
	nop			;fd58	00 	. 
	nop			;fd59	00 	. 
	nop			;fd5a	00 	. 
	nop			;fd5b	00 	. 
	nop			;fd5c	00 	. 
	nop			;fd5d	00 	. 
	nop			;fd5e	00 	. 
	nop			;fd5f	00 	. 
	nop			;fd60	00 	. 
	nop			;fd61	00 	. 
	nop			;fd62	00 	. 
	nop			;fd63	00 	. 
	nop			;fd64	00 	. 
	nop			;fd65	00 	. 
	nop			;fd66	00 	. 
	nop			;fd67	00 	. 
	nop			;fd68	00 	. 
	nop			;fd69	00 	. 
	nop			;fd6a	00 	. 
	nop			;fd6b	00 	. 
	nop			;fd6c	00 	. 
	nop			;fd6d	00 	. 
	nop			;fd6e	00 	. 
	nop			;fd6f	00 	. 
	nop			;fd70	00 	. 
	nop			;fd71	00 	. 
	nop			;fd72	00 	. 
	nop			;fd73	00 	. 
	nop			;fd74	00 	. 
	nop			;fd75	00 	. 
	nop			;fd76	00 	. 
	nop			;fd77	00 	. 
	nop			;fd78	00 	. 
	nop			;fd79	00 	. 
	nop			;fd7a	00 	. 
	nop			;fd7b	00 	. 
	nop			;fd7c	00 	. 
	nop			;fd7d	00 	. 
	nop			;fd7e	00 	. 
	rlca			;fd7f	07 	. 
	inc bc			;fd80	03 	. 
	nop			;fd81	00 	. 
	nop			;fd82	00 	. 
	nop			;fd83	00 	. 
	nop			;fd84	00 	. 
	nop			;fd85	00 	. 
	nop			;fd86	00 	. 
	nop			;fd87	00 	. 
	nop			;fd88	00 	. 
	nop			;fd89	00 	. 
	nop			;fd8a	00 	. 
	nop			;fd8b	00 	. 
	nop			;fd8c	00 	. 
	nop			;fd8d	00 	. 
	nop			;fd8e	00 	. 
	nop			;fd8f	00 	. 
	nop			;fd90	00 	. 
	nop			;fd91	00 	. 
	nop			;fd92	00 	. 
	nop			;fd93	00 	. 
	nop			;fd94	00 	. 
	nop			;fd95	00 	. 
	nop			;fd96	00 	. 
	nop			;fd97	00 	. 
	nop			;fd98	00 	. 
	nop			;fd99	00 	. 
	nop			;fd9a	00 	. 
	nop			;fd9b	00 	. 
	nop			;fd9c	00 	. 
	nop			;fd9d	00 	. 
	nop			;fd9e	00 	. 
	nop			;fd9f	00 	. 
	nop			;fda0	00 	. 
	nop			;fda1	00 	. 
	nop			;fda2	00 	. 
	nop			;fda3	00 	. 
	nop			;fda4	00 	. 
	nop			;fda5	00 	. 
	nop			;fda6	00 	. 
	nop			;fda7	00 	. 
	nop			;fda8	00 	. 
	nop			;fda9	00 	. 
	nop			;fdaa	00 	. 
	nop			;fdab	00 	. 
	rlca			;fdac	07 	. 
	nop			;fdad	00 	. 
	nop			;fdae	00 	. 
	nop			;fdaf	00 	. 
	nop			;fdb0	00 	. 
	nop			;fdb1	00 	. 
	nop			;fdb2	00 	. 
	nop			;fdb3	00 	. 
	nop			;fdb4	00 	. 
	nop			;fdb5	00 	. 
	nop			;fdb6	00 	. 
	nop			;fdb7	00 	. 
	nop			;fdb8	00 	. 
	nop			;fdb9	00 	. 
	nop			;fdba	00 	. 
	nop			;fdbb	00 	. 
	nop			;fdbc	00 	. 
	rlca			;fdbd	07 	. 
	nop			;fdbe	00 	. 
	nop			;fdbf	00 	. 
	nop			;fdc0	00 	. 
	nop			;fdc1	00 	. 
	nop			;fdc2	00 	. 
	nop			;fdc3	00 	. 
	nop			;fdc4	00 	. 
	nop			;fdc5	00 	. 
	nop			;fdc6	00 	. 
	nop			;fdc7	00 	. 
	nop			;fdc8	00 	. 
	nop			;fdc9	00 	. 
	nop			;fdca	00 	. 
	nop			;fdcb	00 	. 
	nop			;fdcc	00 	. 
	nop			;fdcd	00 	. 
	nop			;fdce	00 	. 
	nop			;fdcf	00 	. 
	nop			;fdd0	00 	. 
	nop			;fdd1	00 	. 
	nop			;fdd2	00 	. 
	nop			;fdd3	00 	. 
	nop			;fdd4	00 	. 
	nop			;fdd5	00 	. 
	nop			;fdd6	00 	. 
	nop			;fdd7	00 	. 
	nop			;fdd8	00 	. 
	nop			;fdd9	00 	. 
	nop			;fdda	00 	. 
	nop			;fddb	00 	. 
	nop			;fddc	00 	. 
	nop			;fddd	00 	. 
	nop			;fdde	00 	. 
	nop			;fddf	00 	. 
	nop			;fde0	00 	. 
	nop			;fde1	00 	. 
	nop			;fde2	00 	. 
	nop			;fde3	00 	. 
	nop			;fde4	00 	. 
	nop			;fde5	00 	. 
	nop			;fde6	00 	. 
	nop			;fde7	00 	. 
	nop			;fde8	00 	. 
	nop			;fde9	00 	. 
	nop			;fdea	00 	. 
	nop			;fdeb	00 	. 
	nop			;fdec	00 	. 
	nop			;fded	00 	. 
lfdeeh:
	nop			;fdee	00 	. 
	nop			;fdef	00 	. 
	nop			;fdf0	00 	. 
	nop			;fdf1	00 	. 
	nop			;fdf2	00 	. 
	nop			;fdf3	00 	. 
	nop			;fdf4	00 	. 
	nop			;fdf5	00 	. 
	nop			;fdf6	00 	. 
	nop			;fdf7	00 	. 
	nop			;fdf8	00 	. 
	nop			;fdf9	00 	. 
	nop			;fdfa	00 	. 
	nop			;fdfb	00 	. 
	nop			;fdfc	00 	. 
	nop			;fdfd	00 	. 
lfdfeh:
	nop			;fdfe	00 	. 
	inc bc			;fdff	03 	. 
	inc bc			;fe00	03 	. 
	nop			;fe01	00 	. 
	nop			;fe02	00 	. 
	nop			;fe03	00 	. 
	nop			;fe04	00 	. 
	nop			;fe05	00 	. 
	nop			;fe06	00 	. 
	nop			;fe07	00 	. 
	nop			;fe08	00 	. 
	nop			;fe09	00 	. 
sub_fe0ah:
	nop			;fe0a	00 	. 
	nop			;fe0b	00 	. 
	nop			;fe0c	00 	. 
	nop			;fe0d	00 	. 
	nop			;fe0e	00 	. 
	nop			;fe0f	00 	. 
	nop			;fe10	00 	. 
	nop			;fe11	00 	. 
	nop			;fe12	00 	. 
	nop			;fe13	00 	. 
	nop			;fe14	00 	. 
	nop			;fe15	00 	. 
	nop			;fe16	00 	. 
	nop			;fe17	00 	. 
	nop			;fe18	00 	. 
	nop			;fe19	00 	. 
	nop			;fe1a	00 	. 
	nop			;fe1b	00 	. 
	nop			;fe1c	00 	. 
	nop			;fe1d	00 	. 
	nop			;fe1e	00 	. 
	nop			;fe1f	00 	. 
	nop			;fe20	00 	. 
	nop			;fe21	00 	. 
	nop			;fe22	00 	. 
	nop			;fe23	00 	. 
	nop			;fe24	00 	. 
	nop			;fe25	00 	. 
	nop			;fe26	00 	. 
	nop			;fe27	00 	. 
	nop			;fe28	00 	. 
	nop			;fe29	00 	. 
	nop			;fe2a	00 	. 
	nop			;fe2b	00 	. 
	rlca			;fe2c	07 	. 
	nop			;fe2d	00 	. 
	nop			;fe2e	00 	. 
	nop			;fe2f	00 	. 
	nop			;fe30	00 	. 
	nop			;fe31	00 	. 
	nop			;fe32	00 	. 
	nop			;fe33	00 	. 
	nop			;fe34	00 	. 
	nop			;fe35	00 	. 
	nop			;fe36	00 	. 
	nop			;fe37	00 	. 
	nop			;fe38	00 	. 
	nop			;fe39	00 	. 
lfe3ah:
	nop			;fe3a	00 	. 
	nop			;fe3b	00 	. 
	nop			;fe3c	00 	. 
	rlca			;fe3d	07 	. 
	nop			;fe3e	00 	. 
	nop			;fe3f	00 	. 
	nop			;fe40	00 	. 
	nop			;fe41	00 	. 
	nop			;fe42	00 	. 
	nop			;fe43	00 	. 
	nop			;fe44	00 	. 
	nop			;fe45	00 	. 
	nop			;fe46	00 	. 
	nop			;fe47	00 	. 
	nop			;fe48	00 	. 
	nop			;fe49	00 	. 
	nop			;fe4a	00 	. 
	nop			;fe4b	00 	. 
	nop			;fe4c	00 	. 
	nop			;fe4d	00 	. 
	nop			;fe4e	00 	. 
	nop			;fe4f	00 	. 
	nop			;fe50	00 	. 
	nop			;fe51	00 	. 
	nop			;fe52	00 	. 
	nop			;fe53	00 	. 
	nop			;fe54	00 	. 
	nop			;fe55	00 	. 
	nop			;fe56	00 	. 
	nop			;fe57	00 	. 
	nop			;fe58	00 	. 
	nop			;fe59	00 	. 
	nop			;fe5a	00 	. 
	nop			;fe5b	00 	. 
	nop			;fe5c	00 	. 
	nop			;fe5d	00 	. 
	nop			;fe5e	00 	. 
	nop			;fe5f	00 	. 
	nop			;fe60	00 	. 
	nop			;fe61	00 	. 
	nop			;fe62	00 	. 
	nop			;fe63	00 	. 
	nop			;fe64	00 	. 
	nop			;fe65	00 	. 
	nop			;fe66	00 	. 
	nop			;fe67	00 	. 
	nop			;fe68	00 	. 
	nop			;fe69	00 	. 
	nop			;fe6a	00 	. 
	nop			;fe6b	00 	. 
	nop			;fe6c	00 	. 
	nop			;fe6d	00 	. 
	nop			;fe6e	00 	. 
lfe6fh:
	nop			;fe6f	00 	. 
	nop			;fe70	00 	. 
	nop			;fe71	00 	. 
	nop			;fe72	00 	. 
	nop			;fe73	00 	. 
	nop			;fe74	00 	. 
	nop			;fe75	00 	. 
	nop			;fe76	00 	. 
	nop			;fe77	00 	. 
	nop			;fe78	00 	. 
	nop			;fe79	00 	. 
	nop			;fe7a	00 	. 
	nop			;fe7b	00 	. 
	nop			;fe7c	00 	. 
	nop			;fe7d	00 	. 
	nop			;fe7e	00 	. 
lfe7fh:
	inc bc			;fe7f	03 	. 
	rlca			;fe80	07 	. 
	nop			;fe81	00 	. 
	nop			;fe82	00 	. 
	nop			;fe83	00 	. 
	nop			;fe84	00 	. 
	nop			;fe85	00 	. 
	nop			;fe86	00 	. 
	nop			;fe87	00 	. 
	nop			;fe88	00 	. 
	nop			;fe89	00 	. 
	nop			;fe8a	00 	. 
	nop			;fe8b	00 	. 
	nop			;fe8c	00 	. 
	nop			;fe8d	00 	. 
	nop			;fe8e	00 	. 
	nop			;fe8f	00 	. 
	nop			;fe90	00 	. 
	nop			;fe91	00 	. 
	nop			;fe92	00 	. 
	nop			;fe93	00 	. 
	nop			;fe94	00 	. 
	nop			;fe95	00 	. 
	nop			;fe96	00 	. 
	nop			;fe97	00 	. 
	nop			;fe98	00 	. 
	nop			;fe99	00 	. 
	nop			;fe9a	00 	. 
	nop			;fe9b	00 	. 
	nop			;fe9c	00 	. 
	nop			;fe9d	00 	. 
	nop			;fe9e	00 	. 
	nop			;fe9f	00 	. 
	nop			;fea0	00 	. 
	nop			;fea1	00 	. 
	nop			;fea2	00 	. 
	nop			;fea3	00 	. 
	nop			;fea4	00 	. 
	nop			;fea5	00 	. 
	nop			;fea6	00 	. 
	nop			;fea7	00 	. 
	nop			;fea8	00 	. 
	nop			;fea9	00 	. 
	nop			;feaa	00 	. 
	nop			;feab	00 	. 
	rlca			;feac	07 	. 
	nop			;fead	00 	. 
	nop			;feae	00 	. 
	nop			;feaf	00 	. 
	nop			;feb0	00 	. 
	nop			;feb1	00 	. 
	nop			;feb2	00 	. 
	nop			;feb3	00 	. 
	nop			;feb4	00 	. 
	nop			;feb5	00 	. 
	nop			;feb6	00 	. 
	nop			;feb7	00 	. 
	nop			;feb8	00 	. 
	nop			;feb9	00 	. 
	nop			;feba	00 	. 
	nop			;febb	00 	. 
	nop			;febc	00 	. 
	rlca			;febd	07 	. 
	nop			;febe	00 	. 
	nop			;febf	00 	. 
	nop			;fec0	00 	. 
	nop			;fec1	00 	. 
	nop			;fec2	00 	. 
	nop			;fec3	00 	. 
	nop			;fec4	00 	. 
	nop			;fec5	00 	. 
	nop			;fec6	00 	. 
	nop			;fec7	00 	. 
	nop			;fec8	00 	. 
	nop			;fec9	00 	. 
	nop			;feca	00 	. 
	nop			;fecb	00 	. 
	nop			;fecc	00 	. 
	nop			;fecd	00 	. 
	nop			;fece	00 	. 
	nop			;fecf	00 	. 
	nop			;fed0	00 	. 
	nop			;fed1	00 	. 
	nop			;fed2	00 	. 
	nop			;fed3	00 	. 
	nop			;fed4	00 	. 
	nop			;fed5	00 	. 
	nop			;fed6	00 	. 
	nop			;fed7	00 	. 
	nop			;fed8	00 	. 
	nop			;fed9	00 	. 
	nop			;feda	00 	. 
	nop			;fedb	00 	. 
	nop			;fedc	00 	. 
	nop			;fedd	00 	. 
	nop			;fede	00 	. 
	nop			;fedf	00 	. 
	nop			;fee0	00 	. 
	nop			;fee1	00 	. 
	nop			;fee2	00 	. 
	nop			;fee3	00 	. 
	nop			;fee4	00 	. 
	nop			;fee5	00 	. 
	nop			;fee6	00 	. 
	nop			;fee7	00 	. 
	nop			;fee8	00 	. 
	nop			;fee9	00 	. 
	nop			;feea	00 	. 
	nop			;feeb	00 	. 
	nop			;feec	00 	. 
	nop			;feed	00 	. 
	nop			;feee	00 	. 
	nop			;feef	00 	. 
	nop			;fef0	00 	. 
	nop			;fef1	00 	. 
	nop			;fef2	00 	. 
	nop			;fef3	00 	. 
	nop			;fef4	00 	. 
	nop			;fef5	00 	. 
	nop			;fef6	00 	. 
	nop			;fef7	00 	. 
	nop			;fef8	00 	. 
	nop			;fef9	00 	. 
	nop			;fefa	00 	. 
	nop			;fefb	00 	. 
	nop			;fefc	00 	. 
	nop			;fefd	00 	. 
lfefeh:
	nop			;fefe	00 	. 
lfeffh:
	rlca			;feff	07 	. 
	rrca			;ff00	0f 	. 
lff01h:
	nop			;ff01	00 	. 
lff02h:
	nop			;ff02	00 	. 
	nop			;ff03	00 	. 
	nop			;ff04	00 	. 
	nop			;ff05	00 	. 
	nop			;ff06	00 	. 
	nop			;ff07	00 	. 
	nop			;ff08	00 	. 
	nop			;ff09	00 	. 
lff0ah:
	nop			;ff0a	00 	. 
	nop			;ff0b	00 	. 
	nop			;ff0c	00 	. 
	nop			;ff0d	00 	. 
	nop			;ff0e	00 	. 
	nop			;ff0f	00 	. 
	nop			;ff10	00 	. 
	nop			;ff11	00 	. 
	nop			;ff12	00 	. 
	nop			;ff13	00 	. 
	nop			;ff14	00 	. 
	nop			;ff15	00 	. 
	nop			;ff16	00 	. 
	nop			;ff17	00 	. 
	nop			;ff18	00 	. 
	nop			;ff19	00 	. 
	nop			;ff1a	00 	. 
	nop			;ff1b	00 	. 
	nop			;ff1c	00 	. 
	nop			;ff1d	00 	. 
	nop			;ff1e	00 	. 
	nop			;ff1f	00 	. 
lff20h:
	nop			;ff20	00 	. 
	nop			;ff21	00 	. 
	nop			;ff22	00 	. 
	nop			;ff23	00 	. 
	nop			;ff24	00 	. 
	nop			;ff25	00 	. 
	nop			;ff26	00 	. 
	nop			;ff27	00 	. 
	nop			;ff28	00 	. 
	nop			;ff29	00 	. 
	nop			;ff2a	00 	. 
	nop			;ff2b	00 	. 
	rlca			;ff2c	07 	. 
	nop			;ff2d	00 	. 
	nop			;ff2e	00 	. 
	nop			;ff2f	00 	. 
	nop			;ff30	00 	. 
	nop			;ff31	00 	. 
	nop			;ff32	00 	. 
	nop			;ff33	00 	. 
	nop			;ff34	00 	. 
	nop			;ff35	00 	. 
	nop			;ff36	00 	. 
	nop			;ff37	00 	. 
	nop			;ff38	00 	. 
	nop			;ff39	00 	. 
	nop			;ff3a	00 	. 
	nop			;ff3b	00 	. 
	nop			;ff3c	00 	. 
	rlca			;ff3d	07 	. 
	dec e			;ff3e	1d 	. 
	ld e,e			;ff3f	5b 	[ 
	nop			;ff40	00 	. 
	nop			;ff41	00 	. 
	nop			;ff42	00 	. 
	nop			;ff43	00 	. 
	nop			;ff44	00 	. 
	nop			;ff45	00 	. 
	nop			;ff46	00 	. 
	nop			;ff47	00 	. 
	nop			;ff48	00 	. 
	nop			;ff49	00 	. 
	nop			;ff4a	00 	. 
	nop			;ff4b	00 	. 
	nop			;ff4c	00 	. 
	nop			;ff4d	00 	. 
	nop			;ff4e	00 	. 
	nop			;ff4f	00 	. 
	nop			;ff50	00 	. 
	nop			;ff51	00 	. 
	nop			;ff52	00 	. 
	nop			;ff53	00 	. 
	nop			;ff54	00 	. 
	nop			;ff55	00 	. 
	nop			;ff56	00 	. 
	nop			;ff57	00 	. 
	nop			;ff58	00 	. 
	nop			;ff59	00 	. 
	nop			;ff5a	00 	. 
	nop			;ff5b	00 	. 
	nop			;ff5c	00 	. 
	nop			;ff5d	00 	. 
	nop			;ff5e	00 	. 
	nop			;ff5f	00 	. 
	nop			;ff60	00 	. 
	nop			;ff61	00 	. 
	nop			;ff62	00 	. 
	nop			;ff63	00 	. 
	nop			;ff64	00 	. 
	nop			;ff65	00 	. 
	nop			;ff66	00 	. 
	nop			;ff67	00 	. 
	nop			;ff68	00 	. 
	nop			;ff69	00 	. 
	nop			;ff6a	00 	. 
	nop			;ff6b	00 	. 
	nop			;ff6c	00 	. 
	nop			;ff6d	00 	. 
	nop			;ff6e	00 	. 
	nop			;ff6f	00 	. 
	nop			;ff70	00 	. 
	nop			;ff71	00 	. 
	nop			;ff72	00 	. 
	nop			;ff73	00 	. 
	nop			;ff74	00 	. 
	nop			;ff75	00 	. 
	nop			;ff76	00 	. 
	nop			;ff77	00 	. 
	nop			;ff78	00 	. 
	nop			;ff79	00 	. 
	nop			;ff7a	00 	. 
	nop			;ff7b	00 	. 
	nop			;ff7c	00 	. 
	nop			;ff7d	00 	. 
	nop			;ff7e	00 	. 
	rrca			;ff7f	0f 	. 
	ccf			;ff80	3f 	? 
	rrca			;ff81	0f 	. 
	rlca			;ff82	07 	. 
	inc bc			;ff83	03 	. 
	inc bc			;ff84	03 	. 
	rlca			;ff85	07 	. 
	inc bc			;ff86	03 	. 
	inc bc			;ff87	03 	. 
	rlca			;ff88	07 	. 
	inc bc			;ff89	03 	. 
	inc bc			;ff8a	03 	. 
	rlca			;ff8b	07 	. 
	inc bc			;ff8c	03 	. 
	inc bc			;ff8d	03 	. 
	rlca			;ff8e	07 	. 
	inc bc			;ff8f	03 	. 
	inc bc			;ff90	03 	. 
	rlca			;ff91	07 	. 
	inc bc			;ff92	03 	. 
	inc bc			;ff93	03 	. 
	rlca			;ff94	07 	. 
	rrca			;ff95	0f 	. 
	dec sp			;ff96	3b 	; 
	dec sp			;ff97	3b 	; 
	rrca			;ff98	0f 	. 
	rlca			;ff99	07 	. 
	inc bc			;ff9a	03 	. 
	inc bc			;ff9b	03 	. 
	rlca			;ff9c	07 	. 
	inc bc			;ff9d	03 	. 
	inc bc			;ff9e	03 	. 
	rlca			;ff9f	07 	. 
	inc bc			;ffa0	03 	. 
	inc bc			;ffa1	03 	. 
	rlca			;ffa2	07 	. 
	inc bc			;ffa3	03 	. 
	inc bc			;ffa4	03 	. 
	rlca			;ffa5	07 	. 
	inc bc			;ffa6	03 	. 
	inc bc			;ffa7	03 	. 
	rlca			;ffa8	07 	. 
	inc bc			;ffa9	03 	. 
	inc bc			;ffaa	03 	. 
	rlca			;ffab	07 	. 
	rrca			;ffac	0f 	. 
	rlca			;ffad	07 	. 
	nop			;ffae	00 	. 
	nop			;ffaf	00 	. 
	nop			;ffb0	00 	. 
	nop			;ffb1	00 	. 
	nop			;ffb2	00 	. 
	nop			;ffb3	00 	. 
	nop			;ffb4	00 	. 
	nop			;ffb5	00 	. 
	nop			;ffb6	00 	. 
	nop			;ffb7	00 	. 
	nop			;ffb8	00 	. 
	nop			;ffb9	00 	. 
	nop			;ffba	00 	. 
	nop			;ffbb	00 	. 
	rlca			;ffbc	07 	. 
	rrca			;ffbd	0f 	. 
	rlca			;ffbe	07 	. 
	inc bc			;ffbf	03 	. 
	inc bc			;ffc0	03 	. 
	rlca			;ffc1	07 	. 
	inc bc			;ffc2	03 	. 
	inc bc			;ffc3	03 	. 
	rlca			;ffc4	07 	. 
	inc bc			;ffc5	03 	. 
	inc bc			;ffc6	03 	. 
	rlca			;ffc7	07 	. 
	inc bc			;ffc8	03 	. 
	inc bc			;ffc9	03 	. 
	rlca			;ffca	07 	. 
	inc bc			;ffcb	03 	. 
	inc bc			;ffcc	03 	. 
	rlca			;ffcd	07 	. 
	inc bc			;ffce	03 	. 
	inc bc			;ffcf	03 	. 
	rlca			;ffd0	07 	. 
	inc bc			;ffd1	03 	. 
	inc bc			;ffd2	03 	. 
	rrca			;ffd3	0f 	. 
	rrca			;ffd4	0f 	. 
	dec bc			;ffd5	0b 	. 
	rrca			;ffd6	0f 	. 
	rrca			;ffd7	0f 	. 
	inc bc			;ffd8	03 	. 
	inc bc			;ffd9	03 	. 
	inc bc			;ffda	03 	. 
	rlca			;ffdb	07 	. 
	inc bc			;ffdc	03 	. 
	inc bc			;ffdd	03 	. 
	rlca			;ffde	07 	. 
	inc bc			;ffdf	03 	. 
	inc bc			;ffe0	03 	. 
	rlca			;ffe1	07 	. 
	inc bc			;ffe2	03 	. 
	inc bc			;ffe3	03 	. 
	rlca			;ffe4	07 	. 
	inc bc			;ffe5	03 	. 
	inc bc			;ffe6	03 	. 
	rlca			;ffe7	07 	. 
	inc bc			;ffe8	03 	. 
	inc bc			;ffe9	03 	. 
	rlca			;ffea	07 	. 
	rrca			;ffeb	0f 	. 
	dec sp			;ffec	3b 	; 
	rrca			;ffed	0f 	. 
	rlca			;ffee	07 	. 
	inc bc			;ffef	03 	. 
lfff0h:
	inc bc			;fff0	03 	. 
	rlca			;fff1	07 	. 
	inc bc			;fff2	03 	. 
	inc bc			;fff3	03 	. 
	rlca			;fff4	07 	. 
	inc bc			;fff5	03 	. 
	inc bc			;fff6	03 	. 
	rlca			;fff7	07 	. 
	inc bc			;fff8	03 	. 
	inc bc			;fff9	03 	. 
	rlca			;fffa	07 	. 
	inc bc			;fffb	03 	. 
	inc bc			;fffc	03 	. 
	rlca			;fffd	07 	. 
	rrca			;fffe	0f 	. 
lffffh:
	ccf			;ffff	3f 	? 
