
python-arm-keyword-neon:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000574f10 <initialize_locals>:
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6139
  574f10:	d102c3ff 	sub	sp, sp, #0xb0
  574f14:	a9017bfd 	stp	x29, x30, [sp, #16]
  574f18:	910043fd 	add	x29, sp, #0x10
  574f1c:	a90253f3 	stp	x19, x20, [sp, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6140
  574f20:	f9401834 	ldr	x20, [x1, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6139
  574f24:	a90917e1 	stp	x1, x5, [sp, #144]
  574f28:	f90057e0 	str	x0, [sp, #168]
  574f2c:	a9056bf9 	stp	x25, x26, [sp, #80]
  574f30:	a90673fb 	stp	x27, x28, [sp, #96]
  574f34:	f90043e4 	str	x4, [sp, #128]
  574f38:	aa0203fc 	mov	x28, x2
  574f3c:	aa0303f3 	mov	x19, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
  574f40:	b9403a80 	ldr	w0, [x20, #56]
  574f44:	b9404285 	ldr	w5, [x20, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6146
  574f48:	b9403281 	ldr	w1, [x20, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
  574f4c:	0b050005 	add	w5, w0, w5
  574f50:	93407cba 	sxtw	x26, w5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6146
  574f54:	36181d61 	tbz	w1, #3, 575300 <initialize_locals+0x3f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6147
  574f58:	97fd27fa 	bl	4bef40 <PyDict_New>
  574f5c:	f90053e0 	str	x0, [sp, #160]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6148
  574f60:	b40038e0 	cbz	x0, 57567c <initialize_locals+0x76c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6152
  574f64:	b9403281 	ldr	w1, [x20, #48]
  574f68:	aa0003e3 	mov	x3, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6153
  574f6c:	d3420822 	ubfx	x2, x1, #2, #1
  574f70:	8b020342 	add	x2, x26, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6156
  574f74:	a9035bf5 	stp	x21, x22, [sp, #48]
  574f78:	a90463f7 	stp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6164
  574f7c:	b9403a80 	ldr	w0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6156
  574f80:	f8227b83 	str	x3, [x28, x2, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6153
  574f84:	121e0023 	and	w3, w1, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6164
  574f88:	93407c02 	sxtw	x2, w0
  574f8c:	f94043e0 	ldr	x0, [sp, #128]
  574f90:	eb00005f 	cmp	x2, x0
  574f94:	9a80d057 	csel	x23, x2, x0, le
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  574f98:	f10002ff 	cmp	x23, #0x0
  574f9c:	5400018d 	b.le	574fcc <initialize_locals+0xbc>
  574fa0:	f10006ff 	cmp	x23, #0x1
  574fa4:	54001b80 	b.eq	575314 <initialize_locals+0x404>  // b.none
  574fa8:	91002261 	add	x1, x19, #0x8
  574fac:	d2800000 	mov	x0, #0x0                   	// #0
  574fb0:	eb01039f 	cmp	x28, x1
  574fb4:	54001081 	b.ne	5751c4 <initialize_locals+0x2b4>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  574fb8:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  574fbc:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170 (discriminator 3)
  574fc0:	91000400 	add	x0, x0, #0x1
  574fc4:	eb0002ff 	cmp	x23, x0
  574fc8:	54ffff81 	b.ne	574fb8 <initialize_locals+0xa8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177
  574fcc:	35000803 	cbnz	w3, 5750cc <initialize_locals+0x1bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6192
  574fd0:	f94043e0 	ldr	x0, [sp, #128]
  574fd4:	eb0002ff 	cmp	x23, x0
  574fd8:	5400092a 	b.ge	5750fc <initialize_locals+0x1ec>  // b.tcont
  574fdc:	aa1703f6 	mov	x22, x23
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6195
  574fe0:	f8767a62 	ldr	x2, [x19, x22, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6194
  574fe4:	910006d6 	add	x22, x22, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6195
  574fe8:	f9400041 	ldr	x1, [x2]
  574fec:	aa0203e0 	mov	x0, x2
  574ff0:	d1000421 	sub	x1, x1, #0x1
  574ff4:	f9000041 	str	x1, [x2]
  574ff8:	b5000081 	cbnz	x1, 575008 <initialize_locals+0xf8>
  574ffc:	f9400441 	ldr	x1, [x2, #8]
  575000:	f9401821 	ldr	x1, [x1, #48]
  575004:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6194 (discriminator 3)
  575008:	f94043e0 	ldr	x0, [sp, #128]
  57500c:	eb16001f 	cmp	x0, x22
  575010:	54fffe8c 	b.gt	574fe0 <initialize_locals+0xd0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6200
  575014:	f9404fe0 	ldr	x0, [sp, #152]
  575018:	b5000760 	cbnz	x0, 575104 <initialize_locals+0x1f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6293
  57501c:	f94043e0 	ldr	x0, [sp, #128]
  575020:	b9803a93 	ldrsw	x19, [x20, #56]
  575024:	eb00027f 	cmp	x19, x0
  575028:	54001c0a 	b.ge	5753a8 <initialize_locals+0x498>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6293 (discriminator 1)
  57502c:	b9403280 	ldr	w0, [x20, #48]
  575030:	b9404281 	ldr	w1, [x20, #64]
  575034:	36103c20 	tbz	w0, #2, 5757b8 <initialize_locals+0x8a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6331
  575038:	b9404280 	ldr	w0, [x20, #64]
  57503c:	7100001f 	cmp	w0, #0x0
  575040:	5400034d 	b.le	5750a8 <initialize_locals+0x198>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6333 (discriminator 1)
  575044:	eb1a027f 	cmp	x19, x26
  575048:	5400030a 	b.ge	5750a8 <initialize_locals+0x198>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6332
  57504c:	d2800015 	mov	x21, #0x0                   	// #0
  575050:	14000004 	b	575060 <initialize_locals+0x150>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6333 (discriminator 2)
  575054:	91000673 	add	x19, x19, #0x1
  575058:	eb13035f 	cmp	x26, x19
  57505c:	5400024d 	b.le	5750a4 <initialize_locals+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6334
  575060:	f8737b80 	ldr	x0, [x28, x19, lsl #3]
  575064:	b5ffff80 	cbnz	x0, 575054 <initialize_locals+0x144>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6336
  575068:	f9403281 	ldr	x1, [x20, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6337
  57506c:	f9404be0 	ldr	x0, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6336
  575070:	8b130c21 	add	x1, x1, x19, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6337
  575074:	f9402000 	ldr	x0, [x0, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6336
  575078:	f9400c21 	ldr	x1, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6337
  57507c:	b4002400 	cbz	x0, 5754fc <initialize_locals+0x5ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6338
  575080:	97fd2ebc 	bl	4c0b70 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6339
  575084:	b4002360 	cbz	x0, 5754f0 <initialize_locals+0x5e0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  575088:	f9400001 	ldr	x1, [x0]
  57508c:	91000421 	add	x1, x1, #0x1
  575090:	f9000001 	str	x1, [x0]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6341
  575094:	f8337b80 	str	x0, [x28, x19, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6333
  575098:	91000673 	add	x19, x19, #0x1
  57509c:	eb13035f 	cmp	x26, x19
  5750a0:	54fffe0c 	b.gt	575060 <initialize_locals+0x150>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6350
  5750a4:	b50035f5 	cbnz	x21, 575760 <initialize_locals+0x850>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6356
  5750a8:	52800000 	mov	w0, #0x0                   	// #0
  5750ac:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5750b0:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6373
  5750b4:	a9417bfd 	ldp	x29, x30, [sp, #16]
  5750b8:	a94253f3 	ldp	x19, x20, [sp, #32]
  5750bc:	a9456bf9 	ldp	x25, x26, [sp, #80]
  5750c0:	a94673fb 	ldp	x27, x28, [sp, #96]
  5750c4:	9102c3ff 	add	sp, sp, #0xb0
  5750c8:	d65f03c0 	ret
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6179
  5750cc:	f94043e0 	ldr	x0, [sp, #128]
  5750d0:	eb00005f 	cmp	x2, x0
  5750d4:	540012eb 	b.lt	575330 <initialize_locals+0x420>  // b.tstop
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  5750d8:	b00018a1 	adrp	x1, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6180
  5750dc:	f0001900 	adrp	x0, 898000 <_PyRuntime+0xd868>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  5750e0:	911e6021 	add	x1, x1, #0x798
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6180
  5750e4:	91370000 	add	x0, x0, #0xdc0
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  5750e8:	91402021 	add	x1, x1, #0x8, lsl #12
  5750ec:	f9731422 	ldr	x2, [x1, #26152]
  5750f0:	91000442 	add	x2, x2, #0x1
  5750f4:	f9331422 	str	x2, [x1, #26152]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6190
  5750f8:	f83a7b80 	str	x0, [x28, x26, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6200
  5750fc:	f9404fe0 	ldr	x0, [sp, #152]
  575100:	b4fff8e0 	cbz	x0, 57501c <initialize_locals+0x10c>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  575104:	f9400816 	ldr	x22, [x0, #16]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6202
  575108:	f10002df 	cmp	x22, #0x0
  57510c:	54fff88d 	b.le	57501c <initialize_locals+0x10c>
  575110:	f94043e1 	ldr	x1, [sp, #128]
  575114:	91006000 	add	x0, x0, #0x18
  575118:	d2800019 	mov	x25, #0x0                   	// #0
  57511c:	f90047e0 	str	x0, [sp, #136]
  575120:	8b010e73 	add	x19, x19, x1, lsl #3
  575124:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6204
  575128:	f94047e0 	ldr	x0, [sp, #136]
  57512c:	f879781b 	ldr	x27, [x0, x25, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6205
  575130:	f8797a60 	ldr	x0, [x19, x25, lsl #3]
  575134:	f9003fe0 	str	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6208
  575138:	b4000adb 	cbz	x27, 575290 <initialize_locals+0x380>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  57513c:	f9400760 	ldr	x0, [x27, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  575140:	f9405400 	ldr	x0, [x0, #168]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6208
  575144:	36e00a60 	tbz	w0, #28, 575290 <initialize_locals+0x380>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  575148:	b9803e95 	ldrsw	x21, [x20, #60]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6217
  57514c:	f9403282 	ldr	x2, [x20, #96]
vdupq_n_u64():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:13623
  575150:	4e080f61 	dup	v1.2d, x27
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6222
  575154:	910006a0 	add	x0, x21, #0x1
  575158:	eb00035f 	cmp	x26, x0
  57515c:	5400050d 	b.le	5751fc <initialize_locals+0x2ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  575160:	aa1503e0 	mov	x0, x21
  575164:	91006058 	add	x24, x2, #0x18
  575168:	14000004 	b	575178 <initialize_locals+0x268>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6222
  57516c:	aa0103e0 	mov	x0, x1
  575170:	eb03035f 	cmp	x26, x3
  575174:	5400046d 	b.le	575200 <initialize_locals+0x2f0>
vld1q_u8():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:15328
  575178:	d37df001 	lsl	x1, x0, #3
  57517c:	3ce16b00 	ldr	q0, [x24, x1]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6222
  575180:	91000c03 	add	x3, x0, #0x3
  575184:	91000801 	add	x1, x0, #0x2
vceqq_u64():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:10614
  575188:	6ee18c00 	cmeq	v0.2d, v0.2d, v1.2d
vmovn_u64():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:7498
  57518c:	0ea12800 	xtn	v0.2s, v0.2d
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6226
  575190:	9e660004 	fmov	x4, d0
  575194:	b4fffec4 	cbz	x4, 57516c <initialize_locals+0x25c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6227
  575198:	7100009f 	cmp	w4, #0x0
  57519c:	9a801400 	cinc	x0, x0, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6282
  5751a0:	d37df001 	lsl	x1, x0, #3
  5751a4:	f8616b80 	ldr	x0, [x28, x1]
  5751a8:	b5001ae0 	cbnz	x0, 575504 <initialize_locals+0x5f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6288
  5751ac:	f9403fe0 	ldr	x0, [sp, #120]
  5751b0:	f8216b80 	str	x0, [x28, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6202 (discriminator 2)
  5751b4:	91000739 	add	x25, x25, #0x1
  5751b8:	eb1902df 	cmp	x22, x25
  5751bc:	54fffb61 	b.ne	575128 <initialize_locals+0x218>  // b.any
  5751c0:	17ffff97 	b	57501c <initialize_locals+0x10c>
  5751c4:	d341fee1 	lsr	x1, x23, #1
  5751c8:	d37cec21 	lsl	x1, x1, #4
  5751cc:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  5751d0:	3ce06a60 	ldr	q0, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  5751d4:	3ca06b80 	str	q0, [x28, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170 (discriminator 3)
  5751d8:	91004000 	add	x0, x0, #0x10
  5751dc:	eb01001f 	cmp	x0, x1
  5751e0:	54ffff81 	b.ne	5751d0 <initialize_locals+0x2c0>  // b.any
  5751e4:	927ffae0 	and	x0, x23, #0xfffffffffffffffe
  5751e8:	3607ef37 	tbz	w23, #0, 574fcc <initialize_locals+0xbc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  5751ec:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  5751f0:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177 (discriminator 3)
  5751f4:	35fff6c3 	cbnz	w3, 5750cc <initialize_locals+0x1bc>
  5751f8:	17ffff76 	b	574fd0 <initialize_locals+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  5751fc:	aa1503e1 	mov	x1, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6232 (discriminator 1)
  575200:	eb01035f 	cmp	x26, x1
  575204:	540000cd 	b.le	57521c <initialize_locals+0x30c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6233
  575208:	d37df021 	lsl	x1, x1, #3
  57520c:	8b010040 	add	x0, x2, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6234
  575210:	f9400c00 	ldr	x0, [x0, #24]
  575214:	eb00037f 	cmp	x27, x0
  575218:	54fffc60 	b.eq	5751a4 <initialize_locals+0x294>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6240 (discriminator 1)
  57521c:	91006058 	add	x24, x2, #0x18
  575220:	14000009 	b	575244 <initialize_locals+0x334>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  575224:	f8757b01 	ldr	x1, [x24, x21, lsl #3]
  575228:	52800042 	mov	w2, #0x2                   	// #2
  57522c:	aa1b03e0 	mov	x0, x27
  575230:	97fd7efc 	bl	4d4e20 <PyObject_RichCompareBool>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6243
  575234:	7100001f 	cmp	w0, #0x0
  575238:	5400060c 	b.gt	5752f8 <initialize_locals+0x3e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6240
  57523c:	910006b5 	add	x21, x21, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6246
  575240:	54000381 	b.ne	5752b0 <initialize_locals+0x3a0>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6240 (discriminator 1)
  575244:	eb15035f 	cmp	x26, x21
  575248:	54fffeec 	b.gt	575224 <initialize_locals+0x314>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6252
  57524c:	f94053e0 	ldr	x0, [sp, #160]
  575250:	b40017a0 	cbz	x0, 575544 <initialize_locals+0x634>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6268
  575254:	f9403ff5 	ldr	x21, [sp, #120]
  575258:	aa1b03e1 	mov	x1, x27
  57525c:	aa1503e2 	mov	x2, x21
  575260:	97fd2f58 	bl	4c0fc0 <PyDict_SetItem>
  575264:	3100041f 	cmn	w0, #0x1
  575268:	54000240 	b.eq	5752b0 <initialize_locals+0x3a0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6271
  57526c:	f94002a0 	ldr	x0, [x21]
  575270:	d1000400 	sub	x0, x0, #0x1
  575274:	f90002a0 	str	x0, [x21]
  575278:	b5fff9e0 	cbnz	x0, 5751b4 <initialize_locals+0x2a4>
  57527c:	f94006a1 	ldr	x1, [x21, #8]
  575280:	aa1503e0 	mov	x0, x21
  575284:	f9401821 	ldr	x1, [x1, #48]
  575288:	d63f0020 	blr	x1
  57528c:	17ffffca 	b	5751b4 <initialize_locals+0x2a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6209
  575290:	f9404be0 	ldr	x0, [sp, #144]
  575294:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  575298:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  57529c:	f9462021 	ldr	x1, [x1, #3136]
  5752a0:	91090042 	add	x2, x2, #0x240
  5752a4:	f9401403 	ldr	x3, [x0, #40]
  5752a8:	f94057e0 	ldr	x0, [sp, #168]
  5752ac:	94007fb9 	bl	595190 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6275 (discriminator 1)
  5752b0:	eb16033f 	cmp	x25, x22
  5752b4:	540001aa 	b.ge	5752e8 <initialize_locals+0x3d8>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6276
  5752b8:	f8797a62 	ldr	x2, [x19, x25, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6275
  5752bc:	91000739 	add	x25, x25, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6277
  5752c0:	f9400041 	ldr	x1, [x2]
  5752c4:	aa0203e0 	mov	x0, x2
  5752c8:	d1000421 	sub	x1, x1, #0x1
  5752cc:	f9000041 	str	x1, [x2]
  5752d0:	b5000081 	cbnz	x1, 5752e0 <initialize_locals+0x3d0>
  5752d4:	f9400441 	ldr	x1, [x2, #8]
  5752d8:	f9401821 	ldr	x1, [x1, #48]
  5752dc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6275 (discriminator 3)
  5752e0:	eb1902df 	cmp	x22, x25
  5752e4:	54fffea1 	b.ne	5752b8 <initialize_locals+0x3a8>  // b.any
  5752e8:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5752ec:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  5752f0:	12800000 	mov	w0, #0xffffffff            	// #-1
  5752f4:	17ffff70 	b	5750b4 <initialize_locals+0x1a4>
  5752f8:	d37df2a1 	lsl	x1, x21, #3
  5752fc:	17ffffaa 	b	5751a4 <initialize_locals+0x294>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177
  575300:	121e0023 	and	w3, w1, #0x4
  575304:	a9035bf5 	stp	x21, x22, [sp, #48]
  575308:	a90463f7 	stp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6159
  57530c:	f90053ff 	str	xzr, [sp, #160]
  575310:	17ffff1e 	b	574f88 <initialize_locals+0x78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  575314:	d2800000 	mov	x0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171
  575318:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173
  57531c:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  575320:	91000400 	add	x0, x0, #0x1
  575324:	eb0002ff 	cmp	x23, x0
  575328:	54ffe481 	b.ne	574fb8 <initialize_locals+0xa8>  // b.any
  57532c:	17ffff28 	b	574fcc <initialize_locals+0xbc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6184
  575330:	cb170001 	sub	x1, x0, x23
  575334:	8b170e60 	add	x0, x19, x23, lsl #3
  575338:	97fdbda2 	bl	4e49c0 <_PyTuple_FromArraySteal>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6186
  57533c:	b5ffede0 	cbnz	x0, 5750f8 <initialize_locals+0x1e8>
  575340:	a9435bf5 	ldp	x21, x22, [sp, #48]
  575344:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6364
  575348:	f9404fe0 	ldr	x0, [sp, #152]
  57534c:	b4fffd20 	cbz	x0, 5752f0 <initialize_locals+0x3e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6366
  575350:	f9400814 	ldr	x20, [x0, #16]
  575354:	f94043e0 	ldr	x0, [sp, #128]
  575358:	8b140014 	add	x20, x0, x20
  57535c:	eb14001f 	cmp	x0, x20
  575360:	54fffc8a 	b.ge	5752f0 <initialize_locals+0x3e0>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6367
  575364:	f94043e0 	ldr	x0, [sp, #128]
  575368:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6366
  57536c:	91000400 	add	x0, x0, #0x1
  575370:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6367
  575374:	f9400022 	ldr	x2, [x1]
  575378:	aa0103e0 	mov	x0, x1
  57537c:	d1000442 	sub	x2, x2, #0x1
  575380:	f9000022 	str	x2, [x1]
  575384:	b5000082 	cbnz	x2, 575394 <initialize_locals+0x484>
  575388:	f9400421 	ldr	x1, [x1, #8]
  57538c:	f9401821 	ldr	x1, [x1, #48]
  575390:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6366 (discriminator 3)
  575394:	f94043e0 	ldr	x0, [sp, #128]
  575398:	eb00029f 	cmp	x20, x0
  57539c:	54fffe41 	b.ne	575364 <initialize_locals+0x454>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  5753a0:	12800000 	mov	w0, #0xffffffff            	// #-1
  5753a4:	17ffff44 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6300
  5753a8:	54ffe48d 	b.le	575038 <initialize_locals+0x128>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6301
  5753ac:	f9404be0 	ldr	x0, [sp, #144]
  5753b0:	f9401c06 	ldr	x6, [x0, #56]
  5753b4:	b4000bc6 	cbz	x6, 57552c <initialize_locals+0x61c>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142 (discriminator 1)
  5753b8:	f94008c3 	ldr	x3, [x6, #16]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304 (discriminator 1)
  5753bc:	f94043e0 	ldr	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6302 (discriminator 1)
  5753c0:	cb030261 	sub	x1, x19, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304 (discriminator 1)
  5753c4:	eb01001f 	cmp	x0, x1
  5753c8:	540006aa 	b.ge	57549c <initialize_locals+0x58c>  // b.tcont
  5753cc:	f94043e2 	ldr	x2, [sp, #128]
  5753d0:	cb020024 	sub	x4, x1, x2
  5753d4:	d1000480 	sub	x0, x4, #0x1
  5753d8:	f100101f 	cmp	x0, #0x4
  5753dc:	54000ae9 	b.ls	575538 <initialize_locals+0x628>  // b.plast
  5753e0:	8b020f80 	add	x0, x28, x2, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6301
  5753e4:	4f000401 	movi	v1.4s, #0x0
  5753e8:	d341fc82 	lsr	x2, x4, #1
  5753ec:	8b021002 	add	x2, x0, x2, lsl #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  5753f0:	3cc10400 	ldr	q0, [x0], #16
  5753f4:	4ee09800 	cmeq	v0.2d, v0.2d, #0
  5753f8:	6ee08421 	sub	v1.2d, v1.2d, v0.2d
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  5753fc:	eb02001f 	cmp	x0, x2
  575400:	54ffff81 	b.ne	5753f0 <initialize_locals+0x4e0>  // b.any
  575404:	5ef1b820 	addp	d0, v1.2d
  575408:	9e660002 	fmov	x2, d0
  57540c:	36000464 	tbz	w4, #0, 575498 <initialize_locals+0x588>
  575410:	f94043e0 	ldr	x0, [sp, #128]
  575414:	927ff884 	and	x4, x4, #0xfffffffffffffffe
  575418:	8b040000 	add	x0, x0, x4
  57541c:	aa0003e5 	mov	x5, x0
  575420:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  575424:	f8657b87 	ldr	x7, [x28, x5, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575428:	910004a4 	add	x4, x5, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  57542c:	d37df0a0 	lsl	x0, x5, #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6306
  575430:	f10000ff 	cmp	x7, #0x0
  575434:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575438:	eb04003f 	cmp	x1, x4
  57543c:	540002ed 	b.le	575498 <initialize_locals+0x588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  575440:	8b000380 	add	x0, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575444:	910008a4 	add	x4, x5, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  575448:	f9400407 	ldr	x7, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6306
  57544c:	f10000ff 	cmp	x7, #0x0
  575450:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575454:	eb04003f 	cmp	x1, x4
  575458:	5400020d 	b.le	575498 <initialize_locals+0x588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  57545c:	f9400807 	ldr	x7, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575460:	91000ca4 	add	x4, x5, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6306
  575464:	f10000ff 	cmp	x7, #0x0
  575468:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  57546c:	eb04003f 	cmp	x1, x4
  575470:	5400014d 	b.le	575498 <initialize_locals+0x588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  575474:	f9400c04 	ldr	x4, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575478:	910010b5 	add	x21, x5, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6306
  57547c:	f100009f 	cmp	x4, #0x0
  575480:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6304
  575484:	eb15003f 	cmp	x1, x21
  575488:	5400008d 	b.le	575498 <initialize_locals+0x588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6305
  57548c:	f9401000 	ldr	x0, [x0, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6306
  575490:	f100001f 	cmp	x0, #0x0
  575494:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6309
  575498:	b50017c2 	cbnz	x2, 575790 <initialize_locals+0x880>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  57549c:	cb1302e0 	sub	x0, x23, x19
  5754a0:	eb0102ff 	cmp	x23, x1
  5754a4:	8b030000 	add	x0, x0, x3
  5754a8:	9a9fc000 	csel	x0, x0, xzr, gt
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6318
  5754ac:	b4ffdc63 	cbz	x3, 575038 <initialize_locals+0x128>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6320
  5754b0:	eb03001f 	cmp	x0, x3
  5754b4:	54ffdc2a 	b.ge	575038 <initialize_locals+0x128>  // b.tcont
  5754b8:	8b010f81 	add	x1, x28, x1, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6322
  5754bc:	910060c6 	add	x6, x6, #0x18
  5754c0:	14000004 	b	5754d0 <initialize_locals+0x5c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6320
  5754c4:	91000400 	add	x0, x0, #0x1
  5754c8:	eb03001f 	cmp	x0, x3
  5754cc:	54ffdb60 	b.eq	575038 <initialize_locals+0x128>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6321
  5754d0:	f8607822 	ldr	x2, [x1, x0, lsl #3]
  5754d4:	b5ffff82 	cbnz	x2, 5754c4 <initialize_locals+0x5b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6322
  5754d8:	f86078c2 	ldr	x2, [x6, x0, lsl #3]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  5754dc:	f9400044 	ldr	x4, [x2]
  5754e0:	91000484 	add	x4, x4, #0x1
  5754e4:	f9000044 	str	x4, [x2]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6324
  5754e8:	f8207822 	str	x2, [x1, x0, lsl #3]
  5754ec:	17fffff6 	b	5754c4 <initialize_locals+0x5b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6344
  5754f0:	f94057e0 	ldr	x0, [sp, #168]
  5754f4:	f9403000 	ldr	x0, [x0, #96]
  5754f8:	b5ffef80 	cbnz	x0, 5752e8 <initialize_locals+0x3d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6348
  5754fc:	910006b5 	add	x21, x21, #0x1
  575500:	17fffed5 	b	575054 <initialize_locals+0x144>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6283
  575504:	f9404be0 	ldr	x0, [sp, #144]
  575508:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  57550c:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  575510:	aa1b03e4 	mov	x4, x27
  575514:	f9462021 	ldr	x1, [x1, #3136]
  575518:	910b8042 	add	x2, x2, #0x2e0
  57551c:	f9401403 	ldr	x3, [x0, #40]
  575520:	f94057e0 	ldr	x0, [sp, #168]
  575524:	94007f1b 	bl	595190 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6286
  575528:	17ffff62 	b	5752b0 <initialize_locals+0x3a0>
  57552c:	aa1303e1 	mov	x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6301
  575530:	d2800003 	mov	x3, #0x0                   	// #0
  575534:	17ffffa6 	b	5753cc <initialize_locals+0x4bc>
  575538:	f94043e5 	ldr	x5, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6303
  57553c:	d2800002 	mov	x2, #0x0                   	// #0
  575540:	17ffffb9 	b	575424 <initialize_locals+0x514>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6255
  575544:	f9404be1 	ldr	x1, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6254
  575548:	b9403e80 	ldr	w0, [x20, #60]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6255
  57554c:	f9401437 	ldr	x23, [x1, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6254
  575550:	34000840 	cbz	w0, 575658 <initialize_locals+0x748>
positional_only_passed_as_keyword():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6009
  575554:	d2800000 	mov	x0, #0x0                   	// #0
  575558:	97fcd4a6 	bl	4aa7f0 <PyList_New>
  57555c:	aa0003f5 	mov	x21, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6010
  575560:	b4ffea80 	cbz	x0, 5752b0 <initialize_locals+0x3a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013 (discriminator 1)
  575564:	b9403e80 	ldr	w0, [x20, #60]
  575568:	7100001f 	cmp	w0, #0x0
  57556c:	5400062d 	b.le	575630 <initialize_locals+0x720>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6008
  575570:	5280001a 	mov	w26, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013
  575574:	52800018 	mov	w24, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6014
  575578:	f9403280 	ldr	x0, [x20, #96]
  57557c:	8b38cc00 	add	x0, x0, w24, sxtw #3
  575580:	f9400c00 	ldr	x0, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016
  575584:	5280001c 	mov	w28, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6014
  575588:	f9003fe0 	str	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016
  57558c:	d2800000 	mov	x0, #0x0                   	// #0
  575590:	1400000e 	b	5755c8 <initialize_locals+0x6b8>
  575594:	f90043e5 	str	x5, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  575598:	97fd7e22 	bl	4d4e20 <PyObject_RichCompareBool>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  57559c:	f94043e5 	ldr	x5, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5755a0:	2a0003e2 	mov	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  5755a4:	aa1503e0 	mov	x0, x21
  5755a8:	aa0503e1 	mov	x1, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6029
  5755ac:	7100005f 	cmp	w2, #0x0
  5755b0:	5400038c 	b.gt	575620 <initialize_locals+0x710>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6034
  5755b4:	54000241 	b.ne	5755fc <initialize_locals+0x6ec>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016 (discriminator 2)
  5755b8:	1100079c 	add	w28, w28, #0x1
  5755bc:	93407f80 	sxtw	x0, w28
  5755c0:	eb0002df 	cmp	x22, x0
  5755c4:	5400080d 	b.le	5756c4 <initialize_locals+0x7b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5755c8:	f9404fe1 	ldr	x1, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5755cc:	52800042 	mov	w2, #0x2                   	// #2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5755d0:	8b000c21 	add	x1, x1, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5755d4:	f9403fe0 	ldr	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5755d8:	f9400c25 	ldr	x5, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5755dc:	aa0503e1 	mov	x1, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6019
  5755e0:	eb05001f 	cmp	x0, x5
  5755e4:	54fffd81 	b.ne	575594 <initialize_locals+0x684>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6020
  5755e8:	aa0003e1 	mov	x1, x0
  5755ec:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6023
  5755f0:	1100075a 	add	w26, w26, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6020
  5755f4:	97fcd5d7 	bl	4aad50 <PyList_Append>
  5755f8:	34fffe00 	cbz	w0, 5755b8 <initialize_locals+0x6a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6062
  5755fc:	f94002a0 	ldr	x0, [x21]
  575600:	d1000400 	sub	x0, x0, #0x1
  575604:	f90002a0 	str	x0, [x21]
  575608:	b5ffe540 	cbnz	x0, 5752b0 <initialize_locals+0x3a0>
  57560c:	f94006a1 	ldr	x1, [x21, #8]
  575610:	aa1503e0 	mov	x0, x21
  575614:	f9401821 	ldr	x1, [x1, #48]
  575618:	d63f0020 	blr	x1
  57561c:	17ffff25 	b	5752b0 <initialize_locals+0x3a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  575620:	97fcd5cc 	bl	4aad50 <PyList_Append>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6033
  575624:	1100075a 	add	w26, w26, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  575628:	34fffc80 	cbz	w0, 5755b8 <initialize_locals+0x6a8>
  57562c:	17fffff4 	b	5755fc <initialize_locals+0x6ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6058
  575630:	f94002a0 	ldr	x0, [x21]
  575634:	d1000400 	sub	x0, x0, #0x1
  575638:	f90002a0 	str	x0, [x21]
  57563c:	b50000a0 	cbnz	x0, 575650 <initialize_locals+0x740>
  575640:	f94006a1 	ldr	x1, [x21, #8]
  575644:	aa1503e0 	mov	x0, x21
  575648:	f9401821 	ldr	x1, [x1, #48]
  57564c:	d63f0020 	blr	x1
  575650:	f9404be0 	ldr	x0, [sp, #144]
  575654:	f9401417 	ldr	x23, [x0, #40]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6262
  575658:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  57565c:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  575660:	f94057e0 	ldr	x0, [sp, #168]
  575664:	aa1b03e4 	mov	x4, x27
  575668:	f9462021 	ldr	x1, [x1, #3136]
  57566c:	aa1703e3 	mov	x3, x23
  575670:	910ac042 	add	x2, x2, #0x2b0
  575674:	94007ec7 	bl	595190 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6265
  575678:	17ffff0e 	b	5752b0 <initialize_locals+0x3a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6359 (discriminator 2)
  57567c:	f94043e0 	ldr	x0, [sp, #128]
  575680:	d2800014 	mov	x20, #0x0                   	// #0
  575684:	f100001f 	cmp	x0, #0x0
  575688:	54ffe60d 	b.le	575348 <initialize_locals+0x438>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6360
  57568c:	f8747a61 	ldr	x1, [x19, x20, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6359
  575690:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6360
  575694:	f9400022 	ldr	x2, [x1]
  575698:	aa0103e0 	mov	x0, x1
  57569c:	d1000442 	sub	x2, x2, #0x1
  5756a0:	f9000022 	str	x2, [x1]
  5756a4:	b5000082 	cbnz	x2, 5756b4 <initialize_locals+0x7a4>
  5756a8:	f9400421 	ldr	x1, [x1, #8]
  5756ac:	f9401821 	ldr	x1, [x1, #48]
  5756b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6359 (discriminator 3)
  5756b4:	f94043e0 	ldr	x0, [sp, #128]
  5756b8:	eb14001f 	cmp	x0, x20
  5756bc:	54fffe81 	b.ne	57568c <initialize_locals+0x77c>  // b.any
  5756c0:	17ffff22 	b	575348 <initialize_locals+0x438>
positional_only_passed_as_keyword():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013 (discriminator 2)
  5756c4:	b9403e80 	ldr	w0, [x20, #60]
  5756c8:	11000718 	add	w24, w24, #0x1
  5756cc:	6b00031f 	cmp	w24, w0
  5756d0:	54fff54b 	b.lt	575578 <initialize_locals+0x668>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6040
  5756d4:	34fffafa 	cbz	w26, 575630 <initialize_locals+0x720>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6041
  5756d8:	f0000720 	adrp	x0, 65c000 <_IO_stdin_used+0x6ac0>
  5756dc:	9134e000 	add	x0, x0, #0xd38
  5756e0:	97fee560 	bl	52ec60 <PyUnicode_FromString>
  5756e4:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6042
  5756e8:	b4fff8a0 	cbz	x0, 5755fc <initialize_locals+0x6ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6045
  5756ec:	aa1503e1 	mov	x1, x21
  5756f0:	97febb30 	bl	5243b0 <PyUnicode_Join>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6046
  5756f4:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6045
  5756f8:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6046
  5756fc:	d1000420 	sub	x0, x1, #0x1
  575700:	f9000300 	str	x0, [x24]
  575704:	b50000a0 	cbnz	x0, 575718 <initialize_locals+0x808>
  575708:	f9400701 	ldr	x1, [x24, #8]
  57570c:	aa1803e0 	mov	x0, x24
  575710:	f9401821 	ldr	x1, [x1, #48]
  575714:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6047 (discriminator 3)
  575718:	b4fff734 	cbz	x20, 5755fc <initialize_locals+0x6ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6050
  57571c:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  575720:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  575724:	f94057e0 	ldr	x0, [sp, #168]
  575728:	aa1703e3 	mov	x3, x23
  57572c:	f9462021 	ldr	x1, [x1, #3136]
  575730:	91098042 	add	x2, x2, #0x260
  575734:	aa1403e4 	mov	x4, x20
  575738:	94007e96 	bl	595190 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6054
  57573c:	f9400280 	ldr	x0, [x20]
  575740:	d1000400 	sub	x0, x0, #0x1
  575744:	f9000280 	str	x0, [x20]
  575748:	b5fff5a0 	cbnz	x0, 5755fc <initialize_locals+0x6ec>
  57574c:	f9400681 	ldr	x1, [x20, #8]
  575750:	aa1403e0 	mov	x0, x20
  575754:	f9401821 	ldr	x1, [x1, #48]
  575758:	d63f0020 	blr	x1
  57575c:	17ffffa8 	b	5755fc <initialize_locals+0x6ec>
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6351
  575760:	f9404be0 	ldr	x0, [sp, #144]
  575764:	aa1503e2 	mov	x2, x21
  575768:	aa1c03e4 	mov	x4, x28
  57576c:	aa1403e1 	mov	x1, x20
  575770:	92800003 	mov	x3, #0xffffffffffffffff    	// #-1
  575774:	f9401405 	ldr	x5, [x0, #40]
  575778:	f94057e0 	ldr	x0, [sp, #168]
  57577c:	97fffd2d 	bl	574c30 <missing_arguments>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6353
  575780:	a9435bf5 	ldp	x21, x22, [sp, #48]
  575784:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  575788:	12800000 	mov	w0, #0xffffffff            	// #-1
  57578c:	17fffe4a 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6310
  575790:	f9404be0 	ldr	x0, [sp, #144]
  575794:	aa1c03e4 	mov	x4, x28
  575798:	aa1403e1 	mov	x1, x20
  57579c:	f9401405 	ldr	x5, [x0, #40]
  5757a0:	f94057e0 	ldr	x0, [sp, #168]
  5757a4:	97fffd23 	bl	574c30 <missing_arguments>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6312
  5757a8:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5757ac:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  5757b0:	12800000 	mov	w0, #0xffffffff            	// #-1
  5757b4:	17fffe40 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6294
  5757b8:	f9404be0 	ldr	x0, [sp, #144]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757bc:	8b21c261 	add	x1, x19, w1, sxtw
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6294
  5757c0:	f9401416 	ldr	x22, [x0, #40]
  5757c4:	f9401c04 	ldr	x4, [x0, #56]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757c8:	eb01027f 	cmp	x19, x1
  5757cc:	5400136a 	b.ge	575a38 <initialize_locals+0xb28>  // b.tcont
  5757d0:	cb130020 	sub	x0, x1, x19
  5757d4:	d1000402 	sub	x2, x0, #0x1
  5757d8:	f100105f 	cmp	x2, #0x4
  5757dc:	54001289 	b.ls	575a2c <initialize_locals+0xb1c>  // b.plast
  5757e0:	8b130f83 	add	x3, x28, x19, lsl #3
  5757e4:	d341fc02 	lsr	x2, x0, #1
  5757e8:	4f000400 	movi	v0.4s, #0x0
  5757ec:	8b021062 	add	x2, x3, x2, lsl #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  5757f0:	3cc10461 	ldr	q1, [x3], #16
  5757f4:	4ee18c21 	cmtst	v1.2d, v1.2d, v1.2d
  5757f8:	6ee18400 	sub	v0.2d, v0.2d, v1.2d
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757fc:	eb02007f 	cmp	x3, x2
  575800:	54ffff81 	b.ne	5757f0 <initialize_locals+0x8e0>  // b.any
  575804:	5ef1b800 	addp	d0, v0.2d
  575808:	9e660014 	fmov	x20, d0
  57580c:	36000400 	tbz	w0, #0, 57588c <initialize_locals+0x97c>
  575810:	927ff800 	and	x0, x0, #0xfffffffffffffffe
  575814:	8b130000 	add	x0, x0, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575818:	d37df002 	lsl	x2, x0, #3
  57581c:	f8626b83 	ldr	x3, [x28, x2]
  575820:	b4000043 	cbz	x3, 575828 <initialize_locals+0x918>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575824:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575828:	91000403 	add	x3, x0, #0x1
  57582c:	eb03003f 	cmp	x1, x3
  575830:	540002ed 	b.le	57588c <initialize_locals+0x97c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575834:	8b020382 	add	x2, x28, x2
  575838:	f9400443 	ldr	x3, [x2, #8]
  57583c:	b4000043 	cbz	x3, 575844 <initialize_locals+0x934>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575840:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575844:	91000803 	add	x3, x0, #0x2
  575848:	eb03003f 	cmp	x1, x3
  57584c:	5400020d 	b.le	57588c <initialize_locals+0x97c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575850:	f9400843 	ldr	x3, [x2, #16]
  575854:	b4000043 	cbz	x3, 57585c <initialize_locals+0x94c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575858:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  57585c:	91000c03 	add	x3, x0, #0x3
  575860:	eb03003f 	cmp	x1, x3
  575864:	5400014d 	b.le	57588c <initialize_locals+0x97c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575868:	f9400c43 	ldr	x3, [x2, #24]
  57586c:	b4000043 	cbz	x3, 575874 <initialize_locals+0x964>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575870:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575874:	91001000 	add	x0, x0, #0x4
  575878:	eb00003f 	cmp	x1, x0
  57587c:	5400008d 	b.le	57588c <initialize_locals+0x97c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575880:	f9401040 	ldr	x0, [x2, #32]
  575884:	b4000040 	cbz	x0, 57588c <initialize_locals+0x97c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575888:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5963
  57588c:	b4000064 	cbz	x4, 575898 <initialize_locals+0x988>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  575890:	f9400881 	ldr	x1, [x4, #16]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5964
  575894:	b5000781 	cbnz	x1, 575984 <initialize_locals+0xa74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  575898:	b0000760 	adrp	x0, 662000 <_IO_stdin_used+0xcac0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5970
  57589c:	f100067f 	cmp	x19, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  5758a0:	aa1303e1 	mov	x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5970
  5758a4:	1a9f07f9 	cset	w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  5758a8:	9107e000 	add	x0, x0, #0x1f8
  5758ac:	97fee885 	bl	52fac0 <PyUnicode_FromFormat>
  5758b0:	aa0003f3 	mov	x19, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5973
  5758b4:	b4ffd1b3 	cbz	x19, 5752e8 <initialize_locals+0x3d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5975
  5758b8:	b4000954 	cbz	x20, 5759e0 <initialize_locals+0xad0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5977
  5758bc:	f94043e0 	ldr	x0, [sp, #128]
  5758c0:	d0000837 	adrp	x23, 67b000 <_IO_stdin_used+0x25ac0>
  5758c4:	90000878 	adrp	x24, 681000 <_IO_stdin_used+0x2bac0>
  5758c8:	aa1403e2 	mov	x2, x20
  5758cc:	911982f7 	add	x23, x23, #0x660
  5758d0:	91354318 	add	x24, x24, #0xd50
  5758d4:	f100041f 	cmp	x0, #0x1
  5758d8:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1bac0>
  5758dc:	9a971301 	csel	x1, x24, x23, ne	// ne = any
  5758e0:	910c8000 	add	x0, x0, #0x320
  5758e4:	f100069f 	cmp	x20, #0x1
  5758e8:	9a971303 	csel	x3, x24, x23, ne	// ne = any
  5758ec:	97fee875 	bl	52fac0 <PyUnicode_FromFormat>
  5758f0:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5981
  5758f4:	b40005e0 	cbz	x0, 5759b0 <initialize_locals+0xaa0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5758f8:	90001100 	adrp	x0, 795000 <property_methods+0x68>
  5758fc:	f9462001 	ldr	x1, [x0, #3136]
  575900:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1bac0>
  575904:	35000519 	cbnz	w25, 5759a4 <initialize_locals+0xa94>
  575908:	aa1703e5 	mov	x5, x23
  57590c:	9108e000 	add	x0, x0, #0x238
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991 (discriminator 8)
  575910:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  575914:	f94043e6 	ldr	x6, [sp, #128]
  575918:	aa1603e3 	mov	x3, x22
  57591c:	aa1403e7 	mov	x7, x20
  575920:	910d8042 	add	x2, x2, #0x360
  575924:	aa1303e4 	mov	x4, x19
  575928:	f90003e0 	str	x0, [sp]
  57592c:	f94057e0 	ldr	x0, [sp, #168]
  575930:	94007e18 	bl	595190 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5999 (discriminator 8)
  575934:	f9400260 	ldr	x0, [x19]
  575938:	d1000400 	sub	x0, x0, #0x1
  57593c:	f9000260 	str	x0, [x19]
  575940:	b50000a0 	cbnz	x0, 575954 <initialize_locals+0xa44>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5999
  575944:	f9400661 	ldr	x1, [x19, #8]
  575948:	aa1303e0 	mov	x0, x19
  57594c:	f9401821 	ldr	x1, [x1, #48]
  575950:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6000 (discriminator 3)
  575954:	f9400280 	ldr	x0, [x20]
  575958:	d1000400 	sub	x0, x0, #0x1
  57595c:	f9000280 	str	x0, [x20]
  575960:	b5ffcc40 	cbnz	x0, 5752e8 <initialize_locals+0x3d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6000
  575964:	f9400681 	ldr	x1, [x20, #8]
  575968:	aa1403e0 	mov	x0, x20
  57596c:	f9401821 	ldr	x1, [x1, #48]
  575970:	d63f0020 	blr	x1
  575974:	a9435bf5 	ldp	x21, x22, [sp, #48]
  575978:	a94463f7 	ldp	x23, x24, [sp, #64]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  57597c:	12800000 	mov	w0, #0xffffffff            	// #-1
  575980:	17fffdcd 	b	5750b4 <initialize_locals+0x1a4>
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5967
  575984:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1bac0>
  575988:	cb010261 	sub	x1, x19, x1
  57598c:	aa1303e2 	mov	x2, x19
  575990:	910c4000 	add	x0, x0, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5966
  575994:	52800039 	mov	w25, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5967
  575998:	97fee84a 	bl	52fac0 <PyUnicode_FromFormat>
  57599c:	aa0003f3 	mov	x19, x0
  5759a0:	17ffffc5 	b	5758b4 <initialize_locals+0x9a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5759a4:	aa1803e5 	mov	x5, x24
  5759a8:	9108e000 	add	x0, x0, #0x238
  5759ac:	17ffffd9 	b	575910 <initialize_locals+0xa00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5982
  5759b0:	f9400260 	ldr	x0, [x19]
  5759b4:	d1000400 	sub	x0, x0, #0x1
  5759b8:	f9000260 	str	x0, [x19]
  5759bc:	b5ffc960 	cbnz	x0, 5752e8 <initialize_locals+0x3d8>
  5759c0:	f9400661 	ldr	x1, [x19, #8]
  5759c4:	aa1303e0 	mov	x0, x19
  5759c8:	f9401821 	ldr	x1, [x1, #48]
  5759cc:	d63f0020 	blr	x1
  5759d0:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5759d4:	a94463f7 	ldp	x23, x24, [sp, #64]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6372
  5759d8:	12800000 	mov	w0, #0xffffffff            	// #-1
  5759dc:	17fffdb6 	b	5750b4 <initialize_locals+0x1a4>
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5988
  5759e0:	d0000837 	adrp	x23, 67b000 <_IO_stdin_used+0x25ac0>
  5759e4:	911982f7 	add	x23, x23, #0x660
  5759e8:	aa1703e0 	mov	x0, x23
  5759ec:	97fee49d 	bl	52ec60 <PyUnicode_FromString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5759f0:	90000861 	adrp	x1, 681000 <_IO_stdin_used+0x2bac0>
  5759f4:	7100033f 	cmp	w25, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5988
  5759f8:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5759fc:	91354021 	add	x1, x1, #0xd50
  575a00:	9a971025 	csel	x5, x1, x23, ne	// ne = any
  575a04:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1bac0>
  575a08:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1bac0>
  575a0c:	f94043e1 	ldr	x1, [sp, #128]
  575a10:	90001103 	adrp	x3, 795000 <property_methods+0x68>
  575a14:	9108e042 	add	x2, x2, #0x238
  575a18:	9108c000 	add	x0, x0, #0x230
  575a1c:	f100043f 	cmp	x1, #0x1
  575a20:	f9462061 	ldr	x1, [x3, #3136]
  575a24:	9a820000 	csel	x0, x0, x2, eq	// eq = none
  575a28:	17ffffba 	b	575910 <initialize_locals+0xa00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  575a2c:	aa1303e0 	mov	x0, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5951
  575a30:	d2800014 	mov	x20, #0x0                   	// #0
  575a34:	17ffff79 	b	575818 <initialize_locals+0x908>
  575a38:	d2800014 	mov	x20, #0x0                   	// #0
  575a3c:	17ffff94 	b	57588c <initialize_locals+0x97c>

Disassembly of section .fini:
