
python-arm-keyword-four:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000574f10 <initialize_locals>:
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6139
  574f10:	d102c3ff 	sub	sp, sp, #0xb0
  574f14:	a9017bfd 	stp	x29, x30, [sp, #16]
  574f18:	910043fd 	add	x29, sp, #0x10
  574f1c:	a90673fb 	stp	x27, x28, [sp, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6140
  574f20:	f940183b 	ldr	x27, [x1, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6139
  574f24:	f90057e0 	str	x0, [sp, #168]
  574f28:	a90253f3 	stp	x19, x20, [sp, #32]
  574f2c:	a9056bf9 	stp	x25, x26, [sp, #80]
  574f30:	f90043e4 	str	x4, [sp, #128]
  574f34:	a90917e1 	stp	x1, x5, [sp, #144]
  574f38:	aa0203fc 	mov	x28, x2
  574f3c:	aa0303f3 	mov	x19, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
  574f40:	b9404369 	ldr	w9, [x27, #64]
  574f44:	b9403b60 	ldr	w0, [x27, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6146
  574f48:	b9403361 	ldr	w1, [x27, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
  574f4c:	0b090009 	add	w9, w0, w9
  574f50:	93407d3a 	sxtw	x26, w9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6146
  574f54:	36182ec1 	tbz	w1, #3, 57552c <initialize_locals+0x61c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6147
  574f58:	97fd27fa 	bl	4bef40 <PyDict_New>
  574f5c:	f90053e0 	str	x0, [sp, #160]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6148
  574f60:	b4003d80 	cbz	x0, 575710 <initialize_locals+0x800>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6152
  574f64:	b9403361 	ldr	w1, [x27, #48]
  574f68:	aa0003e3 	mov	x3, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6153
  574f6c:	d3420822 	ubfx	x2, x1, #2, #1
  574f70:	8b020342 	add	x2, x26, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6164
  574f74:	b9403b60 	ldr	w0, [x27, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6156
  574f78:	f8227b83 	str	x3, [x28, x2, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6153
  574f7c:	121e0023 	and	w3, w1, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6164
  574f80:	93407c02 	sxtw	x2, w0
  574f84:	f94043e0 	ldr	x0, [sp, #128]
  574f88:	eb00005f 	cmp	x2, x0
  574f8c:	9a80d040 	csel	x0, x2, x0, le
  574f90:	f9003fe0 	str	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  574f94:	f100001f 	cmp	x0, #0x0
  574f98:	540001cd 	b.le	574fd0 <initialize_locals+0xc0>
  574f9c:	aa0003e4 	mov	x4, x0
  574fa0:	f100041f 	cmp	x0, #0x1
  574fa4:	54002ca0 	b.eq	575538 <initialize_locals+0x628>  // b.none
  574fa8:	91002261 	add	x1, x19, #0x8
  574fac:	d2800000 	mov	x0, #0x0                   	// #0
  574fb0:	eb01039f 	cmp	x28, x1
  574fb4:	54001b01 	b.ne	575314 <initialize_locals+0x404>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  574fb8:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  574fbc:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170 (discriminator 3)
  574fc0:	f9403fe1 	ldr	x1, [sp, #120]
  574fc4:	91000400 	add	x0, x0, #0x1
  574fc8:	eb00003f 	cmp	x1, x0
  574fcc:	54ffff61 	b.ne	574fb8 <initialize_locals+0xa8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177
  574fd0:	350007e3 	cbnz	w3, 5750cc <initialize_locals+0x1bc>
  574fd4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6192
  574fd8:	a94787e0 	ldp	x0, x1, [sp, #120]
  574fdc:	eb01001f 	cmp	x0, x1
  574fe0:	540008ea 	b.ge	5750fc <initialize_locals+0x1ec>  // b.tcont
  574fe4:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6195
  574fe8:	f8747a62 	ldr	x2, [x19, x20, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6194
  574fec:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6195
  574ff0:	f9400041 	ldr	x1, [x2]
  574ff4:	aa0203e0 	mov	x0, x2
  574ff8:	d1000421 	sub	x1, x1, #0x1
  574ffc:	f9000041 	str	x1, [x2]
  575000:	b5000081 	cbnz	x1, 575010 <initialize_locals+0x100>
  575004:	f9400441 	ldr	x1, [x2, #8]
  575008:	f9401821 	ldr	x1, [x1, #48]
  57500c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6194 (discriminator 3)
  575010:	f94043e0 	ldr	x0, [sp, #128]
  575014:	eb14001f 	cmp	x0, x20
  575018:	54fffe8c 	b.gt	574fe8 <initialize_locals+0xd8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6200
  57501c:	f9404fe0 	ldr	x0, [sp, #152]
  575020:	b5000720 	cbnz	x0, 575104 <initialize_locals+0x1f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6302
  575024:	f94043e0 	ldr	x0, [sp, #128]
  575028:	b9803b73 	ldrsw	x19, [x27, #56]
  57502c:	eb00027f 	cmp	x19, x0
  575030:	54000c8a 	b.ge	5751c0 <initialize_locals+0x2b0>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6302 (discriminator 1)
  575034:	b9403360 	ldr	w0, [x27, #48]
  575038:	b9404361 	ldr	w1, [x27, #64]
  57503c:	36103b40 	tbz	w0, #2, 5757a4 <initialize_locals+0x894>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6340
  575040:	b9404360 	ldr	w0, [x27, #64]
  575044:	7100001f 	cmp	w0, #0x0
  575048:	5400034d 	b.le	5750b0 <initialize_locals+0x1a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6342 (discriminator 1)
  57504c:	eb1a027f 	cmp	x19, x26
  575050:	5400030a 	b.ge	5750b0 <initialize_locals+0x1a0>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6341
  575054:	d2800014 	mov	x20, #0x0                   	// #0
  575058:	14000004 	b	575068 <initialize_locals+0x158>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6342 (discriminator 2)
  57505c:	91000673 	add	x19, x19, #0x1
  575060:	eb13035f 	cmp	x26, x19
  575064:	5400024d 	b.le	5750ac <initialize_locals+0x19c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6343
  575068:	f8737b80 	ldr	x0, [x28, x19, lsl #3]
  57506c:	b5ffff80 	cbnz	x0, 57505c <initialize_locals+0x14c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6345
  575070:	f9403361 	ldr	x1, [x27, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6346
  575074:	f9404be0 	ldr	x0, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6345
  575078:	8b130c21 	add	x1, x1, x19, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6346
  57507c:	f9402000 	ldr	x0, [x0, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6345
  575080:	f9400c21 	ldr	x1, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6346
  575084:	b4002500 	cbz	x0, 575524 <initialize_locals+0x614>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6347
  575088:	97fd2eba 	bl	4c0b70 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6348
  57508c:	b4002460 	cbz	x0, 575518 <initialize_locals+0x608>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  575090:	f9400001 	ldr	x1, [x0]
  575094:	91000421 	add	x1, x1, #0x1
  575098:	f9000001 	str	x1, [x0]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6350
  57509c:	f8337b80 	str	x0, [x28, x19, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6342
  5750a0:	91000673 	add	x19, x19, #0x1
  5750a4:	eb13035f 	cmp	x26, x19
  5750a8:	54fffe0c 	b.gt	575068 <initialize_locals+0x158>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6359
  5750ac:	b5004674 	cbnz	x20, 575978 <initialize_locals+0xa68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6365
  5750b0:	52800000 	mov	w0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6382
  5750b4:	a9417bfd 	ldp	x29, x30, [sp, #16]
  5750b8:	a94253f3 	ldp	x19, x20, [sp, #32]
  5750bc:	a9456bf9 	ldp	x25, x26, [sp, #80]
  5750c0:	a94673fb 	ldp	x27, x28, [sp, #96]
  5750c4:	9102c3ff 	add	sp, sp, #0xb0
  5750c8:	d65f03c0 	ret
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6179
  5750cc:	f94043e0 	ldr	x0, [sp, #128]
  5750d0:	eb00005f 	cmp	x2, x0
  5750d4:	5400246b 	b.lt	575560 <initialize_locals+0x650>  // b.tstop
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
  575100:	b4fff920 	cbz	x0, 575024 <initialize_locals+0x114>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  575104:	f9400814 	ldr	x20, [x0, #16]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6202
  575108:	f100029f 	cmp	x20, #0x0
  57510c:	54fff8cd 	b.le	575024 <initialize_locals+0x114>
  575110:	f94043e1 	ldr	x1, [sp, #128]
  575114:	91006000 	add	x0, x0, #0x18
  575118:	d2800019 	mov	x25, #0x0                   	// #0
  57511c:	a9035bf5 	stp	x21, x22, [sp, #48]
  575120:	a90463f7 	stp	x23, x24, [sp, #64]
  575124:	f90047e0 	str	x0, [sp, #136]
  575128:	8b010e73 	add	x19, x19, x1, lsl #3
  57512c:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6204
  575130:	f94047e0 	ldr	x0, [sp, #136]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6205
  575134:	f8797a75 	ldr	x21, [x19, x25, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6204
  575138:	f8797818 	ldr	x24, [x0, x25, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6208
  57513c:	b40024f8 	cbz	x24, 5755d8 <initialize_locals+0x6c8>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  575140:	f9400700 	ldr	x0, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  575144:	f9405400 	ldr	x0, [x0, #168]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6208
  575148:	36e02480 	tbz	w0, #28, 5755d8 <initialize_locals+0x6c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  57514c:	b9803f76 	ldrsw	x22, [x27, #60]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6217
  575150:	f940336b 	ldr	x11, [x27, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6221
  575154:	91000ac1 	add	x1, x22, #0x2
  575158:	eb1a003f 	cmp	x1, x26
  57515c:	9a9ad021 	csel	x1, x1, x26, le
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6222
  575160:	eb0102df 	cmp	x22, x1
  575164:	54000f6a 	b.ge	575350 <initialize_locals+0x440>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  575168:	aa1603e0 	mov	x0, x22
  57516c:	91006177 	add	x23, x11, #0x18
  575170:	14000004 	b	575180 <initialize_locals+0x270>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6222
  575174:	91000400 	add	x0, x0, #0x1
  575178:	eb00003f 	cmp	x1, x0
  57517c:	54000ee0 	b.eq	575358 <initialize_locals+0x448>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6223
  575180:	f8607ae3 	ldr	x3, [x23, x0, lsl #3]
  575184:	eb18007f 	cmp	x3, x24
  575188:	54ffff61 	b.ne	575174 <initialize_locals+0x264>  // b.any
  57518c:	d37df000 	lsl	x0, x0, #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6291
  575190:	f8606b81 	ldr	x1, [x28, x0]
  575194:	b5001161 	cbnz	x1, 5753c0 <initialize_locals+0x4b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6297
  575198:	f8206b95 	str	x21, [x28, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6202 (discriminator 2)
  57519c:	91000739 	add	x25, x25, #0x1
  5751a0:	eb19029f 	cmp	x20, x25
  5751a4:	54fffc61 	b.ne	575130 <initialize_locals+0x220>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6302
  5751a8:	f94043e0 	ldr	x0, [sp, #128]
  5751ac:	b9803b73 	ldrsw	x19, [x27, #56]
  5751b0:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5751b4:	a94463f7 	ldp	x23, x24, [sp, #64]
  5751b8:	eb00027f 	cmp	x19, x0
  5751bc:	54fff3cb 	b.lt	575034 <initialize_locals+0x124>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6309
  5751c0:	54fff40d 	b.le	575040 <initialize_locals+0x130>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6310
  5751c4:	f9404be0 	ldr	x0, [sp, #144]
  5751c8:	f9401c05 	ldr	x5, [x0, #56]
  5751cc:	b4002185 	cbz	x5, 5755fc <initialize_locals+0x6ec>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142 (discriminator 1)
  5751d0:	f94008a3 	ldr	x3, [x5, #16]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313 (discriminator 1)
  5751d4:	f94043e0 	ldr	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6311 (discriminator 1)
  5751d8:	cb030261 	sub	x1, x19, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313 (discriminator 1)
  5751dc:	eb01001f 	cmp	x0, x1
  5751e0:	540006ea 	b.ge	5752bc <initialize_locals+0x3ac>  // b.tcont
  5751e4:	f94043e2 	ldr	x2, [sp, #128]
  5751e8:	cb020024 	sub	x4, x1, x2
  5751ec:	d1000480 	sub	x0, x4, #0x1
  5751f0:	f100101f 	cmp	x0, #0x4
  5751f4:	540020e9 	b.ls	575610 <initialize_locals+0x700>  // b.plast
  5751f8:	8b020f80 	add	x0, x28, x2, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6310
  5751fc:	4f000401 	movi	v1.4s, #0x0
  575200:	d341fc82 	lsr	x2, x4, #1
  575204:	8b021002 	add	x2, x0, x2, lsl #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  575208:	3cc10400 	ldr	q0, [x0], #16
  57520c:	4ee09800 	cmeq	v0.2d, v0.2d, #0
  575210:	6ee08421 	sub	v1.2d, v1.2d, v0.2d
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575214:	eb02001f 	cmp	x0, x2
  575218:	54ffff81 	b.ne	575208 <initialize_locals+0x2f8>  // b.any
  57521c:	5ef1b820 	addp	d0, v1.2d
  575220:	9e660002 	fmov	x2, d0
  575224:	360004a4 	tbz	w4, #0, 5752b8 <initialize_locals+0x3a8>
  575228:	f94043e0 	ldr	x0, [sp, #128]
  57522c:	927ff884 	and	x4, x4, #0xfffffffffffffffe
  575230:	8b040000 	add	x0, x0, x4
  575234:	aa0003e6 	mov	x6, x0
  575238:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  57523c:	f8667b87 	ldr	x7, [x28, x6, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575240:	910004c4 	add	x4, x6, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  575244:	d37df0c0 	lsl	x0, x6, #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  575248:	f10000ff 	cmp	x7, #0x0
  57524c:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575250:	eb04003f 	cmp	x1, x4
  575254:	5400032d 	b.le	5752b8 <initialize_locals+0x3a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  575258:	8b000380 	add	x0, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  57525c:	910008c4 	add	x4, x6, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  575260:	f9400407 	ldr	x7, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  575264:	f10000ff 	cmp	x7, #0x0
  575268:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  57526c:	eb04003f 	cmp	x1, x4
  575270:	5400024d 	b.le	5752b8 <initialize_locals+0x3a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  575274:	f9400807 	ldr	x7, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575278:	91000cc4 	add	x4, x6, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  57527c:	f10000ff 	cmp	x7, #0x0
  575280:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575284:	eb04003f 	cmp	x1, x4
  575288:	5400018d 	b.le	5752b8 <initialize_locals+0x3a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  57528c:	f9400c04 	ldr	x4, [x0, #24]
  575290:	a9035bf5 	stp	x21, x22, [sp, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  575294:	910010d6 	add	x22, x6, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  575298:	f100009f 	cmp	x4, #0x0
  57529c:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6313
  5752a0:	eb16003f 	cmp	x1, x22
  5752a4:	54001bcd 	b.le	57561c <initialize_locals+0x70c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6314
  5752a8:	f9401000 	ldr	x0, [x0, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6315
  5752ac:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5752b0:	f100001f 	cmp	x0, #0x0
  5752b4:	9a821442 	cinc	x2, x2, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6318
  5752b8:	b5003d82 	cbnz	x2, 575a68 <initialize_locals+0xb58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6324
  5752bc:	f9403fe2 	ldr	x2, [sp, #120]
  5752c0:	cb130040 	sub	x0, x2, x19
  5752c4:	eb01005f 	cmp	x2, x1
  5752c8:	8b030000 	add	x0, x0, x3
  5752cc:	9a9fc000 	csel	x0, x0, xzr, gt
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6327
  5752d0:	b4ffeb83 	cbz	x3, 575040 <initialize_locals+0x130>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6329
  5752d4:	eb03001f 	cmp	x0, x3
  5752d8:	54ffeb4a 	b.ge	575040 <initialize_locals+0x130>  // b.tcont
  5752dc:	8b010f81 	add	x1, x28, x1, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6331
  5752e0:	910060a5 	add	x5, x5, #0x18
  5752e4:	14000004 	b	5752f4 <initialize_locals+0x3e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6329
  5752e8:	91000400 	add	x0, x0, #0x1
  5752ec:	eb03001f 	cmp	x0, x3
  5752f0:	54ffea80 	b.eq	575040 <initialize_locals+0x130>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6330
  5752f4:	f8607822 	ldr	x2, [x1, x0, lsl #3]
  5752f8:	b5ffff82 	cbnz	x2, 5752e8 <initialize_locals+0x3d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6331
  5752fc:	f86078a2 	ldr	x2, [x5, x0, lsl #3]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  575300:	f9400044 	ldr	x4, [x2]
  575304:	91000484 	add	x4, x4, #0x1
  575308:	f9000044 	str	x4, [x2]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6333
  57530c:	f8207822 	str	x2, [x1, x0, lsl #3]
  575310:	17fffff6 	b	5752e8 <initialize_locals+0x3d8>
  575314:	d341fc81 	lsr	x1, x4, #1
  575318:	d37cec21 	lsl	x1, x1, #4
  57531c:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  575320:	3ce06a60 	ldr	q0, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  575324:	3ca06b80 	str	q0, [x28, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170 (discriminator 3)
  575328:	91004000 	add	x0, x0, #0x10
  57532c:	eb00003f 	cmp	x1, x0
  575330:	54ffff81 	b.ne	575320 <initialize_locals+0x410>  // b.any
  575334:	f9403fe1 	ldr	x1, [sp, #120]
  575338:	927ff820 	and	x0, x1, #0xfffffffffffffffe
  57533c:	3607e4a1 	tbz	w1, #0, 574fd0 <initialize_locals+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171 (discriminator 3)
  575340:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173 (discriminator 3)
  575344:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177 (discriminator 3)
  575348:	35ffec23 	cbnz	w3, 5750cc <initialize_locals+0x1bc>
  57534c:	17ffff23 	b	574fd8 <initialize_locals+0xc8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6218
  575350:	aa1603e1 	mov	x1, x22
  575354:	d503201f 	nop
vdupq_n_u64():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:13623
  575358:	4e080f02 	dup	v2.2d, x24
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6228
  57535c:	91000c20 	add	x0, x1, #0x3
  575360:	eb00035f 	cmp	x26, x0
  575364:	5400066d 	b.le	575430 <initialize_locals+0x520>
  575368:	8b010d60 	add	x0, x11, x1, lsl #3
  57536c:	14000004 	b	57537c <initialize_locals+0x46c>
  575370:	aa0203e1 	mov	x1, x2
  575374:	eb03035f 	cmp	x26, x3
  575378:	5400060d 	b.le	575438 <initialize_locals+0x528>
vld1q_u8():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:15328
  57537c:	3cc18000 	ldur	q0, [x0, #24]
  575380:	3cc28001 	ldur	q1, [x0, #40]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6228
  575384:	91001c23 	add	x3, x1, #0x7
  575388:	91001022 	add	x2, x1, #0x4
  57538c:	91008000 	add	x0, x0, #0x20
vceqq_u64():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:10614
  575390:	6ee28c00 	cmeq	v0.2d, v0.2d, v2.2d
  575394:	6ee28c21 	cmeq	v1.2d, v1.2d, v2.2d
vcombine_u32():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:6034
  575398:	4e811800 	uzp1	v0.4s, v0.4s, v1.4s
vmovn_u32():
/usr/lib/gcc/aarch64-openEuler-linux/12/include/arm_neon.h:7491
  57539c:	0e612800 	xtn	v0.4h, v0.4s
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6235
  5753a0:	9e660004 	fmov	x4, d0
  5753a4:	b4fffe64 	cbz	x4, 575370 <initialize_locals+0x460>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6236
  5753a8:	dac00080 	rbit	x0, x4
  5753ac:	dac01000 	clz	x0, x0
  5753b0:	8b401020 	add	x0, x1, x0, lsr #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6291
  5753b4:	d37df000 	lsl	x0, x0, #3
  5753b8:	f8606b81 	ldr	x1, [x28, x0]
  5753bc:	b4ffeee1 	cbz	x1, 575198 <initialize_locals+0x288>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6292
  5753c0:	f9404be0 	ldr	x0, [sp, #144]
  5753c4:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  5753c8:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  5753cc:	aa1803e4 	mov	x4, x24
  5753d0:	f9462021 	ldr	x1, [x1, #3136]
  5753d4:	910f4042 	add	x2, x2, #0x3d0
  5753d8:	f9401403 	ldr	x3, [x0, #40]
  5753dc:	f94057e0 	ldr	x0, [sp, #168]
  5753e0:	94007fa8 	bl	595280 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6295
  5753e4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6284 (discriminator 1)
  5753e8:	eb19029f 	cmp	x20, x25
  5753ec:	540001ad 	b.le	575420 <initialize_locals+0x510>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6285
  5753f0:	f8797a62 	ldr	x2, [x19, x25, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6284
  5753f4:	91000739 	add	x25, x25, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6286
  5753f8:	f9400041 	ldr	x1, [x2]
  5753fc:	aa0203e0 	mov	x0, x2
  575400:	d1000421 	sub	x1, x1, #0x1
  575404:	f9000041 	str	x1, [x2]
  575408:	b5000081 	cbnz	x1, 575418 <initialize_locals+0x508>
  57540c:	f9400441 	ldr	x1, [x2, #8]
  575410:	f9401821 	ldr	x1, [x1, #48]
  575414:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6284 (discriminator 3)
  575418:	eb19029f 	cmp	x20, x25
  57541c:	54fffea1 	b.ne	5753f0 <initialize_locals+0x4e0>  // b.any
  575420:	a9435bf5 	ldp	x21, x22, [sp, #48]
  575424:	a94463f7 	ldp	x23, x24, [sp, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  575428:	12800000 	mov	w0, #0xffffffff            	// #-1
  57542c:	17ffff22 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6228
  575430:	aa0103e2 	mov	x2, x1
  575434:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6241
  575438:	eb02035f 	cmp	x26, x2
  57543c:	5400036d 	b.le	5754a8 <initialize_locals+0x598>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6217
  575440:	91006177 	add	x23, x11, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  575444:	d37df040 	lsl	x0, x2, #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6243
  575448:	f8627ae1 	ldr	x1, [x23, x2, lsl #3]
  57544c:	eb01031f 	cmp	x24, x1
  575450:	54ffea00 	b.eq	575190 <initialize_locals+0x280>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6241
  575454:	91000441 	add	x1, x2, #0x1
  575458:	eb01035f 	cmp	x26, x1
  57545c:	5400026d 	b.le	5754a8 <initialize_locals+0x598>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  575460:	91002001 	add	x1, x0, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6243
  575464:	f8616ae3 	ldr	x3, [x23, x1]
  575468:	eb03031f 	cmp	x24, x3
  57546c:	54000ce0 	b.eq	575608 <initialize_locals+0x6f8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6241
  575470:	91000841 	add	x1, x2, #0x2
  575474:	eb01035f 	cmp	x26, x1
  575478:	5400018d 	b.le	5754a8 <initialize_locals+0x598>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  57547c:	91004001 	add	x1, x0, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6243
  575480:	f8616ae3 	ldr	x3, [x23, x1]
  575484:	eb03031f 	cmp	x24, x3
  575488:	54000c00 	b.eq	575608 <initialize_locals+0x6f8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6241
  57548c:	91000c42 	add	x2, x2, #0x3
  575490:	eb02035f 	cmp	x26, x2
  575494:	540000ad 	b.le	5754a8 <initialize_locals+0x598>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  575498:	91006000 	add	x0, x0, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6243
  57549c:	f8606ae1 	ldr	x1, [x23, x0]
  5754a0:	eb01031f 	cmp	x24, x1
  5754a4:	54ffe760 	b.eq	575190 <initialize_locals+0x280>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6249 (discriminator 1)
  5754a8:	91006177 	add	x23, x11, #0x18
  5754ac:	14000009 	b	5754d0 <initialize_locals+0x5c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6251
  5754b0:	f8767ae1 	ldr	x1, [x23, x22, lsl #3]
  5754b4:	52800042 	mov	w2, #0x2                   	// #2
  5754b8:	aa1803e0 	mov	x0, x24
  5754bc:	97fd7e59 	bl	4d4e20 <PyObject_RichCompareBool>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6252
  5754c0:	7100001f 	cmp	w0, #0x0
  5754c4:	540004ac 	b.gt	575558 <initialize_locals+0x648>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6249
  5754c8:	910006d6 	add	x22, x22, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6255
  5754cc:	54fff8e1 	b.ne	5753e8 <initialize_locals+0x4d8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6249 (discriminator 1)
  5754d0:	eb16035f 	cmp	x26, x22
  5754d4:	54fffeec 	b.gt	5754b0 <initialize_locals+0x5a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6261
  5754d8:	f94053e0 	ldr	x0, [sp, #160]
  5754dc:	b4000a40 	cbz	x0, 575624 <initialize_locals+0x714>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6277
  5754e0:	aa1803e1 	mov	x1, x24
  5754e4:	aa1503e2 	mov	x2, x21
  5754e8:	97fd2eb6 	bl	4c0fc0 <PyDict_SetItem>
  5754ec:	3100041f 	cmn	w0, #0x1
  5754f0:	54fff7c0 	b.eq	5753e8 <initialize_locals+0x4d8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6280
  5754f4:	f94002a0 	ldr	x0, [x21]
  5754f8:	d1000400 	sub	x0, x0, #0x1
  5754fc:	f90002a0 	str	x0, [x21]
  575500:	b5ffe4e0 	cbnz	x0, 57519c <initialize_locals+0x28c>
  575504:	f94006a1 	ldr	x1, [x21, #8]
  575508:	aa1503e0 	mov	x0, x21
  57550c:	f9401821 	ldr	x1, [x1, #48]
  575510:	d63f0020 	blr	x1
  575514:	17ffff22 	b	57519c <initialize_locals+0x28c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6353
  575518:	f94057e0 	ldr	x0, [sp, #168]
  57551c:	f9403000 	ldr	x0, [x0, #96]
  575520:	b5fff840 	cbnz	x0, 575428 <initialize_locals+0x518>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6357
  575524:	91000694 	add	x20, x20, #0x1
  575528:	17fffecd 	b	57505c <initialize_locals+0x14c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6177
  57552c:	121e0023 	and	w3, w1, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6159
  575530:	f90053ff 	str	xzr, [sp, #160]
  575534:	17fffe93 	b	574f80 <initialize_locals+0x70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  575538:	d2800000 	mov	x0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6171
  57553c:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6173
  575540:	f8207b81 	str	x1, [x28, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6170
  575544:	f9403fe1 	ldr	x1, [sp, #120]
  575548:	91000400 	add	x0, x0, #0x1
  57554c:	eb00003f 	cmp	x1, x0
  575550:	54ffd341 	b.ne	574fb8 <initialize_locals+0xa8>  // b.any
  575554:	17fffe9f 	b	574fd0 <initialize_locals+0xc0>
  575558:	d37df2c0 	lsl	x0, x22, #3
  57555c:	17ffff0d 	b	575190 <initialize_locals+0x280>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6184
  575560:	aa0003e1 	mov	x1, x0
  575564:	f9403fe0 	ldr	x0, [sp, #120]
  575568:	cb000021 	sub	x1, x1, x0
  57556c:	8b000e60 	add	x0, x19, x0, lsl #3
  575570:	97fdbd14 	bl	4e49c0 <_PyTuple_FromArraySteal>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6186
  575574:	b5ffdc20 	cbnz	x0, 5750f8 <initialize_locals+0x1e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6373
  575578:	f9404fe0 	ldr	x0, [sp, #152]
  57557c:	b4fff560 	cbz	x0, 575428 <initialize_locals+0x518>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6375
  575580:	f9400814 	ldr	x20, [x0, #16]
  575584:	f94043e0 	ldr	x0, [sp, #128]
  575588:	8b140014 	add	x20, x0, x20
  57558c:	eb00029f 	cmp	x20, x0
  575590:	54fff4cd 	b.le	575428 <initialize_locals+0x518>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6376
  575594:	f94043e0 	ldr	x0, [sp, #128]
  575598:	f8607a61 	ldr	x1, [x19, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6375
  57559c:	91000400 	add	x0, x0, #0x1
  5755a0:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6376
  5755a4:	f9400022 	ldr	x2, [x1]
  5755a8:	aa0103e0 	mov	x0, x1
  5755ac:	d1000442 	sub	x2, x2, #0x1
  5755b0:	f9000022 	str	x2, [x1]
  5755b4:	b5000082 	cbnz	x2, 5755c4 <initialize_locals+0x6b4>
  5755b8:	f9400421 	ldr	x1, [x1, #8]
  5755bc:	f9401821 	ldr	x1, [x1, #48]
  5755c0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6375 (discriminator 3)
  5755c4:	f94043e0 	ldr	x0, [sp, #128]
  5755c8:	eb00029f 	cmp	x20, x0
  5755cc:	54fffe41 	b.ne	575594 <initialize_locals+0x684>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  5755d0:	12800000 	mov	w0, #0xffffffff            	// #-1
  5755d4:	17fffeb8 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6209
  5755d8:	f9404be0 	ldr	x0, [sp, #144]
  5755dc:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  5755e0:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  5755e4:	f9462021 	ldr	x1, [x1, #3136]
  5755e8:	910cc042 	add	x2, x2, #0x330
  5755ec:	f9401403 	ldr	x3, [x0, #40]
  5755f0:	f94057e0 	ldr	x0, [sp, #168]
  5755f4:	94007f23 	bl	595280 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6212
  5755f8:	17ffff7c 	b	5753e8 <initialize_locals+0x4d8>
  5755fc:	aa1303e1 	mov	x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6310
  575600:	d2800003 	mov	x3, #0x0                   	// #0
  575604:	17fffef8 	b	5751e4 <initialize_locals+0x2d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6242
  575608:	aa0103e0 	mov	x0, x1
  57560c:	17fffee1 	b	575190 <initialize_locals+0x280>
  575610:	f94043e6 	ldr	x6, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6312
  575614:	d2800002 	mov	x2, #0x0                   	// #0
  575618:	17ffff09 	b	57523c <initialize_locals+0x32c>
  57561c:	a9435bf5 	ldp	x21, x22, [sp, #48]
  575620:	17ffff26 	b	5752b8 <initialize_locals+0x3a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6264
  575624:	f9404be1 	ldr	x1, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6263
  575628:	b9403f60 	ldr	w0, [x27, #60]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6264
  57562c:	f9401436 	ldr	x22, [x1, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6263
  575630:	34000a80 	cbz	w0, 575780 <initialize_locals+0x870>
positional_only_passed_as_keyword():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6009
  575634:	d2800000 	mov	x0, #0x0                   	// #0
  575638:	97fcd46e 	bl	4aa7f0 <PyList_New>
  57563c:	aa0003f5 	mov	x21, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6010
  575640:	b4ffed40 	cbz	x0, 5753e8 <initialize_locals+0x4d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013 (discriminator 1)
  575644:	b9403f60 	ldr	w0, [x27, #60]
  575648:	7100001f 	cmp	w0, #0x0
  57564c:	5400086d 	b.le	575758 <initialize_locals+0x848>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6008
  575650:	5280001a 	mov	w26, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013
  575654:	52800017 	mov	w23, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6014
  575658:	f9403360 	ldr	x0, [x27, #96]
  57565c:	8b37cc00 	add	x0, x0, w23, sxtw #3
  575660:	f9400c00 	ldr	x0, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016
  575664:	5280001c 	mov	w28, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6014
  575668:	f9003fe0 	str	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016
  57566c:	d2800000 	mov	x0, #0x0                   	// #0
  575670:	1400000e 	b	5756a8 <initialize_locals+0x798>
  575674:	f90043e5 	str	x5, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  575678:	97fd7dea 	bl	4d4e20 <PyObject_RichCompareBool>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  57567c:	f94043e5 	ldr	x5, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  575680:	2a0003e2 	mov	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  575684:	aa1503e0 	mov	x0, x21
  575688:	aa0503e1 	mov	x1, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6029
  57568c:	7100005f 	cmp	w2, #0x0
  575690:	5400038c 	b.gt	575700 <initialize_locals+0x7f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6034
  575694:	54000241 	b.ne	5756dc <initialize_locals+0x7cc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6016 (discriminator 2)
  575698:	1100079c 	add	w28, w28, #0x1
  57569c:	93407f80 	sxtw	x0, w28
  5756a0:	eb00029f 	cmp	x20, x0
  5756a4:	54001f2d 	b.le	575a88 <initialize_locals+0xb78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5756a8:	f9404fe1 	ldr	x1, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5756ac:	52800042 	mov	w2, #0x2                   	// #2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5756b0:	8b000c21 	add	x1, x1, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5756b4:	f9403fe0 	ldr	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6018
  5756b8:	f9400c25 	ldr	x5, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6027
  5756bc:	aa0503e1 	mov	x1, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6019
  5756c0:	eb05001f 	cmp	x0, x5
  5756c4:	54fffd81 	b.ne	575674 <initialize_locals+0x764>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6020
  5756c8:	aa0003e1 	mov	x1, x0
  5756cc:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6023
  5756d0:	1100075a 	add	w26, w26, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6020
  5756d4:	97fcd59f 	bl	4aad50 <PyList_Append>
  5756d8:	34fffe00 	cbz	w0, 575698 <initialize_locals+0x788>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6062
  5756dc:	f94002a0 	ldr	x0, [x21]
  5756e0:	d1000400 	sub	x0, x0, #0x1
  5756e4:	f90002a0 	str	x0, [x21]
  5756e8:	b5ffe800 	cbnz	x0, 5753e8 <initialize_locals+0x4d8>
  5756ec:	f94006a1 	ldr	x1, [x21, #8]
  5756f0:	aa1503e0 	mov	x0, x21
  5756f4:	f9401821 	ldr	x1, [x1, #48]
  5756f8:	d63f0020 	blr	x1
  5756fc:	17ffff3b 	b	5753e8 <initialize_locals+0x4d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  575700:	97fcd594 	bl	4aad50 <PyList_Append>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6033
  575704:	1100075a 	add	w26, w26, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6030
  575708:	34fffc80 	cbz	w0, 575698 <initialize_locals+0x788>
  57570c:	17fffff4 	b	5756dc <initialize_locals+0x7cc>
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6368 (discriminator 2)
  575710:	f94043e0 	ldr	x0, [sp, #128]
  575714:	d2800014 	mov	x20, #0x0                   	// #0
  575718:	f100001f 	cmp	x0, #0x0
  57571c:	54fff2ed 	b.le	575578 <initialize_locals+0x668>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6369
  575720:	f8747a61 	ldr	x1, [x19, x20, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6368
  575724:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6369
  575728:	f9400022 	ldr	x2, [x1]
  57572c:	aa0103e0 	mov	x0, x1
  575730:	d1000442 	sub	x2, x2, #0x1
  575734:	f9000022 	str	x2, [x1]
  575738:	b5000082 	cbnz	x2, 575748 <initialize_locals+0x838>
  57573c:	f9400421 	ldr	x1, [x1, #8]
  575740:	f9401821 	ldr	x1, [x1, #48]
  575744:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6368 (discriminator 3)
  575748:	f94043e0 	ldr	x0, [sp, #128]
  57574c:	eb14001f 	cmp	x0, x20
  575750:	54fffe81 	b.ne	575720 <initialize_locals+0x810>  // b.any
  575754:	17ffff89 	b	575578 <initialize_locals+0x668>
positional_only_passed_as_keyword():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6058
  575758:	f94002a0 	ldr	x0, [x21]
  57575c:	d1000400 	sub	x0, x0, #0x1
  575760:	f90002a0 	str	x0, [x21]
  575764:	b50000a0 	cbnz	x0, 575778 <initialize_locals+0x868>
  575768:	f94006a1 	ldr	x1, [x21, #8]
  57576c:	aa1503e0 	mov	x0, x21
  575770:	f9401821 	ldr	x1, [x1, #48]
  575774:	d63f0020 	blr	x1
  575778:	f9404be0 	ldr	x0, [sp, #144]
  57577c:	f9401416 	ldr	x22, [x0, #40]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6271
  575780:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  575784:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  575788:	f94057e0 	ldr	x0, [sp, #168]
  57578c:	aa1803e4 	mov	x4, x24
  575790:	f9462021 	ldr	x1, [x1, #3136]
  575794:	aa1603e3 	mov	x3, x22
  575798:	910e8042 	add	x2, x2, #0x3a0
  57579c:	94007eb9 	bl	595280 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6274
  5757a0:	17ffff12 	b	5753e8 <initialize_locals+0x4d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6303
  5757a4:	f9404be0 	ldr	x0, [sp, #144]
  5757a8:	a9035bf5 	stp	x21, x22, [sp, #48]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757ac:	8b21c261 	add	x1, x19, w1, sxtw
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6303
  5757b0:	f9401415 	ldr	x21, [x0, #40]
  5757b4:	f9401c04 	ldr	x4, [x0, #56]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757b8:	eb01027f 	cmp	x19, x1
  5757bc:	5400152a 	b.ge	575a60 <initialize_locals+0xb50>  // b.tcont
  5757c0:	cb130020 	sub	x0, x1, x19
  5757c4:	d1000402 	sub	x2, x0, #0x1
  5757c8:	f100105f 	cmp	x2, #0x4
  5757cc:	54001449 	b.ls	575a54 <initialize_locals+0xb44>  // b.plast
  5757d0:	8b130f83 	add	x3, x28, x19, lsl #3
  5757d4:	d341fc02 	lsr	x2, x0, #1
  5757d8:	4f000400 	movi	v0.4s, #0x0
  5757dc:	8b021062 	add	x2, x3, x2, lsl #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  5757e0:	3cc10461 	ldr	q1, [x3], #16
  5757e4:	4ee18c21 	cmtst	v1.2d, v1.2d, v1.2d
  5757e8:	6ee18400 	sub	v0.2d, v0.2d, v1.2d
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  5757ec:	eb02007f 	cmp	x3, x2
  5757f0:	54ffff81 	b.ne	5757e0 <initialize_locals+0x8d0>  // b.any
  5757f4:	5ef1b800 	addp	d0, v0.2d
  5757f8:	9e660014 	fmov	x20, d0
  5757fc:	36000400 	tbz	w0, #0, 57587c <initialize_locals+0x96c>
  575800:	927ff800 	and	x0, x0, #0xfffffffffffffffe
  575804:	8b130000 	add	x0, x0, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575808:	d37df002 	lsl	x2, x0, #3
  57580c:	f8626b83 	ldr	x3, [x28, x2]
  575810:	b4000043 	cbz	x3, 575818 <initialize_locals+0x908>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575814:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575818:	91000403 	add	x3, x0, #0x1
  57581c:	eb03003f 	cmp	x1, x3
  575820:	540002ed 	b.le	57587c <initialize_locals+0x96c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575824:	8b020382 	add	x2, x28, x2
  575828:	f9400443 	ldr	x3, [x2, #8]
  57582c:	b4000043 	cbz	x3, 575834 <initialize_locals+0x924>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575830:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575834:	91000803 	add	x3, x0, #0x2
  575838:	eb03003f 	cmp	x1, x3
  57583c:	5400020d 	b.le	57587c <initialize_locals+0x96c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575840:	f9400843 	ldr	x3, [x2, #16]
  575844:	b4000043 	cbz	x3, 57584c <initialize_locals+0x93c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575848:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  57584c:	91000c03 	add	x3, x0, #0x3
  575850:	eb03003f 	cmp	x1, x3
  575854:	5400014d 	b.le	57587c <initialize_locals+0x96c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575858:	f9400c43 	ldr	x3, [x2, #24]
  57585c:	b4000043 	cbz	x3, 575864 <initialize_locals+0x954>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575860:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958 (discriminator 2)
  575864:	91001000 	add	x0, x0, #0x4
  575868:	eb00003f 	cmp	x1, x0
  57586c:	5400008d 	b.le	57587c <initialize_locals+0x96c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5959
  575870:	f9401040 	ldr	x0, [x2, #32]
  575874:	b4000040 	cbz	x0, 57587c <initialize_locals+0x96c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5960
  575878:	91000694 	add	x20, x20, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5963
  57587c:	b4000064 	cbz	x4, 575888 <initialize_locals+0x978>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  575880:	f9400881 	ldr	x1, [x4, #16]
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5964
  575884:	b50008e1 	cbnz	x1, 5759a0 <initialize_locals+0xa90>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  575888:	b0000760 	adrp	x0, 662000 <_IO_stdin_used+0xc9d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5970
  57588c:	f100067f 	cmp	x19, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  575890:	aa1303e1 	mov	x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5970
  575894:	1a9f07f9 	cset	w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5971
  575898:	910ba000 	add	x0, x0, #0x2e8
  57589c:	97fee889 	bl	52fac0 <PyUnicode_FromFormat>
  5758a0:	aa0003f3 	mov	x19, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5973
  5758a4:	b4000d33 	cbz	x19, 575a48 <initialize_locals+0xb38>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5975
  5758a8:	a90463f7 	stp	x23, x24, [sp, #64]
  5758ac:	b4000a94 	cbz	x20, 5759fc <initialize_locals+0xaec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5977
  5758b0:	f94043e0 	ldr	x0, [sp, #128]
  5758b4:	d0000837 	adrp	x23, 67b000 <_IO_stdin_used+0x259d0>
  5758b8:	90000878 	adrp	x24, 681000 <_IO_stdin_used+0x2b9d0>
  5758bc:	aa1403e2 	mov	x2, x20
  5758c0:	911d42f7 	add	x23, x23, #0x750
  5758c4:	91390318 	add	x24, x24, #0xe40
  5758c8:	f100041f 	cmp	x0, #0x1
  5758cc:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1b9d0>
  5758d0:	9a971301 	csel	x1, x24, x23, ne	// ne = any
  5758d4:	91104000 	add	x0, x0, #0x410
  5758d8:	f100069f 	cmp	x20, #0x1
  5758dc:	9a971303 	csel	x3, x24, x23, ne	// ne = any
  5758e0:	97fee878 	bl	52fac0 <PyUnicode_FromFormat>
  5758e4:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5981
  5758e8:	b4000720 	cbz	x0, 5759cc <initialize_locals+0xabc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5758ec:	90001100 	adrp	x0, 795000 <property_methods+0x68>
  5758f0:	f9462001 	ldr	x1, [x0, #3136]
  5758f4:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1b9d0>
  5758f8:	35000659 	cbnz	w25, 5759c0 <initialize_locals+0xab0>
  5758fc:	aa1703e5 	mov	x5, x23
  575900:	910ca000 	add	x0, x0, #0x328
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991 (discriminator 8)
  575904:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  575908:	f94043e6 	ldr	x6, [sp, #128]
  57590c:	aa1503e3 	mov	x3, x21
  575910:	aa1403e7 	mov	x7, x20
  575914:	91114042 	add	x2, x2, #0x450
  575918:	aa1303e4 	mov	x4, x19
  57591c:	f90003e0 	str	x0, [sp]
  575920:	f94057e0 	ldr	x0, [sp, #168]
  575924:	94007e57 	bl	595280 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5999 (discriminator 8)
  575928:	f9400260 	ldr	x0, [x19]
  57592c:	d1000400 	sub	x0, x0, #0x1
  575930:	f9000260 	str	x0, [x19]
  575934:	b50000a0 	cbnz	x0, 575948 <initialize_locals+0xa38>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5999
  575938:	f9400661 	ldr	x1, [x19, #8]
  57593c:	aa1303e0 	mov	x0, x19
  575940:	f9401821 	ldr	x1, [x1, #48]
  575944:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6000 (discriminator 3)
  575948:	f9400280 	ldr	x0, [x20]
  57594c:	d1000400 	sub	x0, x0, #0x1
  575950:	f9000280 	str	x0, [x20]
  575954:	b5ffd660 	cbnz	x0, 575420 <initialize_locals+0x510>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6000
  575958:	f9400681 	ldr	x1, [x20, #8]
  57595c:	aa1403e0 	mov	x0, x20
  575960:	f9401821 	ldr	x1, [x1, #48]
  575964:	d63f0020 	blr	x1
  575968:	a9435bf5 	ldp	x21, x22, [sp, #48]
  57596c:	a94463f7 	ldp	x23, x24, [sp, #64]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  575970:	12800000 	mov	w0, #0xffffffff            	// #-1
  575974:	17fffdd0 	b	5750b4 <initialize_locals+0x1a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6360
  575978:	f9404be0 	ldr	x0, [sp, #144]
  57597c:	aa1c03e4 	mov	x4, x28
  575980:	aa1403e2 	mov	x2, x20
  575984:	aa1b03e1 	mov	x1, x27
  575988:	92800003 	mov	x3, #0xffffffffffffffff    	// #-1
  57598c:	f9401405 	ldr	x5, [x0, #40]
  575990:	f94057e0 	ldr	x0, [sp, #168]
  575994:	97fffca7 	bl	574c30 <missing_arguments>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  575998:	12800000 	mov	w0, #0xffffffff            	// #-1
  57599c:	17fffdc6 	b	5750b4 <initialize_locals+0x1a4>
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5967
  5759a0:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1b9d0>
  5759a4:	cb010261 	sub	x1, x19, x1
  5759a8:	aa1303e2 	mov	x2, x19
  5759ac:	91100000 	add	x0, x0, #0x400
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5966
  5759b0:	52800039 	mov	w25, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5967
  5759b4:	97fee843 	bl	52fac0 <PyUnicode_FromFormat>
  5759b8:	aa0003f3 	mov	x19, x0
  5759bc:	17ffffba 	b	5758a4 <initialize_locals+0x994>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  5759c0:	aa1803e5 	mov	x5, x24
  5759c4:	910ca000 	add	x0, x0, #0x328
  5759c8:	17ffffcf 	b	575904 <initialize_locals+0x9f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5982
  5759cc:	f9400260 	ldr	x0, [x19]
  5759d0:	d1000400 	sub	x0, x0, #0x1
  5759d4:	f9000260 	str	x0, [x19]
  5759d8:	b5ffd240 	cbnz	x0, 575420 <initialize_locals+0x510>
  5759dc:	f9400661 	ldr	x1, [x19, #8]
  5759e0:	aa1303e0 	mov	x0, x19
  5759e4:	f9401821 	ldr	x1, [x1, #48]
  5759e8:	d63f0020 	blr	x1
  5759ec:	a9435bf5 	ldp	x21, x22, [sp, #48]
  5759f0:	a94463f7 	ldp	x23, x24, [sp, #64]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  5759f4:	12800000 	mov	w0, #0xffffffff            	// #-1
  5759f8:	17fffdaf 	b	5750b4 <initialize_locals+0x1a4>
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5988
  5759fc:	d0000837 	adrp	x23, 67b000 <_IO_stdin_used+0x259d0>
  575a00:	911d42f7 	add	x23, x23, #0x750
  575a04:	aa1703e0 	mov	x0, x23
  575a08:	97fee496 	bl	52ec60 <PyUnicode_FromString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  575a0c:	90000861 	adrp	x1, 681000 <_IO_stdin_used+0x2b9d0>
  575a10:	7100033f 	cmp	w25, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5988
  575a14:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5991
  575a18:	91390021 	add	x1, x1, #0xe40
  575a1c:	9a971025 	csel	x5, x1, x23, ne	// ne = any
  575a20:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  575a24:	900007e0 	adrp	x0, 671000 <_IO_stdin_used+0x1b9d0>
  575a28:	f94043e1 	ldr	x1, [sp, #128]
  575a2c:	90001103 	adrp	x3, 795000 <property_methods+0x68>
  575a30:	910ca042 	add	x2, x2, #0x328
  575a34:	910c8000 	add	x0, x0, #0x320
  575a38:	f100043f 	cmp	x1, #0x1
  575a3c:	f9462061 	ldr	x1, [x3, #3136]
  575a40:	9a820000 	csel	x0, x0, x2, eq	// eq = none
  575a44:	17ffffb0 	b	575904 <initialize_locals+0x9f4>
  575a48:	a9435bf5 	ldp	x21, x22, [sp, #48]
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  575a4c:	12800000 	mov	w0, #0xffffffff            	// #-1
  575a50:	17fffd99 	b	5750b4 <initialize_locals+0x1a4>
too_many_positional():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5958
  575a54:	aa1303e0 	mov	x0, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5951
  575a58:	d2800014 	mov	x20, #0x0                   	// #0
  575a5c:	17ffff6b 	b	575808 <initialize_locals+0x8f8>
  575a60:	d2800014 	mov	x20, #0x0                   	// #0
  575a64:	17ffff86 	b	57587c <initialize_locals+0x96c>
initialize_locals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6319
  575a68:	f9404be0 	ldr	x0, [sp, #144]
  575a6c:	aa1c03e4 	mov	x4, x28
  575a70:	aa1b03e1 	mov	x1, x27
  575a74:	f9401405 	ldr	x5, [x0, #40]
  575a78:	f94057e0 	ldr	x0, [sp, #168]
  575a7c:	97fffc6d 	bl	574c30 <missing_arguments>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6381
  575a80:	12800000 	mov	w0, #0xffffffff            	// #-1
  575a84:	17fffd8c 	b	5750b4 <initialize_locals+0x1a4>
positional_only_passed_as_keyword():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6013 (discriminator 2)
  575a88:	b9403f60 	ldr	w0, [x27, #60]
  575a8c:	110006f7 	add	w23, w23, #0x1
  575a90:	6b0002ff 	cmp	w23, w0
  575a94:	54ffde2b 	b.lt	575658 <initialize_locals+0x748>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6040
  575a98:	34ffe61a 	cbz	w26, 575758 <initialize_locals+0x848>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6041
  575a9c:	f0000720 	adrp	x0, 65c000 <_IO_stdin_used+0x69d0>
  575aa0:	9138a000 	add	x0, x0, #0xe28
  575aa4:	97fee46f 	bl	52ec60 <PyUnicode_FromString>
  575aa8:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6042
  575aac:	b4ffe180 	cbz	x0, 5756dc <initialize_locals+0x7cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6045
  575ab0:	aa1503e1 	mov	x1, x21
  575ab4:	97feba3f 	bl	5243b0 <PyUnicode_Join>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6046
  575ab8:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6045
  575abc:	aa0003f7 	mov	x23, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6046
  575ac0:	d1000420 	sub	x0, x1, #0x1
  575ac4:	f9000300 	str	x0, [x24]
  575ac8:	b50000a0 	cbnz	x0, 575adc <initialize_locals+0xbcc>
  575acc:	f9400701 	ldr	x1, [x24, #8]
  575ad0:	aa1803e0 	mov	x0, x24
  575ad4:	f9401821 	ldr	x1, [x1, #48]
  575ad8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6047 (discriminator 3)
  575adc:	b4ffe017 	cbz	x23, 5756dc <initialize_locals+0x7cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6050
  575ae0:	900007e2 	adrp	x2, 671000 <_IO_stdin_used+0x1b9d0>
  575ae4:	90001101 	adrp	x1, 795000 <property_methods+0x68>
  575ae8:	f94057e0 	ldr	x0, [sp, #168]
  575aec:	aa1603e3 	mov	x3, x22
  575af0:	f9462021 	ldr	x1, [x1, #3136]
  575af4:	910d4042 	add	x2, x2, #0x350
  575af8:	aa1703e4 	mov	x4, x23
  575afc:	94007de1 	bl	595280 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6054
  575b00:	f94002e0 	ldr	x0, [x23]
  575b04:	d1000400 	sub	x0, x0, #0x1
  575b08:	f90002e0 	str	x0, [x23]
  575b0c:	b5ffde80 	cbnz	x0, 5756dc <initialize_locals+0x7cc>
  575b10:	f94006e1 	ldr	x1, [x23, #8]
  575b14:	aa1703e0 	mov	x0, x23
  575b18:	f9401821 	ldr	x1, [x1, #48]
  575b1c:	d63f0020 	blr	x1
  575b20:	17fffeef 	b	5756dc <initialize_locals+0x7cc>

Disassembly of section .fini:
