	.arch armv7-a
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 2
	.file	"vvi.c"
	.text
	.syntax unified
	.syntax unified
	.thumb
	.syntax unified
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vi_compat_ioctl, %function
vi_compat_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	vi_compat_ioctl, .-vi_compat_ioctl
	.align	1
	.global	vvi_get_version
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_get_version, %function
vvi_get_version:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #112
	ldr	r3, [r0, #128]
	mov	r4, r1
	movs	r1, #0
	add	r0, r4, #12
	movs	r5, #0
	ldr	r6, [r3, #160]
	bl	memset
	movs	r3, #1
	strb	r5, [r4, #1]
	strb	r3, [r4]
	movs	r3, #21
	strb	r5, [r4, #2]
	strb	r3, [r4, #4]
	strb	r5, [r4, #3]
	strb	r5, [r4, #5]
	strb	r5, [r4, #6]
	strb	r5, [r4, #7]
	strb	r5, [r4, #8]
	strb	r5, [r4, #9]
	strb	r5, [r4, #10]
	strb	r5, [r4, #11]
	ldr	r0, [r6]
	bl	strlen
	movs	r3, #20
	strb	r5, [r4, #53]
	strb	r3, [r4, #52]
	movs	r3, #17
	strb	r5, [r4, #54]
	strb	r5, [r4, #55]
	strb	r3, [r4, #88]
	strb	r5, [r4, #89]
	strb	r5, [r4, #90]
	strb	r5, [r4, #91]
	cmp	r0, #31
	str	r0, [r4, #12]	@ unaligned
	bls	.L3
	movs	r3, #31
	strb	r5, [r4, #13]
	strb	r3, [r4, #12]
	strb	r5, [r4, #14]
	strb	r5, [r4, #15]
.L3:
	ldr	r2, [r4, #12]	@ unaligned
	add	r0, r4, #16
	ldr	r1, [r6]
	bl	strncpy
	ldr	r2, [r4, #52]	@ unaligned
	ldr	r1, .L4
	add	r0, r4, #56
	bl	strncpy
	ldr	r2, [r4, #88]	@ unaligned
	ldr	r1, .L4+4
	add	r0, r4, #92
	bl	strncpy
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.fnend
	.size	vvi_get_version, .-vvi_get_version
	.global	__aeabi_uidiv
	.global	__aeabi_uidivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	get_new_wrap_line, %function
get_new_wrap_line:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r7, r0
	mov	r1, r0
	.pad #24
	sub	sp, sp, #24
	mov	r8, r2
	mul	r0, r3, r2
	mov	r6, r3
	bl	__aeabi_uidiv
	movs	r3, #241
	ldr	r2, .L13
	movs	r1, #4
	mov	r4, r0
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r0, #8
	strd	r5, r8, [sp, #16]
	strd	r6, r7, [sp, #8]
	ldr	r3, .L13+4
	bl	vlog
	cmp	r4, r5
	bcs	.L9
.L8:
	mov	r1, r4
	mov	r0, r5
	bl	__aeabi_uidivmod
	and	r3, r4, #1
	orrs	r3, r1, r3
	beq	.L6
	subs	r4, r4, #1
	b	.L8
.L9:
	mov	r4, r5
.L6:
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	.align	2
.L13:
	.word	.LC2
	.word	.LANCHOR0
	.fnend
	.size	get_new_wrap_line, .-get_new_wrap_line
	.align	1
	.global	vvi_node_set_dev_status
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_set_dev_status, %function
vvi_node_set_dev_status:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #16
	ldr	r3, [r1, #204]	@ unaligned
	ldr	r4, [r1]	@ unaligned
	cmp	r3, #220
	ldr	r2, [r0, #128]
	beq	.L16
	movw	r3, #563
	ldr	r2, .L25
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L25+4
	movs	r0, #8
	bl	vlog
.L23:
	mov	r4, #-1
	b	.L15
.L16:
	adds	r0, r4, #1
	bne	.L18
	ldr	r5, [r1, #4]	@ unaligned
	cmp	r5, #2
	bls	.L19
	movs	r3, #3
	strd	r5, r3, [sp, #4]
	movw	r3, #569
.L24:
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L25+4
	movs	r0, #8
	ldr	r2, .L25+8
	bl	vlog
.L15:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L19:
	ldr	r0, [r1, #8]	@ unaligned
	cmp	r0, #5
	bls	.L20
	movs	r3, #6
	strd	r5, r3, [sp, #4]
	movw	r3, #574
	b	.L24
.L20:
	mov	r4, #1320
	ldr	r6, [r1, #208]	@ unaligned
	muls	r4, r5, r4
	mla	r4, r3, r0, r4
	add	r4, r4, r2
	str	r6, [r4, #1160]
	ldr	r3, [r1, #200]	@ unaligned
	str	r3, [r4, #1152]
.L22:
	movs	r4, #0
	b	.L15
.L18:
	cmp	r4, #2
	bls	.L21
	movs	r3, #3
	ldr	r2, .L25+12
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #581
	movs	r0, #8
	str	r3, [sp]
	ldr	r3, .L25+4
	bl	vlog
	b	.L23
.L21:
	mla	r4, r3, r4, r2
	ldr	r1, [r1, #208]	@ unaligned
	str	r1, [r4, #500]
	b	.L22
.L26:
	.align	2
.L25:
	.word	.LC3
	.word	.LANCHOR0+18
	.word	.LC4
	.word	.LC5
	.fnend
	.size	vvi_node_set_dev_status, .-vvi_node_set_dev_status
	.align	1
	.global	vvi_node_get_status
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_get_status, %function
vvi_node_get_status:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	ldr	r3, [r1, #16]	@ unaligned
	.pad #20
	sub	sp, sp, #20
	cmp	r3, #136
	beq	.L28
	movw	r3, #357
	ldr	r2, .L34
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L34+4
	movs	r0, #8
	bl	vlog
.L33:
	mov	r0, #-1
	b	.L27
.L28:
	mov	r3, #360
	ldr	r2, .L34+8
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L34+4
	movs	r0, #8
	bl	vlog
	ldr	r2, [r7, #4]	@ unaligned
	ldr	r1, [r7]	@ unaligned
	movs	r0, #8
	bl	vsys_get_node_from_map
	cmp	r0, #0
	beq	.L33
	ldr	r4, [r0, #60]
	movs	r1, #5
	ldr	r2, .L34+12
	movs	r0, #8
	ldr	r8, .L34+4
	movs	r6, #0
	ldr	r3, [r4]
	ldr	r9, .L34+20
	str	r3, [sp, #4]
	movw	r3, #365
	str	r3, [sp]
	ldr	r3, .L34+4
	bl	vlog
	ldr	r3, [r4, #76]!
	ldr	r5, [r3], #-36
	subs	r5, r5, #36
.L30:
	add	r2, r3, #36
	cmp	r2, r4
	bne	.L32
	movw	r3, #375
	ldr	r2, .L34+16
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L34+4
	movs	r0, #8
	bl	vlog
	movs	r0, #0
.L27:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L32:
	ldr	r2, [r3, #16]
	cmp	r6, #7
	it	le
	addle	r1, r7, r6, lsl #2
	mov	r0, #8
	itt	le
	addle	r6, r6, #1
	strle	r2, [r1, #20]	@ unaligned
	movs	r1, #5
	strd	r3, r2, [sp, #4]
	mov	r3, #372
	mov	r2, r9
	str	r3, [sp]
	mov	r3, r8
	bl	vlog
	ldr	r2, [r5, #36]
	mov	r3, r5
	sub	r5, r2, #36
	b	.L30
.L35:
	.align	2
.L34:
	.word	.LC6
	.word	.LANCHOR0+42
	.word	.LC7
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.fnend
	.size	vvi_node_get_status, .-vvi_node_get_status
	.align	1
	.global	vvi_node_stop
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_stop, %function
vvi_node_stop:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #16
	mov	r5, r1
	ldr	r3, [r1, #28]	@ unaligned
	ldr	r6, [r0, #128]
	cmp	r3, #200
	beq	.L37
	mov	r3, #326
	ldr	r2, .L47
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L47+4
	movs	r0, #8
	bl	vlog
	mov	r0, #-1
.L36:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L37:
	ldr	r2, [r1, #8]	@ unaligned
	movs	r0, #8
	ldr	r1, [r1]	@ unaligned
	bl	vsys_get_node_from_map
	mov	r4, r0
	cbz	r0, .L39
	ldr	r3, [r5, #8]	@ unaligned
	movs	r1, #4
	ldr	r2, .L47+8
	movs	r0, #8
	str	r3, [sp, #8]
	ldr	r3, [r5]	@ unaligned
	str	r3, [sp, #4]
	mov	r3, #332
	str	r3, [sp]
	ldr	r3, .L47+4
	bl	vlog
	movs	r1, #1
	mov	r0, r4
	bl	mpi_node_flush
	movs	r1, #0
	str	r1, [r6, #-28]
	mov	r2, #1320
	ldr	r0, [r5]	@ unaligned
	ldr	r3, [r5, #8]	@ unaligned
	muls	r2, r0, r2
	movs	r0, #220
	mla	r3, r0, r3, r2
	add	r3, r3, r6
	str	r1, [r3, #1152]
.L39:
	ldr	r3, [r5, #4]	@ unaligned
	add	r3, r6, r3, lsl #2
	ldr	r0, [r3, #196]
	cmp	r0, #0
	beq	.L36
	ldr	r4, [r5, #8]	@ unaligned
	cbnz	r4, .L40
	str	r4, [r3, #196]
	ldr	r3, [r5, #4]	@ unaligned
	add	r6, r6, r3, lsl #2
	str	r4, [r6, #228]
	bl	mcu_wrap_end
	movs	r0, #10
	bl	msleep
.L40:
	movs	r0, #0
	b	.L36
.L48:
	.align	2
.L47:
	.word	.LC11
	.word	.LANCHOR0+62
	.word	.LC12
	.fnend
	.size	vvi_node_stop, .-vvi_node_stop
	.align	1
	.global	vvi_mb_get
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_mb_get, %function
vvi_mb_get:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r3, [r1, #16]	@ unaligned
	.pad #36
	sub	sp, sp, #36
	ldr	r6, [r0, #128]
	cmp	r3, #136
	beq	.L50
	mov	r3, #416
	ldr	r2, .L60
	str	r3, [sp]
	ldr	r3, .L60+4
.L59:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
.L58:
	mov	r0, #-1
.L49:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L50:
	ldr	r1, [r1]	@ unaligned
	ldr	r2, [r4, #4]	@ unaligned
	add	r3, r6, r1, lsl #2
	ldr	r3, [r3, #196]
	cbz	r3, .L52
	cbnz	r2, .L52
	movw	r3, #421
	ldr	r2, .L60+8
	str	r3, [sp]
	ldr	r3, .L60+4
	b	.L59
.L52:
	movs	r0, #8
	bl	vsys_get_node_from_map
	mov	r7, r0
	cbnz	r0, .L53
	ldr	r3, [r4, #4]	@ unaligned
	movs	r1, #2
	ldr	r2, .L60+12
	movs	r0, #8
	str	r3, [sp, #8]
	ldr	r3, [r4]	@ unaligned
	str	r3, [sp, #4]
	movw	r3, #427
	str	r3, [sp]
	ldr	r3, .L60+4
	bl	vlog
	b	.L58
.L53:
	ldr	r3, [r4, #12]	@ unaligned
	movs	r1, #0
	str	r3, [r0, #384]
	bl	mpi_node_get_out_buffer
	mov	r5, r0
	cbnz	r0, .L54
	ldr	r3, [r4, #12]	@ unaligned
	movs	r1, #2
	ldr	r2, .L60+16
	movs	r0, #8
	str	r3, [sp, #4]
	mov	r3, #434
	str	r3, [sp]
	ldr	r3, .L60+4
	bl	vlog
	b	.L58
.L54:
	ldr	r2, [r7, #76]
	movw	lr, #4916
	ldr	r7, [r4]	@ unaligned
	ldr	r3, [r4, #4]	@ unaligned
	add	r1, r0, r2, lsl #3
	movs	r0, #6
	muls	r0, r7, r0
	add	r2, r5, r2, lsl #3
	add	r1, r1, #308
	adds	r7, r3, r0
	addw	r3, r3, #618
	add	r3, r3, r0
	add	r0, r4, #56
	add	r7, r6, r7, lsl #3
	subs	r6, r6, #32
	add	r6, r6, r3, lsl #3
	ldr	ip, [r7, lr]
	str	r1, [r7, lr]
	strd	r6, ip, [r2, #308]
	movs	r2, #80
	str	r1, [ip]
	add	r1, r5, #616
	ldr	r3, [r5, #448]
	ldr	r3, [r3]
	str	r3, [r4, #52]	@ unaligned
	bl	memcpy
	ldr	r1, [r4, #112]	@ unaligned
	ldr	r2, [r4, #116]	@ unaligned
	movs	r0, #8
	ldr	r3, [r5]
	str	r3, [r4, #8]	@ unaligned
	strd	r1, r2, [sp, #16]
	movs	r1, #5
	ldr	r2, [r4, #108]	@ unaligned
	str	r5, [sp, #4]
	strd	r3, r2, [sp, #8]
	mov	r3, #444
	ldr	r2, .L60+20
	str	r3, [sp]
	ldr	r3, .L60+4
	bl	vlog
	ldrd	r2, [r5, #672]
	movs	r1, #5
	movs	r0, #8
	strd	r2, [sp, #24]
	ldr	r3, [r5, #624]
	ldr	r2, .L60+24
	str	r3, [sp, #16]
	ldr	r3, [r5, #620]
	str	r3, [sp, #12]
	ldr	r3, [r5, #448]
	ldr	r3, [r3]
	str	r3, [sp, #8]
	ldr	r3, [r4, #8]	@ unaligned
	str	r3, [sp, #4]
	mov	r3, #448
	str	r3, [sp]
	ldr	r3, .L60+4
	bl	vlog
	movs	r0, #0
	b	.L49
.L61:
	.align	2
.L60:
	.word	.LC6
	.word	.LANCHOR0+76
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.fnend
	.size	vvi_mb_get, .-vvi_mb_get
	.align	1
	.global	vvi_node_get_dev_status
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_get_dev_status, %function
vvi_node_get_dev_status:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	ldr	r3, [r1, #204]	@ unaligned
	.pad #20
	sub	sp, sp, #20
	ldr	r4, [r1]	@ unaligned
	cmp	r3, #220
	ldr	r7, [r1, #4]	@ unaligned
	ldr	r6, [r1, #8]	@ unaligned
	ldr	r9, [r0, #128]
	beq	.L63
	movw	r3, #598
	ldr	r2, .L82
	str	r3, [sp]
	ldr	r3, .L82+4
.L81:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
.L79:
	mov	r4, #-1
	b	.L62
.L63:
	ldr	r3, .L82+8
	ldr	r3, [r3]
	cbnz	r3, .L74
.L66:
	adds	r3, r4, #1
	bne	.L70
	cmp	r7, #2
	bls	.L71
	movs	r3, #3
	strd	r7, r3, [sp, #4]
	movw	r3, #619
.L80:
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L82+4
	movs	r0, #8
	ldr	r2, .L82+12
	bl	vlog
.L62:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L68:
	bl	mcu_get_wrap_status
	cbnz	r0, .L67
	movs	r0, #10
	bl	msleep
.L65:
	adds	r8, r8, #-1
	bcs	.L68
.L69:
	mov	r3, #612
	ldr	r2, .L82+16
	str	r3, [sp]
	ldr	r3, .L82+4
	b	.L81
.L74:
	mov	r8, #50
	b	.L65
.L67:
	cmp	r8, #0
	bne	.L66
	b	.L69
.L71:
	cmp	r6, #5
	bls	.L72
	movs	r3, #6
	strd	r7, r3, [sp, #4]
	mov	r3, #624
	b	.L80
.L72:
	mov	r3, #1320
	movs	r4, #220
	muls	r7, r3, r7
	mla	r6, r4, r6, r7
	add	r6, r6, r9
	ldr	r3, [r6, #1160]
	str	r3, [r5, #208]	@ unaligned
	ldr	r3, [r6, #1152]
	str	r3, [r5, #200]	@ unaligned
.L78:
	movs	r4, #0
	b	.L62
.L70:
	cmp	r4, #2
	bls	.L73
	movs	r3, #3
	ldr	r2, .L82+20
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #631
	movs	r0, #8
	str	r3, [sp]
	ldr	r3, .L82+4
	bl	vlog
	b	.L79
.L73:
	movs	r3, #220
	mla	r4, r3, r4, r9
	ldr	r3, [r4, #500]
	str	r3, [r5, #208]	@ unaligned
	b	.L78
.L83:
	.align	2
.L82:
	.word	.LC3
	.word	.LANCHOR0+87
	.word	.LANCHOR1
	.word	.LC4
	.word	.LC18
	.word	.LC5
	.fnend
	.size	vvi_node_get_dev_status, .-vvi_node_get_dev_status
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vi_release, %function
vi_release:
	.fnstart
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #36
	sub	sp, sp, #36
	ldr	r4, [r1, #128]
	mov	r0, r4
	bl	mpi_obj_unref
	ldr	r3, [r4, #16]
	cmp	r3, #1
	bne	.L110
	ldr	r2, [r4]
	add	r9, r4, #4896
	ldr	r1, .L112
	add	r9, r9, #16
	ldr	r0, .L112+4
	mov	r8, #0
	bl	printk
	add	r3, r4, #292
	str	r3, [sp, #20]
	add	r3, r4, #952
	str	r3, [sp, #24]
.L95:
	movs	r2, #220
	movs	r1, #0
	ldr	r0, [sp, #20]
	sub	fp, r9, #4896
	bl	memset
	sub	fp, fp, #16
	movs	r7, #0
	ldr	r3, [sp, #24]
	str	r3, [sp, #16]
.L88:
	ldr	r3, [sp, #16]
	cbz	r3, .L86
	movs	r2, #220
	movs	r1, #0
	mov	r0, r3
	bl	memset
.L86:
	mov	r2, r7
	mov	r1, r8
	movs	r0, #8
	bl	vsys_get_node_from_map
	mov	r6, r0
	cbnz	r0, .L87
.L94:
	adds	r7, r7, #1
	ldr	r3, [sp, #16]
	cmp	r7, #6
	add	fp, fp, #8
	add	r3, r3, #220
	str	r3, [sp, #16]
	bne	.L88
	ldr	r3, [sp, #20]
	add	r8, r8, #1
	cmp	r8, #3
	add	r9, r9, #48
	add	r3, r3, #220
	str	r3, [sp, #20]
	ldr	r3, [sp, #24]
	add	r3, r3, #1320
	str	r3, [sp, #24]
	bne	.L95
	add	r3, r4, #196
	adds	r4, r4, #228
	movs	r2, #0
.L96:
	str	r2, [r3], #4
	cmp	r4, r3
	str	r2, [r3, #28]
	bne	.L96
.L110:
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L87:
	ldr	r5, [r0, #60]
	mov	r2, r7
	mov	r1, r8
	movs	r0, #8
	bl	vsys_remove_node_from_map
	mov	r0, r6
	bl	mpi_node_destroy
	cbz	r5, .L90
	movs	r1, #1
	mov	r0, r5
	bl	mpi_buf_pool_destroy
.L90:
	mov	r3, #784
	ldr	r2, .L112+8
	str	r3, [sp]
	movs	r1, #4
	ldr	r3, .L112
	movs	r0, #8
	strd	r8, r7, [sp, #4]
	mvn	r10, #43
	bl	vlog
	ldr	r2, [r6, #76]
	ldr	r5, [r9, r7, lsl #3]
	add	r3, r2, #33
	sub	r3, r10, r3, lsl #3
	add	r5, r5, r3
	add	r2, r5, r2, lsl #3
	ldr	r2, [r2, #308]
	add	r10, r2, r3
	add	r3, fp, #4896
	adds	r3, r3, #16
	str	r3, [sp, #28]
.L91:
	ldr	r3, [r6, #76]
	ldr	r2, [sp, #28]
	add	r3, r5, r3, lsl #3
	add	r3, r3, #308
	cmp	r3, r2
	beq	.L94
	cbz	r5, .L92
	ldr	r3, [r5]
	movs	r1, #4
	ldr	r2, .L112+12
	movs	r0, #8
	str	r3, [sp, #4]
	movw	r3, #787
	str	r3, [sp]
	ldr	r3, .L112
	bl	vlog
	ldr	r3, [r6, #76]
	mov	r0, r5
	add	r3, r5, r3, lsl #3
	ldrd	r1, r2, [r3, #308]
	str	r2, [r1, #4]
	str	r1, [r2]
	mov	r1, #256
	mov	r2, #290
	strd	r1, r2, [r3, #308]
	bl	mpi_obj_unref
.L92:
	ldr	r3, [r6, #76]
	mvn	r2, #43
	mov	r5, r10
	add	r1, r3, #33
	add	r3, r10, r3, lsl #3
	sub	r2, r2, r1, lsl #3
	ldr	r3, [r3, #308]
	add	r10, r3, r2
	b	.L91
.L113:
	.align	2
.L112:
	.word	.LANCHOR0+111
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.fnend
	.size	vi_release, .-vi_release
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vi_open, %function
vi_open:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	.save {lr}
	.pad #12
	movs	r3, #15
	ldr	r0, .L115
	str	r0, [r1, #128]
	str	r3, [r0, #-4]
	bl	mpi_obj_ref
	movw	r3, #755
	ldr	r2, .L115+4
	movs	r1, #4
	movs	r0, #8
	str	r3, [sp]
	ldr	r3, .L115+8
	bl	vlog
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L116:
	.align	2
.L115:
	.word	g_vvi_dev+32
	.word	.LC22
	.word	.LANCHOR0+122
	.fnend
	.size	vi_open, .-vi_open
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vi_ioctl, %function
vi_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	mov	r3, r2
	ldr	r2, [r0, #128]
	mov	r6, r1
	uxtb	r4, r6
	ldr	r1, [r2, #160]
	ldr	r5, [r1, #28]
	cmp	r5, r4
	bls	.L118
	.syntax unified
@ 87 "./arch/arm/include/asm/barrier.h" 1
	cmp	r4, r5
	sbc	r5, r4, r4
.inst.w 0xf3af8014
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r1, [r1, #24]
	ands	r4, r4, r5
	movs	r5, #20
	mla	r1, r5, r4, r1
	cbz	r1, .L118
	mov	r2, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mpi_ioctl_kernel
.L118:
	str	r4, [sp, #4]
	movw	r3, #737
	ldr	r2, .L123
	movs	r1, #2
	str	r3, [sp]
	movs	r0, #8
	ldr	r3, .L123+4
	bl	vlog
	mvn	r0, #21
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L124:
	.align	2
.L123:
	.word	.LC23
	.word	.LANCHOR0+130
	.fnend
	.size	vi_ioctl, .-vi_ioctl
	.align	1
	.global	vvi_node_get_chn_fr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_get_chn_fr, %function
vvi_node_get_chn_fr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	.pad #12
	mov	r4, r1
	ldr	r3, [r1, #8]	@ unaligned
	ldr	r7, [r1]	@ unaligned
	cmp	r3, #20
	ldr	r6, [r1, #4]	@ unaligned
	ldr	r5, [r0, #128]
	beq	.L126
	movw	r3, #678
	ldr	r2, .L129
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L129+4
	movs	r0, #8
	bl	vlog
.L128:
	mov	r0, #-1
	b	.L125
.L126:
	mov	r2, r6
	mov	r1, r7
	movs	r0, #8
	bl	vsys_get_node_from_map
	cmp	r0, #0
	beq	.L128
	mov	r2, #1320
	movs	r3, #220
	muls	r2, r7, r2
	movs	r0, #0
	mla	r2, r3, r6, r2
	add	r2, r2, r5
	ldr	r3, [r2, #1080]
	str	r3, [r4, #12]	@ unaligned
	ldr	r3, [r2, #1084]
	str	r3, [r4, #16]	@ unaligned
.L125:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L130:
	.align	2
.L129:
	.word	.LC24
	.word	.LANCHOR0+139
	.fnend
	.size	vvi_node_get_chn_fr, .-vvi_node_get_chn_fr
	.align	1
	.global	vvi_node_set_chn_fr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_set_chn_fr, %function
vvi_node_set_chn_fr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	.pad #12
	mov	r4, r1
	ldr	r3, [r1, #8]	@ unaligned
	ldr	r5, [r0, #128]
	cmp	r3, #20
	ldr	r7, [r1]	@ unaligned
	ldr	r6, [r1, #4]	@ unaligned
	beq	.L132
	movw	r3, #650
	ldr	r2, .L136
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L136+4
	movs	r0, #8
	bl	vlog
.L131:
	mov	r0, #-1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L132:
	mov	r2, r6
	mov	r1, r7
	movs	r0, #8
	bl	vsys_get_node_from_map
	cmp	r0, #0
	beq	.L131
	mov	r1, #1320
	movs	r2, #220
	muls	r1, r7, r1
	ldr	r3, [r4, #12]	@ unaligned
	mla	r1, r2, r6, r1
	add	r2, r0, #212
	add	r1, r1, r5
	str	r3, [r1, #1080]
	ldr	r3, [r4, #16]	@ unaligned
	str	r3, [r1, #1084]
	add	r3, r0, #204
	ldr	r1, [r4, #16]	@ unaligned
	ldr	r0, [r4, #12]	@ unaligned
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	mpi_node_set_frame_rate
.L137:
	.align	2
.L136:
	.word	.LC24
	.word	.LANCHOR0+159
	.fnend
	.size	vvi_node_set_chn_fr, .-vvi_node_set_chn_fr
	.align	1
	.global	vvi_node_set_chns_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_set_chns_attr, %function
vvi_node_set_chns_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r2, [r1, #204]	@ unaligned
	ldr	r5, [r1]	@ unaligned
	cmp	r2, #220
	ldr	r3, [r1, #8]	@ unaligned
	ldr	r0, [r0, #128]
	beq	.L139
	movw	r3, #511
	ldr	r2, .L145
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L145+4
	movs	r0, #8
	bl	vlog
.L144:
	mov	r0, #-1
.L138:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L139:
	cmp	r5, #2
	bls	.L141
	movs	r3, #3
	ldr	r2, .L145+8
	strd	r5, r3, [sp, #4]
	movw	r3, #515
	str	r3, [sp]
	ldr	r3, .L145+4
.L143:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
	b	.L144
.L141:
	cmp	r3, #5
	bls	.L142
	movs	r2, #6
	strd	r3, r2, [sp, #4]
	movw	r3, #519
	ldr	r2, .L145+12
	str	r3, [sp]
	ldr	r3, .L145+4
	b	.L143
.L142:
	mov	r4, #1320
	muls	r4, r5, r4
	mla	r3, r2, r3, r4
	adds	r4, r0, r3
	add	r0, r4, #952
	ldr	r5, [r4, #1160]
	bl	memcpy
	movs	r0, #0
	str	r5, [r4, #1160]
	b	.L138
.L146:
	.align	2
.L145:
	.word	.LC3
	.word	.LANCHOR0+179
	.word	.LC5
	.word	.LC25
	.fnend
	.size	vvi_node_set_chns_attr, .-vvi_node_set_chns_attr
	.align	1
	.global	vvi_node_get_chns_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_get_chns_attr, %function
vvi_node_get_chns_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	mov	r5, r1
	ldr	r2, [r5, #204]	@ unaligned
	.pad #20
	sub	sp, sp, #20
	ldr	r3, [r1]	@ unaligned
	cmp	r2, #220
	ldr	r4, [r1, #8]	@ unaligned
	ldr	r1, [r0, #128]
	beq	.L148
	movw	r3, #538
	ldr	r2, .L154
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L154+4
	movs	r0, #8
	bl	vlog
.L153:
	mov	r0, #-1
.L147:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L148:
	cmp	r3, #2
	bls	.L150
	movs	r2, #3
	strd	r3, r2, [sp, #4]
	movw	r3, #542
	ldr	r2, .L154+8
	str	r3, [sp]
	ldr	r3, .L154+4
.L152:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
	b	.L153
.L150:
	cmp	r4, #5
	bls	.L151
	movs	r3, #6
	ldr	r2, .L154+12
	strd	r4, r3, [sp, #4]
	movw	r3, #546
	str	r3, [sp]
	ldr	r3, .L154+4
	b	.L152
.L151:
	muls	r4, r2, r4
	mov	r0, #1320
	mla	r3, r0, r3, r4
	mov	r0, r5
	add	r1, r1, r3
	add	r1, r1, #952
	bl	memcpy
	movs	r0, #0
	b	.L147
.L155:
	.align	2
.L154:
	.word	.LC3
	.word	.LANCHOR0+202
	.word	.LC5
	.word	.LC25
	.fnend
	.size	vvi_node_get_chns_attr, .-vvi_node_get_chns_attr
	.align	1
	.global	vvi_node_start
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_start, %function
vvi_node_start:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	.pad #12
	mov	r4, r1
	ldr	r3, [r0, #128]
	ldr	r5, [r3, #160]
	ldr	r3, [r1, #28]	@ unaligned
	cmp	r3, #200
	beq	.L157
	mov	r3, #272
	ldr	r2, .L181
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L181+4
	movs	r0, #8
	bl	vlog
.L180:
	mov	r0, #-1
.L156:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L157:
	ldr	r0, .L181+8
	bl	mpi_allocator_find_by_name
	mov	r9, r0
	cbnz	r0, .L159
	mov	r3, #278
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L181+4
	movs	r0, #8
	ldr	r2, .L181+12
	bl	vlog
	b	.L180
.L159:
	ldr	r2, [r4, #8]	@ unaligned
	movs	r0, #8
	ldr	r1, [r4]	@ unaligned
	bl	vsys_get_node_from_map
	ldr	r3, [r4, #56]	@ unaligned
	lsls	r3, r3, #29
	mov	r7, r0
	bpl	.L160
	ldr	r3, [r4]	@ unaligned
	ldr	r2, [r4, #52]	@ unaligned
	add	r3, r5, r3, lsl #2
	str	r2, [r3, #292]
	ldr	r8, [r4, #32]	@ unaligned
	ldr	r6, [r4, #52]	@ unaligned
	mov	r0, r8
	mov	r1, r6
	bl	__aeabi_uidivmod
	cbz	r1, .L161
	mov	r3, r6
	ldr	r2, [r4, #12]	@ unaligned
	mov	r1, r8
	ldr	r0, [r4, #24]	@ unaligned
	bl	get_new_wrap_line
	mov	r6, r0
.L161:
	ldr	r3, [r4, #4]	@ unaligned
	add	r3, r5, r3, lsl #2
	ldr	r3, [r3, #228]
	cmp	r3, #1
	beq	.L162
	ldr	r3, .L181+16
	mov	r1, #3520
	ldr	r0, [r3, #20]
	bl	kmem_cache_alloc
	movs	r2, #24
	movs	r1, #0
	mov	r8, r0
	adds	r0, r0, #4
	bl	memset
	str	r6, [r8, #20]
	movs	r3, #1
	str	r3, [r8]
	ldr	r3, [r4, #12]	@ unaligned
	mov	r0, r9
	ldr	r2, [r4, #52]	@ unaligned
	ldr	r1, .L181+20
	muls	r2, r3, r2
	ldr	r3, .L181+24
	add	r2, r2, r2, lsl #1
	lsrs	r2, r2, #1
	str	r3, [sp]
	movs	r3, #4
	bl	mpi_buf_pool_create
	cbz	r0, .L163
	mov	r1, r7
	bl	mpi_buf_pool_add_user
.L163:
	mov	r1, r8
	mov	r0, r7
	bl	mpi_node_set_params
.L162:
	bl	mcu_wrap_end
	mov	r0, r6
	bl	mcu_set_wrap_line
	movs	r1, #0
	ldr	r0, [r4, #32]	@ unaligned
	bl	mcu_wrap_config
	ldr	r3, [r4]	@ unaligned
	movs	r2, #1
	add	r3, r5, r3, lsl #2
	str	r2, [r3, #228]
	ldr	r3, [r4]	@ unaligned
	ldr	r2, [r4, #52]	@ unaligned
	add	r3, r5, r3, lsl #2
	str	r2, [r3, #260]
.L160:
	movs	r3, #1
	str	r3, [r5, #4]
	cbz	r7, .L164
	mov	r3, #310
	ldr	r2, .L181+28
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L181+4
	movs	r0, #8
	bl	vlog
	mov	r0, r7
	bl	mpi_node_streamon
.L164:
	mov	r3, #314
	ldr	r2, .L181+32
	str	r3, [sp]
	movs	r1, #4
	ldr	r3, .L181+4
	movs	r0, #8
	bl	vlog
	movs	r0, #0
	b	.L156
.L182:
	.align	2
.L181:
	.word	.LC11
	.word	.LANCHOR0+225
	.word	.LC26
	.word	.LC27
	.word	kmalloc_caches
	.word	-2147483647
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.fnend
	.size	vvi_node_start, .-vvi_node_start
	.align	1
	.global	vvi_node_delete
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_delete, %function
vvi_node_delete:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r1
	ldr	r3, [r1, #28]	@ unaligned
	.pad #28
	sub	sp, sp, #28
	ldr	r7, [r0, #128]
	cmp	r3, #200
	ldr	r8, [r1]	@ unaligned
	sub	fp, r7, #32
	ldr	r4, [r1, #8]	@ unaligned
	beq	.L184
	movs	r3, #196
	ldr	r2, .L206
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L206+4
	movs	r0, #8
	bl	vlog
	mov	r0, #-1
.L183:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L184:
	mov	r2, r4
	mov	r1, r8
	movs	r0, #8
	bl	vsys_get_node_from_map
	mov	r6, r0
	cmp	r0, #0
	beq	.L186
	movs	r5, #6
	addw	r3, r4, #618
	mul	r5, r5, r8
	add	r3, r3, r5
	add	r5, r5, r4
	add	r5, r7, r5, lsl #3
	add	r3, fp, r3, lsl #3
	str	r3, [sp, #20]
	movw	r3, #4912
	ldr	r3, [r5, r3]
	ldr	r2, [sp, #20]
	cmp	r2, r3
	bne	.L187
	movs	r3, #203
	strd	r8, r4, [sp, #4]
	str	r3, [sp]
	movs	r1, #4
	ldr	r3, .L206+4
	movs	r0, #8
	ldr	r2, .L206+8
	bl	vlog
.L187:
	ldr	r2, [r6, #76]
	movw	r1, #4912
	ldr	r5, [r5, r1]
	mvn	r10, #43
	add	r3, r2, #33
	sub	r3, r10, r3, lsl #3
	add	r5, r5, r3
	add	r2, r5, r2, lsl #3
	ldr	r2, [r2, #308]
.L205:
	add	r10, r3, r2
	ldr	r3, [r6, #76]
	ldr	r2, [sp, #20]
	add	r3, r5, r3, lsl #3
	add	r3, r3, #308
	cmp	r2, r3
	bne	.L190
	ldr	r5, [r6, #60]
	mov	r0, r6
	bl	mpi_node_del_out_watcher
	ldr	r2, [r9, #8]	@ unaligned
	ldr	r1, [r9]	@ unaligned
	movs	r0, #8
	bl	vsys_remove_node_from_map
	mov	r0, r6
	bl	mpi_node_destroy
	cbz	r5, .L191
	movs	r1, #1
	mov	r0, r5
	bl	mpi_buf_pool_destroy
.L191:
	movs	r3, #219
	strd	r8, r4, [sp, #4]
	str	r3, [sp]
	movs	r1, #4
	ldr	r3, .L206+4
	movs	r0, #8
	ldr	r2, .L206+12
	bl	vlog
.L186:
	cmp	fp, #0
	beq	.L192
	mov	r0, #1320
	movs	r2, #220
	mul	r8, r0, r8
	movs	r1, #0
	mla	r4, r2, r4, r8
	add	r7, r7, r4
	add	r4, r4, #984
	add	r0, fp, r4
	ldr	r5, [r7, #1160]
	bl	memset
	str	r5, [r7, #1160]
.L192:
	movs	r3, #229
	ldr	r2, .L206+16
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L206+4
	movs	r0, #8
	bl	vlog
	movs	r0, #0
	b	.L183
.L190:
	cbz	r5, .L189
	ldr	r3, [r5]
	movs	r1, #4
	ldr	r2, .L206+20
	movs	r0, #8
	str	r3, [sp, #4]
	movs	r3, #207
	str	r3, [sp]
	ldr	r3, .L206+4
	bl	vlog
	ldr	r3, [r6, #76]
	mov	r0, r5
	add	r3, r5, r3, lsl #3
	ldrd	r1, r2, [r3, #308]
	str	r2, [r1, #4]
	str	r1, [r2]
	mov	r1, #256
	mov	r2, #290
	strd	r1, r2, [r3, #308]
	bl	mpi_obj_unref
.L189:
	ldr	r3, [r6, #76]
	mvn	r2, #43
	mov	r5, r10
	add	r1, r3, #33
	add	r3, r10, r3, lsl #3
	sub	r2, r2, r1, lsl #3
	ldr	r3, [r3, #308]
	b	.L205
.L207:
	.align	2
.L206:
	.word	.LC11
	.word	.LANCHOR0+240
	.word	.LC31
	.word	.LC20
	.word	.LC32
	.word	.LC21
	.fnend
	.size	vvi_node_delete, .-vvi_node_delete
	.align	1
	.global	vvi_change_resolution
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_change_resolution, %function
vvi_change_resolution:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	.pad #16
	mov	r4, r1
	ldr	r3, [r0, #128]
	mov	r1, #3520
	ldr	r6, [r3, #160]
	ldr	r3, .L222
	ldr	r0, [r3, #20]
	bl	kmem_cache_alloc
	mov	r5, r0
	cbnz	r0, .L209
	movw	r3, #463
	ldr	r2, .L222+4
	str	r3, [sp]
	ldr	r3, .L222+8
.L221:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
.L214:
	mov	r0, #-1
	b	.L208
.L209:
	ldr	r3, [r4, #16]	@ unaligned
	cmp	r3, #33
	beq	.L211
	mov	r3, #468
	ldr	r2, .L222+12
	str	r3, [sp]
	ldr	r3, .L222+8
	b	.L221
.L211:
	ldr	r2, [r4, #4]	@ unaligned
	movs	r0, #8
	ldr	r1, [r4]	@ unaligned
	bl	vsys_get_node_from_map
	mov	r8, r0
	cmp	r0, #0
	beq	.L214
	ldr	r3, [r4]	@ unaligned
	add	r3, r6, r3, lsl #2
	ldr	r7, [r3, #260]
	ldr	r3, [r4, #20]	@ unaligned
	str	r3, [r5, #12]
	ldr	r2, [r4, #24]	@ unaligned
	str	r2, [r5, #16]
	ldr	r1, [r0, #56]
	movs	r0, #8
	str	r3, [sp, #4]
	mov	r3, #480
	str	r3, [sp]
	strd	r2, r1, [sp, #8]
	movs	r1, #5
	ldr	r3, .L222+8
	ldr	r2, .L222+16
	bl	vlog
	add	r3, r6, #228
	ldr	r2, .L222+20
	movs	r1, #4
	movs	r0, #8
	str	r3, [sp, #4]
	movw	r3, #481
	str	r3, [sp]
	ldr	r3, .L222+8
	bl	vlog
	ldr	r3, [r4]	@ unaligned
	add	r3, r6, r3, lsl #2
	ldr	r2, [r3, #228]
	cbz	r2, .L212
	ldr	r2, [r4, #4]	@ unaligned
	cbnz	r2, .L212
	ldr	r3, [r3, #292]
	ldr	r2, [r4, #8]	@ unaligned
	ldrd	r0, r1, [r5, #12]
	bl	get_new_wrap_line
	mov	r7, r0
	bl	mcu_wrap_end
	movs	r0, #10
	bl	msleep
.L212:
	movs	r3, #2
	str	r7, [r5, #20]
	str	r3, [r5]
	mov	r1, r5
	mov	r0, r8
	bl	mpi_node_set_params
	ldr	r3, [r4]	@ unaligned
	add	r3, r6, r3, lsl #2
	ldr	r3, [r3, #228]
	cbz	r3, .L213
	ldr	r3, [r4, #4]	@ unaligned
	cbnz	r3, .L213
	mov	r0, r7
	bl	mcu_set_wrap_line
	mov	r1, r7
	ldr	r0, [r5, #16]
	bl	mcu_wrap_config
	ldr	r3, [r4]	@ unaligned
	add	r6, r6, r3, lsl #2
	str	r7, [r6, #260]
.L213:
	movw	r3, #497
	ldr	r2, .L222+24
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L222+8
	movs	r0, #8
	bl	vlog
	movs	r0, #0
.L208:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L223:
	.align	2
.L222:
	.word	kmalloc_caches
	.word	.LC33
	.word	.LANCHOR0+256
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.fnend
	.size	vvi_change_resolution, .-vvi_change_resolution
	.align	1
	.global	vvi_node_create
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_node_create, %function
vvi_node_create:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #16
	mov	r4, r1
	ldr	r3, [r0, #128]
	ldr	r5, [r3, #160]
	ldr	r3, [r1, #28]	@ unaligned
	cmp	r3, #200
	beq	.L225
	movs	r3, #103
	ldr	r2, .L254
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L254+4
	movs	r0, #8
	bl	vlog
.L252:
	mov	r0, #-1
	b	.L224
.L225:
	ldr	r0, .L254+8
	bl	mpi_allocator_find_by_name
	mov	r9, r0
	cbnz	r0, .L227
	movs	r3, #108
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L254+4
	movs	r0, #8
	ldr	r2, .L254+12
	bl	vlog
	b	.L252
.L227:
	ldr	r6, [r4, #8]	@ unaligned
	movs	r0, #8
	ldr	r8, [r4]	@ unaligned
	mov	r2, r6
	mov	r1, r8
	bl	vsys_get_node_from_map
	mov	r7, r0
	cbz	r0, .L228
	movs	r3, #117
	str	r6, [sp, #4]
	str	r3, [sp]
	movs	r1, #4
	ldr	r3, .L254+4
	movs	r0, #8
	ldr	r2, .L254+16
	bl	vlog
	mvn	r0, #1
.L224:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L228:
	add	r10, r4, #60
	add	r5, r5, r8, lsl #2
	mov	r0, r10
	bl	mpi_dev_find_by_name
	ldr	r2, .L254+20
	movs	r3, #122
	movs	r1, #4
	str	r0, [r5, #196]
	strd	r0, r10, [sp, #8]
	movs	r0, #8
	str	r3, [sp]
	str	r8, [sp, #4]
	ldr	r3, .L254+4
	bl	vlog
	ldr	r3, .L254+24
	mov	r1, #3520
	ldr	r0, [r3, #20]
	bl	kmem_cache_alloc
	movs	r2, #24
	mov	r1, r7
	bl	memset
	ldr	r2, [r4, #24]	@ unaligned
	str	r2, [r0, #12]
	mov	r3, r0
	ldr	r2, [r4, #32]	@ unaligned
	str	r2, [r0, #16]
	ldr	r2, [r4, #100]	@ unaligned
	str	r2, [r0, #24]
	ldr	r0, [r5, #196]
	cbnz	r0, .L229
.L230:
	movs	r3, #131
	strd	r6, r10, [sp, #8]
	str	r8, [sp, #4]
	movs	r1, #2
	str	r3, [sp]
	movs	r0, #8
	ldr	r3, .L254+4
	ldr	r2, .L254+28
	bl	vlog
	b	.L252
.L229:
	mov	r2, r7
	mov	r1, r6
	bl	mpi_dev_create_node_with_params
	mov	r5, r0
	cmp	r0, #0
	beq	.L230
	movs	r3, #134
	ldr	r2, .L254+32
	str	r3, [sp]
	movs	r1, #4
	strd	r8, r6, [sp, #4]
	movs	r0, #8
	ldr	r3, .L254+4
	bl	vlog
	ldr	r0, .L254+36
	str	r0, [r5, #4]
	ldr	r2, [r4, #40]	@ unaligned
	cmp	r2, #0
	beq	.L231
	ldr	r1, [r4, #44]	@ unaligned
	cmp	r1, #1
	bne	.L232
	ldr	r3, [r4, #36]	@ unaligned
	cmp	r3, #1
	itttt	eq
	strbeq	r7, [r4, #37]
	strbeq	r7, [r4, #38]
	addeq	r1, r1, #-2147483648
	moveq	r3, #4
	ittte	eq
	strbeq	r7, [r4, #39]
	strbeq	r3, [r4, #36]
	streq	r0, [sp]
	strne	r0, [sp]
	mov	r0, r9
	bl	mpi_buf_pool_create
	ldr	r3, [r4, #36]	@ unaligned
	ldr	r2, .L254+40
	movs	r1, #4
	str	r3, [sp, #8]
	mov	r7, r0
	ldr	r3, [r4, #8]	@ unaligned
	movs	r0, #8
	str	r3, [sp, #4]
	movs	r3, #147
	str	r3, [sp]
	ldr	r3, .L254+4
	bl	vlog
.L253:
	cbnz	r7, .L251
.L237:
	ldr	r3, [r4, #8]	@ unaligned
	movs	r1, #2
	ldr	r2, .L254+44
	movs	r0, #8
	str	r3, [sp, #4]
	movs	r3, #160
	str	r3, [sp]
	ldr	r3, .L254+4
	bl	vlog
	mov	r0, r5
	bl	mpi_node_destroy
	b	.L252
.L232:
	cmp	r1, #0
	bne	.L237
	ldr	r0, [r4, #48]	@ unaligned
	bl	vsys_get_pool
	ldr	r3, [r4, #48]	@ unaligned
	ldr	r2, .L254+48
	movs	r1, #4
	mov	r7, r0
	str	r3, [sp, #4]
	movs	r0, #8
	movs	r3, #154
	str	r3, [sp]
	ldr	r3, .L254+4
	bl	vlog
	b	.L253
.L251:
	mov	r1, r5
	mov	r0, r7
	bl	mpi_buf_pool_add_user
.L231:
	add	r3, r5, #204
	add	r2, r5, #212
	ldr	r1, [r4, #132]	@ unaligned
	ldr	r0, [r4, #128]	@ unaligned
	bl	mpi_node_set_frame_rate
	ldr	r3, [r4, #20]	@ unaligned
	ldr	r2, .L254+52
	movs	r1, #4
	movs	r0, #8
	strd	r6, r3, [sp, #4]
	movs	r3, #171
	str	r3, [sp]
	ldr	r3, .L254+4
	bl	vlog
	ldr	r1, [r4, #20]	@ unaligned
	mov	r0, r5
	bl	mpi_node_add_out_watcher
	mov	r3, r5
	ldr	r2, [r4, #8]	@ unaligned
	movs	r0, #8
	ldr	r1, [r4]	@ unaligned
	bl	vsys_add_node_to_map
	movs	r3, #176
	ldr	r2, .L254+56
	movs	r1, #4
	movs	r0, #8
	str	r3, [sp]
	ldr	r3, .L254+4
	bl	vlog
	movs	r0, #0
	b	.L224
.L255:
	.align	2
.L254:
	.word	.LC11
	.word	.LANCHOR0+278
	.word	.LC26
	.word	.LC27
	.word	.LC38
	.word	.LC39
	.word	kmalloc_caches
	.word	.LC40
	.word	.LC41
	.word	.LC28
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.fnend
	.size	vvi_node_create, .-vvi_node_create
	.align	1
	.global	vvi_mb_put
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_mb_put, %function
vvi_mb_put:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #16
	mov	r5, r1
	ldr	r3, [r1, #16]	@ unaligned
	cmp	r3, #136
	beq	.L257
	movw	r3, #389
	ldr	r2, .L261
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L261+4
	movs	r0, #8
	bl	vlog
.L259:
	mov	r0, #-1
	b	.L256
.L257:
	ldr	r2, [r1, #4]	@ unaligned
	movs	r0, #8
	ldr	r1, [r1]	@ unaligned
	bl	vsys_get_node_from_map
	mov	r6, r0
	cmp	r0, #0
	beq	.L259
	movs	r1, #4
	ldr	r0, [r5, #8]	@ unaligned
	bl	mpi_obj_from_id
	ldr	r2, .L261+8
	movs	r1, #5
	ldr	r3, [r0, #448]
	mov	r4, r0
	strd	r0, r3, [sp, #8]
	movs	r0, #8
	ldr	r3, [r5, #8]	@ unaligned
	str	r3, [sp, #4]
	mov	r3, #398
	str	r3, [sp]
	ldr	r3, .L261+4
	bl	vlog
	cbz	r4, .L260
	ldr	r3, [r6, #76]
	movs	r0, #8
	add	r3, r4, r3, lsl #3
	ldrd	r1, r2, [r3, #308]
	str	r2, [r1, #4]
	str	r1, [r2]
	mov	r1, #256
	mov	r2, #290
	strd	r1, r2, [r3, #308]
	movw	r3, #401
	ldr	r2, .L261+12
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L261+4
	bl	vlog
	mov	r0, r6
	add	r2, r6, #400
	mov	r1, r4
	bl	mpi_node_release_buffer_flag
	movs	r0, #0
.L256:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L260:
	mov	r0, r4
	b	.L256
.L262:
	.align	2
.L261:
	.word	.LC6
	.word	.LANCHOR0+294
	.word	.LC47
	.word	.LC48
	.fnend
	.size	vvi_mb_put, .-vvi_mb_put
	.align	1
	.global	vvi_probe
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_probe, %function
vvi_probe:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r2, #5088
	ldr	r4, .L268
	mov	r5, r0
	movs	r1, #0
	mov	r0, r4
	bl	memset
	mov	r1, #3264
	mov	r0, r5
	bl	kstrdup
	movs	r3, #1
	str	r3, [r4, #224]
	mov	r2, r5
	ldr	r3, .L268+4
	movs	r1, #8
	str	r4, [r4, #192]
	str	r3, [r4, #24]
	movs	r3, #15
	str	r3, [r4, #28]
	str	r0, [r4]
	add	r0, r4, #32
	bl	mpi_dev_register
	movs	r3, #0
	str	r3, [r4, #100]
	movs	r0, #4
	strd	r3, r3, [r4, #108]
	ldr	r4, .L268+8
.L264:
	subs	r2, r4, r3
	movs	r1, #0
.L265:
	adds	r1, r1, #1
	adds	r5, r2, r3
	cmp	r1, #6
	str	r2, [r2]
	str	r2, [r5, r0]
	add	r2, r2, #8
	bne	.L265
	subs	r3, r3, #48
	adds	r0, r0, #48
	cmn	r3, #144
	bne	.L264
	movs	r2, #0
	ldr	r1, .L268+12
	ldr	r0, .L268+16
	pop	{r3, r4, r5, lr}
	b	mpi_sysfs_dev_add
.L269:
	.align	2
.L268:
	.word	g_vvi_dev
	.word	.LANCHOR0+308
	.word	g_vvi_dev+4944
	.word	.LANCHOR0+608
	.word	g_vvi_dev+32
	.fnend
	.size	vvi_probe, .-vvi_probe
	.align	1
	.global	vvi_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_shutdown, %function
vvi_shutdown:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	movs	r3, #1
	ldr	r4, .L271
	add	r5, r4, #32
	str	r3, [r4, #12]
	mov	r0, r5
	bl	mpi_sysfs_dev_remove
	mov	r0, r5
	bl	mpi_dev_unregister
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	kfree
.L272:
	.align	2
.L271:
	.word	g_vvi_dev
	.fnend
	.size	vvi_shutdown, .-vvi_shutdown
	.section	.init.text,"ax",%progbits
	.align	1
	.global	vvi_init
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_init, %function
vvi_init:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	ldr	r0, .L274
	bl	vvi_probe
	movs	r0, #0
	pop	{r3, pc}
.L275:
	.align	2
.L274:
	.word	.LC28
	.fnend
	.size	vvi_init, .-vvi_init
	.section	.exit.text,"ax",%progbits
	.align	1
	.global	vvi_exit
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vvi_exit, %function
vvi_exit:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	vvi_shutdown
	.fnend
	.size	vvi_exit, .-vvi_exit
	.global	wait_mcu_flag
	.global	g_vvi_dev
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__func__.40215, %object
	.size	__func__.40215, 18
__func__.40215:
	.ascii	"get_new_wrap_line\000"
	.type	__func__.40360, %object
	.size	__func__.40360, 24
__func__.40360:
	.ascii	"vvi_node_set_dev_status\000"
	.type	__func__.40256, %object
	.size	__func__.40256, 20
__func__.40256:
	.ascii	"vvi_node_get_status\000"
	.type	__func__.40245, %object
	.size	__func__.40245, 14
__func__.40245:
	.ascii	"vvi_node_stop\000"
	.type	__func__.40302, %object
	.size	__func__.40302, 11
__func__.40302:
	.ascii	"vvi_mb_get\000"
	.type	__func__.40376, %object
	.size	__func__.40376, 24
__func__.40376:
	.ascii	"vvi_node_get_dev_status\000"
	.type	__func__.40478, %object
	.size	__func__.40478, 11
__func__.40478:
	.ascii	"vi_release\000"
	.type	__func__.40456, %object
	.size	__func__.40456, 8
__func__.40456:
	.ascii	"vi_open\000"
	.type	__func__.40440, %object
	.size	__func__.40440, 9
__func__.40440:
	.ascii	"vi_ioctl\000"
	.type	__func__.40416, %object
	.size	__func__.40416, 20
__func__.40416:
	.ascii	"vvi_node_get_chn_fr\000"
	.type	__func__.40399, %object
	.size	__func__.40399, 20
__func__.40399:
	.ascii	"vvi_node_set_chn_fr\000"
	.type	__func__.40329, %object
	.size	__func__.40329, 23
__func__.40329:
	.ascii	"vvi_node_set_chns_attr\000"
	.type	__func__.40344, %object
	.size	__func__.40344, 23
__func__.40344:
	.ascii	"vvi_node_get_chns_attr\000"
	.type	__func__.40231, %object
	.size	__func__.40231, 15
__func__.40231:
	.ascii	"vvi_node_start\000"
	.type	__func__.40187, %object
	.size	__func__.40187, 16
__func__.40187:
	.ascii	"vvi_node_delete\000"
	.type	__func__.40313, %object
	.size	__func__.40313, 22
__func__.40313:
	.ascii	"vvi_change_resolution\000"
	.type	__func__.40167, %object
	.size	__func__.40167, 16
__func__.40167:
	.ascii	"vvi_node_create\000"
	.type	__func__.40287, %object
	.size	__func__.40287, 11
__func__.40287:
	.ascii	"vvi_mb_put\000"
	.space	3
	.type	vvi_ioctls, %object
	.size	vvi_ioctls, 300
vvi_ioctls:
	.word	-1065585152
	.word	0
	.word	vvi_get_version
	.word	.LC49
	.word	0
	.word	-1060604415
	.word	0
	.word	vvi_node_create
	.word	.LC50
	.word	0
	.word	-1060604414
	.word	0
	.word	vvi_node_delete
	.word	.LC51
	.word	0
	.word	-1064798717
	.word	0
	.word	vvi_node_get_status
	.word	.LC52
	.word	0
	.word	-1060604412
	.word	0
	.word	vvi_node_start
	.word	.LC53
	.word	0
	.word	-1060604411
	.word	0
	.word	vvi_node_stop
	.word	.LC54
	.word	0
	.word	-1064798714
	.word	0
	.word	vvi_mb_put
	.word	.LC55
	.word	0
	.word	-1064798713
	.word	16
	.word	vvi_mb_get
	.word	.LC56
	.word	0
	.word	-1071548920
	.word	0
	.word	vvi_change_resolution
	.word	.LC57
	.word	0
	.word	-1059293687
	.word	0
	.word	vvi_node_set_chns_attr
	.word	.LC58
	.word	0
	.word	-1059293686
	.word	0
	.word	vvi_node_get_chns_attr
	.word	.LC59
	.word	0
	.word	-1059293685
	.word	0
	.word	vvi_node_set_dev_status
	.word	.LC60
	.word	0
	.word	-1059293684
	.word	0
	.word	vvi_node_get_dev_status
	.word	.LC61
	.word	0
	.word	-1072400883
	.word	0
	.word	vvi_node_set_chn_fr
	.word	.LC62
	.word	0
	.word	-1072400882
	.word	0
	.word	vvi_node_get_chn_fr
	.word	.LC63
	.word	0
	.type	vvi_driver_fops, %object
	.size	vvi_driver_fops, 128
vvi_driver_fops:
	.word	0
	.space	4
	.word	0
	.space	24
	.word	0
	.word	vi_ioctl
	.word	vi_compat_ioctl
	.word	0
	.space	4
	.word	vi_open
	.space	4
	.word	vi_release
	.space	60
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	wait_mcu_flag, %object
	.size	wait_mcu_flag, 4
wait_mcu_flag:
	.space	4
	.type	g_vvi_dev, %object
	.size	g_vvi_dev, 5088
g_vvi_dev:
	.space	5088
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"-2024-02-29-19:24:03\000"
.LC1:
	.ascii	"vmpi:22499199026f7f1c168407c3270151fde30f40bb-v1.4."
	.ascii	"67\000"
.LC2:
	.ascii	"\033[1;32mtmp = %d, vi_res->wrap_line = %d, cur_w ="
	.ascii	" %d, cur_h = %d, max_res_width = %d\033[0m\000"
.LC3:
	.ascii	"\033[1;31mstruct vi_attr_kn_ctx mismatching\033[0m\000"
.LC4:
	.ascii	"\033[1;31mpipeId %d need less than %d\033[0m\000"
.LC5:
	.ascii	"\033[1;31mdevId %d need less than %d\033[0m\000"
.LC6:
	.ascii	"\033[1;31mstruct vvi_buff_info mismatching\033[0m\000"
.LC7:
	.ascii	"enter...\000"
.LC8:
	.ascii	"buf pool(%d) find\000"
.LC9:
	.ascii	"buf = %px ref cnt = %d\000"
.LC10:
	.ascii	"exit...\000"
.LC11:
	.ascii	"\033[1;31mstruct vvi_node_info mismatching\033[0m\000"
.LC12:
	.ascii	"\033[1;32mdo vi vvi_node_stop dev:%d, chn:%d\033[0m"
	.ascii	"\000"
.LC13:
	.ascii	"\033[1;31mwrap mode not support get buffer from chn"
	.ascii	" 0\033[0m\000"
.LC14:
	.ascii	"\033[1;31mget node fail devid = %d, chnid = %d\033["
	.ascii	"0m\000"
.LC15:
	.ascii	"\033[1;31mget buf fail timeout = %d\033[0m\000"
.LC16:
	.ascii	"get buff: %px, dma_buf id = %d, frame seq=%d, pts:%"
	.ascii	"lld\000"
.LC17:
	.ascii	"buf id:%d size:%d w:%d h:%d pts:%llu\000"
.LC18:
	.ascii	"\033[1;31mwait mcu start fail\033[0m\000"
.LC19:
	.ascii	"%s %d\000"
.LC20:
	.ascii	"\033[1;32mdelete vvi node: dev:%d, chn:%d\033[0m\000"
.LC21:
	.ascii	"\033[1;32mbuf id = %d, user process exit\033[0m\000"
.LC22:
	.ascii	"\033[1;32m--------- vi open ----------\033[0m\000"
.LC23:
	.ascii	"\033[1;31mvi_ioctl: error vvi ioctl, invalid ioctrl"
	.ascii	" index %d\033[0m\000"
.LC24:
	.ascii	"\033[1;31mstruct vi_frame_rate mismatching\033[0m\000"
.LC25:
	.ascii	"\033[1;31mchnId %d need less than %d\033[0m\000"
.LC26:
	.ascii	"valloc\000"
.LC27:
	.ascii	"\033[1;31merror getting vdev  %p\033[0m\000"
.LC28:
	.ascii	"vvi\000"
.LC29:
	.ascii	"mpi_node_streamon start\000"
.LC30:
	.ascii	"\033[1;32mvvi_node_start done\033[0m\000"
.LC31:
	.ascii	"\033[1;32mdev = %d, chn = %d is empty\033[0m\000"
.LC32:
	.ascii	"do vi vvi_node_delete\000"
.LC33:
	.ascii	"\033[1;31mno memory for rockit_cfg\033[0m\000"
.LC34:
	.ascii	"\033[1;31mstruct vvi_resolution mismatching\033[0m\000"
.LC35:
	.ascii	"change resolution w:%d, h:%d node: %d\000"
.LC36:
	.ascii	"\033[1;32mvi_res->wrap_mode = %d\033[0m\000"
.LC37:
	.ascii	"vvi_change_resolution done\000"
.LC38:
	.ascii	"\033[1;32mvvi chn:%d node have exist!\033[0m\000"
.LC39:
	.ascii	"\033[1;32m>>>>>> videv %d: %p, driver: %s\033[0m\000"
.LC40:
	.ascii	"\033[1;31merror create dev:%d, chn:%d %s vvi node\033"
	.ascii	"[0m\000"
.LC41:
	.ascii	"\033[1;32m vvi dev:%d, chn:%d node create success\033"
	.ascii	"[0m\000"
.LC42:
	.ascii	"\033[1;32mvvi_node_create chn:%d pool create bufcnt"
	.ascii	":%d\033[0m\000"
.LC43:
	.ascii	"\033[1;31mchn:%d pool create fail\033[0m\000"
.LC44:
	.ascii	"\033[1;32mvvi_node_create vi_node_info->mbPool:%d\033"
	.ascii	"[0m\000"
.LC45:
	.ascii	"\033[1;32mchn:%d depth: %d\033[0m\000"
.LC46:
	.ascii	"\033[1;32mvvi_node_create done\033[0m\000"
.LC47:
	.ascii	"put buff: id:%d, buf:%p, dma_buf:%p\000"
.LC48:
	.ascii	"unref buffer\000"
.LC49:
	.ascii	"VVI_IOCTL_VERSION\000"
.LC50:
	.ascii	"VVI_IOCTL_NODE_CREATE\000"
.LC51:
	.ascii	"VVI_IOCTL_NODE_DELETE\000"
.LC52:
	.ascii	"VVI_IOCTL_NODE_GET_STATUS\000"
.LC53:
	.ascii	"VVI_IOCTL_NODE_START\000"
.LC54:
	.ascii	"VVI_IOCTL_NODE_STOP\000"
.LC55:
	.ascii	"VVI_IOCTL_MB_PUT\000"
.LC56:
	.ascii	"VVI_IOCTL_MB_GET\000"
.LC57:
	.ascii	"VVI_IOCTL_RES_CHANGE\000"
.LC58:
	.ascii	"VVI_IOCTL_SET_ATTR\000"
.LC59:
	.ascii	"VVI_IOCTL_GET_ATTR\000"
.LC60:
	.ascii	"VVI_IOCTL_SET_DEV_STA\000"
.LC61:
	.ascii	"VVI_IOCTL_GET_DEV_STA\000"
.LC62:
	.ascii	"VVI_IOCTL_SET_FR\000"
.LC63:
	.ascii	"VVI_IOCTL_GET_FR\000"
	.ident	"GCC: (crosstool-NG 1.24.0) 8.3.0"
	.section	.note.GNU-stack,"",%progbits
