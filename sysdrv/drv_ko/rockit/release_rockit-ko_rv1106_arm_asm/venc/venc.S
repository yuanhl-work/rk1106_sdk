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
	.file	"venc.c"
	.text
	.syntax unified
	.syntax unified
	.thumb
	.syntax unified
	.align	1
	.global	vcodec_get_chnl_ctx
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_get_chnl_ctx, %function
vcodec_get_chnl_ctx:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #288]
	bx	lr
	.fnend
	.size	vcodec_get_chnl_ctx, .-vcodec_get_chnl_ctx
	.align	1
	.global	vcodec_get_chnl_id
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_get_chnl_id, %function
vcodec_get_chnl_id:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #56]
	bx	lr
	.fnend
	.size	vcodec_get_chnl_id, .-vcodec_get_chnl_id
	.align	1
	.global	vcodec_get_chnl_type
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_get_chnl_type, %function
vcodec_get_chnl_type:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.fnend
	.size	vcodec_get_chnl_type, .-vcodec_get_chnl_type
	.align	1
	.global	mpi_buf_map
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_map, %function
mpi_buf_map:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #604]
	bx	lr
	.fnend
	.size	mpi_buf_map, .-mpi_buf_map
	.align	1
	.global	mpi_buf_unmap
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_unmap, %function
mpi_buf_unmap:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	mpi_buf_unmap, .-mpi_buf_unmap
	.align	1
	.global	mpi_buf_get_dmabuf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_get_dmabuf, %function
mpi_buf_get_dmabuf:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L7
	ldr	r0, [r0, #448]
.L7:
	bx	lr
	.fnend
	.size	mpi_buf_get_dmabuf, .-mpi_buf_get_dmabuf
	.align	1
	.global	mpi_buffer_pool_get_free_num
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_pool_get_free_num, %function
mpi_buffer_pool_get_free_num:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L12
	ldr	r3, [r0, #12]
	and	r3, r3, #6
	cmp	r3, #2
	beq	.L13
.L12:
	movs	r0, #1
	bx	lr
.L13:
	ldr	r0, [r0, #68]
	bx	lr
	.fnend
	.size	mpi_buffer_pool_get_free_num, .-mpi_buffer_pool_get_free_num
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_compat_ioctl, %function
venc_compat_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.fnend
	.size	venc_compat_ioctl, .-venc_compat_ioctl
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_poll, %function
venc_poll:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r2, r1
	ldr	r3, [r0, #128]
	ldr	r1, [r3]
	cmp	r1, #20
	beq	.L20
.L23:
	movs	r0, #0
.L19:
	pop	{r4, r5, r6, pc}
.L20:
	ldr	r4, [r3, #8]
	ldr	r5, .L33
	cbz	r2, .L22
	ldr	r6, [r2]
	cbz	r6, .L22
	mov	r3, #980
	mla	r3, r3, r4, r5
	add	r1, r3, #37888
	adds	r1, r1, #176
	blx	r6
.L22:
	mov	r3, #980
	mla	r4, r3, r4, r5
	movw	r3, #37156
	ldr	r3, [r4, r3]
	cmp	r3, #0
	beq	.L23
	movs	r0, #65
	b	.L19
.L34:
	.align	2
.L33:
	.word	g_venc_dev
	.fnend
	.size	venc_poll, .-venc_poll
	.align	1
	.global	venc_node_pp_get_md_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_get_md_attr, %function
venc_node_pp_get_md_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r3, [r1, #4]	@ unaligned
	cmp	r3, #36
	beq	.L36
	movw	r3, #2023
	ldr	r2, .L45
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L45+4
	movs	r0, #4
	bl	vlog
.L44:
	mov	r0, #-1
.L35:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L36:
	ldr	r2, [r1]	@ unaligned
	cmp	r2, #7
	ble	.L38
	movs	r3, #8
	movs	r1, #2
	strd	r2, r3, [sp, #4]
	movs	r0, #4
	movw	r3, #2028
	ldr	r2, .L45+8
	str	r3, [sp]
	ldr	r3, .L45+4
	bl	vlog
	b	.L44
.L38:
	ldr	r0, .L45+12
	mov	r4, #980
	movw	r5, #37956
	mla	r4, r4, r2, r0
	ldr	r3, [r4, r5]
	cmp	r3, #0
	ble	.L39
	movw	r3, #37952
	ldr	r3, [r4, r3]
	cmp	r3, #0
	ble	.L39
	str	r3, [r1, #8]	@ unaligned
	ldr	r3, [r4, r5]
	str	r3, [r1, #12]	@ unaligned
.L40:
	mov	r3, #980
	mla	r3, r3, r2, r0
	movw	r2, #37960
	movs	r0, #0
	ldr	r2, [r3, r2]
	str	r2, [r1, #16]	@ unaligned
	movw	r2, #37964
	ldr	r2, [r3, r2]
	str	r2, [r1, #20]	@ unaligned
	movw	r2, #37968
	ldr	r2, [r3, r2]
	str	r2, [r1, #24]	@ unaligned
	movw	r2, #37972
	ldr	r2, [r3, r2]
	str	r2, [r1, #28]	@ unaligned
	movw	r2, #37976
	ldr	r3, [r3, r2]
	str	r3, [r1, #32]	@ unaligned
	b	.L35
.L39:
	mov	r3, #980
	movw	r4, #37260
	mla	r3, r3, r2, r0
	ldr	r4, [r3, r4]
	movs	r3, #0
	cmp	r4, #1
	bne	.L41
	movs	r4, #70
	strb	r4, [r1, #8]
	movs	r4, #3
	strb	r3, [r1, #9]
	strb	r3, [r1, #10]
	strb	r3, [r1, #11]
.L43:
	strb	r4, [r1, #12]
	strb	r3, [r1, #13]
	strb	r3, [r1, #14]
	strb	r3, [r1, #15]
	b	.L40
.L41:
	cmp	r4, #2
	bne	.L42
	movs	r5, #50
	strb	r3, [r1, #9]
	strb	r5, [r1, #8]
	strb	r3, [r1, #10]
	strb	r3, [r1, #11]
	b	.L43
.L42:
	movs	r4, #30
	strb	r3, [r1, #9]
	strb	r4, [r1, #8]
	movs	r4, #1
	strb	r3, [r1, #10]
	strb	r3, [r1, #11]
	b	.L43
.L46:
	.align	2
.L45:
	.word	.LC0
	.word	.LANCHOR0
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_pp_get_md_attr, .-venc_node_pp_get_md_attr
	.align	1
	.global	venc_node_enable_tb
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_enable_tb, %function
venc_node_enable_tb:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	ldr	r2, [r1]
	cmp	r2, #15
	ble	.L48
	movs	r3, #16
	movs	r1, #2
	strd	r2, r3, [sp, #4]
	movs	r0, #4
	movw	r3, #2061
	ldr	r2, .L50
	str	r3, [sp]
	ldr	r3, .L50+4
	bl	vlog
	mov	r0, #-1
.L47:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L48:
	ldr	r3, .L50+8
	movs	r1, #1
	movs	r0, #0
	add	r3, r3, r2
	movw	r2, #44932
	strb	r1, [r3, r2]
	b	.L47
.L51:
	.align	2
.L50:
	.word	.LC1
	.word	.LANCHOR0+25
	.word	g_venc_dev
	.fnend
	.size	venc_node_enable_tb, .-venc_node_enable_tb
	.align	1
	.global	venc_node_tb_bind
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_tb_bind, %function
venc_node_tb_bind:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	ldr	r0, [r1]	@ unaligned
	ldr	r2, [r1, #4]	@ unaligned
	cmp	r0, #15
	bgt	.L53
	cmp	r2, #15
	ble	.L54
.L53:
	movs	r3, #16
	str	r0, [sp, #4]
	strd	r2, r3, [sp, #8]
	movs	r1, #2
	movw	r3, #2076
	ldr	r2, .L56
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L56+4
	bl	vlog
	mov	r0, #-1
.L52:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L54:
	ldr	r3, .L56+8
	movw	r1, #44948
	add	r3, r3, r0
	movs	r0, #0
	strb	r2, [r3, r1]
	b	.L52
.L57:
	.align	2
.L56:
	.word	.LC2
	.word	.LANCHOR0+45
	.word	g_venc_dev
	.fnend
	.size	venc_node_tb_bind, .-venc_node_tb_bind
	.align	1
	.global	venc_node_tb_request
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_tb_request, %function
venc_node_tb_request:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	ldr	r3, [r1]
	cmp	r3, #15
	ble	.L59
	movs	r2, #16
	movs	r1, #2
	strd	r3, r2, [sp, #4]
	movs	r0, #4
	movw	r3, #2090
	ldr	r2, .L61
	str	r3, [sp]
	ldr	r3, .L61+4
	bl	vlog
	mov	r0, #-1
.L58:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L59:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r1, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	add	r3, r3, #11200
	ldr	r2, .L61+8
	adds	r3, r3, #40
	add	r3, r2, r3, lsl #2
	movs	r2, #1
	str	r2, [r3, #4]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r1	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	b	.L58
.L62:
	.align	2
.L61:
	.word	.LC1
	.word	.LANCHOR0+63
	.word	g_venc_dev
	.fnend
	.size	venc_node_tb_request, .-venc_node_tb_request
	.align	1
	.global	mpi_buf_ref
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_ref, %function
mpi_buf_ref:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	.save {r4, r5, r6}
	cbz	r0, .L63
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r1, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r5, .L69
	movs	r2, #0
	movs	r4, #12
.L67:
	mul	r3, r4, r2
	ldr	r6, [r3, r5]
	cmp	r6, r0
	bne	.L65
	ldr	r2, .L69+4
	add	r3, r3, r2
	ldr	r2, [r3, #492]
	adds	r2, r2, #1
	str	r2, [r3, #492]
.L66:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r1	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	pop	{r4, r5, r6}
	b	mpi_obj_ref
.L65:
	adds	r2, r2, #1
	cmp	r2, #512
	bne	.L67
	b	.L66
.L63:
	pop	{r4, r5, r6}
	bx	lr
.L70:
	.align	2
.L69:
	.word	g_venc_dev+71656
	.word	g_venc_dev+71168
	.fnend
	.size	mpi_buf_ref, .-mpi_buf_ref
	.align	1
	.global	mpi_buffer_queue_push
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_queue_push, %function
mpi_buffer_queue_push:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	mpi_queue_push_obj
	pop	{r3, pc}
	.fnend
	.size	mpi_buffer_queue_push, .-mpi_buffer_queue_push
	.align	1
	.global	vcodec_notify
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_notify, %function
vcodec_notify:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r1
	.pad #20
	sub	sp, sp, #20
	cmp	r1, #0
	bne	.L75
	ldr	r5, .L76
	ldr	r3, [r5, #328]
	orrs	r3, r0, r3
	bne	.L73
	ldrd	r6, [r2]
	movw	r3, #998
	ldr	r2, .L76+4
	movs	r1, #5
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L76+8
	strd	r6, [sp, #8]
	bl	vlog
	ldrd	r2, [r5, #344]
	mov	r0, r4
	strd	r2, [sp]
	ldrd	r2, [r5, #336]
	bl	mpp_vcodec_run_task
	mov	r4, r0
	cbnz	r0, .L74
	bl	mcu_get_wrap_status
	cmp	r0, #2
	bne	.L74
	movs	r3, #1
	str	r3, [r5, #328]
.L73:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L74:
	movw	r3, #1002
	strd	r6, [sp, #8]
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L76+8
	movs	r0, #4
	ldr	r2, .L76+12
	movs	r4, #0
	bl	vlog
	b	.L73
.L75:
	mov	r4, #-1
	b	.L73
.L77:
	.align	2
.L76:
	.word	g_venc_dev
	.word	.LC3
	.word	.LANCHOR0+84
	.word	.LC4
	.fnend
	.size	vcodec_notify, .-vcodec_notify
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	get_venc_node, %function
get_venc_node:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r1, #0
	movs	r0, #4
	b	vsys_get_node_from_map
	.fnend
	.size	get_venc_node, .-get_venc_node
	.align	1
	.global	vcodec_set_intra_info
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_set_intra_info, %function
vcodec_set_intra_info:
	.fnstart
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r0, #15
	.pad #20
	sub	sp, sp, #20
	mov	r5, r0
	mov	r8, r2
	mov	r9, r3
	ldrd	r6, [sp, #56]
	ldr	r10, [sp, #64]
	bls	.L80
	movs	r3, #16
	ldr	r2, .L113
	strd	r0, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #926
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L113+4
	bl	vlog
	mov	r0, #-1
.L79:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L80:
	bl	get_venc_node
	cbz	r0, .L82
	ldr	r3, [r0, #116]
	cbz	r3, .L82
	blx	r3
.L82:
	ldr	r4, .L113+8
	ldr	r3, [r4, #220]
	cbz	r3, .L84
	cbz	r5, .L84
	ldr	r3, [r4, #328]
	cbnz	r3, .L84
	addw	r3, r5, #2302
	add	r3, r4, r3, lsl #4
	ldr	fp, [r3, #4]
	cmp	fp, #0
	bne	.L84
	bl	mcu_get_wrap_status
	cmp	r0, #2
	bne	.L84
	mov	r3, #936
	ldr	r2, .L113+12
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L113+4
	movs	r0, #4
	str	r5, [sp, #4]
	bl	vlog
	ldrd	r2, [r4, #344]
	mov	r0, fp
	strd	r2, [sp]
	ldrd	r2, [r4, #336]
	bl	mpp_vcodec_run_task
	cmp	r0, #0
	bne	.L86
	movs	r3, #1
	str	r3, [r4, #328]
.L84:
	cmp	r10, #0
	beq	.L112
	add	r3, r5, #17536
	adds	r3, r3, #122
	ldr	r3, [r4, r3, lsl #2]
	cmp	r3, #9
	beq	.L87
	cmp	r3, #15
	bne	.L88
.L87:
	add	r2, r4, r5, lsl #4
	movw	r1, #36844
	ldr	r3, [r2, r1]
	cmp	r3, #0
	ble	.L88
	subs	r3, r3, #1
	str	r3, [r2, r1]
	movw	r3, #36848
	movs	r1, #0
	str	r1, [r2, r3]
.L88:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	fp, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r2, r4, r5
	movw	r3, #44948
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	movw	r2, #44932
	add	r3, r3, r4
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	cbz	r3, .L89
	add	r10, r5, #11200
	add	r10, r10, #40
	add	r3, r4, r10, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #0
	ble	.L89
	mov	r3, #800
	movs	r2, #0
	mla	r3, r3, r5, r4
	add	r3, r3, #57600
	adds	r3, r3, #232
.L92:
	ldrd	r0, [r3], #8
	cmp	r1, r7
	it	eq
	cmpeq	r0, r6
	beq	.L90
	orrs	r1, r0, r1
	bne	.L91
	movs	r3, #100
	mla	r5, r3, r5, r2
	add	r3, r5, #5600
	add	r5, r5, #7200
	adds	r3, r3, #29
	adds	r5, r5, #29
	add	r3, r4, r3, lsl #3
	add	r5, r4, r5, lsl #3
	strd	r8, [r3]
	strd	r6, [r5]
.L90:
	add	r4, r4, r10, lsl #2
	ldr	r3, [r4, #4]
	subs	r3, r3, #1
	str	r3, [r4, #4]
.L89:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, fp	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
.L112:
	movs	r0, #0
	b	.L79
.L86:
	mov	r3, #940
	str	r5, [sp, #4]
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L113+4
	movs	r0, #4
	ldr	r2, .L113+16
	bl	vlog
	b	.L84
.L91:
	adds	r2, r2, #1
	cmp	r2, #100
	bne	.L92
	movw	r3, #967
	str	r2, [sp, #4]
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L113+4
	movs	r0, #4
	ldr	r2, .L113+20
	bl	vlog
	b	.L90
.L114:
	.align	2
.L113:
	.word	.LC1
	.word	.LANCHOR0+98
	.word	g_venc_dev
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.fnend
	.size	vcodec_set_intra_info, .-vcodec_set_intra_info
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	get_pp_node, %function
get_pp_node:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r1, #0
	movs	r0, #20
	b	vsys_get_node_from_map
	.fnend
	.size	get_pp_node, .-get_pp_node
	.align	1
	.global	vcodec_destory_dev
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_destory_dev, %function
vcodec_destory_dev:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	cbz	r0, .L118
	bl	mpi_dev_unregister
	mov	r0, r4
	bl	kfree
	movs	r0, #0
.L116:
	pop	{r4, pc}
.L118:
	mov	r0, #-1
	b	.L116
	.fnend
	.size	vcodec_destory_dev, .-vcodec_destory_dev
	.align	1
	.global	mpi_buf_alloc
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_alloc, %function
mpi_buf_alloc:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, .L125
	bl	mpi_allocator_find_by_name
	mov	r2, r4
	movs	r1, #1
	bl	mpi_allocator_alloc
	mov	r5, r0
	cbz	r0, .L121
	movs	r1, #0
	bl	mpi_buf_create
	mov	r4, r0
	cbz	r0, .L119
	ldr	r3, .L125+4
	str	r3, [r0, #4]
	mov	r0, r5
	bl	dma_buf_put
.L119:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L121:
	mov	r4, r0
	b	.L119
.L126:
	.align	2
.L125:
	.word	.LC8
	.word	.LC9
	.fnend
	.size	mpi_buf_alloc, .-mpi_buf_alloc
	.align	1
	.global	mpi_buf_unref
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_unref, %function
mpi_buf_unref:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	mov	r4, r0
	cmp	r0, #0
	beq	.L127
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r1, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r5, .L139
	movs	r2, #0
	movs	r0, #12
.L132:
	mul	r3, r0, r2
	ldr	r6, [r3, r5]
	cmp	r6, r4
	bne	.L129
	ldr	r2, .L139+4
	add	r3, r3, r2
	ldr	r2, [r3, #492]
	subs	r2, r2, #1
	str	r2, [r3, #492]
	cbnz	r2, .L130
	ldr	r0, [r3, #496]
	str	r2, [r3, #488]
	mov	r2, #-1
	str	r2, [r3, #496]
.L131:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r1	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	cmp	r0, #0
	blt	.L133
	movs	r2, #0
	mov	r1, r4
	bl	remove_user_from_buf
.L133:
	ldr	r3, [r4, #444]
	cbz	r3, .L134
	ldr	r3, [r4]
	movs	r1, #5
	ldr	r2, .L139+8
	movs	r0, #4
	str	r3, [sp, #4]
	movw	r3, #1116
	str	r3, [sp]
	ldr	r3, .L139+12
	bl	vlog
.L134:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mpi_obj_unref
.L129:
	adds	r2, r2, #1
	cmp	r2, #512
	bne	.L132
.L130:
	mov	r0, #-1
	b	.L131
.L127:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L140:
	.align	2
.L139:
	.word	g_venc_dev+71656
	.word	g_venc_dev+71168
	.word	.LC10
	.word	.LANCHOR0+120
	.fnend
	.size	mpi_buf_unref, .-mpi_buf_unref
	.align	1
	.global	mpi_buffer_queue_create
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_queue_create, %function
mpi_buffer_queue_create:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L142
	movs	r1, #4
	b	mpi_queue_create
.L143:
	.align	2
.L142:
	.word	mpi_obj_unref
	.fnend
	.size	mpi_buffer_queue_create, .-mpi_buffer_queue_create
	.align	1
	.global	mpi_buffer_queue_destroy
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_queue_destroy, %function
mpi_buffer_queue_destroy:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	movs	r1, #0
	bl	mpi_queue_destroy
	movs	r0, #0
	pop	{r3, pc}
	.fnend
	.size	mpi_buffer_queue_destroy, .-mpi_buffer_queue_destroy
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_destroy_ctx, %function
venc_destroy_ctx:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L146
	movs	r1, #0
	bl	mpi_queue_destroy
.L146:
	mov	r0, r4
	bl	kfree
	movs	r0, #0
	pop	{r4, pc}
	.fnend
	.size	venc_destroy_ctx, .-venc_destroy_ctx
	.align	1
	.global	mpi_buffer_pool_create
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_pool_create, %function
mpi_buffer_pool_create:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	mov	r5, r0
	ldr	r0, .L155
	mov	r6, r1
	bl	mpi_allocator_find_by_name
	mov	r4, r0
	cbz	r0, .L150
	ldr	r3, .L155+4
	mov	r2, r5
	movs	r1, #1
	str	r3, [sp]
	mov	r3, r6
	bl	mpi_buf_pool_create
	mov	r4, r0
.L150:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L156:
	.align	2
.L155:
	.word	.LC8
	.word	.LC9
	.fnend
	.size	mpi_buffer_pool_create, .-mpi_buffer_pool_create
	.align	1
	.global	mpi_buffer_pool_destroy
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_pool_destroy, %function
mpi_buffer_pool_destroy:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	mpi_buf_pool_destroy
	.fnend
	.size	mpi_buffer_pool_destroy, .-mpi_buffer_pool_destroy
	.align	1
	.global	mpi_buffer_pool_request_buf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_pool_request_buf, %function
mpi_buffer_pool_request_buf:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	mpi_buf_pool_request_buf
	.fnend
	.size	mpi_buffer_pool_request_buf, .-mpi_buffer_pool_request_buf
	.align	1
	.global	mpi_buffer_queue_pop
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buffer_queue_pop, %function
mpi_buffer_queue_pop:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mpi_queue_pop_obj
	.fnend
	.size	mpi_buffer_queue_pop, .-mpi_buffer_queue_pop
	.align	1
	.global	venc_node_create
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_create, %function
venc_node_create:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #16
	mov	r5, r0
	ldr	r0, .L168
	mov	r4, r1
	bl	mpi_dev_find_by_name
	ldr	r2, [r4, #8]	@ unaligned
	ldr	r5, [r5, #128]
	cmp	r2, #16
	mov	r6, r0
	beq	.L161
	movw	r3, #1503
	ldr	r2, .L168+4
	str	r3, [sp]
	ldr	r3, .L168+8
.L167:
	movs	r1, #2
	movs	r0, #4
	bl	vlog
	b	.L166
.L161:
	ldr	r3, [r4, #4]	@ unaligned
	cmp	r3, #15
	ble	.L163
	strd	r3, r2, [sp, #4]
	movs	r1, #2
	movw	r3, #1507
	ldr	r2, .L168+12
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L168+8
	bl	vlog
.L166:
	mov	r0, #-1
.L160:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L163:
	ldr	r0, .L168+16
	bl	mpi_allocator_find_by_name
	cbnz	r0, .L164
	movw	r3, #1513
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L168+8
	movs	r0, #4
	ldr	r2, .L168+20
	bl	vlog
	b	.L166
.L164:
	mov	r0, r6
	movs	r3, #0
	movs	r2, #1
	ldr	r1, [r4, #4]	@ unaligned
	bl	mpi_dev_create_node_with_params
	mov	r6, r0
	cbnz	r0, .L165
	movw	r3, #1519
	ldr	r2, .L168+24
	str	r3, [sp]
	ldr	r3, .L168+8
	b	.L167
.L165:
	ldr	r3, .L168+28
	movs	r1, #1
	str	r3, [r0, #4]
	bl	mpi_node_enable_auto_streamon
	mov	r3, r6
	ldr	r2, [r4, #4]	@ unaligned
	movs	r0, #4
	ldr	r1, [r4]	@ unaligned
	bl	vsys_add_node_to_map
	ldr	r3, [r4, #4]	@ unaligned
	ldr	r1, [r4, #12]	@ unaligned
	movs	r0, #0
	add	r3, r3, #17536
	ldr	r2, .L168+32
	adds	r3, r3, #122
	str	r1, [r2, r3, lsl #2]
	movs	r3, #4
	str	r3, [r5]
	ldr	r3, [r4]	@ unaligned
	str	r3, [r5, #4]
	ldr	r3, [r4, #4]	@ unaligned
	str	r3, [r5, #8]
	b	.L160
.L169:
	.align	2
.L168:
	.word	.LC11
	.word	.LC12
	.word	.LANCHOR0+134
	.word	.LC1
	.word	.LC8
	.word	.LC13
	.word	.LC14
	.word	.LC9
	.word	g_venc_dev
	.fnend
	.size	venc_node_create, .-venc_node_create
	.align	1
	.global	venc_node_delete
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_delete, %function
venc_node_delete:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #16
	ldr	r5, [r1]
	cmp	r5, #15
	ble	.L171
	movs	r3, #16
	ldr	r2, .L197
	strd	r5, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1541
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L197+4
	bl	vlog
	mov	r0, #-1
.L170:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L171:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r6, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r4, .L197+8
	add	r3, r4, r5, lsl #2
	ldr	r3, [r3, #220]
	cbz	r3, .L173
	ldr	r0, [r4, #352]
	cbz	r0, .L173
	bl	mpi_buf_unref
	movs	r3, #0
	str	r3, [r4, #352]
	str	r3, [r4, #332]
.L173:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r6	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r0, r5
	bl	get_venc_node
	mov	r6, r0
	cbz	r0, .L174
	mov	r2, r5
	movs	r1, #0
	movs	r0, #4
	bl	vsys_remove_node_from_map
	mov	r0, r6
	bl	mpi_node_destroy
.L174:
	add	r8, r4, r5
	movw	r9, #44932
	ldrb	r3, [r8, r9]	@ zero_extendqisi2
	cbz	r3, .L175
	mov	r10, #800
	movw	r3, #44948
	mul	r6, r10, r5
	movs	r2, #255
	strb	r2, [r8, r3]
	add	r3, r5, #11200
	adds	r3, r3, #40
	movs	r7, #0
	add	r0, r6, #44800
	mov	r2, r10
	add	r3, r4, r3, lsl #2
	adds	r0, r0, #232
	mov	r1, r7
	add	r0, r0, r4
	str	r7, [r3, #4]
	bl	memset
	add	r0, r6, #57600
	mov	r2, r10
	adds	r0, r0, #232
	mov	r1, r7
	add	r0, r0, r4
	bl	memset
	strb	r7, [r8, r9]
.L175:
	cbnz	r5, .L176
	ldr	r3, [r4, #220]
	cbz	r3, .L176
	bl	mcu_wrap_end
	str	r5, [r4, #220]
	strd	r5, r5, [r4, #212]
.L176:
	movs	r5, #0
.L177:
	mov	r0, r5
	bl	get_venc_node
	mov	r4, r0
	cbnz	r0, .L179
	adds	r5, r5, #1
	cmp	r5, #16
	bne	.L177
	bl	mpp_vcodec_clear_buf_resource
	mov	r0, r4
	b	.L170
.L179:
	movs	r0, #0
	b	.L170
.L198:
	.align	2
.L197:
	.word	.LC1
	.word	.LANCHOR0+151
	.word	g_venc_dev
	.fnend
	.size	venc_node_delete, .-venc_node_delete
	.align	1
	.global	venc_node_start
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_start, %function
venc_node_start:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	ldr	r3, [r1, #20]	@ unaligned
	.pad #28
	sub	sp, sp, #28
	ldr	r4, [r1]	@ unaligned
	cmp	r3, #36
	beq	.L200
	movw	r2, #1585
	ldr	r1, .L239
	ldr	r0, .L239+4
	bl	printk
.L238:
	mov	r4, #-1
.L199:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L200:
	cmp	r4, #15
	ble	.L202
	movs	r3, #16
	ldr	r2, .L239+8
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1590
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L239
	bl	vlog
	b	.L238
.L202:
	ldr	r3, [r1, #8]	@ unaligned
	movs	r0, #4
	ldr	r6, .L239+12
	ldr	r2, .L239+16
	str	r3, [sp, #12]
	ldr	r3, [r1, #4]	@ unaligned
	movs	r1, #5
	strd	r4, r3, [sp, #4]
	movw	r3, #1593
	str	r3, [sp]
	ldr	r3, .L239
	bl	vlog
	add	r3, r6, r4, lsl #2
	ldr	r3, [r3, #220]
	cbnz	r3, .L203
	ldr	r3, [r5, #4]	@ unaligned
	cbz	r3, .L204
.L203:
	cbnz	r4, .L206
	strd	r4, r4, [r6, #320]
	str	r4, [r6, #332]
.L207:
	ldr	r3, [r5, #4]	@ unaligned
	cbz	r3, .L206
	str	r3, [r6, #220]
	b	.L206
.L204:
	cmp	r4, #0
	beq	.L207
.L206:
	mov	r0, r4
	bl	get_venc_node
	cbz	r0, .L209
	mov	r0, r4
	bl	get_venc_node
	bl	mpi_node_streamon
.L209:
	cbz	r4, .L210
.L212:
	movs	r4, #0
	b	.L199
.L210:
	ldr	r3, .L239+20
	add	r7, r5, #32
.L211:
	ldr	r0, [r5]	@ unaligned
	adds	r5, r5, #8
	ldr	r1, [r5, #-4]	@ unaligned
	cmp	r5, r7
	mov	r2, r3
	stmia	r2!, {r0, r1}
	mov	r3, r2
	bne	.L211
	ldr	r0, [r5]	@ unaligned
	str	r0, [r2]
	ldr	r3, [r6, #220]
	cmp	r3, #0
	beq	.L212
	ldr	r0, .L239+24
	bl	mpi_dev_find_by_name
	mov	r9, r0
	movs	r0, #0
	bl	get_venc_node
	movs	r1, #0
	mov	r7, r0
	mov	r0, r1
	bl	mpi_buf_create
	mov	r5, r0
	cmp	r0, #0
	beq	.L212
	cmp	r9, #0
	beq	.L212
	cmp	r7, #0
	beq	.L212
	ldr	r3, .L239+28
	str	r3, [r0, #4]
	ldr	r3, [r6, #296]
	ldr	r2, [r6, #300]
	ldr	ip, [r6, #308]
	ldr	lr, [r6, #312]
	ldr	r1, [r6, #316]
	str	r3, [r0, #620]
	str	r2, [r0, #624]
	str	r1, [r0, #640]
	movs	r1, #0
	str	ip, [r0, #628]
	str	lr, [r0, #632]
	movs	r0, #0
	strd	r0, [r5, #672]
	movs	r1, #0
	str	r1, [r5, #668]
	movs	r1, #4
	strd	r3, r2, [sp, #4]
	mov	r0, r1
	movw	r3, #682
	strd	ip, lr, [sp, #12]
	str	r3, [sp]
	ldr	r2, .L239+32
	ldr	r3, .L239+36
	bl	vlog
	ldr	r3, [r7, #288]
	ldr	r8, [r3]
	cmp	r8, #0
	bne	.L213
	movw	r3, #685
	ldr	r2, .L239+40
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L239+36
	movs	r0, #4
	bl	vlog
	b	.L199
.L213:
	mov	r0, r8
	bl	mpi_queue_pop_obj
	cbz	r0, .L214
	bl	mpi_buf_unref
.L214:
	mov	r1, r5
	mov	r0, r8
	movs	r3, #1
	str	r3, [r6, #328]
	bl	mpi_queue_push_obj
	cbnz	r0, .L215
	movw	r3, #693
	ldr	r2, .L239+44
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L239+36
	movs	r0, #4
	bl	vlog
	mov	r0, r5
	bl	mpi_obj_unref
.L215:
	ldr	r3, [r9, #80]
	movs	r2, #0
	movs	r1, #7
	mov	r0, r7
	blx	r3
	b	.L199
.L240:
	.align	2
.L239:
	.word	.LANCHOR0+168
	.word	.LC15
	.word	.LC1
	.word	g_venc_dev
	.word	.LC16
	.word	g_venc_dev+284
	.word	.LC11
	.word	.LC9
	.word	.LC17
	.word	.LANCHOR0+184
	.word	.LC18
	.word	.LC19
	.fnend
	.size	venc_node_start, .-venc_node_start
	.align	1
	.global	venc_node_pp_start
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_start, %function
venc_node_pp_start:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {r4, lr}
	.pad #16
	ldr	r4, [r1]
	cmp	r4, #7
	ble	.L242
	movs	r3, #8
	ldr	r2, .L245
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1919
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L245+4
	bl	vlog
	mov	r0, #-1
.L241:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L242:
	mov	r0, r4
	bl	get_pp_node
	cmp	r0, #0
	beq	.L241
	mov	r0, r4
	bl	get_pp_node
	bl	mpi_node_streamon
	movs	r0, #0
	b	.L241
.L246:
	.align	2
.L245:
	.word	.LC1
	.word	.LANCHOR0+199
	.fnend
	.size	venc_node_pp_start, .-venc_node_pp_start
	.align	1
	.global	venc_node_stop
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_stop, %function
venc_node_stop:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {r4, lr}
	.pad #16
	ldr	r4, [r1]
	cmp	r4, #15
	ble	.L248
	movs	r3, #16
	ldr	r2, .L251
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1617
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L251+4
	bl	vlog
	mov	r0, #-1
.L247:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L248:
	mov	r0, r4
	bl	get_venc_node
	cmp	r0, #0
	beq	.L247
	mov	r0, r4
	bl	get_venc_node
	bl	mpi_node_streamoff
	movs	r0, #0
	b	.L247
.L252:
	.align	2
.L251:
	.word	.LC1
	.word	.LANCHOR0+218
	.fnend
	.size	venc_node_stop, .-venc_node_stop
	.align	1
	.global	venc_node_set_vcodec_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_set_vcodec_attr, %function
venc_node_set_vcodec_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r2, [r1, #8]
	cmp	r2, #15
	bls	.L254
	movs	r3, #16
	movs	r1, #2
	strd	r2, r3, [sp, #4]
	movs	r0, #4
	movw	r3, #1705
	ldr	r2, .L258
	str	r3, [sp]
	ldr	r3, .L258+4
	bl	vlog
	mov	r0, #-1
.L253:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L254:
	mov	r3, r1
	ldr	r1, .L258+8
	movs	r0, #60
	add	r5, r3, #56
	mla	r2, r0, r2, r1
.L256:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	adds	r3, r3, #8
	cmp	r3, r5
	mov	r4, r2
	stmia	r4!, {r0, r1}
	mov	r2, r4
	bne	.L256
	ldr	r0, [r3]	@ unaligned
	str	r0, [r4]
	movs	r0, #0
	b	.L253
.L259:
	.align	2
.L258:
	.word	.LC1
	.word	.LANCHOR0+233
	.word	g_venc_dev+70696
	.fnend
	.size	venc_node_set_vcodec_attr, .-venc_node_set_vcodec_attr
	.align	1
	.global	venc_node_get_vcodec_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_get_vcodec_attr, %function
venc_node_get_vcodec_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r3, [r1, #8]
	cmp	r3, #15
	bls	.L261
	movs	r2, #16
	movs	r1, #2
	strd	r3, r2, [sp, #4]
	movs	r0, #4
	movw	r3, #1717
	ldr	r2, .L265
	str	r3, [sp]
	ldr	r3, .L265+4
	bl	vlog
	mov	r0, #-1
.L260:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L261:
	ldr	r2, .L265+8
	movs	r0, #60
	mla	r3, r0, r3, r2
	mov	r2, r1
	add	r5, r3, #56
.L263:
	mov	r4, r3
	adds	r2, r2, #8
	ldmia	r4!, {r0, r1}
	cmp	r4, r5
	str	r0, [r2, #-8]	@ unaligned
	mov	r3, r4
	str	r1, [r2, #-4]	@ unaligned
	bne	.L263
	ldr	r0, [r4]
	str	r0, [r2]	@ unaligned
	movs	r0, #0
	b	.L260
.L266:
	.align	2
.L265:
	.word	.LC1
	.word	.LANCHOR0+259
	.word	g_venc_dev+70696
	.fnend
	.size	venc_node_get_vcodec_attr, .-venc_node_get_vcodec_attr
	.align	1
	.global	venc_node_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_send_frame, %function
venc_node_send_frame:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	.pad #24
	sub	sp, sp, #24
	ldr	r0, .L281
	mov	r4, r1
	bl	mpi_dev_find_by_name
	ldr	r3, [r4, #8]	@ unaligned
	cmp	r3, #92
	mov	r8, r0
	beq	.L268
	movw	r3, #1635
	ldr	r2, .L281+4
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L281+8
	movs	r0, #4
	bl	vlog
.L280:
	mov	r0, #-1
.L267:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L268:
	ldr	r6, [r4]	@ unaligned
	cmp	r6, #15
	ble	.L270
	movs	r3, #16
	ldr	r2, .L281+12
	strd	r6, r3, [sp, #4]
	movs	r1, #2
	mov	r3, #1640
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L281+8
	bl	vlog
	b	.L280
.L270:
	mov	r0, r6
	bl	get_venc_node
	mov	r7, r0
	cbnz	r0, .L271
.L272:
	ldr	r3, [r4, #4]	@ unaligned
	movs	r1, #2
	strd	r6, r7, [sp, #4]
	movs	r0, #4
	ldr	r2, .L281+16
	strd	r8, r3, [sp, #12]
	movw	r3, #1659
	str	r3, [sp]
	ldr	r3, .L281+8
	bl	vlog
	b	.L280
.L271:
	ldr	r0, [r4, #4]	@ unaligned
	cmp	r8, #0
	beq	.L272
	cmp	r0, #0
	blt	.L272
	bl	get_mpi_buf
	mov	r5, r0
	cmp	r0, #0
	beq	.L272
	movs	r2, #80
	add	r1, r4, #12
	add	r0, r0, #616
	bl	memcpy
	movs	r3, #4
	str	r3, [r5, #584]
	movs	r2, #0
	ldr	r3, [r4, #84]	@ unaligned
	mov	r1, r5
	mov	r0, r7
	cmp	r3, #0
	itt	lt
	movlt	r3, #12
	strlt	r3, [r5, #584]
	bl	mpi_node_buffer_in
	cmp	r0, #0
	beq	.L267
	b	.L272
.L282:
	.align	2
.L281:
	.word	.LC11
	.word	.LC20
	.word	.LANCHOR0+285
	.word	.LC1
	.word	.LC21
	.fnend
	.size	venc_node_send_frame, .-venc_node_send_frame
	.align	1
	.global	venc_node_pp_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_send_frame, %function
venc_node_pp_send_frame:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	.pad #24
	sub	sp, sp, #24
	ldr	r0, .L298
	mov	r4, r1
	bl	mpi_dev_find_by_name
	ldr	r3, [r4, #8]	@ unaligned
	cmp	r3, #92
	mov	r8, r0
	beq	.L284
	mov	r3, #1936
	ldr	r2, .L298+4
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L298+8
	movs	r0, #4
	bl	vlog
.L297:
	mov	r0, #-1
	b	.L283
.L284:
	ldr	r5, [r4]	@ unaligned
	cmp	r5, #7
	ble	.L286
	movs	r3, #8
	ldr	r2, .L298+12
	strd	r5, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1941
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L298+8
	bl	vlog
	b	.L297
.L286:
	mov	r0, r5
	bl	get_pp_node
	mov	r6, r0
	cbz	r0, .L287
	ldr	r0, [r4, #4]	@ unaligned
	cmp	r8, #0
	beq	.L287
	cmp	r0, #0
	blt	.L287
	bl	get_mpi_buf
	mov	r7, r0
	cbz	r0, .L287
	movs	r2, #80
	add	r1, r4, #12
	add	r0, r0, #616
	bl	memcpy
	movs	r2, #1
	mov	r1, r7
	mov	r0, r6
	bl	mpi_node_buffer_in
	movs	r0, #0
.L283:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L287:
	ldr	r3, [r4, #4]	@ unaligned
	movs	r1, #2
	strd	r5, r6, [sp, #4]
	movs	r0, #4
	ldr	r2, .L298+16
	strd	r8, r3, [sp, #12]
	movw	r3, #1957
	str	r3, [sp]
	ldr	r3, .L298+8
	bl	vlog
	b	.L297
.L299:
	.align	2
.L298:
	.word	.LC9
	.word	.LC20
	.word	.LANCHOR0+306
	.word	.LC1
	.word	.LC22
	.fnend
	.size	venc_node_pp_send_frame, .-venc_node_pp_send_frame
	.align	1
	.global	venc_node_pp_create
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_create, %function
venc_node_pp_create:
	.fnstart
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	ldr	r3, [r1, #8]	@ unaligned
	.pad #84
	sub	sp, sp, #84
	ldr	r9, [r0, #128]
	cmp	r3, #60
	ldr	r5, [r1, #4]	@ unaligned
	beq	.L301
	movw	r3, #1806
	ldr	r2, .L325
	str	r3, [sp]
	ldr	r3, .L325+4
.L322:
	movs	r1, #2
	movs	r0, #4
	bl	vlog
	b	.L323
.L301:
	cmp	r5, #7
	ble	.L303
	movs	r3, #8
	ldr	r2, .L325+8
	strd	r5, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1810
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L325+4
	bl	vlog
.L323:
	mov	r10, #-1
.L300:
	mov	r0, r10
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L303:
	mov	r0, r5
	bl	get_pp_node
	mov	r4, r0
	cbz	r0, .L304
	ldr	r3, [r6, #4]	@ unaligned
	movs	r1, #2
	ldr	r2, .L325+12
	movs	r0, #4
	str	r3, [sp, #4]
	movw	r3, #1814
	str	r3, [sp]
	ldr	r3, .L325+4
	bl	vlog
	b	.L323
.L304:
	mov	r8, #980
	ldr	r7, .L325+16
	mul	r8, r8, r5
	ldr	r2, .L325+20
	ldr	r1, .L325+24
	add	r0, r8, #37888
	add	r10, r8, #37120
	adds	r0, r0, #176
	add	r5, r7, r8
	add	r0, r0, r7
	add	r10, r10, #144
	bl	__init_waitqueue_head
	ldr	r3, [r6, #16]	@ unaligned
	movw	r2, #37160
	add	r10, r10, r7
	sbfx	r3, r3, #1, #29
	add	fp, r5, r2
	adds	r3, r3, #3
	asrs	r3, r3, #2
	lsls	r3, r3, #6
	str	r3, [r5, r2]
.L307:
	ldr	r0, [fp]
	bl	mpi_buf_alloc
	str	r0, [r10], #4
	cbnz	r0, .L305
	movw	r3, #1827
.L324:
	str	r3, [sp]
	ldr	r2, .L325+28
	ldr	r3, .L325+4
	b	.L322
.L305:
	ldr	r0, [r0, #604]
	cbnz	r0, .L306
	movw	r3, #1831
	b	.L324
.L306:
	ldr	r2, [fp]
	movs	r1, #0
	adds	r4, r4, #1
	bl	memset
	cmp	r4, #5
	bne	.L307
	ldr	r3, [r6, #20]	@ unaligned
	cbz	r3, .L308
	ldr	r4, [r6, #12]	@ unaligned
	sbfx	r4, r4, #1, #29
	adds	r4, r4, #3
	asrs	r4, r4, #2
	adds	r4, r4, #7
	asrs	r3, r4, #3
	ldr	r4, [r6, #16]	@ unaligned
	sbfx	r4, r4, #1, #29
	adds	r4, r4, #15
	asrs	r4, r4, #4
	muls	r4, r3, r4
	lsls	r4, r4, #6
	mov	r0, r4
	bl	mpi_buf_alloc
	movw	r3, #37808
	str	r0, [r5, r3]
	cbnz	r0, .L309
.L310:
	movw	r3, #1843
	b	.L324
.L309:
	mov	r0, r4
	bl	mpi_buf_alloc
	movw	r3, #37816
	str	r0, [r5, r3]
	cmp	r0, #0
	beq	.L310
.L308:
	ldr	r3, [r6, #12]	@ unaligned
	add	r1, sp, #20
	ldr	r0, [r6, #4]	@ unaligned
	movs	r4, #1
	str	r4, [sp, #44]
	str	r3, [sp, #20]
	ldr	r3, [r6, #16]	@ unaligned
	str	r3, [sp, #24]
	ldr	r3, [r6, #28]	@ unaligned
	str	r3, [sp, #36]
	ldr	r3, [r6, #32]	@ unaligned
	str	r3, [sp, #40]
	ldr	r3, [r6, #20]	@ unaligned
	str	r3, [sp, #28]
	ldr	r3, [r6, #24]	@ unaligned
	str	r3, [sp, #32]
	bl	vepu_pp_create_chn
	mov	r10, r0
	cbz	r0, .L311
	movw	r3, #1858
	b	.L324
.L311:
	mov	r3, r0
	mov	r2, r4
	ldr	r1, [r6, #4]	@ unaligned
	ldr	r0, .L325+32
	bl	mpi_dev_create_node_with_params
	mov	ip, r0
	cbnz	r0, .L312
	mov	r3, #1864
	ldr	r2, .L325+36
	str	r3, [sp]
	ldr	r3, .L325+4
	b	.L322
.L312:
	add	r4, sp, #20
	ldr	r5, .L325+40
	ldmia	r4!, {r0, r1, r2, r3}
	add	r5, r5, r8
	add	r8, r8, #37120
	add	r8, r8, #84
	add	r8, r8, r7
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	mov	r3, r6
	ldm	r4, {r0, r1, r2}
	add	r4, r6, #56
	stm	r5, {r0, r1, r2}
.L313:
	adds	r3, r3, #8
	ldr	r0, [r3, #-8]	@ unaligned
	mov	r2, r8
	ldr	r1, [r3, #-4]	@ unaligned
	cmp	r3, r4
	stmia	r2!, {r0, r1}
	mov	r8, r2
	bne	.L313
	ldr	r0, [r3]	@ unaligned
	mov	r3, ip
	str	r0, [r2]
	movs	r0, #20
	ldr	r2, [r6, #4]	@ unaligned
	ldr	r1, [r6]	@ unaligned
	bl	vsys_add_node_to_map
	movs	r3, #20
	str	r3, [r9]
	ldr	r3, [r6]	@ unaligned
	str	r3, [r9, #4]
	ldr	r3, [r6, #4]	@ unaligned
	str	r3, [r9, #8]
	b	.L300
.L326:
	.align	2
.L325:
	.word	.LC23
	.word	.LANCHOR0+330
	.word	.LC1
	.word	.LC24
	.word	g_venc_dev
	.word	.LANCHOR1
	.word	.LC25
	.word	.LC26
	.word	g_venc_dev+4
	.word	.LC27
	.word	g_venc_dev+37092
	.fnend
	.size	venc_node_pp_create, .-venc_node_pp_create
	.align	1
	.global	venc_node_pp_delete
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_delete, %function
venc_node_pp_delete:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r6, [r1]
	cmp	r6, #7
	ble	.L328
	movs	r3, #8
	ldr	r2, .L348
	strd	r6, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1887
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L348+4
	bl	vlog
	mov	r0, #-1
.L327:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L328:
	mov	r0, #980
	ldr	r7, .L348+8
	mul	r5, r0, r6
	mov	r8, #0
	mov	r9, r8
	add	r4, r5, #37120
	adds	r4, r4, #144
	add	r4, r4, r7
.L331:
	ldr	r0, [r4], #4
	cbz	r0, .L330
	bl	mpi_obj_unref
	str	r9, [r4, #-4]
.L330:
	add	r8, r8, #1
	cmp	r8, #5
	bne	.L331
	mov	r4, #980
	movw	r8, #37808
	mla	r4, r4, r6, r7
	ldr	r0, [r4, r8]
	cbz	r0, .L332
	bl	mpi_obj_unref
	movs	r3, #0
	str	r3, [r4, r8]
.L332:
	mov	r4, #980
	movw	r8, #37816
	mla	r4, r4, r6, r7
	ldr	r0, [r4, r8]
	cbz	r0, .L333
	bl	mpi_obj_unref
	movs	r3, #0
	str	r3, [r4, r8]
.L333:
	mov	r0, r6
	bl	vepu_pp_destroy_chn
	mov	r0, r6
	bl	get_pp_node
	mov	r4, r0
	cbz	r0, .L334
	mov	r2, r6
	movs	r1, #0
	movs	r0, #20
	bl	vsys_remove_node_from_map
	mov	r0, r4
	bl	mpi_node_destroy
.L334:
	add	r0, r5, #37888
	movs	r2, #36
	adds	r0, r0, #56
	movs	r1, #0
	add	r0, r0, r7
	bl	memset
	movs	r0, #0
	b	.L327
.L349:
	.align	2
.L348:
	.word	.LC1
	.word	.LANCHOR0+350
	.word	g_venc_dev
	.fnend
	.size	venc_node_pp_delete, .-venc_node_pp_delete
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_release, %function
venc_release:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	ldr	r4, .L386
	ldr	r0, .L386+4
	bl	mpi_obj_unref
	ldr	r3, [r4, #20]
	cmp	r3, #1
	bne	.L351
	ldr	r2, [r4, #4]
	ldr	r1, .L386+8
	ldr	r0, .L386+12
	bl	printk
	ldr	r3, [r4, #220]
	cbz	r3, .L352
	bl	mcu_wrap_end
	movs	r3, #0
	str	r3, [r4, #220]
.L352:
	ldr	r4, .L386+16
	movs	r5, #0
	mov	r9, r5
.L358:
	mov	r7, r4
	movs	r6, #5
.L354:
	ldr	r0, [r7], #4
	cbz	r0, .L353
	bl	mpi_obj_unref
	str	r9, [r7, #-4]
.L353:
	subs	r6, r6, #1
	bne	.L354
	ldr	r0, [r4, #544]
	cbz	r0, .L355
	bl	mpi_obj_unref
	str	r6, [r4, #544]
.L355:
	ldr	r0, [r4, #552]
	cbz	r0, .L356
	bl	mpi_obj_unref
	str	r9, [r4, #552]
.L356:
	mov	r0, r5
	bl	get_pp_node
	mov	r6, r0
	cbz	r0, .L357
	mov	r0, r5
	bl	vepu_pp_destroy_chn
	mov	r2, r5
	movs	r1, #0
	movs	r0, #20
	bl	vsys_remove_node_from_map
	mov	r0, r6
	bl	mpi_node_destroy
.L357:
	adds	r5, r5, #1
	add	r4, r4, #980
	cmp	r5, #8
	bne	.L358
	movs	r4, #0
.L359:
	mov	r0, r4
	bl	get_venc_node
	mov	r5, r0
	cbz	r0, .L360
	mov	r2, r4
	movs	r1, #0
	movs	r0, #4
	bl	vsys_remove_node_from_map
	mov	r0, r5
	bl	mpi_node_destroy
.L360:
	adds	r4, r4, #1
	cmp	r4, #16
	bne	.L359
	mov	r2, #36096
	movs	r1, #0
	ldr	r0, .L386+20
	bl	memset
	mov	r2, #384
	movs	r1, #0
	ldr	r0, .L386+24
	bl	memset
	mov	r2, #256
	movs	r1, #0
	ldr	r0, .L386+28
	bl	memset
	mov	r2, #7840
	movs	r1, #0
	ldr	r0, .L386+32
	bl	memset
	mov	r2, r4
	mov	r1, #-1
	ldr	r0, .L386+36
	bl	memset
	movs	r2, #64
	movs	r1, #0
	ldr	r0, .L386+40
	bl	memset
	mov	r2, #12800
	movs	r1, #0
	ldr	r0, .L386+44
	bl	memset
	mov	r2, #12800
	movs	r1, #0
	ldr	r0, .L386+48
	bl	memset
	mov	r2, r4
	movs	r1, #0
	ldr	r0, .L386+52
	bl	memset
	bl	mpp_vcodec_clear_buf_resource
.L351:
	ldr	r0, [r8, #128]
	cbz	r0, .L361
	bl	kvfree
.L361:
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L387:
	.align	2
.L386:
	.word	g_venc_dev
	.word	g_venc_dev+4
	.word	.LANCHOR0+370
	.word	.LC28
	.word	g_venc_dev+37264
	.word	g_venc_dev+356
	.word	g_venc_dev+36452
	.word	g_venc_dev+36836
	.word	g_venc_dev+37092
	.word	g_venc_dev+44948
	.word	g_venc_dev+44964
	.word	g_venc_dev+45032
	.word	g_venc_dev+57832
	.word	g_venc_dev+44932
	.fnend
	.size	venc_release, .-venc_release
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_ioctl, %function
venc_ioctl:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r2
	ldr	r2, .L392
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	uxtb	r4, r1
	ldr	r6, [r2, #164]
	ldr	r5, [r6, #192]
	cmp	r5, r4
	bhi	.L389
	movw	r3, #2143
	str	r4, [sp, #4]
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L392+4
	movs	r0, #4
	ldr	r2, .L392+8
	bl	vlog
.L390:
	movw	r3, #2159
	ldr	r2, .L392+12
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L392+4
	movs	r0, #4
	bl	vlog
	mvn	r0, #21
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L389:
	.syntax unified
@ 87 "./arch/arm/include/asm/barrier.h" 1
	cmp	r4, r5
	sbc	r5, r4, r4
.inst.w 0xf3af8014
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r2, [r6, #188]
	ands	r4, r4, r5
	movs	r5, #20
	mla	r4, r5, r4, r2
	cbnz	r4, .L391
	movw	r3, #2150
	ldr	r2, .L392+16
	str	r3, [sp]
	movs	r1, #5
	ldr	r3, .L392+4
	movs	r0, #4
	bl	vlog
	b	.L390
.L391:
	mov	r2, r1
	mov	r1, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mpi_ioctl_kernel
.L393:
	.align	2
.L392:
	.word	g_venc_dev
	.word	.LANCHOR0+383
	.word	.LC29
	.word	.LC31
	.word	.LC30
	.fnend
	.size	venc_ioctl, .-venc_ioctl
	.global	__aeabi_uidivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_handle_message, %function
venc_handle_message:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	ldr	r3, [r0, #8]
	.pad #28
	sub	sp, sp, #28
	mov	r7, r1
	mov	r6, r2
	cmp	r3, #1
	beq	.L405
.L413:
	movs	r5, #0
.L394:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L405:
	movs	r5, #0
.L395:
	mov	r0, r5
	bl	get_pp_node
	cmp	r4, r0
	beq	.L397
	adds	r5, r5, #1
	cmp	r5, #16
	bne	.L395
	mov	r5, #-1
.L398:
	movw	r3, #825
	str	r5, [sp, #4]
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L414
	movs	r0, #4
	ldr	r2, .L414+4
	bl	vlog
	b	.L413
.L397:
	cmp	r5, #7
	bgt	.L398
	cmp	r7, #1
	bne	.L413
	cmp	r6, #0
	beq	.L413
	ldr	r3, .L414+8
	mov	r2, #980
	mla	r5, r2, r5, r3
	movw	r3, #37244
	ldr	r1, [r5, r3]
	cmp	r1, #1
	ble	.L401
	ldr	r0, [r6, #668]
	bl	__aeabi_uidivmod
	cbz	r1, .L401
	movs	r2, #0
	mov	r1, r6
	ldr	r0, [r4, #76]
	bl	remove_user_from_buf
	b	.L413
.L401:
	ldr	r3, [r4, #288]
	movs	r1, #5
	ldr	r2, .L414+12
	movs	r0, #4
	ldr	r10, .L414
	movs	r5, #0
	ldr	r7, [r3]
	movw	r9, #862
	ldr	fp, .L414+20
	ldr	r3, [r7, #16]
	str	r3, [sp, #16]
	ldr	r3, [r6]
	str	r3, [sp, #12]
	ldr	r3, [r4]
	str	r3, [sp, #8]
	ldr	r3, [r4, #44]
	ldr	r3, [r3, #44]
	str	r3, [sp, #4]
	movw	r3, #849
	str	r3, [sp]
	ldr	r3, .L414
	bl	vlog
	mov	r0, r6
	bl	mpi_obj_ref
.L402:
	mov	r1, r6
	mov	r0, r7
	bl	mpi_queue_push_obj
	mov	r8, r0
	cbz	r0, .L404
	ldr	r0, .L414+16
	bl	up
	b	.L394
.L404:
	mov	r0, r7
	bl	mpi_queue_pop_obj
	mov	r5, r0
	cbnz	r0, .L403
	mov	r0, r6
	bl	mpi_obj_unref
	mov	r2, r5
	mov	r1, r6
	ldr	r0, [r4, #76]
	bl	remove_user_from_buf
	mov	r5, #-1
	b	.L394
.L403:
	ldr	r3, [r0]
	mov	r2, fp
	movs	r1, #5
	movs	r0, #4
	str	r3, [sp, #12]
	ldr	r3, [r4]
	str	r3, [sp, #8]
	ldr	r3, [r4, #44]
	ldr	r3, [r3, #44]
	strd	r9, r3, [sp]
	mov	r3, r10
	bl	vlog
	mov	r0, r5
	bl	mpi_obj_unref
	mov	r1, r5
	mov	r2, r8
	ldr	r0, [r4, #76]
	bl	remove_user_from_buf
	mov	r5, #-1
	b	.L402
.L415:
	.align	2
.L414:
	.word	.LANCHOR0+394
	.word	.LC32
	.word	g_venc_dev
	.word	.LC33
	.word	g_venc_dev+196
	.word	.LC34
	.fnend
	.size	venc_handle_message, .-venc_handle_message
	.align	1
	.global	vcodec_notify_drop_frm
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_notify_drop_frm, %function
vcodec_notify_drop_frm:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #15
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	bls	.L417
	movs	r3, #16
	ldr	r2, .L425
	strd	r0, r3, [sp, #4]
	movs	r1, #2
	mov	r3, #980
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L425+4
	bl	vlog
	mov	r0, #-1
.L416:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L417:
	ldr	r3, .L425+8
	add	r2, r0, #17536
	adds	r2, r2, #122
	ldr	r2, [r3, r2, lsl #2]
	cmp	r2, #9
	beq	.L419
	cmp	r2, #15
	bne	.L420
.L419:
	add	r3, r3, r0, lsl #4
	movw	r2, #36844
	movs	r0, #0
	ldr	r2, [r3, r2]
	cmp	r2, #0
	ble	.L416
	movw	r2, #36848
	str	r0, [r3, r2]
	b	.L416
.L420:
	movs	r0, #0
	b	.L416
.L426:
	.align	2
.L425:
	.word	.LC1
	.word	.LANCHOR0+422
	.word	g_venc_dev
	.fnend
	.size	vcodec_notify_drop_frm, .-vcodec_notify_drop_frm
	.align	1
	.global	venc_node_set_combo
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_set_combo, %function
venc_node_set_combo:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	ldr	r3, [r1, #8]	@ unaligned
	cmp	r3, #12
	beq	.L428
	movw	r3, #1729
	ldr	r2, .L432
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L432+4
	movs	r0, #4
	bl	vlog
.L431:
	mov	r0, #-1
.L427:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L428:
	ldr	r3, [r1]	@ unaligned
	cmp	r3, #15
	ble	.L430
	movs	r2, #16
	movs	r1, #2
	strd	r3, r2, [sp, #4]
	movs	r0, #4
	movw	r3, #1734
	ldr	r2, .L432+8
	str	r3, [sp]
	ldr	r3, .L432+4
	bl	vlog
	b	.L431
.L430:
	ldr	r2, .L432+12
	addw	r3, r3, #2302
	movs	r0, #0
	add	r3, r2, r3, lsl #4
	movs	r2, #1
	str	r2, [r3, #4]
	ldr	r2, [r1, #4]	@ unaligned
	str	r2, [r3, #8]
	b	.L427
.L433:
	.align	2
.L432:
	.word	.LC35
	.word	.LANCHOR0+445
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_set_combo, .-venc_node_set_combo
	.align	1
	.global	venc_node_set_snap
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_set_snap, %function
venc_node_set_snap:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r3, [r1, #8]	@ unaligned
	cmp	r3, #12
	beq	.L435
	movw	r3, #1750
	ldr	r2, .L440
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L440+4
	movs	r0, #4
	bl	vlog
.L439:
	mov	r0, #-1
.L434:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L435:
	ldr	r3, [r1]	@ unaligned
	cmp	r3, #15
	ble	.L437
	movs	r2, #16
	movs	r1, #2
	strd	r3, r2, [sp, #4]
	movs	r0, #4
	movw	r3, #1755
	ldr	r2, .L440+8
	str	r3, [sp]
	ldr	r3, .L440+4
	bl	vlog
	b	.L439
.L437:
	ldr	r2, .L440+12
	movw	r0, #36844
	ldr	r5, [r1, #4]	@ unaligned
	add	r4, r2, r3, lsl #4
	str	r5, [r4, r0]
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r0, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r1, [r1, #4]	@ unaligned
	cmp	r1, #0
	itttt	gt
	addgt	r3, r3, #11200
	addgt	r3, r3, #40
	addgt	r3, r2, r3, lsl #2
	strgt	r1, [r3, #4]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r0	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	b	.L434
.L441:
	.align	2
.L440:
	.word	.LC36
	.word	.LANCHOR0+465
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_set_snap, .-venc_node_set_snap
	.align	1
	.global	venc_node_set_framerate
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_set_framerate, %function
venc_node_set_framerate:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {r4, lr}
	.pad #16
	ldr	r3, [r1, #4]	@ unaligned
	cmp	r3, #16
	beq	.L443
	movw	r3, #1774
	ldr	r2, .L448
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L448+4
	movs	r0, #4
	bl	vlog
.L447:
	mov	r4, #-1
.L442:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L443:
	ldr	r4, [r1]	@ unaligned
	cmp	r4, #15
	ble	.L445
	strd	r4, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1779
	ldr	r2, .L448+8
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L448+4
	bl	vlog
	b	.L447
.L445:
	cbnz	r4, .L446
	ldr	r3, [r1, #8]	@ unaligned
	ldr	r0, .L448+12
	str	r3, [r0, #212]
	ldr	r2, [r1, #12]	@ unaligned
	movs	r1, #4
	str	r2, [r0, #216]
	mov	r0, r1
	strd	r3, r2, [sp, #4]
	movw	r3, #1785
	ldr	r2, .L448+16
	str	r3, [sp]
	ldr	r3, .L448+4
	bl	vlog
	b	.L442
.L446:
	movs	r4, #0
	b	.L442
.L449:
	.align	2
.L448:
	.word	.LC37
	.word	.LANCHOR0+484
	.word	.LC1
	.word	g_venc_dev
	.word	.LC38
	.fnend
	.size	venc_node_set_framerate, .-venc_node_set_framerate
	.align	1
	.global	venc_node_check
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_check, %function
venc_node_check:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.save {lr}
	.pad #20
	ldr	r3, [r1, #8]	@ unaligned
	cmp	r3, #16
	beq	.L451
	movw	r3, #1479
	ldr	r2, .L455
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L455+4
	movs	r0, #4
	bl	vlog
.L454:
	mov	r0, #-1
.L450:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L451:
	ldr	r0, [r1, #4]	@ unaligned
	cmp	r0, #15
	ble	.L453
	strd	r0, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1483
	ldr	r2, .L455+8
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L455+4
	bl	vlog
	b	.L454
.L453:
	bl	get_venc_node
	clz	r0, r0
	lsrs	r0, r0, #5
	rsbs	r0, r0, #0
	b	.L450
.L456:
	.align	2
.L455:
	.word	.LC12
	.word	.LANCHOR0+508
	.word	.LC1
	.fnend
	.size	venc_node_check, .-venc_node_check
	.align	1
	.global	mpi_buf_get_paddr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_get_paddr, %function
mpi_buf_get_paddr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	cbz	r0, .L459
	ldr	r0, [r0, #608]
	cmp	r0, #0
	bgt	.L457
	ldr	r0, [r4, #448]
	bl	get_dma_buf_phy_addr
	str	r0, [r4, #608]
.L457:
	pop	{r4, pc}
.L459:
	mov	r0, #-1
	b	.L457
	.fnend
	.size	mpi_buf_get_paddr, .-mpi_buf_get_paddr
	.align	1
	.global	venc_get_version
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_get_version, %function
venc_get_version:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L465
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	mov	r4, r1
	ldr	r6, [r3, #164]
	ldr	r3, [r1, #32]	@ unaligned
	cmp	r3, #76
	beq	.L461
	movw	r3, #1458
	ldr	r2, .L465+4
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L465+8
	movs	r0, #4
	bl	vlog
	mov	r0, #-1
.L460:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L461:
	movs	r5, #0
	movs	r3, #1
	strb	r5, [r1, #1]
	strb	r3, [r1]
	strb	r5, [r1, #2]
	strb	r5, [r1, #3]
	strb	r5, [r1, #4]
	strb	r5, [r1, #5]
	strb	r5, [r1, #6]
	strb	r5, [r1, #7]
	strb	r5, [r1, #8]
	strb	r5, [r1, #9]
	strb	r5, [r1, #10]
	strb	r5, [r1, #11]
	strb	r5, [r1, #36]
	strb	r5, [r1, #37]
	strb	r5, [r1, #38]
	strb	r5, [r1, #39]
	strb	r5, [r1, #56]
	strb	r5, [r1, #57]
	strb	r5, [r1, #58]
	strb	r5, [r1, #59]
	ldr	r0, [r6]
	bl	strlen
	cmp	r0, #16
	ite	ls
	strls	r0, [r4, #12]	@ unaligned
	strbhi	r5, [r4, #13]
	add	r0, r4, #16
	itttt	hi
	strbhi	r5, [r4, #14]
	movhi	r3, #16
	strbhi	r5, [r4, #15]
	strbhi	r3, [r4, #12]
	ldr	r2, [r4, #12]	@ unaligned
	ldr	r1, [r6]
	bl	strncpy
	movs	r0, #0
	b	.L460
.L466:
	.align	2
.L465:
	.word	g_venc_dev
	.word	.LC39
	.word	.LANCHOR0+524
	.fnend
	.size	venc_get_version, .-venc_get_version
	.align	1
	.global	venc_node_set_crop
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_set_crop, %function
venc_node_set_crop:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r0, [r1, #12]	@ unaligned
	cmp	r0, #24
	beq	.L468
	movw	r3, #1669
	ldr	r2, .L474
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L474+4
	movs	r0, #4
	bl	vlog
.L473:
	mov	r0, #-1
.L467:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L468:
	ldr	r2, [r1]	@ unaligned
	cmp	r2, #15
	ble	.L470
	movs	r3, #16
	movs	r1, #2
	strd	r2, r3, [sp, #4]
	movs	r0, #4
	movw	r3, #1674
	ldr	r2, .L474+8
	str	r3, [sp]
	ldr	r3, .L474+4
	bl	vlog
	b	.L473
.L470:
	movw	r3, #36452
	add	r5, r1, #24
	mla	r0, r0, r2, r3
	ldr	r2, .L474+12
	mov	r3, r1
	add	r2, r2, r0
.L471:
	ldr	r0, [r3]	@ unaligned
	adds	r3, r3, #8
	ldr	r1, [r3, #-4]	@ unaligned
	cmp	r3, r5
	mov	r4, r2
	stmia	r4!, {r0, r1}
	mov	r2, r4
	bne	.L471
	movs	r0, #0
	b	.L467
.L475:
	.align	2
.L474:
	.word	.LC40
	.word	.LANCHOR0+541
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_set_crop, .-venc_node_set_crop
	.align	1
	.global	venc_node_get_crop
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_get_crop, %function
venc_node_get_crop:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r2, [r1, #12]	@ unaligned
	cmp	r2, #24
	beq	.L477
	movw	r3, #1687
	ldr	r2, .L483
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L483+4
	movs	r0, #4
	bl	vlog
.L482:
	mov	r0, #-1
.L476:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L477:
	ldr	r3, [r1]	@ unaligned
	cmp	r3, #15
	ble	.L479
	movs	r2, #16
	movs	r1, #2
	strd	r3, r2, [sp, #4]
	movs	r0, #4
	movw	r3, #1692
	ldr	r2, .L483+8
	str	r3, [sp]
	ldr	r3, .L483+4
	bl	vlog
	b	.L482
.L479:
	movw	r0, #36452
	mla	r3, r2, r3, r0
	ldr	r2, .L483+12
	add	r3, r3, r2
	mov	r2, r1
	add	r5, r3, #24
.L480:
	mov	r4, r3
	adds	r2, r2, #8
	ldmia	r4!, {r0, r1}
	cmp	r4, r5
	str	r0, [r2, #-8]	@ unaligned
	mov	r3, r4
	str	r1, [r2, #-4]	@ unaligned
	bne	.L480
	movs	r0, #0
	b	.L476
.L484:
	.align	2
.L483:
	.word	.LC40
	.word	.LANCHOR0+560
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_get_crop, .-venc_node_get_crop
	.align	1
	.global	venc_node_pp_set_md_attr
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_set_md_attr, %function
venc_node_pp_set_md_attr:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #20
	sub	sp, sp, #20
	ldr	r3, [r1, #4]	@ unaligned
	cmp	r3, #36
	beq	.L486
	movw	r3, #2003
	ldr	r2, .L492
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L492+4
	movs	r0, #4
	bl	vlog
.L491:
	mov	r0, #-1
.L485:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L486:
	ldr	r2, [r1]	@ unaligned
	cmp	r2, #7
	ble	.L488
	movs	r3, #8
	movs	r1, #2
	strd	r2, r3, [sp, #4]
	movs	r0, #4
	mov	r3, #2008
	ldr	r2, .L492+8
	str	r3, [sp]
	ldr	r3, .L492+4
	bl	vlog
	b	.L491
.L488:
	mov	r3, #980
	movw	r0, #37944
	mla	r0, r3, r2, r0
	ldr	r2, .L492+12
	add	r5, r1, #32
	mov	r3, r1
	add	r2, r2, r0
.L489:
	ldr	r0, [r3]	@ unaligned
	adds	r3, r3, #8
	ldr	r1, [r3, #-4]	@ unaligned
	cmp	r3, r5
	mov	r4, r2
	stmia	r4!, {r0, r1}
	mov	r2, r4
	bne	.L489
	ldr	r0, [r3]	@ unaligned
	str	r0, [r4]
	movs	r0, #0
	b	.L485
.L493:
	.align	2
.L492:
	.word	.LC0
	.word	.LANCHOR0+579
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_pp_set_md_attr, .-venc_node_pp_set_md_attr
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_open, %function
venc_open:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	.save {r4, lr}
	.pad #8
	mov	r2, #-1
	mov	r4, r1
	movs	r0, #12
	mov	r1, #3520
	bl	kvmalloc_node
	str	r0, [r4, #128]
	cbnz	r0, .L495
	movw	r3, #2212
	ldr	r2, .L497
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L497+4
	movs	r0, #4
	bl	vlog
	mov	r0, #-1
.L494:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L495:
	ldr	r0, .L497+8
	bl	mpi_obj_ref
	movs	r0, #0
	b	.L494
.L498:
	.align	2
.L497:
	.word	.LC41
	.word	.LANCHOR0+604
	.word	g_venc_dev+4
	.fnend
	.size	venc_open, .-venc_open
	.align	1
	.global	venc_node_pp_get_result
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_node_pp_get_result, %function
venc_node_pp_get_result:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r6, r1
	ldr	r3, [r1, #4]	@ unaligned
	.pad #20
	sub	sp, sp, #20
	cmp	r3, #32
	beq	.L500
	movw	r3, #1970
	ldr	r2, .L518
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L518+4
	movs	r0, #4
	bl	vlog
.L517:
	mov	r0, #-1
.L499:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L500:
	ldr	r5, [r1]	@ unaligned
	cmp	r5, #7
	ble	.L502
	movs	r3, #8
	ldr	r2, .L518+8
	strd	r5, r3, [sp, #4]
	movs	r1, #2
	movw	r3, #1975
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L518+4
	bl	vlog
	b	.L517
.L502:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r3, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r7, .L518+12
	mov	r2, #980
	movw	r1, #37152
	mla	r2, r2, r5, r7
	ldr	r1, [r2, r1]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r3	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r3, #37108
	ldr	r3, [r2, r3]
	cbz	r3, .L503
	ldr	r3, [r6, #8]	@ unaligned
	cbz	r3, .L503
	movw	r3, #37160
	ldr	r3, [r2, r3]
	str	r3, [r6, #20]	@ unaligned
	movs	r3, #245
	mla	r3, r3, r5, r1
	movs	r1, #0
	add	r3, r3, #9280
	adds	r3, r3, #34
	add	r4, r7, r3, lsl #2
	ldr	r3, [r4, #8]
	ldr	r0, [r3, #448]
	bl	dma_buf_fd
	str	r0, [r6, #16]	@ unaligned
	ldr	r3, [r4, #8]
	ldr	r3, [r3, #448]
	ldr	r3, [r3, #4]
	add	r2, r3, #28
	pld	[r2]
	.syntax unified
@ 223 "./arch/arm/include/asm/atomic.h" 1
	@ atomic_add
1:	ldrex	r1, [r2]
	add	r1, r1, #1
	strex	r0, r1, [r2]
	teq	r0, #0
	bne	1b
@ 0 "" 2
	.thumb
	.syntax unified
.L503:
	mov	r3, #980
	movw	r2, #37112
	mla	r3, r3, r5, r7
	ldr	r2, [r3, r2]
	cbz	r2, .L504
	ldr	r2, [r6, #12]	@ unaligned
	cbz	r2, .L504
	movw	r2, #37164
	ldr	r2, [r3, r2]
	str	r2, [r6, #24]	@ unaligned
	movw	r2, #37168
	ldr	r3, [r3, r2]
	str	r3, [r6, #28]	@ unaligned
.L504:
	mov	r3, #980
	movs	r0, #0
	mla	r5, r3, r5, r7
	movw	r3, #37156
	str	r0, [r5, r3]
	b	.L499
.L519:
	.align	2
.L518:
	.word	.LC42
	.word	.LANCHOR0+614
	.word	.LC1
	.word	g_venc_dev
	.fnend
	.size	venc_node_pp_get_result, .-venc_node_pp_get_result
	.align	1
	.global	vcodec_create_dev
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_create_dev, %function
vcodec_create_dev:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L525
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	ldr	r0, [r3, #8]
	mov	r1, #3520
	bl	kmem_cache_alloc
	mov	r4, r0
	cbz	r0, .L520
	ldr	r3, [r5]
	mov	r2, r6
	movs	r1, #8
	str	r3, [r0, #68]
	ldr	r3, [r5, #8]
	str	r3, [r0, #80]
	ldr	r3, [r5, #4]
	str	r3, [r0, #76]
	bl	mpi_dev_register
.L520:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L526:
	.align	2
.L525:
	.word	kmalloc_caches
	.fnend
	.size	vcodec_create_dev, .-vcodec_create_dev
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_create_ctx, %function
venc_create_ctx:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r1, #3520
	ldr	r3, .L532
	ldr	r0, [r3, #12]
	bl	kmem_cache_alloc
	mov	r4, r0
	cbz	r0, .L527
	ldr	r2, .L532+4
	movs	r1, #4
	movs	r0, #1
	bl	mpi_queue_create
	mov	r5, r0
	str	r0, [r4]
	cbnz	r0, .L527
	mov	r0, r4
	mov	r4, r5
	bl	kfree
.L527:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L533:
	.align	2
.L532:
	.word	kmalloc_caches
	.word	mpi_obj_unref
	.fnend
	.size	venc_create_ctx, .-venc_create_ctx
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_thread_fn, %function
venc_thread_fn:
	.fnstart
	@ args = 0, pretend = 0, frame = 424
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #444
	sub	sp, sp, #444
	adds	r3, r0, #4
	mov	r5, r0
	str	r3, [sp, #8]
	movs	r1, #5
	ldr	r3, [r0, #48]
	movs	r0, #4
	ldr	r2, .L607
	mov	r6, #980
	str	r3, [sp, #4]
	movw	r3, #2317
	str	r3, [sp]
	ldr	r3, .L607+4
	bl	vlog
.L535:
	bl	kthread_should_stop
	cbz	r0, .L569
	movs	r1, #4
	movw	r3, #2462
	ldr	r2, .L607+8
	mov	r0, r1
	str	r3, [sp]
	ldr	r3, .L607+4
	bl	vlog
	movs	r0, #0
	add	sp, sp, #444
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L569:
	ldr	r3, [r5, #180]
	cbz	r3, .L536
	movs	r0, #1
	bl	msleep
	b	.L535
.L608:
	.align	2
.L607:
	.word	.LC43
	.word	.LANCHOR0+638
	.word	.LC44
.L536:
	add	r0, r5, #196
	mov	fp, r5
	bl	down
	ldr	r7, [fp, #92]!
.L606:
	subs	r7, r7, #48
	add	r3, r7, #48
	cmp	r3, fp
	beq	.L535
	movs	r4, #0
.L540:
	mov	r0, r4
	bl	get_pp_node
	cmp	r7, r0
	beq	.L539
	adds	r4, r4, #1
	cmp	r4, #16
	bne	.L540
	mov	r4, #-1
.L539:
	ldr	r3, [r7, #288]
	ldr	r0, [r3]
	bl	mpi_queue_pop_obj
	mov	r10, r0
	cmp	r0, #0
	beq	.L541
	mla	r8, r6, r4, r5
	movw	r2, #38060
	movs	r3, #6
	str	r3, [sp, #180]
	str	r0, [sp, #196]
	mov	r0, r4
	ldr	r3, [r8, r2]
	adds	r1, r3, #1
	str	r1, [r8, r2]
	str	r3, [sp, #176]
	movw	r3, #37240
	ldr	r3, [r8, r3]
	add	r2, sp, #176
	movs	r1, #16
	str	r3, [sp, #184]
	movs	r3, #1
	strd	r3, r3, [sp, #188]
	bl	vepu_pp_control
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r3, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r2, #37152
	ldr	r2, [r8, r2]
	add	r9, r2, #1
	cmp	r9, #5
	it	ge
	movge	r9, #0
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r3	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r3, #37108
	ldr	r3, [r8, r3]
	cmp	r3, #0
	beq	.L543
	movs	r3, #245
	mla	r3, r3, r4, r9
	add	r3, r3, #9280
	adds	r3, r3, #34
	add	r3, r5, r3, lsl #2
	ldr	r3, [r3, #8]
	str	r3, [sp, #120]
	movw	r3, #37960
	ldr	r3, [r8, r3]
	usat	r3, #2, r3
	str	r3, [sp, #124]
	movw	r3, #37956
	ldr	r3, [r8, r3]
	cmp	r3, #0
	ble	.L544
	movw	r2, #37952
	ldr	r2, [r8, r2]
	cmp	r2, #0
	ble	.L544
	movw	r1, #4095
	cmp	r2, r1
	ite	le
	strle	r2, [sp, #128]
	strgt	r1, [sp, #128]
	cmp	r3, #4
	it	ge
	movge	r3, #4
.L603:
	str	r3, [sp, #132]
	movw	r2, #37252
	mla	r3, r6, r4, r5
	movs	r1, #32
	mov	r0, r4
	ldr	r2, [r3, r2]
	str	r2, [sp, #136]
	movw	r2, #37964
	ldr	r2, [r3, r2]
	str	r2, [sp, #140]
	movw	r2, #37968
	ldr	r2, [r3, r2]
	str	r2, [sp, #144]
	movw	r2, #37972
	ldr	r2, [r3, r2]
	str	r2, [sp, #148]
	movw	r2, #37976
	ldr	r3, [r3, r2]
	add	r2, sp, #120
	str	r3, [sp, #152]
	bl	vepu_pp_control
.L543:
	mla	r2, r6, r4, r5
	movw	r3, #37112
	ldr	r3, [r2, r3]
	cbz	r3, .L548
	movw	r3, #37256
	ldr	r1, [r2, r3]
	movw	r3, #37092
	ldr	r0, [r2, r3]
	movw	r3, #37096
	ldr	r3, [r2, r3]
	muls	r3, r0, r3
	movw	r0, #37116
	ldr	r2, [r2, r0]
	cmp	r2, #0
	beq	.L549
	asrs	r3, r3, #8
.L550:
	cmp	r1, #6
	bgt	.L551
	mla	r0, r6, r4, r5
	movs	r2, #230
	muls	r2, r3, r2
	movw	ip, #37984
	ldr	r0, [r0, ip]
	cmp	r0, r2
	it	gt
	addgt	r1, r1, #1
.L551:
	muls	r3, r1, r3
	movs	r0, #1
	movs	r2, #12
	movs	r1, #48
	strd	r0, r2, [sp, #28]
	add	r2, sp, #28
	mov	r0, r4
	asrs	r3, r3, #3
	str	r3, [sp, #36]
	bl	vepu_pp_control
.L548:
	mul	r3, r6, r4
	movw	r1, #37100
	add	ip, r5, r3
	ldr	r2, [ip, r1]
	cbz	r2, .L552
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r0, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r2, #37940
	ldr	r2, [ip, r2]
	adds	r2, r2, #89
	add	r3, r3, r2, lsl #3
	movw	r2, #37096
	add	r3, r3, r5
	ldr	r2, [r3, r2]
	str	r2, [sp, #308]
	movs	r2, #0
	str	r2, [r3, r1]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r0	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r1, #64
	add	r2, sp, #308
	mov	r0, r4
	bl	vepu_pp_control
.L552:
	mla	r3, r6, r4, r5
	movw	r2, #37104
	ldr	r3, [r3, r2]
	cbz	r3, .L553
	add	r2, sp, #240
	movs	r1, #80
	mov	r0, r4
	bl	vepu_pp_control
.L553:
	mla	r3, r6, r4, r5
	movw	r2, #37108
	ldr	r2, [r3, r2]
	cbnz	r2, .L554
	movw	r2, #37112
	ldr	r2, [r3, r2]
	cbnz	r2, .L554
	movw	r2, #37100
	ldr	r2, [r3, r2]
	cbnz	r2, .L554
	movw	r2, #37104
	ldr	r3, [r3, r2]
	cmp	r3, #0
	beq	.L555
.L554:
	mul	r8, r6, r4
	add	r2, sp, #176
	movs	r1, #96
	mov	r0, r4
	bl	vepu_pp_control
	movw	r3, #37112
	add	r2, r5, r8
	ldr	r3, [r2, r3]
	cbz	r3, .L555
	add	r2, r8, #37888
	movs	r1, #112
	adds	r2, r2, #92
	mov	r0, r4
	add	r2, r2, r5
	bl	vepu_pp_control
	add	r3, r8, #37888
	adds	r3, r3, #168
	movs	r2, #9
	add	r3, r3, r5
.L557:
	ldr	r1, [r3, #-4]
	subs	r2, r2, #1
	str	r1, [r3], #-4
	bne	.L557
	mla	r3, r6, r4, r5
	movw	r2, #37984
	ldr	r1, [r3, r2]
	movw	r2, #38020
	str	r1, [r3, r2]
	movw	r2, #37980
	ldr	r3, [r3, r2]
	cbz	r3, .L555
	movs	r2, #95
	movs	r3, #105
	muls	r2, r1, r2
	add	r8, r8, #37888
	muls	r1, r3, r1
	add	r8, r8, #136
	add	r8, r8, r5
	movs	r0, #1
	mov	ip, #100
.L560:
	ldr	r3, [r8], #4
	mul	r3, ip, r3
	cmp	r2, r3
	bgt	.L558
	cmp	r3, r1
	ble	.L559
.L558:
	mla	r3, r6, r4, r5
	movw	r2, #37980
	movs	r1, #0
	str	r1, [r3, r2]
.L555:
	mul	r8, r6, r4
	movw	r2, #37104
	add	r3, r5, r8
	ldr	r2, [r3, r2]
	cmp	r2, #0
	beq	.L561
	add	r2, sp, #72
	movs	r1, #128
	mov	r0, r4
	str	r3, [sp, #20]
	bl	vepu_pp_control
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r3, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	str	r3, [sp, #16]
	ldr	r3, [sp, #20]
	movw	r2, #37804
	movs	r1, #52
	add	lr, sp, #120
	ldr	r3, [r3, r2]
	add	r2, r8, #37120
	adds	r2, r2, #164
	mla	r3, r1, r3, r2
	add	r2, sp, #72
	add	r3, r3, r5
.L562:
	mov	ip, r2
	adds	r3, r3, #8
	ldmia	ip!, {r0, r1}
	cmp	ip, lr
	str	r0, [r3, #-8]	@ unaligned
	mov	r2, ip
	str	r1, [r3, #-4]	@ unaligned
	bne	.L562
	mul	r0, r6, r4
	movw	lr, #37804
	mov	ip, #52
	ldr	r2, [r10, #668]
	adds	r1, r5, r0
	ldr	r3, [r1, lr]
	mla	r3, ip, r3, r0
	movw	r0, #37332
	add	r3, r3, r5
	str	r2, [r3, r0]
	ldr	r3, [r1, lr]
	adds	r3, r3, #1
	cmp	r3, #9
	it	gt
	movgt	r3, #0
	str	r3, [r1, lr]
	ldr	r3, [sp, #16]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r3	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
.L561:
	mul	r3, r6, r4
	movw	ip, #37100
	adds	r2, r5, r3
	ldr	r1, [r2, ip]
	cbz	r1, .L565
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	lr, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r0, #37940
	ldr	r1, [r2, r0]
	adds	r1, r1, #89
	add	r1, r3, r1, lsl #3
	ldr	r3, [r10, #668]
	add	r1, r1, r5
	str	r3, [r1, ip]
	ldr	r3, [r2, r0]
	adds	r3, r3, #1
	cmp	r3, #1
	it	gt
	movgt	r3, #0
	str	r3, [r2, r0]
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, lr	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
.L565:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r1, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	mla	r4, r6, r4, r5
	movw	r3, #37152
	movs	r2, #1
	str	r9, [r4, r3]
	movw	r3, #37156
	str	r2, [r4, r3]
	add	r3, r8, #37888
	add	r2, r8, #37120
	adds	r3, r3, #92
	adds	r2, r2, #44
	add	r3, r3, r5
	add	r2, r2, r5
	add	r0, r3, #40
.L568:
	ldr	r4, [r3], #4	@ unaligned
	cmp	r3, r0
	str	r4, [r2], #4	@ unaligned
	bne	.L568
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r1	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	add	r0, r8, #37888
	movs	r3, #0
	adds	r0, r0, #176
	movs	r2, #1
	movs	r1, #3
	add	r0, r0, r5
	bl	__wake_up
	ldr	r0, [r7, #76]
	movs	r2, #0
	mov	r1, r10
	bl	remove_user_from_buf
	mov	r0, r10
	bl	mpi_buf_unref
.L541:
	ldr	r7, [r7, #48]
	b	.L606
.L544:
	mla	r3, r6, r4, r5
	movw	r2, #37260
	ldr	r3, [r3, r2]
	cmp	r3, #1
	bne	.L546
	movs	r3, #70
	str	r3, [sp, #128]
	movs	r3, #3
	b	.L603
.L546:
	cmp	r3, #2
	itett	ne
	movne	r3, #30
	moveq	r2, #50
	strne	r3, [sp, #128]
	movne	r3, #1
	it	eq
	streq	r2, [sp, #128]
	b	.L603
.L549:
	asrs	r3, r3, #4
	b	.L550
.L559:
	adds	r0, r0, #1
	cmp	r0, #10
	bne	.L560
	b	.L555
	.fnend
	.size	venc_thread_fn, .-venc_thread_fn
	.align	1
	.global	to_osd_stride
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	to_osd_stride, %function
to_osd_stride:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r0, r0, #65536
	subs	r0, r0, #10
	cmp	r0, #16
	bhi	.L615
	movs	r2, #1
	movw	r3, #15375
	lsl	r0, r2, r0
	ands	r3, r0, r3
	bne	.L613
	tst	r0, #960
	bne	.L614
	lsls	r3, r0, #15
	bpl	.L615
	movs	r0, #2
	mov	r3, r2
.L611:
	muls	r1, r3, r1
	asr	r0, r1, r0
	bx	lr
.L613:
	movs	r0, #0
	movs	r3, #2
	b	.L611
.L614:
	mov	r0, r3
	movs	r3, #4
	b	.L611
.L615:
	mov	r0, #-1
	bx	lr
	.fnend
	.size	to_osd_stride, .-to_osd_stride
	.align	1
	.global	set_2bpp_color_lut
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	set_2bpp_color_lut, %function
set_2bpp_color_lut:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mvn	r5, #42
	ldr	r2, [r1]
	mvn	r4, #84
	ldr	r3, [r1, #4]
	mvn	r8, #106
	ubfx	ip, r2, #16, #8
	ubfx	r7, r2, #8, #8
	uxtb	r2, r2
	mvn	r9, #20
	mov	r10, #150
	mov	fp, #77
	mul	r1, r5, r2
	ubfx	lr, r3, #16, #8
	ubfx	r6, r3, #8, #8
	uxtb	r3, r3
	add	r1, r1, #32768
	muls	r5, r3, r5
	mla	r1, r4, r7, r1
	add	r5, r5, #32768
	add	r1, r1, ip, lsl #7
	mla	r4, r4, r6, r5
	asrs	r1, r1, #8
	strb	r1, [r0]
	lsls	r1, r2, #7
	add	r1, r1, #32768
	add	r4, r4, lr, lsl #7
	mla	r1, r8, r7, r1
	asrs	r4, r4, #8
	strb	r4, [r0, #3]
	mla	r1, r9, ip, r1
	asrs	r1, r1, #8
	strb	r1, [r0, #1]
	movs	r1, #29
	mul	ip, r1, ip
	mla	r7, r10, r7, ip
	mla	r2, fp, r2, r7
	asrs	r2, r2, #8
	strb	r2, [r0, #2]
	lsls	r2, r3, #7
	add	r2, r2, #32768
	mla	r8, r8, r6, r2
	mla	r9, r9, lr, r8
	mul	lr, r1, lr
	mla	r6, r10, r6, lr
	asr	r9, r9, #8
	strb	r9, [r0, #4]
	mla	r3, fp, r3, r6
	asrs	r3, r3, #8
	strb	r3, [r0, #5]
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.fnend
	.size	set_2bpp_color_lut, .-set_2bpp_color_lut
	.align	1
	.global	set_invert_buffer
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	set_invert_buffer, %function
set_invert_buffer:
	.fnstart
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #20
	sub	sp, sp, #20
	ldrd	r4, r6, [sp, #56]
	strd	r1, r2, [sp]
	str	r3, [sp, #8]
	cmp	r4, #0
	beq	.L618
	cmp	r0, #0
	beq	.L635
	cmp	r6, #0
	beq	.L636
	ldr	r3, [r4, #604]
	cmp	r3, #0
	beq	.L637
	ldr	r2, [r6, #12]
	cbz	r2, .L619
	cmp	r2, #1
	bne	.L620
	mov	ip, #0
	mov	lr, r0
	mov	r8, ip
	str	r2, [sp, #12]
.L621:
	ldr	r2, [sp, #4]
	cmp	r8, r2
	bge	.L620
	mov	r10, lr
	movs	r5, #0
	b	.L634
.L619:
	mov	lr, r0
	mov	r8, r2
.L622:
	ldr	r1, [sp, #4]
	cmp	r8, r1
	bge	.L620
	mov	r10, lr
	mov	ip, #0
	b	.L628
.L626:
	add	r9, r2, ip, lsr #3
	and	r5, ip, #7
	movs	r1, #1
	ldrb	fp, [r10], #1	@ zero_extendqisi2
	lsl	r5, r1, r5
	ldr	r7, [r6, #8]
	ldrsb	r1, [r3, r9]
	add	ip, ip, #1
	sxtb	r5, r5
	cmp	fp, r7
	ite	cc
	orrcc	r1, r1, r5
	biccs	r1, r1, r5
	strb	r1, [r3, r9]
.L628:
	ldr	r1, [sp]
	cmp	ip, r1
	blt	.L626
	add	lr, lr, r1
	ldr	r1, [sp, #8]
	add	r8, r8, #1
	add	r2, r2, r1
	b	.L622
.L632:
	ldr	r2, [sp, #12]
	add	r9, ip, r5, lsr #3
	and	r1, r5, #7
	ldrb	fp, [r10], #1	@ zero_extendqisi2
	ldr	r7, [r6, #8]
	adds	r5, r5, #1
	lsl	r1, r2, r1
	ldrsb	r2, [r3, r9]
	cmp	fp, r7
	sxtb	r1, r1
	ite	hi
	orrhi	r2, r2, r1
	bicls	r2, r2, r1
	strb	r2, [r3, r9]
.L634:
	ldr	r2, [sp]
	cmp	r5, r2
	blt	.L632
	add	lr, lr, r2
	ldr	r2, [sp, #8]
	add	r8, r8, #1
	add	ip, ip, r2
	b	.L621
.L620:
	bl	kfree
	ldr	r1, [r4, #604]
	ldr	r0, [r4, #448]
	bl	dma_buf_vunmap
	movs	r3, #0
	str	r3, [r4, #604]
.L618:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L635:
	mov	r4, r0
	b	.L618
.L636:
	mov	r4, r6
	b	.L618
.L637:
	mov	r4, r3
	b	.L618
	.fnend
	.size	set_invert_buffer, .-set_invert_buffer
	.align	1
	.global	create_lingt_lut
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	create_lingt_lut, %function
create_lingt_lut:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r1, #3520
	mov	r4, r0
	bl	__kmalloc
	cbnz	r0, .L647
.L643:
	pop	{r4, pc}
.L646:
	strb	r3, [r0, r3]
	adds	r3, r3, #1
.L644:
	cmp	r3, r4
	blt	.L646
	b	.L643
.L647:
	movs	r3, #0
	b	.L644
	.fnend
	.size	create_lingt_lut, .-create_lingt_lut
	.global	__aeabi_uidiv
	.align	1
	.global	to_osd_invert_cfg
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	to_osd_invert_cfg, %function
to_osd_invert_cfg:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #8
	mov	r4, r0
	ldr	r7, [r1, #12]
	mov	r6, r1
	ldr	r5, [r1, #72]
	ldr	r0, [r7, #40]
	subs	r3, r5, #1
	mov	r1, r5
	add	r3, r3, r0
	rsbs	r0, r5, #0
	ands	r0, r0, r3
	bl	__aeabi_uidiv
	ldr	r1, [r6, #76]
	subs	r3, r1, #1
	mov	r8, r0
	ldr	r0, [r7, #44]
	add	r7, r8, #7
	add	r3, r3, r0
	rsbs	r0, r1, #0
	ands	r0, r0, r3
	asrs	r7, r7, #3
	bl	__aeabi_uidiv
	cmp	r5, #32
	mov	r9, r0
	mul	r10, r0, r8
	beq	.L649
	cmp	r5, #64
	beq	.L650
	cmp	r5, #16
	bne	.L651
	movs	r3, #0
.L655:
	str	r3, [r4, #20]
.L652:
	movs	r3, #0
	movs	r2, #1
	str	r3, [r4, #8]
	mov	r0, r10
	strd	r2, r2, [r4]
	strd	r3, r3, [r4, #12]
	str	r7, [r4, #24]
	bl	create_lingt_lut
	cbnz	r0, .L653
	movw	r3, #533
	ldr	r2, .L656
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L656+4
	movs	r0, #4
	bl	vlog
.L648:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L649:
	movs	r3, #1
	b	.L655
.L650:
	movs	r3, #3
	b	.L655
.L651:
	ldr	r0, .L656+8
	bl	printk
	b	.L652
.L653:
	add	r3, r6, #72
	str	r3, [sp, #4]
	ldr	r3, [r6, #16]
	mov	r2, r9
	mov	r1, r8
	str	r3, [sp]
	mov	r3, r7
	bl	set_invert_buffer
	str	r0, [r4, #32]
	b	.L648
.L657:
	.align	2
.L656:
	.word	.LC46
	.word	.LANCHOR0+653
	.word	.LC45
	.fnend
	.size	to_osd_invert_cfg, .-to_osd_invert_cfg
	.align	1
	.global	set_osd_data
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	set_osd_data, %function
set_osd_data:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #12
	mov	r5, r0
	ldr	r3, [r1, #104]
	mov	r9, r1
	cbnz	r3, .L659
	str	r3, [r0, #4]
.L658:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L659:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	fp, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r4, [r1, #84]
	movs	r6, #0
	subs	r4, r4, #4
.L661:
	adds	r3, r4, #4
	add	r2, r9, #84
	cmp	r3, r2
	bne	.L677
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, fp	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	str	r6, [r5, #4]
	b	.L658
.L677:
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #1752]
	cmp	r3, #0
	beq	.L662
	movs	r3, #140
	ldr	r2, [r4, #20]
	mla	r3, r3, r6, r5
	adds	r2, r2, #0
	it	ne
	movne	r2, #1
	str	r2, [r3, #8]
	ldr	r2, [r4, #28]
	str	r2, [r3, #28]
	ldr	r2, [r4, #32]
	str	r2, [r3, #32]
	ldr	r2, [r4, #12]
	ldr	r1, [r4, #28]
	ldr	r2, [r2, #40]
	add	r2, r2, r1
	subs	r2, r2, #1
	str	r2, [r3, #36]
	ldr	r2, [r4, #12]
	ldr	r1, [r4, #32]
	ldr	r2, [r2, #44]
	add	r2, r2, r1
	subs	r2, r2, #1
	str	r2, [r3, #40]
	ldr	r2, [r4, #12]
	ldr	r0, [r2, #1752]
	str	r0, [r3, #136]
	cbz	r0, .L663
	bl	mpi_obj_ref
.L663:
	ldr	r3, [r4, #12]
	movs	r7, #140
	ldrd	r0, r1, [r3, #36]
	bl	to_osd_stride
	movs	r3, #140
	mla	r3, r3, r6, r5
	movs	r1, #1
	add	r10, r6, r1
	str	r0, [r3, #44]
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #36]
	sub	r3, r3, #65536
	subs	r3, r3, #10
	cmp	r3, #16
	itet	ls
	ldrls	r2, .L700
	movhi	r3, #-1
	addls	r3, r2, r3, lsl #2
	mla	r2, r7, r6, r5
	it	ls
	ldrls	r3, [r3, #672]
	mul	r7, r7, r10
	str	r3, [r2, #20]
	movs	r3, #0
	strd	r3, r1, [r2, #12]
	add	r8, r5, r7
	ldrd	r2, r0, [r4, #36]
	strb	r3, [r5, r7]
	strb	r3, [r8, #1]
	strb	r3, [r8, #2]
	strb	r3, [r8, #3]
	strb	r3, [r8, #4]
	strb	r3, [r8, #5]
	strb	r0, [r8, #6]
	strb	r2, [r8, #7]
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #36]
	sub	r3, r3, #65536
	subs	r3, r3, #10
	cmp	r3, #16
	bhi	.L665
	lsl	r3, r1, r3
	movw	r2, #9797
	ands	r2, r3, r2
	bne	.L666
	ldr	r1, .L700+4
	tst	r3, r1
	bne	.L680
.L665:
	ldr	r0, .L700+8
	bl	printk
	mov	r1, #-1
.L666:
	movs	r2, #140
	mla	r2, r2, r6, r5
	str	r1, [r2, #24]
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #36]
	sub	r3, r3, #65536
	subs	r3, r3, #10
	cmp	r3, #16
	bhi	.L667
	movs	r1, #1
	lsl	r3, r1, r3
	ands	r2, r3, #207
	bne	.L668
	ldr	r1, .L700+12
	tst	r3, r1
	bne	.L682
.L667:
	ldr	r0, .L700+16
	bl	printk
	mov	r1, #-1
.L668:
	movs	r2, #140
	mla	r2, r2, r6, r5
	str	r1, [r2, #92]
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #36]
	sub	r3, r3, #65536
	subs	r3, r3, #10
	cmp	r3, #16
	bhi	.L669
	movs	r2, #1
	movw	r1, #13260
	lsl	r3, r2, r3
	tst	r3, r1
	bne	.L683
	ldr	r1, .L700+20
	tst	r3, r1
	bne	.L670
.L669:
	mov	r3, #398
	ldr	r2, .L700+24
	str	r3, [sp]
	movs	r1, #2
	ldr	r3, .L700+28
	movs	r0, #4
	bl	vlog
.L683:
	movs	r2, #0
.L670:
	movs	r3, #140
	mla	r3, r3, r6, r5
	str	r2, [r3, #104]
	ldr	r2, [r4, #40]
	str	r2, [r3, #96]
	ldr	r2, [r4, #36]
	str	r2, [r3, #100]
	ldr	r3, [r3, #20]
	cmp	r3, #17
	bne	.L671
	add	r1, r4, #64
	mov	r0, r8
	bl	set_2bpp_color_lut
.L671:
	ldr	r3, [r4, #88]
	cbz	r3, .L673
	ldr	r3, [r4, #16]
	cbz	r3, .L673
	sub	r0, r7, #84
	mov	r1, r4
	add	r0, r0, r5
	bl	to_osd_invert_cfg
	movs	r3, #140
	mla	r3, r3, r6, r5
	ldr	r0, [r3, #88]
	cbz	r0, .L673
	bl	mpi_obj_ref
.L673:
	ldr	r3, [r4, #48]
	cbz	r3, .L675
	movs	r3, #140
	movs	r2, #1
	mla	r6, r3, r6, r5
	movs	r1, #51
	movs	r3, #0
	str	r2, [r6, #108]
	strd	r1, r3, [r6, #120]
	ldr	r3, [r4, #60]
	str	r3, [r6, #116]
	ldr	r3, [r4, #52]
	cmp	r3, #0
	it	ne
	movne	r3, r2
	str	r3, [r6, #112]
.L675:
	mov	r6, r10
.L662:
	ldr	r4, [r4, #4]
	subs	r4, r4, #4
	b	.L661
.L680:
	mov	r1, r2
	b	.L666
.L682:
	mov	r1, r2
	b	.L668
.L701:
	.align	2
.L700:
	.word	.LANCHOR0
	.word	72074
	.word	.LC47
	.word	81664
	.word	.LC48
	.word	68611
	.word	.LC49
	.word	.LANCHOR0+740
	.fnend
	.size	set_osd_data, .-set_osd_data
	.align	1
	.global	mpi_buf_ref_with_node
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	mpi_buf_ref_with_node, %function
mpi_buf_ref_with_node:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6, r7}
	.save {r4, r5, r6, r7}
	cbz	r0, .L702
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r4, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r6, .L708
	movs	r2, #0
	movs	r5, #12
.L706:
	mul	r3, r5, r2
	ldr	r7, [r3, r6]
	cbnz	r7, .L704
	ldr	r2, .L708+4
	add	r3, r3, r2
	str	r0, [r3, #488]
	ldr	r2, [r1, #76]
	str	r2, [r3, #496]
	ldr	r2, [r3, #492]
	adds	r2, r2, #1
	str	r2, [r3, #492]
.L705:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r4	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7}
	b	mpi_obj_ref
.L704:
	adds	r2, r2, #1
	cmp	r2, #512
	bne	.L706
	b	.L705
.L702:
	pop	{r4, r5, r6, r7}
	bx	lr
.L709:
	.align	2
.L708:
	.word	g_venc_dev+71656
	.word	g_venc_dev+71168
	.fnend
	.size	mpi_buf_ref_with_node, .-mpi_buf_ref_with_node
	.align	1
	.global	vcodec_handle_message
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	vcodec_handle_message, %function
vcodec_handle_message:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	ldr	r3, [r0, #8]
	.pad #28
	sub	sp, sp, #28
	mov	r7, r1
	mov	r5, r2
	cmp	r3, #1
	beq	.L741
.L781:
	movs	r7, #0
.L753:
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L741:
	movs	r6, #0
.L711:
	mov	r0, r6
	bl	get_venc_node
	cmp	r8, r0
	beq	.L713
	adds	r6, r6, #1
	cmp	r6, #16
	bne	.L711
	mov	r3, #708
	mov	r2, #-1
	strd	r3, r2, [sp]
	ldr	r3, .L783
	ldr	r2, .L783+4
.L782:
	movs	r1, #2
	movs	r0, #4
	bl	vlog
	b	.L781
.L713:
	ldr	r3, [r8, #288]
	ldr	r10, [r3]
	cmp	r10, #0
	bne	.L778
	movw	r3, #714
	str	r6, [sp, #4]
	str	r3, [sp]
	ldr	r2, .L783+8
	ldr	r3, .L783
	b	.L782
.L778:
	cmp	r7, #1
	beq	.L717
	subs	r3, r7, #7
	rsbs	r7, r3, #0
	adcs	r7, r7, r3
	b	.L753
.L717:
	cmp	r5, #0
	beq	.L781
	ldr	r4, .L783+12
	add	r9, r6, #54
	add	r3, r4, r9, lsl #2
	ldr	r3, [r3, #4]
	cbz	r3, .L719
	ldr	r0, [r4, #212]
	cbz	r0, .L720
	ldr	r1, [r4, #216]
	cbz	r1, .L720
	add	r3, r8, #144
	add	r2, r8, #152
	bl	mpi_node_set_frame_rate
	movs	r3, #0
	strd	r3, r3, [r4, #212]
.L720:
	ldr	r3, [r4, #332]
	ldr	r2, [r5, #668]
	cmp	r3, r2
	beq	.L721
	movs	r1, #4
	strd	r3, r2, [sp, #4]
	mov	r0, r1
	movw	r3, #738
	ldr	r2, .L783+16
	str	r3, [sp]
	ldr	r3, .L783
	bl	vlog
.L721:
	ldr	r3, [r5, #668]
	adds	r3, r3, #1
	str	r3, [r4, #332]
.L719:
	ldr	r3, [r4, #324]
	cmp	r3, #0
	ble	.L722
	subs	r3, r3, #1
	str	r3, [r4, #324]
	b	.L781
.L722:
	add	r3, r6, #17536
	adds	r3, r3, #122
	ldr	r3, [r4, r3, lsl #2]
	cmp	r3, #9
	beq	.L723
	cmp	r3, #15
	bne	.L724
.L723:
	add	r3, r4, r6, lsl #4
	movw	r2, #36844
	ldr	r2, [r3, r2]
	cmp	r2, #0
	beq	.L781
	ble	.L724
	movw	r2, #36848
	ldr	r1, [r3, r2]
	cmp	r1, #0
	bne	.L781
	movs	r1, #1
	str	r1, [r3, r2]
.L724:
	adds	r2, r4, r6
	movw	r3, #44932
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L725
	ldr	r3, .L783+20
	mov	ip, #0
.L727:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	cmp	r2, r6
	beq	.L726
	add	ip, ip, #1
	cmp	ip, #16
	bne	.L727
	b	.L781
.L728:
	add	fp, fp, #1
	cmp	fp, #100
	bne	.L729
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, lr	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	b	.L781
.L731:
	str	r5, [r4, #352]
	b	.L733
.L730:
	ldrd	r2, [r5, #672]
	movs	r1, #4
	mov	r0, r1
	mov	r7, #-1
	strd	r2, [sp, #8]
	movw	r3, #782
	ldr	r2, .L783+24
	str	r3, [sp]
	ldr	r3, .L783
	bl	vlog
	mov	r0, r5
	bl	mpi_buf_unref
	b	.L753
.L739:
	strd	r3, r0, [sp, #4]
	movs	r1, #5
	mov	r3, #808
	ldr	r2, .L783+28
	str	r3, [sp]
	movs	r0, #4
	ldr	r3, .L783
	str	r6, [r4, #328]
	bl	vlog
	b	.L753
.L726:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	lr, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r2, #800
	mov	fp, #0
	mla	r2, r2, ip, r4
	add	r2, r2, #57600
	adds	r2, r2, #232
.L729:
	ldrd	r0, [r2], #8
	orrs	r3, r0, r1
	beq	.L728
	movs	r3, #100
	strd	r0, [r5, #672]
	mla	r3, r3, ip, fp
	movs	r0, #0
	movs	r1, #0
	add	r2, r3, #5600
	add	r3, r3, #7200
	adds	r2, r2, #29
	adds	r3, r3, #29
	add	r2, r4, r2, lsl #3
	add	r3, r4, r3, lsl #3
	strd	r0, [r2]
	strd	r0, [r3]
.L725:
	ldr	r3, [r10, #16]
	movs	r1, #5
	ldr	r2, .L783+32
	movs	r0, #4
	str	r3, [sp, #16]
	ldr	r3, [r5]
	str	r3, [sp, #12]
	ldr	r3, [r8]
	str	r3, [sp, #8]
	ldr	r3, [r8, #44]
	ldr	r3, [r3, #44]
	str	r3, [sp, #4]
	movw	r3, #763
	str	r3, [sp]
	ldr	r3, .L783
	bl	vlog
	mov	r1, r8
	mov	r0, r5
	mov	r2, r6
	bl	mpi_buf_ref_with_node
	mov	r1, r5
	mov	r0, r10
	bl	mpi_queue_push_obj
	cbnz	r0, .L734
	add	r3, r4, r9, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #0
	beq	.L730
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r7, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [r4, #352]
	cmp	r3, #0
	beq	.L731
	ldr	r2, .L783+36
	ldr	r3, [r2]
	cmp	r3, #19
	add	r1, r3, #1
	str	r1, [r2]
	bgt	.L732
	ldr	r3, [r5, #668]
	movs	r1, #2
	ldr	r2, .L783+40
	movs	r0, #4
	str	r3, [sp, #4]
	mov	r3, #772
	str	r3, [sp]
	ldr	r3, .L783
	bl	vlog
.L732:
	mov	r0, r5
	bl	mpi_buf_unref
.L733:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r7	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r7, #-1
.L734:
	ldr	r3, [r4, #320]
	cbz	r3, .L736
	bl	mcu_get_wrap_status
	cmp	r0, #2
	itt	ne
	movne	r3, #0
	strne	r3, [r4, #320]
.L736:
	add	r9, r4, r9, lsl #2
	ldr	r3, [r9, #4]
	cbz	r3, .L738
	ldr	r3, [r4, #320]
	cbnz	r3, .L738
	bl	mcu_wrap_start
	movs	r3, #1
	str	r3, [r4, #320]
	movs	r1, #4
	ldr	r3, [r5, #668]
	mov	r0, r1
	ldr	r2, .L783+44
	str	r3, [sp, #20]
	ldr	r3, [r5, #632]
	str	r3, [sp, #16]
	ldr	r3, [r5, #628]
	str	r3, [sp, #12]
	ldr	r3, [r5, #624]
	str	r3, [sp, #8]
	ldr	r3, [r5, #620]
	str	r3, [sp, #4]
	mov	r3, #796
	str	r3, [sp]
	ldr	r3, .L783
	bl	vlog
.L738:
	cmp	r6, #0
	bne	.L753
	ldr	r3, [r4, #220]
	cmp	r3, #0
	beq	.L753
	bl	mcu_get_wrap_status
	cmp	r0, #2
	bne	.L753
	ldr	r3, [r5, #668]
	mov	r0, r6
	strd	r3, r6, [sp]
	ldrd	r2, [r5, #672]
	bl	mpp_vcodec_run_task
	ldrd	r2, [r5, #672]
	strd	r2, [r4, #336]
	ldr	r3, [r5, #668]
	strd	r3, r6, [r4, #344]
	cmp	r0, #0
	bne	.L739
	movs	r3, #1
	str	r3, [r4, #328]
	b	.L753
.L784:
	.align	2
.L783:
	.word	.LANCHOR0+760
	.word	.LC32
	.word	.LC50
	.word	g_venc_dev
	.word	.LC51
	.word	g_venc_dev+44948
	.word	.LC53
	.word	.LC55
	.word	.LC56
	.word	.LANCHOR1
	.word	.LC52
	.word	.LC54
	.fnend
	.size	vcodec_handle_message, .-vcodec_handle_message
	.global	__aeabi_idiv
	.align	1
	.global	to_frame_pixel_stride
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	to_frame_pixel_stride, %function
to_frame_pixel_stride:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	mov	r3, r0
	cmp	r3, #65537
	mov	r0, r1
	bhi	.L786
	cmp	r3, #65536
	bcs	.L789
	cmp	r3, #8
	beq	.L789
	cmp	r3, #10
	ite	eq
	moveq	r1, #2
	movne	r1, #1
.L787:
	bl	__aeabi_idiv
	pop	{r3, pc}
.L786:
	ldr	r2, .L794
	cmp	r3, r2
	bcc	.L791
	adds	r2, r2, #1
	cmp	r3, r2
	bls	.L792
	sub	r3, r3, #65536
	subs	r3, r3, #10
	cmp	r3, #3
	ite	hi
	movhi	r1, #1
	movls	r1, #4
	b	.L787
.L789:
	movs	r1, #2
	b	.L787
.L791:
	movs	r1, #1
	b	.L787
.L792:
	movs	r1, #3
	b	.L787
.L795:
	.align	2
.L794:
	.word	65542
	.fnend
	.size	to_frame_pixel_stride, .-to_frame_pixel_stride
	.align	1
	.global	dma_buf_import_mpi_buf
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	dma_buf_import_mpi_buf, %function
dma_buf_import_mpi_buf:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	movs	r1, #0
	mov	r6, r2
	bl	mpi_buf_create
	mov	r4, r0
	cmp	r0, #0
	beq	.L796
	ldr	r3, .L809
	str	r3, [r0, #4]
	ldr	r3, [r5]
	str	r3, [r0, #620]
	ldr	r3, [r5, #4]
	str	r3, [r0, #624]
	ldr	r1, [r5, #8]
	ldr	r0, [r5, #28]
	bl	to_frame_pixel_stride
	ldr	r2, .L809+4
	add	r7, r2, #788
	str	r0, [r4, #628]
	ldr	r3, [r5, #12]
	str	r3, [r4, #632]
	movs	r3, #0
	ldr	r0, [r5, #28]
.L800:
	lsls	r1, r3, #3
	add	ip, r1, r7
	ldr	ip, [ip, #4]
	cmp	r0, ip
	bne	.L798
	add	r2, r2, r1
	ldr	r3, [r2, #788]
.L799:
	str	r3, [r4, #640]
	ldrd	r2, [r5, #40]
	strd	r2, [r4, #672]
	movs	r3, #4
	str	r3, [r4, #584]
	ldrb	r3, [r5, #96]	@ zero_extendqisi2
	lsls	r3, r3, #31
	itt	mi
	movmi	r3, #12
	strmi	r3, [r4, #584]
	cmp	r6, #0
	blt	.L796
	ldr	r3, [r5, #48]
	cmp	r3, #15
	bhi	.L796
	ldr	r2, .L809+8
	addw	r3, r3, #2302
	movs	r1, #1
	add	r3, r2, r3, lsl #4
	str	r1, [r3, #4]
	ldr	r3, [r5, #48]
	addw	r3, r3, #2302
	add	r3, r2, r3, lsl #4
	str	r6, [r3, #8]
	ldr	r3, [r5, #48]
	add	r2, r2, r3, lsl #4
	movw	r3, #36844
	str	r1, [r2, r3]
.L796:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L798:
	adds	r3, r3, #1
	cmp	r3, #31
	bne	.L800
	mov	r3, #-1
	b	.L799
.L810:
	.align	2
.L809:
	.word	.LC9
	.word	.LANCHOR0
	.word	g_venc_dev
	.fnend
	.size	dma_buf_import_mpi_buf, .-dma_buf_import_mpi_buf
	.align	1
	.global	to_frame_hor_stride
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	to_frame_hor_stride, %function
to_frame_hor_stride:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #65537
	bhi	.L812
	cmp	r0, #65536
	bcs	.L814
	subs	r0, r0, #9
	cmp	r0, #1
	ite	hi
	movhi	r0, #1
	movls	r0, #2
.L813:
	muls	r0, r1, r0
	bx	lr
.L812:
	ldr	r3, .L819
	cmp	r0, r3
	bcc	.L816
	adds	r3, r3, #1
	cmp	r0, r3
	bls	.L817
	sub	r0, r0, #65536
	subs	r0, r0, #16
	cmp	r0, #3
	ite	hi
	movhi	r0, #1
	movls	r0, #4
	b	.L813
.L814:
	movs	r0, #2
	b	.L813
.L816:
	movs	r0, #1
	b	.L813
.L817:
	movs	r0, #3
	b	.L813
.L820:
	.align	2
.L819:
	.word	65542
	.fnend
	.size	to_frame_hor_stride, .-to_frame_hor_stride
	.align	1
	.global	get_mpi_buf_frm_info
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	get_mpi_buf_frm_info, %function
get_mpi_buf_frm_info:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	.pad #16
	mov	r5, r0
	ldr	r3, .L898
	mov	r4, r1
	mov	r6, r2
	mov	r8, #0
.L824:
	ldr	r2, [r3]
	cbz	r2, .L822
	ldr	r2, [r3, #4]
	cmp	r6, r2
	bne	.L822
	ldr	r3, .L898+4
	movw	r2, #36844
	add	r3, r3, r8, lsl #4
	ldr	r3, [r3, r2]
	adds	r2, r3, #1
	beq	.L823
	cmp	r3, #0
	it	le
	movle	r8, #-1
.L823:
	cbnz	r5, .L825
.L897:
	movs	r0, #0
.L821:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L822:
	add	r8, r8, #1
	adds	r3, r3, #16
	cmp	r8, #16
	bne	.L824
	mov	r8, #-1
	b	.L823
.L825:
	cmp	r4, #0
	beq	.L897
	ldr	r3, [r5, #620]
	str	r3, [r4]
	ldr	r3, [r5, #624]
	str	r3, [r4, #4]
	ldr	r1, [r5, #628]
	ldr	r0, [r5, #640]
	bl	to_frame_hor_stride
	ldrb	r2, [r4, #96]	@ zero_extendqisi2
	cmp	r6, #0
	str	r0, [r4, #8]
	ldr	r3, [r5, #632]
	str	r3, [r4, #12]
	ldr	r3, [r5, #584]
	asr	r3, r3, #3
	bfi	r2, r3, #0, #1
	strb	r2, [r4, #96]
	blt	.L829
	ldrd	r2, [r5, #672]
	ldr	r7, .L898+4
	strd	r2, [r4, #40]
	ldr	r3, [r5, #668]
	str	r3, [r4, #80]
	movs	r3, #0
	str	r3, [r4, #84]
	add	r3, r7, r6, lsl #2
	ldr	r3, [r3, #220]
	cbz	r3, .L829
	ldrd	r2, [r5, #672]
	ldr	r1, [r5, #668]
	orrs	r0, r2, r3
	bne	.L831
	cbz	r1, .L832
.L831:
	adds	r2, r1, #1
	movs	r3, #0
.L832:
	strd	r2, [r4, #80]
	ldrd	r2, [r5, #672]
	orrs	r3, r2, r3
	bne	.L833
	ldr	r3, [r5, #668]
	cmp	r3, #0
	bne	.L833
.L836:
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r9, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [r7, #352]
	cmp	r3, #0
	bne	.L834
.L835:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r9	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
.L829:
	cmp	r6, #15
	mov	r3, #0
	strd	r3, r3, [r4, #20]
	bhi	.L838
	ldr	r2, .L898+4
	movs	r3, #24
	mla	r3, r3, r6, r2
	movw	r2, #36452
	ldr	r2, [r3, r2]
	cmp	r2, r6
	bne	.L838
	movw	r2, #36456
	ldr	r2, [r3, r2]
	str	r2, [r4, #20]
	movw	r2, #36460
	ldr	r3, [r3, r2]
	str	r3, [r4, #24]
.L838:
	movs	r3, #0
	str	r8, [r4, #48]
	str	r3, [r4, #52]
	mov	r0, r6
	str	r3, [r4, #60]
	mov	r7, #2256
	bl	get_venc_node
	muls	r7, r6, r7
	mov	r1, r0
	cmp	r0, #0
	bne	.L839
.L841:
	movs	r3, #0
	str	r3, [r4, #52]
.L840:
	cmp	r8, #-1
	beq	.L842
	mov	r0, r8
	bl	get_venc_node
	mov	r1, r0
	cmp	r0, #0
	bne	.L843
.L844:
	movs	r3, #0
	str	r3, [r4, #60]
.L842:
	ldr	r3, [r5]
	ldr	r2, .L898+8
	str	r3, [r4, #56]
	add	r0, r2, #788
	ldr	r1, [r5, #640]
	movs	r3, #0
.L847:
	ldr	r7, [r0, r3, lsl #3]
	cmp	r1, r7
	bne	.L845
	add	r3, r2, r3, lsl #3
	ldr	r3, [r3, #792]
.L846:
	ldr	r7, .L898+4
	str	r3, [r4, #28]
	add	r3, r7, r6, lsl #2
	ldr	r3, [r3, #220]
	cmp	r3, #0
	bne	.L859
	ldr	r3, [r5, #584]
	tst	r3, #4
	ite	eq
	moveq	r3, #1
	movne	r3, #0
.L848:
	cmp	r6, #7
	str	r3, [r4, #64]
	mov	r3, #0
	str	r3, [r4, #88]
	bhi	.L897
	mov	r3, #980
	movw	r2, #37100
	mla	r3, r3, r6, r7
	ldr	r2, [r3, r2]
	cbnz	r2, .L849
	movw	r2, #37104
	ldr	r3, [r3, r2]
	cbz	r3, .L850
.L849:
	movw	r1, #5500
	movw	r0, #4500
	bl	usleep_range
.L850:
	mov	r8, #980
	movs	r2, #112
	mul	r8, r8, r6
	movs	r1, #0
	add	r9, r8, #37632
	add	r9, r9, #192
	add	r0, r7, r9
	bl	memset
	add	r3, r7, r8
	movw	r2, #37100
	ldr	r2, [r3, r2]
	cbz	r2, .L851
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r0, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	movw	r1, #37812
	ldr	r2, [r5, #668]
	ldr	r1, [r3, r1]
	cmp	r1, r2
	beq	.L860
	movw	r1, #37820
	ldr	r3, [r3, r1]
	cmp	r3, r2
	bne	.L853
	movs	r1, #1
.L852:
	mov	r2, #980
	add	r3, r1, #89
	muls	r2, r6, r2
	movw	ip, #37096
	movw	r10, #37824
	add	r3, r2, r3, lsl #3
	add	r3, r3, r7
	ldr	r3, [r3, ip]
	ldr	lr, [r3, #448]
	movs	r3, #56
	muls	r3, r1, r3
	add	ip, r3, r2
	add	r3, r3, r9
	add	ip, ip, r7
	add	r2, r2, r7
	add	r3, r3, r7
	str	lr, [ip, r10]
	str	r3, [r4, #88]
	movw	r3, #37936
	str	r1, [r2, r3]
.L853:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r0	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
.L851:
	mov	r3, #980
	movw	r2, #37104
	mla	r3, r3, r6, r7
	ldr	r3, [r3, r2]
	cmp	r3, #0
	beq	.L897
	.syntax unified
@ 29 "./arch/arm/include/asm/irqflags.h" 1
		mrs	r1, cpsr	@ arch_local_irq_save
	cpsid	i
@ 0 "" 2
	.thumb
	.syntax unified
	add	r8, r8, #37120
	ldr	r5, [r5, #668]
	add	r8, r8, #212
	movs	r0, #0
	add	r8, r8, r7
	mov	ip, #52
.L856:
	mul	r2, ip, r0
	ldr	r3, [r8, r2]
	cmp	r5, r3
	bne	.L854
	mov	r3, #980
	movw	r5, #37284
	muls	r6, r3, r6
	movw	r3, #37936
	adds	r0, r7, r6
	add	r2, r2, r6
	add	r2, r2, r7
	ldr	r0, [r0, r3]
	movs	r3, #56
	ldr	r5, [r2, r5]
	movw	r2, #37832
	muls	r3, r0, r3
	adds	r0, r3, r6
	add	r3, r3, r9
	add	r0, r0, r7
	add	r7, r7, r3
	str	r5, [r0, r2]
	str	r7, [r4, #88]
.L855:
	.syntax unified
@ 171 "./arch/arm/include/asm/irqflags.h" 1
		msr	cpsr_c, r1	@ local_irq_restore
@ 0 "" 2
	.thumb
	.syntax unified
	b	.L897
.L833:
	bl	mcu_get_wrap_status
	cmp	r0, #2
	beq	.L836
	mov	r0, #-1
	b	.L821
.L834:
	mov	r0, r6
	bl	get_venc_node
	ldr	r1, [r7, #352]
	ldr	r3, [r0, #288]
	ldr	r0, [r3]
	bl	mpi_queue_push_obj
	cbz	r0, .L837
	movs	r3, #0
	str	r3, [r7, #352]
	b	.L835
.L837:
	ldr	r1, [r7, #352]
	movs	r0, #4
	ldrd	r2, [r1, #672]
	strd	r2, [sp, #8]
	ldr	r3, [r1, #668]
	movs	r1, #2
	ldr	r2, .L898+12
	str	r3, [sp, #4]
	movw	r3, #1358
	str	r3, [sp]
	ldr	r3, .L898+16
	bl	vlog
	b	.L835
.L899:
	.align	2
.L898:
	.word	g_venc_dev+36836
	.word	g_venc_dev
	.word	.LANCHOR0
	.word	.LC57
	.word	.LANCHOR0+1036
.L839:
	ldr	r10, .L900
	add	r9, r7, #356
	add	r9, r9, r10
	add	r10, r10, r7
	mov	r0, r9
	bl	set_osd_data
	ldr	r3, [r10, #360]
	cmp	r3, #0
	beq	.L841
	str	r9, [r4, #52]
	b	.L840
.L843:
	ldr	r8, .L900
	addw	r7, r7, #1484
	add	r7, r7, r8
	mov	r0, r7
	bl	set_osd_data
	mov	r3, #2256
	mla	r3, r3, r6, r8
	ldr	r3, [r3, #1488]
	cmp	r3, #0
	beq	.L844
	str	r7, [r4, #60]
	b	.L842
.L845:
	adds	r3, r3, #1
	cmp	r3, #31
	bne	.L847
	mov	r3, #-1
	b	.L846
.L859:
	movs	r3, #0
	b	.L848
.L860:
	movs	r1, #0
	b	.L852
.L854:
	adds	r0, r0, #1
	cmp	r0, #10
	bne	.L856
	b	.L855
.L901:
	.align	2
.L900:
	.word	g_venc_dev
	.fnend
	.size	get_mpi_buf_frm_info, .-get_mpi_buf_frm_info
	.align	1
	.global	venc_probe
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_probe, %function
venc_probe:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	.pad #8
	mov	r6, r0
	ldr	r4, .L904
	movs	r1, #0
	ldr	r2, .L904+4
	ldr	r5, .L904+8
	mov	r0, r4
	bl	memset
	movs	r2, #16
	mov	r1, #-1
	ldr	r0, .L904+12
	bl	memset
	mov	r1, #3264
	mov	r0, r6
	bl	kstrdup
	mov	r2, r6
	movs	r1, #8
	movs	r3, #24
	str	r5, [r4, #188]
	str	r3, [r4, #192]
	str	r4, [r4, #164]
	str	r0, [r4]
	adds	r0, r4, #4
	bl	mpi_dev_register
	ldr	r3, .L904+16
	add	r1, r5, #480
	movs	r2, #0
	adds	r0, r4, #4
	str	r3, [r4, #72]
	ldr	r3, .L904+20
	str	r3, [r4, #80]
	ldr	r3, .L904+24
	str	r3, [r4, #84]
	bl	mpi_sysfs_dev_add
	add	r3, r4, #172
	add	r2, r4, #200
	str	r3, [r4, #172]
	mov	r1, r4
	str	r3, [r4, #176]
	movs	r3, #0
	strd	r2, r2, [r4, #200]
	mov	r2, #-1
	str	r3, [r4, #196]
	str	r3, [r4, #180]
	ldr	r0, .L904+28
	ldr	r3, .L904+32
	bl	kthread_create_on_node
	cmn	r0, #4096
	mov	r5, r0
	bhi	.L903
	bl	wake_up_process
.L903:
	movs	r1, #4
	str	r5, [sp, #4]
	movw	r3, #2499
	ldr	r2, .L904+36
	str	r3, [sp]
	mov	r0, r1
	ldr	r3, .L904+40
	str	r5, [r4, #168]
	bl	vlog
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L905:
	.align	2
.L904:
	.word	g_venc_dev
	.word	77800
	.word	.LANCHOR0+1060
	.word	g_venc_dev+44948
	.word	venc_create_ctx
	.word	venc_destroy_ctx
	.word	venc_handle_message
	.word	venc_thread_fn
	.word	.LC9
	.word	.LC58
	.word	.LANCHOR0+1668
	.fnend
	.size	venc_probe, .-venc_probe
	.align	1
	.global	venc_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_shutdown, %function
venc_shutdown:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	.save {r4, lr}
	.pad #8
	ldr	r4, .L911
	ldr	r3, [r4, #168]
	cbz	r3, .L907
	cmn	r3, #4096
	bhi	.L907
	add	r0, r4, #196
	movs	r3, #1
	str	r3, [r4, #180]
	bl	up
	ldr	r3, [r4, #168]
	movs	r1, #4
	ldr	r2, .L911+4
	mov	r0, r1
	str	r3, [sp, #4]
	movw	r3, #2510
	str	r3, [sp]
	ldr	r3, .L911+8
	bl	vlog
	ldr	r0, [r4, #168]
	bl	kthread_stop
	ldr	r3, [r4, #168]
	movs	r1, #4
	ldr	r2, .L911+12
	mov	r0, r1
	str	r3, [sp, #4]
	mov	r3, #2512
	str	r3, [sp]
	ldr	r3, .L911+8
	bl	vlog
	movs	r3, #0
	str	r3, [r4, #168]
.L907:
	ldr	r4, .L911+16
	mov	r0, r4
	bl	mpi_sysfs_dev_remove
	mov	r0, r4
	bl	mpi_dev_unregister
	ldr	r0, [r4, #-4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	kfree
.L912:
	.align	2
.L911:
	.word	g_venc_dev
	.word	.LC59
	.word	.LANCHOR0+1679
	.word	.LC60
	.word	g_venc_dev+4
	.fnend
	.size	venc_shutdown, .-venc_shutdown
	.section	.init.text,"ax",%progbits
	.align	1
	.global	venc_init
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_init, %function
venc_init:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	ldr	r4, .L914
	ldr	r0, .L914+4
	bl	venc_probe
	add	r0, r4, #68
	mov	r1, r4
	bl	vmpi_register_fn2vcocdec
	mov	r0, r4
	bl	register_vmpibuf_func_to_pp
	movs	r0, #0
	pop	{r4, pc}
.L915:
	.align	2
.L914:
	.word	.LANCHOR2
	.word	.LC9
	.fnend
	.size	venc_init, .-venc_init
	.section	.exit.text,"ax",%progbits
	.align	1
	.global	venc_exit
	.syntax unified
	.thumb
	.thumb_func
	.fpu softvfp
	.type	venc_exit, %function
venc_exit:
	.fnstart
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	vmpi_unregister_fn2vcocdec
	bl	unregister_vmpibuf_func_pp
	pop	{r3, lr}
	b	venc_shutdown
	.fnend
	.size	venc_exit, .-venc_exit
	.global	gmpi_buf_ops
	.global	gmpidev_ops
	.global	g_venc_dev
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__func__.38948, %object
	.size	__func__.38948, 25
__func__.38948:
	.ascii	"venc_node_pp_get_md_attr\000"
	.type	__func__.38955, %object
	.size	__func__.38955, 20
__func__.38955:
	.ascii	"venc_node_enable_tb\000"
	.type	__func__.38962, %object
	.size	__func__.38962, 18
__func__.38962:
	.ascii	"venc_node_tb_bind\000"
	.type	__func__.38970, %object
	.size	__func__.38970, 21
__func__.38970:
	.ascii	"venc_node_tb_request\000"
	.type	__func__.38510, %object
	.size	__func__.38510, 14
__func__.38510:
	.ascii	"vcodec_notify\000"
	.type	__func__.38488, %object
	.size	__func__.38488, 22
__func__.38488:
	.ascii	"vcodec_set_intra_info\000"
	.type	__func__.38576, %object
	.size	__func__.38576, 14
__func__.38576:
	.ascii	"mpi_buf_unref\000"
	.type	__func__.38748, %object
	.size	__func__.38748, 17
__func__.38748:
	.ascii	"venc_node_create\000"
	.type	__func__.38758, %object
	.size	__func__.38758, 17
__func__.38758:
	.ascii	"venc_node_delete\000"
	.type	__func__.38774, %object
	.size	__func__.38774, 16
__func__.38774:
	.ascii	"venc_node_start\000"
	.type	__func__.38377, %object
	.size	__func__.38377, 15
__func__.38377:
	.ascii	"send_first_buf\000"
	.type	__func__.38902, %object
	.size	__func__.38902, 19
__func__.38902:
	.ascii	"venc_node_pp_start\000"
	.type	__func__.38780, %object
	.size	__func__.38780, 15
__func__.38780:
	.ascii	"venc_node_stop\000"
	.type	__func__.38815, %object
	.size	__func__.38815, 26
__func__.38815:
	.ascii	"venc_node_set_vcodec_attr\000"
	.type	__func__.38823, %object
	.size	__func__.38823, 26
__func__.38823:
	.ascii	"venc_node_get_vcodec_attr\000"
	.type	__func__.38791, %object
	.size	__func__.38791, 21
__func__.38791:
	.ascii	"venc_node_send_frame\000"
	.type	__func__.38913, %object
	.size	__func__.38913, 24
__func__.38913:
	.ascii	"venc_node_pp_send_frame\000"
	.type	__func__.38870, %object
	.size	__func__.38870, 20
__func__.38870:
	.ascii	"venc_node_pp_create\000"
	.type	__func__.38890, %object
	.size	__func__.38890, 20
__func__.38890:
	.ascii	"venc_node_pp_delete\000"
	.type	__func__.39045, %object
	.size	__func__.39045, 13
__func__.39045:
	.ascii	"venc_release\000"
	.type	__func__.38989, %object
	.size	__func__.38989, 11
__func__.38989:
	.ascii	"venc_ioctl\000"
	.type	__func__.38427, %object
	.size	__func__.38427, 28
__func__.38427:
	.ascii	"venc_handle_node_pp_message\000"
	.type	__func__.38502, %object
	.size	__func__.38502, 23
__func__.38502:
	.ascii	"vcodec_notify_drop_frm\000"
	.type	__func__.38831, %object
	.size	__func__.38831, 20
__func__.38831:
	.ascii	"venc_node_set_combo\000"
	.type	__func__.38840, %object
	.size	__func__.38840, 19
__func__.38840:
	.ascii	"venc_node_set_snap\000"
	.type	__func__.38854, %object
	.size	__func__.38854, 24
__func__.38854:
	.ascii	"venc_node_set_framerate\000"
	.type	__func__.38736, %object
	.size	__func__.38736, 16
__func__.38736:
	.ascii	"venc_node_check\000"
	.type	__func__.38729, %object
	.size	__func__.38729, 17
__func__.38729:
	.ascii	"venc_get_version\000"
	.type	__func__.38799, %object
	.size	__func__.38799, 19
__func__.38799:
	.ascii	"venc_node_set_crop\000"
	.type	__func__.38807, %object
	.size	__func__.38807, 19
__func__.38807:
	.ascii	"venc_node_get_crop\000"
	.type	__func__.38939, %object
	.size	__func__.38939, 25
__func__.38939:
	.ascii	"venc_node_pp_set_md_attr\000"
	.type	__func__.39030, %object
	.size	__func__.39030, 10
__func__.39030:
	.ascii	"venc_open\000"
	.type	__func__.38924, %object
	.size	__func__.38924, 24
__func__.38924:
	.ascii	"venc_node_pp_get_result\000"
	.type	__func__.39077, %object
	.size	__func__.39077, 15
__func__.39077:
	.ascii	"venc_thread_fn\000"
	.type	__func__.38312, %object
	.size	__func__.38312, 18
__func__.38312:
	.ascii	"to_osd_invert_cfg\000"
	.space	1
	.type	CSWTCH.97, %object
	.size	CSWTCH.97, 68
CSWTCH.97:
	.word	65551
	.word	65551
	.word	65550
	.word	65550
	.word	-1
	.word	-1
	.word	65546
	.word	65546
	.word	65546
	.word	65546
	.word	65551
	.word	65551
	.word	65550
	.word	65550
	.word	-1
	.word	-1
	.word	17
	.type	__func__.38249, %object
	.size	__func__.38249, 20
__func__.38249:
	.ascii	"to_osd_alpha_source\000"
	.type	__func__.38393, %object
	.size	__func__.38393, 25
__func__.38393:
	.ascii	"venc_handle_node_message\000"
	.space	3
	.type	fmt, %object
	.size	fmt, 248
fmt:
	.word	0
	.word	0
	.word	1
	.word	1
	.word	2
	.word	2
	.word	3
	.word	3
	.word	4
	.word	4
	.word	5
	.word	5
	.word	6
	.word	5
	.word	7
	.word	6
	.word	8
	.word	7
	.word	9
	.word	8
	.word	10
	.word	10
	.word	12
	.word	13
	.word	13
	.word	14
	.word	15
	.word	15
	.word	16
	.word	16
	.word	17
	.word	9
	.word	18
	.word	11
	.word	65536
	.word	65536
	.word	65537
	.word	65537
	.word	65538
	.word	65538
	.word	65539
	.word	65539
	.word	65540
	.word	65540
	.word	65541
	.word	65541
	.word	65542
	.word	65542
	.word	65543
	.word	65543
	.word	65544
	.word	65544
	.word	65545
	.word	65545
	.word	65552
	.word	65546
	.word	65553
	.word	65547
	.word	65554
	.word	65548
	.word	65555
	.word	65549
	.type	__func__.38687, %object
	.size	__func__.38687, 21
__func__.38687:
	.ascii	"get_mpi_buf_frm_info\000"
	.space	3
	.type	venc_ioctls, %object
	.size	venc_ioctls, 480
venc_ioctls:
	.word	-1068735232
	.word	0
	.word	venc_get_version
	.word	.LC61
	.word	0
	.word	-1072667391
	.word	0
	.word	venc_node_create
	.word	.LC62
	.word	0
	.word	1074029826
	.word	0
	.word	venc_node_delete
	.word	.LC63
	.word	0
	.word	1076126979
	.word	0
	.word	venc_node_start
	.word	.LC64
	.word	0
	.word	1079796996
	.word	0
	.word	venc_node_send_frame
	.word	.LC65
	.word	0
	.word	1075340549
	.word	0
	.word	venc_node_set_crop
	.word	.LC66
	.word	0
	.word	1074554118
	.word	0
	.word	venc_node_set_combo
	.word	.LC67
	.word	0
	.word	1074554119
	.word	0
	.word	venc_node_set_snap
	.word	.LC68
	.word	0
	.word	-1069783800
	.word	0
	.word	venc_node_pp_create
	.word	.LC69
	.word	0
	.word	1074029833
	.word	0
	.word	venc_node_pp_delete
	.word	.LC70
	.word	0
	.word	1074029834
	.word	0
	.word	venc_node_pp_start
	.word	.LC71
	.word	0
	.word	1079797003
	.word	0
	.word	venc_node_pp_send_frame
	.word	.LC72
	.word	0
	.word	-1071618804
	.word	0
	.word	venc_node_pp_get_result
	.word	.LC73
	.word	0
	.word	1074029837
	.word	0
	.word	venc_node_enable_tb
	.word	.LC74
	.word	0
	.word	1074291982
	.word	0
	.word	venc_node_tb_bind
	.word	.LC75
	.word	0
	.word	1074029839
	.word	0
	.word	venc_node_tb_request
	.word	.LC76
	.word	0
	.word	-1072143088
	.word	0
	.word	venc_node_get_crop
	.word	.LC77
	.word	0
	.word	1077699857
	.word	0
	.word	venc_node_set_vcodec_attr
	.word	.LC78
	.word	0
	.word	-1069783790
	.word	0
	.word	venc_node_get_vcodec_attr
	.word	.LC79
	.word	0
	.word	-1071356653
	.word	0
	.word	venc_node_pp_set_md_attr
	.word	.LC80
	.word	0
	.word	-1071356652
	.word	0
	.word	venc_node_pp_get_md_attr
	.word	.LC81
	.word	0
	.word	1074816277
	.word	0
	.word	venc_node_check
	.word	.LC82
	.word	0
	.word	1074816278
	.word	0
	.word	venc_node_set_framerate
	.word	.LC83
	.word	0
	.word	1074029847
	.word	0
	.word	venc_node_stop
	.word	.LC84
	.word	0
	.type	venc_driver_fops, %object
	.size	venc_driver_fops, 128
venc_driver_fops:
	.word	0
	.space	4
	.word	0
	.space	24
	.word	venc_poll
	.word	venc_ioctl
	.word	venc_compat_ioctl
	.word	0
	.space	4
	.word	venc_open
	.space	4
	.word	venc_release
	.space	60
	.type	__func__.39171, %object
	.size	__func__.39171, 11
__func__.39171:
	.ascii	"venc_probe\000"
	.type	__func__.39177, %object
	.size	__func__.39177, 14
__func__.39177:
	.ascii	"venc_shutdown\000"
	.data
	.align	2
	.set	.LANCHOR2,. + 0
	.type	gmpi_buf_ops, %object
	.size	gmpi_buf_ops, 68
gmpi_buf_ops:
	.word	mpi_buf_alloc
	.word	mpi_buf_map
	.word	mpi_buf_unmap
	.word	mpi_buf_ref
	.word	mpi_buf_unref
	.word	mpi_buf_get_dmabuf
	.word	mpi_buf_get_paddr
	.word	mpi_buffer_queue_create
	.word	mpi_buffer_queue_destroy
	.word	mpi_buffer_queue_push
	.word	mpi_buffer_queue_pop
	.word	dma_buf_import_mpi_buf
	.word	get_mpi_buf_frm_info
	.word	mpi_buffer_pool_create
	.word	mpi_buffer_pool_destroy
	.word	mpi_buffer_pool_request_buf
	.word	mpi_buffer_pool_get_free_num
	.type	gmpidev_ops, %object
	.size	gmpidev_ops, 36
gmpidev_ops:
	.word	vcodec_create_dev
	.word	vcodec_destory_dev
	.word	vcodec_handle_message
	.word	vcodec_get_chnl_ctx
	.word	vcodec_get_chnl_id
	.word	vcodec_get_chnl_type
	.word	vcodec_set_intra_info
	.word	vcodec_notify_drop_frm
	.word	vcodec_notify
	.bss
	.align	3
	.set	.LANCHOR1,. + 0
	.type	__key.38871, %object
	.size	__key.38871, 0
__key.38871:
	.type	__func____LINE__.38413, %object
	.size	__func____LINE__.38413, 4
__func____LINE__.38413:
	.space	4
	.space	4
	.type	g_venc_dev, %object
	.size	g_venc_dev, 77800
g_venc_dev:
	.space	77800
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\033[1;31mstruct venc_pp_md_attr mismatching\033[0m"
	.ascii	"\000"
.LC1:
	.ascii	"\033[1;31mchnId %d need less than %d\033[0m\000"
.LC2:
	.ascii	"\033[1;31mchnId %d and %d need less than %d\033[0m\000"
.LC3:
	.ascii	"wrap trigger again, seq: %llu\000"
.LC4:
	.ascii	"wrap trigger again fail, seq: %llu\000"
.LC5:
	.ascii	"chn %d wrap trigger again\000"
.LC6:
	.ascii	"chn %d wrap trigger again fail\000"
.LC7:
	.ascii	"\033[1;31mrequest thumbnail more than %d\033[0m\000"
.LC8:
	.ascii	"valloc\000"
.LC9:
	.ascii	"venc\000"
.LC10:
	.ascii	"buf(%d)\000"
.LC11:
	.ascii	"rkv_enc\000"
.LC12:
	.ascii	"\033[1;31mstruct venc_info mismatching\033[0m\000"
.LC13:
	.ascii	"\033[1;31merror getting vdev  %p\033[0m\000"
.LC14:
	.ascii	"\033[1;31m====== error create venc node\033[0m\000"
.LC15:
	.ascii	"\0013%s[%d] struct venc_frame mismatching\000"
.LC16:
	.ascii	"ch = %d, warp enable = %d, wrap line = %d\000"
.LC17:
	.ascii	"\033[1;32msend first buf to venc %d, %d, %d ,%d\033"
	.ascii	"[0m\000"
.LC18:
	.ascii	"\033[1;31msend first buf to venc fail: queue is NUL"
	.ascii	"L!\033[0m\000"
.LC19:
	.ascii	"\033[1;31msend first buf to venc fail: push queue e"
	.ascii	"rror!\033[0m\000"
.LC20:
	.ascii	"\033[1;31mstruct venc_frame mismatching\033[0m\000"
.LC21:
	.ascii	"\033[1;31mchnId %d send frame fail: node %px, enc_d"
	.ascii	"ev %px, frameFd %d\033[0m\000"
.LC22:
	.ascii	"\033[1;31mchnId %d send frame fail: pp_node %px, en"
	.ascii	"c_dev %px, frameFd %d\033[0m\000"
.LC23:
	.ascii	"\033[1;31mstruct venc_pp_info mismatching\033[0m\000"
.LC24:
	.ascii	"\033[1;31mchnId %d is exist!\033[0m\000"
.LC25:
	.ascii	"&pp->wait\000"
.LC26:
	.ascii	"\033[1;31merror\033[0m\000"
.LC27:
	.ascii	"\033[1;31m====== error create venc pp node\033[0m\000"
.LC28:
	.ascii	"%s %d\000"
.LC29:
	.ascii	"======error: index = %d\000"
.LC30:
	.ascii	"======error: ioctl is null\000"
.LC31:
	.ascii	"======error venc ioctl\000"
.LC32:
	.ascii	"\033[1;31mchn %d error!\033[0m\000"
.LC33:
	.ascii	"venc_pp(%s-%d) buf(%d) ready, pending: %d\000"
.LC34:
	.ascii	"venc(%s-%d) drop buf(%d)\000"
.LC35:
	.ascii	"\033[1;31mstruct venc_combo mismatching\033[0m\000"
.LC36:
	.ascii	"\033[1;31mstruct venc_snap mismatching\033[0m\000"
.LC37:
	.ascii	"\033[1;31mstruct venc_framerate mismatching\033[0m\000"
.LC38:
	.ascii	"\033[1;32mvdev->wrap_in %d, vdev->wrap_out %d\012\033"
	.ascii	"[0m\000"
.LC39:
	.ascii	"\033[1;31mstruct venc_version mismatching\033[0m\000"
.LC40:
	.ascii	"\033[1;31mstruct venc_crop mismatching\033[0m\000"
.LC41:
	.ascii	"\033[1;31mdata alloc failed!\012\033[0m\000"
.LC42:
	.ascii	"\033[1;31mstruct venc_pp_result mismatching\033[0m\000"
.LC43:
	.ascii	"%s register ok = %p\000"
.LC44:
	.ascii	"\033[1;32mthread exit\012\033[0m\000"
.LC45:
	.ascii	"Inverted cells do not support size\012\000"
.LC46:
	.ascii	"\033[1;31mcreate light lut failed!\033[0m\000"
.LC47:
	.ascii	"rbuv_swap not support\000"
.LC48:
	.ascii	"alpha_swap not support\000"
.LC49:
	.ascii	"\033[1;31merror format!\033[0m\000"
.LC50:
	.ascii	"\033[1;31mchn %d queue is NULL!\033[0m\000"
.LC51:
	.ascii	"\033[1;32mseq lost = %d, %d\033[0m\000"
.LC52:
	.ascii	"\033[1;31mwrap mode lost buf, seq = %d\033[0m\000"
.LC53:
	.ascii	"\033[1;32mvenc lost a buf pts = %d\033[0m\000"
.LC54:
	.ascii	"\033[1;32mstart wrap buf: %d, %d, %d ,%d, seq_id = "
	.ascii	"%d\033[0m\000"
.LC55:
	.ascii	"wrap trigger fail, seq: %d, result %d\000"
.LC56:
	.ascii	"venc(%s-%d) buf(%d) ready, pending: %d\000"
.LC57:
	.ascii	"\033[1;31mre send a buf fail seq = %d, pts = %d\033"
	.ascii	"[0m\000"
.LC58:
	.ascii	"\033[1;32mcreate thread %p\012\033[0m\000"
.LC59:
	.ascii	"\033[1;32mstop thread %p\012\033[0m\000"
.LC60:
	.ascii	"\033[1;32mstop thread %p ok\012\033[0m\000"
.LC61:
	.ascii	"VENC_IOCTL_VERSION\000"
.LC62:
	.ascii	"VENC_IOCTL_NODE_CREATE\000"
.LC63:
	.ascii	"VENC_IOCTL_NODE_DELETE\000"
.LC64:
	.ascii	"VENC_IOCTL_NODE_START\000"
.LC65:
	.ascii	"VENC_IOCTL_NODE_SEND_FRAME\000"
.LC66:
	.ascii	"VENC_IOCTL_NODE_SET_CROP\000"
.LC67:
	.ascii	"VENC_IOCTL_NODE_SET_COMBO\000"
.LC68:
	.ascii	"VENC_IOCTL_NODE_SET_SNAP\000"
.LC69:
	.ascii	"VENC_IOCTL_NODE_PP_CREATE\000"
.LC70:
	.ascii	"VENC_IOCTL_NODE_PP_DELETE\000"
.LC71:
	.ascii	"VENC_IOCTL_NODE_PP_START\000"
.LC72:
	.ascii	"VENC_IOCTL_NODE_PP_SEND_FRAME\000"
.LC73:
	.ascii	"VENC_IOCTL_NODE_PP_GET_RESULT\000"
.LC74:
	.ascii	"VENC_IOCTL_NODE_ENABLE_TB\000"
.LC75:
	.ascii	"VENC_IOCTL_NODE_TB_BIND\000"
.LC76:
	.ascii	"VENC_IOCTL_NODE_TB_REQUEST\000"
.LC77:
	.ascii	"VENC_IOCTL_NODE_GET_CROP\000"
.LC78:
	.ascii	"VENC_IOCTL_NODE_SET_VCODEC_ATTR\000"
.LC79:
	.ascii	"VENC_IOCTL_NODE_GET_VCODEC_ATTR\000"
.LC80:
	.ascii	"VENC_IOCTL_NODE_PP_SET_MD_ATTR\000"
.LC81:
	.ascii	"VENC_IOCTL_NODE_PP_GET_MD_ATTR\000"
.LC82:
	.ascii	"VENC_IOCTL_NODE_CHECK\000"
.LC83:
	.ascii	"VENC_IOCTL_NODE_SET_FRAMERATE\000"
.LC84:
	.ascii	"VENC_IOCTL_NODE_STOP\000"
	.ident	"GCC: (crosstool-NG 1.24.0) 8.3.0"
	.section	.note.GNU-stack,"",%progbits
