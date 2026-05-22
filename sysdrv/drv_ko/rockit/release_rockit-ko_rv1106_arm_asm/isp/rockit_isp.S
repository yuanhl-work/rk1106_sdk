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
	.file	"rockit_isp.c"
	.text
	.syntax unified
	.syntax unified
	.section "__ksymtab_strings","aMS",%progbits,1	
__kstrtab_rockit_get_tb_stream_info:					
	.asciz 	"rockit_get_tb_stream_info"					
__kstrtabns_rockit_get_tb_stream_info:					
	.asciz 	""					
	.previous						

	.section "__ksymtab_strings","aMS",%progbits,1	
__kstrtab_rockit_free_tb_stream_buf:					
	.asciz 	"rockit_free_tb_stream_buf"					
__kstrtabns_rockit_free_tb_stream_buf:					
	.asciz 	""					
	.previous						

	.thumb
	.syntax unified
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_ioctl, %function
rockit_rkisp_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	rockit_rkisp_ioctl, .-rockit_rkisp_ioctl
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_open, %function
rockit_rkisp_open:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	rockit_rkisp_open, .-rockit_rkisp_open
	.section	.init.text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rk_cam_num_setup, %function
rk_cam_num_setup:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #0
	push	{r3, lr}
	.save {r3, lr}
	mov	r1, r2
	bl	simple_strtoul
	ldr	r3, .L4
	str	r0, [r3]
	movs	r0, #1
	pop	{r3, pc}
.L5:
	.align	2
.L4:
	.word	.LANCHOR0
	.fnend
	.size	rk_cam_num_setup, .-rk_cam_num_setup
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	isp_destroy_ctx, %function
isp_destroy_ctx:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	kfree
	movs	r0, #0
	pop	{r3, pc}
	.fnend
	.size	isp_destroy_ctx, .-isp_destroy_ctx
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_buf_que, %function
rockit_rkisp_buf_que:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	.pad #20
	sub	sp, sp, #20
	mov	r6, r0
	cmp	r0, #0
	beq	.L8
	ldr	r4, [r0, #288]
	cmp	r4, #0
	beq	.L19
	ldrb	r0, [r4]	@ zero_extendqisi2
	cmp	r0, #0
	beq	.L8
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r9, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	fp, .L26+8
	movs	r5, #0
.L9:
	movs	r1, #0
	mov	r0, r6
	bl	mpi_node_request_buf
	mov	r7, r0
	cmp	r0, #0
	beq	.L15
	ldr	r3, [r7]
	movs	r1, #5
	ldr	r2, .L26
	movs	r0, #8
	str	r3, [sp, #12]
	ldr	r3, [r6]
	str	r3, [sp, #8]
	ldr	r3, [r6, #44]
	ldr	r3, [r3, #44]
	str	r3, [sp, #4]
	mov	r3, #284
	str	r3, [sp]
	ldr	r3, .L26+4
	bl	vlog
	adds	r1, r4, #4
	movs	r3, #0
.L13:
	ldr	r2, [r1, r3, lsl #3]
	cbz	r2, .L10
	ldr	r0, [r2]
	ldr	r2, [r7]
	cmp	r0, r2
	bne	.L25
.L11:
	add	r10, r4, r3, lsl #3
	movs	r2, #1
	strb	r2, [r10, #8]
	ldr	r1, [r6, #56]
	strb	r2, [r4, #48]
	strd	r6, r7, [r4, #80]
	str	r1, [r4, #72]
	ldr	r2, [r7]
	str	r2, [r4, #64]
	ldr	r2, [r7, #448]
	str	r2, [r4, #100]
	ldr	r2, [r6, #44]
	ldr	r2, [r2, #44]
	str	r2, [r4, #52]
	ldr	r2, [fp]
	cbnz	r2, .L14
.L16:
	adds	r5, r5, #1
	cmp	r5, r8
	bne	.L9
.L15:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r9	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r0, r5, #0
	it	ne
	movne	r0, #1
.L8:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L10:
	add	r2, r4, r3, lsl #3
	str	r7, [r2, #4]
	b	.L11
.L25:
	adds	r3, r3, #1
	cmp	r3, #5
	bne	.L13
	b	.L11
.L14:
	add	r0, r4, #48
	blx	r2
	cmp	r0, #0
	bge	.L16
	movs	r2, #0
	mov	r0, r7
	strb	r2, [r10, #8]
	strb	r2, [r4, #1]
	bl	mpi_obj_unref
	ldr	r3, [r4, #100]
	cmp	r3, #0
	beq	.L16
	b	.L15
.L19:
	mov	r0, r4
	b	.L8
.L27:
	.align	2
.L26:
	.word	.LC0
	.word	.LANCHOR1
	.word	.LANCHOR2
	.fnend
	.size	rockit_rkisp_buf_que, .-rockit_rkisp_buf_que
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_handle_message, %function
rockit_rkisp_handle_message:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	.pad #12
	mov	r5, r0
	ldr	r3, [r0, #8]
	mov	r6, r2
	cmp	r3, #1
	bne	.L30
	cbnz	r0, .L31
	mov	r3, #334
	ldr	r2, .L71
	str	r3, [sp]
	ldr	r3, .L71+4
.L68:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
.L30:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L31:
	ldr	r4, [r0, #288]
	cbz	r4, .L32
	add	r7, r4, #48
	cmp	r1, #6
	bhi	.L30
	adr	r3, .L34
	ldr	pc, [r3, r1, lsl #2]
	.p2align 2
.L34:
	.word	.L37+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L36+1
	.word	.L35+1
	.word	.L33+1
	.p2align 1
.L32:
	mov	r3, #348
	ldr	r2, .L71+8
	str	r3, [sp]
	ldr	r3, .L71+4
	b	.L68
.L36:
	cmp	r2, #0
	beq	.L30
	ldr	r3, [r0, #56]
	str	r3, [r4, #72]
	ldr	r3, [r0, #44]
	ldr	r3, [r3, #44]
	str	r3, [r4, #52]
	ldr	r3, [r2]
	cmp	r3, #2
	bne	.L39
	mov	r4, r3
.L43:
	mov	r0, r7
	bl	rkisp_rockit_pause_stream
	cbz	r0, .L40
	ldr	r1, .L71+4
	mov	r2, #362
	ldr	r0, .L71+12
.L70:
	bl	printk
	b	.L30
.L40:
	ldrd	r2, r3, [r6, #16]
	mov	r0, r7
	ldr	r1, [r6, #12]
	bl	rkisp_rockit_config_stream
	cbz	r0, .L41
	mov	r2, #368
	ldr	r1, .L71+4
	ldr	r0, .L71+16
	b	.L70
.L41:
	mov	r0, r7
	bl	rkisp_rockit_resume_stream
	cbz	r0, .L42
	mov	r2, #374
	ldr	r1, .L71+4
	ldr	r0, .L71+20
	b	.L70
.L42:
	cmp	r4, #1
	beq	.L30
	movs	r4, #1
	b	.L43
.L39:
	cmp	r3, #1
	bne	.L30
	ldr	r2, [r2, #20]
	cmp	r2, #0
	it	eq
	moveq	r3, r2
	strb	r3, [r4, #3092]
	b	.L30
.L37:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L30
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L30
	movs	r1, #1
	bl	rockit_rkisp_buf_que
	b	.L30
.L35:
	ldrb	r3, [r4, #3092]	@ zero_extendqisi2
	movs	r1, #1
	strb	r1, [r4]
	cbnz	r3, .L67
	ldr	r4, .L71+24
.L45:
	movs	r1, #5
	mov	r0, r5
	bl	rockit_rkisp_buf_que
	cbnz	r0, .L46
	movs	r0, #100
	bl	msleep
	ldr	r1, [r5, #56]
	mov	r0, r4
	bl	printk
	b	.L45
.L67:
	bl	rockit_rkisp_buf_que
.L46:
	ldr	r0, .L71+28
.L69:
	bl	printk
	b	.L30
.L33:
	movs	r5, #0
	mov	r0, r7
	strb	r5, [r4]
	add	r6, r4, #40
	bl	rkisp_rockit_free_stream_buf
.L48:
	ldr	r0, [r4, #4]
	cbz	r0, .L47
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L47
	bl	mpi_obj_unref
	str	r5, [r4, #4]
.L47:
	adds	r4, r4, #8
	cmp	r6, r4
	bne	.L48
	ldr	r0, .L71+32
	b	.L69
.L72:
	.align	2
.L71:
	.word	.LC1
	.word	.LANCHOR1+21
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.fnend
	.size	rockit_rkisp_handle_message, .-rockit_rkisp_handle_message
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_compat_ioctl, %function
rockit_rkisp_compat_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	rockit_rkisp_compat_ioctl, .-rockit_rkisp_compat_ioctl
	.align	1
	.global	rockit_rkisp_mpibuf_done
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_mpibuf_done, %function
rockit_rkisp_mpibuf_done:
	.fnstart
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	.pad #20
	sub	sp, sp, #20
	cbnz	r0, .L75
	movs	r3, #161
	ldr	r2, .L125
	str	r3, [sp]
	ldr	r3, .L125+4
.L123:
	movs	r1, #2
	movs	r0, #8
	bl	vlog
.L113:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L75:
	ldr	r7, [r0, #32]
	cbnz	r7, .L77
	ldr	r2, .L125+8
	ldr	r3, [r2, #4]
	cmp	r3, #9
	add	r1, r3, #1
	str	r1, [r2, #4]
	bgt	.L113
	movs	r3, #166
	ldr	r2, .L125+12
	str	r3, [sp]
	ldr	r3, .L125+4
	b	.L123
.L77:
	ldrb	r1, [r0, #2]	@ zero_extendqisi2
	ldr	r6, [r7, #288]
	cbz	r1, .L79
	movs	r1, #1
	mov	r0, r7
	bl	rockit_rkisp_buf_que
	cbz	r0, .L80
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	strb	r3, [r6, #1]
.L80:
	movs	r3, #0
	strb	r3, [r4, #2]
	b	.L113
.L79:
	ldr	r3, [r0, #28]
	cmp	r3, #0
	beq	.L81
	mov	r0, r7
	bl	mpi_node_request_buf
	mov	r5, r0
.L82:
	cmp	r5, #0
	beq	.L113
	ldr	r3, [r4, #64]
	mov	r8, #0
	str	r3, [r5, #624]
	ldr	r3, [r4, #60]
	str	r3, [r5, #620]
	ldr	r3, .L125+16
	ldr	r2, [r4, #80]
	sub	r9, r3, #72
.L85:
	ldr	r1, [r3, r8, lsl #3]
	cmp	r2, r1
	beq	.L84
	add	r8, r8, #1
	cmp	r8, #24
	bne	.L85
	movs	r3, #197
	ldr	r2, .L125+20
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L125+4
	movs	r0, #8
	bl	vlog
.L84:
	add	r8, r9, r8, lsl #3
	mov	r2, #1000
	ldr	r3, [r8, #76]
	str	r3, [r5, #640]
	ldr	r3, [r4, #68]
	str	r3, [r5, #628]
	ldr	r3, [r4, #72]
	str	r3, [r5, #632]
	add	r3, sp, #12
	ldrd	r0, [r4, #104]
	bl	div_s64_rem
	strd	r0, [r5, #672]
	ldr	r3, [r4, #100]
	str	r3, [r5, #668]
	ldr	r3, [r4, #28]
	str	r3, [r5, #584]
	ldrb	r2, [r4, #3]	@ zero_extendqisi2
	cbz	r2, .L87
	orr	r3, r3, #4
.L88:
	str	r3, [r5, #584]
	movs	r2, #0
	mov	r1, r5
	mov	r0, r7
	bl	mpi_node_buffer_out
	ldrb	r3, [r6, #3092]	@ zero_extendqisi2
	cbz	r3, .L89
	ldr	r3, [r7, #44]
	ldr	r0, [r3, #44]
	bl	rkisp_rockit_get_isp_mode
	cmp	r0, #3
	bne	.L124
	ldr	r7, .L125+24
	movs	r4, #0
	ldr	r8, .L125+32
	ldr	r9, .L125+36
.L90:
	ldr	r3, [r6, #3088]
	ldr	r3, [r3]
	ubfx	r3, r3, #0, #11
	cbz	r3, .L92
	ldr	r3, [r7, #4]
	mov	r0, r8
	blx	r3
	ldr	r3, [r9, #4]
	adds	r4, r4, #1
	cmp	r4, r3
	bne	.L90
.L92:
	cbz	r4, .L124
	mov	r3, r4
	movs	r2, #227
	ldr	r1, .L125+4
	ldr	r0, .L125+28
	bl	printk
.L124:
	mov	r0, r5
	bl	mpi_obj_unref
	b	.L113
.L81:
	ldr	r5, [r0, #36]
	b	.L82
.L87:
	orr	r3, r3, #2
	b	.L88
.L89:
	cmp	r6, #0
	beq	.L124
	adds	r1, r6, #4
.L95:
	ldr	r2, [r1, r3, lsl #3]
	cbz	r2, .L96
	ldr	r0, [r5]
	ldr	r2, [r2]
	cmp	r0, r2
	bne	.L96
	add	r3, r6, r3, lsl #3
	movs	r2, #0
	strb	r2, [r3, #8]
.L97:
	mov	r0, r5
	bl	mpi_obj_unref
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cbz	r3, .L98
	movs	r1, #1
	mov	r0, r7
	bl	rockit_rkisp_buf_que
	cbz	r0, .L98
	movs	r3, #0
	strb	r3, [r4, #1]
	b	.L113
.L96:
	adds	r3, r3, #1
	cmp	r3, #5
	bne	.L95
	b	.L97
.L98:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	strb	r3, [r6, #1]
	b	.L113
.L126:
	.align	2
.L125:
	.word	.LC9
	.word	.LANCHOR1+47
	.word	.LANCHOR2
	.word	.LC10
	.word	.LANCHOR1+72
	.word	.LC12
	.word	arm_delay_ops
	.word	.LC11
	.word	214748000
	.word	.LANCHOR0
	.fnend
	.size	rockit_rkisp_mpibuf_done, .-rockit_rkisp_mpibuf_done
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	isp_create_ctx, %function
isp_create_ctx:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L132
	mov	r1, #3520
	push	{r4, lr}
	.save {r4, lr}
	ldr	r0, [r3, #48]
	bl	kmem_cache_alloc
	mov	r4, r0
	cbz	r0, .L127
	movs	r1, #4
	ldr	r0, .L132+4
	bl	ioremap
	str	r0, [r4, #3088]
.L127:
	mov	r0, r4
	pop	{r4, pc}
.L133:
	.align	2
.L132:
	.word	kmalloc_caches
	.word	-5943292
	.fnend
	.size	isp_create_ctx, .-isp_create_ctx
	.align	1
	.global	rockit_free_tb_stream_buf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_free_tb_stream_buf, %function
rockit_free_tb_stream_buf:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r1, #3520
	ldr	r3, .L137
	ldr	r0, [r3, #48]
	bl	kmem_cache_alloc
	mov	r5, r0
	cbnz	r0, .L135
	ldr	r0, .L137+4
	bl	printk
	mov	r0, #-1
.L134:
	pop	{r3, r4, r5, pc}
.L135:
	ldr	r3, .L137+8
	movs	r4, #0
	str	r4, [r0, #24]
	str	r3, [r0, #4]
	bl	rkisp_rockit_free_tb_stream_buf
	mov	r0, r5
	bl	kfree
	mov	r0, r4
	b	.L134
.L138:
	.align	2
.L137:
	.word	kmalloc_caches
	.word	.LC13
	.word	.LC14
	.fnend
	.size	rockit_free_tb_stream_buf, .-rockit_free_tb_stream_buf
	.align	1
	.global	rockit_get_tb_stream_info
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_get_tb_stream_info, %function
rockit_get_tb_stream_info:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L142
	mov	r1, #3520
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [r3, #48]
	bl	kmem_cache_alloc
	mov	r5, r0
	cbnz	r0, .L140
	ldr	r0, .L142+4
	bl	printk
	mov	r0, #-1
.L139:
	pop	{r4, r5, r6, pc}
.L140:
	ldr	r3, .L142+8
	movs	r4, #0
	mov	r1, r6
	str	r4, [r0, #24]
	str	r3, [r0, #4]
	bl	rkisp_rockit_get_tb_stream_info
	mov	r0, r5
	bl	kfree
	mov	r0, r4
	b	.L139
.L143:
	.align	2
.L142:
	.word	kmalloc_caches
	.word	.LC13
	.word	.LC14
	.fnend
	.size	rockit_get_tb_stream_info, .-rockit_get_tb_stream_info
	.align	1
	.global	rockit_rkisp_dev_register
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_dev_register, %function
rockit_rkisp_dev_register:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, #3264
	ldr	r6, .L161
	mov	r8, r0
	mov	r9, #0
	mov	r10, #1
	mov	fp, r9
	ldr	r0, [r6, #8]
	bl	kmem_cache_alloc
	movs	r2, #164
	movs	r1, #0
	mov	r4, r0
	bl	memset
	ldr	r3, .L161+4
	add	r7, r4, #60
	str	r7, [r4, #60]
	str	r7, [r4, #64]
	str	r3, [r4, #68]
	ldr	r3, .L161+8
	str	r3, [r4, #76]
	movs	r3, #2
	strd	r3, r3, [r4, #48]
	movs	r3, #3
	str	r3, [r4, #56]
.L145:
	ldr	r2, [r4, #52]
	ldr	r0, [r6, #20]
	cmp	r2, fp
	bgt	.L149
	ldr	r2, [r4, #48]
	add	r9, r9, #1
	cmp	r2, r9
	bgt	.L154
	mov	r1, #3520
	bl	kmem_cache_alloc
	mov	r5, r0
	cbz	r0, .L152
	mov	r3, #-1
	movs	r1, #2
	str	r3, [r0, #16]
	strd	r1, r3, [r0, #8]
	mov	r1, #3520
	ldr	r0, [r6, #20]
	bl	kmem_cache_alloc
	str	r0, [r5, #20]
	cbz	r0, .L152
	movs	r3, #16
	movs	r2, #1
	strd	r3, r3, [r0, #8]
	strd	r2, r3, [r0]
	str	r3, [r0, #16]
	ldr	r3, [r4, #64]
	str	r5, [r4, #64]
	strd	r7, r3, [r5]
	str	r5, [r3]
.L152:
	mov	r2, r8
	movs	r1, #8
	mov	r0, r4
	bl	mpi_dev_register
	ldr	r3, .L161+12
	mov	r0, r4
	movs	r2, #0
	ldr	r1, .L161+16
	str	r3, [r4, #80]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mpi_sysfs_dev_add
.L149:
	mov	r1, #3520
	bl	kmem_cache_alloc
	mov	r5, r0
	cmp	r0, #0
	beq	.L147
	strd	r10, r9, [r0, #8]
	mov	r1, #3520
	str	fp, [r0, #16]
	ldr	r0, [r6, #4]
	bl	kmem_cache_alloc
	str	r0, [r5, #20]
	cbz	r0, .L147
	mov	r2, #2160
	mov	r3, #3840
	strd	r3, r2, [r0, #8]
	movs	r2, #4
	str	r2, [r0, #36]
	ldr	r2, [r0, #64]
	str	r10, [r0, #32]
	orr	r2, r2, #3
	str	r2, [r0, #64]
	ldr	r2, [r0, #68]
	strd	r10, r10, [r0, #40]
	orr	r2, r2, #3
	str	r2, [r0, #68]
	ldr	r2, [r0, #56]
	orr	r2, r2, #3
	str	r2, [r0, #56]
	ldr	r2, [r0, #60]
	orr	r2, r2, #3
	str	r2, [r0, #60]
	ldr	r2, [r0, #72]
	orr	r2, r2, #3
	str	r2, [r0, #72]
	ldr	r2, [r0, #76]
	orr	r2, r2, #14
	str	r2, [r0, #76]
	ldr	r2, [r4, #64]
	str	r5, [r4, #64]
	strd	r7, r2, [r5]
	str	r5, [r2]
.L147:
	add	fp, fp, #1
	b	.L145
.L154:
	mov	fp, #0
	b	.L145
.L162:
	.align	2
.L161:
	.word	kmalloc_caches
	.word	isp_create_ctx
	.word	isp_destroy_ctx
	.word	rockit_rkisp_handle_message
	.word	.LANCHOR1+264
	.fnend
	.size	rockit_rkisp_dev_register, .-rockit_rkisp_dev_register
	.section	.init.text
	.align	1
	.global	rockit_rkisp_init
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_init, %function
rockit_rkisp_init:
	.fnstart
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r4, #0
	ldr	r5, .L170
	.pad #20
	sub	sp, sp, #20
	mov	r1, r4
	strd	r4, r4, [sp, #4]
	ldr	r0, [r5]
	str	r4, [sp, #12]
	bl	rkisp_rockit_function_register
	movs	r1, #1
	str	r0, [r5]
	ldr	r0, .L170+4
	bl	rkisp_rockit_function_register
	add	r0, sp, #4
	bl	rkisp_rockit_get_ispdev
	add	r5, sp, #4
.L165:
	ldr	r0, [r5], #4
	cbz	r0, .L164
	bl	rockit_rkisp_dev_register
.L164:
	adds	r4, r4, #1
	cmp	r4, #3
	bne	.L165
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L171:
	.align	2
.L170:
	.word	.LANCHOR2
	.word	rockit_rkisp_mpibuf_done
	.fnend
	.size	rockit_rkisp_init, .-rockit_rkisp_init
	.section	.exit.text,"ax",%progbits
	.align	1
	.global	rockit_rkisp_exit
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	rockit_rkisp_exit, %function
rockit_rkisp_exit:
	.fnstart
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	add	r0, sp, #4
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	str	r3, [sp, #12]
	bl	rkisp_rockit_get_ispdev
	mov	r5, r0
	cbnz	r0, .L172
	add	r4, sp, #4
.L177:
	ldr	r0, [r4], #4
	cbz	r0, .L175
	bl	mpi_dev_find_by_name
	cbz	r0, .L175
	bl	mpi_dev_unregister
.L175:
	adds	r5, r5, #1
	cmp	r5, #3
	bne	.L177
.L172:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.fnend
	.size	rockit_rkisp_exit, .-rockit_rkisp_exit
	.global	rockit_buf_que
	.global	rk_cam_num
	.global	rk_virtual_vblank
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
	.type	__func__.42016, %object
	.size	__func__.42016, 21
__func__.42016:
	.ascii	"rockit_rkisp_buf_que\000"
	.type	__func__.42040, %object
	.size	__func__.42040, 26
__func__.42040:
	.ascii	"rockit_rkisp_node_message\000"
	.type	__func__.41990, %object
	.size	__func__.41990, 25
__func__.41990:
	.ascii	"rockit_rkisp_mpibuf_done\000"
	.type	v4l2_rockit_fmt, %object
	.size	v4l2_rockit_fmt, 192
v4l2_rockit_fmt:
	.word	842094158
	.word	0
	.word	909203022
	.word	2
	.word	1345466932
	.word	7
	.word	1448695129
	.word	9
	.word	1498831189
	.word	10
	.word	875836505
	.word	14
	.word	1431918169
	.word	17
	.word	1498765654
	.word	18
	.word	1346520914
	.word	65536
	.word	1329743698
	.word	65538
	.word	875836498
	.word	65540
	.word	825770306
	.word	131072
	.word	1196573255
	.word	131073
	.word	1195528775
	.word	131074
	.word	1111967570
	.word	131075
	.word	808535874
	.word	131076
	.word	808534599
	.word	131077
	.word	808534338
	.word	131078
	.word	808535890
	.word	131079
	.word	842090306
	.word	131080
	.word	842089031
	.word	131081
	.word	842088770
	.word	131082
	.word	842090322
	.word	131083
	.word	844257602
	.word	131085
	.type	rockit_rkisp_driver_fops, %object
	.size	rockit_rkisp_driver_fops, 128
rockit_rkisp_driver_fops:
	.word	0
	.space	4
	.word	0
	.space	24
	.word	0
	.word	rockit_rkisp_ioctl
	.word	rockit_rkisp_compat_ioctl
	.word	0
	.space	4
	.word	rockit_rkisp_open
	.space	4
	.word	0
	.space	60
	.type	__param_str_rk_cam_num, %object
	.size	__param_str_rk_cam_num, 18
__param_str_rk_cam_num:
	.ascii	"rockit.rk_cam_num\000"
	.type	__param_str_rk_virtual_vblank, %object
	.size	__param_str_rk_virtual_vblank, 25
__param_str_rk_virtual_vblank:
	.ascii	"rockit.rk_virtual_vblank\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	rk_cam_num, %object
	.size	rk_cam_num, 4
rk_cam_num:
	.word	1
	.type	rk_virtual_vblank, %object
	.size	rk_virtual_vblank, 4
rk_virtual_vblank:
	.word	10
	.bss
	.align	2
	.set	.LANCHOR2,. + 0
	.type	rockit_buf_que, %object
	.size	rockit_buf_que, 4
rockit_buf_que:
	.space	4
	.type	__func____LINE__.41991, %object
	.size	__func____LINE__.41991, 4
__func____LINE__.41991:
	.space	4
	.section	.init.rodata,"a"
	.type	__setup_str_rk_cam_num_setup, %object
	.size	__setup_str_rk_cam_num_setup, 12
__setup_str_rk_cam_num_setup:
	.ascii	"rk_cam_num=\000"
	.section	.init.setup,"aw"
	.align	2
	.type	__setup_rk_cam_num_setup, %object
	.size	__setup_rk_cam_num_setup, 12
__setup_rk_cam_num_setup:
	.word	__setup_str_rk_cam_num_setup
	.word	rk_cam_num_setup
	.word	0
	.section	.modinfo,"a"
	.type	__UNIQUE_ID_rk_cam_numtype228, %object
	.size	__UNIQUE_ID_rk_cam_numtype228, 32
__UNIQUE_ID_rk_cam_numtype228:
	.ascii	"rockit.parmtype=rk_cam_num:uint\000"
	.type	__UNIQUE_ID_rk_virtual_vblanktype227, %object
	.size	__UNIQUE_ID_rk_virtual_vblanktype227, 39
__UNIQUE_ID_rk_virtual_vblanktype227:
	.ascii	"rockit.parmtype=rk_virtual_vblank:uint\000"
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"vvi(%s-%d) processing, bufs: %d\000"
.LC1:
	.ascii	"\033[1;31merr:node null\033[0m\000"
.LC2:
	.ascii	"\033[1;31merr: ctx is null\033[0m\000"
.LC3:
	.ascii	"\0013%s[%d]:rkisp_rockit_pause_stream fail\000"
.LC4:
	.ascii	"\0013%s[%d]:rkisp_rockit_config_stream fail\000"
.LC5:
	.ascii	"\0013%s[%d]:rkisp_rockit_resume_stream fail\000"
.LC6:
	.ascii	"rkisp queue buf fail, id = %d\000"
.LC7:
	.ascii	"rkisp queue buf done\000"
.LC8:
	.ascii	"rockit isp stream off\000"
.LC9:
	.ascii	"\033[1;31merr, rockit_cfg null\033[0m\000"
.LC10:
	.ascii	"\033[1;31merr, node null\033[0m\000"
.LC11:
	.ascii	"%s, line %d: rockit hold cpu wait %d ms\000"
.LC12:
	.ascii	"\033[1;31mthe format is not find!\033[0m\000"
.LC13:
	.ascii	"\0013no memory for rockit_cfg\000"
.LC14:
	.ascii	"rkisp-vir0\000"
	.section	___ksymtab_gpl+rockit_free_tb_stream_buf,"a"
	.align	2
	.type	__ksymtab_rockit_free_tb_stream_buf, %object
	.size	__ksymtab_rockit_free_tb_stream_buf, 12
__ksymtab_rockit_free_tb_stream_buf:
	.word	rockit_free_tb_stream_buf
	.word	__kstrtab_rockit_free_tb_stream_buf
	.word	__kstrtabns_rockit_free_tb_stream_buf
	.section	___ksymtab_gpl+rockit_get_tb_stream_info,"a"
	.align	2
	.type	__ksymtab_rockit_get_tb_stream_info, %object
	.size	__ksymtab_rockit_get_tb_stream_info, 12
__ksymtab_rockit_get_tb_stream_info:
	.word	rockit_get_tb_stream_info
	.word	__kstrtab_rockit_get_tb_stream_info
	.word	__kstrtabns_rockit_get_tb_stream_info
	.section	__param,"a"
	.align	2
	.type	__param_rk_cam_num, %object
	.size	__param_rk_cam_num, 20
__param_rk_cam_num:
	.word	__param_str_rk_cam_num
	.word	0
	.word	param_ops_uint
	.short	420
	.byte	-1
	.byte	0
	.word	rk_cam_num
	.type	__param_rk_virtual_vblank, %object
	.size	__param_rk_virtual_vblank, 20
__param_rk_virtual_vblank:
	.word	__param_str_rk_virtual_vblank
	.word	0
	.word	param_ops_uint
	.short	420
	.byte	-1
	.byte	0
	.word	rk_virtual_vblank
	.ident	"GCC: (crosstool-NG 1.24.0) 8.3.0"
	.section	.note.GNU-stack,"",%progbits
