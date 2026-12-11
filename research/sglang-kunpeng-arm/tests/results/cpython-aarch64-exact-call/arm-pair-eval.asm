
python-arm-pair:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

000000000041cf10 <_PyEval_EvalFrameDefault>:
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1630
  41cf10:	a9ab7bfd 	stp	x29, x30, [sp, #-336]!
  41cf14:	910003fd 	mov	x29, sp
  41cf18:	a90153f3 	stp	x19, x20, [sp, #16]
  41cf1c:	a9025bf5 	stp	x21, x22, [sp, #32]
  41cf20:	a90363f7 	stp	x23, x24, [sp, #48]
  41cf24:	a9046bf9 	stp	x25, x26, [sp, #64]
  41cf28:	a90573fb 	stp	x27, x28, [sp, #80]
_Py_EnsureFuncTstateNotNULL():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:99
  41cf2c:	b4045000 	cbz	x0, 42592c <_PyEval_EvalFrameDefault+0x8a1c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1646
  41cf30:	aa0103f4 	mov	x20, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1659
  41cf34:	f9401c01 	ldr	x1, [x0, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1646
  41cf38:	f9400803 	ldr	x3, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1662
  41cf3c:	9103a3e7 	add	x7, sp, #0xe8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1664
  41cf40:	52800026 	mov	w6, #0x1                   	// #1
  41cf44:	aa0003f5 	mov	x21, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1666
  41cf48:	f9400425 	ldr	x5, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1660
  41cf4c:	39400024 	ldrb	w4, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1661
  41cf50:	a90f07f4 	stp	x20, x1, [sp, #240]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1662
  41cf54:	f9001c07 	str	x7, [x0, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1646
  41cf58:	f90037e3 	str	x3, [sp, #104]
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104
  41cf5c:	b9402003 	ldr	w3, [x0, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1664
  41cf60:	39011286 	strb	w6, [x20, #68]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1666
  41cf64:	f9001a85 	str	x5, [x20, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1660
  41cf68:	3903a3e4 	strb	w4, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1670
  41cf6c:	350004a2 	cbnz	w2, 41d000 <_PyEval_EvalFrameDefault+0xf0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1653
  41cf70:	f9003bff 	str	xzr, [sp, #112]
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104
  41cf74:	51000460 	sub	w0, w3, #0x1
  41cf78:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114
  41cf7c:	7100007f 	cmp	w3, #0x0
  41cf80:	54002ccd 	b.le	41d518 <_PyEval_EvalFrameDefault+0x608>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41cf84:	b9404286 	ldr	w6, [x20, #64]
  41cf88:	900014f7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
  41cf8c:	910602f7 	add	x23, x23, #0x180
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cf90:	f9401e87 	ldr	x7, [x20, #56]
  41cf94:	f9401282 	ldr	x2, [x20, #32]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41cf98:	91012299 	add	x25, x20, #0x48
  41cf9c:	8b26cf3c 	add	x28, x25, w6, sxtw #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfa0:	3943a3e3 	ldrb	w3, [sp, #232]
  41cfa4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfa8:	12800004 	mov	w4, #0xffffffff            	// #-1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfac:	794004e0 	ldrh	w0, [x7, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfb0:	f9400c45 	ldr	x5, [x2, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfb4:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfb8:	9102e042 	add	x2, x2, #0xb8
  41cfbc:	910008f8 	add	x24, x7, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfc0:	2a030000 	orr	w0, w0, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfc4:	f9004fe5 	str	x5, [sp, #152]
  41cfc8:	f8568045 	ldur	x5, [x2, #-152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfcc:	92401c03 	and	x3, x0, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfd0:	b9004284 	str	w4, [x20, #64]
  41cfd4:	f9004be2 	str	x2, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1739
  41cfd8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1717
  41cfdc:	f9003fe5 	str	x5, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41cfe0:	d0001c80 	adrp	x0, 7ae000 <_PyHamt_ArrayNode_Type+0x158>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5730
  41cfe4:	900014e2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41cfe8:	910442e4 	add	x4, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41cfec:	913b0000 	add	x0, x0, #0xec0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5730
  41cff0:	91384042 	add	x2, x2, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41cff4:	a90a13e2 	stp	x2, x4, [sp, #160]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41cff8:	f9005be0 	str	x0, [sp, #176]
  41cffc:	d61f0020 	br	x1
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104
  41d000:	51000461 	sub	w1, w3, #0x1
  41d004:	b9002001 	str	w1, [x0, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114
  41d008:	7100007f 	cmp	w3, #0x0
  41d00c:	5400178d 	b.le	41d2fc <_PyEval_EvalFrameDefault+0x3ec>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1675
  41d010:	340002a4 	cbz	w4, 41d064 <_PyEval_EvalFrameDefault+0x154>
trace_function_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1561
  41d014:	f94026a0 	ldr	x0, [x21, #72]
  41d018:	b4000120 	cbz	x0, 41d03c <_PyEval_EvalFrameDefault+0x12c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1575
  41d01c:	90001c45 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  41d020:	f9402ea1 	ldr	x1, [x21, #88]
  41d024:	52800004 	mov	w4, #0x0                   	// #0
  41d028:	aa1403e3 	mov	x3, x20
  41d02c:	910c40a5 	add	x5, x5, #0x310
  41d030:	aa1503e2 	mov	x2, x21
  41d034:	9405698b 	bl	577660 <call_trace_protected>
  41d038:	35001360 	cbnz	w0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1583
  41d03c:	f94022a0 	ldr	x0, [x21, #64]
  41d040:	b4000120 	cbz	x0, 41d064 <_PyEval_EvalFrameDefault+0x154>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1586
  41d044:	90001c45 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  41d048:	f9402aa1 	ldr	x1, [x21, #80]
  41d04c:	52800004 	mov	w4, #0x0                   	// #0
  41d050:	aa1403e3 	mov	x3, x20
  41d054:	910c40a5 	add	x5, x5, #0x310
  41d058:	aa1503e2 	mov	x2, x21
  41d05c:	94056981 	bl	577660 <call_trace_protected>
  41d060:	35001220 	cbnz	w0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5863
  41d064:	f9401281 	ldr	x1, [x20, #32]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d068:	b9804296 	ldrsw	x22, [x20, #64]
  41d06c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5863
  41d070:	12800002 	mov	w2, #0xffffffff            	// #-1
  41d074:	f9401e93 	ldr	x19, [x20, #56]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  41d078:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5863
  41d07c:	f9400c23 	ldr	x3, [x1, #24]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d080:	8b160ef6 	add	x22, x23, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5863
  41d084:	9102e021 	add	x1, x1, #0xb8
  41d088:	91000a73 	add	x19, x19, #0x2
  41d08c:	f9004fe3 	str	x3, [sp, #152]
  41d090:	f8568023 	ldur	x3, [x1, #-152]
  41d094:	b9004282 	str	w2, [x20, #64]
  41d098:	f9004be1 	str	x1, [sp, #144]
  41d09c:	f9003fe3 	str	x3, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5769
  41d0a0:	b40025c0 	cbz	x0, 41d558 <_PyEval_EvalFrameDefault+0x648>
_PyFrame_IsIncomplete():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:150
  41d0a4:	39411680 	ldrb	w0, [x20, #69]
  41d0a8:	7100041f 	cmp	w0, #0x1
  41d0ac:	54001200 	b.eq	41d2ec <_PyEval_EvalFrameDefault+0x3dc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:151 (discriminator 1)
  41d0b0:	f9401280 	ldr	x0, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:150 (discriminator 1)
  41d0b4:	f9401e82 	ldr	x2, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:151 (discriminator 1)
  41d0b8:	b980a801 	ldrsw	x1, [x0, #168]
  41d0bc:	9102e000 	add	x0, x0, #0xb8
  41d0c0:	8b010400 	add	x0, x0, x1, lsl #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:150 (discriminator 1)
  41d0c4:	eb00005f 	cmp	x2, x0
  41d0c8:	54001122 	b.cs	41d2ec <_PyEval_EvalFrameDefault+0x3dc>  // b.hs, b.nlast
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5785
  41d0cc:	f94026a0 	ldr	x0, [x21, #72]
  41d0d0:	b40000a0 	cbz	x0, 41d0e4 <_PyEval_EvalFrameDefault+0x1d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5787
  41d0d4:	f9402ea1 	ldr	x1, [x21, #88]
  41d0d8:	aa1403e3 	mov	x3, x20
  41d0dc:	aa1503e2 	mov	x2, x21
  41d0e0:	94055e50 	bl	574a20 <call_exc_trace>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5766
  41d0e4:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5794
  41d0e8:	f9404be0 	ldr	x0, [sp, #144]
  41d0ec:	cb00027b 	sub	x27, x19, x0
  41d0f0:	9341ff7b 	asr	x27, x27, #1
  41d0f4:	5100077b 	sub	w27, w27, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5796
  41d0f8:	f9401286 	ldr	x6, [x20, #32]
  41d0fc:	f94014c1 	ldr	x1, [x6, #40]
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41d100:	f9400822 	ldr	x2, [x1, #16]
PyBytes_AS_STRING():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/bytesobject.h:41
  41d104:	91008020 	add	x0, x1, #0x20
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6114
  41d108:	8b020004 	add	x4, x0, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6120
  41d10c:	f100a05f 	cmp	x2, #0x28
  41d110:	540004cd 	b.le	41d1a8 <_PyEval_EvalFrameDefault+0x298>
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d114:	39408021 	ldrb	w1, [x1, #32]
  41d118:	12001422 	and	w2, w1, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d11c:	36300101 	tbz	w1, #6, 41d13c <_PyEval_EvalFrameDefault+0x22c>
  41d120:	aa0003e3 	mov	x3, x0
  41d124:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d128:	38401c61 	ldrb	w1, [x3, #1]!
  41d12c:	2a0103e5 	mov	w5, w1
  41d130:	331a6445 	bfi	w5, w2, #6, #26
  41d134:	2a0503e2 	mov	w2, w5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d138:	3737ff81 	tbnz	w1, #6, 41d128 <_PyEval_EvalFrameDefault+0x218>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6123
  41d13c:	6b1b005f 	cmp	w2, w27
  41d140:	5400080c 	b.gt	41d240 <_PyEval_EvalFrameDefault+0x330>
  41d144:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6127
  41d148:	cb000081 	sub	x1, x4, x0
  41d14c:	9341fc21 	asr	x1, x1, #1
scan_back_to_entry_start():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6095
  41d150:	38616802 	ldrb	w2, [x0, x1]
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6127
  41d154:	8b010001 	add	x1, x0, x1
scan_back_to_entry_start():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6095
  41d158:	37380082 	tbnz	w2, #7, 41d168 <_PyEval_EvalFrameDefault+0x258>
  41d15c:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6095 (discriminator 2)
  41d160:	385ffc22 	ldrb	w2, [x1, #-1]!
  41d164:	363fffe2 	tbz	w2, #7, 41d160 <_PyEval_EvalFrameDefault+0x250>
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d168:	12001443 	and	w3, w2, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d16c:	36300102 	tbz	w2, #6, 41d18c <_PyEval_EvalFrameDefault+0x27c>
  41d170:	aa0103e5 	mov	x5, x1
  41d174:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d178:	38401ca2 	ldrb	w2, [x5, #1]!
  41d17c:	2a0203e7 	mov	w7, w2
  41d180:	331a6467 	bfi	w7, w3, #6, #26
  41d184:	2a0703e3 	mov	w3, w7
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d188:	3737ff82 	tbnz	w2, #6, 41d178 <_PyEval_EvalFrameDefault+0x268>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6130
  41d18c:	6b1b007f 	cmp	w3, w27
  41d190:	54000f2c 	b.gt	41d374 <_PyEval_EvalFrameDefault+0x464>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6137
  41d194:	cb010080 	sub	x0, x4, x1
  41d198:	f100a01f 	cmp	x0, #0x28
  41d19c:	aa0103e0 	mov	x0, x1
  41d1a0:	54fffd4c 	b.gt	41d148 <_PyEval_EvalFrameDefault+0x238>
  41d1a4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6140
  41d1a8:	eb00009f 	cmp	x4, x0
  41d1ac:	540004a9 	b.ls	41d240 <_PyEval_EvalFrameDefault+0x330>  // b.plast
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d1b0:	39400001 	ldrb	w1, [x0]
  41d1b4:	d503201f 	nop
  41d1b8:	12001422 	and	w2, w1, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d1bc:	363000c1 	tbz	w1, #6, 41d1d4 <_PyEval_EvalFrameDefault+0x2c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d1c0:	38401c01 	ldrb	w1, [x0, #1]!
  41d1c4:	2a0103e3 	mov	w3, w1
  41d1c8:	331a6443 	bfi	w3, w2, #6, #26
  41d1cc:	2a0303e2 	mov	w2, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d1d0:	3737ff81 	tbnz	w1, #6, 41d1c0 <_PyEval_EvalFrameDefault+0x2b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:451
  41d1d4:	91000403 	add	x3, x0, #0x1
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6143
  41d1d8:	6b02037f 	cmp	w27, w2
  41d1dc:	5400032b 	b.lt	41d240 <_PyEval_EvalFrameDefault+0x330>  // b.tstop
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d1e0:	39400400 	ldrb	w0, [x0, #1]
  41d1e4:	12001401 	and	w1, w0, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d1e8:	363000e0 	tbz	w0, #6, 41d204 <_PyEval_EvalFrameDefault+0x2f4>
  41d1ec:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d1f0:	38401c60 	ldrb	w0, [x3, #1]!
  41d1f4:	2a0003e5 	mov	w5, w0
  41d1f8:	331a6425 	bfi	w5, w1, #6, #26
  41d1fc:	2a0503e1 	mov	w1, w5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d200:	3737ff80 	tbnz	w0, #6, 41d1f0 <_PyEval_EvalFrameDefault+0x2e0>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6147
  41d204:	0b020021 	add	w1, w1, w2
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:451
  41d208:	91000460 	add	x0, x3, #0x1
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6147
  41d20c:	6b01037f 	cmp	w27, w1
  41d210:	54000bcb 	b.lt	41d388 <_PyEval_EvalFrameDefault+0x478>  // b.tstop
skip_to_next_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6101
  41d214:	eb04001f 	cmp	x0, x4
  41d218:	540000a3 	b.cc	41d22c <_PyEval_EvalFrameDefault+0x31c>  // b.lo, b.ul, b.last
  41d21c:	14000009 	b	41d240 <_PyEval_EvalFrameDefault+0x330>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6102
  41d220:	91000400 	add	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6101
  41d224:	eb04001f 	cmp	x0, x4
  41d228:	540000c0 	b.eq	41d240 <_PyEval_EvalFrameDefault+0x330>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6101 (discriminator 1)
  41d22c:	39400001 	ldrb	w1, [x0]
  41d230:	363fff81 	tbz	w1, #7, 41d220 <_PyEval_EvalFrameDefault+0x310>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6140
  41d234:	eb00009f 	cmp	x4, x0
  41d238:	54fffc08 	b.hi	41d1b8 <_PyEval_EvalFrameDefault+0x2a8>  // b.pmore
  41d23c:	d503201f 	nop
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  41d240:	b9804cd8 	ldrsw	x24, [x6, #76]
  41d244:	8b180ef8 	add	x24, x23, x24, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5802
  41d248:	eb1802df 	cmp	x22, x24
  41d24c:	54000229 	b.ls	41d290 <_PyEval_EvalFrameDefault+0x380>  // b.plast
  41d250:	aa1603f3 	mov	x19, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5803
  41d254:	f85f8e60 	ldr	x0, [x19, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5804
  41d258:	b4000100 	cbz	x0, 41d278 <_PyEval_EvalFrameDefault+0x368>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5804 (discriminator 1)
  41d25c:	f9400001 	ldr	x1, [x0]
  41d260:	d1000421 	sub	x1, x1, #0x1
  41d264:	f9000001 	str	x1, [x0]
  41d268:	b5000081 	cbnz	x1, 41d278 <_PyEval_EvalFrameDefault+0x368>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5804
  41d26c:	f9400401 	ldr	x1, [x0, #8]
  41d270:	f9401821 	ldr	x1, [x1, #48]
  41d274:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5802 (discriminator 5)
  41d278:	eb18027f 	cmp	x19, x24
  41d27c:	54fffec8 	b.hi	41d254 <_PyEval_EvalFrameDefault+0x344>  // b.pmore
  41d280:	d10006c0 	sub	x0, x22, #0x1
  41d284:	cb180000 	sub	x0, x0, x24
  41d288:	aa600fe0 	mvn	x0, x0, lsr #3
  41d28c:	8b000ed6 	add	x22, x22, x0, lsl #3
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  41d290:	cb1702c0 	sub	x0, x22, x23
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5808
  41d294:	3943a3e1 	ldrb	w1, [sp, #232]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  41d298:	9343fc00 	asr	x0, x0, #3
  41d29c:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5808
  41d2a0:	350018e1 	cbnz	w1, 41d5bc <_PyEval_EvalFrameDefault+0x6ac>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  41d2a4:	b94022a1 	ldr	w1, [x21, #32]
  41d2a8:	11000420 	add	w0, w1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5850
  41d2ac:	39411282 	ldrb	w2, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  41d2b0:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5850
  41d2b4:	370016a2 	tbnz	w2, #0, 41d588 <_PyEval_EvalFrameDefault+0x678>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5859
  41d2b8:	f9401a93 	ldr	x19, [x20, #48]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6435
  41d2bc:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6432
  41d2c0:	b90022a1 	str	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5859
  41d2c4:	f9007bf3 	str	x19, [sp, #240]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6435
  41d2c8:	9405ee0a 	bl	598af0 <_PyFrame_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  41d2cc:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  41d2d0:	aa1403e1 	mov	x1, x20
  41d2d4:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5859
  41d2d8:	aa1303f4 	mov	x20, x19
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  41d2dc:	11000442 	add	w2, w2, #0x1
  41d2e0:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  41d2e4:	9406917f 	bl	5c18e0 <_PyThreadState_PopFrame>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6438
  41d2e8:	17ffff5f 	b	41d064 <_PyEval_EvalFrameDefault+0x154>
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:167 (discriminator 6)
  41d2ec:	f9401680 	ldr	x0, [x20, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:168 (discriminator 6)
  41d2f0:	b4000380 	cbz	x0, 41d360 <_PyEval_EvalFrameDefault+0x450>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5781
  41d2f4:	9406e217 	bl	5d5b50 <PyTraceBack_Here>
  41d2f8:	17ffff75 	b	41d0cc <_PyEval_EvalFrameDefault+0x1bc>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d2fc:	f94037e2 	ldr	x2, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  41d300:	b9402403 	ldr	w3, [x0, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d304:	b9406042 	ldr	w2, [x2, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  41d308:	4b010065 	sub	w5, w3, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d30c:	6b0200bf 	cmp	w5, w2
  41d310:	540018cb 	b.lt	41d628 <_PyEval_EvalFrameDefault+0x718>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  41d314:	b9402802 	ldr	w2, [x0, #40]
  41d318:	35001822 	cbnz	w2, 41d61c <_PyEval_EvalFrameDefault+0x70c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  41d31c:	7100003f 	cmp	w1, #0x0
  41d320:	54ffe78c 	b.gt	41d010 <_PyEval_EvalFrameDefault+0x100>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  41d324:	90001be1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  41d328:	d00012e3 	adrp	x3, 67b000 <_IO_stdin_used+0x25b40>
  41d32c:	900012a2 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  41d330:	f9463021 	ldr	x1, [x1, #3168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  41d334:	52800024 	mov	w4, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  41d338:	91178063 	add	x3, x3, #0x5e0
  41d33c:	91262042 	add	x2, x2, #0x988
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  41d340:	b9002804 	str	w4, [x0, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  41d344:	9405df73 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  41d348:	b9402aa2 	ldr	w2, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  41d34c:	b94022a1 	ldr	w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  41d350:	51000442 	sub	w2, w2, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  41d354:	11000420 	add	w0, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  41d358:	b9002aa2 	str	w2, [x21, #40]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1713
  41d35c:	17ffffd4 	b	41d2ac <_PyEval_EvalFrameDefault+0x39c>
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:171
  41d360:	aa1403e0 	mov	x0, x20
  41d364:	9405ed93 	bl	5989b0 <_PyFrame_MakeAndSetFrameObject>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5780
  41d368:	b4ffeb20 	cbz	x0, 41d0cc <_PyEval_EvalFrameDefault+0x1bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5781
  41d36c:	9406e1f9 	bl	5d5b50 <PyTraceBack_Here>
  41d370:	17ffff57 	b	41d0cc <_PyEval_EvalFrameDefault+0x1bc>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6137
  41d374:	cb000022 	sub	x2, x1, x0
  41d378:	aa0103e4 	mov	x4, x1
  41d37c:	f100a05f 	cmp	x2, #0x28
  41d380:	54ffee4c 	b.gt	41d148 <_PyEval_EvalFrameDefault+0x238>
  41d384:	17ffff89 	b	41d1a8 <_PyEval_EvalFrameDefault+0x298>
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d388:	39400461 	ldrb	w1, [x3, #1]
  41d38c:	12001433 	and	w19, w1, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d390:	363000e1 	tbz	w1, #6, 41d3ac <_PyEval_EvalFrameDefault+0x49c>
  41d394:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d398:	38401c01 	ldrb	w1, [x0, #1]!
  41d39c:	2a0103e2 	mov	w2, w1
  41d3a0:	331a6662 	bfi	w2, w19, #6, #26
  41d3a4:	2a0203f3 	mov	w19, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d3a8:	3737ff81 	tbnz	w1, #6, 41d398 <_PyEval_EvalFrameDefault+0x488>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d3ac:	39400401 	ldrb	w1, [x0, #1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:451
  41d3b0:	91000400 	add	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:445
  41d3b4:	1200143a 	and	w26, w1, #0x3f
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d3b8:	363000e1 	tbz	w1, #6, 41d3d4 <_PyEval_EvalFrameDefault+0x4c4>
  41d3bc:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:448
  41d3c0:	38401c01 	ldrb	w1, [x0, #1]!
  41d3c4:	2a0103e2 	mov	w2, w1
  41d3c8:	331a6742 	bfi	w2, w26, #6, #26
  41d3cc:	2a0203fa 	mov	w26, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:446
  41d3d0:	3737ff81 	tbnz	w1, #6, 41d3c0 <_PyEval_EvalFrameDefault+0x4b0>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6151
  41d3d4:	13017f43 	asr	w3, w26, #1
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  41d3d8:	b9804cc0 	ldrsw	x0, [x6, #76]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5814
  41d3dc:	8b23c003 	add	x3, x0, w3, sxtw
  41d3e0:	8b030ef8 	add	x24, x23, x3, lsl #3
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6152
  41d3e4:	1200035a 	and	w26, w26, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5815
  41d3e8:	aa1603f9 	mov	x25, x22
  41d3ec:	eb1802df 	cmp	x22, x24
  41d3f0:	54000229 	b.ls	41d434 <_PyEval_EvalFrameDefault+0x524>  // b.plast
  41d3f4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5816
  41d3f8:	f85f8f20 	ldr	x0, [x25, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5817
  41d3fc:	b4000100 	cbz	x0, 41d41c <_PyEval_EvalFrameDefault+0x50c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5817 (discriminator 1)
  41d400:	f9400001 	ldr	x1, [x0]
  41d404:	d1000421 	sub	x1, x1, #0x1
  41d408:	f9000001 	str	x1, [x0]
  41d40c:	b5000081 	cbnz	x1, 41d41c <_PyEval_EvalFrameDefault+0x50c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5817
  41d410:	f9400401 	ldr	x1, [x0, #8]
  41d414:	f9401821 	ldr	x1, [x1, #48]
  41d418:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5815 (discriminator 5)
  41d41c:	eb19031f 	cmp	x24, x25
  41d420:	54fffec3 	b.cc	41d3f8 <_PyEval_EvalFrameDefault+0x4e8>  // b.lo, b.ul, b.last
  41d424:	d10006c0 	sub	x0, x22, #0x1
  41d428:	cb180000 	sub	x0, x0, x24
  41d42c:	aa600fe0 	mvn	x0, x0, lsr #3
  41d430:	8b000ed6 	add	x22, x22, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5820
  41d434:	3400013a 	cbz	w26, 41d458 <_PyEval_EvalFrameDefault+0x548>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5821
  41d438:	f9401281 	ldr	x1, [x20, #32]
  41d43c:	f9401e80 	ldr	x0, [x20, #56]
  41d440:	9102e021 	add	x1, x1, #0xb8
  41d444:	cb010000 	sub	x0, x0, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5822
  41d448:	93418000 	sbfx	x0, x0, #1, #32
  41d44c:	940250b1 	bl	4b1710 <PyLong_FromLong>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5823
  41d450:	b4ffe540 	cbz	x0, 41d0f8 <_PyEval_EvalFrameDefault+0x1e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5826
  41d454:	f80086c0 	str	x0, [x22], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5828
  41d458:	910383e3 	add	x3, sp, #0xe0
  41d45c:	910363e2 	add	x2, sp, #0xd8
  41d460:	910343e1 	add	x1, sp, #0xd0
  41d464:	aa1503e0 	mov	x0, x21
  41d468:	9405dc5e 	bl	5945e0 <_PyErr_Fetch>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5833
  41d46c:	910343e1 	add	x1, sp, #0xd0
  41d470:	910383e3 	add	x3, sp, #0xe0
  41d474:	910363e2 	add	x2, sp, #0xd8
  41d478:	aa1503e0 	mov	x0, x21
  41d47c:	9405e3f1 	bl	596440 <_PyErr_NormalizeException>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5834
  41d480:	f94073e1 	ldr	x1, [sp, #224]
  41d484:	b4000781 	cbz	x1, 41d574 <_PyEval_EvalFrameDefault+0x664>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5835
  41d488:	f9406fe0 	ldr	x0, [sp, #216]
  41d48c:	9401ca79 	bl	48fe70 <PyException_SetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5838
  41d490:	f94073e0 	ldr	x0, [sp, #224]
  41d494:	b4000100 	cbz	x0, 41d4b4 <_PyEval_EvalFrameDefault+0x5a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5838 (discriminator 1)
  41d498:	f9400001 	ldr	x1, [x0]
  41d49c:	d1000421 	sub	x1, x1, #0x1
  41d4a0:	f9000001 	str	x1, [x0]
  41d4a4:	b5000081 	cbnz	x1, 41d4b4 <_PyEval_EvalFrameDefault+0x5a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5838
  41d4a8:	f9400401 	ldr	x1, [x0, #8]
  41d4ac:	f9401821 	ldr	x1, [x1, #48]
  41d4b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839 (discriminator 5)
  41d4b4:	f9406be0 	ldr	x0, [sp, #208]
  41d4b8:	b4000100 	cbz	x0, 41d4d8 <_PyEval_EvalFrameDefault+0x5c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839 (discriminator 1)
  41d4bc:	f9400001 	ldr	x1, [x0]
  41d4c0:	d1000421 	sub	x1, x1, #0x1
  41d4c4:	f9000001 	str	x1, [x0]
  41d4c8:	b5000081 	cbnz	x1, 41d4d8 <_PyEval_EvalFrameDefault+0x5c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839
  41d4cc:	f9400401 	ldr	x1, [x0, #8]
  41d4d0:	f9401821 	ldr	x1, [x1, #48]
  41d4d4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5843 (discriminator 5)
  41d4d8:	f9404be1 	ldr	x1, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5840 (discriminator 5)
  41d4dc:	f9406fe2 	ldr	x2, [sp, #216]
  41d4e0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5841 (discriminator 5)
  41d4e4:	937f7e73 	sbfiz	x19, x19, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5843 (discriminator 5)
  41d4e8:	f00014d7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
  41d4ec:	910602f7 	add	x23, x23, #0x180
  41d4f0:	78736820 	ldrh	w0, [x1, x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5840 (discriminator 5)
  41d4f4:	f8008782 	str	x2, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5843 (discriminator 5)
  41d4f8:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5841 (discriminator 5)
  41d4fc:	8b130038 	add	x24, x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5843 (discriminator 5)
  41d500:	3943a3e2 	ldrb	w2, [sp, #232]
  41d504:	910442e1 	add	x1, x23, #0x110
  41d508:	2a020000 	orr	w0, w0, w2
  41d50c:	92401c03 	and	x3, x0, #0xff
  41d510:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d514:	17fffeb3 	b	41cfe0 <_PyEval_EvalFrameDefault+0xd0>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d518:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  41d51c:	b94026a2 	ldr	w2, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d520:	b9406021 	ldr	w1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  41d524:	4b000043 	sub	w3, w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  41d528:	6b01007f 	cmp	w3, w1
  41d52c:	540009ab 	b.lt	41d660 <_PyEval_EvalFrameDefault+0x750>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  41d530:	b9402aa1 	ldr	w1, [x21, #40]
  41d534:	34000681 	cbz	w1, 41d604 <_PyEval_EvalFrameDefault+0x6f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  41d538:	3100c81f 	cmn	w0, #0x32
  41d53c:	5400068a 	b.ge	41d60c <_PyEval_EvalFrameDefault+0x6fc>  // b.tcont
  41d540:	f00014d7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
  41d544:	910602f7 	add	x23, x23, #0x180
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:839
  41d548:	900012a1 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  41d54c:	910342e0 	add	x0, x23, #0xd0
  41d550:	91258021 	add	x1, x1, #0x960
  41d554:	94068207 	bl	5bdd70 <_Py_FatalErrorFunc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5770
  41d558:	b00012a2 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  41d55c:	d0001bc1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  41d560:	aa1503e0 	mov	x0, x21
  41d564:	f943a021 	ldr	x1, [x1, #1856]
  41d568:	9103c042 	add	x2, x2, #0xf0
  41d56c:	9405e00d 	bl	5955a0 <_PyErr_SetString>
  41d570:	17fffecd 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5837
  41d574:	90001c41 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
  41d578:	f9406fe0 	ldr	x0, [sp, #216]
  41d57c:	910c4021 	add	x1, x1, #0x310
  41d580:	9401ca3c 	bl	48fe70 <PyException_SetTraceback>
  41d584:	17ffffc3 	b	41d490 <_PyEval_EvalFrameDefault+0x580>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5852
  41d588:	f9407fe0 	ldr	x0, [sp, #248]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5853
  41d58c:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5855
  41d590:	d2800016 	mov	x22, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5852
  41d594:	f9001ea0 	str	x0, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5853
  41d598:	39000001 	strb	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5866
  41d59c:	a94153f3 	ldp	x19, x20, [sp, #16]
  41d5a0:	a94363f7 	ldp	x23, x24, [sp, #48]
  41d5a4:	a9446bf9 	ldp	x25, x26, [sp, #64]
  41d5a8:	a94573fb 	ldp	x27, x28, [sp, #80]
  41d5ac:	aa1603e0 	mov	x0, x22
  41d5b0:	a9425bf5 	ldp	x21, x22, [sp, #32]
  41d5b4:	a8d57bfd 	ldp	x29, x30, [sp], #336
  41d5b8:	d65f03c0 	ret
trace_function_exit():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1600
  41d5bc:	f94026a0 	ldr	x0, [x21, #72]
  41d5c0:	b4000100 	cbz	x0, 41d5e0 <_PyEval_EvalFrameDefault+0x6d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1601
  41d5c4:	f9402ea1 	ldr	x1, [x21, #88]
  41d5c8:	d2800005 	mov	x5, #0x0                   	// #0
  41d5cc:	52800064 	mov	w4, #0x3                   	// #3
  41d5d0:	aa1403e3 	mov	x3, x20
  41d5d4:	aa1503e2 	mov	x2, x21
  41d5d8:	94056822 	bl	577660 <call_trace_protected>
  41d5dc:	35ffe640 	cbnz	w0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1606
  41d5e0:	f94022a0 	ldr	x0, [x21, #64]
  41d5e4:	b4ffe600 	cbz	x0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1607
  41d5e8:	f9402aa1 	ldr	x1, [x21, #80]
  41d5ec:	d2800005 	mov	x5, #0x0                   	// #0
  41d5f0:	52800064 	mov	w4, #0x3                   	// #3
  41d5f4:	aa1403e3 	mov	x3, x20
  41d5f8:	aa1503e2 	mov	x2, x21
  41d5fc:	94056819 	bl	577660 <call_trace_protected>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5843
  41d600:	17ffff29 	b	41d2a4 <_PyEval_EvalFrameDefault+0x394>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  41d604:	7100001f 	cmp	w0, #0x0
  41d608:	5400018d 	b.le	41d638 <_PyEval_EvalFrameDefault+0x728>
  41d60c:	f00014d7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d610:	b9404286 	ldr	w6, [x20, #64]
  41d614:	910602f7 	add	x23, x23, #0x180
  41d618:	17fffe5e 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  41d61c:	3100c83f 	cmn	w1, #0x32
  41d620:	54ffcf8a 	b.ge	41d010 <_PyEval_EvalFrameDefault+0x100>  // b.tcont
  41d624:	17ffffc7 	b	41d540 <_PyEval_EvalFrameDefault+0x630>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  41d628:	0b010040 	add	w0, w2, w1
  41d62c:	4b030000 	sub	w0, w0, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  41d630:	29040aa0 	stp	w0, w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  41d634:	17fffe77 	b	41d010 <_PyEval_EvalFrameDefault+0x100>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  41d638:	52800021 	mov	w1, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  41d63c:	90001be0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  41d640:	d00012e3 	adrp	x3, 67b000 <_IO_stdin_used+0x25b40>
  41d644:	900012a2 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  41d648:	91178063 	add	x3, x3, #0x5e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  41d64c:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  41d650:	f9463001 	ldr	x1, [x0, #3168]
  41d654:	91262042 	add	x2, x2, #0x988
  41d658:	aa1503e0 	mov	x0, x21
  41d65c:	17ffff3a 	b	41d344 <_PyEval_EvalFrameDefault+0x434>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  41d660:	0b010000 	add	w0, w0, w1
  41d664:	f00014d7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d668:	b9404286 	ldr	w6, [x20, #64]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  41d66c:	4b020000 	sub	w0, w0, w2
  41d670:	910602f7 	add	x23, x23, #0x180
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  41d674:	290406a0 	stp	w0, w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  41d678:	17fffe46 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2848
  41d67c:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2849
  41d680:	f0001c01 	adrp	x1, 7a0000 <func_memberlist+0x88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2847
  41d684:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2849
  41d688:	912c2021 	add	x1, x1, #0xb08
  41d68c:	f9400402 	ldr	x2, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2847
  41d690:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2849
  41d694:	eb01005f 	cmp	x2, x1
  41d698:	540002a0 	b.eq	41d6ec <_PyEval_EvalFrameDefault+0x7dc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5734
  41d69c:	79400260 	ldrh	w0, [x19]
  41d6a0:	f94053e1 	ldr	x1, [sp, #160]
  41d6a4:	51000400 	sub	w0, w0, #0x1
  41d6a8:	38636823 	ldrb	w3, [x1, x3]
  41d6ac:	12003c00 	and	w0, w0, #0xffff
  41d6b0:	79000260 	strh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5735
  41d6b4:	35000140 	cbnz	w0, 41d6dc <_PyEval_EvalFrameDefault+0x7cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41d6b8:	f9405be0 	ldr	x0, [sp, #176]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5740
  41d6bc:	52803ea1 	mov	w1, #0x1f5                 	// #501
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5742
  41d6c0:	d1000a78 	sub	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41d6c4:	38636800 	ldrb	w0, [x0, x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5740
  41d6c8:	79000261 	strh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5738
  41d6cc:	381fe260 	sturb	w0, [x19, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41d6d0:	f94057e0 	ldr	x0, [sp, #168]
  41d6d4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41d6d8:	d61f0020 	br	x1
  41d6dc:	f94057e0 	ldr	x0, [sp, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5742
  41d6e0:	d1000a78 	sub	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41d6e4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41d6e8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2850
  41d6ec:	f9400802 	ldr	x2, [x0, #16]
  41d6f0:	eb39c05f 	cmp	x2, w25, sxtw
  41d6f4:	54fffd41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2853 (discriminator 2)
  41d6f8:	f9400c09 	ldr	x9, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2852 (discriminator 2)
  41d6fc:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2854 (discriminator 2)
  41d700:	51000722 	sub	w2, w25, #0x1
  41d704:	340001b9 	cbz	w25, 41d738 <_PyEval_EvalFrameDefault+0x828>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2854
  41d708:	2a0203e3 	mov	w3, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2852
  41d70c:	aa1c03e8 	mov	x8, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2855
  41d710:	f863d924 	ldr	x4, [x9, w3, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2854
  41d714:	51000463 	sub	w3, w3, #0x1
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41d718:	f9400085 	ldr	x5, [x4]
  41d71c:	910004a5 	add	x5, x5, #0x1
  41d720:	f9000085 	str	x5, [x4]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2855
  41d724:	f8008504 	str	x4, [x8], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2854
  41d728:	3100047f 	cmn	w3, #0x1
  41d72c:	54ffff21 	b.ne	41d710 <_PyEval_EvalFrameDefault+0x800>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2855
  41d730:	11000442 	add	w2, w2, #0x1
  41d734:	8b020f9c 	add	x28, x28, x2, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2857
  41d738:	f9400002 	ldr	x2, [x0]
  41d73c:	d1000442 	sub	x2, x2, #0x1
  41d740:	f9000002 	str	x2, [x0]
  41d744:	b5000062 	cbnz	x2, 41d750 <_PyEval_EvalFrameDefault+0x840>
  41d748:	f9401821 	ldr	x1, [x1, #48]
  41d74c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2859 (discriminator 3)
  41d750:	79400b00 	ldrh	w0, [x24, #4]
  41d754:	3943a3e2 	ldrb	w2, [sp, #232]
  41d758:	53087c19 	lsr	w25, w0, #8
  41d75c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2858 (discriminator 3)
  41d760:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2859 (discriminator 3)
  41d764:	2a020000 	orr	w0, w0, w2
  41d768:	92401c03 	and	x3, x0, #0xff
  41d76c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d770:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2864
  41d774:	f85f839a 	ldur	x26, [x28, #-8]
  41d778:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2863
  41d77c:	13087f23 	asr	w3, w25, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2866
  41d780:	12001f22 	and	w2, w25, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2863
  41d784:	0b390065 	add	w5, w3, w25, uxtb
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2866
  41d788:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2863
  41d78c:	110004a5 	add	w5, w5, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2865
  41d790:	8b25cedc 	add	x28, x22, w5, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2866
  41d794:	aa1c03e4 	mov	x4, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2862
  41d798:	f9001e98 	str	x24, [x20, #56]
  41d79c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2866
  41d7a0:	aa1a03e1 	mov	x1, x26
  41d7a4:	94055ae3 	bl	574330 <unpack_iterable>
  41d7a8:	34040ca0 	cbz	w0, 42593c <_PyEval_EvalFrameDefault+0x8a2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2871
  41d7ac:	f9400340 	ldr	x0, [x26]
  41d7b0:	d1000400 	sub	x0, x0, #0x1
  41d7b4:	f9000340 	str	x0, [x26]
  41d7b8:	b50000a0 	cbnz	x0, 41d7cc <_PyEval_EvalFrameDefault+0x8bc>
  41d7bc:	f9400741 	ldr	x1, [x26, #8]
  41d7c0:	aa1a03e0 	mov	x0, x26
  41d7c4:	f9401821 	ldr	x1, [x1, #48]
  41d7c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2872 (discriminator 3)
  41d7cc:	79400260 	ldrh	w0, [x19]
  41d7d0:	3943a3e2 	ldrb	w2, [sp, #232]
  41d7d4:	53087c19 	lsr	w25, w0, #8
  41d7d8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2862 (discriminator 3)
  41d7dc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2872 (discriminator 3)
  41d7e0:	2a020000 	orr	w0, w0, w2
  41d7e4:	92401c03 	and	x3, x0, #0xff
  41d7e8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d7ec:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2875
  41d7f0:	91000b13 	add	x19, x24, #0x2
  41d7f4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2878
  41d7f8:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2879
  41d7fc:	f85f0f9b 	ldr	x27, [x28, #-16]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2877
  41d800:	f9403fe0 	ldr	x0, [sp, #120]
  41d804:	8b39cc05 	add	x5, x0, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2882
  41d808:	f9400ca1 	ldr	x1, [x5, #24]
  41d80c:	aa1b03e2 	mov	x2, x27
  41d810:	aa1a03e0 	mov	x0, x26
  41d814:	9402d6bf 	bl	4d3310 <PyObject_SetAttr>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2883
  41d818:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2882
  41d81c:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2883
  41d820:	d1000420 	sub	x0, x1, #0x1
  41d824:	f9000360 	str	x0, [x27]
  41d828:	b50000a0 	cbnz	x0, 41d83c <_PyEval_EvalFrameDefault+0x92c>
  41d82c:	f9400761 	ldr	x1, [x27, #8]
  41d830:	aa1b03e0 	mov	x0, x27
  41d834:	f9401821 	ldr	x1, [x1, #48]
  41d838:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2884 (discriminator 3)
  41d83c:	f9400340 	ldr	x0, [x26]
  41d840:	d1000400 	sub	x0, x0, #0x1
  41d844:	f9000340 	str	x0, [x26]
  41d848:	b50000a0 	cbnz	x0, 41d85c <_PyEval_EvalFrameDefault+0x94c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2884
  41d84c:	f9400741 	ldr	x1, [x26, #8]
  41d850:	aa1a03e0 	mov	x0, x26
  41d854:	f9401821 	ldr	x1, [x1, #48]
  41d858:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2885 (discriminator 3)
  41d85c:	350407f6 	cbnz	w22, 425958 <_PyEval_EvalFrameDefault+0x8a48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2889
  41d860:	79401260 	ldrh	w0, [x19, #8]
  41d864:	3943a3e2 	ldrb	w2, [sp, #232]
  41d868:	53087c19 	lsr	w25, w0, #8
  41d86c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2888
  41d870:	91002278 	add	x24, x19, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2889
  41d874:	2a020000 	orr	w0, w0, w2
  41d878:	92401c03 	and	x3, x0, #0xff
  41d87c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d880:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2894
  41d884:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2893
  41d888:	f9403fe0 	ldr	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2896
  41d88c:	d2800002 	mov	x2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2893
  41d890:	8b39cc05 	add	x5, x0, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2896
  41d894:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2892
  41d898:	f9001e98 	str	x24, [x20, #56]
  41d89c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2896
  41d8a0:	aa1603e0 	mov	x0, x22
  41d8a4:	9402d69b 	bl	4d3310 <PyObject_SetAttr>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2897
  41d8a8:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2896
  41d8ac:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2897
  41d8b0:	d1000420 	sub	x0, x1, #0x1
  41d8b4:	f90002c0 	str	x0, [x22]
  41d8b8:	b50000a0 	cbnz	x0, 41d8cc <_PyEval_EvalFrameDefault+0x9bc>
  41d8bc:	f94006c1 	ldr	x1, [x22, #8]
  41d8c0:	aa1603e0 	mov	x0, x22
  41d8c4:	f9401821 	ldr	x1, [x1, #48]
  41d8c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2898 (discriminator 3)
  41d8cc:	350404fa 	cbnz	w26, 425968 <_PyEval_EvalFrameDefault+0x8a58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2900
  41d8d0:	79400260 	ldrh	w0, [x19]
  41d8d4:	3943a3e2 	ldrb	w2, [sp, #232]
  41d8d8:	53087c19 	lsr	w25, w0, #8
  41d8dc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2892
  41d8e0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2900
  41d8e4:	2a020000 	orr	w0, w0, w2
  41d8e8:	92401c03 	and	x3, x0, #0xff
  41d8ec:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d8f0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2905
  41d8f4:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2904
  41d8f8:	f9403fe1 	ldr	x1, [sp, #120]
  41d8fc:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2903
  41d900:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2907
  41d904:	f9400680 	ldr	x0, [x20, #8]
  41d908:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2903
  41d90c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2907
  41d910:	aa1603e2 	mov	x2, x22
  41d914:	94028d9b 	bl	4c0f80 <PyDict_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2908
  41d918:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2907
  41d91c:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2908
  41d920:	d1000420 	sub	x0, x1, #0x1
  41d924:	f90002c0 	str	x0, [x22]
  41d928:	b50000a0 	cbnz	x0, 41d93c <_PyEval_EvalFrameDefault+0xa2c>
  41d92c:	f94006c1 	ldr	x1, [x22, #8]
  41d930:	aa1603e0 	mov	x0, x22
  41d934:	f9401821 	ldr	x1, [x1, #48]
  41d938:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2909 (discriminator 3)
  41d93c:	350401fa 	cbnz	w26, 425978 <_PyEval_EvalFrameDefault+0x8a68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2911
  41d940:	79400260 	ldrh	w0, [x19]
  41d944:	3943a3e2 	ldrb	w2, [sp, #232]
  41d948:	53087c19 	lsr	w25, w0, #8
  41d94c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2903
  41d950:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2911
  41d954:	2a020000 	orr	w0, w0, w2
  41d958:	92401c03 	and	x3, x0, #0xff
  41d95c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d960:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2915
  41d964:	f9403fe0 	ldr	x0, [sp, #120]
  41d968:	8b39cc05 	add	x5, x0, w25, sxtw #3
  41d96c:	f9400cba 	ldr	x26, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2914
  41d970:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2917
  41d974:	f9400680 	ldr	x0, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2914
  41d978:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2917
  41d97c:	aa1a03e1 	mov	x1, x26
  41d980:	94028f88 	bl	4c17a0 <PyDict_DelItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2918
  41d984:	350405c0 	cbnz	w0, 425a3c <_PyEval_EvalFrameDefault+0x8b2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2925
  41d988:	79400700 	ldrh	w0, [x24, #2]
  41d98c:	3943a3e2 	ldrb	w2, [sp, #232]
  41d990:	53087c19 	lsr	w25, w0, #8
  41d994:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2914
  41d998:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2925
  41d99c:	2a020000 	orr	w0, w0, w2
  41d9a0:	92401c03 	and	x3, x0, #0xff
  41d9a4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41d9a8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2930
  41d9ac:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2929
  41d9b0:	f9403fe1 	ldr	x1, [sp, #120]
  41d9b4:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2928
  41d9b8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2929
  41d9bc:	f9400cba 	ldr	x26, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2928
  41d9c0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2932
  41d9c4:	b403f0c0 	cbz	x0, 4257dc <_PyEval_EvalFrameDefault+0x88cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2937
  41d9c8:	f9400401 	ldr	x1, [x0, #8]
  41d9cc:	90001c22 	adrp	x2, 7a1000 <list_methods+0x20>
  41d9d0:	91260056 	add	x22, x2, #0x980
  41d9d4:	eb16003f 	cmp	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2938
  41d9d8:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2937
  41d9dc:	5403ef40 	b.eq	4257c4 <_PyEval_EvalFrameDefault+0x88b4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2947
  41d9e0:	940107e4 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2948
  41d9e4:	b403f420 	cbz	x0, 425868 <_PyEval_EvalFrameDefault+0x8958>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2988
  41d9e8:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2989
  41d9ec:	79400261 	ldrh	w1, [x19]
  41d9f0:	53087c39 	lsr	w25, w1, #8
  41d9f4:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2988
  41d9f8:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2989
  41d9fc:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2988
  41da00:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2928
  41da04:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2989
  41da08:	2a000021 	orr	w1, w1, w0
  41da0c:	92401c23 	and	x3, x1, #0xff
  41da10:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41da14:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3147
  41da18:	a9418680 	ldp	x0, x1, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3148
  41da1c:	f9400403 	ldr	x3, [x0, #8]
  41da20:	90001c22 	adrp	x2, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3147
  41da24:	f9403021 	ldr	x1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3148
  41da28:	91260042 	add	x2, x2, #0x980
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3147
  41da2c:	8b39cc21 	add	x1, x1, w25, sxtw #3
  41da30:	f9400c21 	ldr	x1, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3143
  41da34:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3147
  41da38:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3143
  41da3c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3148
  41da40:	eb02007f 	cmp	x3, x2
  41da44:	5403f4c0 	b.eq	4258dc <_PyEval_EvalFrameDefault+0x89cc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3158
  41da48:	940107ca 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3159
  41da4c:	b40400a0 	cbz	x0, 425a60 <_PyEval_EvalFrameDefault+0x8b50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3175
  41da50:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3176
  41da54:	79400261 	ldrh	w1, [x19]
  41da58:	53087c39 	lsr	w25, w1, #8
  41da5c:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3175
  41da60:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3176
  41da64:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3175
  41da68:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3143
  41da6c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3176
  41da70:	2a000021 	orr	w1, w1, w0
  41da74:	92401c23 	and	x3, x1, #0xff
  41da78:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41da7c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3193
  41da80:	8b39ce85 	add	x5, x20, w25, sxtw #3
  41da84:	f94024a1 	ldr	x1, [x5, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3192
  41da88:	f85f8f82 	ldr	x2, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3191
  41da8c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3194
  41da90:	f9400820 	ldr	x0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3191
  41da94:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3195
  41da98:	f9000822 	str	x2, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3196
  41da9c:	b4000100 	cbz	x0, 41dabc <_PyEval_EvalFrameDefault+0xbac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3196 (discriminator 1)
  41daa0:	f9400001 	ldr	x1, [x0]
  41daa4:	d1000421 	sub	x1, x1, #0x1
  41daa8:	f9000001 	str	x1, [x0]
  41daac:	b5000081 	cbnz	x1, 41dabc <_PyEval_EvalFrameDefault+0xbac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3196
  41dab0:	f9400401 	ldr	x1, [x0, #8]
  41dab4:	f9401821 	ldr	x1, [x1, #48]
  41dab8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3197 (discriminator 5)
  41dabc:	79400260 	ldrh	w0, [x19]
  41dac0:	3943a3e2 	ldrb	w2, [sp, #232]
  41dac4:	53087c19 	lsr	w25, w0, #8
  41dac8:	910442e1 	add	x1, x23, #0x110
  41dacc:	aa1303f8 	mov	x24, x19
  41dad0:	2a020000 	orr	w0, w0, w2
  41dad4:	92401c03 	and	x3, x0, #0xff
  41dad8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41dadc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3203
  41dae0:	f9400281 	ldr	x1, [x20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3202
  41dae4:	f9401283 	ldr	x3, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3200
  41dae8:	91000b08 	add	x8, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3206
  41daec:	d2800000 	mov	x0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3203
  41daf0:	f9402422 	ldr	x2, [x1, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3204
  41daf4:	294a0c61 	ldp	w1, w3, [x3, #80]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3200
  41daf8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3204
  41dafc:	91006042 	add	x2, x2, #0x18
  41db00:	0b030021 	add	w1, w1, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3206
  41db04:	7100033f 	cmp	w25, #0x0
  41db08:	5400016d 	b.le	41db34 <_PyEval_EvalFrameDefault+0xc24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3207 (discriminator 3)
  41db0c:	f8607844 	ldr	x4, [x2, x0, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3209 (discriminator 3)
  41db10:	0b000023 	add	w3, w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3206 (discriminator 3)
  41db14:	91000400 	add	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3209 (discriminator 3)
  41db18:	8b23ce83 	add	x3, x20, w3, sxtw #3
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 3)
  41db1c:	f9400087 	ldr	x7, [x4]
  41db20:	910004e7 	add	x7, x7, #0x1
  41db24:	f9000087 	str	x7, [x4]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3209 (discriminator 3)
  41db28:	f9002464 	str	x4, [x3, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3206 (discriminator 3)
  41db2c:	6b00033f 	cmp	w25, w0
  41db30:	54fffeec 	b.gt	41db0c <_PyEval_EvalFrameDefault+0xbfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3211
  41db34:	79400100 	ldrh	w0, [x8]
  41db38:	3943a3e2 	ldrb	w2, [sp, #232]
  41db3c:	53087c19 	lsr	w25, w0, #8
  41db40:	910442e1 	add	x1, x23, #0x110
  41db44:	aa0803f8 	mov	x24, x8
  41db48:	2a020000 	orr	w0, w0, w2
  41db4c:	92401c03 	and	x3, x0, #0xff
  41db50:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41db54:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3087
  41db58:	f9400681 	ldr	x1, [x20, #8]
  41db5c:	90001c20 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3085
  41db60:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3087
  41db64:	91260000 	add	x0, x0, #0x980
  41db68:	f9400422 	ldr	x2, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3085
  41db6c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3087
  41db70:	eb00005f 	cmp	x2, x0
  41db74:	54ffd941 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3088 (discriminator 2)
  41db78:	f9400a80 	ldr	x0, [x20, #16]
  41db7c:	f9400404 	ldr	x4, [x0, #8]
  41db80:	eb02009f 	cmp	x4, x2
  41db84:	54ffd8c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3094 (discriminator 2)
  41db88:	f9401024 	ldr	x4, [x1, #32]
  41db8c:	b8406302 	ldur	w2, [x24, #6]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3093 (discriminator 2)
  41db90:	79401261 	ldrh	w1, [x19, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3094 (discriminator 2)
  41db94:	b9400c84 	ldr	w4, [x4, #12]
  41db98:	6b02009f 	cmp	w4, w2
  41db9c:	54ffd801 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3095 (discriminator 2)
  41dba0:	f9401000 	ldr	x0, [x0, #32]
  41dba4:	b9400c02 	ldr	w2, [x0, #12]
  41dba8:	6b01005f 	cmp	w2, w1
  41dbac:	54ffd781 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3097 (discriminator 2)
  41dbb0:	39402404 	ldrb	w4, [x0, #9]
  41dbb4:	d2800022 	mov	x2, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3098 (discriminator 2)
  41dbb8:	79400661 	ldrh	w1, [x19, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3097 (discriminator 2)
  41dbbc:	9ac42042 	lsl	x2, x2, x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3098 (discriminator 2)
  41dbc0:	8b215041 	add	x1, x2, w1, uxtw #4
  41dbc4:	8b010000 	add	x0, x0, x1
  41dbc8:	f9401401 	ldr	x1, [x0, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3099 (discriminator 2)
  41dbcc:	b4ffd681 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41dbd0:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3104 (discriminator 2)
  41dbd4:	d37d0320 	ubfiz	x0, x25, #3, #1
  41dbd8:	91002000 	add	x0, x0, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3101 (discriminator 2)
  41dbdc:	f900039f 	str	xzr, [x28]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3104 (discriminator 2)
  41dbe0:	8b00039c 	add	x28, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3107 (discriminator 2)
  41dbe4:	79401b00 	ldrh	w0, [x24, #12]
  41dbe8:	53087c19 	lsr	w25, w0, #8
  41dbec:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3102 (discriminator 2)
  41dbf0:	91003318 	add	x24, x24, #0xc
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41dbf4:	91000463 	add	x3, x3, #0x1
  41dbf8:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3106 (discriminator 2)
  41dbfc:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3107 (discriminator 2)
  41dc00:	3943a3e1 	ldrb	w1, [sp, #232]
  41dc04:	2a010000 	orr	w0, w0, w1
  41dc08:	92401c03 	and	x3, x0, #0xff
  41dc0c:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41dc10:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3110
  41dc14:	8b39ce82 	add	x2, x20, w25, sxtw #3
  41dc18:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3111
  41dc1c:	f9402440 	ldr	x0, [x2, #72]
  41dc20:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3110
  41dc24:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3112
  41dc28:	b40326e0 	cbz	x0, 424104 <_PyEval_EvalFrameDefault+0x71f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3113
  41dc2c:	f9400001 	ldr	x1, [x0]
  41dc30:	f900245f 	str	xzr, [x2, #72]
  41dc34:	d1000421 	sub	x1, x1, #0x1
  41dc38:	f9000001 	str	x1, [x0]
  41dc3c:	b5000081 	cbnz	x1, 41dc4c <_PyEval_EvalFrameDefault+0xd3c>
  41dc40:	f9400401 	ldr	x1, [x0, #8]
  41dc44:	f9401821 	ldr	x1, [x1, #48]
  41dc48:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3114 (discriminator 5)
  41dc4c:	79400260 	ldrh	w0, [x19]
  41dc50:	3943a3e2 	ldrb	w2, [sp, #232]
  41dc54:	53087c19 	lsr	w25, w0, #8
  41dc58:	910442e1 	add	x1, x23, #0x110
  41dc5c:	aa1303f8 	mov	x24, x19
  41dc60:	2a020000 	orr	w0, w0, w2
  41dc64:	92401c03 	and	x3, x0, #0xff
  41dc68:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41dc6c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3119
  41dc70:	8b39ce99 	add	x25, x20, w25, sxtw #3
  41dc74:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3123
  41dc78:	f9402720 	ldr	x0, [x25, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3119
  41dc7c:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3123
  41dc80:	9401813c 	bl	47e170 <PyCell_New>
  41dc84:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3124
  41dc88:	b4ff9ee0 	cbz	x0, 41d064 <_PyEval_EvalFrameDefault+0x154>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3127
  41dc8c:	f9402720 	ldr	x0, [x25, #72]
  41dc90:	f9002721 	str	x1, [x25, #72]
  41dc94:	b4000100 	cbz	x0, 41dcb4 <_PyEval_EvalFrameDefault+0xda4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3127 (discriminator 1)
  41dc98:	f9400001 	ldr	x1, [x0]
  41dc9c:	d1000421 	sub	x1, x1, #0x1
  41dca0:	f9000001 	str	x1, [x0]
  41dca4:	b5000081 	cbnz	x1, 41dcb4 <_PyEval_EvalFrameDefault+0xda4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3127
  41dca8:	f9400401 	ldr	x1, [x0, #8]
  41dcac:	f9401821 	ldr	x1, [x1, #48]
  41dcb0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3128 (discriminator 5)
  41dcb4:	79400300 	ldrh	w0, [x24]
  41dcb8:	3943a3e2 	ldrb	w2, [sp, #232]
  41dcbc:	53087c19 	lsr	w25, w0, #8
  41dcc0:	910442e1 	add	x1, x23, #0x110
  41dcc4:	2a020000 	orr	w0, w0, w2
  41dcc8:	92401c03 	and	x3, x0, #0xff
  41dccc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41dcd0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3132
  41dcd4:	8b39ce80 	add	x0, x20, w25, sxtw #3
  41dcd8:	f9402402 	ldr	x2, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3131
  41dcdc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3133
  41dce0:	f9400840 	ldr	x0, [x2, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3131
  41dce4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3134
  41dce8:	b403e8a0 	cbz	x0, 4259fc <_PyEval_EvalFrameDefault+0x8aec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3136
  41dcec:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3135
  41dcf0:	f900085f 	str	xzr, [x2, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3136
  41dcf4:	d1000421 	sub	x1, x1, #0x1
  41dcf8:	f9000001 	str	x1, [x0]
  41dcfc:	b5000081 	cbnz	x1, 41dd0c <_PyEval_EvalFrameDefault+0xdfc>
  41dd00:	f9400401 	ldr	x1, [x0, #8]
  41dd04:	f9401821 	ldr	x1, [x1, #48]
  41dd08:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3137 (discriminator 3)
  41dd0c:	79400260 	ldrh	w0, [x19]
  41dd10:	3943a3e2 	ldrb	w2, [sp, #232]
  41dd14:	53087c19 	lsr	w25, w0, #8
  41dd18:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3131 (discriminator 3)
  41dd1c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3137 (discriminator 3)
  41dd20:	2a020000 	orr	w0, w0, w2
  41dd24:	92401c03 	and	x3, x0, #0xff
  41dd28:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41dd2c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3048
  41dd30:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3045
  41dd34:	f9001e98 	str	x24, [x20, #56]
  41dd38:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3048
  41dd3c:	71003c1f 	cmp	w0, #0xf
  41dd40:	540006c8 	b.hi	41de18 <_PyEval_EvalFrameDefault+0xf08>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3049
  41dd44:	f9403fe4 	ldr	x4, [sp, #120]
  41dd48:	13017f23 	asr	w3, w25, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3051
  41dd4c:	aa1803e2 	mov	x2, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3049
  41dd50:	8b23cc83 	add	x3, x4, w3, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3051
  41dd54:	f9400c63 	ldr	x3, [x3, #24]
  41dd58:	a9408680 	ldp	x0, x1, [x20, #8]
  41dd5c:	9406ab85 	bl	5c8b70 <_Py_Specialize_LoadGlobal>
  41dd60:	37fbe660 	tbnz	w0, #31, 425a2c <_PyEval_EvalFrameDefault+0x8b1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3055
  41dd64:	39400301 	ldrb	w1, [x24]
  41dd68:	3943a3e3 	ldrb	w3, [sp, #232]
  41dd6c:	910442e0 	add	x0, x23, #0x110
  41dd70:	2a010063 	orr	w3, w3, w1
  41dd74:	93407c63 	sxtw	x3, w3
  41dd78:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41dd7c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3066
  41dd80:	f9400681 	ldr	x1, [x20, #8]
  41dd84:	90001c20 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3064
  41dd88:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3066
  41dd8c:	91260000 	add	x0, x0, #0x980
  41dd90:	f9400422 	ldr	x2, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3064
  41dd94:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3066
  41dd98:	eb00005f 	cmp	x2, x0
  41dd9c:	54ffc801 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3070 (discriminator 2)
  41dda0:	f9401020 	ldr	x0, [x1, #32]
  41dda4:	b8406301 	ldur	w1, [x24, #6]
  41dda8:	b9400c02 	ldr	w2, [x0, #12]
  41ddac:	6b01005f 	cmp	w2, w1
  41ddb0:	54ffc761 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3072 (discriminator 2)
  41ddb4:	39402404 	ldrb	w4, [x0, #9]
  41ddb8:	d2800022 	mov	x2, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3073 (discriminator 2)
  41ddbc:	79400661 	ldrh	w1, [x19, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3072 (discriminator 2)
  41ddc0:	9ac42042 	lsl	x2, x2, x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3073 (discriminator 2)
  41ddc4:	8b215041 	add	x1, x2, w1, uxtw #4
  41ddc8:	8b010000 	add	x0, x0, x1
  41ddcc:	f9401401 	ldr	x1, [x0, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3074 (discriminator 2)
  41ddd0:	b4ffc661 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41ddd4:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3079 (discriminator 2)
  41ddd8:	d37d0320 	ubfiz	x0, x25, #3, #1
  41dddc:	91002000 	add	x0, x0, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3076 (discriminator 2)
  41dde0:	f900039f 	str	xzr, [x28]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3079 (discriminator 2)
  41dde4:	8b00039c 	add	x28, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3082 (discriminator 2)
  41dde8:	79401b00 	ldrh	w0, [x24, #12]
  41ddec:	53087c19 	lsr	w25, w0, #8
  41ddf0:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3077 (discriminator 2)
  41ddf4:	91003318 	add	x24, x24, #0xc
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41ddf8:	91000463 	add	x3, x3, #0x1
  41ddfc:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3081 (discriminator 2)
  41de00:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3082 (discriminator 2)
  41de04:	3943a3e1 	ldrb	w1, [sp, #232]
  41de08:	2a010000 	orr	w0, w0, w1
  41de0c:	92401c03 	and	x3, x0, #0xff
  41de10:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41de14:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3059
  41de18:	51004000 	sub	w0, w0, #0x10
  41de1c:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2995
  41de20:	f900039f 	str	xzr, [x28]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2998
  41de24:	f9400680 	ldr	x0, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2996
  41de28:	13017f22 	asr	w2, w25, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2998
  41de2c:	90001c21 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2996
  41de30:	f9403fe3 	ldr	x3, [sp, #120]
  41de34:	8b22cc62 	add	x2, x3, w2, sxtw #3
  41de38:	f9400c5a 	ldr	x26, [x2, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2998
  41de3c:	91260021 	add	x1, x1, #0x980
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2994
  41de40:	12000339 	and	w25, w25, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2998
  41de44:	f9400402 	ldr	x2, [x0, #8]
  41de48:	eb01005f 	cmp	x2, x1
  41de4c:	54000240 	b.eq	41de94 <_PyEval_EvalFrameDefault+0xf84>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3019
  41de50:	aa1a03e1 	mov	x1, x26
  41de54:	940106c7 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3020
  41de58:	b403dac0 	cbz	x0, 4259b0 <_PyEval_EvalFrameDefault+0x8aa0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3042
  41de5c:	79401661 	ldrh	w1, [x19, #10]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3041
  41de60:	8b39cf9c 	add	x28, x28, w25, sxtw #3
  41de64:	f8008780 	str	x0, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3042
  41de68:	53087c39 	lsr	w25, w1, #8
  41de6c:	3943a3e2 	ldrb	w2, [sp, #232]
  41de70:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3039
  41de74:	91002a78 	add	x24, x19, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3042
  41de78:	2a020021 	orr	w1, w1, w2
  41de7c:	92401c23 	and	x3, x1, #0xff
  41de80:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41de84:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2992
  41de88:	91000b13 	add	x19, x24, #0x2
  41de8c:	f9001e98 	str	x24, [x20, #56]
  41de90:	17ffffe4 	b	41de20 <_PyEval_EvalFrameDefault+0xf10>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2999
  41de94:	f9400a81 	ldr	x1, [x20, #16]
  41de98:	f9400423 	ldr	x3, [x1, #8]
  41de9c:	eb02007f 	cmp	x3, x2
  41dea0:	54fffd81 	b.ne	41de50 <_PyEval_EvalFrameDefault+0xf40>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3001
  41dea4:	aa1a03e2 	mov	x2, x26
  41dea8:	94028bc2 	bl	4c0db0 <_PyDict_LoadGlobal>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3004
  41deac:	b403c6e0 	cbz	x0, 425788 <_PyEval_EvalFrameDefault+0x8878>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41deb0:	f9400001 	ldr	x1, [x0]
  41deb4:	91000421 	add	x1, x1, #0x1
  41deb8:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  41debc:	17ffffe8 	b	41de5c <_PyEval_EvalFrameDefault+0xf4c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3216
  41dec0:	d0002380 	adrp	x0, 88f000 <_PyRuntime+0x4868>
  41dec4:	93407f22 	sxtw	x2, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3214
  41dec8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3216
  41decc:	cb39cf81 	sub	x1, x28, w25, sxtw #3
  41ded0:	913b2000 	add	x0, x0, #0xec8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3214
  41ded4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3216
  41ded8:	94041956 	bl	524430 <_PyUnicode_JoinArray>
  41dedc:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3218
  41dee0:	b403d600 	cbz	x0, 4259a0 <_PyEval_EvalFrameDefault+0x8a90>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3220 (discriminator 3)
  41dee4:	71000739 	subs	w25, w25, #0x1
  41dee8:	5403c6a4 	b.mi	4257bc <_PyEval_EvalFrameDefault+0x88ac>  // b.first
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3221
  41deec:	aa1c03fb 	mov	x27, x28
  41def0:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3222
  41def4:	f9400001 	ldr	x1, [x0]
  41def8:	d1000421 	sub	x1, x1, #0x1
  41defc:	f9000001 	str	x1, [x0]
  41df00:	b5000081 	cbnz	x1, 41df10 <_PyEval_EvalFrameDefault+0x1000>
  41df04:	f9400401 	ldr	x1, [x0, #8]
  41df08:	f9401821 	ldr	x1, [x1, #48]
  41df0c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3220 (discriminator 3)
  41df10:	51000739 	sub	w25, w25, #0x1
  41df14:	3100073f 	cmn	w25, #0x1
  41df18:	54fffea1 	b.ne	41deec <_PyEval_EvalFrameDefault+0xfdc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3225
  41df1c:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3224
  41df20:	f9000396 	str	x22, [x28]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3225
  41df24:	53087c19 	lsr	w25, w0, #8
  41df28:	910442e1 	add	x1, x23, #0x110
  41df2c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3214
  41df30:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3224
  41df34:	aa1b03fc 	mov	x28, x27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3225
  41df38:	2a020000 	orr	w0, w0, w2
  41df3c:	92401c03 	and	x3, x0, #0xff
  41df40:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41df44:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3180
  41df48:	8b39ce80 	add	x0, x20, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3181
  41df4c:	f9402400 	ldr	x0, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3179
  41df50:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3181
  41df54:	f9400801 	ldr	x1, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3179
  41df58:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3182
  41df5c:	b403bfe1 	cbz	x1, 425758 <_PyEval_EvalFrameDefault+0x8848>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41df60:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3188
  41df64:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3187
  41df68:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3188
  41df6c:	53087c19 	lsr	w25, w0, #8
  41df70:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3179
  41df74:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41df78:	91000463 	add	x3, x3, #0x1
  41df7c:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3187
  41df80:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3188
  41df84:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3187
  41df88:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3188
  41df8c:	2a010000 	orr	w0, w0, w1
  41df90:	92401c03 	and	x3, x0, #0xff
  41df94:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41df98:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3241
  41df9c:	93407f20 	sxtw	x0, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3240
  41dfa0:	f9001e98 	str	x24, [x20, #56]
  41dfa4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3241
  41dfa8:	94023202 	bl	4aa7b0 <PyList_New>
  41dfac:	aa0003e7 	mov	x7, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3242
  41dfb0:	b4040ac0 	cbz	x0, 426108 <_PyEval_EvalFrameDefault+0x91f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3244
  41dfb4:	71000720 	subs	w0, w25, #0x1
  41dfb8:	54040a44 	b.mi	426100 <_PyEval_EvalFrameDefault+0x91f0>  // b.first
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41dfbc:	f9400ce8 	ldr	x8, [x7, #24]
  41dfc0:	7100101f 	cmp	w0, #0x4
  41dfc4:	540001a9 	b.ls	41dff8 <_PyEval_EvalFrameDefault+0x10e8>  // b.plast
  41dfc8:	937d7c01 	sbfiz	x1, x0, #3, #32
  41dfcc:	d1004384 	sub	x4, x28, #0x10
  41dfd0:	8b010103 	add	x3, x8, x1
  41dfd4:	93407c02 	sxtw	x2, w0
  41dfd8:	eb03009f 	cmp	x4, x3
  41dfdc:	54000121 	b.ne	41e000 <_PyEval_EvalFrameDefault+0x10f0>  // b.any
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3245
  41dfe0:	aa1c03e1 	mov	x1, x28
  41dfe4:	f85f8f83 	ldr	x3, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3244
  41dfe8:	51000400 	sub	w0, w0, #0x1
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41dfec:	f8227903 	str	x3, [x8, x2, lsl #3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3244
  41dff0:	3100041f 	cmn	w0, #0x1
  41dff4:	54000340 	b.eq	41e05c <_PyEval_EvalFrameDefault+0x114c>  // b.none
  41dff8:	93407c02 	sxtw	x2, w0
  41dffc:	17fffff9 	b	41dfe0 <_PyEval_EvalFrameDefault+0x10d0>
  41e000:	90001342 	adrp	x2, 686000 <__func__.0+0x188>
  41e004:	9e670380 	fmov	d0, x28
  41e008:	d1002021 	sub	x1, x1, #0x8
  41e00c:	53017f23 	lsr	w3, w25, #1
  41e010:	3dc00042 	ldr	q2, [x2]
  41e014:	d1002382 	sub	x2, x28, #0x8
  41e018:	8b010101 	add	x1, x8, x1
  41e01c:	4e181c40 	mov	v0.d[1], x2
  41e020:	cb235022 	sub	x2, x1, w3, uxtw #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3245
  41e024:	3cdf0483 	ldr	q3, [x4], #-16
  41e028:	4ea01c01 	mov	v1.16b, v0.16b
  41e02c:	4ee28400 	add	v0.2d, v0.2d, v2.2d
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41e030:	3c9f0423 	str	q3, [x1], #-16
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3244
  41e034:	eb02003f 	cmp	x1, x2
  41e038:	54ffff61 	b.ne	41e024 <_PyEval_EvalFrameDefault+0x1114>  // b.any
  41e03c:	121f7b22 	and	w2, w25, #0xfffffffe
  41e040:	927f7b21 	and	x1, x25, #0xfffffffe
  41e044:	cb010f81 	sub	x1, x28, x1, lsl #3
  41e048:	4b020000 	sub	w0, w0, w2
  41e04c:	3603c1f9 	tbz	w25, #0, 425888 <_PyEval_EvalFrameDefault+0x8978>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3245
  41e050:	f85f8022 	ldur	x2, [x1, #-8]
  41e054:	d100203c 	sub	x28, x1, #0x8
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41e058:	f820d902 	str	x2, [x8, w0, sxtw #3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3249
  41e05c:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3248
  41e060:	f9000387 	str	x7, [x28]
  41e064:	aa0103fc 	mov	x28, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3249
  41e068:	53087c19 	lsr	w25, w0, #8
  41e06c:	3943a3e1 	ldrb	w1, [sp, #232]
  41e070:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3240
  41e074:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3249
  41e078:	2a010000 	orr	w0, w0, w1
  41e07c:	92401c03 	and	x3, x0, #0xff
  41e080:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41e084:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3229
  41e088:	93407f20 	sxtw	x0, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3228
  41e08c:	f9001e98 	str	x24, [x20, #56]
  41e090:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3229
  41e094:	940318e7 	bl	4e4430 <PyTuple_New>
  41e098:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3230
  41e09c:	b403fca0 	cbz	x0, 426030 <_PyEval_EvalFrameDefault+0x9120>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  41e0a0:	71000720 	subs	w0, w25, #0x1
  41e0a4:	5403b564 	b.mi	425750 <_PyEval_EvalFrameDefault+0x8840>  // b.first
  41e0a8:	93407c02 	sxtw	x2, w0
  41e0ac:	7100101f 	cmp	w0, #0x4
  41e0b0:	54000129 	b.ls	41e0d4 <_PyEval_EvalFrameDefault+0x11c4>  // b.plast
  41e0b4:	91000c41 	add	x1, x2, #0x3
  41e0b8:	d1004387 	sub	x7, x28, #0x10
  41e0bc:	d37df021 	lsl	x1, x1, #3
  41e0c0:	8b010083 	add	x3, x4, x1
  41e0c4:	eb0300ff 	cmp	x7, x3
  41e0c8:	54000060 	b.eq	41e0d4 <_PyEval_EvalFrameDefault+0x11c4>  // b.none
  41e0cc:	14001fdd 	b	426040 <_PyEval_EvalFrameDefault+0x9130>
  41e0d0:	93407c02 	sxtw	x2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  41e0d4:	aa1c03e1 	mov	x1, x28
  41e0d8:	f85f8f83 	ldr	x3, [x28, #-8]!
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  41e0dc:	8b020c82 	add	x2, x4, x2, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  41e0e0:	51000400 	sub	w0, w0, #0x1
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  41e0e4:	f9000c43 	str	x3, [x2, #24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  41e0e8:	3100041f 	cmn	w0, #0x1
  41e0ec:	54ffff21 	b.ne	41e0d0 <_PyEval_EvalFrameDefault+0x11c0>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3237
  41e0f0:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3236
  41e0f4:	f9000384 	str	x4, [x28]
  41e0f8:	aa0103fc 	mov	x28, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3237
  41e0fc:	53087c19 	lsr	w25, w0, #8
  41e100:	3943a3e1 	ldrb	w1, [sp, #232]
  41e104:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3228
  41e108:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3237
  41e10c:	2a010000 	orr	w0, w0, w1
  41e110:	92401c03 	and	x3, x0, #0xff
  41e114:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41e118:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3253
  41e11c:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3252
  41e120:	f9001e98 	str	x24, [x20, #56]
  41e124:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3253
  41e128:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3254
  41e12c:	aa1a03e0 	mov	x0, x26
  41e130:	940233d8 	bl	4ab090 <PyList_AsTuple>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3255
  41e134:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3254
  41e138:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3255
  41e13c:	d1000420 	sub	x0, x1, #0x1
  41e140:	f9000340 	str	x0, [x26]
  41e144:	b50000a0 	cbnz	x0, 41e158 <_PyEval_EvalFrameDefault+0x1248>
  41e148:	f9400741 	ldr	x1, [x26, #8]
  41e14c:	aa1a03e0 	mov	x0, x26
  41e150:	f9401821 	ldr	x1, [x1, #48]
  41e154:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3256 (discriminator 3)
  41e158:	b404015b 	cbz	x27, 426180 <_PyEval_EvalFrameDefault+0x9270>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3260
  41e15c:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3259
  41e160:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3260
  41e164:	53087c19 	lsr	w25, w0, #8
  41e168:	910442e1 	add	x1, x23, #0x110
  41e16c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3252
  41e170:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3260
  41e174:	2a020000 	orr	w0, w0, w2
  41e178:	92401c03 	and	x3, x0, #0xff
  41e17c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e180:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3264
  41e184:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3265
  41e188:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3264
  41e18c:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3263
  41e190:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3266
  41e194:	f865dac0 	ldr	x0, [x22, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3263
  41e198:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3266
  41e19c:	aa1a03e1 	mov	x1, x26
  41e1a0:	9402335c 	bl	4aaf10 <_PyList_Extend>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3267
  41e1a4:	b403e4c0 	cbz	x0, 425e3c <_PyEval_EvalFrameDefault+0x8f2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3279
  41e1a8:	f9400002 	ldr	x2, [x0]
  41e1ac:	d1000442 	sub	x2, x2, #0x1
  41e1b0:	f9000002 	str	x2, [x0]
  41e1b4:	b5000082 	cbnz	x2, 41e1c4 <_PyEval_EvalFrameDefault+0x12b4>
  41e1b8:	f9400401 	ldr	x1, [x0, #8]
  41e1bc:	f9401821 	ldr	x1, [x1, #48]
  41e1c0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3280 (discriminator 3)
  41e1c4:	f9400340 	ldr	x0, [x26]
  41e1c8:	d1000400 	sub	x0, x0, #0x1
  41e1cc:	f9000340 	str	x0, [x26]
  41e1d0:	b50000a0 	cbnz	x0, 41e1e4 <_PyEval_EvalFrameDefault+0x12d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3280
  41e1d4:	f9400741 	ldr	x1, [x26, #8]
  41e1d8:	aa1a03e0 	mov	x0, x26
  41e1dc:	f9401821 	ldr	x1, [x1, #48]
  41e1e0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3281 (discriminator 3)
  41e1e4:	79400260 	ldrh	w0, [x19]
  41e1e8:	3943a3e2 	ldrb	w2, [sp, #232]
  41e1ec:	53087c19 	lsr	w25, w0, #8
  41e1f0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3264 (discriminator 3)
  41e1f4:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3263 (discriminator 3)
  41e1f8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3281 (discriminator 3)
  41e1fc:	2a020000 	orr	w0, w0, w2
  41e200:	92401c03 	and	x3, x0, #0xff
  41e204:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e208:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3603
  41e20c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3608
  41e210:	b9400700 	ldr	w0, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3601
  41e214:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3608
  41e218:	f94006c1 	ldr	x1, [x22, #8]
  41e21c:	b9418021 	ldr	w1, [x1, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3601
  41e220:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3608
  41e224:	6b00003f 	cmp	w1, w0
  41e228:	54ffa3a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3610
  41e22c:	f85e02c1 	ldur	x1, [x22, #-32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3611
  41e230:	b4ffa361 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3615 (discriminator 2)
  41e234:	f85f0384 	ldur	x4, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3613 (discriminator 2)
  41e238:	79401302 	ldrh	w2, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3615 (discriminator 2)
  41e23c:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3616 (discriminator 2)
  41e240:	f8627820 	ldr	x0, [x1, x2, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3617 (discriminator 2)
  41e244:	f8227824 	str	x4, [x1, x2, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3613 (discriminator 2)
  41e248:	aa0203e3 	mov	x3, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3618 (discriminator 2)
  41e24c:	b403dea0 	cbz	x0, 425e20 <_PyEval_EvalFrameDefault+0x8f10>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3622
  41e250:	f9400001 	ldr	x1, [x0]
  41e254:	d1000421 	sub	x1, x1, #0x1
  41e258:	f9000001 	str	x1, [x0]
  41e25c:	b5000081 	cbnz	x1, 41e26c <_PyEval_EvalFrameDefault+0x135c>
  41e260:	f9400401 	ldr	x1, [x0, #8]
  41e264:	f9401821 	ldr	x1, [x1, #48]
  41e268:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3624 (discriminator 3)
  41e26c:	f94002c0 	ldr	x0, [x22]
  41e270:	d1000400 	sub	x0, x0, #0x1
  41e274:	f90002c0 	str	x0, [x22]
  41e278:	b50000a0 	cbnz	x0, 41e28c <_PyEval_EvalFrameDefault+0x137c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3624
  41e27c:	f94006c1 	ldr	x1, [x22, #8]
  41e280:	aa1603e0 	mov	x0, x22
  41e284:	f9401821 	ldr	x1, [x1, #48]
  41e288:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3626 (discriminator 3)
  41e28c:	79401700 	ldrh	w0, [x24, #10]
  41e290:	3943a3e2 	ldrb	w2, [sp, #232]
  41e294:	53087c19 	lsr	w25, w0, #8
  41e298:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3625 (discriminator 3)
  41e29c:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3626 (discriminator 3)
  41e2a0:	2a020000 	orr	w0, w0, w2
  41e2a4:	92401c03 	and	x3, x0, #0xff
  41e2a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e2ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3631
  41e2b0:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3636
  41e2b4:	b9400700 	ldr	w0, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3629
  41e2b8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3636
  41e2bc:	f9400741 	ldr	x1, [x26, #8]
  41e2c0:	b9418021 	ldr	w1, [x1, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3629
  41e2c4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3636
  41e2c8:	6b00003f 	cmp	w1, w0
  41e2cc:	54ff9e81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3638
  41e2d0:	f85e8356 	ldur	x22, [x26, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3639
  41e2d4:	b4ff9e56 	cbz	x22, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3643 (discriminator 2)
  41e2d8:	f94012c0 	ldr	x0, [x22, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3641 (discriminator 2)
  41e2dc:	f9403fe2 	ldr	x2, [sp, #120]
  41e2e0:	8b39cc42 	add	x2, x2, w25, sxtw #3
  41e2e4:	f9400c48 	ldr	x8, [x2, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3642 (discriminator 2)
  41e2e8:	79401301 	ldrh	w1, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3643 (discriminator 2)
  41e2ec:	f9400c02 	ldr	x2, [x0, #24]
  41e2f0:	eb21205f 	cmp	x2, w1, uxth
  41e2f4:	54ff9d49 	b.ls	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.plast
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3646 (discriminator 2)
  41e2f8:	39402409 	ldrb	w9, [x0, #9]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3645 (discriminator 2)
  41e2fc:	39402804 	ldrb	w4, [x0, #10]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3646 (discriminator 2)
  41e300:	d2800022 	mov	x2, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3543 (discriminator 2)
  41e304:	91008000 	add	x0, x0, #0x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3646 (discriminator 2)
  41e308:	9ac92042 	lsl	x2, x2, x9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3645 (discriminator 2)
  41e30c:	3403d6c4 	cbz	w4, 425de4 <_PyEval_EvalFrameDefault+0x8ed4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3646
  41e310:	8b215041 	add	x1, x2, w1, uxtw #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3647
  41e314:	f8616802 	ldr	x2, [x0, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3646
  41e318:	8b010001 	add	x1, x0, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3647
  41e31c:	eb08005f 	cmp	x2, x8
  41e320:	54ff9be1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3648 (discriminator 2)
  41e324:	f9400420 	ldr	x0, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3649 (discriminator 2)
  41e328:	b4ff9ba0 	cbz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3651 (discriminator 2)
  41e32c:	f85f039b 	ldur	x27, [x28, #-16]
  41e330:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3652 (discriminator 2)
  41e334:	f900043b 	str	x27, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3663
  41e338:	f9400001 	ldr	x1, [x0]
  41e33c:	d1000421 	sub	x1, x1, #0x1
  41e340:	f9000001 	str	x1, [x0]
  41e344:	b5000081 	cbnz	x1, 41e354 <_PyEval_EvalFrameDefault+0x1444>
  41e348:	f9400401 	ldr	x1, [x0, #8]
  41e34c:	f9401821 	ldr	x1, [x1, #48]
  41e350:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 3)
  41e354:	f85f02c0 	ldur	x0, [x22, #-16]
  41e358:	b403d1a0 	cbz	x0, 425d8c <_PyEval_EvalFrameDefault+0x8e7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3670
  41e35c:	b00024a2 	adrp	x2, 8b3000 <_PyRuntime+0x28868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3671
  41e360:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3670
  41e364:	f9450041 	ldr	x1, [x2, #2560]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3671
  41e368:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3670
  41e36c:	91000421 	add	x1, x1, #0x1
  41e370:	f9050041 	str	x1, [x2, #2560]
  41e374:	f9000ec1 	str	x1, [x22, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3671
  41e378:	f9000340 	str	x0, [x26]
  41e37c:	b50000a0 	cbnz	x0, 41e390 <_PyEval_EvalFrameDefault+0x1480>
  41e380:	f9400741 	ldr	x1, [x26, #8]
  41e384:	aa1a03e0 	mov	x0, x26
  41e388:	f9401821 	ldr	x1, [x1, #48]
  41e38c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3673 (discriminator 3)
  41e390:	79401700 	ldrh	w0, [x24, #10]
  41e394:	3943a3e2 	ldrb	w2, [sp, #232]
  41e398:	53087c19 	lsr	w25, w0, #8
  41e39c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3672 (discriminator 3)
  41e3a0:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3673 (discriminator 3)
  41e3a4:	2a020000 	orr	w0, w0, w2
  41e3a8:	92401c03 	and	x3, x0, #0xff
  41e3ac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e3b0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3678
  41e3b4:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3683
  41e3b8:	b9400700 	ldr	w0, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3676
  41e3bc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3683
  41e3c0:	f94006c1 	ldr	x1, [x22, #8]
  41e3c4:	b9418021 	ldr	w1, [x1, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3676
  41e3c8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3683
  41e3cc:	6b00003f 	cmp	w1, w0
  41e3d0:	54ff9661 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3687 (discriminator 2)
  41e3d4:	f85f0382 	ldur	x2, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3684 (discriminator 2)
  41e3d8:	79401301 	ldrh	w1, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3687 (discriminator 2)
  41e3dc:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3688 (discriminator 2)
  41e3e0:	f8616ac0 	ldr	x0, [x22, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3689 (discriminator 2)
  41e3e4:	f8216ac2 	str	x2, [x22, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3690 (discriminator 2)
  41e3e8:	b4000100 	cbz	x0, 41e408 <_PyEval_EvalFrameDefault+0x14f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3690 (discriminator 1)
  41e3ec:	f9400001 	ldr	x1, [x0]
  41e3f0:	d1000421 	sub	x1, x1, #0x1
  41e3f4:	f9000001 	str	x1, [x0]
  41e3f8:	b5000081 	cbnz	x1, 41e408 <_PyEval_EvalFrameDefault+0x14f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3690
  41e3fc:	f9400401 	ldr	x1, [x0, #8]
  41e400:	f9401821 	ldr	x1, [x1, #48]
  41e404:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3691 (discriminator 5)
  41e408:	f94002c0 	ldr	x0, [x22]
  41e40c:	d1000400 	sub	x0, x0, #0x1
  41e410:	f90002c0 	str	x0, [x22]
  41e414:	b50000a0 	cbnz	x0, 41e428 <_PyEval_EvalFrameDefault+0x1518>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3691
  41e418:	f94006c1 	ldr	x1, [x22, #8]
  41e41c:	aa1603e0 	mov	x0, x22
  41e420:	f9401821 	ldr	x1, [x1, #48]
  41e424:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3693 (discriminator 3)
  41e428:	79401700 	ldrh	w0, [x24, #10]
  41e42c:	3943a3e2 	ldrb	w2, [sp, #232]
  41e430:	53087c19 	lsr	w25, w0, #8
  41e434:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3692 (discriminator 3)
  41e438:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3693 (discriminator 3)
  41e43c:	2a020000 	orr	w0, w0, w2
  41e440:	92401c03 	and	x3, x0, #0xff
  41e444:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e448:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3696
  41e44c:	91000b13 	add	x19, x24, #0x2
  41e450:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3699
  41e454:	f85f8f9a 	ldr	x26, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3701
  41e458:	2a1903e2 	mov	w2, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3700
  41e45c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3701
  41e460:	aa1a03e1 	mov	x1, x26
  41e464:	aa1b03e0 	mov	x0, x27
  41e468:	9402d262 	bl	4d2df0 <PyObject_RichCompare>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3703
  41e46c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3701
  41e470:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3702
  41e474:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3703
  41e478:	d1000420 	sub	x0, x1, #0x1
  41e47c:	f9000360 	str	x0, [x27]
  41e480:	b50000a0 	cbnz	x0, 41e494 <_PyEval_EvalFrameDefault+0x1584>
  41e484:	f9400761 	ldr	x1, [x27, #8]
  41e488:	aa1b03e0 	mov	x0, x27
  41e48c:	f9401821 	ldr	x1, [x1, #48]
  41e490:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3704 (discriminator 3)
  41e494:	f9400340 	ldr	x0, [x26]
  41e498:	d1000400 	sub	x0, x0, #0x1
  41e49c:	f9000340 	str	x0, [x26]
  41e4a0:	b50000a0 	cbnz	x0, 41e4b4 <_PyEval_EvalFrameDefault+0x15a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3704
  41e4a4:	f9400741 	ldr	x1, [x26, #8]
  41e4a8:	aa1a03e0 	mov	x0, x26
  41e4ac:	f9401821 	ldr	x1, [x1, #48]
  41e4b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3705 (discriminator 3)
  41e4b4:	b40381f6 	cbz	x22, 4254f0 <_PyEval_EvalFrameDefault+0x85e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3709
  41e4b8:	79400a60 	ldrh	w0, [x19, #4]
  41e4bc:	3943a3e2 	ldrb	w2, [sp, #232]
  41e4c0:	53087c19 	lsr	w25, w0, #8
  41e4c4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3708
  41e4c8:	91001278 	add	x24, x19, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3709
  41e4cc:	2a020000 	orr	w0, w0, w2
  41e4d0:	92401c03 	and	x3, x0, #0xff
  41e4d4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e4d8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3715
  41e4dc:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3712
  41e4e0:	f9001e98 	str	x24, [x20, #56]
  41e4e4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3715
  41e4e8:	71003c1f 	cmp	w0, #0xf
  41e4ec:	540045c8 	b.hi	41eda4 <_PyEval_EvalFrameDefault+0x1e94>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3719
  41e4f0:	2a1903e3 	mov	w3, w25
  41e4f4:	aa1803e2 	mov	x2, x24
  41e4f8:	a97f0780 	ldp	x0, x1, [x28, #-16]
  41e4fc:	9406abd1 	bl	5c9440 <_Py_Specialize_CompareOp>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3720
  41e500:	39400301 	ldrb	w1, [x24]
  41e504:	3943a3e3 	ldrb	w3, [sp, #232]
  41e508:	910442e0 	add	x0, x23, #0x110
  41e50c:	2a010063 	orr	w3, w3, w1
  41e510:	93407c63 	sxtw	x3, w3
  41e514:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41e518:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3443
  41e51c:	f85f8382 	ldur	x2, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3444
  41e520:	f85f0f81 	ldr	x1, [x28, #-16]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3447
  41e524:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3442
  41e528:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3450
  41e52c:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3442
  41e530:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3450
  41e534:	94028a53 	bl	4c0e80 <_PyDict_SetItem_Take2>
  41e538:	3503cc60 	cbnz	w0, 425ec4 <_PyEval_EvalFrameDefault+0x8fb4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3454
  41e53c:	79400700 	ldrh	w0, [x24, #2]
  41e540:	3943a3e2 	ldrb	w2, [sp, #232]
  41e544:	53087c19 	lsr	w25, w0, #8
  41e548:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3442
  41e54c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3454
  41e550:	2a020000 	orr	w0, w0, w2
  41e554:	92401c03 	and	x3, x0, #0xff
  41e558:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e55c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3859
  41e560:	f85f8f93 	ldr	x19, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3862
  41e564:	d0001b82 	adrp	x2, 790000 <kill@GLIBC_2.17>
  41e568:	d0001b81 	adrp	x1, 790000 <kill@GLIBC_2.17>
  41e56c:	91388042 	add	x2, x2, #0xe20
  41e570:	91390021 	add	x1, x1, #0xe40
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3860
  41e574:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3861
  41e578:	eb00027f 	cmp	x19, x0
  41e57c:	1a9f17e3 	cset	w3, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3862
  41e580:	6b19007f 	cmp	w3, w25
  41e584:	9a820021 	csel	x1, x1, x2, eq	// eq = none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41e588:	f9400022 	ldr	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3858
  41e58c:	f9001e98 	str	x24, [x20, #56]
  41e590:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41e594:	91000442 	add	x2, x2, #0x1
  41e598:	f9000022 	str	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3865
  41e59c:	f9400002 	ldr	x2, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3864
  41e5a0:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3865
  41e5a4:	d1000441 	sub	x1, x2, #0x1
  41e5a8:	f9000001 	str	x1, [x0]
  41e5ac:	b5000081 	cbnz	x1, 41e5bc <_PyEval_EvalFrameDefault+0x16ac>
  41e5b0:	f9400401 	ldr	x1, [x0, #8]
  41e5b4:	f9401821 	ldr	x1, [x1, #48]
  41e5b8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3866 (discriminator 3)
  41e5bc:	f9400260 	ldr	x0, [x19]
  41e5c0:	d1000400 	sub	x0, x0, #0x1
  41e5c4:	f9000260 	str	x0, [x19]
  41e5c8:	b50000a0 	cbnz	x0, 41e5dc <_PyEval_EvalFrameDefault+0x16cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3866
  41e5cc:	f9400661 	ldr	x1, [x19, #8]
  41e5d0:	aa1303e0 	mov	x0, x19
  41e5d4:	f9401821 	ldr	x1, [x1, #48]
  41e5d8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3867 (discriminator 3)
  41e5dc:	79400300 	ldrh	w0, [x24]
  41e5e0:	3943a3e2 	ldrb	w2, [sp, #232]
  41e5e4:	53087c19 	lsr	w25, w0, #8
  41e5e8:	910442e1 	add	x1, x23, #0x110
  41e5ec:	2a020000 	orr	w0, w0, w2
  41e5f0:	92401c03 	and	x3, x0, #0xff
  41e5f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e5f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3336
  41e5fc:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3333
  41e600:	f9001e98 	str	x24, [x20, #56]
  41e604:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3336
  41e608:	b403aca0 	cbz	x0, 425b9c <_PyEval_EvalFrameDefault+0x8c8c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3342
  41e60c:	f9400402 	ldr	x2, [x0, #8]
  41e610:	f0001c01 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3343
  41e614:	d0002396 	adrp	x22, 890000 <_PyRuntime+0x5868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3342
  41e618:	91260021 	add	x1, x1, #0x980
  41e61c:	eb01005f 	cmp	x2, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3343
  41e620:	9110c2c1 	add	x1, x22, #0x430
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3342
  41e624:	5403b2a0 	b.eq	425c78 <_PyEval_EvalFrameDefault+0x8d68>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3364
  41e628:	940104d2 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3365
  41e62c:	b403ae20 	cbz	x0, 425bf0 <_PyEval_EvalFrameDefault+0x8ce0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3382 (discriminator 2)
  41e630:	f9400002 	ldr	x2, [x0]
  41e634:	d1000442 	sub	x2, x2, #0x1
  41e638:	f9000002 	str	x2, [x0]
  41e63c:	b5000082 	cbnz	x2, 41e64c <_PyEval_EvalFrameDefault+0x173c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3382
  41e640:	f9400401 	ldr	x1, [x0, #8]
  41e644:	f9401821 	ldr	x1, [x1, #48]
  41e648:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3385 (discriminator 3)
  41e64c:	79400260 	ldrh	w0, [x19]
  41e650:	3943a3e2 	ldrb	w2, [sp, #232]
  41e654:	53087c19 	lsr	w25, w0, #8
  41e658:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3333 (discriminator 3)
  41e65c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3385 (discriminator 3)
  41e660:	2a020000 	orr	w0, w0, w2
  41e664:	92401c03 	and	x3, x0, #0xff
  41e668:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e66c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3390
  41e670:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3391
  41e674:	b0001c41 	adrp	x1, 7a7000 <frozenset_methods+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3388
  41e678:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3391
  41e67c:	91268021 	add	x1, x1, #0x9a0
  41e680:	f9400402 	ldr	x2, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3388
  41e684:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3391
  41e688:	eb01005f 	cmp	x2, x1
  41e68c:	5403a741 	b.ne	425b74 <_PyEval_EvalFrameDefault+0x8c64>  // b.any
  41e690:	f9400801 	ldr	x1, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3392
  41e694:	93407f24 	sxtw	x4, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3391
  41e698:	eb01009f 	cmp	x4, x1
  41e69c:	5403a6c1 	b.ne	425b74 <_PyEval_EvalFrameDefault+0x8c64>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3397
  41e6a0:	d2800023 	mov	x3, #0x1                   	// #1
  41e6a4:	91006000 	add	x0, x0, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3399
  41e6a8:	2a3903e2 	mvn	w2, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3397
  41e6ac:	8b22cf82 	add	x2, x28, w2, sxtw #3
  41e6b0:	aa0303e1 	mov	x1, x3
  41e6b4:	940287b7 	bl	4c0590 <_PyDict_FromItems>
  41e6b8:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3400
  41e6bc:	b403a540 	cbz	x0, 425b64 <_PyEval_EvalFrameDefault+0x8c54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3404
  41e6c0:	f85f8380 	ldur	x0, [x28, #-8]
  41e6c4:	d100239c 	sub	x28, x28, #0x8
  41e6c8:	f9400001 	ldr	x1, [x0]
  41e6cc:	d1000421 	sub	x1, x1, #0x1
  41e6d0:	f9000001 	str	x1, [x0]
  41e6d4:	b5000081 	cbnz	x1, 41e6e4 <_PyEval_EvalFrameDefault+0x17d4>
  41e6d8:	f9400401 	ldr	x1, [x0, #8]
  41e6dc:	f9401821 	ldr	x1, [x1, #48]
  41e6e0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3405 (discriminator 3)
  41e6e4:	cb394f9b 	sub	x27, x28, w25, uxtw #3
  41e6e8:	34000179 	cbz	w25, 41e714 <_PyEval_EvalFrameDefault+0x1804>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3406
  41e6ec:	f85f8f80 	ldr	x0, [x28, #-8]!
  41e6f0:	f9400001 	ldr	x1, [x0]
  41e6f4:	d1000421 	sub	x1, x1, #0x1
  41e6f8:	f9000001 	str	x1, [x0]
  41e6fc:	b5000081 	cbnz	x1, 41e70c <_PyEval_EvalFrameDefault+0x17fc>
  41e700:	f9400401 	ldr	x1, [x0, #8]
  41e704:	f9401821 	ldr	x1, [x1, #48]
  41e708:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3405 (discriminator 3)
  41e70c:	eb1b039f 	cmp	x28, x27
  41e710:	54fffee1 	b.ne	41e6ec <_PyEval_EvalFrameDefault+0x17dc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3409
  41e714:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3408
  41e718:	f8008796 	str	x22, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3409
  41e71c:	53087c19 	lsr	w25, w0, #8
  41e720:	910442e1 	add	x1, x23, #0x110
  41e724:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3388
  41e728:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3409
  41e72c:	2a020000 	orr	w0, w0, w2
  41e730:	92401c03 	and	x3, x0, #0xff
  41e734:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e738:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3413
  41e73c:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3414
  41e740:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3413
  41e744:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3412
  41e748:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3415
  41e74c:	f865dac0 	ldr	x0, [x22, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3412
  41e750:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3415
  41e754:	aa1a03e1 	mov	x1, x26
  41e758:	94028f52 	bl	4c24a0 <PyDict_Update>
  41e75c:	37fb9ec0 	tbnz	w0, #31, 425b34 <_PyEval_EvalFrameDefault+0x8c24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3424
  41e760:	f9400340 	ldr	x0, [x26]
  41e764:	d1000400 	sub	x0, x0, #0x1
  41e768:	f9000340 	str	x0, [x26]
  41e76c:	b50000a0 	cbnz	x0, 41e780 <_PyEval_EvalFrameDefault+0x1870>
  41e770:	f9400741 	ldr	x1, [x26, #8]
  41e774:	aa1a03e0 	mov	x0, x26
  41e778:	f9401821 	ldr	x1, [x1, #48]
  41e77c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3425 (discriminator 3)
  41e780:	79400260 	ldrh	w0, [x19]
  41e784:	3943a3e2 	ldrb	w2, [sp, #232]
  41e788:	53087c19 	lsr	w25, w0, #8
  41e78c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3413 (discriminator 3)
  41e790:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3412 (discriminator 3)
  41e794:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3425 (discriminator 3)
  41e798:	2a020000 	orr	w0, w0, w2
  41e79c:	92401c03 	and	x3, x0, #0xff
  41e7a0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e7a4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3429
  41e7a8:	f85f839a 	ldur	x26, [x28, #-8]
  41e7ac:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3430
  41e7b0:	4b1903e0 	neg	w0, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3432
  41e7b4:	52800042 	mov	w2, #0x2                   	// #2
  41e7b8:	f860dac0 	ldr	x0, [x22, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3428
  41e7bc:	f9001e98 	str	x24, [x20, #56]
  41e7c0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3432
  41e7c4:	aa1a03e1 	mov	x1, x26
  41e7c8:	94028f3e 	bl	4c24c0 <_PyDict_MergeEx>
  41e7cc:	37fbabe0 	tbnz	w0, #31, 425d48 <_PyEval_EvalFrameDefault+0x8e38>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3437
  41e7d0:	f9400340 	ldr	x0, [x26]
  41e7d4:	d1000400 	sub	x0, x0, #0x1
  41e7d8:	f9000340 	str	x0, [x26]
  41e7dc:	b50000a0 	cbnz	x0, 41e7f0 <_PyEval_EvalFrameDefault+0x18e0>
  41e7e0:	f9400741 	ldr	x1, [x26, #8]
  41e7e4:	aa1a03e0 	mov	x0, x26
  41e7e8:	f9401821 	ldr	x1, [x1, #48]
  41e7ec:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3439
  41e7f0:	79400260 	ldrh	w0, [x19]
  41e7f4:	3943a3e2 	ldrb	w2, [sp, #232]
  41e7f8:	53087c19 	lsr	w25, w0, #8
  41e7fc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3429
  41e800:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3428
  41e804:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3439
  41e808:	2a020000 	orr	w0, w0, w2
  41e80c:	92401c03 	and	x3, x0, #0xff
  41e810:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e814:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3296
  41e818:	d2800000 	mov	x0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3295
  41e81c:	f9001e98 	str	x24, [x20, #56]
  41e820:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3296
  41e824:	94030567 	bl	4dfdc0 <PySet_New>
  41e828:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3299
  41e82c:	b4039cc0 	cbz	x0, 425bc4 <_PyEval_EvalFrameDefault+0x8cb4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2270 (discriminator 2)
  41e830:	4b1903f6 	neg	w22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3307 (discriminator 2)
  41e834:	8b36cf96 	add	x22, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3301 (discriminator 2)
  41e838:	7100033f 	cmp	w25, #0x0
  41e83c:	5400054d 	b.le	41e8e4 <_PyEval_EvalFrameDefault+0x19d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3297
  41e840:	52800002 	mov	w2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3302
  41e844:	4b1903e0 	neg	w0, w25
  41e848:	2a0203f8 	mov	w24, w2
  41e84c:	f860db9b 	ldr	x27, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3303
  41e850:	350000e2 	cbnz	w2, 41e86c <_PyEval_EvalFrameDefault+0x195c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3304
  41e854:	aa1b03e1 	mov	x1, x27
  41e858:	aa1a03e0 	mov	x0, x26
  41e85c:	b90083e2 	str	w2, [sp, #128]
  41e860:	94030658 	bl	4e01c0 <PySet_Add>
  41e864:	b94083e2 	ldr	w2, [sp, #128]
  41e868:	2a0003f8 	mov	w24, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3305
  41e86c:	f9400360 	ldr	x0, [x27]
  41e870:	d1000400 	sub	x0, x0, #0x1
  41e874:	f9000360 	str	x0, [x27]
  41e878:	b50000e0 	cbnz	x0, 41e894 <_PyEval_EvalFrameDefault+0x1984>
  41e87c:	f9400761 	ldr	x1, [x27, #8]
  41e880:	aa1b03e0 	mov	x0, x27
  41e884:	b90083e2 	str	w2, [sp, #128]
  41e888:	f9401821 	ldr	x1, [x1, #48]
  41e88c:	d63f0020 	blr	x1
  41e890:	b94083e2 	ldr	w2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3301 (discriminator 3)
  41e894:	71000721 	subs	w1, w25, #0x1
  41e898:	54000240 	b.eq	41e8e0 <_PyEval_EvalFrameDefault+0x19d0>  // b.none
  41e89c:	340003a2 	cbz	w2, 41e910 <_PyEval_EvalFrameDefault+0x1a00>
  41e8a0:	5280003b 	mov	w27, #0x1                   	// #1
  41e8a4:	4b19037b 	sub	w27, w27, w25
  41e8a8:	937d7f7b 	sbfiz	x27, x27, #3, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3302
  41e8ac:	f87b6b80 	ldr	x0, [x28, x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3305
  41e8b0:	f9400002 	ldr	x2, [x0]
  41e8b4:	d1000442 	sub	x2, x2, #0x1
  41e8b8:	f9000002 	str	x2, [x0]
  41e8bc:	b50000c2 	cbnz	x2, 41e8d4 <_PyEval_EvalFrameDefault+0x19c4>
  41e8c0:	f9400402 	ldr	x2, [x0, #8]
  41e8c4:	b90083e1 	str	w1, [sp, #128]
  41e8c8:	f9401842 	ldr	x2, [x2, #48]
  41e8cc:	d63f0040 	blr	x2
  41e8d0:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3301 (discriminator 3)
  41e8d4:	9100237b 	add	x27, x27, #0x8
  41e8d8:	71000421 	subs	w1, w1, #0x1
  41e8dc:	54fffe81 	b.ne	41e8ac <_PyEval_EvalFrameDefault+0x199c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3308
  41e8e0:	350397b8 	cbnz	w24, 425bd4 <_PyEval_EvalFrameDefault+0x8cc4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3312
  41e8e4:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3313
  41e8e8:	79400260 	ldrh	w0, [x19]
  41e8ec:	53087c19 	lsr	w25, w0, #8
  41e8f0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3312
  41e8f4:	f800879a 	str	x26, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3313
  41e8f8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3295
  41e8fc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3313
  41e900:	2a020000 	orr	w0, w0, w2
  41e904:	92401c03 	and	x3, x0, #0xff
  41e908:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e90c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3301
  41e910:	2a0103f9 	mov	w25, w1
  41e914:	2a1803e2 	mov	w2, w24
  41e918:	17ffffcb 	b	41e844 <_PyEval_EvalFrameDefault+0x1934>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3317
  41e91c:	d2800043 	mov	x3, #0x2                   	// #2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3318
  41e920:	4b1907e2 	neg	w2, w25, lsl #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3316
  41e924:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3317
  41e928:	8b22cf80 	add	x0, x28, w2, sxtw #3
  41e92c:	93407f24 	sxtw	x4, w25
  41e930:	aa0303e1 	mov	x1, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3316
  41e934:	8b030313 	add	x19, x24, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3317
  41e938:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3319
  41e93c:	11000442 	add	w2, w2, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3317
  41e940:	8b22cf82 	add	x2, x28, w2, sxtw #3
  41e944:	94028713 	bl	4c0590 <_PyDict_FromItems>
  41e948:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3322
  41e94c:	340002b9 	cbz	w25, 41e9a0 <_PyEval_EvalFrameDefault+0x1a90>
  41e950:	2a1903e5 	mov	w5, w25
  41e954:	cb05139b 	sub	x27, x28, x5, lsl #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3323
  41e958:	f85f82c0 	ldur	x0, [x22, #-8]
  41e95c:	f9400001 	ldr	x1, [x0]
  41e960:	d1000421 	sub	x1, x1, #0x1
  41e964:	f9000001 	str	x1, [x0]
  41e968:	b5000081 	cbnz	x1, 41e978 <_PyEval_EvalFrameDefault+0x1a68>
  41e96c:	f9400401 	ldr	x1, [x0, #8]
  41e970:	f9401821 	ldr	x1, [x1, #48]
  41e974:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3324 (discriminator 3)
  41e978:	f85f0ec0 	ldr	x0, [x22, #-16]!
  41e97c:	f9400001 	ldr	x1, [x0]
  41e980:	d1000421 	sub	x1, x1, #0x1
  41e984:	f9000001 	str	x1, [x0]
  41e988:	b5000081 	cbnz	x1, 41e998 <_PyEval_EvalFrameDefault+0x1a88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3324
  41e98c:	f9400401 	ldr	x1, [x0, #8]
  41e990:	f9401821 	ldr	x1, [x1, #48]
  41e994:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3322 (discriminator 3)
  41e998:	eb1b02df 	cmp	x22, x27
  41e99c:	54fffde1 	b.ne	41e958 <_PyEval_EvalFrameDefault+0x1a48>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3326
  41e9a0:	b403bf7a 	cbz	x26, 42618c <_PyEval_EvalFrameDefault+0x927c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3329
  41e9a4:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3330
  41e9a8:	79400260 	ldrh	w0, [x19]
  41e9ac:	53087c19 	lsr	w25, w0, #8
  41e9b0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3329
  41e9b4:	f800879a 	str	x26, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3330
  41e9b8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3316
  41e9bc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3330
  41e9c0:	2a020000 	orr	w0, w0, w2
  41e9c4:	92401c03 	and	x3, x0, #0xff
  41e9c8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41e9cc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3285
  41e9d0:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3286
  41e9d4:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3284
  41e9d8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3287
  41e9dc:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
  41e9e0:	aa1603e1 	mov	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3284
  41e9e4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3287
  41e9e8:	940306aa 	bl	4e0490 <_PySet_Update>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3288
  41e9ec:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3287
  41e9f0:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3288
  41e9f4:	d1000420 	sub	x0, x1, #0x1
  41e9f8:	f90002c0 	str	x0, [x22]
  41e9fc:	b50000a0 	cbnz	x0, 41ea10 <_PyEval_EvalFrameDefault+0x1b00>
  41ea00:	f94006c1 	ldr	x1, [x22, #8]
  41ea04:	aa1603e0 	mov	x0, x22
  41ea08:	f9401821 	ldr	x1, [x1, #48]
  41ea0c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3289 (discriminator 3)
  41ea10:	37fb9b7a 	tbnz	w26, #31, 425d7c <_PyEval_EvalFrameDefault+0x8e6c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3292
  41ea14:	79400260 	ldrh	w0, [x19]
  41ea18:	3943a3e2 	ldrb	w2, [sp, #232]
  41ea1c:	53087c19 	lsr	w25, w0, #8
  41ea20:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3284
  41ea24:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3292
  41ea28:	2a020000 	orr	w0, w0, w2
  41ea2c:	92401c03 	and	x3, x0, #0xff
  41ea30:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41ea34:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3517
  41ea38:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3519
  41ea3c:	d0001c21 	adrp	x1, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3514
  41ea40:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3519
  41ea44:	91336021 	add	x1, x1, #0xcd8
  41ea48:	f9400408 	ldr	x8, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3514
  41ea4c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3519
  41ea50:	eb01011f 	cmp	x8, x1
  41ea54:	54ff6241 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3519 (discriminator 2)
  41ea58:	f9400801 	ldr	x1, [x0, #16]
  41ea5c:	b9400702 	ldr	w2, [x24, #4]
  41ea60:	f9401021 	ldr	x1, [x1, #32]
  41ea64:	b9400c24 	ldr	w4, [x1, #12]
  41ea68:	6b02009f 	cmp	w4, w2
  41ea6c:	54ff6181 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3519 (discriminator 4)
  41ea70:	39402429 	ldrb	w9, [x1, #9]
  41ea74:	d2800024 	mov	x4, #0x1                   	// #1
  41ea78:	79401302 	ldrh	w2, [x24, #8]
  41ea7c:	9ac92084 	lsl	x4, x4, x9
  41ea80:	8b225082 	add	x2, x4, w2, uxtw #4
  41ea84:	8b020021 	add	x1, x1, x2
  41ea88:	f9401422 	ldr	x2, [x1, #40]
  41ea8c:	b4ff6082 	cbz	x2, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41ea90:	f9400041 	ldr	x1, [x2]
  41ea94:	91000421 	add	x1, x1, #0x1
  41ea98:	f9000041 	str	x1, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3521
  41ea9c:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3520
  41eaa0:	f81f8382 	stur	x2, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3521
  41eaa4:	d1000421 	sub	x1, x1, #0x1
  41eaa8:	f9000001 	str	x1, [x0]
  41eaac:	b5000061 	cbnz	x1, 41eab8 <_PyEval_EvalFrameDefault+0x1ba8>
  41eab0:	f9401901 	ldr	x1, [x8, #48]
  41eab4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3523 (discriminator 3)
  41eab8:	79401700 	ldrh	w0, [x24, #10]
  41eabc:	3943a3e2 	ldrb	w2, [sp, #232]
  41eac0:	53087c19 	lsr	w25, w0, #8
  41eac4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3522 (discriminator 3)
  41eac8:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3523 (discriminator 3)
  41eacc:	2a020000 	orr	w0, w0, w2
  41ead0:	92401c03 	and	x3, x0, #0xff
  41ead4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41ead8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3474
  41eadc:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3471
  41eae0:	f9001e98 	str	x24, [x20, #56]
  41eae4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3474
  41eae8:	71003c1f 	cmp	w0, #0xf
  41eaec:	54001688 	b.hi	41edbc <_PyEval_EvalFrameDefault+0x1eac>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3476
  41eaf0:	f9403fe1 	ldr	x1, [sp, #120]
  41eaf4:	8b39cc21 	add	x1, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3478
  41eaf8:	f85f8380 	ldur	x0, [x28, #-8]
  41eafc:	f9400c22 	ldr	x2, [x1, #24]
  41eb00:	aa1803e1 	mov	x1, x24
  41eb04:	9406a64f 	bl	5c8440 <_Py_Specialize_LoadAttr>
  41eb08:	37fbaf40 	tbnz	w0, #31, 4260f0 <_PyEval_EvalFrameDefault+0x91e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3482
  41eb0c:	39400301 	ldrb	w1, [x24]
  41eb10:	3943a3e3 	ldrb	w3, [sp, #232]
  41eb14:	910442e0 	add	x0, x23, #0x110
  41eb18:	2a010063 	orr	w3, w3, w1
  41eb1c:	93407c63 	sxtw	x3, w3
  41eb20:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41eb24:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3493
  41eb28:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3499
  41eb2c:	b9400701 	ldr	w1, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3491
  41eb30:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41eb34:	f9400404 	ldr	x4, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3499
  41eb38:	b9418082 	ldr	w2, [x4, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3491
  41eb3c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3499
  41eb40:	6b01005f 	cmp	w2, w1
  41eb44:	54ff5ac1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3502
  41eb48:	f85e0001 	ldur	x1, [x0, #-32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3503
  41eb4c:	b4ff5a81 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3504 (discriminator 2)
  41eb50:	79401302 	ldrh	w2, [x24, #8]
  41eb54:	f8627822 	ldr	x2, [x1, x2, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3505 (discriminator 2)
  41eb58:	b4ff5a22 	cbz	x2, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41eb5c:	f9400041 	ldr	x1, [x2]
  41eb60:	91000421 	add	x1, x1, #0x1
  41eb64:	f9000041 	str	x1, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3509
  41eb68:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3508
  41eb6c:	f81f8382 	stur	x2, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3509
  41eb70:	d1000421 	sub	x1, x1, #0x1
  41eb74:	f9000001 	str	x1, [x0]
  41eb78:	b5000061 	cbnz	x1, 41eb84 <_PyEval_EvalFrameDefault+0x1c74>
  41eb7c:	f9401881 	ldr	x1, [x4, #48]
  41eb80:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3511 (discriminator 3)
  41eb84:	79401700 	ldrh	w0, [x24, #10]
  41eb88:	3943a3e2 	ldrb	w2, [sp, #232]
  41eb8c:	53087c19 	lsr	w25, w0, #8
  41eb90:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3510 (discriminator 3)
  41eb94:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3511 (discriminator 3)
  41eb98:	2a020000 	orr	w0, w0, w2
  41eb9c:	92401c03 	and	x3, x0, #0xff
  41eba0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41eba4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3563
  41eba8:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3569
  41ebac:	b9400701 	ldr	w1, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3561
  41ebb0:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41ebb4:	f9400404 	ldr	x4, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3569
  41ebb8:	b9418082 	ldr	w2, [x4, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3561
  41ebbc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3569
  41ebc0:	6b01005f 	cmp	w2, w1
  41ebc4:	54ff56c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3570 (discriminator 2)
  41ebc8:	79401301 	ldrh	w1, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3571 (discriminator 2)
  41ebcc:	f8616802 	ldr	x2, [x0, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3572 (discriminator 2)
  41ebd0:	b4ff5662 	cbz	x2, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41ebd4:	f9400041 	ldr	x1, [x2]
  41ebd8:	91000421 	add	x1, x1, #0x1
  41ebdc:	f9000041 	str	x1, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3576
  41ebe0:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3575
  41ebe4:	f81f8382 	stur	x2, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3576
  41ebe8:	d1000421 	sub	x1, x1, #0x1
  41ebec:	f9000001 	str	x1, [x0]
  41ebf0:	b5000061 	cbnz	x1, 41ebfc <_PyEval_EvalFrameDefault+0x1cec>
  41ebf4:	f9401881 	ldr	x1, [x4, #48]
  41ebf8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3578 (discriminator 3)
  41ebfc:	79401700 	ldrh	w0, [x24, #10]
  41ec00:	3943a3e2 	ldrb	w2, [sp, #232]
  41ec04:	53087c19 	lsr	w25, w0, #8
  41ec08:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3577 (discriminator 3)
  41ec0c:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3578 (discriminator 3)
  41ec10:	2a020000 	orr	w0, w0, w2
  41ec14:	92401c03 	and	x3, x0, #0xff
  41ec18:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41ec1c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3584
  41ec20:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3581
  41ec24:	f9001e98 	str	x24, [x20, #56]
  41ec28:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3584
  41ec2c:	71003c1f 	cmp	w0, #0xf
  41ec30:	54000c08 	b.hi	41edb0 <_PyEval_EvalFrameDefault+0x1ea0>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3586
  41ec34:	f9403fe1 	ldr	x1, [sp, #120]
  41ec38:	8b39cc21 	add	x1, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3588
  41ec3c:	f85f8380 	ldur	x0, [x28, #-8]
  41ec40:	f9400c22 	ldr	x2, [x1, #24]
  41ec44:	aa1803e1 	mov	x1, x24
  41ec48:	9406a69e 	bl	5c86c0 <_Py_Specialize_StoreAttr>
  41ec4c:	37fbaa60 	tbnz	w0, #31, 426198 <_PyEval_EvalFrameDefault+0x9288>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3592
  41ec50:	39400301 	ldrb	w1, [x24]
  41ec54:	3943a3e3 	ldrb	w3, [sp, #232]
  41ec58:	910442e0 	add	x0, x23, #0x110
  41ec5c:	2a010063 	orr	w3, w3, w1
  41ec60:	93407c63 	sxtw	x3, w3
  41ec64:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41ec68:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3528
  41ec6c:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3534
  41ec70:	b9400701 	ldr	w1, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3526
  41ec74:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41ec78:	f9400408 	ldr	x8, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3534
  41ec7c:	b9418102 	ldr	w2, [x8, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3526
  41ec80:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3534
  41ec84:	6b01005f 	cmp	w2, w1
  41ec88:	54ff50a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3536
  41ec8c:	f85e8001 	ldur	x1, [x0, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3537
  41ec90:	b4ff5061 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3541 (discriminator 2)
  41ec94:	f9401021 	ldr	x1, [x1, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3539 (discriminator 2)
  41ec98:	f9403fe4 	ldr	x4, [sp, #120]
  41ec9c:	8b39cc84 	add	x4, x4, w25, sxtw #3
  41eca0:	f9400c8a 	ldr	x10, [x4, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3540 (discriminator 2)
  41eca4:	79401302 	ldrh	w2, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3541 (discriminator 2)
  41eca8:	f9400c24 	ldr	x4, [x1, #24]
  41ecac:	eb22209f 	cmp	x4, w2, uxth
  41ecb0:	54ff4f69 	b.ls	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.plast
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3543 (discriminator 2)
  41ecb4:	3940242b 	ldrb	w11, [x1, #9]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3542 (discriminator 2)
  41ecb8:	39402829 	ldrb	w9, [x1, #10]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3543 (discriminator 2)
  41ecbc:	d2800024 	mov	x4, #0x1                   	// #1
  41ecc0:	91008021 	add	x1, x1, #0x20
  41ecc4:	9acb2084 	lsl	x4, x4, x11
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3542 (discriminator 2)
  41ecc8:	3403a409 	cbz	w9, 426148 <_PyEval_EvalFrameDefault+0x9238>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3543
  41eccc:	8b225082 	add	x2, x4, w2, uxtw #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3544
  41ecd0:	f8626824 	ldr	x4, [x1, x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3543
  41ecd4:	8b020021 	add	x1, x1, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3544
  41ecd8:	eb0a009f 	cmp	x4, x10
  41ecdc:	54ff4e01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3545 (discriminator 2)
  41ece0:	f9400421 	ldr	x1, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3552
  41ece4:	b4ff4dc1 	cbz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41ece8:	f9400022 	ldr	x2, [x1]
  41ecec:	91000442 	add	x2, x2, #0x1
  41ecf0:	f9000022 	str	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3556
  41ecf4:	f9400002 	ldr	x2, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3555
  41ecf8:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3556
  41ecfc:	d1000441 	sub	x1, x2, #0x1
  41ed00:	f9000001 	str	x1, [x0]
  41ed04:	b5000061 	cbnz	x1, 41ed10 <_PyEval_EvalFrameDefault+0x1e00>
  41ed08:	f9401901 	ldr	x1, [x8, #48]
  41ed0c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3558 (discriminator 3)
  41ed10:	79401700 	ldrh	w0, [x24, #10]
  41ed14:	3943a3e2 	ldrb	w2, [sp, #232]
  41ed18:	53087c19 	lsr	w25, w0, #8
  41ed1c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3557 (discriminator 3)
  41ed20:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3558 (discriminator 3)
  41ed24:	2a020000 	orr	w0, w0, w2
  41ed28:	92401c03 	and	x3, x0, #0xff
  41ed2c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41ed30:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3457
  41ed34:	91000b13 	add	x19, x24, #0x2
  41ed38:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3460
  41ed3c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3459
  41ed40:	f9403fe0 	ldr	x0, [sp, #120]
  41ed44:	8b39cc05 	add	x5, x0, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3461
  41ed48:	f9400ca1 	ldr	x1, [x5, #24]
  41ed4c:	aa1603e0 	mov	x0, x22
  41ed50:	9402d1fc 	bl	4d3540 <PyObject_GetAttr>
  41ed54:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3462
  41ed58:	b4039a60 	cbz	x0, 4260a4 <_PyEval_EvalFrameDefault+0x9194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3465
  41ed5c:	f94002c0 	ldr	x0, [x22]
  41ed60:	d1000400 	sub	x0, x0, #0x1
  41ed64:	f90002c0 	str	x0, [x22]
  41ed68:	b50000a0 	cbnz	x0, 41ed7c <_PyEval_EvalFrameDefault+0x1e6c>
  41ed6c:	f94006c1 	ldr	x1, [x22, #8]
  41ed70:	aa1603e0 	mov	x0, x22
  41ed74:	f9401821 	ldr	x1, [x1, #48]
  41ed78:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3468 (discriminator 3)
  41ed7c:	79401260 	ldrh	w0, [x19, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3466 (discriminator 3)
  41ed80:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3468 (discriminator 3)
  41ed84:	53087c19 	lsr	w25, w0, #8
  41ed88:	910442e1 	add	x1, x23, #0x110
  41ed8c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3467 (discriminator 3)
  41ed90:	91002278 	add	x24, x19, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3468 (discriminator 3)
  41ed94:	2a020000 	orr	w0, w0, w2
  41ed98:	92401c03 	and	x3, x0, #0xff
  41ed9c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41eda0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3724
  41eda4:	51004000 	sub	w0, w0, #0x10
  41eda8:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3725
  41edac:	17fffdaa 	b	41e454 <_PyEval_EvalFrameDefault+0x1544>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3596
  41edb0:	51004000 	sub	w0, w0, #0x10
  41edb4:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3597
  41edb8:	17fffa90 	b	41d7f8 <_PyEval_EvalFrameDefault+0x8e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3486
  41edbc:	51004000 	sub	w0, w0, #0x10
  41edc0:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3487
  41edc4:	17ffffde 	b	41ed3c <_PyEval_EvalFrameDefault+0x1e2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3776
  41edc8:	a97f0b80 	ldp	x0, x2, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3778
  41edcc:	f9400404 	ldr	x4, [x0, #8]
  41edd0:	f0001c01 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3775
  41edd4:	79400b1b 	ldrh	w27, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3778
  41edd8:	91078021 	add	x1, x1, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3771
  41eddc:	f9001e98 	str	x24, [x20, #56]
  41ede0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3778
  41ede4:	eb01009f 	cmp	x4, x1
  41ede8:	54ff45a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3779 (discriminator 2)
  41edec:	f9400441 	ldr	x1, [x2, #8]
  41edf0:	eb04003f 	cmp	x1, x4
  41edf4:	54ff4541 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41edf8:	f9400809 	ldr	x9, [x0, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3780
  41edfc:	91000521 	add	x1, x9, #0x1
  41ee00:	f100083f 	cmp	x1, #0x2
  41ee04:	54ff44c8 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41ee08:	f9400848 	ldr	x8, [x2, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3781
  41ee0c:	91000501 	add	x1, x8, #0x1
  41ee10:	f100083f 	cmp	x1, #0x2
  41ee14:	54ff4448 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3785
  41ee18:	b9401843 	ldr	w3, [x2, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3784
  41ee1c:	b9401804 	ldr	w4, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3789
  41ee20:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3787
  41ee24:	91001b16 	add	x22, x24, #0x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3790
  41ee28:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3788
  41ee2c:	79400f19 	ldrh	w25, [x24, #6]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3785
  41ee30:	9b087c63 	mul	x3, x3, x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3784
  41ee34:	9b097c84 	mul	x4, x4, x9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3790
  41ee38:	d1000421 	sub	x1, x1, #0x1
  41ee3c:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3786
  41ee40:	eb03009f 	cmp	x4, x3
  41ee44:	1a9fd7e3 	cset	w3, gt
  41ee48:	1a9fa7fa 	cset	w26, lt	// lt = tstop
  41ee4c:	11000473 	add	w19, w3, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3790
  41ee50:	b4039321 	cbz	x1, 4260b4 <_PyEval_EvalFrameDefault+0x91a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3791 (discriminator 3)
  41ee54:	f9400040 	ldr	x0, [x2]
  41ee58:	d1000400 	sub	x0, x0, #0x1
  41ee5c:	f9000040 	str	x0, [x2]
  41ee60:	b4039420 	cbz	x0, 4260e4 <_PyEval_EvalFrameDefault+0x91d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3796 (discriminator 3)
  41ee64:	4b1a0273 	sub	w19, w19, w26
  41ee68:	52800120 	mov	w0, #0x9                   	// #9
  41ee6c:	1ad32000 	lsl	w0, w0, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3798 (discriminator 3)
  41ee70:	91002313 	add	x19, x24, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3797 (discriminator 3)
  41ee74:	6a1b0001 	ands	w1, w0, w27
  41ee78:	540000c0 	b.eq	41ee90 <_PyEval_EvalFrameDefault+0x1f80>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3788
  41ee7c:	53087f20 	lsr	w0, w25, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3800
  41ee80:	71001c3f 	cmp	w1, #0x7
  41ee84:	5403920c 	b.gt	4260c4 <_PyEval_EvalFrameDefault+0x91b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3809
  41ee88:	11000400 	add	w0, w0, #0x1
  41ee8c:	8b20c6d3 	add	x19, x22, w0, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3811 (discriminator 4)
  41ee90:	79400260 	ldrh	w0, [x19]
  41ee94:	3943a3e2 	ldrb	w2, [sp, #232]
  41ee98:	53087c19 	lsr	w25, w0, #8
  41ee9c:	910442e1 	add	x1, x23, #0x110
  41eea0:	aa1303f8 	mov	x24, x19
  41eea4:	2a020000 	orr	w0, w0, w2
  41eea8:	92401c03 	and	x3, x0, #0xff
  41eeac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41eeb0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3818
  41eeb4:	79400b01 	ldrh	w1, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3819
  41eeb8:	a97f6f82 	ldp	x2, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3821
  41eebc:	f9400444 	ldr	x4, [x2, #8]
  41eec0:	90001c60 	adrp	x0, 7aa000 <EncodingMapType+0x28>
  41eec4:	9105c000 	add	x0, x0, #0x170
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3814
  41eec8:	f9001e98 	str	x24, [x20, #56]
  41eecc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3818
  41eed0:	b90083e1 	str	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3821
  41eed4:	eb00009f 	cmp	x4, x0
  41eed8:	54ff3e21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3822 (discriminator 2)
  41eedc:	f9400760 	ldr	x0, [x27, #8]
  41eee0:	eb04001f 	cmp	x0, x4
  41eee4:	54ff3dc1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3824 (discriminator 2)
  41eee8:	aa0203e0 	mov	x0, x2
  41eeec:	aa1b03e1 	mov	x1, x27
  41eef0:	f9005fe2 	str	x2, [sp, #184]
  41eef4:	940418f7 	bl	5252d0 <_PyUnicode_Equal>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3825 (discriminator 2)
  41eef8:	f9405fe2 	ldr	x2, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3824 (discriminator 2)
  41eefc:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3825 (discriminator 2)
  41ef00:	37fb8180 	tbnz	w0, #31, 425f30 <_PyEval_EvalFrameDefault+0x9020>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3836
  41ef04:	f9400040 	ldr	x0, [x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3830
  41ef08:	79400f13 	ldrh	w19, [x24, #6]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3835
  41ef0c:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3829
  41ef10:	91001b1a 	add	x26, x24, #0x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3836
  41ef14:	d1000400 	sub	x0, x0, #0x1
  41ef18:	f9000040 	str	x0, [x2]
  41ef1c:	b4038040 	cbz	x0, 425f24 <_PyEval_EvalFrameDefault+0x9014>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3837 (discriminator 3)
  41ef20:	f9400360 	ldr	x0, [x27]
  41ef24:	d1000400 	sub	x0, x0, #0x1
  41ef28:	f9000360 	str	x0, [x27]
  41ef2c:	b4037e60 	cbz	x0, 425ef8 <_PyEval_EvalFrameDefault+0x8fe8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3840 (discriminator 3)
  41ef30:	52800041 	mov	w1, #0x2                   	// #2
  41ef34:	52800120 	mov	w0, #0x9                   	// #9
  41ef38:	4b160021 	sub	w1, w1, w22
  41ef3c:	1ac12000 	lsl	w0, w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3841 (discriminator 3)
  41ef40:	b94083e1 	ldr	w1, [sp, #128]
  41ef44:	6a010000 	ands	w0, w0, w1
  41ef48:	54037cc1 	b.ne	425ee0 <_PyEval_EvalFrameDefault+0x8fd0>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3842
  41ef4c:	91002313 	add	x19, x24, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3855 (discriminator 5)
  41ef50:	79400260 	ldrh	w0, [x19]
  41ef54:	3943a3e2 	ldrb	w2, [sp, #232]
  41ef58:	53087c19 	lsr	w25, w0, #8
  41ef5c:	910442e1 	add	x1, x23, #0x110
  41ef60:	aa1303f8 	mov	x24, x19
  41ef64:	2a020000 	orr	w0, w0, w2
  41ef68:	92401c03 	and	x3, x0, #0xff
  41ef6c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41ef70:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3733
  41ef74:	79400b04 	ldrh	w4, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3734
  41ef78:	a97f0780 	ldp	x0, x1, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3736
  41ef7c:	90001c02 	adrp	x2, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3729
  41ef80:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3736
  41ef84:	91370042 	add	x2, x2, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3729
  41ef88:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3733
  41ef8c:	b90083e4 	str	w4, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3736
  41ef90:	f9400404 	ldr	x4, [x0, #8]
  41ef94:	eb02009f 	cmp	x4, x2
  41ef98:	54ff3821 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3737 (discriminator 2)
  41ef9c:	f9400422 	ldr	x2, [x1, #8]
  41efa0:	eb04005f 	cmp	x2, x4
  41efa4:	54ff37c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3738 (discriminator 2)
  41efa8:	fd400801 	ldr	d1, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3739 (discriminator 2)
  41efac:	fd400820 	ldr	d0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3740 (discriminator 2)
  41efb0:	1e602030 	fcmpe	d1, d0
  41efb4:	1a9fd7e2 	cset	w2, gt
  41efb8:	1a9f57fb 	cset	w27, mi	// mi = first
  41efbc:	1100045a 	add	w26, w2, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3742 (discriminator 2)
  41efc0:	1e602020 	fcmp	d1, d0
  41efc4:	54ff36c6 	b.vs	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3747 (discriminator 2)
  41efc8:	f9400002 	ldr	x2, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3745 (discriminator 2)
  41efcc:	79400f13 	ldrh	w19, [x24, #6]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3746 (discriminator 2)
  41efd0:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3744 (discriminator 2)
  41efd4:	91001b16 	add	x22, x24, #0x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3747 (discriminator 2)
  41efd8:	d1000442 	sub	x2, x2, #0x1
  41efdc:	f9000002 	str	x2, [x0]
  41efe0:	b4032462 	cbz	x2, 42546c <_PyEval_EvalFrameDefault+0x855c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3748 (discriminator 3)
  41efe4:	f9400020 	ldr	x0, [x1]
  41efe8:	d1000400 	sub	x0, x0, #0x1
  41efec:	f9000020 	str	x0, [x1]
  41eff0:	b4032380 	cbz	x0, 425460 <_PyEval_EvalFrameDefault+0x8550>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3754 (discriminator 3)
  41eff4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3753 (discriminator 3)
  41eff8:	4b1b035a 	sub	w26, w26, w27
  41effc:	52800120 	mov	w0, #0x9                   	// #9
  41f000:	1ada2000 	lsl	w0, w0, w26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3754 (discriminator 3)
  41f004:	6a010000 	ands	w0, w0, w1
  41f008:	54032041 	b.ne	425410 <_PyEval_EvalFrameDefault+0x8500>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3755
  41f00c:	91002313 	add	x19, x24, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3768 (discriminator 3)
  41f010:	79400260 	ldrh	w0, [x19]
  41f014:	3943a3e2 	ldrb	w2, [sp, #232]
  41f018:	53087c19 	lsr	w25, w0, #8
  41f01c:	910442e1 	add	x1, x23, #0x110
  41f020:	aa1303f8 	mov	x24, x19
  41f024:	2a020000 	orr	w0, w0, w2
  41f028:	92401c03 	and	x3, x0, #0xff
  41f02c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f030:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3943
  41f034:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3942
  41f038:	f9403fe2 	ldr	x2, [sp, #120]
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7436
  41f03c:	d0002381 	adrp	x1, 891000 <_PyRuntime+0x6868>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3942
  41f040:	8b39cc45 	add	x5, x2, w25, sxtw #3
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7436
  41f044:	f9400a80 	ldr	x0, [x20, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3942
  41f048:	f9400cbb 	ldr	x27, [x5, #24]
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7436
  41f04c:	91014021 	add	x1, x1, #0x50
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3941
  41f050:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3944
  41f054:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3941
  41f058:	f9001e98 	str	x24, [x20, #56]
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7436
  41f05c:	94010245 	bl	45f970 <PyObject_GetItem>
  41f060:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7437
  41f064:	b4030160 	cbz	x0, 425090 <_PyEval_EvalFrameDefault+0x8180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7445
  41f068:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7443
  41f06c:	f9400e99 	ldr	x25, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7445
  41f070:	f942c421 	ldr	x1, [x1, #1416]
  41f074:	eb01001f 	cmp	x0, x1
  41f078:	5402f6e0 	b.eq	424f54 <_PyEval_EvalFrameDefault+0x8044>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7462
  41f07c:	d0001c21 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7460
  41f080:	f90093fb 	str	x27, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7461
  41f084:	f9400684 	ldr	x4, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7462
  41f088:	f100033f 	cmp	x25, #0x0
  41f08c:	910c4021 	add	x1, x1, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7465
  41f090:	d28000a2 	mov	x2, #0x5                   	// #5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7462
  41f094:	9a990039 	csel	x25, x1, x25, eq	// eq = none
  41f098:	a912e7e4 	stp	x4, x25, [sp, #296]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7465
  41f09c:	910483e1 	add	x1, sp, #0x120
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7464
  41f0a0:	a913ebf6 	stp	x22, x26, [sp, #312]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7465
  41f0a4:	940172bf 	bl	47bba0 <_PyObject_FastCall>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f0a8:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7465
  41f0ac:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f0b0:	d1000420 	sub	x0, x1, #0x1
  41f0b4:	f9000300 	str	x0, [x24]
  41f0b8:	b50000a0 	cbnz	x0, 41f0cc <_PyEval_EvalFrameDefault+0x21bc>
  41f0bc:	f9400701 	ldr	x1, [x24, #8]
  41f0c0:	aa1803e0 	mov	x0, x24
  41f0c4:	f9401821 	ldr	x1, [x1, #48]
  41f0c8:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3947
  41f0cc:	f9400340 	ldr	x0, [x26]
  41f0d0:	d1000400 	sub	x0, x0, #0x1
  41f0d4:	f9000340 	str	x0, [x26]
  41f0d8:	b50000a0 	cbnz	x0, 41f0ec <_PyEval_EvalFrameDefault+0x21dc>
  41f0dc:	f9400741 	ldr	x1, [x26, #8]
  41f0e0:	aa1a03e0 	mov	x0, x26
  41f0e4:	f9401821 	ldr	x1, [x1, #48]
  41f0e8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3948 (discriminator 3)
  41f0ec:	f94002c0 	ldr	x0, [x22]
  41f0f0:	d1000400 	sub	x0, x0, #0x1
  41f0f4:	f90002c0 	str	x0, [x22]
  41f0f8:	b50000a0 	cbnz	x0, 41f10c <_PyEval_EvalFrameDefault+0x21fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3948
  41f0fc:	f94006c1 	ldr	x1, [x22, #8]
  41f100:	aa1603e0 	mov	x0, x22
  41f104:	f9401821 	ldr	x1, [x1, #48]
  41f108:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3949 (discriminator 3)
  41f10c:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3950 (discriminator 3)
  41f110:	b4031f9b 	cbz	x27, 425500 <_PyEval_EvalFrameDefault+0x85f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3952
  41f114:	79400260 	ldrh	w0, [x19]
  41f118:	3943a3e2 	ldrb	w2, [sp, #232]
  41f11c:	53087c19 	lsr	w25, w0, #8
  41f120:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3941
  41f124:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3952
  41f128:	2a020000 	orr	w0, w0, w2
  41f12c:	92401c03 	and	x3, x0, #0xff
  41f130:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f134:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3980
  41f138:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3979
  41f13c:	f9403fe0 	ldr	x0, [sp, #120]
  41f140:	8b39cc05 	add	x5, x0, w25, sxtw #3
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7476
  41f144:	910483e2 	add	x2, sp, #0x120
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3979
  41f148:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3978
  41f14c:	f9001e98 	str	x24, [x20, #56]
  41f150:	91000b13 	add	x19, x24, #0x2
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7476
  41f154:	aa1a03e0 	mov	x0, x26
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3979
  41f158:	f90043e1 	str	x1, [sp, #128]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7476
  41f15c:	9402d46d 	bl	4d4310 <_PyObject_LookupAttr>
  41f160:	35000660 	cbnz	w0, 41f22c <_PyEval_EvalFrameDefault+0x231c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7482
  41f164:	d0002381 	adrp	x1, 891000 <_PyRuntime+0x6868>
  41f168:	aa1a03e0 	mov	x0, x26
  41f16c:	911ec021 	add	x1, x1, #0x7b0
  41f170:	9402d0f4 	bl	4d3540 <PyObject_GetAttr>
  41f174:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7483
  41f178:	b402f1e0 	cbz	x0, 424fb4 <_PyEval_EvalFrameDefault+0x80a4>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41f17c:	f9400402 	ldr	x2, [x0, #8]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  41f180:	f9405441 	ldr	x1, [x2, #168]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7486
  41f184:	36e31d81 	tbz	w1, #28, 425534 <_PyEval_EvalFrameDefault+0x8624>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7490
  41f188:	d0001280 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
  41f18c:	f94043e2 	ldr	x2, [sp, #128]
  41f190:	aa1b03e1 	mov	x1, x27
  41f194:	913a6000 	add	x0, x0, #0xe98
  41f198:	9404423a 	bl	52fa80 <PyUnicode_FromFormat>
  41f19c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7491
  41f1a0:	b4031b80 	cbz	x0, 425510 <_PyEval_EvalFrameDefault+0x8600>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7495
  41f1a4:	940621eb 	bl	5a7950 <PyImport_GetModule>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7496
  41f1a8:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7495
  41f1ac:	f90093e0 	str	x0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7496
  41f1b0:	d1000421 	sub	x1, x1, #0x1
  41f1b4:	f90002c1 	str	x1, [x22]
  41f1b8:	b50000c1 	cbnz	x1, 41f1d0 <_PyEval_EvalFrameDefault+0x22c0>
  41f1bc:	f94006c1 	ldr	x1, [x22, #8]
  41f1c0:	aa1603e0 	mov	x0, x22
  41f1c4:	f9401821 	ldr	x1, [x1, #48]
  41f1c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7497
  41f1cc:	f94093e0 	ldr	x0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7497 (discriminator 3)
  41f1d0:	b4032360 	cbz	x0, 42563c <_PyEval_EvalFrameDefault+0x872c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7500
  41f1d4:	f9400361 	ldr	x1, [x27]
  41f1d8:	d1000421 	sub	x1, x1, #0x1
  41f1dc:	f9000361 	str	x1, [x27]
  41f1e0:	b40001e1 	cbz	x1, 41f21c <_PyEval_EvalFrameDefault+0x230c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983 (discriminator 3)
  41f1e4:	aa1c03f6 	mov	x22, x28
  41f1e8:	f80086c0 	str	x0, [x22], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3984 (discriminator 3)
  41f1ec:	14000014 	b	41f23c <_PyEval_EvalFrameDefault+0x232c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3990
  41f1f0:	8b39c702 	add	x2, x24, w25, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3991
  41f1f4:	3943a3e3 	ldrb	w3, [sp, #232]
  41f1f8:	79400440 	ldrh	w0, [x2, #2]
  41f1fc:	53087c19 	lsr	w25, w0, #8
  41f200:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3989
  41f204:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3990
  41f208:	91000858 	add	x24, x2, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3991
  41f20c:	2a030000 	orr	w0, w0, w3
  41f210:	92401c03 	and	x3, x0, #0xff
  41f214:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f218:	d61f0020 	br	x1
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7500
  41f21c:	f9400761 	ldr	x1, [x27, #8]
  41f220:	aa1b03e0 	mov	x0, x27
  41f224:	f9401821 	ldr	x1, [x1, #48]
  41f228:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7501
  41f22c:	f94093e0 	ldr	x0, [sp, #288]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  41f230:	aa1c03f6 	mov	x22, x28
  41f234:	f80086c0 	str	x0, [x22], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3984
  41f238:	b4032120 	cbz	x0, 42565c <_PyEval_EvalFrameDefault+0x874c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3986
  41f23c:	79400260 	ldrh	w0, [x19]
  41f240:	3943a3e2 	ldrb	w2, [sp, #232]
  41f244:	53087c19 	lsr	w25, w0, #8
  41f248:	910442e1 	add	x1, x23, #0x110
  41f24c:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3978
  41f250:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3986
  41f254:	2a020000 	orr	w0, w0, w2
  41f258:	92401c03 	and	x3, x0, #0xff
  41f25c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f260:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3886
  41f264:	f85f8399 	ldur	x25, [x28, #-8]
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7666
  41f268:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3885
  41f26c:	f9001e98 	str	x24, [x20, #56]
  41f270:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3886
  41f274:	d1002396 	sub	x22, x28, #0x8
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7666
  41f278:	aa1903e1 	mov	x1, x25
  41f27c:	94055409 	bl	5742a0 <check_except_type_valid>
  41f280:	37fb1180 	tbnz	w0, #31, 4254b0 <_PyEval_EvalFrameDefault+0x85a0>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  41f284:	f9400720 	ldr	x0, [x25, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  41f288:	f9405400 	ldr	x0, [x0, #168]
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7673
  41f28c:	36d30f80 	tbz	w0, #26, 42547c <_PyEval_EvalFrameDefault+0x856c>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41f290:	f9400b22 	ldr	x2, [x25, #16]
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7675
  41f294:	f100005f 	cmp	x2, #0x0
  41f298:	54000c8d 	b.le	41f428 <_PyEval_EvalFrameDefault+0x2518>
  41f29c:	d0001ba1 	adrp	x1, 795000 <property_methods+0x68>
  41f2a0:	d280001b 	mov	x27, #0x0                   	// #0
  41f2a4:	91006338 	add	x24, x25, #0x18
  41f2a8:	9131203a 	add	x26, x1, #0xc48
  41f2ac:	14000006 	b	41f2c4 <_PyEval_EvalFrameDefault+0x23b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7681
  41f2b0:	f94043e2 	ldr	x2, [sp, #128]
  41f2b4:	54030f21 	b.ne	425498 <_PyEval_EvalFrameDefault+0x8588>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7675 (discriminator 2)
  41f2b8:	9100077b 	add	x27, x27, #0x1
  41f2bc:	eb1b005f 	cmp	x2, x27
  41f2c0:	54000b40 	b.eq	41f428 <_PyEval_EvalFrameDefault+0x2518>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7677
  41f2c4:	f87b7b00 	ldr	x0, [x24, x27, lsl #3]
  41f2c8:	f9400341 	ldr	x1, [x26]
  41f2cc:	f90043e2 	str	x2, [sp, #128]
  41f2d0:	940107b4 	bl	4611a0 <PyObject_IsSubclass>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7678
  41f2d4:	7100001f 	cmp	w0, #0x0
  41f2d8:	54fffeca 	b.ge	41f2b0 <_PyEval_EvalFrameDefault+0x23a0>  // b.tcont
  41f2dc:	14001875 	b	4254b0 <_PyEval_EvalFrameDefault+0x85a0>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3956
  41f2e0:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3958
  41f2e4:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3955
  41f2e8:	f9001e98 	str	x24, [x20, #56]
  41f2ec:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3956
  41f2f0:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3958
  41f2f4:	940206c7 	bl	4a0e10 <_PyFrame_FastToLocalsWithError>
  41f2f8:	37fb07e0 	tbnz	w0, #31, 4253f4 <_PyEval_EvalFrameDefault+0x84e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3963
  41f2fc:	f9400e81 	ldr	x1, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3964
  41f300:	b4027aa1 	cbz	x1, 424254 <_PyEval_EvalFrameDefault+0x7344>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3970
  41f304:	aa1b03e2 	mov	x2, x27
  41f308:	aa1503e0 	mov	x0, x21
  41f30c:	940559ad 	bl	5759c0 <import_all_from>
  41f310:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3971
  41f314:	52800001 	mov	w1, #0x0                   	// #0
  41f318:	aa1403e0 	mov	x0, x20
  41f31c:	940207a1 	bl	4a11a0 <_PyFrame_LocalsToFast>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3972
  41f320:	f9400360 	ldr	x0, [x27]
  41f324:	d1000400 	sub	x0, x0, #0x1
  41f328:	f9000360 	str	x0, [x27]
  41f32c:	b50000a0 	cbnz	x0, 41f340 <_PyEval_EvalFrameDefault+0x2430>
  41f330:	f9400761 	ldr	x1, [x27, #8]
  41f334:	aa1b03e0 	mov	x0, x27
  41f338:	f9401821 	ldr	x1, [x1, #48]
  41f33c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3973 (discriminator 3)
  41f340:	35035cba 	cbnz	w26, 425ed4 <_PyEval_EvalFrameDefault+0x8fc4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3975
  41f344:	79400260 	ldrh	w0, [x19]
  41f348:	3943a3e2 	ldrb	w2, [sp, #232]
  41f34c:	53087c19 	lsr	w25, w0, #8
  41f350:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3956
  41f354:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3955
  41f358:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3975
  41f35c:	2a020000 	orr	w0, w0, w2
  41f360:	92401c03 	and	x3, x0, #0xff
  41f364:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f368:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3871
  41f36c:	d100239a 	sub	x26, x28, #0x8
  41f370:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3870
  41f374:	91000b13 	add	x19, x24, #0x2
  41f378:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3872
  41f37c:	f85f8358 	ldur	x24, [x26, #-8]
  41f380:	d1004396 	sub	x22, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3873
  41f384:	aa1b03e0 	mov	x0, x27
  41f388:	aa1803e1 	mov	x1, x24
  41f38c:	94010afd 	bl	461f80 <PySequence_Contains>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3874
  41f390:	f9400303 	ldr	x3, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3873
  41f394:	2a0003fc 	mov	w28, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3874
  41f398:	d1000460 	sub	x0, x3, #0x1
  41f39c:	f9000300 	str	x0, [x24]
  41f3a0:	b50000a0 	cbnz	x0, 41f3b4 <_PyEval_EvalFrameDefault+0x24a4>
  41f3a4:	f9400703 	ldr	x3, [x24, #8]
  41f3a8:	aa1803e0 	mov	x0, x24
  41f3ac:	f9401861 	ldr	x1, [x3, #48]
  41f3b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3875 (discriminator 3)
  41f3b4:	f9400360 	ldr	x0, [x27]
  41f3b8:	d1000400 	sub	x0, x0, #0x1
  41f3bc:	f9000360 	str	x0, [x27]
  41f3c0:	b50000a0 	cbnz	x0, 41f3d4 <_PyEval_EvalFrameDefault+0x24c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3875
  41f3c4:	f9400761 	ldr	x1, [x27, #8]
  41f3c8:	aa1b03e0 	mov	x0, x27
  41f3cc:	f9401821 	ldr	x1, [x1, #48]
  41f3d0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3876 (discriminator 3)
  41f3d4:	37fb07dc 	tbnz	w28, #31, 4254cc <_PyEval_EvalFrameDefault+0x85bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3879
  41f3d8:	b0001b82 	adrp	x2, 790000 <kill@GLIBC_2.17>
  41f3dc:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f3e0:	6b1c033f 	cmp	w25, w28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3882
  41f3e4:	79400261 	ldrh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3879
  41f3e8:	91388042 	add	x2, x2, #0xe20
  41f3ec:	91390000 	add	x0, x0, #0xe40
  41f3f0:	9a820000 	csel	x0, x0, x2, eq	// eq = none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f3f4:	f9400003 	ldr	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3882
  41f3f8:	53087c39 	lsr	w25, w1, #8
  41f3fc:	910442e2 	add	x2, x23, #0x110
  41f400:	aa1a03fc 	mov	x28, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3870
  41f404:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f408:	91000463 	add	x3, x3, #0x1
  41f40c:	f9000003 	str	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3881
  41f410:	f81f8340 	stur	x0, [x26, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3882
  41f414:	3943a3e0 	ldrb	w0, [sp, #232]
  41f418:	2a000021 	orr	w1, w1, w0
  41f41c:	92401c23 	and	x3, x1, #0xff
  41f420:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41f424:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3892
  41f428:	f85f039a 	ldur	x26, [x28, #-16]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6651
  41f42c:	d0001c3b 	adrp	x27, 7a5000 <PyModuleDef_Type+0x190>
  41f430:	910c4360 	add	x0, x27, #0x310
  41f434:	eb00035f 	cmp	x26, x0
  41f438:	54031280 	b.eq	425688 <_PyEval_EvalFrameDefault+0x8778>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6658
  41f43c:	aa1903e1 	mov	x1, x25
  41f440:	aa1a03e0 	mov	x0, x26
  41f444:	9405d22b 	bl	593cf0 <PyErr_GivenExceptionMatches>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6660
  41f448:	d0001ba1 	adrp	x1, 795000 <property_methods+0x68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6658
  41f44c:	34035920 	cbz	w0, 425f70 <_PyEval_EvalFrameDefault+0x9060>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41f450:	f9400740 	ldr	x0, [x26, #8]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6660
  41f454:	f9462421 	ldr	x1, [x1, #3144]
PyObject_TypeCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:263
  41f458:	eb00003f 	cmp	x1, x0
  41f45c:	54035800 	b.eq	425f5c <_PyEval_EvalFrameDefault+0x904c>  // b.none
  41f460:	9403342c 	bl	4ec510 <PyType_IsSubtype>
  41f464:	350357c0 	cbnz	w0, 425f5c <_PyEval_EvalFrameDefault+0x904c>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6666 (discriminator 6)
  41f468:	aa1a03e1 	mov	x1, x26
  41f46c:	d2800020 	mov	x0, #0x1                   	// #1
  41f470:	940314b8 	bl	4e4750 <PyTuple_Pack>
  41f474:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6667 (discriminator 6)
  41f478:	b4035640 	cbz	x0, 425f40 <_PyEval_EvalFrameDefault+0x9030>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6670
  41f47c:	900012e0 	adrp	x0, 67b000 <_IO_stdin_used+0x25b40>
  41f480:	f90043e1 	str	x1, [sp, #128]
  41f484:	91178000 	add	x0, x0, #0x5e0
  41f488:	9401c2d2 	bl	48ffd0 <_PyExc_CreateExceptionGroup>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6671
  41f48c:	f94043e1 	ldr	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6670
  41f490:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6671
  41f494:	f9400024 	ldr	x4, [x1]
  41f498:	d1000480 	sub	x0, x4, #0x1
  41f49c:	f9000020 	str	x0, [x1]
  41f4a0:	b50000a0 	cbnz	x0, 41f4b4 <_PyEval_EvalFrameDefault+0x25a4>
  41f4a4:	f9400424 	ldr	x4, [x1, #8]
  41f4a8:	aa0103e0 	mov	x0, x1
  41f4ac:	f9401882 	ldr	x2, [x4, #48]
  41f4b0:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6672 (discriminator 3)
  41f4b4:	b40311f8 	cbz	x24, 4256f0 <_PyEval_EvalFrameDefault+0x87e0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f4b8:	f9418b60 	ldr	x0, [x27, #784]
  41f4bc:	91000400 	add	x0, x0, #0x1
  41f4c0:	f9018b60 	str	x0, [x27, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  41f4c4:	f9400320 	ldr	x0, [x25]
  41f4c8:	d1000400 	sub	x0, x0, #0x1
  41f4cc:	f9000320 	str	x0, [x25]
  41f4d0:	b4031060 	cbz	x0, 4256dc <_PyEval_EvalFrameDefault+0x87cc>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6677
  41f4d4:	d0001c20 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  41f4d8:	910c4016 	add	x22, x0, #0x310
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3906
  41f4dc:	d0001c20 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  41f4e0:	910c4000 	add	x0, x0, #0x310
  41f4e4:	eb00031f 	cmp	x24, x0
  41f4e8:	54030e20 	b.eq	4256ac <_PyEval_EvalFrameDefault+0x879c>  // b.none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41f4ec:	f9400303 	ldr	x3, [x24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3919 (discriminator 2)
  41f4f0:	a93f6396 	stp	x22, x24, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3920 (discriminator 2)
  41f4f4:	d2800000 	mov	x0, #0x0                   	// #0
  41f4f8:	aa1803e1 	mov	x1, x24
  41f4fc:	d2800002 	mov	x2, #0x0                   	// #0
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  41f500:	91000463 	add	x3, x3, #0x1
  41f504:	f9000303 	str	x3, [x24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3920 (discriminator 2)
  41f508:	9405d52a 	bl	5949b0 <PyErr_SetExcInfo>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3921 (discriminator 2)
  41f50c:	f9400340 	ldr	x0, [x26]
  41f510:	d1000400 	sub	x0, x0, #0x1
  41f514:	f9000340 	str	x0, [x26]
  41f518:	b50000a0 	cbnz	x0, 41f52c <_PyEval_EvalFrameDefault+0x261c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3921
  41f51c:	f9400741 	ldr	x1, [x26, #8]
  41f520:	aa1a03e0 	mov	x0, x26
  41f524:	f9401821 	ldr	x1, [x1, #48]
  41f528:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3923 (discriminator 3)
  41f52c:	79400260 	ldrh	w0, [x19]
  41f530:	3943a3e2 	ldrb	w2, [sp, #232]
  41f534:	53087c19 	lsr	w25, w0, #8
  41f538:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3885 (discriminator 3)
  41f53c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3923 (discriminator 3)
  41f540:	2a020000 	orr	w0, w0, w2
  41f544:	92401c03 	and	x3, x0, #0xff
  41f548:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f54c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3927
  41f550:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3930
  41f554:	aa1503e0 	mov	x0, x21
  41f558:	aa1b03e1 	mov	x1, x27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3926
  41f55c:	f9001e98 	str	x24, [x20, #56]
  41f560:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3927
  41f564:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3930
  41f568:	9405534e 	bl	5742a0 <check_except_type_valid>
  41f56c:	37fa6660 	tbnz	w0, #31, 424238 <_PyEval_EvalFrameDefault+0x7328>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3935
  41f570:	aa1b03e1 	mov	x1, x27
  41f574:	aa1a03e0 	mov	x0, x26
  41f578:	9405d1de 	bl	593cf0 <PyErr_GivenExceptionMatches>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3936
  41f57c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3935
  41f580:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3936
  41f584:	d1000420 	sub	x0, x1, #0x1
  41f588:	f9000360 	str	x0, [x27]
  41f58c:	b50000a0 	cbnz	x0, 41f5a0 <_PyEval_EvalFrameDefault+0x2690>
  41f590:	f9400761 	ldr	x1, [x27, #8]
  41f594:	aa1b03e0 	mov	x0, x27
  41f598:	f9401821 	ldr	x1, [x1, #48]
  41f59c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3937 (discriminator 3)
  41f5a0:	b0001b82 	adrp	x2, 790000 <kill@GLIBC_2.17>
  41f5a4:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f5a8:	710002df 	cmp	w22, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3938 (discriminator 3)
  41f5ac:	79400261 	ldrh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3937 (discriminator 3)
  41f5b0:	91388042 	add	x2, x2, #0xe20
  41f5b4:	91390000 	add	x0, x0, #0xe40
  41f5b8:	9a820000 	csel	x0, x0, x2, eq	// eq = none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 3)
  41f5bc:	f9400003 	ldr	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3938 (discriminator 3)
  41f5c0:	53087c39 	lsr	w25, w1, #8
  41f5c4:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3926 (discriminator 3)
  41f5c8:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 3)
  41f5cc:	91000463 	add	x3, x3, #0x1
  41f5d0:	f9000003 	str	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3937 (discriminator 3)
  41f5d4:	f81f8380 	stur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3938 (discriminator 3)
  41f5d8:	3943a3e0 	ldrb	w0, [sp, #232]
  41f5dc:	2a000021 	orr	w1, w1, w0
  41f5e0:	92401c23 	and	x3, x1, #0xff
  41f5e4:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41f5e8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3995
  41f5ec:	f9401280 	ldr	x0, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3994
  41f5f0:	91000b16 	add	x22, x24, #0x2
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:105
  41f5f4:	79c06801 	ldrsh	w1, [x0, #52]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3994
  41f5f8:	f9001e98 	str	x24, [x20, #56]
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:105
  41f5fc:	340000a1 	cbz	w1, 41f610 <_PyEval_EvalFrameDefault+0x2700>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:106
  41f600:	11000421 	add	w1, w1, #0x1
  41f604:	13003c21 	sxth	w1, w1
  41f608:	79006801 	strh	w1, [x0, #52]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:107
  41f60c:	3402da01 	cbz	w1, 42514c <_PyEval_EvalFrameDefault+0x823c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4206
  41f610:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4205
  41f614:	4b1903e0 	neg	w0, w25
  41f618:	937f7c00 	sbfiz	x0, x0, #1, #32
  41f61c:	8b0002d3 	add	x19, x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4206
  41f620:	91019021 	add	x1, x1, #0x64
  41f624:	b9400021 	ldr	w1, [x1]
  41f628:	35000161 	cbnz	w1, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4207 (discriminator 2)
  41f62c:	78606ac0 	ldrh	w0, [x22, x0]
  41f630:	3943a3e2 	ldrb	w2, [sp, #232]
  41f634:	53087c19 	lsr	w25, w0, #8
  41f638:	910442e1 	add	x1, x23, #0x110
  41f63c:	aa1303f8 	mov	x24, x19
  41f640:	2a020000 	orr	w0, w0, w2
  41f644:	92401c03 	and	x3, x0, #0xff
  41f648:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f64c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5285
  41f650:	f9003bff 	str	xzr, [sp, #112]
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1181
  41f654:	f000235a 	adrp	x26, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  41f658:	9123e340 	add	x0, x26, #0x8f8
  41f65c:	b9400000 	ldr	w0, [x0]
  41f660:	34000100 	cbz	w0, 41f680 <_PyEval_EvalFrameDefault+0x2770>
handle_signals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:661
  41f664:	f9400ab6 	ldr	x22, [x21, #16]
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  41f668:	9406d15e 	bl	5d3be0 <PyThread_get_thread_ident>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:20
  41f66c:	f0002343 	adrp	x3, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  41f670:	911e607b 	add	x27, x3, #0x798
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  41f674:	f9402b61 	ldr	x1, [x27, #80]
  41f678:	eb01001f 	cmp	x0, x1
  41f67c:	540002c0 	b.eq	41f6d4 <_PyEval_EvalFrameDefault+0x27c4>  // b.none
  41f680:	f9400ab8 	ldr	x24, [x21, #16]
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1189
  41f684:	9101e300 	add	x0, x24, #0x78
  41f688:	b9400000 	ldr	w0, [x0]
  41f68c:	34000080 	cbz	w0, 41f69c <_PyEval_EvalFrameDefault+0x278c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1190
  41f690:	aa1803e0 	mov	x0, x24
  41f694:	94055e03 	bl	576ea0 <make_pending_calls>
  41f698:	3502d520 	cbnz	w0, 42513c <_PyEval_EvalFrameDefault+0x822c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1196
  41f69c:	9101a300 	add	x0, x24, #0x68
  41f6a0:	b9400000 	ldr	w0, [x0]
  41f6a4:	350009e0 	cbnz	w0, 41f7e0 <_PyEval_EvalFrameDefault+0x28d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1213
  41f6a8:	f9404ab9 	ldr	x25, [x21, #144]
  41f6ac:	b502d6f9 	cbnz	x25, 425188 <_PyEval_EvalFrameDefault+0x8278>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1751
  41f6b0:	79400260 	ldrh	w0, [x19]
  41f6b4:	3943a3e2 	ldrb	w2, [sp, #232]
  41f6b8:	53087c19 	lsr	w25, w0, #8
  41f6bc:	910442e1 	add	x1, x23, #0x110
  41f6c0:	aa1303f8 	mov	x24, x19
  41f6c4:	2a020000 	orr	w0, w0, w2
  41f6c8:	92401c03 	and	x3, x0, #0xff
  41f6cc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f6d0:	d61f0020 	br	x1
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  41f6d4:	f9401b60 	ldr	x0, [x27, #48]
handle_signals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:665
  41f6d8:	f9400ab8 	ldr	x24, [x21, #16]
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  41f6dc:	eb0002df 	cmp	x22, x0
  41f6e0:	54fffd21 	b.ne	41f684 <_PyEval_EvalFrameDefault+0x2774>  // b.any
UNSIGNAL_PENDING_SIGNALS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:298 (discriminator 6)
  41f6e4:	f9401700 	ldr	x0, [x24, #40]
  41f6e8:	91058000 	add	x0, x0, #0x160
  41f6ec:	b900001f 	str	wzr, [x0]
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 6)
  41f6f0:	91019301 	add	x1, x24, #0x64
  41f6f4:	f90043e1 	str	x1, [sp, #128]
  41f6f8:	9101a301 	add	x1, x24, #0x68
  41f6fc:	b9400036 	ldr	w22, [x1]
  41f700:	b9400000 	ldr	w0, [x0]
  41f704:	3502d280 	cbnz	w0, 425154 <_PyEval_EvalFrameDefault+0x8244>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  41f708:	52800019 	mov	w25, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 6)
  41f70c:	9101e300 	add	x0, x24, #0x78
  41f710:	b9400004 	ldr	w4, [x0]
  41f714:	52800000 	mov	w0, #0x0                   	// #0
  41f718:	3502d2e4 	cbnz	w4, 425174 <_PyEval_EvalFrameDefault+0x8264>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 12)
  41f71c:	b9407f02 	ldr	w2, [x24, #124]
  41f720:	2a000321 	orr	w1, w25, w0
  41f724:	2a0202c0 	orr	w0, w22, w2
  41f728:	2a010000 	orr	w0, w0, w1
  41f72c:	f94043e1 	ldr	x1, [sp, #128]
  41f730:	b9000020 	str	w0, [x1]
handle_signals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:666 (discriminator 12)
  41f734:	aa1503e0 	mov	x0, x21
  41f738:	94077d12 	bl	5feb80 <_PyErr_CheckSignalsTstate>
  41f73c:	36fffa20 	tbz	w0, #31, 41f680 <_PyEval_EvalFrameDefault+0x2770>
  41f740:	f9400aa0 	ldr	x0, [x21, #16]
  41f744:	94055da7 	bl	576de0 <handle_signals.part.0.isra.0>
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1182
  41f748:	34fff9c0 	cbz	w0, 41f680 <_PyEval_EvalFrameDefault+0x2770>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  41f74c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  41f750:	aa1c03f6 	mov	x22, x28
  41f754:	91012297 	add	x23, x20, #0x48
  41f758:	17fff652 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4001
  41f75c:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4002
  41f760:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3999
  41f764:	f9001e98 	str	x24, [x20, #56]
  41f768:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4002
  41f76c:	91388000 	add	x0, x0, #0xe20
  41f770:	eb0002df 	cmp	x22, x0
  41f774:	5402ccc0 	b.eq	42510c <_PyEval_EvalFrameDefault+0x81fc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4006
  41f778:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f77c:	91390000 	add	x0, x0, #0xe40
  41f780:	eb0002df 	cmp	x22, x0
  41f784:	5402ca00 	b.eq	4250c4 <_PyEval_EvalFrameDefault+0x81b4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4012
  41f788:	aa1603e0 	mov	x0, x22
  41f78c:	9402d565 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4013
  41f790:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4012
  41f794:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4013
  41f798:	d1000420 	sub	x0, x1, #0x1
  41f79c:	f90002c0 	str	x0, [x22]
  41f7a0:	b50000a0 	cbnz	x0, 41f7b4 <_PyEval_EvalFrameDefault+0x28a4>
  41f7a4:	f94006c1 	ldr	x1, [x22, #8]
  41f7a8:	aa1603e0 	mov	x0, x22
  41f7ac:	f9401821 	ldr	x1, [x1, #48]
  41f7b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4014 (discriminator 3)
  41f7b4:	7100035f 	cmp	w26, #0x0
  41f7b8:	5402d28d 	b.le	425208 <_PyEval_EvalFrameDefault+0x82f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4022 (discriminator 8)
  41f7bc:	79400260 	ldrh	w0, [x19]
  41f7c0:	3943a3e2 	ldrb	w2, [sp, #232]
  41f7c4:	53087c19 	lsr	w25, w0, #8
  41f7c8:	910442e1 	add	x1, x23, #0x110
  41f7cc:	aa1303f8 	mov	x24, x19
  41f7d0:	2a020000 	orr	w0, w0, w2
  41f7d4:	92401c03 	and	x3, x0, #0xff
  41f7d8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f7dc:	d61f0020 	br	x1
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1198
  41f7e0:	f0002356 	adrp	x22, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  41f7e4:	d2800001 	mov	x1, #0x0                   	// #0
  41f7e8:	912782c0 	add	x0, x22, #0x9e0
  41f7ec:	9406837d 	bl	5c05e0 <_PyThreadState_Swap>
  41f7f0:	eb0002bf 	cmp	x21, x0
  41f7f4:	540373c1 	b.ne	42666c <_PyEval_EvalFrameDefault+0x975c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1201
  41f7f8:	91018301 	add	x1, x24, #0x60
  41f7fc:	9123e340 	add	x0, x26, #0x8f8
  41f800:	aa1503e2 	mov	x2, x21
  41f804:	94055e2b 	bl	5770b0 <drop_gil>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1205
  41f808:	aa1503e0 	mov	x0, x21
  41f80c:	94055eb1 	bl	5772d0 <take_gil>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1207
  41f810:	aa1503e1 	mov	x1, x21
  41f814:	912782c0 	add	x0, x22, #0x9e0
  41f818:	94068372 	bl	5c05e0 <_PyThreadState_Swap>
  41f81c:	b4fff460 	cbz	x0, 41f6a8 <_PyEval_EvalFrameDefault+0x2798>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1208
  41f820:	d0001281 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  41f824:	912442e0 	add	x0, x23, #0x910
  41f828:	91294021 	add	x1, x1, #0xa50
  41f82c:	94067951 	bl	5bdd70 <_Py_FatalErrorFunc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4027
  41f830:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4028
  41f834:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4025
  41f838:	f9001e98 	str	x24, [x20, #56]
  41f83c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4028
  41f840:	91388000 	add	x0, x0, #0xe20
  41f844:	eb0002df 	cmp	x22, x0
  41f848:	540352c0 	b.eq	4262a0 <_PyEval_EvalFrameDefault+0x9390>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4031
  41f84c:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f850:	91390000 	add	x0, x0, #0xe40
  41f854:	eb0002df 	cmp	x22, x0
  41f858:	540350c0 	b.eq	426270 <_PyEval_EvalFrameDefault+0x9360>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4036
  41f85c:	aa1603e0 	mov	x0, x22
  41f860:	9402d530 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4037
  41f864:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4036
  41f868:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4037
  41f86c:	d1000420 	sub	x0, x1, #0x1
  41f870:	f90002c0 	str	x0, [x22]
  41f874:	b50000a0 	cbnz	x0, 41f888 <_PyEval_EvalFrameDefault+0x2978>
  41f878:	f94006c1 	ldr	x1, [x22, #8]
  41f87c:	aa1603e0 	mov	x0, x22
  41f880:	f9401821 	ldr	x1, [x1, #48]
  41f884:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4038 (discriminator 3)
  41f888:	7100035f 	cmp	w26, #0x0
  41f88c:	5403a18d 	b.le	426cbc <_PyEval_EvalFrameDefault+0x9dac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4025
  41f890:	aa1303f8 	mov	x24, x19
  41f894:	14001a7b 	b	426280 <_PyEval_EvalFrameDefault+0x9370>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1869
  41f898:	f85f8381 	ldur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1868
  41f89c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1870
  41f8a0:	8b39ce85 	add	x5, x20, w25, sxtw #3
  41f8a4:	f94024a0 	ldr	x0, [x5, #72]
  41f8a8:	f90024a1 	str	x1, [x5, #72]
  41f8ac:	b4000100 	cbz	x0, 41f8cc <_PyEval_EvalFrameDefault+0x29bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1870 (discriminator 1)
  41f8b0:	f9400001 	ldr	x1, [x0]
  41f8b4:	d1000421 	sub	x1, x1, #0x1
  41f8b8:	f9000001 	str	x1, [x0]
  41f8bc:	b5000081 	cbnz	x1, 41f8cc <_PyEval_EvalFrameDefault+0x29bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1870
  41f8c0:	f9400401 	ldr	x1, [x0, #8]
  41f8c4:	f9401821 	ldr	x1, [x1, #48]
  41f8c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1872 (discriminator 5)
  41f8cc:	39400f01 	ldrb	w1, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1873 (discriminator 5)
  41f8d0:	f85f0382 	ldur	x2, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1872 (discriminator 5)
  41f8d4:	91001313 	add	x19, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1873 (discriminator 5)
  41f8d8:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1874 (discriminator 5)
  41f8dc:	8b010e81 	add	x1, x20, x1, lsl #3
  41f8e0:	f9402420 	ldr	x0, [x1, #72]
  41f8e4:	f9002422 	str	x2, [x1, #72]
  41f8e8:	b4000100 	cbz	x0, 41f908 <_PyEval_EvalFrameDefault+0x29f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1874 (discriminator 1)
  41f8ec:	f9400001 	ldr	x1, [x0]
  41f8f0:	d1000421 	sub	x1, x1, #0x1
  41f8f4:	f9000001 	str	x1, [x0]
  41f8f8:	b5000081 	cbnz	x1, 41f908 <_PyEval_EvalFrameDefault+0x29f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1874
  41f8fc:	f9400401 	ldr	x1, [x0, #8]
  41f900:	f9401821 	ldr	x1, [x1, #48]
  41f904:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1875 (discriminator 5)
  41f908:	79400b00 	ldrh	w0, [x24, #4]
  41f90c:	3943a3e2 	ldrb	w2, [sp, #232]
  41f910:	53087c19 	lsr	w25, w0, #8
  41f914:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1872 (discriminator 5)
  41f918:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1875 (discriminator 5)
  41f91c:	2a020000 	orr	w0, w0, w2
  41f920:	92401c03 	and	x3, x0, #0xff
  41f924:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41f928:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1879
  41f92c:	f9404fe0 	ldr	x0, [sp, #152]
  41f930:	8b39cc05 	add	x5, x0, w25, sxtw #3
  41f934:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1881
  41f938:	91001313 	add	x19, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1880
  41f93c:	39400f16 	ldrb	w22, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1884
  41f940:	8b36ce83 	add	x3, x20, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1883
  41f944:	aa1c03e0 	mov	x0, x28
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f948:	f9400022 	ldr	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1878
  41f94c:	f9001e98 	str	x24, [x20, #56]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f950:	91000442 	add	x2, x2, #0x1
  41f954:	f9000022 	str	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1883
  41f958:	f8008401 	str	x1, [x0], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1884
  41f95c:	f9402461 	ldr	x1, [x3, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1885
  41f960:	b40245c1 	cbz	x1, 424218 <_PyEval_EvalFrameDefault+0x7308>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f964:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1890
  41f968:	79400b00 	ldrh	w0, [x24, #4]
  41f96c:	53087c19 	lsr	w25, w0, #8
  41f970:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1881
  41f974:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1889
  41f978:	9100439c 	add	x28, x28, #0x10
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  41f97c:	91000463 	add	x3, x3, #0x1
  41f980:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1890
  41f984:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1889
  41f988:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1890
  41f98c:	2a030000 	orr	w0, w0, w3
  41f990:	92401c03 	and	x3, x0, #0xff
  41f994:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  41f998:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2684
  41f99c:	d100239a 	sub	x26, x28, #0x8
  41f9a0:	f85f8399 	ldur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2683
  41f9a4:	91000b13 	add	x19, x24, #0x2
  41f9a8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2686
  41f9ac:	f85f8358 	ldur	x24, [x26, #-8]
  41f9b0:	d1004396 	sub	x22, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2688
  41f9b4:	aa1903e1 	mov	x1, x25
  41f9b8:	aa1803e0 	mov	x0, x24
  41f9bc:	9401c1b1 	bl	490080 <_PyExc_PrepReraiseStar>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2689
  41f9c0:	f9400323 	ldr	x3, [x25]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2688
  41f9c4:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2689
  41f9c8:	d1000460 	sub	x0, x3, #0x1
  41f9cc:	f9000320 	str	x0, [x25]
  41f9d0:	b50000a0 	cbnz	x0, 41f9e4 <_PyEval_EvalFrameDefault+0x2ad4>
  41f9d4:	f9400723 	ldr	x3, [x25, #8]
  41f9d8:	aa1903e0 	mov	x0, x25
  41f9dc:	f9401861 	ldr	x1, [x3, #48]
  41f9e0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2690 (discriminator 3)
  41f9e4:	f9400300 	ldr	x0, [x24]
  41f9e8:	d1000400 	sub	x0, x0, #0x1
  41f9ec:	f9000300 	str	x0, [x24]
  41f9f0:	b50000a0 	cbnz	x0, 41fa04 <_PyEval_EvalFrameDefault+0x2af4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2690
  41f9f4:	f9400701 	ldr	x1, [x24, #8]
  41f9f8:	aa1803e0 	mov	x0, x24
  41f9fc:	f9401821 	ldr	x1, [x1, #48]
  41fa00:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2692 (discriminator 3)
  41fa04:	b402509b 	cbz	x27, 424414 <_PyEval_EvalFrameDefault+0x7504>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2697
  41fa08:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2696
  41fa0c:	f81f835b 	stur	x27, [x26, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2697
  41fa10:	53087c19 	lsr	w25, w0, #8
  41fa14:	910442e1 	add	x1, x23, #0x110
  41fa18:	3943a3e2 	ldrb	w2, [sp, #232]
  41fa1c:	aa1a03fc 	mov	x28, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2683
  41fa20:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2697
  41fa24:	2a020000 	orr	w0, w0, w2
  41fa28:	92401c03 	and	x3, x0, #0xff
  41fa2c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fa30:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4715
  41fa34:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4717
  41fa38:	90001c00 	adrp	x0, 79f000 <float_as_number+0x88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4714
  41fa3c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4715
  41fa40:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4717
  41fa44:	911d2000 	add	x0, x0, #0x748
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4715
  41fa48:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  41fa4c:	f100003f 	cmp	x1, #0x0
  41fa50:	1a990721 	cinc	w1, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4716
  41fa54:	2a2103e1 	mvn	w1, w1
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41fa58:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4717
  41fa5c:	f9400421 	ldr	x1, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4714
  41fa60:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4717
  41fa64:	eb00003f 	cmp	x1, x0
  41fa68:	54fee1a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4720 (discriminator 2)
  41fa6c:	79400b00 	ldrh	w0, [x24, #4]
  41fa70:	3943a3e2 	ldrb	w2, [sp, #232]
  41fa74:	53087c19 	lsr	w25, w0, #8
  41fa78:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4719 (discriminator 2)
  41fa7c:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4720 (discriminator 2)
  41fa80:	2a020000 	orr	w0, w0, w2
  41fa84:	92401c03 	and	x3, x0, #0xff
  41fa88:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fa8c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2289
  41fa90:	91000b13 	add	x19, x24, #0x2
  41fa94:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2291
  41fa98:	a97f639a 	ldp	x26, x24, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2293
  41fa9c:	f85e8f9b 	ldr	x27, [x28, #-24]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2297
  41faa0:	aa1803e1 	mov	x1, x24
  41faa4:	aa1a03e0 	mov	x0, x26
  41faa8:	aa1b03e2 	mov	x2, x27
  41faac:	940100a5 	bl	45fd40 <PyObject_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2298
  41fab0:	f9400362 	ldr	x2, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2297
  41fab4:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2298
  41fab8:	d1000440 	sub	x0, x2, #0x1
  41fabc:	f9000360 	str	x0, [x27]
  41fac0:	b50000a0 	cbnz	x0, 41fad4 <_PyEval_EvalFrameDefault+0x2bc4>
  41fac4:	f9400762 	ldr	x2, [x27, #8]
  41fac8:	aa1b03e0 	mov	x0, x27
  41facc:	f9401842 	ldr	x2, [x2, #48]
  41fad0:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2299 (discriminator 3)
  41fad4:	f9400340 	ldr	x0, [x26]
  41fad8:	d1000400 	sub	x0, x0, #0x1
  41fadc:	f9000340 	str	x0, [x26]
  41fae0:	b50000a0 	cbnz	x0, 41faf4 <_PyEval_EvalFrameDefault+0x2be4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2299
  41fae4:	f9400742 	ldr	x2, [x26, #8]
  41fae8:	aa1a03e0 	mov	x0, x26
  41faec:	f9401842 	ldr	x2, [x2, #48]
  41faf0:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2300 (discriminator 3)
  41faf4:	f9400300 	ldr	x0, [x24]
  41faf8:	d1000400 	sub	x0, x0, #0x1
  41fafc:	f9000300 	str	x0, [x24]
  41fb00:	b50000a0 	cbnz	x0, 41fb14 <_PyEval_EvalFrameDefault+0x2c04>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2300
  41fb04:	f9400702 	ldr	x2, [x24, #8]
  41fb08:	aa1803e0 	mov	x0, x24
  41fb0c:	f9401841 	ldr	x1, [x2, #48]
  41fb10:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2301 (discriminator 3)
  41fb14:	35029c56 	cbnz	w22, 424e9c <_PyEval_EvalFrameDefault+0x7f8c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2305
  41fb18:	79400660 	ldrh	w0, [x19, #2]
  41fb1c:	3943a3e2 	ldrb	w2, [sp, #232]
  41fb20:	53087c19 	lsr	w25, w0, #8
  41fb24:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2304
  41fb28:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2305
  41fb2c:	2a020000 	orr	w0, w0, w2
  41fb30:	92401c03 	and	x3, x0, #0xff
  41fb34:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fb38:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2310
  41fb3c:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2308
  41fb40:	f9001e98 	str	x24, [x20, #56]
  41fb44:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2310
  41fb48:	71003c1f 	cmp	w0, #0xf
  41fb4c:	54012c68 	b.hi	4220d8 <_PyEval_EvalFrameDefault+0x51c8>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2314
  41fb50:	aa1803e2 	mov	x2, x24
  41fb54:	a97f0780 	ldp	x0, x1, [x28, #-16]
  41fb58:	9406a4c6 	bl	5c8e70 <_Py_Specialize_StoreSubscr>
  41fb5c:	37fb4aa0 	tbnz	w0, #31, 4264b0 <_PyEval_EvalFrameDefault+0x95a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2318
  41fb60:	39400301 	ldrb	w1, [x24]
  41fb64:	3943a3e3 	ldrb	w3, [sp, #232]
  41fb68:	910442e0 	add	x0, x23, #0x110
  41fb6c:	2a010063 	orr	w3, w3, w1
  41fb70:	93407c63 	sxtw	x3, w3
  41fb74:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41fb78:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2329
  41fb7c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2332
  41fb80:	d0001c00 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2330
  41fb84:	a97eeb84 	ldp	x4, x26, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2327
  41fb88:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2332
  41fb8c:	91078000 	add	x0, x0, #0x1e0
  41fb90:	f94006c1 	ldr	x1, [x22, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2327
  41fb94:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2332
  41fb98:	eb00003f 	cmp	x1, x0
  41fb9c:	54fed801 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2333 (discriminator 2)
  41fba0:	f9400741 	ldr	x1, [x26, #8]
  41fba4:	b0001c00 	adrp	x0, 7a0000 <func_memberlist+0x88>
  41fba8:	912c2000 	add	x0, x0, #0xb08
  41fbac:	eb00003f 	cmp	x1, x0
  41fbb0:	54fed761 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2336
  41fbb4:	f9400ac0 	ldr	x0, [x22, #16]
  41fbb8:	f100041f 	cmp	x0, #0x1
  41fbbc:	54fed708 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2339 (discriminator 2)
  41fbc0:	f9400b40 	ldr	x0, [x26, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2337 (discriminator 2)
  41fbc4:	b9401ac1 	ldr	w1, [x22, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2339 (discriminator 2)
  41fbc8:	eb01001f 	cmp	x0, x1
  41fbcc:	54fed68d 	b.le	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2342 (discriminator 2)
  41fbd0:	f9400f42 	ldr	x2, [x26, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2344 (discriminator 2)
  41fbd4:	d100639c 	sub	x28, x28, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2342 (discriminator 2)
  41fbd8:	f8617840 	ldr	x0, [x2, x1, lsl #3]
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46 (discriminator 2)
  41fbdc:	f8217844 	str	x4, [x2, x1, lsl #3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2346 (discriminator 2)
  41fbe0:	f9400001 	ldr	x1, [x0]
  41fbe4:	d1000421 	sub	x1, x1, #0x1
  41fbe8:	f9000001 	str	x1, [x0]
  41fbec:	b5000081 	cbnz	x1, 41fbfc <_PyEval_EvalFrameDefault+0x2cec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2346
  41fbf0:	f9400401 	ldr	x1, [x0, #8]
  41fbf4:	f9401821 	ldr	x1, [x1, #48]
  41fbf8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2347 (discriminator 3)
  41fbfc:	f94002c0 	ldr	x0, [x22]
  41fc00:	d1000400 	sub	x0, x0, #0x1
  41fc04:	f90002c0 	str	x0, [x22]
  41fc08:	b4029440 	cbz	x0, 424e90 <_PyEval_EvalFrameDefault+0x7f80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2348 (discriminator 3)
  41fc0c:	f9400340 	ldr	x0, [x26]
  41fc10:	d1000400 	sub	x0, x0, #0x1
  41fc14:	f9000340 	str	x0, [x26]
  41fc18:	b50000a0 	cbnz	x0, 41fc2c <_PyEval_EvalFrameDefault+0x2d1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2348
  41fc1c:	f9400741 	ldr	x1, [x26, #8]
  41fc20:	aa1a03e0 	mov	x0, x26
  41fc24:	f9401821 	ldr	x1, [x1, #48]
  41fc28:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2350 (discriminator 3)
  41fc2c:	79400b00 	ldrh	w0, [x24, #4]
  41fc30:	3943a3e2 	ldrb	w2, [sp, #232]
  41fc34:	53087c19 	lsr	w25, w0, #8
  41fc38:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2349 (discriminator 3)
  41fc3c:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2350 (discriminator 3)
  41fc40:	2a020000 	orr	w0, w0, w2
  41fc44:	92401c03 	and	x3, x0, #0xff
  41fc48:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fc4c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2356
  41fc50:	a97eeb82 	ldp	x2, x26, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2358
  41fc54:	f9400744 	ldr	x4, [x26, #8]
  41fc58:	d0001c00 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2355
  41fc5c:	f85f8381 	ldur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2358
  41fc60:	91260000 	add	x0, x0, #0x980
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2353
  41fc64:	f9001e98 	str	x24, [x20, #56]
  41fc68:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2358
  41fc6c:	eb00009f 	cmp	x4, x0
  41fc70:	54fed161 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2361 (discriminator 2)
  41fc74:	aa1a03e0 	mov	x0, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2359 (discriminator 2)
  41fc78:	d100639c 	sub	x28, x28, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2361 (discriminator 2)
  41fc7c:	94028481 	bl	4c0e80 <_PyDict_SetItem_Take2>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2362 (discriminator 2)
  41fc80:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2361 (discriminator 2)
  41fc84:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2362 (discriminator 2)
  41fc88:	d1000420 	sub	x0, x1, #0x1
  41fc8c:	f9000340 	str	x0, [x26]
  41fc90:	b50000a0 	cbnz	x0, 41fca4 <_PyEval_EvalFrameDefault+0x2d94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2362
  41fc94:	f9400741 	ldr	x1, [x26, #8]
  41fc98:	aa1a03e0 	mov	x0, x26
  41fc9c:	f9401821 	ldr	x1, [x1, #48]
  41fca0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2363 (discriminator 3)
  41fca4:	35037516 	cbnz	w22, 426b44 <_PyEval_EvalFrameDefault+0x9c34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2367
  41fca8:	79400b00 	ldrh	w0, [x24, #4]
  41fcac:	3943a3e2 	ldrb	w2, [sp, #232]
  41fcb0:	53087c19 	lsr	w25, w0, #8
  41fcb4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2366
  41fcb8:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2367
  41fcbc:	2a020000 	orr	w0, w0, w2
  41fcc0:	92401c03 	and	x3, x0, #0xff
  41fcc4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fcc8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4288
  41fccc:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4286
  41fcd0:	f9001e98 	str	x24, [x20, #56]
  41fcd4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4289
  41fcd8:	aa1603e0 	mov	x0, x22
  41fcdc:	94010649 	bl	461600 <PyObject_GetIter>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4290
  41fce0:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4289
  41fce4:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4290
  41fce8:	d1000420 	sub	x0, x1, #0x1
  41fcec:	f90002c0 	str	x0, [x22]
  41fcf0:	b50000a0 	cbnz	x0, 41fd04 <_PyEval_EvalFrameDefault+0x2df4>
  41fcf4:	f94006c1 	ldr	x1, [x22, #8]
  41fcf8:	aa1603e0 	mov	x0, x22
  41fcfc:	f9401821 	ldr	x1, [x1, #48]
  41fd00:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4291 (discriminator 3)
  41fd04:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4292 (discriminator 3)
  41fd08:	b402799a 	cbz	x26, 424c38 <_PyEval_EvalFrameDefault+0x7d28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4295
  41fd0c:	79400260 	ldrh	w0, [x19]
  41fd10:	3943a3e2 	ldrb	w2, [sp, #232]
  41fd14:	53087c19 	lsr	w25, w0, #8
  41fd18:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4286
  41fd1c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4295
  41fd20:	2a020000 	orr	w0, w0, w2
  41fd24:	92401c03 	and	x3, x0, #0xff
  41fd28:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fd2c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1956
  41fd30:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1957
  41fd34:	f9400741 	ldr	x1, [x26, #8]
  41fd38:	d0001c00 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1953
  41fd3c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1957
  41fd40:	91078000 	add	x0, x0, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1953
  41fd44:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1957
  41fd48:	eb00003f 	cmp	x1, x0
  41fd4c:	54feca81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1958 (discriminator 2)
  41fd50:	f9400760 	ldr	x0, [x27, #8]
  41fd54:	eb01001f 	cmp	x0, x1
  41fd58:	54feca21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1960 (discriminator 2)
  41fd5c:	aa1b03e1 	mov	x1, x27
  41fd60:	aa1a03e0 	mov	x0, x26
  41fd64:	94026597 	bl	4b93c0 <_PyLong_Multiply>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1962 (discriminator 2)
  41fd68:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1960 (discriminator 2)
  41fd6c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1961 (discriminator 2)
  41fd70:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1962 (discriminator 2)
  41fd74:	d1000420 	sub	x0, x1, #0x1
  41fd78:	f9000360 	str	x0, [x27]
  41fd7c:	b4026e80 	cbz	x0, 424b4c <_PyEval_EvalFrameDefault+0x7c3c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1963 (discriminator 3)
  41fd80:	f9400340 	ldr	x0, [x26]
  41fd84:	d1000400 	sub	x0, x0, #0x1
  41fd88:	f9000340 	str	x0, [x26]
  41fd8c:	b4026da0 	cbz	x0, 424b40 <_PyEval_EvalFrameDefault+0x7c30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1964 (discriminator 3)
  41fd90:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1965 (discriminator 3)
  41fd94:	b4026cf6 	cbz	x22, 424b30 <_PyEval_EvalFrameDefault+0x7c20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1969
  41fd98:	79400b00 	ldrh	w0, [x24, #4]
  41fd9c:	3943a3e2 	ldrb	w2, [sp, #232]
  41fda0:	53087c19 	lsr	w25, w0, #8
  41fda4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1968
  41fda8:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1969
  41fdac:	2a020000 	orr	w0, w0, w2
  41fdb0:	92401c03 	and	x3, x0, #0xff
  41fdb4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fdb8:	d61f0020 	br	x1
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  41fdbc:	f0002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5210
  41fdc0:	f85e839b 	ldur	x27, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5206
  41fdc4:	91000b13 	add	x19, x24, #0x2
  41fdc8:	f9001e98 	str	x24, [x20, #56]
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  41fdcc:	9127a000 	add	x0, x0, #0x9e8
  41fdd0:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5212
  41fdd4:	f9400800 	ldr	x0, [x0, #16]
  41fdd8:	91406000 	add	x0, x0, #0x18, lsl #12
  41fddc:	f951b800 	ldr	x0, [x0, #9072]
  41fde0:	eb1b001f 	cmp	x0, x27
  41fde4:	54fec5c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5213 (discriminator 2)
  41fde8:	f85f039a 	ldur	x26, [x28, #-16]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770 (discriminator 2)
  41fdec:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 2)
  41fdf0:	f9405400 	ldr	x0, [x0, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5214 (discriminator 2)
  41fdf4:	36cec540 	tbz	w0, #25, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142 (discriminator 2)
  41fdf8:	f9400b40 	ldr	x0, [x26, #16]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51 (discriminator 2)
  41fdfc:	f9401342 	ldr	x2, [x26, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5216 (discriminator 2)
  41fe00:	d1002396 	sub	x22, x28, #0x8
  41fe04:	f85f8381 	ldur	x1, [x28, #-8]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51 (discriminator 2)
  41fe08:	eb02001f 	cmp	x0, x2
  41fe0c:	5402836a 	b.ge	424e78 <_PyEval_EvalFrameDefault+0x7f68>  // b.tcont
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41fe10:	f9400f43 	ldr	x3, [x26, #24]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:53
  41fe14:	91000402 	add	x2, x0, #0x1
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  41fe18:	f8207861 	str	x1, [x3, x0, lsl #3]
Py_SET_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:174
  41fe1c:	f9000b42 	str	x2, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5221
  41fe20:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5220
  41fe24:	d100639c 	sub	x28, x28, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5221
  41fe28:	d1000400 	sub	x0, x0, #0x1
  41fe2c:	f9000340 	str	x0, [x26]
  41fe30:	b50000a0 	cbnz	x0, 41fe44 <_PyEval_EvalFrameDefault+0x2f34>
  41fe34:	f9400741 	ldr	x1, [x26, #8]
  41fe38:	aa1a03e0 	mov	x0, x26
  41fe3c:	f9401821 	ldr	x1, [x1, #48]
  41fe40:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5222 (discriminator 3)
  41fe44:	f9400360 	ldr	x0, [x27]
  41fe48:	d1000400 	sub	x0, x0, #0x1
  41fe4c:	f9000360 	str	x0, [x27]
  41fe50:	b50000a0 	cbnz	x0, 41fe64 <_PyEval_EvalFrameDefault+0x2f54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5222
  41fe54:	f9400761 	ldr	x1, [x27, #8]
  41fe58:	aa1b03e0 	mov	x0, x27
  41fe5c:	f9401821 	ldr	x1, [x1, #48]
  41fe60:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5226 (discriminator 3)
  41fe64:	79402300 	ldrh	w0, [x24, #16]
  41fe68:	3943a3e2 	ldrb	w2, [sp, #232]
  41fe6c:	53087c19 	lsr	w25, w0, #8
  41fe70:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5224 (discriminator 3)
  41fe74:	91004318 	add	x24, x24, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5226 (discriminator 3)
  41fe78:	2a020000 	orr	w0, w0, w2
  41fe7c:	92401c03 	and	x3, x0, #0xff
  41fe80:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fe84:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41fe88:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5270
  41fe8c:	b0001ba1 	adrp	x1, 794000 <complex_as_number+0x30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5265
  41fe90:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41fe94:	4b190000 	sub	w0, w0, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5270
  41fe98:	911d4021 	add	x1, x1, #0x750
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41fe9c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  41fea0:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41fea4:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5269
  41fea8:	2a2003e2 	mvn	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41feac:	1a9f07e4 	cset	w4, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5268
  41feb0:	f862db9b 	ldr	x27, [x28, w2, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41feb4:	b90083e4 	str	w4, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5270
  41feb8:	f9400762 	ldr	x2, [x27, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5265
  41febc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5270
  41fec0:	eb01005f 	cmp	x2, x1
  41fec4:	54febec1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5271 (discriminator 2)
  41fec8:	f9401762 	ldr	x2, [x27, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5272 (discriminator 2)
  41fecc:	b9401041 	ldr	w1, [x2, #16]
  41fed0:	7102083f 	cmp	w1, #0x82
  41fed4:	54febe41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5274 (discriminator 2)
  41fed8:	4b0003e1 	neg	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5275 (discriminator 2)
  41fedc:	f9400b68 	ldr	x8, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5274 (discriminator 2)
  41fee0:	f861db96 	ldr	x22, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5275 (discriminator 2)
  41fee4:	f94006c1 	ldr	x1, [x22, #8]
  41fee8:	eb08003f 	cmp	x1, x8
  41feec:	54febd81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5279 (discriminator 2)
  41fef0:	52800021 	mov	w1, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5278 (discriminator 2)
  41fef4:	5100041a 	sub	w26, w0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5280 (discriminator 2)
  41fef8:	f9400448 	ldr	x8, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5277 (discriminator 2)
  41fefc:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5279 (discriminator 2)
  41ff00:	4b000020 	sub	w0, w1, w0
  41ff04:	8b20cf9c 	add	x28, x28, w0, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5282 (discriminator 2)
  41ff08:	2a1a03e2 	mov	w2, w26
  41ff0c:	f9403be0 	ldr	x0, [sp, #112]
  41ff10:	b4000060 	cbz	x0, 41ff1c <_PyEval_EvalFrameDefault+0x300c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5282 (discriminator 1)
  41ff14:	f9400802 	ldr	x2, [x0, #16]
  41ff18:	4b020342 	sub	w2, w26, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5282 (discriminator 4)
  41ff1c:	f9403be3 	ldr	x3, [sp, #112]
  41ff20:	aa1c03e1 	mov	x1, x28
  41ff24:	93407c42 	sxtw	x2, w2
  41ff28:	aa1603e0 	mov	x0, x22
  41ff2c:	d63f0100 	blr	x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5288 (discriminator 4)
  41ff30:	d2800001 	mov	x1, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5282 (discriminator 4)
  41ff34:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5288 (discriminator 4)
  41ff38:	7100035f 	cmp	w26, #0x0
  41ff3c:	540001cd 	b.le	41ff74 <_PyEval_EvalFrameDefault+0x3064>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5289
  41ff40:	f8617b80 	ldr	x0, [x28, x1, lsl #3]
  41ff44:	f9400002 	ldr	x2, [x0]
  41ff48:	d1000442 	sub	x2, x2, #0x1
  41ff4c:	f9000002 	str	x2, [x0]
  41ff50:	b50000c2 	cbnz	x2, 41ff68 <_PyEval_EvalFrameDefault+0x3058>
  41ff54:	f9400402 	ldr	x2, [x0, #8]
  41ff58:	f9003be1 	str	x1, [sp, #112]
  41ff5c:	f9401842 	ldr	x2, [x2, #48]
  41ff60:	d63f0040 	blr	x2
  41ff64:	f9403be1 	ldr	x1, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5288 (discriminator 3)
  41ff68:	91000421 	add	x1, x1, #0x1
  41ff6c:	6b01035f 	cmp	w26, w1
  41ff70:	54fffe8c 	b.gt	41ff40 <_PyEval_EvalFrameDefault+0x3030>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5291
  41ff74:	f94002c0 	ldr	x0, [x22]
  41ff78:	d1000400 	sub	x0, x0, #0x1
  41ff7c:	f90002c0 	str	x0, [x22]
  41ff80:	b50000a0 	cbnz	x0, 41ff94 <_PyEval_EvalFrameDefault+0x3084>
  41ff84:	f94006c1 	ldr	x1, [x22, #8]
  41ff88:	aa1603e0 	mov	x0, x22
  41ff8c:	f9401821 	ldr	x1, [x1, #48]
  41ff90:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5294 (discriminator 3)
  41ff94:	f9400360 	ldr	x0, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5292 (discriminator 3)
  41ff98:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5294 (discriminator 3)
  41ff9c:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5292 (discriminator 3)
  41ffa0:	5100083a 	sub	w26, w1, #0x2
  41ffa4:	8b3acf9c 	add	x28, x28, w26, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5293 (discriminator 3)
  41ffa8:	f81f8399 	stur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5294 (discriminator 3)
  41ffac:	f9000360 	str	x0, [x27]
  41ffb0:	b50000a0 	cbnz	x0, 41ffc4 <_PyEval_EvalFrameDefault+0x30b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5294
  41ffb4:	f9400761 	ldr	x1, [x27, #8]
  41ffb8:	aa1b03e0 	mov	x0, x27
  41ffbc:	f9401821 	ldr	x1, [x1, #48]
  41ffc0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5295 (discriminator 3)
  41ffc4:	b4027759 	cbz	x25, 424eac <_PyEval_EvalFrameDefault+0x7f9c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5298
  41ffc8:	f94037e0 	ldr	x0, [sp, #104]
  41ffcc:	91019000 	add	x0, x0, #0x64
  41ffd0:	b9400000 	ldr	w0, [x0]
  41ffd4:	35ffb3e0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5299 (discriminator 2)
  41ffd8:	79401f00 	ldrh	w0, [x24, #14]
  41ffdc:	3943a3e2 	ldrb	w2, [sp, #232]
  41ffe0:	53087c19 	lsr	w25, w0, #8
  41ffe4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5277 (discriminator 2)
  41ffe8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5285 (discriminator 2)
  41ffec:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5299 (discriminator 2)
  41fff0:	2a020000 	orr	w0, w0, w2
  41fff4:	92401c03 	and	x3, x0, #0xff
  41fff8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fffc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5305
  420000:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5302
  420004:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5305
  420008:	4b190000 	sub	w0, w0, w25
  42000c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5302
  420010:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5305
  420014:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5306
  420018:	1a990724 	cinc	w4, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5307
  42001c:	7100049f 	cmp	w4, #0x1
  420020:	54feb3e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5308 (discriminator 2)
  420024:	f85f039a 	ldur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5309 (discriminator 2)
  420028:	90001ba0 	adrp	x0, 794000 <complex_as_number+0x30>
  42002c:	911d4000 	add	x0, x0, #0x750
  420030:	f9400741 	ldr	x1, [x26, #8]
  420034:	eb00003f 	cmp	x1, x0
  420038:	54feb321 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5311 (discriminator 2)
  42003c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5312 (discriminator 2)
  420040:	f9400b41 	ldr	x1, [x26, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5310 (discriminator 2)
  420044:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5312 (discriminator 2)
  420048:	f9400762 	ldr	x2, [x27, #8]
  42004c:	eb01005f 	cmp	x2, x1
  420050:	54feb261 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5313 (discriminator 2)
  420054:	b9401001 	ldr	w1, [x0, #16]
  420058:	7100103f 	cmp	w1, #0x4
  42005c:	54feb201 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  420060:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5316 (discriminator 2)
  420064:	f9400403 	ldr	x3, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5315 (discriminator 2)
  420068:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  42006c:	51000420 	sub	w0, w1, #0x1
  420070:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  420074:	7100003f 	cmp	w1, #0x0
  420078:	5403710d 	b.le	426e98 <_PyEval_EvalFrameDefault+0x9f88>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5322
  42007c:	d2800001 	mov	x1, #0x0                   	// #0
  420080:	aa1b03e0 	mov	x0, x27
  420084:	d63f0060 	blr	x3
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420088:	b94022a2 	ldr	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5325
  42008c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5322
  420090:	aa0003f6 	mov	x22, x0
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420094:	11000442 	add	w2, w2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5325
  420098:	d1000420 	sub	x0, x1, #0x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  42009c:	b90022a2 	str	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5325
  4200a0:	f9000360 	str	x0, [x27]
  4200a4:	b50000a0 	cbnz	x0, 4200b8 <_PyEval_EvalFrameDefault+0x31a8>
  4200a8:	f9400761 	ldr	x1, [x27, #8]
  4200ac:	aa1b03e0 	mov	x0, x27
  4200b0:	f9401821 	ldr	x1, [x1, #48]
  4200b4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5328 (discriminator 3)
  4200b8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5326 (discriminator 3)
  4200bc:	2a3903e5 	mvn	w5, w25
  4200c0:	8b25cf9c 	add	x28, x28, w5, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5327 (discriminator 3)
  4200c4:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5328 (discriminator 3)
  4200c8:	d1000400 	sub	x0, x0, #0x1
  4200cc:	f9000340 	str	x0, [x26]
  4200d0:	b50000a0 	cbnz	x0, 4200e4 <_PyEval_EvalFrameDefault+0x31d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5328
  4200d4:	f9400741 	ldr	x1, [x26, #8]
  4200d8:	aa1a03e0 	mov	x0, x26
  4200dc:	f9401821 	ldr	x1, [x1, #48]
  4200e0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5329 (discriminator 3)
  4200e4:	b40206d6 	cbz	x22, 4241bc <_PyEval_EvalFrameDefault+0x72ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5332
  4200e8:	f94037e0 	ldr	x0, [sp, #104]
  4200ec:	91019000 	add	x0, x0, #0x64
  4200f0:	b9400000 	ldr	w0, [x0]
  4200f4:	35ffab00 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5333 (discriminator 2)
  4200f8:	79401f00 	ldrh	w0, [x24, #14]
  4200fc:	3943a3e2 	ldrb	w2, [sp, #232]
  420100:	53087c19 	lsr	w25, w0, #8
  420104:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5315 (discriminator 2)
  420108:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5333 (discriminator 2)
  42010c:	2a020000 	orr	w0, w0, w2
  420110:	92401c03 	and	x3, x0, #0xff
  420114:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420118:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4132
  42011c:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4133
  420120:	b0001c21 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
  420124:	910c4021 	add	x1, x1, #0x310
  420128:	eb01001f 	cmp	x0, x1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42012c:	f9400001 	ldr	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4131
  420130:	f9001e98 	str	x24, [x20, #56]
  420134:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4133
  420138:	54036a80 	b.eq	426e88 <_PyEval_EvalFrameDefault+0x9f78>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4138
  42013c:	d1000421 	sub	x1, x1, #0x1
  420140:	f9000001 	str	x1, [x0]
  420144:	b5000081 	cbnz	x1, 420154 <_PyEval_EvalFrameDefault+0x3244>
  420148:	f9400401 	ldr	x1, [x0, #8]
  42014c:	f9401821 	ldr	x1, [x1, #48]
  420150:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4140 (discriminator 3)
  420154:	79400300 	ldrh	w0, [x24]
  420158:	3943a3e2 	ldrb	w2, [sp, #232]
  42015c:	53087c19 	lsr	w25, w0, #8
  420160:	910442e1 	add	x1, x23, #0x110
  420164:	2a020000 	orr	w0, w0, w2
  420168:	92401c03 	and	x3, x0, #0xff
  42016c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420170:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4168
  420174:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4170
  420178:	90001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4167
  42017c:	f9001e98 	str	x24, [x20, #56]
  420180:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4170
  420184:	91390000 	add	x0, x0, #0xe40
  420188:	eb0002df 	cmp	x22, x0
  42018c:	54036640 	b.eq	426e54 <_PyEval_EvalFrameDefault+0x9f44>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4175
  420190:	90001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  420194:	91388000 	add	x0, x0, #0xe20
  420198:	eb0002df 	cmp	x22, x0
  42019c:	54036480 	b.eq	426e2c <_PyEval_EvalFrameDefault+0x9f1c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4179
  4201a0:	aa1603e0 	mov	x0, x22
  4201a4:	9402d2df 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4180
  4201a8:	7100001f 	cmp	w0, #0x0
  4201ac:	5402212d 	b.le	4245d0 <_PyEval_EvalFrameDefault+0x76c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4181
  4201b0:	8b39c678 	add	x24, x19, w25, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4189 (discriminator 15)
  4201b4:	79400300 	ldrh	w0, [x24]
  4201b8:	3943a3e2 	ldrb	w2, [sp, #232]
  4201bc:	53087c19 	lsr	w25, w0, #8
  4201c0:	910442e1 	add	x1, x23, #0x110
  4201c4:	2a020000 	orr	w0, w0, w2
  4201c8:	92401c03 	and	x3, x0, #0xff
  4201cc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4201d0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4199
  4201d4:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4198
  4201d8:	4b1903e1 	neg	w1, w25
  4201dc:	8b21c701 	add	x1, x24, w1, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4199
  4201e0:	79400420 	ldrh	w0, [x1, #2]
  4201e4:	53087c19 	lsr	w25, w0, #8
  4201e8:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4192
  4201ec:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4198
  4201f0:	91000838 	add	x24, x1, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4199
  4201f4:	2a030000 	orr	w0, w0, w3
  4201f8:	92401c03 	and	x3, x0, #0xff
  4201fc:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  420200:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4202
  420204:	91000b16 	add	x22, x24, #0x2
  420208:	f9001e98 	str	x24, [x20, #56]
  42020c:	17fffd01 	b	41f610 <_PyEval_EvalFrameDefault+0x2700>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4212
  420210:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4210
  420214:	f9001e98 	str	x24, [x20, #56]
  420218:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4212
  42021c:	9400e3a9 	bl	4590c0 <PyObject_Size>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4213
  420220:	b7fb3060 	tbnz	x0, #63, 42682c <_PyEval_EvalFrameDefault+0x991c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4216
  420224:	9402537f 	bl	4b5020 <PyLong_FromSsize_t>
  420228:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4217
  42022c:	b4032f80 	cbz	x0, 42681c <_PyEval_EvalFrameDefault+0x990c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4220
  420230:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4221
  420234:	79400260 	ldrh	w0, [x19]
  420238:	53087c19 	lsr	w25, w0, #8
  42023c:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4220
  420240:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4221
  420244:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4220
  420248:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4210
  42024c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4221
  420250:	2a010000 	orr	w0, w0, w1
  420254:	92401c03 	and	x3, x0, #0xff
  420258:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  42025c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4231
  420260:	93407f23 	sxtw	x3, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4227
  420264:	f85f8399 	ldur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4228
  420268:	a97e8b9a 	ldp	x26, x2, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4231
  42026c:	aa1503e0 	mov	x0, x21
  420270:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4224
  420274:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4231
  420278:	f90043e2 	str	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4224
  42027c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4228
  420280:	d1004396 	sub	x22, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4231
  420284:	aa1903e4 	mov	x4, x25
  420288:	940556c6 	bl	575da0 <match_class>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4232
  42028c:	f9400321 	ldr	x1, [x25]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4231
  420290:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4232
  420294:	f94043e2 	ldr	x2, [sp, #128]
  420298:	d1000420 	sub	x0, x1, #0x1
  42029c:	f9000320 	str	x0, [x25]
  4202a0:	b50000c0 	cbnz	x0, 4202b8 <_PyEval_EvalFrameDefault+0x33a8>
  4202a4:	f9400721 	ldr	x1, [x25, #8]
  4202a8:	aa1903e0 	mov	x0, x25
  4202ac:	f9401821 	ldr	x1, [x1, #48]
  4202b0:	d63f0020 	blr	x1
  4202b4:	f94043e2 	ldr	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4233 (discriminator 3)
  4202b8:	f9400040 	ldr	x0, [x2]
  4202bc:	d1000400 	sub	x0, x0, #0x1
  4202c0:	f9000040 	str	x0, [x2]
  4202c4:	b50000a0 	cbnz	x0, 4202d8 <_PyEval_EvalFrameDefault+0x33c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4233
  4202c8:	f9400441 	ldr	x1, [x2, #8]
  4202cc:	aa0203e0 	mov	x0, x2
  4202d0:	f9401821 	ldr	x1, [x1, #48]
  4202d4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4234 (discriminator 3)
  4202d8:	b40216db 	cbz	x27, 4245b0 <_PyEval_EvalFrameDefault+0x76a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4248
  4202dc:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4237
  4202e0:	f81e839b 	stur	x27, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4248
  4202e4:	d1000400 	sub	x0, x0, #0x1
  4202e8:	f9000340 	str	x0, [x26]
  4202ec:	b50000a0 	cbnz	x0, 420300 <_PyEval_EvalFrameDefault+0x33f0>
  4202f0:	f9400741 	ldr	x1, [x26, #8]
  4202f4:	aa1a03e0 	mov	x0, x26
  4202f8:	f9401821 	ldr	x1, [x1, #48]
  4202fc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4249 (discriminator 3)
  420300:	79400260 	ldrh	w0, [x19]
  420304:	3943a3e2 	ldrb	w2, [sp, #232]
  420308:	53087c19 	lsr	w25, w0, #8
  42030c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4228 (discriminator 3)
  420310:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4224 (discriminator 3)
  420314:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4249 (discriminator 3)
  420318:	2a020000 	orr	w0, w0, w2
  42031c:	92401c03 	and	x3, x0, #0xff
  420320:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420324:	d61f0020 	br	x1
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420328:	f85f8384 	ldur	x4, [x28, #-8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4255
  42032c:	90001b83 	adrp	x3, 790000 <kill@GLIBC_2.17>
  420330:	90001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4260
  420334:	79400701 	ldrh	w1, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4255
  420338:	91388063 	add	x3, x3, #0xe20
  42033c:	91390000 	add	x0, x0, #0xe40
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4257
  420340:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4260
  420344:	53087c39 	lsr	w25, w1, #8
  420348:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4254
  42034c:	f9400484 	ldr	x4, [x4, #8]
  420350:	f9405484 	ldr	x4, [x4, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4255
  420354:	f27a009f 	tst	x4, #0x40
  420358:	9a830000 	csel	x0, x0, x3, eq	// eq = none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42035c:	f9400003 	ldr	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4252
  420360:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4260
  420364:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  420368:	91000463 	add	x3, x3, #0x1
  42036c:	f9000003 	str	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4257
  420370:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4260
  420374:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4257
  420378:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4260
  42037c:	2a000021 	orr	w1, w1, w0
  420380:	92401c23 	and	x3, x1, #0xff
  420384:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  420388:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2821
  42038c:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2822
  420390:	f0001c21 	adrp	x1, 7a7000 <frozenset_methods+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2820
  420394:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2822
  420398:	91268021 	add	x1, x1, #0x9a0
  42039c:	f9400404 	ldr	x4, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2820
  4203a0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2822
  4203a4:	eb01009f 	cmp	x4, x1
  4203a8:	54fe97a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2823
  4203ac:	f9400801 	ldr	x1, [x0, #16]
  4203b0:	f100083f 	cmp	x1, #0x2
  4203b4:	54fe9741 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2825 (discriminator 2)
  4203b8:	f9401001 	ldr	x1, [x0, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2826 (discriminator 2)
  4203bc:	aa1c03f3 	mov	x19, x28
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  4203c0:	f9400022 	ldr	x2, [x1]
  4203c4:	91000442 	add	x2, x2, #0x1
  4203c8:	f9000022 	str	x2, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2825 (discriminator 2)
  4203cc:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2826 (discriminator 2)
  4203d0:	f9400c02 	ldr	x2, [x0, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  4203d4:	f9400041 	ldr	x1, [x2]
  4203d8:	91000421 	add	x1, x1, #0x1
  4203dc:	f9000041 	str	x1, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2827 (discriminator 2)
  4203e0:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2826 (discriminator 2)
  4203e4:	f8008662 	str	x2, [x19], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2827 (discriminator 2)
  4203e8:	d1000421 	sub	x1, x1, #0x1
  4203ec:	f9000001 	str	x1, [x0]
  4203f0:	b5000061 	cbnz	x1, 4203fc <_PyEval_EvalFrameDefault+0x34ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2827
  4203f4:	f9401881 	ldr	x1, [x4, #48]
  4203f8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2829 (discriminator 3)
  4203fc:	79400b00 	ldrh	w0, [x24, #4]
  420400:	3943a3e2 	ldrb	w2, [sp, #232]
  420404:	53087c19 	lsr	w25, w0, #8
  420408:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2826 (discriminator 3)
  42040c:	aa1303fc 	mov	x28, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2828 (discriminator 3)
  420410:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2829 (discriminator 3)
  420414:	2a020000 	orr	w0, w0, w2
  420418:	92401c03 	and	x3, x0, #0xff
  42041c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420420:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2833
  420424:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2834
  420428:	f0001c3a 	adrp	x26, 7a7000 <frozenset_methods+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2832
  42042c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2834
  420430:	9126835a 	add	x26, x26, #0x9a0
  420434:	f9400401 	ldr	x1, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2832
  420438:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2834
  42043c:	eb1a003f 	cmp	x1, x26
  420440:	54fe92e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2835
  420444:	f9400801 	ldr	x1, [x0, #16]
  420448:	eb39c03f 	cmp	x1, w25, sxtw
  42044c:	54fe9281 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2837 (discriminator 2)
  420450:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2838 (discriminator 2)
  420454:	91006008 	add	x8, x0, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2839 (discriminator 2)
  420458:	51000721 	sub	w1, w25, #0x1
  42045c:	340001b9 	cbz	w25, 420490 <_PyEval_EvalFrameDefault+0x3580>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2839
  420460:	2a0103e2 	mov	w2, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2837
  420464:	aa1c03e5 	mov	x5, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2840
  420468:	f862d903 	ldr	x3, [x8, w2, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2839
  42046c:	51000442 	sub	w2, w2, #0x1
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  420470:	f9400064 	ldr	x4, [x3]
  420474:	91000484 	add	x4, x4, #0x1
  420478:	f9000064 	str	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2840
  42047c:	f80084a3 	str	x3, [x5], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2839
  420480:	3100045f 	cmn	w2, #0x1
  420484:	54ffff21 	b.ne	420468 <_PyEval_EvalFrameDefault+0x3558>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2840
  420488:	11000421 	add	w1, w1, #0x1
  42048c:	8b010f9c 	add	x28, x28, x1, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2842
  420490:	f9400001 	ldr	x1, [x0]
  420494:	d1000421 	sub	x1, x1, #0x1
  420498:	f9000001 	str	x1, [x0]
  42049c:	b5000061 	cbnz	x1, 4204a8 <_PyEval_EvalFrameDefault+0x3598>
  4204a0:	f9401b41 	ldr	x1, [x26, #48]
  4204a4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2844 (discriminator 3)
  4204a8:	79400b00 	ldrh	w0, [x24, #4]
  4204ac:	3943a3e2 	ldrb	w2, [sp, #232]
  4204b0:	53087c19 	lsr	w25, w0, #8
  4204b4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2843 (discriminator 3)
  4204b8:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2844 (discriminator 3)
  4204bc:	2a020000 	orr	w0, w0, w2
  4204c0:	92401c03 	and	x3, x0, #0xff
  4204c4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4204c8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1894
  4204cc:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1895
  4204d0:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1893
  4204d4:	f9001e98 	str	x24, [x20, #56]
  4204d8:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1895
  4204dc:	d1000421 	sub	x1, x1, #0x1
  4204e0:	f9000001 	str	x1, [x0]
  4204e4:	b5000081 	cbnz	x1, 4204f4 <_PyEval_EvalFrameDefault+0x35e4>
  4204e8:	f9400401 	ldr	x1, [x0, #8]
  4204ec:	f9401821 	ldr	x1, [x1, #48]
  4204f0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1896 (discriminator 3)
  4204f4:	79400300 	ldrh	w0, [x24]
  4204f8:	3943a3e2 	ldrb	w2, [sp, #232]
  4204fc:	53087c19 	lsr	w25, w0, #8
  420500:	910442e1 	add	x1, x23, #0x110
  420504:	2a020000 	orr	w0, w0, w2
  420508:	92401c03 	and	x3, x0, #0xff
  42050c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420510:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1902
  420514:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1901
  420518:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1899
  42051c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1902
  420520:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1901
  420524:	f80084df 	str	xzr, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1902
  420528:	3943a3e2 	ldrb	w2, [sp, #232]
  42052c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1901
  420530:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1902
  420534:	91000b18 	add	x24, x24, #0x2
  420538:	2a020000 	orr	w0, w0, w2
  42053c:	92401c03 	and	x3, x0, #0xff
  420540:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420544:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4963
  420548:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4959
  42054c:	f9001e98 	str	x24, [x20, #56]
  420550:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4963
  420554:	b5fe8a40 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4965 (discriminator 2)
  420558:	f85f0380 	ldur	x0, [x28, #-16]
  42055c:	d0001c5a 	adrp	x26, 7aa000 <EncodingMapType+0x28>
  420560:	9105c356 	add	x22, x26, #0x170
  420564:	eb16001f 	cmp	x0, x22
  420568:	54fe89a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4968 (discriminator 2)
  42056c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4967 (discriminator 2)
  420570:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4969 (discriminator 2)
  420574:	aa1b03e0 	mov	x0, x27
  420578:	9402c84a 	bl	4d26a0 <PyObject_Str>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4970 (discriminator 2)
  42057c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4969 (discriminator 2)
  420580:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4970 (discriminator 2)
  420584:	d1000420 	sub	x0, x1, #0x1
  420588:	f9000360 	str	x0, [x27]
  42058c:	b50000a0 	cbnz	x0, 4205a0 <_PyEval_EvalFrameDefault+0x3690>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4970
  420590:	f9400761 	ldr	x1, [x27, #8]
  420594:	aa1b03e0 	mov	x0, x27
  420598:	f9401821 	ldr	x1, [x1, #48]
  42059c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4971 (discriminator 3)
  4205a0:	f940bb40 	ldr	x0, [x26, #368]
  4205a4:	d1000400 	sub	x0, x0, #0x1
  4205a8:	f900bb40 	str	x0, [x26, #368]
  4205ac:	b50000a0 	cbnz	x0, 4205c0 <_PyEval_EvalFrameDefault+0x36b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4971
  4205b0:	f94006c1 	ldr	x1, [x22, #8]
  4205b4:	aa1603e0 	mov	x0, x22
  4205b8:	f9401821 	ldr	x1, [x1, #48]
  4205bc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4973 (discriminator 3)
  4205c0:	f81e8399 	stur	x25, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4972 (discriminator 3)
  4205c4:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4974 (discriminator 3)
  4205c8:	b4026b79 	cbz	x25, 425334 <_PyEval_EvalFrameDefault+0x8424>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4977
  4205cc:	f94037e0 	ldr	x0, [sp, #104]
  4205d0:	91019000 	add	x0, x0, #0x64
  4205d4:	b9400000 	ldr	w0, [x0]
  4205d8:	35ff83e0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4978 (discriminator 2)
  4205dc:	79401f00 	ldrh	w0, [x24, #14]
  4205e0:	3943a3e2 	ldrb	w2, [sp, #232]
  4205e4:	53087c19 	lsr	w25, w0, #8
  4205e8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4967 (discriminator 2)
  4205ec:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4978 (discriminator 2)
  4205f0:	2a020000 	orr	w0, w0, w2
  4205f4:	92401c03 	and	x3, x0, #0xff
  4205f8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4205fc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4984
  420600:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4981
  420604:	f9001e98 	str	x24, [x20, #56]
  420608:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4984
  42060c:	b5fe8480 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4986 (discriminator 2)
  420610:	f85f0380 	ldur	x0, [x28, #-16]
  420614:	f0001c3a 	adrp	x26, 7a7000 <frozenset_methods+0x190>
  420618:	9126835a 	add	x26, x26, #0x9a0
  42061c:	eb1a001f 	cmp	x0, x26
  420620:	54fe83e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4989 (discriminator 2)
  420624:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4988 (discriminator 2)
  420628:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4990 (discriminator 2)
  42062c:	aa1b03e0 	mov	x0, x27
  420630:	94010508 	bl	461a50 <PySequence_Tuple>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4991 (discriminator 2)
  420634:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4990 (discriminator 2)
  420638:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4991 (discriminator 2)
  42063c:	d1000420 	sub	x0, x1, #0x1
  420640:	f9000360 	str	x0, [x27]
  420644:	b50000a0 	cbnz	x0, 420658 <_PyEval_EvalFrameDefault+0x3748>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4991
  420648:	f9400761 	ldr	x1, [x27, #8]
  42064c:	aa1b03e0 	mov	x0, x27
  420650:	f9401821 	ldr	x1, [x1, #48]
  420654:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4992 (discriminator 3)
  420658:	f9400340 	ldr	x0, [x26]
  42065c:	d1000400 	sub	x0, x0, #0x1
  420660:	f9000340 	str	x0, [x26]
  420664:	b50000a0 	cbnz	x0, 420678 <_PyEval_EvalFrameDefault+0x3768>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4992
  420668:	f9400741 	ldr	x1, [x26, #8]
  42066c:	aa1a03e0 	mov	x0, x26
  420670:	f9401821 	ldr	x1, [x1, #48]
  420674:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4994 (discriminator 3)
  420678:	f81e8396 	stur	x22, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4993 (discriminator 3)
  42067c:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4995 (discriminator 3)
  420680:	b4026216 	cbz	x22, 4252c0 <_PyEval_EvalFrameDefault+0x83b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4998
  420684:	f94037e0 	ldr	x0, [sp, #104]
  420688:	91019000 	add	x0, x0, #0x64
  42068c:	b9400000 	ldr	w0, [x0]
  420690:	35ff7e20 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4999 (discriminator 2)
  420694:	79401f00 	ldrh	w0, [x24, #14]
  420698:	3943a3e2 	ldrb	w2, [sp, #232]
  42069c:	53087c19 	lsr	w25, w0, #8
  4206a0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4988 (discriminator 2)
  4206a4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4999 (discriminator 2)
  4206a8:	2a020000 	orr	w0, w0, w2
  4206ac:	92401c03 	and	x3, x0, #0xff
  4206b0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4206b4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206b8:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5002
  4206bc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5005
  4206c0:	52800000 	mov	w0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206c4:	4b190021 	sub	w1, w1, w25
  4206c8:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5002
  4206cc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206d0:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5005
  4206d4:	f9403be1 	ldr	x1, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206d8:	1a9f07fa 	cset	w26, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5004
  4206dc:	1a990729 	cinc	w9, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5005
  4206e0:	b4000041 	cbz	x1, 4206e8 <_PyEval_EvalFrameDefault+0x37d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5005 (discriminator 1)
  4206e4:	b9401020 	ldr	w0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5006 (discriminator 4)
  4206e8:	2a2903e1 	mvn	w1, w9
  4206ec:	f861db96 	ldr	x22, [x28, w1, sxtw #3]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770 (discriminator 4)
  4206f0:	f94006c1 	ldr	x1, [x22, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 4)
  4206f4:	f9405421 	ldr	x1, [x1, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5007 (discriminator 4)
  4206f8:	36fe7d21 	tbz	w1, #31, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5009 (discriminator 2)
  4206fc:	f940cac8 	ldr	x8, [x22, #400]
  420700:	b4fe7ce8 	cbz	x8, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5014 (discriminator 2)
  420704:	4b000120 	sub	w0, w9, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5012 (discriminator 2)
  420708:	4b0903e1 	neg	w1, w9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  42070c:	f9403be3 	ldr	x3, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5012 (discriminator 2)
  420710:	8b21cf9c 	add	x28, x28, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420714:	93407c02 	sxtw	x2, w0
  420718:	aa1c03e1 	mov	x1, x28
  42071c:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5012 (discriminator 2)
  420720:	b90073e9 	str	w9, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420724:	d63f0100 	blr	x8
  420728:	b94073e9 	ldr	w9, [sp, #112]
  42072c:	aa1c03fb 	mov	x27, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5011 (discriminator 2)
  420730:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420734:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5017 (discriminator 2)
  420738:	8b29cf82 	add	x2, x28, w9, sxtw #3
  42073c:	7100013f 	cmp	w9, #0x0
  420740:	540001cd 	b.le	420778 <_PyEval_EvalFrameDefault+0x3868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5018
  420744:	f9400360 	ldr	x0, [x27]
  420748:	f9400001 	ldr	x1, [x0]
  42074c:	d1000421 	sub	x1, x1, #0x1
  420750:	f9000001 	str	x1, [x0]
  420754:	b50000c1 	cbnz	x1, 42076c <_PyEval_EvalFrameDefault+0x385c>
  420758:	f9400401 	ldr	x1, [x0, #8]
  42075c:	f9003be2 	str	x2, [sp, #112]
  420760:	f9401821 	ldr	x1, [x1, #48]
  420764:	d63f0020 	blr	x1
  420768:	f9403be2 	ldr	x2, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5017 (discriminator 3)
  42076c:	9100237b 	add	x27, x27, #0x8
  420770:	eb02037f 	cmp	x27, x2
  420774:	54fffe81 	b.ne	420744 <_PyEval_EvalFrameDefault+0x3834>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5020
  420778:	f94002c0 	ldr	x0, [x22]
  42077c:	d1000400 	sub	x0, x0, #0x1
  420780:	f90002c0 	str	x0, [x22]
  420784:	b50000a0 	cbnz	x0, 420798 <_PyEval_EvalFrameDefault+0x3888>
  420788:	f94006c1 	ldr	x1, [x22, #8]
  42078c:	aa1603e0 	mov	x0, x22
  420790:	f9401821 	ldr	x1, [x1, #48]
  420794:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5021 (discriminator 3)
  420798:	51000740 	sub	w0, w26, #0x1
  42079c:	93407c00 	sxtw	x0, w0
  4207a0:	8b000f9c 	add	x28, x28, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5022 (discriminator 3)
  4207a4:	f81f8399 	stur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5023 (discriminator 3)
  4207a8:	b4025cf9 	cbz	x25, 425344 <_PyEval_EvalFrameDefault+0x8434>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5026
  4207ac:	f94037e0 	ldr	x0, [sp, #104]
  4207b0:	91019000 	add	x0, x0, #0x64
  4207b4:	b9400000 	ldr	w0, [x0]
  4207b8:	35ff74c0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5027 (discriminator 2)
  4207bc:	79401f00 	ldrh	w0, [x24, #14]
  4207c0:	3943a3e2 	ldrb	w2, [sp, #232]
  4207c4:	53087c19 	lsr	w25, w0, #8
  4207c8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5011 (discriminator 2)
  4207cc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5015 (discriminator 2)
  4207d0:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5027 (discriminator 2)
  4207d4:	2a020000 	orr	w0, w0, w2
  4207d8:	92401c03 	and	x3, x0, #0xff
  4207dc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4207e0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5034
  4207e4:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5030
  4207e8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5034
  4207ec:	4b190000 	sub	w0, w0, w25
  4207f0:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5030
  4207f4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5034
  4207f8:	f100001f 	cmp	x0, #0x0
  4207fc:	1a9f07e0 	cset	w0, ne	// ne = any
  420800:	b90083e0 	str	w0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5035
  420804:	1a990724 	cinc	w4, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5036
  420808:	7100049f 	cmp	w4, #0x1
  42080c:	54fe7481 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5037 (discriminator 2)
  420810:	f85f039a 	ldur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5038 (discriminator 2)
  420814:	90001c20 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
  420818:	911fa000 	add	x0, x0, #0x7e8
  42081c:	f9400741 	ldr	x1, [x26, #8]
  420820:	eb00003f 	cmp	x1, x0
  420824:	54fe73c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  420828:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5039
  42082c:	b9401001 	ldr	w1, [x0, #16]
  420830:	7100203f 	cmp	w1, #0x8
  420834:	54fe7341 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  420838:	b94022a1 	ldr	w1, [x21, #32]
PyCFunction_GET_FUNCTION():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:41 (discriminator 2)
  42083c:	f9400405 	ldr	x5, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5041 (discriminator 2)
  420840:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  420844:	51000420 	sub	w0, w1, #0x1
  420848:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  42084c:	7100003f 	cmp	w1, #0x0
  420850:	5402522d 	b.le	425294 <_PyEval_EvalFrameDefault+0x8384>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5048
  420854:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5049
  420858:	f9400f40 	ldr	x0, [x26, #24]
  42085c:	aa1b03e1 	mov	x1, x27
  420860:	d63f00a0 	blr	x5
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420864:	b94022a3 	ldr	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5053
  420868:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5049
  42086c:	aa0003f6 	mov	x22, x0
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420870:	11000463 	add	w3, w3, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5053
  420874:	d1000420 	sub	x0, x1, #0x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420878:	b90022a3 	str	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5053
  42087c:	f9000360 	str	x0, [x27]
  420880:	b50000a0 	cbnz	x0, 420894 <_PyEval_EvalFrameDefault+0x3984>
  420884:	f9400761 	ldr	x1, [x27, #8]
  420888:	aa1b03e0 	mov	x0, x27
  42088c:	f9401821 	ldr	x1, [x1, #48]
  420890:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5054 (discriminator 3)
  420894:	f9400340 	ldr	x0, [x26]
  420898:	d1000400 	sub	x0, x0, #0x1
  42089c:	f9000340 	str	x0, [x26]
  4208a0:	b50000a0 	cbnz	x0, 4208b4 <_PyEval_EvalFrameDefault+0x39a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5054
  4208a4:	f9400741 	ldr	x1, [x26, #8]
  4208a8:	aa1a03e0 	mov	x0, x26
  4208ac:	f9401821 	ldr	x1, [x1, #48]
  4208b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5055 (discriminator 3)
  4208b4:	b94083e0 	ldr	w0, [sp, #128]
  4208b8:	5100081a 	sub	w26, w0, #0x2
  4208bc:	8b3acf9c 	add	x28, x28, w26, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5056 (discriminator 3)
  4208c0:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5057 (discriminator 3)
  4208c4:	b40232b6 	cbz	x22, 424f18 <_PyEval_EvalFrameDefault+0x8008>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5060
  4208c8:	f94037e0 	ldr	x0, [sp, #104]
  4208cc:	91019000 	add	x0, x0, #0x64
  4208d0:	b9400000 	ldr	w0, [x0]
  4208d4:	35ff6c00 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5061 (discriminator 2)
  4208d8:	79401f00 	ldrh	w0, [x24, #14]
  4208dc:	3943a3e2 	ldrb	w2, [sp, #232]
  4208e0:	53087c19 	lsr	w25, w0, #8
  4208e4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5041 (discriminator 2)
  4208e8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5061 (discriminator 2)
  4208ec:	2a020000 	orr	w0, w0, w2
  4208f0:	92401c03 	and	x3, x0, #0xff
  4208f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4208f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5068
  4208fc:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  420900:	90001c20 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5064
  420904:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5068
  420908:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  42090c:	911fa000 	add	x0, x0, #0x7e8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5068
  420910:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  420914:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  420918:	1a990728 	cinc	w8, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5070
  42091c:	2a2803e1 	mvn	w1, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5068
  420920:	1a9f07e2 	cset	w2, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5070
  420924:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5068
  420928:	b90083e2 	str	w2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  42092c:	f9400741 	ldr	x1, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5064
  420930:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  420934:	eb00003f 	cmp	x1, x0
  420938:	54fe6b21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  42093c:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5072
  420940:	b9401001 	ldr	w1, [x0, #16]
  420944:	7102003f 	cmp	w1, #0x80
  420948:	54fe6aa1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5079
  42094c:	f9400405 	ldr	x5, [x0, #8]
  420950:	f9400f40 	ldr	x0, [x26, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5077
  420954:	4b0803fb 	neg	w27, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5079
  420958:	93407d02 	sxtw	x2, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5077
  42095c:	8b3bcf9b 	add	x27, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5079
  420960:	aa1b03e1 	mov	x1, x27
  420964:	b900bbe8 	str	w8, [sp, #184]
  420968:	aa1b03fc 	mov	x28, x27
  42096c:	d63f00a0 	blr	x5
PyCFunction_GET_SELF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  420970:	b940bbe8 	ldr	w8, [sp, #184]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5075
  420974:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5079
  420978:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5086
  42097c:	8b28cf79 	add	x25, x27, w8, sxtw #3
  420980:	7100011f 	cmp	w8, #0x0
  420984:	5400018d 	b.le	4209b4 <_PyEval_EvalFrameDefault+0x3aa4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5087
  420988:	f9400380 	ldr	x0, [x28]
  42098c:	f9400001 	ldr	x1, [x0]
  420990:	d1000421 	sub	x1, x1, #0x1
  420994:	f9000001 	str	x1, [x0]
  420998:	b5000081 	cbnz	x1, 4209a8 <_PyEval_EvalFrameDefault+0x3a98>
  42099c:	f9400401 	ldr	x1, [x0, #8]
  4209a0:	f9401821 	ldr	x1, [x1, #48]
  4209a4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5086 (discriminator 3)
  4209a8:	9100239c 	add	x28, x28, #0x8
  4209ac:	eb19039f 	cmp	x28, x25
  4209b0:	54fffec1 	b.ne	420988 <_PyEval_EvalFrameDefault+0x3a78>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5089
  4209b4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5091
  4209b8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5089
  4209bc:	51000821 	sub	w1, w1, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5091
  4209c0:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5089
  4209c4:	8b21cf66 	add	x6, x27, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5090
  4209c8:	910020dc 	add	x28, x6, #0x8
  4209cc:	f821db76 	str	x22, [x27, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5091
  4209d0:	f9000340 	str	x0, [x26]
  4209d4:	b50000a0 	cbnz	x0, 4209e8 <_PyEval_EvalFrameDefault+0x3ad8>
  4209d8:	f9400741 	ldr	x1, [x26, #8]
  4209dc:	aa1a03e0 	mov	x0, x26
  4209e0:	f9401821 	ldr	x1, [x1, #48]
  4209e4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5092 (discriminator 3)
  4209e8:	b4024ff6 	cbz	x22, 4253e4 <_PyEval_EvalFrameDefault+0x84d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5100
  4209ec:	f94037e0 	ldr	x0, [sp, #104]
  4209f0:	91019000 	add	x0, x0, #0x64
  4209f4:	b9400000 	ldr	w0, [x0]
  4209f8:	35ff62e0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5101 (discriminator 2)
  4209fc:	79401f00 	ldrh	w0, [x24, #14]
  420a00:	3943a3e2 	ldrb	w2, [sp, #232]
  420a04:	53087c19 	lsr	w25, w0, #8
  420a08:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5075 (discriminator 2)
  420a0c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5101 (discriminator 2)
  420a10:	2a020000 	orr	w0, w0, w2
  420a14:	92401c03 	and	x3, x0, #0xff
  420a18:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420a1c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2450
  420a20:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2447
  420a24:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420a28:	f9400740 	ldr	x0, [x26, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2453
  420a2c:	f9402801 	ldr	x1, [x0, #80]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2447
  420a30:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2453
  420a34:	b4024901 	cbz	x1, 425354 <_PyEval_EvalFrameDefault+0x8444>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2454
  420a38:	f9400421 	ldr	x1, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2457
  420a3c:	b40248c1 	cbz	x1, 425354 <_PyEval_EvalFrameDefault+0x8444>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2458
  420a40:	aa1a03e0 	mov	x0, x26
  420a44:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2459
  420a48:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2458
  420a4c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2459
  420a50:	d1000420 	sub	x0, x1, #0x1
  420a54:	f9000340 	str	x0, [x26]
  420a58:	b50000a0 	cbnz	x0, 420a6c <_PyEval_EvalFrameDefault+0x3b5c>
  420a5c:	f9400741 	ldr	x1, [x26, #8]
  420a60:	aa1a03e0 	mov	x0, x26
  420a64:	f9401821 	ldr	x1, [x1, #48]
  420a68:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2460 (discriminator 3)
  420a6c:	b402d4b6 	cbz	x22, 426500 <_PyEval_EvalFrameDefault+0x95f0>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420a70:	f94006c0 	ldr	x0, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2475
  420a74:	f9402801 	ldr	x1, [x0, #80]
  420a78:	b402d241 	cbz	x1, 4264c0 <_PyEval_EvalFrameDefault+0x95b0>
  420a7c:	f9400821 	ldr	x1, [x1, #16]
  420a80:	b402d201 	cbz	x1, 4264c0 <_PyEval_EvalFrameDefault+0x95b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2488
  420a84:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2487
  420a88:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2488
  420a8c:	53087c19 	lsr	w25, w0, #8
  420a90:	910442e1 	add	x1, x23, #0x110
  420a94:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2447
  420a98:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2488
  420a9c:	2a020000 	orr	w0, w0, w2
  420aa0:	92401c03 	and	x3, x0, #0xff
  420aa4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420aa8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2495
  420aac:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2498
  420ab0:	b0001be2 	adrp	x2, 79d000 <BaseException_getset+0xc8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2491
  420ab4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2498
  420ab8:	911d2042 	add	x2, x2, #0x748
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420abc:	f9400401 	ldr	x1, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2491
  420ac0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2498
  420ac4:	eb02003f 	cmp	x1, x2
  420ac8:	54024740 	b.eq	4253b0 <_PyEval_EvalFrameDefault+0x84a0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2504
  420acc:	f9402822 	ldr	x2, [x1, #80]
  420ad0:	b40222c2 	cbz	x2, 424f28 <_PyEval_EvalFrameDefault+0x8018>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2505
  420ad4:	f9400842 	ldr	x2, [x2, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2508
  420ad8:	b4022282 	cbz	x2, 424f28 <_PyEval_EvalFrameDefault+0x8018>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2509
  420adc:	d63f0040 	blr	x2
  420ae0:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2510
  420ae4:	b402ff00 	cbz	x0, 426ac4 <_PyEval_EvalFrameDefault+0x9bb4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2522
  420ae8:	9401e242 	bl	4993f0 <_PyCoro_GetAwaitableIter>
  420aec:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2523
  420af0:	b402fcc0 	cbz	x0, 426a88 <_PyEval_EvalFrameDefault+0x9b78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2533
  420af4:	f9400340 	ldr	x0, [x26]
  420af8:	d1000400 	sub	x0, x0, #0x1
  420afc:	f9000340 	str	x0, [x26]
  420b00:	b50000a0 	cbnz	x0, 420b14 <_PyEval_EvalFrameDefault+0x3c04>
  420b04:	f9400741 	ldr	x1, [x26, #8]
  420b08:	aa1a03e0 	mov	x0, x26
  420b0c:	f9401821 	ldr	x1, [x1, #48]
  420b10:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2537 (discriminator 3)
  420b14:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2539 (discriminator 3)
  420b18:	79400260 	ldrh	w0, [x19]
  420b1c:	53087c19 	lsr	w25, w0, #8
  420b20:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2537 (discriminator 3)
  420b24:	f80084d6 	str	x22, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2539 (discriminator 3)
  420b28:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2537 (discriminator 3)
  420b2c:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2491 (discriminator 3)
  420b30:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2539 (discriminator 3)
  420b34:	2a020000 	orr	w0, w0, w2
  420b38:	92401c03 	and	x3, x0, #0xff
  420b3c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420b40:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4522
  420b44:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4519
  420b48:	f9001e98 	str	x24, [x20, #56]
  420b4c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4522
  420b50:	71003c1f 	cmp	w0, #0xf
  420b54:	540005e8 	b.hi	420c10 <_PyEval_EvalFrameDefault+0x3d00>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4524
  420b58:	f9403fe1 	ldr	x1, [sp, #120]
  420b5c:	8b39cc21 	add	x1, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4526
  420b60:	f85f8380 	ldur	x0, [x28, #-8]
  420b64:	f9400c22 	ldr	x2, [x1, #24]
  420b68:	aa1803e1 	mov	x1, x24
  420b6c:	94069f59 	bl	5c88d0 <_Py_Specialize_LoadMethod>
  420b70:	37f9f7a0 	tbnz	w0, #31, 424a64 <_PyEval_EvalFrameDefault+0x7b54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4530
  420b74:	39400301 	ldrb	w1, [x24]
  420b78:	3943a3e3 	ldrb	w3, [sp, #232]
  420b7c:	910442e0 	add	x0, x23, #0x110
  420b80:	2a010063 	orr	w3, w3, w1
  420b84:	93407c63 	sxtw	x3, w3
  420b88:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  420b8c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4542
  420b90:	f85f8384 	ldur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4547
  420b94:	b9400701 	ldr	w1, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4539
  420b98:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420b9c:	f9400480 	ldr	x0, [x4, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4547
  420ba0:	b9418002 	ldr	w2, [x0, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4539
  420ba4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4547
  420ba8:	6b01005f 	cmp	w2, w1
  420bac:	54fe5781 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4550
  420bb0:	f85e8081 	ldur	x1, [x4, #-24]
  420bb4:	b5fe5741 	cbnz	x1, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4552 (discriminator 2)
  420bb8:	f941b401 	ldr	x1, [x0, #872]
  420bbc:	b840a300 	ldur	w0, [x24, #10]
  420bc0:	b9400c21 	ldr	w1, [x1, #12]
  420bc4:	6b00003f 	cmp	w1, w0
  420bc8:	54fe56a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
read_obj():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:438
  420bcc:	f840e303 	ldur	x3, [x24, #14]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4562
  420bd0:	79402f00 	ldrh	w0, [x24, #22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4560
  420bd4:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4562
  420bd8:	53087c19 	lsr	w25, w0, #8
  420bdc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4561
  420be0:	91005b18 	add	x24, x24, #0x16
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  420be4:	f9400068 	ldr	x8, [x3]
  420be8:	91000508 	add	x8, x8, #0x1
  420bec:	f9000068 	str	x8, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4559
  420bf0:	f81f8383 	stur	x3, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4560
  420bf4:	f8008444 	str	x4, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4562
  420bf8:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4560
  420bfc:	aa0203fc 	mov	x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4562
  420c00:	2a030000 	orr	w0, w0, w3
  420c04:	92401c03 	and	x3, x0, #0xff
  420c08:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420c0c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4534
  420c10:	51004000 	sub	w0, w0, #0x10
  420c14:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4484
  420c18:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4483
  420c1c:	f9403fe0 	ldr	x0, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4487
  420c20:	910323e2 	add	x2, sp, #0xc8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4483
  420c24:	8b39cc05 	add	x5, x0, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4487
  420c28:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4485
  420c2c:	f90067ff 	str	xzr, [sp, #200]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4487
  420c30:	aa1603e0 	mov	x0, x22
  420c34:	9402cb9b 	bl	4d3aa0 <_PyObject_GetMethod>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4489
  420c38:	f94067e1 	ldr	x1, [sp, #200]
  420c3c:	b402faa1 	cbz	x1, 426b90 <_PyEval_EvalFrameDefault+0x9c80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1792
  420c40:	9100239a 	add	x26, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4494
  420c44:	340056c0 	cbz	w0, 42171c <_PyEval_EvalFrameDefault+0x480c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4500
  420c48:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4516
  420c4c:	79402a60 	ldrh	w0, [x19, #20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4501
  420c50:	f9000396 	str	x22, [x28]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4516
  420c54:	53087c19 	lsr	w25, w0, #8
  420c58:	910442e1 	add	x1, x23, #0x110
  420c5c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4515
  420c60:	91005278 	add	x24, x19, #0x14
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4516
  420c64:	aa1a03fc 	mov	x28, x26
  420c68:	2a020000 	orr	w0, w0, w2
  420c6c:	92401c03 	and	x3, x0, #0xff
  420c70:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420c74:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4569
  420c78:	f85f8384 	ldur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4573
  420c7c:	b9400700 	ldr	w0, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4565
  420c80:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4573
  420c84:	f9400481 	ldr	x1, [x4, #8]
  420c88:	b9418021 	ldr	w1, [x1, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4565
  420c8c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4573
  420c90:	6b00003f 	cmp	w1, w0
  420c94:	54fe5041 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4577
  420c98:	79801300 	ldrsh	x0, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4582
  420c9c:	f8606880 	ldr	x0, [x4, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4583
  420ca0:	b4fe4fe0 	cbz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4584 (discriminator 2)
  420ca4:	f9401001 	ldr	x1, [x0, #32]
  420ca8:	b840a300 	ldur	w0, [x24, #10]
  420cac:	b9400c21 	ldr	w1, [x1, #12]
  420cb0:	6b00003f 	cmp	w1, w0
  420cb4:	54fe4f41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
read_obj():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:438
  420cb8:	f840e303 	ldur	x3, [x24, #14]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4594
  420cbc:	79402f00 	ldrh	w0, [x24, #22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4592
  420cc0:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4594
  420cc4:	53087c19 	lsr	w25, w0, #8
  420cc8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4593
  420ccc:	91005b18 	add	x24, x24, #0x16
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  420cd0:	f9400068 	ldr	x8, [x3]
  420cd4:	91000508 	add	x8, x8, #0x1
  420cd8:	f9000068 	str	x8, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4591
  420cdc:	f81f8383 	stur	x3, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4592
  420ce0:	f8008444 	str	x4, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4594
  420ce4:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4592
  420ce8:	aa0203fc 	mov	x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4594
  420cec:	2a030000 	orr	w0, w0, w3
  420cf0:	92401c03 	and	x3, x0, #0xff
  420cf4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420cf8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4599
  420cfc:	f85f8388 	ldur	x8, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4603
  420d00:	b9400700 	ldr	w0, [x24, #4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4597
  420d04:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4603
  420d08:	f9400501 	ldr	x1, [x8, #8]
  420d0c:	b9418021 	ldr	w1, [x1, #384]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4597
  420d10:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4603
  420d14:	6b00003f 	cmp	w1, w0
  420d18:	54fe4c21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
read_obj():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:438 (discriminator 2)
  420d1c:	f840e303 	ldur	x3, [x24, #14]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4613 (discriminator 2)
  420d20:	79402f00 	ldrh	w0, [x24, #22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4611 (discriminator 2)
  420d24:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4613 (discriminator 2)
  420d28:	53087c19 	lsr	w25, w0, #8
  420d2c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4612 (discriminator 2)
  420d30:	91005b18 	add	x24, x24, #0x16
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  420d34:	f9400064 	ldr	x4, [x3]
  420d38:	91000484 	add	x4, x4, #0x1
  420d3c:	f9000064 	str	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4610 (discriminator 2)
  420d40:	f81f8383 	stur	x3, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4611 (discriminator 2)
  420d44:	f8008448 	str	x8, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4613 (discriminator 2)
  420d48:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4611 (discriminator 2)
  420d4c:	aa0203fc 	mov	x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4613 (discriminator 2)
  420d50:	2a030000 	orr	w0, w0, w3
  420d54:	92401c03 	and	x3, x0, #0xff
  420d58:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420d5c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2127
  420d60:	91000b13 	add	x19, x24, #0x2
  420d64:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2129
  420d68:	f85f8f9a 	ldr	x26, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2130
  420d6c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2131
  420d70:	aa1a03e1 	mov	x1, x26
  420d74:	aa1b03e0 	mov	x0, x27
  420d78:	9400fafe 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2132
  420d7c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2131
  420d80:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2132
  420d84:	d1000420 	sub	x0, x1, #0x1
  420d88:	f9000360 	str	x0, [x27]
  420d8c:	b50000a0 	cbnz	x0, 420da0 <_PyEval_EvalFrameDefault+0x3e90>
  420d90:	f9400761 	ldr	x1, [x27, #8]
  420d94:	aa1b03e0 	mov	x0, x27
  420d98:	f9401821 	ldr	x1, [x1, #48]
  420d9c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2133 (discriminator 3)
  420da0:	f9400340 	ldr	x0, [x26]
  420da4:	d1000400 	sub	x0, x0, #0x1
  420da8:	f9000340 	str	x0, [x26]
  420dac:	b50000a0 	cbnz	x0, 420dc0 <_PyEval_EvalFrameDefault+0x3eb0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2133
  420db0:	f9400741 	ldr	x1, [x26, #8]
  420db4:	aa1a03e0 	mov	x0, x26
  420db8:	f9401821 	ldr	x1, [x1, #48]
  420dbc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2134 (discriminator 3)
  420dc0:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2135 (discriminator 3)
  420dc4:	b401e596 	cbz	x22, 424a74 <_PyEval_EvalFrameDefault+0x7b64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2138
  420dc8:	79401260 	ldrh	w0, [x19, #8]
  420dcc:	3943a3e2 	ldrb	w2, [sp, #232]
  420dd0:	53087c19 	lsr	w25, w0, #8
  420dd4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2137
  420dd8:	91002278 	add	x24, x19, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2138
  420ddc:	2a020000 	orr	w0, w0, w2
  420de0:	92401c03 	and	x3, x0, #0xff
  420de4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420de8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2143
  420dec:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2141
  420df0:	f9001e98 	str	x24, [x20, #56]
  420df4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2143
  420df8:	71003c1f 	cmp	w0, #0xf
  420dfc:	54014a88 	b.hi	42374c <_PyEval_EvalFrameDefault+0x683c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2147
  420e00:	aa1803e2 	mov	x2, x24
  420e04:	a97f0780 	ldp	x0, x1, [x28, #-16]
  420e08:	94069fb6 	bl	5c8ce0 <_Py_Specialize_BinarySubscr>
  420e0c:	37f9eba0 	tbnz	w0, #31, 424b80 <_PyEval_EvalFrameDefault+0x7c70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2151
  420e10:	39400301 	ldrb	w1, [x24]
  420e14:	3943a3e3 	ldrb	w3, [sp, #232]
  420e18:	910442e0 	add	x0, x23, #0x110
  420e1c:	2a010063 	orr	w3, w3, w1
  420e20:	93407c63 	sxtw	x3, w3
  420e24:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  420e28:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5484
  420e2c:	f9001e98 	str	x24, [x20, #56]
  420e30:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5489
  420e34:	d2800018 	mov	x24, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5486
  420e38:	71000f3f 	cmp	w25, #0x3
  420e3c:	54000061 	b.ne	420e48 <_PyEval_EvalFrameDefault+0x3f38>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5487
  420e40:	f85f8398 	ldur	x24, [x28, #-8]
  420e44:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5490
  420e48:	a97f6f99 	ldp	x25, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5492
  420e4c:	aa1803e2 	mov	x2, x24
  420e50:	aa1b03e1 	mov	x1, x27
  420e54:	aa1903e0 	mov	x0, x25
  420e58:	9402fe8a 	bl	4e0880 <PySlice_New>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5493
  420e5c:	f9400321 	ldr	x1, [x25]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5492
  420e60:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5490
  420e64:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5493
  420e68:	d1000420 	sub	x0, x1, #0x1
  420e6c:	f9000320 	str	x0, [x25]
  420e70:	b50000a0 	cbnz	x0, 420e84 <_PyEval_EvalFrameDefault+0x3f74>
  420e74:	f9400721 	ldr	x1, [x25, #8]
  420e78:	aa1903e0 	mov	x0, x25
  420e7c:	f9401821 	ldr	x1, [x1, #48]
  420e80:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5494 (discriminator 3)
  420e84:	f9400360 	ldr	x0, [x27]
  420e88:	d1000400 	sub	x0, x0, #0x1
  420e8c:	f9000360 	str	x0, [x27]
  420e90:	b50000a0 	cbnz	x0, 420ea4 <_PyEval_EvalFrameDefault+0x3f94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5494
  420e94:	f9400761 	ldr	x1, [x27, #8]
  420e98:	aa1b03e0 	mov	x0, x27
  420e9c:	f9401821 	ldr	x1, [x1, #48]
  420ea0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5495 (discriminator 3)
  420ea4:	b4000138 	cbz	x24, 420ec8 <_PyEval_EvalFrameDefault+0x3fb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5495 (discriminator 1)
  420ea8:	f9400300 	ldr	x0, [x24]
  420eac:	d1000400 	sub	x0, x0, #0x1
  420eb0:	f9000300 	str	x0, [x24]
  420eb4:	b50000a0 	cbnz	x0, 420ec8 <_PyEval_EvalFrameDefault+0x3fb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5495
  420eb8:	f9400701 	ldr	x1, [x24, #8]
  420ebc:	aa1803e0 	mov	x0, x24
  420ec0:	f9401821 	ldr	x1, [x1, #48]
  420ec4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5496 (discriminator 5)
  420ec8:	f81f039a 	stur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5497 (discriminator 5)
  420ecc:	b40306fa 	cbz	x26, 426fa8 <_PyEval_EvalFrameDefault+0xa098>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5499
  420ed0:	79400260 	ldrh	w0, [x19]
  420ed4:	3943a3e2 	ldrb	w2, [sp, #232]
  420ed8:	53087c19 	lsr	w25, w0, #8
  420edc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5490
  420ee0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5484
  420ee4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5499
  420ee8:	2a020000 	orr	w0, w0, w2
  420eec:	92401c03 	and	x3, x0, #0xff
  420ef0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420ef4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5502
  420ef8:	f9001e98 	str	x24, [x20, #56]
  420efc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5508
  420f00:	12000722 	and	w2, w25, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5511
  420f04:	d2800018 	mov	x24, #0x0                   	// #0
  420f08:	36100079 	tbz	w25, #2, 420f14 <_PyEval_EvalFrameDefault+0x4004>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5511 (discriminator 1)
  420f0c:	f85f8398 	ldur	x24, [x28, #-8]
  420f10:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5512 (discriminator 4)
  420f14:	51000442 	sub	w2, w2, #0x1
  420f18:	f85f839b 	ldur	x27, [x28, #-8]
  420f1c:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5515 (discriminator 4)
  420f20:	7100085f 	cmp	w2, #0x2
  420f24:	54000208 	b.hi	420f64 <_PyEval_EvalFrameDefault+0x4054>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5531 (discriminator 4)
  420f28:	9124c2e3 	add	x3, x23, #0x930
  420f2c:	aa1b03e0 	mov	x0, x27
  420f30:	f8625862 	ldr	x2, [x3, w2, uxtw #3]
  420f34:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5532 (discriminator 4)
  420f38:	f9400362 	ldr	x2, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5531 (discriminator 4)
  420f3c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5532 (discriminator 4)
  420f40:	d1000440 	sub	x0, x2, #0x1
  420f44:	f9000360 	str	x0, [x27]
  420f48:	b50000a0 	cbnz	x0, 420f5c <_PyEval_EvalFrameDefault+0x404c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5532
  420f4c:	f9400762 	ldr	x2, [x27, #8]
  420f50:	aa1b03e0 	mov	x0, x27
  420f54:	f9401842 	ldr	x2, [x2, #48]
  420f58:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5533 (discriminator 3)
  420f5c:	aa1a03fb 	mov	x27, x26
  420f60:	b40302ba 	cbz	x26, 426fb4 <_PyEval_EvalFrameDefault+0xa0a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5545
  420f64:	f9400762 	ldr	x2, [x27, #8]
  420f68:	d0001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
  420f6c:	f100031f 	cmp	x24, #0x0
  420f70:	9105c000 	add	x0, x0, #0x170
  420f74:	fa400040 	ccmp	x2, x0, #0x0, eq	// eq = none
  420f78:	54000300 	b.eq	420fd8 <_PyEval_EvalFrameDefault+0x40c8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5550
  420f7c:	aa1803e1 	mov	x1, x24
  420f80:	aa1b03e0 	mov	x0, x27
  420f84:	9400e4e3 	bl	45a310 <PyObject_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5551
  420f88:	f9400362 	ldr	x2, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5550
  420f8c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5551
  420f90:	d1000440 	sub	x0, x2, #0x1
  420f94:	f9000360 	str	x0, [x27]
  420f98:	b50000a0 	cbnz	x0, 420fac <_PyEval_EvalFrameDefault+0x409c>
  420f9c:	f9400762 	ldr	x2, [x27, #8]
  420fa0:	aa1b03e0 	mov	x0, x27
  420fa4:	f9401842 	ldr	x2, [x2, #48]
  420fa8:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5552 (discriminator 3)
  420fac:	b4000138 	cbz	x24, 420fd0 <_PyEval_EvalFrameDefault+0x40c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5552 (discriminator 1)
  420fb0:	f9400300 	ldr	x0, [x24]
  420fb4:	d1000400 	sub	x0, x0, #0x1
  420fb8:	f9000300 	str	x0, [x24]
  420fbc:	b50000a0 	cbnz	x0, 420fd0 <_PyEval_EvalFrameDefault+0x40c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5552
  420fc0:	f9400702 	ldr	x2, [x24, #8]
  420fc4:	aa1803e0 	mov	x0, x24
  420fc8:	f9401841 	ldr	x1, [x2, #48]
  420fcc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5553 (discriminator 5)
  420fd0:	aa1a03fb 	mov	x27, x26
  420fd4:	b401927a 	cbz	x26, 424220 <_PyEval_EvalFrameDefault+0x7310>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5559
  420fd8:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5558
  420fdc:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5559
  420fe0:	53087c19 	lsr	w25, w0, #8
  420fe4:	910442e1 	add	x1, x23, #0x110
  420fe8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5502
  420fec:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5559
  420ff0:	2a020000 	orr	w0, w0, w2
  420ff4:	92401c03 	and	x3, x0, #0xff
  420ff8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420ffc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4075
  421000:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4076
  421004:	f0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4074
  421008:	f9001e98 	str	x24, [x20, #56]
  42100c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4076
  421010:	91390000 	add	x0, x0, #0xe40
  421014:	eb0002df 	cmp	x22, x0
  421018:	5402fbe0 	b.eq	426f94 <_PyEval_EvalFrameDefault+0xa084>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4079
  42101c:	f0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  421020:	91388000 	add	x0, x0, #0xe20
  421024:	eb0002df 	cmp	x22, x0
  421028:	5402fac0 	b.eq	426f80 <_PyEval_EvalFrameDefault+0xa070>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4084
  42102c:	aa1603e0 	mov	x0, x22
  421030:	9402cf3c 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4085
  421034:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4084
  421038:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4085
  42103c:	d1000420 	sub	x0, x1, #0x1
  421040:	f90002c0 	str	x0, [x22]
  421044:	b50000a0 	cbnz	x0, 421058 <_PyEval_EvalFrameDefault+0x4148>
  421048:	f94006c1 	ldr	x1, [x22, #8]
  42104c:	aa1603e0 	mov	x0, x22
  421050:	f9401821 	ldr	x1, [x1, #48]
  421054:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4086 (discriminator 3)
  421058:	7100035f 	cmp	w26, #0x0
  42105c:	54018e8d 	b.le	42422c <_PyEval_EvalFrameDefault+0x731c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4087
  421060:	8b39c678 	add	x24, x19, w25, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4094 (discriminator 12)
  421064:	79400300 	ldrh	w0, [x24]
  421068:	3943a3e2 	ldrb	w2, [sp, #232]
  42106c:	53087c19 	lsr	w25, w0, #8
  421070:	910442e1 	add	x1, x23, #0x110
  421074:	2a020000 	orr	w0, w0, w2
  421078:	92401c03 	and	x3, x0, #0xff
  42107c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421080:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4098
  421084:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4099
  421088:	90001c21 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4097
  42108c:	f9001e98 	str	x24, [x20, #56]
  421090:	91000b16 	add	x22, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4099
  421094:	910c4021 	add	x1, x1, #0x310
  421098:	eb01001f 	cmp	x0, x1
  42109c:	5402da20 	b.eq	426be0 <_PyEval_EvalFrameDefault+0x9cd0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4100
  4210a0:	f9400001 	ldr	x1, [x0]
  4210a4:	d1000421 	sub	x1, x1, #0x1
  4210a8:	f9000001 	str	x1, [x0]
  4210ac:	b5000081 	cbnz	x1, 4210bc <_PyEval_EvalFrameDefault+0x41ac>
  4210b0:	f9400401 	ldr	x1, [x0, #8]
  4210b4:	f9401821 	ldr	x1, [x1, #48]
  4210b8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4102 (discriminator 3)
  4210bc:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4101 (discriminator 3)
  4210c0:	4b1903e0 	neg	w0, w25
  4210c4:	937f7c00 	sbfiz	x0, x0, #1, #32
  4210c8:	8b0002d3 	add	x19, x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4102 (discriminator 3)
  4210cc:	91019021 	add	x1, x1, #0x64
  4210d0:	b9400021 	ldr	w1, [x1]
  4210d4:	35ff2c01 	cbnz	w1, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4103 (discriminator 2)
  4210d8:	78606ac0 	ldrh	w0, [x22, x0]
  4210dc:	3943a3e2 	ldrb	w2, [sp, #232]
  4210e0:	53087c19 	lsr	w25, w0, #8
  4210e4:	910442e1 	add	x1, x23, #0x110
  4210e8:	aa1303f8 	mov	x24, x19
  4210ec:	2a020000 	orr	w0, w0, w2
  4210f0:	92401c03 	and	x3, x0, #0xff
  4210f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4210f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1775
  4210fc:	91000b13 	add	x19, x24, #0x2
  421100:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1779
  421104:	f94037e0 	ldr	x0, [sp, #104]
  421108:	91019000 	add	x0, x0, #0x64
  42110c:	b9400000 	ldr	w0, [x0]
  421110:	7100001f 	cmp	w0, #0x0
  421114:	7a411b20 	ccmp	w25, #0x1, #0x0, ne	// ne = any
  421118:	54ff29ed 	b.le	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1782
  42111c:	79400260 	ldrh	w0, [x19]
  421120:	3943a3e2 	ldrb	w2, [sp, #232]
  421124:	53087c19 	lsr	w25, w0, #8
  421128:	910442e1 	add	x1, x23, #0x110
  42112c:	aa1303f8 	mov	x24, x19
  421130:	2a020000 	orr	w0, w0, w2
  421134:	92401c03 	and	x3, x0, #0xff
  421138:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42113c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1787
  421140:	8b39ce80 	add	x0, x20, w25, sxtw #3
  421144:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1785
  421148:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1787
  42114c:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1785
  421150:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1788
  421154:	b4017d81 	cbz	x1, 424104 <_PyEval_EvalFrameDefault+0x71f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  421158:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1793
  42115c:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1792
  421160:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1793
  421164:	53087c19 	lsr	w25, w0, #8
  421168:	910442e2 	add	x2, x23, #0x110
  42116c:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  421170:	91000463 	add	x3, x3, #0x1
  421174:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1792
  421178:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1793
  42117c:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1792
  421180:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1793
  421184:	2a010000 	orr	w0, w0, w1
  421188:	92401c03 	and	x3, x0, #0xff
  42118c:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  421190:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5651
  421194:	f9401280 	ldr	x0, [x20, #32]
  421198:	f9404be1 	ldr	x1, [sp, #144]
  42119c:	b940a805 	ldr	w5, [x0, #168]
  4211a0:	cb010301 	sub	x1, x24, x1
  4211a4:	9341fc21 	asr	x1, x1, #1
  4211a8:	6b0100bf 	cmp	w5, w1
  4211ac:	5400042d 	b.le	421230 <_PyEval_EvalFrameDefault+0x4320>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  4211b0:	79400300 	ldrh	w0, [x24]
  4211b4:	f00014a2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
  4211b8:	53087c01 	lsr	w1, w0, #8
  4211bc:	2a0103f9 	mov	w25, w1
  4211c0:	91384042 	add	x2, x2, #0xe10
  4211c4:	92401c00 	and	x0, x0, #0xff
  4211c8:	38606843 	ldrb	w3, [x2, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703
  4211cc:	910442e0 	add	x0, x23, #0x110
  4211d0:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4211d4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5714
  4211d8:	d0002481 	adrp	x1, 8b3000 <_PyRuntime+0x28868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5713
  4211dc:	3940031a 	ldrb	w26, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5714
  4211e0:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5717
  4211e4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5714
  4211e8:	f9417039 	ldr	x25, [x1, #736]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5717
  4211ec:	aa1803f3 	mov	x19, x24
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  4211f0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5714
  4211f4:	9405df0b 	bl	598e20 <_PyInterpreterFrame_GetLine>
  4211f8:	b0001281 	adrp	x1, 672000 <_IO_stdin_used+0x1cb40>
  4211fc:	2a0003e2 	mov	w2, w0
  421200:	2a1a03e3 	mov	w3, w26
  421204:	91030021 	add	x1, x1, #0xc0
  421208:	aa1903e0 	mov	x0, x25
  42120c:	97ffea3d 	bl	41bb00 <fprintf@plt>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5716
  421210:	b0001282 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  421214:	d0001ba1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  421218:	aa1503e0 	mov	x0, x21
  42121c:	f943a021 	ldr	x1, [x1, #1856]
  421220:	91038042 	add	x2, x2, #0xe0
  421224:	9405d0df 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  421228:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5717
  42122c:	17ffef9d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5654
  421230:	79400302 	ldrh	w2, [x24]
  421234:	f00014b3 	adrp	x19, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5652
  421238:	f9401e89 	ldr	x9, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  42123c:	aa1803e4 	mov	x4, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5654
  421240:	91384273 	add	x19, x19, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  421244:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5654
  421248:	53087c41 	lsr	w1, w2, #8
  42124c:	92401c43 	and	x3, x2, #0xff
  421250:	38636a63 	ldrb	w3, [x19, x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5655
  421254:	71025c7f 	cmp	w3, #0x97
  421258:	5402acc0 	b.eq	4267f0 <_PyEval_EvalFrameDefault+0x98e0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5669
  42125c:	3943a3e2 	ldrb	w2, [sp, #232]
  421260:	340000a2 	cbz	w2, 421274 <_PyEval_EvalFrameDefault+0x4364>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5670 (discriminator 1)
  421264:	f94026b6 	ldr	x22, [x21, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5669 (discriminator 1)
  421268:	b4000076 	cbz	x22, 421274 <_PyEval_EvalFrameDefault+0x4364>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5670
  42126c:	b9402ea2 	ldr	w2, [x21, #44]
  421270:	3402cd02 	cbz	w2, 426c10 <_PyEval_EvalFrameDefault+0x9d00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703 (discriminator 16)
  421274:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701 (discriminator 16)
  421278:	2a0103f9 	mov	w25, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703 (discriminator 16)
  42127c:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  421280:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1767
  421284:	79400700 	ldrh	w0, [x24, #2]
  421288:	3943a3e2 	ldrb	w2, [sp, #232]
  42128c:	53087c19 	lsr	w25, w0, #8
  421290:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1766
  421294:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1767
  421298:	91000b18 	add	x24, x24, #0x2
  42129c:	2a020000 	orr	w0, w0, w2
  4212a0:	92401c03 	and	x3, x0, #0xff
  4212a4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4212a8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1771
  4212ac:	f9401280 	ldr	x0, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1770
  4212b0:	91000b13 	add	x19, x24, #0x2
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:105
  4212b4:	79c06801 	ldrsh	w1, [x0, #52]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1770
  4212b8:	f9001e98 	str	x24, [x20, #56]
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:105
  4212bc:	34fff241 	cbz	w1, 421104 <_PyEval_EvalFrameDefault+0x41f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:106
  4212c0:	11000421 	add	w1, w1, #0x1
  4212c4:	13003c21 	sxth	w1, w1
  4212c8:	79006801 	strh	w1, [x0, #52]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:107
  4212cc:	35fff1c1 	cbnz	w1, 421104 <_PyEval_EvalFrameDefault+0x41f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:108
  4212d0:	94069bf8 	bl	5c82b0 <_PyCode_Quicken>
  4212d4:	17ffff8c 	b	421104 <_PyEval_EvalFrameDefault+0x41f4>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  4212d8:	f85f8384 	ldur	x4, [x28, #-8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4266
  4212dc:	f0001b63 	adrp	x3, 790000 <kill@GLIBC_2.17>
  4212e0:	f0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4271
  4212e4:	79400701 	ldrh	w1, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4266
  4212e8:	91388063 	add	x3, x3, #0xe20
  4212ec:	91390000 	add	x0, x0, #0xe40
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4268
  4212f0:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4271
  4212f4:	53087c39 	lsr	w25, w1, #8
  4212f8:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4265
  4212fc:	f9400484 	ldr	x4, [x4, #8]
  421300:	f9405484 	ldr	x4, [x4, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4266
  421304:	f27b009f 	tst	x4, #0x20
  421308:	9a830000 	csel	x0, x0, x3, eq	// eq = none
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42130c:	f9400003 	ldr	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4263
  421310:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4271
  421314:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  421318:	91000463 	add	x3, x3, #0x1
  42131c:	f9000003 	str	x3, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4268
  421320:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4271
  421324:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4268
  421328:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4271
  42132c:	2a000021 	orr	w1, w1, w0
  421330:	92401c23 	and	x3, x1, #0xff
  421334:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  421338:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4278
  42133c:	a97f0b81 	ldp	x1, x2, [x28, #-16]
  421340:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4274
  421344:	f9001e98 	str	x24, [x20, #56]
  421348:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4278
  42134c:	940553e1 	bl	5762d0 <match_keys>
  421350:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4279
  421354:	b402c260 	cbz	x0, 426ba0 <_PyEval_EvalFrameDefault+0x9c90>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4282
  421358:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4283
  42135c:	79400700 	ldrh	w0, [x24, #2]
  421360:	53087c19 	lsr	w25, w0, #8
  421364:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4282
  421368:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4283
  42136c:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4274
  421370:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4282
  421374:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4283
  421378:	2a010000 	orr	w0, w0, w1
  42137c:	92401c03 	and	x3, x0, #0xff
  421380:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  421384:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4396
  421388:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4398
  42138c:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4395
  421390:	f9001e98 	str	x24, [x20, #56]
  421394:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4398
  421398:	91288021 	add	x1, x1, #0xa20
  42139c:	aa1b03e0 	mov	x0, x27
  4213a0:	940360cc 	bl	4f96d0 <_PyObject_LookupSpecial>
  4213a4:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4399
  4213a8:	b402a080 	cbz	x0, 4267b8 <_PyEval_EvalFrameDefault+0x98a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4408
  4213ac:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4213b0:	aa1b03e0 	mov	x0, x27
  4213b4:	912a6021 	add	x1, x1, #0xa98
  4213b8:	940360c6 	bl	4f96d0 <_PyObject_LookupSpecial>
  4213bc:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4409
  4213c0:	b402ba60 	cbz	x0, 426b0c <_PyEval_EvalFrameDefault+0x9bfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4421
  4213c4:	f9400360 	ldr	x0, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4420
  4213c8:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4421
  4213cc:	d1000400 	sub	x0, x0, #0x1
  4213d0:	f9000360 	str	x0, [x27]
  4213d4:	b50000a0 	cbnz	x0, 4213e8 <_PyEval_EvalFrameDefault+0x44d8>
  4213d8:	f9400761 	ldr	x1, [x27, #8]
  4213dc:	aa1b03e0 	mov	x0, x27
  4213e0:	f9401821 	ldr	x1, [x1, #48]
  4213e4:	d63f0020 	blr	x1
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 3)
  4213e8:	b0002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  4213ec:	9127a000 	add	x0, x0, #0x9e8
  4213f0:	f9400016 	ldr	x22, [x0]
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 3)
  4213f4:	f9400740 	ldr	x0, [x26, #8]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 3)
  4213f8:	f9405401 	ldr	x1, [x0, #168]
_PyVectorcall_FunctionInline():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:44 (discriminator 3)
  4213fc:	365ab781 	tbz	w1, #11, 426aec <_PyEval_EvalFrameDefault+0x9bdc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:53
  421400:	f9401c00 	ldr	x0, [x0, #56]
  421404:	f8606b44 	ldr	x4, [x26, x0]
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:88
  421408:	b402b724 	cbz	x4, 426aec <_PyEval_EvalFrameDefault+0x9bdc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:92
  42140c:	d2800003 	mov	x3, #0x0                   	// #0
  421410:	d2800002 	mov	x2, #0x0                   	// #0
  421414:	d2800001 	mov	x1, #0x0                   	// #0
  421418:	aa1a03e0 	mov	x0, x26
  42141c:	d63f0080 	blr	x4
  421420:	aa0003e2 	mov	x2, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:93
  421424:	d2800003 	mov	x3, #0x0                   	// #0
  421428:	aa1603e0 	mov	x0, x22
  42142c:	aa1a03e1 	mov	x1, x26
  421430:	940165c0 	bl	47ab30 <_Py_CheckFunctionResult>
  421434:	aa0003f6 	mov	x22, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4423
  421438:	f9400340 	ldr	x0, [x26]
  42143c:	d1000400 	sub	x0, x0, #0x1
  421440:	f9000340 	str	x0, [x26]
  421444:	b50000a0 	cbnz	x0, 421458 <_PyEval_EvalFrameDefault+0x4548>
  421448:	f9400741 	ldr	x1, [x26, #8]
  42144c:	aa1a03e0 	mov	x0, x26
  421450:	f9401821 	ldr	x1, [x1, #48]
  421454:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4424 (discriminator 3)
  421458:	b4026a96 	cbz	x22, 4261a8 <_PyEval_EvalFrameDefault+0x9298>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4427
  42145c:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4428
  421460:	79400260 	ldrh	w0, [x19]
  421464:	53087c19 	lsr	w25, w0, #8
  421468:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4427
  42146c:	f80084d6 	str	x22, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4428
  421470:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4427
  421474:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4395
  421478:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4428
  42147c:	2a020000 	orr	w0, w0, w2
  421480:	92401c03 	and	x3, x0, #0xff
  421484:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421488:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4619
  42148c:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4621
  421490:	f0001c01 	adrp	x1, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4616
  421494:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4621
  421498:	91336021 	add	x1, x1, #0xcd8
  42149c:	f9400408 	ldr	x8, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4616
  4214a0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4621
  4214a4:	eb01011f 	cmp	x8, x1
  4214a8:	54fe0fa1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4621 (discriminator 2)
  4214ac:	f9400801 	ldr	x1, [x0, #16]
  4214b0:	b9400702 	ldr	w2, [x24, #4]
  4214b4:	f9401021 	ldr	x1, [x1, #32]
  4214b8:	b9400c24 	ldr	w4, [x1, #12]
  4214bc:	6b02009f 	cmp	w4, w2
  4214c0:	54fe0ee1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4621 (discriminator 4)
  4214c4:	39402429 	ldrb	w9, [x1, #9]
  4214c8:	d2800024 	mov	x4, #0x1                   	// #1
  4214cc:	79401302 	ldrh	w2, [x24, #8]
  4214d0:	9ac92084 	lsl	x4, x4, x9
  4214d4:	8b225082 	add	x2, x4, w2, uxtw #4
  4214d8:	8b020021 	add	x1, x1, x2
  4214dc:	f9401436 	ldr	x22, [x1, #40]
  4214e0:	b4fe0df6 	cbz	x22, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4214e4:	f94002c1 	ldr	x1, [x22]
  4214e8:	91000421 	add	x1, x1, #0x1
  4214ec:	f90002c1 	str	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4623
  4214f0:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4622
  4214f4:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4623
  4214f8:	d1000421 	sub	x1, x1, #0x1
  4214fc:	f9000001 	str	x1, [x0]
  421500:	b5000061 	cbnz	x1, 42150c <_PyEval_EvalFrameDefault+0x45fc>
  421504:	f9401901 	ldr	x1, [x8, #48]
  421508:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4624 (discriminator 3)
  42150c:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4626 (discriminator 3)
  421510:	79402f00 	ldrh	w0, [x24, #22]
  421514:	53087c19 	lsr	w25, w0, #8
  421518:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4624 (discriminator 3)
  42151c:	f80084d6 	str	x22, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4626 (discriminator 3)
  421520:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4624 (discriminator 3)
  421524:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4625 (discriminator 3)
  421528:	91005b18 	add	x24, x24, #0x16
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4626 (discriminator 3)
  42152c:	2a020000 	orr	w0, w0, w2
  421530:	92401c03 	and	x3, x0, #0xff
  421534:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421538:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4330
  42153c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4327
  421540:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4336
  421544:	f94006c1 	ldr	x1, [x22, #8]
  421548:	aa1603e0 	mov	x0, x22
  42154c:	f9407021 	ldr	x1, [x1, #224]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4327
  421550:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4336
  421554:	d63f0020 	blr	x1
  421558:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4337
  42155c:	b4029f80 	cbz	x0, 42694c <_PyEval_EvalFrameDefault+0x9a3c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4338
  421560:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4341
  421564:	79400700 	ldrh	w0, [x24, #2]
  421568:	53087c19 	lsr	w25, w0, #8
  42156c:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4338
  421570:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4341
  421574:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4327
  421578:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4338
  42157c:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4341
  421580:	2a010000 	orr	w0, w0, w1
  421584:	92401c03 	and	x3, x0, #0xff
  421588:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  42158c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4360
  421590:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4362
  421594:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4359
  421598:	f9001e98 	str	x24, [x20, #56]
  42159c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4362
  4215a0:	910b0021 	add	x1, x1, #0x2c0
  4215a4:	aa1b03e0 	mov	x0, x27
  4215a8:	9403604a 	bl	4f96d0 <_PyObject_LookupSpecial>
  4215ac:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4363
  4215b0:	b4029b20 	cbz	x0, 426914 <_PyEval_EvalFrameDefault+0x9a04>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4372
  4215b4:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4215b8:	aa1b03e0 	mov	x0, x27
  4215bc:	910c0021 	add	x1, x1, #0x300
  4215c0:	94036044 	bl	4f96d0 <_PyObject_LookupSpecial>
  4215c4:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4373
  4215c8:	b4029920 	cbz	x0, 4268ec <_PyEval_EvalFrameDefault+0x99dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4385
  4215cc:	f9400360 	ldr	x0, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4384
  4215d0:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4385
  4215d4:	d1000400 	sub	x0, x0, #0x1
  4215d8:	f9000360 	str	x0, [x27]
  4215dc:	b50000a0 	cbnz	x0, 4215f0 <_PyEval_EvalFrameDefault+0x46e0>
  4215e0:	f9400761 	ldr	x1, [x27, #8]
  4215e4:	aa1b03e0 	mov	x0, x27
  4215e8:	f9401821 	ldr	x1, [x1, #48]
  4215ec:	d63f0020 	blr	x1
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 3)
  4215f0:	b0002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  4215f4:	9127a000 	add	x0, x0, #0x9e8
  4215f8:	f9400016 	ldr	x22, [x0]
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 3)
  4215fc:	f9400740 	ldr	x0, [x26, #8]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 3)
  421600:	f9405401 	ldr	x1, [x0, #168]
_PyVectorcall_FunctionInline():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:44 (discriminator 3)
  421604:	365a9641 	tbz	w1, #11, 4268cc <_PyEval_EvalFrameDefault+0x99bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:53
  421608:	f9401c00 	ldr	x0, [x0, #56]
  42160c:	f8606b44 	ldr	x4, [x26, x0]
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:88
  421610:	b40295e4 	cbz	x4, 4268cc <_PyEval_EvalFrameDefault+0x99bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:92
  421614:	d2800003 	mov	x3, #0x0                   	// #0
  421618:	d2800002 	mov	x2, #0x0                   	// #0
  42161c:	d2800001 	mov	x1, #0x0                   	// #0
  421620:	aa1a03e0 	mov	x0, x26
  421624:	d63f0080 	blr	x4
  421628:	aa0003e2 	mov	x2, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:93
  42162c:	d2800003 	mov	x3, #0x0                   	// #0
  421630:	aa1603e0 	mov	x0, x22
  421634:	aa1a03e1 	mov	x1, x26
  421638:	9401653e 	bl	47ab30 <_Py_CheckFunctionResult>
  42163c:	aa0003f6 	mov	x22, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4387
  421640:	f9400340 	ldr	x0, [x26]
  421644:	d1000400 	sub	x0, x0, #0x1
  421648:	f9000340 	str	x0, [x26]
  42164c:	b50000a0 	cbnz	x0, 421660 <_PyEval_EvalFrameDefault+0x4750>
  421650:	f9400741 	ldr	x1, [x26, #8]
  421654:	aa1a03e0 	mov	x0, x26
  421658:	f9401821 	ldr	x1, [x1, #48]
  42165c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4388 (discriminator 3)
  421660:	b402a6b6 	cbz	x22, 426b34 <_PyEval_EvalFrameDefault+0x9c24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4390
  421664:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4392
  421668:	79400260 	ldrh	w0, [x19]
  42166c:	53087c19 	lsr	w25, w0, #8
  421670:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4390
  421674:	f80084d6 	str	x22, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4392
  421678:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4390
  42167c:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4359
  421680:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4392
  421684:	2a020000 	orr	w0, w0, w2
  421688:	92401c03 	and	x3, x0, #0xff
  42168c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421690:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4300
  421694:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4302
  421698:	90001be0 	adrp	x0, 79d000 <BaseException_getset+0xc8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4298
  42169c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4302
  4216a0:	9136a000 	add	x0, x0, #0xda8
  4216a4:	f9400741 	ldr	x1, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4298
  4216a8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4302
  4216ac:	eb00003f 	cmp	x1, x0
  4216b0:	54029b80 	b.eq	426a20 <_PyEval_EvalFrameDefault+0x9b10>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4315
  4216b4:	b0001be0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
  4216b8:	91036000 	add	x0, x0, #0xd8
  4216bc:	eb00003f 	cmp	x1, x0
  4216c0:	540001c0 	b.eq	4216f8 <_PyEval_EvalFrameDefault+0x47e8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4317
  4216c4:	aa1a03e0 	mov	x0, x26
  4216c8:	9400ffce 	bl	461600 <PyObject_GetIter>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4318
  4216cc:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4317
  4216d0:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4318
  4216d4:	d1000420 	sub	x0, x1, #0x1
  4216d8:	f9000340 	str	x0, [x26]
  4216dc:	b50000a0 	cbnz	x0, 4216f0 <_PyEval_EvalFrameDefault+0x47e0>
  4216e0:	f9400741 	ldr	x1, [x26, #8]
  4216e4:	aa1a03e0 	mov	x0, x26
  4216e8:	f9401821 	ldr	x1, [x1, #48]
  4216ec:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4319 (discriminator 3)
  4216f0:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4320 (discriminator 3)
  4216f4:	b4029c36 	cbz	x22, 426a78 <_PyEval_EvalFrameDefault+0x9b68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4324
  4216f8:	79400260 	ldrh	w0, [x19]
  4216fc:	3943a3e2 	ldrb	w2, [sp, #232]
  421700:	53087c19 	lsr	w25, w0, #8
  421704:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4298
  421708:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4324
  42170c:	2a020000 	orr	w0, w0, w2
  421710:	92401c03 	and	x3, x0, #0xff
  421714:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421718:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4512
  42171c:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4511
  421720:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4512
  421724:	d1000400 	sub	x0, x0, #0x1
  421728:	f90002c0 	str	x0, [x22]
  42172c:	b50000a0 	cbnz	x0, 421740 <_PyEval_EvalFrameDefault+0x4830>
  421730:	f94006c1 	ldr	x1, [x22, #8]
  421734:	aa1603e0 	mov	x0, x22
  421738:	f9401821 	ldr	x1, [x1, #48]
  42173c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4513 (discriminator 3)
  421740:	f94067f6 	ldr	x22, [sp, #200]
  421744:	17fffd42 	b	420c4c <_PyEval_EvalFrameDefault+0x3d3c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4652
  421748:	91000b13 	add	x19, x24, #0x2
  42174c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4680
  421750:	12800020 	mov	w0, #0xfffffffe            	// #-2
  421754:	4b190000 	sub	w0, w0, w25
  421758:	8b20cf87 	add	x7, x28, w0, sxtw #3
  42175c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  421760:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4681
  421764:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4684
  421768:	2a2003e0 	mvn	w0, w0
  42176c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4685
  421770:	54001200 	b.eq	4219b0 <_PyEval_EvalFrameDefault+0x4aa0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4695 (discriminator 3)
  421774:	79400660 	ldrh	w0, [x19, #2]
  421778:	3943a3e2 	ldrb	w2, [sp, #232]
  42177c:	53087c19 	lsr	w25, w0, #8
  421780:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4694 (discriminator 3)
  421784:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4695 (discriminator 3)
  421788:	2a020000 	orr	w0, w0, w2
  42178c:	92401c03 	and	x3, x0, #0xff
  421790:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421794:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4463
  421798:	f9403ea4 	ldr	x4, [x21, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4461
  42179c:	f85f8381 	ldur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4460
  4217a0:	91000b07 	add	x7, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4464
  4217a4:	f9400080 	ldr	x0, [x4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4460
  4217a8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4464
  4217ac:	b402a020 	cbz	x0, 426bb0 <_PyEval_EvalFrameDefault+0x9ca0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4217b0:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4465
  4217b4:	f81f8380 	stur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4473
  4217b8:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4477
  4217bc:	910442e2 	add	x2, x23, #0x110
  4217c0:	794000e0 	ldrh	w0, [x7]
  4217c4:	53087c19 	lsr	w25, w0, #8
  4217c8:	aa0703f8 	mov	x24, x7
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4217cc:	91000463 	add	x3, x3, #0x1
  4217d0:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4473
  4217d4:	f80084c1 	str	x1, [x6], #8
  4217d8:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4475
  4217dc:	f9000081 	str	x1, [x4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4477
  4217e0:	3943a3e1 	ldrb	w1, [sp, #232]
  4217e4:	2a010000 	orr	w0, w0, w1
  4217e8:	92401c03 	and	x3, x0, #0xff
  4217ec:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  4217f0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4634
  4217f4:	f85f8380 	ldur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4629
  4217f8:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  4217fc:	f9400402 	ldr	x2, [x0, #8]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  421800:	f9405441 	ldr	x1, [x2, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4629
  421804:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4635
  421808:	36fdf4a1 	tbz	w1, #31, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4637 (discriminator 2)
  42180c:	b9418004 	ldr	w4, [x0, #384]
  421810:	b9400701 	ldr	w1, [x24, #4]
  421814:	6b01009f 	cmp	w4, w1
  421818:	54fdf421 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
read_obj():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:438
  42181c:	f840e313 	ldur	x19, [x24, #14]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  421820:	f9400261 	ldr	x1, [x19]
  421824:	91000421 	add	x1, x1, #0x1
  421828:	f9000261 	str	x1, [x19]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4646
  42182c:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4645
  421830:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4646
  421834:	d1000421 	sub	x1, x1, #0x1
  421838:	f9000001 	str	x1, [x0]
  42183c:	b5000061 	cbnz	x1, 421848 <_PyEval_EvalFrameDefault+0x4938>
  421840:	f9401841 	ldr	x1, [x2, #48]
  421844:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4647 (discriminator 3)
  421848:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4649 (discriminator 3)
  42184c:	79402f00 	ldrh	w0, [x24, #22]
  421850:	53087c19 	lsr	w25, w0, #8
  421854:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4647 (discriminator 3)
  421858:	f80084d3 	str	x19, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4649 (discriminator 3)
  42185c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4647 (discriminator 3)
  421860:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4648 (discriminator 3)
  421864:	91005b18 	add	x24, x24, #0x16
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4649 (discriminator 3)
  421868:	2a020000 	orr	w0, w0, w2
  42186c:	92401c03 	and	x3, x0, #0xff
  421870:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421874:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4443
  421878:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4431
  42187c:	91000b13 	add	x19, x24, #0x2
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  421880:	f94006da 	ldr	x26, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4446
  421884:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4431
  421888:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4446
  42188c:	9401b971 	bl	48fe50 <PyException_GetTraceback>
  421890:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4447
  421894:	b4000100 	cbz	x0, 4218b4 <_PyEval_EvalFrameDefault+0x49a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4447 (discriminator 1)
  421898:	f9400001 	ldr	x1, [x0]
  42189c:	d1000421 	sub	x1, x1, #0x1
  4218a0:	f9000001 	str	x1, [x0]
  4218a4:	b5000081 	cbnz	x1, 4218b4 <_PyEval_EvalFrameDefault+0x49a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4447
  4218a8:	f9400401 	ldr	x1, [x0, #8]
  4218ac:	f9401821 	ldr	x1, [x1, #48]
  4218b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4449 (discriminator 5)
  4218b4:	f85e0380 	ldur	x0, [x28, #-32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4451 (discriminator 5)
  4218b8:	910423e1 	add	x1, sp, #0x108
  4218bc:	d2800003 	mov	x3, #0x0                   	// #0
  4218c0:	b2410be2 	mov	x2, #0x8000000000000003    	// #-9223372036854775805
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4450 (discriminator 5)
  4218c4:	a9106bff 	stp	xzr, x26, [sp, #256]
  4218c8:	a9116ff6 	stp	x22, x27, [sp, #272]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4451 (discriminator 5)
  4218cc:	94016875 	bl	47baa0 <PyObject_Vectorcall>
  4218d0:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4453 (discriminator 5)
  4218d4:	b4016ec0 	cbz	x0, 4246ac <_PyEval_EvalFrameDefault+0x779c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4456
  4218d8:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4457
  4218dc:	79400260 	ldrh	w0, [x19]
  4218e0:	53087c19 	lsr	w25, w0, #8
  4218e4:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4456
  4218e8:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4457
  4218ec:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4456
  4218f0:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4431
  4218f4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4457
  4218f8:	2a010000 	orr	w0, w0, w1
  4218fc:	92401c03 	and	x3, x0, #0xff
  421900:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  421904:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4480
  421908:	91000b13 	add	x19, x24, #0x2
  42190c:	f9001e98 	str	x24, [x20, #56]
  421910:	17fffcc2 	b	420c18 <_PyEval_EvalFrameDefault+0x3d08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4699
  421914:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4698
  421918:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4699
  42191c:	4b190000 	sub	w0, w0, w25
  421920:	8b20cf89 	add	x9, x28, w0, sxtw #3
  421924:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4698
  421928:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4699
  42192c:	b5fdeb80 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4700 (discriminator 2)
  421930:	2a3903e1 	mvn	w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4701 (discriminator 2)
  421934:	b0001b82 	adrp	x2, 792000 <PyBytesIter_Type+0x40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4700 (discriminator 2)
  421938:	93407c21 	sxtw	x1, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4701 (discriminator 2)
  42193c:	913ea042 	add	x2, x2, #0xfa8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4700 (discriminator 2)
  421940:	f8617b80 	ldr	x0, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4701 (discriminator 2)
  421944:	f9400408 	ldr	x8, [x0, #8]
  421948:	eb02011f 	cmp	x8, x2
  42194c:	54fdea81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4704 (discriminator 2)
  421950:	a9411003 	ldp	x3, x4, [x0, #16]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  421954:	f9400062 	ldr	x2, [x3]
  421958:	91000442 	add	x2, x2, #0x1
  42195c:	f9000062 	str	x2, [x3]
  421960:	f9400082 	ldr	x2, [x4]
  421964:	91000442 	add	x2, x2, #0x1
  421968:	f9000082 	str	x2, [x4]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4709 (discriminator 2)
  42196c:	f9400002 	ldr	x2, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4707 (discriminator 2)
  421970:	f8217b84 	str	x4, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4708 (discriminator 2)
  421974:	f9000123 	str	x3, [x9]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4709 (discriminator 2)
  421978:	d1000441 	sub	x1, x2, #0x1
  42197c:	f9000001 	str	x1, [x0]
  421980:	b5000061 	cbnz	x1, 42198c <_PyEval_EvalFrameDefault+0x4a7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4709
  421984:	f9401901 	ldr	x1, [x8, #48]
  421988:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4711 (discriminator 3)
  42198c:	79400b00 	ldrh	w0, [x24, #4]
  421990:	3943a3e2 	ldrb	w2, [sp, #232]
  421994:	53087c19 	lsr	w25, w0, #8
  421998:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4710 (discriminator 3)
  42199c:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4711 (discriminator 3)
  4219a0:	2a020000 	orr	w0, w0, w2
  4219a4:	92401c03 	and	x3, x0, #0xff
  4219a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4219ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4685
  4219b0:	f9400404 	ldr	x4, [x0, #8]
  4219b4:	b0001b81 	adrp	x1, 792000 <PyBytesIter_Type+0x40>
  4219b8:	913ea021 	add	x1, x1, #0xfa8
  4219bc:	eb01009f 	cmp	x4, x1
  4219c0:	54ffeda1 	b.ne	421774 <_PyEval_EvalFrameDefault+0x4864>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4687
  4219c4:	a9410c02 	ldp	x2, x3, [x0, #16]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4219c8:	f9400041 	ldr	x1, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4690
  4219cc:	2a3903e5 	mvn	w5, w25
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4219d0:	91000421 	add	x1, x1, #0x1
  4219d4:	f9000041 	str	x1, [x2]
  4219d8:	f9400061 	ldr	x1, [x3]
  4219dc:	91000421 	add	x1, x1, #0x1
  4219e0:	f9000061 	str	x1, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4692
  4219e4:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4690
  4219e8:	f825db83 	str	x3, [x28, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4691
  4219ec:	f90000e2 	str	x2, [x7]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4692
  4219f0:	d1000421 	sub	x1, x1, #0x1
  4219f4:	f9000001 	str	x1, [x0]
  4219f8:	b5ffebe1 	cbnz	x1, 421774 <_PyEval_EvalFrameDefault+0x4864>
  4219fc:	f9401881 	ldr	x1, [x4, #48]
  421a00:	d63f0020 	blr	x1
  421a04:	17ffff5c 	b	421774 <_PyEval_EvalFrameDefault+0x4864>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4816
  421a08:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4814
  421a0c:	f9001e98 	str	x24, [x20, #56]
  421a10:	91000b1a 	add	x26, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4816
  421a14:	71003c1f 	cmp	w0, #0xf
  421a18:	5400a888 	b.hi	422f28 <_PyEval_EvalFrameDefault+0x6018>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4818
  421a1c:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4821
  421a20:	f9403be3 	ldr	x3, [sp, #112]
  421a24:	aa1803e1 	mov	x1, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4818
  421a28:	4b190000 	sub	w0, w0, w25
  421a2c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  421a30:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4819
  421a34:	1a990722 	cinc	w2, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4820
  421a38:	2a2203e0 	mvn	w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4821
  421a3c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  421a40:	94069dd4 	bl	5c9190 <_Py_Specialize_Call>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4823
  421a44:	37f986c0 	tbnz	w0, #31, 424b1c <_PyEval_EvalFrameDefault+0x7c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4827
  421a48:	39400301 	ldrb	w1, [x24]
  421a4c:	3943a3e3 	ldrb	w3, [sp, #232]
  421a50:	910442e0 	add	x0, x23, #0x110
  421a54:	2a010063 	orr	w3, w3, w1
  421a58:	93407c63 	sxtw	x3, w3
  421a5c:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  421a60:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4838
  421a64:	f9400aa0 	ldr	x0, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4836
  421a68:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4838
  421a6c:	f942c800 	ldr	x0, [x0, #1424]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4836
  421a70:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4838
  421a74:	b5fde140 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4840 (discriminator 2)
  421a78:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4843 (discriminator 2)
  421a7c:	d0001be0 	adrp	x0, 79f000 <float_as_number+0x88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4840 (discriminator 2)
  421a80:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4843 (discriminator 2)
  421a84:	911d2000 	add	x0, x0, #0x748
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4840 (discriminator 2)
  421a88:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  421a8c:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4841 (discriminator 2)
  421a90:	1a990724 	cinc	w4, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4842 (discriminator 2)
  421a94:	2a2403e1 	mvn	w1, w4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4840 (discriminator 2)
  421a98:	1a9f07fa 	cset	w26, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4842 (discriminator 2)
  421a9c:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4843 (discriminator 2)
  421aa0:	f9400422 	ldr	x2, [x1, #8]
  421aa4:	eb00005f 	cmp	x2, x0
  421aa8:	54fddfa1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4845 (discriminator 2)
  421aac:	b9408022 	ldr	w2, [x1, #128]
  421ab0:	b9400700 	ldr	w0, [x24, #4]
  421ab4:	6b00005f 	cmp	w2, w0
  421ab8:	54fddf21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4846 (discriminator 2)
  421abc:	f9401822 	ldr	x2, [x1, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4847 (discriminator 2)
  421ac0:	b940385b 	ldr	w27, [x2, #56]
  421ac4:	6b04037f 	cmp	w27, w4
  421ac8:	54fddea1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4849 (discriminator 2)
  421acc:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  421ad0:	91012297 	add	x23, x20, #0x48
  421ad4:	f90043e2 	str	x2, [sp, #128]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  421ad8:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4849 (discriminator 2)
  421adc:	9405dc9d 	bl	598d50 <_PyFrame_Push>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4850 (discriminator 2)
  421ae0:	f94043e2 	ldr	x2, [sp, #128]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  421ae4:	aa1703f9 	mov	x25, x23
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4849 (discriminator 2)
  421ae8:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4850 (discriminator 2)
  421aec:	b4015dc0 	cbz	x0, 4246a4 <_PyEval_EvalFrameDefault+0x7794>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4854
  421af0:	4b1b03f6 	neg	w22, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4859
  421af4:	91012000 	add	x0, x0, #0x48
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4854
  421af8:	8b36cf96 	add	x22, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4862
  421afc:	aa1603e1 	mov	x1, x22
  421b00:	3400015b 	cbz	w27, 421b28 <_PyEval_EvalFrameDefault+0x4c18>
  421b04:	53017f66 	lsr	w6, w27, #1
  421b08:	340000a6 	cbz	w6, 421b1c <_PyEval_EvalFrameDefault+0x4c0c>
  421b0c:	a8c11423 	ldp	x3, x5, [x1], #16
  421b10:	a8811403 	stp	x3, x5, [x0], #16
  421b14:	710004c6 	subs	w6, w6, #0x1
  421b18:	54ffffa1 	b.ne	421b0c <_PyEval_EvalFrameDefault+0x4bfc>  // b.any
  421b1c:	3600007b 	tbz	w27, #0, 421b28 <_PyEval_EvalFrameDefault+0x4c18>
  421b20:	f9400023 	ldr	x3, [x1]
  421b24:	f9000003 	str	x3, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4887
  421b28:	b9404c40 	ldr	w0, [x2, #76]
  421b2c:	6b00037f 	cmp	w27, w0
  421b30:	5400016a 	b.ge	421b5c <_PyEval_EvalFrameDefault+0x4c4c>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4888
  421b34:	4b1b0002 	sub	w2, w0, w27
  421b38:	52800001 	mov	w1, #0x0                   	// #0
  421b3c:	8b3bcc80 	add	x0, x4, w27, sxtw #3
  421b40:	91012000 	add	x0, x0, #0x48
  421b44:	51000442 	sub	w2, w2, #0x1
  421b48:	f9003fe4 	str	x4, [sp, #120]
  421b4c:	91000442 	add	x2, x2, #0x1
  421b50:	d37df042 	lsl	x2, x2, #3
  421b54:	97ffec3b 	bl	41cc40 <memset@plt>
  421b58:	f9403fe4 	ldr	x4, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4935
  421b5c:	91002307 	add	x7, x24, #0x8
  421b60:	b94022a3 	ldr	w3, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4932
  421b64:	51000b40 	sub	w0, w26, #0x2
  421b68:	8b20cec0 	add	x0, x22, w0, sxtw #3
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421b6c:	cb190000 	sub	x0, x0, x25
  421b70:	9343fc00 	asr	x0, x0, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4935
  421b74:	f9001e87 	str	x7, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421b78:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4937
  421b7c:	f9007be4 	str	x4, [sp, #240]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4936
  421b80:	f9001894 	str	x20, [x4, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4938
  421b84:	aa0403f4 	mov	x20, x4
  421b88:	17ffecfb 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421b8c:	f9403fe1 	ldr	x1, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421b90:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421b94:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421b98:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421b9c:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2753
  421ba0:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421ba4:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421ba8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2755
  421bac:	b40145a0 	cbz	x0, 424460 <_PyEval_EvalFrameDefault+0x7550>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2761
  421bb0:	f9400403 	ldr	x3, [x0, #8]
  421bb4:	90001c02 	adrp	x2, 7a1000 <list_methods+0x20>
  421bb8:	91260042 	add	x2, x2, #0x980
  421bbc:	eb02007f 	cmp	x3, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2762
  421bc0:	aa1a03e2 	mov	x2, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2761
  421bc4:	54014400 	b.eq	424444 <_PyEval_EvalFrameDefault+0x7534>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2764
  421bc8:	9400f85e 	bl	45fd40 <PyObject_SetItem>
  421bcc:	2a0003fb 	mov	w27, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2765
  421bd0:	f9400340 	ldr	x0, [x26]
  421bd4:	d1000400 	sub	x0, x0, #0x1
  421bd8:	f9000340 	str	x0, [x26]
  421bdc:	b50000a0 	cbnz	x0, 421bf0 <_PyEval_EvalFrameDefault+0x4ce0>
  421be0:	f9400741 	ldr	x1, [x26, #8]
  421be4:	aa1a03e0 	mov	x0, x26
  421be8:	f9401821 	ldr	x1, [x1, #48]
  421bec:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2766 (discriminator 3)
  421bf0:	3501455b 	cbnz	w27, 424498 <_PyEval_EvalFrameDefault+0x7588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2768
  421bf4:	79400260 	ldrh	w0, [x19]
  421bf8:	3943a3e2 	ldrb	w2, [sp, #232]
  421bfc:	53087c19 	lsr	w25, w0, #8
  421c00:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421c04:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421c08:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2768
  421c0c:	2a020000 	orr	w0, w0, w2
  421c10:	92401c03 	and	x3, x0, #0xff
  421c14:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421c18:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2773
  421c1c:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2772
  421c20:	f9403fe1 	ldr	x1, [sp, #120]
  421c24:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c28:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2772
  421c2c:	f9400cb6 	ldr	x22, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c30:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2775
  421c34:	b40155a0 	cbz	x0, 4246e8 <_PyEval_EvalFrameDefault+0x77d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2780
  421c38:	aa1603e1 	mov	x1, x22
  421c3c:	9400f8d1 	bl	45ff80 <PyObject_DelItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2781
  421c40:	350153e0 	cbnz	w0, 4246bc <_PyEval_EvalFrameDefault+0x77ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2787
  421c44:	79400260 	ldrh	w0, [x19]
  421c48:	3943a3e2 	ldrb	w2, [sp, #232]
  421c4c:	53087c19 	lsr	w25, w0, #8
  421c50:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c54:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2787
  421c58:	2a020000 	orr	w0, w0, w2
  421c5c:	92401c03 	and	x3, x0, #0xff
  421c60:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421c64:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2790
  421c68:	91000b13 	add	x19, x24, #0x2
  421c6c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2792
  421c70:	f85f839a 	ldur	x26, [x28, #-8]
  421c74:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2793
  421c78:	8b39cedc 	add	x28, x22, w25, sxtw #3
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6722
  421c7c:	aa1a03e0 	mov	x0, x26
  421c80:	9400fe60 	bl	461600 <PyObject_GetIter>
  421c84:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6723
  421c88:	b4014620 	cbz	x0, 42454c <_PyEval_EvalFrameDefault+0x763c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6714 (discriminator 1)
  421c8c:	b90083ff 	str	wzr, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6734 (discriminator 1)
  421c90:	aa1c03fb 	mov	x27, x28
  421c94:	7100033f 	cmp	w25, #0x0
  421c98:	5400010c 	b.gt	421cb8 <_PyEval_EvalFrameDefault+0x4da8>
  421c9c:	14000029 	b	421d40 <_PyEval_EvalFrameDefault+0x4e30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6734
  421ca0:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6754
  421ca4:	f81f8f60 	str	x0, [x27, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6734
  421ca8:	11000421 	add	w1, w1, #0x1
  421cac:	b90083e1 	str	w1, [sp, #128]
  421cb0:	6b01033f 	cmp	w25, w1
  421cb4:	5400046d 	b.le	421d40 <_PyEval_EvalFrameDefault+0x4e30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6735
  421cb8:	aa1803e0 	mov	x0, x24
  421cbc:	94010219 	bl	462520 <PyIter_Next>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6736
  421cc0:	b5ffff00 	cbnz	x0, 421ca0 <_PyEval_EvalFrameDefault+0x4d90>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6738
  421cc4:	f94032a0 	ldr	x0, [x21, #96]
  421cc8:	b4014300 	cbz	x0, 424528 <_PyEval_EvalFrameDefault+0x7618>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6797 (discriminator 1)
  421ccc:	b94083e0 	ldr	w0, [sp, #128]
  421cd0:	8b204f77 	add	x23, x27, w0, uxtw #3
  421cd4:	34000180 	cbz	w0, 421d04 <_PyEval_EvalFrameDefault+0x4df4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6798
  421cd8:	f9400360 	ldr	x0, [x27]
  421cdc:	f9400001 	ldr	x1, [x0]
  421ce0:	d1000421 	sub	x1, x1, #0x1
  421ce4:	f9000001 	str	x1, [x0]
  421ce8:	b5000081 	cbnz	x1, 421cf8 <_PyEval_EvalFrameDefault+0x4de8>
  421cec:	f9400401 	ldr	x1, [x0, #8]
  421cf0:	f9401821 	ldr	x1, [x1, #48]
  421cf4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6797 (discriminator 3)
  421cf8:	9100237b 	add	x27, x27, #0x8
  421cfc:	eb17037f 	cmp	x27, x23
  421d00:	54fffec1 	b.ne	421cd8 <_PyEval_EvalFrameDefault+0x4dc8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6799
  421d04:	f9400300 	ldr	x0, [x24]
  421d08:	d1000400 	sub	x0, x0, #0x1
  421d0c:	f9000300 	str	x0, [x24]
  421d10:	b50000a0 	cbnz	x0, 421d24 <_PyEval_EvalFrameDefault+0x4e14>
  421d14:	f9400701 	ldr	x1, [x24, #8]
  421d18:	aa1803e0 	mov	x0, x24
  421d1c:	f9401821 	ldr	x1, [x1, #48]
  421d20:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  421d24:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421d28:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  421d2c:	d1000400 	sub	x0, x0, #0x1
  421d30:	f9000340 	str	x0, [x26]
  421d34:	b4014320 	cbz	x0, 424598 <_PyEval_EvalFrameDefault+0x7688>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  421d38:	f94032a0 	ldr	x0, [x21, #96]
  421d3c:	17ffecd9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6759
  421d40:	aa1803e0 	mov	x0, x24
  421d44:	940101f7 	bl	462520 <PyIter_Next>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6760
  421d48:	b4013ba0 	cbz	x0, 4244bc <_PyEval_EvalFrameDefault+0x75ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6766
  421d4c:	f9400002 	ldr	x2, [x0]
  421d50:	d1000442 	sub	x2, x2, #0x1
  421d54:	f9000002 	str	x2, [x0]
  421d58:	b5000082 	cbnz	x2, 421d68 <_PyEval_EvalFrameDefault+0x4e58>
  421d5c:	f9400401 	ldr	x1, [x0, #8]
  421d60:	f9401821 	ldr	x1, [x1, #48]
  421d64:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6767 (discriminator 3)
  421d68:	90001ba0 	adrp	x0, 795000 <property_methods+0x68>
  421d6c:	90001282 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  421d70:	2a1903e3 	mov	w3, w25
  421d74:	f9462c01 	ldr	x1, [x0, #3160]
  421d78:	9101a042 	add	x2, x2, #0x68
  421d7c:	aa1503e0 	mov	x0, x21
  421d80:	9405cce4 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6770 (discriminator 3)
  421d84:	17ffffd2 	b	421ccc <_PyEval_EvalFrameDefault+0x4dbc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2807
  421d88:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2804
  421d8c:	f9001e98 	str	x24, [x20, #56]
  421d90:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2807
  421d94:	71003c1f 	cmp	w0, #0xf
  421d98:	5400c0c8 	b.hi	4235b0 <_PyEval_EvalFrameDefault+0x66a0>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2810
  421d9c:	f85f8380 	ldur	x0, [x28, #-8]
  421da0:	aa1803e1 	mov	x1, x24
  421da4:	2a1903e2 	mov	w2, w25
  421da8:	94069e06 	bl	5c95c0 <_Py_Specialize_UnpackSequence>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2811
  421dac:	39400301 	ldrb	w1, [x24]
  421db0:	3943a3e3 	ldrb	w3, [sp, #232]
  421db4:	910442e0 	add	x0, x23, #0x110
  421db8:	2a010063 	orr	w3, w3, w1
  421dbc:	93407c63 	sxtw	x3, w3
  421dc0:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  421dc4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5338
  421dc8:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5343
  421dcc:	f0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5336
  421dd0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5338
  421dd4:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5343
  421dd8:	911d4000 	add	x0, x0, #0x750
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5338
  421ddc:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  421de0:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5339
  421de4:	1a990721 	cinc	w1, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5341
  421de8:	2a2103e2 	mvn	w2, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5338
  421dec:	1a9f07fb 	cset	w27, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5340
  421df0:	f862db9a 	ldr	x26, [x28, w2, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5343
  421df4:	f9400742 	ldr	x2, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5336
  421df8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5343
  421dfc:	eb00005f 	cmp	x2, x0
  421e00:	54fdc4e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5344 (discriminator 2)
  421e04:	f9401749 	ldr	x9, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5345 (discriminator 2)
  421e08:	b9401120 	ldr	w0, [x9, #16]
  421e0c:	7102001f 	cmp	w0, #0x80
  421e10:	54fdc461 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5346 (discriminator 2)
  421e14:	4b0103e0 	neg	w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5347 (discriminator 2)
  421e18:	f9400b42 	ldr	x2, [x26, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5346 (discriminator 2)
  421e1c:	f860db96 	ldr	x22, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5347 (discriminator 2)
  421e20:	f94006c0 	ldr	x0, [x22, #8]
  421e24:	eb02001f 	cmp	x0, x2
  421e28:	54fdc3a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5353 (discriminator 2)
  421e2c:	52800022 	mov	w2, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5352 (discriminator 2)
  421e30:	51000439 	sub	w25, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e34:	f9400525 	ldr	x5, [x9, #8]
  421e38:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5353 (discriminator 2)
  421e3c:	4b010041 	sub	w1, w2, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e40:	93407f22 	sxtw	x2, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5353 (discriminator 2)
  421e44:	8b21cf9c 	add	x28, x28, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5349 (discriminator 2)
  421e48:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e4c:	aa1c03e1 	mov	x1, x28
  421e50:	d63f00a0 	blr	x5
  421e54:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5357 (discriminator 2)
  421e58:	d2800001 	mov	x1, #0x0                   	// #0
  421e5c:	7100033f 	cmp	w25, #0x0
  421e60:	540001cd 	b.le	421e98 <_PyEval_EvalFrameDefault+0x4f88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5358
  421e64:	f8617b80 	ldr	x0, [x28, x1, lsl #3]
  421e68:	f9400002 	ldr	x2, [x0]
  421e6c:	d1000442 	sub	x2, x2, #0x1
  421e70:	f9000002 	str	x2, [x0]
  421e74:	b50000c2 	cbnz	x2, 421e8c <_PyEval_EvalFrameDefault+0x4f7c>
  421e78:	f9400402 	ldr	x2, [x0, #8]
  421e7c:	f9005fe1 	str	x1, [sp, #184]
  421e80:	f9401842 	ldr	x2, [x2, #48]
  421e84:	d63f0040 	blr	x2
  421e88:	f9405fe1 	ldr	x1, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5357 (discriminator 3)
  421e8c:	91000421 	add	x1, x1, #0x1
  421e90:	6b01033f 	cmp	w25, w1
  421e94:	54fffe8c 	b.gt	421e64 <_PyEval_EvalFrameDefault+0x4f54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5360
  421e98:	f94002c0 	ldr	x0, [x22]
  421e9c:	d1000400 	sub	x0, x0, #0x1
  421ea0:	f90002c0 	str	x0, [x22]
  421ea4:	b50000a0 	cbnz	x0, 421eb8 <_PyEval_EvalFrameDefault+0x4fa8>
  421ea8:	f94006c1 	ldr	x1, [x22, #8]
  421eac:	aa1603e0 	mov	x0, x22
  421eb0:	f9401821 	ldr	x1, [x1, #48]
  421eb4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363 (discriminator 3)
  421eb8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5362 (discriminator 3)
  421ebc:	f94043e1 	ldr	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5361 (discriminator 3)
  421ec0:	51000b7b 	sub	w27, w27, #0x2
  421ec4:	8b3bcf9c 	add	x28, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363 (discriminator 3)
  421ec8:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5362 (discriminator 3)
  421ecc:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363 (discriminator 3)
  421ed0:	f9000340 	str	x0, [x26]
  421ed4:	b50000a0 	cbnz	x0, 421ee8 <_PyEval_EvalFrameDefault+0x4fd8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363
  421ed8:	f9400741 	ldr	x1, [x26, #8]
  421edc:	aa1a03e0 	mov	x0, x26
  421ee0:	f9401821 	ldr	x1, [x1, #48]
  421ee4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5364 (discriminator 3)
  421ee8:	f94043e0 	ldr	x0, [sp, #128]
  421eec:	b4012b20 	cbz	x0, 424450 <_PyEval_EvalFrameDefault+0x7540>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5367
  421ef0:	f94037e0 	ldr	x0, [sp, #104]
  421ef4:	91019000 	add	x0, x0, #0x64
  421ef8:	b9400000 	ldr	w0, [x0]
  421efc:	35febac0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5368 (discriminator 2)
  421f00:	79401f00 	ldrh	w0, [x24, #14]
  421f04:	3943a3e2 	ldrb	w2, [sp, #232]
  421f08:	53087c19 	lsr	w25, w0, #8
  421f0c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5349 (discriminator 2)
  421f10:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5368 (discriminator 2)
  421f14:	2a020000 	orr	w0, w0, w2
  421f18:	92401c03 	and	x3, x0, #0xff
  421f1c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421f20:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2371
  421f24:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2372
  421f28:	f85f0f9b 	ldr	x27, [x28, #-16]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2370
  421f2c:	91000b13 	add	x19, x24, #0x2
  421f30:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2376
  421f34:	aa1a03e1 	mov	x1, x26
  421f38:	aa1b03e0 	mov	x0, x27
  421f3c:	9400f811 	bl	45ff80 <PyObject_DelItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2377
  421f40:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2376
  421f44:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2377
  421f48:	d1000420 	sub	x0, x1, #0x1
  421f4c:	f9000360 	str	x0, [x27]
  421f50:	b50000a0 	cbnz	x0, 421f64 <_PyEval_EvalFrameDefault+0x5054>
  421f54:	f9400761 	ldr	x1, [x27, #8]
  421f58:	aa1b03e0 	mov	x0, x27
  421f5c:	f9401821 	ldr	x1, [x1, #48]
  421f60:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2378 (discriminator 3)
  421f64:	f9400340 	ldr	x0, [x26]
  421f68:	d1000400 	sub	x0, x0, #0x1
  421f6c:	f9000340 	str	x0, [x26]
  421f70:	b50000a0 	cbnz	x0, 421f84 <_PyEval_EvalFrameDefault+0x5074>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2378
  421f74:	f9400741 	ldr	x1, [x26, #8]
  421f78:	aa1a03e0 	mov	x0, x26
  421f7c:	f9401821 	ldr	x1, [x1, #48]
  421f80:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2379 (discriminator 3)
  421f84:	35017b76 	cbnz	w22, 424ef0 <_PyEval_EvalFrameDefault+0x7fe0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2381
  421f88:	79400260 	ldrh	w0, [x19]
  421f8c:	3943a3e2 	ldrb	w2, [sp, #232]
  421f90:	53087c19 	lsr	w25, w0, #8
  421f94:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2370
  421f98:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2381
  421f9c:	2a020000 	orr	w0, w0, w2
  421fa0:	92401c03 	and	x3, x0, #0xff
  421fa4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421fa8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fac:	d0002381 	adrp	x1, 893000 <_PyRuntime+0x8868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385
  421fb0:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fb4:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384
  421fb8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fbc:	91030021 	add	x1, x1, #0xc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384
  421fc0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385
  421fc4:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fc8:	9406b9c6 	bl	5d06e0 <_PySys_GetAttr>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2388
  421fcc:	b4017780 	cbz	x0, 424ebc <_PyEval_EvalFrameDefault+0x7fac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2394
  421fd0:	aa1a03e1 	mov	x1, x26
  421fd4:	940168af 	bl	47c290 <PyObject_CallOneArg>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2395
  421fd8:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2394
  421fdc:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2395
  421fe0:	d1000420 	sub	x0, x1, #0x1
  421fe4:	f9000340 	str	x0, [x26]
  421fe8:	b50000a0 	cbnz	x0, 421ffc <_PyEval_EvalFrameDefault+0x50ec>
  421fec:	f9400741 	ldr	x1, [x26, #8]
  421ff0:	aa1a03e0 	mov	x0, x26
  421ff4:	f9401821 	ldr	x1, [x1, #48]
  421ff8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2396 (discriminator 3)
  421ffc:	b402115b 	cbz	x27, 426224 <_PyEval_EvalFrameDefault+0x9314>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2398
  422000:	f9400360 	ldr	x0, [x27]
  422004:	d1000400 	sub	x0, x0, #0x1
  422008:	f9000360 	str	x0, [x27]
  42200c:	b50000a0 	cbnz	x0, 422020 <_PyEval_EvalFrameDefault+0x5110>
  422010:	f9400761 	ldr	x1, [x27, #8]
  422014:	aa1b03e0 	mov	x0, x27
  422018:	f9401821 	ldr	x1, [x1, #48]
  42201c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2399 (discriminator 3)
  422020:	79400260 	ldrh	w0, [x19]
  422024:	3943a3e2 	ldrb	w2, [sp, #232]
  422028:	53087c19 	lsr	w25, w0, #8
  42202c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385 (discriminator 3)
  422030:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384 (discriminator 3)
  422034:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2399 (discriminator 3)
  422038:	2a020000 	orr	w0, w0, w2
  42203c:	92401c03 	and	x3, x0, #0xff
  422040:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422044:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2402
  422048:	f9001e98 	str	x24, [x20, #56]
  42204c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  422050:	7100073f 	cmp	w25, #0x1
  422054:	540210a0 	b.eq	426268 <_PyEval_EvalFrameDefault+0x9358>  // b.none
  422058:	71000b3f 	cmp	w25, #0x2
  42205c:	54020fc0 	b.eq	426254 <_PyEval_EvalFrameDefault+0x9344>  // b.none
  422060:	34020e99 	cbz	w25, 426230 <_PyEval_EvalFrameDefault+0x9320>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2417
  422064:	f0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  422068:	b0001ba1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  42206c:	aa1503e0 	mov	x0, x21
  422070:	f943a021 	ldr	x1, [x1, #1856]
  422074:	9129e042 	add	x2, x2, #0xa78
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2419
  422078:	aa1c03f6 	mov	x22, x28
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  42207c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2417
  422080:	9405cd48 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  422084:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2419
  422088:	17ffec06 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2425
  42208c:	aa1c03e6 	mov	x6, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422090:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2428
  422094:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2425
  422098:	f85f8cd6 	ldr	x22, [x6, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2424
  42209c:	f9001e98 	str	x24, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4220a0:	cb0000c6 	sub	x6, x6, x0
  4220a4:	9343fcc0 	asr	x0, x6, #3
  4220a8:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2428
  4220ac:	35021281 	cbnz	w1, 4262fc <_PyEval_EvalFrameDefault+0x93ec>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4220b0:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2431
  4220b4:	39411280 	ldrb	w0, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4220b8:	11000422 	add	w2, w1, #0x1
  4220bc:	b90022a2 	str	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2431
  4220c0:	36020fa0 	tbz	w0, #0, 4262b4 <_PyEval_EvalFrameDefault+0x93a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2440
  4220c4:	f9407fe0 	ldr	x0, [sp, #248]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2441
  4220c8:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2440
  4220cc:	f9001ea0 	str	x0, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2441
  4220d0:	39000001 	strb	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2444
  4220d4:	17ffed32 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2322
  4220d8:	51004000 	sub	w0, w0, #0x10
  4220dc:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2323
  4220e0:	17fff66e 	b	41fa98 <_PyEval_EvalFrameDefault+0x2b88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2627
  4220e4:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2626
  4220e8:	f9001e98 	str	x24, [x20, #56]
  4220ec:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2629
  4220f0:	aa1603e0 	mov	x0, x22
  4220f4:	9401de1b 	bl	499960 <_PyAsyncGenValueWrapperNew>
  4220f8:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2630
  4220fc:	b4021d20 	cbz	x0, 4264a0 <_PyEval_EvalFrameDefault+0x9590>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2634
  422100:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2633
  422104:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2634
  422108:	d1000400 	sub	x0, x0, #0x1
  42210c:	f90002c0 	str	x0, [x22]
  422110:	b50000a0 	cbnz	x0, 422124 <_PyEval_EvalFrameDefault+0x5214>
  422114:	f94006c1 	ldr	x1, [x22, #8]
  422118:	aa1603e0 	mov	x0, x22
  42211c:	f9401821 	ldr	x1, [x1, #48]
  422120:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2635 (discriminator 3)
  422124:	79400260 	ldrh	w0, [x19]
  422128:	3943a3e2 	ldrb	w2, [sp, #232]
  42212c:	53087c19 	lsr	w25, w0, #8
  422130:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2626 (discriminator 3)
  422134:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2635 (discriminator 3)
  422138:	2a020000 	orr	w0, w0, w2
  42213c:	92401c03 	and	x3, x0, #0xff
  422140:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422144:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2640
  422148:	aa1c03e6 	mov	x6, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42214c:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2641
  422150:	12800001 	mov	w1, #0xffffffff            	// #-1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2640
  422154:	f85f8cd6 	ldr	x22, [x6, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2641
  422158:	381fb281 	sturb	w1, [x20, #-5]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  42215c:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2638
  422160:	f9001e98 	str	x24, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422164:	cb0000c6 	sub	x6, x6, x0
  422168:	9343fcc0 	asr	x0, x6, #3
  42216c:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  422170:	35021701 	cbnz	w1, 426450 <_PyEval_EvalFrameDefault+0x9540>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  422174:	b94022a0 	ldr	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2647 (discriminator 4)
  422178:	f9407fe2 	ldr	x2, [sp, #248]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  42217c:	11000400 	add	w0, w0, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2647 (discriminator 4)
  422180:	f9001ea2 	str	x2, [x21, #56]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  422184:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2648 (discriminator 4)
  422188:	39000041 	strb	w1, [x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2651 (discriminator 4)
  42218c:	17ffed04 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2655
  422190:	f9403ea1 	ldr	x1, [x21, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2657
  422194:	f85f8f82 	ldr	x2, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2654
  422198:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2656
  42219c:	f9400020 	ldr	x0, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2654
  4221a0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2657
  4221a4:	f9000022 	str	x2, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658
  4221a8:	b4000100 	cbz	x0, 4221c8 <_PyEval_EvalFrameDefault+0x52b8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658 (discriminator 1)
  4221ac:	f9400001 	ldr	x1, [x0]
  4221b0:	d1000421 	sub	x1, x1, #0x1
  4221b4:	f9000001 	str	x1, [x0]
  4221b8:	b5000081 	cbnz	x1, 4221c8 <_PyEval_EvalFrameDefault+0x52b8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658
  4221bc:	f9400401 	ldr	x1, [x0, #8]
  4221c0:	f9401821 	ldr	x1, [x1, #48]
  4221c4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2659 (discriminator 5)
  4221c8:	79400260 	ldrh	w0, [x19]
  4221cc:	3943a3e2 	ldrb	w2, [sp, #232]
  4221d0:	53087c19 	lsr	w25, w0, #8
  4221d4:	910442e1 	add	x1, x23, #0x110
  4221d8:	aa1303f8 	mov	x24, x19
  4221dc:	2a020000 	orr	w0, w0, w2
  4221e0:	92401c03 	and	x3, x0, #0xff
  4221e4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4221e8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5147
  4221ec:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5143
  4221f0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5147
  4221f4:	4b190000 	sub	w0, w0, w25
  4221f8:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5143
  4221fc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5147
  422200:	f100001f 	cmp	x0, #0x0
  422204:	1a9f07f6 	cset	w22, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5148
  422208:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5149
  42220c:	7100041f 	cmp	w0, #0x1
  422210:	54fda461 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 2)
  422214:	90002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5150 (discriminator 2)
  422218:	f85f0381 	ldur	x1, [x28, #-16]
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 2)
  42221c:	9127a000 	add	x0, x0, #0x9e8
  422220:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5152 (discriminator 2)
  422224:	f9400800 	ldr	x0, [x0, #16]
  422228:	91406000 	add	x0, x0, #0x18, lsl #12
  42222c:	f951b41b 	ldr	x27, [x0, #9064]
  422230:	eb01037f 	cmp	x27, x1
  422234:	54fda341 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5155 (discriminator 2)
  422238:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5154 (discriminator 2)
  42223c:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5156 (discriminator 2)
  422240:	aa1a03e0 	mov	x0, x26
  422244:	9400db9f 	bl	4590c0 <PyObject_Size>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5157 (discriminator 2)
  422248:	b7f93c20 	tbnz	x0, #63, 4249cc <_PyEval_EvalFrameDefault+0x7abc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5160
  42224c:	94024b75 	bl	4b5020 <PyLong_FromSsize_t>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5165
  422250:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5163
  422254:	51000ad6 	sub	w22, w22, #0x2
  422258:	8b36cf9c 	add	x28, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5160
  42225c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5164
  422260:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5165
  422264:	d1000420 	sub	x0, x1, #0x1
  422268:	f9000360 	str	x0, [x27]
  42226c:	b50000a0 	cbnz	x0, 422280 <_PyEval_EvalFrameDefault+0x5370>
  422270:	f9400761 	ldr	x1, [x27, #8]
  422274:	aa1b03e0 	mov	x0, x27
  422278:	f9401821 	ldr	x1, [x1, #48]
  42227c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5166 (discriminator 3)
  422280:	f9400340 	ldr	x0, [x26]
  422284:	d1000400 	sub	x0, x0, #0x1
  422288:	f9000340 	str	x0, [x26]
  42228c:	b50000a0 	cbnz	x0, 4222a0 <_PyEval_EvalFrameDefault+0x5390>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5166
  422290:	f9400741 	ldr	x1, [x26, #8]
  422294:	aa1a03e0 	mov	x0, x26
  422298:	f9401821 	ldr	x1, [x1, #48]
  42229c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5167 (discriminator 3)
  4222a0:	b4013bb6 	cbz	x22, 424a14 <_PyEval_EvalFrameDefault+0x7b04>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5170
  4222a4:	79401f00 	ldrh	w0, [x24, #14]
  4222a8:	3943a3e2 	ldrb	w2, [sp, #232]
  4222ac:	53087c19 	lsr	w25, w0, #8
  4222b0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5154
  4222b4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5170
  4222b8:	2a020000 	orr	w0, w0, w2
  4222bc:	92401c03 	and	x3, x0, #0xff
  4222c0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4222c4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5177
  4222c8:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5173
  4222cc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5177
  4222d0:	4b190000 	sub	w0, w0, w25
  4222d4:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  4222d8:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5178
  4222dc:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5179
  4222e0:	2a2003e1 	mvn	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5177
  4222e4:	1a9f07fb 	cset	w27, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5179
  4222e8:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5173
  4222ec:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5180
  4222f0:	7100081f 	cmp	w0, #0x2
  4222f4:	54fd9d41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  4222f8:	90002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  4222fc:	9127a000 	add	x0, x0, #0x9e8
  422300:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5182
  422304:	f9400800 	ldr	x0, [x0, #16]
  422308:	91406000 	add	x0, x0, #0x18, lsl #12
  42230c:	f951b000 	ldr	x0, [x0, #9056]
  422310:	eb1a001f 	cmp	x0, x26
  422314:	54fd9c41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5185 (discriminator 2)
  422318:	a97f6782 	ldp	x2, x25, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5187 (discriminator 2)
  42231c:	aa0203e0 	mov	x0, x2
  422320:	aa1903e1 	mov	x1, x25
  422324:	f90043e2 	str	x2, [sp, #128]
  422328:	9400fb1a 	bl	460f90 <PyObject_IsInstance>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5188 (discriminator 2)
  42232c:	f94043e2 	ldr	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5185 (discriminator 2)
  422330:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5184 (discriminator 2)
  422334:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5188 (discriminator 2)
  422338:	37f93280 	tbnz	w0, #31, 424988 <_PyEval_EvalFrameDefault+0x7a78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5192
  42233c:	93407c00 	sxtw	x0, w0
  422340:	f90043e2 	str	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5195
  422344:	51000b7b 	sub	w27, w27, #0x2
  422348:	8b3bcedc 	add	x28, x22, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5192
  42234c:	94010339 	bl	463030 <PyBool_FromLong>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5197
  422350:	f94043e2 	ldr	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5192
  422354:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5197
  422358:	f9400043 	ldr	x3, [x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5196
  42235c:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5197
  422360:	d1000460 	sub	x0, x3, #0x1
  422364:	f9000040 	str	x0, [x2]
  422368:	b50000a0 	cbnz	x0, 42237c <_PyEval_EvalFrameDefault+0x546c>
  42236c:	f9400443 	ldr	x3, [x2, #8]
  422370:	aa0203e0 	mov	x0, x2
  422374:	f9401862 	ldr	x2, [x3, #48]
  422378:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5198 (discriminator 3)
  42237c:	f9400320 	ldr	x0, [x25]
  422380:	d1000400 	sub	x0, x0, #0x1
  422384:	f9000320 	str	x0, [x25]
  422388:	b50000a0 	cbnz	x0, 42239c <_PyEval_EvalFrameDefault+0x548c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5198
  42238c:	f9400722 	ldr	x2, [x25, #8]
  422390:	aa1903e0 	mov	x0, x25
  422394:	f9401841 	ldr	x1, [x2, #48]
  422398:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5199 (discriminator 3)
  42239c:	f9400340 	ldr	x0, [x26]
  4223a0:	d1000400 	sub	x0, x0, #0x1
  4223a4:	f9000340 	str	x0, [x26]
  4223a8:	b50000a0 	cbnz	x0, 4223bc <_PyEval_EvalFrameDefault+0x54ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5199
  4223ac:	f9400741 	ldr	x1, [x26, #8]
  4223b0:	aa1a03e0 	mov	x0, x26
  4223b4:	f9401821 	ldr	x1, [x1, #48]
  4223b8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5200 (discriminator 3)
  4223bc:	b40180d6 	cbz	x22, 4253d4 <_PyEval_EvalFrameDefault+0x84c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5203
  4223c0:	79401f00 	ldrh	w0, [x24, #14]
  4223c4:	3943a3e2 	ldrb	w2, [sp, #232]
  4223c8:	53087c19 	lsr	w25, w0, #8
  4223cc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5184
  4223d0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5203
  4223d4:	2a020000 	orr	w0, w0, w2
  4223d8:	92401c03 	and	x3, x0, #0xff
  4223dc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4223e0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5107
  4223e4:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  4223e8:	d0001c00 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5104
  4223ec:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5107
  4223f0:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  4223f4:	911fa000 	add	x0, x0, #0x7e8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5107
  4223f8:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  4223fc:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  422400:	1a990728 	cinc	w8, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5109
  422404:	2a2803e1 	mvn	w1, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5107
  422408:	1a9f07e2 	cset	w2, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5109
  42240c:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5107
  422410:	b90083e2 	str	w2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  422414:	f9400741 	ldr	x1, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5104
  422418:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  42241c:	eb00003f 	cmp	x1, x0
  422420:	54fd93e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  422424:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5111
  422428:	b9401001 	ldr	w1, [x0, #16]
  42242c:	7102083f 	cmp	w1, #0x82
  422430:	54fd9361 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5123
  422434:	f9403be1 	ldr	x1, [sp, #112]
PyCFunction_GET_FUNCTION():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:41
  422438:	f9400405 	ldr	x5, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5115
  42243c:	4b0803fb 	neg	w27, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5114
  422440:	91003b13 	add	x19, x24, #0xe
PyCFunction_GET_SELF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  422444:	f9400f40 	ldr	x0, [x26, #24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  422448:	2a0803e2 	mov	w2, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5115
  42244c:	8b3bcf9b 	add	x27, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5123
  422450:	b4000061 	cbz	x1, 42245c <_PyEval_EvalFrameDefault+0x554c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5123 (discriminator 1)
  422454:	f9400822 	ldr	x2, [x1, #16]
  422458:	4b020102 	sub	w2, w8, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5120 (discriminator 4)
  42245c:	f9403be3 	ldr	x3, [sp, #112]
  422460:	93407c42 	sxtw	x2, w2
  422464:	aa1b03e1 	mov	x1, x27
  422468:	b900bbe8 	str	w8, [sp, #184]
  42246c:	d63f00a0 	blr	x5
  422470:	b940bbe8 	ldr	w8, [sp, #184]
  422474:	aa1b03fc 	mov	x28, x27
  422478:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5130 (discriminator 4)
  42247c:	8b28cf79 	add	x25, x27, w8, sxtw #3
  422480:	7100011f 	cmp	w8, #0x0
  422484:	5400018d 	b.le	4224b4 <_PyEval_EvalFrameDefault+0x55a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5131
  422488:	f9400380 	ldr	x0, [x28]
  42248c:	f9400001 	ldr	x1, [x0]
  422490:	d1000421 	sub	x1, x1, #0x1
  422494:	f9000001 	str	x1, [x0]
  422498:	b5000081 	cbnz	x1, 4224a8 <_PyEval_EvalFrameDefault+0x5598>
  42249c:	f9400401 	ldr	x1, [x0, #8]
  4224a0:	f9401821 	ldr	x1, [x1, #48]
  4224a4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5130 (discriminator 3)
  4224a8:	9100239c 	add	x28, x28, #0x8
  4224ac:	eb19039f 	cmp	x28, x25
  4224b0:	54fffec1 	b.ne	422488 <_PyEval_EvalFrameDefault+0x5578>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5133
  4224b4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5135
  4224b8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5133
  4224bc:	51000821 	sub	w1, w1, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5135
  4224c0:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5133
  4224c4:	8b21cf66 	add	x6, x27, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5134
  4224c8:	910020dc 	add	x28, x6, #0x8
  4224cc:	f821db76 	str	x22, [x27, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5135
  4224d0:	f9000340 	str	x0, [x26]
  4224d4:	b50000a0 	cbnz	x0, 4224e8 <_PyEval_EvalFrameDefault+0x55d8>
  4224d8:	f9400741 	ldr	x1, [x26, #8]
  4224dc:	aa1a03e0 	mov	x0, x26
  4224e0:	f9401821 	ldr	x1, [x1, #48]
  4224e4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5136 (discriminator 3)
  4224e8:	b40126b6 	cbz	x22, 4249bc <_PyEval_EvalFrameDefault+0x7aac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5139
  4224ec:	f94037e0 	ldr	x0, [sp, #104]
  4224f0:	91019000 	add	x0, x0, #0x64
  4224f4:	b9400000 	ldr	w0, [x0]
  4224f8:	35fe8ac0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5140 (discriminator 2)
  4224fc:	79401f00 	ldrh	w0, [x24, #14]
  422500:	3943a3e2 	ldrb	w2, [sp, #232]
  422504:	53087c19 	lsr	w25, w0, #8
  422508:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5114 (discriminator 2)
  42250c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5127 (discriminator 2)
  422510:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5140 (discriminator 2)
  422514:	2a020000 	orr	w0, w0, w2
  422518:	92401c03 	and	x3, x0, #0xff
  42251c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422520:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2035
  422524:	a97f5b9a 	ldp	x26, x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  422528:	f9400741 	ldr	x1, [x26, #8]
  42252c:	90001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2032
  422530:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  422534:	9105c000 	add	x0, x0, #0x170
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2032
  422538:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  42253c:	eb00003f 	cmp	x1, x0
  422540:	54fd8ae1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2037
  422544:	f94006c0 	ldr	x0, [x22, #8]
  422548:	eb01001f 	cmp	x0, x1
  42254c:	54fd8a81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2039 (discriminator 2)
  422550:	aa1603e1 	mov	x1, x22
  422554:	aa1a03e0 	mov	x0, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2040 (discriminator 2)
  422558:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2039 (discriminator 2)
  42255c:	9403e499 	bl	51b7c0 <PyUnicode_Concat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 2)
  422560:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2041 (discriminator 2)
  422564:	f81f8380 	stur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 2)
  422568:	d1000420 	sub	x0, x1, #0x1
  42256c:	f9000340 	str	x0, [x26]
  422570:	b401e460 	cbz	x0, 4261fc <_PyEval_EvalFrameDefault+0x92ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2043 (discriminator 3)
  422574:	f94002c0 	ldr	x0, [x22]
  422578:	d1000400 	sub	x0, x0, #0x1
  42257c:	f90002c0 	str	x0, [x22]
  422580:	b401e380 	cbz	x0, 4261f0 <_PyEval_EvalFrameDefault+0x92e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2044 (discriminator 3)
  422584:	f85f8380 	ldur	x0, [x28, #-8]
  422588:	b401e180 	cbz	x0, 4261b8 <_PyEval_EvalFrameDefault+0x92a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2048
  42258c:	79400b00 	ldrh	w0, [x24, #4]
  422590:	3943a3e2 	ldrb	w2, [sp, #232]
  422594:	53087c19 	lsr	w25, w0, #8
  422598:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2047
  42259c:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2048
  4225a0:	2a020000 	orr	w0, w0, w2
  4225a4:	92401c03 	and	x3, x0, #0xff
  4225a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4225ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2054
  4225b0:	a97f6b81 	ldp	x1, x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225b4:	f9400422 	ldr	x2, [x1, #8]
  4225b8:	90001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2051
  4225bc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225c0:	9105c000 	add	x0, x0, #0x170
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2051
  4225c4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225c8:	eb00005f 	cmp	x2, x0
  4225cc:	54fd8681 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2056
  4225d0:	f9400740 	ldr	x0, [x26, #8]
  4225d4:	eb02001f 	cmp	x0, x2
  4225d8:	54fd8621 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2060 (discriminator 2)
  4225dc:	39401700 	ldrb	w0, [x24, #5]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2061 (discriminator 2)
  4225e0:	8b000e96 	add	x22, x20, x0, lsl #3
  4225e4:	f94026c2 	ldr	x2, [x22, #72]
  4225e8:	eb01005f 	cmp	x2, x1
  4225ec:	54fd8581 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4225f0:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2060
  4225f4:	91002400 	add	x0, x0, #0x9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  4225f8:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2076
  4225fc:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  422600:	8b000e80 	add	x0, x20, x0, lsl #3
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  422604:	d1000463 	sub	x3, x3, #0x1
  422608:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  42260c:	94040c75 	bl	5257e0 <PyUnicode_Append>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2078
  422610:	f9400340 	ldr	x0, [x26]
  422614:	d1000400 	sub	x0, x0, #0x1
  422618:	f9000340 	str	x0, [x26]
  42261c:	b401dfe0 	cbz	x0, 426218 <_PyEval_EvalFrameDefault+0x9308>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2079 (discriminator 3)
  422620:	f94026c0 	ldr	x0, [x22, #72]
  422624:	b401df20 	cbz	x0, 426208 <_PyEval_EvalFrameDefault+0x92f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2084
  422628:	79400f00 	ldrh	w0, [x24, #6]
  42262c:	3943a3e2 	ldrb	w2, [sp, #232]
  422630:	53087c19 	lsr	w25, w0, #8
  422634:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2083
  422638:	91001b18 	add	x24, x24, #0x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2084
  42263c:	2a020000 	orr	w0, w0, w2
  422640:	92401c03 	and	x3, x0, #0xff
  422644:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422648:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2090
  42264c:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  422650:	f9400741 	ldr	x1, [x26, #8]
  422654:	90001be0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2087
  422658:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  42265c:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2087
  422660:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  422664:	eb00003f 	cmp	x1, x0
  422668:	54fd81a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2092
  42266c:	f9400760 	ldr	x0, [x27, #8]
  422670:	eb01001f 	cmp	x0, x1
  422674:	54fd8141 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2094 (discriminator 2)
  422678:	fd400b41 	ldr	d1, [x26, #16]
  42267c:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2096 (discriminator 2)
  422680:	1e602820 	fadd	d0, d1, d0
  422684:	9401ee4b 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 2)
  422688:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2096 (discriminator 2)
  42268c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2097 (discriminator 2)
  422690:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 2)
  422694:	d1000420 	sub	x0, x1, #0x1
  422698:	f9000360 	str	x0, [x27]
  42269c:	b401da40 	cbz	x0, 4261e4 <_PyEval_EvalFrameDefault+0x92d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2099 (discriminator 3)
  4226a0:	f9400340 	ldr	x0, [x26]
  4226a4:	d1000400 	sub	x0, x0, #0x1
  4226a8:	f9000340 	str	x0, [x26]
  4226ac:	b401d960 	cbz	x0, 4261d8 <_PyEval_EvalFrameDefault+0x92c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2100 (discriminator 3)
  4226b0:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2101 (discriminator 3)
  4226b4:	b401d8b6 	cbz	x22, 4261c8 <_PyEval_EvalFrameDefault+0x92b8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2105
  4226b8:	79400b00 	ldrh	w0, [x24, #4]
  4226bc:	3943a3e2 	ldrb	w2, [sp, #232]
  4226c0:	53087c19 	lsr	w25, w0, #8
  4226c4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2104
  4226c8:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2105
  4226cc:	2a020000 	orr	w0, w0, w2
  4226d0:	92401c03 	and	x3, x0, #0xff
  4226d4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4226d8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2111
  4226dc:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226e0:	f9400741 	ldr	x1, [x26, #8]
  4226e4:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2108
  4226e8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226ec:	91078000 	add	x0, x0, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2108
  4226f0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226f4:	eb00003f 	cmp	x1, x0
  4226f8:	54fd7d21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2113
  4226fc:	f9400760 	ldr	x0, [x27, #8]
  422700:	eb01001f 	cmp	x0, x1
  422704:	54fd7cc1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2115 (discriminator 2)
  422708:	aa1b03e1 	mov	x1, x27
  42270c:	aa1a03e0 	mov	x0, x26
  422710:	94025330 	bl	4b73d0 <_PyLong_Add>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 2)
  422714:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2115 (discriminator 2)
  422718:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2116 (discriminator 2)
  42271c:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 2)
  422720:	d1000420 	sub	x0, x1, #0x1
  422724:	f9000360 	str	x0, [x27]
  422728:	b4011700 	cbz	x0, 424a08 <_PyEval_EvalFrameDefault+0x7af8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2118 (discriminator 3)
  42272c:	f9400340 	ldr	x0, [x26]
  422730:	d1000400 	sub	x0, x0, #0x1
  422734:	f9000340 	str	x0, [x26]
  422738:	b4011520 	cbz	x0, 4249dc <_PyEval_EvalFrameDefault+0x7acc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2119 (discriminator 3)
  42273c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2120 (discriminator 3)
  422740:	b4011556 	cbz	x22, 4249e8 <_PyEval_EvalFrameDefault+0x7ad8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2124
  422744:	79400b00 	ldrh	w0, [x24, #4]
  422748:	3943a3e2 	ldrb	w2, [sp, #232]
  42274c:	53087c19 	lsr	w25, w0, #8
  422750:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2123
  422754:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2124
  422758:	2a020000 	orr	w0, w0, w2
  42275c:	92401c03 	and	x3, x0, #0xff
  422760:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422764:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1996
  422768:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  42276c:	f9400741 	ldr	x1, [x26, #8]
  422770:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1993
  422774:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  422778:	91078000 	add	x0, x0, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1993
  42277c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  422780:	eb00003f 	cmp	x1, x0
  422784:	54fd78c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1998 (discriminator 2)
  422788:	f9400760 	ldr	x0, [x27, #8]
  42278c:	eb01001f 	cmp	x0, x1
  422790:	54fd7861 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2000 (discriminator 2)
  422794:	aa1b03e1 	mov	x1, x27
  422798:	aa1a03e0 	mov	x0, x26
  42279c:	94025429 	bl	4b7840 <_PyLong_Subtract>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 2)
  4227a0:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2000 (discriminator 2)
  4227a4:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2001 (discriminator 2)
  4227a8:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 2)
  4227ac:	d1000420 	sub	x0, x1, #0x1
  4227b0:	f9000360 	str	x0, [x27]
  4227b4:	b4012580 	cbz	x0, 424c64 <_PyEval_EvalFrameDefault+0x7d54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2003 (discriminator 3)
  4227b8:	f9400340 	ldr	x0, [x26]
  4227bc:	d1000400 	sub	x0, x0, #0x1
  4227c0:	f9000340 	str	x0, [x26]
  4227c4:	b40124a0 	cbz	x0, 424c58 <_PyEval_EvalFrameDefault+0x7d48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2004 (discriminator 3)
  4227c8:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2005 (discriminator 3)
  4227cc:	b40123f6 	cbz	x22, 424c48 <_PyEval_EvalFrameDefault+0x7d38>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2009
  4227d0:	79400b00 	ldrh	w0, [x24, #4]
  4227d4:	3943a3e2 	ldrb	w2, [sp, #232]
  4227d8:	53087c19 	lsr	w25, w0, #8
  4227dc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2008
  4227e0:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2009
  4227e4:	2a020000 	orr	w0, w0, w2
  4227e8:	92401c03 	and	x3, x0, #0xff
  4227ec:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4227f0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1975
  4227f4:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  4227f8:	f9400741 	ldr	x1, [x26, #8]
  4227fc:	90001be0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1972
  422800:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  422804:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1972
  422808:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  42280c:	eb00003f 	cmp	x1, x0
  422810:	54fd7461 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1977 (discriminator 2)
  422814:	f9400760 	ldr	x0, [x27, #8]
  422818:	eb01001f 	cmp	x0, x1
  42281c:	54fd7401 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1979 (discriminator 2)
  422820:	fd400b41 	ldr	d1, [x26, #16]
  422824:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1981 (discriminator 2)
  422828:	1e600820 	fmul	d0, d1, d0
  42282c:	9401ede1 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 2)
  422830:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1981 (discriminator 2)
  422834:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1982 (discriminator 2)
  422838:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 2)
  42283c:	d1000420 	sub	x0, x1, #0x1
  422840:	f9000360 	str	x0, [x27]
  422844:	b4011900 	cbz	x0, 424b64 <_PyEval_EvalFrameDefault+0x7c54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1984 (discriminator 3)
  422848:	f9400340 	ldr	x0, [x26]
  42284c:	d1000400 	sub	x0, x0, #0x1
  422850:	f9000340 	str	x0, [x26]
  422854:	b4011820 	cbz	x0, 424b58 <_PyEval_EvalFrameDefault+0x7c48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1985 (discriminator 3)
  422858:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1986 (discriminator 3)
  42285c:	b40118b6 	cbz	x22, 424b70 <_PyEval_EvalFrameDefault+0x7c60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1990
  422860:	79400b00 	ldrh	w0, [x24, #4]
  422864:	3943a3e2 	ldrb	w2, [sp, #232]
  422868:	53087c19 	lsr	w25, w0, #8
  42286c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1989
  422870:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1990
  422874:	2a020000 	orr	w0, w0, w2
  422878:	92401c03 	and	x3, x0, #0xff
  42287c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422880:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5591
  422884:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5588
  422888:	f9001e98 	str	x24, [x20, #56]
  42288c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5591
  422890:	71003c1f 	cmp	w0, #0xf
  422894:	54000448 	b.hi	42291c <_PyEval_EvalFrameDefault+0x5a0c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5595
  422898:	2a1903e3 	mov	w3, w25
  42289c:	91012284 	add	x4, x20, #0x48
  4228a0:	aa1803e2 	mov	x2, x24
  4228a4:	a97f0780 	ldp	x0, x1, [x28, #-16]
  4228a8:	94069a86 	bl	5c92c0 <_Py_Specialize_BinaryOp>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5596
  4228ac:	39400301 	ldrb	w1, [x24]
  4228b0:	3943a3e3 	ldrb	w3, [sp, #232]
  4228b4:	910442e0 	add	x0, x23, #0x110
  4228b8:	2a010063 	orr	w3, w3, w1
  4228bc:	93407c63 	sxtw	x3, w3
  4228c0:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4228c4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5616
  4228c8:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5619
  4228cc:	d00014a2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5616
  4228d0:	53087c03 	lsr	w3, w0, #8
  4228d4:	2a192079 	orr	w25, w3, w25, lsl #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5619
  4228d8:	91384042 	add	x2, x2, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5627
  4228dc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5613
  4228e0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5627
  4228e4:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5619
  4228e8:	92401c00 	and	x0, x0, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5627
  4228ec:	38606843 	ldrb	w3, [x2, x0]
  4228f0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4228f4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5634
  4228f8:	79400701 	ldrh	w1, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5636
  4228fc:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5635
  422900:	53185f25 	lsl	w5, w25, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5630
  422904:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5636
  422908:	91000b18 	add	x24, x24, #0x2
  42290c:	92401c23 	and	x3, x1, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5635
  422910:	2a4120b9 	orr	w25, w5, w1, lsr #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5636
  422914:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  422918:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5600
  42291c:	51004000 	sub	w0, w0, #0x10
  422920:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5572
  422924:	f85f8f9a 	ldr	x26, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5577
  422928:	912542e0 	add	x0, x23, #0x950
  42292c:	f879d802 	ldr	x2, [x0, w25, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5573
  422930:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5577
  422934:	aa1a03e1 	mov	x1, x26
  422938:	aa1b03e0 	mov	x0, x27
  42293c:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5578
  422940:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5577
  422944:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5578
  422948:	d1000420 	sub	x0, x1, #0x1
  42294c:	f9000360 	str	x0, [x27]
  422950:	b50000a0 	cbnz	x0, 422964 <_PyEval_EvalFrameDefault+0x5a54>
  422954:	f9400761 	ldr	x1, [x27, #8]
  422958:	aa1b03e0 	mov	x0, x27
  42295c:	f9401821 	ldr	x1, [x1, #48]
  422960:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5579 (discriminator 3)
  422964:	f9400340 	ldr	x0, [x26]
  422968:	d1000400 	sub	x0, x0, #0x1
  42296c:	f9000340 	str	x0, [x26]
  422970:	b50000a0 	cbnz	x0, 422984 <_PyEval_EvalFrameDefault+0x5a74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5579
  422974:	f9400741 	ldr	x1, [x26, #8]
  422978:	aa1a03e0 	mov	x0, x26
  42297c:	f9401821 	ldr	x1, [x1, #48]
  422980:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5580 (discriminator 3)
  422984:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5581 (discriminator 3)
  422988:	b400bef6 	cbz	x22, 424164 <_PyEval_EvalFrameDefault+0x7254>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5585
  42298c:	79400660 	ldrh	w0, [x19, #2]
  422990:	3943a3e2 	ldrb	w2, [sp, #232]
  422994:	53087c19 	lsr	w25, w0, #8
  422998:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5584
  42299c:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5585
  4229a0:	2a020000 	orr	w0, w0, w2
  4229a4:	92401c03 	and	x3, x0, #0xff
  4229a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4229ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2212
  4229b0:	f85f0396 	ldur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229b4:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2210
  4229b8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229bc:	91260000 	add	x0, x0, #0x980
  4229c0:	f94006c1 	ldr	x1, [x22, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2210
  4229c4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229c8:	eb00003f 	cmp	x1, x0
  4229cc:	54fd6681 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2215 (discriminator 2)
  4229d0:	aa1c03f9 	mov	x25, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2216 (discriminator 2)
  4229d4:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2215 (discriminator 2)
  4229d8:	f85f8f3b 	ldr	x27, [x25, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2216 (discriminator 2)
  4229dc:	aa1b03e1 	mov	x1, x27
  4229e0:	94027854 	bl	4c0b30 <PyDict_GetItemWithError>
  4229e4:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2217 (discriminator 2)
  4229e8:	b400d000 	cbz	x0, 4243e8 <_PyEval_EvalFrameDefault+0x74d8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4229ec:	f9400000 	ldr	x0, [x0]
  4229f0:	91000400 	add	x0, x0, #0x1
  4229f4:	f9000340 	str	x0, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2222
  4229f8:	f9400360 	ldr	x0, [x27]
  4229fc:	d1000400 	sub	x0, x0, #0x1
  422a00:	f9000360 	str	x0, [x27]
  422a04:	b50000a0 	cbnz	x0, 422a18 <_PyEval_EvalFrameDefault+0x5b08>
  422a08:	f9400761 	ldr	x1, [x27, #8]
  422a0c:	aa1b03e0 	mov	x0, x27
  422a10:	f9401821 	ldr	x1, [x1, #48]
  422a14:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224 (discriminator 3)
  422a18:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2223 (discriminator 3)
  422a1c:	f81f833a 	stur	x26, [x25, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224 (discriminator 3)
  422a20:	d1000400 	sub	x0, x0, #0x1
  422a24:	f90002c0 	str	x0, [x22]
  422a28:	b50000a0 	cbnz	x0, 422a3c <_PyEval_EvalFrameDefault+0x5b2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224
  422a2c:	f94006c1 	ldr	x1, [x22, #8]
  422a30:	aa1603e0 	mov	x0, x22
  422a34:	f9401821 	ldr	x1, [x1, #48]
  422a38:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2226 (discriminator 3)
  422a3c:	79401700 	ldrh	w0, [x24, #10]
  422a40:	3943a3e3 	ldrb	w3, [sp, #232]
  422a44:	aa1903fc 	mov	x28, x25
  422a48:	53087c19 	lsr	w25, w0, #8
  422a4c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2225 (discriminator 3)
  422a50:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2226 (discriminator 3)
  422a54:	2a030000 	orr	w0, w0, w3
  422a58:	92401c03 	and	x3, x0, #0xff
  422a5c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422a60:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4730
  422a64:	91000b1a 	add	x26, x24, #0x2
  422a68:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4733
  422a6c:	12800020 	mov	w0, #0xfffffffe            	// #-2
  422a70:	4b190000 	sub	w0, w0, w25
  422a74:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422a78:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4734
  422a7c:	1a990733 	cinc	w19, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4735
  422a80:	2a3303e0 	mvn	w0, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4734
  422a84:	2a1303fb 	mov	w27, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4735
  422a88:	f860db96 	ldr	x22, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4733
  422a8c:	1a9f07e0 	cset	w0, ne	// ne = any
  422a90:	b90083e0 	str	w0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4736
  422a94:	f9403be0 	ldr	x0, [sp, #112]
  422a98:	b4000060 	cbz	x0, 422aa4 <_PyEval_EvalFrameDefault+0x5b94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4736 (discriminator 1)
  422a9c:	f940081b 	ldr	x27, [x0, #16]
  422aa0:	4b1b027b 	sub	w27, w19, w27
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 4)
  422aa4:	f94006c1 	ldr	x1, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4738 (discriminator 4)
  422aa8:	b0001be0 	adrp	x0, 79f000 <float_as_number+0x88>
  422aac:	911d2000 	add	x0, x0, #0x748
  422ab0:	eb00003f 	cmp	x1, x0
  422ab4:	54000a00 	b.eq	422bf4 <_PyEval_EvalFrameDefault+0x5ce4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4765
  422ab8:	937d7e62 	sbfiz	x2, x19, #3, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4763
  422abc:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4765
  422ac0:	f9005fe2 	str	x2, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4764
  422ac4:	cb020398 	sub	x24, x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4763
  422ac8:	34000860 	cbz	w0, 422bd4 <_PyEval_EvalFrameDefault+0x5cc4>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7313
  422acc:	d0001c02 	adrp	x2, 7a4000 <_PyManagedBuffer_Type+0x180>
  422ad0:	d0001c00 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
  422ad4:	91260042 	add	x2, x2, #0x980
  422ad8:	911fa000 	add	x0, x0, #0x7e8
  422adc:	eb02003f 	cmp	x1, x2
  422ae0:	fa401024 	ccmp	x1, x0, #0x4, ne	// ne = any
  422ae4:	54011380 	b.eq	424d54 <_PyEval_EvalFrameDefault+0x7e44>  // b.none
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4764 (discriminator 1)
  422ae8:	93407f79 	sxtw	x25, w27
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7317 (discriminator 1)
  422aec:	d0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
  422af0:	911d4000 	add	x0, x0, #0x750
  422af4:	f100033f 	cmp	x25, #0x0
  422af8:	fa40c020 	ccmp	x1, x0, #0x0, gt
  422afc:	54010ba0 	b.eq	424c70 <_PyEval_EvalFrameDefault+0x7d60>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7336
  422b00:	f9403be3 	ldr	x3, [sp, #112]
  422b04:	aa1803e1 	mov	x1, x24
  422b08:	b2410322 	orr	x2, x25, #0x8000000000000000
  422b0c:	aa1603e0 	mov	x0, x22
  422b10:	940163e4 	bl	47baa0 <PyObject_Vectorcall>
  422b14:	aa0003f8 	mov	x24, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4776
  422b18:	f94002c0 	ldr	x0, [x22]
  422b1c:	d1000400 	sub	x0, x0, #0x1
  422b20:	f90002c0 	str	x0, [x22]
  422b24:	b50000a0 	cbnz	x0, 422b38 <_PyEval_EvalFrameDefault+0x5c28>
  422b28:	f94006c1 	ldr	x1, [x22, #8]
  422b2c:	aa1603e0 	mov	x0, x22
  422b30:	f9401821 	ldr	x1, [x1, #48]
  422b34:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4778 (discriminator 3)
  422b38:	f9405fe0 	ldr	x0, [sp, #184]
  422b3c:	4b1303f6 	neg	w22, w19
  422b40:	8b36cf96 	add	x22, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4779 (discriminator 3)
  422b44:	aa1603fb 	mov	x27, x22
  422b48:	8b0002dc 	add	x28, x22, x0
  422b4c:	7100027f 	cmp	w19, #0x0
  422b50:	5400018d 	b.le	422b80 <_PyEval_EvalFrameDefault+0x5c70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4780
  422b54:	f9400360 	ldr	x0, [x27]
  422b58:	f9400002 	ldr	x2, [x0]
  422b5c:	d1000442 	sub	x2, x2, #0x1
  422b60:	f9000002 	str	x2, [x0]
  422b64:	b5000082 	cbnz	x2, 422b74 <_PyEval_EvalFrameDefault+0x5c64>
  422b68:	f9400402 	ldr	x2, [x0, #8]
  422b6c:	f9401842 	ldr	x2, [x2, #48]
  422b70:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4779 (discriminator 3)
  422b74:	9100237b 	add	x27, x27, #0x8
  422b78:	eb1c037f 	cmp	x27, x28
  422b7c:	54fffec1 	b.ne	422b54 <_PyEval_EvalFrameDefault+0x5c44>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4782
  422b80:	b94083e0 	ldr	w0, [sp, #128]
  422b84:	51000800 	sub	w0, w0, #0x2
  422b88:	8b20cec6 	add	x6, x22, w0, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4783
  422b8c:	910020dc 	add	x28, x6, #0x8
  422b90:	f820dad8 	str	x24, [x22, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4784
  422b94:	b4011638 	cbz	x24, 424e58 <_PyEval_EvalFrameDefault+0x7f48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4788
  422b98:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4787
  422b9c:	91002353 	add	x19, x26, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4788
  422ba0:	91019000 	add	x0, x0, #0x64
  422ba4:	b9400000 	ldr	w0, [x0]
  422ba8:	35fe5540 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4789 (discriminator 2)
  422bac:	79401340 	ldrh	w0, [x26, #8]
  422bb0:	3943a3e2 	ldrb	w2, [sp, #232]
  422bb4:	53087c19 	lsr	w25, w0, #8
  422bb8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4787 (discriminator 2)
  422bbc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4774 (discriminator 2)
  422bc0:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4789 (discriminator 2)
  422bc4:	2a020000 	orr	w0, w0, w2
  422bc8:	92401c03 	and	x3, x0, #0xff
  422bcc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422bd0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4769
  422bd4:	93407f62 	sxtw	x2, w27
  422bd8:	f9403be3 	ldr	x3, [sp, #112]
  422bdc:	aa1803e1 	mov	x1, x24
  422be0:	aa1603e0 	mov	x0, x22
  422be4:	b2410042 	orr	x2, x2, #0x8000000000000000
  422be8:	940163ae 	bl	47baa0 <PyObject_Vectorcall>
  422bec:	aa0003f8 	mov	x24, x0
  422bf0:	17ffffca 	b	422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4738 (discriminator 1)
  422bf4:	f9400aa0 	ldr	x0, [x21, #16]
  422bf8:	f942c800 	ldr	x0, [x0, #1424]
  422bfc:	b5fff5e0 	cbnz	x0, 422ab8 <_PyEval_EvalFrameDefault+0x5ba8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4739
  422c00:	f9401ac0 	ldr	x0, [x22, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4740
  422c04:	d2800002 	mov	x2, #0x0                   	// #0
  422c08:	b9403000 	ldr	w0, [x0, #48]
  422c0c:	37000040 	tbnz	w0, #0, 422c14 <_PyEval_EvalFrameDefault+0x5d04>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4740 (discriminator 1)
  422c10:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c14:	f9403be5 	ldr	x5, [sp, #112]
  422c18:	aa1603e1 	mov	x1, x22
  422c1c:	93407f64 	sxtw	x4, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4741 (discriminator 4)
  422c20:	4b1303f3 	neg	w19, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c24:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4741 (discriminator 4)
  422c28:	8b33cf93 	add	x19, x28, w19, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c2c:	aa1303e3 	mov	x3, x19
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 4)
  422c30:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c34:	94054eaf 	bl	5766f0 <_PyEvalFramePushAndInit>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4747 (discriminator 4)
  422c38:	b94083e1 	ldr	w1, [sp, #128]
  422c3c:	51000836 	sub	w22, w1, #0x2
  422c40:	8b36ce76 	add	x22, x19, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4750 (discriminator 4)
  422c44:	b4011140 	cbz	x0, 424e6c <_PyEval_EvalFrameDefault+0x7f5c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4755
  422c48:	91001b5a 	add	x26, x26, #0x6
  422c4c:	b94022a3 	ldr	w3, [x21, #32]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422c50:	cb1702c1 	sub	x1, x22, x23
  422c54:	9343fc21 	asr	x1, x1, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4755
  422c58:	f9001e9a 	str	x26, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422c5c:	b9004281 	str	w1, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4756
  422c60:	f9001814 	str	x20, [x0, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4759
  422c64:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4746
  422c68:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4757
  422c6c:	f9007be0 	str	x0, [sp, #240]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4759
  422c70:	17ffe8c1 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4794
  422c74:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4792
  422c78:	f9001e98 	str	x24, [x20, #56]
  422c7c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4794
  422c80:	71003c1f 	cmp	w0, #0xf
  422c84:	54000448 	b.hi	422d0c <_PyEval_EvalFrameDefault+0x5dfc>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4796
  422c88:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4799
  422c8c:	f9403be3 	ldr	x3, [sp, #112]
  422c90:	2a1903e4 	mov	w4, w25
  422c94:	aa1803e1 	mov	x1, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4796
  422c98:	4b190000 	sub	w0, w0, w25
  422c9c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422ca0:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4797
  422ca4:	1a990722 	cinc	w2, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4798
  422ca8:	2a2203e0 	mvn	w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4799
  422cac:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422cb0:	9406989c 	bl	5c8f20 <_Py_Specialize_Precall>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4801
  422cb4:	37f8b3c0 	tbnz	w0, #31, 42432c <_PyEval_EvalFrameDefault+0x741c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4805
  422cb8:	39400301 	ldrb	w1, [x24]
  422cbc:	3943a3e3 	ldrb	w3, [sp, #232]
  422cc0:	910442e0 	add	x0, x23, #0x110
  422cc4:	2a010063 	orr	w3, w3, w1
  422cc8:	93407c63 	sxtw	x3, w3
  422ccc:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  422cd0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422cd4:	f9404fe3 	ldr	x3, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cd8:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422cdc:	8b39cc65 	add	x5, x3, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422ce0:	53087c19 	lsr	w25, w0, #8
  422ce4:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422ce8:	f9400ca3 	ldr	x3, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cec:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4723
  422cf0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cf4:	91000b18 	add	x24, x24, #0x2
  422cf8:	2a020000 	orr	w0, w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422cfc:	f9003be3 	str	x3, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422d00:	92401c03 	and	x3, x0, #0xff
  422d04:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422d08:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4809
  422d0c:	51004000 	sub	w0, w0, #0x10
  422d10:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4810
  422d14:	17fffa8f 	b	421750 <_PyEval_EvalFrameDefault+0x4840>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4901
  422d18:	f9400aa0 	ldr	x0, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4899
  422d1c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4901
  422d20:	f942c800 	ldr	x0, [x0, #1424]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4899
  422d24:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4901
  422d28:	b5fd4ba0 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4903 (discriminator 2)
  422d2c:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4906 (discriminator 2)
  422d30:	b0001be0 	adrp	x0, 79f000 <float_as_number+0x88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4903 (discriminator 2)
  422d34:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4906 (discriminator 2)
  422d38:	911d2000 	add	x0, x0, #0x748
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4903 (discriminator 2)
  422d3c:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  422d40:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4904 (discriminator 2)
  422d44:	1a99073b 	cinc	w27, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4905 (discriminator 2)
  422d48:	2a3b03e1 	mvn	w1, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4903 (discriminator 2)
  422d4c:	1a9f07fa 	cset	w26, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4905 (discriminator 2)
  422d50:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4906 (discriminator 2)
  422d54:	f9400422 	ldr	x2, [x1, #8]
  422d58:	eb00005f 	cmp	x2, x0
  422d5c:	54fd4a01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4908 (discriminator 2)
  422d60:	b9408022 	ldr	w2, [x1, #128]
  422d64:	b9400700 	ldr	w0, [x24, #4]
  422d68:	6b00005f 	cmp	w2, w0
  422d6c:	54fd4981 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4909 (discriminator 2)
  422d70:	f9401829 	ldr	x9, [x1, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4910 (discriminator 2)
  422d74:	b9403920 	ldr	w0, [x9, #56]
  422d78:	6b1b001f 	cmp	w0, w27
  422d7c:	54fd490b 	b.lt	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4911 (discriminator 2)
  422d80:	79401302 	ldrh	w2, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4912 (discriminator 2)
  422d84:	6b02037f 	cmp	w27, w2
  422d88:	54fd48ab 	b.lt	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4914 (discriminator 2)
  422d8c:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422d90:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4914 (discriminator 2)
  422d94:	f90043e1 	str	x1, [sp, #128]
  422d98:	b900a3e2 	str	w2, [sp, #160]
  422d9c:	f90057e9 	str	x9, [sp, #168]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422da0:	aa1703f9 	mov	x25, x23
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422da4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4914 (discriminator 2)
  422da8:	9405d7ea 	bl	598d50 <_PyFrame_Push>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422dac:	f94043e1 	ldr	x1, [sp, #128]
  422db0:	f94057e9 	ldr	x9, [sp, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4914 (discriminator 2)
  422db4:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422db8:	b940a3e2 	ldr	w2, [sp, #160]
  422dbc:	b400af40 	cbz	x0, 4243a4 <_PyEval_EvalFrameDefault+0x7494>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4919
  422dc0:	4b1b03e0 	neg	w0, w27
  422dc4:	937d7c00 	sbfiz	x0, x0, #3, #32
  422dc8:	8b000396 	add	x22, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920
  422dcc:	3400021b 	cbz	w27, 422e0c <_PyEval_EvalFrameDefault+0x5efc>
  422dd0:	91012083 	add	x3, x4, #0x48
  422dd4:	7100077f 	cmp	w27, #0x1
  422dd8:	540000c0 	b.eq	422df0 <_PyEval_EvalFrameDefault+0x5ee0>  // b.none
  422ddc:	91002000 	add	x0, x0, #0x8
  422de0:	91012083 	add	x3, x4, #0x48
  422de4:	8b000380 	add	x0, x28, x0
  422de8:	eb00007f 	cmp	x3, x0
  422dec:	5400ae01 	b.ne	4243ac <_PyEval_EvalFrameDefault+0x749c>  // b.any
  422df0:	d2800000 	mov	x0, #0x0                   	// #0
  422df4:	937d7f65 	sbfiz	x5, x27, #3, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  422df8:	f8606ac6 	ldr	x6, [x22, x0]
  422dfc:	f8206866 	str	x6, [x3, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920 (discriminator 3)
  422e00:	91002000 	add	x0, x0, #0x8
  422e04:	eb05001f 	cmp	x0, x5
  422e08:	54ffff81 	b.ne	422df8 <_PyEval_EvalFrameDefault+0x5ee8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4923
  422e0c:	b9403923 	ldr	w3, [x9, #56]
  422e10:	6b1b007f 	cmp	w3, w27
  422e14:	540001ed 	b.le	422e50 <_PyEval_EvalFrameDefault+0x5f40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4924
  422e18:	f9401c26 	ldr	x6, [x1, #56]
  422e1c:	8b3bcc80 	add	x0, x4, w27, sxtw #3
  422e20:	4b02037b 	sub	w27, w27, w2
  422e24:	91012000 	add	x0, x0, #0x48
  422e28:	4b020062 	sub	w2, w3, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4924 (discriminator 3)
  422e2c:	8b3bccc1 	add	x1, x6, w27, sxtw #3
  422e30:	f9400c21 	ldr	x1, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4923 (discriminator 3)
  422e34:	1100077b 	add	w27, w27, #0x1
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 3)
  422e38:	f9400025 	ldr	x5, [x1]
  422e3c:	910004a5 	add	x5, x5, #0x1
  422e40:	f9000025 	str	x5, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4927 (discriminator 3)
  422e44:	f8008401 	str	x1, [x0], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4923 (discriminator 3)
  422e48:	6b02037f 	cmp	w27, w2
  422e4c:	54ffff01 	b.ne	422e2c <_PyEval_EvalFrameDefault+0x5f1c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4929
  422e50:	b9404d20 	ldr	w0, [x9, #76]
  422e54:	6b00007f 	cmp	w3, w0
  422e58:	54ff682a 	b.ge	421b5c <_PyEval_EvalFrameDefault+0x4c4c>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4930
  422e5c:	51000402 	sub	w2, w0, #0x1
  422e60:	52800001 	mov	w1, #0x0                   	// #0
  422e64:	8b23cc80 	add	x0, x4, w3, sxtw #3
  422e68:	91012000 	add	x0, x0, #0x48
  422e6c:	4b030042 	sub	w2, w2, w3
  422e70:	f9003fe4 	str	x4, [sp, #120]
  422e74:	91000442 	add	x2, x2, #0x1
  422e78:	d37df042 	lsl	x2, x2, #3
  422e7c:	97ffe771 	bl	41cc40 <memset@plt>
  422e80:	f9403fe4 	ldr	x4, [sp, #120]
  422e84:	17fffb36 	b	421b5c <_PyEval_EvalFrameDefault+0x4c4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4945
  422e88:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4941
  422e8c:	f9001e98 	str	x24, [x20, #56]
  422e90:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4945
  422e94:	b5fd4040 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4948 (discriminator 2)
  422e98:	b0001c21 	adrp	x1, 7a7000 <frozenset_methods+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4946 (discriminator 2)
  422e9c:	a97f5b80 	ldp	x0, x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4948 (discriminator 2)
  422ea0:	91396021 	add	x1, x1, #0xe58
  422ea4:	eb01001f 	cmp	x0, x1
  422ea8:	54fd3fa1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 2)
  422eac:	f94006da 	ldr	x26, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4950 (discriminator 2)
  422eb0:	91003b13 	add	x19, x24, #0xe
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  422eb4:	f9400341 	ldr	x1, [x26]
  422eb8:	91000421 	add	x1, x1, #0x1
  422ebc:	f9000341 	str	x1, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4952 (discriminator 2)
  422ec0:	f9400001 	ldr	x1, [x0]
  422ec4:	d1000421 	sub	x1, x1, #0x1
  422ec8:	f9000001 	str	x1, [x0]
  422ecc:	b5000081 	cbnz	x1, 422edc <_PyEval_EvalFrameDefault+0x5fcc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4952
  422ed0:	f9400401 	ldr	x1, [x0, #8]
  422ed4:	f9401821 	ldr	x1, [x1, #48]
  422ed8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4953 (discriminator 3)
  422edc:	f94002c0 	ldr	x0, [x22]
  422ee0:	d1000400 	sub	x0, x0, #0x1
  422ee4:	f90002c0 	str	x0, [x22]
  422ee8:	b50000a0 	cbnz	x0, 422efc <_PyEval_EvalFrameDefault+0x5fec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4953
  422eec:	f94006c1 	ldr	x1, [x22, #8]
  422ef0:	aa1603e0 	mov	x0, x22
  422ef4:	f9401821 	ldr	x1, [x1, #48]
  422ef8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4954 (discriminator 3)
  422efc:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4956 (discriminator 3)
  422f00:	79401f00 	ldrh	w0, [x24, #14]
  422f04:	53087c19 	lsr	w25, w0, #8
  422f08:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4955 (discriminator 3)
  422f0c:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4956 (discriminator 3)
  422f10:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4950 (discriminator 3)
  422f14:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4956 (discriminator 3)
  422f18:	2a020000 	orr	w0, w0, w2
  422f1c:	92401c03 	and	x3, x0, #0xff
  422f20:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422f24:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4831
  422f28:	51004000 	sub	w0, w0, #0x10
  422f2c:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4832
  422f30:	17fffecf 	b	422a6c <_PyEval_EvalFrameDefault+0x5b5c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5231
  422f34:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5229
  422f38:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5231
  422f3c:	4b190000 	sub	w0, w0, w25
  422f40:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422f44:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5232
  422f48:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5234
  422f4c:	2a2003e1 	mvn	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5233
  422f50:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5229
  422f54:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5235
  422f58:	7100081f 	cmp	w0, #0x2
  422f5c:	54fd3a01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5236 (discriminator 2)
  422f60:	f9400741 	ldr	x1, [x26, #8]
  422f64:	d0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
  422f68:	911d4000 	add	x0, x0, #0x750
  422f6c:	eb00003f 	cmp	x1, x0
  422f70:	54fd3961 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5237 (discriminator 2)
  422f74:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5238 (discriminator 2)
  422f78:	b9401001 	ldr	w1, [x0, #16]
  422f7c:	7100203f 	cmp	w1, #0x8
  422f80:	54fd38e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5239 (discriminator 2)
  422f84:	a97f6f84 	ldp	x4, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5241 (discriminator 2)
  422f88:	f9400482 	ldr	x2, [x4, #8]
  422f8c:	f9400b41 	ldr	x1, [x26, #16]
  422f90:	eb01005f 	cmp	x2, x1
  422f94:	54fd3841 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  422f98:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5244 (discriminator 2)
  422f9c:	f9400403 	ldr	x3, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5243 (discriminator 2)
  422fa0:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  422fa4:	51000420 	sub	w0, w1, #0x1
  422fa8:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  422fac:	7100003f 	cmp	w1, #0x0
  422fb0:	54009a8d 	b.le	424300 <_PyEval_EvalFrameDefault+0x73f0>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5250
  422fb4:	aa0403e0 	mov	x0, x4
  422fb8:	aa1b03e1 	mov	x1, x27
  422fbc:	f90043e4 	str	x4, [sp, #128]
  422fc0:	d63f0060 	blr	x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5253
  422fc4:	f94043e4 	ldr	x4, [sp, #128]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  422fc8:	b94022a3 	ldr	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5250
  422fcc:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5253
  422fd0:	f9400082 	ldr	x2, [x4]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  422fd4:	11000463 	add	w3, w3, #0x1
  422fd8:	b90022a3 	str	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5253
  422fdc:	d1000440 	sub	x0, x2, #0x1
  422fe0:	f9000080 	str	x0, [x4]
  422fe4:	b50000a0 	cbnz	x0, 422ff8 <_PyEval_EvalFrameDefault+0x60e8>
  422fe8:	f9400481 	ldr	x1, [x4, #8]
  422fec:	aa0403e0 	mov	x0, x4
  422ff0:	f9401821 	ldr	x1, [x1, #48]
  422ff4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5254 (discriminator 3)
  422ff8:	f9400360 	ldr	x0, [x27]
  422ffc:	d1000400 	sub	x0, x0, #0x1
  423000:	f9000360 	str	x0, [x27]
  423004:	b50000a0 	cbnz	x0, 423018 <_PyEval_EvalFrameDefault+0x6108>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5254
  423008:	f9400761 	ldr	x1, [x27, #8]
  42300c:	aa1b03e0 	mov	x0, x27
  423010:	f9401821 	ldr	x1, [x1, #48]
  423014:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5257 (discriminator 3)
  423018:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5255 (discriminator 3)
  42301c:	2a3903e5 	mvn	w5, w25
  423020:	8b25cf9c 	add	x28, x28, w5, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5256 (discriminator 3)
  423024:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5257 (discriminator 3)
  423028:	d1000400 	sub	x0, x0, #0x1
  42302c:	f9000340 	str	x0, [x26]
  423030:	b50000a0 	cbnz	x0, 423044 <_PyEval_EvalFrameDefault+0x6134>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5257
  423034:	f9400741 	ldr	x1, [x26, #8]
  423038:	aa1a03e0 	mov	x0, x26
  42303c:	f9401821 	ldr	x1, [x1, #48]
  423040:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5258 (discriminator 3)
  423044:	b400d656 	cbz	x22, 424b0c <_PyEval_EvalFrameDefault+0x7bfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5261
  423048:	f94037e0 	ldr	x0, [sp, #104]
  42304c:	91019000 	add	x0, x0, #0x64
  423050:	b9400000 	ldr	w0, [x0]
  423054:	35fe3000 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5262 (discriminator 2)
  423058:	79401f00 	ldrh	w0, [x24, #14]
  42305c:	3943a3e2 	ldrb	w2, [sp, #232]
  423060:	53087c19 	lsr	w25, w0, #8
  423064:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5243 (discriminator 2)
  423068:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5262 (discriminator 2)
  42306c:	2a020000 	orr	w0, w0, w2
  423070:	92401c03 	and	x3, x0, #0xff
  423074:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423078:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5421
  42307c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5423
  423080:	f9400681 	ldr	x1, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5420
  423084:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5421
  423088:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5420
  42308c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5423
  423090:	aa1b03e0 	mov	x0, x27
  423094:	940200cb 	bl	4a33c0 <PyFunction_New>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5425
  423098:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5423
  42309c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5425
  4230a0:	d1000420 	sub	x0, x1, #0x1
  4230a4:	f9000360 	str	x0, [x27]
  4230a8:	b50000a0 	cbnz	x0, 4230bc <_PyEval_EvalFrameDefault+0x61ac>
  4230ac:	f9400761 	ldr	x1, [x27, #8]
  4230b0:	aa1b03e0 	mov	x0, x27
  4230b4:	f9401821 	ldr	x1, [x1, #48]
  4230b8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5426 (discriminator 3)
  4230bc:	b40091da 	cbz	x26, 4242f4 <_PyEval_EvalFrameDefault+0x73e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5430
  4230c0:	36180099 	tbz	w25, #3, 4230d0 <_PyEval_EvalFrameDefault+0x61c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5432
  4230c4:	f85f0380 	ldur	x0, [x28, #-16]
  4230c8:	d1004396 	sub	x22, x28, #0x10
  4230cc:	f9002740 	str	x0, [x26, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5434
  4230d0:	36100099 	tbz	w25, #2, 4230e0 <_PyEval_EvalFrameDefault+0x61d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5436
  4230d4:	f85f82c0 	ldur	x0, [x22, #-8]
  4230d8:	d10022d6 	sub	x22, x22, #0x8
  4230dc:	f9003b40 	str	x0, [x26, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5438
  4230e0:	36080099 	tbz	w25, #1, 4230f0 <_PyEval_EvalFrameDefault+0x61e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5440
  4230e4:	f85f82c0 	ldur	x0, [x22, #-8]
  4230e8:	d10022d6 	sub	x22, x22, #0x8
  4230ec:	f9002340 	str	x0, [x26, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5442
  4230f0:	37007e19 	tbnz	w25, #0, 4240b0 <_PyEval_EvalFrameDefault+0x71a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5447
  4230f4:	aa1603e1 	mov	x1, x22
  4230f8:	910022d6 	add	x22, x22, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  4230fc:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5447
  423100:	f900003a 	str	x26, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  423104:	53087c19 	lsr	w25, w0, #8
  423108:	910442e1 	add	x1, x23, #0x110
  42310c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5447
  423110:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5420
  423114:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  423118:	2a020000 	orr	w0, w0, w2
  42311c:	92401c03 	and	x3, x0, #0xff
  423120:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423124:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1906
  423128:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1905
  42312c:	f9001e98 	str	x24, [x20, #56]
  423130:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1907
  423134:	aa1603e0 	mov	x0, x22
  423138:	9400eb12 	bl	45dd80 <PyNumber_Positive>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1908
  42313c:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1907
  423140:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1908
  423144:	d1000420 	sub	x0, x1, #0x1
  423148:	f90002c0 	str	x0, [x22]
  42314c:	b50000a0 	cbnz	x0, 423160 <_PyEval_EvalFrameDefault+0x6250>
  423150:	f94006c1 	ldr	x1, [x22, #8]
  423154:	aa1603e0 	mov	x0, x22
  423158:	f9401821 	ldr	x1, [x1, #48]
  42315c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1909 (discriminator 3)
  423160:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1910 (discriminator 3)
  423164:	b400cb7a 	cbz	x26, 424ad0 <_PyEval_EvalFrameDefault+0x7bc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1912
  423168:	79400260 	ldrh	w0, [x19]
  42316c:	3943a3e2 	ldrb	w2, [sp, #232]
  423170:	53087c19 	lsr	w25, w0, #8
  423174:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1905
  423178:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1912
  42317c:	2a020000 	orr	w0, w0, w2
  423180:	92401c03 	and	x3, x0, #0xff
  423184:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423188:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5564
  42318c:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  423190:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5566
  423194:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  423198:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5564
  42319c:	f865db83 	ldr	x3, [x28, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231a0:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4231a4:	f9400064 	ldr	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5562
  4231a8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231ac:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4231b0:	91000484 	add	x4, x4, #0x1
  4231b4:	f9000064 	str	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5566
  4231b8:	f8008443 	str	x3, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231bc:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5566
  4231c0:	aa0203fc 	mov	x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231c4:	2a030000 	orr	w0, w0, w3
  4231c8:	92401c03 	and	x3, x0, #0xff
  4231cc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4231d0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2544
  4231d4:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2542
  4231d8:	f9001e98 	str	x24, [x20, #56]
  4231dc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2545
  4231e0:	aa1a03e0 	mov	x0, x26
  4231e4:	9401d883 	bl	4993f0 <_PyCoro_GetAwaitableIter>
  4231e8:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2547
  4231ec:	b4019940 	cbz	x0, 426514 <_PyEval_EvalFrameDefault+0x9604>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  4231f0:	f9400340 	ldr	x0, [x26]
  4231f4:	d1000400 	sub	x0, x0, #0x1
  4231f8:	f9000340 	str	x0, [x26]
  4231fc:	b50000a0 	cbnz	x0, 423210 <_PyEval_EvalFrameDefault+0x6300>
  423200:	f9400741 	ldr	x1, [x26, #8]
  423204:	aa1a03e0 	mov	x0, x26
  423208:	f9401821 	ldr	x1, [x1, #48]
  42320c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2553 (discriminator 1)
  423210:	f9400761 	ldr	x1, [x27, #8]
  423214:	d0001bc0 	adrp	x0, 79d000 <BaseException_getset+0xc8>
  423218:	9136a000 	add	x0, x0, #0xda8
  42321c:	eb00003f 	cmp	x1, x0
  423220:	54019be0 	b.eq	42659c <_PyEval_EvalFrameDefault+0x968c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  423224:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567
  423228:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  42322c:	53087c19 	lsr	w25, w0, #8
  423230:	910442e1 	add	x1, x23, #0x110
  423234:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2542
  423238:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  42323c:	2a020000 	orr	w0, w0, w2
  423240:	92401c03 	and	x3, x0, #0xff
  423244:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423248:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2581
  42324c:	3cdf0380 	ldur	q0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2580
  423250:	f85f839b 	ldur	x27, [x28, #-8]
  423254:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  423258:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  42325c:	f94026a0 	ldr	x0, [x21, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  423260:	f9001e98 	str	x24, [x20, #56]
  423264:	9e66001a 	fmov	x26, d0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  423268:	4e183c18 	mov	x24, v0.d[1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2581
  42326c:	3d8023e0 	str	q0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  423270:	b401a160 	cbz	x0, 42669c <_PyEval_EvalFrameDefault+0x978c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2587
  423274:	d0001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  423278:	910c4000 	add	x0, x0, #0x310
  42327c:	eb00031f 	cmp	x24, x0
  423280:	54019fe0 	b.eq	42667c <_PyEval_EvalFrameDefault+0x976c>  // b.none
PyObject_CallMethodOneArg():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:113
  423284:	3dc023e0 	ldr	q0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:116
  423288:	d2800042 	mov	x2, #0x2                   	// #2
  42328c:	b0002380 	adrp	x0, 894000 <_PyRuntime+0x9868>
  423290:	d2800003 	mov	x3, #0x0                   	// #0
  423294:	f2f00002 	movk	x2, #0x8000, lsl #48
  423298:	91114000 	add	x0, x0, #0x450
  42329c:	910483e1 	add	x1, sp, #0x120
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:113
  4232a0:	3d804be0 	str	q0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:116
  4232a4:	94016823 	bl	47d330 <PyObject_VectorcallMethod>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2588
  4232a8:	f90063e0 	str	x0, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2593
  4232ac:	b4018620 	cbz	x0, 426370 <_PyEval_EvalFrameDefault+0x9460>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4232b0:	f9400301 	ldr	x1, [x24]
  4232b4:	d1000421 	sub	x1, x1, #0x1
  4232b8:	f9000301 	str	x1, [x24]
  4232bc:	b50000c1 	cbnz	x1, 4232d4 <_PyEval_EvalFrameDefault+0x63c4>
  4232c0:	f9400701 	ldr	x1, [x24, #8]
  4232c4:	aa1803e0 	mov	x0, x24
  4232c8:	f9401821 	ldr	x1, [x1, #48]
  4232cc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4232d0:	f94063e0 	ldr	x0, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232d4:	79400261 	ldrh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4232d8:	f90002c0 	str	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232dc:	53087c39 	lsr	w25, w1, #8
  4232e0:	910442e0 	add	x0, x23, #0x110
  4232e4:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  4232e8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232ec:	2a020021 	orr	w1, w1, w2
  4232f0:	92401c23 	and	x3, x1, #0xff
  4232f4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4232f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2662
  4232fc:	f9001e98 	str	x24, [x20, #56]
  423300:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2663
  423304:	34007ed9 	cbz	w25, 4242dc <_PyEval_EvalFrameDefault+0x73cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2664
  423308:	2a3903e5 	mvn	w5, w25
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  42330c:	91012299 	add	x25, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2664
  423310:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  423314:	aa1903f7 	mov	x23, x25
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  423318:	f9400401 	ldr	x1, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  42331c:	f9405421 	ldr	x1, [x1, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2665
  423320:	36c07cc1 	tbz	w1, #24, 4242b8 <_PyEval_EvalFrameDefault+0x73a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2666
  423324:	94023f6b 	bl	4b30d0 <PyLong_AsLong>
  423328:	f9404be1 	ldr	x1, [sp, #144]
  42332c:	8b000420 	add	x0, x1, x0, lsl #1
  423330:	f9001e80 	str	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2675
  423334:	f85f839b 	ldur	x27, [x28, #-8]
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  423338:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2675
  42333c:	d1002396 	sub	x22, x28, #0x8
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  423340:	f940077a 	ldr	x26, [x27, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2678
  423344:	aa1b03e0 	mov	x0, x27
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423348:	f9400341 	ldr	x1, [x26]
  42334c:	91000421 	add	x1, x1, #0x1
  423350:	f9000341 	str	x1, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2678
  423354:	9401b2bf 	bl	48fe50 <PyException_GetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2679
  423358:	aa0003e3 	mov	x3, x0
  42335c:	aa1b03e2 	mov	x2, x27
  423360:	aa1a03e1 	mov	x1, x26
  423364:	aa1503e0 	mov	x0, x21
  423368:	9405c1da 	bl	593ad0 <_PyErr_Restore>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2680
  42336c:	17ffe75f 	b	41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4050
  423370:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4051
  423374:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4049
  423378:	f9001e98 	str	x24, [x20, #56]
  42337c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4051
  423380:	91390000 	add	x0, x0, #0xe40
  423384:	eb0002df 	cmp	x22, x0
  423388:	540195a0 	b.eq	42663c <_PyEval_EvalFrameDefault+0x972c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4055
  42338c:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  423390:	91388000 	add	x0, x0, #0xe20
  423394:	eb0002df 	cmp	x22, x0
  423398:	54019d60 	b.eq	426744 <_PyEval_EvalFrameDefault+0x9834>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4061
  42339c:	aa1603e0 	mov	x0, x22
  4233a0:	9402c660 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4062
  4233a4:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4061
  4233a8:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4062
  4233ac:	d1000420 	sub	x0, x1, #0x1
  4233b0:	f90002c0 	str	x0, [x22]
  4233b4:	b50000a0 	cbnz	x0, 4233c8 <_PyEval_EvalFrameDefault+0x64b8>
  4233b8:	f94006c1 	ldr	x1, [x22, #8]
  4233bc:	aa1603e0 	mov	x0, x22
  4233c0:	f9401821 	ldr	x1, [x1, #48]
  4233c4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4063 (discriminator 3)
  4233c8:	7100035f 	cmp	w26, #0x0
  4233cc:	5400b92c 	b.gt	424af0 <_PyEval_EvalFrameDefault+0x7be0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4067
  4233d0:	5400b881 	b.ne	424ae0 <_PyEval_EvalFrameDefault+0x7bd0>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4071 (discriminator 10)
  4233d4:	79400260 	ldrh	w0, [x19]
  4233d8:	3943a3e2 	ldrb	w2, [sp, #232]
  4233dc:	53087c19 	lsr	w25, w0, #8
  4233e0:	910442e1 	add	x1, x23, #0x110
  4233e4:	aa1303f8 	mov	x24, x19
  4233e8:	2a020000 	orr	w0, w0, w2
  4233ec:	92401c03 	and	x3, x0, #0xff
  4233f0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4233f4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5371
  4233f8:	f9001e98 	str	x24, [x20, #56]
  4233fc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5374
  423400:	36000df9 	tbz	w25, #0, 4235bc <_PyEval_EvalFrameDefault+0x66ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  423404:	f85f839b 	ldur	x27, [x28, #-8]
  423408:	d1002381 	sub	x1, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  42340c:	d0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  423410:	f90043e1 	str	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  423414:	91260000 	add	x0, x0, #0x980
  423418:	f9400761 	ldr	x1, [x27, #8]
  42341c:	eb00003f 	cmp	x1, x0
  423420:	54000220 	b.eq	423464 <_PyEval_EvalFrameDefault+0x6554>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5377
  423424:	94026eb7 	bl	4bef00 <PyDict_New>
  423428:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5378
  42342c:	b4019840 	cbz	x0, 426734 <_PyEval_EvalFrameDefault+0x9824>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5380
  423430:	52800042 	mov	w2, #0x2                   	// #2
  423434:	aa1b03e1 	mov	x1, x27
  423438:	94027c22 	bl	4c24c0 <_PyDict_MergeEx>
  42343c:	37f99540 	tbnz	w0, #31, 4266e4 <_PyEval_EvalFrameDefault+0x97d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5386
  423440:	f9400360 	ldr	x0, [x27]
  423444:	d1000400 	sub	x0, x0, #0x1
  423448:	f9000360 	str	x0, [x27]
  42344c:	b50000a0 	cbnz	x0, 423460 <_PyEval_EvalFrameDefault+0x6550>
  423450:	f9400761 	ldr	x1, [x27, #8]
  423454:	aa1b03e0 	mov	x0, x27
  423458:	f9401821 	ldr	x1, [x1, #48]
  42345c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5377
  423460:	aa1603fb 	mov	x27, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5391
  423464:	f94043e1 	ldr	x1, [sp, #128]
  423468:	a97f6838 	ldp	x24, x26, [x1, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5393
  42346c:	90001c20 	adrp	x0, 7a7000 <frozenset_methods+0x190>
  423470:	91268000 	add	x0, x0, #0x9a0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5391
  423474:	d1002036 	sub	x22, x1, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5393
  423478:	f9400741 	ldr	x1, [x26, #8]
  42347c:	eb00003f 	cmp	x1, x0
  423480:	54000200 	b.eq	4234c0 <_PyEval_EvalFrameDefault+0x65b0>  // b.none
check_args_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7703
  423484:	f9406c20 	ldr	x0, [x1, #216]
  423488:	b400b840 	cbz	x0, 424b90 <_PyEval_EvalFrameDefault+0x7c80>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5398
  42348c:	aa1a03e0 	mov	x0, x26
  423490:	9400f970 	bl	461a50 <PySequence_Tuple>
  423494:	f9400342 	ldr	x2, [x26]
  423498:	aa0003f9 	mov	x25, x0
  42349c:	d1000440 	sub	x0, x2, #0x1
  4234a0:	f9000340 	str	x0, [x26]
  4234a4:	b50000a0 	cbnz	x0, 4234b8 <_PyEval_EvalFrameDefault+0x65a8>
  4234a8:	f9400742 	ldr	x2, [x26, #8]
  4234ac:	aa1a03e0 	mov	x0, x26
  4234b0:	f9401842 	ldr	x2, [x2, #48]
  4234b4:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5399 (discriminator 3)
  4234b8:	aa1903fa 	mov	x26, x25
  4234bc:	b400bad9 	cbz	x25, 424c14 <_PyEval_EvalFrameDefault+0x7d04>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7349
  4234c0:	f9400700 	ldr	x0, [x24, #8]
  4234c4:	b0001c02 	adrp	x2, 7a4000 <_PyManagedBuffer_Type+0x180>
  4234c8:	b0001c01 	adrp	x1, 7a4000 <_PyManagedBuffer_Type+0x180>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5405
  4234cc:	3943a3e3 	ldrb	w3, [sp, #232]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7349
  4234d0:	91260042 	add	x2, x2, #0x980
  4234d4:	911fa021 	add	x1, x1, #0x7e8
  4234d8:	eb02001f 	cmp	x0, x2
  4234dc:	fa411004 	ccmp	x0, x1, #0x4, ne	// ne = any
  4234e0:	5400a020 	b.eq	4248e4 <_PyEval_EvalFrameDefault+0x79d4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7353
  4234e4:	b0001b81 	adrp	x1, 794000 <complex_as_number+0x30>
  4234e8:	911d4021 	add	x1, x1, #0x750
  4234ec:	eb01001f 	cmp	x0, x1
  4234f0:	54009800 	b.eq	4247f0 <_PyEval_EvalFrameDefault+0x78e0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7378
  4234f4:	aa1b03e2 	mov	x2, x27
  4234f8:	aa1a03e1 	mov	x1, x26
  4234fc:	aa1803e0 	mov	x0, x24
  423500:	94016264 	bl	47be90 <PyObject_Call>
  423504:	aa0003f9 	mov	x25, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5406
  423508:	f9400300 	ldr	x0, [x24]
  42350c:	d1000400 	sub	x0, x0, #0x1
  423510:	f9000300 	str	x0, [x24]
  423514:	b50000a0 	cbnz	x0, 423528 <_PyEval_EvalFrameDefault+0x6618>
  423518:	f9400701 	ldr	x1, [x24, #8]
  42351c:	aa1803e0 	mov	x0, x24
  423520:	f9401821 	ldr	x1, [x1, #48]
  423524:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5407 (discriminator 3)
  423528:	f9400340 	ldr	x0, [x26]
  42352c:	d1000400 	sub	x0, x0, #0x1
  423530:	f9000340 	str	x0, [x26]
  423534:	b50000a0 	cbnz	x0, 423548 <_PyEval_EvalFrameDefault+0x6638>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5407
  423538:	f9400741 	ldr	x1, [x26, #8]
  42353c:	aa1a03e0 	mov	x0, x26
  423540:	f9401821 	ldr	x1, [x1, #48]
  423544:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5408 (discriminator 3)
  423548:	b400013b 	cbz	x27, 42356c <_PyEval_EvalFrameDefault+0x665c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5408 (discriminator 1)
  42354c:	f9400360 	ldr	x0, [x27]
  423550:	d1000400 	sub	x0, x0, #0x1
  423554:	f9000360 	str	x0, [x27]
  423558:	b50000a0 	cbnz	x0, 42356c <_PyEval_EvalFrameDefault+0x665c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5408
  42355c:	f9400761 	ldr	x1, [x27, #8]
  423560:	aa1b03e0 	mov	x0, x27
  423564:	f9401821 	ldr	x1, [x1, #48]
  423568:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5412 (discriminator 5)
  42356c:	f94043e0 	ldr	x0, [sp, #128]
  423570:	f81e8019 	stur	x25, [x0, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5410 (discriminator 5)
  423574:	d100401c 	sub	x28, x0, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5413 (discriminator 5)
  423578:	b40190b9 	cbz	x25, 42678c <_PyEval_EvalFrameDefault+0x987c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5416
  42357c:	f94037e0 	ldr	x0, [sp, #104]
  423580:	91019000 	add	x0, x0, #0x64
  423584:	b9400000 	ldr	w0, [x0]
  423588:	35fe0660 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5417 (discriminator 2)
  42358c:	79400260 	ldrh	w0, [x19]
  423590:	3943a3e2 	ldrb	w2, [sp, #232]
  423594:	53087c19 	lsr	w25, w0, #8
  423598:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5371 (discriminator 2)
  42359c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5417 (discriminator 2)
  4235a0:	2a020000 	orr	w0, w0, w2
  4235a4:	92401c03 	and	x3, x0, #0xff
  4235a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4235ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2815
  4235b0:	51004000 	sub	w0, w0, #0x10
  4235b4:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2816
  4235b8:	17fff9ae 	b	421c70 <_PyEval_EvalFrameDefault+0x4d60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5373
  4235bc:	d280001b 	mov	x27, #0x0                   	// #0
  4235c0:	f90043fc 	str	x28, [sp, #128]
  4235c4:	17ffffa8 	b	423464 <_PyEval_EvalFrameDefault+0x6554>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1816
  4235c8:	f85f8f81 	ldr	x1, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1814
  4235cc:	f9001e98 	str	x24, [x20, #56]
  4235d0:	8b39ce85 	add	x5, x20, w25, sxtw #3
  4235d4:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817
  4235d8:	f94024a0 	ldr	x0, [x5, #72]
  4235dc:	f90024a1 	str	x1, [x5, #72]
  4235e0:	b4000100 	cbz	x0, 423600 <_PyEval_EvalFrameDefault+0x66f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817 (discriminator 1)
  4235e4:	f9400001 	ldr	x1, [x0]
  4235e8:	d1000421 	sub	x1, x1, #0x1
  4235ec:	f9000001 	str	x1, [x0]
  4235f0:	b5000081 	cbnz	x1, 423600 <_PyEval_EvalFrameDefault+0x66f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817
  4235f4:	f9400401 	ldr	x1, [x0, #8]
  4235f8:	f9401821 	ldr	x1, [x1, #48]
  4235fc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1818 (discriminator 5)
  423600:	79400300 	ldrh	w0, [x24]
  423604:	3943a3e2 	ldrb	w2, [sp, #232]
  423608:	53087c19 	lsr	w25, w0, #8
  42360c:	910442e1 	add	x1, x23, #0x110
  423610:	2a020000 	orr	w0, w0, w2
  423614:	92401c03 	and	x3, x0, #0xff
  423618:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42361c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1822
  423620:	8b39ce80 	add	x0, x20, w25, sxtw #3
  423624:	f9402400 	ldr	x0, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1821
  423628:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1822
  42362c:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1821
  423630:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1823
  423634:	b4005680 	cbz	x0, 424104 <_PyEval_EvalFrameDefault+0x71f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423638:	f9400001 	ldr	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1826
  42363c:	39400f16 	ldrb	w22, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  423640:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1830
  423644:	8b36ce83 	add	x3, x20, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1827
  423648:	91001313 	add	x19, x24, #0x4
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42364c:	91000421 	add	x1, x1, #0x1
  423650:	f9000001 	str	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  423654:	f8008440 	str	x0, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1830
  423658:	f9402461 	ldr	x1, [x3, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1831
  42365c:	b4008c01 	cbz	x1, 4247dc <_PyEval_EvalFrameDefault+0x78cc>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423660:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  423664:	79400b00 	ldrh	w0, [x24, #4]
  423668:	53087c19 	lsr	w25, w0, #8
  42366c:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1827
  423670:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1835
  423674:	9100439c 	add	x28, x28, #0x10
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423678:	91000463 	add	x3, x3, #0x1
  42367c:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  423680:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1835
  423684:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  423688:	2a030000 	orr	w0, w0, w3
  42368c:	92401c03 	and	x3, x0, #0xff
  423690:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423694:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1840
  423698:	8b39ce80 	add	x0, x20, w25, sxtw #3
  42369c:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1839
  4236a0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1840
  4236a4:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1839
  4236a8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1841
  4236ac:	b40052c1 	cbz	x1, 424104 <_PyEval_EvalFrameDefault+0x71f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236b0:	f9400028 	ldr	x8, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236b4:	f9404fe0 	ldr	x0, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1847
  4236b8:	aa1c03e3 	mov	x3, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236bc:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1844
  4236c0:	39400f04 	ldrb	w4, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236c4:	8b24cc04 	add	x4, x0, w4, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236c8:	79400b00 	ldrh	w0, [x24, #4]
  4236cc:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1845
  4236d0:	91001318 	add	x24, x24, #0x4
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236d4:	91000508 	add	x8, x8, #0x1
  4236d8:	f9000028 	str	x8, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1847
  4236dc:	f8010461 	str	x1, [x3], #16
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236e0:	f9400c81 	ldr	x1, [x4, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236e4:	f9400024 	ldr	x4, [x1]
  4236e8:	91000484 	add	x4, x4, #0x1
  4236ec:	f9000024 	str	x4, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236f0:	3943a3e4 	ldrb	w4, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1850
  4236f4:	f9000781 	str	x1, [x28, #8]
  4236f8:	aa0303fc 	mov	x28, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236fc:	2a040000 	orr	w0, w0, w4
  423700:	92401c03 	and	x3, x0, #0xff
  423704:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423708:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5608
  42370c:	4b1903e1 	neg	w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5607
  423710:	f85f8383 	ldur	x3, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5610
  423714:	79400700 	ldrh	w0, [x24, #2]
  423718:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5608
  42371c:	93407c21 	sxtw	x1, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5610
  423720:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5608
  423724:	f8617b84 	ldr	x4, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5605
  423728:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5610
  42372c:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5608
  423730:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5609
  423734:	f8217b83 	str	x3, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5610
  423738:	3943a3e1 	ldrb	w1, [sp, #232]
  42373c:	2a010000 	orr	w0, w0, w1
  423740:	92401c03 	and	x3, x0, #0xff
  423744:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423748:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2155
  42374c:	51004000 	sub	w0, w0, #0x10
  423750:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2156
  423754:	17fff585 	b	420d68 <_PyEval_EvalFrameDefault+0x3e58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5570
  423758:	91000b13 	add	x19, x24, #0x2
  42375c:	f9001e98 	str	x24, [x20, #56]
  423760:	17fffc71 	b	422924 <_PyEval_EvalFrameDefault+0x5a14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5452
  423764:	f9400280 	ldr	x0, [x20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5451
  423768:	f9001e98 	str	x24, [x20, #56]
  42376c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5452
  423770:	9401d63c 	bl	499060 <_Py_MakeCoro>
  423774:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5453
  423778:	b40096e0 	cbz	x0, 424a54 <_PyEval_EvalFrameDefault+0x7b44>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5458
  42377c:	91014013 	add	x19, x0, #0x50
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423780:	91012282 	add	x2, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5459
  423784:	aa1403e0 	mov	x0, x20
  423788:	aa1303e1 	mov	x1, x19
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42378c:	cb020382 	sub	x2, x28, x2
  423790:	9343fc42 	asr	x2, x2, #3
  423794:	b9004282 	str	w2, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5459
  423798:	9405d4ca 	bl	598ac0 <_PyFrame_Copy>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5461
  42379c:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5462
  4237a0:	52800020 	mov	w0, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5461
  4237a4:	39012ec1 	strb	w1, [x22, #75]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5462
  4237a8:	390256c0 	strb	w0, [x22, #149]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4237ac:	b94022a0 	ldr	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5464
  4237b0:	39411281 	ldrb	w1, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4237b4:	11000400 	add	w0, w0, #0x1
  4237b8:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5464
  4237bc:	36009341 	tbz	w1, #0, 424a24 <_PyEval_EvalFrameDefault+0x7b14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5474
  4237c0:	f9400283 	ldr	x3, [x20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5475
  4237c4:	f9401282 	ldr	x2, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5477
  4237c8:	f9407fe1 	ldr	x1, [sp, #248]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4237cc:	f9400060 	ldr	x0, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5473
  4237d0:	f9000e9f 	str	xzr, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5472
  4237d4:	b900429f 	str	wzr, [x20, #64]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4237d8:	91000400 	add	x0, x0, #0x1
  4237dc:	f9000060 	str	x0, [x3]
  4237e0:	f9400040 	ldr	x0, [x2]
  4237e4:	91000400 	add	x0, x0, #0x1
  4237e8:	f9000040 	str	x0, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5478
  4237ec:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5477
  4237f0:	f9001ea1 	str	x1, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5478
  4237f4:	39000020 	strb	w0, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5481
  4237f8:	17ffe769 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2162
  4237fc:	a97f0396 	ldp	x22, x0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  423800:	f9400402 	ldr	x2, [x0, #8]
  423804:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2160
  423808:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  42380c:	91078021 	add	x1, x1, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2160
  423810:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  423814:	eb01005f 	cmp	x2, x1
  423818:	54fcf421 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2165 (discriminator 2)
  42381c:	f94006c2 	ldr	x2, [x22, #8]
  423820:	b0001be1 	adrp	x1, 7a0000 <func_memberlist+0x88>
  423824:	912c2021 	add	x1, x1, #0xb08
  423828:	eb01005f 	cmp	x2, x1
  42382c:	54fcf381 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2169
  423830:	f9400801 	ldr	x1, [x0, #16]
  423834:	f100043f 	cmp	x1, #0x1
  423838:	54fcf328 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2172 (discriminator 2)
  42383c:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2171 (discriminator 2)
  423840:	b9401801 	ldr	w1, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2172 (discriminator 2)
  423844:	eb01005f 	cmp	x2, x1
  423848:	54fcf2ad 	b.le	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2174 (discriminator 2)
  42384c:	f9400ec2 	ldr	x2, [x22, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2177 (discriminator 2)
  423850:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2174 (discriminator 2)
  423854:	f8617853 	ldr	x19, [x2, x1, lsl #3]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  423858:	f9400261 	ldr	x1, [x19]
  42385c:	91000421 	add	x1, x1, #0x1
  423860:	f9000261 	str	x1, [x19]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2178 (discriminator 2)
  423864:	f9400001 	ldr	x1, [x0]
  423868:	d1000421 	sub	x1, x1, #0x1
  42386c:	f9000001 	str	x1, [x0]
  423870:	b4007561 	cbz	x1, 42471c <_PyEval_EvalFrameDefault+0x780c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180 (discriminator 3)
  423874:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2179 (discriminator 3)
  423878:	f81f8393 	stur	x19, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180 (discriminator 3)
  42387c:	d1000400 	sub	x0, x0, #0x1
  423880:	f90002c0 	str	x0, [x22]
  423884:	b50000a0 	cbnz	x0, 423898 <_PyEval_EvalFrameDefault+0x6988>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180
  423888:	f94006c1 	ldr	x1, [x22, #8]
  42388c:	aa1603e0 	mov	x0, x22
  423890:	f9401821 	ldr	x1, [x1, #48]
  423894:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2182 (discriminator 3)
  423898:	79401700 	ldrh	w0, [x24, #10]
  42389c:	3943a3e2 	ldrb	w2, [sp, #232]
  4238a0:	53087c19 	lsr	w25, w0, #8
  4238a4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2181 (discriminator 3)
  4238a8:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2182 (discriminator 3)
  4238ac:	2a020000 	orr	w0, w0, w2
  4238b0:	92401c03 	and	x3, x0, #0xff
  4238b4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4238b8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2187
  4238bc:	a97f0396 	ldp	x22, x0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238c0:	f9400402 	ldr	x2, [x0, #8]
  4238c4:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2185
  4238c8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238cc:	91078021 	add	x1, x1, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2185
  4238d0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238d4:	eb01005f 	cmp	x2, x1
  4238d8:	54fcee21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2190 (discriminator 2)
  4238dc:	f94006c2 	ldr	x2, [x22, #8]
  4238e0:	90001c21 	adrp	x1, 7a7000 <frozenset_methods+0x190>
  4238e4:	91268021 	add	x1, x1, #0x9a0
  4238e8:	eb01005f 	cmp	x2, x1
  4238ec:	54fced81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2194
  4238f0:	f9400801 	ldr	x1, [x0, #16]
  4238f4:	f100043f 	cmp	x1, #0x1
  4238f8:	54fced28 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2197 (discriminator 2)
  4238fc:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2196 (discriminator 2)
  423900:	b9401801 	ldr	w1, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2197 (discriminator 2)
  423904:	eb01005f 	cmp	x2, x1
  423908:	54fcecad 	b.le	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2199 (discriminator 2)
  42390c:	8b010ec1 	add	x1, x22, x1, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2202 (discriminator 2)
  423910:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2199 (discriminator 2)
  423914:	f9400c33 	ldr	x19, [x1, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  423918:	f9400261 	ldr	x1, [x19]
  42391c:	91000421 	add	x1, x1, #0x1
  423920:	f9000261 	str	x1, [x19]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2203 (discriminator 2)
  423924:	f9400001 	ldr	x1, [x0]
  423928:	d1000421 	sub	x1, x1, #0x1
  42392c:	f9000001 	str	x1, [x0]
  423930:	b4006f21 	cbz	x1, 424714 <_PyEval_EvalFrameDefault+0x7804>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205 (discriminator 3)
  423934:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2204 (discriminator 3)
  423938:	f81f8393 	stur	x19, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205 (discriminator 3)
  42393c:	d1000400 	sub	x0, x0, #0x1
  423940:	f90002c0 	str	x0, [x22]
  423944:	b50000a0 	cbnz	x0, 423958 <_PyEval_EvalFrameDefault+0x6a48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205
  423948:	f94006c1 	ldr	x1, [x22, #8]
  42394c:	aa1603e0 	mov	x0, x22
  423950:	f9401821 	ldr	x1, [x1, #48]
  423954:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2207 (discriminator 3)
  423958:	79401700 	ldrh	w0, [x24, #10]
  42395c:	3943a3e2 	ldrb	w2, [sp, #232]
  423960:	53087c19 	lsr	w25, w0, #8
  423964:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2206 (discriminator 3)
  423968:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2207 (discriminator 3)
  42396c:	2a020000 	orr	w0, w0, w2
  423970:	92401c03 	and	x3, x0, #0xff
  423974:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423978:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2717
  42397c:	90001ba1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  423980:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  423984:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  423988:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2717
  42398c:	f947b022 	ldr	x2, [x1, #3936]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  423990:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423994:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2716
  423998:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  42399c:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4239a0:	91000463 	add	x3, x3, #0x1
  4239a4:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  4239a8:	f80084c2 	str	x2, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  4239ac:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  4239b0:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  4239b4:	2a020000 	orr	w0, w0, w2
  4239b8:	92401c03 	and	x3, x0, #0xff
  4239bc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4239c0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239c4:	f9400a80 	ldr	x0, [x20, #16]
  4239c8:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  4239cc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239d0:	91260021 	add	x1, x1, #0x980
  4239d4:	f9400402 	ldr	x2, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  4239d8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239dc:	eb01005f 	cmp	x2, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2726
  4239e0:	b0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4239e4:	9115c021 	add	x1, x1, #0x570
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239e8:	54006b00 	b.eq	424748 <_PyEval_EvalFrameDefault+0x7838>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2738
  4239ec:	9400efe1 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2739
  4239f0:	b40069a0 	cbz	x0, 424724 <_PyEval_EvalFrameDefault+0x7814>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  4239f4:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  4239f8:	79400261 	ldrh	w1, [x19]
  4239fc:	53087c39 	lsr	w25, w1, #8
  423a00:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  423a04:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  423a08:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  423a0c:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  423a10:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  423a14:	2a000021 	orr	w1, w1, w0
  423a18:	92401c23 	and	x3, x1, #0xff
  423a1c:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423a20:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2701
  423a24:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a28:	b0001bc0 	adrp	x0, 79c000 <ImportError_members+0x60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2700
  423a2c:	f9001e98 	str	x24, [x20, #56]
  423a30:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a34:	f9450801 	ldr	x1, [x0, #2576]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2701
  423a38:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a3c:	aa1a03e0 	mov	x0, x26
  423a40:	9405c0ac 	bl	593cf0 <PyErr_GivenExceptionMatches>
  423a44:	34003d00 	cbz	w0, 4241e4 <_PyEval_EvalFrameDefault+0x72d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2704
  423a48:	f9400340 	ldr	x0, [x26]
  423a4c:	d1000400 	sub	x0, x0, #0x1
  423a50:	f9000340 	str	x0, [x26]
  423a54:	b50000a0 	cbnz	x0, 423a68 <_PyEval_EvalFrameDefault+0x6b58>
  423a58:	f9400741 	ldr	x1, [x26, #8]
  423a5c:	aa1a03e0 	mov	x0, x26
  423a60:	f9401821 	ldr	x1, [x1, #48]
  423a64:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2705 (discriminator 3)
  423a68:	f85f0380 	ldur	x0, [x28, #-16]
  423a6c:	d100439c 	sub	x28, x28, #0x10
  423a70:	f9400001 	ldr	x1, [x0]
  423a74:	d1000421 	sub	x1, x1, #0x1
  423a78:	f9000001 	str	x1, [x0]
  423a7c:	b5000081 	cbnz	x1, 423a8c <_PyEval_EvalFrameDefault+0x6b7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2705
  423a80:	f9400401 	ldr	x1, [x0, #8]
  423a84:	f9401821 	ldr	x1, [x1, #48]
  423a88:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2706 (discriminator 3)
  423a8c:	79400260 	ldrh	w0, [x19]
  423a90:	3943a3e2 	ldrb	w2, [sp, #232]
  423a94:	53087c19 	lsr	w25, w0, #8
  423a98:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2700 (discriminator 3)
  423a9c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2706 (discriminator 3)
  423aa0:	2a020000 	orr	w0, w0, w2
  423aa4:	92401c03 	and	x3, x0, #0xff
  423aa8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423aac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4110
  423ab0:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4111
  423ab4:	d0001c02 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  423ab8:	910c4042 	add	x2, x2, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4114
  423abc:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4109
  423ac0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4112
  423ac4:	eb02001f 	cmp	x0, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4109
  423ac8:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4112
  423acc:	8b39c705 	add	x5, x24, w25, sxtw #1
  423ad0:	9a9810b8 	csel	x24, x5, x24, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4114
  423ad4:	d1000421 	sub	x1, x1, #0x1
  423ad8:	f9000001 	str	x1, [x0]
  423adc:	b5000081 	cbnz	x1, 423aec <_PyEval_EvalFrameDefault+0x6bdc>
  423ae0:	f9400401 	ldr	x1, [x0, #8]
  423ae4:	f9401821 	ldr	x1, [x1, #48]
  423ae8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4115 (discriminator 3)
  423aec:	79400300 	ldrh	w0, [x24]
  423af0:	3943a3e2 	ldrb	w2, [sp, #232]
  423af4:	53087c19 	lsr	w25, w0, #8
  423af8:	910442e1 	add	x1, x23, #0x110
  423afc:	2a020000 	orr	w0, w0, w2
  423b00:	92401c03 	and	x3, x0, #0xff
  423b04:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423b08:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4119
  423b0c:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4120
  423b10:	d0001c01 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4118
  423b14:	f9001e98 	str	x24, [x20, #56]
  423b18:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4120
  423b1c:	910c4021 	add	x1, x1, #0x310
  423b20:	eb01001f 	cmp	x0, x1
  423b24:	54003280 	b.eq	424174 <_PyEval_EvalFrameDefault+0x7264>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4126 (discriminator 2)
  423b28:	f9400001 	ldr	x1, [x0]
  423b2c:	d1000421 	sub	x1, x1, #0x1
  423b30:	f9000001 	str	x1, [x0]
  423b34:	b5000081 	cbnz	x1, 423b44 <_PyEval_EvalFrameDefault+0x6c34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4126
  423b38:	f9400401 	ldr	x1, [x0, #8]
  423b3c:	f9401821 	ldr	x1, [x1, #48]
  423b40:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4128 (discriminator 3)
  423b44:	79400260 	ldrh	w0, [x19]
  423b48:	3943a3e2 	ldrb	w2, [sp, #232]
  423b4c:	53087c19 	lsr	w25, w0, #8
  423b50:	910442e1 	add	x1, x23, #0x110
  423b54:	aa1303f8 	mov	x24, x19
  423b58:	2a020000 	orr	w0, w0, w2
  423b5c:	92401c03 	and	x3, x0, #0xff
  423b60:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423b64:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2269
  423b68:	f85f8f81 	ldr	x1, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2270
  423b6c:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423b70:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2270
  423b74:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  423b78:	f9400802 	ldr	x2, [x0, #16]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51
  423b7c:	f9401003 	ldr	x3, [x0, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423b80:	f9001e98 	str	x24, [x20, #56]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51
  423b84:	eb03005f 	cmp	x2, x3
  423b88:	5400256a 	b.ge	424034 <_PyEval_EvalFrameDefault+0x7124>  // b.tcont
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  423b8c:	f9400c04 	ldr	x4, [x0, #24]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:53
  423b90:	91000443 	add	x3, x2, #0x1
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  423b94:	f8227881 	str	x1, [x4, x2, lsl #3]
Py_SET_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:174
  423b98:	f9000803 	str	x3, [x0, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2274
  423b9c:	79400260 	ldrh	w0, [x19]
  423ba0:	3943a3e2 	ldrb	w2, [sp, #232]
  423ba4:	53087c19 	lsr	w25, w0, #8
  423ba8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423bac:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2274
  423bb0:	2a020000 	orr	w0, w0, w2
  423bb4:	92401c03 	and	x3, x0, #0xff
  423bb8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423bbc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2278
  423bc0:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2279
  423bc4:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423bc8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423bcc:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
  423bd0:	aa1603e1 	mov	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423bd4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423bd8:	9402f17a 	bl	4e01c0 <PySet_Add>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2282
  423bdc:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423be0:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2282
  423be4:	d1000420 	sub	x0, x1, #0x1
  423be8:	f90002c0 	str	x0, [x22]
  423bec:	b50000a0 	cbnz	x0, 423c00 <_PyEval_EvalFrameDefault+0x6cf0>
  423bf0:	f94006c1 	ldr	x1, [x22, #8]
  423bf4:	aa1603e0 	mov	x0, x22
  423bf8:	f9401821 	ldr	x1, [x1, #48]
  423bfc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2283 (discriminator 3)
  423c00:	35006fda 	cbnz	w26, 4249f8 <_PyEval_EvalFrameDefault+0x7ae8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2286
  423c04:	79400260 	ldrh	w0, [x19]
  423c08:	3943a3e2 	ldrb	w2, [sp, #232]
  423c0c:	53087c19 	lsr	w25, w0, #8
  423c10:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423c14:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2286
  423c18:	2a020000 	orr	w0, w0, w2
  423c1c:	92401c03 	and	x3, x0, #0xff
  423c20:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423c24:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2015
  423c28:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c2c:	f9400741 	ldr	x1, [x26, #8]
  423c30:	f0001bc0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2012
  423c34:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c38:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2012
  423c3c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c40:	eb00003f 	cmp	x1, x0
  423c44:	54fcd2c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2017 (discriminator 2)
  423c48:	f9400760 	ldr	x0, [x27, #8]
  423c4c:	eb01001f 	cmp	x0, x1
  423c50:	54fcd261 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2019 (discriminator 2)
  423c54:	fd400b41 	ldr	d1, [x26, #16]
  423c58:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2020 (discriminator 2)
  423c5c:	1e603820 	fsub	d0, d1, d0
  423c60:	9401e8d4 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 2)
  423c64:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2020 (discriminator 2)
  423c68:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2021 (discriminator 2)
  423c6c:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 2)
  423c70:	d1000420 	sub	x0, x1, #0x1
  423c74:	f9000360 	str	x0, [x27]
  423c78:	b4002b00 	cbz	x0, 4241d8 <_PyEval_EvalFrameDefault+0x72c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2023 (discriminator 3)
  423c7c:	f9400340 	ldr	x0, [x26]
  423c80:	d1000400 	sub	x0, x0, #0x1
  423c84:	f9000340 	str	x0, [x26]
  423c88:	b4002a20 	cbz	x0, 4241cc <_PyEval_EvalFrameDefault+0x72bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2024 (discriminator 3)
  423c8c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2025 (discriminator 3)
  423c90:	b40028f6 	cbz	x22, 4241ac <_PyEval_EvalFrameDefault+0x729c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2029
  423c94:	79400b00 	ldrh	w0, [x24, #4]
  423c98:	3943a3e2 	ldrb	w2, [sp, #232]
  423c9c:	53087c19 	lsr	w25, w0, #8
  423ca0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2028
  423ca4:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2029
  423ca8:	2a020000 	orr	w0, w0, w2
  423cac:	92401c03 	and	x3, x0, #0xff
  423cb0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423cb4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4144
  423cb8:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4146
  423cbc:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  423cc0:	f9001e98 	str	x24, [x20, #56]
  423cc4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4146
  423cc8:	91388000 	add	x0, x0, #0xe20
  423ccc:	eb0002df 	cmp	x22, x0
  423cd0:	54004c80 	b.eq	424660 <_PyEval_EvalFrameDefault+0x7750>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4151
  423cd4:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  423cd8:	91390000 	add	x0, x0, #0xe40
  423cdc:	eb0002df 	cmp	x22, x0
  423ce0:	54004ac0 	b.eq	424638 <_PyEval_EvalFrameDefault+0x7728>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4155
  423ce4:	aa1603e0 	mov	x0, x22
  423ce8:	9402c40e 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4156
  423cec:	7100001f 	cmp	w0, #0x0
  423cf0:	540049ed 	b.le	42462c <_PyEval_EvalFrameDefault+0x771c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  423cf4:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4157
  423cf8:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  423cfc:	d1000400 	sub	x0, x0, #0x1
  423d00:	f90002c0 	str	x0, [x22]
  423d04:	b40048a0 	cbz	x0, 424618 <_PyEval_EvalFrameDefault+0x7708>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  423d08:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4164 (discriminator 14)
  423d0c:	79400300 	ldrh	w0, [x24]
  423d10:	3943a3e2 	ldrb	w2, [sp, #232]
  423d14:	53087c19 	lsr	w25, w0, #8
  423d18:	910442e1 	add	x1, x23, #0x110
  423d1c:	2a020000 	orr	w0, w0, w2
  423d20:	92401c03 	and	x3, x0, #0xff
  423d24:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423d28:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1926
  423d2c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  423d30:	f9001e98 	str	x24, [x20, #56]
  423d34:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1927
  423d38:	aa1603e0 	mov	x0, x22
  423d3c:	9402c3f9 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1928
  423d40:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1927
  423d44:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1928
  423d48:	d1000420 	sub	x0, x1, #0x1
  423d4c:	f90002c0 	str	x0, [x22]
  423d50:	b50000a0 	cbnz	x0, 423d64 <_PyEval_EvalFrameDefault+0x6e54>
  423d54:	f94006c1 	ldr	x1, [x22, #8]
  423d58:	aa1603e0 	mov	x0, x22
  423d5c:	f9401821 	ldr	x1, [x1, #48]
  423d60:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1929 (discriminator 3)
  423d64:	7100035f 	cmp	w26, #0x0
  423d68:	35001ada 	cbnz	w26, 4240c0 <_PyEval_EvalFrameDefault+0x71b0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d6c:	b0001b62 	adrp	x2, 790000 <kill@GLIBC_2.17>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1932
  423d70:	79400260 	ldrh	w0, [x19]
  423d74:	53087c19 	lsr	w25, w0, #8
  423d78:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d7c:	f9471043 	ldr	x3, [x2, #3616]
  423d80:	91388044 	add	x4, x2, #0xe20
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  423d84:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d88:	91000463 	add	x3, x3, #0x1
  423d8c:	f9071043 	str	x3, [x2, #3616]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1931
  423d90:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1932
  423d94:	3943a3e2 	ldrb	w2, [sp, #232]
  423d98:	2a020000 	orr	w0, w0, w2
  423d9c:	92401c03 	and	x3, x0, #0xff
  423da0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423da4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423da8:	f9400aa0 	ldr	x0, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2229
  423dac:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423db0:	f942c800 	ldr	x0, [x0, #1424]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2229
  423db4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423db8:	b5fcc720 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2231 (discriminator 2)
  423dbc:	a97f2384 	ldp	x4, x8, [x28, #-16]
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 2)
  423dc0:	f9400480 	ldr	x0, [x4, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2236 (discriminator 2)
  423dc4:	b9400701 	ldr	w1, [x24, #4]
  423dc8:	b9418002 	ldr	w2, [x0, #384]
  423dcc:	6b01005f 	cmp	w2, w1
  423dd0:	54fcc661 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2238 (discriminator 2)
  423dd4:	f941c01b 	ldr	x27, [x0, #896]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2241 (discriminator 2)
  423dd8:	79401300 	ldrh	w0, [x24, #8]
  423ddc:	b9408361 	ldr	w1, [x27, #128]
  423de0:	6b00003f 	cmp	w1, w0
  423de4:	54fcc5c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2242 (discriminator 2)
  423de8:	f9401b7a 	ldr	x26, [x27, #48]
_PyThreadState_HasStackSpace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423dec:	f9409ab7 	ldr	x23, [x21, #304]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423df0:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2243 (discriminator 2)
  423df4:	b9404741 	ldr	w1, [x26, #68]
  423df8:	b9404f42 	ldr	w2, [x26, #76]
  423dfc:	0b010041 	add	w1, w2, w1
  423e00:	93407c21 	sxtw	x1, w1
  423e04:	91002421 	add	x1, x1, #0x9
_PyThreadState_HasStackSpace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423e08:	b4004d57 	cbz	x23, 4247b0 <_PyEval_EvalFrameDefault+0x78a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:207 (discriminator 1)
  423e0c:	f9409ea0 	ldr	x0, [x21, #312]
  423e10:	cb170000 	sub	x0, x0, x23
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 1)
  423e14:	eb800c3f 	cmp	x1, x0, asr #3
  423e18:	54004cc2 	b.cs	4247b0 <_PyEval_EvalFrameDefault+0x78a0>  // b.hs, b.nlast
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:215 (discriminator 6)
  423e1c:	8b010ee1 	add	x1, x23, x1, lsl #3
  423e20:	f9009aa1 	str	x1, [x21, #304]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e24:	f9400360 	ldr	x0, [x27]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:108
  423e28:	a9410f65 	ldp	x5, x3, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:113
  423e2c:	9102db41 	add	x1, x26, #0xb6
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2253
  423e30:	d100439c 	sub	x28, x28, #0x10
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e34:	91000400 	add	x0, x0, #0x1
  423e38:	f9000360 	str	x0, [x27]
  423e3c:	f9400340 	ldr	x0, [x26]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:106
  423e40:	f90002fb 	str	x27, [x23]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e44:	91000400 	add	x0, x0, #0x1
  423e48:	f9000340 	str	x0, [x26]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:108
  423e4c:	a9008ee5 	stp	x5, x3, [x23, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:107
  423e50:	a901eaff 	stp	xzr, x26, [x23, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:112
  423e54:	f90016ff 	str	xzr, [x23, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:113
  423e58:	f9001ee1 	str	x1, [x23, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:111
  423e5c:	b90042e2 	str	w2, [x23, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:114
  423e60:	79008aff 	strh	wzr, [x23, #68]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2255
  423e64:	a904a2e4 	stp	x4, x8, [x23, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2256
  423e68:	7100085f 	cmp	w2, #0x2
  423e6c:	540000cd 	b.le	423e84 <_PyEval_EvalFrameDefault+0x6f74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2257
  423e70:	52800001 	mov	w1, #0x0                   	// #0
  423e74:	910162e0 	add	x0, x23, #0x58
  423e78:	51000842 	sub	w2, w2, #0x2
  423e7c:	d37df042 	lsl	x2, x2, #3
  423e80:	97ffe370 	bl	41cc40 <memset@plt>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423e84:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2261
  423e88:	91002307 	add	x7, x24, #0x8
  423e8c:	b94022a3 	ldr	w3, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2263
  423e90:	f9007bf7 	str	x23, [sp, #240]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423e94:	cb000380 	sub	x0, x28, x0
  423e98:	9343fc00 	asr	x0, x0, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2261
  423e9c:	f9001e87 	str	x7, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423ea0:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2262
  423ea4:	f9001af4 	str	x20, [x23, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2265
  423ea8:	aa1703f4 	mov	x20, x23
  423eac:	17ffe432 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1797
  423eb0:	8b39ce80 	add	x0, x20, w25, sxtw #3
  423eb4:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1796
  423eb8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1797
  423ebc:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1796
  423ec0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1798
  423ec4:	b4001201 	cbz	x1, 424104 <_PyEval_EvalFrameDefault+0x71f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423ec8:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ecc:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423ed0:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ed4:	53087c19 	lsr	w25, w0, #8
  423ed8:	910442e2 	add	x2, x23, #0x110
  423edc:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423ee0:	91000463 	add	x3, x3, #0x1
  423ee4:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423ee8:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423eec:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423ef0:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ef4:	2a010000 	orr	w0, w0, w1
  423ef8:	92401c03 	and	x3, x0, #0xff
  423efc:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423f00:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1808
  423f04:	f9404fe0 	ldr	x0, [sp, #152]
  423f08:	8b39cc05 	add	x5, x0, w25, sxtw #3
  423f0c:	f9400ca2 	ldr	x2, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f10:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f14:	79400700 	ldrh	w0, [x24, #2]
  423f18:	53087c19 	lsr	w25, w0, #8
  423f1c:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423f20:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1806
  423f24:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f28:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423f2c:	91000463 	add	x3, x3, #0x1
  423f30:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f34:	f80084c2 	str	x2, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f38:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f3c:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f40:	2a020000 	orr	w0, w0, w2
  423f44:	92401c03 	and	x3, x0, #0xff
  423f48:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423f4c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  423f50:	f85f8381 	ldur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1854
  423f54:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  423f58:	8b39ce85 	add	x5, x20, w25, sxtw #3
  423f5c:	d100239a 	sub	x26, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856
  423f60:	f94024a0 	ldr	x0, [x5, #72]
  423f64:	f90024a1 	str	x1, [x5, #72]
  423f68:	b4000100 	cbz	x0, 423f88 <_PyEval_EvalFrameDefault+0x7078>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856 (discriminator 1)
  423f6c:	f9400001 	ldr	x1, [x0]
  423f70:	d1000421 	sub	x1, x1, #0x1
  423f74:	f9000001 	str	x1, [x0]
  423f78:	b5000081 	cbnz	x1, 423f88 <_PyEval_EvalFrameDefault+0x7078>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856
  423f7c:	f9400401 	ldr	x1, [x0, #8]
  423f80:	f9401821 	ldr	x1, [x1, #48]
  423f84:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1859 (discriminator 5)
  423f88:	39400f16 	ldrb	w22, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1858 (discriminator 5)
  423f8c:	91001313 	add	x19, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1859 (discriminator 5)
  423f90:	8b160e80 	add	x0, x20, x22, lsl #3
  423f94:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1860 (discriminator 5)
  423f98:	b4000b41 	cbz	x1, 424100 <_PyEval_EvalFrameDefault+0x71f0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423f9c:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1865
  423fa0:	79400b00 	ldrh	w0, [x24, #4]
  423fa4:	53087c19 	lsr	w25, w0, #8
  423fa8:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1858
  423fac:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423fb0:	91000463 	add	x3, x3, #0x1
  423fb4:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1864
  423fb8:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1865
  423fbc:	3943a3e1 	ldrb	w1, [sp, #232]
  423fc0:	2a010000 	orr	w0, w0, w1
  423fc4:	92401c03 	and	x3, x0, #0xff
  423fc8:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423fcc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1916
  423fd0:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1915
  423fd4:	f9001e98 	str	x24, [x20, #56]
  423fd8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1917
  423fdc:	aa1603e0 	mov	x0, x22
  423fe0:	9400e748 	bl	45dd00 <PyNumber_Negative>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1918
  423fe4:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1917
  423fe8:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1918
  423fec:	d1000420 	sub	x0, x1, #0x1
  423ff0:	f90002c0 	str	x0, [x22]
  423ff4:	b50000a0 	cbnz	x0, 424008 <_PyEval_EvalFrameDefault+0x70f8>
  423ff8:	f94006c1 	ldr	x1, [x22, #8]
  423ffc:	aa1603e0 	mov	x0, x22
  424000:	f9401821 	ldr	x1, [x1, #48]
  424004:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1919 (discriminator 3)
  424008:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1920 (discriminator 3)
  42400c:	b4000c9a 	cbz	x26, 42419c <_PyEval_EvalFrameDefault+0x728c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1922
  424010:	79400260 	ldrh	w0, [x19]
  424014:	3943a3e2 	ldrb	w2, [sp, #232]
  424018:	53087c19 	lsr	w25, w0, #8
  42401c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1915
  424020:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1922
  424024:	2a020000 	orr	w0, w0, w2
  424028:	92401c03 	and	x3, x0, #0xff
  42402c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424030:	d61f0020 	br	x1
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:56
  424034:	94021afb 	bl	4aac20 <_PyList_AppendTakeRefListResize>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2271
  424038:	36ffdb20 	tbz	w0, #31, 423b9c <_PyEval_EvalFrameDefault+0x6c8c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42403c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2269
  424040:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424044:	91012297 	add	x23, x20, #0x48
  424048:	17ffe416 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1944
  42404c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1943
  424050:	f9001e98 	str	x24, [x20, #56]
  424054:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1945
  424058:	aa1603e0 	mov	x0, x22
  42405c:	9400e769 	bl	45de00 <PyNumber_Invert>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1946
  424060:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1945
  424064:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1946
  424068:	d1000420 	sub	x0, x1, #0x1
  42406c:	f90002c0 	str	x0, [x22]
  424070:	b50000a0 	cbnz	x0, 424084 <_PyEval_EvalFrameDefault+0x7174>
  424074:	f94006c1 	ldr	x1, [x22, #8]
  424078:	aa1603e0 	mov	x0, x22
  42407c:	f9401821 	ldr	x1, [x1, #48]
  424080:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1947 (discriminator 3)
  424084:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1948 (discriminator 3)
  424088:	b40005fa 	cbz	x26, 424144 <_PyEval_EvalFrameDefault+0x7234>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1950
  42408c:	79400260 	ldrh	w0, [x19]
  424090:	3943a3e2 	ldrb	w2, [sp, #232]
  424094:	53087c19 	lsr	w25, w0, #8
  424098:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1943
  42409c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1950
  4240a0:	2a020000 	orr	w0, w0, w2
  4240a4:	92401c03 	and	x3, x0, #0xff
  4240a8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4240ac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5444
  4240b0:	f85f82c0 	ldur	x0, [x22, #-8]
  4240b4:	d10022c1 	sub	x1, x22, #0x8
  4240b8:	f9001f40 	str	x0, [x26, #56]
  4240bc:	17fffc10 	b	4230fc <_PyEval_EvalFrameDefault+0x61ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1934
  4240c0:	540004ad 	b.le	424154 <_PyEval_EvalFrameDefault+0x7244>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240c4:	90001b62 	adrp	x2, 790000 <kill@GLIBC_2.17>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1937
  4240c8:	79400260 	ldrh	w0, [x19]
  4240cc:	53087c19 	lsr	w25, w0, #8
  4240d0:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240d4:	f9472043 	ldr	x3, [x2, #3648]
  4240d8:	91390044 	add	x4, x2, #0xe40
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  4240dc:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240e0:	91000463 	add	x3, x3, #0x1
  4240e4:	f9072043 	str	x3, [x2, #3648]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1936
  4240e8:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1937
  4240ec:	3943a3e2 	ldrb	w2, [sp, #232]
  4240f0:	2a020000 	orr	w0, w0, w2
  4240f4:	92401c03 	and	x3, x0, #0xff
  4240f8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4240fc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  424100:	aa1a03fc 	mov	x28, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5758
  424104:	f9401280 	ldr	x0, [x20, #32]
  424108:	b0001ba2 	adrp	x2, 799000 <_PyExc_TabError+0x120>
  42410c:	aa1603e1 	mov	x1, x22
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424110:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5758
  424114:	f9439858 	ldr	x24, [x2, #1840]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5762
  424118:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5758
  42411c:	f9403000 	ldr	x0, [x0, #96]
  424120:	94030100 	bl	4e4520 <PyTuple_GetItem>
  424124:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424128:	aa0003e3 	mov	x3, x0
  42412c:	aa1803e1 	mov	x1, x24
  424130:	aa1503e0 	mov	x0, x21
  424134:	9116c042 	add	x2, x2, #0x5b0
  424138:	940541be 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42413c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5762
  424140:	17ffe3d8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424144:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424148:	aa1c03f6 	mov	x22, x28
  42414c:	91012297 	add	x23, x20, #0x48
  424150:	17ffe3d4 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424154:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1939
  424158:	d1002396 	sub	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42415c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1940
  424160:	17ffe3d0 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424164:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5572
  424168:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42416c:	91012297 	add	x23, x20, #0x48
  424170:	17ffe3cc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424174:	f9400002 	ldr	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  424178:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4122
  42417c:	4b1903e5 	neg	w5, w25
  424180:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424184:	d1000442 	sub	x2, x2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  424188:	91019021 	add	x1, x1, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42418c:	f9000002 	str	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  424190:	b9400020 	ldr	w0, [x1]
  424194:	34ffcd80 	cbz	w0, 423b44 <_PyEval_EvalFrameDefault+0x6c34>
  424198:	17ffed2f 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42419c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241a0:	aa1c03f6 	mov	x22, x28
  4241a4:	91012297 	add	x23, x20, #0x48
  4241a8:	17ffe3be 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4241ac:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2024
  4241b0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241b4:	91012297 	add	x23, x20, #0x48
  4241b8:	17ffe3ba 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4241bc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5326
  4241c0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241c4:	91012297 	add	x23, x20, #0x48
  4241c8:	17ffe3b6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2023 (discriminator 1)
  4241cc:	aa1a03e0 	mov	x0, x26
  4241d0:	9401e91c 	bl	49e640 <_PyFloat_ExactDealloc>
  4241d4:	17fffeae 	b	423c8c <_PyEval_EvalFrameDefault+0x6d7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 1)
  4241d8:	aa1b03e0 	mov	x0, x27
  4241dc:	9401e919 	bl	49e640 <_PyFloat_ExactDealloc>
  4241e0:	17fffea7 	b	423c7c <_PyEval_EvalFrameDefault+0x6d6c>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  4241e4:	f940075b 	ldr	x27, [x26, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2710
  4241e8:	aa1a03e0 	mov	x0, x26
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241ec:	91012297 	add	x23, x20, #0x48
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4241f0:	f9400361 	ldr	x1, [x27]
  4241f4:	91000421 	add	x1, x1, #0x1
  4241f8:	f9000361 	str	x1, [x27]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2710
  4241fc:	9401af15 	bl	48fe50 <PyException_GetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2711
  424200:	aa0003e3 	mov	x3, x0
  424204:	aa1a03e2 	mov	x2, x26
  424208:	aa1b03e1 	mov	x1, x27
  42420c:	aa1503e0 	mov	x0, x21
  424210:	9405be30 	bl	593ad0 <_PyErr_Restore>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2712
  424214:	17ffe3b5 	b	41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1883
  424218:	aa0003fc 	mov	x28, x0
  42421c:	17ffffba 	b	424104 <_PyEval_EvalFrameDefault+0x71f4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424220:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424224:	91012297 	add	x23, x20, #0x48
  424228:	17ffe39e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4089
  42422c:	540005c1 	b.ne	4242e4 <_PyEval_EvalFrameDefault+0x73d4>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4074
  424230:	aa1303f8 	mov	x24, x19
  424234:	17fff38c 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  424238:	f9400360 	ldr	x0, [x27]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42423c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  424240:	d1000400 	sub	x0, x0, #0x1
  424244:	f9000360 	str	x0, [x27]
  424248:	b4000200 	cbz	x0, 424288 <_PyEval_EvalFrameDefault+0x7378>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42424c:	f94032a0 	ldr	x0, [x21, #96]
  424250:	17ffe394 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3965
  424254:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424258:	f0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  42425c:	aa1503e0 	mov	x0, x21
  424260:	f943a021 	ldr	x1, [x1, #1856]
  424264:	9139c042 	add	x2, x2, #0xe70
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424268:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3965
  42426c:	9405c4cd 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3967
  424270:	f9400360 	ldr	x0, [x27]
  424274:	d1000400 	sub	x0, x0, #0x1
  424278:	f9000360 	str	x0, [x27]
  42427c:	b4000120 	cbz	x0, 4242a0 <_PyEval_EvalFrameDefault+0x7390>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424280:	f94032a0 	ldr	x0, [x21, #96]
  424284:	17ffe387 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  424288:	f9400761 	ldr	x1, [x27, #8]
  42428c:	aa1b03e0 	mov	x0, x27
  424290:	f9401821 	ldr	x1, [x1, #48]
  424294:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424298:	f94032a0 	ldr	x0, [x21, #96]
  42429c:	17ffe381 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3967
  4242a0:	f9400761 	ldr	x1, [x27, #8]
  4242a4:	aa1b03e0 	mov	x0, x27
  4242a8:	f9401821 	ldr	x1, [x1, #48]
  4242ac:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242b0:	f94032a0 	ldr	x0, [x21, #96]
  4242b4:	17ffe37b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2671
  4242b8:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4242bc:	f0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  4242c0:	aa1503e0 	mov	x0, x21
  4242c4:	f943a021 	ldr	x1, [x1, #1856]
  4242c8:	91328042 	add	x2, x2, #0xca0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2672
  4242cc:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2671
  4242d0:	9405c4b4 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242d4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2672
  4242d8:	17ffe372 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4242dc:	91012299 	add	x25, x20, #0x48
  4242e0:	17fffc15 	b	423334 <_PyEval_EvalFrameDefault+0x6424>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242e4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4075
  4242e8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4242ec:	91012297 	add	x23, x20, #0x48
  4242f0:	17ffe36c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242f4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4242f8:	91012297 	add	x23, x20, #0x48
  4242fc:	17ffe369 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  424300:	f9400aa2 	ldr	x2, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  424304:	b94026a1 	ldr	w1, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  424308:	b9406042 	ldr	w2, [x2, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  42430c:	4b000028 	sub	w8, w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  424310:	6b02011f 	cmp	w8, w2
  424314:	5400040b 	b.lt	424394 <_PyEval_EvalFrameDefault+0x7484>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  424318:	b9402aa1 	ldr	w1, [x21, #40]
  42431c:	34000101 	cbz	w1, 42433c <_PyEval_EvalFrameDefault+0x742c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  424320:	3100c81f 	cmn	w0, #0x32
  424324:	54ff648a 	b.ge	422fb4 <_PyEval_EvalFrameDefault+0x60a4>  // b.tcont
  424328:	17ffe488 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42432c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424330:	aa1c03f6 	mov	x22, x28
  424334:	91012297 	add	x23, x20, #0x48
  424338:	17ffe35a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  42433c:	7100001f 	cmp	w0, #0x0
  424340:	54ff63ac 	b.gt	422fb4 <_PyEval_EvalFrameDefault+0x60a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  424344:	52800021 	mov	w1, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  424348:	b0001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  42434c:	b00011a3 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  424350:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424354:	9119c063 	add	x3, x3, #0x670
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  424358:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  42435c:	f9463001 	ldr	x1, [x0, #3168]
  424360:	91262042 	add	x2, x2, #0x988
  424364:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424368:	aa1c03f6 	mov	x22, x28
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  42436c:	9405c369 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  424370:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  424374:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424378:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42437c:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  424380:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  424384:	11000442 	add	w2, w2, #0x1
  424388:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  42438c:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  424390:	17ffe344 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  424394:	0b020000 	add	w0, w0, w2
  424398:	4b010000 	sub	w0, w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  42439c:	29040aa0 	stp	w0, w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  4243a0:	17fffb05 	b	422fb4 <_PyEval_EvalFrameDefault+0x60a4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4243a4:	f94032a0 	ldr	x0, [x21, #96]
  4243a8:	17ffe33e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920
  4243ac:	d2800000 	mov	x0, #0x0                   	// #0
  4243b0:	53017f65 	lsr	w5, w27, #1
  4243b4:	d37ceca5 	lsl	x5, x5, #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  4243b8:	3ce06ac0 	ldr	q0, [x22, x0]
  4243bc:	3ca06860 	str	q0, [x3, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920 (discriminator 3)
  4243c0:	91004000 	add	x0, x0, #0x10
  4243c4:	eb05001f 	cmp	x0, x5
  4243c8:	54ffff81 	b.ne	4243b8 <_PyEval_EvalFrameDefault+0x74a8>  // b.any
  4243cc:	121f7b60 	and	w0, w27, #0xfffffffe
  4243d0:	360751fb 	tbz	w27, #0, 422e0c <_PyEval_EvalFrameDefault+0x5efc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  4243d4:	2a0003e3 	mov	w3, w0
  4243d8:	8b20cc80 	add	x0, x4, w0, sxtw #3
  4243dc:	f8637ac3 	ldr	x3, [x22, x3, lsl #3]
  4243e0:	f9002403 	str	x3, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920 (discriminator 3)
  4243e4:	17fffa8a 	b	422e0c <_PyEval_EvalFrameDefault+0x5efc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5749
  4243e8:	f94032a0 	ldr	x0, [x21, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5748
  4243ec:	f85f8398 	ldur	x24, [x28, #-8]
  4243f0:	aa1903f6 	mov	x22, x25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5749
  4243f4:	b4000220 	cbz	x0, 424438 <_PyEval_EvalFrameDefault+0x7528>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5752
  4243f8:	f9400300 	ldr	x0, [x24]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4243fc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5752
  424400:	d1000400 	sub	x0, x0, #0x1
  424404:	f9000300 	str	x0, [x24]
  424408:	b40000c0 	cbz	x0, 424420 <_PyEval_EvalFrameDefault+0x7510>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42440c:	f94032a0 	ldr	x0, [x21, #96]
  424410:	17ffe324 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424414:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424418:	91012297 	add	x23, x20, #0x48
  42441c:	17ffe321 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5752
  424420:	f9400701 	ldr	x1, [x24, #8]
  424424:	aa1803e0 	mov	x0, x24
  424428:	f9401821 	ldr	x1, [x1, #48]
  42442c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424430:	f94032a0 	ldr	x0, [x21, #96]
  424434:	17ffe31b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5750
  424438:	aa1803e0 	mov	x0, x24
  42443c:	9405c42d 	bl	5954f0 <_PyErr_SetKeyError>
  424440:	17ffffee 	b	4243f8 <_PyEval_EvalFrameDefault+0x74e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2762
  424444:	940272cf 	bl	4c0f80 <PyDict_SetItem>
  424448:	2a0003fb 	mov	w27, w0
  42444c:	17fff5e1 	b	421bd0 <_PyEval_EvalFrameDefault+0x4cc0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424450:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5361
  424454:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424458:	91012297 	add	x23, x20, #0x48
  42445c:	17ffe311 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2756
  424460:	f0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  424464:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424468:	aa0103e3 	mov	x3, x1
  42446c:	91336042 	add	x2, x2, #0xcd8
  424470:	f943a001 	ldr	x1, [x0, #1856]
  424474:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424478:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2756
  42447c:	9405c325 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2758
  424480:	f9400340 	ldr	x0, [x26]
  424484:	d1000400 	sub	x0, x0, #0x1
  424488:	f9000340 	str	x0, [x26]
  42448c:	b40000c0 	cbz	x0, 4244a4 <_PyEval_EvalFrameDefault+0x7594>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424490:	f94032a0 	ldr	x0, [x21, #96]
  424494:	17ffe303 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424498:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42449c:	91012297 	add	x23, x20, #0x48
  4244a0:	17ffe300 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2758
  4244a4:	f9400741 	ldr	x1, [x26, #8]
  4244a8:	aa1a03e0 	mov	x0, x26
  4244ac:	f9401821 	ldr	x1, [x1, #48]
  4244b0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4244b4:	f94032a0 	ldr	x0, [x21, #96]
  4244b8:	17ffe2fa 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6761
  4244bc:	f94032a0 	ldr	x0, [x21, #96]
  4244c0:	b5fec060 	cbnz	x0, 421ccc <_PyEval_EvalFrameDefault+0x4dbc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6763
  4244c4:	f9400300 	ldr	x0, [x24]
  4244c8:	d1000400 	sub	x0, x0, #0x1
  4244cc:	f9000300 	str	x0, [x24]
  4244d0:	b50000a0 	cbnz	x0, 4244e4 <_PyEval_EvalFrameDefault+0x75d4>
  4244d4:	f9400701 	ldr	x1, [x24, #8]
  4244d8:	aa1803e0 	mov	x0, x24
  4244dc:	f9401821 	ldr	x1, [x1, #48]
  4244e0:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2799
  4244e4:	f9400340 	ldr	x0, [x26]
  4244e8:	d1000400 	sub	x0, x0, #0x1
  4244ec:	f9000340 	str	x0, [x26]
  4244f0:	b50000a0 	cbnz	x0, 424504 <_PyEval_EvalFrameDefault+0x75f4>
  4244f4:	f9400741 	ldr	x1, [x26, #8]
  4244f8:	aa1a03e0 	mov	x0, x26
  4244fc:	f9401821 	ldr	x1, [x1, #48]
  424500:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2801 (discriminator 3)
  424504:	79400660 	ldrh	w0, [x19, #2]
  424508:	3943a3e2 	ldrb	w2, [sp, #232]
  42450c:	53087c19 	lsr	w25, w0, #8
  424510:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2800 (discriminator 3)
  424514:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2801 (discriminator 3)
  424518:	2a020000 	orr	w0, w0, w2
  42451c:	92401c03 	and	x3, x0, #0xff
  424520:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424524:	d61f0020 	br	x1
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6740
  424528:	b0001b80 	adrp	x0, 795000 <property_methods+0x68>
  42452c:	90001262 	adrp	x2, 670000 <_IO_stdin_used+0x1ab40>
  424530:	b94083e4 	ldr	w4, [sp, #128]
  424534:	2a1903e3 	mov	w3, w25
  424538:	f9462c01 	ldr	x1, [x0, #3160]
  42453c:	913fc042 	add	x2, x2, #0xff0
  424540:	aa1503e0 	mov	x0, x21
  424544:	9405c2f3 	bl	595110 <_PyErr_Format>
  424548:	17fff5e1 	b	421ccc <_PyEval_EvalFrameDefault+0x4dbc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6724
  42454c:	b0001b97 	adrp	x23, 795000 <property_methods+0x68>
  424550:	aa1503e0 	mov	x0, x21
  424554:	f94622e1 	ldr	x1, [x23, #3136]
  424558:	9405bfa2 	bl	5943e0 <_PyErr_ExceptionMatches>
  42455c:	34febe40 	cbz	w0, 421d24 <_PyEval_EvalFrameDefault+0x4e14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6725
  424560:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6724
  424564:	f9406c00 	ldr	x0, [x0, #216]
  424568:	b5febde0 	cbnz	x0, 421d24 <_PyEval_EvalFrameDefault+0x4e14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6725
  42456c:	aa1a03e0 	mov	x0, x26
  424570:	9400eb14 	bl	45f1c0 <PySequence_Check>
  424574:	35febd80 	cbnz	w0, 421d24 <_PyEval_EvalFrameDefault+0x4e14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6727
  424578:	f9400743 	ldr	x3, [x26, #8]
  42457c:	90001262 	adrp	x2, 670000 <_IO_stdin_used+0x1ab40>
  424580:	f94622e1 	ldr	x1, [x23, #3136]
  424584:	aa1503e0 	mov	x0, x21
  424588:	913f0042 	add	x2, x2, #0xfc0
  42458c:	f9400c63 	ldr	x3, [x3, #24]
  424590:	9405c2e0 	bl	595110 <_PyErr_Format>
  424594:	17fff5e4 	b	421d24 <_PyEval_EvalFrameDefault+0x4e14>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  424598:	f9400741 	ldr	x1, [x26, #8]
  42459c:	aa1a03e0 	mov	x0, x26
  4245a0:	f9401821 	ldr	x1, [x1, #48]
  4245a4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4245a8:	f94032a0 	ldr	x0, [x21, #96]
  4245ac:	17ffe2bd 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4239
  4245b0:	f94032a0 	ldr	x0, [x21, #96]
  4245b4:	b5000260 	cbnz	x0, 424600 <_PyEval_EvalFrameDefault+0x76f0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4245b8:	b0001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  4245bc:	f9418801 	ldr	x1, [x0, #784]
  4245c0:	910c401b 	add	x27, x0, #0x310
  4245c4:	91000421 	add	x1, x1, #0x1
  4245c8:	f9018801 	str	x1, [x0, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4246
  4245cc:	17ffef44 	b	4202dc <_PyEval_EvalFrameDefault+0x33cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4183
  4245d0:	540001c1 	b.ne	424608 <_PyEval_EvalFrameDefault+0x76f8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4185
  4245d4:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4184
  4245d8:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4185
  4245dc:	d1000400 	sub	x0, x0, #0x1
  4245e0:	f90002c0 	str	x0, [x22]
  4245e4:	b50000a0 	cbnz	x0, 4245f8 <_PyEval_EvalFrameDefault+0x76e8>
  4245e8:	f94006c1 	ldr	x1, [x22, #8]
  4245ec:	aa1603e0 	mov	x0, x22
  4245f0:	f9401821 	ldr	x1, [x1, #48]
  4245f4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4167
  4245f8:	aa1303f8 	mov	x24, x19
  4245fc:	17ffeeee 	b	4201b4 <_PyEval_EvalFrameDefault+0x32a4>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424600:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424604:	17ffe2a8 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
  424608:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42460c:	aa1c03f6 	mov	x22, x28
  424610:	91012297 	add	x23, x20, #0x48
  424614:	17ffe2a3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  424618:	f94006c1 	ldr	x1, [x22, #8]
  42461c:	aa1603e0 	mov	x0, x22
  424620:	f9401821 	ldr	x1, [x1, #48]
  424624:	d63f0020 	blr	x1
  424628:	17fffdb8 	b	423d08 <_PyEval_EvalFrameDefault+0x6df8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4160
  42462c:	54000341 	b.ne	424694 <_PyEval_EvalFrameDefault+0x7784>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4161
  424630:	8b39c678 	add	x24, x19, w25, sxtw #1
  424634:	17fffdb6 	b	423d0c <_PyEval_EvalFrameDefault+0x6dfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4152
  424638:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4153
  42463c:	3943a3e2 	ldrb	w2, [sp, #232]
  424640:	78656a60 	ldrh	w0, [x19, x5]
  424644:	53087c19 	lsr	w25, w0, #8
  424648:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4152
  42464c:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4153
  424650:	2a020000 	orr	w0, w0, w2
  424654:	92401c03 	and	x3, x0, #0xff
  424658:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42465c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424660:	79400700 	ldrh	w0, [x24, #2]
  424664:	3943a3e3 	ldrb	w3, [sp, #232]
  424668:	53087c19 	lsr	w25, w0, #8
  42466c:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424670:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4147
  424674:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  424678:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  42467c:	2a030000 	orr	w0, w0, w3
  424680:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424684:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424688:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42468c:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424690:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424694:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424698:	aa1c03f6 	mov	x22, x28
  42469c:	91012297 	add	x23, x20, #0x48
  4246a0:	17ffe280 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4246a4:	f94032a0 	ldr	x0, [x21, #96]
  4246a8:	17ffe27e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4246ac:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4246b0:	aa1c03f6 	mov	x22, x28
  4246b4:	91012297 	add	x23, x20, #0x48
  4246b8:	17ffe27a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2782
  4246bc:	b0001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4246c0:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4246c4:	aa1603e3 	mov	x3, x22
  4246c8:	f9446801 	ldr	x1, [x0, #2256]
  4246cc:	91346042 	add	x2, x2, #0xd18
  4246d0:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2785
  4246d4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2782
  4246d8:	94054056 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4246dc:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4246e0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2785
  4246e4:	17ffe26f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2776
  4246e8:	f0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  4246ec:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4246f0:	aa1603e3 	mov	x3, x22
  4246f4:	f943a001 	ldr	x1, [x0, #1856]
  4246f8:	9133e042 	add	x2, x2, #0xcf8
  4246fc:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2778
  424700:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2776
  424704:	9405c283 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424708:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42470c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2778
  424710:	17ffe264 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2203 (discriminator 1)
  424714:	9402d19f 	bl	4d8d90 <PyObject_Free>
  424718:	17fffc87 	b	423934 <_PyEval_EvalFrameDefault+0x6a24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2178 (discriminator 1)
  42471c:	9402d19d 	bl	4d8d90 <PyObject_Free>
  424720:	17fffc55 	b	423874 <_PyEval_EvalFrameDefault+0x6964>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2740
  424724:	90001ba1 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  424728:	aa1503e0 	mov	x0, x21
  42472c:	aa1c03f6 	mov	x22, x28
  424730:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424734:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2740
  424738:	9405bf2a 	bl	5943e0 <_PyErr_ExceptionMatches>
  42473c:	35000120 	cbnz	w0, 424760 <_PyEval_EvalFrameDefault+0x7850>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424740:	f94032a0 	ldr	x0, [x21, #96]
  424744:	17ffe257 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2726
  424748:	9402711e 	bl	4c0bc0 <_PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2728
  42474c:	b40001a0 	cbz	x0, 424780 <_PyEval_EvalFrameDefault+0x7870>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  424750:	f9400001 	ldr	x1, [x0]
  424754:	91000421 	add	x1, x1, #0x1
  424758:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  42475c:	17fffca6 	b	4239f4 <_PyEval_EvalFrameDefault+0x6ae4>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2741
  424760:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424764:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  424768:	aa1503e0 	mov	x0, x21
  42476c:	f9446821 	ldr	x1, [x1, #2256]
  424770:	9132e042 	add	x2, x2, #0xcb8
  424774:	9405c38b 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424778:	f94032a0 	ldr	x0, [x21, #96]
  42477c:	17ffe249 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2729
  424780:	f94032a0 	ldr	x0, [x21, #96]
  424784:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424788:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2729
  42478c:	b5fc48c0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2730
  424790:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424794:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  424798:	aa1503e0 	mov	x0, x21
  42479c:	f9446821 	ldr	x1, [x1, #2256]
  4247a0:	9132e042 	add	x2, x2, #0xcb8
  4247a4:	9405c37f 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4247a8:	f94032a0 	ldr	x0, [x21, #96]
  4247ac:	17ffe23d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:218 (discriminator 6)
  4247b0:	aa1503e0 	mov	x0, x21
  4247b4:	f90043e8 	str	x8, [sp, #128]
  4247b8:	f90053e4 	str	x4, [sp, #160]
  4247bc:	9406740d 	bl	5c17f0 <_PyThreadState_BumpFramePointerSlow>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2246 (discriminator 6)
  4247c0:	f94043e8 	ldr	x8, [sp, #128]
  4247c4:	f94053e4 	ldr	x4, [sp, #160]
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:218 (discriminator 6)
  4247c8:	aa0003f7 	mov	x23, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2246 (discriminator 6)
  4247cc:	b50000c0 	cbnz	x0, 4247e4 <_PyEval_EvalFrameDefault+0x78d4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4247d0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4247d4:	91012297 	add	x23, x20, #0x48
  4247d8:	17ffe232 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  4247dc:	aa0203fc 	mov	x28, x2
  4247e0:	17fffe49 	b	424104 <_PyEval_EvalFrameDefault+0x71f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2251
  4247e4:	b9404f42 	ldr	w2, [x26, #76]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:107
  4247e8:	f9401b7a 	ldr	x26, [x27, #48]
  4247ec:	17fffd8e 	b	423e24 <_PyEval_EvalFrameDefault+0x6f14>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  4247f0:	f9400b59 	ldr	x25, [x26, #16]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7355
  4247f4:	f100033f 	cmp	x25, #0x0
  4247f8:	7a40c864 	ccmp	w3, #0x0, #0x4, gt
  4247fc:	54ff67c0 	b.eq	4234f4 <_PyEval_EvalFrameDefault+0x65e4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7363
  424800:	f9400f41 	ldr	x1, [x26, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7364
  424804:	f9408803 	ldr	x3, [x0, #272]
  424808:	aa1803e0 	mov	x0, x24
  42480c:	f9400422 	ldr	x2, [x1, #8]
  424810:	d63f0060 	blr	x3
  424814:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7365
  424818:	b4000b40 	cbz	x0, 424980 <_PyEval_EvalFrameDefault+0x7a70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 1)
  42481c:	f94022a0 	ldr	x0, [x21, #64]
  424820:	b4001320 	cbz	x0, 424a84 <_PyEval_EvalFrameDefault+0x7b74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 3)
  424824:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424828:	b9402ea2 	ldr	w2, [x21, #44]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 3)
  42482c:	f9402aa1 	ldr	x1, [x21, #80]
  424830:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424834:	350000c2 	cbnz	w2, 42484c <_PyEval_EvalFrameDefault+0x793c>
  424838:	aa1603e5 	mov	x5, x22
  42483c:	52800084 	mov	w4, #0x4                   	// #4
  424840:	aa1503e2 	mov	x2, x21
  424844:	9405402f 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369
  424848:	350003a0 	cbnz	w0, 4248bc <_PyEval_EvalFrameDefault+0x79ac>
  42484c:	d1000723 	sub	x3, x25, #0x1
  424850:	aa1b03e4 	mov	x4, x27
  424854:	91008342 	add	x2, x26, #0x20
  424858:	aa1603e1 	mov	x1, x22
  42485c:	aa1503e0 	mov	x0, x21
  424860:	940159b8 	bl	47af40 <_PyObject_FastCallDictTstate>
  424864:	aa0003f9 	mov	x25, x0
  424868:	f94022a0 	ldr	x0, [x21, #64]
  42486c:	b40002a0 	cbz	x0, 4248c0 <_PyEval_EvalFrameDefault+0x79b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 7)
  424870:	f9401ea2 	ldr	x2, [x21, #56]
  424874:	f9402aa1 	ldr	x1, [x21, #80]
  424878:	f9400443 	ldr	x3, [x2, #8]
  42487c:	b4001159 	cbz	x25, 424aa4 <_PyEval_EvalFrameDefault+0x7b94>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 9)
  424880:	b9402ea2 	ldr	w2, [x21, #44]
  424884:	350001e2 	cbnz	w2, 4248c0 <_PyEval_EvalFrameDefault+0x79b0>
  424888:	aa1603e5 	mov	x5, x22
  42488c:	528000c4 	mov	w4, #0x6                   	// #6
  424890:	aa1503e2 	mov	x2, x21
  424894:	9405401b 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369
  424898:	34000140 	cbz	w0, 4248c0 <_PyEval_EvalFrameDefault+0x79b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 10)
  42489c:	f9400320 	ldr	x0, [x25]
  4248a0:	d1000400 	sub	x0, x0, #0x1
  4248a4:	f9000320 	str	x0, [x25]
  4248a8:	b50000a0 	cbnz	x0, 4248bc <_PyEval_EvalFrameDefault+0x79ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369
  4248ac:	f9400721 	ldr	x1, [x25, #8]
  4248b0:	aa1903e0 	mov	x0, x25
  4248b4:	f9401821 	ldr	x1, [x1, #48]
  4248b8:	d63f0020 	blr	x1
  4248bc:	d2800019 	mov	x25, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7374
  4248c0:	f94002c0 	ldr	x0, [x22]
  4248c4:	d1000400 	sub	x0, x0, #0x1
  4248c8:	f90002c0 	str	x0, [x22]
  4248cc:	b5ff61e0 	cbnz	x0, 423508 <_PyEval_EvalFrameDefault+0x65f8>
  4248d0:	f94006c1 	ldr	x1, [x22, #8]
  4248d4:	aa1603e0 	mov	x0, x22
  4248d8:	f9401821 	ldr	x1, [x1, #48]
  4248dc:	d63f0020 	blr	x1
  4248e0:	17fffb0a 	b	423508 <_PyEval_EvalFrameDefault+0x65f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  4248e4:	34ff6083 	cbz	w3, 4234f4 <_PyEval_EvalFrameDefault+0x65e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 1)
  4248e8:	f94022a0 	ldr	x0, [x21, #64]
  4248ec:	b4ff6040 	cbz	x0, 4234f4 <_PyEval_EvalFrameDefault+0x65e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 3)
  4248f0:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  4248f4:	b9402ea2 	ldr	w2, [x21, #44]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 3)
  4248f8:	f9402aa1 	ldr	x1, [x21, #80]
  4248fc:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424900:	350000c2 	cbnz	w2, 424918 <_PyEval_EvalFrameDefault+0x7a08>
  424904:	aa1803e5 	mov	x5, x24
  424908:	52800084 	mov	w4, #0x4                   	// #4
  42490c:	aa1503e2 	mov	x2, x21
  424910:	94053ffc 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  424914:	35000360 	cbnz	w0, 424980 <_PyEval_EvalFrameDefault+0x7a70>
  424918:	aa1b03e2 	mov	x2, x27
  42491c:	aa1a03e1 	mov	x1, x26
  424920:	aa1803e0 	mov	x0, x24
  424924:	94015d5b 	bl	47be90 <PyObject_Call>
  424928:	aa0003f9 	mov	x25, x0
  42492c:	f94022a0 	ldr	x0, [x21, #64]
  424930:	b4ff5ec0 	cbz	x0, 423508 <_PyEval_EvalFrameDefault+0x65f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 7)
  424934:	f9401ea2 	ldr	x2, [x21, #56]
  424938:	f9402aa1 	ldr	x1, [x21, #80]
  42493c:	f9400443 	ldr	x3, [x2, #8]
  424940:	b4000bd9 	cbz	x25, 424ab8 <_PyEval_EvalFrameDefault+0x7ba8>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 9)
  424944:	b9402ea2 	ldr	w2, [x21, #44]
  424948:	35ff5e02 	cbnz	w2, 423508 <_PyEval_EvalFrameDefault+0x65f8>
  42494c:	aa1803e5 	mov	x5, x24
  424950:	528000c4 	mov	w4, #0x6                   	// #6
  424954:	aa1503e2 	mov	x2, x21
  424958:	94053fea 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  42495c:	34ff5d60 	cbz	w0, 423508 <_PyEval_EvalFrameDefault+0x65f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 10)
  424960:	f9400320 	ldr	x0, [x25]
  424964:	d1000400 	sub	x0, x0, #0x1
  424968:	f9000320 	str	x0, [x25]
  42496c:	b50000a0 	cbnz	x0, 424980 <_PyEval_EvalFrameDefault+0x7a70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  424970:	f9400721 	ldr	x1, [x25, #8]
  424974:	aa1903e0 	mov	x0, x25
  424978:	f9401821 	ldr	x1, [x1, #48]
  42497c:	d63f0020 	blr	x1
  424980:	d2800019 	mov	x25, #0x0                   	// #0
  424984:	17fffae1 	b	423508 <_PyEval_EvalFrameDefault+0x65f8>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5189
  424988:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42498c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5189
  424990:	d1000400 	sub	x0, x0, #0x1
  424994:	f9000320 	str	x0, [x25]
  424998:	b4000060 	cbz	x0, 4249a4 <_PyEval_EvalFrameDefault+0x7a94>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42499c:	f94032a0 	ldr	x0, [x21, #96]
  4249a0:	17ffe1c0 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5189
  4249a4:	f9400722 	ldr	x2, [x25, #8]
  4249a8:	aa1903e0 	mov	x0, x25
  4249ac:	f9401841 	ldr	x1, [x2, #48]
  4249b0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249b4:	f94032a0 	ldr	x0, [x21, #96]
  4249b8:	17ffe1ba 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4249bc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5134
  4249c0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249c4:	91012297 	add	x23, x20, #0x48
  4249c8:	17ffe1b6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249cc:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249d0:	aa1c03f6 	mov	x22, x28
  4249d4:	91012297 	add	x23, x20, #0x48
  4249d8:	17ffe1b2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2118 (discriminator 1)
  4249dc:	aa1a03e0 	mov	x0, x26
  4249e0:	9402d0ec 	bl	4d8d90 <PyObject_Free>
  4249e4:	17fff756 	b	42273c <_PyEval_EvalFrameDefault+0x582c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249e8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2119
  4249ec:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249f0:	91012297 	add	x23, x20, #0x48
  4249f4:	17ffe1ab 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249f8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2278
  4249fc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a00:	91012297 	add	x23, x20, #0x48
  424a04:	17ffe1a7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 1)
  424a08:	aa1b03e0 	mov	x0, x27
  424a0c:	9402d0e1 	bl	4d8d90 <PyObject_Free>
  424a10:	17fff747 	b	42272c <_PyEval_EvalFrameDefault+0x581c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a14:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5163
  424a18:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a1c:	91012297 	add	x23, x20, #0x48
  424a20:	17ffe1a0 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5465
  424a24:	f9401a93 	ldr	x19, [x20, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5466
  424a28:	aa1403e1 	mov	x1, x20
  424a2c:	aa1503e0 	mov	x0, x21
  424a30:	940673ac 	bl	5c18e0 <_PyThreadState_PopFrame>
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:89
  424a34:	b9404266 	ldr	w6, [x19, #64]
  424a38:	8b26ce60 	add	x0, x19, w6, sxtw #3
  424a3c:	f9002416 	str	x22, [x0, #72]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5469
  424a40:	aa1303f4 	mov	x20, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5467
  424a44:	f9007bf3 	str	x19, [sp, #240]
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:90
  424a48:	110004c6 	add	w6, w6, #0x1
  424a4c:	b9004266 	str	w6, [x19, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5469
  424a50:	17ffe150 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a54:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a58:	aa1c03f6 	mov	x22, x28
  424a5c:	91012297 	add	x23, x20, #0x48
  424a60:	17ffe190 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a64:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a68:	aa1c03f6 	mov	x22, x28
  424a6c:	91012297 	add	x23, x20, #0x48
  424a70:	17ffe18c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a74:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2129
  424a78:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a7c:	91012297 	add	x23, x20, #0x48
  424a80:	17ffe188 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 4)
  424a84:	d1000723 	sub	x3, x25, #0x1
  424a88:	aa1b03e4 	mov	x4, x27
  424a8c:	91008342 	add	x2, x26, #0x20
  424a90:	aa1603e1 	mov	x1, x22
  424a94:	aa1503e0 	mov	x0, x21
  424a98:	9401592a 	bl	47af40 <_PyObject_FastCallDictTstate>
  424a9c:	aa0003f9 	mov	x25, x0
  424aa0:	17ffff88 	b	4248c0 <_PyEval_EvalFrameDefault+0x79b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7369 (discriminator 8)
  424aa4:	aa1603e5 	mov	x5, x22
  424aa8:	528000a4 	mov	w4, #0x5                   	// #5
  424aac:	aa1503e2 	mov	x2, x21
  424ab0:	94054aec 	bl	577660 <call_trace_protected>
  424ab4:	17ffff82 	b	4248bc <_PyEval_EvalFrameDefault+0x79ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350 (discriminator 8)
  424ab8:	aa1803e5 	mov	x5, x24
  424abc:	528000a4 	mov	w4, #0x5                   	// #5
  424ac0:	aa1503e2 	mov	x2, x21
  424ac4:	94054ae7 	bl	577660 <call_trace_protected>
  424ac8:	d2800019 	mov	x25, #0x0                   	// #0
  424acc:	17fffa8f 	b	423508 <_PyEval_EvalFrameDefault+0x65f8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ad0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ad4:	aa1c03f6 	mov	x22, x28
  424ad8:	91012297 	add	x23, x20, #0x48
  424adc:	17ffe171 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ae0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4050
  424ae4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ae8:	91012297 	add	x23, x20, #0x48
  424aec:	17ffe16d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4065
  424af0:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4064
  424af4:	4b1903e5 	neg	w5, w25
  424af8:	8b25c673 	add	x19, x19, w5, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4065
  424afc:	91019000 	add	x0, x0, #0x64
  424b00:	b9400000 	ldr	w0, [x0]
  424b04:	34ff4680 	cbz	w0, 4233d4 <_PyEval_EvalFrameDefault+0x64c4>
  424b08:	17ffead3 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b0c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5255
  424b10:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b14:	91012297 	add	x23, x20, #0x48
  424b18:	17ffe162 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b1c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b20:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4814
  424b24:	aa1a03f3 	mov	x19, x26
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b28:	91012297 	add	x23, x20, #0x48
  424b2c:	17ffe15d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b30:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1964
  424b34:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b38:	91012297 	add	x23, x20, #0x48
  424b3c:	17ffe159 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1963 (discriminator 1)
  424b40:	aa1a03e0 	mov	x0, x26
  424b44:	9402d093 	bl	4d8d90 <PyObject_Free>
  424b48:	17ffec92 	b	41fd90 <_PyEval_EvalFrameDefault+0x2e80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1962 (discriminator 1)
  424b4c:	aa1b03e0 	mov	x0, x27
  424b50:	9402d090 	bl	4d8d90 <PyObject_Free>
  424b54:	17ffec8b 	b	41fd80 <_PyEval_EvalFrameDefault+0x2e70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1984 (discriminator 1)
  424b58:	aa1a03e0 	mov	x0, x26
  424b5c:	9401e6b9 	bl	49e640 <_PyFloat_ExactDealloc>
  424b60:	17fff73e 	b	422858 <_PyEval_EvalFrameDefault+0x5948>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 1)
  424b64:	aa1b03e0 	mov	x0, x27
  424b68:	9401e6b6 	bl	49e640 <_PyFloat_ExactDealloc>
  424b6c:	17fff737 	b	422848 <_PyEval_EvalFrameDefault+0x5938>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b70:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1985
  424b74:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b78:	91012297 	add	x23, x20, #0x48
  424b7c:	17ffe149 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b80:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b84:	aa1c03f6 	mov	x22, x28
  424b88:	91012297 	add	x23, x20, #0x48
  424b8c:	17ffe145 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
check_args_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7703 (discriminator 1)
  424b90:	aa1a03e0 	mov	x0, x26
  424b94:	9400e98b 	bl	45f1c0 <PySequence_Check>
  424b98:	35ff47a0 	cbnz	w0, 42348c <_PyEval_EvalFrameDefault+0x657c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7707
  424b9c:	aa1503e0 	mov	x0, x21
  424ba0:	9405bea8 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7708
  424ba4:	aa1803e0 	mov	x0, x24
  424ba8:	9402c10a 	bl	4d4fd0 <_PyObject_FunctionStr>
  424bac:	aa0003f7 	mov	x23, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7709
  424bb0:	b4000240 	cbz	x0, 424bf8 <_PyEval_EvalFrameDefault+0x7ce8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7710
  424bb4:	f9400744 	ldr	x4, [x26, #8]
  424bb8:	b0001b80 	adrp	x0, 795000 <property_methods+0x68>
  424bbc:	d0001262 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  424bc0:	aa1703e3 	mov	x3, x23
  424bc4:	f9462001 	ldr	x1, [x0, #3136]
  424bc8:	91022042 	add	x2, x2, #0x88
  424bcc:	aa1503e0 	mov	x0, x21
  424bd0:	f9400c84 	ldr	x4, [x4, #24]
  424bd4:	9405c14f 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7713
  424bd8:	f94002e0 	ldr	x0, [x23]
  424bdc:	d1000400 	sub	x0, x0, #0x1
  424be0:	f90002e0 	str	x0, [x23]
  424be4:	b50000a0 	cbnz	x0, 424bf8 <_PyEval_EvalFrameDefault+0x7ce8>
  424be8:	f94006e1 	ldr	x1, [x23, #8]
  424bec:	aa1703e0 	mov	x0, x23
  424bf0:	f9401821 	ldr	x1, [x1, #48]
  424bf4:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5395
  424bf8:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424bfc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5395
  424c00:	d1000400 	sub	x0, x0, #0x1
  424c04:	f9000340 	str	x0, [x26]
  424c08:	b40000c0 	cbz	x0, 424c20 <_PyEval_EvalFrameDefault+0x7d10>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c0c:	f94032a0 	ldr	x0, [x21, #96]
  424c10:	17ffe124 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424c14:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c18:	91012297 	add	x23, x20, #0x48
  424c1c:	17ffe121 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5395
  424c20:	f9400741 	ldr	x1, [x26, #8]
  424c24:	aa1a03e0 	mov	x0, x26
  424c28:	f9401821 	ldr	x1, [x1, #48]
  424c2c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c30:	f94032a0 	ldr	x0, [x21, #96]
  424c34:	17ffe11b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424c38:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c3c:	aa1c03f6 	mov	x22, x28
  424c40:	91012297 	add	x23, x20, #0x48
  424c44:	17ffe117 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c48:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2004
  424c4c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c50:	91012297 	add	x23, x20, #0x48
  424c54:	17ffe113 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2003 (discriminator 1)
  424c58:	aa1a03e0 	mov	x0, x26
  424c5c:	9402d04d 	bl	4d8d90 <PyObject_Free>
  424c60:	17fff6da 	b	4227c8 <_PyEval_EvalFrameDefault+0x58b8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 1)
  424c64:	aa1b03e0 	mov	x0, x27
  424c68:	9402d04a 	bl	4d8d90 <PyObject_Free>
  424c6c:	17fff6d3 	b	4227b8 <_PyEval_EvalFrameDefault+0x58a8>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7325
  424c70:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7326
  424c74:	f9408803 	ldr	x3, [x0, #272]
  424c78:	aa1603e0 	mov	x0, x22
  424c7c:	f9400422 	ldr	x2, [x1, #8]
  424c80:	d63f0060 	blr	x3
  424c84:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7327
  424c88:	b4000b40 	cbz	x0, 424df0 <_PyEval_EvalFrameDefault+0x7ee0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 1)
  424c8c:	f94022a2 	ldr	x2, [x21, #64]
  424c90:	b4000d82 	cbz	x2, 424e40 <_PyEval_EvalFrameDefault+0x7f30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 3)
  424c94:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424c98:	b9402ea0 	ldr	w0, [x21, #44]
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 3)
  424c9c:	f9402aa1 	ldr	x1, [x21, #80]
  424ca0:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424ca4:	350000e0 	cbnz	w0, 424cc0 <_PyEval_EvalFrameDefault+0x7db0>
  424ca8:	aa0203e0 	mov	x0, x2
  424cac:	aa1b03e5 	mov	x5, x27
  424cb0:	52800084 	mov	w4, #0x4                   	// #4
  424cb4:	aa1503e2 	mov	x2, x21
  424cb8:	94053f12 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330
  424cbc:	35000380 	cbnz	w0, 424d2c <_PyEval_EvalFrameDefault+0x7e1c>
  424cc0:	f9403be3 	ldr	x3, [sp, #112]
  424cc4:	91002301 	add	x1, x24, #0x8
  424cc8:	d1000722 	sub	x2, x25, #0x1
  424ccc:	aa1b03e0 	mov	x0, x27
  424cd0:	94015b74 	bl	47baa0 <PyObject_Vectorcall>
  424cd4:	aa0003f8 	mov	x24, x0
  424cd8:	f94022a0 	ldr	x0, [x21, #64]
  424cdc:	b40002a0 	cbz	x0, 424d30 <_PyEval_EvalFrameDefault+0x7e20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 7)
  424ce0:	f9401ea2 	ldr	x2, [x21, #56]
  424ce4:	f9402aa1 	ldr	x1, [x21, #80]
  424ce8:	f9400443 	ldr	x3, [x2, #8]
  424cec:	b4000958 	cbz	x24, 424e14 <_PyEval_EvalFrameDefault+0x7f04>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 9)
  424cf0:	b9402ea2 	ldr	w2, [x21, #44]
  424cf4:	350001e2 	cbnz	w2, 424d30 <_PyEval_EvalFrameDefault+0x7e20>
  424cf8:	aa1b03e5 	mov	x5, x27
  424cfc:	528000c4 	mov	w4, #0x6                   	// #6
  424d00:	aa1503e2 	mov	x2, x21
  424d04:	94053eff 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330
  424d08:	34000140 	cbz	w0, 424d30 <_PyEval_EvalFrameDefault+0x7e20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 10)
  424d0c:	f9400300 	ldr	x0, [x24]
  424d10:	d1000400 	sub	x0, x0, #0x1
  424d14:	f9000300 	str	x0, [x24]
  424d18:	b50000a0 	cbnz	x0, 424d2c <_PyEval_EvalFrameDefault+0x7e1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330
  424d1c:	f9400701 	ldr	x1, [x24, #8]
  424d20:	aa1803e0 	mov	x0, x24
  424d24:	f9401821 	ldr	x1, [x1, #48]
  424d28:	d63f0020 	blr	x1
  424d2c:	d2800018 	mov	x24, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7333
  424d30:	f9400360 	ldr	x0, [x27]
  424d34:	d1000400 	sub	x0, x0, #0x1
  424d38:	f9000360 	str	x0, [x27]
  424d3c:	b5feeee0 	cbnz	x0, 422b18 <_PyEval_EvalFrameDefault+0x5c08>
  424d40:	f9400761 	ldr	x1, [x27, #8]
  424d44:	aa1b03e0 	mov	x0, x27
  424d48:	f9401821 	ldr	x1, [x1, #48]
  424d4c:	d63f0020 	blr	x1
  424d50:	17fff772 	b	422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 1)
  424d54:	f94022a0 	ldr	x0, [x21, #64]
  424d58:	b4000500 	cbz	x0, 424df8 <_PyEval_EvalFrameDefault+0x7ee8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 3)
  424d5c:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424d60:	b9402ea2 	ldr	w2, [x21, #44]
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 3)
  424d64:	f9402aa1 	ldr	x1, [x21, #80]
  424d68:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 3)
  424d6c:	350000c2 	cbnz	w2, 424d84 <_PyEval_EvalFrameDefault+0x7e74>
  424d70:	aa1603e5 	mov	x5, x22
  424d74:	52800084 	mov	w4, #0x4                   	// #4
  424d78:	aa1503e2 	mov	x2, x21
  424d7c:	94053ee1 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314
  424d80:	35000380 	cbnz	w0, 424df0 <_PyEval_EvalFrameDefault+0x7ee0>
  424d84:	f9403be3 	ldr	x3, [sp, #112]
  424d88:	aa1803e1 	mov	x1, x24
  424d8c:	93407f62 	sxtw	x2, w27
  424d90:	aa1603e0 	mov	x0, x22
  424d94:	94015b43 	bl	47baa0 <PyObject_Vectorcall>
  424d98:	aa0003f8 	mov	x24, x0
  424d9c:	f94022a0 	ldr	x0, [x21, #64]
  424da0:	b4feebc0 	cbz	x0, 422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 7)
  424da4:	f9401ea2 	ldr	x2, [x21, #56]
  424da8:	f9402aa1 	ldr	x1, [x21, #80]
  424dac:	f9400443 	ldr	x3, [x2, #8]
  424db0:	b40003d8 	cbz	x24, 424e28 <_PyEval_EvalFrameDefault+0x7f18>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887 (discriminator 9)
  424db4:	b9402ea2 	ldr	w2, [x21, #44]
  424db8:	35feeb02 	cbnz	w2, 422b18 <_PyEval_EvalFrameDefault+0x5c08>
  424dbc:	aa1603e5 	mov	x5, x22
  424dc0:	528000c4 	mov	w4, #0x6                   	// #6
  424dc4:	aa1503e2 	mov	x2, x21
  424dc8:	94053ece 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314
  424dcc:	34feea60 	cbz	w0, 422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 10)
  424dd0:	f9400300 	ldr	x0, [x24]
  424dd4:	d1000400 	sub	x0, x0, #0x1
  424dd8:	f9000300 	str	x0, [x24]
  424ddc:	b50000a0 	cbnz	x0, 424df0 <_PyEval_EvalFrameDefault+0x7ee0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314
  424de0:	f9400701 	ldr	x1, [x24, #8]
  424de4:	aa1803e0 	mov	x0, x24
  424de8:	f9401821 	ldr	x1, [x1, #48]
  424dec:	d63f0020 	blr	x1
  424df0:	d2800018 	mov	x24, #0x0                   	// #0
  424df4:	17fff749 	b	422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 4)
  424df8:	f9403be3 	ldr	x3, [sp, #112]
  424dfc:	aa1803e1 	mov	x1, x24
  424e00:	93407f62 	sxtw	x2, w27
  424e04:	aa1603e0 	mov	x0, x22
  424e08:	94015b26 	bl	47baa0 <PyObject_Vectorcall>
  424e0c:	aa0003f8 	mov	x24, x0
  424e10:	17fff742 	b	422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 8)
  424e14:	aa1b03e5 	mov	x5, x27
  424e18:	528000a4 	mov	w4, #0x5                   	// #5
  424e1c:	aa1503e2 	mov	x2, x21
  424e20:	94054a10 	bl	577660 <call_trace_protected>
  424e24:	17ffffc2 	b	424d2c <_PyEval_EvalFrameDefault+0x7e1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314 (discriminator 8)
  424e28:	aa1603e5 	mov	x5, x22
  424e2c:	528000a4 	mov	w4, #0x5                   	// #5
  424e30:	aa1503e2 	mov	x2, x21
  424e34:	94054a0b 	bl	577660 <call_trace_protected>
  424e38:	d2800018 	mov	x24, #0x0                   	// #0
  424e3c:	17fff737 	b	422b18 <_PyEval_EvalFrameDefault+0x5c08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7330 (discriminator 4)
  424e40:	f9403be3 	ldr	x3, [sp, #112]
  424e44:	91002301 	add	x1, x24, #0x8
  424e48:	d1000722 	sub	x2, x25, #0x1
  424e4c:	94015b15 	bl	47baa0 <PyObject_Vectorcall>
  424e50:	aa0003f8 	mov	x24, x0
  424e54:	17ffffb7 	b	424d30 <_PyEval_EvalFrameDefault+0x7e20>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e58:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4783
  424e5c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424e60:	aa1a03f3 	mov	x19, x26
  424e64:	91012297 	add	x23, x20, #0x48
  424e68:	17ffe08e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e6c:	f94032a0 	ldr	x0, [x21, #96]
  424e70:	aa1a03f3 	mov	x19, x26
  424e74:	17ffe08b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:56
  424e78:	aa1a03e0 	mov	x0, x26
  424e7c:	94021769 	bl	4aac20 <_PyList_AppendTakeRefListResize>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5217
  424e80:	36fd7d00 	tbz	w0, #31, 41fe20 <_PyEval_EvalFrameDefault+0x2f10>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e84:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424e88:	91012297 	add	x23, x20, #0x48
  424e8c:	17ffe085 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2347 (discriminator 1)
  424e90:	aa1603e0 	mov	x0, x22
  424e94:	9402cfbf 	bl	4d8d90 <PyObject_Free>
  424e98:	17ffeb5d 	b	41fc0c <_PyEval_EvalFrameDefault+0x2cfc>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e9c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2295
  424ea0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ea4:	91012297 	add	x23, x20, #0x48
  424ea8:	17ffe07e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424eac:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5292
  424eb0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424eb4:	91012297 	add	x23, x20, #0x48
  424eb8:	17ffe07a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2389
  424ebc:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424ec0:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  424ec4:	aa1503e0 	mov	x0, x21
  424ec8:	f9470021 	ldr	x1, [x1, #3584]
  424ecc:	91298042 	add	x2, x2, #0xa60
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ed0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2389
  424ed4:	9405c1b3 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2391
  424ed8:	f9400340 	ldr	x0, [x26]
  424edc:	d1000400 	sub	x0, x0, #0x1
  424ee0:	f9000340 	str	x0, [x26]
  424ee4:	b40000e0 	cbz	x0, 424f00 <_PyEval_EvalFrameDefault+0x7ff0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ee8:	f94032a0 	ldr	x0, [x21, #96]
  424eec:	17ffe06d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424ef0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2374
  424ef4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ef8:	91012297 	add	x23, x20, #0x48
  424efc:	17ffe069 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2391
  424f00:	f9400741 	ldr	x1, [x26, #8]
  424f04:	aa1a03e0 	mov	x0, x26
  424f08:	f9401821 	ldr	x1, [x1, #48]
  424f0c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424f10:	f94032a0 	ldr	x0, [x21, #96]
  424f14:	17ffe063 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424f18:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5055
  424f1c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424f20:	91012297 	add	x23, x20, #0x48
  424f24:	17ffe05f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2515
  424f28:	b0001b84 	adrp	x4, 795000 <property_methods+0x68>
  424f2c:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424f30:	f9400c23 	ldr	x3, [x1, #24]
  424f34:	aa1503e0 	mov	x0, x21
  424f38:	f9462081 	ldr	x1, [x4, #3136]
  424f3c:	912cc042 	add	x2, x2, #0xb30
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2519
  424f40:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424f44:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2515
  424f48:	9405c072 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424f4c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2519
  424f50:	17ffe054 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7446
  424f54:	f9400001 	ldr	x1, [x0]
  424f58:	d1000421 	sub	x1, x1, #0x1
  424f5c:	f9000001 	str	x1, [x0]
  424f60:	b5000081 	cbnz	x1, 424f70 <_PyEval_EvalFrameDefault+0x8060>
  424f64:	f9400401 	ldr	x1, [x0, #8]
  424f68:	f9401821 	ldr	x1, [x1, #48]
  424f6c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7447 (discriminator 3)
  424f70:	aa1a03e0 	mov	x0, x26
  424f74:	940238db 	bl	4b32e0 <_PyLong_AsInt>
  424f78:	2a0003e4 	mov	w4, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7448 (discriminator 3)
  424f7c:	3100041f 	cmn	w0, #0x1
  424f80:	54000061 	b.ne	424f8c <_PyEval_EvalFrameDefault+0x807c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7448
  424f84:	f94032a0 	ldr	x0, [x21, #96]
  424f88:	b50009a0 	cbnz	x0, 4250bc <_PyEval_EvalFrameDefault+0x81ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7451
  424f8c:	f9400681 	ldr	x1, [x20, #8]
  424f90:	f100033f 	cmp	x25, #0x0
  424f94:	aa1b03e0 	mov	x0, x27
  424f98:	b0001c02 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  424f9c:	aa1603e3 	mov	x3, x22
  424fa0:	910c4042 	add	x2, x2, #0x310
  424fa4:	9a990042 	csel	x2, x2, x25, eq	// eq = none
  424fa8:	94060aca 	bl	5a7ad0 <PyImport_ImportModuleLevelObject>
  424fac:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7457
  424fb0:	17ffe847 	b	41f0cc <_PyEval_EvalFrameDefault+0x21bc>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7503
  424fb4:	aa1a03e0 	mov	x0, x26
  424fb8:	9402b0e6 	bl	4d1350 <PyModule_GetFilenameObject>
  424fbc:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7505
  424fc0:	b0001260 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  424fc4:	91002396 	add	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424fc8:	91012297 	add	x23, x20, #0x48
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7505
  424fcc:	913a8000 	add	x0, x0, #0xea0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  424fd0:	f90053f6 	str	x22, [sp, #160]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424fd4:	aa1703f9 	mov	x25, x23
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7505
  424fd8:	94042712 	bl	52ec20 <PyUnicode_FromString>
  424fdc:	f9003bff 	str	xzr, [sp, #112]
  424fe0:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7506
  424fe4:	b4002ca0 	cbz	x0, 425578 <_PyEval_EvalFrameDefault+0x8668>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7514
  424fe8:	b4000098 	cbz	x24, 424ff8 <_PyEval_EvalFrameDefault+0x80e8>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  424fec:	f9400700 	ldr	x0, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  424ff0:	f9405400 	ldr	x0, [x0, #168]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7514
  424ff4:	37e02da0 	tbnz	w0, #28, 4255a8 <_PyEval_EvalFrameDefault+0x8698>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7515
  424ff8:	aa1503e0 	mov	x0, x21
  424ffc:	9405bd91 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7516
  425000:	90001260 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
  425004:	f94043e1 	ldr	x1, [sp, #128]
  425008:	aa1b03e2 	mov	x2, x27
  42500c:	913ae000 	add	x0, x0, #0xeb8
  425010:	94042a9c 	bl	52fa80 <PyUnicode_FromFormat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7521
  425014:	f9403be1 	ldr	x1, [sp, #112]
  425018:	d2800002 	mov	x2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7516
  42501c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7521
  425020:	9405c484 	bl	596230 <PyErr_SetImportError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7537
  425024:	b4000136 	cbz	x22, 425048 <_PyEval_EvalFrameDefault+0x8138>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7537 (discriminator 1)
  425028:	f94002c0 	ldr	x0, [x22]
  42502c:	d1000400 	sub	x0, x0, #0x1
  425030:	f90002c0 	str	x0, [x22]
  425034:	b50000a0 	cbnz	x0, 425048 <_PyEval_EvalFrameDefault+0x8138>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7537
  425038:	f94006c1 	ldr	x1, [x22, #8]
  42503c:	aa1603e0 	mov	x0, x22
  425040:	f9401821 	ldr	x1, [x1, #48]
  425044:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7538 (discriminator 5)
  425048:	f9400360 	ldr	x0, [x27]
  42504c:	d1000400 	sub	x0, x0, #0x1
  425050:	f9000360 	str	x0, [x27]
  425054:	b50000a0 	cbnz	x0, 425068 <_PyEval_EvalFrameDefault+0x8158>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7538
  425058:	f9400761 	ldr	x1, [x27, #8]
  42505c:	aa1b03e0 	mov	x0, x27
  425060:	f9401821 	ldr	x1, [x1, #48]
  425064:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983 (discriminator 5)
  425068:	f94053f6 	ldr	x22, [sp, #160]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 5)
  42506c:	aa1903f7 	mov	x23, x25
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7539 (discriminator 5)
  425070:	b40035d8 	cbz	x24, 425728 <_PyEval_EvalFrameDefault+0x8818>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7539 (discriminator 1)
  425074:	f9400300 	ldr	x0, [x24]
  425078:	d1000400 	sub	x0, x0, #0x1
  42507c:	f9000300 	str	x0, [x24]
  425080:	b4003460 	cbz	x0, 42570c <_PyEval_EvalFrameDefault+0x87fc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425084:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425088:	f94032a0 	ldr	x0, [x21, #96]
  42508c:	17ffe005 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7438
  425090:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425094:	aa1503e0 	mov	x0, x21
  425098:	f944fc21 	ldr	x1, [x1, #2552]
  42509c:	9405bcd1 	bl	5943e0 <_PyErr_ExceptionMatches>
  4250a0:	340000e0 	cbz	w0, 4250bc <_PyEval_EvalFrameDefault+0x81ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7439
  4250a4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4250a8:	d0001ba1 	adrp	x1, 79b000 <_PyExc_ConnectionRefusedError+0x68>
  4250ac:	aa1503e0 	mov	x0, x21
  4250b0:	f946e021 	ldr	x1, [x1, #3520]
  4250b4:	91396042 	add	x2, x2, #0xe58
  4250b8:	9405c13a 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7441
  4250bc:	d280001b 	mov	x27, #0x0                   	// #0
  4250c0:	17ffe803 	b	41f0cc <_PyEval_EvalFrameDefault+0x21bc>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250c4:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250c8:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4008
  4250cc:	4b1903e5 	neg	w5, w25
  4250d0:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250d4:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250d8:	91019000 	add	x0, x0, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250dc:	f90002c1 	str	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250e0:	b9400000 	ldr	w0, [x0]
  4250e4:	35fd2b80 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4010 (discriminator 2)
  4250e8:	79400260 	ldrh	w0, [x19]
  4250ec:	3943a3e2 	ldrb	w2, [sp, #232]
  4250f0:	53087c19 	lsr	w25, w0, #8
  4250f4:	910442e1 	add	x1, x23, #0x110
  4250f8:	aa1303f8 	mov	x24, x19
  4250fc:	2a020000 	orr	w0, w0, w2
  425100:	92401c03 	and	x3, x0, #0xff
  425104:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  425108:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  42510c:	79400700 	ldrh	w0, [x24, #2]
  425110:	3943a3e3 	ldrb	w3, [sp, #232]
  425114:	53087c19 	lsr	w25, w0, #8
  425118:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42511c:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3999
  425120:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425124:	2a030000 	orr	w0, w0, w3
  425128:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42512c:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425130:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  425134:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425138:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42513c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425140:	aa1c03f6 	mov	x22, x28
  425144:	91012297 	add	x23, x20, #0x48
  425148:	17ffdfd6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:108
  42514c:	94068c59 	bl	5c82b0 <_PyCode_Quicken>
  425150:	17ffe930 	b	41f610 <_PyEval_EvalFrameDefault+0x2700>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425154:	9406baa3 	bl	5d3be0 <PyThread_get_thread_ident>
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  425158:	f9402b61 	ldr	x1, [x27, #80]
  42515c:	eb01001f 	cmp	x0, x1
  425160:	54fd2d41 	b.ne	41f708 <_PyEval_EvalFrameDefault+0x27f8>  // b.any
  425164:	f9401b60 	ldr	x0, [x27, #48]
  425168:	eb18001f 	cmp	x0, x24
  42516c:	1a9f17f9 	cset	w25, eq	// eq = none
  425170:	17ffe967 	b	41f70c <_PyEval_EvalFrameDefault+0x27fc>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425174:	9406ba9b 	bl	5d3be0 <PyThread_get_thread_ident>
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  425178:	f9402b63 	ldr	x3, [x27, #80]
  42517c:	eb00007f 	cmp	x3, x0
  425180:	1a9f17e0 	cset	w0, eq	// eq = none
  425184:	17ffe966 	b	41f71c <_PyEval_EvalFrameDefault+0x280c>
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1216
  425188:	f9400aba 	ldr	x26, [x21, #16]
UNSIGNAL_ASYNC_EXC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:315
  42518c:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:317
  425190:	91018357 	add	x23, x26, #0x60
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1215
  425194:	f9004abf 	str	xzr, [x21, #144]
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  425198:	91019358 	add	x24, x26, #0x64
  42519c:	9101a342 	add	x2, x26, #0x68
UNSIGNAL_ASYNC_EXC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:317
  4251a0:	b9001eff 	str	wzr, [x23, #28]
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  4251a4:	b9400056 	ldr	w22, [x2]
  4251a8:	91058000 	add	x0, x0, #0x160
  4251ac:	b9400000 	ldr	w0, [x0]
  4251b0:	350003c0 	cbnz	w0, 425228 <_PyEval_EvalFrameDefault+0x8318>
  4251b4:	5280001b 	mov	w27, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 6)
  4251b8:	9101e35a 	add	x26, x26, #0x78
  4251bc:	b9400342 	ldr	w2, [x26]
  4251c0:	52800000 	mov	w0, #0x0                   	// #0
  4251c4:	350005c2 	cbnz	w2, 42527c <_PyEval_EvalFrameDefault+0x836c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 12)
  4251c8:	b9401ee2 	ldr	w2, [x23, #28]
  4251cc:	2a00037b 	orr	w27, w27, w0
  4251d0:	2a0202c0 	orr	w0, w22, w2
  4251d4:	2a1b0000 	orr	w0, w0, w27
  4251d8:	b9000300 	str	w0, [x24]
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1217 (discriminator 12)
  4251dc:	aa1503e0 	mov	x0, x21
  4251e0:	aa1903e1 	mov	x1, x25
  4251e4:	9405c04b 	bl	595310 <_PyErr_SetNone>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218 (discriminator 12)
  4251e8:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 12)
  4251ec:	91012297 	add	x23, x20, #0x48
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218 (discriminator 12)
  4251f0:	d1000400 	sub	x0, x0, #0x1
  4251f4:	f9000320 	str	x0, [x25]
  4251f8:	b4000340 	cbz	x0, 425260 <_PyEval_EvalFrameDefault+0x8350>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4251fc:	f94032a0 	ldr	x0, [x21, #96]
  425200:	aa1c03f6 	mov	x22, x28
  425204:	17ffdfa7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4016
  425208:	54000241 	b.ne	425250 <_PyEval_EvalFrameDefault+0x8340>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4018
  42520c:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4017
  425210:	4b1903e5 	neg	w5, w25
  425214:	8b25c673 	add	x19, x19, w5, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4018
  425218:	91019000 	add	x0, x0, #0x64
  42521c:	b9400000 	ldr	w0, [x0]
  425220:	34fd2ce0 	cbz	w0, 41f7bc <_PyEval_EvalFrameDefault+0x28ac>
  425224:	17ffe90c 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425228:	9406ba6e 	bl	5d3be0 <PyThread_get_thread_ident>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:20
  42522c:	b0002322 	adrp	x2, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  425230:	911e6042 	add	x2, x2, #0x798
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  425234:	f9402843 	ldr	x3, [x2, #80]
  425238:	eb03001f 	cmp	x0, x3
  42523c:	54fffbc1 	b.ne	4251b4 <_PyEval_EvalFrameDefault+0x82a4>  // b.any
  425240:	f9401840 	ldr	x0, [x2, #48]
  425244:	eb1a001f 	cmp	x0, x26
  425248:	1a9f17fb 	cset	w27, eq	// eq = none
  42524c:	17ffffdb 	b	4251b8 <_PyEval_EvalFrameDefault+0x82a8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425250:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4001
  425254:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425258:	91012297 	add	x23, x20, #0x48
  42525c:	17ffdf91 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218
  425260:	f9400722 	ldr	x2, [x25, #8]
  425264:	aa1903e0 	mov	x0, x25
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425268:	aa1c03f6 	mov	x22, x28
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218
  42526c:	f9401841 	ldr	x1, [x2, #48]
  425270:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425274:	f94032a0 	ldr	x0, [x21, #96]
  425278:	17ffdf8a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  42527c:	9406ba59 	bl	5d3be0 <PyThread_get_thread_ident>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:20
  425280:	b0002322 	adrp	x2, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  425284:	f943f442 	ldr	x2, [x2, #2024]
  425288:	eb00005f 	cmp	x2, x0
  42528c:	1a9f17e0 	cset	w0, eq	// eq = none
  425290:	17ffffce 	b	4251c8 <_PyEval_EvalFrameDefault+0x82b8>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  425294:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  425298:	b94026a3 	ldr	w3, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  42529c:	b9406021 	ldr	w1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  4252a0:	4b000068 	sub	w8, w3, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  4252a4:	6b01011f 	cmp	w8, w1
  4252a8:	540003eb 	b.lt	425324 <_PyEval_EvalFrameDefault+0x8414>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  4252ac:	b9402aa1 	ldr	w1, [x21, #40]
  4252b0:	34000101 	cbz	w1, 4252d0 <_PyEval_EvalFrameDefault+0x83c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  4252b4:	3100c81f 	cmn	w0, #0x32
  4252b8:	54fdacea 	b.ge	420854 <_PyEval_EvalFrameDefault+0x3944>  // b.tcont
  4252bc:	17ffe0a3 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4252c0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4993
  4252c4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4252c8:	91012297 	add	x23, x20, #0x48
  4252cc:	17ffdf75 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  4252d0:	7100001f 	cmp	w0, #0x0
  4252d4:	54fdac0c 	b.gt	420854 <_PyEval_EvalFrameDefault+0x3944>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  4252d8:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4252dc:	900011a3 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  4252e0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  4252e4:	b9002aa4 	str	w4, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  4252e8:	f9463001 	ldr	x1, [x0, #3168]
  4252ec:	91262042 	add	x2, x2, #0x988
  4252f0:	9119c063 	add	x3, x3, #0x670
  4252f4:	aa1503e0 	mov	x0, x21
  4252f8:	9405bf86 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  4252fc:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  425300:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425304:	aa1c03f6 	mov	x22, x28
  425308:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42530c:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  425310:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  425314:	11000442 	add	w2, w2, #0x1
  425318:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  42531c:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  425320:	17ffdf60 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  425324:	0b010000 	add	w0, w0, w1
  425328:	4b030000 	sub	w0, w0, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  42532c:	290406a0 	stp	w0, w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  425330:	17ffed49 	b	420854 <_PyEval_EvalFrameDefault+0x3944>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425334:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4972
  425338:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42533c:	91012297 	add	x23, x20, #0x48
  425340:	17ffdf58 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425344:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5021
  425348:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42534c:	91012297 	add	x23, x20, #0x48
  425350:	17ffdf54 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  425354:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425358:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42535c:	f9400c03 	ldr	x3, [x0, #24]
  425360:	aa1503e0 	mov	x0, x21
  425364:	912a4042 	add	x2, x2, #0xa90
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2466
  425368:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  42536c:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425370:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  425374:	9405bf67 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  425378:	f9400340 	ldr	x0, [x26]
  42537c:	d1000400 	sub	x0, x0, #0x1
  425380:	f9000340 	str	x0, [x26]
  425384:	b4000080 	cbz	x0, 425394 <_PyEval_EvalFrameDefault+0x8484>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425388:	f94032a0 	ldr	x0, [x21, #96]
  42538c:	aa1c03f6 	mov	x22, x28
  425390:	17ffdf44 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  425394:	f9400741 	ldr	x1, [x26, #8]
  425398:	aa1a03e0 	mov	x0, x26
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42539c:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  4253a0:	f9401821 	ldr	x1, [x1, #48]
  4253a4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253a8:	f94032a0 	ldr	x0, [x21, #96]
  4253ac:	17ffdf3d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2499
  4253b0:	f9402821 	ldr	x1, [x1, #80]
  4253b4:	f9400821 	ldr	x1, [x1, #16]
  4253b8:	d63f0020 	blr	x1
  4253bc:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2500
  4253c0:	b5fdbaa0 	cbnz	x0, 420b14 <_PyEval_EvalFrameDefault+0x3c04>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253c4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253c8:	aa1c03f6 	mov	x22, x28
  4253cc:	91012297 	add	x23, x20, #0x48
  4253d0:	17ffdf34 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253d4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5195
  4253d8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253dc:	91012297 	add	x23, x20, #0x48
  4253e0:	17ffdf30 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253e4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5090
  4253e8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253ec:	91012297 	add	x23, x20, #0x48
  4253f0:	17ffdf2c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  4253f4:	f9400360 	ldr	x0, [x27]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253f8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  4253fc:	d1000400 	sub	x0, x0, #0x1
  425400:	f9000360 	str	x0, [x27]
  425404:	b4000120 	cbz	x0, 425428 <_PyEval_EvalFrameDefault+0x8518>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425408:	f94032a0 	ldr	x0, [x21, #96]
  42540c:	17ffdf25 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3745
  425410:	53087e73 	lsr	w19, w19, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3757
  425414:	71001c1f 	cmp	w0, #0x7
  425418:	5400014c 	b.gt	425440 <_PyEval_EvalFrameDefault+0x8530>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3766
  42541c:	11000673 	add	w19, w19, #0x1
  425420:	8b33c6d3 	add	x19, x22, w19, sxtw #1
  425424:	17ffe6fb 	b	41f010 <_PyEval_EvalFrameDefault+0x2100>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  425428:	f9400761 	ldr	x1, [x27, #8]
  42542c:	aa1b03e0 	mov	x0, x27
  425430:	f9401821 	ldr	x1, [x1, #48]
  425434:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425438:	f94032a0 	ldr	x0, [x21, #96]
  42543c:	17ffdf19 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3761
  425440:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3760
  425444:	52800021 	mov	w1, #0x1                   	// #1
  425448:	4b130021 	sub	w1, w1, w19
  42544c:	8b21c6d3 	add	x19, x22, w1, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3761
  425450:	91019000 	add	x0, x0, #0x64
  425454:	b9400000 	ldr	w0, [x0]
  425458:	34fcddc0 	cbz	w0, 41f010 <_PyEval_EvalFrameDefault+0x2100>
  42545c:	17ffe87e 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3748 (discriminator 1)
  425460:	aa0103e0 	mov	x0, x1
  425464:	9401e477 	bl	49e640 <_PyFloat_ExactDealloc>
  425468:	17ffe6e3 	b	41eff4 <_PyEval_EvalFrameDefault+0x20e4>
  42546c:	f9005fe1 	str	x1, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3747 (discriminator 1)
  425470:	9401e474 	bl	49e640 <_PyFloat_ExactDealloc>
  425474:	f9405fe1 	ldr	x1, [sp, #184]
  425478:	17ffe6db 	b	41efe4 <_PyEval_EvalFrameDefault+0x20d4>
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7687
  42547c:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425480:	aa1903e0 	mov	x0, x25
  425484:	f9462421 	ldr	x1, [x1, #3144]
  425488:	9400ef46 	bl	4611a0 <PyObject_IsSubclass>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7688
  42548c:	7100001f 	cmp	w0, #0x0
  425490:	5400010b 	b.lt	4254b0 <_PyEval_EvalFrameDefault+0x85a0>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7692
  425494:	54fcfca0 	b.eq	41f428 <_PyEval_EvalFrameDefault+0x2518>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7693
  425498:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42549c:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  4254a0:	aa1503e0 	mov	x0, x21
  4254a4:	f9462021 	ldr	x1, [x1, #3136]
  4254a8:	91382042 	add	x2, x2, #0xe08
  4254ac:	9405c03d 	bl	5955a0 <_PyErr_SetString>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254b0:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254b4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254b8:	d1000400 	sub	x0, x0, #0x1
  4254bc:	f9000320 	str	x0, [x25]
  4254c0:	b40000c0 	cbz	x0, 4254d8 <_PyEval_EvalFrameDefault+0x85c8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4254c4:	f94032a0 	ldr	x0, [x21, #96]
  4254c8:	17ffdef6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4254cc:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254d0:	91012297 	add	x23, x20, #0x48
  4254d4:	17ffdef3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254d8:	f9400721 	ldr	x1, [x25, #8]
  4254dc:	aa1903e0 	mov	x0, x25
  4254e0:	f9401821 	ldr	x1, [x1, #48]
  4254e4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4254e8:	f94032a0 	ldr	x0, [x21, #96]
  4254ec:	17ffdeed 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4254f0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3699
  4254f4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254f8:	91012297 	add	x23, x20, #0x48
  4254fc:	17ffdee9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425500:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3943
  425504:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425508:	91012297 	add	x23, x20, #0x48
  42550c:	17ffdee5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7492
  425510:	f9400360 	ldr	x0, [x27]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425514:	91002396 	add	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425518:	91012297 	add	x23, x20, #0x48
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7492
  42551c:	d1000400 	sub	x0, x0, #0x1
  425520:	f9000360 	str	x0, [x27]
  425524:	b40001c0 	cbz	x0, 42555c <_PyEval_EvalFrameDefault+0x864c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425528:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42552c:	f94032a0 	ldr	x0, [x21, #96]
  425530:	17ffdedc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7487 (discriminator 1)
  425534:	f9400001 	ldr	x1, [x0]
  425538:	d1000421 	sub	x1, x1, #0x1
  42553c:	f9000001 	str	x1, [x0]
  425540:	b5ffd3a1 	cbnz	x1, 424fb4 <_PyEval_EvalFrameDefault+0x80a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7487
  425544:	f9401841 	ldr	x1, [x2, #48]
  425548:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7503
  42554c:	aa1a03e0 	mov	x0, x26
  425550:	9402af80 	bl	4d1350 <PyModule_GetFilenameObject>
  425554:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  425558:	17fffe9a 	b	424fc0 <_PyEval_EvalFrameDefault+0x80b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7492
  42555c:	f9400761 	ldr	x1, [x27, #8]
  425560:	aa1b03e0 	mov	x0, x27
  425564:	f9401821 	ldr	x1, [x1, #48]
  425568:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  42556c:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425570:	f94032a0 	ldr	x0, [x21, #96]
  425574:	17ffdecb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7507
  425578:	b40005d8 	cbz	x24, 425630 <_PyEval_EvalFrameDefault+0x8720>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7507 (discriminator 1)
  42557c:	f9400300 	ldr	x0, [x24]
  425580:	d1000400 	sub	x0, x0, #0x1
  425584:	f9000300 	str	x0, [x24]
  425588:	b50004e0 	cbnz	x0, 425624 <_PyEval_EvalFrameDefault+0x8714>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7507
  42558c:	f9400701 	ldr	x1, [x24, #8]
  425590:	aa1803e0 	mov	x0, x24
  425594:	f9401821 	ldr	x1, [x1, #48]
  425598:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  42559c:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4255a0:	f94032a0 	ldr	x0, [x21, #96]
  4255a4:	17ffdebf 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7524
  4255a8:	b0002361 	adrp	x1, 892000 <_PyRuntime+0x7868>
  4255ac:	aa1a03e0 	mov	x0, x26
  4255b0:	910bc021 	add	x1, x1, #0x2f0
  4255b4:	9402b7e3 	bl	4d3540 <PyObject_GetAttr>
  4255b8:	aa0003f7 	mov	x23, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7526
  4255bc:	9402b0cd 	bl	4d18f0 <_PyModuleSpec_IsInitializing>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7528
  4255c0:	90001261 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  4255c4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4255c8:	7100001f 	cmp	w0, #0x0
  4255cc:	9126c021 	add	x1, x1, #0x9b0
  4255d0:	91286042 	add	x2, x2, #0xa18
  4255d4:	9a810056 	csel	x22, x2, x1, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7530
  4255d8:	b4000137 	cbz	x23, 4255fc <_PyEval_EvalFrameDefault+0x86ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7530 (discriminator 1)
  4255dc:	f94002e0 	ldr	x0, [x23]
  4255e0:	d1000400 	sub	x0, x0, #0x1
  4255e4:	f90002e0 	str	x0, [x23]
  4255e8:	b50000a0 	cbnz	x0, 4255fc <_PyEval_EvalFrameDefault+0x86ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7530
  4255ec:	f94006e1 	ldr	x1, [x23, #8]
  4255f0:	aa1703e0 	mov	x0, x23
  4255f4:	f9401821 	ldr	x1, [x1, #48]
  4255f8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7532 (discriminator 5)
  4255fc:	f94043e1 	ldr	x1, [sp, #128]
  425600:	aa1b03e2 	mov	x2, x27
  425604:	aa1603e0 	mov	x0, x22
  425608:	aa1803e3 	mov	x3, x24
  42560c:	9404291d 	bl	52fa80 <PyUnicode_FromFormat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7534 (discriminator 5)
  425610:	f9403be1 	ldr	x1, [sp, #112]
  425614:	aa1803e2 	mov	x2, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7532 (discriminator 5)
  425618:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7534 (discriminator 5)
  42561c:	9405c305 	bl	596230 <PyErr_SetImportError>
  425620:	17fffe81 	b	425024 <_PyEval_EvalFrameDefault+0x8114>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425624:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425628:	f94032a0 	ldr	x0, [x21, #96]
  42562c:	17ffde9d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425630:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425634:	f94032a0 	ldr	x0, [x21, #96]
  425638:	17ffde9a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7497
  42563c:	f94032a0 	ldr	x0, [x21, #96]
  425640:	b4000140 	cbz	x0, 425668 <_PyEval_EvalFrameDefault+0x8758>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7500
  425644:	f9400360 	ldr	x0, [x27]
  425648:	d1000400 	sub	x0, x0, #0x1
  42564c:	f9000360 	str	x0, [x27]
  425650:	b4fcde60 	cbz	x0, 41f21c <_PyEval_EvalFrameDefault+0x230c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983 (discriminator 3)
  425654:	aa1c03f6 	mov	x22, x28
  425658:	f80086df 	str	xzr, [x22], #8
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42565c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425660:	91012297 	add	x23, x20, #0x48
  425664:	17ffde8f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7503
  425668:	aa1a03e0 	mov	x0, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7482
  42566c:	f9003bfb 	str	x27, [sp, #112]
  425670:	91012299 	add	x25, x20, #0x48
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7503
  425674:	9402af37 	bl	4d1350 <PyModule_GetFilenameObject>
  425678:	91002381 	add	x1, x28, #0x8
  42567c:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  425680:	f90053e1 	str	x1, [sp, #160]
  425684:	17fffe59 	b	424fe8 <_PyEval_EvalFrameDefault+0x80d8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425688:	f9400340 	ldr	x0, [x26]
  42568c:	91000800 	add	x0, x0, #0x2
  425690:	f9000340 	str	x0, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425694:	f9400320 	ldr	x0, [x25]
  425698:	d1000400 	sub	x0, x0, #0x1
  42569c:	f9000320 	str	x0, [x25]
  4256a0:	b4004820 	cbz	x0, 425fa4 <_PyEval_EvalFrameDefault+0x9094>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6677
  4256a4:	90001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  4256a8:	910c4016 	add	x22, x0, #0x310
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3908
  4256ac:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3907
  4256b0:	90001c01 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
  4256b4:	910c4021 	add	x1, x1, #0x310
  4256b8:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3908
  4256bc:	d1000400 	sub	x0, x0, #0x1
  4256c0:	f90002c0 	str	x0, [x22]
  4256c4:	b5fcf340 	cbnz	x0, 41f52c <_PyEval_EvalFrameDefault+0x261c>
  4256c8:	f94006c1 	ldr	x1, [x22, #8]
  4256cc:	aa1603e0 	mov	x0, x22
  4256d0:	f9401821 	ldr	x1, [x1, #48]
  4256d4:	d63f0020 	blr	x1
  4256d8:	17ffe795 	b	41f52c <_PyEval_EvalFrameDefault+0x261c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  4256dc:	f9400722 	ldr	x2, [x25, #8]
  4256e0:	aa1903e0 	mov	x0, x25
  4256e4:	f9401842 	ldr	x2, [x2, #48]
  4256e8:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3901
  4256ec:	17ffe77a 	b	41f4d4 <_PyEval_EvalFrameDefault+0x25c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  4256f0:	f9400320 	ldr	x0, [x25]
  4256f4:	d1000400 	sub	x0, x0, #0x1
  4256f8:	f9000320 	str	x0, [x25]
  4256fc:	b40001c0 	cbz	x0, 425734 <_PyEval_EvalFrameDefault+0x8824>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425700:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425704:	91012297 	add	x23, x20, #0x48
  425708:	17ffde66 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7539
  42570c:	f9400701 	ldr	x1, [x24, #8]
  425710:	aa1803e0 	mov	x0, x24
  425714:	f9401821 	ldr	x1, [x1, #48]
  425718:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  42571c:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425720:	f94032a0 	ldr	x0, [x21, #96]
  425724:	17ffde5f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425728:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42572c:	f94032a0 	ldr	x0, [x21, #96]
  425730:	17ffde5c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425734:	f9400721 	ldr	x1, [x25, #8]
  425738:	aa1903e0 	mov	x0, x25
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42573c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425740:	f9401821 	ldr	x1, [x1, #48]
  425744:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425748:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42574c:	17ffde55 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3236
  425750:	91002381 	add	x1, x28, #0x8
  425754:	17ffe267 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  425758:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3183
  42575c:	f9401283 	ldr	x3, [x20, #32]
  425760:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425764:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  425768:	b5fbc9e0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  42576c:	294a0861 	ldp	w1, w2, [x3, #80]
  425770:	f9403063 	ldr	x3, [x3, #96]
  425774:	aa1503e0 	mov	x0, x21
  425778:	2a1903e4 	mov	w4, w25
  42577c:	94054541 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425780:	f94032a0 	ldr	x0, [x21, #96]
  425784:	17ffde47 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3005
  425788:	f94032a0 	ldr	x0, [x21, #96]
  42578c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425790:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3005
  425794:	b5fbc880 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3008
  425798:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  42579c:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4257a0:	aa1a03e3 	mov	x3, x26
  4257a4:	f9446801 	ldr	x1, [x0, #2256]
  4257a8:	91346042 	add	x2, x2, #0xd18
  4257ac:	aa1503e0 	mov	x0, x21
  4257b0:	94053c20 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4257b4:	f94032a0 	ldr	x0, [x21, #96]
  4257b8:	17ffde3a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3224
  4257bc:	9100239b 	add	x27, x28, #0x8
  4257c0:	17ffe1d7 	b	41df1c <_PyEval_EvalFrameDefault+0x100c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2938
  4257c4:	94026cdb 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2939
  4257c8:	b4000200 	cbz	x0, 425808 <_PyEval_EvalFrameDefault+0x88f8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4257cc:	f9400001 	ldr	x1, [x0]
  4257d0:	91000421 	add	x1, x1, #0x1
  4257d4:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  4257d8:	17ffe084 	b	41d9e8 <_PyEval_EvalFrameDefault+0xad8>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2933
  4257dc:	d0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  4257e0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4257e4:	aa1a03e3 	mov	x3, x26
  4257e8:	f943a001 	ldr	x1, [x0, #1856]
  4257ec:	9134e042 	add	x2, x2, #0xd38
  4257f0:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2935
  4257f4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2933
  4257f8:	9405be46 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4257fc:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425800:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2935
  425804:	17ffde27 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2942
  425808:	f94032a0 	ldr	x0, [x21, #96]
  42580c:	b5000700 	cbnz	x0, 4258ec <_PyEval_EvalFrameDefault+0x89dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2955
  425810:	f9400680 	ldr	x0, [x20, #8]
  425814:	aa1a03e1 	mov	x1, x26
  425818:	94026cc6 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2956
  42581c:	b5fffd80 	cbnz	x0, 4257cc <_PyEval_EvalFrameDefault+0x88bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2959
  425820:	f94032a0 	ldr	x0, [x21, #96]
  425824:	b5000640 	cbnz	x0, 4258ec <_PyEval_EvalFrameDefault+0x89dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2963
  425828:	f9400a80 	ldr	x0, [x20, #16]
  42582c:	f9400401 	ldr	x1, [x0, #8]
  425830:	eb16003f 	cmp	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2964
  425834:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2963
  425838:	54000340 	b.eq	4258a0 <_PyEval_EvalFrameDefault+0x8990>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2976
  42583c:	9400e84d 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2977
  425840:	b5fc0d40 	cbnz	x0, 41d9e8 <_PyEval_EvalFrameDefault+0xad8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2978
  425844:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425848:	aa1503e0 	mov	x0, x21
  42584c:	aa1c03f6 	mov	x22, x28
  425850:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425854:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2978
  425858:	9405bae2 	bl	5943e0 <_PyErr_ExceptionMatches>
  42585c:	350004e0 	cbnz	w0, 4258f8 <_PyEval_EvalFrameDefault+0x89e8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425860:	f94032a0 	ldr	x0, [x21, #96]
  425864:	17ffde0f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2949
  425868:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  42586c:	aa1503e0 	mov	x0, x21
  425870:	f944fc21 	ldr	x1, [x1, #2552]
  425874:	9405badb 	bl	5943e0 <_PyErr_ExceptionMatches>
  425878:	34000520 	cbz	w0, 42591c <_PyEval_EvalFrameDefault+0x8a0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2951
  42587c:	aa1503e0 	mov	x0, x21
  425880:	9405bb70 	bl	594640 <_PyErr_Clear>
  425884:	17ffffe3 	b	425810 <_PyEval_EvalFrameDefault+0x8900>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3245
  425888:	b0001300 	adrp	x0, 686000 <__func__.0+0x188>
  42588c:	4e183c21 	mov	x1, v1.d[1]
  425890:	3dc00400 	ldr	q0, [x0, #16]
  425894:	4ee08421 	add	v1.2d, v1.2d, v0.2d
  425898:	4e183c3c 	mov	x28, v1.d[1]
  42589c:	17ffe1f0 	b	41e05c <_PyEval_EvalFrameDefault+0x114c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2964
  4258a0:	94026ca4 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2965
  4258a4:	b5fff940 	cbnz	x0, 4257cc <_PyEval_EvalFrameDefault+0x88bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2966
  4258a8:	f94032a0 	ldr	x0, [x21, #96]
  4258ac:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4258b0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2966
  4258b4:	b5fbbf80 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2967
  4258b8:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4258bc:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4258c0:	aa1a03e3 	mov	x3, x26
  4258c4:	f9446801 	ldr	x1, [x0, #2256]
  4258c8:	91346042 	add	x2, x2, #0xd18
  4258cc:	aa1503e0 	mov	x0, x21
  4258d0:	94053bd8 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4258d4:	f94032a0 	ldr	x0, [x21, #96]
  4258d8:	17ffddf2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3149
  4258dc:	94026c95 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3150
  4258e0:	b5000d60 	cbnz	x0, 425a8c <_PyEval_EvalFrameDefault+0x8b7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3153
  4258e4:	f94032a0 	ldr	x0, [x21, #96]
  4258e8:	b4000ca0 	cbz	x0, 425a7c <_PyEval_EvalFrameDefault+0x8b6c>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4258ec:	aa1c03f6 	mov	x22, x28
  4258f0:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4258f4:	17ffddec 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2979
  4258f8:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4258fc:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425900:	aa1a03e3 	mov	x3, x26
  425904:	f9446801 	ldr	x1, [x0, #2256]
  425908:	91346042 	add	x2, x2, #0xd18
  42590c:	aa1503e0 	mov	x0, x21
  425910:	94053bc8 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425914:	f94032a0 	ldr	x0, [x21, #96]
  425918:	17ffdde2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  42591c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425920:	aa1c03f6 	mov	x22, x28
  425924:	91012297 	add	x23, x20, #0x48
  425928:	17ffddde 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_EnsureFuncTstateNotNULL():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:100
  42592c:	f0001480 	adrp	x0, 6b8000 <builtin___import____doc__+0x200>
  425930:	91060000 	add	x0, x0, #0x180
  425934:	9103a000 	add	x0, x0, #0xe8
  425938:	940547d6 	bl	577890 <_Py_FatalError_TstateNULL>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  42593c:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425940:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  425944:	d1000400 	sub	x0, x0, #0x1
  425948:	f9000340 	str	x0, [x26]
  42594c:	b40001e0 	cbz	x0, 425988 <_PyEval_EvalFrameDefault+0x8a78>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425950:	f94032a0 	ldr	x0, [x21, #96]
  425954:	17ffddd3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425958:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2881
  42595c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425960:	91012297 	add	x23, x20, #0x48
  425964:	17ffddcf 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425968:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2894
  42596c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425970:	91012297 	add	x23, x20, #0x48
  425974:	17ffddcb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425978:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2905
  42597c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425980:	91012297 	add	x23, x20, #0x48
  425984:	17ffddc7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  425988:	f9400741 	ldr	x1, [x26, #8]
  42598c:	aa1a03e0 	mov	x0, x26
  425990:	f9401821 	ldr	x1, [x1, #48]
  425994:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425998:	f94032a0 	ldr	x0, [x21, #96]
  42599c:	17ffddc1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4259a0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4259a4:	aa1c03f6 	mov	x22, x28
  4259a8:	91012297 	add	x23, x20, #0x48
  4259ac:	17ffddbd 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3021
  4259b0:	f0001b96 	adrp	x22, 798000 <_PyExc_AssertionError+0x98>
  4259b4:	aa1503e0 	mov	x0, x21
  4259b8:	f944fec1 	ldr	x1, [x22, #2552]
  4259bc:	9405ba89 	bl	5943e0 <_PyErr_ExceptionMatches>
  4259c0:	34000800 	cbz	w0, 425ac0 <_PyEval_EvalFrameDefault+0x8bb0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3024
  4259c4:	aa1503e0 	mov	x0, x21
  4259c8:	9405bb1e 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3027
  4259cc:	f9400a80 	ldr	x0, [x20, #16]
  4259d0:	aa1a03e1 	mov	x1, x26
  4259d4:	9400e7e7 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3028
  4259d8:	b5fc2420 	cbnz	x0, 41de5c <_PyEval_EvalFrameDefault+0xf4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3029
  4259dc:	f944fec1 	ldr	x1, [x22, #2552]
  4259e0:	aa1503e0 	mov	x0, x21
  4259e4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4259e8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3029
  4259ec:	9405ba7d 	bl	5943e0 <_PyErr_ExceptionMatches>
  4259f0:	35000560 	cbnz	w0, 425a9c <_PyEval_EvalFrameDefault+0x8b8c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4259f4:	f94032a0 	ldr	x0, [x21, #96]
  4259f8:	17ffddaa 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  4259fc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3139
  425a00:	f9401283 	ldr	x3, [x20, #32]
  425a04:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a08:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  425a0c:	b5fbb4c0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  425a10:	294a0861 	ldp	w1, w2, [x3, #80]
  425a14:	f9403063 	ldr	x3, [x3, #96]
  425a18:	aa1503e0 	mov	x0, x21
  425a1c:	2a1903e4 	mov	w4, w25
  425a20:	94054498 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425a24:	f94032a0 	ldr	x0, [x21, #96]
  425a28:	17ffdd9e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425a2c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a30:	aa1c03f6 	mov	x22, x28
  425a34:	91012297 	add	x23, x20, #0x48
  425a38:	17ffdd9a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2919
  425a3c:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425a40:	aa1503e0 	mov	x0, x21
  425a44:	aa1c03f6 	mov	x22, x28
  425a48:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a4c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2919
  425a50:	9405ba64 	bl	5943e0 <_PyErr_ExceptionMatches>
  425a54:	350003e0 	cbnz	w0, 425ad0 <_PyEval_EvalFrameDefault+0x8bc0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425a58:	f94032a0 	ldr	x0, [x21, #96]
  425a5c:	17ffdd91 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3160
  425a60:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425a64:	aa1503e0 	mov	x0, x21
  425a68:	f944fc21 	ldr	x1, [x1, #2552]
  425a6c:	9405ba5d 	bl	5943e0 <_PyErr_ExceptionMatches>
  425a70:	340005a0 	cbz	w0, 425b24 <_PyEval_EvalFrameDefault+0x8c14>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3163
  425a74:	aa1503e0 	mov	x0, x21
  425a78:	9405baf2 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3167
  425a7c:	8b160e96 	add	x22, x20, x22, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3168
  425a80:	f94026c0 	ldr	x0, [x22, #72]
  425a84:	f9400800 	ldr	x0, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3169
  425a88:	b4000360 	cbz	x0, 425af4 <_PyEval_EvalFrameDefault+0x8be4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425a8c:	f9400001 	ldr	x1, [x0]
  425a90:	91000421 	add	x1, x1, #0x1
  425a94:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  425a98:	17ffdfee 	b	41da50 <_PyEval_EvalFrameDefault+0xb40>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3030
  425a9c:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  425aa0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425aa4:	aa1a03e3 	mov	x3, x26
  425aa8:	f9446801 	ldr	x1, [x0, #2256]
  425aac:	91346042 	add	x2, x2, #0xd18
  425ab0:	aa1503e0 	mov	x0, x21
  425ab4:	94053b5f 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ab8:	f94032a0 	ldr	x0, [x21, #96]
  425abc:	17ffdd79 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425ac0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425ac4:	aa1c03f6 	mov	x22, x28
  425ac8:	91012297 	add	x23, x20, #0x48
  425acc:	17ffdd75 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2920
  425ad0:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  425ad4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425ad8:	aa1a03e3 	mov	x3, x26
  425adc:	f9446801 	ldr	x1, [x0, #2256]
  425ae0:	91346042 	add	x2, x2, #0xd18
  425ae4:	aa1503e0 	mov	x0, x21
  425ae8:	94053b52 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425aec:	f94032a0 	ldr	x0, [x21, #96]
  425af0:	17ffdd6c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  425af4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3170
  425af8:	f9401283 	ldr	x3, [x20, #32]
  425afc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b00:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7801
  425b04:	b5fbad00 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  425b08:	294a0861 	ldp	w1, w2, [x3, #80]
  425b0c:	f9403063 	ldr	x3, [x3, #96]
  425b10:	aa1503e0 	mov	x0, x21
  425b14:	2a1903e4 	mov	w4, w25
  425b18:	9405445a 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b1c:	f94032a0 	ldr	x0, [x21, #96]
  425b20:	17ffdd60 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425b24:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b28:	aa1c03f6 	mov	x22, x28
  425b2c:	91012297 	add	x23, x20, #0x48
  425b30:	17ffdd5c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3416
  425b34:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425b38:	aa1503e0 	mov	x0, x21
  425b3c:	f9462821 	ldr	x1, [x1, #3152]
  425b40:	9405ba28 	bl	5943e0 <_PyErr_ExceptionMatches>
  425b44:	35000e00 	cbnz	w0, 425d04 <_PyEval_EvalFrameDefault+0x8df4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425b48:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b4c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425b50:	d1000400 	sub	x0, x0, #0x1
  425b54:	f9000340 	str	x0, [x26]
  425b58:	b4000840 	cbz	x0, 425c60 <_PyEval_EvalFrameDefault+0x8d50>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b5c:	f94032a0 	ldr	x0, [x21, #96]
  425b60:	17ffdd50 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425b64:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b68:	aa1c03f6 	mov	x22, x28
  425b6c:	91012297 	add	x23, x20, #0x48
  425b70:	17ffdd4c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3393
  425b74:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425b78:	d0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  425b7c:	aa1503e0 	mov	x0, x21
  425b80:	f943a021 	ldr	x1, [x1, #1856]
  425b84:	9136e042 	add	x2, x2, #0xdb8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3395
  425b88:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b8c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3393
  425b90:	9405be84 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b94:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3395
  425b98:	17ffdd42 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3337
  425b9c:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425ba0:	d0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  425ba4:	aa1503e0 	mov	x0, x21
  425ba8:	f943a021 	ldr	x1, [x1, #1856]
  425bac:	91362042 	add	x2, x2, #0xd88
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3339
  425bb0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bb4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3337
  425bb8:	9405bd56 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425bbc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3339
  425bc0:	17ffdd38 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425bc4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bc8:	aa1c03f6 	mov	x22, x28
  425bcc:	91012297 	add	x23, x20, #0x48
  425bd0:	17ffdd34 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425bd4:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bd8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425bdc:	d1000400 	sub	x0, x0, #0x1
  425be0:	f9000340 	str	x0, [x26]
  425be4:	b40007c0 	cbz	x0, 425cdc <_PyEval_EvalFrameDefault+0x8dcc>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425be8:	f94032a0 	ldr	x0, [x21, #96]
  425bec:	17ffdd2d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3366
  425bf0:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425bf4:	aa1503e0 	mov	x0, x21
  425bf8:	f944fc21 	ldr	x1, [x1, #2552]
  425bfc:	9405b9f9 	bl	5943e0 <_PyErr_ExceptionMatches>
  425c00:	340009c0 	cbz	w0, 425d38 <_PyEval_EvalFrameDefault+0x8e28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3369
  425c04:	aa1503e0 	mov	x0, x21
  425c08:	9405ba8e 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3370
  425c0c:	940264bd 	bl	4bef00 <PyDict_New>
  425c10:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3371
  425c14:	b40008a0 	cbz	x0, 425d28 <_PyEval_EvalFrameDefault+0x8e18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3374
  425c18:	9110c2c1 	add	x1, x22, #0x430
  425c1c:	aa0003e2 	mov	x2, x0
  425c20:	f9400e80 	ldr	x0, [x20, #24]
  425c24:	9400e847 	bl	45fd40 <PyObject_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3376
  425c28:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3374
  425c2c:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3376
  425c30:	d1000420 	sub	x0, x1, #0x1
  425c34:	f9000340 	str	x0, [x26]
  425c38:	b50000a0 	cbnz	x0, 425c4c <_PyEval_EvalFrameDefault+0x8d3c>
  425c3c:	f9400741 	ldr	x1, [x26, #8]
  425c40:	aa1a03e0 	mov	x0, x26
  425c44:	f9401821 	ldr	x1, [x1, #48]
  425c48:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3377 (discriminator 3)
  425c4c:	34fc5016 	cbz	w22, 41e64c <_PyEval_EvalFrameDefault+0x173c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425c50:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425c54:	aa1c03f6 	mov	x22, x28
  425c58:	91012297 	add	x23, x20, #0x48
  425c5c:	17ffdd11 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425c60:	f9400741 	ldr	x1, [x26, #8]
  425c64:	aa1a03e0 	mov	x0, x26
  425c68:	f9401821 	ldr	x1, [x1, #48]
  425c6c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425c70:	f94032a0 	ldr	x0, [x21, #96]
  425c74:	17ffdd0b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3343
  425c78:	94026bd2 	bl	4c0bc0 <_PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3345
  425c7c:	b5fc4e80 	cbnz	x0, 41e64c <_PyEval_EvalFrameDefault+0x173c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3346
  425c80:	f94032a0 	ldr	x0, [x21, #96]
  425c84:	b5ffe340 	cbnz	x0, 4258ec <_PyEval_EvalFrameDefault+0x89dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3350
  425c88:	9402649e 	bl	4bef00 <PyDict_New>
  425c8c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3351
  425c90:	b4000320 	cbz	x0, 425cf4 <_PyEval_EvalFrameDefault+0x8de4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3354
  425c94:	9110c2c1 	add	x1, x22, #0x430
  425c98:	aa0003e2 	mov	x2, x0
  425c9c:	f9400e80 	ldr	x0, [x20, #24]
  425ca0:	94026cb8 	bl	4c0f80 <PyDict_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3356
  425ca4:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3354
  425ca8:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3356
  425cac:	d1000420 	sub	x0, x1, #0x1
  425cb0:	f9000340 	str	x0, [x26]
  425cb4:	b50000a0 	cbnz	x0, 425cc8 <_PyEval_EvalFrameDefault+0x8db8>
  425cb8:	f9400741 	ldr	x1, [x26, #8]
  425cbc:	aa1a03e0 	mov	x0, x26
  425cc0:	f9401821 	ldr	x1, [x1, #48]
  425cc4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3357 (discriminator 3)
  425cc8:	34fc4c36 	cbz	w22, 41e64c <_PyEval_EvalFrameDefault+0x173c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ccc:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425cd0:	aa1c03f6 	mov	x22, x28
  425cd4:	91012297 	add	x23, x20, #0x48
  425cd8:	17ffdcf2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425cdc:	f9400741 	ldr	x1, [x26, #8]
  425ce0:	aa1a03e0 	mov	x0, x26
  425ce4:	f9401821 	ldr	x1, [x1, #48]
  425ce8:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425cec:	f94032a0 	ldr	x0, [x21, #96]
  425cf0:	17ffdcec 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425cf4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425cf8:	aa1c03f6 	mov	x22, x28
  425cfc:	91012297 	add	x23, x20, #0x48
  425d00:	17ffdce8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3417
  425d04:	f9400743 	ldr	x3, [x26, #8]
  425d08:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425d0c:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425d10:	aa1503e0 	mov	x0, x21
  425d14:	f9462021 	ldr	x1, [x1, #3136]
  425d18:	91378042 	add	x2, x2, #0xde0
  425d1c:	f9400c63 	ldr	x3, [x3, #24]
  425d20:	9405bcfc 	bl	595110 <_PyErr_Format>
  425d24:	17ffff89 	b	425b48 <_PyEval_EvalFrameDefault+0x8c38>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d28:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d2c:	aa1c03f6 	mov	x22, x28
  425d30:	91012297 	add	x23, x20, #0x48
  425d34:	17ffdcdb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d38:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d3c:	aa1c03f6 	mov	x22, x28
  425d40:	91012297 	add	x23, x20, #0x48
  425d44:	17ffdcd7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3433
  425d48:	12800021 	mov	w1, #0xfffffffe            	// #-2
  425d4c:	aa1503e0 	mov	x0, x21
  425d50:	aa1a03e2 	mov	x2, x26
  425d54:	4b190021 	sub	w1, w1, w25
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d58:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3433
  425d5c:	f861dac1 	ldr	x1, [x22, w1, sxtw #3]
  425d60:	94053a3c 	bl	574650 <format_kwargs_error>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3434
  425d64:	f9400340 	ldr	x0, [x26]
  425d68:	d1000400 	sub	x0, x0, #0x1
  425d6c:	f9000340 	str	x0, [x26]
  425d70:	b4001fc0 	cbz	x0, 426168 <_PyEval_EvalFrameDefault+0x9258>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d74:	f94032a0 	ldr	x0, [x21, #96]
  425d78:	17ffdcca 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425d7c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3285
  425d80:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d84:	91012297 	add	x23, x20, #0x48
  425d88:	17ffdcc6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 1)
  425d8c:	aa1b03e0 	mov	x0, x27
  425d90:	94070378 	bl	5e6b70 <PyObject_IS_GC>
  425d94:	34fc2e40 	cbz	w0, 41e35c <_PyEval_EvalFrameDefault+0x144c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 2)
  425d98:	f9400761 	ldr	x1, [x27, #8]
  425d9c:	d0001c00 	adrp	x0, 7a7000 <frozenset_methods+0x190>
  425da0:	91268000 	add	x0, x0, #0x9a0
  425da4:	eb00003f 	cmp	x1, x0
  425da8:	54000360 	b.eq	425e14 <_PyEval_EvalFrameDefault+0x8f04>  // b.none
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  425dac:	b0002320 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  425db0:	9127a000 	add	x0, x0, #0x9e8
  425db4:	f9400000 	ldr	x0, [x0]
_PyObject_GC_TRACK():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:139
  425db8:	f9400802 	ldr	x2, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dbc:	f85f82c0 	ldur	x0, [x22, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:132
  425dc0:	d10042c1 	sub	x1, x22, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:139
  425dc4:	f9417442 	ldr	x2, [x2, #744]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dc8:	92400400 	and	x0, x0, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:140
  425dcc:	f9400443 	ldr	x3, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:141
  425dd0:	f9000061 	str	x1, [x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dd4:	aa030000 	orr	x0, x0, x3
  425dd8:	a93f02c2 	stp	x2, x0, [x22, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:144
  425ddc:	f9000441 	str	x1, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:145
  425de0:	17ffe15f 	b	41e35c <_PyEval_EvalFrameDefault+0x144c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3655
  425de4:	52800304 	mov	w4, #0x18                  	// #24
  425de8:	9ba10881 	umaddl	x1, w4, w1, x2
  425dec:	8b010001 	add	x1, x0, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3656
  425df0:	f9400420 	ldr	x0, [x1, #8]
  425df4:	eb08001f 	cmp	x0, x8
  425df8:	54fbc521 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3657 (discriminator 2)
  425dfc:	f9400820 	ldr	x0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3658 (discriminator 2)
  425e00:	b4fbc4e0 	cbz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3660 (discriminator 2)
  425e04:	f85f039b 	ldur	x27, [x28, #-16]
  425e08:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3661 (discriminator 2)
  425e0c:	f900083b 	str	x27, [x1, #16]
  425e10:	17ffe14a 	b	41e338 <_PyEval_EvalFrameDefault+0x1428>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 3)
  425e14:	f85f0360 	ldur	x0, [x27, #-16]
  425e18:	b4fc2a20 	cbz	x0, 41e35c <_PyEval_EvalFrameDefault+0x144c>
  425e1c:	17ffffe4 	b	425dac <_PyEval_EvalFrameDefault+0x8e9c>
_PyDictValues_AddToInsertionOrder():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:168
  425e20:	385fe020 	ldurb	w0, [x1, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:171
  425e24:	2a2003e2 	mvn	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:172
  425e28:	11000400 	add	w0, w0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:171
  425e2c:	8b22c022 	add	x2, x1, w2, sxtw
  425e30:	381fe043 	sturb	w3, [x2, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:172
  425e34:	381fe020 	sturb	w0, [x1, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:173
  425e38:	17ffe10d 	b	41e26c <_PyEval_EvalFrameDefault+0x135c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3268
  425e3c:	90001b97 	adrp	x23, 795000 <property_methods+0x68>
  425e40:	aa1503e0 	mov	x0, x21
  425e44:	f94622e1 	ldr	x1, [x23, #3136]
  425e48:	9405b966 	bl	5943e0 <_PyErr_ExceptionMatches>
  425e4c:	34000080 	cbz	w0, 425e5c <_PyEval_EvalFrameDefault+0x8f4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3269
  425e50:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3268
  425e54:	f9406c00 	ldr	x0, [x0, #216]
  425e58:	b4000100 	cbz	x0, 425e78 <_PyEval_EvalFrameDefault+0x8f68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425e5c:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425e60:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425e64:	d1000400 	sub	x0, x0, #0x1
  425e68:	f9000340 	str	x0, [x26]
  425e6c:	b4000200 	cbz	x0, 425eac <_PyEval_EvalFrameDefault+0x8f9c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425e70:	f94032a0 	ldr	x0, [x21, #96]
  425e74:	17ffdc8b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3269
  425e78:	aa1a03e0 	mov	x0, x26
  425e7c:	9400e4d1 	bl	45f1c0 <PySequence_Check>
  425e80:	35fffee0 	cbnz	w0, 425e5c <_PyEval_EvalFrameDefault+0x8f4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3271
  425e84:	aa1503e0 	mov	x0, x21
  425e88:	9405b9ee 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3272
  425e8c:	f9400743 	ldr	x3, [x26, #8]
  425e90:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425e94:	f94622e1 	ldr	x1, [x23, #3136]
  425e98:	aa1503e0 	mov	x0, x21
  425e9c:	91356042 	add	x2, x2, #0xd58
  425ea0:	f9400c63 	ldr	x3, [x3, #24]
  425ea4:	9405bc9b 	bl	595110 <_PyErr_Format>
  425ea8:	17ffffed 	b	425e5c <_PyEval_EvalFrameDefault+0x8f4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425eac:	f9400741 	ldr	x1, [x26, #8]
  425eb0:	aa1a03e0 	mov	x0, x26
  425eb4:	f9401821 	ldr	x1, [x1, #48]
  425eb8:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ebc:	f94032a0 	ldr	x0, [x21, #96]
  425ec0:	17ffdc78 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425ec4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3446
  425ec8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425ecc:	91012297 	add	x23, x20, #0x48
  425ed0:	17ffdc74 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ed4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425ed8:	91012297 	add	x23, x20, #0x48
  425edc:	17ffdc71 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3830
  425ee0:	53087e73 	lsr	w19, w19, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3844
  425ee4:	71001c1f 	cmp	w0, #0x7
  425ee8:	540000ec 	b.gt	425f04 <_PyEval_EvalFrameDefault+0x8ff4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3853
  425eec:	11000673 	add	w19, w19, #0x1
  425ef0:	8b33c753 	add	x19, x26, w19, sxtw #1
  425ef4:	17ffe417 	b	41ef50 <_PyEval_EvalFrameDefault+0x2040>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3837 (discriminator 1)
  425ef8:	aa1b03e0 	mov	x0, x27
  425efc:	94044cb9 	bl	5391e0 <_PyUnicode_ExactDealloc>
  425f00:	17ffe40c 	b	41ef30 <_PyEval_EvalFrameDefault+0x2020>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3848
  425f04:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3847
  425f08:	52800021 	mov	w1, #0x1                   	// #1
  425f0c:	4b130021 	sub	w1, w1, w19
  425f10:	8b21c753 	add	x19, x26, w1, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3848
  425f14:	91019000 	add	x0, x0, #0x64
  425f18:	b9400000 	ldr	w0, [x0]
  425f1c:	34fc81a0 	cbz	w0, 41ef50 <_PyEval_EvalFrameDefault+0x2040>
  425f20:	17ffe5cd 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3836 (discriminator 1)
  425f24:	aa0203e0 	mov	x0, x2
  425f28:	94044cae 	bl	5391e0 <_PyUnicode_ExactDealloc>
  425f2c:	17ffe3fd 	b	41ef20 <_PyEval_EvalFrameDefault+0x2010>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425f30:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425f34:	aa1c03f6 	mov	x22, x28
  425f38:	91012297 	add	x23, x20, #0x48
  425f3c:	17ffdc59 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425f40:	f9400320 	ldr	x0, [x25]
  425f44:	d1000400 	sub	x0, x0, #0x1
  425f48:	f9000320 	str	x0, [x25]
  425f4c:	b4ffbf40 	cbz	x0, 425734 <_PyEval_EvalFrameDefault+0x8824>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425f50:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425f54:	91012297 	add	x23, x20, #0x48
  425f58:	17ffdc52 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f5c:	f9400340 	ldr	x0, [x26]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f60:	aa1a03f8 	mov	x24, x26
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f64:	91000400 	add	x0, x0, #0x1
  425f68:	f9000340 	str	x0, [x26]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:619
  425f6c:	17ffe553 	b	41f4b8 <_PyEval_EvalFrameDefault+0x25a8>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  425f70:	f9400740 	ldr	x0, [x26, #8]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6684
  425f74:	f9462421 	ldr	x1, [x1, #3144]
PyObject_TypeCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:263
  425f78:	eb00003f 	cmp	x1, x0
  425f7c:	54000240 	b.eq	425fc4 <_PyEval_EvalFrameDefault+0x90b4>  // b.none
  425f80:	94031964 	bl	4ec510 <PyType_IsSubtype>
  425f84:	35000200 	cbnz	w0, 425fc4 <_PyEval_EvalFrameDefault+0x90b4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 6)
  425f88:	f9418b60 	ldr	x0, [x27, #784]
  425f8c:	91000800 	add	x0, x0, #0x2
  425f90:	f9018b60 	str	x0, [x27, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896 (discriminator 6)
  425f94:	f9400320 	ldr	x0, [x25]
  425f98:	d1000400 	sub	x0, x0, #0x1
  425f9c:	f9000320 	str	x0, [x25]
  425fa0:	b5ffb820 	cbnz	x0, 4256a4 <_PyEval_EvalFrameDefault+0x8794>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6653
  425fa4:	90001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  425fa8:	910c4016 	add	x22, x0, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6652
  425fac:	aa1603f8 	mov	x24, x22
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425fb0:	f9400722 	ldr	x2, [x25, #8]
  425fb4:	aa1903e0 	mov	x0, x25
  425fb8:	f9401842 	ldr	x2, [x2, #48]
  425fbc:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3901
  425fc0:	17ffe547 	b	41f4dc <_PyEval_EvalFrameDefault+0x25cc>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6685
  425fc4:	d00011a2 	adrp	x2, 65b000 <_IO_stdin_used+0x5b40>
  425fc8:	f0001181 	adrp	x1, 658000 <_IO_stdin_used+0x2b40>
  425fcc:	aa1903e3 	mov	x3, x25
  425fd0:	911a4042 	add	x2, x2, #0x690
  425fd4:	91340021 	add	x1, x1, #0xd00
  425fd8:	aa1a03e0 	mov	x0, x26
  425fdc:	94015a75 	bl	47c9b0 <PyObject_CallMethod>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6687
  425fe0:	b4000a60 	cbz	x0, 42612c <_PyEval_EvalFrameDefault+0x921c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6693
  425fe4:	a941d818 	ldp	x24, x22, [x0, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425fe8:	f9400304 	ldr	x4, [x24]
  425fec:	91000484 	add	x4, x4, #0x1
  425ff0:	f9000304 	str	x4, [x24]
  425ff4:	f94002c4 	ldr	x4, [x22]
  425ff8:	91000484 	add	x4, x4, #0x1
  425ffc:	f90002c4 	str	x4, [x22]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6694
  426000:	f9400004 	ldr	x4, [x0]
  426004:	d1000484 	sub	x4, x4, #0x1
  426008:	f9000004 	str	x4, [x0]
  42600c:	b5000864 	cbnz	x4, 426118 <_PyEval_EvalFrameDefault+0x9208>
  426010:	f9400402 	ldr	x2, [x0, #8]
  426014:	f9401842 	ldr	x2, [x2, #48]
  426018:	d63f0040 	blr	x2
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  42601c:	f9400320 	ldr	x0, [x25]
  426020:	d1000400 	sub	x0, x0, #0x1
  426024:	f9000320 	str	x0, [x25]
  426028:	b5fca5a0 	cbnz	x0, 41f4dc <_PyEval_EvalFrameDefault+0x25cc>
  42602c:	17ffffe1 	b	425fb0 <_PyEval_EvalFrameDefault+0x90a0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426030:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426034:	aa1c03f6 	mov	x22, x28
  426038:	91012297 	add	x23, x20, #0x48
  42603c:	17ffdc19 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426040:	90001302 	adrp	x2, 686000 <__func__.0+0x188>
  426044:	9e670380 	fmov	d0, x28
  426048:	d1002021 	sub	x1, x1, #0x8
  42604c:	53017f23 	lsr	w3, w25, #1
  426050:	3dc00042 	ldr	q2, [x2]
  426054:	d1002382 	sub	x2, x28, #0x8
  426058:	8b010081 	add	x1, x4, x1
  42605c:	4e181c40 	mov	v0.d[1], x2
  426060:	cb235022 	sub	x2, x1, w3, uxtw #4
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426064:	3cdf04e3 	ldr	q3, [x7], #-16
  426068:	4ea01c01 	mov	v1.16b, v0.16b
  42606c:	4ee28400 	add	v0.2d, v0.2d, v2.2d
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  426070:	3c9f0423 	str	q3, [x1], #-16
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  426074:	eb02003f 	cmp	x1, x2
  426078:	54ffff61 	b.ne	426064 <_PyEval_EvalFrameDefault+0x9154>  // b.any
  42607c:	121f7b22 	and	w2, w25, #0xfffffffe
  426080:	927f7b21 	and	x1, x25, #0xfffffffe
  426084:	cb010f81 	sub	x1, x28, x1, lsl #3
  426088:	4b020000 	sub	w0, w0, w2
  42608c:	360059f9 	tbz	w25, #0, 426bc8 <_PyEval_EvalFrameDefault+0x9cb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426090:	f85f8022 	ldur	x2, [x1, #-8]
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  426094:	8b20cc80 	add	x0, x4, w0, sxtw #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426098:	d100203c 	sub	x28, x1, #0x8
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  42609c:	f9000c02 	str	x2, [x0, #24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  4260a0:	17ffe014 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4260a4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4260a8:	aa1c03f6 	mov	x22, x28
  4260ac:	91012297 	add	x23, x20, #0x48
  4260b0:	17ffdbfc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4260b4:	f90043e2 	str	x2, [sp, #128]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3790 (discriminator 1)
  4260b8:	9402cb36 	bl	4d8d90 <PyObject_Free>
  4260bc:	f94043e2 	ldr	x2, [sp, #128]
  4260c0:	17ffe365 	b	41ee54 <_PyEval_EvalFrameDefault+0x1f44>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3804
  4260c4:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3803
  4260c8:	52800022 	mov	w2, #0x1                   	// #1
  4260cc:	4b000040 	sub	w0, w2, w0
  4260d0:	8b20c6d3 	add	x19, x22, w0, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3804
  4260d4:	91019021 	add	x1, x1, #0x64
  4260d8:	b9400020 	ldr	w0, [x1]
  4260dc:	34fc6da0 	cbz	w0, 41ee90 <_PyEval_EvalFrameDefault+0x1f80>
  4260e0:	17ffe55d 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3791 (discriminator 1)
  4260e4:	aa0203e0 	mov	x0, x2
  4260e8:	9402cb2a 	bl	4d8d90 <PyObject_Free>
  4260ec:	17ffe35e 	b	41ee64 <_PyEval_EvalFrameDefault+0x1f54>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4260f0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4260f4:	aa1c03f6 	mov	x22, x28
  4260f8:	91012297 	add	x23, x20, #0x48
  4260fc:	17ffdbe9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3248
  426100:	91002381 	add	x1, x28, #0x8
  426104:	17ffdfd6 	b	41e05c <_PyEval_EvalFrameDefault+0x114c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426108:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42610c:	aa1c03f6 	mov	x22, x28
  426110:	91012297 	add	x23, x20, #0x48
  426114:	17ffdbe3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  426118:	f9400320 	ldr	x0, [x25]
  42611c:	d1000400 	sub	x0, x0, #0x1
  426120:	f9000320 	str	x0, [x25]
  426124:	b4fff460 	cbz	x0, 425fb0 <_PyEval_EvalFrameDefault+0x90a0>
  426128:	17ffe4ed 	b	41f4dc <_PyEval_EvalFrameDefault+0x25cc>
  42612c:	f9400320 	ldr	x0, [x25]
  426130:	d1000400 	sub	x0, x0, #0x1
  426134:	f9000320 	str	x0, [x25]
  426138:	b4ffafe0 	cbz	x0, 425734 <_PyEval_EvalFrameDefault+0x8824>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42613c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426140:	91012297 	add	x23, x20, #0x48
  426144:	17ffdbd7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3548
  426148:	52800309 	mov	w9, #0x18                  	// #24
  42614c:	9ba21122 	umaddl	x2, w9, w2, x4
  426150:	8b020021 	add	x1, x1, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3549
  426154:	f9400422 	ldr	x2, [x1, #8]
  426158:	eb0a005f 	cmp	x2, x10
  42615c:	54fbaa01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3550 (discriminator 2)
  426160:	f9400821 	ldr	x1, [x1, #16]
  426164:	17ffe2e0 	b	41ece4 <_PyEval_EvalFrameDefault+0x1dd4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3434
  426168:	f9400741 	ldr	x1, [x26, #8]
  42616c:	aa1a03e0 	mov	x0, x26
  426170:	f9401821 	ldr	x1, [x1, #48]
  426174:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426178:	f94032a0 	ldr	x0, [x21, #96]
  42617c:	17ffdbc9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426180:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426184:	91012297 	add	x23, x20, #0x48
  426188:	17ffdbc6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42618c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426190:	91012297 	add	x23, x20, #0x48
  426194:	17ffdbc3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426198:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42619c:	aa1c03f6 	mov	x22, x28
  4261a0:	91012297 	add	x23, x20, #0x48
  4261a4:	17ffdbbf 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261a8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261ac:	aa1c03f6 	mov	x22, x28
  4261b0:	91012297 	add	x23, x20, #0x48
  4261b4:	17ffdbbb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261b8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2040
  4261bc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261c0:	91012297 	add	x23, x20, #0x48
  4261c4:	17ffdbb7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261c8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2100
  4261cc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261d0:	91012297 	add	x23, x20, #0x48
  4261d4:	17ffdbb3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2099 (discriminator 1)
  4261d8:	aa1a03e0 	mov	x0, x26
  4261dc:	9401e119 	bl	49e640 <_PyFloat_ExactDealloc>
  4261e0:	17fff134 	b	4226b0 <_PyEval_EvalFrameDefault+0x57a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 1)
  4261e4:	aa1b03e0 	mov	x0, x27
  4261e8:	9401e116 	bl	49e640 <_PyFloat_ExactDealloc>
  4261ec:	17fff12d 	b	4226a0 <_PyEval_EvalFrameDefault+0x5790>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2043 (discriminator 1)
  4261f0:	aa1603e0 	mov	x0, x22
  4261f4:	94044bfb 	bl	5391e0 <_PyUnicode_ExactDealloc>
  4261f8:	17fff0e3 	b	422584 <_PyEval_EvalFrameDefault+0x5674>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 1)
  4261fc:	aa1a03e0 	mov	x0, x26
  426200:	94044bf8 	bl	5391e0 <_PyUnicode_ExactDealloc>
  426204:	17fff0dc 	b	422574 <_PyEval_EvalFrameDefault+0x5664>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426208:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2076
  42620c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426210:	91012297 	add	x23, x20, #0x48
  426214:	17ffdba3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2078 (discriminator 1)
  426218:	aa1a03e0 	mov	x0, x26
  42621c:	94044bf1 	bl	5391e0 <_PyUnicode_ExactDealloc>
  426220:	17fff100 	b	422620 <_PyEval_EvalFrameDefault+0x5710>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426224:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426228:	91012297 	add	x23, x20, #0x48
  42622c:	17ffdb9d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  426230:	aa1c03f6 	mov	x22, x28
  426234:	d2800001 	mov	x1, #0x0                   	// #0
  426238:	d2800002 	mov	x2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2412
  42623c:	aa1503e0 	mov	x0, x21
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  426240:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2412
  426244:	940541a3 	bl	5768d0 <do_raise>
  426248:	35fb7500 	cbnz	w0, 41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42624c:	f94032a0 	ldr	x0, [x21, #96]
  426250:	17ffdb94 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2406
  426254:	f85f8382 	ldur	x2, [x28, #-8]
  426258:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2409
  42625c:	f85f8381 	ldur	x1, [x28, #-8]
  426260:	d1002396 	sub	x22, x28, #0x8
  426264:	17fffff6 	b	42623c <_PyEval_EvalFrameDefault+0x932c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  426268:	d2800002 	mov	x2, #0x0                   	// #0
  42626c:	17fffffc 	b	42625c <_PyEval_EvalFrameDefault+0x934c>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426270:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4033
  426274:	8b39c678 	add	x24, x19, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426278:	d1000400 	sub	x0, x0, #0x1
  42627c:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4046 (discriminator 9)
  426280:	79400300 	ldrh	w0, [x24]
  426284:	3943a3e2 	ldrb	w2, [sp, #232]
  426288:	53087c19 	lsr	w25, w0, #8
  42628c:	910442e1 	add	x1, x23, #0x110
  426290:	2a020000 	orr	w0, w0, w2
  426294:	92401c03 	and	x3, x0, #0xff
  426298:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42629c:	d61f0020 	br	x1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4262a0:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4025
  4262a4:	aa1303f8 	mov	x24, x19
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4262a8:	d1000400 	sub	x0, x0, #0x1
  4262ac:	f90002c0 	str	x0, [x22]
  4262b0:	17fffff4 	b	426280 <_PyEval_EvalFrameDefault+0x9370>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2434
  4262b4:	f9401a93 	ldr	x19, [x20, #48]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6435
  4262b8:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6432
  4262bc:	b90022a1 	str	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2434
  4262c0:	f9007bf3 	str	x19, [sp, #240]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6435
  4262c4:	9405ca0b 	bl	598af0 <_PyFrame_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  4262c8:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  4262cc:	aa1403e1 	mov	x1, x20
  4262d0:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2437
  4262d4:	aa1303f4 	mov	x20, x19
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  4262d8:	11000442 	add	w2, w2, #0x1
  4262dc:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  4262e0:	94066d80 	bl	5c18e0 <_PyThreadState_PopFrame>
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:89
  4262e4:	b9404266 	ldr	w6, [x19, #64]
  4262e8:	8b26ce60 	add	x0, x19, w6, sxtw #3
  4262ec:	f9002416 	str	x22, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:90
  4262f0:	110004c6 	add	w6, w6, #0x1
  4262f4:	b9004266 	str	w6, [x19, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2437
  4262f8:	17ffdb26 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
trace_function_exit():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1600
  4262fc:	f94026a0 	ldr	x0, [x21, #72]
  426300:	b4000100 	cbz	x0, 426320 <_PyEval_EvalFrameDefault+0x9410>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1601
  426304:	f9402ea1 	ldr	x1, [x21, #88]
  426308:	aa1603e5 	mov	x5, x22
  42630c:	52800064 	mov	w4, #0x3                   	// #3
  426310:	aa1403e3 	mov	x3, x20
  426314:	aa1503e2 	mov	x2, x21
  426318:	940544d2 	bl	577660 <call_trace_protected>
  42631c:	35000140 	cbnz	w0, 426344 <_PyEval_EvalFrameDefault+0x9434>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1606
  426320:	f94022a0 	ldr	x0, [x21, #64]
  426324:	b4fdec60 	cbz	x0, 4220b0 <_PyEval_EvalFrameDefault+0x51a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1607
  426328:	f9402aa1 	ldr	x1, [x21, #80]
  42632c:	aa1603e5 	mov	x5, x22
  426330:	52800064 	mov	w4, #0x3                   	// #3
  426334:	aa1403e3 	mov	x3, x20
  426338:	aa1503e2 	mov	x2, x21
  42633c:	940544c9 	bl	577660 <call_trace_protected>
  426340:	34fdeb80 	cbz	w0, 4220b0 <_PyEval_EvalFrameDefault+0x51a0>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  426344:	f94002c0 	ldr	x0, [x22]
  426348:	d1000400 	sub	x0, x0, #0x1
  42634c:	f90002c0 	str	x0, [x22]
  426350:	b5fb7aa0 	cbnz	x0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
  426354:	f94006c1 	ldr	x1, [x22, #8]
  426358:	aa1603e0 	mov	x0, x22
  42635c:	f9401821 	ldr	x1, [x1, #48]
  426360:	d63f0020 	blr	x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  426364:	b94022a1 	ldr	w1, [x21, #32]
  426368:	11000420 	add	w0, w1, #0x1
  42636c:	17ffdbd0 	b	41d2ac <_PyEval_EvalFrameDefault+0x39c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2594
  426370:	f94026a0 	ldr	x0, [x21, #72]
  426374:	b40000c0 	cbz	x0, 42638c <_PyEval_EvalFrameDefault+0x947c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2595
  426378:	d0001ba1 	adrp	x1, 79c000 <ImportError_members+0x60>
  42637c:	aa1503e0 	mov	x0, x21
  426380:	f9441021 	ldr	x1, [x1, #2080]
  426384:	9405b817 	bl	5943e0 <_PyErr_ExceptionMatches>
  426388:	35000580 	cbnz	w0, 426438 <_PyEval_EvalFrameDefault+0x9528>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2597
  42638c:	910303e0 	add	x0, sp, #0xc0
  426390:	9401c6f4 	bl	497f60 <_PyGen_FetchStopIterationValue>
  426394:	350003c0 	cbnz	w0, 42640c <_PyEval_EvalFrameDefault+0x94fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  426398:	f9400300 	ldr	x0, [x24]
  42639c:	d1000400 	sub	x0, x0, #0x1
  4263a0:	f9000300 	str	x0, [x24]
  4263a4:	b50000a0 	cbnz	x0, 4263b8 <_PyEval_EvalFrameDefault+0x94a8>
  4263a8:	f9400701 	ldr	x1, [x24, #8]
  4263ac:	aa1803e0 	mov	x0, x24
  4263b0:	f9401821 	ldr	x1, [x1, #48]
  4263b4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2615
  4263b8:	f9400340 	ldr	x0, [x26]
  4263bc:	d1000400 	sub	x0, x0, #0x1
  4263c0:	f9000340 	str	x0, [x26]
  4263c4:	b50000a0 	cbnz	x0, 4263d8 <_PyEval_EvalFrameDefault+0x94c8>
  4263c8:	f9400741 	ldr	x1, [x26, #8]
  4263cc:	f94043e0 	ldr	x0, [sp, #128]
  4263d0:	f9401821 	ldr	x1, [x1, #48]
  4263d4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2616 (discriminator 3)
  4263d8:	f94063e2 	ldr	x2, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2617 (discriminator 3)
  4263dc:	937f7f27 	sbfiz	x7, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2618 (discriminator 3)
  4263e0:	78676a60 	ldrh	w0, [x19, x7]
  4263e4:	53087c19 	lsr	w25, w0, #8
  4263e8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2580 (discriminator 3)
  4263ec:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2617 (discriminator 3)
  4263f0:	8b070278 	add	x24, x19, x7
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2616 (discriminator 3)
  4263f4:	f81f82c2 	stur	x2, [x22, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2618 (discriminator 3)
  4263f8:	3943a3e2 	ldrb	w2, [sp, #232]
  4263fc:	2a020000 	orr	w0, w0, w2
  426400:	92401c03 	and	x3, x0, #0xff
  426404:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  426408:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  42640c:	f9400360 	ldr	x0, [x27]
  426410:	d1000400 	sub	x0, x0, #0x1
  426414:	f9000360 	str	x0, [x27]
  426418:	b50000a0 	cbnz	x0, 42642c <_PyEval_EvalFrameDefault+0x951c>
  42641c:	f9400761 	ldr	x1, [x27, #8]
  426420:	aa1b03e0 	mov	x0, x27
  426424:	f9401821 	ldr	x1, [x1, #48]
  426428:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42642c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426430:	91012297 	add	x23, x20, #0x48
  426434:	17ffdb1b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2596
  426438:	f94026a0 	ldr	x0, [x21, #72]
  42643c:	f9402ea1 	ldr	x1, [x21, #88]
  426440:	aa1403e3 	mov	x3, x20
  426444:	aa1503e2 	mov	x2, x21
  426448:	94053976 	bl	574a20 <call_exc_trace>
  42644c:	17ffffd0 	b	42638c <_PyEval_EvalFrameDefault+0x947c>
trace_function_exit():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1600
  426450:	f94026a0 	ldr	x0, [x21, #72]
  426454:	b4000100 	cbz	x0, 426474 <_PyEval_EvalFrameDefault+0x9564>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1601
  426458:	f9402ea1 	ldr	x1, [x21, #88]
  42645c:	aa1603e5 	mov	x5, x22
  426460:	52800064 	mov	w4, #0x3                   	// #3
  426464:	aa1403e3 	mov	x3, x20
  426468:	aa1503e2 	mov	x2, x21
  42646c:	9405447d 	bl	577660 <call_trace_protected>
  426470:	35fff6a0 	cbnz	w0, 426344 <_PyEval_EvalFrameDefault+0x9434>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1606
  426474:	f94022a0 	ldr	x0, [x21, #64]
  426478:	b4000100 	cbz	x0, 426498 <_PyEval_EvalFrameDefault+0x9588>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1607
  42647c:	f9402aa1 	ldr	x1, [x21, #80]
  426480:	aa1603e5 	mov	x5, x22
  426484:	52800064 	mov	w4, #0x3                   	// #3
  426488:	aa1403e3 	mov	x3, x20
  42648c:	aa1503e2 	mov	x2, x21
  426490:	94054474 	bl	577660 <call_trace_protected>
  426494:	35fff580 	cbnz	w0, 426344 <_PyEval_EvalFrameDefault+0x9434>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2648
  426498:	3943a3e1 	ldrb	w1, [sp, #232]
  42649c:	17ffef36 	b	422174 <_PyEval_EvalFrameDefault+0x5264>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264a0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264a4:	aa1c03f6 	mov	x22, x28
  4264a8:	91012297 	add	x23, x20, #0x48
  4264ac:	17ffdafd 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264b0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264b4:	aa1c03f6 	mov	x22, x28
  4264b8:	91012297 	add	x23, x20, #0x48
  4264bc:	17ffdaf9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264c0:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  4264c4:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4264c8:	f9400c03 	ldr	x3, [x0, #24]
  4264cc:	aa1503e0 	mov	x0, x21
  4264d0:	912b6042 	add	x2, x2, #0xad8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2478
  4264d4:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264d8:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264dc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264e0:	9405bb0c 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  4264e4:	f94002c0 	ldr	x0, [x22]
  4264e8:	d1000400 	sub	x0, x0, #0x1
  4264ec:	f90002c0 	str	x0, [x22]
  4264f0:	b4000980 	cbz	x0, 426620 <_PyEval_EvalFrameDefault+0x9710>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264f4:	f94032a0 	ldr	x0, [x21, #96]
  4264f8:	aa1c03f6 	mov	x22, x28
  4264fc:	17ffdae9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426500:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426504:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2461
  426508:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42650c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2462
  426510:	17ffdae4 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426514:	f9400740 	ldr	x0, [x26, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426518:	aa1c03f6 	mov	x22, x28
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  42651c:	f9402801 	ldr	x1, [x0, #80]
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7816
  426520:	f9400c03 	ldr	x3, [x0, #24]
  426524:	b40001c1 	cbz	x1, 42655c <_PyEval_EvalFrameDefault+0x964c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7816 (discriminator 1)
  426528:	f9400021 	ldr	x1, [x1]
  42652c:	b4000181 	cbz	x1, 42655c <_PyEval_EvalFrameDefault+0x964c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  426530:	f9400341 	ldr	x1, [x26]
  426534:	d1000421 	sub	x1, x1, #0x1
  426538:	f9000341 	str	x1, [x26]
  42653c:	b5000081 	cbnz	x1, 42654c <_PyEval_EvalFrameDefault+0x963c>
  426540:	f9401801 	ldr	x1, [x0, #48]
  426544:	aa1a03e0 	mov	x0, x26
  426548:	d63f0020 	blr	x1
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42654c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567
  426550:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426554:	f94032a0 	ldr	x0, [x21, #96]
  426558:	17ffdad2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7817
  42655c:	7100073f 	cmp	w25, #0x1
  426560:	54000580 	b.eq	426610 <_PyEval_EvalFrameDefault+0x9700>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7823
  426564:	71000b3f 	cmp	w25, #0x2
  426568:	54fffe41 	b.ne	426530 <_PyEval_EvalFrameDefault+0x9620>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7824
  42656c:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426570:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  426574:	91306042 	add	x2, x2, #0xc18
  426578:	f9462001 	ldr	x1, [x0, #3136]
  42657c:	aa1503e0 	mov	x0, x21
  426580:	9405bae4 	bl	595110 <_PyErr_Format>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  426584:	f9400340 	ldr	x0, [x26]
  426588:	d1000400 	sub	x0, x0, #0x1
  42658c:	f9000340 	str	x0, [x26]
  426590:	b5fffde0 	cbnz	x0, 42654c <_PyEval_EvalFrameDefault+0x963c>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426594:	f9400740 	ldr	x0, [x26, #8]
  426598:	17ffffea 	b	426540 <_PyEval_EvalFrameDefault+0x9630>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2554
  42659c:	aa1b03e0 	mov	x0, x27
  4265a0:	9401bb24 	bl	495230 <_PyGen_yf>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2555
  4265a4:	b4fe6400 	cbz	x0, 423224 <_PyEval_EvalFrameDefault+0x6314>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2559
  4265a8:	f9400002 	ldr	x2, [x0]
  4265ac:	aa1c03f6 	mov	x22, x28
  4265b0:	d1000442 	sub	x2, x2, #0x1
  4265b4:	f9000002 	str	x2, [x0]
  4265b8:	b5000082 	cbnz	x2, 4265c8 <_PyEval_EvalFrameDefault+0x96b8>
  4265bc:	f9400401 	ldr	x1, [x0, #8]
  4265c0:	f9401821 	ldr	x1, [x1, #48]
  4265c4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2560 (discriminator 3)
  4265c8:	f9400360 	ldr	x0, [x27]
  4265cc:	d1000400 	sub	x0, x0, #0x1
  4265d0:	f9000360 	str	x0, [x27]
  4265d4:	b50000a0 	cbnz	x0, 4265e8 <_PyEval_EvalFrameDefault+0x96d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2560
  4265d8:	f9400761 	ldr	x1, [x27, #8]
  4265dc:	aa1b03e0 	mov	x0, x27
  4265e0:	f9401821 	ldr	x1, [x1, #48]
  4265e4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2561 (discriminator 5)
  4265e8:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4265ec:	f0001b81 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  4265f0:	aa1503e0 	mov	x0, x21
  4265f4:	f9470021 	ldr	x1, [x1, #3584]
  4265f8:	9131e042 	add	x2, x2, #0xc78
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 5)
  4265fc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2561 (discriminator 5)
  426600:	9405bbe8 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567 (discriminator 5)
  426604:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23 (discriminator 5)
  426608:	f94032a0 	ldr	x0, [x21, #96]
  42660c:	17ffdaa5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7818
  426610:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426614:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  426618:	912ee042 	add	x2, x2, #0xbb8
  42661c:	17ffffd7 	b	426578 <_PyEval_EvalFrameDefault+0x9668>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  426620:	f94006c1 	ldr	x1, [x22, #8]
  426624:	aa1603e0 	mov	x0, x22
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426628:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  42662c:	f9401821 	ldr	x1, [x1, #48]
  426630:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426634:	f94032a0 	ldr	x0, [x21, #96]
  426638:	17ffda9a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  42663c:	79400700 	ldrh	w0, [x24, #2]
  426640:	3943a3e3 	ldrb	w3, [sp, #232]
  426644:	53087c19 	lsr	w25, w0, #8
  426648:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42664c:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4049
  426650:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426654:	2a030000 	orr	w0, w0, w3
  426658:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42665c:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426660:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426664:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426668:	d61f0020 	br	x1
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1199
  42666c:	f0001241 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  426670:	912442e0 	add	x0, x23, #0x910
  426674:	91290021 	add	x1, x1, #0xa40
  426678:	94065dbe 	bl	5bdd70 <_Py_FatalErrorFunc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2587 (discriminator 1)
  42667c:	f94043e0 	ldr	x0, [sp, #128]
  426680:	9400ef94 	bl	4624d0 <PyIter_Check>
  426684:	34fe6000 	cbz	w0, 423284 <_PyEval_EvalFrameDefault+0x6374>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2588
  426688:	f9400741 	ldr	x1, [x26, #8]
  42668c:	f94043e0 	ldr	x0, [sp, #128]
  426690:	f9407021 	ldr	x1, [x1, #224]
  426694:	d63f0020 	blr	x1
  426698:	17fff304 	b	4232a8 <_PyEval_EvalFrameDefault+0x6398>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2585
  42669c:	f94043e0 	ldr	x0, [sp, #128]
  4266a0:	aa1803e1 	mov	x1, x24
  4266a4:	910303e2 	add	x2, sp, #0xc0
  4266a8:	9400efba 	bl	462590 <PyIter_Send>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4266ac:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2585
  4266b0:	2a0003fb 	mov	w27, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4266b4:	d1000420 	sub	x0, x1, #0x1
  4266b8:	f9000300 	str	x0, [x24]
  4266bc:	b50000a0 	cbnz	x0, 4266d0 <_PyEval_EvalFrameDefault+0x97c0>
  4266c0:	f9400701 	ldr	x1, [x24, #8]
  4266c4:	aa1803e0 	mov	x0, x24
  4266c8:	f9401821 	ldr	x1, [x1, #48]
  4266cc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2609 (discriminator 3)
  4266d0:	3100077f 	cmn	w27, #0x1
  4266d4:	54ffeac0 	b.eq	42642c <_PyEval_EvalFrameDefault+0x951c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2613
  4266d8:	34ffe71b 	cbz	w27, 4263b8 <_PyEval_EvalFrameDefault+0x94a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4266dc:	f94063e0 	ldr	x0, [sp, #192]
  4266e0:	17fff2fd 	b	4232d4 <_PyEval_EvalFrameDefault+0x63c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5381
  4266e4:	f94002c0 	ldr	x0, [x22]
  4266e8:	d1000400 	sub	x0, x0, #0x1
  4266ec:	f90002c0 	str	x0, [x22]
  4266f0:	b50000a0 	cbnz	x0, 426704 <_PyEval_EvalFrameDefault+0x97f4>
  4266f4:	f94006c1 	ldr	x1, [x22, #8]
  4266f8:	aa1603e0 	mov	x0, x22
  4266fc:	f9401821 	ldr	x1, [x1, #48]
  426700:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5382 (discriminator 3)
  426704:	f85e8381 	ldur	x1, [x28, #-24]
  426708:	aa1503e0 	mov	x0, x21
  42670c:	aa1b03e2 	mov	x2, x27
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 3)
  426710:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5382 (discriminator 3)
  426714:	940537cf 	bl	574650 <format_kwargs_error>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5383 (discriminator 3)
  426718:	f9400360 	ldr	x0, [x27]
  42671c:	d1000400 	sub	x0, x0, #0x1
  426720:	f9000360 	str	x0, [x27]
  426724:	b40003c0 	cbz	x0, 42679c <_PyEval_EvalFrameDefault+0x988c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426728:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  42672c:	f94043f6 	ldr	x22, [sp, #128]
  426730:	17ffda5c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426734:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  426738:	f94043f6 	ldr	x22, [sp, #128]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42673c:	91012297 	add	x23, x20, #0x48
  426740:	17ffda58 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426744:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  426748:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4057
  42674c:	4b1903e5 	neg	w5, w25
  426750:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426754:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  426758:	91019000 	add	x0, x0, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42675c:	f90002c1 	str	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  426760:	b9400000 	ldr	w0, [x0]
  426764:	35fc7780 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4059 (discriminator 2)
  426768:	79400260 	ldrh	w0, [x19]
  42676c:	3943a3e2 	ldrb	w2, [sp, #232]
  426770:	53087c19 	lsr	w25, w0, #8
  426774:	910442e1 	add	x1, x23, #0x110
  426778:	aa1303f8 	mov	x24, x19
  42677c:	2a020000 	orr	w0, w0, w2
  426780:	92401c03 	and	x3, x0, #0xff
  426784:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  426788:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42678c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5410
  426790:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426794:	91012297 	add	x23, x20, #0x48
  426798:	17ffda42 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5383
  42679c:	f9400761 	ldr	x1, [x27, #8]
  4267a0:	aa1b03e0 	mov	x0, x27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  4267a4:	f94043f6 	ldr	x22, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5383
  4267a8:	f9401821 	ldr	x1, [x1, #48]
  4267ac:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4267b0:	f94032a0 	ldr	x0, [x21, #96]
  4267b4:	17ffda3b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4400
  4267b8:	f94032a0 	ldr	x0, [x21, #96]
  4267bc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4267c0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4400
  4267c4:	b5fb4700 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4401
  4267c8:	f9400763 	ldr	x3, [x27, #8]
  4267cc:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4267d0:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  4267d4:	aa1503e0 	mov	x0, x21
  4267d8:	f9462021 	ldr	x1, [x1, #3136]
  4267dc:	913fc042 	add	x2, x2, #0xff0
  4267e0:	f9400c63 	ldr	x3, [x3, #24]
  4267e4:	9405ba4b 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4267e8:	f94032a0 	ldr	x0, [x21, #96]
  4267ec:	17ffda2d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5656
  4267f0:	7100043f 	cmp	w1, #0x1
  4267f4:	54003689 	b.ls	426ec4 <_PyEval_EvalFrameDefault+0x9fb4>  // b.plast
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  4267f8:	3943a3e0 	ldrb	w0, [sp, #232]
  4267fc:	35000200 	cbnz	w0, 42683c <_PyEval_EvalFrameDefault+0x992c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426800:	92401c40 	and	x0, x2, #0xff
  426804:	53087c41 	lsr	w1, w2, #8
  426808:	2a0103f9 	mov	w25, w1
  42680c:	38606a63 	ldrb	w3, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703
  426810:	910442e0 	add	x0, x23, #0x110
  426814:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  426818:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42681c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426820:	aa1c03f6 	mov	x22, x28
  426824:	91012297 	add	x23, x20, #0x48
  426828:	17ffda1e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42682c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426830:	aa1c03f6 	mov	x22, x28
  426834:	91012297 	add	x23, x20, #0x48
  426838:	17ffda1a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  42683c:	91012299 	add	x25, x20, #0x48
trace_function_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1561
  426840:	f94026a0 	ldr	x0, [x21, #72]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426844:	cb190381 	sub	x1, x28, x25
  426848:	9343fc21 	asr	x1, x1, #3
  42684c:	b9004281 	str	w1, [x20, #64]
trace_function_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1561
  426850:	b4000120 	cbz	x0, 426874 <_PyEval_EvalFrameDefault+0x9964>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1575
  426854:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426858:	f9402ea1 	ldr	x1, [x21, #88]
  42685c:	52800004 	mov	w4, #0x0                   	// #0
  426860:	aa1403e3 	mov	x3, x20
  426864:	910c40a5 	add	x5, x5, #0x310
  426868:	aa1503e2 	mov	x2, x21
  42686c:	9405437d 	bl	577660 <call_trace_protected>
  426870:	35003360 	cbnz	w0, 426edc <_PyEval_EvalFrameDefault+0x9fcc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1583
  426874:	f94022a0 	ldr	x0, [x21, #64]
  426878:	b4000120 	cbz	x0, 42689c <_PyEval_EvalFrameDefault+0x998c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1586
  42687c:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426880:	f9402aa1 	ldr	x1, [x21, #80]
  426884:	52800004 	mov	w4, #0x0                   	// #0
  426888:	aa1403e3 	mov	x3, x20
  42688c:	910c40a5 	add	x5, x5, #0x310
  426890:	aa1503e2 	mov	x2, x21
  426894:	94054373 	bl	577660 <call_trace_protected>
  426898:	35003320 	cbnz	w0, 426efc <_PyEval_EvalFrameDefault+0x9fec>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  42689c:	79400300 	ldrh	w0, [x24]
  4268a0:	53087c01 	lsr	w1, w0, #8
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  4268a4:	b9804286 	ldrsw	x6, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  4268a8:	12800002 	mov	w2, #0xffffffff            	// #-1
  4268ac:	b9004282 	str	w2, [x20, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  4268b0:	92401c00 	and	x0, x0, #0xff
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  4268b4:	8b060f3c 	add	x28, x25, x6, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  4268b8:	2a0103f9 	mov	w25, w1
  4268bc:	38606a63 	ldrb	w3, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703
  4268c0:	910442e0 	add	x0, x23, #0x110
  4268c4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4268c8:	d61f0020 	br	x1
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:90
  4268cc:	aa1603e0 	mov	x0, x22
  4268d0:	d2800004 	mov	x4, #0x0                   	// #0
  4268d4:	d2800003 	mov	x3, #0x0                   	// #0
  4268d8:	d2800002 	mov	x2, #0x0                   	// #0
  4268dc:	aa1a03e1 	mov	x1, x26
  4268e0:	940150f0 	bl	47aca0 <_PyObject_MakeTpCall>
  4268e4:	aa0003f6 	mov	x22, x0
  4268e8:	17ffeb56 	b	421640 <_PyEval_EvalFrameDefault+0x4730>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4374
  4268ec:	f94032a0 	ldr	x0, [x21, #96]
  4268f0:	aa1c03f6 	mov	x22, x28
  4268f4:	b4000840 	cbz	x0, 4269fc <_PyEval_EvalFrameDefault+0x9aec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  4268f8:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4268fc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  426900:	d1000400 	sub	x0, x0, #0x1
  426904:	f9000340 	str	x0, [x26]
  426908:	b40006e0 	cbz	x0, 4269e4 <_PyEval_EvalFrameDefault+0x9ad4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42690c:	f94032a0 	ldr	x0, [x21, #96]
  426910:	17ffd9e4 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4364
  426914:	f94032a0 	ldr	x0, [x21, #96]
  426918:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42691c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4364
  426920:	b5fb3c20 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4365
  426924:	f9400763 	ldr	x3, [x27, #8]
  426928:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42692c:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426930:	aa1503e0 	mov	x0, x21
  426934:	f9462021 	ldr	x1, [x1, #3136]
  426938:	913ce042 	add	x2, x2, #0xf38
  42693c:	f9400c63 	ldr	x3, [x3, #24]
  426940:	9405b9f4 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426944:	f94032a0 	ldr	x0, [x21, #96]
  426948:	17ffd9d6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4343
  42694c:	f94032a0 	ldr	x0, [x21, #96]
  426950:	b40001c0 	cbz	x0, 426988 <_PyEval_EvalFrameDefault+0x9a78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4344
  426954:	d0001ba1 	adrp	x1, 79c000 <ImportError_members+0x60>
  426958:	aa1503e0 	mov	x0, x21
  42695c:	f9441021 	ldr	x1, [x1, #2080]
  426960:	9405b6a0 	bl	5943e0 <_PyErr_ExceptionMatches>
  426964:	34000380 	cbz	w0, 4269d4 <_PyEval_EvalFrameDefault+0x9ac4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4347
  426968:	f94026a0 	ldr	x0, [x21, #72]
  42696c:	b40000a0 	cbz	x0, 426980 <_PyEval_EvalFrameDefault+0x9a70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4348
  426970:	f9402ea1 	ldr	x1, [x21, #88]
  426974:	aa1403e3 	mov	x3, x20
  426978:	aa1503e2 	mov	x2, x21
  42697c:	94053829 	bl	574a20 <call_exc_trace>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4350
  426980:	aa1503e0 	mov	x0, x21
  426984:	9405b72f 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4354
  426988:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4353
  42698c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4354
  426990:	d1000400 	sub	x0, x0, #0x1
  426994:	f90002c0 	str	x0, [x22]
  426998:	b50000a0 	cbnz	x0, 4269ac <_PyEval_EvalFrameDefault+0x9a9c>
  42699c:	f94006c1 	ldr	x1, [x22, #8]
  4269a0:	aa1603e0 	mov	x0, x22
  4269a4:	f9401821 	ldr	x1, [x1, #48]
  4269a8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4355 (discriminator 3)
  4269ac:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4356 (discriminator 3)
  4269b0:	3943a3e2 	ldrb	w2, [sp, #232]
  4269b4:	78656a60 	ldrh	w0, [x19, x5]
  4269b8:	53087c19 	lsr	w25, w0, #8
  4269bc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4355 (discriminator 3)
  4269c0:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4356 (discriminator 3)
  4269c4:	2a020000 	orr	w0, w0, w2
  4269c8:	92401c03 	and	x3, x0, #0xff
  4269cc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4269d0:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4269d4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4269d8:	aa1c03f6 	mov	x22, x28
  4269dc:	91012297 	add	x23, x20, #0x48
  4269e0:	17ffd9b0 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  4269e4:	f9400741 	ldr	x1, [x26, #8]
  4269e8:	aa1a03e0 	mov	x0, x26
  4269ec:	f9401821 	ldr	x1, [x1, #48]
  4269f0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4269f4:	f94032a0 	ldr	x0, [x21, #96]
  4269f8:	17ffd9aa 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4375
  4269fc:	f9400763 	ldr	x3, [x27, #8]
  426a00:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426a04:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426a08:	aa1503e0 	mov	x0, x21
  426a0c:	f9462021 	ldr	x1, [x1, #3136]
  426a10:	913e2042 	add	x2, x2, #0xf88
  426a14:	f9400c63 	ldr	x3, [x3, #24]
  426a18:	9405b9be 	bl	595110 <_PyErr_Format>
  426a1c:	17ffffb7 	b	4268f8 <_PyEval_EvalFrameDefault+0x99e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4304
  426a20:	f9401280 	ldr	x0, [x20, #32]
  426a24:	b9403000 	ldr	w0, [x0, #48]
  426a28:	7219041f 	tst	w0, #0x180
  426a2c:	54fd6661 	b.ne	4216f8 <_PyEval_EvalFrameDefault+0x47e8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4307
  426a30:	f9400340 	ldr	x0, [x26]
  426a34:	aa1c03f6 	mov	x22, x28
  426a38:	d1000400 	sub	x0, x0, #0x1
  426a3c:	f9000340 	str	x0, [x26]
  426a40:	b5000080 	cbnz	x0, 426a50 <_PyEval_EvalFrameDefault+0x9b40>
  426a44:	f9401821 	ldr	x1, [x1, #48]
  426a48:	aa1a03e0 	mov	x0, x26
  426a4c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a50:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426a54:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426a58:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4308 (discriminator 3)
  426a5c:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a60:	913bc042 	add	x2, x2, #0xef0
  426a64:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 3)
  426a68:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a6c:	9405bacd 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23 (discriminator 3)
  426a70:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4312 (discriminator 3)
  426a74:	17ffd98b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426a78:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426a7c:	aa1c03f6 	mov	x22, x28
  426a80:	91012297 	add	x23, x20, #0x48
  426a84:	17ffd987 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2524
  426a88:	f9400742 	ldr	x2, [x26, #8]
  426a8c:	f0001241 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  426a90:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  426a94:	aa1c03f6 	mov	x22, x28
  426a98:	f9462000 	ldr	x0, [x0, #3136]
  426a9c:	912de021 	add	x1, x1, #0xb78
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426aa0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2524
  426aa4:	f9400c42 	ldr	x2, [x2, #24]
  426aa8:	9405c296 	bl	597500 <_PyErr_FormatFromCause>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2530
  426aac:	f9400340 	ldr	x0, [x26]
  426ab0:	d1000400 	sub	x0, x0, #0x1
  426ab4:	f9000340 	str	x0, [x26]
  426ab8:	b40000e0 	cbz	x0, 426ad4 <_PyEval_EvalFrameDefault+0x9bc4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426abc:	f94032a0 	ldr	x0, [x21, #96]
  426ac0:	17ffd978 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426ac4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426ac8:	aa1c03f6 	mov	x22, x28
  426acc:	91012297 	add	x23, x20, #0x48
  426ad0:	17ffd974 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2530
  426ad4:	f9400741 	ldr	x1, [x26, #8]
  426ad8:	aa1a03e0 	mov	x0, x26
  426adc:	f9401821 	ldr	x1, [x1, #48]
  426ae0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ae4:	f94032a0 	ldr	x0, [x21, #96]
  426ae8:	17ffd96e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:90
  426aec:	aa1603e0 	mov	x0, x22
  426af0:	d2800004 	mov	x4, #0x0                   	// #0
  426af4:	d2800003 	mov	x3, #0x0                   	// #0
  426af8:	d2800002 	mov	x2, #0x0                   	// #0
  426afc:	aa1a03e1 	mov	x1, x26
  426b00:	94015068 	bl	47aca0 <_PyObject_MakeTpCall>
  426b04:	aa0003f6 	mov	x22, x0
  426b08:	17ffea4c 	b	421438 <_PyEval_EvalFrameDefault+0x4528>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4410
  426b0c:	f94032a0 	ldr	x0, [x21, #96]
  426b10:	aa1c03f6 	mov	x22, x28
  426b14:	b40002c0 	cbz	x0, 426b6c <_PyEval_EvalFrameDefault+0x9c5c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b18:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b1c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b20:	d1000400 	sub	x0, x0, #0x1
  426b24:	f9000340 	str	x0, [x26]
  426b28:	b4000160 	cbz	x0, 426b54 <_PyEval_EvalFrameDefault+0x9c44>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b2c:	f94032a0 	ldr	x0, [x21, #96]
  426b30:	17ffd95c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426b34:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b38:	aa1c03f6 	mov	x22, x28
  426b3c:	91012297 	add	x23, x20, #0x48
  426b40:	17ffd958 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b44:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2359
  426b48:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b4c:	91012297 	add	x23, x20, #0x48
  426b50:	17ffd954 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b54:	f9400741 	ldr	x1, [x26, #8]
  426b58:	aa1a03e0 	mov	x0, x26
  426b5c:	f9401821 	ldr	x1, [x1, #48]
  426b60:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b64:	f94032a0 	ldr	x0, [x21, #96]
  426b68:	17ffd94e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4411
  426b6c:	f9400763 	ldr	x3, [x27, #8]
  426b70:	90001262 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  426b74:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426b78:	aa1503e0 	mov	x0, x21
  426b7c:	f9462021 	ldr	x1, [x1, #3136]
  426b80:	9100c042 	add	x2, x2, #0x30
  426b84:	f9400c63 	ldr	x3, [x3, #24]
  426b88:	9405b962 	bl	595110 <_PyErr_Format>
  426b8c:	17ffffe3 	b	426b18 <_PyEval_EvalFrameDefault+0x9c08>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b90:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b94:	aa1c03f6 	mov	x22, x28
  426b98:	91012297 	add	x23, x20, #0x48
  426b9c:	17ffd941 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ba0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426ba4:	aa1c03f6 	mov	x22, x28
  426ba8:	91012297 	add	x23, x20, #0x48
  426bac:	17ffd93d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  426bb0:	f0001be2 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  426bb4:	f9418843 	ldr	x3, [x2, #784]
  426bb8:	910c4040 	add	x0, x2, #0x310
  426bbc:	91000463 	add	x3, x3, #0x1
  426bc0:	f9018843 	str	x3, [x2, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4469
  426bc4:	17ffeafb 	b	4217b0 <_PyEval_EvalFrameDefault+0x48a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426bc8:	90001300 	adrp	x0, 686000 <__func__.0+0x188>
  426bcc:	4e183c21 	mov	x1, v1.d[1]
  426bd0:	3dc00400 	ldr	q0, [x0, #16]
  426bd4:	4ee08421 	add	v1.2d, v1.2d, v0.2d
  426bd8:	4e183c3c 	mov	x28, v1.d[1]
  426bdc:	17ffdd45 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426be0:	79400701 	ldrh	w1, [x24, #2]
  426be4:	3943a3e3 	ldrb	w3, [sp, #232]
  426be8:	53087c39 	lsr	w25, w1, #8
  426bec:	910442e4 	add	x4, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426bf0:	f9400002 	ldr	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426bf4:	aa1603f8 	mov	x24, x22
  426bf8:	2a030021 	orr	w1, w1, w3
  426bfc:	92401c23 	and	x3, x1, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426c00:	d1000442 	sub	x2, x2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426c04:	f8637881 	ldr	x1, [x4, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426c08:	f9000002 	str	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426c0c:	d61f0020 	br	x1
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426c10:	91012299 	add	x25, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5676
  426c14:	f9402eba 	ldr	x26, [x21, #88]
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:539
  426c18:	f9405002 	ldr	x2, [x0, #160]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5652
  426c1c:	9102e01b 	add	x27, x0, #0xb8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426c20:	cb190381 	sub	x1, x28, x25
  426c24:	9343fc21 	asr	x1, x1, #3
  426c28:	b9004281 	str	w1, [x20, #64]
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:539
  426c2c:	aa1b03e1 	mov	x1, x27
  426c30:	b4001dc2 	cbz	x2, 426fe8 <_PyEval_EvalFrameDefault+0xa0d8>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5652
  426c34:	cb1b0123 	sub	x3, x9, x27
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6948
  426c38:	cb010081 	sub	x1, x4, x1
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426c3c:	79c06c00 	ldrsh	w0, [x0, #54]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5652
  426c40:	9341fc7c 	asr	x28, x3, #1
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6948
  426c44:	9341fc21 	asr	x1, x1, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6942
  426c48:	6b05039f 	cmp	w28, w5
  426c4c:	54001c4d 	b.le	426fd4 <_PyEval_EvalFrameDefault+0xa0c4>
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426c50:	7100081f 	cmp	w0, #0x2
  426c54:	54000420 	b.eq	426cd8 <_PyEval_EvalFrameDefault+0x9dc8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:556
  426c58:	b87cd843 	ldr	w3, [x2, w28, sxtw #2]
  426c5c:	b861d841 	ldr	w1, [x2, w1, sxtw #2]
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:167
  426c60:	f940169b 	ldr	x27, [x20, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:168
  426c64:	b4001d7b 	cbz	x27, 427010 <_PyEval_EvalFrameDefault+0xa100>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6953
  426c68:	3100043f 	cmn	w1, #0x1
  426c6c:	54000d00 	b.eq	426e0c <_PyEval_EvalFrameDefault+0x9efc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6953 (discriminator 1)
  426c70:	3940b360 	ldrb	w0, [x27, #44]
  426c74:	350005c0 	cbnz	w0, 426d2c <_PyEval_EvalFrameDefault+0x9e1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426c78:	3940b760 	ldrb	w0, [x27, #45]
  426c7c:	35000340 	cbnz	w0, 426ce4 <_PyEval_EvalFrameDefault+0x9dd4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  426c80:	f9401e80 	ldr	x0, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426c84:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426c88:	12800001 	mov	w1, #0xffffffff            	// #-1
  426c8c:	b9004281 	str	w1, [x20, #64]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6959
  426c90:	79400001 	ldrh	w1, [x0]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426c94:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426c98:	92401c22 	and	x2, x1, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5697
  426c9c:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426ca0:	53087c21 	lsr	w1, w1, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703
  426ca4:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426ca8:	38626a63 	ldrb	w3, [x19, x2]
  426cac:	2a0103f9 	mov	w25, w1
  426cb0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5703
  426cb4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  426cb8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4040
  426cbc:	54000061 	b.ne	426cc8 <_PyEval_EvalFrameDefault+0x9db8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4041
  426cc0:	8b39c678 	add	x24, x19, w25, sxtw #1
  426cc4:	17fffd6f 	b	426280 <_PyEval_EvalFrameDefault+0x9370>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426cc8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4027
  426ccc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426cd0:	91012297 	add	x23, x20, #0x48
  426cd4:	17ffd8f3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  426cd8:	78fcd843 	ldrsh	w3, [x2, w28, sxtw #1]
  426cdc:	78e1d841 	ldrsh	w1, [x2, w1, sxtw #1]
  426ce0:	17ffffe0 	b	426c60 <_PyEval_EvalFrameDefault+0x9d50>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887
  426ce4:	b9402ea0 	ldr	w0, [x21, #44]
  426ce8:	35000500 	cbnz	w0, 426d88 <_PyEval_EvalFrameDefault+0x9e78>
  426cec:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426cf0:	aa1a03e1 	mov	x1, x26
  426cf4:	aa1603e0 	mov	x0, x22
  426cf8:	910c40a5 	add	x5, x5, #0x310
  426cfc:	528000e4 	mov	w4, #0x7                   	// #7
  426d00:	aa1403e3 	mov	x3, x20
  426d04:	aa1503e2 	mov	x2, x21
  426d08:	940536fe 	bl	574900 <call_trace.part.0>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d0c:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426d10:	12800001 	mov	w1, #0xffffffff            	// #-1
  426d14:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d18:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5688
  426d1c:	350002e0 	cbnz	w0, 426d78 <_PyEval_EvalFrameDefault+0x9e68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5697
  426d20:	f9401e80 	ldr	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426d24:	79400001 	ldrh	w1, [x0]
  426d28:	17ffffdc 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6955
  426d2c:	6b03003f 	cmp	w1, w3
  426d30:	54000500 	b.eq	426dd0 <_PyEval_EvalFrameDefault+0x9ec0>  // b.none
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6887
  426d34:	b9402ea0 	ldr	w0, [x21, #44]
  426d38:	35000380 	cbnz	w0, 426da8 <_PyEval_EvalFrameDefault+0x9e98>
  426d3c:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426d40:	aa1a03e1 	mov	x1, x26
  426d44:	52800044 	mov	w4, #0x2                   	// #2
  426d48:	aa1403e3 	mov	x3, x20
  426d4c:	910c40a5 	add	x5, x5, #0x310
  426d50:	aa1503e2 	mov	x2, x21
  426d54:	aa1603e0 	mov	x0, x22
  426d58:	940536ea 	bl	574900 <call_trace.part.0>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426d5c:	3940b761 	ldrb	w1, [x27, #45]
  426d60:	34fffd61 	cbz	w1, 426d0c <_PyEval_EvalFrameDefault+0x9dfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965 (discriminator 1)
  426d64:	34fffc00 	cbz	w0, 426ce4 <_PyEval_EvalFrameDefault+0x9dd4>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d68:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426d6c:	12800000 	mov	w0, #0xffffffff            	// #-1
  426d70:	b9004280 	str	w0, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d74:	8b160f36 	add	x22, x25, x22, lsl #3
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426d78:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5692
  426d7c:	91000b13 	add	x19, x24, #0x2
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426d80:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5693
  426d84:	17ffd8c7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426d88:	f9401e84 	ldr	x4, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d8c:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426d90:	12800002 	mov	w2, #0xffffffff            	// #-1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5701
  426d94:	79400081 	ldrh	w1, [x4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5697
  426d98:	aa0403e0 	mov	x0, x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426d9c:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426da0:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5688
  426da4:	17ffffbd 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  426da8:	f9401e80 	ldr	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426dac:	3940b762 	ldrb	w2, [x27, #45]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426db0:	b9404296 	ldr	w22, [x20, #64]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6959
  426db4:	79400001 	ldrh	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  426db8:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426dbc:	35fffe82 	cbnz	w2, 426d8c <_PyEval_EvalFrameDefault+0x9e7c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426dc0:	12800002 	mov	w2, #0xffffffff            	// #-1
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426dc4:	8b36cf36 	add	x22, x25, w22, sxtw #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426dc8:	b9004282 	str	w2, [x20, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5688
  426dcc:	17ffffb3 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956 (discriminator 2)
  426dd0:	f9401281 	ldr	x1, [x20, #32]
  426dd4:	f9401e80 	ldr	x0, [x20, #56]
  426dd8:	9102e021 	add	x1, x1, #0xb8
  426ddc:	cb010001 	sub	x1, x0, x1
  426de0:	9341fc21 	asr	x1, x1, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6955 (discriminator 2)
  426de4:	6b01039f 	cmp	w28, w1
  426de8:	5400126c 	b.gt	427034 <_PyEval_EvalFrameDefault+0xa124>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426dec:	3940b761 	ldrb	w1, [x27, #45]
  426df0:	35fff7a1 	cbnz	w1, 426ce4 <_PyEval_EvalFrameDefault+0x9dd4>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426df4:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426df8:	12800002 	mov	w2, #0xffffffff            	// #-1
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6959
  426dfc:	79400001 	ldrh	w1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426e00:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e04:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5688
  426e08:	17ffffa4 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  426e0c:	3940b760 	ldrb	w0, [x27, #45]
  426e10:	35fff6a0 	cbnz	w0, 426ce4 <_PyEval_EvalFrameDefault+0x9dd4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  426e14:	f9401e80 	ldr	x0, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e18:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  426e1c:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e20:	8b160f36 	add	x22, x25, x22, lsl #3
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6959
  426e24:	79400001 	ldrh	w1, [x0]
  426e28:	17ffff9c 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4176
  426e2c:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4177
  426e30:	3943a3e2 	ldrb	w2, [sp, #232]
  426e34:	78656a60 	ldrh	w0, [x19, x5]
  426e38:	53087c19 	lsr	w25, w0, #8
  426e3c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4176
  426e40:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4177
  426e44:	2a020000 	orr	w0, w0, w2
  426e48:	92401c03 	and	x3, x0, #0xff
  426e4c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  426e50:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e54:	79400700 	ldrh	w0, [x24, #2]
  426e58:	3943a3e3 	ldrb	w3, [sp, #232]
  426e5c:	53087c19 	lsr	w25, w0, #8
  426e60:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e64:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4171
  426e68:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4167
  426e6c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e70:	2a030000 	orr	w0, w0, w3
  426e74:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e78:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e7c:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e80:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e84:	d61f0020 	br	x1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e88:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4135
  426e8c:	8b39c718 	add	x24, x24, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e90:	f9000001 	str	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4135
  426e94:	17ffe4b0 	b	420154 <_PyEval_EvalFrameDefault+0x3244>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426e98:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  426e9c:	b94026a2 	ldr	w2, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426ea0:	b9406021 	ldr	w1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  426ea4:	4b000048 	sub	w8, w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426ea8:	6b01011f 	cmp	w8, w1
  426eac:	5400062b 	b.lt	426f70 <_PyEval_EvalFrameDefault+0xa060>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  426eb0:	b9402aa1 	ldr	w1, [x21, #40]
  426eb4:	34000341 	cbz	w1, 426f1c <_PyEval_EvalFrameDefault+0xa00c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  426eb8:	3100c81f 	cmn	w0, #0x32
  426ebc:	54fc8e0a 	b.ge	42007c <_PyEval_EvalFrameDefault+0x316c>  // b.tcont
  426ec0:	17ffd9a2 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5657
  426ec4:	f94037e0 	ldr	x0, [sp, #104]
  426ec8:	91019000 	add	x0, x0, #0x64
  426ecc:	b9400000 	ldr	w0, [x0]
  426ed0:	34ffc940 	cbz	w0, 4267f8 <_PyEval_EvalFrameDefault+0x98e8>
  426ed4:	aa1803f3 	mov	x19, x24
  426ed8:	17ffe1df 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426edc:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426ee0:	12800001 	mov	w1, #0xffffffff            	// #-1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ee4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426ee8:	aa1803f3 	mov	x19, x24
  426eec:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426ef0:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426ef4:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426ef8:	17ffd86a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426efc:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426f00:	12800001 	mov	w1, #0xffffffff            	// #-1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426f04:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426f08:	aa1803f3 	mov	x19, x24
  426f0c:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426f10:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426f14:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5660
  426f18:	17ffd862 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  426f1c:	7100001f 	cmp	w0, #0x0
  426f20:	54fc8aec 	b.gt	42007c <_PyEval_EvalFrameDefault+0x316c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  426f24:	f0001b80 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  426f28:	f0001183 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  426f2c:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  426f30:	b9002aa4 	str	w4, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  426f34:	f9463001 	ldr	x1, [x0, #3168]
  426f38:	91262042 	add	x2, x2, #0x988
  426f3c:	9119c063 	add	x3, x3, #0x670
  426f40:	aa1503e0 	mov	x0, x21
  426f44:	9405b873 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  426f48:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f4c:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426f50:	aa1c03f6 	mov	x22, x28
  426f54:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426f58:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f5c:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  426f60:	11000442 	add	w2, w2, #0x1
  426f64:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f68:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  426f6c:	17ffd84d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  426f70:	0b010000 	add	w0, w0, w1
  426f74:	4b020000 	sub	w0, w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  426f78:	290406a0 	stp	w0, w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  426f7c:	17ffe440 	b	42007c <_PyEval_EvalFrameDefault+0x316c>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f80:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4081
  426f84:	8b39c678 	add	x24, x19, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f88:	d1000400 	sub	x0, x0, #0x1
  426f8c:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4081
  426f90:	17ffe835 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f94:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4074
  426f98:	aa1303f8 	mov	x24, x19
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f9c:	d1000400 	sub	x0, x0, #0x1
  426fa0:	f90002c0 	str	x0, [x22]
  426fa4:	17ffe830 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426fa8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426fac:	91012297 	add	x23, x20, #0x48
  426fb0:	17ffd83c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426fb4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5534
  426fb8:	b4000618 	cbz	x24, 427078 <_PyEval_EvalFrameDefault+0xa168>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5534 (discriminator 1)
  426fbc:	f9400300 	ldr	x0, [x24]
  426fc0:	d1000400 	sub	x0, x0, #0x1
  426fc4:	f9000300 	str	x0, [x24]
  426fc8:	b40004c0 	cbz	x0, 427060 <_PyEval_EvalFrameDefault+0xa150>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426fcc:	f94032a0 	ldr	x0, [x21, #96]
  426fd0:	17ffd834 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6943
  426fd4:	12800003 	mov	w3, #0xffffffff            	// #-1
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426fd8:	7100081f 	cmp	w0, #0x2
  426fdc:	54ffe401 	b.ne	426c5c <_PyEval_EvalFrameDefault+0x9d4c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  426fe0:	78e1d841 	ldrsh	w1, [x2, w1, sxtw #1]
  426fe4:	17ffff1f 	b	426c60 <_PyEval_EvalFrameDefault+0x9d50>
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:542
  426fe8:	f90043e9 	str	x9, [sp, #128]
  426fec:	94016e79 	bl	4829d0 <_PyCode_CreateLineArray>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6938
  426ff0:	35ffebc0 	cbnz	w0, 426d68 <_PyEval_EvalFrameDefault+0x9e58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6942
  426ff4:	f9401280 	ldr	x0, [x20, #32]
  426ff8:	f9401e84 	ldr	x4, [x20, #56]
  426ffc:	f94043e9 	ldr	x9, [sp, #128]
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  427000:	f9405002 	ldr	x2, [x0, #160]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6942
  427004:	b940a805 	ldr	w5, [x0, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6948
  427008:	9102e001 	add	x1, x0, #0xb8
  42700c:	17ffff0a 	b	426c34 <_PyEval_EvalFrameDefault+0x9d24>
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:171
  427010:	aa1403e0 	mov	x0, x20
  427014:	b90083e1 	str	w1, [sp, #128]
  427018:	b900bbe3 	str	w3, [sp, #184]
  42701c:	9405c665 	bl	5989b0 <_PyFrame_MakeAndSetFrameObject>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6950
  427020:	b94083e1 	ldr	w1, [sp, #128]
  427024:	b940bbe3 	ldr	w3, [sp, #184]
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:171
  427028:	aa0003fb 	mov	x27, x0
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6950
  42702c:	b5ffe1e0 	cbnz	x0, 426c68 <_PyEval_EvalFrameDefault+0x9d58>
  427030:	17ffff4e 	b	426d68 <_PyEval_EvalFrameDefault+0x9e58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6959
  427034:	79400001 	ldrh	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  427038:	12001c22 	and	w2, w1, #0xff
  42703c:	7101ec5f 	cmp	w2, #0x7b
  427040:	54ffe7a1 	b.ne	426d34 <_PyEval_EvalFrameDefault+0x9e24>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6965
  427044:	3940b762 	ldrb	w2, [x27, #45]
  427048:	35ffe4e2 	cbnz	w2, 426ce4 <_PyEval_EvalFrameDefault+0x9dd4>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  42704c:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5681
  427050:	12800002 	mov	w2, #0xffffffff            	// #-1
  427054:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  427058:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5688
  42705c:	17ffff0f 	b	426c98 <_PyEval_EvalFrameDefault+0x9d88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5534
  427060:	f9400702 	ldr	x2, [x24, #8]
  427064:	aa1803e0 	mov	x0, x24
  427068:	f9401841 	ldr	x1, [x2, #48]
  42706c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  427070:	f94032a0 	ldr	x0, [x21, #96]
  427074:	17ffd80b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  427078:	f94032a0 	ldr	x0, [x21, #96]
  42707c:	17ffd809 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5639
  427080:	f9001e98 	str	x24, [x20, #56]

Disassembly of section .fini:
