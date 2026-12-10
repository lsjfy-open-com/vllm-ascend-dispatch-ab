
neon/libfla_npu_stable.so:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

000000000003ca10 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE>:
   3ca10:	b4001160 	cbz	x0, 3cc3c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x22c>
   3ca14:	a9b67bfd 	stp	x29, x30, [sp, #-160]!
   3ca18:	910003fd 	mov	x29, sp
   3ca1c:	52800022 	mov	w2, #0x1                   	// #1
   3ca20:	a90153f3 	stp	x19, x20, [sp, #16]
   3ca24:	aa0103f3 	mov	x19, x1
   3ca28:	910103e1 	add	x1, sp, #0x40
   3ca2c:	aa0003f4 	mov	x20, x0
   3ca30:	39000262 	strb	w2, [x19]
   3ca34:	f90023ff 	str	xzr, [sp, #64]
   3ca38:	97ff275e 	bl	67b0 <aoti_torch_get_data_ptr@plt>
   3ca3c:	350013c0 	cbnz	w0, 3ccb4 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x2a4>
   3ca40:	91004261 	add	x1, x19, #0x10
   3ca44:	aa1403e0 	mov	x0, x20
   3ca48:	97ff279e 	bl	68c0 <aoti_torch_get_dim@plt>
   3ca4c:	35001a80 	cbnz	w0, 3cd9c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x38c>
   3ca50:	910123e1 	add	x1, sp, #0x48
   3ca54:	aa1403e0 	mov	x0, x20
   3ca58:	a904ffff 	stp	xzr, xzr, [sp, #72]
   3ca5c:	97ff28ad 	bl	6d10 <aoti_torch_get_sizes@plt>
   3ca60:	350018e0 	cbnz	w0, 3cd7c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x36c>
   3ca64:	910143e1 	add	x1, sp, #0x50
   3ca68:	aa1403e0 	mov	x0, x20
   3ca6c:	97ff2701 	bl	6670 <aoti_torch_get_strides@plt>
   3ca70:	a9025bf5 	stp	x21, x22, [sp, #32]
   3ca74:	35001760 	cbnz	w0, 3cd60 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x350>
   3ca78:	f9400a62 	ldr	x2, [x19, #16]
   3ca7c:	f94027e1 	ldr	x1, [sp, #72]
   3ca80:	91006260 	add	x0, x19, #0x18
   3ca84:	9100c275 	add	x21, x19, #0x30
   3ca88:	8b020c22 	add	x2, x1, x2, lsl #3
   3ca8c:	97ffe3bd 	bl	35980 <_ZNSt6vectorIlSaIlEE13_M_assign_auxIPlEEvT_S4_St20forward_iterator_tag.isra.0>
   3ca90:	f9400a62 	ldr	x2, [x19, #16]
   3ca94:	f9402be1 	ldr	x1, [sp, #80]
   3ca98:	aa1503e0 	mov	x0, x21
   3ca9c:	8b020c22 	add	x2, x1, x2, lsl #3
   3caa0:	97ffe3b8 	bl	35980 <_ZNSt6vectorIlSaIlEE13_M_assign_auxIPlEEvT_S4_St20forward_iterator_tag.isra.0>
   3caa4:	91012261 	add	x1, x19, #0x48
   3caa8:	aa1403e0 	mov	x0, x20
   3caac:	97ff2885 	bl	6cc0 <aoti_torch_get_storage_offset@plt>
   3cab0:	350014a0 	cbnz	w0, 3cd44 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x334>
   3cab4:	910163e1 	add	x1, sp, #0x58
   3cab8:	aa1403e0 	mov	x0, x20
   3cabc:	f9002fff 	str	xzr, [sp, #88]
   3cac0:	97ff27dc 	bl	6a30 <aoti_torch_get_storage_size@plt>
   3cac4:	35001320 	cbnz	w0, 3cd28 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x318>
   3cac8:	91016261 	add	x1, x19, #0x58
   3cacc:	aa1403e0 	mov	x0, x20
   3cad0:	97ff284c 	bl	6c00 <aoti_torch_get_dtype@plt>
   3cad4:	350011c0 	cbnz	w0, 3cd0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x2fc>
   3cad8:	b9405a76 	ldr	w22, [x19, #88]
   3cadc:	710016df 	cmp	w22, #0x5
   3cae0:	54000e20 	b.eq	3cca4 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x294>  // b.none
   3cae4:	5400064d 	b.le	3cbac <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x19c>
   3cae8:	71001edf 	cmp	w22, #0x7
   3caec:	54000e00 	b.eq	3ccac <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x29c>  // b.none
   3caf0:	54000b2d 	b.le	3cc54 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x244>
   3caf4:	d2800022 	mov	x2, #0x1                   	// #1
   3caf8:	71002edf 	cmp	w22, #0xb
   3cafc:	54000080 	b.eq	3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>  // b.none
   3cb00:	d2800042 	mov	x2, #0x2                   	// #2
   3cb04:	71003edf 	cmp	w22, #0xf
   3cb08:	54000641 	b.ne	3cbd0 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x1c0>  // b.any
   3cb0c:	f9402fe3 	ldr	x3, [sp, #88]
   3cb10:	f94023e5 	ldr	x5, [sp, #64]
   3cb14:	91017261 	add	x1, x19, #0x5c
   3cb18:	aa1403e0 	mov	x0, x20
   3cb1c:	f9402664 	ldr	x4, [x19, #72]
   3cb20:	9ac20c63 	sdiv	x3, x3, x2
   3cb24:	9b049442 	msub	x2, x2, x4, x5
   3cb28:	f9000662 	str	x2, [x19, #8]
   3cb2c:	f9002a63 	str	x3, [x19, #80]
   3cb30:	97ff27b4 	bl	6a00 <aoti_torch_get_device_type@plt>
   3cb34:	35000de0 	cbnz	w0, 3ccf0 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x2e0>
   3cb38:	aa1403e0 	mov	x0, x20
   3cb3c:	91018261 	add	x1, x19, #0x60
   3cb40:	97ff2754 	bl	6890 <aoti_torch_get_device_index@plt>
   3cb44:	35000c80 	cbnz	w0, 3ccd4 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x2c4>
   3cb48:	f9400a60 	ldr	x0, [x19, #16]
   3cb4c:	f100081f 	cmp	x0, #0x2
   3cb50:	54000860 	b.eq	3cc5c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x24c>  // b.none
   3cb54:	52800021 	mov	w1, #0x1                   	// #1
   3cb58:	39019261 	strb	w1, [x19, #100]
   3cb5c:	f1000400 	subs	x0, x0, #0x1
   3cb60:	540001e4 	b.mi	3cb9c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x18c>  // b.first
   3cb64:	f9400e64 	ldr	x4, [x19, #24]
   3cb68:	d2800023 	mov	x3, #0x1                   	// #1
   3cb6c:	d503201f 	nop
   3cb70:	f8607882 	ldr	x2, [x4, x0, lsl #3]
   3cb74:	f100045f 	cmp	x2, #0x1
   3cb78:	540000a0 	b.eq	3cb8c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x17c>  // b.none
   3cb7c:	f94002a1 	ldr	x1, [x21]
   3cb80:	f8607821 	ldr	x1, [x1, x0, lsl #3]
   3cb84:	eb03003f 	cmp	x1, x3
   3cb88:	540005c1 	b.ne	3cc40 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x230>  // b.any
   3cb8c:	d1000400 	sub	x0, x0, #0x1
   3cb90:	9b027c63 	mul	x3, x3, x2
   3cb94:	b100041f 	cmn	x0, #0x1
   3cb98:	54fffec1 	b.ne	3cb70 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x160>  // b.any
   3cb9c:	a94153f3 	ldp	x19, x20, [sp, #16]
   3cba0:	a9425bf5 	ldp	x21, x22, [sp, #32]
   3cba4:	a8ca7bfd 	ldp	x29, x30, [sp], #160
   3cba8:	d65f03c0 	ret
   3cbac:	71000edf 	cmp	w22, #0x3
   3cbb0:	54000520 	b.eq	3cc54 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x244>  // b.none
   3cbb4:	d2800102 	mov	x2, #0x8                   	// #8
   3cbb8:	710012df 	cmp	w22, #0x4
   3cbbc:	54fffa80 	b.eq	3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>  // b.none
   3cbc0:	71000adf 	cmp	w22, #0x2
   3cbc4:	54000700 	b.eq	3cca4 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x294>  // b.none
   3cbc8:	d2800022 	mov	x2, #0x1                   	// #1
   3cbcc:	36fffa16 	tbz	w22, #31, 3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>
   3cbd0:	d2800200 	mov	x0, #0x10                  	// #16
   3cbd4:	910183f5 	add	x21, sp, #0x60
   3cbd8:	f9001bf7 	str	x23, [sp, #48]
   3cbdc:	910203f7 	add	x23, sp, #0x80
   3cbe0:	97ff2704 	bl	67f0 <__cxa_allocate_exception@plt>
   3cbe4:	aa1503e8 	mov	x8, x21
   3cbe8:	aa0003f4 	mov	x20, x0
   3cbec:	2a1603e0 	mov	w0, w22
   3cbf0:	97ff2810 	bl	6c30 <_ZNSt7__cxx119to_stringEi@plt>
   3cbf4:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cbf8:	aa1503e1 	mov	x1, x21
   3cbfc:	aa1703e8 	mov	x8, x23
   3cc00:	9129c000 	add	x0, x0, #0xa70
   3cc04:	97ff26cb 	bl	6730 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_@plt>
   3cc08:	aa1703e1 	mov	x1, x23
   3cc0c:	aa1403e0 	mov	x0, x20
   3cc10:	97ff26c4 	bl	6720 <_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE@plt>
   3cc14:	aa1703e0 	mov	x0, x23
   3cc18:	97ff26a2 	bl	66a0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@plt>
   3cc1c:	aa1503e0 	mov	x0, x21
   3cc20:	97ff26a0 	bl	66a0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@plt>
   3cc24:	f0000282 	adrp	x2, 8f000 <_ZTVSt23_Sp_counted_ptr_inplaceIN14fla_npu_stable6stable6detail12QueuedLaunchISt5tupleIJNS1_9TensorArgES5_S5_S5_S5_S5_NS1_9ScalarArgIbEENS6_IlEES7_NS1_11IntArrayArgES9_S7_S7_S5_S5_S5_EEEESaIvELN9__gnu_cxx12_Lock_policyE2EE+0x20>
   3cc28:	f947d442 	ldr	x2, [x2, #4008]
   3cc2c:	f0000281 	adrp	x1, 8f000 <_ZTVSt23_Sp_counted_ptr_inplaceIN14fla_npu_stable6stable6detail12QueuedLaunchISt5tupleIJNS1_9TensorArgES5_S5_S5_S5_S5_NS1_9ScalarArgIbEENS6_IlEES7_NS1_11IntArrayArgES9_S7_S7_S5_S5_S5_EEEESaIvELN9__gnu_cxx12_Lock_policyE2EE+0x20>
   3cc30:	f947e421 	ldr	x1, [x1, #4040]
   3cc34:	aa1403e0 	mov	x0, x20
   3cc38:	97ff2756 	bl	6990 <__cxa_throw@plt>
   3cc3c:	d65f03c0 	ret
   3cc40:	3901927f 	strb	wzr, [x19, #100]
   3cc44:	a94153f3 	ldp	x19, x20, [sp, #16]
   3cc48:	a9425bf5 	ldp	x21, x22, [sp, #32]
   3cc4c:	a8ca7bfd 	ldp	x29, x30, [sp], #160
   3cc50:	d65f03c0 	ret
   3cc54:	d2800082 	mov	x2, #0x4                   	// #4
   3cc58:	17ffffad 	b	3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>
   3cc5c:	90000182 	adrp	x2, 6c000 <_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag+0x8>
   3cc60:	a94483e1 	ldp	x1, x0, [sp, #72]
   3cc64:	3dc00021 	ldr	q1, [x1]
   3cc68:	3dc00000 	ldr	q0, [x0]
   3cc6c:	3dc00442 	ldr	q2, [x2, #16]
   3cc70:	a9425bf5 	ldp	x21, x22, [sp, #32]
   3cc74:	6e024023 	ext	v3.16b, v1.16b, v2.16b, #8
   3cc78:	6ee28c21 	cmeq	v1.2d, v1.2d, v2.2d
   3cc7c:	6ee38c00 	cmeq	v0.2d, v0.2d, v3.2d
   3cc80:	4ea11c00 	orr	v0.16b, v0.16b, v1.16b
   3cc84:	6eb1a800 	uminv	s0, v0.4s
   3cc88:	1e260000 	fmov	w0, s0
   3cc8c:	7100001f 	cmp	w0, #0x0
   3cc90:	1a9f07e0 	cset	w0, ne	// ne = any
   3cc94:	39019260 	strb	w0, [x19, #100]
   3cc98:	a94153f3 	ldp	x19, x20, [sp, #16]
   3cc9c:	a8ca7bfd 	ldp	x29, x30, [sp], #160
   3cca0:	d65f03c0 	ret
   3cca4:	d2800042 	mov	x2, #0x2                   	// #2
   3cca8:	17ffff99 	b	3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>
   3ccac:	d2800102 	mov	x2, #0x8                   	// #8
   3ccb0:	17ffff97 	b	3cb0c <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0xfc>
   3ccb4:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3ccb8:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3ccbc:	d28013e2 	mov	x2, #0x9f                  	// #159
   3ccc0:	a9025bf5 	stp	x21, x22, [sp, #32]
   3ccc4:	91232021 	add	x1, x1, #0x8c8
   3ccc8:	91244000 	add	x0, x0, #0x910
   3cccc:	f9001bf7 	str	x23, [sp, #48]
   3ccd0:	97ff2cc4 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3ccd4:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3ccd8:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3ccdc:	d28016e2 	mov	x2, #0xb7                  	// #183
   3cce0:	f9001bf7 	str	x23, [sp, #48]
   3cce4:	91232021 	add	x1, x1, #0x8c8
   3cce8:	912b4000 	add	x0, x0, #0xad0
   3ccec:	97ff2cbd 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3ccf0:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3ccf4:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3ccf8:	d28016a2 	mov	x2, #0xb5                  	// #181
   3ccfc:	f9001bf7 	str	x23, [sp, #48]
   3cd00:	91232021 	add	x1, x1, #0x8c8
   3cd04:	912a6000 	add	x0, x0, #0xa98
   3cd08:	97ff2cb6 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd0c:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cd10:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cd14:	d28015c2 	mov	x2, #0xae                  	// #174
   3cd18:	f9001bf7 	str	x23, [sp, #48]
   3cd1c:	91232021 	add	x1, x1, #0x8c8
   3cd20:	9128e000 	add	x0, x0, #0xa38
   3cd24:	97ff2caf 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd28:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cd2c:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cd30:	d28015a2 	mov	x2, #0xad                  	// #173
   3cd34:	f9001bf7 	str	x23, [sp, #48]
   3cd38:	91232021 	add	x1, x1, #0x8c8
   3cd3c:	91280000 	add	x0, x0, #0xa00
   3cd40:	97ff2ca8 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd44:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cd48:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cd4c:	d28014e2 	mov	x2, #0xa7                  	// #167
   3cd50:	f9001bf7 	str	x23, [sp, #48]
   3cd54:	91232021 	add	x1, x1, #0x8c8
   3cd58:	91270000 	add	x0, x0, #0x9c0
   3cd5c:	97ff2ca1 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd60:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cd64:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cd68:	d2801482 	mov	x2, #0xa4                  	// #164
   3cd6c:	f9001bf7 	str	x23, [sp, #48]
   3cd70:	91232021 	add	x1, x1, #0x8c8
   3cd74:	91264000 	add	x0, x0, #0x990
   3cd78:	97ff2c9a 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd7c:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cd80:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cd84:	d2801462 	mov	x2, #0xa3                  	// #163
   3cd88:	a9025bf5 	stp	x21, x22, [sp, #32]
   3cd8c:	91232021 	add	x1, x1, #0x8c8
   3cd90:	9125a000 	add	x0, x0, #0x968
   3cd94:	f9001bf7 	str	x23, [sp, #48]
   3cd98:	97ff2c92 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cd9c:	f0000141 	adrp	x1, 67000 <_fini+0x3630>
   3cda0:	f0000140 	adrp	x0, 67000 <_fini+0x3630>
   3cda4:	d2801402 	mov	x2, #0xa0                  	// #160
   3cda8:	a9025bf5 	stp	x21, x22, [sp, #32]
   3cdac:	91232021 	add	x1, x1, #0x8c8
   3cdb0:	91250000 	add	x0, x0, #0x940
   3cdb4:	f9001bf7 	str	x23, [sp, #48]
   3cdb8:	97ff2c8a 	bl	7fe0 <_ZN5torch10headeronly6detailL15throw_exceptionEPKcS3_l>
   3cdbc:	aa0003f3 	mov	x19, x0
   3cdc0:	aa1703e0 	mov	x0, x23
   3cdc4:	97ff2637 	bl	66a0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@plt>
   3cdc8:	aa1503e0 	mov	x0, x21
   3cdcc:	97ff2635 	bl	66a0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@plt>
   3cdd0:	aa1403e0 	mov	x0, x20
   3cdd4:	97ff275f 	bl	6b50 <__cxa_free_exception@plt>
   3cdd8:	aa1303e0 	mov	x0, x19
   3cddc:	97ff2701 	bl	69e0 <_Unwind_Resume@plt>
   3cde0:	aa0003f3 	mov	x19, x0
   3cde4:	17fffff9 	b	3cdc8 <_ZN14fla_npu_stable6stable9fill_metaEP16AtenTensorOpaquePNS0_10TensorMetaE+0x3b8>

Disassembly of section .fini:
