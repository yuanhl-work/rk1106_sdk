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
	.file	"mpp_enc_impl.c"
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
	.type	check_hal_task_pkt_len, %function
check_hal_task_pkt_len:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	.save {r4, r5, lr}
	.pad #12
	mov	r5, r1
	ldr	r4, [r0, #48]
	ldr	r0, [r0, #28]
	bl	mpp_packet_get_length
	cmp	r4, r0
	beq	.L1
	strd	r4, r0, [sp]
	mov	r3, r5
	movs	r2, #181
	ldr	r1, .L3
	ldr	r0, .L3+4
	bl	printk
.L1:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L4:
	.align	2
.L3:
	.word	.LANCHOR0
	.word	.LC0
	.fnend
	.size	check_hal_task_pkt_len, .-check_hal_task_pkt_len
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_check_frm_pkt, %function
mpp_enc_check_frm_pkt:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r3, #0
	str	r3, [r0, #392]
	mov	r4, r0
	ldr	r3, [r0, #372]
	cbz	r3, .L6
.L10:
	ldr	r0, [r4, #368]
	cbnz	r0, .L7
.L8:
	mov	r0, #-1
	b	.L5
.L6:
	add	r0, r0, #372
	bl	mpp_packet_new
	cmp	r0, #0
	beq	.L10
.L5:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L7:
	bl	mpp_frame_get_pts
	mov	r6, r0
	ldr	r0, [r4, #368]
	mov	r7, r1
	bl	mpp_frame_get_dts
	mov	r8, r0
	ldr	r0, [r4, #368]
	mov	r9, r1
	bl	mpp_frame_get_buffer
	mov	r5, r0
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_hor_stride
	mov	r10, r0
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_ver_stride
	ldr	r3, [r4, #620]
	cmp	r3, r10
	bne	.L11
	ldr	r3, [r4, #624]
	cmp	r3, r0
	beq	.L12
.L11:
	movw	r1, #1234
	ldr	r0, .L18
	bl	printk
.L12:
	mov	r2, r6
	mov	r3, r7
	ldr	r0, [r4, #372]
	strd	r6, [r4, #384]
	str	r5, [r4, #392]
	bl	mpp_packet_set_pts
	ldr	r0, [r4, #372]
	mov	r2, r8
	mov	r3, r9
	bl	mpp_packet_set_dts
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_eos
	cbz	r0, .L13
	ldr	r0, [r4, #372]
	bl	mpp_packet_set_eos
.L14:
	ldr	r3, [r4, #368]
	cmp	r3, #0
	beq	.L8
	ldr	r0, [r4, #392]
	clz	r0, r0
	lsrs	r0, r0, #5
	rsbs	r0, r0, #0
	b	.L5
.L13:
	ldr	r0, [r4, #372]
	bl	mpp_packet_clr_eos
	b	.L14
.L19:
	.align	2
.L18:
	.word	.LC1
	.fnend
	.size	mpp_enc_check_frm_pkt, .-mpp_enc_check_frm_pkt
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_two_pass, %function
mpp_enc_proc_two_pass:
	.fnstart
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	.pad #140
	sub	sp, sp, #140
	ldr	r0, [r0, #460]
	mov	r7, r1
	bl	mpp_enc_refs_next_frm_is_intra
	mov	r5, r0
	cmp	r0, #0
	beq	.L20
	ldrd	r2, [r4, #216]
	add	r1, r4, #224
	add	r0, sp, #32
	add	r5, r4, #64
	strd	r2, [sp, #24]
	movs	r2, #104
	bl	memcpy
	ldr	r3, [r7, #68]
	ldr	r10, [r7, #48]
	ldrd	fp, r8, [r4, #4]
	mov	r0, r10
	str	r3, [sp, #12]
	ldr	r3, [r7, #64]
	str	r3, [sp, #20]
	bl	mpp_packet_get_length
	ldr	r3, .L70
	ldr	r3, [r3]
	lsls	r6, r3, #26
	str	r0, [sp, #16]
	bpl	.L22
	ldrh	r3, [r4, #222]
	movw	r2, #1404
	ldr	r1, .L70+4
	ldr	r0, .L70+8
	bl	printk
.L22:
	movs	r2, #104
	add	r1, r4, #496
	add	r0, r4, #224
	bl	memcpy
	ldr	r3, .L70
	ldr	r2, [r3]
	mov	r9, r3
	tst	r2, #32
	beq	.L23
	ldrh	r3, [r4, #222]
	movw	r2, #1407
	ldr	r1, .L70+4
	ldr	r0, .L70+12
	bl	printk
.L23:
	mov	r1, r5
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_get_cpb_pass1
	ldr	r3, [r9]
	lsls	r5, r3, #15
	bpl	.L24
	ldrh	r3, [r4, #78]
	movw	r2, #1410
	ldr	r1, .L70+4
	ldr	r0, .L70+16
	bl	printk
.L24:
	add	r6, r7, #20
	mov	r0, fp
	mov	r1, r6
	bl	enc_impl_proc_dpb
	mov	r5, r0
	cbz	r0, .L25
	str	r0, [sp]
	movw	r3, #1411
	ldr	r0, .L70+20
	mov	r2, r4
	mov	r1, r3
.L69:
	bl	printk
.L21:
.L20:
	mov	r0, r5
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L25:
	ldr	r3, [r9]
	lsls	r0, r3, #26
	bpl	.L27
	ldrh	r3, [r4, #222]
	movw	r2, #1413
	ldr	r1, .L70+4
	ldr	r0, .L70+24
	bl	printk
.L27:
	mov	r1, r6
	mov	r0, fp
	bl	enc_impl_proc_hal
	mov	r5, r0
	cbz	r0, .L28
	movw	r3, #1414
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+28
	b	.L69
.L28:
	ldr	r3, .L70
	ldr	r2, [r3]
	mov	r9, r3
	tst	r2, #32
	beq	.L29
	ldrh	r3, [r4, #222]
	mov	r2, #1416
	ldr	r1, .L70+4
	ldr	r0, .L70+32
	bl	printk
.L29:
	mov	r1, r6
	mov	r0, r8
	bl	mpp_enc_hal_get_task
	mov	r5, r0
	cbz	r0, .L30
	movw	r3, #1417
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+36
	b	.L69
.L30:
	ldr	r3, [r9]
	lsls	r1, r3, #26
	bpl	.L31
	ldrh	r3, [r4, #222]
	movw	r2, #1419
	ldr	r1, .L70+4
	ldr	r0, .L70+40
	bl	printk
.L31:
	mov	r1, r6
	mov	r0, r8
	bl	mpp_enc_hal_gen_regs
	mov	r5, r0
	cbz	r0, .L32
	movw	r3, #1420
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+44
	b	.L69
.L32:
	ldr	r3, [r9]
	lsls	r2, r3, #26
	bpl	.L33
	ldrh	r3, [r4, #222]
	movw	r2, #1422
	ldr	r1, .L70+4
	ldr	r0, .L70+48
	bl	printk
.L33:
	movs	r2, #0
	mov	r1, r6
	mov	r0, r8
	bl	mpp_enc_hal_start
	mov	r5, r0
	cbz	r0, .L34
	mov	r3, #1424
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+52
	b	.L69
.L34:
	ldr	r3, .L70
	ldr	r2, [r3]
	mov	r9, r3
	tst	r2, #32
	beq	.L35
	ldrh	r3, [r4, #222]
	movw	r2, #1426
	ldr	r1, .L70+4
	ldr	r0, .L70+56
	bl	printk
.L35:
	mov	r1, r6
	mov	r0, r8
	bl	mpp_enc_hal_wait
	mov	r5, r0
	cbz	r0, .L36
	movw	r3, #1427
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+60
	b	.L69
.L36:
	mov	r2, r0
	mov	r1, r6
	mov	r0, r8
	bl	mpp_enc_hal_ret_task
	mov	r5, r0
	cbz	r0, .L37
	movw	r3, #1431
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L70+64
	b	.L69
.L37:
	ldr	r1, [sp, #16]
	mov	r0, r10
	bl	mpp_packet_set_length
	add	r0, r4, #224
	ldr	r3, [sp, #20]
	add	r1, sp, #32
	str	r3, [r7, #64]
	ldr	r3, [sp, #12]
	str	r3, [r7, #68]
	ldrd	r2, [sp, #24]
	strd	r2, [r4, #216]
	movs	r2, #104
	bl	memcpy
	ldr	r3, [r9]
	lsls	r3, r3, #26
	bpl	.L20
	ldrh	r3, [r4, #222]
	movw	r2, #1441
	ldr	r1, .L70+4
	ldr	r0, .L70+68
	bl	printk
	b	.L20
.L71:
	.align	2
.L70:
	.word	mpp_enc_debug
	.word	.LANCHOR0+23
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.fnend
	.size	mpp_enc_proc_two_pass, .-mpp_enc_proc_two_pass
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	update_rc_cfg_log.constprop.1, %function
update_rc_cfg_log.constprop.1:
	.fnstart
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	.save {r1, r2, r3}
	push	{r0, r1, r2, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #12
	mov	r5, r0
	ldrd	r4, r6, [r0, #444]
	add	r3, sp, #32
	ldr	r0, [r0, #436]
	subs	r1, r6, r4
	ldr	r2, .L74
	add	r0, r0, r4
	str	r3, [sp, #4]
	bl	vsnprintf
	add	r4, r4, r0
	cmp	r6, r4
	bgt	.L73
	mov	r2, #992
	ldr	r1, .L74+4
	ldr	r0, .L74+8
	bl	printk
.L73:
	str	r4, [r5, #444]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #12
	bx	lr
.L75:
	.align	2
.L74:
	.word	.LC18
	.word	.LANCHOR0+45
	.word	.LC19
	.fnend
	.size	update_rc_cfg_log.constprop.1, .-update_rc_cfg_log.constprop.1
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_terminate_task, %function
mpp_enc_terminate_task:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r3, [r0, #368]
	mov	r5, r1
	cbz	r3, .L77
	add	r0, r0, #368
	bl	mpp_frame_deinit
	movs	r3, #0
	str	r3, [r4, #368]
.L77:
	ldr	r0, [r4, #372]
	cbz	r0, .L78
	movs	r1, #0
	bl	mpp_packet_set_length
	movw	r3, #10828
	ldr	r2, [r4, #12]
	ldr	r1, [r4, r3]
	ldr	r0, [r4, #372]
	bl	mpp_packet_ring_buf_put_used
	add	r0, r4, #372
	bl	mpp_packet_deinit
.L78:
	ldrb	r2, [r4, #416]	@ zero_extendqisi2
	movs	r3, #0
	strd	r3, r3, [r4, #368]
	strd	r3, r3, [r4, #392]
	and	r2, r2, #1
	str	r2, [r4, #416]
	str	r3, [r5, #8]
	pop	{r3, r4, r5, pc}
	.fnend
	.size	mpp_enc_terminate_task, .-mpp_enc_terminate_task
	.global	__aeabi_idiv
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_comb_end_jpeg, %function
mpp_enc_comb_end_jpeg:
	.fnstart
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #36
	sub	sp, sp, #36
	ldr	r5, [r0, #456]
	mov	r4, r0
	ldr	r6, [r0, #8]
	add	r7, r0, #64
	str	r1, [sp, #28]
	bl	get_mpidev_ops
	ldrd	r2, r3, [r5, #64]
	add	r1, r5, #20
	ldr	r8, .L139+40
	subs	r3, r3, r2
	movs	r2, #0
	str	r3, [r5, #68]
	mov	r9, r0
	mov	r0, r6
	bl	mpp_enc_hal_ret_task
	mov	r6, r0
	cmp	r0, #0
	beq	.L86
	str	r0, [sp]
	movw	r3, #1966
	ldr	r0, .L139
	mov	r2, r4
	mov	r1, r3
.L137:
	bl	printk
	ldr	r3, [r4, #52]
	movs	r1, #0
	ldr	r0, [r4, #372]
	adds	r3, r3, #1
	str	r3, [r4, #52]
	bl	mpp_packet_set_length
	movw	r3, #10828
	ldr	r2, [r4, #12]
	ldr	r1, [r4, r3]
	ldr	r0, [r4, #372]
	bl	mpp_packet_ring_buf_put_used
	add	r0, r4, #372
	bl	mpp_packet_deinit
.L97:
	ldr	r3, [r4, #372]
	ldr	r2, [sp, #28]
	str	r3, [r2]
	movs	r3, #0
	str	r3, [r4, #372]
	ldr	r3, [r8]
	lsls	r3, r3, #26
	bpl	.L98
	ldrd	r2, [r4, #384]
	ldr	r1, .L139+4
	ldr	r0, .L139+8
	strd	r2, [sp]
	mov	r2, #2016
	ldrh	r3, [r4, #222]
	bl	printk
.L98:
	ldr	r3, [r4, #368]
	cbz	r3, .L99
	add	r0, r4, #368
	bl	mpp_frame_deinit
.L99:
	ldrb	r2, [r4, #416]	@ zero_extendqisi2
	movs	r3, #0
	mov	r0, r6
	strd	r3, r3, [r4, #368]
	strd	r3, r3, [r4, #392]
	and	r2, r2, #1
	str	r2, [r4, #416]
	str	r3, [r5, #8]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L86:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_hal_end
	mov	r6, r0
	cbz	r0, .L88
	movw	r3, #1967
	str	r0, [sp]
.L138:
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L139+12
	b	.L137
.L88:
	ldr	r3, [r8]
	lsls	r0, r3, #26
	bpl	.L89
	ldrh	r3, [r4, #222]
	mov	r2, #1968
	ldr	r1, .L139+4
	ldr	r0, .L139+16
	bl	printk
.L89:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_hal_end
	mov	r6, r0
	cbz	r0, .L90
	str	r0, [sp]
	movw	r3, #1969
	b	.L138
.L90:
	ldr	r3, [r8]
	lsls	r1, r3, #26
	bpl	.L91
	ldrh	r3, [r4, #222]
	movw	r2, #1970
	ldr	r1, .L139+4
	ldr	r0, .L139+20
	bl	printk
.L91:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_frm_end
	mov	r6, r0
	cbz	r0, .L92
	movw	r3, #1971
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L139+24
	b	.L137
.L92:
	ldr	r2, [r4, #364]
	movw	r3, #10824
	str	r2, [r4, r3]
	bl	mpp_time
	ldr	r3, [r4, #48]
	adds	r3, r3, #1
	str	r3, [r4, #48]
	strd	r0, [r4, #32]
	cmp	r9, #0
	beq	.L93
	ldr	r3, [r9, #24]
	cbz	r3, .L93
	ldr	r0, [r5, #72]
	bl	mpp_frame_get_dts
	mov	r6, r0
	ldr	r0, [r5, #72]
	mov	r7, r1
	bl	mpp_frame_get_pts
	movs	r3, #1
	mov	r2, r6
	strd	r0, [sp]
	movw	r0, #10828
	str	r3, [sp, #8]
	mov	r3, r7
	ldr	r1, [r9, #24]
	ldr	r0, [r4, r0]
	blx	r1
.L93:
	ldr	r3, [r4, #12]
	cbz	r3, .L94
	ldrd	r2, [r4, #24]
	strd	r2, [sp, #16]
	orrs	r3, r2, r3
	beq	.L94
	ldrd	r6, [r4, #32]
	orrs	r3, r6, r7
	beq	.L94
	ldr	r3, [sp, #16]
	movs	r1, #0
	ldr	r0, .L139+28
	subs	r10, r6, r3
	ldr	r3, [sp, #20]
	sbc	fp, r7, r3
	cmp	r0, r10
	sbcs	r3, r1, fp
	bge	.L94
	ldr	r0, .L139+32
	mov	r2, r10
	ldr	r3, [r4, #48]
	asrs	r2, r2, #31
	smull	r0, r1, r10, r0
	movw	r0, #10000
	muls	r0, r3, r0
	rsb	r1, r2, r1, asr #6
	bl	__aeabi_idiv
	movw	r3, #5364
	str	r0, [r4, r3]
	movs	r3, #0
	strd	r6, [r4, #24]
	str	r3, [r4, #48]
.L94:
	ldrh	r3, [r4, #220]
	ldr	r0, [r4, #372]
	and	r3, r3, #251
	strh	r3, [r4, #220]	@ movhi
	ldr	r1, [r5, #68]
	bl	mpp_packet_set_length
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	lsls	r2, r3, #27
	bpl	.L95
	movs	r1, #16
	ldr	r0, [r4, #372]
	bl	mpp_packet_set_flag
.L95:
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_eos
	cbz	r0, .L96
	movs	r1, #1
	ldr	r0, [r4, #372]
	bl	mpp_packet_set_flag
.L96:
	ldrb	r1, [r4, #217]	@ zero_extendqisi2
	ldr	r0, [r4, #372]
	lsrs	r1, r1, #4
	bl	mpp_packet_set_temporal_id
	movw	r3, #10828
	ldr	r2, [r4, #12]
	ldr	r1, [r4, r3]
	ldr	r0, [r4, #372]
	bl	mpp_packet_ring_buf_put_used
	mov	r6, r0
	cmp	r0, #0
	beq	.L97
	movw	r2, #2004
	ldr	r1, .L139+4
	ldr	r0, .L139+36
	movs	r6, #0
	bl	printk
	b	.L97
.L140:
	.align	2
.L139:
	.word	.LC16
	.word	.LANCHOR0+63
	.word	.LC24
	.word	.LC20
	.word	.LC14
	.word	.LC21
	.word	.LC22
	.word	999999
	.word	274877907
	.word	.LC23
	.word	mpp_enc_debug
	.fnend
	.size	mpp_enc_comb_end_jpeg, .-mpp_enc_comb_end_jpeg
	.align	1
	.global	mpp_enc_proc_rc_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_rc_cfg, %function
mpp_enc_proc_rc_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 216
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	ldr	r6, [r1]
	.pad #236
	sub	sp, sp, #236
	mov	r5, r1
	cmp	r6, #0
	beq	.L184
	mov	r1, r0
	movs	r2, #200
	add	r0, sp, #32
	bl	memcpy
	ldrd	r8, r3, [r4, #112]
	lsls	r7, r6, #31
	ldrd	r9, r10, [r4, #128]
	ldr	fp, [r4, #140]
	str	r3, [sp, #16]
	ldr	r3, [r4, #120]
	str	r3, [sp, #20]
	ldr	r3, [r4, #124]
	str	r3, [sp, #24]
	ldr	r3, [r4, #136]
	str	r3, [sp, #28]
	itt	mi
	ldrmi	r3, [r5, #4]
	strmi	r3, [r4, #4]
	lsls	r0, r6, #30
	itt	mi
	ldrmi	r3, [r5, #8]
	strmi	r3, [r4, #8]
	lsls	r1, r6, #29
	bpl	.L145
	ldr	r3, [r5, #12]
	str	r3, [r4, #12]
	ldr	r3, [r5, #16]
	str	r3, [r4, #16]
	ldr	r3, [r5, #20]
	str	r3, [r4, #20]
.L145:
	lsls	r2, r6, #26
	bpl	.L146
	ldr	r3, [r5, #24]
	str	r3, [r4, #24]
	ldr	r3, [r5, #28]
	str	r3, [r4, #28]
	ldr	r3, [r5, #32]
	str	r3, [r4, #32]
.L146:
	lsls	r3, r6, #25
	bpl	.L147
	ldr	r3, [r5, #36]
	str	r3, [r4, #36]
	ldr	r3, [r5, #40]
	str	r3, [r4, #40]
	ldr	r3, [r5, #44]
	str	r3, [r4, #44]
.L147:
	lsls	r7, r6, #24
	itt	mi
	ldrmi	r3, [r5, #48]
	strmi	r3, [r4, #48]
	lsls	r0, r6, #22
	itt	mi
	ldrmi	r3, [r5, #56]
	strmi	r3, [r4, #56]
	lsls	r1, r6, #21
	bpl	.L150
	ldr	r3, [r5, #64]
	str	r3, [r4, #64]
	ldr	r3, [r5, #68]
	str	r3, [r4, #68]
	ldr	r3, [r5, #72]
	str	r3, [r4, #72]
.L150:
	ands	r7, r6, #16384
	beq	.L151
	ldr	r2, [r5, #88]
	cmp	r2, #1
	bls	.L186
	movs	r3, #2
	mov	r1, #376
	str	r3, [sp]
	movs	r3, #0
	ldr	r0, .L261
	mvn	r7, #5
	bl	printk
.L152:
	ldr	r3, [r5, #88]
	str	r3, [r4, #88]
.L151:
	lsls	r2, r6, #16
	bpl	.L153
	ldr	r2, [r5, #76]
	cmp	r2, #2
	bls	.L154
	movs	r3, #3
	movw	r1, #387
	str	r3, [sp]
	movs	r3, #0
	ldr	r0, .L261+4
	mvn	r7, #5
	bl	printk
.L154:
	ldr	r3, [r5, #76]
	str	r3, [r4, #76]
	ldr	r3, [r5, #80]
	str	r3, [r4, #80]
	ldr	r3, [r5, #84]
	str	r3, [r4, #84]
.L153:
	lsls	r3, r6, #7
	bpl	.L155
	ldr	r2, [r5, #92]
	str	r2, [r4, #92]
	ldr	r3, [r5, #96]
	str	r3, [r4, #96]
	cbz	r2, .L155
	cmp	r3, #35
	bls	.L155
	movs	r3, #35
	movs	r2, #0
	mov	r1, #400
	ldr	r0, .L261+8
	bl	printk
	mvn	r7, #5
.L155:
	lsls	r0, r6, #20
	itt	mi
	ldrmi	r3, [r5, #100]
	strmi	r3, [r4, #100]
	lsls	r1, r6, #19
	itt	mi
	ldrmi	r3, [r5, #104]
	strmi	r3, [r4, #104]
	lsls	r2, r6, #18
	itt	mi
	ldrmi	r3, [r5, #108]
	strmi	r3, [r4, #108]
	lsls	r3, r6, #15
	itt	mi
	ldrmi	r3, [r5, #112]
	strmi	r3, [r4, #112]
	lsls	r0, r6, #14
	itttt	mi
	ldrmi	r3, [r5, #124]
	strmi	r3, [r4, #124]
	ldrmi	r3, [r5, #116]
	strmi	r3, [r4, #116]
	lsls	r1, r6, #13
	itttt	mi
	ldrmi	r3, [r5, #128]
	strmi	r3, [r4, #128]
	ldrmi	r3, [r5, #120]
	strmi	r3, [r4, #120]
	lsls	r2, r6, #12
	itt	mi
	ldrmi	r3, [r5, #132]
	strmi	r3, [r4, #132]
	lsls	r3, r6, #11
	itt	mi
	ldrmi	r3, [r5, #136]
	strmi	r3, [r4, #136]
	lsls	r0, r6, #10
	itt	mi
	ldrmi	r3, [r5, #140]
	strmi	r3, [r4, #140]
	lsls	r1, r6, #4
	bpl	.L165
	ldr	r3, [r5, #144]
	str	r3, [r4, #144]
	ldr	r3, [r5, #148]
	str	r3, [r4, #148]
	ldr	r3, [r5, #152]
	str	r3, [r4, #152]
	ldr	r3, [r5, #156]
	str	r3, [r4, #156]
	ldr	r3, [r5, #160]
	str	r3, [r4, #160]
.L165:
	lsls	r2, r6, #6
	bpl	.L166
	ldr	r3, [r5, #164]
	add	r2, r4, #168
	add	r1, r5, #184
	str	r3, [r4, #164]
	add	r3, r5, #168
.L167:
	ldr	r0, [r3], #4	@ unaligned
	cmp	r3, r1
	str	r0, [r2], #4	@ unaligned
	bne	.L167
	add	r3, r5, #184
	add	r2, r4, #184
	add	r1, r5, #200
.L168:
	ldr	r0, [r3], #4	@ unaligned
	cmp	r3, r1
	str	r0, [r2], #4	@ unaligned
	bne	.L168
.L166:
	lsls	r3, r6, #5
	itt	mi
	ldrmi	r3, [r5, #60]
	strmi	r3, [r4, #60]
	ldr	r3, [r4, #4]
	cmp	r3, #4
	bls	.L170
	ldr	r2, [r5, #4]
	movw	r1, #459
	ldr	r0, .L261+12
	mvn	r7, #5
	bl	printk
.L170:
	ldr	r2, [r4, #8]
	cmp	r2, #6
	bls	.L171
	mov	r1, #464
	ldr	r0, .L261+16
	bl	printk
	mvn	r7, #5
.L171:
	ldr	r3, [r4, #4]
	cmp	r3, #2
	beq	.L172
	ldrd	r2, r0, [r4, #12]
	mvn	lr, #1024
	ldr	r1, .L261+20
	add	r5, r2, lr
	ldr	r3, [r4, #20]
	cmp	r5, r1
	bhi	.L173
	mvn	ip, #1024
	add	r5, r0, ip
	cmp	r5, r1
	bhi	.L173
	mvn	r5, #1024
	adds	r5, r3, r5
	cmp	r5, r1
	bls	.L172
.L173:
	str	r0, [sp]
	mov	r1, #476
	ldr	r0, .L261+24
	mvn	r7, #5
	bl	printk
.L172:
	ldrd	r0, r3, [r4, #124]
	ldr	r2, [r4, #112]
	cmp	r3, #0
	ldrd	r5, r3, [r4, #116]
	it	le
	strle	r0, [r4, #128]
	cmp	r3, #0
	ldr	r3, [r4, #128]
	it	le
	strle	r5, [r4, #120]
	cmp	r0, #0
	ldr	r1, [r4, #120]
	blt	.L176
	cmp	r5, #0
	blt	.L176
	cmp	r5, r0
	blt	.L176
	cmp	r3, #0
	blt	.L176
	cmp	r1, #0
	blt	.L176
	cmp	r1, r3
	blt	.L176
	cmp	r2, #0
	ble	.L177
	cmp	r1, r2
	blt	.L176
	cmp	r3, r2
	ble	.L177
.L176:
	strd	r0, r5, [sp, #4]
	str	r1, [sp]
	mov	r1, #492
	ldr	r0, .L261+28
	bl	printk
	str	r8, [r4, #112]
	str	r9, [r4, #128]
	mov	r2, r8
	mov	r1, #502
	ldr	r0, .L261+32
	ldr	r3, [sp, #20]
	str	r3, [r4, #120]
	ldr	r3, [sp, #24]
	str	r3, [r4, #124]
	ldr	r3, [sp, #16]
	str	r3, [r4, #116]
	str	r3, [sp, #8]
	ldr	r3, [sp, #24]
	str	r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	mov	r3, r9
	bl	printk
.L177:
	ldr	r2, [r4, #136]
	cmp	r2, #0
	bge	.L178
	ldr	r3, [sp, #28]
	mov	r1, #506
	ldr	r0, .L261+36
	bl	printk
	ldr	r3, [sp, #28]
	str	r3, [r4, #136]
.L178:
	ldr	r2, [r4, #140]
	cmp	r2, #0
	bge	.L179
	mov	r3, fp
	movw	r1, #511
	ldr	r0, .L261+40
	bl	printk
	str	fp, [r4, #140]
.L179:
	ldr	r2, [r4, #132]
	cmp	r2, #0
	bge	.L180
	mov	r3, r10
	mov	r1, #516
	ldr	r0, .L261+44
	bl	printk
	str	r10, [r4, #132]
.L180:
	ldr	r2, [r4, #60]
	cmp	r2, #60
	ble	.L181
	movw	r1, #521
	ldr	r0, .L261+48
	bl	printk
.L181:
	ldr	r3, [r4]
	orrs	r6, r6, r3
	str	r6, [r4]
	cbz	r7, .L182
	movw	r2, #527
	ldr	r1, .L261+52
	ldr	r0, .L261+56
	bl	printk
	movs	r2, #200
	mov	r0, r4
	add	r1, sp, #32
	bl	memcpy
.L141:
	mov	r0, r7
	add	sp, sp, #236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L186:
	movs	r7, #0
	b	.L152
.L182:
	ldr	r3, [r4, #48]
	mov	r1, #532
	ldr	r2, [r4, #12]
	ldr	r0, .L261+60
	str	r3, [sp, #12]
	ldr	r3, [r4, #40]
	str	r3, [sp, #8]
	ldr	r3, [r4, #28]
	str	r3, [sp, #4]
	ldr	r3, [r4, #16]
	str	r3, [sp]
	ldr	r3, [r4, #20]
	bl	printk
	b	.L141
.L184:
	mov	r7, r6
	b	.L141
.L262:
	.align	2
.L261:
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	104856574
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LANCHOR0+85
	.word	.LC37
	.word	.LC38
	.fnend
	.size	mpp_enc_proc_rc_cfg, .-mpp_enc_proc_rc_cfg
	.align	1
	.global	mpp_enc_proc_hw_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_hw_cfg, %function
mpp_enc_proc_hw_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [r1]
	.pad #288
	sub	sp, sp, #288
	mov	r5, r1
	cmp	r6, #0
	beq	.L288
	mov	r1, r0
	mov	r2, #288
	mov	r0, sp
	bl	memcpy
	lsls	r1, r6, #31
	itt	mi
	ldrmi	r3, [r5, #4]
	strmi	r3, [r4, #4]
	lsls	r2, r6, #30
	itt	mi
	ldrmi	r3, [r5, #8]
	strmi	r3, [r4, #8]
	lsls	r3, r6, #25
	itt	mi
	ldrmi	r3, [r5, #12]
	strmi	r3, [r4, #12]
	lsls	r0, r6, #24
	itt	mi
	ldrmi	r3, [r5, #16]
	strmi	r3, [r4, #16]
	lsls	r1, r6, #23
	itt	mi
	ldrmi	r3, [r5, #20]
	strmi	r3, [r4, #20]
	lsls	r2, r6, #22
	itt	mi
	ldrmi	r3, [r5, #24]
	strmi	r3, [r4, #24]
	lsls	r3, r6, #21
	itt	mi
	ldrmi	r3, [r5, #28]
	strmi	r3, [r4, #28]
	lsls	r0, r6, #29
	bpl	.L272
	add	r3, r5, #32
	add	r2, r4, #32
	add	r1, r5, #96
.L273:
	ldr	r0, [r3], #4	@ unaligned
	cmp	r3, r1
	str	r0, [r2], #4	@ unaligned
	bne	.L273
.L272:
	lsls	r1, r6, #28
	bpl	.L274
	add	r3, r5, #96
	add	r2, r4, #96
	add	r1, r5, #160
.L275:
	ldr	r0, [r3], #4	@ unaligned
	cmp	r3, r1
	str	r0, [r2], #4	@ unaligned
	bne	.L275
.L274:
	lsls	r2, r6, #27
	bpl	.L276
	add	r3, r5, #160
	add	r2, r4, #160
	add	r1, r5, #224
.L277:
	ldr	r0, [r3], #4	@ unaligned
	cmp	r3, r1
	str	r0, [r2], #4	@ unaligned
	bne	.L277
.L276:
	lsls	r3, r6, #26
	bpl	.L278
	add	r3, r5, #224
	add	r2, r4, #224
	add	r5, r5, #288
.L279:
	ldr	r1, [r3], #4	@ unaligned
	cmp	r3, r5
	str	r1, [r2], #4	@ unaligned
	bne	.L279
.L278:
	ldrd	r3, r2, [r4, #4]
	cmp	r3, #0
	blt	.L280
	cmp	r2, #0
	bge	.L289
.L280:
	movw	r1, #586
	ldr	r0, .L330
	bl	printk
	mvn	r5, #5
.L281:
	ldr	r2, [r4, #20]
	cmp	r2, #0
	bge	.L282
	movw	r1, #591
	ldr	r0, .L330+4
	bl	printk
	mvn	r5, #5
.L282:
	ldrd	r2, r3, [r4, #12]
	cmp	r2, #0
	blt	.L283
	cmp	r3, #0
	bge	.L284
.L283:
	movw	r1, #597
	ldr	r0, .L330+8
	bl	printk
	mvn	r5, #5
.L284:
	ldrd	r2, r3, [r4, #24]
	cmp	r2, #0
	blt	.L285
	cmp	r3, #0
	bge	.L286
.L285:
	movw	r1, #603
	ldr	r0, .L330+12
	bl	printk
	mvn	r5, #5
.L286:
	ldr	r3, [r4]
	orrs	r6, r6, r3
	str	r6, [r4]
	cbz	r5, .L263
	movw	r2, #610
	ldr	r1, .L330+16
	ldr	r0, .L330+20
	bl	printk
	mov	r2, #288
	mov	r0, r4
	mov	r1, sp
	bl	memcpy
.L263:
	mov	r0, r5
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L289:
	movs	r5, #0
	b	.L281
.L288:
	mov	r5, r6
	b	.L263
.L331:
	.align	2
.L330:
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LANCHOR0+105
	.word	.LC43
	.fnend
	.size	mpp_enc_proc_hw_cfg, .-mpp_enc_proc_hw_cfg
	.align	1
	.global	mpp_enc_unref_osd_buf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_unref_osd_buf, %function
mpp_enc_unref_osd_buf:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cbz	r0, .L345
	ldr	r3, [r0]
	cbz	r3, .L345
	ldr	r7, .L349
	mov	r5, r0
	ldr	r8, .L349+4
	movs	r6, #0
.L335:
	ldr	r3, [r4, #4]
	cmp	r6, r3
	bcc	.L338
.L345:
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
.L338:
	ldr	r0, [r5, #136]
	cbz	r0, .L336
	mov	r2, r7
	mov	r1, r8
	bl	mpi_buf_unref_with_tag
.L336:
	ldr	r0, [r5, #88]
	cbz	r0, .L337
	mov	r2, r7
	mov	r1, r8
	bl	mpi_buf_unref_with_tag
.L337:
	adds	r6, r6, #1
	adds	r5, r5, #140
	b	.L335
.L350:
	.align	2
.L349:
	.word	.LANCHOR0+125
	.word	.LC44
	.fnend
	.size	mpp_enc_unref_osd_buf, .-mpp_enc_unref_osd_buf
	.align	1
	.global	mpp_enc_proc_export_osd_buf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_export_osd_buf, %function
mpp_enc_proc_export_osd_buf:
	.fnstart
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #104
	sub	sp, sp, #104
	mov	r7, r0
	bl	get_mpibuf_ops
	movs	r2, #104
	movs	r1, #0
	mov	r5, r0
	mov	r0, sp
	bl	memset
	cbz	r5, .L352
	ldr	r3, [r5, #44]
	cbz	r3, .L352
	ldr	r9, .L366+8
	mov	r4, r7
	ldr	r10, .L366+12
	movs	r6, #0
.L353:
	ldr	r3, [r7, #4]
	cmp	r3, r6
	bhi	.L359
	movs	r0, #0
	b	.L351
.L352:
	mov	r2, #724
	ldr	r1, .L366
	ldr	r0, .L366+4
	bl	printk
	mov	r0, #-1
.L351:
	add	sp, sp, #104
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L359:
	ldr	r0, [r4, #132]
	cmp	r0, #0
	ble	.L355
	bl	dma_buf_get
	cmn	r0, #4096
	mov	r8, r0
	bhi	.L356
	ldr	r3, [r5, #44]
	mov	r2, #-1
	mov	r1, sp
	blx	r3
	str	r0, [r4, #136]
	mov	r0, r8
	bl	dma_buf_put
.L355:
	ldr	r0, [r4, #84]
	cmp	r0, #0
	ble	.L357
	bl	dma_buf_get
	cmn	r0, #4096
	mov	r8, r0
	bhi	.L358
	ldr	r3, [r5, #44]
	mov	r2, #-1
	mov	r1, sp
	blx	r3
	str	r0, [r4, #88]
	mov	r0, r8
	bl	dma_buf_put
.L357:
	adds	r6, r6, #1
	adds	r4, r4, #140
	b	.L353
.L356:
	ldr	r2, [r4, #132]
	movw	r1, #739
	mov	r0, r9
	bl	printk
	b	.L355
.L358:
	ldr	r2, [r4, #84]
	movw	r1, #750
	mov	r0, r10
	bl	printk
	b	.L357
.L367:
	.align	2
.L366:
	.word	.LANCHOR0+147
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.fnend
	.size	mpp_enc_proc_export_osd_buf, .-mpp_enc_proc_export_osd_buf
	.align	1
	.global	mpp_enc_proc_tune_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_tune_cfg, %function
mpp_enc_proc_tune_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r6, [r1]
	.pad #40
	sub	sp, sp, #40
	mov	r8, r1
	cmp	r6, #0
	beq	.L383
	mov	r7, r0
	add	r5, sp, #12
	ldmia	r7!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	lsls	r3, r6, #31
	ldm	r7, {r0, r1, r2}
	it	mi
	ldrmi	r3, [r8, #4]
	stm	r5, {r0, r1, r2}
	it	mi
	strmi	r3, [r4, #4]
	ldr	r2, [r4, #4]
	cmp	r2, #2
	bls	.L384
	movs	r3, #2
	movw	r1, #770
	str	r3, [sp]
	movs	r3, #0
	ldr	r0, .L406
	mvn	r5, #5
	bl	printk
.L371:
	lsls	r7, r6, #30
	itt	mi
	ldrmi	r3, [r8, #8]
	strmi	r3, [r4, #8]
	ldr	r3, [r4, #8]
	cmp	r3, #1
	bls	.L373
	movs	r3, #1
	movs	r2, #0
	movw	r1, #778
	ldr	r0, .L406+4
	bl	printk
	mvn	r5, #5
.L373:
	lsls	r0, r6, #29
	itt	mi
	ldrmi	r3, [r8, #12]
	strmi	r3, [r4, #12]
	ldr	r3, [r4, #12]
	cmp	r3, #7
	bls	.L375
	movw	r1, #786
	ldr	r0, .L406+8
	bl	printk
	mvn	r5, #5
.L375:
	lsls	r1, r6, #28
	itt	mi
	ldrmi	r3, [r8, #16]
	strmi	r3, [r4, #16]
	ldr	r3, [r4, #16]
	cmp	r3, #3
	bls	.L377
	movw	r1, #794
	ldr	r0, .L406+12
	bl	printk
	mvn	r5, #5
.L377:
	lsls	r2, r6, #27
	itt	mi
	ldrmi	r3, [r8, #20]
	strmi	r3, [r4, #20]
	ldr	r3, [r4, #20]
	cmp	r3, #3
	bls	.L379
	movw	r1, #802
	ldr	r0, .L406+16
	bl	printk
	mvn	r5, #5
.L379:
	lsls	r3, r6, #26
	itt	mi
	ldrmi	r3, [r8, #24]
	strmi	r3, [r4, #24]
	ldr	r3, [r4, #24]
	cmp	r3, #8
	bls	.L381
	movw	r1, #810
	ldr	r0, .L406+20
	bl	printk
	mvn	r5, #5
.L381:
	ldr	r3, [r4]
	orrs	r6, r6, r3
	str	r6, [r4]
	cbz	r5, .L368
	movw	r2, #817
	ldr	r1, .L406+24
	ldr	r0, .L406+28
	bl	printk
	add	r6, sp, #12
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2}
	stm	r4, {r0, r1, r2}
.L368:
	mov	r0, r5
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L384:
	movs	r5, #0
	b	.L371
.L383:
	mov	r5, r6
	b	.L368
.L407:
	.align	2
.L406:
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LANCHOR0+175
	.word	.LC54
	.fnend
	.size	mpp_enc_proc_tune_cfg, .-mpp_enc_proc_tune_cfg
	.align	1
	.global	mpp_enc_proc_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_cfg, %function
mpp_enc_proc_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L541
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	.pad #12
	cmp	r1, r3
	mov	r4, r0
	mov	r7, r1
	mov	r5, r2
	beq	.L409
	bhi	.L410
	subs	r3, r3, #6
	cmp	r1, r3
	beq	.L411
	bhi	.L412
	subs	r3, r3, #8
	cmp	r1, r3
	beq	.L413
	adds	r3, r3, #4
	cmp	r1, r3
	beq	.L414
.L415:
	mov	r2, r5
	mov	r1, r7
	b	.L534
.L412:
	ldr	r3, .L541+4
	cmp	r1, r3
	bcc	.L415
	ldrb	r3, [r0, #416]	@ zero_extendqisi2
	lsls	r6, r3, #31
	bmi	.L431
	ldr	r1, [r0, #404]
	ldr	r0, [r0, #4]
	bl	enc_impl_gen_hdr
	ldr	r0, [r4, #404]
	bl	mpp_packet_get_length
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #416]
	str	r0, [r4, #412]
.L431:
	ldr	r3, .L541+8
	cmp	r7, r3
	bne	.L432
	mov	r1, #892
	ldr	r0, .L541+12
	bl	printk
	movw	r1, #893
	ldr	r0, .L541+16
	bl	printk
	ldr	r3, [r4, #404]
	str	r3, [r5]
.L433:
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	orr	r3, r3, #2
	strb	r3, [r4, #416]
	b	.L532
.L410:
	ldr	r3, .L541+20
	cmp	r1, r3
	beq	.L417
	bhi	.L418
	ldr	r3, .L541+24
	cmp	r1, r3
	beq	.L419
	adds	r3, r3, #2
	cmp	r1, r3
	bne	.L415
	movs	r2, #136
	mov	r1, r5
	addw	r0, r0, #4040
	bl	memcpy
	b	.L532
.L418:
	ldr	r3, .L541+28
	cmp	r1, r3
	beq	.L421
	adds	r3, r3, #253
	cmp	r1, r3
	beq	.L422
	subw	r3, r3, #767
	cmp	r1, r3
	bne	.L415
	movs	r3, #0
	str	r3, [sp]
	movw	r3, #5328
	ldr	r3, [r0, r3]
	str	r3, [sp, #4]
	ldr	r3, [r2]
	cbz	r3, .L439
	mov	r0, sp
	bl	mpp_enc_ref_cfg_init
.L439:
	ldr	r3, [sp, #4]
	cbnz	r3, .L440
	add	r0, sp, #4
	bl	mpp_enc_ref_cfg_init
	movw	r3, #5328
	ldr	r2, [sp, #4]
	str	r2, [r4, r3]
.L440:
	ldr	r1, [r5]
	cmp	r1, #5
	bhi	.L441
	tbh	[pc, r1, lsl #1]
.L443:
	.2byte	(.L446-.L443)/2
	.2byte	(.L445-.L443)/2
	.2byte	(.L445-.L443)/2
	.2byte	(.L445-.L443)/2
	.2byte	(.L444-.L443)/2
	.2byte	(.L442-.L443)/2
	.p2align 1
.L413:
	ldr	r6, [r2]
	movw	r1, #835
	ldr	r0, .L541+32
	bl	printk
	cbz	r6, .L424
	lsls	r3, r6, #31
	itt	mi
	ldrmi	r3, [r5, #4]
	strmi	r3, [r4, #604]
	movs	r3, #0
	str	r3, [r5]
.L424:
	ldr	r3, [r5, #104]
	cbz	r3, .L426
	add	r1, r5, #104
	add	r0, r4, #704
	bl	mpp_enc_proc_rc_cfg
	movs	r3, #0
	str	r3, [r5, #104]
.L426:
	ldr	r3, [r5, #304]
	cbz	r3, .L427
	add	r1, r5, #304
	add	r0, r4, #904
	bl	mpp_enc_proc_hw_cfg
	movs	r3, #0
	str	r3, [r5, #304]
.L427:
	movw	r6, #4732
	adds	r1, r5, r6
	ldr	r3, [r5, r6]
	cbz	r3, .L428
	add	r0, r4, #5312
	adds	r0, r0, #20
	bl	mpp_enc_proc_tune_cfg
	movs	r3, #0
	str	r3, [r5, r6]
.L428:
	ldr	r1, .L541+36
	mov	r2, r5
.L534:
	ldr	r0, [r4, #4]
	bl	enc_impl_proc_cfg
	b	.L535
.L414:
	cbnz	r2, .L430
.L532:
	movs	r6, #0
	b	.L429
.L430:
	mov	r1, r2
	add	r0, r0, #704
	bl	mpp_enc_proc_rc_cfg
.L535:
	mov	r6, r0
	b	.L429
.L411:
	ldr	r3, [r0, #468]
	adds	r3, r3, #1
	str	r3, [r0, #468]
	b	.L532
.L432:
	ldr	r1, [r4, #404]
	mov	r0, r5
	bl	mpp_packet_copy
	b	.L433
.L419:
	movw	r1, #903
	ldr	r0, .L541+40
	bl	printk
	b	.L532
.L417:
	cbz	r2, .L434
	ldr	r3, [r2]
	cmp	r3, #1
	bhi	.L435
	ldr	r2, .L541+44
	str	r3, [r0, #420]
	ldr	r2, [r2]
	lsls	r0, r2, #30
	bpl	.L532
	ldr	r1, .L541+48
	movw	r2, #911
	ldr	r0, .L541+52
.L539:
	bl	printk
	b	.L532
.L435:
	ldr	r1, .L541+48
	movw	r2, #913
	ldr	r0, .L541+56
.L536:
	bl	printk
.L533:
	mov	r6, #-1
.L429:
	ldr	r3, [r4, #1192]
	bic	r8, r7, #4
	sub	r2, r3, #8
	cmp	r2, #1
	bls	.L457
	ldr	r2, .L541+60
	cmp	r8, r2
	beq	.L479
	adds	r2, r2, #6
	cmp	r7, r2
	beq	.L479
	subs	r2, r2, #4
	cmp	r7, r2
	bne	.L459
	ldr	r3, [r5]
	tst	r3, #225
	beq	.L460
	movs	r3, #2
	b	.L458
.L434:
	movw	r2, #917
.L540:
	ldr	r1, .L541+48
	ldr	r0, .L541+64
.L538:
	bl	printk
	b	.L533
.L409:
	cbz	r2, .L437
	ldr	r3, [r2]
	cmp	r3, #2
	bhi	.L438
	ldr	r2, .L541+44
	str	r3, [r0, #424]
	ldr	r2, [r2]
	lsls	r1, r2, #30
	bpl	.L532
	movw	r2, #927
	ldr	r1, .L541+48
	ldr	r0, .L541+68
	b	.L539
.L438:
	movw	r2, #929
	ldr	r1, .L541+48
	ldr	r0, .L541+72
	b	.L536
.L437:
	movw	r2, #933
	b	.L540
.L446:
	bl	mpp_enc_ref_default
	str	r0, [sp]
.L447:
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L476
	ldr	r0, [sp, #4]
	bl	mpp_enc_ref_cfg_copy
	mov	r3, r0
	cbz	r0, .L449
	movw	r2, #681
	ldr	r1, .L541+76
	ldr	r0, .L541+80
	bl	printk
.L449:
	ldr	r1, [sp, #4]
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_set_cfg
	mov	r6, r0
	cbz	r0, .L450
	mov	r3, r0
	movw	r2, #685
	ldr	r1, .L541+76
	ldr	r0, .L541+84
	bl	printk
.L450:
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_update_hdr
	cbz	r0, .L451
	movs	r3, #0
	str	r3, [r4, #416]
.L451:
	ldr	r3, [r5]
	cbz	r3, .L448
	ldr	r3, [sp]
	cbz	r3, .L448
	mov	r0, sp
	bl	mpp_enc_ref_cfg_deinit
.L448:
	add	r3, r4, #5280
	add	r1, r5, #24
	adds	r3, r3, #24
	mov	r2, r5
.L452:
	ldr	r0, [r2], #4	@ unaligned
	cmp	r2, r1
	str	r0, [r3], #4	@ unaligned
	bne	.L452
	b	.L429
.L542:
	.align	2
.L541:
	.word	3276815
	.word	3276813
	.word	3276814
	.word	.LC56
	.word	.LC57
	.word	3309569
	.word	3276817
	.word	3310595
	.word	.LC55
	.word	3276801
	.word	.LC58
	.word	mpp_enc_debug
	.word	.LANCHOR0+197
	.word	.LC59
	.word	.LC60
	.word	3276803
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LANCHOR0+214
	.word	.LC65
	.word	.LC66
.L445:
	ldr	r0, [sp]
	bl	mpi_enc_gen_ref_cfg
	b	.L447
.L444:
	mov	r1, r5
	ldr	r0, [sp]
	bl	mpi_enc_gen_smart_gop_ref_cfg
	b	.L447
.L442:
	mov	r1, r5
	ldr	r0, [sp]
	bl	mpi_enc_gen_hir_skip_ref
	b	.L447
.L441:
	movw	r1, #675
	ldr	r0, .L543
	bl	printk
	b	.L447
.L476:
	mov	r6, r1
	b	.L448
.L421:
	add	r6, r0, #4160
	adds	r6, r6, #16
	mov	r0, r6
	bl	mpp_enc_unref_osd_buf
	mov	r2, #1128
	mov	r1, r5
	mov	r0, r6
	bl	memcpy
	mov	r0, r6
	bl	mpp_enc_proc_export_osd_buf
	b	.L532
.L422:
	movw	r3, #6674
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	cbnz	r3, .L453
	mov	r1, #624
	ldr	r0, .L543+4
	bl	printk
	b	.L533
.L453:
	ldr	r6, [r2]
	movw	r3, #6673
	ldrb	r8, [r0, r3]	@ zero_extendqisi2
	cmp	r6, #1024
	and	r8, r8, #3
	bls	.L454
	mov	r2, r6
	movw	r1, #631
	ldr	r0, .L543+8
	b	.L538
.L454:
	mov	r3, sp
	bic	r3, r3, #8160
	add	r9, r0, r8, lsl #10
	bic	r3, r3, #31
	add	r9, r9, #6656
	ldr	r1, [r2, #4]
	ldr	r3, [r3, #8]
	add	r9, r9, #23
	.syntax unified
@ 157 "./include/linux/uaccess.h" 1
	.syntax unified
adds r2, r1, r6; sbcscc r2, r2, r3; movcc r3, #0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r2, r6
	cbnz	r3, .L455
	mov	r0, r9
	bl	arm_copy_from_user
	mov	r2, r0
.L455:
	cmp	r2, #0
	beq	.L456
	subs	r0, r6, r2
	movs	r1, #0
	add	r0, r0, r9
	mvn	r6, #13
	bl	memset
	b	.L429
.L459:
	ldr	r2, .L543+12
	cmp	r7, r2
	bne	.L461
	ldr	r2, [r4, #608]
	tst	r2, #21
	bne	.L481
	ldr	r2, [r4, #704]
	tst	r2, #225
	bne	.L482
	cmp	r3, #7
	beq	.L463
	ldr	r2, .L543+16
	cmp	r3, r2
	beq	.L463
.L457:
	ldr	r3, .L543+20
	cmp	r7, r3
	beq	.L460
	ldr	r3, .L543+24
	cmp	r7, r3
	beq	.L460
.L461:
	ldr	r3, .L543+28
	cmp	r7, r3
	beq	.L460
	sub	r3, r3, #33280
	cmp	r7, r3
	bne	.L530
.L465:
	ldr	r3, [r4, #608]
	tst	r3, #5
	beq	.L528
.L460:
	movs	r3, #1
	str	r3, [r4, #452]
	ldr	r3, .L543+20
	cmp	r7, r3
	beq	.L467
	ldr	r3, .L543+12
	cmp	r7, r3
	beq	.L467
.L470:
	ldr	r3, .L543+24
	cmp	r8, r3
	bne	.L531
.L473:
	movs	r3, #0
	str	r3, [r4, #56]
.L408:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L463:
	ldr	r3, [r4, #1196]
	cmp	r3, #0
	beq	.L465
	movs	r3, #5
	b	.L458
.L479:
	movs	r3, #1
.L458:
	ldr	r2, .L543+32
	mov	r1, #270
	ldr	r0, .L543+36
	add	r3, r2, r3, lsl #2
	ldr	r2, [r3, #236]
	bl	printk
	ldr	r3, [r4, #464]
	orr	r3, r3, #1
	str	r3, [r4, #464]
	movs	r3, #0
	str	r3, [r4, #416]
	b	.L457
.L481:
	movs	r3, #3
	b	.L458
.L482:
	movs	r3, #4
	b	.L458
.L528:
	ldr	r3, [r4, #704]
	bics	r3, r3, #2
	bne	.L460
	movw	r3, #5332
	ldr	r3, [r4, r3]
	lsls	r2, r3, #29
	bne	.L460
.L471:
	ldr	r3, .L543+12
	cmp	r8, r3
	bne	.L470
	b	.L473
.L467:
	ldr	r3, [r4, #704]
	lsls	r3, r3, #24
	bpl	.L471
	ldr	r1, [r4, #752]
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_set_rc_igop
	b	.L471
.L531:
	ldr	r3, .L543+28
	cmp	r7, r3
.L537:
	bne	.L408
	b	.L473
.L456:
	ldr	r0, [r5]
	add	r1, r4, r8
	movw	r3, #6675
	add	r8, r8, #1
	strb	r0, [r1, r3]
	movw	r3, #6673
	movw	r1, #6674
	strb	r8, [r4, r3]
	ldrb	r3, [r4, r1]	@ zero_extendqisi2
	subs	r3, r3, #1
	strb	r3, [r4, r1]
	b	.L532
.L530:
	ldr	r3, .L543+24
	cmp	r8, r3
	b	.L537
.L544:
	.align	2
.L543:
	.word	.LC64
	.word	.LC67
	.word	.LC68
	.word	3276801
	.word	16777220
	.word	3276805
	.word	3276803
	.word	3310081
	.word	.LANCHOR0
	.word	.LC69
	.fnend
	.size	mpp_enc_proc_cfg, .-mpp_enc_proc_cfg
	.align	1
	.global	mpp_enc_proc_rc_update
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_proc_rc_update, %function
mpp_enc_proc_rc_update:
	.fnstart
	@ args = 0, pretend = 0, frame = 280
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r5, [r0, #452]
	.pad #324
	sub	sp, sp, #324
	cmp	r5, #0
	beq	.L545
	ldr	r6, .L606
	ldr	r3, [r6]
	lsls	r1, r3, #26
	bpl	.L547
	movw	r2, #1169
	ldr	r1, .L606+4
	ldr	r0, .L606+8
	bl	printk
.L547:
	mov	r2, #276
	movs	r1, #0
	add	r0, sp, #44
	bl	memset
	ldrd	r9, r8, [r4, #732]
	movw	r3, #5328
	ldr	r7, [r4, r3]
	cmp	r8, #0
	beq	.L579
	mov	r1, r8
	mov	r0, r9
	bl	__aeabi_idiv
	mov	r1, r0
	cbz	r0, .L580
.L548:
	ldr	r0, [r4, #752]
	bl	__aeabi_idiv
	lsls	r5, r0, #2
	cmp	r5, #8
	it	ge
	movge	r5, #8
.L549:
	ldr	r3, [r4, #612]
	str	r3, [sp, #44]
	ldr	r3, [r4, #616]
	str	r3, [sp, #48]
	ldr	r3, [r4, #708]
	cmp	r3, #4
	bhi	.L550
	tbh	[pc, r3, lsl #1]
.L552:
	.2byte	(.L555-.L552)/2
	.2byte	(.L554-.L552)/2
	.2byte	(.L553-.L552)/2
	.2byte	(.L550-.L552)/2
	.2byte	(.L551-.L552)/2
	.p2align 1
.L579:
	movs	r1, #1
	b	.L548
.L580:
	movs	r5, #8
	b	.L549
.L607:
	.align	2
.L606:
	.word	mpp_enc_debug
	.word	.LANCHOR0+260
	.word	.LC72
.L554:
	movs	r3, #1
.L603:
	str	r3, [sp, #52]
.L555:
	ldr	r3, [r4, #728]
	add	ip, sp, #276
	ldr	lr, [r4, #744]
	str	r8, [sp, #64]
	strd	r3, r9, [sp, #56]
	add	r9, r4, #904
	ldr	r3, [r4, #740]
	str	lr, [sp, #72]
	str	r3, [sp, #68]
	ldr	r3, [r4, #748]
	str	r3, [sp, #76]
	ldr	r3, [r4, #752]
	str	r3, [sp, #84]
	ldr	r3, [r4, #804]
	str	r3, [sp, #108]
	ldr	r3, [r4, #808]
	str	r3, [sp, #112]
	ldr	r3, [r4, #812]
	str	r3, [sp, #116]
	ldr	r3, [r4, #852]
	str	r3, [sp, #164]
	ldr	r3, [r4, #848]
	str	r3, [sp, #168]
	ldr	r3, [r4, #860]
	str	r3, [sp, #172]
	ldr	r3, [r4, #856]
	str	r3, [sp, #176]
	ldr	r3, [r4, #864]
	str	r3, [sp, #180]
	ldr	r3, [r4, #716]
	str	r3, [sp, #96]
	ldr	r3, [r4, #720]
	str	r3, [sp, #100]
	ldr	r3, [r4, #724]
	str	r3, [sp, #92]
	movw	r3, #5336
	ldr	r3, [r4, r3]
	str	r3, [sp, #296]
	movw	r3, #5340
	ldr	r3, [r4, r3]
	str	r3, [sp, #300]
	add	r3, r4, #5344
	ldr	r3, [r3]
	str	r3, [sp, #304]
	movw	r3, #5348
	ldr	r3, [r4, r3]
	str	r3, [sp, #308]
	movw	r3, #5352
	ldr	r3, [r4, r3]
	str	r3, [sp, #312]
	movw	r3, #5356
	ldr	r3, [r4, r3]
	str	r3, [sp, #316]
	ldr	r3, [r4, #868]
	str	r3, [sp, #256]
	add	r3, r4, #888
	mov	r8, r3
.L556:
	ldr	r0, [r3]	@ unaligned
	adds	r3, r3, #8
	ldr	r1, [r3, #-4]	@ unaligned
	cmp	r3, r9
	mov	r2, ip
	stmia	r2!, {r0, r1}
	mov	ip, r2
	bne	.L556
	add	r3, r4, #872
	add	ip, sp, #260
.L557:
	ldr	r0, [r3]	@ unaligned
	adds	r3, r3, #8
	ldr	r1, [r3, #-4]	@ unaligned
	cmp	r3, r8
	mov	r2, ip
	stmia	r2!, {r0, r1}
	mov	ip, r2
	bne	.L557
	cmp	lr, #0
	bne	.L558
	movw	r1, #1087
	ldr	r3, .L608
	str	r1, [sp]
	ldr	r2, .L608+4
	ldr	r0, .L608+8
	bl	printk
.L558:
	ldr	r3, [r4, #764]
	cbz	r3, .L604
	cmp	r3, #60
	it	ge
	movge	r3, #60
	mov	r5, r3
.L604:
	cmp	r5, #1
	ldr	r3, [r4, #1192]
	it	lt
	movlt	r5, #1
	cmp	r3, #8
	str	r5, [sp, #104]
	beq	.L560
	bhi	.L561
	cmp	r3, #7
.L605:
	bne	.L563
.L562:
	ldr	r3, [r4, #816]
	ldr	r1, [r4, #820]
	ldr	r2, [r4, #828]
	str	r3, [sp, #136]
	ldr	r3, [r4, #824]
	str	r1, [sp, #140]
	cmp	r3, #0
	it	eq
	moveq	r3, r1
	str	r3, [sp, #148]
	ldr	r3, [r4, #832]
	str	r2, [sp, #144]
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [sp, #152]
	ldr	r3, [r4, #840]
	str	r3, [sp, #156]
	ldr	r3, [r4, #844]
	str	r3, [sp, #160]
.L566:
	movs	r3, #0
	mov	r2, #256
	strd	r3, r3, [sp, #128]
	strd	r2, r3, [sp, #120]
	ldr	r3, [r4, #760]
	str	r3, [sp, #200]
	ldr	r3, [r4, #768]
	str	r3, [sp, #220]
	ldr	r3, [r4, #772]
	str	r3, [sp, #224]
	ldr	r3, [r4, #776]
	str	r3, [sp, #228]
	ldr	r3, [r4, #792]
	str	r3, [sp, #244]
	ldr	r3, [r4, #780]
	str	r3, [sp, #232]
	ldr	r3, [r4, #784]
	str	r3, [sp, #236]
	ldr	r3, [r4, #788]
	str	r3, [sp, #240]
	ldr	r3, [r4, #796]
	str	r3, [sp, #248]
	ldr	r3, [r4, #800]
	str	r3, [sp, #252]
	ldr	r5, [r7, #64]
	cbz	r5, .L568
	ldrd	r0, r1, [r4, #744]
	str	r5, [sp, #88]
	bl	__aeabi_idiv
	cmp	r5, r0
	blt	.L568
	ldr	r3, [sp, #84]
	cmp	r5, r3
	bge	.L568
	movs	r3, #1
	str	r3, [sp, #80]
	ldr	r3, [sp, #160]
	cbnz	r3, .L568
	movs	r3, #2
	str	r3, [sp, #160]
.L568:
	ldr	r3, [r4, #1192]
	ldr	r7, .L608+12
	cmp	r3, #7
	beq	.L570
	ldr	r2, .L608+16
	cmp	r3, r2
	bne	.L571
.L570:
	ldr	r2, .L608+20
	ldr	r3, .L608+24
	ldr	r0, [sp, #68]
	ldr	r1, [sp, #56]
	cmp	r1, #0
	ite	ne
	movne	r1, r3
	moveq	r1, r2
	cmp	r0, #0
	it	eq
	moveq	r3, r2
	ldr	r0, [sp, #88]
	ldr	r2, [sp, #52]
	str	r0, [sp, #36]
	ldr	r0, [sp, #84]
	add	r2, r7, r2, lsl #2
	ldr	r2, [r2, #308]
	str	r0, [sp, #32]
	ldr	r0, [sp, #76]
	str	r0, [sp, #28]
	ldr	r0, [sp, #72]
	strd	r3, r0, [sp, #20]
	ldr	r3, [sp, #64]
	ldr	r0, .L608+28
	str	r3, [sp, #16]
	ldr	r3, [sp, #60]
	strd	r1, r3, [sp, #8]
	movw	r1, #1154
	ldr	r3, [r4, #720]
	str	r3, [sp, #4]
	ldr	r3, [r4, #716]
	str	r3, [sp]
	ldr	r3, [r4, #724]
	bl	printk
.L571:
	movw	r3, #5380
	ldr	r3, [r4, r3]
	cbnz	r3, .L574
	movw	r3, #5384
	ldr	r3, [r4, r3]
	cbz	r3, .L575
.L574:
	movs	r3, #1
	str	r3, [sp, #292]
.L575:
	add	r1, sp, #44
	ldr	r0, [r4, #60]
	bl	rc_update_usr_cfg
	movs	r3, #0
	str	r3, [r4, #704]
	str	r3, [r4, #608]
	ldr	r3, [r6]
	lsls	r3, r3, #26
	mov	r5, r0
	bpl	.L576
	movw	r2, #1181
	ldr	r1, .L608+32
	ldr	r0, .L608+36
	bl	printk
.L576:
	movs	r3, #0
	str	r3, [r4, #452]
	ldr	r3, [r4, #440]
	mov	r0, r4
	ldr	r2, [sp, #80]
	ldr	r1, .L608+40
	str	r3, [r4, #444]
	movw	r3, #5360
	str	r2, [r4, r3]
	ldr	r3, [sp, #156]
	ldr	r2, [sp, #52]
	str	r3, [sp, #32]
	ldr	r3, [sp, #148]
	add	r2, r7, r2, lsl #2
	ldr	r2, [r2, #308]
	str	r3, [sp, #28]
	ldr	r3, [sp, #152]
	str	r3, [sp, #24]
	ldr	r3, [sp, #140]
	str	r3, [sp, #20]
	ldr	r3, [sp, #144]
	str	r3, [sp, #16]
	ldr	r3, [sp, #136]
	str	r3, [sp, #12]
	ldr	r3, [sp, #84]
	str	r3, [sp, #8]
	ldr	r3, [sp, #100]
	str	r3, [sp, #4]
	ldr	r3, [sp, #92]
	str	r3, [sp]
	ldr	r3, [sp, #96]
	bl	update_rc_cfg_log.constprop.1
.L545:
	mov	r0, r5
	add	sp, sp, #324
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L550:
	movs	r3, #3
	b	.L603
.L553:
	movs	r3, #2
	b	.L603
.L551:
	movs	r3, #4
	b	.L603
.L561:
	cmp	r3, #9
	beq	.L562
	ldr	r2, .L608+16
	cmp	r3, r2
	b	.L605
.L560:
	ldr	r3, [r4, #1204]
	ldr	r2, [r4, #1208]
	str	r3, [sp, #136]
	ldr	r3, [r4, #1212]
	str	r2, [sp, #140]
	strd	r3, r2, [sp, #144]
	str	r3, [sp, #152]
	b	.L566
.L563:
	movw	r2, #1114
	ldr	r1, .L608+44
	ldr	r0, .L608+48
	bl	printk
	b	.L566
.L609:
	.align	2
.L608:
	.word	.LANCHOR0+283
	.word	.LC73
	.word	.LC74
	.word	.LANCHOR0
	.word	16777220
	.word	.LC71
	.word	.LC70
	.word	.LC76
	.word	.LANCHOR0+260
	.word	.LC77
	.word	.LC18
	.word	.LANCHOR0+294
	.word	.LC75
	.fnend
	.size	mpp_enc_proc_rc_update, .-mpp_enc_proc_rc_update
	.align	1
	.global	mpp_enc_alloc_output_from_bufpool
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_alloc_output_from_bufpool, %function
mpp_enc_alloc_output_from_bufpool:
	.fnstart
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #56
	sub	sp, sp, #56
	mov	r5, r0
	bl	mpp_enc_check_frm_pkt
	mov	r6, r0
	cmp	r0, #0
	bne	.L610
	mov	r1, r0
	ldr	r0, [r5, #372]
	bl	mpp_packet_set_length
	ldr	r8, [r5, #396]
	ldr	r7, .L644
	cmp	r8, #0
	bne	.L612
	ldr	r4, [r5, #612]
	ldr	r8, [r5, #372]
	adds	r4, r4, #15
	bic	r3, r4, #15
	ldr	r4, [r5, #616]
	adds	r4, r4, #15
	bic	r4, r4, #15
	muls	r4, r3, r4
	ldr	r3, [r5]
	cmp	r3, #8
	mov	r3, #0
	str	r3, [sp, #20]
	itt	eq
	addeq	r4, r4, r4, lsl #1
	lsreq	r4, r4, #1
	bl	get_mpibuf_ops
	mov	r9, r0
	cbnz	r4, .L614
	movw	r1, #1268
	ldr	r3, .L644+4
	str	r1, [sp]
	ldr	r2, .L644+8
	ldr	r0, .L644+12
	bl	printk
.L614:
	cmp	r9, #0
	beq	.L616
	movw	r10, #5404
	ldr	r3, [r5, r10]
	cbnz	r3, .L617
	ldr	r3, [r9, #52]
	cbz	r3, .L617
	movs	r1, #2
	mov	r0, r4
	blx	r3
	str	r0, [r5, r10]
.L617:
	movw	r3, #5404
	ldr	r0, [r5, r3]
	cbz	r0, .L616
	ldr	r3, [r9, #60]
	cbz	r3, .L616
	blx	r3
	movs	r2, #32
	movs	r1, #0
	mov	r10, r0
	add	r0, sp, #24
	bl	memset
	cmp	r10, #0
	beq	.L616
	ldr	r3, .L644+4
	add	r2, sp, #20
	add	r1, sp, #24
	movs	r0, #0
	str	r10, [sp, #36]
	str	r3, [sp]
	ldr	r3, .L644+16
	str	r4, [sp, #28]
	bl	mpp_buffer_import_with_tag
	ldr	r3, [r9, #16]
	cbz	r3, .L616
	mov	r0, r10
	blx	r3
.L616:
	ldr	r0, [sp, #20]
	cbnz	r0, .L623
	ldr	r9, .L644+4
	mov	r2, r4
	ldr	r3, .L644+16
	add	r1, sp, #20
	str	r9, [sp]
	bl	mpp_buffer_get_with_tag
	ldr	r3, [sp, #20]
	cbnz	r3, .L623
	movw	r1, #1292
	mov	r3, r9
	str	r1, [sp]
	ldr	r2, .L644+20
	ldr	r0, .L644+12
	bl	printk
.L623:
	ldr	r0, [sp, #20]
	add	r3, r8, #72
	ldr	r1, .L644+4
	movs	r4, #0
	str	r3, [r5, #396]
	str	r0, [r8, #72]
	bl	mpp_buffer_get_mpi_buf_id_with_caller
	ldr	r1, .L644+4
	str	r4, [r8, #84]
	str	r0, [r8, #76]
	ldr	r0, [sp, #20]
	bl	mpp_buffer_get_size_with_caller
	ldr	r1, .L644+4
	str	r0, [r8, #96]
	ldr	r0, [sp, #20]
	bl	mpp_buffer_get_ptr_with_caller
	ldr	r1, .L644+4
	strd	r0, r0, [r8, #24]
	ldr	r0, [sp, #20]
	bl	mpp_buffer_get_size_with_caller
	ldr	r2, [r7]
	lsls	r2, r2, #26
	ldr	r3, [sp, #20]
	strd	r0, r4, [r8, #32]
	str	r3, [r8, #68]
	bpl	.L610
	str	r3, [sp]
	movw	r2, #1306
	ldr	r3, [r5, #372]
	ldr	r1, .L644+24
	ldr	r0, .L644+28
	bl	printk
.L610:
	mov	r0, r6
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L612:
	ldr	r3, [r7]
	lsls	r3, r3, #26
	bpl	.L610
	ldr	r4, [r5, #372]
	mov	r0, r4
	bl	mpp_packet_get_pos
	mov	r7, r0
	ldr	r0, [r5, #372]
	bl	mpp_packet_get_length
	mov	r3, r4
	movw	r2, #1311
	ldr	r1, .L644+24
	strd	r7, r0, [sp, #4]
	str	r8, [sp]
	ldr	r0, .L644+32
	bl	printk
	b	.L610
.L645:
	.align	2
.L644:
	.word	mpp_enc_debug
	.word	.LANCHOR0+328
	.word	.LC78
	.word	.LC74
	.word	.LC44
	.word	.LC79
	.word	.LANCHOR0+362
	.word	.LC80
	.word	.LC81
	.fnend
	.size	mpp_enc_alloc_output_from_bufpool, .-mpp_enc_alloc_output_from_bufpool
	.align	1
	.global	mpp_enc_alloc_output_from_ringbuf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_alloc_output_from_ringbuf, %function
mpp_enc_alloc_output_from_ringbuf:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #16
	movs	r3, #0
	ldr	r5, [r0, #612]
	mov	r4, r0
	str	r3, [sp, #12]
	adds	r5, r5, #15
	bic	r3, r5, #15
	ldr	r5, [r0, #616]
	adds	r5, r5, #15
	bic	r5, r5, #15
	muls	r5, r3, r5
	ldr	r3, [r0]
	ldrd	r6, r0, [r0, #456]
	cmp	r3, #8
	it	ne
	lsrne	r5, r5, #1
	bl	mpp_enc_refs_next_frm_is_intra
	cmp	r0, #0
	bne	.L658
	ldr	r6, [r6, #4]
	cmp	r6, #1
	beq	.L648
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_next_frm_is_kpfrm
	adds	r6, r0, #0
	it	ne
	movne	r6, #1
.L648:
	movw	r3, #10776
	ldr	r3, [r4, r3]
	cbz	r3, .L650
	ldr	r3, [r3, #28]
	cbnz	r3, .L650
	bl	get_vsm_ops
	cbnz	r0, .L650
	movw	r3, #10780
	ldr	r2, [r4, r3]
	cbnz	r2, .L652
	str	r5, [r4, r3]
.L652:
	ldr	r2, [r4, r3]
	cmp	r2, #16384
	it	cc
	movcc	r2, #16384
	addw	r2, r2, #4095
	bic	r2, r2, #4080
	bic	r2, r2, #15
	str	r2, [r4, r3]
	movw	r3, #10808
	ldr	r3, [r4, r3]
	ldr	r0, [r3, #12]
	cbz	r0, .L653
	str	r0, [sp, #12]
.L654:
	movw	r3, #10784
	ldr	r1, [sp, #12]
	ldr	r2, [r4, r3]
	movw	r3, #10776
	ldr	r0, [r4, r3]
	bl	ring_buf_init
.L650:
	movw	r3, #10828
	movw	r1, #10776
	ldr	r3, [r4, r3]
	movs	r2, #0
	ldr	r1, [r4, r1]
	add	r0, r4, #372
	str	r3, [sp]
	mov	r3, r6
	bl	mpp_packet_new_ring_buf
	cbz	r0, .L656
	adds	r3, r0, #3
	ite	eq
	movweq	r2, #10788
	movwne	r2, #10792
	ldr	r3, [r4, r2]
	adds	r3, r3, #1
	str	r3, [r4, r2]
	b	.L646
.L658:
	movs	r6, #1
	b	.L648
.L653:
	ldr	r3, .L664
	add	r1, sp, #12
	str	r3, [sp]
	ldr	r3, .L664+4
	bl	mpp_ring_buffer_get_with_tag
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.L654
	movw	r1, #1350
	ldr	r0, .L664+8
	bl	printk
	mov	r0, #-1
.L646:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L656:
	ldr	r3, [r4, #372]
	mov	r0, r4
	adds	r3, r3, #72
	str	r3, [r4, #396]
	bl	mpp_enc_check_frm_pkt
	b	.L646
.L665:
	.align	2
.L664:
	.word	.LANCHOR0+396
	.word	.LC44
	.word	.LC82
	.fnend
	.size	mpp_enc_alloc_output_from_ringbuf, .-mpp_enc_alloc_output_from_ringbuf
	.align	1
	.global	mpp_enc_impl_alloc_task
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_alloc_task, %function
mpp_enc_impl_alloc_task:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	movs	r1, #124
	mov	r4, r0
	ldr	r0, .L669
	bl	mpp_osal_calloc
	str	r0, [r4, #456]
	cbz	r0, .L668
	bl	mpp_time
	strd	r0, [r4, #40]
	bl	mpp_time
	strd	r0, [r4, #24]
	bl	mpp_time
	strd	r0, [r4, #32]
	movs	r0, #0
.L666:
	pop	{r4, pc}
.L668:
	mov	r0, #-1
	b	.L666
.L670:
	.align	2
.L669:
	.word	.LANCHOR0+430
	.fnend
	.size	mpp_enc_impl_alloc_task, .-mpp_enc_impl_alloc_task
	.align	1
	.global	mpp_enc_impl_free_task
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_free_task, %function
mpp_enc_impl_free_task:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r1, [r0, #456]
	cbz	r1, .L672
	ldr	r0, .L676
	bl	mpp_osal_free
	movs	r3, #0
	str	r3, [r4, #456]
.L672:
	movs	r0, #0
	pop	{r4, pc}
.L677:
	.align	2
.L676:
	.word	.LANCHOR0+454
	.fnend
	.size	mpp_enc_impl_free_task, .-mpp_enc_impl_free_task
	.align	1
	.global	mpp_enc_impl_get_roi_osd
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_get_roi_osd, %function
mpp_enc_impl_get_roi_osd:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r3, [r0, #4040]
	mov	r6, r1
	cbz	r3, .L679
	addw	r1, r0, #4040
	movs	r2, #136
	add	r0, r0, #5408
	bl	memcpy
	movs	r3, #0
	str	r3, [r4, #4040]
.L679:
	movw	r7, #4176
	add	r8, r4, r7
	ldr	r3, [r4, r7]
	cbz	r3, .L680
	add	r5, r4, #5536
	adds	r5, r5, #8
	mov	r0, r5
	bl	mpp_enc_unref_osd_buf
	mov	r2, #1128
	mov	r1, r8
	mov	r0, r5
	bl	memcpy
	movs	r3, #0
	str	r3, [r4, r7]
.L680:
	cbz	r6, .L682
	add	r1, r4, #5408
	ldr	r3, [r1]
	cbz	r3, .L683
	mov	r0, r6
	bl	mpp_frame_add_roi
.L683:
	movw	r3, #5544
	adds	r1, r4, r3
	ldr	r3, [r4, r3]
	cbz	r3, .L682
	mov	r0, r6
	bl	mpp_frame_add_osd
.L682:
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	.fnend
	.size	mpp_enc_impl_get_roi_osd, .-mpp_enc_impl_get_roi_osd
	.align	1
	.global	mpp_enc_impl_reg_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_reg_cfg, %function
mpp_enc_impl_reg_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	ldr	r6, [r0, #456]
	.pad #52
	sub	sp, sp, #52
	mov	r8, r1
	add	r7, r0, #64
	add	r5, r6, #20
	ldrb	r3, [r6, #11]	@ zero_extendqisi2
	ands	r3, r3, #1
	beq	.L698
	ldr	r6, .L875
	ldr	r8, [r0, #8]
	ldr	r3, [r6]
	lsls	r0, r3, #31
	bpl	.L699
	mov	r2, #1624
	ldr	r1, .L875+4
	ldr	r0, .L875+8
	bl	printk
.L699:
	ldr	r3, [r4, #224]
	movs	r1, #0
	movs	r2, #104
	add	r0, r4, #224
	ldrd	fp, r10, [r4, #228]
	str	r3, [sp, #36]
	ldrd	r9, r3, [r4, #236]
	str	r3, [sp, #28]
	ldr	r3, [r4, #244]
	str	r3, [sp, #32]
	bl	memset
	strd	r10, r9, [r4, #232]
	ldr	r3, [sp, #36]
	strd	r3, fp, [r4, #224]
	ldr	r3, [sp, #28]
	str	r3, [r4, #240]
	ldr	r3, [sp, #32]
	str	r3, [r4, #244]
	ldr	r3, [r6]
	lsls	r1, r3, #26
	bpl	.L700
	ldrh	r3, [r4, #222]
	movw	r2, #1627
	ldr	r1, .L875+4
	ldr	r0, .L875+12
	bl	printk
.L700:
	mov	r1, r5
	ldr	r0, [r4, #4]
	bl	enc_impl_proc_hal
	mov	r9, r0
	cbz	r0, .L701
	str	r0, [sp]
	movw	r3, #1628
	ldr	r0, .L875+16
	mov	r2, r4
	mov	r1, r3
.L874:
	bl	printk
	mov	r9, #0
	b	.L697
.L701:
	ldr	r3, [r6]
	lsls	r2, r3, #26
	bpl	.L703
	ldrh	r3, [r4, #222]
	movw	r2, #1630
	ldr	r1, .L875+4
	ldr	r0, .L875+20
	bl	printk
.L703:
	mov	r1, r5
	mov	r0, r8
	bl	mpp_enc_hal_get_task
	cbz	r0, .L704
	movw	r3, #1631
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L875+24
	bl	printk
.L697:
	mov	r0, r9
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L704:
	ldr	r3, [r6]
	lsls	r3, r3, #26
	bpl	.L705
	ldrh	r3, [r4, #222]
	movw	r2, #1633
	ldr	r1, .L875+4
	ldr	r0, .L875+28
	bl	printk
.L705:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_hal_start
	cbz	r0, .L706
	movw	r3, #1634
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L875+32
	b	.L874
.L706:
	ldr	r3, [r6]
	lsls	r7, r3, #26
	bpl	.L707
	ldrh	r3, [r4, #222]
	movw	r2, #1636
	ldr	r1, .L875+4
	ldr	r0, .L875+36
	bl	printk
.L707:
	mov	r1, r5
	mov	r0, r8
	bl	mpp_enc_hal_gen_regs
	mov	r9, r0
	cbz	r0, .L708
	movw	r3, #1637
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L875+40
	b	.L874
.L708:
	ldr	r3, [r6]
	lsls	r5, r3, #26
	bpl	.L709
	ldrb	r3, [r4, #221]	@ zero_extendqisi2
	mov	r2, #1640
	ldr	r1, .L875+4
	ldr	r0, .L875+44
	str	r3, [sp, #4]
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	ubfx	r3, r3, #2, #1
	str	r3, [sp]
	ldrh	r3, [r4, #222]
	bl	printk
.L709:
	ldr	r3, [r6]
	lsls	r4, r3, #31
	bpl	.L697
	movw	r2, #1641
	ldr	r1, .L875+4
	ldr	r0, .L875+48
	bl	printk
	b	.L697
.L698:
	strd	r1, r3, [r0, #368]
	cbz	r1, .L764
	ldr	r3, [r0, #4032]
	cbnz	r3, .L711
	mov	r0, r1
	bl	mpp_frame_get_hor_stride
	mov	r10, r0
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_ver_stride
	mov	fp, r0
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_width
	mov	r9, r0
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_height
	ldr	r2, [r4, #656]
	bic	r2, r2, #2
	cmp	r2, #1
	it	eq
	moveq	r2, r9
	mov	r3, r0
	it	eq
	moveq	r9, r0
	ldrd	r0, ip, [r4, #620]
	it	eq
	moveq	r3, r2
	ldrd	r2, r1, [r4, #612]
	cmp	r10, r0
	bne	.L713
	cmp	fp, ip
	bne	.L713
	cmp	r2, r9
	bhi	.L713
	cmp	r1, r3
	bls	.L711
.L713:
	strd	r2, r1, [sp, #8]
	mov	r2, r9
	strd	r0, ip, [sp, #16]
	movw	r1, #1793
	strd	r10, fp, [sp]
	ldr	r0, .L875+52
	bl	printk
.L764:
	mov	r9, #-1
.L710:
	mov	r1, r6
	mov	r0, r4
	bl	mpp_enc_terminate_task
	b	.L697
.L711:
	mov	r0, r8
	bl	mpp_frame_get_idr_request
	cbz	r0, .L714
	ldr	r3, [r4, #464]
	orr	r3, r3, #1
	str	r3, [r4, #464]
	movs	r3, #0
	str	r3, [r4, #416]
.L714:
	movs	r2, #100
	movs	r1, #0
	mov	r0, r5
	add	r10, r4, #464
	bl	memset
	mov	r2, #304
	movs	r1, #0
	mov	r0, r7
	bl	memset
	ldr	r3, [r6, #4]
	adds	r2, r3, #1
	str	r2, [r6, #4]
	strh	r3, [r4, #222]	@ movhi
	movs	r3, #0
	strd	r7, r10, [r6, #24]
	str	r3, [r6, #80]
	ldr	r3, [r4, #368]
	str	r3, [r4, #360]
	ldr	r3, .L875
	ldr	r2, [r3]
	mov	r8, r3
	tst	r2, #32
	beq	.L715
	ldrh	r3, [r4, #222]
	movw	r2, #1839
	ldr	r1, .L875+56
	ldr	r0, .L875+60
	bl	printk
.L715:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_frm_check_drop
	mov	r9, r0
	cbz	r0, .L716
	str	r0, [sp]
	mov	r3, #1840
	ldr	r0, .L875+64
	mov	r2, r4
	mov	r1, r3
.L872:
	bl	printk
	b	.L710
.L716:
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	orr	r3, r3, #16
	strb	r3, [r6, #8]
	ldr	r3, [r8]
	lsls	r0, r3, #26
	bpl	.L717
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	movw	r2, #1842
	ldr	r1, .L875+56
	and	r3, r3, #1
	ldr	r0, .L875+68
	str	r3, [sp]
	ldrh	r3, [r4, #222]
	bl	printk
.L717:
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	lsls	r1, r3, #31
	bpl	.L718
	movs	r3, #0
	str	r3, [r6, #20]
	str	r3, [r6, #68]
	b	.L764
.L876:
	.align	2
.L875:
	.word	mpp_enc_debug
	.word	.LANCHOR0+477
	.word	.LC83
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC84
	.word	.LC85
	.word	.LC10
	.word	.LC11
	.word	.LC86
	.word	.LC87
	.word	.LC88
	.word	.LANCHOR0+498
	.word	.LC89
	.word	.LC90
	.word	.LC91
.L718:
	ldr	r3, [r4, #464]
	cbz	r3, .L719
	mov	r1, r10
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_set_usr_cfg
.L719:
	movs	r3, #1
	mov	r0, r4
	str	r3, [r6, #20]
	bl	mpp_enc_alloc_output_from_ringbuf
	mov	r9, r0
	cmp	r0, #0
	bne	.L710
	ldr	r3, [r4, #368]
	str	r3, [r6, #72]
	ldr	r3, [r4, #392]
	str	r3, [r6, #76]
	ldr	r3, [r4, #372]
	str	r3, [r6, #48]
	ldr	r3, [r4, #396]
	str	r3, [r6, #52]
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r6, #8]
	ldr	r3, [r4, #396]
	str	r3, [r6, #52]
	ldr	r3, [r4, #372]
	cbnz	r3, .L720
	movw	r1, #1868
	ldr	r3, .L877
	str	r1, [sp]
	ldr	r2, .L877+4
	ldr	r0, .L877+8
	bl	printk
.L720:
	ldr	r1, [r4, #368]
	mov	r0, r4
	bl	mpp_enc_impl_get_roi_osd
	ldr	r3, [r4, #56]
	cbnz	r3, .L721
	movs	r3, #1
	str	r3, [r4, #56]
.L721:
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	lsls	r2, r3, #31
	bmi	.L722
	ldr	r1, [r4, #404]
	ldr	r0, [r4, #4]
	bl	enc_impl_gen_hdr
	ldr	r0, [r4, #404]
	bl	mpp_packet_get_length
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #416]
	ldr	r3, [r8]
	lsls	r3, r3, #26
	str	r0, [r4, #412]
	bpl	.L723
	str	r0, [sp]
	movw	r2, #1884
	ldrh	r3, [r4, #222]
	ldr	r1, .L877+12
	ldr	r0, .L877+16
	bl	printk
.L723:
	ldr	r1, [r4, #404]
	ldr	r0, [r4, #372]
	bl	mpp_packet_append
	ldr	r3, [r4, #412]
	str	r3, [r6, #56]
	ldr	r3, [r6, #68]
	ldr	r2, [r4, #412]
	add	r3, r3, r2
	str	r3, [r6, #68]
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	orr	r3, r3, #8
	strb	r3, [r4, #416]
	ldr	r3, [r8]
	lsls	r1, r3, #26
	bpl	.L725
	movw	r2, #1891
	ldr	r1, .L877+12
	ldr	r0, .L877+20
	bl	printk
.L722:
	ldr	r3, [r8]
	lsls	r2, r3, #26
	bpl	.L725
	movw	r2, #1893
	ldr	r1, .L877+12
	ldr	r0, .L877+24
	bl	printk
.L725:
	ldr	r1, .L877+28
	mov	r0, r5
	bl	check_hal_task_pkt_len
	ldr	r3, [r8]
	lsls	r3, r3, #26
	bpl	.L727
	ldrh	r3, [r4, #222]
	movw	r2, #1897
	ldr	r1, .L877+12
	ldr	r0, .L877+32
	bl	printk
.L727:
	mov	r1, r5
	ldr	r0, [r4, #4]
	bl	enc_impl_start
	mov	r9, r0
	cbz	r0, .L728
	movw	r3, #1898
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L877+36
	b	.L872
.L728:
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_stash
	ldrd	r10, r3, [r4, #4]
	ldr	fp, [r6, #48]
	str	r3, [sp, #32]
	movw	r3, #5336
	ldr	r2, [r4, r3]
	movw	r3, #10832
	str	r2, [r4, #280]
	ldr	r1, [r4, r3]
	str	r1, [r4, #284]
	str	r2, [r4, r3]
	movw	r3, #5388
	ldr	r3, [r4, r3]
	cbz	r3, .L729
	movw	r3, #10812
	ldr	r3, [r4, r3]
	str	r3, [r6, #84]
	add	r3, r4, #10816
	ldr	r3, [r3]
	str	r3, [r6, #88]
	movw	r3, #10820
	ldr	r3, [r4, r3]
	str	r3, [r6, #92]
	movw	r3, #10824
	ldr	r3, [r4, r3]
	str	r3, [r6, #96]
.L729:
	movw	r3, #5380
	ldr	r3, [r4, r3]
	cbz	r3, .L730
.L733:
	ldr	r3, [r8]
	lsls	r0, r3, #26
	bpl	.L732
	ldrh	r3, [r4, #222]
	movw	r2, #1483
	ldr	r1, .L877+40
	ldr	r0, .L877+44
	bl	printk
.L732:
	mov	r1, r7
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_get_cpb
	ldr	r3, [r8]
	lsls	r1, r3, #15
	bpl	.L735
	ldrh	r3, [r4, #78]
	movw	r2, #1487
	ldr	r1, .L877+40
	ldr	r0, .L877+48
	bl	printk
.L735:
	mov	r1, r5
	mov	r0, r10
	bl	enc_impl_proc_dpb
	mov	r9, r0
	cmp	r0, #0
	beq	.L736
	str	r0, [sp]
	mov	r3, #1488
	ldr	r0, .L877+52
	mov	r2, r4
	mov	r1, r3
.L873:
	bl	printk
	movw	r2, #10796
	ldr	r3, [r4, r2]
	adds	r3, r3, #1
	str	r3, [r4, r2]
	b	.L734
.L730:
	ldr	r3, [r4, #796]
	cmp	r3, #0
	beq	.L733
	movw	r3, #5384
	ldr	r3, [r4, r3]
	cmp	r3, #0
	bne	.L733
	ldr	r3, [r4, #464]
	cmp	r3, #0
	bne	.L733
	mov	r1, r6
	mov	r0, r4
	bl	mpp_enc_proc_two_pass
	mov	r9, r0
	cmp	r0, #0
	beq	.L733
.L734:
	movw	r3, #1901
	str	r9, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L877+56
	b	.L872
.L878:
	.align	2
.L877:
	.word	.LANCHOR0+519
	.word	.LC92
	.word	.LC74
	.word	.LANCHOR0+498
	.word	.LC93
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.word	.LC98
	.word	.LANCHOR0+540
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC114
.L736:
	ldr	r3, [r8]
	lsls	r2, r3, #15
	bpl	.L763
	ldrh	r3, [r4, #78]
	movw	r2, #1490
	ldr	r1, .L879
	ldr	r0, .L879+4
	bl	printk
	ldr	r3, [r8]
	lsls	r3, r3, #15
	bpl	.L763
	ldrh	r3, [r4, #78]
	movw	r2, #1492
	ldr	r1, .L879
	ldr	r0, .L879+8
	str	r3, [sp]
	ldrh	r3, [r4, #222]
	bl	printk
	ldr	r3, [r8]
	lsls	r0, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	ldrb	r2, [r4, #72]	@ zero_extendqisi2
	ubfx	r3, r3, #5, #1
	ldr	r1, .L879
	ubfx	r2, r2, #5, #1
	ldr	r0, .L879+12
	str	r2, [sp]
	movw	r2, #1494
	bl	printk
	ldr	r3, [r8]
	lsls	r1, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	ldrb	r2, [r4, #72]	@ zero_extendqisi2
	ubfx	r3, r3, #4, #1
	ldr	r1, .L879
	ubfx	r2, r2, #4, #1
	ldr	r0, .L879+16
	str	r2, [sp]
	mov	r2, #1496
	bl	printk
	ldr	r3, [r8]
	lsls	r2, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	ldrb	r2, [r4, #72]	@ zero_extendqisi2
	ubfx	r3, r3, #6, #1
	ldr	r1, .L879
	ubfx	r2, r2, #6, #1
	ldr	r0, .L879+20
	str	r2, [sp]
	movw	r2, #1498
	bl	printk
	ldr	r3, [r8]
	lsls	r3, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	ldrb	r2, [r4, #72]	@ zero_extendqisi2
	ldr	r1, .L879
	lsrs	r3, r3, #7
	ldr	r0, .L879+24
	lsrs	r2, r2, #7
	str	r2, [sp]
	movw	r2, #1500
	bl	printk
	ldr	r3, [r8]
	lsls	r0, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #217]	@ zero_extendqisi2
	ldrb	r2, [r4, #73]	@ zero_extendqisi2
	and	r3, r3, #15
	ldr	r1, .L879
	and	r2, r2, #15
	ldr	r0, .L879+28
	str	r2, [sp]
	movw	r2, #1502
	bl	printk
	ldr	r3, [r8]
	lsls	r1, r3, #15
	bpl	.L763
	ldrb	r3, [r4, #217]	@ zero_extendqisi2
	ldrb	r2, [r4, #73]	@ zero_extendqisi2
	ldr	r1, .L879
	lsrs	r3, r3, #4
	ldr	r0, .L879+32
	lsrs	r2, r2, #4
	str	r2, [sp]
	mov	r2, #1504
	bl	printk
	ldr	r3, [r8]
	lsls	r2, r3, #15
	bpl	.L763
	ldrh	r3, [r4, #78]
	movw	r2, #1506
	ldr	r1, .L879
	ldr	r0, .L879+36
	bl	printk
.L763:
	ldr	r3, [r8]
	lsls	r3, r3, #26
	bpl	.L746
	ldrh	r3, [r4, #222]
	movw	r2, #1508
	ldr	r1, .L879
	ldr	r0, .L879+40
	bl	printk
.L746:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_frm_start
	mov	r9, r0
	cbz	r0, .L747
	movw	r3, #1509
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L879+44
	b	.L873
.L747:
	ldr	r3, [r8]
	lsls	r0, r3, #26
	bpl	.L748
	ldrh	r3, [r4, #222]
	movw	r2, #1510
	ldr	r1, .L879
	ldr	r0, .L879+48
	bl	printk
.L748:
	ldr	r3, [r4, #420]
	cmp	r3, #1
	bne	.L749
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L749
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	tst	r3, #14
	bne	.L749
	ldr	r3, [r8]
	lsls	r2, r3, #26
	bpl	.L750
	ldr	r3, [r4, #412]
	movw	r2, #1517
	ldr	r1, .L879
	ldr	r0, .L879+52
	str	r3, [sp]
	ldrh	r3, [r4, #222]
	bl	printk
.L750:
	ldr	r1, [r4, #404]
	mov	r0, fp
	bl	mpp_packet_append
	ldr	r3, [r4, #412]
	str	r3, [r6, #56]
	ldr	r3, [r6, #68]
	ldr	r2, [r4, #412]
	add	r3, r3, r2
	str	r3, [r6, #68]
	ldrb	r3, [r4, #416]	@ zero_extendqisi2
	orr	r3, r3, #4
	strb	r3, [r4, #416]
.L749:
	ldr	r1, .L879+56
	mov	r0, r5
	bl	check_hal_task_pkt_len
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	lsls	r3, r3, #26
	bpl	.L751
	ldr	r3, [r4, #424]
	cbz	r3, .L751
	ldr	r3, [r4, #432]
	add	r2, sp, #44
	mov	r1, fp
	mov	r0, r10
	mov	r9, #0
	str	r9, [sp, #44]
	str	r3, [sp, #4]
	ldr	r3, [r4, #428]
	str	r3, [sp]
	ldr	r3, .L879+60
	bl	enc_impl_add_prefix
	ldr	r2, [r6, #60]
	ldr	r3, [r6, #68]
	mov	r0, r10
	ldr	r1, [sp, #44]
	add	r2, r2, r1
	add	r3, r3, r1
	str	r2, [r6, #60]
	mov	r1, fp
	str	r3, [r6, #68]
	add	r2, sp, #44
	ldr	r3, [r4, #444]
	str	r9, [sp, #44]
	str	r3, [sp, #4]
	ldr	r3, [r4, #436]
	str	r3, [sp]
	ldr	r3, .L879+64
	bl	enc_impl_add_prefix
	ldr	r2, [r6, #60]
	ldr	r3, [r6, #68]
	ldr	r1, [sp, #44]
	add	r2, r2, r1
	add	r3, r3, r1
	str	r2, [r6, #60]
	str	r3, [r6, #68]
.L751:
	movw	r3, #6674
	ldrb	r2, [r4, r3]	@ zero_extendqisi2
	cmp	r2, #3
	bhi	.L755
	add	r9, r4, #6656
	adds	r3, r4, r3
	add	r9, r9, #16
	str	r3, [sp, #36]
.L752:
	ldrb	r3, [r9]	@ zero_extendqisi2
	mov	r1, fp
	and	r3, r3, #3
	str	r3, [sp, #28]
	movs	r3, #0
	str	r3, [sp, #44]
	ldr	r3, [sp, #28]
	adds	r2, r4, r3
	movw	r3, #6675
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	add	r2, sp, #44
	str	r3, [sp, #4]
	ldr	r3, [sp, #28]
	add	r3, r4, r3, lsl #10
	add	r3, r3, #6656
	adds	r3, r3, #23
	str	r3, [sp]
	ldr	r3, .L879+68
	ldr	r0, [r4, #4]
	bl	enc_impl_add_prefix
	ldr	r3, [r6, #68]
	ldr	r2, [r6, #60]
	ldr	r1, [sp, #44]
	add	r3, r3, r1
	str	r3, [r6, #68]
	ldr	r3, [sp, #36]
	add	r2, r2, r1
	str	r2, [r6, #60]
	ldr	r2, [sp, #36]
	ldrb	r3, [r3]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r2]
	cmp	r3, #3
	ldr	r2, [sp, #28]
	add	r2, r2, #1
	strb	r2, [r9]
	bls	.L752
.L755:
	mov	r0, r5
	ldr	r1, .L879+72
	bl	check_hal_task_pkt_len
	ldr	r3, [r8]
	lsls	r0, r3, #26
	bpl	.L754
	ldrh	r3, [r4, #222]
	movw	r2, #1551
	ldr	r1, .L879
	ldr	r0, .L879+76
	bl	printk
.L754:
	mov	r1, r5
	mov	r0, r10
	bl	enc_impl_proc_hal
	mov	r9, r0
	cbz	r0, .L756
	mov	r3, #1552
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L879+80
	b	.L873
.L880:
	.align	2
.L879:
	.word	.LANCHOR0+540
	.word	.LC99
	.word	.LC100
	.word	.LC101
	.word	.LC102
	.word	.LC103
	.word	.LC104
	.word	.LC105
	.word	.LC106
	.word	.LC107
	.word	.LC108
	.word	.LC109
	.word	.LC110
	.word	.LC111
	.word	.LC112
	.word	.LANCHOR1
	.word	.LANCHOR1+16
	.word	.LANCHOR1+32
	.word	.LC113
	.word	.LC6
	.word	.LC7
.L756:
	ldr	r3, [r8]
	lsls	r1, r3, #26
	bpl	.L757
	ldrh	r3, [r4, #222]
	movw	r2, #1554
	ldr	r1, .L881
	ldr	r0, .L881+4
	bl	printk
.L757:
	mov	r1, r5
	ldr	r0, [sp, #32]
	bl	mpp_enc_hal_get_task
	mov	r9, r0
	cbz	r0, .L758
	movw	r3, #1555
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L881+8
	b	.L873
.L758:
	ldr	r3, [r8]
	lsls	r2, r3, #26
	bpl	.L759
	ldrh	r3, [r4, #222]
	movw	r2, #1557
	ldr	r1, .L881
	ldr	r0, .L881+12
	bl	printk
.L759:
	mov	r1, r7
	ldr	r0, [r4, #60]
	bl	rc_hal_start
	mov	r9, r0
	cbz	r0, .L760
	movw	r3, #1558
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L881+16
	b	.L873
.L760:
	ldr	r3, [r8]
	lsls	r3, r3, #26
	bpl	.L761
	ldrh	r3, [r4, #222]
	mov	r2, #1560
	ldr	r1, .L881
	ldr	r0, .L881+20
	bl	printk
.L761:
	mov	r1, r5
	ldr	r0, [sp, #32]
	bl	mpp_enc_hal_gen_regs
	mov	r9, r0
	cbz	r0, .L762
	movw	r3, #1561
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L881+24
	b	.L873
.L762:
	str	r0, [r4, #464]
	b	.L697
.L882:
	.align	2
.L881:
	.word	.LANCHOR0+540
	.word	.LC8
	.word	.LC9
	.word	.LC84
	.word	.LC85
	.word	.LC10
	.word	.LC11
	.fnend
	.size	mpp_enc_impl_reg_cfg, .-mpp_enc_impl_reg_cfg
	.align	1
	.global	mpp_enc_impl_hw_start
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_hw_start, %function
mpp_enc_impl_hw_start:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r7, [r0, #456]
	.pad #20
	sub	sp, sp, #20
	ldr	r8, [r0, #8]
	mov	r5, r1
	add	r9, r7, #20
	cbz	r1, .L891
	ldr	r6, [r1, #456]
	adds	r6, r6, #20
.L884:
	ldr	r3, .L904
	ldr	r3, [r3]
	lsls	r3, r3, #26
	bpl	.L885
	ldrh	r3, [r4, #222]
	movw	r2, #1929
	ldr	r1, .L904+4
	ldr	r0, .L904+8
	bl	printk
.L885:
	mov	r2, r6
	mov	r1, r9
	mov	r0, r8
	bl	mpp_enc_hal_start
	mov	r6, r0
	cbz	r0, .L886
	movw	r3, #1930
	str	r0, [sp]
	mov	r1, r3
	mov	r2, r4
	ldr	r0, .L904+12
	bl	printk
	mov	r1, r7
	mov	r0, r4
	bl	mpp_enc_terminate_task
	cbz	r5, .L887
	ldr	r1, [r5, #456]
	mov	r0, r5
	bl	mpp_enc_terminate_task
.L887:
	movw	r2, #10796
	ldr	r3, [r4, r2]
	adds	r3, r3, #1
	str	r3, [r4, r2]
.L883:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L891:
	mov	r6, r1
	b	.L884
.L886:
	bl	get_mpidev_ops
	mov	r5, r0
	cmp	r0, #0
	beq	.L883
	ldr	r3, [r5, #32]
	cmp	r3, #0
	beq	.L883
	ldr	r0, [r7, #72]
	bl	mpp_frame_get_dts
	movw	r3, #5380
	ldr	r3, [r4, r3]
	strd	r0, [sp, #8]
	cmp	r3, #0
	beq	.L883
	movw	r0, #10828
	ldr	r3, [r5, #32]
	add	r2, sp, #8
	mov	r1, r6
	ldr	r0, [r4, r0]
	blx	r3
	b	.L883
.L905:
	.align	2
.L904:
	.word	mpp_enc_debug
	.word	.LANCHOR0+559
	.word	.LC12
	.word	.LC13
	.fnend
	.size	mpp_enc_impl_hw_start, .-mpp_enc_impl_hw_start
	.align	1
	.global	mpp_enc_impl_int
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_int, %function
mpp_enc_impl_int:
	.fnstart
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #44
	sub	sp, sp, #44
	ldr	fp, [r0, #456]
	mov	r4, r0
	strd	r3, r2, [sp, #32]
	mov	r9, r1
	ldr	r5, [r0, #8]
	add	r8, fp, #20
	cmp	r1, #0
	beq	.L951
	ldr	r7, [r1, #456]
.L907:
	ldr	r3, .L1052
	ldr	r2, [r3]
	mov	r10, r3
	tst	r2, #32
	beq	.L908
	ldrh	r3, [r4, #222]
	movw	r2, #2043
	ldr	r1, .L1052+4
	ldr	r0, .L1052+8
	bl	printk
.L908:
	mov	r0, r5
	mov	r1, r8
	bl	mpp_enc_hal_wait
	mov	r5, r0
	cbnz	r0, .L909
	ldr	r3, [r4, #8]
	str	r3, [sp, #16]
	cbz	r7, .L910
	adds	r7, r7, #20
.L910:
	ldr	r3, [r10]
	lsls	r5, r3, #26
	bpl	.L911
	ldrh	r3, [r4, #222]
	movw	r2, #1581
	ldr	r1, .L1052+12
	ldr	r0, .L1052+16
	bl	printk
.L911:
	add	r6, r4, #64
	ldr	r0, [r4, #60]
	mov	r1, r6
	bl	rc_hal_end
	mov	r5, r0
	cmp	r0, #0
	beq	.L912
	str	r0, [sp]
	movw	r3, #1582
	ldr	r0, .L1052+20
	mov	r2, r4
	mov	r1, r3
.L1048:
	bl	printk
.L909:
	ldr	r3, [r4, #52]
	movs	r1, #0
	ldr	r0, [r4, #372]
	adds	r3, r3, #1
	str	r3, [r4, #52]
	ldr	r3, [r4, #464]
	str	r1, [r4, #416]
	orr	r3, r3, #1
	str	r3, [r4, #464]
	bl	mpp_packet_set_length
	movw	r3, #10828
	ldr	r2, [r4, #12]
	ldr	r1, [r4, r3]
	ldr	r0, [r4, #372]
	bl	mpp_packet_ring_buf_put_used
	add	r0, r4, #372
	bl	mpp_packet_deinit
.L943:
	ldr	r3, [r4, #372]
	ldr	r2, [sp, #36]
	str	r3, [r2]
	movs	r3, #0
	str	r3, [r4, #372]
	ldr	r3, [r10]
	lsls	r2, r3, #26
	bpl	.L945
	ldrd	r2, [r4, #384]
	ldr	r1, .L1052+4
	ldr	r0, .L1052+24
	strd	r2, [sp]
	movw	r2, #2123
	ldrh	r3, [r4, #222]
	bl	printk
.L945:
	bl	get_mpidev_ops
	mov	r8, r0
	cbz	r0, .L946
	ldr	r3, [r0, #24]
	cbz	r3, .L946
	ldr	r0, [fp, #72]
	bl	mpp_frame_get_dts
	mov	r6, r0
	ldr	r0, [fp, #72]
	mov	r7, r1
	bl	mpp_frame_get_pts
	ldr	r3, [r4, #1192]
	mov	r2, r6
	cmp	r3, #8
	itet	ne
	ldrbne	r3, [r4, #216]	@ zero_extendqisi2
	moveq	r3, #1
	ubfxne	r3, r3, #4, #1
	strd	r0, [sp]
	movw	r0, #10828
	str	r3, [sp, #8]
	mov	r3, r7
	ldr	r1, [r8, #24]
	ldr	r0, [r4, r0]
	blx	r1
.L946:
	ldr	r3, [r4, #368]
	cbz	r3, .L948
	add	r0, r4, #368
	bl	mpp_frame_deinit
.L948:
	movw	r3, #5380
	ldr	r3, [r4, r3]
	cbnz	r3, .L949
	ldr	r3, [r4, #796]
	cbz	r3, .L949
	movw	r3, #5384
	ldr	r3, [r4, r3]
	cbnz	r3, .L949
	movs	r2, #104
	add	r1, r4, #224
	add	r0, r4, #496
	bl	memcpy
.L949:
	ldrb	r2, [r4, #416]	@ zero_extendqisi2
	movs	r3, #0
	strd	r3, r3, [r4, #368]
	strd	r3, r3, [r4, #392]
	and	r2, r2, #1
	str	r2, [r4, #416]
	str	r3, [fp, #8]
	b	.L1051
.L951:
	mov	r7, r1
	b	.L907
.L912:
	ldr	r3, [r10]
	lsls	r0, r3, #26
	bpl	.L913
	ldrh	r3, [r4, #222]
	mov	r2, #1584
	ldr	r1, .L1052+12
	ldr	r0, .L1052+28
	bl	printk
.L913:
	mov	r2, r7
	mov	r1, r8
	ldr	r0, [sp, #16]
	bl	mpp_enc_hal_ret_task
	mov	r5, r0
	cmp	r0, #0
	bne	.L909
	ldr	r3, [r10]
	lsls	r1, r3, #26
	bpl	.L914
	ldrh	r3, [r4, #222]
	movw	r2, #1589
	ldr	r1, .L1052+12
	ldr	r0, .L1052+32
	bl	printk
.L914:
	mov	r1, r6
	ldr	r0, [r4, #60]
	bl	rc_frm_check_reenc
	mov	r5, r0
	cmp	r0, #0
	beq	.L915
	movw	r3, #1590
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L1052+36
	b	.L1048
.L950:
	ldrb	r2, [r4, #221]	@ zero_extendqisi2
	ldr	r3, [r4, #760]
	cmp	r2, r3
	bcs	.L916
	ldrd	r1, r2, [fp, #64]
	ldr	r3, [r10]
	subs	r2, r2, r1
	strd	r5, r2, [fp, #64]
	ldrb	r2, [fp, #11]	@ zero_extendqisi2
	and	r3, r3, #32
	orr	r2, r2, #1
	strb	r2, [fp, #11]
	movw	r2, #5380
	ldr	r2, [r4, r2]
	cbnz	r2, .L917
	movw	r2, #5384
	ldr	r2, [r4, r2]
	cbz	r2, .L918
.L917:
	cbz	r3, .L952
	movw	r2, #2058
	ldr	r1, .L1052+4
	ldr	r0, .L1052+40
	bl	printk
.L952:
	mov	r5, #-1
	b	.L909
.L1053:
	.align	2
.L1052:
	.word	mpp_enc_debug
	.word	.LANCHOR0+581
	.word	.LC14
	.word	.LANCHOR0+598
	.word	.LC115
	.word	.LC20
	.word	.LC24
	.word	.LC116
	.word	.LC117
	.word	.LC118
	.word	.LC119
.L918:
	cbz	r3, .L919
	ldrb	r3, [r4, #221]	@ zero_extendqisi2
	mov	r2, #2064
	ldr	r1, .L1054
	ldr	r0, .L1054+4
	str	r3, [sp, #4]
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	ubfx	r3, r3, #2, #1
	str	r3, [sp]
	ldrh	r3, [r4, #222]
	bl	printk
.L919:
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	lsls	r2, r3, #31
	bpl	.L920
	ldr	r3, [r10]
	lsls	r3, r3, #31
	bpl	.L921
	mov	r2, #1656
	ldr	r1, .L1054+8
	ldr	r0, .L1054+12
	bl	printk
.L921:
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_rollback
	ldr	r3, [fp, #68]
	str	r3, [r4, #248]
	ldr	r3, [r4, #236]
	str	r3, [r4, #252]
	ldr	r3, [r10]
	lsls	r7, r3, #26
	bpl	.L922
	ldrh	r3, [r4, #222]
	movw	r2, #1662
	ldr	r1, .L1054+8
	ldr	r0, .L1054+16
	bl	printk
.L922:
	mov	r1, r6
	ldr	r0, [r4, #60]
	bl	rc_frm_end
	cmp	r0, #0
	beq	.L923
	movw	r3, #1663
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L1054+20
	bl	printk
.L924:
	ldr	r3, [r10]
	lsls	r0, r3, #31
	bpl	.L925
	movw	r2, #1667
	ldr	r1, .L1054+8
	ldr	r0, .L1054+24
	bl	printk
.L925:
	ldrb	r3, [fp, #11]	@ zero_extendqisi2
	bfc	r3, #0, #1
	strb	r3, [fp, #11]
.L920:
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L926
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	tst	r3, #160
	bne	.L926
	add	r3, r4, #464
	str	r3, [sp, #16]
	ldr	r3, [r10]
	ldr	r7, [r4, #4]
	lsls	r2, r3, #31
	bpl	.L927
	movw	r2, #1682
	ldr	r1, .L1054+28
	ldr	r0, .L1054+12
	bl	printk
.L927:
	ldr	r3, [r4, #472]
	ldr	r0, [r4, #460]
	adds	r3, r3, #1
	str	r3, [r4, #472]
	ldr	r3, [r4, #464]
	orr	r3, r3, #2
	str	r3, [r4, #464]
	bl	mpp_enc_refs_rollback
	ldr	r0, [r4, #460]
	ldr	r1, [sp, #16]
	bl	mpp_enc_refs_set_usr_cfg
	ldr	r3, [r10]
	lsls	r3, r3, #26
	bpl	.L928
	ldrh	r3, [r4, #222]
	movw	r2, #1692
	ldr	r1, .L1054+28
	ldr	r0, .L1054+32
	bl	printk
.L928:
	mov	r1, r6
	ldr	r0, [r4, #460]
	bl	mpp_enc_refs_get_cpb
	ldr	r3, [r10]
	lsls	r0, r3, #15
	bpl	.L929
	ldrh	r3, [r4, #78]
	mov	r2, #1696
	ldr	r1, .L1054+28
	ldr	r0, .L1054+36
	bl	printk
.L929:
	mov	r1, r8
	mov	r0, r7
	bl	enc_impl_proc_dpb
	cbz	r0, .L930
	str	r0, [sp]
	movw	r3, #1697
	ldr	r0, .L1054+40
	mov	r2, r4
	mov	r1, r3
.L1047:
	bl	printk
.L931:
	ldr	r3, [r10]
	lsls	r3, r3, #31
	bpl	.L936
	movw	r2, #1707
	ldr	r1, .L1054+28
	ldr	r0, .L1054+24
	bl	printk
.L936:
	ldrb	r3, [fp, #11]	@ zero_extendqisi2
	bfc	r3, #0, #1
	strb	r3, [fp, #11]
.L926:
	ldrb	r3, [fp, #11]	@ zero_extendqisi2
	lsls	r7, r3, #31
	bpl	.L916
.L1051:
	cmp	r9, #0
	beq	.L906
	ldr	r1, [sp, #32]
	mov	r0, r9
	bl	mpp_enc_comb_end_jpeg
.L906:
	mov	r0, r5
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L923:
	ldr	r2, [r4, #364]
	movw	r3, #10824
	str	r2, [r4, r3]
	b	.L924
.L930:
	ldr	r3, [r10]
	lsls	r1, r3, #26
	bpl	.L932
	ldrh	r3, [r4, #222]
	movw	r2, #1699
	ldr	r1, .L1054+28
	ldr	r0, .L1054+44
	bl	printk
.L932:
	mov	r1, r8
	mov	r0, r7
	bl	enc_impl_sw_enc
	cbz	r0, .L933
	movw	r3, #1700
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L1054+48
	b	.L1047
.L933:
	ldr	r3, [r10]
	lsls	r2, r3, #26
	bpl	.L934
	ldrh	r3, [r4, #222]
	movw	r2, #1702
	ldr	r1, .L1054+28
	ldr	r0, .L1054+16
	bl	printk
.L934:
	mov	r1, r6
	ldr	r0, [r4, #60]
	bl	rc_frm_end
	cbz	r0, .L935
	movw	r3, #1703
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L1054+20
	b	.L1047
.L935:
	ldr	r2, [r4, #364]
	movw	r3, #10824
	str	r2, [r4, r3]
	b	.L931
.L939:
	ldr	r2, [r4, #364]
	movw	r3, #10824
	str	r2, [r4, r3]
	bl	mpp_time
	ldr	r3, [r4, #12]
	mov	r6, r0
	ldr	r0, [r4, #48]
	mov	r7, r1
	strd	r6, [r4, #32]
	add	ip, r0, #1
	str	ip, [r4, #48]
	cbz	r3, .L940
	ldrd	r2, [r4, #24]
	strd	r2, [sp, #16]
	orrs	r3, r2, r3
	beq	.L940
	orrs	r3, r6, r7
	beq	.L940
	ldr	r3, [sp, #16]
	ldr	r0, .L1054+52
	subs	r1, r6, r3
	ldr	r3, [sp, #20]
	str	r1, [sp, #24]
	sbc	r1, r7, r3
	str	r1, [sp, #28]
	ldrd	r2, [sp, #24]
	movs	r1, #0
	cmp	r0, r2
	sbcs	r3, r1, r3
	bge	.L940
	ldr	r3, [sp, #16]
	ldr	r0, .L1054+56
	subs	r2, r6, r3
	smull	r0, r1, r2, r0
	asrs	r2, r2, #31
	movw	r0, #10000
	mul	r0, r0, ip
	rsb	r1, r2, r1, asr #6
	bl	__aeabi_idiv
	movw	r3, #5364
	str	r0, [r4, r3]
	strd	r6, [r4, #24]
	str	r5, [r4, #48]
.L940:
	ldrh	r3, [r4, #220]
	ldr	r0, [r4, #372]
	and	r3, r3, #251
	strh	r3, [r4, #220]	@ movhi
	ldr	r1, [fp, #68]
	bl	mpp_packet_set_length
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L942
	movs	r1, #16
	ldr	r0, [r4, #372]
	bl	mpp_packet_set_flag
.L942:
	ldr	r0, [r4, #368]
	bl	mpp_frame_get_eos
	cbz	r0, .L944
	movs	r1, #1
	ldr	r0, [r4, #372]
	bl	mpp_packet_set_flag
.L944:
	ldrb	r1, [r4, #217]	@ zero_extendqisi2
	ldr	r0, [r4, #372]
	lsrs	r1, r1, #4
	bl	mpp_packet_set_temporal_id
	movw	r3, #10828
	ldr	r2, [r4, #12]
	ldr	r1, [r4, r3]
	ldr	r0, [r4, #372]
	bl	mpp_packet_ring_buf_put_used
	mov	r5, r0
	cmp	r0, #0
	beq	.L943
	movw	r2, #2113
	ldr	r1, .L1054
	ldr	r0, .L1054+60
	movs	r5, #0
	bl	printk
	b	.L943
.L1055:
	.align	2
.L1054:
	.word	.LANCHOR0+581
	.word	.LC86
	.word	.LANCHOR0+610
	.word	.LC83
	.word	.LC120
	.word	.LC22
	.word	.LC87
	.word	.LANCHOR0+629
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC121
	.word	.LC122
	.word	999999
	.word	274877907
	.word	.LC23
.L915:
	ldrb	r3, [r4, #220]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bmi	.L950
.L916:
	ldr	r3, [r10]
	lsls	r0, r3, #26
	bpl	.L938
	ldrh	r3, [r4, #222]
	movw	r2, #2081
	ldr	r1, .L1056
	ldr	r0, .L1056+4
	bl	printk
.L938:
	mov	r1, r6
	ldr	r0, [r4, #60]
	bl	rc_frm_end
	mov	r5, r0
	cmp	r0, #0
	beq	.L939
	movw	r3, #2082
	str	r0, [sp]
	mov	r2, r4
	mov	r1, r3
	ldr	r0, .L1056+8
	b	.L1048
.L1057:
	.align	2
.L1056:
	.word	.LANCHOR0+581
	.word	.LC21
	.word	.LC22
	.fnend
	.size	mpp_enc_impl_int, .-mpp_enc_impl_int
	.align	1
	.global	mpp_enc_impl_pkt_full_inc
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_pkt_full_inc, %function
mpp_enc_impl_pkt_full_inc:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r2, #10804
	ldr	r3, [r0, r2]
	adds	r3, r3, #1
	str	r3, [r0, r2]
	bx	lr
	.fnend
	.size	mpp_enc_impl_pkt_full_inc, .-mpp_enc_impl_pkt_full_inc
	.align	1
	.global	mpp_enc_impl_poc_debug_info
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpp_enc_impl_poc_debug_info, %function
mpp_enc_impl_poc_debug_info:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	ldr	r7, [r1, #456]
	.pad #76
	sub	sp, sp, #76
	ldr	r1, .L1073
	mov	r5, r0
	mov	r6, r2
	bl	seq_puts
	ldr	r3, .L1073+4
	mov	r0, r5
	ldr	r2, .L1073+8
	ldr	r1, .L1073+12
	str	r3, [sp, #36]
	ldr	r3, .L1073+16
	str	r3, [sp, #32]
	ldr	r3, .L1073+20
	str	r3, [sp, #28]
	ldr	r3, .L1073+24
	str	r3, [sp, #24]
	ldr	r3, .L1073+28
	str	r3, [sp, #20]
	ldr	r3, .L1073+32
	str	r3, [sp, #16]
	ldr	r3, .L1073+36
	str	r3, [sp, #12]
	ldr	r3, .L1073+40
	str	r3, [sp, #8]
	ldr	r3, .L1073+44
	str	r3, [sp, #4]
	ldr	r3, .L1073+48
	str	r3, [sp]
	ldr	r3, .L1073+52
	bl	seq_printf
	ldr	r0, [r4, #1192]
	ldrd	r8, r9, [r4, #612]
	bl	strof_coding_type
	movw	r3, #5360
	ldr	r7, [r7, #4]
	mov	r10, r0
	ldr	r0, [r4, r3]
	bl	strof_gop_mode
	movw	r3, #5384
	ldr	r3, [r4, r3]
	mov	r2, r6
	ldr	r1, .L1073+56
	str	r3, [sp, #36]
	movw	r3, #5380
	ldr	r3, [r4, r3]
	str	r7, [sp, #12]
	ldr	r7, .L1073+60
	str	r3, [sp, #32]
	ldr	r3, [r4, #632]
	strd	r10, r7, [sp, #4]
	str	r9, [sp]
	str	r3, [sp, #28]
	ldr	r3, [r4, #628]
	str	r3, [sp, #24]
	movs	r3, #0
	strd	r0, r3, [sp, #16]
	mov	r3, r8
	mov	r0, r5
	bl	seq_printf
	ldrd	r0, r1, [r4, #732]
	bl	__aeabi_idiv
	mov	r8, r0
	ldrd	r0, r1, [r4, #744]
	bl	__aeabi_idiv
	ldr	r1, .L1073+64
	mov	r9, r0
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1073+68
	ldr	r1, .L1073+72
	mov	r0, r5
	ldr	r2, .L1073+8
	str	r3, [sp, #24]
	ldr	r3, .L1073+76
	str	r3, [sp, #20]
	ldr	r3, .L1073+80
	str	r3, [sp, #16]
	ldr	r3, .L1073+84
	str	r3, [sp, #12]
	ldr	r3, .L1073+88
	str	r3, [sp, #8]
	ldr	r3, .L1073+92
	str	r3, [sp, #4]
	ldr	r3, .L1073+96
	str	r3, [sp]
	ldr	r3, .L1073+100
	bl	seq_printf
	ldr	r2, [r4, #40]
	ldr	r0, [r4, #636]
	str	r2, [sp, #68]
	bl	strof_pixel_fmt
	movw	r3, #5364
	ldr	r3, [r4, r3]
	mov	fp, r0
	ldr	r0, [r4, #656]
	str	r3, [sp, #64]
	bl	strof_rotation
	mov	r10, r0
	ldr	r0, [r4, #660]
	bl	strof_bool
	ldr	r1, .L1073+104
	ldr	r3, [sp, #64]
	ldr	r2, [sp, #68]
	strd	r10, r0, [sp, #20]
	mov	r0, r5
	strd	fp, r3, [sp, #12]
	mov	r3, r7
	strd	r9, r2, [sp, #4]
	mov	r2, r6
	str	r8, [sp]
	movw	r8, #10776
	bl	seq_printf
	ldr	r3, [r4, r8]
	cmp	r3, #0
	beq	.L1060
	ldr	r1, .L1073+108
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1073+112
	ldr	r2, .L1073+8
	mov	r0, r5
	ldr	r1, .L1073+116
	str	r3, [sp, #20]
	ldr	r3, .L1073+120
	str	r3, [sp, #16]
	ldr	r3, .L1073+124
	str	r3, [sp, #12]
	ldr	r3, .L1073+128
	str	r3, [sp, #8]
	ldr	r3, .L1073+132
	str	r3, [sp, #4]
	ldr	r3, .L1073+136
	str	r3, [sp]
	ldr	r3, .L1073+140
	bl	seq_printf
	ldr	r2, [r4, r8]
	ldr	r1, .L1073+144
	mov	r0, r5
	ldr	r3, [r2, #36]
	str	r3, [sp, #20]
	ldr	r3, [r2, #40]
	str	r3, [sp, #16]
	ldr	r3, [r2, #32]
	str	r3, [sp, #12]
	ldr	r3, [r2, #8]
	str	r3, [sp, #8]
	ldr	r3, [r2, #12]
	str	r3, [sp, #4]
	ldr	r3, [r2]
	str	r3, [sp]
	ldr	r3, [r2, #4]
	mov	r2, r6
	bl	seq_printf
.L1060:
	ldr	r1, .L1073+148
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1073+152
	ldr	r2, .L1073+8
	mov	r0, r5
	ldr	r1, .L1073+156
	str	r3, [sp, #20]
	ldr	r3, .L1073+160
	str	r3, [sp, #16]
	ldr	r3, .L1073+164
	str	r3, [sp, #12]
	ldr	r3, .L1073+168
	str	r3, [sp, #8]
	ldr	r3, .L1073+172
	str	r3, [sp, #4]
	ldr	r3, .L1073+176
	str	r3, [sp]
	ldr	r3, .L1073+180
	bl	seq_printf
	movw	r2, #10804
	ldr	r2, [r4, r2]
	movw	r3, #5372
	ldr	r3, [r4, r3]
	mov	r0, r5
	ldr	r1, .L1073+184
	str	r2, [sp, #20]
	movw	r2, #10800
	ldr	r2, [r4, r2]
	str	r2, [sp, #16]
	movw	r2, #10796
	ldr	r2, [r4, r2]
	str	r2, [sp, #12]
	movw	r2, #10792
	ldr	r2, [r4, r2]
	str	r2, [sp, #8]
	movw	r2, #10788
	ldr	r2, [r4, r2]
	str	r2, [sp, #4]
	add	r2, r4, #5376
	ldr	r2, [r2]
	str	r2, [sp]
	mov	r2, r6
	bl	seq_printf
	ldr	r3, [r4, #1192]
	cmp	r3, #7
	beq	.L1061
	ldr	r2, .L1073+188
	cmp	r3, r2
	bne	.L1062
.L1061:
	ldr	r1, .L1073+192
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1073+196
	ldr	r2, .L1073+8
	mov	r0, r5
	ldr	r1, .L1073+200
	str	r3, [sp, #20]
	ldr	r3, .L1073+204
	str	r3, [sp, #16]
	ldr	r3, .L1073+208
	str	r3, [sp, #12]
	ldr	r3, .L1073+212
	str	r3, [sp, #8]
	ldr	r3, .L1073+216
	str	r3, [sp, #4]
	ldr	r3, .L1073+220
	str	r3, [sp]
	ldr	r3, .L1073+224
	bl	seq_printf
	ldr	r3, [r4, #932]
	mov	r2, r6
	ldr	r1, .L1073+228
	mov	r0, r5
	str	r3, [sp, #20]
	ldr	r3, [r4, #928]
	str	r3, [sp, #16]
	ldr	r3, [r4, #920]
	str	r3, [sp, #12]
	ldr	r3, [r4, #916]
	str	r3, [sp, #8]
	ldr	r3, [r4, #924]
	str	r3, [sp, #4]
	ldr	r3, [r4, #908]
	str	r3, [sp]
	ldr	r3, [r4, #912]
	bl	seq_printf
	ldr	r3, .L1073+232
	ldr	r2, .L1073+8
	mov	r0, r5
	ldr	r1, .L1073+236
	bl	seq_printf
	ldr	r3, [r4, #996]
	mov	r2, r6
	ldr	r1, .L1073+240
	mov	r0, r5
	str	r3, [sp, #56]
	ldr	r3, [r4, #992]
	str	r3, [sp, #52]
	ldr	r3, [r4, #988]
	str	r3, [sp, #48]
	ldr	r3, [r4, #984]
	str	r3, [sp, #44]
	ldr	r3, [r4, #980]
	str	r3, [sp, #40]
	ldr	r3, [r4, #976]
	str	r3, [sp, #36]
	ldr	r3, [r4, #972]
	str	r3, [sp, #32]
	ldr	r3, [r4, #968]
	str	r3, [sp, #28]
	ldr	r3, [r4, #964]
	str	r3, [sp, #24]
	ldr	r3, [r4, #960]
	str	r3, [sp, #20]
	ldr	r3, [r4, #956]
	str	r3, [sp, #16]
	ldr	r3, [r4, #952]
	str	r3, [sp, #12]
	b	.L1074
.L1075:
	.align	2
.L1073:
	.word	.LC123
	.word	.LC127
	.word	.LC125
	.word	.LC126
	.word	.LC128
	.word	.LC129
	.word	.LC130
	.word	.LC131
	.word	.LC132
	.word	.LC133
	.word	.LC134
	.word	.LC135
	.word	.LC136
	.word	.LC124
	.word	.LC137
	.word	.LC138
	.word	.LC139
	.word	.LC142
	.word	.LC141
	.word	.LC143
	.word	.LC144
	.word	.LC145
	.word	.LC146
	.word	.LC147
	.word	.LC148
	.word	.LC140
	.word	.LC149
	.word	.LC150
	.word	.LC153
	.word	.LC152
	.word	.LC154
	.word	.LC155
	.word	.LC156
	.word	.LC157
	.word	.LC158
	.word	.LC151
	.word	.LC159
	.word	.LC160
	.word	.LC163
	.word	.LC162
	.word	.LC164
	.word	.LC165
	.word	.LC166
	.word	.LC167
	.word	.LC168
	.word	.LC161
	.word	.LC169
	.word	16777220
	.word	.LC170
	.word	.LC173
	.word	.LC172
	.word	.LC174
	.word	.LC175
	.word	.LC176
	.word	.LC177
	.word	.LC178
	.word	.LC171
	.word	.LC179
	.word	.LC180
	.word	.LC181
	.word	.LC182
.L1074:
	ldr	r3, [r4, #948]
	str	r3, [sp, #8]
	ldr	r3, [r4, #944]
	str	r3, [sp, #4]
	ldr	r3, [r4, #940]
	str	r3, [sp]
	ldr	r3, [r4, #936]
	bl	seq_printf
	ldr	r3, .L1076
	ldr	r2, .L1076+4
	mov	r0, r5
	ldr	r1, .L1076+8
	bl	seq_printf
	ldr	r3, [r4, #1060]
	mov	r2, r6
	ldr	r1, .L1076+12
	mov	r0, r5
	str	r3, [sp, #56]
	ldr	r3, [r4, #1056]
	str	r3, [sp, #52]
	ldr	r3, [r4, #1052]
	str	r3, [sp, #48]
	ldr	r3, [r4, #1048]
	str	r3, [sp, #44]
	ldr	r3, [r4, #1044]
	str	r3, [sp, #40]
	ldr	r3, [r4, #1040]
	str	r3, [sp, #36]
	ldr	r3, [r4, #1036]
	str	r3, [sp, #32]
	ldr	r3, [r4, #1032]
	str	r3, [sp, #28]
	ldr	r3, [r4, #1028]
	str	r3, [sp, #24]
	ldr	r3, [r4, #1024]
	str	r3, [sp, #20]
	ldr	r3, [r4, #1020]
	str	r3, [sp, #16]
	ldr	r3, [r4, #1016]
	str	r3, [sp, #12]
	ldr	r3, [r4, #1012]
	str	r3, [sp, #8]
	ldr	r3, [r4, #1008]
	str	r3, [sp, #4]
	ldr	r3, [r4, #1004]
	str	r3, [sp]
	ldr	r3, [r4, #1000]
	bl	seq_printf
	ldr	r3, .L1076+16
	ldr	r2, .L1076+4
	mov	r0, r5
	ldr	r1, .L1076+8
	bl	seq_printf
	ldr	r3, [r4, #1124]
	mov	r2, r6
	ldr	r1, .L1076+20
	mov	r0, r5
	str	r3, [sp, #56]
	ldr	r3, [r4, #1120]
	str	r3, [sp, #52]
	ldr	r3, [r4, #1116]
	str	r3, [sp, #48]
	ldr	r3, [r4, #1112]
	str	r3, [sp, #44]
	ldr	r3, [r4, #1108]
	str	r3, [sp, #40]
	ldr	r3, [r4, #1104]
	str	r3, [sp, #36]
	ldr	r3, [r4, #1100]
	str	r3, [sp, #32]
	ldr	r3, [r4, #1096]
	str	r3, [sp, #28]
	ldr	r3, [r4, #1092]
	str	r3, [sp, #24]
	ldr	r3, [r4, #1088]
	str	r3, [sp, #20]
	ldr	r3, [r4, #1084]
	str	r3, [sp, #16]
	ldr	r3, [r4, #1080]
	str	r3, [sp, #12]
	ldr	r3, [r4, #1076]
	str	r3, [sp, #8]
	ldr	r3, [r4, #1072]
	str	r3, [sp, #4]
	ldr	r3, [r4, #1068]
	str	r3, [sp]
	ldr	r3, [r4, #1064]
	bl	seq_printf
	ldr	r3, .L1076+24
	ldr	r2, .L1076+4
	mov	r0, r5
	ldr	r1, .L1076+8
	bl	seq_printf
	ldr	r3, [r4, #1188]
	mov	r2, r6
	ldr	r1, .L1076+20
	mov	r0, r5
	str	r3, [sp, #56]
	ldr	r3, [r4, #1184]
	str	r3, [sp, #52]
	ldr	r3, [r4, #1180]
	str	r3, [sp, #48]
	ldr	r3, [r4, #1176]
	str	r3, [sp, #44]
	ldr	r3, [r4, #1172]
	str	r3, [sp, #40]
	ldr	r3, [r4, #1168]
	str	r3, [sp, #36]
	ldr	r3, [r4, #1164]
	str	r3, [sp, #32]
	ldr	r3, [r4, #1160]
	str	r3, [sp, #28]
	ldr	r3, [r4, #1156]
	str	r3, [sp, #24]
	ldr	r3, [r4, #1152]
	str	r3, [sp, #20]
	ldr	r3, [r4, #1148]
	str	r3, [sp, #16]
	ldr	r3, [r4, #1144]
	str	r3, [sp, #12]
	ldr	r3, [r4, #1140]
	str	r3, [sp, #8]
	ldr	r3, [r4, #1136]
	str	r3, [sp, #4]
	ldr	r3, [r4, #1132]
	str	r3, [sp]
	ldr	r3, [r4, #1128]
	bl	seq_printf
	ldr	r1, .L1076+28
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1076+32
	ldr	r2, .L1076+4
	mov	r0, r5
	ldr	r1, .L1076+36
	str	r3, [sp, #16]
	ldr	r3, .L1076+40
	str	r3, [sp, #12]
	ldr	r3, .L1076+44
	str	r3, [sp, #8]
	ldr	r3, .L1076+48
	str	r3, [sp, #4]
	ldr	r3, .L1076+52
	str	r3, [sp]
	ldr	r3, .L1076+56
	bl	seq_printf
	add	r2, r4, #5312
	ldr	r1, .L1076+60
	mov	r0, r5
	ldr	r3, [r2, #44]
	str	r3, [sp, #16]
	ldr	r3, [r2, #40]
	str	r3, [sp, #12]
	ldr	r3, [r2, #36]
	str	r3, [sp, #8]
	ldr	r3, [r2, #32]
	str	r3, [sp, #4]
	ldr	r3, [r2, #28]
	str	r3, [sp]
	ldr	r3, [r2, #24]
	mov	r2, r6
	bl	seq_printf
.L1062:
	ldr	r3, [r4, #4044]
	cbnz	r3, .L1063
.L1066:
	mov	r1, r6
	mov	r0, r5
	bl	mpp_show_session_info
	mov	r2, r6
	ldr	r1, [r4, #4]
	mov	r0, r5
	bl	enc_impl_proc_debug
	mov	r2, r6
	ldr	r1, [r4, #60]
	mov	r0, r5
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	rc_proc_show
.L1063:
	ldr	r1, .L1076+64
	mov	r0, r5
	bl	seq_puts
	ldr	r3, .L1076+68
	ldr	r2, .L1076+4
	mov	r0, r5
	ldr	r1, .L1076+72
	mov	r8, #0
	ldr	r9, .L1076+100
	str	r3, [sp, #24]
	ldr	r3, .L1076+76
	str	r3, [sp, #20]
	ldr	r3, .L1076+80
	str	r3, [sp, #16]
	ldr	r3, .L1076+84
	str	r3, [sp, #12]
	ldr	r3, .L1076+88
	strd	r7, r3, [sp, #4]
	add	r7, r4, #4048
	ldr	r3, .L1076+92
	str	r3, [sp]
	ldr	r3, .L1076+96
	bl	seq_printf
.L1064:
	ldr	r3, [r4, #4044]
	adds	r7, r7, #16
	cmp	r3, r8
	bls	.L1066
	ldrb	r3, [r7, #-1]	@ zero_extendqisi2
	mov	r2, r6
	mov	r1, r9
	mov	r0, r5
	str	r3, [sp, #24]
	ldrh	r3, [r7, #-8]
	str	r3, [sp, #20]
	ldrsh	r3, [r7, #-6]
	str	r3, [sp, #16]
	ldrh	r3, [r7, #-10]
	str	r3, [sp, #12]
	ldrh	r3, [r7, #-12]
	str	r3, [sp, #8]
	ldrh	r3, [r7, #-14]
	str	r3, [sp, #4]
	ldrh	r3, [r7, #-16]
	str	r3, [sp]
	mov	r3, r8
	bl	seq_printf
	add	r8, r8, #1
	b	.L1064
.L1077:
	.align	2
.L1076:
	.word	.LC183
	.word	.LC125
	.word	.LC181
	.word	.LC182
	.word	.LC184
	.word	.LC185
	.word	.LC186
	.word	.LC187
	.word	.LC190
	.word	.LC189
	.word	.LC191
	.word	.LC192
	.word	.LC193
	.word	.LC194
	.word	.LC188
	.word	.LC195
	.word	.LC196
	.word	.LC199
	.word	.LC198
	.word	.LC200
	.word	.LC201
	.word	.LC202
	.word	.LC203
	.word	.LC204
	.word	.LC197
	.word	.LC205
	.fnend
	.size	mpp_enc_impl_poc_debug_info, .-mpp_enc_impl_poc_debug_info
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__func__.37071, %object
	.size	__func__.37071, 23
__func__.37071:
	.ascii	"check_hal_task_pkt_len\000"
	.type	__func__.37330, %object
	.size	__func__.37330, 22
__func__.37330:
	.ascii	"mpp_enc_proc_two_pass\000"
	.type	__func__.37214, %object
	.size	__func__.37214, 18
__func__.37214:
	.ascii	"update_rc_cfg_log\000"
	.type	__func__.37489, %object
	.size	__func__.37489, 22
__func__.37489:
	.ascii	"mpp_enc_comb_end_jpeg\000"
	.type	__func__.37113, %object
	.size	__func__.37113, 20
__func__.37113:
	.ascii	"mpp_enc_proc_rc_cfg\000"
	.type	__func__.37121, %object
	.size	__func__.37121, 20
__func__.37121:
	.ascii	"mpp_enc_proc_hw_cfg\000"
	.type	__FUNCTION__.37150, %object
	.size	__FUNCTION__.37150, 22
__FUNCTION__.37150:
	.ascii	"mpp_enc_unref_osd_buf\000"
	.type	__func__.37162, %object
	.size	__func__.37162, 28
__func__.37162:
	.ascii	"mpp_enc_proc_export_osd_buf\000"
	.type	__func__.37174, %object
	.size	__func__.37174, 22
__func__.37174:
	.ascii	"mpp_enc_proc_tune_cfg\000"
	.type	__func__.37195, %object
	.size	__func__.37195, 17
__func__.37195:
	.ascii	"mpp_enc_proc_cfg\000"
	.type	__func__.37144, %object
	.size	__func__.37144, 21
__func__.37144:
	.ascii	"mpp_enc_proc_ref_cfg\000"
	.space	1
	.type	resend_reason.37087, %object
	.size	resend_reason.37087, 24
resend_reason.37087:
	.word	.LC206
	.word	.LC207
	.word	.LC208
	.word	.LC209
	.word	.LC210
	.word	.LC211
	.type	__func__.37262, %object
	.size	__func__.37262, 23
__func__.37262:
	.ascii	"mpp_enc_proc_rc_update\000"
	.type	__FUNCTION__.37243, %object
	.size	__FUNCTION__.37243, 11
__FUNCTION__.37243:
	.ascii	"set_rc_cfg\000"
	.type	__func__.37253, %object
	.size	__func__.37253, 11
__func__.37253:
	.ascii	"set_rc_cfg\000"
	.space	3
	.type	name_of_rc_mode, %object
	.size	name_of_rc_mode, 20
name_of_rc_mode:
	.word	.LC212
	.word	.LC213
	.word	.LC214
	.word	.LC215
	.word	.LC216
	.type	__FUNCTION__.37284, %object
	.size	__FUNCTION__.37284, 34
__FUNCTION__.37284:
	.ascii	"mpp_enc_alloc_output_from_bufpool\000"
	.type	__func__.37291, %object
	.size	__func__.37291, 34
__func__.37291:
	.ascii	"mpp_enc_alloc_output_from_bufpool\000"
	.type	__FUNCTION__.37307, %object
	.size	__FUNCTION__.37307, 34
__FUNCTION__.37307:
	.ascii	"mpp_enc_alloc_output_from_ringbuf\000"
	.type	__FUNCTION__.37417, %object
	.size	__FUNCTION__.37417, 24
__FUNCTION__.37417:
	.ascii	"mpp_enc_impl_alloc_task\000"
	.type	__FUNCTION__.37421, %object
	.size	__FUNCTION__.37421, 23
__FUNCTION__.37421:
	.ascii	"mpp_enc_impl_free_task\000"
	.type	__func__.37384, %object
	.size	__func__.37384, 21
__func__.37384:
	.ascii	"mpp_enc_reenc_simple\000"
	.type	__func__.37450, %object
	.size	__func__.37450, 21
__func__.37450:
	.ascii	"mpp_enc_impl_reg_cfg\000"
	.type	__FUNCTION__.37451, %object
	.size	__FUNCTION__.37451, 21
__FUNCTION__.37451:
	.ascii	"mpp_enc_impl_reg_cfg\000"
	.type	__func__.37349, %object
	.size	__func__.37349, 19
__func__.37349:
	.ascii	"mpp_enc_normal_cfg\000"
	.type	__func__.37470, %object
	.size	__func__.37470, 22
__func__.37470:
	.ascii	"mpp_enc_impl_hw_start\000"
	.type	__func__.37508, %object
	.size	__func__.37508, 17
__func__.37508:
	.ascii	"mpp_enc_impl_int\000"
	.type	__func__.37363, %object
	.size	__func__.37363, 12
__func__.37363:
	.ascii	"mpp_enc_end\000"
	.type	__func__.37395, %object
	.size	__func__.37395, 19
__func__.37395:
	.ascii	"mpp_enc_reenc_drop\000"
	.type	__func__.37408, %object
	.size	__func__.37408, 26
__func__.37408:
	.ascii	"mpp_enc_reenc_force_pskip\000"
	.data
	.set	.LANCHOR1,. + 0
	.type	uuid_version, %object
	.size	uuid_version, 16
uuid_version:
	.byte	61
	.byte	7
	.byte	109
	.byte	69
	.byte	115
	.byte	15
	.byte	65
	.byte	-88
	.byte	-79
	.byte	-60
	.byte	37
	.byte	-41
	.byte	-105
	.byte	107
	.byte	-15
	.byte	-84
	.type	uuid_rc_cfg, %object
	.size	uuid_rc_cfg, 16
uuid_rc_cfg:
	.byte	-41
	.byte	-36
	.byte	3
	.byte	-61
	.byte	-59
	.byte	111
	.byte	64
	.byte	-32
	.byte	-114
	.byte	-87
	.byte	23
	.byte	26
	.byte	-46
	.byte	-17
	.byte	94
	.byte	35
	.type	uuid_usr_data, %object
	.size	uuid_usr_data, 16
uuid_usr_data:
	.byte	-2
	.byte	57
	.byte	-84
	.byte	76
	.byte	74
	.byte	-114
	.byte	75
	.byte	75
	.byte	-123
	.byte	-39
	.byte	-78
	.byte	-94
	.byte	79
	.byte	-95
	.byte	25
	.byte	91
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\0013%s:%d: %s check failed: task length is not mat"
	.ascii	"ch to packet length %d vs %d\012\000"
.LC1:
	.ascii	"\0013%d: frame stride set equal cfg stride\000"
.LC2:
	.ascii	"\0016%s:%d: task %d two pass mode enter\012\000"
.LC3:
	.ascii	"\0016%s:%d: task %d enc proc dpb\012\000"
.LC4:
	.ascii	"\0016%s:%d: frm %d start **************************"
	.ascii	"*********\012\000"
.LC5:
	.ascii	"\0013%d: enc %p enc_impl_proc_dpb:%-4d failed retur"
	.ascii	"n %d\000"
.LC6:
	.ascii	"\0016%s:%d: task %d enc proc hal\012\000"
.LC7:
	.ascii	"\0013%d: enc %p enc_impl_proc_hal:%-4d failed retur"
	.ascii	"n %d\000"
.LC8:
	.ascii	"\0016%s:%d: task %d hal get task\012\000"
.LC9:
	.ascii	"\0013%d: enc %p mpp_enc_hal_get_task:%-4d failed re"
	.ascii	"turn %d\000"
.LC10:
	.ascii	"\0016%s:%d: task %d hal generate reg\012\000"
.LC11:
	.ascii	"\0013%d: enc %p mpp_enc_hal_gen_regs:%-4d failed re"
	.ascii	"turn %d\000"
.LC12:
	.ascii	"\0016%s:%d: task %d hal start\012\000"
.LC13:
	.ascii	"\0013%d: enc %p mpp_enc_hal_start:%-4d failed retur"
	.ascii	"n %d\000"
.LC14:
	.ascii	"\0016%s:%d: task %d hal wait\012\000"
.LC15:
	.ascii	"\0013%d: enc %p mpp_enc_hal_wait:%-4d failed return"
	.ascii	" %d\000"
.LC16:
	.ascii	"\0013%d: enc %p mpp_enc_hal_ret_task:%-4d failed re"
	.ascii	"turn %d\000"
.LC17:
	.ascii	"\0016%s:%d: task %d two pass mode leave\012\000"
.LC18:
	.ascii	"%s-b:%d[%d:%d]-g:%d-q:%d:[%d:%d]:[%d:%d]:%d\012\000"
.LC19:
	.ascii	"\0016%s:%d: rc cfg log is full\012\000"
.LC20:
	.ascii	"\0013%d: enc %p rc_hal_end:%-4d failed return %d\000"
.LC21:
	.ascii	"\0016%s:%d: task %d rc enc->frame end\012\000"
.LC22:
	.ascii	"\0013%d: enc %p rc_frm_end:%-4d failed return %d\000"
.LC23:
	.ascii	"\0013%s:%d: ring_buf_put_used fail \012\000"
.LC24:
	.ascii	"\0016%s:%d: task %d enqueue packet pts %lld\012\000"
.LC25:
	.ascii	"\0013%d: invalid rc_priority %d should be[%d, %d] \012"
	.ascii	"\000"
.LC26:
	.ascii	"\0013%d: invalid super_mode %d should be[%d, %d] \012"
	.ascii	"\000"
.LC27:
	.ascii	"\0013%d: invalid debre_strength should be[%d, %d] \012"
	.ascii	"\000"
.LC28:
	.ascii	"\0013%d: invalid rc mode %d should be RC_MODE_VBR o"
	.ascii	"r RC_MODE_CBR\012\000"
.LC29:
	.ascii	"\0013%d: invalid quality %d should be from QUALITY_"
	.ascii	"WORST to QUALITY_BEST\012\000"
.LC30:
	.ascii	"\0013%d: invalid bit per second %d [%d:%d] out of r"
	.ascii	"ange 1K~100M\012\000"
.LC31:
	.ascii	"\0013%d: invalid qp range: init %d i [%d:%d] p [%d:"
	.ascii	"%d]\012\000"
.LC32:
	.ascii	"\0013%d: restore qp range: init %d i [%d:%d] p [%d:"
	.ascii	"%d]\012\000"
.LC33:
	.ascii	"\0013%d: invalid qp delta ip %d restore to %d\012\000"
.LC34:
	.ascii	"\0013%d: invalid qp delta vi %d restore to %d\012\000"
.LC35:
	.ascii	"\0013%d: invalid qp max step %d restore to %d\012\000"
.LC36:
	.ascii	"\0013%d: warning: bitrate statistic time %d is larg"
	.ascii	"er than 60s\012\000"
.LC37:
	.ascii	"\0013%s:%d: failed to accept new rc config\012\000"
.LC38:
	.ascii	"\0016%d: MPP_ENC_SET_RC_CFG bps %d [%d : %d] fps [%"
	.ascii	"d:%d] gop %d\012\000"
.LC39:
	.ascii	"\0013%d: invalid hw qp delta row [%d:%d]\012\000"
.LC40:
	.ascii	"\0013%d: invalid hw qbias_en [%d]\012\000"
.LC41:
	.ascii	"\0013%d: invalid hw qp bias [%d:%d]\012\000"
.LC42:
	.ascii	"\0013%d: invalid filter strength [%d:%d]\012\000"
.LC43:
	.ascii	"\0013%s:%d: failed to accept new hw config\012\000"
.LC44:
	.ascii	"mpp_enc\000"
.LC45:
	.ascii	"\0013%s:%d: mpibuf_ops get fail\000"
.LC46:
	.ascii	"\0013%d: osd buf dma_buf_get fd %d failed\012\000"
.LC47:
	.ascii	"\0013%d: osd inv buf dma_buf_get fd %d failed\012\000"
.LC48:
	.ascii	"\0013%d: invalid scene mode %d not in range [%d:%d]"
	.ascii	"\012\000"
.LC49:
	.ascii	"\0013%d: invalid motion static switch enable not in"
	.ascii	" range [%d : %d]\012\000"
.LC50:
	.ascii	"\0013%d: invalid deblur strength not in range [0 : "
	.ascii	"7]\012\000"
.LC51:
	.ascii	"\0013%d: invalid anti ring strength not in range [0"
	.ascii	" : 3]\012\000"
.LC52:
	.ascii	"\0013%d: invalid anti line strength not in range [0"
	.ascii	" : 3]\012\000"
.LC53:
	.ascii	"\0013%d: invalid lambda idx not in range [0 : 8]\012"
	.ascii	"\000"
.LC54:
	.ascii	"\0013%s:%d: failed to accept new tuning config\012\000"
.LC55:
	.ascii	"\0016%d: MPP_ENC_SET_CFG in \012\000"
.LC56:
	.ascii	"\0013%d: Please use MPP_ENC_GET_HDR_SYNC instead of"
	.ascii	" unsafe MPP_ENC_GET_EXTRA_INFO\012\000"
.LC57:
	.ascii	"\0013%d: NOTE: MPP_ENC_GET_HDR_SYNC needs MppPacket"
	.ascii	" input\012\000"
.LC58:
	.ascii	"\0016%d: deprecated MPP_ENC_PRE_ALLOC_BUFF control\012"
	.ascii	"\000"
.LC59:
	.ascii	"\0016%s:%d: header mode set to %d\012\000"
.LC60:
	.ascii	"\0013%s:%d: invalid header mode %d\012\000"
.LC61:
	.ascii	"\0013%s:%d: invalid NULL ptr on setting header mode"
	.ascii	"\012\000"
.LC62:
	.ascii	"\0016%s:%d: sei mode set to %d\012\000"
.LC63:
	.ascii	"\0013%s:%d: invalid sei mode %d\012\000"
.LC64:
	.ascii	"\0013%d: ref param_error\000"
.LC65:
	.ascii	"\0013%s:%d: failed to copy ref cfg ret %d\012\000"
.LC66:
	.ascii	"\0013%s:%d: failed to set ref cfg ret %d\012\000"
.LC67:
	.ascii	"\0013%d: user data is overflow\000"
.LC68:
	.ascii	"\0013%d: usr data is big then 1k byte len %d\000"
.LC69:
	.ascii	"\0016%d: send header for %s\012\000"
.LC70:
	.ascii	"flex\000"
.LC71:
	.ascii	"fix\000"
.LC72:
	.ascii	"\0016%s:%d: rc update cfg start\012\000"
.LC73:
	.ascii	"rc->fps_out_num\000"
.LC74:
	.ascii	"\0013%d: Assertion %s failed at %s:%d\012\000"
.LC75:
	.ascii	"\0013%s:%d: unsupport coding type %d\012\000"
.LC76:
	.ascii	"\0016%d: mode %s bps [%d:%d:%d] fps %s [%d/%d] -> %"
	.ascii	"s [%d/%d] gop i [%d] v [%d]\012\000"
.LC77:
	.ascii	"\0016%s:%d: rc update cfg done\012\000"
.LC78:
	.ascii	"size\000"
.LC79:
	.ascii	"buffer\000"
.LC80:
	.ascii	"\0016%s:%d: create output pkt %p buf %p\012\000"
.LC81:
	.ascii	"\0016%s:%d: output to pkt %p buf %p pos %p length %"
	.ascii	"d\012\000"
.LC82:
	.ascii	"\0013%d: ring buf get mpp_buf fail \012\000"
.LC83:
	.ascii	"\0016%s:%d: enter\012\000"
.LC84:
	.ascii	"\0016%s:%d: task %d rc hal start\012\000"
.LC85:
	.ascii	"\0013%d: enc %p rc_hal_start:%-4d failed return %d\000"
.LC86:
	.ascii	"\0016%s:%d: task %d reenc %d times %d\012\000"
.LC87:
	.ascii	"\0016%s:%d: leave\012\000"
.LC88:
	.ascii	"\0016%d: frame info no equal set drop: frame [%d, %"
	.ascii	"d, %d, %d], prep [%d, %d, %d, %d]\000"
.LC89:
	.ascii	"\0016%s:%d: task seq idx %d start\012\000"
.LC90:
	.ascii	"\0013%d: enc %p rc_frm_check_drop:%-4d failed retur"
	.ascii	"n %d\000"
.LC91:
	.ascii	"\0016%s:%d: task %d drop %d\012\000"
.LC92:
	.ascii	"enc->packet\000"
.LC93:
	.ascii	"\0016%s:%d: task %d update header length %d\012\000"
.LC94:
	.ascii	"\0016%s:%d: added_by_change \012\000"
.LC95:
	.ascii	"\0016%s:%d: check_hal_task_pkt_len \012\000"
.LC96:
	.ascii	"gen_hdr and adding\000"
.LC97:
	.ascii	"\0016%s:%d: task %d enc start\012\000"
.LC98:
	.ascii	"\0013%d: enc %p enc_impl_start:%-4d failed return %"
	.ascii	"d\000"
.LC99:
	.ascii	"\0016%s:%d: frm %d compare\012\000"
.LC100:
	.ascii	"\0016%s:%d: seq_idx      %d vs %d\012\000"
.LC101:
	.ascii	"\0016%s:%d: is_idr       %d vs %d\012\000"
.LC102:
	.ascii	"\0016%s:%d: is_intra     %d vs %d\012\000"
.LC103:
	.ascii	"\0016%s:%d: is_non_ref   %d vs %d\012\000"
.LC104:
	.ascii	"\0016%s:%d: is_lt_ref    %d vs %d\012\000"
.LC105:
	.ascii	"\0016%s:%d: lt_idx       %d vs %d\012\000"
.LC106:
	.ascii	"\0016%s:%d: temporal_id  %d vs %d\012\000"
.LC107:
	.ascii	"\0016%s:%d: frm %d done  **************************"
	.ascii	"*********\012\000"
.LC108:
	.ascii	"\0016%s:%d: task %d rc frame start\012\000"
.LC109:
	.ascii	"\0013%d: enc %p rc_frm_start:%-4d failed return %d\000"
.LC110:
	.ascii	"\0016%s:%d: task %d rc frame start ok \012\000"
.LC111:
	.ascii	"\0016%s:%d: task %d IDR header length %d\012\000"
.LC112:
	.ascii	"header adding\000"
.LC113:
	.ascii	"user data adding\000"
.LC114:
	.ascii	"\0013%d: enc %p mpp_enc_normal_cfg:%-4d failed retu"
	.ascii	"rn %d\000"
.LC115:
	.ascii	"\0016%s:%d: task %d rc hal end\012\000"
.LC116:
	.ascii	"\0016%s:%d: task %d hal ret task\012\000"
.LC117:
	.ascii	"\0016%s:%d: task %d rc frame check reenc\012\000"
.LC118:
	.ascii	"\0013%d: enc %p rc_frm_check_reenc:%-4d failed retu"
	.ascii	"rn %d\000"
.LC119:
	.ascii	"\0016%s:%d: shared status can't reenc drop request "
	.ascii	"idr\012\000"
.LC120:
	.ascii	"\0016%s:%d: task %d rc frame end\012\000"
.LC121:
	.ascii	"\0016%s:%d: task %d enc sw enc start\012\000"
.LC122:
	.ascii	"\0013%d: enc %p enc_impl_sw_enc:%-4d failed return "
	.ascii	"%d\000"
.LC123:
	.ascii	"\012--------venc chn attr 1------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC124:
	.ascii	"Width\000"
.LC125:
	.ascii	"ID\000"
.LC126:
	.ascii	"%8s|%8s|%8s|%6s|%9s|%10s|%10s|%6s|%10s|%11s|%8s|%10"
	.ascii	"s\012\000"
.LC127:
	.ascii	"RefShare\000"
.LC128:
	.ascii	"Online\000"
.LC129:
	.ascii	"MaxHeight\000"
.LC130:
	.ascii	"MaxWidth\000"
.LC131:
	.ascii	"Prio\000"
.LC132:
	.ascii	"GopMode\000"
.LC133:
	.ascii	"Sequence\000"
.LC134:
	.ascii	"ByFrame\000"
.LC135:
	.ascii	"Type\000"
.LC136:
	.ascii	"Height\000"
.LC137:
	.ascii	"%8d|%8u|%8u|%6s|%9s|%10u|%10s|%6d|%10d|%11d|%8d|%10"
	.ascii	"d\012\000"
.LC138:
	.ascii	"y\000"
.LC139:
	.ascii	"\012--------venc chn attr 2------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC140:
	.ascii	"VeStr\000"
.LC141:
	.ascii	"%8s|%8s|%8s|%8s|%12s|%12s|%12s|%12s|%10s\012\000"
.LC142:
	.ascii	"mirror\000"
.LC143:
	.ascii	"rotation\000"
.LC144:
	.ascii	"RealFps*10\000"
.LC145:
	.ascii	"PixFmt\000"
.LC146:
	.ascii	"Timeref\000"
.LC147:
	.ascii	"TarFr\000"
.LC148:
	.ascii	"SrcFr\000"
.LC149:
	.ascii	"%8d|%8s|%8d|%8d|%12x|%12s|%12u|%12s|%10s\012\000"
.LC150:
	.ascii	"\012--------ring buf status------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC151:
	.ascii	"w_pos\000"
.LC152:
	.ascii	"%8s|%8s|%8s|%8s|%10s|%10s|%10s|%10s\012\000"
.LC153:
	.ascii	"l_r_pos\000"
.LC154:
	.ascii	"l_w_pos\000"
.LC155:
	.ascii	"min_size\000"
.LC156:
	.ascii	"total_len\000"
.LC157:
	.ascii	"usd_len\000"
.LC158:
	.ascii	"r_pos\000"
.LC159:
	.ascii	"%8d|%8d|%8d|%8d|%10d|%10d|%10d|%10d\012\000"
.LC160:
	.ascii	"\012--------hw status------------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC161:
	.ascii	"hw_run\000"
.LC162:
	.ascii	"%8s|%8s|%12s|%14s|%14s|%14s|%16s|%14s\012\000"
.LC163:
	.ascii	"pkt_full_cnt\000"
.LC164:
	.ascii	"start_fail_cnt\000"
.LC165:
	.ascii	"cfg_fail_cnt\000"
.LC166:
	.ascii	"ring_fail_cnt\000"
.LC167:
	.ascii	"pkt_fail_cnt\000"
.LC168:
	.ascii	"enc_status\000"
.LC169:
	.ascii	"%8d|%8d|%12d|%14u|%14u|%14u|%16u|%14u\012\000"
.LC170:
	.ascii	"\012--------hw param-------------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC171:
	.ascii	"qp_dlt_row_i\000"
.LC172:
	.ascii	"%8s|%14s|%12s|%12s|%12s|%12s|%12s|%12s|\012\000"
.LC173:
	.ascii	"flt_str_p\000"
.LC174:
	.ascii	"flt_str_i\000"
.LC175:
	.ascii	"qbias_p\000"
.LC176:
	.ascii	"qbias_i\000"
.LC177:
	.ascii	"qbias_en\000"
.LC178:
	.ascii	"qp_dlt_row\000"
.LC179:
	.ascii	"%8u|%14d|%12d|%12d|%12d|%12d|%12d|%12d\012\000"
.LC180:
	.ascii	"thrd_i[0] ~ thrd_i[15]\000"
.LC181:
	.ascii	"%8s|%24s\012\000"
.LC182:
	.ascii	"%8u|%4u|%4u|%4u|%4u|%4u|%4u|%4u|%4u|%4u|%4u|%4u|%4u"
	.ascii	"|%4u|%4u|%4u|%4u\012\000"
.LC183:
	.ascii	"thrd_p[0] ~ thrd_p[15]\000"
.LC184:
	.ascii	"step_i[0] ~ step_i[15]\000"
.LC185:
	.ascii	"%8u|%4d|%4d|%4d|%4d|%4d|%4d|%4d|%4d|%4d|%4d|%4d|%4d"
	.ascii	"|%4d|%4d|%4d|%4d\012\000"
.LC186:
	.ascii	"step_p[0] ~ step_p[15]\000"
.LC187:
	.ascii	"\012--------fine tuning param----------------------"
	.ascii	"--------------------------------------------------\012"
	.ascii	"\000"
.LC188:
	.ascii	"scene_mode\000"
.LC189:
	.ascii	"%8s|%12s|%12s|%12s|%10s|%10s|%12s|\012\000"
.LC190:
	.ascii	"lambda_idx\000"
.LC191:
	.ascii	"atl_str\000"
.LC192:
	.ascii	"atr_str\000"
.LC193:
	.ascii	"deblur_str\000"
.LC194:
	.ascii	"md_swth_en\000"
.LC195:
	.ascii	"%8u|%12d|%12d|%12d|%10d|%10d|%12d\012\000"
.LC196:
	.ascii	"\012--------venc roi attr -------------------------"
	.ascii	"---------------------------------------------------"
	.ascii	"\012\000"
.LC197:
	.ascii	"roi\000"
.LC198:
	.ascii	"%8s|%8s|%8s|%8s|%8s|%8s|%8s|%8s|%8s\012\000"
.LC199:
	.ascii	"abs_qp\000"
.LC200:
	.ascii	"intra\000"
.LC201:
	.ascii	"quality\000"
.LC202:
	.ascii	"h\000"
.LC203:
	.ascii	"w\000"
.LC204:
	.ascii	"x\000"
.LC205:
	.ascii	"%8d|%8d|%8d|%8d|%8d|%8d|%8d|%8d|%8d\012\000"
.LC206:
	.ascii	"unchanged\000"
.LC207:
	.ascii	"codec/prep cfg change\000"
.LC208:
	.ascii	"rc cfg change rc_mode/fps/gop\000"
.LC209:
	.ascii	"set cfg change input/format \000"
.LC210:
	.ascii	"set cfg change rc_mode/fps/gop\000"
.LC211:
	.ascii	"set cfg change codec\000"
.LC212:
	.ascii	"vbr\000"
.LC213:
	.ascii	"cbr\000"
.LC214:
	.ascii	"fixqp\000"
.LC215:
	.ascii	"avbr\000"
.LC216:
	.ascii	"smtrc\000"
	.ident	"GCC: (crosstool-NG 1.24.0) 8.3.0"
	.section	.note.GNU-stack,"",%progbits
