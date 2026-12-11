
python-arm-indexed:     file format elf64-littleaarch64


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
  41cf2c:	b4045020 	cbz	x0, 425930 <_PyEval_EvalFrameDefault+0x8a20>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5737
  41cfe0:	d0001c80 	adrp	x0, 7ae000 <_PyHamt_ArrayNode_Type+0x158>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5731
  41cfe4:	900014e2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5744
  41cfe8:	910442e4 	add	x4, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5737
  41cfec:	913b0000 	add	x0, x0, #0xec0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5731
  41cff0:	91384042 	add	x2, x2, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5744
  41cff4:	a90a13e2 	stp	x2, x4, [sp, #160]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5737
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5864
  41d064:	f9401281 	ldr	x1, [x20, #32]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d068:	b9804296 	ldrsw	x22, [x20, #64]
  41d06c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5864
  41d070:	12800002 	mov	w2, #0xffffffff            	// #-1
  41d074:	f9401e93 	ldr	x19, [x20, #56]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  41d078:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5864
  41d07c:	f9400c23 	ldr	x3, [x1, #24]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  41d080:	8b160ef6 	add	x22, x23, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5864
  41d084:	9102e021 	add	x1, x1, #0xb8
  41d088:	91000a73 	add	x19, x19, #0x2
  41d08c:	f9004fe3 	str	x3, [sp, #152]
  41d090:	f8568023 	ldur	x3, [x1, #-152]
  41d094:	b9004282 	str	w2, [x20, #64]
  41d098:	f9004be1 	str	x1, [sp, #144]
  41d09c:	f9003fe3 	str	x3, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5770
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5786
  41d0cc:	f94026a0 	ldr	x0, [x21, #72]
  41d0d0:	b40000a0 	cbz	x0, 41d0e4 <_PyEval_EvalFrameDefault+0x1d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5788
  41d0d4:	f9402ea1 	ldr	x1, [x21, #88]
  41d0d8:	aa1403e3 	mov	x3, x20
  41d0dc:	aa1503e2 	mov	x2, x21
  41d0e0:	94055e50 	bl	574a20 <call_exc_trace>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5767
  41d0e4:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5795
  41d0e8:	f9404be0 	ldr	x0, [sp, #144]
  41d0ec:	cb00027b 	sub	x27, x19, x0
  41d0f0:	9341ff7b 	asr	x27, x27, #1
  41d0f4:	5100077b 	sub	w27, w27, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5797
  41d0f8:	f9401286 	ldr	x6, [x20, #32]
  41d0fc:	f94014c1 	ldr	x1, [x6, #40]
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41d100:	f9400822 	ldr	x2, [x1, #16]
PyBytes_AS_STRING():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/bytesobject.h:41
  41d104:	91008020 	add	x0, x1, #0x20
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6115
  41d108:	8b020004 	add	x4, x0, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6121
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6124
  41d13c:	6b1b005f 	cmp	w2, w27
  41d140:	5400080c 	b.gt	41d240 <_PyEval_EvalFrameDefault+0x330>
  41d144:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6128
  41d148:	cb000081 	sub	x1, x4, x0
  41d14c:	9341fc21 	asr	x1, x1, #1
scan_back_to_entry_start():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6096
  41d150:	38616802 	ldrb	w2, [x0, x1]
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6128
  41d154:	8b010001 	add	x1, x0, x1
scan_back_to_entry_start():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6096
  41d158:	37380082 	tbnz	w2, #7, 41d168 <_PyEval_EvalFrameDefault+0x258>
  41d15c:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6096 (discriminator 2)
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6131
  41d18c:	6b1b007f 	cmp	w3, w27
  41d190:	54000f2c 	b.gt	41d374 <_PyEval_EvalFrameDefault+0x464>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6138
  41d194:	cb010080 	sub	x0, x4, x1
  41d198:	f100a01f 	cmp	x0, #0x28
  41d19c:	aa0103e0 	mov	x0, x1
  41d1a0:	54fffd4c 	b.gt	41d148 <_PyEval_EvalFrameDefault+0x238>
  41d1a4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6144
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6148
  41d204:	0b020021 	add	w1, w1, w2
parse_varint():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:451
  41d208:	91000460 	add	x0, x3, #0x1
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6148
  41d20c:	6b01037f 	cmp	w27, w1
  41d210:	54000bcb 	b.lt	41d388 <_PyEval_EvalFrameDefault+0x478>  // b.tstop
skip_to_next_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6102
  41d214:	eb04001f 	cmp	x0, x4
  41d218:	540000a3 	b.cc	41d22c <_PyEval_EvalFrameDefault+0x31c>  // b.lo, b.ul, b.last
  41d21c:	14000009 	b	41d240 <_PyEval_EvalFrameDefault+0x330>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6103
  41d220:	91000400 	add	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6102
  41d224:	eb04001f 	cmp	x0, x4
  41d228:	540000c0 	b.eq	41d240 <_PyEval_EvalFrameDefault+0x330>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6102 (discriminator 1)
  41d22c:	39400001 	ldrb	w1, [x0]
  41d230:	363fff81 	tbz	w1, #7, 41d220 <_PyEval_EvalFrameDefault+0x310>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6141
  41d234:	eb00009f 	cmp	x4, x0
  41d238:	54fffc08 	b.hi	41d1b8 <_PyEval_EvalFrameDefault+0x2a8>  // b.pmore
  41d23c:	d503201f 	nop
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  41d240:	b9804cd8 	ldrsw	x24, [x6, #76]
  41d244:	8b180ef8 	add	x24, x23, x24, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5803
  41d248:	eb1802df 	cmp	x22, x24
  41d24c:	54000229 	b.ls	41d290 <_PyEval_EvalFrameDefault+0x380>  // b.plast
  41d250:	aa1603f3 	mov	x19, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5804
  41d254:	f85f8e60 	ldr	x0, [x19, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5805
  41d258:	b4000100 	cbz	x0, 41d278 <_PyEval_EvalFrameDefault+0x368>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5805 (discriminator 1)
  41d25c:	f9400001 	ldr	x1, [x0]
  41d260:	d1000421 	sub	x1, x1, #0x1
  41d264:	f9000001 	str	x1, [x0]
  41d268:	b5000081 	cbnz	x1, 41d278 <_PyEval_EvalFrameDefault+0x368>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5805
  41d26c:	f9400401 	ldr	x1, [x0, #8]
  41d270:	f9401821 	ldr	x1, [x1, #48]
  41d274:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5803 (discriminator 5)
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5809
  41d294:	3943a3e1 	ldrb	w1, [sp, #232]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  41d298:	9343fc00 	asr	x0, x0, #3
  41d29c:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5809
  41d2a0:	350018e1 	cbnz	w1, 41d5bc <_PyEval_EvalFrameDefault+0x6ac>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  41d2a4:	b94022a1 	ldr	w1, [x21, #32]
  41d2a8:	11000420 	add	w0, w1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5851
  41d2ac:	39411282 	ldrb	w2, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  41d2b0:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5851
  41d2b4:	370016a2 	tbnz	w2, #0, 41d588 <_PyEval_EvalFrameDefault+0x678>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5860
  41d2b8:	f9401a93 	ldr	x19, [x20, #48]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  41d2bc:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6433
  41d2c0:	b90022a1 	str	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5860
  41d2c4:	f9007bf3 	str	x19, [sp, #240]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  41d2c8:	9405ee0a 	bl	598af0 <_PyFrame_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  41d2cc:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6438
  41d2d0:	aa1403e1 	mov	x1, x20
  41d2d4:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5860
  41d2d8:	aa1303f4 	mov	x20, x19
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  41d2dc:	11000442 	add	w2, w2, #0x1
  41d2e0:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6438
  41d2e4:	9406917f 	bl	5c18e0 <_PyThreadState_PopFrame>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6439
  41d2e8:	17ffff5f 	b	41d064 <_PyEval_EvalFrameDefault+0x154>
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:167 (discriminator 6)
  41d2ec:	f9401680 	ldr	x0, [x20, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:168 (discriminator 6)
  41d2f0:	b4000380 	cbz	x0, 41d360 <_PyEval_EvalFrameDefault+0x450>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5782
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5781
  41d368:	b4ffeb20 	cbz	x0, 41d0cc <_PyEval_EvalFrameDefault+0x1bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5782
  41d36c:	9406e1f9 	bl	5d5b50 <PyTraceBack_Here>
  41d370:	17ffff57 	b	41d0cc <_PyEval_EvalFrameDefault+0x1bc>
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6138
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6152
  41d3d4:	13017f43 	asr	w3, w26, #1
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  41d3d8:	b9804cc0 	ldrsw	x0, [x6, #76]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5815
  41d3dc:	8b23c003 	add	x3, x0, w3, sxtw
  41d3e0:	8b030ef8 	add	x24, x23, x3, lsl #3
get_exception_handler():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6153
  41d3e4:	1200035a 	and	w26, w26, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5816
  41d3e8:	aa1603f9 	mov	x25, x22
  41d3ec:	eb1802df 	cmp	x22, x24
  41d3f0:	54000229 	b.ls	41d434 <_PyEval_EvalFrameDefault+0x524>  // b.plast
  41d3f4:	d503201f 	nop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5817
  41d3f8:	f85f8f20 	ldr	x0, [x25, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5818
  41d3fc:	b4000100 	cbz	x0, 41d41c <_PyEval_EvalFrameDefault+0x50c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5818 (discriminator 1)
  41d400:	f9400001 	ldr	x1, [x0]
  41d404:	d1000421 	sub	x1, x1, #0x1
  41d408:	f9000001 	str	x1, [x0]
  41d40c:	b5000081 	cbnz	x1, 41d41c <_PyEval_EvalFrameDefault+0x50c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5818
  41d410:	f9400401 	ldr	x1, [x0, #8]
  41d414:	f9401821 	ldr	x1, [x1, #48]
  41d418:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5816 (discriminator 5)
  41d41c:	eb19031f 	cmp	x24, x25
  41d420:	54fffec3 	b.cc	41d3f8 <_PyEval_EvalFrameDefault+0x4e8>  // b.lo, b.ul, b.last
  41d424:	d10006c0 	sub	x0, x22, #0x1
  41d428:	cb180000 	sub	x0, x0, x24
  41d42c:	aa600fe0 	mvn	x0, x0, lsr #3
  41d430:	8b000ed6 	add	x22, x22, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5821
  41d434:	3400013a 	cbz	w26, 41d458 <_PyEval_EvalFrameDefault+0x548>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5822
  41d438:	f9401281 	ldr	x1, [x20, #32]
  41d43c:	f9401e80 	ldr	x0, [x20, #56]
  41d440:	9102e021 	add	x1, x1, #0xb8
  41d444:	cb010000 	sub	x0, x0, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5823
  41d448:	93418000 	sbfx	x0, x0, #1, #32
  41d44c:	940250b1 	bl	4b1710 <PyLong_FromLong>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5824
  41d450:	b4ffe540 	cbz	x0, 41d0f8 <_PyEval_EvalFrameDefault+0x1e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5827
  41d454:	f80086c0 	str	x0, [x22], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5829
  41d458:	910383e3 	add	x3, sp, #0xe0
  41d45c:	910363e2 	add	x2, sp, #0xd8
  41d460:	910343e1 	add	x1, sp, #0xd0
  41d464:	aa1503e0 	mov	x0, x21
  41d468:	9405dc5e 	bl	5945e0 <_PyErr_Fetch>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5834
  41d46c:	910343e1 	add	x1, sp, #0xd0
  41d470:	910383e3 	add	x3, sp, #0xe0
  41d474:	910363e2 	add	x2, sp, #0xd8
  41d478:	aa1503e0 	mov	x0, x21
  41d47c:	9405e3f1 	bl	596440 <_PyErr_NormalizeException>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5835
  41d480:	f94073e1 	ldr	x1, [sp, #224]
  41d484:	b4000781 	cbz	x1, 41d574 <_PyEval_EvalFrameDefault+0x664>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5836
  41d488:	f9406fe0 	ldr	x0, [sp, #216]
  41d48c:	9401ca79 	bl	48fe70 <PyException_SetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839
  41d490:	f94073e0 	ldr	x0, [sp, #224]
  41d494:	b4000100 	cbz	x0, 41d4b4 <_PyEval_EvalFrameDefault+0x5a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839 (discriminator 1)
  41d498:	f9400001 	ldr	x1, [x0]
  41d49c:	d1000421 	sub	x1, x1, #0x1
  41d4a0:	f9000001 	str	x1, [x0]
  41d4a4:	b5000081 	cbnz	x1, 41d4b4 <_PyEval_EvalFrameDefault+0x5a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5839
  41d4a8:	f9400401 	ldr	x1, [x0, #8]
  41d4ac:	f9401821 	ldr	x1, [x1, #48]
  41d4b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5840 (discriminator 5)
  41d4b4:	f9406be0 	ldr	x0, [sp, #208]
  41d4b8:	b4000100 	cbz	x0, 41d4d8 <_PyEval_EvalFrameDefault+0x5c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5840 (discriminator 1)
  41d4bc:	f9400001 	ldr	x1, [x0]
  41d4c0:	d1000421 	sub	x1, x1, #0x1
  41d4c4:	f9000001 	str	x1, [x0]
  41d4c8:	b5000081 	cbnz	x1, 41d4d8 <_PyEval_EvalFrameDefault+0x5c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5840
  41d4cc:	f9400401 	ldr	x1, [x0, #8]
  41d4d0:	f9401821 	ldr	x1, [x1, #48]
  41d4d4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5844 (discriminator 5)
  41d4d8:	f9404be1 	ldr	x1, [sp, #144]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5841 (discriminator 5)
  41d4dc:	f9406fe2 	ldr	x2, [sp, #216]
  41d4e0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5842 (discriminator 5)
  41d4e4:	937f7e73 	sbfiz	x19, x19, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5844 (discriminator 5)
  41d4e8:	f00014d7 	adrp	x23, 6b8000 <builtin___import____doc__+0x200>
  41d4ec:	910602f7 	add	x23, x23, #0x180
  41d4f0:	78736820 	ldrh	w0, [x1, x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5841 (discriminator 5)
  41d4f4:	f8008782 	str	x2, [x28], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5844 (discriminator 5)
  41d4f8:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5842 (discriminator 5)
  41d4fc:	8b130038 	add	x24, x1, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5844 (discriminator 5)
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5771
  41d558:	b00012a2 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  41d55c:	d0001bc1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  41d560:	aa1503e0 	mov	x0, x21
  41d564:	f943a021 	ldr	x1, [x1, #1856]
  41d568:	9103c042 	add	x2, x2, #0xf0
  41d56c:	9405e00d 	bl	5955a0 <_PyErr_SetString>
  41d570:	17fffecd 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5838
  41d574:	90001c41 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
  41d578:	f9406fe0 	ldr	x0, [sp, #216]
  41d57c:	910c4021 	add	x1, x1, #0x310
  41d580:	9401ca3c 	bl	48fe70 <PyException_SetTraceback>
  41d584:	17ffffc3 	b	41d490 <_PyEval_EvalFrameDefault+0x580>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5853
  41d588:	f9407fe0 	ldr	x0, [sp, #248]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5854
  41d58c:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5856
  41d590:	d2800016 	mov	x22, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5853
  41d594:	f9001ea0 	str	x0, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5854
  41d598:	39000001 	strb	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5867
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5844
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5735
  41d69c:	79400260 	ldrh	w0, [x19]
  41d6a0:	f94053e1 	ldr	x1, [sp, #160]
  41d6a4:	51000400 	sub	w0, w0, #0x1
  41d6a8:	38636823 	ldrb	w3, [x1, x3]
  41d6ac:	12003c00 	and	w0, w0, #0xffff
  41d6b0:	79000260 	strh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5736
  41d6b4:	35000140 	cbnz	w0, 41d6dc <_PyEval_EvalFrameDefault+0x7cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5737
  41d6b8:	f9405be0 	ldr	x0, [sp, #176]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5741
  41d6bc:	52803ea1 	mov	w1, #0x1f5                 	// #501
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41d6c0:	d1000a78 	sub	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5737
  41d6c4:	38636800 	ldrb	w0, [x0, x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5741
  41d6c8:	79000261 	strh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5739
  41d6cc:	381fe260 	sturb	w0, [x19, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5744
  41d6d0:	f94057e0 	ldr	x0, [sp, #168]
  41d6d4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  41d6d8:	d61f0020 	br	x1
  41d6dc:	f94057e0 	ldr	x0, [sp, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5743
  41d6e0:	d1000a78 	sub	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5744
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
  41d7a8:	34040cc0 	cbz	w0, 425940 <_PyEval_EvalFrameDefault+0x8a30>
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
  41d85c:	35040816 	cbnz	w22, 42595c <_PyEval_EvalFrameDefault+0x8a4c>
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
  41d8cc:	3504051a 	cbnz	w26, 42596c <_PyEval_EvalFrameDefault+0x8a5c>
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
  41d93c:	3504021a 	cbnz	w26, 42597c <_PyEval_EvalFrameDefault+0x8a6c>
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
  41d984:	350405e0 	cbnz	w0, 425a40 <_PyEval_EvalFrameDefault+0x8b30>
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
  41d9c4:	b403f0e0 	cbz	x0, 4257e0 <_PyEval_EvalFrameDefault+0x88d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2937
  41d9c8:	f9400401 	ldr	x1, [x0, #8]
  41d9cc:	90001c22 	adrp	x2, 7a1000 <list_methods+0x20>
  41d9d0:	91260056 	add	x22, x2, #0x980
  41d9d4:	eb16003f 	cmp	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2938
  41d9d8:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2937
  41d9dc:	5403ef60 	b.eq	4257c8 <_PyEval_EvalFrameDefault+0x88b8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2947
  41d9e0:	940107e4 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2948
  41d9e4:	b403f440 	cbz	x0, 42586c <_PyEval_EvalFrameDefault+0x895c>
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
  41da44:	5403f4e0 	b.eq	4258e0 <_PyEval_EvalFrameDefault+0x89d0>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3158
  41da48:	940107ca 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3159
  41da4c:	b40400c0 	cbz	x0, 425a64 <_PyEval_EvalFrameDefault+0x8b54>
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
  41dc28:	b4032700 	cbz	x0, 424108 <_PyEval_EvalFrameDefault+0x71f8>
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
  41dce8:	b403e8c0 	cbz	x0, 425a00 <_PyEval_EvalFrameDefault+0x8af0>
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
  41dd60:	37fbe680 	tbnz	w0, #31, 425a30 <_PyEval_EvalFrameDefault+0x8b20>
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
  41de58:	b403dae0 	cbz	x0, 4259b4 <_PyEval_EvalFrameDefault+0x8aa4>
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
  41deac:	b403c700 	cbz	x0, 42578c <_PyEval_EvalFrameDefault+0x887c>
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
  41dee0:	b403d620 	cbz	x0, 4259a4 <_PyEval_EvalFrameDefault+0x8a94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3220 (discriminator 3)
  41dee4:	71000739 	subs	w25, w25, #0x1
  41dee8:	5403c6c4 	b.mi	4257c0 <_PyEval_EvalFrameDefault+0x88b0>  // b.first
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
  41df5c:	b403c001 	cbz	x1, 42575c <_PyEval_EvalFrameDefault+0x884c>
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
  41dfb0:	b4040ae0 	cbz	x0, 42610c <_PyEval_EvalFrameDefault+0x91fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3244
  41dfb4:	71000720 	subs	w0, w25, #0x1
  41dfb8:	54040a64 	b.mi	426104 <_PyEval_EvalFrameDefault+0x91f4>  // b.first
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
  41e04c:	3603c219 	tbz	w25, #0, 42588c <_PyEval_EvalFrameDefault+0x897c>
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
  41e09c:	b403fcc0 	cbz	x0, 426034 <_PyEval_EvalFrameDefault+0x9124>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  41e0a0:	71000720 	subs	w0, w25, #0x1
  41e0a4:	5403b584 	b.mi	425754 <_PyEval_EvalFrameDefault+0x8844>  // b.first
  41e0a8:	93407c02 	sxtw	x2, w0
  41e0ac:	7100101f 	cmp	w0, #0x4
  41e0b0:	54000129 	b.ls	41e0d4 <_PyEval_EvalFrameDefault+0x11c4>  // b.plast
  41e0b4:	91000c41 	add	x1, x2, #0x3
  41e0b8:	d1004387 	sub	x7, x28, #0x10
  41e0bc:	d37df021 	lsl	x1, x1, #3
  41e0c0:	8b010083 	add	x3, x4, x1
  41e0c4:	eb0300ff 	cmp	x7, x3
  41e0c8:	54000060 	b.eq	41e0d4 <_PyEval_EvalFrameDefault+0x11c4>  // b.none
  41e0cc:	14001fde 	b	426044 <_PyEval_EvalFrameDefault+0x9134>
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
  41e158:	b404017b 	cbz	x27, 426184 <_PyEval_EvalFrameDefault+0x9274>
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
  41e1a4:	b403e4e0 	cbz	x0, 425e40 <_PyEval_EvalFrameDefault+0x8f30>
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
  41e24c:	b403dec0 	cbz	x0, 425e24 <_PyEval_EvalFrameDefault+0x8f14>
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
  41e30c:	3403d6e4 	cbz	w4, 425de8 <_PyEval_EvalFrameDefault+0x8ed8>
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
  41e358:	b403d1c0 	cbz	x0, 425d90 <_PyEval_EvalFrameDefault+0x8e80>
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
  41e4b4:	b4038216 	cbz	x22, 4254f4 <_PyEval_EvalFrameDefault+0x85e4>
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
  41e538:	3503cc80 	cbnz	w0, 425ec8 <_PyEval_EvalFrameDefault+0x8fb8>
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
  41e608:	b403acc0 	cbz	x0, 425ba0 <_PyEval_EvalFrameDefault+0x8c90>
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
  41e624:	5403b2c0 	b.eq	425c7c <_PyEval_EvalFrameDefault+0x8d6c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3364
  41e628:	940104d2 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3365
  41e62c:	b403ae40 	cbz	x0, 425bf4 <_PyEval_EvalFrameDefault+0x8ce4>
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
  41e68c:	5403a761 	b.ne	425b78 <_PyEval_EvalFrameDefault+0x8c68>  // b.any
  41e690:	f9400801 	ldr	x1, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3392
  41e694:	93407f24 	sxtw	x4, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3391
  41e698:	eb01009f 	cmp	x4, x1
  41e69c:	5403a6e1 	b.ne	425b78 <_PyEval_EvalFrameDefault+0x8c68>  // b.any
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
  41e6bc:	b403a560 	cbz	x0, 425b68 <_PyEval_EvalFrameDefault+0x8c58>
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
  41e75c:	37fb9ee0 	tbnz	w0, #31, 425b38 <_PyEval_EvalFrameDefault+0x8c28>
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
  41e7cc:	37fbac00 	tbnz	w0, #31, 425d4c <_PyEval_EvalFrameDefault+0x8e3c>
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
  41e82c:	b4039ce0 	cbz	x0, 425bc8 <_PyEval_EvalFrameDefault+0x8cb8>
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
  41e8e0:	350397d8 	cbnz	w24, 425bd8 <_PyEval_EvalFrameDefault+0x8cc8>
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
  41e9a0:	b403bf9a 	cbz	x26, 426190 <_PyEval_EvalFrameDefault+0x9280>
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
  41ea10:	37fb9b9a 	tbnz	w26, #31, 425d80 <_PyEval_EvalFrameDefault+0x8e70>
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
  41eb08:	37fbaf60 	tbnz	w0, #31, 4260f4 <_PyEval_EvalFrameDefault+0x91e4>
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
  41ec4c:	37fbaa80 	tbnz	w0, #31, 42619c <_PyEval_EvalFrameDefault+0x928c>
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
  41ecc8:	3403a429 	cbz	w9, 42614c <_PyEval_EvalFrameDefault+0x923c>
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
  41ed58:	b4039a80 	cbz	x0, 4260a8 <_PyEval_EvalFrameDefault+0x9198>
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
  41ee50:	b4039341 	cbz	x1, 4260b8 <_PyEval_EvalFrameDefault+0x91a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3791 (discriminator 3)
  41ee54:	f9400040 	ldr	x0, [x2]
  41ee58:	d1000400 	sub	x0, x0, #0x1
  41ee5c:	f9000040 	str	x0, [x2]
  41ee60:	b4039440 	cbz	x0, 4260e8 <_PyEval_EvalFrameDefault+0x91d8>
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
  41ee84:	5403922c 	b.gt	4260c8 <_PyEval_EvalFrameDefault+0x91b8>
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
  41ef00:	37fb81a0 	tbnz	w0, #31, 425f34 <_PyEval_EvalFrameDefault+0x9024>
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
  41ef1c:	b4038060 	cbz	x0, 425f28 <_PyEval_EvalFrameDefault+0x9018>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3837 (discriminator 3)
  41ef20:	f9400360 	ldr	x0, [x27]
  41ef24:	d1000400 	sub	x0, x0, #0x1
  41ef28:	f9000360 	str	x0, [x27]
  41ef2c:	b4037e80 	cbz	x0, 425efc <_PyEval_EvalFrameDefault+0x8fec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3840 (discriminator 3)
  41ef30:	52800041 	mov	w1, #0x2                   	// #2
  41ef34:	52800120 	mov	w0, #0x9                   	// #9
  41ef38:	4b160021 	sub	w1, w1, w22
  41ef3c:	1ac12000 	lsl	w0, w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3841 (discriminator 3)
  41ef40:	b94083e1 	ldr	w1, [sp, #128]
  41ef44:	6a010000 	ands	w0, w0, w1
  41ef48:	54037ce1 	b.ne	425ee4 <_PyEval_EvalFrameDefault+0x8fd4>  // b.any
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
  41efe0:	b4032482 	cbz	x2, 425470 <_PyEval_EvalFrameDefault+0x8560>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3748 (discriminator 3)
  41efe4:	f9400020 	ldr	x0, [x1]
  41efe8:	d1000400 	sub	x0, x0, #0x1
  41efec:	f9000020 	str	x0, [x1]
  41eff0:	b40323a0 	cbz	x0, 425464 <_PyEval_EvalFrameDefault+0x8554>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3754 (discriminator 3)
  41eff4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3753 (discriminator 3)
  41eff8:	4b1b035a 	sub	w26, w26, w27
  41effc:	52800120 	mov	w0, #0x9                   	// #9
  41f000:	1ada2000 	lsl	w0, w0, w26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3754 (discriminator 3)
  41f004:	6a010000 	ands	w0, w0, w1
  41f008:	54032061 	b.ne	425414 <_PyEval_EvalFrameDefault+0x8504>  // b.any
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7437
  41f03c:	d0002381 	adrp	x1, 891000 <_PyRuntime+0x6868>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3942
  41f040:	8b39cc45 	add	x5, x2, w25, sxtw #3
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7437
  41f044:	f9400a80 	ldr	x0, [x20, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3942
  41f048:	f9400cbb 	ldr	x27, [x5, #24]
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7437
  41f04c:	91014021 	add	x1, x1, #0x50
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3941
  41f050:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3944
  41f054:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3941
  41f058:	f9001e98 	str	x24, [x20, #56]
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7437
  41f05c:	94010245 	bl	45f970 <PyObject_GetItem>
  41f060:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7438
  41f064:	b4030180 	cbz	x0, 425094 <_PyEval_EvalFrameDefault+0x8184>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7446
  41f068:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7444
  41f06c:	f9400e99 	ldr	x25, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7446
  41f070:	f942c421 	ldr	x1, [x1, #1416]
  41f074:	eb01001f 	cmp	x0, x1
  41f078:	5402f700 	b.eq	424f58 <_PyEval_EvalFrameDefault+0x8048>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7463
  41f07c:	d0001c21 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7461
  41f080:	f90093fb 	str	x27, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7462
  41f084:	f9400684 	ldr	x4, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7463
  41f088:	f100033f 	cmp	x25, #0x0
  41f08c:	910c4021 	add	x1, x1, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f090:	d28000a2 	mov	x2, #0x5                   	// #5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7463
  41f094:	9a990039 	csel	x25, x1, x25, eq	// eq = none
  41f098:	a912e7e4 	stp	x4, x25, [sp, #296]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f09c:	910483e1 	add	x1, sp, #0x120
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7465
  41f0a0:	a913ebf6 	stp	x22, x26, [sp, #312]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f0a4:	940172bf 	bl	47bba0 <_PyObject_FastCall>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7467
  41f0a8:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7466
  41f0ac:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7467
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
  41f110:	b4031fbb 	cbz	x27, 425504 <_PyEval_EvalFrameDefault+0x85f4>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7477
  41f144:	910483e2 	add	x2, sp, #0x120
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3979
  41f148:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3978
  41f14c:	f9001e98 	str	x24, [x20, #56]
  41f150:	91000b13 	add	x19, x24, #0x2
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7477
  41f154:	aa1a03e0 	mov	x0, x26
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3979
  41f158:	f90043e1 	str	x1, [sp, #128]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7477
  41f15c:	9402d46d 	bl	4d4310 <_PyObject_LookupAttr>
  41f160:	35000660 	cbnz	w0, 41f22c <_PyEval_EvalFrameDefault+0x231c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7483
  41f164:	d0002381 	adrp	x1, 891000 <_PyRuntime+0x6868>
  41f168:	aa1a03e0 	mov	x0, x26
  41f16c:	911ec021 	add	x1, x1, #0x7b0
  41f170:	9402d0f4 	bl	4d3540 <PyObject_GetAttr>
  41f174:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7484
  41f178:	b402f200 	cbz	x0, 424fb8 <_PyEval_EvalFrameDefault+0x80a8>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41f17c:	f9400402 	ldr	x2, [x0, #8]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  41f180:	f9405441 	ldr	x1, [x2, #168]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7487
  41f184:	36e31da1 	tbz	w1, #28, 425538 <_PyEval_EvalFrameDefault+0x8628>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7491
  41f188:	d0001280 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
  41f18c:	f94043e2 	ldr	x2, [sp, #128]
  41f190:	aa1b03e1 	mov	x1, x27
  41f194:	913a6000 	add	x0, x0, #0xe98
  41f198:	9404423a 	bl	52fa80 <PyUnicode_FromFormat>
  41f19c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7492
  41f1a0:	b4031ba0 	cbz	x0, 425514 <_PyEval_EvalFrameDefault+0x8604>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7496
  41f1a4:	940621eb 	bl	5a7950 <PyImport_GetModule>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7497
  41f1a8:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7496
  41f1ac:	f90093e0 	str	x0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7497
  41f1b0:	d1000421 	sub	x1, x1, #0x1
  41f1b4:	f90002c1 	str	x1, [x22]
  41f1b8:	b50000c1 	cbnz	x1, 41f1d0 <_PyEval_EvalFrameDefault+0x22c0>
  41f1bc:	f94006c1 	ldr	x1, [x22, #8]
  41f1c0:	aa1603e0 	mov	x0, x22
  41f1c4:	f9401821 	ldr	x1, [x1, #48]
  41f1c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7498
  41f1cc:	f94093e0 	ldr	x0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7498 (discriminator 3)
  41f1d0:	b4032380 	cbz	x0, 425640 <_PyEval_EvalFrameDefault+0x8730>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7501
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7501
  41f21c:	f9400761 	ldr	x1, [x27, #8]
  41f220:	aa1b03e0 	mov	x0, x27
  41f224:	f9401821 	ldr	x1, [x1, #48]
  41f228:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7502
  41f22c:	f94093e0 	ldr	x0, [sp, #288]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  41f230:	aa1c03f6 	mov	x22, x28
  41f234:	f80086c0 	str	x0, [x22], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3984
  41f238:	b4032140 	cbz	x0, 425660 <_PyEval_EvalFrameDefault+0x8750>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7667
  41f268:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3885
  41f26c:	f9001e98 	str	x24, [x20, #56]
  41f270:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3886
  41f274:	d1002396 	sub	x22, x28, #0x8
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7667
  41f278:	aa1903e1 	mov	x1, x25
  41f27c:	94055409 	bl	5742a0 <check_except_type_valid>
  41f280:	37fb11a0 	tbnz	w0, #31, 4254b4 <_PyEval_EvalFrameDefault+0x85a4>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  41f284:	f9400720 	ldr	x0, [x25, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  41f288:	f9405400 	ldr	x0, [x0, #168]
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7674
  41f28c:	36d30fa0 	tbz	w0, #26, 425480 <_PyEval_EvalFrameDefault+0x8570>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  41f290:	f9400b22 	ldr	x2, [x25, #16]
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7676
  41f294:	f100005f 	cmp	x2, #0x0
  41f298:	54000c8d 	b.le	41f428 <_PyEval_EvalFrameDefault+0x2518>
  41f29c:	d0001ba1 	adrp	x1, 795000 <property_methods+0x68>
  41f2a0:	d280001b 	mov	x27, #0x0                   	// #0
  41f2a4:	91006338 	add	x24, x25, #0x18
  41f2a8:	9131203a 	add	x26, x1, #0xc48
  41f2ac:	14000006 	b	41f2c4 <_PyEval_EvalFrameDefault+0x23b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7682
  41f2b0:	f94043e2 	ldr	x2, [sp, #128]
  41f2b4:	54030f41 	b.ne	42549c <_PyEval_EvalFrameDefault+0x858c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7676 (discriminator 2)
  41f2b8:	9100077b 	add	x27, x27, #0x1
  41f2bc:	eb1b005f 	cmp	x2, x27
  41f2c0:	54000b40 	b.eq	41f428 <_PyEval_EvalFrameDefault+0x2518>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7678
  41f2c4:	f87b7b00 	ldr	x0, [x24, x27, lsl #3]
  41f2c8:	f9400341 	ldr	x1, [x26]
  41f2cc:	f90043e2 	str	x2, [sp, #128]
  41f2d0:	940107b4 	bl	4611a0 <PyObject_IsSubclass>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7679
  41f2d4:	7100001f 	cmp	w0, #0x0
  41f2d8:	54fffeca 	b.ge	41f2b0 <_PyEval_EvalFrameDefault+0x23a0>  // b.tcont
  41f2dc:	14001876 	b	4254b4 <_PyEval_EvalFrameDefault+0x85a4>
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
  41f2f8:	37fb0800 	tbnz	w0, #31, 4253f8 <_PyEval_EvalFrameDefault+0x84e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3963
  41f2fc:	f9400e81 	ldr	x1, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3964
  41f300:	b4027ac1 	cbz	x1, 424258 <_PyEval_EvalFrameDefault+0x7348>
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
  41f340:	35035cda 	cbnz	w26, 425ed8 <_PyEval_EvalFrameDefault+0x8fc8>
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
  41f3d4:	37fb07fc 	tbnz	w28, #31, 4254d0 <_PyEval_EvalFrameDefault+0x85c0>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6652
  41f42c:	d0001c3b 	adrp	x27, 7a5000 <PyModuleDef_Type+0x190>
  41f430:	910c4360 	add	x0, x27, #0x310
  41f434:	eb00035f 	cmp	x26, x0
  41f438:	540312a0 	b.eq	42568c <_PyEval_EvalFrameDefault+0x877c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6659
  41f43c:	aa1903e1 	mov	x1, x25
  41f440:	aa1a03e0 	mov	x0, x26
  41f444:	9405d22b 	bl	593cf0 <PyErr_GivenExceptionMatches>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6661
  41f448:	d0001ba1 	adrp	x1, 795000 <property_methods+0x68>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6659
  41f44c:	34035940 	cbz	w0, 425f74 <_PyEval_EvalFrameDefault+0x9064>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  41f450:	f9400740 	ldr	x0, [x26, #8]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6661
  41f454:	f9462421 	ldr	x1, [x1, #3144]
PyObject_TypeCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:263
  41f458:	eb00003f 	cmp	x1, x0
  41f45c:	54035820 	b.eq	425f60 <_PyEval_EvalFrameDefault+0x9050>  // b.none
  41f460:	9403342c 	bl	4ec510 <PyType_IsSubtype>
  41f464:	350357e0 	cbnz	w0, 425f60 <_PyEval_EvalFrameDefault+0x9050>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6667 (discriminator 6)
  41f468:	aa1a03e1 	mov	x1, x26
  41f46c:	d2800020 	mov	x0, #0x1                   	// #1
  41f470:	940314b8 	bl	4e4750 <PyTuple_Pack>
  41f474:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6668 (discriminator 6)
  41f478:	b4035660 	cbz	x0, 425f44 <_PyEval_EvalFrameDefault+0x9034>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6671
  41f47c:	900012e0 	adrp	x0, 67b000 <_IO_stdin_used+0x25b40>
  41f480:	f90043e1 	str	x1, [sp, #128]
  41f484:	91178000 	add	x0, x0, #0x5e0
  41f488:	9401c2d2 	bl	48ffd0 <_PyExc_CreateExceptionGroup>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6672
  41f48c:	f94043e1 	ldr	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6671
  41f490:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6672
  41f494:	f9400024 	ldr	x4, [x1]
  41f498:	d1000480 	sub	x0, x4, #0x1
  41f49c:	f9000020 	str	x0, [x1]
  41f4a0:	b50000a0 	cbnz	x0, 41f4b4 <_PyEval_EvalFrameDefault+0x25a4>
  41f4a4:	f9400424 	ldr	x4, [x1, #8]
  41f4a8:	aa0103e0 	mov	x0, x1
  41f4ac:	f9401882 	ldr	x2, [x4, #48]
  41f4b0:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6673 (discriminator 3)
  41f4b4:	b4031218 	cbz	x24, 4256f4 <_PyEval_EvalFrameDefault+0x87e4>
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
  41f4d0:	b4031080 	cbz	x0, 4256e0 <_PyEval_EvalFrameDefault+0x87d0>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6678
  41f4d4:	d0001c20 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  41f4d8:	910c4016 	add	x22, x0, #0x310
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3906
  41f4dc:	d0001c20 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  41f4e0:	910c4000 	add	x0, x0, #0x310
  41f4e4:	eb00031f 	cmp	x24, x0
  41f4e8:	54030e40 	b.eq	4256b0 <_PyEval_EvalFrameDefault+0x87a0>  // b.none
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
  41f56c:	37fa6680 	tbnz	w0, #31, 42423c <_PyEval_EvalFrameDefault+0x732c>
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
  41f60c:	3402da21 	cbz	w1, 425150 <_PyEval_EvalFrameDefault+0x8240>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5286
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
  41f698:	3502d540 	cbnz	w0, 425140 <_PyEval_EvalFrameDefault+0x8230>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1196
  41f69c:	9101a300 	add	x0, x24, #0x68
  41f6a0:	b9400000 	ldr	w0, [x0]
  41f6a4:	350009e0 	cbnz	w0, 41f7e0 <_PyEval_EvalFrameDefault+0x28d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1213
  41f6a8:	f9404ab9 	ldr	x25, [x21, #144]
  41f6ac:	b502d719 	cbnz	x25, 42518c <_PyEval_EvalFrameDefault+0x827c>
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
  41f704:	3502d2a0 	cbnz	w0, 425158 <_PyEval_EvalFrameDefault+0x8248>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  41f708:	52800019 	mov	w25, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 6)
  41f70c:	9101e300 	add	x0, x24, #0x78
  41f710:	b9400004 	ldr	w4, [x0]
  41f714:	52800000 	mov	w0, #0x0                   	// #0
  41f718:	3502d304 	cbnz	w4, 425178 <_PyEval_EvalFrameDefault+0x8268>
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
  41f774:	5402cce0 	b.eq	425110 <_PyEval_EvalFrameDefault+0x8200>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4006
  41f778:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f77c:	91390000 	add	x0, x0, #0xe40
  41f780:	eb0002df 	cmp	x22, x0
  41f784:	5402ca20 	b.eq	4250c8 <_PyEval_EvalFrameDefault+0x81b8>  // b.none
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
  41f7b8:	5402d2ad 	b.le	42520c <_PyEval_EvalFrameDefault+0x82fc>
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
  41f7f4:	540373e1 	b.ne	426670 <_PyEval_EvalFrameDefault+0x9760>  // b.any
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
  41f848:	540352e0 	b.eq	4262a4 <_PyEval_EvalFrameDefault+0x9394>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4031
  41f84c:	b0001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  41f850:	91390000 	add	x0, x0, #0xe40
  41f854:	eb0002df 	cmp	x22, x0
  41f858:	540350e0 	b.eq	426274 <_PyEval_EvalFrameDefault+0x9364>  // b.none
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
  41f88c:	5403a1ad 	b.le	426cc0 <_PyEval_EvalFrameDefault+0x9db0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4025
  41f890:	aa1303f8 	mov	x24, x19
  41f894:	14001a7c 	b	426284 <_PyEval_EvalFrameDefault+0x9374>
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
  41f960:	b40245e1 	cbz	x1, 42421c <_PyEval_EvalFrameDefault+0x730c>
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
  41fa04:	b40250bb 	cbz	x27, 424418 <_PyEval_EvalFrameDefault+0x7508>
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
  41fb14:	35029c76 	cbnz	w22, 424ea0 <_PyEval_EvalFrameDefault+0x7f90>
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
  41fb4c:	54012c88 	b.hi	4220dc <_PyEval_EvalFrameDefault+0x51cc>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2314
  41fb50:	aa1803e2 	mov	x2, x24
  41fb54:	a97f0780 	ldp	x0, x1, [x28, #-16]
  41fb58:	9406a4c6 	bl	5c8e70 <_Py_Specialize_StoreSubscr>
  41fb5c:	37fb4ac0 	tbnz	w0, #31, 4264b4 <_PyEval_EvalFrameDefault+0x95a4>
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
  41fc08:	b4029460 	cbz	x0, 424e94 <_PyEval_EvalFrameDefault+0x7f84>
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
  41fca4:	35037536 	cbnz	w22, 426b48 <_PyEval_EvalFrameDefault+0x9c38>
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
  41fd08:	b40279ba 	cbz	x26, 424c3c <_PyEval_EvalFrameDefault+0x7d2c>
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
  41fd7c:	b4026ea0 	cbz	x0, 424b50 <_PyEval_EvalFrameDefault+0x7c40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1963 (discriminator 3)
  41fd80:	f9400340 	ldr	x0, [x26]
  41fd84:	d1000400 	sub	x0, x0, #0x1
  41fd88:	f9000340 	str	x0, [x26]
  41fd8c:	b4026dc0 	cbz	x0, 424b44 <_PyEval_EvalFrameDefault+0x7c34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1964 (discriminator 3)
  41fd90:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1965 (discriminator 3)
  41fd94:	b4026d16 	cbz	x22, 424b34 <_PyEval_EvalFrameDefault+0x7c24>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5211
  41fdc0:	f85e839b 	ldur	x27, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5207
  41fdc4:	91000b13 	add	x19, x24, #0x2
  41fdc8:	f9001e98 	str	x24, [x20, #56]
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  41fdcc:	9127a000 	add	x0, x0, #0x9e8
  41fdd0:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5213
  41fdd4:	f9400800 	ldr	x0, [x0, #16]
  41fdd8:	91406000 	add	x0, x0, #0x18, lsl #12
  41fddc:	f951b800 	ldr	x0, [x0, #9072]
  41fde0:	eb1b001f 	cmp	x0, x27
  41fde4:	54fec5c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5214 (discriminator 2)
  41fde8:	f85f039a 	ldur	x26, [x28, #-16]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770 (discriminator 2)
  41fdec:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 2)
  41fdf0:	f9405400 	ldr	x0, [x0, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5215 (discriminator 2)
  41fdf4:	36cec540 	tbz	w0, #25, 41d69c <_PyEval_EvalFrameDefault+0x78c>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142 (discriminator 2)
  41fdf8:	f9400b40 	ldr	x0, [x26, #16]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51 (discriminator 2)
  41fdfc:	f9401342 	ldr	x2, [x26, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5217 (discriminator 2)
  41fe00:	d1002396 	sub	x22, x28, #0x8
  41fe04:	f85f8381 	ldur	x1, [x28, #-8]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51 (discriminator 2)
  41fe08:	eb02001f 	cmp	x0, x2
  41fe0c:	5402838a 	b.ge	424e7c <_PyEval_EvalFrameDefault+0x7f6c>  // b.tcont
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5222
  41fe20:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5221
  41fe24:	d100639c 	sub	x28, x28, #0x18
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5222
  41fe28:	d1000400 	sub	x0, x0, #0x1
  41fe2c:	f9000340 	str	x0, [x26]
  41fe30:	b50000a0 	cbnz	x0, 41fe44 <_PyEval_EvalFrameDefault+0x2f34>
  41fe34:	f9400741 	ldr	x1, [x26, #8]
  41fe38:	aa1a03e0 	mov	x0, x26
  41fe3c:	f9401821 	ldr	x1, [x1, #48]
  41fe40:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5223 (discriminator 3)
  41fe44:	f9400360 	ldr	x0, [x27]
  41fe48:	d1000400 	sub	x0, x0, #0x1
  41fe4c:	f9000360 	str	x0, [x27]
  41fe50:	b50000a0 	cbnz	x0, 41fe64 <_PyEval_EvalFrameDefault+0x2f54>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5223
  41fe54:	f9400761 	ldr	x1, [x27, #8]
  41fe58:	aa1b03e0 	mov	x0, x27
  41fe5c:	f9401821 	ldr	x1, [x1, #48]
  41fe60:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5227 (discriminator 3)
  41fe64:	79402300 	ldrh	w0, [x24, #16]
  41fe68:	3943a3e2 	ldrb	w2, [sp, #232]
  41fe6c:	53087c19 	lsr	w25, w0, #8
  41fe70:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5225 (discriminator 3)
  41fe74:	91004318 	add	x24, x24, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5227 (discriminator 3)
  41fe78:	2a020000 	orr	w0, w0, w2
  41fe7c:	92401c03 	and	x3, x0, #0xff
  41fe80:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fe84:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41fe88:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5271
  41fe8c:	b0001ba1 	adrp	x1, 794000 <complex_as_number+0x30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41fe90:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41fe94:	4b190000 	sub	w0, w0, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5271
  41fe98:	911d4021 	add	x1, x1, #0x750
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41fe9c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  41fea0:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5268
  41fea4:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5270
  41fea8:	2a2003e2 	mvn	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41feac:	1a9f07e4 	cset	w4, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5269
  41feb0:	f862db9b 	ldr	x27, [x28, w2, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5267
  41feb4:	b90083e4 	str	w4, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5271
  41feb8:	f9400762 	ldr	x2, [x27, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5266
  41febc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5271
  41fec0:	eb01005f 	cmp	x2, x1
  41fec4:	54febec1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5272 (discriminator 2)
  41fec8:	f9401762 	ldr	x2, [x27, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5273 (discriminator 2)
  41fecc:	b9401041 	ldr	w1, [x2, #16]
  41fed0:	7102083f 	cmp	w1, #0x82
  41fed4:	54febe41 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5275 (discriminator 2)
  41fed8:	4b0003e1 	neg	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5276 (discriminator 2)
  41fedc:	f9400b68 	ldr	x8, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5275 (discriminator 2)
  41fee0:	f861db96 	ldr	x22, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5276 (discriminator 2)
  41fee4:	f94006c1 	ldr	x1, [x22, #8]
  41fee8:	eb08003f 	cmp	x1, x8
  41feec:	54febd81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5280 (discriminator 2)
  41fef0:	52800021 	mov	w1, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5279 (discriminator 2)
  41fef4:	5100041a 	sub	w26, w0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5281 (discriminator 2)
  41fef8:	f9400448 	ldr	x8, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5278 (discriminator 2)
  41fefc:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5280 (discriminator 2)
  41ff00:	4b000020 	sub	w0, w1, w0
  41ff04:	8b20cf9c 	add	x28, x28, w0, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5283 (discriminator 2)
  41ff08:	2a1a03e2 	mov	w2, w26
  41ff0c:	f9403be0 	ldr	x0, [sp, #112]
  41ff10:	b4000060 	cbz	x0, 41ff1c <_PyEval_EvalFrameDefault+0x300c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5283 (discriminator 1)
  41ff14:	f9400802 	ldr	x2, [x0, #16]
  41ff18:	4b020342 	sub	w2, w26, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5283 (discriminator 4)
  41ff1c:	f9403be3 	ldr	x3, [sp, #112]
  41ff20:	aa1c03e1 	mov	x1, x28
  41ff24:	93407c42 	sxtw	x2, w2
  41ff28:	aa1603e0 	mov	x0, x22
  41ff2c:	d63f0100 	blr	x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5289 (discriminator 4)
  41ff30:	d2800001 	mov	x1, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5283 (discriminator 4)
  41ff34:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5289 (discriminator 4)
  41ff38:	7100035f 	cmp	w26, #0x0
  41ff3c:	540001cd 	b.le	41ff74 <_PyEval_EvalFrameDefault+0x3064>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5290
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5289 (discriminator 3)
  41ff68:	91000421 	add	x1, x1, #0x1
  41ff6c:	6b01035f 	cmp	w26, w1
  41ff70:	54fffe8c 	b.gt	41ff40 <_PyEval_EvalFrameDefault+0x3030>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5292
  41ff74:	f94002c0 	ldr	x0, [x22]
  41ff78:	d1000400 	sub	x0, x0, #0x1
  41ff7c:	f90002c0 	str	x0, [x22]
  41ff80:	b50000a0 	cbnz	x0, 41ff94 <_PyEval_EvalFrameDefault+0x3084>
  41ff84:	f94006c1 	ldr	x1, [x22, #8]
  41ff88:	aa1603e0 	mov	x0, x22
  41ff8c:	f9401821 	ldr	x1, [x1, #48]
  41ff90:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5295 (discriminator 3)
  41ff94:	f9400360 	ldr	x0, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5293 (discriminator 3)
  41ff98:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5295 (discriminator 3)
  41ff9c:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5293 (discriminator 3)
  41ffa0:	5100083a 	sub	w26, w1, #0x2
  41ffa4:	8b3acf9c 	add	x28, x28, w26, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5294 (discriminator 3)
  41ffa8:	f81f8399 	stur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5295 (discriminator 3)
  41ffac:	f9000360 	str	x0, [x27]
  41ffb0:	b50000a0 	cbnz	x0, 41ffc4 <_PyEval_EvalFrameDefault+0x30b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5295
  41ffb4:	f9400761 	ldr	x1, [x27, #8]
  41ffb8:	aa1b03e0 	mov	x0, x27
  41ffbc:	f9401821 	ldr	x1, [x1, #48]
  41ffc0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5296 (discriminator 3)
  41ffc4:	b4027779 	cbz	x25, 424eb0 <_PyEval_EvalFrameDefault+0x7fa0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5299
  41ffc8:	f94037e0 	ldr	x0, [sp, #104]
  41ffcc:	91019000 	add	x0, x0, #0x64
  41ffd0:	b9400000 	ldr	w0, [x0]
  41ffd4:	35ffb3e0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5300 (discriminator 2)
  41ffd8:	79401f00 	ldrh	w0, [x24, #14]
  41ffdc:	3943a3e2 	ldrb	w2, [sp, #232]
  41ffe0:	53087c19 	lsr	w25, w0, #8
  41ffe4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5278 (discriminator 2)
  41ffe8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5286 (discriminator 2)
  41ffec:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5300 (discriminator 2)
  41fff0:	2a020000 	orr	w0, w0, w2
  41fff4:	92401c03 	and	x3, x0, #0xff
  41fff8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  41fffc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5306
  420000:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5303
  420004:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5306
  420008:	4b190000 	sub	w0, w0, w25
  42000c:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5303
  420010:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5306
  420014:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5307
  420018:	1a990724 	cinc	w4, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5308
  42001c:	7100049f 	cmp	w4, #0x1
  420020:	54feb3e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5309 (discriminator 2)
  420024:	f85f039a 	ldur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5310 (discriminator 2)
  420028:	90001ba0 	adrp	x0, 794000 <complex_as_number+0x30>
  42002c:	911d4000 	add	x0, x0, #0x750
  420030:	f9400741 	ldr	x1, [x26, #8]
  420034:	eb00003f 	cmp	x1, x0
  420038:	54feb321 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5312 (discriminator 2)
  42003c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5313 (discriminator 2)
  420040:	f9400b41 	ldr	x1, [x26, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5311 (discriminator 2)
  420044:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5313 (discriminator 2)
  420048:	f9400762 	ldr	x2, [x27, #8]
  42004c:	eb01005f 	cmp	x2, x1
  420050:	54feb261 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5314 (discriminator 2)
  420054:	b9401001 	ldr	w1, [x0, #16]
  420058:	7100103f 	cmp	w1, #0x4
  42005c:	54feb201 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  420060:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5317 (discriminator 2)
  420064:	f9400403 	ldr	x3, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5316 (discriminator 2)
  420068:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  42006c:	51000420 	sub	w0, w1, #0x1
  420070:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  420074:	7100003f 	cmp	w1, #0x0
  420078:	5403712d 	b.le	426e9c <_PyEval_EvalFrameDefault+0x9f8c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5323
  42007c:	d2800001 	mov	x1, #0x0                   	// #0
  420080:	aa1b03e0 	mov	x0, x27
  420084:	d63f0060 	blr	x3
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420088:	b94022a2 	ldr	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5326
  42008c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5323
  420090:	aa0003f6 	mov	x22, x0
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420094:	11000442 	add	w2, w2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5326
  420098:	d1000420 	sub	x0, x1, #0x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  42009c:	b90022a2 	str	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5326
  4200a0:	f9000360 	str	x0, [x27]
  4200a4:	b50000a0 	cbnz	x0, 4200b8 <_PyEval_EvalFrameDefault+0x31a8>
  4200a8:	f9400761 	ldr	x1, [x27, #8]
  4200ac:	aa1b03e0 	mov	x0, x27
  4200b0:	f9401821 	ldr	x1, [x1, #48]
  4200b4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5329 (discriminator 3)
  4200b8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5327 (discriminator 3)
  4200bc:	2a3903e5 	mvn	w5, w25
  4200c0:	8b25cf9c 	add	x28, x28, w5, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5328 (discriminator 3)
  4200c4:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5329 (discriminator 3)
  4200c8:	d1000400 	sub	x0, x0, #0x1
  4200cc:	f9000340 	str	x0, [x26]
  4200d0:	b50000a0 	cbnz	x0, 4200e4 <_PyEval_EvalFrameDefault+0x31d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5329
  4200d4:	f9400741 	ldr	x1, [x26, #8]
  4200d8:	aa1a03e0 	mov	x0, x26
  4200dc:	f9401821 	ldr	x1, [x1, #48]
  4200e0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5330 (discriminator 3)
  4200e4:	b40206f6 	cbz	x22, 4241c0 <_PyEval_EvalFrameDefault+0x72b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5333
  4200e8:	f94037e0 	ldr	x0, [sp, #104]
  4200ec:	91019000 	add	x0, x0, #0x64
  4200f0:	b9400000 	ldr	w0, [x0]
  4200f4:	35ffab00 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5334 (discriminator 2)
  4200f8:	79401f00 	ldrh	w0, [x24, #14]
  4200fc:	3943a3e2 	ldrb	w2, [sp, #232]
  420100:	53087c19 	lsr	w25, w0, #8
  420104:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5316 (discriminator 2)
  420108:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5334 (discriminator 2)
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
  420138:	54036aa0 	b.eq	426e8c <_PyEval_EvalFrameDefault+0x9f7c>  // b.none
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
  42018c:	54036660 	b.eq	426e58 <_PyEval_EvalFrameDefault+0x9f48>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4175
  420190:	90001b80 	adrp	x0, 790000 <kill@GLIBC_2.17>
  420194:	91388000 	add	x0, x0, #0xe20
  420198:	eb0002df 	cmp	x22, x0
  42019c:	540364a0 	b.eq	426e30 <_PyEval_EvalFrameDefault+0x9f20>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4179
  4201a0:	aa1603e0 	mov	x0, x22
  4201a4:	9402d2df 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4180
  4201a8:	7100001f 	cmp	w0, #0x0
  4201ac:	5402214d 	b.le	4245d4 <_PyEval_EvalFrameDefault+0x76c4>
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
  420220:	b7fb3080 	tbnz	x0, #63, 426830 <_PyEval_EvalFrameDefault+0x9920>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4216
  420224:	9402537f 	bl	4b5020 <PyLong_FromSsize_t>
  420228:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4217
  42022c:	b4032fa0 	cbz	x0, 426820 <_PyEval_EvalFrameDefault+0x9910>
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
  4202d8:	b40216fb 	cbz	x27, 4245b4 <_PyEval_EvalFrameDefault+0x76a4>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4964
  420548:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4960
  42054c:	f9001e98 	str	x24, [x20, #56]
  420550:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4964
  420554:	b5fe8a40 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4966 (discriminator 2)
  420558:	f85f0380 	ldur	x0, [x28, #-16]
  42055c:	d0001c5a 	adrp	x26, 7aa000 <EncodingMapType+0x28>
  420560:	9105c356 	add	x22, x26, #0x170
  420564:	eb16001f 	cmp	x0, x22
  420568:	54fe89a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4969 (discriminator 2)
  42056c:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4968 (discriminator 2)
  420570:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4970 (discriminator 2)
  420574:	aa1b03e0 	mov	x0, x27
  420578:	9402c84a 	bl	4d26a0 <PyObject_Str>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4971 (discriminator 2)
  42057c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4970 (discriminator 2)
  420580:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4971 (discriminator 2)
  420584:	d1000420 	sub	x0, x1, #0x1
  420588:	f9000360 	str	x0, [x27]
  42058c:	b50000a0 	cbnz	x0, 4205a0 <_PyEval_EvalFrameDefault+0x3690>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4971
  420590:	f9400761 	ldr	x1, [x27, #8]
  420594:	aa1b03e0 	mov	x0, x27
  420598:	f9401821 	ldr	x1, [x1, #48]
  42059c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4972 (discriminator 3)
  4205a0:	f940bb40 	ldr	x0, [x26, #368]
  4205a4:	d1000400 	sub	x0, x0, #0x1
  4205a8:	f900bb40 	str	x0, [x26, #368]
  4205ac:	b50000a0 	cbnz	x0, 4205c0 <_PyEval_EvalFrameDefault+0x36b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4972
  4205b0:	f94006c1 	ldr	x1, [x22, #8]
  4205b4:	aa1603e0 	mov	x0, x22
  4205b8:	f9401821 	ldr	x1, [x1, #48]
  4205bc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4974 (discriminator 3)
  4205c0:	f81e8399 	stur	x25, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4973 (discriminator 3)
  4205c4:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4975 (discriminator 3)
  4205c8:	b4026b99 	cbz	x25, 425338 <_PyEval_EvalFrameDefault+0x8428>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4978
  4205cc:	f94037e0 	ldr	x0, [sp, #104]
  4205d0:	91019000 	add	x0, x0, #0x64
  4205d4:	b9400000 	ldr	w0, [x0]
  4205d8:	35ff83e0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4979 (discriminator 2)
  4205dc:	79401f00 	ldrh	w0, [x24, #14]
  4205e0:	3943a3e2 	ldrb	w2, [sp, #232]
  4205e4:	53087c19 	lsr	w25, w0, #8
  4205e8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4968 (discriminator 2)
  4205ec:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4979 (discriminator 2)
  4205f0:	2a020000 	orr	w0, w0, w2
  4205f4:	92401c03 	and	x3, x0, #0xff
  4205f8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4205fc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4985
  420600:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4982
  420604:	f9001e98 	str	x24, [x20, #56]
  420608:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4985
  42060c:	b5fe8480 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4987 (discriminator 2)
  420610:	f85f0380 	ldur	x0, [x28, #-16]
  420614:	f0001c3a 	adrp	x26, 7a7000 <frozenset_methods+0x190>
  420618:	9126835a 	add	x26, x26, #0x9a0
  42061c:	eb1a001f 	cmp	x0, x26
  420620:	54fe83e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4990 (discriminator 2)
  420624:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4989 (discriminator 2)
  420628:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4991 (discriminator 2)
  42062c:	aa1b03e0 	mov	x0, x27
  420630:	94010508 	bl	461a50 <PySequence_Tuple>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4992 (discriminator 2)
  420634:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4991 (discriminator 2)
  420638:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4992 (discriminator 2)
  42063c:	d1000420 	sub	x0, x1, #0x1
  420640:	f9000360 	str	x0, [x27]
  420644:	b50000a0 	cbnz	x0, 420658 <_PyEval_EvalFrameDefault+0x3748>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4992
  420648:	f9400761 	ldr	x1, [x27, #8]
  42064c:	aa1b03e0 	mov	x0, x27
  420650:	f9401821 	ldr	x1, [x1, #48]
  420654:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4993 (discriminator 3)
  420658:	f9400340 	ldr	x0, [x26]
  42065c:	d1000400 	sub	x0, x0, #0x1
  420660:	f9000340 	str	x0, [x26]
  420664:	b50000a0 	cbnz	x0, 420678 <_PyEval_EvalFrameDefault+0x3768>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4993
  420668:	f9400741 	ldr	x1, [x26, #8]
  42066c:	aa1a03e0 	mov	x0, x26
  420670:	f9401821 	ldr	x1, [x1, #48]
  420674:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4995 (discriminator 3)
  420678:	f81e8396 	stur	x22, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4994 (discriminator 3)
  42067c:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4996 (discriminator 3)
  420680:	b4026236 	cbz	x22, 4252c4 <_PyEval_EvalFrameDefault+0x83b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4999
  420684:	f94037e0 	ldr	x0, [sp, #104]
  420688:	91019000 	add	x0, x0, #0x64
  42068c:	b9400000 	ldr	w0, [x0]
  420690:	35ff7e20 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5000 (discriminator 2)
  420694:	79401f00 	ldrh	w0, [x24, #14]
  420698:	3943a3e2 	ldrb	w2, [sp, #232]
  42069c:	53087c19 	lsr	w25, w0, #8
  4206a0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4989 (discriminator 2)
  4206a4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5000 (discriminator 2)
  4206a8:	2a020000 	orr	w0, w0, w2
  4206ac:	92401c03 	and	x3, x0, #0xff
  4206b0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4206b4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5004
  4206b8:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206bc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5006
  4206c0:	52800000 	mov	w0, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5004
  4206c4:	4b190021 	sub	w1, w1, w25
  4206c8:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5003
  4206cc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5004
  4206d0:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5006
  4206d4:	f9403be1 	ldr	x1, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5004
  4206d8:	1a9f07fa 	cset	w26, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5005
  4206dc:	1a990729 	cinc	w9, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5006
  4206e0:	b4000041 	cbz	x1, 4206e8 <_PyEval_EvalFrameDefault+0x37d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5006 (discriminator 1)
  4206e4:	b9401020 	ldr	w0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5007 (discriminator 4)
  4206e8:	2a2903e1 	mvn	w1, w9
  4206ec:	f861db96 	ldr	x22, [x28, w1, sxtw #3]
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770 (discriminator 4)
  4206f0:	f94006c1 	ldr	x1, [x22, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772 (discriminator 4)
  4206f4:	f9405421 	ldr	x1, [x1, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5008 (discriminator 4)
  4206f8:	36fe7d21 	tbz	w1, #31, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5010 (discriminator 2)
  4206fc:	f940cac8 	ldr	x8, [x22, #400]
  420700:	b4fe7ce8 	cbz	x8, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5015 (discriminator 2)
  420704:	4b000120 	sub	w0, w9, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420708:	4b0903e1 	neg	w1, w9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5014 (discriminator 2)
  42070c:	f9403be3 	ldr	x3, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420710:	8b21cf9c 	add	x28, x28, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5014 (discriminator 2)
  420714:	93407c02 	sxtw	x2, w0
  420718:	aa1c03e1 	mov	x1, x28
  42071c:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5013 (discriminator 2)
  420720:	b90073e9 	str	w9, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5014 (discriminator 2)
  420724:	d63f0100 	blr	x8
  420728:	b94073e9 	ldr	w9, [sp, #112]
  42072c:	aa1c03fb 	mov	x27, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5012 (discriminator 2)
  420730:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5014 (discriminator 2)
  420734:	aa0003f9 	mov	x25, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5018 (discriminator 2)
  420738:	8b29cf82 	add	x2, x28, w9, sxtw #3
  42073c:	7100013f 	cmp	w9, #0x0
  420740:	540001cd 	b.le	420778 <_PyEval_EvalFrameDefault+0x3868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5019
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5018 (discriminator 3)
  42076c:	9100237b 	add	x27, x27, #0x8
  420770:	eb02037f 	cmp	x27, x2
  420774:	54fffe81 	b.ne	420744 <_PyEval_EvalFrameDefault+0x3834>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5021
  420778:	f94002c0 	ldr	x0, [x22]
  42077c:	d1000400 	sub	x0, x0, #0x1
  420780:	f90002c0 	str	x0, [x22]
  420784:	b50000a0 	cbnz	x0, 420798 <_PyEval_EvalFrameDefault+0x3888>
  420788:	f94006c1 	ldr	x1, [x22, #8]
  42078c:	aa1603e0 	mov	x0, x22
  420790:	f9401821 	ldr	x1, [x1, #48]
  420794:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5022 (discriminator 3)
  420798:	51000740 	sub	w0, w26, #0x1
  42079c:	93407c00 	sxtw	x0, w0
  4207a0:	8b000f9c 	add	x28, x28, x0, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5023 (discriminator 3)
  4207a4:	f81f8399 	stur	x25, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5024 (discriminator 3)
  4207a8:	b4025d19 	cbz	x25, 425348 <_PyEval_EvalFrameDefault+0x8438>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5027
  4207ac:	f94037e0 	ldr	x0, [sp, #104]
  4207b0:	91019000 	add	x0, x0, #0x64
  4207b4:	b9400000 	ldr	w0, [x0]
  4207b8:	35ff74c0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5028 (discriminator 2)
  4207bc:	79401f00 	ldrh	w0, [x24, #14]
  4207c0:	3943a3e2 	ldrb	w2, [sp, #232]
  4207c4:	53087c19 	lsr	w25, w0, #8
  4207c8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5012 (discriminator 2)
  4207cc:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5016 (discriminator 2)
  4207d0:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5028 (discriminator 2)
  4207d4:	2a020000 	orr	w0, w0, w2
  4207d8:	92401c03 	and	x3, x0, #0xff
  4207dc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4207e0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5035
  4207e4:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5031
  4207e8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5035
  4207ec:	4b190000 	sub	w0, w0, w25
  4207f0:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5031
  4207f4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5035
  4207f8:	f100001f 	cmp	x0, #0x0
  4207fc:	1a9f07e0 	cset	w0, ne	// ne = any
  420800:	b90083e0 	str	w0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5036
  420804:	1a990724 	cinc	w4, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5037
  420808:	7100049f 	cmp	w4, #0x1
  42080c:	54fe7481 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5038 (discriminator 2)
  420810:	f85f039a 	ldur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5039 (discriminator 2)
  420814:	90001c20 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
  420818:	911fa000 	add	x0, x0, #0x7e8
  42081c:	f9400741 	ldr	x1, [x26, #8]
  420820:	eb00003f 	cmp	x1, x0
  420824:	54fe73c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  420828:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5040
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5042 (discriminator 2)
  420840:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  420844:	51000420 	sub	w0, w1, #0x1
  420848:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  42084c:	7100003f 	cmp	w1, #0x0
  420850:	5402524d 	b.le	425298 <_PyEval_EvalFrameDefault+0x8388>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5049
  420854:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5050
  420858:	f9400f40 	ldr	x0, [x26, #24]
  42085c:	aa1b03e1 	mov	x1, x27
  420860:	d63f00a0 	blr	x5
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420864:	b94022a3 	ldr	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5054
  420868:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5050
  42086c:	aa0003f6 	mov	x22, x0
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420870:	11000463 	add	w3, w3, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5054
  420874:	d1000420 	sub	x0, x1, #0x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  420878:	b90022a3 	str	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5054
  42087c:	f9000360 	str	x0, [x27]
  420880:	b50000a0 	cbnz	x0, 420894 <_PyEval_EvalFrameDefault+0x3984>
  420884:	f9400761 	ldr	x1, [x27, #8]
  420888:	aa1b03e0 	mov	x0, x27
  42088c:	f9401821 	ldr	x1, [x1, #48]
  420890:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5055 (discriminator 3)
  420894:	f9400340 	ldr	x0, [x26]
  420898:	d1000400 	sub	x0, x0, #0x1
  42089c:	f9000340 	str	x0, [x26]
  4208a0:	b50000a0 	cbnz	x0, 4208b4 <_PyEval_EvalFrameDefault+0x39a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5055
  4208a4:	f9400741 	ldr	x1, [x26, #8]
  4208a8:	aa1a03e0 	mov	x0, x26
  4208ac:	f9401821 	ldr	x1, [x1, #48]
  4208b0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5056 (discriminator 3)
  4208b4:	b94083e0 	ldr	w0, [sp, #128]
  4208b8:	5100081a 	sub	w26, w0, #0x2
  4208bc:	8b3acf9c 	add	x28, x28, w26, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5057 (discriminator 3)
  4208c0:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5058 (discriminator 3)
  4208c4:	b40232d6 	cbz	x22, 424f1c <_PyEval_EvalFrameDefault+0x800c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5061
  4208c8:	f94037e0 	ldr	x0, [sp, #104]
  4208cc:	91019000 	add	x0, x0, #0x64
  4208d0:	b9400000 	ldr	w0, [x0]
  4208d4:	35ff6c00 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5062 (discriminator 2)
  4208d8:	79401f00 	ldrh	w0, [x24, #14]
  4208dc:	3943a3e2 	ldrb	w2, [sp, #232]
  4208e0:	53087c19 	lsr	w25, w0, #8
  4208e4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5042 (discriminator 2)
  4208e8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5062 (discriminator 2)
  4208ec:	2a020000 	orr	w0, w0, w2
  4208f0:	92401c03 	and	x3, x0, #0xff
  4208f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4208f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  4208fc:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5072
  420900:	90001c20 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5065
  420904:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  420908:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5072
  42090c:	911fa000 	add	x0, x0, #0x7e8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  420910:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  420914:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5070
  420918:	1a990728 	cinc	w8, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  42091c:	2a2803e1 	mvn	w1, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  420920:	1a9f07e2 	cset	w2, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5071
  420924:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5069
  420928:	b90083e2 	str	w2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5072
  42092c:	f9400741 	ldr	x1, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5065
  420930:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5072
  420934:	eb00003f 	cmp	x1, x0
  420938:	54fe6b21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  42093c:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5073
  420940:	b9401001 	ldr	w1, [x0, #16]
  420944:	7102003f 	cmp	w1, #0x80
  420948:	54fe6aa1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5080
  42094c:	f9400405 	ldr	x5, [x0, #8]
  420950:	f9400f40 	ldr	x0, [x26, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5078
  420954:	4b0803fb 	neg	w27, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5080
  420958:	93407d02 	sxtw	x2, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5078
  42095c:	8b3bcf9b 	add	x27, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5080
  420960:	aa1b03e1 	mov	x1, x27
  420964:	b900bbe8 	str	w8, [sp, #184]
  420968:	aa1b03fc 	mov	x28, x27
  42096c:	d63f00a0 	blr	x5
PyCFunction_GET_SELF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  420970:	b940bbe8 	ldr	w8, [sp, #184]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5076
  420974:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5080
  420978:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5087
  42097c:	8b28cf79 	add	x25, x27, w8, sxtw #3
  420980:	7100011f 	cmp	w8, #0x0
  420984:	5400018d 	b.le	4209b4 <_PyEval_EvalFrameDefault+0x3aa4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5088
  420988:	f9400380 	ldr	x0, [x28]
  42098c:	f9400001 	ldr	x1, [x0]
  420990:	d1000421 	sub	x1, x1, #0x1
  420994:	f9000001 	str	x1, [x0]
  420998:	b5000081 	cbnz	x1, 4209a8 <_PyEval_EvalFrameDefault+0x3a98>
  42099c:	f9400401 	ldr	x1, [x0, #8]
  4209a0:	f9401821 	ldr	x1, [x1, #48]
  4209a4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5087 (discriminator 3)
  4209a8:	9100239c 	add	x28, x28, #0x8
  4209ac:	eb19039f 	cmp	x28, x25
  4209b0:	54fffec1 	b.ne	420988 <_PyEval_EvalFrameDefault+0x3a78>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5090
  4209b4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5092
  4209b8:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5090
  4209bc:	51000821 	sub	w1, w1, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5092
  4209c0:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5090
  4209c4:	8b21cf66 	add	x6, x27, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5091
  4209c8:	910020dc 	add	x28, x6, #0x8
  4209cc:	f821db76 	str	x22, [x27, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5092
  4209d0:	f9000340 	str	x0, [x26]
  4209d4:	b50000a0 	cbnz	x0, 4209e8 <_PyEval_EvalFrameDefault+0x3ad8>
  4209d8:	f9400741 	ldr	x1, [x26, #8]
  4209dc:	aa1a03e0 	mov	x0, x26
  4209e0:	f9401821 	ldr	x1, [x1, #48]
  4209e4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5093 (discriminator 3)
  4209e8:	b4025016 	cbz	x22, 4253e8 <_PyEval_EvalFrameDefault+0x84d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5101
  4209ec:	f94037e0 	ldr	x0, [sp, #104]
  4209f0:	91019000 	add	x0, x0, #0x64
  4209f4:	b9400000 	ldr	w0, [x0]
  4209f8:	35ff62e0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5102 (discriminator 2)
  4209fc:	79401f00 	ldrh	w0, [x24, #14]
  420a00:	3943a3e2 	ldrb	w2, [sp, #232]
  420a04:	53087c19 	lsr	w25, w0, #8
  420a08:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5076 (discriminator 2)
  420a0c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5102 (discriminator 2)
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
  420a34:	b4024921 	cbz	x1, 425358 <_PyEval_EvalFrameDefault+0x8448>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2454
  420a38:	f9400421 	ldr	x1, [x1, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2457
  420a3c:	b40248e1 	cbz	x1, 425358 <_PyEval_EvalFrameDefault+0x8448>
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
  420a6c:	b402d4d6 	cbz	x22, 426504 <_PyEval_EvalFrameDefault+0x95f4>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  420a70:	f94006c0 	ldr	x0, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2475
  420a74:	f9402801 	ldr	x1, [x0, #80]
  420a78:	b402d261 	cbz	x1, 4264c4 <_PyEval_EvalFrameDefault+0x95b4>
  420a7c:	f9400821 	ldr	x1, [x1, #16]
  420a80:	b402d221 	cbz	x1, 4264c4 <_PyEval_EvalFrameDefault+0x95b4>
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
  420ac8:	54024760 	b.eq	4253b4 <_PyEval_EvalFrameDefault+0x84a4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2504
  420acc:	f9402822 	ldr	x2, [x1, #80]
  420ad0:	b40222e2 	cbz	x2, 424f2c <_PyEval_EvalFrameDefault+0x801c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2505
  420ad4:	f9400842 	ldr	x2, [x2, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2508
  420ad8:	b40222a2 	cbz	x2, 424f2c <_PyEval_EvalFrameDefault+0x801c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2509
  420adc:	d63f0040 	blr	x2
  420ae0:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2510
  420ae4:	b402ff20 	cbz	x0, 426ac8 <_PyEval_EvalFrameDefault+0x9bb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2522
  420ae8:	9401e242 	bl	4993f0 <_PyCoro_GetAwaitableIter>
  420aec:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2523
  420af0:	b402fce0 	cbz	x0, 426a8c <_PyEval_EvalFrameDefault+0x9b7c>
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
  420b70:	37f9f7c0 	tbnz	w0, #31, 424a68 <_PyEval_EvalFrameDefault+0x7b58>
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
  420c3c:	b402fac1 	cbz	x1, 426b94 <_PyEval_EvalFrameDefault+0x9c84>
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
  420dc4:	b401e5b6 	cbz	x22, 424a78 <_PyEval_EvalFrameDefault+0x7b68>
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
  420dfc:	54014aa8 	b.hi	423750 <_PyEval_EvalFrameDefault+0x6840>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2147
  420e00:	aa1803e2 	mov	x2, x24
  420e04:	a97f0780 	ldp	x0, x1, [x28, #-16]
  420e08:	94069fb6 	bl	5c8ce0 <_Py_Specialize_BinarySubscr>
  420e0c:	37f9ebc0 	tbnz	w0, #31, 424b84 <_PyEval_EvalFrameDefault+0x7c74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2151
  420e10:	39400301 	ldrb	w1, [x24]
  420e14:	3943a3e3 	ldrb	w3, [sp, #232]
  420e18:	910442e0 	add	x0, x23, #0x110
  420e1c:	2a010063 	orr	w3, w3, w1
  420e20:	93407c63 	sxtw	x3, w3
  420e24:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  420e28:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5485
  420e2c:	f9001e98 	str	x24, [x20, #56]
  420e30:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5490
  420e34:	d2800018 	mov	x24, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5487
  420e38:	71000f3f 	cmp	w25, #0x3
  420e3c:	54000061 	b.ne	420e48 <_PyEval_EvalFrameDefault+0x3f38>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5488
  420e40:	f85f8398 	ldur	x24, [x28, #-8]
  420e44:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5491
  420e48:	a97f6f99 	ldp	x25, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5493
  420e4c:	aa1803e2 	mov	x2, x24
  420e50:	aa1b03e1 	mov	x1, x27
  420e54:	aa1903e0 	mov	x0, x25
  420e58:	9402fe8a 	bl	4e0880 <PySlice_New>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5494
  420e5c:	f9400321 	ldr	x1, [x25]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5493
  420e60:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5491
  420e64:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5494
  420e68:	d1000420 	sub	x0, x1, #0x1
  420e6c:	f9000320 	str	x0, [x25]
  420e70:	b50000a0 	cbnz	x0, 420e84 <_PyEval_EvalFrameDefault+0x3f74>
  420e74:	f9400721 	ldr	x1, [x25, #8]
  420e78:	aa1903e0 	mov	x0, x25
  420e7c:	f9401821 	ldr	x1, [x1, #48]
  420e80:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5495 (discriminator 3)
  420e84:	f9400360 	ldr	x0, [x27]
  420e88:	d1000400 	sub	x0, x0, #0x1
  420e8c:	f9000360 	str	x0, [x27]
  420e90:	b50000a0 	cbnz	x0, 420ea4 <_PyEval_EvalFrameDefault+0x3f94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5495
  420e94:	f9400761 	ldr	x1, [x27, #8]
  420e98:	aa1b03e0 	mov	x0, x27
  420e9c:	f9401821 	ldr	x1, [x1, #48]
  420ea0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5496 (discriminator 3)
  420ea4:	b4000138 	cbz	x24, 420ec8 <_PyEval_EvalFrameDefault+0x3fb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5496 (discriminator 1)
  420ea8:	f9400300 	ldr	x0, [x24]
  420eac:	d1000400 	sub	x0, x0, #0x1
  420eb0:	f9000300 	str	x0, [x24]
  420eb4:	b50000a0 	cbnz	x0, 420ec8 <_PyEval_EvalFrameDefault+0x3fb8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5496
  420eb8:	f9400701 	ldr	x1, [x24, #8]
  420ebc:	aa1803e0 	mov	x0, x24
  420ec0:	f9401821 	ldr	x1, [x1, #48]
  420ec4:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5497 (discriminator 5)
  420ec8:	f81f039a 	stur	x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5498 (discriminator 5)
  420ecc:	b403071a 	cbz	x26, 426fac <_PyEval_EvalFrameDefault+0xa09c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5500
  420ed0:	79400260 	ldrh	w0, [x19]
  420ed4:	3943a3e2 	ldrb	w2, [sp, #232]
  420ed8:	53087c19 	lsr	w25, w0, #8
  420edc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5491
  420ee0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5485
  420ee4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5500
  420ee8:	2a020000 	orr	w0, w0, w2
  420eec:	92401c03 	and	x3, x0, #0xff
  420ef0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  420ef4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5503
  420ef8:	f9001e98 	str	x24, [x20, #56]
  420efc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5509
  420f00:	12000722 	and	w2, w25, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5512
  420f04:	d2800018 	mov	x24, #0x0                   	// #0
  420f08:	36100079 	tbz	w25, #2, 420f14 <_PyEval_EvalFrameDefault+0x4004>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5512 (discriminator 1)
  420f0c:	f85f8398 	ldur	x24, [x28, #-8]
  420f10:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5513 (discriminator 4)
  420f14:	51000442 	sub	w2, w2, #0x1
  420f18:	f85f839b 	ldur	x27, [x28, #-8]
  420f1c:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5516 (discriminator 4)
  420f20:	7100085f 	cmp	w2, #0x2
  420f24:	54000208 	b.hi	420f64 <_PyEval_EvalFrameDefault+0x4054>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5532 (discriminator 4)
  420f28:	9124c2e3 	add	x3, x23, #0x930
  420f2c:	aa1b03e0 	mov	x0, x27
  420f30:	f8625862 	ldr	x2, [x3, w2, uxtw #3]
  420f34:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5533 (discriminator 4)
  420f38:	f9400362 	ldr	x2, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5532 (discriminator 4)
  420f3c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5533 (discriminator 4)
  420f40:	d1000440 	sub	x0, x2, #0x1
  420f44:	f9000360 	str	x0, [x27]
  420f48:	b50000a0 	cbnz	x0, 420f5c <_PyEval_EvalFrameDefault+0x404c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5533
  420f4c:	f9400762 	ldr	x2, [x27, #8]
  420f50:	aa1b03e0 	mov	x0, x27
  420f54:	f9401842 	ldr	x2, [x2, #48]
  420f58:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5534 (discriminator 3)
  420f5c:	aa1a03fb 	mov	x27, x26
  420f60:	b40302da 	cbz	x26, 426fb8 <_PyEval_EvalFrameDefault+0xa0a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5546
  420f64:	f9400762 	ldr	x2, [x27, #8]
  420f68:	d0001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
  420f6c:	f100031f 	cmp	x24, #0x0
  420f70:	9105c000 	add	x0, x0, #0x170
  420f74:	fa400040 	ccmp	x2, x0, #0x0, eq	// eq = none
  420f78:	54000300 	b.eq	420fd8 <_PyEval_EvalFrameDefault+0x40c8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5551
  420f7c:	aa1803e1 	mov	x1, x24
  420f80:	aa1b03e0 	mov	x0, x27
  420f84:	9400e4e3 	bl	45a310 <PyObject_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5552
  420f88:	f9400362 	ldr	x2, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5551
  420f8c:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5552
  420f90:	d1000440 	sub	x0, x2, #0x1
  420f94:	f9000360 	str	x0, [x27]
  420f98:	b50000a0 	cbnz	x0, 420fac <_PyEval_EvalFrameDefault+0x409c>
  420f9c:	f9400762 	ldr	x2, [x27, #8]
  420fa0:	aa1b03e0 	mov	x0, x27
  420fa4:	f9401842 	ldr	x2, [x2, #48]
  420fa8:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5553 (discriminator 3)
  420fac:	b4000138 	cbz	x24, 420fd0 <_PyEval_EvalFrameDefault+0x40c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5553 (discriminator 1)
  420fb0:	f9400300 	ldr	x0, [x24]
  420fb4:	d1000400 	sub	x0, x0, #0x1
  420fb8:	f9000300 	str	x0, [x24]
  420fbc:	b50000a0 	cbnz	x0, 420fd0 <_PyEval_EvalFrameDefault+0x40c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5553
  420fc0:	f9400702 	ldr	x2, [x24, #8]
  420fc4:	aa1803e0 	mov	x0, x24
  420fc8:	f9401841 	ldr	x1, [x2, #48]
  420fcc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5554 (discriminator 5)
  420fd0:	aa1a03fb 	mov	x27, x26
  420fd4:	b401929a 	cbz	x26, 424224 <_PyEval_EvalFrameDefault+0x7314>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5560
  420fd8:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5559
  420fdc:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5560
  420fe0:	53087c19 	lsr	w25, w0, #8
  420fe4:	910442e1 	add	x1, x23, #0x110
  420fe8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5503
  420fec:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5560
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
  421018:	5402fc00 	b.eq	426f98 <_PyEval_EvalFrameDefault+0xa088>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4079
  42101c:	f0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  421020:	91388000 	add	x0, x0, #0xe20
  421024:	eb0002df 	cmp	x22, x0
  421028:	5402fae0 	b.eq	426f84 <_PyEval_EvalFrameDefault+0xa074>  // b.none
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
  42105c:	54018ead 	b.le	424230 <_PyEval_EvalFrameDefault+0x7320>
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
  42109c:	5402da40 	b.eq	426be4 <_PyEval_EvalFrameDefault+0x9cd4>  // b.none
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
  421154:	b4017da1 	cbz	x1, 424108 <_PyEval_EvalFrameDefault+0x71f8>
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5652
  421194:	f9401280 	ldr	x0, [x20, #32]
  421198:	f9404be1 	ldr	x1, [sp, #144]
  42119c:	b940a805 	ldr	w5, [x0, #168]
  4211a0:	cb010301 	sub	x1, x24, x1
  4211a4:	9341fc21 	asr	x1, x1, #1
  4211a8:	6b0100bf 	cmp	w5, w1
  4211ac:	5400042d 	b.le	421230 <_PyEval_EvalFrameDefault+0x4320>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  4211b0:	79400300 	ldrh	w0, [x24]
  4211b4:	f00014a2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
  4211b8:	53087c01 	lsr	w1, w0, #8
  4211bc:	2a0103f9 	mov	w25, w1
  4211c0:	91384042 	add	x2, x2, #0xe10
  4211c4:	92401c00 	and	x0, x0, #0xff
  4211c8:	38606843 	ldrb	w3, [x2, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704
  4211cc:	910442e0 	add	x0, x23, #0x110
  4211d0:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4211d4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5715
  4211d8:	d0002481 	adrp	x1, 8b3000 <_PyRuntime+0x28868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5714
  4211dc:	3940031a 	ldrb	w26, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5715
  4211e0:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5718
  4211e4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5715
  4211e8:	f9417039 	ldr	x25, [x1, #736]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5718
  4211ec:	aa1803f3 	mov	x19, x24
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  4211f0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5715
  4211f4:	9405df0b 	bl	598e20 <_PyInterpreterFrame_GetLine>
  4211f8:	b0001281 	adrp	x1, 672000 <_IO_stdin_used+0x1cb40>
  4211fc:	2a0003e2 	mov	w2, w0
  421200:	2a1a03e3 	mov	w3, w26
  421204:	91030021 	add	x1, x1, #0xc0
  421208:	aa1903e0 	mov	x0, x25
  42120c:	97ffea3d 	bl	41bb00 <fprintf@plt>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5717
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
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5718
  42122c:	17ffef9d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5655
  421230:	79400302 	ldrh	w2, [x24]
  421234:	f00014b3 	adrp	x19, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  421238:	f9401e9b 	ldr	x27, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5654
  42123c:	aa1803e4 	mov	x4, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5655
  421240:	91384273 	add	x19, x19, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5654
  421244:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5655
  421248:	53087c41 	lsr	w1, w2, #8
  42124c:	92401c43 	and	x3, x2, #0xff
  421250:	38636a63 	ldrb	w3, [x19, x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5656
  421254:	71025c7f 	cmp	w3, #0x97
  421258:	5402ace0 	b.eq	4267f4 <_PyEval_EvalFrameDefault+0x98e4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5670
  42125c:	3943a3e2 	ldrb	w2, [sp, #232]
  421260:	340000a2 	cbz	w2, 421274 <_PyEval_EvalFrameDefault+0x4364>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5671 (discriminator 1)
  421264:	f94026b6 	ldr	x22, [x21, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5670 (discriminator 1)
  421268:	b4000076 	cbz	x22, 421274 <_PyEval_EvalFrameDefault+0x4364>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5671
  42126c:	b9402ea2 	ldr	w2, [x21, #44]
  421270:	3402cd22 	cbz	w2, 426c14 <_PyEval_EvalFrameDefault+0x9d04>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704 (discriminator 16)
  421274:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702 (discriminator 16)
  421278:	2a0103f9 	mov	w25, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704 (discriminator 16)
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
  421354:	b402c280 	cbz	x0, 426ba4 <_PyEval_EvalFrameDefault+0x9c94>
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
  4213a8:	b402a0a0 	cbz	x0, 4267bc <_PyEval_EvalFrameDefault+0x98ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4408
  4213ac:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4213b0:	aa1b03e0 	mov	x0, x27
  4213b4:	912a6021 	add	x1, x1, #0xa98
  4213b8:	940360c6 	bl	4f96d0 <_PyObject_LookupSpecial>
  4213bc:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4409
  4213c0:	b402ba80 	cbz	x0, 426b10 <_PyEval_EvalFrameDefault+0x9c00>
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
  4213fc:	365ab7a1 	tbz	w1, #11, 426af0 <_PyEval_EvalFrameDefault+0x9be0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:53
  421400:	f9401c00 	ldr	x0, [x0, #56]
  421404:	f8606b44 	ldr	x4, [x26, x0]
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:88
  421408:	b402b744 	cbz	x4, 426af0 <_PyEval_EvalFrameDefault+0x9be0>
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
  421458:	b4026ab6 	cbz	x22, 4261ac <_PyEval_EvalFrameDefault+0x929c>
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
  42155c:	b4029fa0 	cbz	x0, 426950 <_PyEval_EvalFrameDefault+0x9a40>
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
  4215b0:	b4029b40 	cbz	x0, 426918 <_PyEval_EvalFrameDefault+0x9a08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4372
  4215b4:	f0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4215b8:	aa1b03e0 	mov	x0, x27
  4215bc:	910c0021 	add	x1, x1, #0x300
  4215c0:	94036044 	bl	4f96d0 <_PyObject_LookupSpecial>
  4215c4:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4373
  4215c8:	b4029940 	cbz	x0, 4268f0 <_PyEval_EvalFrameDefault+0x99e0>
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
  421604:	365a9661 	tbz	w1, #11, 4268d0 <_PyEval_EvalFrameDefault+0x99c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:53
  421608:	f9401c00 	ldr	x0, [x0, #56]
  42160c:	f8606b44 	ldr	x4, [x26, x0]
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:88
  421610:	b4029604 	cbz	x4, 4268d0 <_PyEval_EvalFrameDefault+0x99c0>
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
  421660:	b402a6d6 	cbz	x22, 426b38 <_PyEval_EvalFrameDefault+0x9c28>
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
  4216b0:	54029ba0 	b.eq	426a24 <_PyEval_EvalFrameDefault+0x9b14>  // b.none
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
  4216f4:	b4029c56 	cbz	x22, 426a7c <_PyEval_EvalFrameDefault+0x9b6c>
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
  4217ac:	b402a040 	cbz	x0, 426bb4 <_PyEval_EvalFrameDefault+0x9ca4>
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
  4218d4:	b4016ee0 	cbz	x0, 4246b0 <_PyEval_EvalFrameDefault+0x77a0>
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
  421a18:	5400a8a8 	b.hi	422f2c <_PyEval_EvalFrameDefault+0x601c>  // b.pmore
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
  421a44:	37f986e0 	tbnz	w0, #31, 424b20 <_PyEval_EvalFrameDefault+0x7c10>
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
  421aec:	b4015de0 	cbz	x0, 4246a8 <_PyEval_EvalFrameDefault+0x7798>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4854
  421af0:	4b1b03f6 	neg	w22, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4861
  421af4:	91012000 	add	x0, x0, #0x48
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4854
  421af8:	8b36cf96 	add	x22, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4861
  421afc:	3400019b 	cbz	w27, 421b2c <_PyEval_EvalFrameDefault+0x4c1c>
  421b00:	53017f65 	lsr	w5, w27, #1
  421b04:	d2800001 	mov	x1, #0x0                   	// #0
  421b08:	340000c5 	cbz	w5, 421b20 <_PyEval_EvalFrameDefault+0x4c10>
  421b0c:	3ce16ac0 	ldr	q0, [x22, x1]
  421b10:	3ca16800 	str	q0, [x0, x1]
  421b14:	91004021 	add	x1, x1, #0x10
  421b18:	710004a5 	subs	w5, w5, #0x1
  421b1c:	54ffff81 	b.ne	421b0c <_PyEval_EvalFrameDefault+0x4bfc>  // b.any
  421b20:	3600007b 	tbz	w27, #0, 421b2c <_PyEval_EvalFrameDefault+0x4c1c>
  421b24:	f8616ac3 	ldr	x3, [x22, x1]
  421b28:	f8216803 	str	x3, [x0, x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4888
  421b2c:	b9404c40 	ldr	w0, [x2, #76]
  421b30:	6b00037f 	cmp	w27, w0
  421b34:	5400016a 	b.ge	421b60 <_PyEval_EvalFrameDefault+0x4c50>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4889
  421b38:	4b1b0002 	sub	w2, w0, w27
  421b3c:	52800001 	mov	w1, #0x0                   	// #0
  421b40:	8b3bcc80 	add	x0, x4, w27, sxtw #3
  421b44:	91012000 	add	x0, x0, #0x48
  421b48:	51000442 	sub	w2, w2, #0x1
  421b4c:	f9003fe4 	str	x4, [sp, #120]
  421b50:	91000442 	add	x2, x2, #0x1
  421b54:	d37df042 	lsl	x2, x2, #3
  421b58:	97ffec3a 	bl	41cc40 <memset@plt>
  421b5c:	f9403fe4 	ldr	x4, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4936
  421b60:	91002307 	add	x7, x24, #0x8
  421b64:	b94022a3 	ldr	w3, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4933
  421b68:	51000b40 	sub	w0, w26, #0x2
  421b6c:	8b20cec0 	add	x0, x22, w0, sxtw #3
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421b70:	cb190000 	sub	x0, x0, x25
  421b74:	9343fc00 	asr	x0, x0, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4936
  421b78:	f9001e87 	str	x7, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421b7c:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4938
  421b80:	f9007be4 	str	x4, [sp, #240]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4937
  421b84:	f9001894 	str	x20, [x4, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4939
  421b88:	aa0403f4 	mov	x20, x4
  421b8c:	17ffecfa 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421b90:	f9403fe1 	ldr	x1, [sp, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421b94:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421b98:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421b9c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2751
  421ba0:	f9400ca1 	ldr	x1, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2753
  421ba4:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421ba8:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421bac:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2755
  421bb0:	b40145a0 	cbz	x0, 424464 <_PyEval_EvalFrameDefault+0x7554>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2761
  421bb4:	f9400403 	ldr	x3, [x0, #8]
  421bb8:	90001c02 	adrp	x2, 7a1000 <list_methods+0x20>
  421bbc:	91260042 	add	x2, x2, #0x980
  421bc0:	eb02007f 	cmp	x3, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2762
  421bc4:	aa1a03e2 	mov	x2, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2761
  421bc8:	54014400 	b.eq	424448 <_PyEval_EvalFrameDefault+0x7538>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2764
  421bcc:	9400f85d 	bl	45fd40 <PyObject_SetItem>
  421bd0:	2a0003fb 	mov	w27, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2765
  421bd4:	f9400340 	ldr	x0, [x26]
  421bd8:	d1000400 	sub	x0, x0, #0x1
  421bdc:	f9000340 	str	x0, [x26]
  421be0:	b50000a0 	cbnz	x0, 421bf4 <_PyEval_EvalFrameDefault+0x4ce4>
  421be4:	f9400741 	ldr	x1, [x26, #8]
  421be8:	aa1a03e0 	mov	x0, x26
  421bec:	f9401821 	ldr	x1, [x1, #48]
  421bf0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2766 (discriminator 3)
  421bf4:	3501455b 	cbnz	w27, 42449c <_PyEval_EvalFrameDefault+0x758c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2768
  421bf8:	79400260 	ldrh	w0, [x19]
  421bfc:	3943a3e2 	ldrb	w2, [sp, #232]
  421c00:	53087c19 	lsr	w25, w0, #8
  421c04:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2752
  421c08:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2750
  421c0c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2768
  421c10:	2a020000 	orr	w0, w0, w2
  421c14:	92401c03 	and	x3, x0, #0xff
  421c18:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421c1c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2773
  421c20:	f9400e80 	ldr	x0, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2772
  421c24:	f9403fe1 	ldr	x1, [sp, #120]
  421c28:	8b39cc25 	add	x5, x1, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c2c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2772
  421c30:	f9400cb6 	ldr	x22, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c34:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2775
  421c38:	b40155a0 	cbz	x0, 4246ec <_PyEval_EvalFrameDefault+0x77dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2780
  421c3c:	aa1603e1 	mov	x1, x22
  421c40:	9400f8d0 	bl	45ff80 <PyObject_DelItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2781
  421c44:	350153e0 	cbnz	w0, 4246c0 <_PyEval_EvalFrameDefault+0x77b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2787
  421c48:	79400260 	ldrh	w0, [x19]
  421c4c:	3943a3e2 	ldrb	w2, [sp, #232]
  421c50:	53087c19 	lsr	w25, w0, #8
  421c54:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2771
  421c58:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2787
  421c5c:	2a020000 	orr	w0, w0, w2
  421c60:	92401c03 	and	x3, x0, #0xff
  421c64:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421c68:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2790
  421c6c:	91000b13 	add	x19, x24, #0x2
  421c70:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2792
  421c74:	f85f839a 	ldur	x26, [x28, #-8]
  421c78:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2793
  421c7c:	8b39cedc 	add	x28, x22, w25, sxtw #3
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6723
  421c80:	aa1a03e0 	mov	x0, x26
  421c84:	9400fe5f 	bl	461600 <PyObject_GetIter>
  421c88:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6724
  421c8c:	b4014620 	cbz	x0, 424550 <_PyEval_EvalFrameDefault+0x7640>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6715 (discriminator 1)
  421c90:	b90083ff 	str	wzr, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6735 (discriminator 1)
  421c94:	aa1c03fb 	mov	x27, x28
  421c98:	7100033f 	cmp	w25, #0x0
  421c9c:	5400010c 	b.gt	421cbc <_PyEval_EvalFrameDefault+0x4dac>
  421ca0:	14000029 	b	421d44 <_PyEval_EvalFrameDefault+0x4e34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6735
  421ca4:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6755
  421ca8:	f81f8f60 	str	x0, [x27, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6735
  421cac:	11000421 	add	w1, w1, #0x1
  421cb0:	b90083e1 	str	w1, [sp, #128]
  421cb4:	6b01033f 	cmp	w25, w1
  421cb8:	5400046d 	b.le	421d44 <_PyEval_EvalFrameDefault+0x4e34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6736
  421cbc:	aa1803e0 	mov	x0, x24
  421cc0:	94010218 	bl	462520 <PyIter_Next>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6737
  421cc4:	b5ffff00 	cbnz	x0, 421ca4 <_PyEval_EvalFrameDefault+0x4d94>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6739
  421cc8:	f94032a0 	ldr	x0, [x21, #96]
  421ccc:	b4014300 	cbz	x0, 42452c <_PyEval_EvalFrameDefault+0x761c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6798 (discriminator 1)
  421cd0:	b94083e0 	ldr	w0, [sp, #128]
  421cd4:	8b204f77 	add	x23, x27, w0, uxtw #3
  421cd8:	34000180 	cbz	w0, 421d08 <_PyEval_EvalFrameDefault+0x4df8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6799
  421cdc:	f9400360 	ldr	x0, [x27]
  421ce0:	f9400001 	ldr	x1, [x0]
  421ce4:	d1000421 	sub	x1, x1, #0x1
  421ce8:	f9000001 	str	x1, [x0]
  421cec:	b5000081 	cbnz	x1, 421cfc <_PyEval_EvalFrameDefault+0x4dec>
  421cf0:	f9400401 	ldr	x1, [x0, #8]
  421cf4:	f9401821 	ldr	x1, [x1, #48]
  421cf8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6798 (discriminator 3)
  421cfc:	9100237b 	add	x27, x27, #0x8
  421d00:	eb17037f 	cmp	x27, x23
  421d04:	54fffec1 	b.ne	421cdc <_PyEval_EvalFrameDefault+0x4dcc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6800
  421d08:	f9400300 	ldr	x0, [x24]
  421d0c:	d1000400 	sub	x0, x0, #0x1
  421d10:	f9000300 	str	x0, [x24]
  421d14:	b50000a0 	cbnz	x0, 421d28 <_PyEval_EvalFrameDefault+0x4e18>
  421d18:	f9400701 	ldr	x1, [x24, #8]
  421d1c:	aa1803e0 	mov	x0, x24
  421d20:	f9401821 	ldr	x1, [x1, #48]
  421d24:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  421d28:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  421d2c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  421d30:	d1000400 	sub	x0, x0, #0x1
  421d34:	f9000340 	str	x0, [x26]
  421d38:	b4014320 	cbz	x0, 42459c <_PyEval_EvalFrameDefault+0x768c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  421d3c:	f94032a0 	ldr	x0, [x21, #96]
  421d40:	17ffecd8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6760
  421d44:	aa1803e0 	mov	x0, x24
  421d48:	940101f6 	bl	462520 <PyIter_Next>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6761
  421d4c:	b4013ba0 	cbz	x0, 4244c0 <_PyEval_EvalFrameDefault+0x75b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6767
  421d50:	f9400002 	ldr	x2, [x0]
  421d54:	d1000442 	sub	x2, x2, #0x1
  421d58:	f9000002 	str	x2, [x0]
  421d5c:	b5000082 	cbnz	x2, 421d6c <_PyEval_EvalFrameDefault+0x4e5c>
  421d60:	f9400401 	ldr	x1, [x0, #8]
  421d64:	f9401821 	ldr	x1, [x1, #48]
  421d68:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6768 (discriminator 3)
  421d6c:	90001ba0 	adrp	x0, 795000 <property_methods+0x68>
  421d70:	90001282 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  421d74:	2a1903e3 	mov	w3, w25
  421d78:	f9462c01 	ldr	x1, [x0, #3160]
  421d7c:	9101a042 	add	x2, x2, #0x68
  421d80:	aa1503e0 	mov	x0, x21
  421d84:	9405cce3 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6771 (discriminator 3)
  421d88:	17ffffd2 	b	421cd0 <_PyEval_EvalFrameDefault+0x4dc0>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2807
  421d8c:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2804
  421d90:	f9001e98 	str	x24, [x20, #56]
  421d94:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2807
  421d98:	71003c1f 	cmp	w0, #0xf
  421d9c:	5400c0c8 	b.hi	4235b4 <_PyEval_EvalFrameDefault+0x66a4>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2810
  421da0:	f85f8380 	ldur	x0, [x28, #-8]
  421da4:	aa1803e1 	mov	x1, x24
  421da8:	2a1903e2 	mov	w2, w25
  421dac:	94069e05 	bl	5c95c0 <_Py_Specialize_UnpackSequence>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2811
  421db0:	39400301 	ldrb	w1, [x24]
  421db4:	3943a3e3 	ldrb	w3, [sp, #232]
  421db8:	910442e0 	add	x0, x23, #0x110
  421dbc:	2a010063 	orr	w3, w3, w1
  421dc0:	93407c63 	sxtw	x3, w3
  421dc4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  421dc8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5339
  421dcc:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5344
  421dd0:	f0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5337
  421dd4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5339
  421dd8:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5344
  421ddc:	911d4000 	add	x0, x0, #0x750
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5339
  421de0:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  421de4:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5340
  421de8:	1a990721 	cinc	w1, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5342
  421dec:	2a2103e2 	mvn	w2, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5339
  421df0:	1a9f07fb 	cset	w27, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5341
  421df4:	f862db9a 	ldr	x26, [x28, w2, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5344
  421df8:	f9400742 	ldr	x2, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5337
  421dfc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5344
  421e00:	eb00005f 	cmp	x2, x0
  421e04:	54fdc4c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5345 (discriminator 2)
  421e08:	f9401749 	ldr	x9, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5346 (discriminator 2)
  421e0c:	b9401120 	ldr	w0, [x9, #16]
  421e10:	7102001f 	cmp	w0, #0x80
  421e14:	54fdc441 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5347 (discriminator 2)
  421e18:	4b0103e0 	neg	w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5348 (discriminator 2)
  421e1c:	f9400b42 	ldr	x2, [x26, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5347 (discriminator 2)
  421e20:	f860db96 	ldr	x22, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5348 (discriminator 2)
  421e24:	f94006c0 	ldr	x0, [x22, #8]
  421e28:	eb02001f 	cmp	x0, x2
  421e2c:	54fdc381 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e30:	52800022 	mov	w2, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5353 (discriminator 2)
  421e34:	51000439 	sub	w25, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5355 (discriminator 2)
  421e38:	f9400525 	ldr	x5, [x9, #8]
  421e3c:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e40:	4b010041 	sub	w1, w2, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5355 (discriminator 2)
  421e44:	93407f22 	sxtw	x2, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5354 (discriminator 2)
  421e48:	8b21cf9c 	add	x28, x28, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5350 (discriminator 2)
  421e4c:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5355 (discriminator 2)
  421e50:	aa1c03e1 	mov	x1, x28
  421e54:	d63f00a0 	blr	x5
  421e58:	f90043e0 	str	x0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5358 (discriminator 2)
  421e5c:	d2800001 	mov	x1, #0x0                   	// #0
  421e60:	7100033f 	cmp	w25, #0x0
  421e64:	540001cd 	b.le	421e9c <_PyEval_EvalFrameDefault+0x4f8c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5359
  421e68:	f8617b80 	ldr	x0, [x28, x1, lsl #3]
  421e6c:	f9400002 	ldr	x2, [x0]
  421e70:	d1000442 	sub	x2, x2, #0x1
  421e74:	f9000002 	str	x2, [x0]
  421e78:	b50000c2 	cbnz	x2, 421e90 <_PyEval_EvalFrameDefault+0x4f80>
  421e7c:	f9400402 	ldr	x2, [x0, #8]
  421e80:	f9005fe1 	str	x1, [sp, #184]
  421e84:	f9401842 	ldr	x2, [x2, #48]
  421e88:	d63f0040 	blr	x2
  421e8c:	f9405fe1 	ldr	x1, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5358 (discriminator 3)
  421e90:	91000421 	add	x1, x1, #0x1
  421e94:	6b01033f 	cmp	w25, w1
  421e98:	54fffe8c 	b.gt	421e68 <_PyEval_EvalFrameDefault+0x4f58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5361
  421e9c:	f94002c0 	ldr	x0, [x22]
  421ea0:	d1000400 	sub	x0, x0, #0x1
  421ea4:	f90002c0 	str	x0, [x22]
  421ea8:	b50000a0 	cbnz	x0, 421ebc <_PyEval_EvalFrameDefault+0x4fac>
  421eac:	f94006c1 	ldr	x1, [x22, #8]
  421eb0:	aa1603e0 	mov	x0, x22
  421eb4:	f9401821 	ldr	x1, [x1, #48]
  421eb8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5364 (discriminator 3)
  421ebc:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363 (discriminator 3)
  421ec0:	f94043e1 	ldr	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5362 (discriminator 3)
  421ec4:	51000b7b 	sub	w27, w27, #0x2
  421ec8:	8b3bcf9c 	add	x28, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5364 (discriminator 3)
  421ecc:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5363 (discriminator 3)
  421ed0:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5364 (discriminator 3)
  421ed4:	f9000340 	str	x0, [x26]
  421ed8:	b50000a0 	cbnz	x0, 421eec <_PyEval_EvalFrameDefault+0x4fdc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5364
  421edc:	f9400741 	ldr	x1, [x26, #8]
  421ee0:	aa1a03e0 	mov	x0, x26
  421ee4:	f9401821 	ldr	x1, [x1, #48]
  421ee8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5365 (discriminator 3)
  421eec:	f94043e0 	ldr	x0, [sp, #128]
  421ef0:	b4012b20 	cbz	x0, 424454 <_PyEval_EvalFrameDefault+0x7544>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5368
  421ef4:	f94037e0 	ldr	x0, [sp, #104]
  421ef8:	91019000 	add	x0, x0, #0x64
  421efc:	b9400000 	ldr	w0, [x0]
  421f00:	35febaa0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5369 (discriminator 2)
  421f04:	79401f00 	ldrh	w0, [x24, #14]
  421f08:	3943a3e2 	ldrb	w2, [sp, #232]
  421f0c:	53087c19 	lsr	w25, w0, #8
  421f10:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5350 (discriminator 2)
  421f14:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5369 (discriminator 2)
  421f18:	2a020000 	orr	w0, w0, w2
  421f1c:	92401c03 	and	x3, x0, #0xff
  421f20:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421f24:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2371
  421f28:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2372
  421f2c:	f85f0f9b 	ldr	x27, [x28, #-16]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2370
  421f30:	91000b13 	add	x19, x24, #0x2
  421f34:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2376
  421f38:	aa1a03e1 	mov	x1, x26
  421f3c:	aa1b03e0 	mov	x0, x27
  421f40:	9400f810 	bl	45ff80 <PyObject_DelItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2377
  421f44:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2376
  421f48:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2377
  421f4c:	d1000420 	sub	x0, x1, #0x1
  421f50:	f9000360 	str	x0, [x27]
  421f54:	b50000a0 	cbnz	x0, 421f68 <_PyEval_EvalFrameDefault+0x5058>
  421f58:	f9400761 	ldr	x1, [x27, #8]
  421f5c:	aa1b03e0 	mov	x0, x27
  421f60:	f9401821 	ldr	x1, [x1, #48]
  421f64:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2378 (discriminator 3)
  421f68:	f9400340 	ldr	x0, [x26]
  421f6c:	d1000400 	sub	x0, x0, #0x1
  421f70:	f9000340 	str	x0, [x26]
  421f74:	b50000a0 	cbnz	x0, 421f88 <_PyEval_EvalFrameDefault+0x5078>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2378
  421f78:	f9400741 	ldr	x1, [x26, #8]
  421f7c:	aa1a03e0 	mov	x0, x26
  421f80:	f9401821 	ldr	x1, [x1, #48]
  421f84:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2379 (discriminator 3)
  421f88:	35017b76 	cbnz	w22, 424ef4 <_PyEval_EvalFrameDefault+0x7fe4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2381
  421f8c:	79400260 	ldrh	w0, [x19]
  421f90:	3943a3e2 	ldrb	w2, [sp, #232]
  421f94:	53087c19 	lsr	w25, w0, #8
  421f98:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2370
  421f9c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2381
  421fa0:	2a020000 	orr	w0, w0, w2
  421fa4:	92401c03 	and	x3, x0, #0xff
  421fa8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  421fac:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fb0:	d0002381 	adrp	x1, 893000 <_PyRuntime+0x8868>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385
  421fb4:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fb8:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384
  421fbc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fc0:	91030021 	add	x1, x1, #0xc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384
  421fc4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385
  421fc8:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2386
  421fcc:	9406b9c5 	bl	5d06e0 <_PySys_GetAttr>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2388
  421fd0:	b4017780 	cbz	x0, 424ec0 <_PyEval_EvalFrameDefault+0x7fb0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2394
  421fd4:	aa1a03e1 	mov	x1, x26
  421fd8:	940168ae 	bl	47c290 <PyObject_CallOneArg>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2395
  421fdc:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2394
  421fe0:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2395
  421fe4:	d1000420 	sub	x0, x1, #0x1
  421fe8:	f9000340 	str	x0, [x26]
  421fec:	b50000a0 	cbnz	x0, 422000 <_PyEval_EvalFrameDefault+0x50f0>
  421ff0:	f9400741 	ldr	x1, [x26, #8]
  421ff4:	aa1a03e0 	mov	x0, x26
  421ff8:	f9401821 	ldr	x1, [x1, #48]
  421ffc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2396 (discriminator 3)
  422000:	b402115b 	cbz	x27, 426228 <_PyEval_EvalFrameDefault+0x9318>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2398
  422004:	f9400360 	ldr	x0, [x27]
  422008:	d1000400 	sub	x0, x0, #0x1
  42200c:	f9000360 	str	x0, [x27]
  422010:	b50000a0 	cbnz	x0, 422024 <_PyEval_EvalFrameDefault+0x5114>
  422014:	f9400761 	ldr	x1, [x27, #8]
  422018:	aa1b03e0 	mov	x0, x27
  42201c:	f9401821 	ldr	x1, [x1, #48]
  422020:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2399 (discriminator 3)
  422024:	79400260 	ldrh	w0, [x19]
  422028:	3943a3e2 	ldrb	w2, [sp, #232]
  42202c:	53087c19 	lsr	w25, w0, #8
  422030:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2385 (discriminator 3)
  422034:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2384 (discriminator 3)
  422038:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2399 (discriminator 3)
  42203c:	2a020000 	orr	w0, w0, w2
  422040:	92401c03 	and	x3, x0, #0xff
  422044:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422048:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2402
  42204c:	f9001e98 	str	x24, [x20, #56]
  422050:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  422054:	7100073f 	cmp	w25, #0x1
  422058:	540210a0 	b.eq	42626c <_PyEval_EvalFrameDefault+0x935c>  // b.none
  42205c:	71000b3f 	cmp	w25, #0x2
  422060:	54020fc0 	b.eq	426258 <_PyEval_EvalFrameDefault+0x9348>  // b.none
  422064:	34020e99 	cbz	w25, 426234 <_PyEval_EvalFrameDefault+0x9324>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2417
  422068:	f0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42206c:	b0001ba1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  422070:	aa1503e0 	mov	x0, x21
  422074:	f943a021 	ldr	x1, [x1, #1856]
  422078:	9129e042 	add	x2, x2, #0xa78
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2419
  42207c:	aa1c03f6 	mov	x22, x28
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  422080:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2417
  422084:	9405cd47 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  422088:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2419
  42208c:	17ffec05 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2425
  422090:	aa1c03e6 	mov	x6, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422094:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2428
  422098:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2425
  42209c:	f85f8cd6 	ldr	x22, [x6, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2424
  4220a0:	f9001e98 	str	x24, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4220a4:	cb0000c6 	sub	x6, x6, x0
  4220a8:	9343fcc0 	asr	x0, x6, #3
  4220ac:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2428
  4220b0:	35021281 	cbnz	w1, 426300 <_PyEval_EvalFrameDefault+0x93f0>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4220b4:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2431
  4220b8:	39411280 	ldrb	w0, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4220bc:	11000422 	add	w2, w1, #0x1
  4220c0:	b90022a2 	str	w2, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2431
  4220c4:	36020fa0 	tbz	w0, #0, 4262b8 <_PyEval_EvalFrameDefault+0x93a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2440
  4220c8:	f9407fe0 	ldr	x0, [sp, #248]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2441
  4220cc:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2440
  4220d0:	f9001ea0 	str	x0, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2441
  4220d4:	39000001 	strb	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2444
  4220d8:	17ffed31 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2322
  4220dc:	51004000 	sub	w0, w0, #0x10
  4220e0:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2323
  4220e4:	17fff66d 	b	41fa98 <_PyEval_EvalFrameDefault+0x2b88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2627
  4220e8:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2626
  4220ec:	f9001e98 	str	x24, [x20, #56]
  4220f0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2629
  4220f4:	aa1603e0 	mov	x0, x22
  4220f8:	9401de1a 	bl	499960 <_PyAsyncGenValueWrapperNew>
  4220fc:	aa0003e1 	mov	x1, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2630
  422100:	b4021d20 	cbz	x0, 4264a4 <_PyEval_EvalFrameDefault+0x9594>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2634
  422104:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2633
  422108:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2634
  42210c:	d1000400 	sub	x0, x0, #0x1
  422110:	f90002c0 	str	x0, [x22]
  422114:	b50000a0 	cbnz	x0, 422128 <_PyEval_EvalFrameDefault+0x5218>
  422118:	f94006c1 	ldr	x1, [x22, #8]
  42211c:	aa1603e0 	mov	x0, x22
  422120:	f9401821 	ldr	x1, [x1, #48]
  422124:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2635 (discriminator 3)
  422128:	79400260 	ldrh	w0, [x19]
  42212c:	3943a3e2 	ldrb	w2, [sp, #232]
  422130:	53087c19 	lsr	w25, w0, #8
  422134:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2626 (discriminator 3)
  422138:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2635 (discriminator 3)
  42213c:	2a020000 	orr	w0, w0, w2
  422140:	92401c03 	and	x3, x0, #0xff
  422144:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422148:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2640
  42214c:	aa1c03e6 	mov	x6, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422150:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2641
  422154:	12800001 	mov	w1, #0xffffffff            	// #-1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2640
  422158:	f85f8cd6 	ldr	x22, [x6, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2641
  42215c:	381fb281 	sturb	w1, [x20, #-5]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  422160:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2638
  422164:	f9001e98 	str	x24, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422168:	cb0000c6 	sub	x6, x6, x0
  42216c:	9343fcc0 	asr	x0, x6, #3
  422170:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  422174:	35021701 	cbnz	w1, 426454 <_PyEval_EvalFrameDefault+0x9544>
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  422178:	b94022a0 	ldr	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2647 (discriminator 4)
  42217c:	f9407fe2 	ldr	x2, [sp, #248]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  422180:	11000400 	add	w0, w0, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2647 (discriminator 4)
  422184:	f9001ea2 	str	x2, [x21, #56]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123 (discriminator 4)
  422188:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2648 (discriminator 4)
  42218c:	39000041 	strb	w1, [x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2651 (discriminator 4)
  422190:	17ffed03 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2655
  422194:	f9403ea1 	ldr	x1, [x21, #120]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2657
  422198:	f85f8f82 	ldr	x2, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2654
  42219c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2656
  4221a0:	f9400020 	ldr	x0, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2654
  4221a4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2657
  4221a8:	f9000022 	str	x2, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658
  4221ac:	b4000100 	cbz	x0, 4221cc <_PyEval_EvalFrameDefault+0x52bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658 (discriminator 1)
  4221b0:	f9400001 	ldr	x1, [x0]
  4221b4:	d1000421 	sub	x1, x1, #0x1
  4221b8:	f9000001 	str	x1, [x0]
  4221bc:	b5000081 	cbnz	x1, 4221cc <_PyEval_EvalFrameDefault+0x52bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2658
  4221c0:	f9400401 	ldr	x1, [x0, #8]
  4221c4:	f9401821 	ldr	x1, [x1, #48]
  4221c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2659 (discriminator 5)
  4221cc:	79400260 	ldrh	w0, [x19]
  4221d0:	3943a3e2 	ldrb	w2, [sp, #232]
  4221d4:	53087c19 	lsr	w25, w0, #8
  4221d8:	910442e1 	add	x1, x23, #0x110
  4221dc:	aa1303f8 	mov	x24, x19
  4221e0:	2a020000 	orr	w0, w0, w2
  4221e4:	92401c03 	and	x3, x0, #0xff
  4221e8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4221ec:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5148
  4221f0:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5144
  4221f4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5148
  4221f8:	4b190000 	sub	w0, w0, w25
  4221fc:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5144
  422200:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5148
  422204:	f100001f 	cmp	x0, #0x0
  422208:	1a9f07f6 	cset	w22, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5149
  42220c:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5150
  422210:	7100041f 	cmp	w0, #0x1
  422214:	54fda441 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 2)
  422218:	90002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5151 (discriminator 2)
  42221c:	f85f0381 	ldur	x1, [x28, #-16]
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76 (discriminator 2)
  422220:	9127a000 	add	x0, x0, #0x9e8
  422224:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5153 (discriminator 2)
  422228:	f9400800 	ldr	x0, [x0, #16]
  42222c:	91406000 	add	x0, x0, #0x18, lsl #12
  422230:	f951b41b 	ldr	x27, [x0, #9064]
  422234:	eb01037f 	cmp	x27, x1
  422238:	54fda321 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5156 (discriminator 2)
  42223c:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5155 (discriminator 2)
  422240:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5157 (discriminator 2)
  422244:	aa1a03e0 	mov	x0, x26
  422248:	9400db9e 	bl	4590c0 <PyObject_Size>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5158 (discriminator 2)
  42224c:	b7f93c20 	tbnz	x0, #63, 4249d0 <_PyEval_EvalFrameDefault+0x7ac0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5161
  422250:	94024b74 	bl	4b5020 <PyLong_FromSsize_t>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5166
  422254:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5164
  422258:	51000ad6 	sub	w22, w22, #0x2
  42225c:	8b36cf9c 	add	x28, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5161
  422260:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5165
  422264:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5166
  422268:	d1000420 	sub	x0, x1, #0x1
  42226c:	f9000360 	str	x0, [x27]
  422270:	b50000a0 	cbnz	x0, 422284 <_PyEval_EvalFrameDefault+0x5374>
  422274:	f9400761 	ldr	x1, [x27, #8]
  422278:	aa1b03e0 	mov	x0, x27
  42227c:	f9401821 	ldr	x1, [x1, #48]
  422280:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5167 (discriminator 3)
  422284:	f9400340 	ldr	x0, [x26]
  422288:	d1000400 	sub	x0, x0, #0x1
  42228c:	f9000340 	str	x0, [x26]
  422290:	b50000a0 	cbnz	x0, 4222a4 <_PyEval_EvalFrameDefault+0x5394>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5167
  422294:	f9400741 	ldr	x1, [x26, #8]
  422298:	aa1a03e0 	mov	x0, x26
  42229c:	f9401821 	ldr	x1, [x1, #48]
  4222a0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5168 (discriminator 3)
  4222a4:	b4013bb6 	cbz	x22, 424a18 <_PyEval_EvalFrameDefault+0x7b08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5171
  4222a8:	79401f00 	ldrh	w0, [x24, #14]
  4222ac:	3943a3e2 	ldrb	w2, [sp, #232]
  4222b0:	53087c19 	lsr	w25, w0, #8
  4222b4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5155
  4222b8:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5171
  4222bc:	2a020000 	orr	w0, w0, w2
  4222c0:	92401c03 	and	x3, x0, #0xff
  4222c4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4222c8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5178
  4222cc:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5174
  4222d0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5178
  4222d4:	4b190000 	sub	w0, w0, w25
  4222d8:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  4222dc:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5179
  4222e0:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5180
  4222e4:	2a2003e1 	mvn	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5178
  4222e8:	1a9f07fb 	cset	w27, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5180
  4222ec:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5174
  4222f0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5181
  4222f4:	7100081f 	cmp	w0, #0x2
  4222f8:	54fd9d21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  4222fc:	90002340 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  422300:	9127a000 	add	x0, x0, #0x9e8
  422304:	f9400000 	ldr	x0, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5183
  422308:	f9400800 	ldr	x0, [x0, #16]
  42230c:	91406000 	add	x0, x0, #0x18, lsl #12
  422310:	f951b000 	ldr	x0, [x0, #9056]
  422314:	eb1a001f 	cmp	x0, x26
  422318:	54fd9c21 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5186 (discriminator 2)
  42231c:	a97f6782 	ldp	x2, x25, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5188 (discriminator 2)
  422320:	aa0203e0 	mov	x0, x2
  422324:	aa1903e1 	mov	x1, x25
  422328:	f90043e2 	str	x2, [sp, #128]
  42232c:	9400fb19 	bl	460f90 <PyObject_IsInstance>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5189 (discriminator 2)
  422330:	f94043e2 	ldr	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5186 (discriminator 2)
  422334:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5185 (discriminator 2)
  422338:	91003b13 	add	x19, x24, #0xe
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5189 (discriminator 2)
  42233c:	37f93280 	tbnz	w0, #31, 42498c <_PyEval_EvalFrameDefault+0x7a7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5193
  422340:	93407c00 	sxtw	x0, w0
  422344:	f90043e2 	str	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5196
  422348:	51000b7b 	sub	w27, w27, #0x2
  42234c:	8b3bcedc 	add	x28, x22, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5193
  422350:	94010338 	bl	463030 <PyBool_FromLong>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5198
  422354:	f94043e2 	ldr	x2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5193
  422358:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5198
  42235c:	f9400043 	ldr	x3, [x2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5197
  422360:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5198
  422364:	d1000460 	sub	x0, x3, #0x1
  422368:	f9000040 	str	x0, [x2]
  42236c:	b50000a0 	cbnz	x0, 422380 <_PyEval_EvalFrameDefault+0x5470>
  422370:	f9400443 	ldr	x3, [x2, #8]
  422374:	aa0203e0 	mov	x0, x2
  422378:	f9401862 	ldr	x2, [x3, #48]
  42237c:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5199 (discriminator 3)
  422380:	f9400320 	ldr	x0, [x25]
  422384:	d1000400 	sub	x0, x0, #0x1
  422388:	f9000320 	str	x0, [x25]
  42238c:	b50000a0 	cbnz	x0, 4223a0 <_PyEval_EvalFrameDefault+0x5490>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5199
  422390:	f9400722 	ldr	x2, [x25, #8]
  422394:	aa1903e0 	mov	x0, x25
  422398:	f9401841 	ldr	x1, [x2, #48]
  42239c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5200 (discriminator 3)
  4223a0:	f9400340 	ldr	x0, [x26]
  4223a4:	d1000400 	sub	x0, x0, #0x1
  4223a8:	f9000340 	str	x0, [x26]
  4223ac:	b50000a0 	cbnz	x0, 4223c0 <_PyEval_EvalFrameDefault+0x54b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5200
  4223b0:	f9400741 	ldr	x1, [x26, #8]
  4223b4:	aa1a03e0 	mov	x0, x26
  4223b8:	f9401821 	ldr	x1, [x1, #48]
  4223bc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5201 (discriminator 3)
  4223c0:	b40180d6 	cbz	x22, 4253d8 <_PyEval_EvalFrameDefault+0x84c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5204
  4223c4:	79401f00 	ldrh	w0, [x24, #14]
  4223c8:	3943a3e2 	ldrb	w2, [sp, #232]
  4223cc:	53087c19 	lsr	w25, w0, #8
  4223d0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5185
  4223d4:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5204
  4223d8:	2a020000 	orr	w0, w0, w2
  4223dc:	92401c03 	and	x3, x0, #0xff
  4223e0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4223e4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  4223e8:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5111
  4223ec:	d0001c00 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5105
  4223f0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  4223f4:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5111
  4223f8:	911fa000 	add	x0, x0, #0x7e8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  4223fc:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  422400:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5109
  422404:	1a990728 	cinc	w8, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  422408:	2a2803e1 	mvn	w1, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  42240c:	1a9f07e2 	cset	w2, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5110
  422410:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5108
  422414:	b90083e2 	str	w2, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5111
  422418:	f9400741 	ldr	x1, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5105
  42241c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5111
  422420:	eb00003f 	cmp	x1, x0
  422424:	54fd93c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
PyCFunction_GET_FLAGS():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:59
  422428:	f9400b40 	ldr	x0, [x26, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5112
  42242c:	b9401001 	ldr	w1, [x0, #16]
  422430:	7102083f 	cmp	w1, #0x82
  422434:	54fd9341 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5124
  422438:	f9403be1 	ldr	x1, [sp, #112]
PyCFunction_GET_FUNCTION():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:41
  42243c:	f9400405 	ldr	x5, [x0, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5116
  422440:	4b0803fb 	neg	w27, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5115
  422444:	91003b13 	add	x19, x24, #0xe
PyCFunction_GET_SELF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  422448:	f9400f40 	ldr	x0, [x26, #24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/methodobject.h:52
  42244c:	2a0803e2 	mov	w2, w8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5116
  422450:	8b3bcf9b 	add	x27, x28, w27, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5124
  422454:	b4000061 	cbz	x1, 422460 <_PyEval_EvalFrameDefault+0x5550>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5124 (discriminator 1)
  422458:	f9400822 	ldr	x2, [x1, #16]
  42245c:	4b020102 	sub	w2, w8, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5121 (discriminator 4)
  422460:	f9403be3 	ldr	x3, [sp, #112]
  422464:	93407c42 	sxtw	x2, w2
  422468:	aa1b03e1 	mov	x1, x27
  42246c:	b900bbe8 	str	w8, [sp, #184]
  422470:	d63f00a0 	blr	x5
  422474:	b940bbe8 	ldr	w8, [sp, #184]
  422478:	aa1b03fc 	mov	x28, x27
  42247c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5131 (discriminator 4)
  422480:	8b28cf79 	add	x25, x27, w8, sxtw #3
  422484:	7100011f 	cmp	w8, #0x0
  422488:	5400018d 	b.le	4224b8 <_PyEval_EvalFrameDefault+0x55a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5132
  42248c:	f9400380 	ldr	x0, [x28]
  422490:	f9400001 	ldr	x1, [x0]
  422494:	d1000421 	sub	x1, x1, #0x1
  422498:	f9000001 	str	x1, [x0]
  42249c:	b5000081 	cbnz	x1, 4224ac <_PyEval_EvalFrameDefault+0x559c>
  4224a0:	f9400401 	ldr	x1, [x0, #8]
  4224a4:	f9401821 	ldr	x1, [x1, #48]
  4224a8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5131 (discriminator 3)
  4224ac:	9100239c 	add	x28, x28, #0x8
  4224b0:	eb19039f 	cmp	x28, x25
  4224b4:	54fffec1 	b.ne	42248c <_PyEval_EvalFrameDefault+0x557c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5134
  4224b8:	b94083e1 	ldr	w1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5136
  4224bc:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5134
  4224c0:	51000821 	sub	w1, w1, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5136
  4224c4:	d1000400 	sub	x0, x0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5134
  4224c8:	8b21cf66 	add	x6, x27, w1, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5135
  4224cc:	910020dc 	add	x28, x6, #0x8
  4224d0:	f821db76 	str	x22, [x27, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5136
  4224d4:	f9000340 	str	x0, [x26]
  4224d8:	b50000a0 	cbnz	x0, 4224ec <_PyEval_EvalFrameDefault+0x55dc>
  4224dc:	f9400741 	ldr	x1, [x26, #8]
  4224e0:	aa1a03e0 	mov	x0, x26
  4224e4:	f9401821 	ldr	x1, [x1, #48]
  4224e8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5137 (discriminator 3)
  4224ec:	b40126b6 	cbz	x22, 4249c0 <_PyEval_EvalFrameDefault+0x7ab0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5140
  4224f0:	f94037e0 	ldr	x0, [sp, #104]
  4224f4:	91019000 	add	x0, x0, #0x64
  4224f8:	b9400000 	ldr	w0, [x0]
  4224fc:	35fe8aa0 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5141 (discriminator 2)
  422500:	79401f00 	ldrh	w0, [x24, #14]
  422504:	3943a3e2 	ldrb	w2, [sp, #232]
  422508:	53087c19 	lsr	w25, w0, #8
  42250c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5115 (discriminator 2)
  422510:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5128 (discriminator 2)
  422514:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5141 (discriminator 2)
  422518:	2a020000 	orr	w0, w0, w2
  42251c:	92401c03 	and	x3, x0, #0xff
  422520:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422524:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2035
  422528:	a97f5b9a 	ldp	x26, x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  42252c:	f9400741 	ldr	x1, [x26, #8]
  422530:	90001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2032
  422534:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  422538:	9105c000 	add	x0, x0, #0x170
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2032
  42253c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2036
  422540:	eb00003f 	cmp	x1, x0
  422544:	54fd8ac1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2037
  422548:	f94006c0 	ldr	x0, [x22, #8]
  42254c:	eb01001f 	cmp	x0, x1
  422550:	54fd8a61 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2039 (discriminator 2)
  422554:	aa1603e1 	mov	x1, x22
  422558:	aa1a03e0 	mov	x0, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2040 (discriminator 2)
  42255c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2039 (discriminator 2)
  422560:	9403e498 	bl	51b7c0 <PyUnicode_Concat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 2)
  422564:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2041 (discriminator 2)
  422568:	f81f8380 	stur	x0, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 2)
  42256c:	d1000420 	sub	x0, x1, #0x1
  422570:	f9000340 	str	x0, [x26]
  422574:	b401e460 	cbz	x0, 426200 <_PyEval_EvalFrameDefault+0x92f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2043 (discriminator 3)
  422578:	f94002c0 	ldr	x0, [x22]
  42257c:	d1000400 	sub	x0, x0, #0x1
  422580:	f90002c0 	str	x0, [x22]
  422584:	b401e380 	cbz	x0, 4261f4 <_PyEval_EvalFrameDefault+0x92e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2044 (discriminator 3)
  422588:	f85f8380 	ldur	x0, [x28, #-8]
  42258c:	b401e180 	cbz	x0, 4261bc <_PyEval_EvalFrameDefault+0x92ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2048
  422590:	79400b00 	ldrh	w0, [x24, #4]
  422594:	3943a3e2 	ldrb	w2, [sp, #232]
  422598:	53087c19 	lsr	w25, w0, #8
  42259c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2047
  4225a0:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2048
  4225a4:	2a020000 	orr	w0, w0, w2
  4225a8:	92401c03 	and	x3, x0, #0xff
  4225ac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4225b0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2054
  4225b4:	a97f6b81 	ldp	x1, x26, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225b8:	f9400422 	ldr	x2, [x1, #8]
  4225bc:	90001c40 	adrp	x0, 7aa000 <EncodingMapType+0x28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2051
  4225c0:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225c4:	9105c000 	add	x0, x0, #0x170
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2051
  4225c8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2055
  4225cc:	eb00005f 	cmp	x2, x0
  4225d0:	54fd8661 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2056
  4225d4:	f9400740 	ldr	x0, [x26, #8]
  4225d8:	eb02001f 	cmp	x0, x2
  4225dc:	54fd8601 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2060 (discriminator 2)
  4225e0:	39401700 	ldrb	w0, [x24, #5]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2061 (discriminator 2)
  4225e4:	8b000e96 	add	x22, x20, x0, lsl #3
  4225e8:	f94026c2 	ldr	x2, [x22, #72]
  4225ec:	eb01005f 	cmp	x2, x1
  4225f0:	54fd8561 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4225f4:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2060
  4225f8:	91002400 	add	x0, x0, #0x9
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  4225fc:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2076
  422600:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  422604:	8b000e80 	add	x0, x20, x0, lsl #3
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  422608:	d1000463 	sub	x3, x3, #0x1
  42260c:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2077
  422610:	94040c74 	bl	5257e0 <PyUnicode_Append>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2078
  422614:	f9400340 	ldr	x0, [x26]
  422618:	d1000400 	sub	x0, x0, #0x1
  42261c:	f9000340 	str	x0, [x26]
  422620:	b401dfe0 	cbz	x0, 42621c <_PyEval_EvalFrameDefault+0x930c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2079 (discriminator 3)
  422624:	f94026c0 	ldr	x0, [x22, #72]
  422628:	b401df20 	cbz	x0, 42620c <_PyEval_EvalFrameDefault+0x92fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2084
  42262c:	79400f00 	ldrh	w0, [x24, #6]
  422630:	3943a3e2 	ldrb	w2, [sp, #232]
  422634:	53087c19 	lsr	w25, w0, #8
  422638:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2083
  42263c:	91001b18 	add	x24, x24, #0x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2084
  422640:	2a020000 	orr	w0, w0, w2
  422644:	92401c03 	and	x3, x0, #0xff
  422648:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42264c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2090
  422650:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  422654:	f9400741 	ldr	x1, [x26, #8]
  422658:	90001be0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2087
  42265c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  422660:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2087
  422664:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2091
  422668:	eb00003f 	cmp	x1, x0
  42266c:	54fd8181 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2092
  422670:	f9400760 	ldr	x0, [x27, #8]
  422674:	eb01001f 	cmp	x0, x1
  422678:	54fd8121 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2094 (discriminator 2)
  42267c:	fd400b41 	ldr	d1, [x26, #16]
  422680:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2096 (discriminator 2)
  422684:	1e602820 	fadd	d0, d1, d0
  422688:	9401ee4a 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 2)
  42268c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2096 (discriminator 2)
  422690:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2097 (discriminator 2)
  422694:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 2)
  422698:	d1000420 	sub	x0, x1, #0x1
  42269c:	f9000360 	str	x0, [x27]
  4226a0:	b401da40 	cbz	x0, 4261e8 <_PyEval_EvalFrameDefault+0x92d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2099 (discriminator 3)
  4226a4:	f9400340 	ldr	x0, [x26]
  4226a8:	d1000400 	sub	x0, x0, #0x1
  4226ac:	f9000340 	str	x0, [x26]
  4226b0:	b401d960 	cbz	x0, 4261dc <_PyEval_EvalFrameDefault+0x92cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2100 (discriminator 3)
  4226b4:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2101 (discriminator 3)
  4226b8:	b401d8b6 	cbz	x22, 4261cc <_PyEval_EvalFrameDefault+0x92bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2105
  4226bc:	79400b00 	ldrh	w0, [x24, #4]
  4226c0:	3943a3e2 	ldrb	w2, [sp, #232]
  4226c4:	53087c19 	lsr	w25, w0, #8
  4226c8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2104
  4226cc:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2105
  4226d0:	2a020000 	orr	w0, w0, w2
  4226d4:	92401c03 	and	x3, x0, #0xff
  4226d8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4226dc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2111
  4226e0:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226e4:	f9400741 	ldr	x1, [x26, #8]
  4226e8:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2108
  4226ec:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226f0:	91078000 	add	x0, x0, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2108
  4226f4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2112
  4226f8:	eb00003f 	cmp	x1, x0
  4226fc:	54fd7d01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2113
  422700:	f9400760 	ldr	x0, [x27, #8]
  422704:	eb01001f 	cmp	x0, x1
  422708:	54fd7ca1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2115 (discriminator 2)
  42270c:	aa1b03e1 	mov	x1, x27
  422710:	aa1a03e0 	mov	x0, x26
  422714:	9402532f 	bl	4b73d0 <_PyLong_Add>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 2)
  422718:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2115 (discriminator 2)
  42271c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2116 (discriminator 2)
  422720:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 2)
  422724:	d1000420 	sub	x0, x1, #0x1
  422728:	f9000360 	str	x0, [x27]
  42272c:	b4011700 	cbz	x0, 424a0c <_PyEval_EvalFrameDefault+0x7afc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2118 (discriminator 3)
  422730:	f9400340 	ldr	x0, [x26]
  422734:	d1000400 	sub	x0, x0, #0x1
  422738:	f9000340 	str	x0, [x26]
  42273c:	b4011520 	cbz	x0, 4249e0 <_PyEval_EvalFrameDefault+0x7ad0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2119 (discriminator 3)
  422740:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2120 (discriminator 3)
  422744:	b4011556 	cbz	x22, 4249ec <_PyEval_EvalFrameDefault+0x7adc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2124
  422748:	79400b00 	ldrh	w0, [x24, #4]
  42274c:	3943a3e2 	ldrb	w2, [sp, #232]
  422750:	53087c19 	lsr	w25, w0, #8
  422754:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2123
  422758:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2124
  42275c:	2a020000 	orr	w0, w0, w2
  422760:	92401c03 	and	x3, x0, #0xff
  422764:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422768:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1996
  42276c:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  422770:	f9400741 	ldr	x1, [x26, #8]
  422774:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1993
  422778:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  42277c:	91078000 	add	x0, x0, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1993
  422780:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1997
  422784:	eb00003f 	cmp	x1, x0
  422788:	54fd78a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1998 (discriminator 2)
  42278c:	f9400760 	ldr	x0, [x27, #8]
  422790:	eb01001f 	cmp	x0, x1
  422794:	54fd7841 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2000 (discriminator 2)
  422798:	aa1b03e1 	mov	x1, x27
  42279c:	aa1a03e0 	mov	x0, x26
  4227a0:	94025428 	bl	4b7840 <_PyLong_Subtract>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 2)
  4227a4:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2000 (discriminator 2)
  4227a8:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2001 (discriminator 2)
  4227ac:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 2)
  4227b0:	d1000420 	sub	x0, x1, #0x1
  4227b4:	f9000360 	str	x0, [x27]
  4227b8:	b4012580 	cbz	x0, 424c68 <_PyEval_EvalFrameDefault+0x7d58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2003 (discriminator 3)
  4227bc:	f9400340 	ldr	x0, [x26]
  4227c0:	d1000400 	sub	x0, x0, #0x1
  4227c4:	f9000340 	str	x0, [x26]
  4227c8:	b40124a0 	cbz	x0, 424c5c <_PyEval_EvalFrameDefault+0x7d4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2004 (discriminator 3)
  4227cc:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2005 (discriminator 3)
  4227d0:	b40123f6 	cbz	x22, 424c4c <_PyEval_EvalFrameDefault+0x7d3c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2009
  4227d4:	79400b00 	ldrh	w0, [x24, #4]
  4227d8:	3943a3e2 	ldrb	w2, [sp, #232]
  4227dc:	53087c19 	lsr	w25, w0, #8
  4227e0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2008
  4227e4:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2009
  4227e8:	2a020000 	orr	w0, w0, w2
  4227ec:	92401c03 	and	x3, x0, #0xff
  4227f0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4227f4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1975
  4227f8:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  4227fc:	f9400741 	ldr	x1, [x26, #8]
  422800:	90001be0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1972
  422804:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  422808:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1972
  42280c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1976
  422810:	eb00003f 	cmp	x1, x0
  422814:	54fd7441 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1977 (discriminator 2)
  422818:	f9400760 	ldr	x0, [x27, #8]
  42281c:	eb01001f 	cmp	x0, x1
  422820:	54fd73e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1979 (discriminator 2)
  422824:	fd400b41 	ldr	d1, [x26, #16]
  422828:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1981 (discriminator 2)
  42282c:	1e600820 	fmul	d0, d1, d0
  422830:	9401ede0 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 2)
  422834:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1981 (discriminator 2)
  422838:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1982 (discriminator 2)
  42283c:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 2)
  422840:	d1000420 	sub	x0, x1, #0x1
  422844:	f9000360 	str	x0, [x27]
  422848:	b4011900 	cbz	x0, 424b68 <_PyEval_EvalFrameDefault+0x7c58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1984 (discriminator 3)
  42284c:	f9400340 	ldr	x0, [x26]
  422850:	d1000400 	sub	x0, x0, #0x1
  422854:	f9000340 	str	x0, [x26]
  422858:	b4011820 	cbz	x0, 424b5c <_PyEval_EvalFrameDefault+0x7c4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1985 (discriminator 3)
  42285c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1986 (discriminator 3)
  422860:	b40118b6 	cbz	x22, 424b74 <_PyEval_EvalFrameDefault+0x7c64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1990
  422864:	79400b00 	ldrh	w0, [x24, #4]
  422868:	3943a3e2 	ldrb	w2, [sp, #232]
  42286c:	53087c19 	lsr	w25, w0, #8
  422870:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1989
  422874:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1990
  422878:	2a020000 	orr	w0, w0, w2
  42287c:	92401c03 	and	x3, x0, #0xff
  422880:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422884:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5592
  422888:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5589
  42288c:	f9001e98 	str	x24, [x20, #56]
  422890:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5592
  422894:	71003c1f 	cmp	w0, #0xf
  422898:	54000448 	b.hi	422920 <_PyEval_EvalFrameDefault+0x5a10>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5596
  42289c:	2a1903e3 	mov	w3, w25
  4228a0:	91012284 	add	x4, x20, #0x48
  4228a4:	aa1803e2 	mov	x2, x24
  4228a8:	a97f0780 	ldp	x0, x1, [x28, #-16]
  4228ac:	94069a85 	bl	5c92c0 <_Py_Specialize_BinaryOp>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5597
  4228b0:	39400301 	ldrb	w1, [x24]
  4228b4:	3943a3e3 	ldrb	w3, [sp, #232]
  4228b8:	910442e0 	add	x0, x23, #0x110
  4228bc:	2a010063 	orr	w3, w3, w1
  4228c0:	93407c63 	sxtw	x3, w3
  4228c4:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4228c8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5617
  4228cc:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5620
  4228d0:	d00014a2 	adrp	x2, 6b8000 <builtin___import____doc__+0x200>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5617
  4228d4:	53087c03 	lsr	w3, w0, #8
  4228d8:	2a192079 	orr	w25, w3, w25, lsl #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5620
  4228dc:	91384042 	add	x2, x2, #0xe10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5628
  4228e0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5614
  4228e4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5628
  4228e8:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5620
  4228ec:	92401c00 	and	x0, x0, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5628
  4228f0:	38606843 	ldrb	w3, [x2, x0]
  4228f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4228f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5635
  4228fc:	79400701 	ldrh	w1, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5637
  422900:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5636
  422904:	53185f25 	lsl	w5, w25, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5631
  422908:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5637
  42290c:	91000b18 	add	x24, x24, #0x2
  422910:	92401c23 	and	x3, x1, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5636
  422914:	2a4120b9 	orr	w25, w5, w1, lsr #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5637
  422918:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  42291c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5601
  422920:	51004000 	sub	w0, w0, #0x10
  422924:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5573
  422928:	f85f8f9a 	ldr	x26, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5578
  42292c:	912542e0 	add	x0, x23, #0x950
  422930:	f879d802 	ldr	x2, [x0, w25, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5574
  422934:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5578
  422938:	aa1a03e1 	mov	x1, x26
  42293c:	aa1b03e0 	mov	x0, x27
  422940:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5579
  422944:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5578
  422948:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5579
  42294c:	d1000420 	sub	x0, x1, #0x1
  422950:	f9000360 	str	x0, [x27]
  422954:	b50000a0 	cbnz	x0, 422968 <_PyEval_EvalFrameDefault+0x5a58>
  422958:	f9400761 	ldr	x1, [x27, #8]
  42295c:	aa1b03e0 	mov	x0, x27
  422960:	f9401821 	ldr	x1, [x1, #48]
  422964:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5580 (discriminator 3)
  422968:	f9400340 	ldr	x0, [x26]
  42296c:	d1000400 	sub	x0, x0, #0x1
  422970:	f9000340 	str	x0, [x26]
  422974:	b50000a0 	cbnz	x0, 422988 <_PyEval_EvalFrameDefault+0x5a78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5580
  422978:	f9400741 	ldr	x1, [x26, #8]
  42297c:	aa1a03e0 	mov	x0, x26
  422980:	f9401821 	ldr	x1, [x1, #48]
  422984:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5581 (discriminator 3)
  422988:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5582 (discriminator 3)
  42298c:	b400bef6 	cbz	x22, 424168 <_PyEval_EvalFrameDefault+0x7258>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5586
  422990:	79400660 	ldrh	w0, [x19, #2]
  422994:	3943a3e2 	ldrb	w2, [sp, #232]
  422998:	53087c19 	lsr	w25, w0, #8
  42299c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5585
  4229a0:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5586
  4229a4:	2a020000 	orr	w0, w0, w2
  4229a8:	92401c03 	and	x3, x0, #0xff
  4229ac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4229b0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2212
  4229b4:	f85f0396 	ldur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229b8:	f0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2210
  4229bc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229c0:	91260000 	add	x0, x0, #0x980
  4229c4:	f94006c1 	ldr	x1, [x22, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2210
  4229c8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2213
  4229cc:	eb00003f 	cmp	x1, x0
  4229d0:	54fd6661 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2215 (discriminator 2)
  4229d4:	aa1c03f9 	mov	x25, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2216 (discriminator 2)
  4229d8:	aa1603e0 	mov	x0, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2215 (discriminator 2)
  4229dc:	f85f8f3b 	ldr	x27, [x25, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2216 (discriminator 2)
  4229e0:	aa1b03e1 	mov	x1, x27
  4229e4:	94027853 	bl	4c0b30 <PyDict_GetItemWithError>
  4229e8:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2217 (discriminator 2)
  4229ec:	b400d000 	cbz	x0, 4243ec <_PyEval_EvalFrameDefault+0x74dc>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4229f0:	f9400000 	ldr	x0, [x0]
  4229f4:	91000400 	add	x0, x0, #0x1
  4229f8:	f9000340 	str	x0, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2222
  4229fc:	f9400360 	ldr	x0, [x27]
  422a00:	d1000400 	sub	x0, x0, #0x1
  422a04:	f9000360 	str	x0, [x27]
  422a08:	b50000a0 	cbnz	x0, 422a1c <_PyEval_EvalFrameDefault+0x5b0c>
  422a0c:	f9400761 	ldr	x1, [x27, #8]
  422a10:	aa1b03e0 	mov	x0, x27
  422a14:	f9401821 	ldr	x1, [x1, #48]
  422a18:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224 (discriminator 3)
  422a1c:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2223 (discriminator 3)
  422a20:	f81f833a 	stur	x26, [x25, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224 (discriminator 3)
  422a24:	d1000400 	sub	x0, x0, #0x1
  422a28:	f90002c0 	str	x0, [x22]
  422a2c:	b50000a0 	cbnz	x0, 422a40 <_PyEval_EvalFrameDefault+0x5b30>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2224
  422a30:	f94006c1 	ldr	x1, [x22, #8]
  422a34:	aa1603e0 	mov	x0, x22
  422a38:	f9401821 	ldr	x1, [x1, #48]
  422a3c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2226 (discriminator 3)
  422a40:	79401700 	ldrh	w0, [x24, #10]
  422a44:	3943a3e3 	ldrb	w3, [sp, #232]
  422a48:	aa1903fc 	mov	x28, x25
  422a4c:	53087c19 	lsr	w25, w0, #8
  422a50:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2225 (discriminator 3)
  422a54:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2226 (discriminator 3)
  422a58:	2a030000 	orr	w0, w0, w3
  422a5c:	92401c03 	and	x3, x0, #0xff
  422a60:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422a64:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4730
  422a68:	91000b1a 	add	x26, x24, #0x2
  422a6c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4733
  422a70:	12800020 	mov	w0, #0xfffffffe            	// #-2
  422a74:	4b190000 	sub	w0, w0, w25
  422a78:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422a7c:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4734
  422a80:	1a990733 	cinc	w19, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4735
  422a84:	2a3303e0 	mvn	w0, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4734
  422a88:	2a1303fb 	mov	w27, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4735
  422a8c:	f860db96 	ldr	x22, [x28, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4733
  422a90:	1a9f07e0 	cset	w0, ne	// ne = any
  422a94:	b90083e0 	str	w0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4736
  422a98:	f9403be0 	ldr	x0, [sp, #112]
  422a9c:	b4000060 	cbz	x0, 422aa8 <_PyEval_EvalFrameDefault+0x5b98>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4736 (discriminator 1)
  422aa0:	f940081b 	ldr	x27, [x0, #16]
  422aa4:	4b1b027b 	sub	w27, w19, w27
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 4)
  422aa8:	f94006c1 	ldr	x1, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4738 (discriminator 4)
  422aac:	b0001be0 	adrp	x0, 79f000 <float_as_number+0x88>
  422ab0:	911d2000 	add	x0, x0, #0x748
  422ab4:	eb00003f 	cmp	x1, x0
  422ab8:	54000a00 	b.eq	422bf8 <_PyEval_EvalFrameDefault+0x5ce8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4765
  422abc:	937d7e62 	sbfiz	x2, x19, #3, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4763
  422ac0:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4765
  422ac4:	f9005fe2 	str	x2, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4764
  422ac8:	cb020398 	sub	x24, x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4763
  422acc:	34000860 	cbz	w0, 422bd8 <_PyEval_EvalFrameDefault+0x5cc8>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7314
  422ad0:	d0001c02 	adrp	x2, 7a4000 <_PyManagedBuffer_Type+0x180>
  422ad4:	d0001c00 	adrp	x0, 7a4000 <_PyManagedBuffer_Type+0x180>
  422ad8:	911fa042 	add	x2, x2, #0x7e8
  422adc:	91260000 	add	x0, x0, #0x980
  422ae0:	eb02003f 	cmp	x1, x2
  422ae4:	fa401024 	ccmp	x1, x0, #0x4, ne	// ne = any
  422ae8:	54011380 	b.eq	424d58 <_PyEval_EvalFrameDefault+0x7e48>  // b.none
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4764 (discriminator 1)
  422aec:	93407f79 	sxtw	x25, w27
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7318 (discriminator 1)
  422af0:	d0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
  422af4:	911d4000 	add	x0, x0, #0x750
  422af8:	f100033f 	cmp	x25, #0x0
  422afc:	fa40c020 	ccmp	x1, x0, #0x0, gt
  422b00:	54010ba0 	b.eq	424c74 <_PyEval_EvalFrameDefault+0x7d64>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7337
  422b04:	f9403be3 	ldr	x3, [sp, #112]
  422b08:	aa1803e1 	mov	x1, x24
  422b0c:	b2410322 	orr	x2, x25, #0x8000000000000000
  422b10:	aa1603e0 	mov	x0, x22
  422b14:	940163e3 	bl	47baa0 <PyObject_Vectorcall>
  422b18:	aa0003f8 	mov	x24, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4776
  422b1c:	f94002c0 	ldr	x0, [x22]
  422b20:	d1000400 	sub	x0, x0, #0x1
  422b24:	f90002c0 	str	x0, [x22]
  422b28:	b50000a0 	cbnz	x0, 422b3c <_PyEval_EvalFrameDefault+0x5c2c>
  422b2c:	f94006c1 	ldr	x1, [x22, #8]
  422b30:	aa1603e0 	mov	x0, x22
  422b34:	f9401821 	ldr	x1, [x1, #48]
  422b38:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4778 (discriminator 3)
  422b3c:	f9405fe0 	ldr	x0, [sp, #184]
  422b40:	4b1303f6 	neg	w22, w19
  422b44:	8b36cf96 	add	x22, x28, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4779 (discriminator 3)
  422b48:	aa1603fb 	mov	x27, x22
  422b4c:	8b0002dc 	add	x28, x22, x0
  422b50:	7100027f 	cmp	w19, #0x0
  422b54:	5400018d 	b.le	422b84 <_PyEval_EvalFrameDefault+0x5c74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4780
  422b58:	f9400360 	ldr	x0, [x27]
  422b5c:	f9400002 	ldr	x2, [x0]
  422b60:	d1000442 	sub	x2, x2, #0x1
  422b64:	f9000002 	str	x2, [x0]
  422b68:	b5000082 	cbnz	x2, 422b78 <_PyEval_EvalFrameDefault+0x5c68>
  422b6c:	f9400402 	ldr	x2, [x0, #8]
  422b70:	f9401842 	ldr	x2, [x2, #48]
  422b74:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4779 (discriminator 3)
  422b78:	9100237b 	add	x27, x27, #0x8
  422b7c:	eb1c037f 	cmp	x27, x28
  422b80:	54fffec1 	b.ne	422b58 <_PyEval_EvalFrameDefault+0x5c48>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4782
  422b84:	b94083e0 	ldr	w0, [sp, #128]
  422b88:	51000800 	sub	w0, w0, #0x2
  422b8c:	8b20cec6 	add	x6, x22, w0, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4783
  422b90:	910020dc 	add	x28, x6, #0x8
  422b94:	f820dad8 	str	x24, [x22, w0, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4784
  422b98:	b4011638 	cbz	x24, 424e5c <_PyEval_EvalFrameDefault+0x7f4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4788
  422b9c:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4787
  422ba0:	91002353 	add	x19, x26, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4788
  422ba4:	91019000 	add	x0, x0, #0x64
  422ba8:	b9400000 	ldr	w0, [x0]
  422bac:	35fe5520 	cbnz	w0, 41f650 <_PyEval_EvalFrameDefault+0x2740>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4789 (discriminator 2)
  422bb0:	79401340 	ldrh	w0, [x26, #8]
  422bb4:	3943a3e2 	ldrb	w2, [sp, #232]
  422bb8:	53087c19 	lsr	w25, w0, #8
  422bbc:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4787 (discriminator 2)
  422bc0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4774 (discriminator 2)
  422bc4:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4789 (discriminator 2)
  422bc8:	2a020000 	orr	w0, w0, w2
  422bcc:	92401c03 	and	x3, x0, #0xff
  422bd0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422bd4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4769
  422bd8:	93407f62 	sxtw	x2, w27
  422bdc:	f9403be3 	ldr	x3, [sp, #112]
  422be0:	aa1803e1 	mov	x1, x24
  422be4:	aa1603e0 	mov	x0, x22
  422be8:	b2410042 	orr	x2, x2, #0x8000000000000000
  422bec:	940163ad 	bl	47baa0 <PyObject_Vectorcall>
  422bf0:	aa0003f8 	mov	x24, x0
  422bf4:	17ffffca 	b	422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4738 (discriminator 1)
  422bf8:	f9400aa0 	ldr	x0, [x21, #16]
  422bfc:	f942c800 	ldr	x0, [x0, #1424]
  422c00:	b5fff5e0 	cbnz	x0, 422abc <_PyEval_EvalFrameDefault+0x5bac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4739
  422c04:	f9401ac0 	ldr	x0, [x22, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4740
  422c08:	d2800002 	mov	x2, #0x0                   	// #0
  422c0c:	b9403000 	ldr	w0, [x0, #48]
  422c10:	37000040 	tbnz	w0, #0, 422c18 <_PyEval_EvalFrameDefault+0x5d08>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4740 (discriminator 1)
  422c14:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c18:	f9403be5 	ldr	x5, [sp, #112]
  422c1c:	aa1603e1 	mov	x1, x22
  422c20:	93407f64 	sxtw	x4, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4741 (discriminator 4)
  422c24:	4b1303f3 	neg	w19, w19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c28:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4741 (discriminator 4)
  422c2c:	8b33cf93 	add	x19, x28, w19, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c30:	aa1303e3 	mov	x3, x19
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 4)
  422c34:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4742 (discriminator 4)
  422c38:	94054eae 	bl	5766f0 <_PyEvalFramePushAndInit>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4747 (discriminator 4)
  422c3c:	b94083e1 	ldr	w1, [sp, #128]
  422c40:	51000836 	sub	w22, w1, #0x2
  422c44:	8b36ce76 	add	x22, x19, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4750 (discriminator 4)
  422c48:	b4011140 	cbz	x0, 424e70 <_PyEval_EvalFrameDefault+0x7f60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4755
  422c4c:	91001b5a 	add	x26, x26, #0x6
  422c50:	b94022a3 	ldr	w3, [x21, #32]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422c54:	cb1702c1 	sub	x1, x22, x23
  422c58:	9343fc21 	asr	x1, x1, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4755
  422c5c:	f9001e9a 	str	x26, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  422c60:	b9004281 	str	w1, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4756
  422c64:	f9001814 	str	x20, [x0, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4759
  422c68:	aa0003f4 	mov	x20, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4746
  422c6c:	f9003bff 	str	xzr, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4757
  422c70:	f9007be0 	str	x0, [sp, #240]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4759
  422c74:	17ffe8c0 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4794
  422c78:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4792
  422c7c:	f9001e98 	str	x24, [x20, #56]
  422c80:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4794
  422c84:	71003c1f 	cmp	w0, #0xf
  422c88:	54000448 	b.hi	422d10 <_PyEval_EvalFrameDefault+0x5e00>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4796
  422c8c:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4799
  422c90:	f9403be3 	ldr	x3, [sp, #112]
  422c94:	2a1903e4 	mov	w4, w25
  422c98:	aa1803e1 	mov	x1, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4796
  422c9c:	4b190000 	sub	w0, w0, w25
  422ca0:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422ca4:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4797
  422ca8:	1a990722 	cinc	w2, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4798
  422cac:	2a2203e0 	mvn	w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4799
  422cb0:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422cb4:	9406989b 	bl	5c8f20 <_Py_Specialize_Precall>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4801
  422cb8:	37f8b3c0 	tbnz	w0, #31, 424330 <_PyEval_EvalFrameDefault+0x7420>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4805
  422cbc:	39400301 	ldrb	w1, [x24]
  422cc0:	3943a3e3 	ldrb	w3, [sp, #232]
  422cc4:	910442e0 	add	x0, x23, #0x110
  422cc8:	2a010063 	orr	w3, w3, w1
  422ccc:	93407c63 	sxtw	x3, w3
  422cd0:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  422cd4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422cd8:	f9404fe3 	ldr	x3, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cdc:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422ce0:	8b39cc65 	add	x5, x3, w25, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422ce4:	53087c19 	lsr	w25, w0, #8
  422ce8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422cec:	f9400ca3 	ldr	x3, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cf0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4723
  422cf4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422cf8:	91000b18 	add	x24, x24, #0x2
  422cfc:	2a020000 	orr	w0, w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4726
  422d00:	f9003be3 	str	x3, [sp, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4727
  422d04:	92401c03 	and	x3, x0, #0xff
  422d08:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422d0c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4809
  422d10:	51004000 	sub	w0, w0, #0x10
  422d14:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4810
  422d18:	17fffa8e 	b	421750 <_PyEval_EvalFrameDefault+0x4840>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4902
  422d1c:	f9400aa0 	ldr	x0, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4900
  422d20:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4902
  422d24:	f942c800 	ldr	x0, [x0, #1424]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4900
  422d28:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4902
  422d2c:	b5fd4b80 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4904 (discriminator 2)
  422d30:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4907 (discriminator 2)
  422d34:	b0001be0 	adrp	x0, 79f000 <float_as_number+0x88>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4904 (discriminator 2)
  422d38:	4b190021 	sub	w1, w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4907 (discriminator 2)
  422d3c:	911d2000 	add	x0, x0, #0x748
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4904 (discriminator 2)
  422d40:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
  422d44:	f100003f 	cmp	x1, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4905 (discriminator 2)
  422d48:	1a99073b 	cinc	w27, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4906 (discriminator 2)
  422d4c:	2a3b03e1 	mvn	w1, w27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4904 (discriminator 2)
  422d50:	1a9f07fa 	cset	w26, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4906 (discriminator 2)
  422d54:	f861db81 	ldr	x1, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4907 (discriminator 2)
  422d58:	f9400422 	ldr	x2, [x1, #8]
  422d5c:	eb00005f 	cmp	x2, x0
  422d60:	54fd49e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4909 (discriminator 2)
  422d64:	b9408022 	ldr	w2, [x1, #128]
  422d68:	b9400700 	ldr	w0, [x24, #4]
  422d6c:	6b00005f 	cmp	w2, w0
  422d70:	54fd4961 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4910 (discriminator 2)
  422d74:	f9401829 	ldr	x9, [x1, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4911 (discriminator 2)
  422d78:	b9403920 	ldr	w0, [x9, #56]
  422d7c:	6b1b001f 	cmp	w0, w27
  422d80:	54fd48eb 	b.lt	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4912 (discriminator 2)
  422d84:	79401302 	ldrh	w2, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4913 (discriminator 2)
  422d88:	6b02037f 	cmp	w27, w2
  422d8c:	54fd488b 	b.lt	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422d90:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422d94:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422d98:	f90043e1 	str	x1, [sp, #128]
  422d9c:	b900a3e2 	str	w2, [sp, #160]
  422da0:	f90057e9 	str	x9, [sp, #168]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422da4:	aa1703f9 	mov	x25, x23
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 2)
  422da8:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422dac:	9405d7e9 	bl	598d50 <_PyFrame_Push>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4916 (discriminator 2)
  422db0:	f94043e1 	ldr	x1, [sp, #128]
  422db4:	f94057e9 	ldr	x9, [sp, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4915 (discriminator 2)
  422db8:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4916 (discriminator 2)
  422dbc:	b940a3e2 	ldr	w2, [sp, #160]
  422dc0:	b400af40 	cbz	x0, 4243a8 <_PyEval_EvalFrameDefault+0x7498>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4920
  422dc4:	4b1b03e0 	neg	w0, w27
  422dc8:	937d7c00 	sbfiz	x0, x0, #3, #32
  422dcc:	8b000396 	add	x22, x28, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921
  422dd0:	3400021b 	cbz	w27, 422e10 <_PyEval_EvalFrameDefault+0x5f00>
  422dd4:	91012083 	add	x3, x4, #0x48
  422dd8:	7100077f 	cmp	w27, #0x1
  422ddc:	540000c0 	b.eq	422df4 <_PyEval_EvalFrameDefault+0x5ee4>  // b.none
  422de0:	91002000 	add	x0, x0, #0x8
  422de4:	91012083 	add	x3, x4, #0x48
  422de8:	8b000380 	add	x0, x28, x0
  422dec:	eb00007f 	cmp	x3, x0
  422df0:	5400ae01 	b.ne	4243b0 <_PyEval_EvalFrameDefault+0x74a0>  // b.any
  422df4:	d2800000 	mov	x0, #0x0                   	// #0
  422df8:	937d7f65 	sbfiz	x5, x27, #3, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4922 (discriminator 3)
  422dfc:	f8606ac6 	ldr	x6, [x22, x0]
  422e00:	f8206866 	str	x6, [x3, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  422e04:	91002000 	add	x0, x0, #0x8
  422e08:	eb05001f 	cmp	x0, x5
  422e0c:	54ffff81 	b.ne	422dfc <_PyEval_EvalFrameDefault+0x5eec>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4924
  422e10:	b9403923 	ldr	w3, [x9, #56]
  422e14:	6b03037f 	cmp	w27, w3
  422e18:	540001ea 	b.ge	422e54 <_PyEval_EvalFrameDefault+0x5f44>  // b.tcont
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4925
  422e1c:	f9401c26 	ldr	x6, [x1, #56]
  422e20:	8b3bcc80 	add	x0, x4, w27, sxtw #3
  422e24:	4b02037b 	sub	w27, w27, w2
  422e28:	91012000 	add	x0, x0, #0x48
  422e2c:	4b020062 	sub	w2, w3, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4925 (discriminator 3)
  422e30:	8b3bccc1 	add	x1, x6, w27, sxtw #3
  422e34:	f9400c21 	ldr	x1, [x1, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4924 (discriminator 3)
  422e38:	1100077b 	add	w27, w27, #0x1
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 3)
  422e3c:	f9400025 	ldr	x5, [x1]
  422e40:	910004a5 	add	x5, x5, #0x1
  422e44:	f9000025 	str	x5, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4928 (discriminator 3)
  422e48:	f8008401 	str	x1, [x0], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4924 (discriminator 3)
  422e4c:	6b02037f 	cmp	w27, w2
  422e50:	54ffff01 	b.ne	422e30 <_PyEval_EvalFrameDefault+0x5f20>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4930
  422e54:	b9404d20 	ldr	w0, [x9, #76]
  422e58:	6b03001f 	cmp	w0, w3
  422e5c:	54ff682d 	b.le	421b60 <_PyEval_EvalFrameDefault+0x4c50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4931
  422e60:	51000402 	sub	w2, w0, #0x1
  422e64:	52800001 	mov	w1, #0x0                   	// #0
  422e68:	8b23cc80 	add	x0, x4, w3, sxtw #3
  422e6c:	91012000 	add	x0, x0, #0x48
  422e70:	4b030042 	sub	w2, w2, w3
  422e74:	f9003fe4 	str	x4, [sp, #120]
  422e78:	91000442 	add	x2, x2, #0x1
  422e7c:	d37df042 	lsl	x2, x2, #3
  422e80:	97ffe770 	bl	41cc40 <memset@plt>
  422e84:	f9403fe4 	ldr	x4, [sp, #120]
  422e88:	17fffb36 	b	421b60 <_PyEval_EvalFrameDefault+0x4c50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4946
  422e8c:	f85e8380 	ldur	x0, [x28, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4942
  422e90:	f9001e98 	str	x24, [x20, #56]
  422e94:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4946
  422e98:	b5fd4020 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4949 (discriminator 2)
  422e9c:	b0001c21 	adrp	x1, 7a7000 <frozenset_methods+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4947 (discriminator 2)
  422ea0:	a97f5b80 	ldp	x0, x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4949 (discriminator 2)
  422ea4:	91396021 	add	x1, x1, #0xe58
  422ea8:	eb01001f 	cmp	x0, x1
  422eac:	54fd3f81 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 2)
  422eb0:	f94006da 	ldr	x26, [x22, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4951 (discriminator 2)
  422eb4:	91003b13 	add	x19, x24, #0xe
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  422eb8:	f9400341 	ldr	x1, [x26]
  422ebc:	91000421 	add	x1, x1, #0x1
  422ec0:	f9000341 	str	x1, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4953 (discriminator 2)
  422ec4:	f9400001 	ldr	x1, [x0]
  422ec8:	d1000421 	sub	x1, x1, #0x1
  422ecc:	f9000001 	str	x1, [x0]
  422ed0:	b5000081 	cbnz	x1, 422ee0 <_PyEval_EvalFrameDefault+0x5fd0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4953
  422ed4:	f9400401 	ldr	x1, [x0, #8]
  422ed8:	f9401821 	ldr	x1, [x1, #48]
  422edc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4954 (discriminator 3)
  422ee0:	f94002c0 	ldr	x0, [x22]
  422ee4:	d1000400 	sub	x0, x0, #0x1
  422ee8:	f90002c0 	str	x0, [x22]
  422eec:	b50000a0 	cbnz	x0, 422f00 <_PyEval_EvalFrameDefault+0x5ff0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4954
  422ef0:	f94006c1 	ldr	x1, [x22, #8]
  422ef4:	aa1603e0 	mov	x0, x22
  422ef8:	f9401821 	ldr	x1, [x1, #48]
  422efc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4955 (discriminator 3)
  422f00:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4957 (discriminator 3)
  422f04:	79401f00 	ldrh	w0, [x24, #14]
  422f08:	53087c19 	lsr	w25, w0, #8
  422f0c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4956 (discriminator 3)
  422f10:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4957 (discriminator 3)
  422f14:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4951 (discriminator 3)
  422f18:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4957 (discriminator 3)
  422f1c:	2a020000 	orr	w0, w0, w2
  422f20:	92401c03 	and	x3, x0, #0xff
  422f24:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  422f28:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4831
  422f2c:	51004000 	sub	w0, w0, #0x10
  422f30:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4832
  422f34:	17fffecf 	b	422a70 <_PyEval_EvalFrameDefault+0x5b60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5232
  422f38:	12800020 	mov	w0, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5230
  422f3c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5232
  422f40:	4b190000 	sub	w0, w0, w25
  422f44:	f860db80 	ldr	x0, [x28, w0, sxtw #3]
  422f48:	f100001f 	cmp	x0, #0x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5233
  422f4c:	1a990720 	cinc	w0, w25, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5235
  422f50:	2a2003e1 	mvn	w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5234
  422f54:	f861db9a 	ldr	x26, [x28, w1, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5230
  422f58:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5236
  422f5c:	7100081f 	cmp	w0, #0x2
  422f60:	54fd39e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5237 (discriminator 2)
  422f64:	f9400741 	ldr	x1, [x26, #8]
  422f68:	d0001b80 	adrp	x0, 794000 <complex_as_number+0x30>
  422f6c:	911d4000 	add	x0, x0, #0x750
  422f70:	eb00003f 	cmp	x1, x0
  422f74:	54fd3941 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5238 (discriminator 2)
  422f78:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5239 (discriminator 2)
  422f7c:	b9401001 	ldr	w1, [x0, #16]
  422f80:	7100203f 	cmp	w1, #0x8
  422f84:	54fd38c1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5240 (discriminator 2)
  422f88:	a97f6f84 	ldp	x4, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5242 (discriminator 2)
  422f8c:	f9400482 	ldr	x2, [x4, #8]
  422f90:	f9400b41 	ldr	x1, [x26, #16]
  422f94:	eb01005f 	cmp	x2, x1
  422f98:	54fd3821 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  422f9c:	b94022a1 	ldr	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5245 (discriminator 2)
  422fa0:	f9400403 	ldr	x3, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5244 (discriminator 2)
  422fa4:	91003b13 	add	x19, x24, #0xe
_Py_MakeRecCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:104 (discriminator 2)
  422fa8:	51000420 	sub	w0, w1, #0x1
  422fac:	b90022a0 	str	w0, [x21, #32]
_Py_EnterRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:114 (discriminator 2)
  422fb0:	7100003f 	cmp	w1, #0x0
  422fb4:	54009a8d 	b.le	424304 <_PyEval_EvalFrameDefault+0x73f4>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5251
  422fb8:	aa0403e0 	mov	x0, x4
  422fbc:	aa1b03e1 	mov	x1, x27
  422fc0:	f90043e4 	str	x4, [sp, #128]
  422fc4:	d63f0060 	blr	x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5254
  422fc8:	f94043e4 	ldr	x4, [sp, #128]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  422fcc:	b94022a3 	ldr	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5251
  422fd0:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5254
  422fd4:	f9400082 	ldr	x2, [x4]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  422fd8:	11000463 	add	w3, w3, #0x1
  422fdc:	b90022a3 	str	w3, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5254
  422fe0:	d1000440 	sub	x0, x2, #0x1
  422fe4:	f9000080 	str	x0, [x4]
  422fe8:	b50000a0 	cbnz	x0, 422ffc <_PyEval_EvalFrameDefault+0x60ec>
  422fec:	f9400481 	ldr	x1, [x4, #8]
  422ff0:	aa0403e0 	mov	x0, x4
  422ff4:	f9401821 	ldr	x1, [x1, #48]
  422ff8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5255 (discriminator 3)
  422ffc:	f9400360 	ldr	x0, [x27]
  423000:	d1000400 	sub	x0, x0, #0x1
  423004:	f9000360 	str	x0, [x27]
  423008:	b50000a0 	cbnz	x0, 42301c <_PyEval_EvalFrameDefault+0x610c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5255
  42300c:	f9400761 	ldr	x1, [x27, #8]
  423010:	aa1b03e0 	mov	x0, x27
  423014:	f9401821 	ldr	x1, [x1, #48]
  423018:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5258 (discriminator 3)
  42301c:	f9400340 	ldr	x0, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5256 (discriminator 3)
  423020:	2a3903e5 	mvn	w5, w25
  423024:	8b25cf9c 	add	x28, x28, w5, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5257 (discriminator 3)
  423028:	f81f8396 	stur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5258 (discriminator 3)
  42302c:	d1000400 	sub	x0, x0, #0x1
  423030:	f9000340 	str	x0, [x26]
  423034:	b50000a0 	cbnz	x0, 423048 <_PyEval_EvalFrameDefault+0x6138>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5258
  423038:	f9400741 	ldr	x1, [x26, #8]
  42303c:	aa1a03e0 	mov	x0, x26
  423040:	f9401821 	ldr	x1, [x1, #48]
  423044:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5259 (discriminator 3)
  423048:	b400d656 	cbz	x22, 424b10 <_PyEval_EvalFrameDefault+0x7c00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5262
  42304c:	f94037e0 	ldr	x0, [sp, #104]
  423050:	91019000 	add	x0, x0, #0x64
  423054:	b9400000 	ldr	w0, [x0]
  423058:	35fe2fe0 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5263 (discriminator 2)
  42305c:	79401f00 	ldrh	w0, [x24, #14]
  423060:	3943a3e2 	ldrb	w2, [sp, #232]
  423064:	53087c19 	lsr	w25, w0, #8
  423068:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5244 (discriminator 2)
  42306c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5263 (discriminator 2)
  423070:	2a020000 	orr	w0, w0, w2
  423074:	92401c03 	and	x3, x0, #0xff
  423078:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42307c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5422
  423080:	f85f839b 	ldur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5424
  423084:	f9400681 	ldr	x1, [x20, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5421
  423088:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5422
  42308c:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5421
  423090:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5424
  423094:	aa1b03e0 	mov	x0, x27
  423098:	940200ca 	bl	4a33c0 <PyFunction_New>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5426
  42309c:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5424
  4230a0:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5426
  4230a4:	d1000420 	sub	x0, x1, #0x1
  4230a8:	f9000360 	str	x0, [x27]
  4230ac:	b50000a0 	cbnz	x0, 4230c0 <_PyEval_EvalFrameDefault+0x61b0>
  4230b0:	f9400761 	ldr	x1, [x27, #8]
  4230b4:	aa1b03e0 	mov	x0, x27
  4230b8:	f9401821 	ldr	x1, [x1, #48]
  4230bc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5427 (discriminator 3)
  4230c0:	b40091da 	cbz	x26, 4242f8 <_PyEval_EvalFrameDefault+0x73e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5431
  4230c4:	36180099 	tbz	w25, #3, 4230d4 <_PyEval_EvalFrameDefault+0x61c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5433
  4230c8:	f85f0380 	ldur	x0, [x28, #-16]
  4230cc:	d1004396 	sub	x22, x28, #0x10
  4230d0:	f9002740 	str	x0, [x26, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5435
  4230d4:	36100099 	tbz	w25, #2, 4230e4 <_PyEval_EvalFrameDefault+0x61d4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5437
  4230d8:	f85f82c0 	ldur	x0, [x22, #-8]
  4230dc:	d10022d6 	sub	x22, x22, #0x8
  4230e0:	f9003b40 	str	x0, [x26, #112]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5439
  4230e4:	36080099 	tbz	w25, #1, 4230f4 <_PyEval_EvalFrameDefault+0x61e4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5441
  4230e8:	f85f82c0 	ldur	x0, [x22, #-8]
  4230ec:	d10022d6 	sub	x22, x22, #0x8
  4230f0:	f9002340 	str	x0, [x26, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5443
  4230f4:	37007e19 	tbnz	w25, #0, 4240b4 <_PyEval_EvalFrameDefault+0x71a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  4230f8:	aa1603e1 	mov	x1, x22
  4230fc:	910022d6 	add	x22, x22, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5449
  423100:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  423104:	f900003a 	str	x26, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5449
  423108:	53087c19 	lsr	w25, w0, #8
  42310c:	910442e1 	add	x1, x23, #0x110
  423110:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5448
  423114:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5421
  423118:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5449
  42311c:	2a020000 	orr	w0, w0, w2
  423120:	92401c03 	and	x3, x0, #0xff
  423124:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423128:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1906
  42312c:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1905
  423130:	f9001e98 	str	x24, [x20, #56]
  423134:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1907
  423138:	aa1603e0 	mov	x0, x22
  42313c:	9400eb11 	bl	45dd80 <PyNumber_Positive>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1908
  423140:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1907
  423144:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1908
  423148:	d1000420 	sub	x0, x1, #0x1
  42314c:	f90002c0 	str	x0, [x22]
  423150:	b50000a0 	cbnz	x0, 423164 <_PyEval_EvalFrameDefault+0x6254>
  423154:	f94006c1 	ldr	x1, [x22, #8]
  423158:	aa1603e0 	mov	x0, x22
  42315c:	f9401821 	ldr	x1, [x1, #48]
  423160:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1909 (discriminator 3)
  423164:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1910 (discriminator 3)
  423168:	b400cb7a 	cbz	x26, 424ad4 <_PyEval_EvalFrameDefault+0x7bc4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1912
  42316c:	79400260 	ldrh	w0, [x19]
  423170:	3943a3e2 	ldrb	w2, [sp, #232]
  423174:	53087c19 	lsr	w25, w0, #8
  423178:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1905
  42317c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1912
  423180:	2a020000 	orr	w0, w0, w2
  423184:	92401c03 	and	x3, x0, #0xff
  423188:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42318c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5565
  423190:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  423194:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  423198:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  42319c:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5565
  4231a0:	f865db83 	ldr	x3, [x28, w5, sxtw #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  4231a4:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4231a8:	f9400064 	ldr	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5563
  4231ac:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  4231b0:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4231b4:	91000484 	add	x4, x4, #0x1
  4231b8:	f9000064 	str	x4, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231bc:	f8008443 	str	x3, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  4231c0:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5567
  4231c4:	aa0203fc 	mov	x28, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5568
  4231c8:	2a030000 	orr	w0, w0, w3
  4231cc:	92401c03 	and	x3, x0, #0xff
  4231d0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4231d4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2544
  4231d8:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2542
  4231dc:	f9001e98 	str	x24, [x20, #56]
  4231e0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2545
  4231e4:	aa1a03e0 	mov	x0, x26
  4231e8:	9401d882 	bl	4993f0 <_PyCoro_GetAwaitableIter>
  4231ec:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2547
  4231f0:	b4019940 	cbz	x0, 426518 <_PyEval_EvalFrameDefault+0x9608>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  4231f4:	f9400340 	ldr	x0, [x26]
  4231f8:	d1000400 	sub	x0, x0, #0x1
  4231fc:	f9000340 	str	x0, [x26]
  423200:	b50000a0 	cbnz	x0, 423214 <_PyEval_EvalFrameDefault+0x6304>
  423204:	f9400741 	ldr	x1, [x26, #8]
  423208:	aa1a03e0 	mov	x0, x26
  42320c:	f9401821 	ldr	x1, [x1, #48]
  423210:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2553 (discriminator 1)
  423214:	f9400761 	ldr	x1, [x27, #8]
  423218:	d0001bc0 	adrp	x0, 79d000 <BaseException_getset+0xc8>
  42321c:	9136a000 	add	x0, x0, #0xda8
  423220:	eb00003f 	cmp	x1, x0
  423224:	54019be0 	b.eq	4265a0 <_PyEval_EvalFrameDefault+0x9690>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  423228:	79400260 	ldrh	w0, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567
  42322c:	f81f839b 	stur	x27, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  423230:	53087c19 	lsr	w25, w0, #8
  423234:	910442e1 	add	x1, x23, #0x110
  423238:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2542
  42323c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2574
  423240:	2a020000 	orr	w0, w0, w2
  423244:	92401c03 	and	x3, x0, #0xff
  423248:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42324c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2581
  423250:	3cdf0380 	ldur	q0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2580
  423254:	f85f839b 	ldur	x27, [x28, #-8]
  423258:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  42325c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  423260:	f94026a0 	ldr	x0, [x21, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  423264:	f9001e98 	str	x24, [x20, #56]
  423268:	9e66001a 	fmov	x26, d0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  42326c:	4e183c18 	mov	x24, v0.d[1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2581
  423270:	3d8023e0 	str	q0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2584
  423274:	b401a160 	cbz	x0, 4266a0 <_PyEval_EvalFrameDefault+0x9790>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2587
  423278:	d0001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  42327c:	910c4000 	add	x0, x0, #0x310
  423280:	eb00031f 	cmp	x24, x0
  423284:	54019fe0 	b.eq	426680 <_PyEval_EvalFrameDefault+0x9770>  // b.none
PyObject_CallMethodOneArg():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:113
  423288:	3dc023e0 	ldr	q0, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:116
  42328c:	d2800042 	mov	x2, #0x2                   	// #2
  423290:	b0002380 	adrp	x0, 894000 <_PyRuntime+0x9868>
  423294:	d2800003 	mov	x3, #0x0                   	// #0
  423298:	f2f00002 	movk	x2, #0x8000, lsl #48
  42329c:	91114000 	add	x0, x0, #0x450
  4232a0:	910483e1 	add	x1, sp, #0x120
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:113
  4232a4:	3d804be0 	str	q0, [sp, #288]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/abstract.h:116
  4232a8:	94016822 	bl	47d330 <PyObject_VectorcallMethod>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2588
  4232ac:	f90063e0 	str	x0, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2593
  4232b0:	b4018620 	cbz	x0, 426374 <_PyEval_EvalFrameDefault+0x9464>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4232b4:	f9400301 	ldr	x1, [x24]
  4232b8:	d1000421 	sub	x1, x1, #0x1
  4232bc:	f9000301 	str	x1, [x24]
  4232c0:	b50000c1 	cbnz	x1, 4232d8 <_PyEval_EvalFrameDefault+0x63c8>
  4232c4:	f9400701 	ldr	x1, [x24, #8]
  4232c8:	aa1803e0 	mov	x0, x24
  4232cc:	f9401821 	ldr	x1, [x1, #48]
  4232d0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4232d4:	f94063e0 	ldr	x0, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232d8:	79400261 	ldrh	w1, [x19]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4232dc:	f90002c0 	str	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232e0:	53087c39 	lsr	w25, w1, #8
  4232e4:	910442e0 	add	x0, x23, #0x110
  4232e8:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2577
  4232ec:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2623
  4232f0:	2a020021 	orr	w1, w1, w2
  4232f4:	92401c23 	and	x3, x1, #0xff
  4232f8:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4232fc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2662
  423300:	f9001e98 	str	x24, [x20, #56]
  423304:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2663
  423308:	34007ed9 	cbz	w25, 4242e0 <_PyEval_EvalFrameDefault+0x73d0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2664
  42330c:	2a3903e5 	mvn	w5, w25
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  423310:	91012299 	add	x25, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2664
  423314:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  423318:	aa1903f7 	mov	x23, x25
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  42331c:	f9400401 	ldr	x1, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  423320:	f9405421 	ldr	x1, [x1, #168]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2665
  423324:	36c07cc1 	tbz	w1, #24, 4242bc <_PyEval_EvalFrameDefault+0x73ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2666
  423328:	94023f6a 	bl	4b30d0 <PyLong_AsLong>
  42332c:	f9404be1 	ldr	x1, [sp, #144]
  423330:	8b000420 	add	x0, x1, x0, lsl #1
  423334:	f9001e80 	str	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2675
  423338:	f85f839b 	ldur	x27, [x28, #-8]
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  42333c:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2675
  423340:	d1002396 	sub	x22, x28, #0x8
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  423344:	f940077a 	ldr	x26, [x27, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2678
  423348:	aa1b03e0 	mov	x0, x27
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42334c:	f9400341 	ldr	x1, [x26]
  423350:	91000421 	add	x1, x1, #0x1
  423354:	f9000341 	str	x1, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2678
  423358:	9401b2be 	bl	48fe50 <PyException_GetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2679
  42335c:	aa0003e3 	mov	x3, x0
  423360:	aa1b03e2 	mov	x2, x27
  423364:	aa1a03e1 	mov	x1, x26
  423368:	aa1503e0 	mov	x0, x21
  42336c:	9405c1d9 	bl	593ad0 <_PyErr_Restore>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2680
  423370:	17ffe75e 	b	41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4050
  423374:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4051
  423378:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4049
  42337c:	f9001e98 	str	x24, [x20, #56]
  423380:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4051
  423384:	91390000 	add	x0, x0, #0xe40
  423388:	eb0002df 	cmp	x22, x0
  42338c:	540195a0 	b.eq	426640 <_PyEval_EvalFrameDefault+0x9730>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4055
  423390:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  423394:	91388000 	add	x0, x0, #0xe20
  423398:	eb0002df 	cmp	x22, x0
  42339c:	54019d60 	b.eq	426748 <_PyEval_EvalFrameDefault+0x9838>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4061
  4233a0:	aa1603e0 	mov	x0, x22
  4233a4:	9402c65f 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4062
  4233a8:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4061
  4233ac:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4062
  4233b0:	d1000420 	sub	x0, x1, #0x1
  4233b4:	f90002c0 	str	x0, [x22]
  4233b8:	b50000a0 	cbnz	x0, 4233cc <_PyEval_EvalFrameDefault+0x64bc>
  4233bc:	f94006c1 	ldr	x1, [x22, #8]
  4233c0:	aa1603e0 	mov	x0, x22
  4233c4:	f9401821 	ldr	x1, [x1, #48]
  4233c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4063 (discriminator 3)
  4233cc:	7100035f 	cmp	w26, #0x0
  4233d0:	5400b92c 	b.gt	424af4 <_PyEval_EvalFrameDefault+0x7be4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4067
  4233d4:	5400b881 	b.ne	424ae4 <_PyEval_EvalFrameDefault+0x7bd4>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4071 (discriminator 10)
  4233d8:	79400260 	ldrh	w0, [x19]
  4233dc:	3943a3e2 	ldrb	w2, [sp, #232]
  4233e0:	53087c19 	lsr	w25, w0, #8
  4233e4:	910442e1 	add	x1, x23, #0x110
  4233e8:	aa1303f8 	mov	x24, x19
  4233ec:	2a020000 	orr	w0, w0, w2
  4233f0:	92401c03 	and	x3, x0, #0xff
  4233f4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4233f8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5372
  4233fc:	f9001e98 	str	x24, [x20, #56]
  423400:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5375
  423404:	36000df9 	tbz	w25, #0, 4235c0 <_PyEval_EvalFrameDefault+0x66b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  423408:	f85f839b 	ldur	x27, [x28, #-8]
  42340c:	d1002381 	sub	x1, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5377
  423410:	d0001be0 	adrp	x0, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  423414:	f90043e1 	str	x1, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5377
  423418:	91260000 	add	x0, x0, #0x980
  42341c:	f9400761 	ldr	x1, [x27, #8]
  423420:	eb00003f 	cmp	x1, x0
  423424:	54000220 	b.eq	423468 <_PyEval_EvalFrameDefault+0x6558>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5378
  423428:	94026eb6 	bl	4bef00 <PyDict_New>
  42342c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5379
  423430:	b4019840 	cbz	x0, 426738 <_PyEval_EvalFrameDefault+0x9828>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5381
  423434:	52800042 	mov	w2, #0x2                   	// #2
  423438:	aa1b03e1 	mov	x1, x27
  42343c:	94027c21 	bl	4c24c0 <_PyDict_MergeEx>
  423440:	37f99540 	tbnz	w0, #31, 4266e8 <_PyEval_EvalFrameDefault+0x97d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5387
  423444:	f9400360 	ldr	x0, [x27]
  423448:	d1000400 	sub	x0, x0, #0x1
  42344c:	f9000360 	str	x0, [x27]
  423450:	b50000a0 	cbnz	x0, 423464 <_PyEval_EvalFrameDefault+0x6554>
  423454:	f9400761 	ldr	x1, [x27, #8]
  423458:	aa1b03e0 	mov	x0, x27
  42345c:	f9401821 	ldr	x1, [x1, #48]
  423460:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5378
  423464:	aa1603fb 	mov	x27, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5392
  423468:	f94043e1 	ldr	x1, [sp, #128]
  42346c:	a97f6838 	ldp	x24, x26, [x1, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5394
  423470:	90001c20 	adrp	x0, 7a7000 <frozenset_methods+0x190>
  423474:	91268000 	add	x0, x0, #0x9a0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5392
  423478:	d1002036 	sub	x22, x1, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5394
  42347c:	f9400741 	ldr	x1, [x26, #8]
  423480:	eb00003f 	cmp	x1, x0
  423484:	54000200 	b.eq	4234c4 <_PyEval_EvalFrameDefault+0x65b4>  // b.none
check_args_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7704
  423488:	f9406c20 	ldr	x0, [x1, #216]
  42348c:	b400b840 	cbz	x0, 424b94 <_PyEval_EvalFrameDefault+0x7c84>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5399
  423490:	aa1a03e0 	mov	x0, x26
  423494:	9400f96f 	bl	461a50 <PySequence_Tuple>
  423498:	f9400342 	ldr	x2, [x26]
  42349c:	aa0003f9 	mov	x25, x0
  4234a0:	d1000440 	sub	x0, x2, #0x1
  4234a4:	f9000340 	str	x0, [x26]
  4234a8:	b50000a0 	cbnz	x0, 4234bc <_PyEval_EvalFrameDefault+0x65ac>
  4234ac:	f9400742 	ldr	x2, [x26, #8]
  4234b0:	aa1a03e0 	mov	x0, x26
  4234b4:	f9401842 	ldr	x2, [x2, #48]
  4234b8:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5400 (discriminator 3)
  4234bc:	aa1903fa 	mov	x26, x25
  4234c0:	b400bad9 	cbz	x25, 424c18 <_PyEval_EvalFrameDefault+0x7d08>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  4234c4:	f9400700 	ldr	x0, [x24, #8]
  4234c8:	b0001c02 	adrp	x2, 7a4000 <_PyManagedBuffer_Type+0x180>
  4234cc:	b0001c01 	adrp	x1, 7a4000 <_PyManagedBuffer_Type+0x180>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5406
  4234d0:	3943a3e3 	ldrb	w3, [sp, #232]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7350
  4234d4:	91260042 	add	x2, x2, #0x980
  4234d8:	911fa021 	add	x1, x1, #0x7e8
  4234dc:	eb02001f 	cmp	x0, x2
  4234e0:	fa411004 	ccmp	x0, x1, #0x4, ne	// ne = any
  4234e4:	5400a020 	b.eq	4248e8 <_PyEval_EvalFrameDefault+0x79d8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7354
  4234e8:	b0001b81 	adrp	x1, 794000 <complex_as_number+0x30>
  4234ec:	911d4021 	add	x1, x1, #0x750
  4234f0:	eb01001f 	cmp	x0, x1
  4234f4:	54009800 	b.eq	4247f4 <_PyEval_EvalFrameDefault+0x78e4>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7379
  4234f8:	aa1b03e2 	mov	x2, x27
  4234fc:	aa1a03e1 	mov	x1, x26
  423500:	aa1803e0 	mov	x0, x24
  423504:	94016263 	bl	47be90 <PyObject_Call>
  423508:	aa0003f9 	mov	x25, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5407
  42350c:	f9400300 	ldr	x0, [x24]
  423510:	d1000400 	sub	x0, x0, #0x1
  423514:	f9000300 	str	x0, [x24]
  423518:	b50000a0 	cbnz	x0, 42352c <_PyEval_EvalFrameDefault+0x661c>
  42351c:	f9400701 	ldr	x1, [x24, #8]
  423520:	aa1803e0 	mov	x0, x24
  423524:	f9401821 	ldr	x1, [x1, #48]
  423528:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5408 (discriminator 3)
  42352c:	f9400340 	ldr	x0, [x26]
  423530:	d1000400 	sub	x0, x0, #0x1
  423534:	f9000340 	str	x0, [x26]
  423538:	b50000a0 	cbnz	x0, 42354c <_PyEval_EvalFrameDefault+0x663c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5408
  42353c:	f9400741 	ldr	x1, [x26, #8]
  423540:	aa1a03e0 	mov	x0, x26
  423544:	f9401821 	ldr	x1, [x1, #48]
  423548:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5409 (discriminator 3)
  42354c:	b400013b 	cbz	x27, 423570 <_PyEval_EvalFrameDefault+0x6660>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5409 (discriminator 1)
  423550:	f9400360 	ldr	x0, [x27]
  423554:	d1000400 	sub	x0, x0, #0x1
  423558:	f9000360 	str	x0, [x27]
  42355c:	b50000a0 	cbnz	x0, 423570 <_PyEval_EvalFrameDefault+0x6660>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5409
  423560:	f9400761 	ldr	x1, [x27, #8]
  423564:	aa1b03e0 	mov	x0, x27
  423568:	f9401821 	ldr	x1, [x1, #48]
  42356c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5413 (discriminator 5)
  423570:	f94043e0 	ldr	x0, [sp, #128]
  423574:	f81e8019 	stur	x25, [x0, #-24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5411 (discriminator 5)
  423578:	d100401c 	sub	x28, x0, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5414 (discriminator 5)
  42357c:	b40190b9 	cbz	x25, 426790 <_PyEval_EvalFrameDefault+0x9880>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5417
  423580:	f94037e0 	ldr	x0, [sp, #104]
  423584:	91019000 	add	x0, x0, #0x64
  423588:	b9400000 	ldr	w0, [x0]
  42358c:	35fe0640 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5418 (discriminator 2)
  423590:	79400260 	ldrh	w0, [x19]
  423594:	3943a3e2 	ldrb	w2, [sp, #232]
  423598:	53087c19 	lsr	w25, w0, #8
  42359c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5372 (discriminator 2)
  4235a0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5418 (discriminator 2)
  4235a4:	2a020000 	orr	w0, w0, w2
  4235a8:	92401c03 	and	x3, x0, #0xff
  4235ac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4235b0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2815
  4235b4:	51004000 	sub	w0, w0, #0x10
  4235b8:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2816
  4235bc:	17fff9ae 	b	421c74 <_PyEval_EvalFrameDefault+0x4d64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5374
  4235c0:	d280001b 	mov	x27, #0x0                   	// #0
  4235c4:	f90043fc 	str	x28, [sp, #128]
  4235c8:	17ffffa8 	b	423468 <_PyEval_EvalFrameDefault+0x6558>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1816
  4235cc:	f85f8f81 	ldr	x1, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1814
  4235d0:	f9001e98 	str	x24, [x20, #56]
  4235d4:	8b39ce85 	add	x5, x20, w25, sxtw #3
  4235d8:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817
  4235dc:	f94024a0 	ldr	x0, [x5, #72]
  4235e0:	f90024a1 	str	x1, [x5, #72]
  4235e4:	b4000100 	cbz	x0, 423604 <_PyEval_EvalFrameDefault+0x66f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817 (discriminator 1)
  4235e8:	f9400001 	ldr	x1, [x0]
  4235ec:	d1000421 	sub	x1, x1, #0x1
  4235f0:	f9000001 	str	x1, [x0]
  4235f4:	b5000081 	cbnz	x1, 423604 <_PyEval_EvalFrameDefault+0x66f4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1817
  4235f8:	f9400401 	ldr	x1, [x0, #8]
  4235fc:	f9401821 	ldr	x1, [x1, #48]
  423600:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1818 (discriminator 5)
  423604:	79400300 	ldrh	w0, [x24]
  423608:	3943a3e2 	ldrb	w2, [sp, #232]
  42360c:	53087c19 	lsr	w25, w0, #8
  423610:	910442e1 	add	x1, x23, #0x110
  423614:	2a020000 	orr	w0, w0, w2
  423618:	92401c03 	and	x3, x0, #0xff
  42361c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423620:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1822
  423624:	8b39ce80 	add	x0, x20, w25, sxtw #3
  423628:	f9402400 	ldr	x0, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1821
  42362c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1822
  423630:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1821
  423634:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1823
  423638:	b4005680 	cbz	x0, 424108 <_PyEval_EvalFrameDefault+0x71f8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42363c:	f9400001 	ldr	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1826
  423640:	39400f16 	ldrb	w22, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  423644:	aa1c03e2 	mov	x2, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1830
  423648:	8b36ce83 	add	x3, x20, w22, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1827
  42364c:	91001313 	add	x19, x24, #0x4
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423650:	91000421 	add	x1, x1, #0x1
  423654:	f9000001 	str	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  423658:	f8008440 	str	x0, [x2], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1830
  42365c:	f9402461 	ldr	x1, [x3, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1831
  423660:	b4008c01 	cbz	x1, 4247e0 <_PyEval_EvalFrameDefault+0x78d0>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423664:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  423668:	79400b00 	ldrh	w0, [x24, #4]
  42366c:	53087c19 	lsr	w25, w0, #8
  423670:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1827
  423674:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1835
  423678:	9100439c 	add	x28, x28, #0x10
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42367c:	91000463 	add	x3, x3, #0x1
  423680:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  423684:	3943a3e3 	ldrb	w3, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1835
  423688:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1836
  42368c:	2a030000 	orr	w0, w0, w3
  423690:	92401c03 	and	x3, x0, #0xff
  423694:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423698:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1840
  42369c:	8b39ce80 	add	x0, x20, w25, sxtw #3
  4236a0:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1839
  4236a4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1840
  4236a8:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1839
  4236ac:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1841
  4236b0:	b40052c1 	cbz	x1, 424108 <_PyEval_EvalFrameDefault+0x71f8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236b4:	f9400028 	ldr	x8, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236b8:	f9404fe0 	ldr	x0, [sp, #152]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1847
  4236bc:	aa1c03e3 	mov	x3, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236c0:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1844
  4236c4:	39400f04 	ldrb	w4, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236c8:	8b24cc04 	add	x4, x0, w4, sxtw #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236cc:	79400b00 	ldrh	w0, [x24, #4]
  4236d0:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1845
  4236d4:	91001318 	add	x24, x24, #0x4
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236d8:	91000508 	add	x8, x8, #0x1
  4236dc:	f9000028 	str	x8, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1847
  4236e0:	f8010461 	str	x1, [x3], #16
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1848
  4236e4:	f9400c81 	ldr	x1, [x4, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4236e8:	f9400024 	ldr	x4, [x1]
  4236ec:	91000484 	add	x4, x4, #0x1
  4236f0:	f9000024 	str	x4, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  4236f4:	3943a3e4 	ldrb	w4, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1850
  4236f8:	f9000781 	str	x1, [x28, #8]
  4236fc:	aa0303fc 	mov	x28, x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1851
  423700:	2a040000 	orr	w0, w0, w4
  423704:	92401c03 	and	x3, x0, #0xff
  423708:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  42370c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5609
  423710:	4b1903e1 	neg	w1, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5608
  423714:	f85f8383 	ldur	x3, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5611
  423718:	79400700 	ldrh	w0, [x24, #2]
  42371c:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5609
  423720:	93407c21 	sxtw	x1, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5611
  423724:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5609
  423728:	f8617b84 	ldr	x4, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5606
  42372c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5611
  423730:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5609
  423734:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5610
  423738:	f8217b83 	str	x3, [x28, x1, lsl #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5611
  42373c:	3943a3e1 	ldrb	w1, [sp, #232]
  423740:	2a010000 	orr	w0, w0, w1
  423744:	92401c03 	and	x3, x0, #0xff
  423748:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  42374c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2155
  423750:	51004000 	sub	w0, w0, #0x10
  423754:	79000700 	strh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2156
  423758:	17fff584 	b	420d68 <_PyEval_EvalFrameDefault+0x3e58>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5571
  42375c:	91000b13 	add	x19, x24, #0x2
  423760:	f9001e98 	str	x24, [x20, #56]
  423764:	17fffc71 	b	422928 <_PyEval_EvalFrameDefault+0x5a18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5453
  423768:	f9400280 	ldr	x0, [x20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5452
  42376c:	f9001e98 	str	x24, [x20, #56]
  423770:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5453
  423774:	9401d63b 	bl	499060 <_Py_MakeCoro>
  423778:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5454
  42377c:	b40096e0 	cbz	x0, 424a58 <_PyEval_EvalFrameDefault+0x7b48>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5459
  423780:	91014013 	add	x19, x0, #0x50
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423784:	91012282 	add	x2, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5460
  423788:	aa1403e0 	mov	x0, x20
  42378c:	aa1303e1 	mov	x1, x19
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423790:	cb020382 	sub	x2, x28, x2
  423794:	9343fc42 	asr	x2, x2, #3
  423798:	b9004282 	str	w2, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5460
  42379c:	9405d4c9 	bl	598ac0 <_PyFrame_Copy>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5462
  4237a0:	12800021 	mov	w1, #0xfffffffe            	// #-2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5463
  4237a4:	52800020 	mov	w0, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5462
  4237a8:	39012ec1 	strb	w1, [x22, #75]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5463
  4237ac:	390256c0 	strb	w0, [x22, #149]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4237b0:	b94022a0 	ldr	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5465
  4237b4:	39411281 	ldrb	w1, [x20, #68]
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  4237b8:	11000400 	add	w0, w0, #0x1
  4237bc:	b90022a0 	str	w0, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5465
  4237c0:	36009341 	tbz	w1, #0, 424a28 <_PyEval_EvalFrameDefault+0x7b18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5475
  4237c4:	f9400283 	ldr	x3, [x20]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5476
  4237c8:	f9401282 	ldr	x2, [x20, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5478
  4237cc:	f9407fe1 	ldr	x1, [sp, #248]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4237d0:	f9400060 	ldr	x0, [x3]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5474
  4237d4:	f9000e9f 	str	xzr, [x20, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5473
  4237d8:	b900429f 	str	wzr, [x20, #64]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4237dc:	91000400 	add	x0, x0, #0x1
  4237e0:	f9000060 	str	x0, [x3]
  4237e4:	f9400040 	ldr	x0, [x2]
  4237e8:	91000400 	add	x0, x0, #0x1
  4237ec:	f9000040 	str	x0, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5479
  4237f0:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5478
  4237f4:	f9001ea1 	str	x1, [x21, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5479
  4237f8:	39000020 	strb	w0, [x1]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5482
  4237fc:	17ffe768 	b	41d59c <_PyEval_EvalFrameDefault+0x68c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2162
  423800:	a97f0396 	ldp	x22, x0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  423804:	f9400402 	ldr	x2, [x0, #8]
  423808:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2160
  42380c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  423810:	91078021 	add	x1, x1, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2160
  423814:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2164
  423818:	eb01005f 	cmp	x2, x1
  42381c:	54fcf401 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2165 (discriminator 2)
  423820:	f94006c2 	ldr	x2, [x22, #8]
  423824:	b0001be1 	adrp	x1, 7a0000 <func_memberlist+0x88>
  423828:	912c2021 	add	x1, x1, #0xb08
  42382c:	eb01005f 	cmp	x2, x1
  423830:	54fcf361 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2169
  423834:	f9400801 	ldr	x1, [x0, #16]
  423838:	f100043f 	cmp	x1, #0x1
  42383c:	54fcf308 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2172 (discriminator 2)
  423840:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2171 (discriminator 2)
  423844:	b9401801 	ldr	w1, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2172 (discriminator 2)
  423848:	eb01005f 	cmp	x2, x1
  42384c:	54fcf28d 	b.le	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2174 (discriminator 2)
  423850:	f9400ec2 	ldr	x2, [x22, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2177 (discriminator 2)
  423854:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2174 (discriminator 2)
  423858:	f8617853 	ldr	x19, [x2, x1, lsl #3]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  42385c:	f9400261 	ldr	x1, [x19]
  423860:	91000421 	add	x1, x1, #0x1
  423864:	f9000261 	str	x1, [x19]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2178 (discriminator 2)
  423868:	f9400001 	ldr	x1, [x0]
  42386c:	d1000421 	sub	x1, x1, #0x1
  423870:	f9000001 	str	x1, [x0]
  423874:	b4007561 	cbz	x1, 424720 <_PyEval_EvalFrameDefault+0x7810>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180 (discriminator 3)
  423878:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2179 (discriminator 3)
  42387c:	f81f8393 	stur	x19, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180 (discriminator 3)
  423880:	d1000400 	sub	x0, x0, #0x1
  423884:	f90002c0 	str	x0, [x22]
  423888:	b50000a0 	cbnz	x0, 42389c <_PyEval_EvalFrameDefault+0x698c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2180
  42388c:	f94006c1 	ldr	x1, [x22, #8]
  423890:	aa1603e0 	mov	x0, x22
  423894:	f9401821 	ldr	x1, [x1, #48]
  423898:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2182 (discriminator 3)
  42389c:	79401700 	ldrh	w0, [x24, #10]
  4238a0:	3943a3e2 	ldrb	w2, [sp, #232]
  4238a4:	53087c19 	lsr	w25, w0, #8
  4238a8:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2181 (discriminator 3)
  4238ac:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2182 (discriminator 3)
  4238b0:	2a020000 	orr	w0, w0, w2
  4238b4:	92401c03 	and	x3, x0, #0xff
  4238b8:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4238bc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2187
  4238c0:	a97f0396 	ldp	x22, x0, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238c4:	f9400402 	ldr	x2, [x0, #8]
  4238c8:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2185
  4238cc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238d0:	91078021 	add	x1, x1, #0x1e0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2185
  4238d4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2189
  4238d8:	eb01005f 	cmp	x2, x1
  4238dc:	54fcee01 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2190 (discriminator 2)
  4238e0:	f94006c2 	ldr	x2, [x22, #8]
  4238e4:	90001c21 	adrp	x1, 7a7000 <frozenset_methods+0x190>
  4238e8:	91268021 	add	x1, x1, #0x9a0
  4238ec:	eb01005f 	cmp	x2, x1
  4238f0:	54fced61 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2194
  4238f4:	f9400801 	ldr	x1, [x0, #16]
  4238f8:	f100043f 	cmp	x1, #0x1
  4238fc:	54fced08 	b.hi	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.pmore
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2197 (discriminator 2)
  423900:	f9400ac2 	ldr	x2, [x22, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2196 (discriminator 2)
  423904:	b9401801 	ldr	w1, [x0, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2197 (discriminator 2)
  423908:	eb01005f 	cmp	x2, x1
  42390c:	54fcec8d 	b.le	41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2199 (discriminator 2)
  423910:	8b010ec1 	add	x1, x22, x1, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2202 (discriminator 2)
  423914:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2199 (discriminator 2)
  423918:	f9400c33 	ldr	x19, [x1, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 2)
  42391c:	f9400261 	ldr	x1, [x19]
  423920:	91000421 	add	x1, x1, #0x1
  423924:	f9000261 	str	x1, [x19]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2203 (discriminator 2)
  423928:	f9400001 	ldr	x1, [x0]
  42392c:	d1000421 	sub	x1, x1, #0x1
  423930:	f9000001 	str	x1, [x0]
  423934:	b4006f21 	cbz	x1, 424718 <_PyEval_EvalFrameDefault+0x7808>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205 (discriminator 3)
  423938:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2204 (discriminator 3)
  42393c:	f81f8393 	stur	x19, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205 (discriminator 3)
  423940:	d1000400 	sub	x0, x0, #0x1
  423944:	f90002c0 	str	x0, [x22]
  423948:	b50000a0 	cbnz	x0, 42395c <_PyEval_EvalFrameDefault+0x6a4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2205
  42394c:	f94006c1 	ldr	x1, [x22, #8]
  423950:	aa1603e0 	mov	x0, x22
  423954:	f9401821 	ldr	x1, [x1, #48]
  423958:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2207 (discriminator 3)
  42395c:	79401700 	ldrh	w0, [x24, #10]
  423960:	3943a3e2 	ldrb	w2, [sp, #232]
  423964:	53087c19 	lsr	w25, w0, #8
  423968:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2206 (discriminator 3)
  42396c:	91002b18 	add	x24, x24, #0xa
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2207 (discriminator 3)
  423970:	2a020000 	orr	w0, w0, w2
  423974:	92401c03 	and	x3, x0, #0xff
  423978:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42397c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2717
  423980:	90001ba1 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  423984:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  423988:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  42398c:	53087c19 	lsr	w25, w0, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2717
  423990:	f947b022 	ldr	x2, [x1, #3936]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  423994:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423998:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2716
  42399c:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  4239a0:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4239a4:	91000463 	add	x3, x3, #0x1
  4239a8:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  4239ac:	f80084c2 	str	x2, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  4239b0:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2719
  4239b4:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2720
  4239b8:	2a020000 	orr	w0, w0, w2
  4239bc:	92401c03 	and	x3, x0, #0xff
  4239c0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4239c4:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239c8:	f9400a80 	ldr	x0, [x20, #16]
  4239cc:	d0001be1 	adrp	x1, 7a1000 <list_methods+0x20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  4239d0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239d4:	91260021 	add	x1, x1, #0x980
  4239d8:	f9400402 	ldr	x2, [x0, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  4239dc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239e0:	eb01005f 	cmp	x2, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2726
  4239e4:	b0002361 	adrp	x1, 890000 <_PyRuntime+0x5868>
  4239e8:	9115c021 	add	x1, x1, #0x570
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2725
  4239ec:	54006b00 	b.eq	42474c <_PyEval_EvalFrameDefault+0x783c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2738
  4239f0:	9400efe0 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2739
  4239f4:	b40069a0 	cbz	x0, 424728 <_PyEval_EvalFrameDefault+0x7818>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  4239f8:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  4239fc:	79400261 	ldrh	w1, [x19]
  423a00:	53087c39 	lsr	w25, w1, #8
  423a04:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  423a08:	f80084c0 	str	x0, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  423a0c:	3943a3e0 	ldrb	w0, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2746
  423a10:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2723
  423a14:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2747
  423a18:	2a000021 	orr	w1, w1, w0
  423a1c:	92401c23 	and	x3, x1, #0xff
  423a20:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423a24:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2701
  423a28:	f85f839a 	ldur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a2c:	b0001bc0 	adrp	x0, 79c000 <ImportError_members+0x60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2700
  423a30:	f9001e98 	str	x24, [x20, #56]
  423a34:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a38:	f9450801 	ldr	x1, [x0, #2576]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2701
  423a3c:	d1002396 	sub	x22, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2703
  423a40:	aa1a03e0 	mov	x0, x26
  423a44:	9405c0ab 	bl	593cf0 <PyErr_GivenExceptionMatches>
  423a48:	34003d00 	cbz	w0, 4241e8 <_PyEval_EvalFrameDefault+0x72d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2704
  423a4c:	f9400340 	ldr	x0, [x26]
  423a50:	d1000400 	sub	x0, x0, #0x1
  423a54:	f9000340 	str	x0, [x26]
  423a58:	b50000a0 	cbnz	x0, 423a6c <_PyEval_EvalFrameDefault+0x6b5c>
  423a5c:	f9400741 	ldr	x1, [x26, #8]
  423a60:	aa1a03e0 	mov	x0, x26
  423a64:	f9401821 	ldr	x1, [x1, #48]
  423a68:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2705 (discriminator 3)
  423a6c:	f85f0380 	ldur	x0, [x28, #-16]
  423a70:	d100439c 	sub	x28, x28, #0x10
  423a74:	f9400001 	ldr	x1, [x0]
  423a78:	d1000421 	sub	x1, x1, #0x1
  423a7c:	f9000001 	str	x1, [x0]
  423a80:	b5000081 	cbnz	x1, 423a90 <_PyEval_EvalFrameDefault+0x6b80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2705
  423a84:	f9400401 	ldr	x1, [x0, #8]
  423a88:	f9401821 	ldr	x1, [x1, #48]
  423a8c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2706 (discriminator 3)
  423a90:	79400260 	ldrh	w0, [x19]
  423a94:	3943a3e2 	ldrb	w2, [sp, #232]
  423a98:	53087c19 	lsr	w25, w0, #8
  423a9c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2700 (discriminator 3)
  423aa0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2706 (discriminator 3)
  423aa4:	2a020000 	orr	w0, w0, w2
  423aa8:	92401c03 	and	x3, x0, #0xff
  423aac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423ab0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4110
  423ab4:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4111
  423ab8:	d0001c02 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  423abc:	910c4042 	add	x2, x2, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4114
  423ac0:	f9400001 	ldr	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4109
  423ac4:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4112
  423ac8:	eb02001f 	cmp	x0, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4109
  423acc:	91000b18 	add	x24, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4112
  423ad0:	8b39c705 	add	x5, x24, w25, sxtw #1
  423ad4:	9a9810b8 	csel	x24, x5, x24, ne	// ne = any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4114
  423ad8:	d1000421 	sub	x1, x1, #0x1
  423adc:	f9000001 	str	x1, [x0]
  423ae0:	b5000081 	cbnz	x1, 423af0 <_PyEval_EvalFrameDefault+0x6be0>
  423ae4:	f9400401 	ldr	x1, [x0, #8]
  423ae8:	f9401821 	ldr	x1, [x1, #48]
  423aec:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4115 (discriminator 3)
  423af0:	79400300 	ldrh	w0, [x24]
  423af4:	3943a3e2 	ldrb	w2, [sp, #232]
  423af8:	53087c19 	lsr	w25, w0, #8
  423afc:	910442e1 	add	x1, x23, #0x110
  423b00:	2a020000 	orr	w0, w0, w2
  423b04:	92401c03 	and	x3, x0, #0xff
  423b08:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423b0c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4119
  423b10:	f85f8f80 	ldr	x0, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4120
  423b14:	d0001c01 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4118
  423b18:	f9001e98 	str	x24, [x20, #56]
  423b1c:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4120
  423b20:	910c4021 	add	x1, x1, #0x310
  423b24:	eb01001f 	cmp	x0, x1
  423b28:	54003280 	b.eq	424178 <_PyEval_EvalFrameDefault+0x7268>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4126 (discriminator 2)
  423b2c:	f9400001 	ldr	x1, [x0]
  423b30:	d1000421 	sub	x1, x1, #0x1
  423b34:	f9000001 	str	x1, [x0]
  423b38:	b5000081 	cbnz	x1, 423b48 <_PyEval_EvalFrameDefault+0x6c38>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4126
  423b3c:	f9400401 	ldr	x1, [x0, #8]
  423b40:	f9401821 	ldr	x1, [x1, #48]
  423b44:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4128 (discriminator 3)
  423b48:	79400260 	ldrh	w0, [x19]
  423b4c:	3943a3e2 	ldrb	w2, [sp, #232]
  423b50:	53087c19 	lsr	w25, w0, #8
  423b54:	910442e1 	add	x1, x23, #0x110
  423b58:	aa1303f8 	mov	x24, x19
  423b5c:	2a020000 	orr	w0, w0, w2
  423b60:	92401c03 	and	x3, x0, #0xff
  423b64:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423b68:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2269
  423b6c:	f85f8f81 	ldr	x1, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2270
  423b70:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423b74:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2270
  423b78:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  423b7c:	f9400802 	ldr	x2, [x0, #16]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51
  423b80:	f9401003 	ldr	x3, [x0, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423b84:	f9001e98 	str	x24, [x20, #56]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:51
  423b88:	eb03005f 	cmp	x2, x3
  423b8c:	5400256a 	b.ge	424038 <_PyEval_EvalFrameDefault+0x7128>  // b.tcont
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  423b90:	f9400c04 	ldr	x4, [x0, #24]
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:53
  423b94:	91000443 	add	x3, x2, #0x1
PyList_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/listobject.h:46
  423b98:	f8227881 	str	x1, [x4, x2, lsl #3]
Py_SET_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:174
  423b9c:	f9000803 	str	x3, [x0, #16]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2274
  423ba0:	79400260 	ldrh	w0, [x19]
  423ba4:	3943a3e2 	ldrb	w2, [sp, #232]
  423ba8:	53087c19 	lsr	w25, w0, #8
  423bac:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2268
  423bb0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2274
  423bb4:	2a020000 	orr	w0, w0, w2
  423bb8:	92401c03 	and	x3, x0, #0xff
  423bbc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423bc0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2278
  423bc4:	f85f8f96 	ldr	x22, [x28, #-8]!
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2279
  423bc8:	4b1903e5 	neg	w5, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423bcc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423bd0:	f865db80 	ldr	x0, [x28, w5, sxtw #3]
  423bd4:	aa1603e1 	mov	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423bd8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423bdc:	9402f179 	bl	4e01c0 <PySet_Add>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2282
  423be0:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2281
  423be4:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2282
  423be8:	d1000420 	sub	x0, x1, #0x1
  423bec:	f90002c0 	str	x0, [x22]
  423bf0:	b50000a0 	cbnz	x0, 423c04 <_PyEval_EvalFrameDefault+0x6cf4>
  423bf4:	f94006c1 	ldr	x1, [x22, #8]
  423bf8:	aa1603e0 	mov	x0, x22
  423bfc:	f9401821 	ldr	x1, [x1, #48]
  423c00:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2283 (discriminator 3)
  423c04:	35006fda 	cbnz	w26, 4249fc <_PyEval_EvalFrameDefault+0x7aec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2286
  423c08:	79400260 	ldrh	w0, [x19]
  423c0c:	3943a3e2 	ldrb	w2, [sp, #232]
  423c10:	53087c19 	lsr	w25, w0, #8
  423c14:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2277
  423c18:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2286
  423c1c:	2a020000 	orr	w0, w0, w2
  423c20:	92401c03 	and	x3, x0, #0xff
  423c24:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423c28:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2015
  423c2c:	a97f6f9a 	ldp	x26, x27, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c30:	f9400741 	ldr	x1, [x26, #8]
  423c34:	f0001bc0 	adrp	x0, 79e000 <_PyAsyncGenWrappedValue_Type+0xc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2012
  423c38:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c3c:	91370000 	add	x0, x0, #0xdc0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2012
  423c40:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2016
  423c44:	eb00003f 	cmp	x1, x0
  423c48:	54fcd2a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2017 (discriminator 2)
  423c4c:	f9400760 	ldr	x0, [x27, #8]
  423c50:	eb01001f 	cmp	x0, x1
  423c54:	54fcd241 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2019 (discriminator 2)
  423c58:	fd400b41 	ldr	d1, [x26, #16]
  423c5c:	fd400b60 	ldr	d0, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2020 (discriminator 2)
  423c60:	1e603820 	fsub	d0, d1, d0
  423c64:	9401e8d3 	bl	49dfb0 <PyFloat_FromDouble>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 2)
  423c68:	f9400361 	ldr	x1, [x27]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2020 (discriminator 2)
  423c6c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2021 (discriminator 2)
  423c70:	f81f0396 	stur	x22, [x28, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 2)
  423c74:	d1000420 	sub	x0, x1, #0x1
  423c78:	f9000360 	str	x0, [x27]
  423c7c:	b4002b00 	cbz	x0, 4241dc <_PyEval_EvalFrameDefault+0x72cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2023 (discriminator 3)
  423c80:	f9400340 	ldr	x0, [x26]
  423c84:	d1000400 	sub	x0, x0, #0x1
  423c88:	f9000340 	str	x0, [x26]
  423c8c:	b4002a20 	cbz	x0, 4241d0 <_PyEval_EvalFrameDefault+0x72c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2024 (discriminator 3)
  423c90:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2025 (discriminator 3)
  423c94:	b40028f6 	cbz	x22, 4241b0 <_PyEval_EvalFrameDefault+0x72a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2029
  423c98:	79400b00 	ldrh	w0, [x24, #4]
  423c9c:	3943a3e2 	ldrb	w2, [sp, #232]
  423ca0:	53087c19 	lsr	w25, w0, #8
  423ca4:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2028
  423ca8:	91001318 	add	x24, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2029
  423cac:	2a020000 	orr	w0, w0, w2
  423cb0:	92401c03 	and	x3, x0, #0xff
  423cb4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423cb8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4144
  423cbc:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4146
  423cc0:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  423cc4:	f9001e98 	str	x24, [x20, #56]
  423cc8:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4146
  423ccc:	91388000 	add	x0, x0, #0xe20
  423cd0:	eb0002df 	cmp	x22, x0
  423cd4:	54004c80 	b.eq	424664 <_PyEval_EvalFrameDefault+0x7754>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4151
  423cd8:	b0001b60 	adrp	x0, 790000 <kill@GLIBC_2.17>
  423cdc:	91390000 	add	x0, x0, #0xe40
  423ce0:	eb0002df 	cmp	x22, x0
  423ce4:	54004ac0 	b.eq	42463c <_PyEval_EvalFrameDefault+0x772c>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4155
  423ce8:	aa1603e0 	mov	x0, x22
  423cec:	9402c40d 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4156
  423cf0:	7100001f 	cmp	w0, #0x0
  423cf4:	540049ed 	b.le	424630 <_PyEval_EvalFrameDefault+0x7720>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  423cf8:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4157
  423cfc:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  423d00:	d1000400 	sub	x0, x0, #0x1
  423d04:	f90002c0 	str	x0, [x22]
  423d08:	b40048a0 	cbz	x0, 42461c <_PyEval_EvalFrameDefault+0x770c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  423d0c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4164 (discriminator 14)
  423d10:	79400300 	ldrh	w0, [x24]
  423d14:	3943a3e2 	ldrb	w2, [sp, #232]
  423d18:	53087c19 	lsr	w25, w0, #8
  423d1c:	910442e1 	add	x1, x23, #0x110
  423d20:	2a020000 	orr	w0, w0, w2
  423d24:	92401c03 	and	x3, x0, #0xff
  423d28:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423d2c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1926
  423d30:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  423d34:	f9001e98 	str	x24, [x20, #56]
  423d38:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1927
  423d3c:	aa1603e0 	mov	x0, x22
  423d40:	9402c3f8 	bl	4d4d20 <PyObject_IsTrue>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1928
  423d44:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1927
  423d48:	2a0003fa 	mov	w26, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1928
  423d4c:	d1000420 	sub	x0, x1, #0x1
  423d50:	f90002c0 	str	x0, [x22]
  423d54:	b50000a0 	cbnz	x0, 423d68 <_PyEval_EvalFrameDefault+0x6e58>
  423d58:	f94006c1 	ldr	x1, [x22, #8]
  423d5c:	aa1603e0 	mov	x0, x22
  423d60:	f9401821 	ldr	x1, [x1, #48]
  423d64:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1929 (discriminator 3)
  423d68:	7100035f 	cmp	w26, #0x0
  423d6c:	35001ada 	cbnz	w26, 4240c4 <_PyEval_EvalFrameDefault+0x71b4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d70:	b0001b62 	adrp	x2, 790000 <kill@GLIBC_2.17>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1932
  423d74:	79400260 	ldrh	w0, [x19]
  423d78:	53087c19 	lsr	w25, w0, #8
  423d7c:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d80:	f9471043 	ldr	x3, [x2, #3616]
  423d84:	91388044 	add	x4, x2, #0xe20
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  423d88:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423d8c:	91000463 	add	x3, x3, #0x1
  423d90:	f9071043 	str	x3, [x2, #3616]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1931
  423d94:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1932
  423d98:	3943a3e2 	ldrb	w2, [sp, #232]
  423d9c:	2a020000 	orr	w0, w0, w2
  423da0:	92401c03 	and	x3, x0, #0xff
  423da4:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423da8:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423dac:	f9400aa0 	ldr	x0, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2229
  423db0:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423db4:	f942c800 	ldr	x0, [x0, #1424]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2229
  423db8:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2230
  423dbc:	b5fcc700 	cbnz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2231 (discriminator 2)
  423dc0:	a97f2384 	ldp	x4, x8, [x28, #-16]
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133 (discriminator 2)
  423dc4:	f9400480 	ldr	x0, [x4, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2236 (discriminator 2)
  423dc8:	b9400701 	ldr	w1, [x24, #4]
  423dcc:	b9418002 	ldr	w2, [x0, #384]
  423dd0:	6b01005f 	cmp	w2, w1
  423dd4:	54fcc641 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2238 (discriminator 2)
  423dd8:	f941c01b 	ldr	x27, [x0, #896]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2241 (discriminator 2)
  423ddc:	79401300 	ldrh	w0, [x24, #8]
  423de0:	b9408361 	ldr	w1, [x27, #128]
  423de4:	6b00003f 	cmp	w1, w0
  423de8:	54fcc5a1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2242 (discriminator 2)
  423dec:	f9401b7a 	ldr	x26, [x27, #48]
_PyThreadState_HasStackSpace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423df0:	f9409ab7 	ldr	x23, [x21, #304]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423df4:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2243 (discriminator 2)
  423df8:	b9404741 	ldr	w1, [x26, #68]
  423dfc:	b9404f42 	ldr	w2, [x26, #76]
  423e00:	0b010041 	add	w1, w2, w1
  423e04:	93407c21 	sxtw	x1, w1
  423e08:	91002421 	add	x1, x1, #0x9
_PyThreadState_HasStackSpace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 2)
  423e0c:	b4004d57 	cbz	x23, 4247b4 <_PyEval_EvalFrameDefault+0x78a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:207 (discriminator 1)
  423e10:	f9409ea0 	ldr	x0, [x21, #312]
  423e14:	cb170000 	sub	x0, x0, x23
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:206 (discriminator 1)
  423e18:	eb800c3f 	cmp	x1, x0, asr #3
  423e1c:	54004cc2 	b.cs	4247b4 <_PyEval_EvalFrameDefault+0x78a4>  // b.hs, b.nlast
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:215 (discriminator 6)
  423e20:	8b010ee1 	add	x1, x23, x1, lsl #3
  423e24:	f9009aa1 	str	x1, [x21, #304]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e28:	f9400360 	ldr	x0, [x27]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:108
  423e2c:	a9410f65 	ldp	x5, x3, [x27, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:113
  423e30:	9102db41 	add	x1, x26, #0xb6
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2253
  423e34:	d100439c 	sub	x28, x28, #0x10
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e38:	91000400 	add	x0, x0, #0x1
  423e3c:	f9000360 	str	x0, [x27]
  423e40:	f9400340 	ldr	x0, [x26]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:106
  423e44:	f90002fb 	str	x27, [x23]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423e48:	91000400 	add	x0, x0, #0x1
  423e4c:	f9000340 	str	x0, [x26]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:108
  423e50:	a9008ee5 	stp	x5, x3, [x23, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:107
  423e54:	a901eaff 	stp	xzr, x26, [x23, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:112
  423e58:	f90016ff 	str	xzr, [x23, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:113
  423e5c:	f9001ee1 	str	x1, [x23, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:111
  423e60:	b90042e2 	str	w2, [x23, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:114
  423e64:	79008aff 	strh	wzr, [x23, #68]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2255
  423e68:	a904a2e4 	stp	x4, x8, [x23, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2256
  423e6c:	7100085f 	cmp	w2, #0x2
  423e70:	540000cd 	b.le	423e88 <_PyEval_EvalFrameDefault+0x6f78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2257
  423e74:	52800001 	mov	w1, #0x0                   	// #0
  423e78:	910162e0 	add	x0, x23, #0x58
  423e7c:	51000842 	sub	w2, w2, #0x2
  423e80:	d37df042 	lsl	x2, x2, #3
  423e84:	97ffe36f 	bl	41cc40 <memset@plt>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423e88:	91012280 	add	x0, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2261
  423e8c:	91002307 	add	x7, x24, #0x8
  423e90:	b94022a3 	ldr	w3, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2263
  423e94:	f9007bf7 	str	x23, [sp, #240]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423e98:	cb000380 	sub	x0, x28, x0
  423e9c:	9343fc00 	asr	x0, x0, #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2261
  423ea0:	f9001e87 	str	x7, [x20, #56]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  423ea4:	b9004280 	str	w0, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2262
  423ea8:	f9001af4 	str	x20, [x23, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2265
  423eac:	aa1703f4 	mov	x20, x23
  423eb0:	17ffe431 	b	41cf74 <_PyEval_EvalFrameDefault+0x64>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1797
  423eb4:	8b39ce80 	add	x0, x20, w25, sxtw #3
  423eb8:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1796
  423ebc:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1797
  423ec0:	93407f36 	sxtw	x22, w25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1796
  423ec4:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1798
  423ec8:	b4001201 	cbz	x1, 424108 <_PyEval_EvalFrameDefault+0x71f8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423ecc:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ed0:	79400700 	ldrh	w0, [x24, #2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423ed4:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ed8:	53087c19 	lsr	w25, w0, #8
  423edc:	910442e2 	add	x2, x23, #0x110
  423ee0:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423ee4:	91000463 	add	x3, x3, #0x1
  423ee8:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423eec:	f80084c1 	str	x1, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ef0:	3943a3e1 	ldrb	w1, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1802
  423ef4:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1803
  423ef8:	2a010000 	orr	w0, w0, w1
  423efc:	92401c03 	and	x3, x0, #0xff
  423f00:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423f04:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1808
  423f08:	f9404fe0 	ldr	x0, [sp, #152]
  423f0c:	8b39cc05 	add	x5, x0, w25, sxtw #3
  423f10:	f9400ca2 	ldr	x2, [x5, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f14:	aa1c03e6 	mov	x6, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f18:	79400700 	ldrh	w0, [x24, #2]
  423f1c:	53087c19 	lsr	w25, w0, #8
  423f20:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423f24:	f9400043 	ldr	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1806
  423f28:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f2c:	91000b18 	add	x24, x24, #0x2
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423f30:	91000463 	add	x3, x3, #0x1
  423f34:	f9000043 	str	x3, [x2]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f38:	f80084c2 	str	x2, [x6], #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f3c:	3943a3e2 	ldrb	w2, [sp, #232]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1810
  423f40:	aa0603fc 	mov	x28, x6
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1811
  423f44:	2a020000 	orr	w0, w0, w2
  423f48:	92401c03 	and	x3, x0, #0xff
  423f4c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  423f50:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  423f54:	f85f8381 	ldur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1854
  423f58:	f9001e98 	str	x24, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  423f5c:	8b39ce85 	add	x5, x20, w25, sxtw #3
  423f60:	d100239a 	sub	x26, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856
  423f64:	f94024a0 	ldr	x0, [x5, #72]
  423f68:	f90024a1 	str	x1, [x5, #72]
  423f6c:	b4000100 	cbz	x0, 423f8c <_PyEval_EvalFrameDefault+0x707c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856 (discriminator 1)
  423f70:	f9400001 	ldr	x1, [x0]
  423f74:	d1000421 	sub	x1, x1, #0x1
  423f78:	f9000001 	str	x1, [x0]
  423f7c:	b5000081 	cbnz	x1, 423f8c <_PyEval_EvalFrameDefault+0x707c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1856
  423f80:	f9400401 	ldr	x1, [x0, #8]
  423f84:	f9401821 	ldr	x1, [x1, #48]
  423f88:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1859 (discriminator 5)
  423f8c:	39400f16 	ldrb	w22, [x24, #3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1858 (discriminator 5)
  423f90:	91001313 	add	x19, x24, #0x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1859 (discriminator 5)
  423f94:	8b160e80 	add	x0, x20, x22, lsl #3
  423f98:	f9402401 	ldr	x1, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1860 (discriminator 5)
  423f9c:	b4000b41 	cbz	x1, 424104 <_PyEval_EvalFrameDefault+0x71f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423fa0:	f9400023 	ldr	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1865
  423fa4:	79400b00 	ldrh	w0, [x24, #4]
  423fa8:	53087c19 	lsr	w25, w0, #8
  423fac:	910442e2 	add	x2, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1858
  423fb0:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  423fb4:	91000463 	add	x3, x3, #0x1
  423fb8:	f9000023 	str	x3, [x1]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1864
  423fbc:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1865
  423fc0:	3943a3e1 	ldrb	w1, [sp, #232]
  423fc4:	2a010000 	orr	w0, w0, w1
  423fc8:	92401c03 	and	x3, x0, #0xff
  423fcc:	f8637841 	ldr	x1, [x2, x3, lsl #3]
  423fd0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1916
  423fd4:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1915
  423fd8:	f9001e98 	str	x24, [x20, #56]
  423fdc:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1917
  423fe0:	aa1603e0 	mov	x0, x22
  423fe4:	9400e747 	bl	45dd00 <PyNumber_Negative>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1918
  423fe8:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1917
  423fec:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1918
  423ff0:	d1000420 	sub	x0, x1, #0x1
  423ff4:	f90002c0 	str	x0, [x22]
  423ff8:	b50000a0 	cbnz	x0, 42400c <_PyEval_EvalFrameDefault+0x70fc>
  423ffc:	f94006c1 	ldr	x1, [x22, #8]
  424000:	aa1603e0 	mov	x0, x22
  424004:	f9401821 	ldr	x1, [x1, #48]
  424008:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1919 (discriminator 3)
  42400c:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1920 (discriminator 3)
  424010:	b4000c9a 	cbz	x26, 4241a0 <_PyEval_EvalFrameDefault+0x7290>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1922
  424014:	79400260 	ldrh	w0, [x19]
  424018:	3943a3e2 	ldrb	w2, [sp, #232]
  42401c:	53087c19 	lsr	w25, w0, #8
  424020:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1915
  424024:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1922
  424028:	2a020000 	orr	w0, w0, w2
  42402c:	92401c03 	and	x3, x0, #0xff
  424030:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424034:	d61f0020 	br	x1
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:56
  424038:	94021afa 	bl	4aac20 <_PyList_AppendTakeRefListResize>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2271
  42403c:	36ffdb20 	tbz	w0, #31, 423ba0 <_PyEval_EvalFrameDefault+0x6c90>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424040:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2269
  424044:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424048:	91012297 	add	x23, x20, #0x48
  42404c:	17ffe415 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1944
  424050:	f85f8396 	ldur	x22, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1943
  424054:	f9001e98 	str	x24, [x20, #56]
  424058:	91000b13 	add	x19, x24, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1945
  42405c:	aa1603e0 	mov	x0, x22
  424060:	9400e768 	bl	45de00 <PyNumber_Invert>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1946
  424064:	f94002c1 	ldr	x1, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1945
  424068:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1946
  42406c:	d1000420 	sub	x0, x1, #0x1
  424070:	f90002c0 	str	x0, [x22]
  424074:	b50000a0 	cbnz	x0, 424088 <_PyEval_EvalFrameDefault+0x7178>
  424078:	f94006c1 	ldr	x1, [x22, #8]
  42407c:	aa1603e0 	mov	x0, x22
  424080:	f9401821 	ldr	x1, [x1, #48]
  424084:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1947 (discriminator 3)
  424088:	f81f839a 	stur	x26, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1948 (discriminator 3)
  42408c:	b40005fa 	cbz	x26, 424148 <_PyEval_EvalFrameDefault+0x7238>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1950
  424090:	79400260 	ldrh	w0, [x19]
  424094:	3943a3e2 	ldrb	w2, [sp, #232]
  424098:	53087c19 	lsr	w25, w0, #8
  42409c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1943
  4240a0:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1950
  4240a4:	2a020000 	orr	w0, w0, w2
  4240a8:	92401c03 	and	x3, x0, #0xff
  4240ac:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4240b0:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5445
  4240b4:	f85f82c0 	ldur	x0, [x22, #-8]
  4240b8:	d10022c1 	sub	x1, x22, #0x8
  4240bc:	f9001f40 	str	x0, [x26, #56]
  4240c0:	17fffc10 	b	423100 <_PyEval_EvalFrameDefault+0x61f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1934
  4240c4:	540004ad 	b.le	424158 <_PyEval_EvalFrameDefault+0x7248>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240c8:	90001b62 	adrp	x2, 790000 <kill@GLIBC_2.17>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1937
  4240cc:	79400260 	ldrh	w0, [x19]
  4240d0:	53087c19 	lsr	w25, w0, #8
  4240d4:	910442e1 	add	x1, x23, #0x110
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240d8:	f9472043 	ldr	x3, [x2, #3648]
  4240dc:	91390044 	add	x4, x2, #0xe40
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1925
  4240e0:	aa1303f8 	mov	x24, x19
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4240e4:	91000463 	add	x3, x3, #0x1
  4240e8:	f9072043 	str	x3, [x2, #3648]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1936
  4240ec:	f81f8384 	stur	x4, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1937
  4240f0:	3943a3e2 	ldrb	w2, [sp, #232]
  4240f4:	2a020000 	orr	w0, w0, w2
  4240f8:	92401c03 	and	x3, x0, #0xff
  4240fc:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424100:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1855
  424104:	aa1a03fc 	mov	x28, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5759
  424108:	f9401280 	ldr	x0, [x20, #32]
  42410c:	b0001ba2 	adrp	x2, 799000 <_PyExc_TabError+0x120>
  424110:	aa1603e1 	mov	x1, x22
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424114:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5759
  424118:	f9439858 	ldr	x24, [x2, #1840]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5763
  42411c:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5759
  424120:	f9403000 	ldr	x0, [x0, #96]
  424124:	940300ff 	bl	4e4520 <PyTuple_GetItem>
  424128:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42412c:	aa0003e3 	mov	x3, x0
  424130:	aa1803e1 	mov	x1, x24
  424134:	aa1503e0 	mov	x0, x21
  424138:	9116c042 	add	x2, x2, #0x5b0
  42413c:	940541bd 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424140:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5763
  424144:	17ffe3d7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424148:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42414c:	aa1c03f6 	mov	x22, x28
  424150:	91012297 	add	x23, x20, #0x48
  424154:	17ffe3d3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424158:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1939
  42415c:	d1002396 	sub	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424160:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1940
  424164:	17ffe3cf 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424168:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5573
  42416c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424170:	91012297 	add	x23, x20, #0x48
  424174:	17ffe3cb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424178:	f9400002 	ldr	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  42417c:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4122
  424180:	4b1903e5 	neg	w5, w25
  424184:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424188:	d1000442 	sub	x2, x2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  42418c:	91019021 	add	x1, x1, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424190:	f9000002 	str	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4123
  424194:	b9400020 	ldr	w0, [x1]
  424198:	34ffcd80 	cbz	w0, 423b48 <_PyEval_EvalFrameDefault+0x6c38>
  42419c:	17ffed2e 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4241a0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241a4:	aa1c03f6 	mov	x22, x28
  4241a8:	91012297 	add	x23, x20, #0x48
  4241ac:	17ffe3bd 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4241b0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2024
  4241b4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241b8:	91012297 	add	x23, x20, #0x48
  4241bc:	17ffe3b9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4241c0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5327
  4241c4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241c8:	91012297 	add	x23, x20, #0x48
  4241cc:	17ffe3b5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2023 (discriminator 1)
  4241d0:	aa1a03e0 	mov	x0, x26
  4241d4:	9401e91b 	bl	49e640 <_PyFloat_ExactDealloc>
  4241d8:	17fffeae 	b	423c90 <_PyEval_EvalFrameDefault+0x6d80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2022 (discriminator 1)
  4241dc:	aa1b03e0 	mov	x0, x27
  4241e0:	9401e918 	bl	49e640 <_PyFloat_ExactDealloc>
  4241e4:	17fffea7 	b	423c80 <_PyEval_EvalFrameDefault+0x6d70>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  4241e8:	f940075b 	ldr	x27, [x26, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2710
  4241ec:	aa1a03e0 	mov	x0, x26
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4241f0:	91012297 	add	x23, x20, #0x48
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4241f4:	f9400361 	ldr	x1, [x27]
  4241f8:	91000421 	add	x1, x1, #0x1
  4241fc:	f9000361 	str	x1, [x27]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2710
  424200:	9401af14 	bl	48fe50 <PyException_GetTraceback>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2711
  424204:	aa0003e3 	mov	x3, x0
  424208:	aa1a03e2 	mov	x2, x26
  42420c:	aa1b03e1 	mov	x1, x27
  424210:	aa1503e0 	mov	x0, x21
  424214:	9405be2f 	bl	593ad0 <_PyErr_Restore>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2712
  424218:	17ffe3b4 	b	41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1883
  42421c:	aa0003fc 	mov	x28, x0
  424220:	17ffffba 	b	424108 <_PyEval_EvalFrameDefault+0x71f8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424224:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424228:	91012297 	add	x23, x20, #0x48
  42422c:	17ffe39d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4089
  424230:	540005c1 	b.ne	4242e8 <_PyEval_EvalFrameDefault+0x73d8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4074
  424234:	aa1303f8 	mov	x24, x19
  424238:	17fff38b 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  42423c:	f9400360 	ldr	x0, [x27]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424240:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  424244:	d1000400 	sub	x0, x0, #0x1
  424248:	f9000360 	str	x0, [x27]
  42424c:	b4000200 	cbz	x0, 42428c <_PyEval_EvalFrameDefault+0x737c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424250:	f94032a0 	ldr	x0, [x21, #96]
  424254:	17ffe393 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3965
  424258:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42425c:	f0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  424260:	aa1503e0 	mov	x0, x21
  424264:	f943a021 	ldr	x1, [x1, #1856]
  424268:	9139c042 	add	x2, x2, #0xe70
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42426c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3965
  424270:	9405c4cc 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3967
  424274:	f9400360 	ldr	x0, [x27]
  424278:	d1000400 	sub	x0, x0, #0x1
  42427c:	f9000360 	str	x0, [x27]
  424280:	b4000120 	cbz	x0, 4242a4 <_PyEval_EvalFrameDefault+0x7394>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424284:	f94032a0 	ldr	x0, [x21, #96]
  424288:	17ffe386 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3931
  42428c:	f9400761 	ldr	x1, [x27, #8]
  424290:	aa1b03e0 	mov	x0, x27
  424294:	f9401821 	ldr	x1, [x1, #48]
  424298:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42429c:	f94032a0 	ldr	x0, [x21, #96]
  4242a0:	17ffe380 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3967
  4242a4:	f9400761 	ldr	x1, [x27, #8]
  4242a8:	aa1b03e0 	mov	x0, x27
  4242ac:	f9401821 	ldr	x1, [x1, #48]
  4242b0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242b4:	f94032a0 	ldr	x0, [x21, #96]
  4242b8:	17ffe37a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2671
  4242bc:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4242c0:	f0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  4242c4:	aa1503e0 	mov	x0, x21
  4242c8:	f943a021 	ldr	x1, [x1, #1856]
  4242cc:	91328042 	add	x2, x2, #0xca0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2672
  4242d0:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2671
  4242d4:	9405c4b3 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242d8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2672
  4242dc:	17ffe371 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4242e0:	91012299 	add	x25, x20, #0x48
  4242e4:	17fffc15 	b	423338 <_PyEval_EvalFrameDefault+0x6428>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242e8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4075
  4242ec:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4242f0:	91012297 	add	x23, x20, #0x48
  4242f4:	17ffe36b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4242f8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4242fc:	91012297 	add	x23, x20, #0x48
  424300:	17ffe368 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  424304:	f9400aa2 	ldr	x2, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  424308:	b94026a1 	ldr	w1, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  42430c:	b9406042 	ldr	w2, [x2, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  424310:	4b000028 	sub	w8, w1, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  424314:	6b02011f 	cmp	w8, w2
  424318:	5400040b 	b.lt	424398 <_PyEval_EvalFrameDefault+0x7488>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  42431c:	b9402aa1 	ldr	w1, [x21, #40]
  424320:	34000101 	cbz	w1, 424340 <_PyEval_EvalFrameDefault+0x7430>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  424324:	3100c81f 	cmn	w0, #0x32
  424328:	54ff648a 	b.ge	422fb8 <_PyEval_EvalFrameDefault+0x60a8>  // b.tcont
  42432c:	17ffe487 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424330:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424334:	aa1c03f6 	mov	x22, x28
  424338:	91012297 	add	x23, x20, #0x48
  42433c:	17ffe359 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  424340:	7100001f 	cmp	w0, #0x0
  424344:	54ff63ac 	b.gt	422fb8 <_PyEval_EvalFrameDefault+0x60a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  424348:	52800021 	mov	w1, #0x1                   	// #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  42434c:	b0001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  424350:	b00011a3 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  424354:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424358:	9119c063 	add	x3, x3, #0x670
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  42435c:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  424360:	f9463001 	ldr	x1, [x0, #3168]
  424364:	91262042 	add	x2, x2, #0x988
  424368:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42436c:	aa1c03f6 	mov	x22, x28
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  424370:	9405c368 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  424374:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  424378:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42437c:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424380:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  424384:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  424388:	11000442 	add	w2, w2, #0x1
  42438c:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  424390:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  424394:	17ffe343 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  424398:	0b020000 	add	w0, w0, w2
  42439c:	4b010000 	sub	w0, w0, w1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  4243a0:	29040aa0 	stp	w0, w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  4243a4:	17fffb05 	b	422fb8 <_PyEval_EvalFrameDefault+0x60a8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4243a8:	f94032a0 	ldr	x0, [x21, #96]
  4243ac:	17ffe33d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921
  4243b0:	d2800000 	mov	x0, #0x0                   	// #0
  4243b4:	53017f65 	lsr	w5, w27, #1
  4243b8:	d37ceca5 	lsl	x5, x5, #4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4922 (discriminator 3)
  4243bc:	3ce06ac0 	ldr	q0, [x22, x0]
  4243c0:	3ca06860 	str	q0, [x3, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  4243c4:	91004000 	add	x0, x0, #0x10
  4243c8:	eb05001f 	cmp	x0, x5
  4243cc:	54ffff81 	b.ne	4243bc <_PyEval_EvalFrameDefault+0x74ac>  // b.any
  4243d0:	121f7b60 	and	w0, w27, #0xfffffffe
  4243d4:	360751fb 	tbz	w27, #0, 422e10 <_PyEval_EvalFrameDefault+0x5f00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4922 (discriminator 3)
  4243d8:	2a0003e3 	mov	w3, w0
  4243dc:	8b20cc80 	add	x0, x4, w0, sxtw #3
  4243e0:	f8637ac3 	ldr	x3, [x22, x3, lsl #3]
  4243e4:	f9002403 	str	x3, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4921 (discriminator 3)
  4243e8:	17fffa8a 	b	422e10 <_PyEval_EvalFrameDefault+0x5f00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5750
  4243ec:	f94032a0 	ldr	x0, [x21, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5749
  4243f0:	f85f8398 	ldur	x24, [x28, #-8]
  4243f4:	aa1903f6 	mov	x22, x25
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5750
  4243f8:	b4000220 	cbz	x0, 42443c <_PyEval_EvalFrameDefault+0x752c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5753
  4243fc:	f9400300 	ldr	x0, [x24]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424400:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5753
  424404:	d1000400 	sub	x0, x0, #0x1
  424408:	f9000300 	str	x0, [x24]
  42440c:	b40000c0 	cbz	x0, 424424 <_PyEval_EvalFrameDefault+0x7514>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424410:	f94032a0 	ldr	x0, [x21, #96]
  424414:	17ffe323 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424418:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42441c:	91012297 	add	x23, x20, #0x48
  424420:	17ffe320 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5753
  424424:	f9400701 	ldr	x1, [x24, #8]
  424428:	aa1803e0 	mov	x0, x24
  42442c:	f9401821 	ldr	x1, [x1, #48]
  424430:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424434:	f94032a0 	ldr	x0, [x21, #96]
  424438:	17ffe31a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5751
  42443c:	aa1803e0 	mov	x0, x24
  424440:	9405c42c 	bl	5954f0 <_PyErr_SetKeyError>
  424444:	17ffffee 	b	4243fc <_PyEval_EvalFrameDefault+0x74ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2762
  424448:	940272ce 	bl	4c0f80 <PyDict_SetItem>
  42444c:	2a0003fb 	mov	w27, w0
  424450:	17fff5e1 	b	421bd4 <_PyEval_EvalFrameDefault+0x4cc4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424454:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5362
  424458:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42445c:	91012297 	add	x23, x20, #0x48
  424460:	17ffe310 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2756
  424464:	f0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  424468:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  42446c:	aa0103e3 	mov	x3, x1
  424470:	91336042 	add	x2, x2, #0xcd8
  424474:	f943a001 	ldr	x1, [x0, #1856]
  424478:	aa1503e0 	mov	x0, x21
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42447c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2756
  424480:	9405c324 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2758
  424484:	f9400340 	ldr	x0, [x26]
  424488:	d1000400 	sub	x0, x0, #0x1
  42448c:	f9000340 	str	x0, [x26]
  424490:	b40000c0 	cbz	x0, 4244a8 <_PyEval_EvalFrameDefault+0x7598>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424494:	f94032a0 	ldr	x0, [x21, #96]
  424498:	17ffe302 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  42449c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4244a0:	91012297 	add	x23, x20, #0x48
  4244a4:	17ffe2ff 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2758
  4244a8:	f9400741 	ldr	x1, [x26, #8]
  4244ac:	aa1a03e0 	mov	x0, x26
  4244b0:	f9401821 	ldr	x1, [x1, #48]
  4244b4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4244b8:	f94032a0 	ldr	x0, [x21, #96]
  4244bc:	17ffe2f9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6762
  4244c0:	f94032a0 	ldr	x0, [x21, #96]
  4244c4:	b5fec060 	cbnz	x0, 421cd0 <_PyEval_EvalFrameDefault+0x4dc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6764
  4244c8:	f9400300 	ldr	x0, [x24]
  4244cc:	d1000400 	sub	x0, x0, #0x1
  4244d0:	f9000300 	str	x0, [x24]
  4244d4:	b50000a0 	cbnz	x0, 4244e8 <_PyEval_EvalFrameDefault+0x75d8>
  4244d8:	f9400701 	ldr	x1, [x24, #8]
  4244dc:	aa1803e0 	mov	x0, x24
  4244e0:	f9401821 	ldr	x1, [x1, #48]
  4244e4:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2799
  4244e8:	f9400340 	ldr	x0, [x26]
  4244ec:	d1000400 	sub	x0, x0, #0x1
  4244f0:	f9000340 	str	x0, [x26]
  4244f4:	b50000a0 	cbnz	x0, 424508 <_PyEval_EvalFrameDefault+0x75f8>
  4244f8:	f9400741 	ldr	x1, [x26, #8]
  4244fc:	aa1a03e0 	mov	x0, x26
  424500:	f9401821 	ldr	x1, [x1, #48]
  424504:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2801 (discriminator 3)
  424508:	79400660 	ldrh	w0, [x19, #2]
  42450c:	3943a3e2 	ldrb	w2, [sp, #232]
  424510:	53087c19 	lsr	w25, w0, #8
  424514:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2800 (discriminator 3)
  424518:	91000a78 	add	x24, x19, #0x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2801 (discriminator 3)
  42451c:	2a020000 	orr	w0, w0, w2
  424520:	92401c03 	and	x3, x0, #0xff
  424524:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424528:	d61f0020 	br	x1
unpack_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6741
  42452c:	b0001b80 	adrp	x0, 795000 <property_methods+0x68>
  424530:	90001262 	adrp	x2, 670000 <_IO_stdin_used+0x1ab40>
  424534:	b94083e4 	ldr	w4, [sp, #128]
  424538:	2a1903e3 	mov	w3, w25
  42453c:	f9462c01 	ldr	x1, [x0, #3160]
  424540:	913fc042 	add	x2, x2, #0xff0
  424544:	aa1503e0 	mov	x0, x21
  424548:	9405c2f2 	bl	595110 <_PyErr_Format>
  42454c:	17fff5e1 	b	421cd0 <_PyEval_EvalFrameDefault+0x4dc0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6725
  424550:	b0001b97 	adrp	x23, 795000 <property_methods+0x68>
  424554:	aa1503e0 	mov	x0, x21
  424558:	f94622e1 	ldr	x1, [x23, #3136]
  42455c:	9405bfa1 	bl	5943e0 <_PyErr_ExceptionMatches>
  424560:	34febe40 	cbz	w0, 421d28 <_PyEval_EvalFrameDefault+0x4e18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6726
  424564:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6725
  424568:	f9406c00 	ldr	x0, [x0, #216]
  42456c:	b5febde0 	cbnz	x0, 421d28 <_PyEval_EvalFrameDefault+0x4e18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6726
  424570:	aa1a03e0 	mov	x0, x26
  424574:	9400eb13 	bl	45f1c0 <PySequence_Check>
  424578:	35febd80 	cbnz	w0, 421d28 <_PyEval_EvalFrameDefault+0x4e18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6728
  42457c:	f9400743 	ldr	x3, [x26, #8]
  424580:	90001262 	adrp	x2, 670000 <_IO_stdin_used+0x1ab40>
  424584:	f94622e1 	ldr	x1, [x23, #3136]
  424588:	aa1503e0 	mov	x0, x21
  42458c:	913f0042 	add	x2, x2, #0xfc0
  424590:	f9400c63 	ldr	x3, [x3, #24]
  424594:	9405c2df 	bl	595110 <_PyErr_Format>
  424598:	17fff5e4 	b	421d28 <_PyEval_EvalFrameDefault+0x4e18>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2795
  42459c:	f9400741 	ldr	x1, [x26, #8]
  4245a0:	aa1a03e0 	mov	x0, x26
  4245a4:	f9401821 	ldr	x1, [x1, #48]
  4245a8:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4245ac:	f94032a0 	ldr	x0, [x21, #96]
  4245b0:	17ffe2bc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4239
  4245b4:	f94032a0 	ldr	x0, [x21, #96]
  4245b8:	b5000260 	cbnz	x0, 424604 <_PyEval_EvalFrameDefault+0x76f4>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4245bc:	b0001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  4245c0:	f9418801 	ldr	x1, [x0, #784]
  4245c4:	910c401b 	add	x27, x0, #0x310
  4245c8:	91000421 	add	x1, x1, #0x1
  4245cc:	f9018801 	str	x1, [x0, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4246
  4245d0:	17ffef43 	b	4202dc <_PyEval_EvalFrameDefault+0x33cc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4183
  4245d4:	540001c1 	b.ne	42460c <_PyEval_EvalFrameDefault+0x76fc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4185
  4245d8:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4184
  4245dc:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4185
  4245e0:	d1000400 	sub	x0, x0, #0x1
  4245e4:	f90002c0 	str	x0, [x22]
  4245e8:	b50000a0 	cbnz	x0, 4245fc <_PyEval_EvalFrameDefault+0x76ec>
  4245ec:	f94006c1 	ldr	x1, [x22, #8]
  4245f0:	aa1603e0 	mov	x0, x22
  4245f4:	f9401821 	ldr	x1, [x1, #48]
  4245f8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4167
  4245fc:	aa1303f8 	mov	x24, x19
  424600:	17ffeeed 	b	4201b4 <_PyEval_EvalFrameDefault+0x32a4>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424604:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424608:	17ffe2a7 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
  42460c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424610:	aa1c03f6 	mov	x22, x28
  424614:	91012297 	add	x23, x20, #0x48
  424618:	17ffe2a2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4158
  42461c:	f94006c1 	ldr	x1, [x22, #8]
  424620:	aa1603e0 	mov	x0, x22
  424624:	f9401821 	ldr	x1, [x1, #48]
  424628:	d63f0020 	blr	x1
  42462c:	17fffdb8 	b	423d0c <_PyEval_EvalFrameDefault+0x6dfc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4160
  424630:	54000341 	b.ne	424698 <_PyEval_EvalFrameDefault+0x7788>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4161
  424634:	8b39c678 	add	x24, x19, w25, sxtw #1
  424638:	17fffdb6 	b	423d10 <_PyEval_EvalFrameDefault+0x6e00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4152
  42463c:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4153
  424640:	3943a3e2 	ldrb	w2, [sp, #232]
  424644:	78656a60 	ldrh	w0, [x19, x5]
  424648:	53087c19 	lsr	w25, w0, #8
  42464c:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4152
  424650:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4153
  424654:	2a020000 	orr	w0, w0, w2
  424658:	92401c03 	and	x3, x0, #0xff
  42465c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  424660:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424664:	79400700 	ldrh	w0, [x24, #2]
  424668:	3943a3e3 	ldrb	w3, [sp, #232]
  42466c:	53087c19 	lsr	w25, w0, #8
  424670:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424674:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4147
  424678:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4143
  42467c:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424680:	2a030000 	orr	w0, w0, w3
  424684:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424688:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  42468c:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  424690:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4149
  424694:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424698:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42469c:	aa1c03f6 	mov	x22, x28
  4246a0:	91012297 	add	x23, x20, #0x48
  4246a4:	17ffe27f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4246a8:	f94032a0 	ldr	x0, [x21, #96]
  4246ac:	17ffe27d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4246b0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4246b4:	aa1c03f6 	mov	x22, x28
  4246b8:	91012297 	add	x23, x20, #0x48
  4246bc:	17ffe279 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2782
  4246c0:	b0001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4246c4:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4246c8:	aa1603e3 	mov	x3, x22
  4246cc:	f9446801 	ldr	x1, [x0, #2256]
  4246d0:	91346042 	add	x2, x2, #0xd18
  4246d4:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2785
  4246d8:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2782
  4246dc:	94054055 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4246e0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4246e4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2785
  4246e8:	17ffe26e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2776
  4246ec:	f0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  4246f0:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4246f4:	aa1603e3 	mov	x3, x22
  4246f8:	f943a001 	ldr	x1, [x0, #1856]
  4246fc:	9133e042 	add	x2, x2, #0xcf8
  424700:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2778
  424704:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2776
  424708:	9405c282 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42470c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424710:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2778
  424714:	17ffe263 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2203 (discriminator 1)
  424718:	9402d19e 	bl	4d8d90 <PyObject_Free>
  42471c:	17fffc87 	b	423938 <_PyEval_EvalFrameDefault+0x6a28>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2178 (discriminator 1)
  424720:	9402d19c 	bl	4d8d90 <PyObject_Free>
  424724:	17fffc55 	b	423878 <_PyEval_EvalFrameDefault+0x6968>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2740
  424728:	90001ba1 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  42472c:	aa1503e0 	mov	x0, x21
  424730:	aa1c03f6 	mov	x22, x28
  424734:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424738:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2740
  42473c:	9405bf29 	bl	5943e0 <_PyErr_ExceptionMatches>
  424740:	35000120 	cbnz	w0, 424764 <_PyEval_EvalFrameDefault+0x7854>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424744:	f94032a0 	ldr	x0, [x21, #96]
  424748:	17ffe256 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2726
  42474c:	9402711d 	bl	4c0bc0 <_PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2728
  424750:	b40001a0 	cbz	x0, 424784 <_PyEval_EvalFrameDefault+0x7874>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  424754:	f9400001 	ldr	x1, [x0]
  424758:	91000421 	add	x1, x1, #0x1
  42475c:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  424760:	17fffca6 	b	4239f8 <_PyEval_EvalFrameDefault+0x6ae8>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2741
  424764:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424768:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  42476c:	aa1503e0 	mov	x0, x21
  424770:	f9446821 	ldr	x1, [x1, #2256]
  424774:	9132e042 	add	x2, x2, #0xcb8
  424778:	9405c38a 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42477c:	f94032a0 	ldr	x0, [x21, #96]
  424780:	17ffe248 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2729
  424784:	f94032a0 	ldr	x0, [x21, #96]
  424788:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42478c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2729
  424790:	b5fc48a0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2730
  424794:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424798:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  42479c:	aa1503e0 	mov	x0, x21
  4247a0:	f9446821 	ldr	x1, [x1, #2256]
  4247a4:	9132e042 	add	x2, x2, #0xcb8
  4247a8:	9405c37e 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4247ac:	f94032a0 	ldr	x0, [x21, #96]
  4247b0:	17ffe23c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:218 (discriminator 6)
  4247b4:	aa1503e0 	mov	x0, x21
  4247b8:	f90043e8 	str	x8, [sp, #128]
  4247bc:	f90053e4 	str	x4, [sp, #160]
  4247c0:	9406740c 	bl	5c17f0 <_PyThreadState_BumpFramePointerSlow>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2246 (discriminator 6)
  4247c4:	f94043e8 	ldr	x8, [sp, #128]
  4247c8:	f94053e4 	ldr	x4, [sp, #160]
_PyThreadState_BumpFramePointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:218 (discriminator 6)
  4247cc:	aa0003f7 	mov	x23, x0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2246 (discriminator 6)
  4247d0:	b50000c0 	cbnz	x0, 4247e8 <_PyEval_EvalFrameDefault+0x78d8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4247d4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4247d8:	91012297 	add	x23, x20, #0x48
  4247dc:	17ffe231 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1829
  4247e0:	aa0203fc 	mov	x28, x2
  4247e4:	17fffe49 	b	424108 <_PyEval_EvalFrameDefault+0x71f8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2251
  4247e8:	b9404f42 	ldr	w2, [x26, #76]
_PyFrame_InitializeSpecials():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:107
  4247ec:	f9401b7a 	ldr	x26, [x27, #48]
  4247f0:	17fffd8e 	b	423e28 <_PyEval_EvalFrameDefault+0x6f18>
Py_SIZE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:142
  4247f4:	f9400b59 	ldr	x25, [x26, #16]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7356
  4247f8:	f100033f 	cmp	x25, #0x0
  4247fc:	7a40c864 	ccmp	w3, #0x0, #0x4, gt
  424800:	54ff67c0 	b.eq	4234f8 <_PyEval_EvalFrameDefault+0x65e8>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7364
  424804:	f9400f41 	ldr	x1, [x26, #24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7365
  424808:	f9408803 	ldr	x3, [x0, #272]
  42480c:	aa1803e0 	mov	x0, x24
  424810:	f9400422 	ldr	x2, [x1, #8]
  424814:	d63f0060 	blr	x3
  424818:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7366
  42481c:	b4000b40 	cbz	x0, 424984 <_PyEval_EvalFrameDefault+0x7a74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 1)
  424820:	f94022a0 	ldr	x0, [x21, #64]
  424824:	b4001320 	cbz	x0, 424a88 <_PyEval_EvalFrameDefault+0x7b78>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 3)
  424828:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  42482c:	b9402ea2 	ldr	w2, [x21, #44]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 3)
  424830:	f9402aa1 	ldr	x1, [x21, #80]
  424834:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424838:	350000c2 	cbnz	w2, 424850 <_PyEval_EvalFrameDefault+0x7940>
  42483c:	aa1603e5 	mov	x5, x22
  424840:	52800084 	mov	w4, #0x4                   	// #4
  424844:	aa1503e2 	mov	x2, x21
  424848:	9405402e 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370
  42484c:	350003a0 	cbnz	w0, 4248c0 <_PyEval_EvalFrameDefault+0x79b0>
  424850:	d1000723 	sub	x3, x25, #0x1
  424854:	aa1b03e4 	mov	x4, x27
  424858:	91008342 	add	x2, x26, #0x20
  42485c:	aa1603e1 	mov	x1, x22
  424860:	aa1503e0 	mov	x0, x21
  424864:	940159b7 	bl	47af40 <_PyObject_FastCallDictTstate>
  424868:	aa0003f9 	mov	x25, x0
  42486c:	f94022a0 	ldr	x0, [x21, #64]
  424870:	b40002a0 	cbz	x0, 4248c4 <_PyEval_EvalFrameDefault+0x79b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 7)
  424874:	f9401ea2 	ldr	x2, [x21, #56]
  424878:	f9402aa1 	ldr	x1, [x21, #80]
  42487c:	f9400443 	ldr	x3, [x2, #8]
  424880:	b4001159 	cbz	x25, 424aa8 <_PyEval_EvalFrameDefault+0x7b98>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 9)
  424884:	b9402ea2 	ldr	w2, [x21, #44]
  424888:	350001e2 	cbnz	w2, 4248c4 <_PyEval_EvalFrameDefault+0x79b4>
  42488c:	aa1603e5 	mov	x5, x22
  424890:	528000c4 	mov	w4, #0x6                   	// #6
  424894:	aa1503e2 	mov	x2, x21
  424898:	9405401a 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370
  42489c:	34000140 	cbz	w0, 4248c4 <_PyEval_EvalFrameDefault+0x79b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 10)
  4248a0:	f9400320 	ldr	x0, [x25]
  4248a4:	d1000400 	sub	x0, x0, #0x1
  4248a8:	f9000320 	str	x0, [x25]
  4248ac:	b50000a0 	cbnz	x0, 4248c0 <_PyEval_EvalFrameDefault+0x79b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370
  4248b0:	f9400721 	ldr	x1, [x25, #8]
  4248b4:	aa1903e0 	mov	x0, x25
  4248b8:	f9401821 	ldr	x1, [x1, #48]
  4248bc:	d63f0020 	blr	x1
  4248c0:	d2800019 	mov	x25, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7375
  4248c4:	f94002c0 	ldr	x0, [x22]
  4248c8:	d1000400 	sub	x0, x0, #0x1
  4248cc:	f90002c0 	str	x0, [x22]
  4248d0:	b5ff61e0 	cbnz	x0, 42350c <_PyEval_EvalFrameDefault+0x65fc>
  4248d4:	f94006c1 	ldr	x1, [x22, #8]
  4248d8:	aa1603e0 	mov	x0, x22
  4248dc:	f9401821 	ldr	x1, [x1, #48]
  4248e0:	d63f0020 	blr	x1
  4248e4:	17fffb0a 	b	42350c <_PyEval_EvalFrameDefault+0x65fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351
  4248e8:	34ff6083 	cbz	w3, 4234f8 <_PyEval_EvalFrameDefault+0x65e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 1)
  4248ec:	f94022a0 	ldr	x0, [x21, #64]
  4248f0:	b4ff6040 	cbz	x0, 4234f8 <_PyEval_EvalFrameDefault+0x65e8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 3)
  4248f4:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  4248f8:	b9402ea2 	ldr	w2, [x21, #44]
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 3)
  4248fc:	f9402aa1 	ldr	x1, [x21, #80]
  424900:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424904:	350000c2 	cbnz	w2, 42491c <_PyEval_EvalFrameDefault+0x7a0c>
  424908:	aa1803e5 	mov	x5, x24
  42490c:	52800084 	mov	w4, #0x4                   	// #4
  424910:	aa1503e2 	mov	x2, x21
  424914:	94053ffb 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351
  424918:	35000360 	cbnz	w0, 424984 <_PyEval_EvalFrameDefault+0x7a74>
  42491c:	aa1b03e2 	mov	x2, x27
  424920:	aa1a03e1 	mov	x1, x26
  424924:	aa1803e0 	mov	x0, x24
  424928:	94015d5a 	bl	47be90 <PyObject_Call>
  42492c:	aa0003f9 	mov	x25, x0
  424930:	f94022a0 	ldr	x0, [x21, #64]
  424934:	b4ff5ec0 	cbz	x0, 42350c <_PyEval_EvalFrameDefault+0x65fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 7)
  424938:	f9401ea2 	ldr	x2, [x21, #56]
  42493c:	f9402aa1 	ldr	x1, [x21, #80]
  424940:	f9400443 	ldr	x3, [x2, #8]
  424944:	b4000bd9 	cbz	x25, 424abc <_PyEval_EvalFrameDefault+0x7bac>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 9)
  424948:	b9402ea2 	ldr	w2, [x21, #44]
  42494c:	35ff5e02 	cbnz	w2, 42350c <_PyEval_EvalFrameDefault+0x65fc>
  424950:	aa1803e5 	mov	x5, x24
  424954:	528000c4 	mov	w4, #0x6                   	// #6
  424958:	aa1503e2 	mov	x2, x21
  42495c:	94053fe9 	bl	574900 <call_trace.part.0>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351
  424960:	34ff5d60 	cbz	w0, 42350c <_PyEval_EvalFrameDefault+0x65fc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 10)
  424964:	f9400320 	ldr	x0, [x25]
  424968:	d1000400 	sub	x0, x0, #0x1
  42496c:	f9000320 	str	x0, [x25]
  424970:	b50000a0 	cbnz	x0, 424984 <_PyEval_EvalFrameDefault+0x7a74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351
  424974:	f9400721 	ldr	x1, [x25, #8]
  424978:	aa1903e0 	mov	x0, x25
  42497c:	f9401821 	ldr	x1, [x1, #48]
  424980:	d63f0020 	blr	x1
  424984:	d2800019 	mov	x25, #0x0                   	// #0
  424988:	17fffae1 	b	42350c <_PyEval_EvalFrameDefault+0x65fc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5190
  42498c:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424990:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5190
  424994:	d1000400 	sub	x0, x0, #0x1
  424998:	f9000320 	str	x0, [x25]
  42499c:	b4000060 	cbz	x0, 4249a8 <_PyEval_EvalFrameDefault+0x7a98>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249a0:	f94032a0 	ldr	x0, [x21, #96]
  4249a4:	17ffe1bf 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5190
  4249a8:	f9400722 	ldr	x2, [x25, #8]
  4249ac:	aa1903e0 	mov	x0, x25
  4249b0:	f9401841 	ldr	x1, [x2, #48]
  4249b4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249b8:	f94032a0 	ldr	x0, [x21, #96]
  4249bc:	17ffe1b9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4249c0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5135
  4249c4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249c8:	91012297 	add	x23, x20, #0x48
  4249cc:	17ffe1b5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249d0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249d4:	aa1c03f6 	mov	x22, x28
  4249d8:	91012297 	add	x23, x20, #0x48
  4249dc:	17ffe1b1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2118 (discriminator 1)
  4249e0:	aa1a03e0 	mov	x0, x26
  4249e4:	9402d0eb 	bl	4d8d90 <PyObject_Free>
  4249e8:	17fff756 	b	422740 <_PyEval_EvalFrameDefault+0x5830>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249ec:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2119
  4249f0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4249f4:	91012297 	add	x23, x20, #0x48
  4249f8:	17ffe1aa 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4249fc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2278
  424a00:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a04:	91012297 	add	x23, x20, #0x48
  424a08:	17ffe1a6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2117 (discriminator 1)
  424a0c:	aa1b03e0 	mov	x0, x27
  424a10:	9402d0e0 	bl	4d8d90 <PyObject_Free>
  424a14:	17fff747 	b	422730 <_PyEval_EvalFrameDefault+0x5820>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a18:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5164
  424a1c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a20:	91012297 	add	x23, x20, #0x48
  424a24:	17ffe19f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5466
  424a28:	f9401a93 	ldr	x19, [x20, #48]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5467
  424a2c:	aa1403e1 	mov	x1, x20
  424a30:	aa1503e0 	mov	x0, x21
  424a34:	940673ab 	bl	5c18e0 <_PyThreadState_PopFrame>
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:89
  424a38:	b9404266 	ldr	w6, [x19, #64]
  424a3c:	8b26ce60 	add	x0, x19, w6, sxtw #3
  424a40:	f9002416 	str	x22, [x0, #72]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5470
  424a44:	aa1303f4 	mov	x20, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5468
  424a48:	f9007bf3 	str	x19, [sp, #240]
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:90
  424a4c:	110004c6 	add	w6, w6, #0x1
  424a50:	b9004266 	str	w6, [x19, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5470
  424a54:	17ffe14f 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a58:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a5c:	aa1c03f6 	mov	x22, x28
  424a60:	91012297 	add	x23, x20, #0x48
  424a64:	17ffe18f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a68:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a6c:	aa1c03f6 	mov	x22, x28
  424a70:	91012297 	add	x23, x20, #0x48
  424a74:	17ffe18b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424a78:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2129
  424a7c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424a80:	91012297 	add	x23, x20, #0x48
  424a84:	17ffe187 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
do_call_core():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 4)
  424a88:	d1000723 	sub	x3, x25, #0x1
  424a8c:	aa1b03e4 	mov	x4, x27
  424a90:	91008342 	add	x2, x26, #0x20
  424a94:	aa1603e1 	mov	x1, x22
  424a98:	aa1503e0 	mov	x0, x21
  424a9c:	94015929 	bl	47af40 <_PyObject_FastCallDictTstate>
  424aa0:	aa0003f9 	mov	x25, x0
  424aa4:	17ffff88 	b	4248c4 <_PyEval_EvalFrameDefault+0x79b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7370 (discriminator 8)
  424aa8:	aa1603e5 	mov	x5, x22
  424aac:	528000a4 	mov	w4, #0x5                   	// #5
  424ab0:	aa1503e2 	mov	x2, x21
  424ab4:	94054aeb 	bl	577660 <call_trace_protected>
  424ab8:	17ffff82 	b	4248c0 <_PyEval_EvalFrameDefault+0x79b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7351 (discriminator 8)
  424abc:	aa1803e5 	mov	x5, x24
  424ac0:	528000a4 	mov	w4, #0x5                   	// #5
  424ac4:	aa1503e2 	mov	x2, x21
  424ac8:	94054ae6 	bl	577660 <call_trace_protected>
  424acc:	d2800019 	mov	x25, #0x0                   	// #0
  424ad0:	17fffa8f 	b	42350c <_PyEval_EvalFrameDefault+0x65fc>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ad4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ad8:	aa1c03f6 	mov	x22, x28
  424adc:	91012297 	add	x23, x20, #0x48
  424ae0:	17ffe170 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ae4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4050
  424ae8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424aec:	91012297 	add	x23, x20, #0x48
  424af0:	17ffe16c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4065
  424af4:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4064
  424af8:	4b1903e5 	neg	w5, w25
  424afc:	8b25c673 	add	x19, x19, w5, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4065
  424b00:	91019000 	add	x0, x0, #0x64
  424b04:	b9400000 	ldr	w0, [x0]
  424b08:	34ff4680 	cbz	w0, 4233d8 <_PyEval_EvalFrameDefault+0x64c8>
  424b0c:	17ffead2 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b10:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5256
  424b14:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b18:	91012297 	add	x23, x20, #0x48
  424b1c:	17ffe161 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b20:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b24:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4814
  424b28:	aa1a03f3 	mov	x19, x26
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b2c:	91012297 	add	x23, x20, #0x48
  424b30:	17ffe15c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b34:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1964
  424b38:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b3c:	91012297 	add	x23, x20, #0x48
  424b40:	17ffe158 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1963 (discriminator 1)
  424b44:	aa1a03e0 	mov	x0, x26
  424b48:	9402d092 	bl	4d8d90 <PyObject_Free>
  424b4c:	17ffec91 	b	41fd90 <_PyEval_EvalFrameDefault+0x2e80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1962 (discriminator 1)
  424b50:	aa1b03e0 	mov	x0, x27
  424b54:	9402d08f 	bl	4d8d90 <PyObject_Free>
  424b58:	17ffec8a 	b	41fd80 <_PyEval_EvalFrameDefault+0x2e70>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1984 (discriminator 1)
  424b5c:	aa1a03e0 	mov	x0, x26
  424b60:	9401e6b8 	bl	49e640 <_PyFloat_ExactDealloc>
  424b64:	17fff73e 	b	42285c <_PyEval_EvalFrameDefault+0x594c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1983 (discriminator 1)
  424b68:	aa1b03e0 	mov	x0, x27
  424b6c:	9401e6b5 	bl	49e640 <_PyFloat_ExactDealloc>
  424b70:	17fff737 	b	42284c <_PyEval_EvalFrameDefault+0x593c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b74:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1985
  424b78:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b7c:	91012297 	add	x23, x20, #0x48
  424b80:	17ffe148 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424b84:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424b88:	aa1c03f6 	mov	x22, x28
  424b8c:	91012297 	add	x23, x20, #0x48
  424b90:	17ffe144 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
check_args_iterable():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7704 (discriminator 1)
  424b94:	aa1a03e0 	mov	x0, x26
  424b98:	9400e98a 	bl	45f1c0 <PySequence_Check>
  424b9c:	35ff47a0 	cbnz	w0, 423490 <_PyEval_EvalFrameDefault+0x6580>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7708
  424ba0:	aa1503e0 	mov	x0, x21
  424ba4:	9405bea7 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7709
  424ba8:	aa1803e0 	mov	x0, x24
  424bac:	9402c109 	bl	4d4fd0 <_PyObject_FunctionStr>
  424bb0:	aa0003f7 	mov	x23, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7710
  424bb4:	b4000240 	cbz	x0, 424bfc <_PyEval_EvalFrameDefault+0x7cec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7711
  424bb8:	f9400744 	ldr	x4, [x26, #8]
  424bbc:	b0001b80 	adrp	x0, 795000 <property_methods+0x68>
  424bc0:	d0001262 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  424bc4:	aa1703e3 	mov	x3, x23
  424bc8:	f9462001 	ldr	x1, [x0, #3136]
  424bcc:	91022042 	add	x2, x2, #0x88
  424bd0:	aa1503e0 	mov	x0, x21
  424bd4:	f9400c84 	ldr	x4, [x4, #24]
  424bd8:	9405c14e 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7714
  424bdc:	f94002e0 	ldr	x0, [x23]
  424be0:	d1000400 	sub	x0, x0, #0x1
  424be4:	f90002e0 	str	x0, [x23]
  424be8:	b50000a0 	cbnz	x0, 424bfc <_PyEval_EvalFrameDefault+0x7cec>
  424bec:	f94006e1 	ldr	x1, [x23, #8]
  424bf0:	aa1703e0 	mov	x0, x23
  424bf4:	f9401821 	ldr	x1, [x1, #48]
  424bf8:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5396
  424bfc:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c00:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5396
  424c04:	d1000400 	sub	x0, x0, #0x1
  424c08:	f9000340 	str	x0, [x26]
  424c0c:	b40000c0 	cbz	x0, 424c24 <_PyEval_EvalFrameDefault+0x7d14>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c10:	f94032a0 	ldr	x0, [x21, #96]
  424c14:	17ffe123 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424c18:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c1c:	91012297 	add	x23, x20, #0x48
  424c20:	17ffe120 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5396
  424c24:	f9400741 	ldr	x1, [x26, #8]
  424c28:	aa1a03e0 	mov	x0, x26
  424c2c:	f9401821 	ldr	x1, [x1, #48]
  424c30:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c34:	f94032a0 	ldr	x0, [x21, #96]
  424c38:	17ffe11a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424c3c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c40:	aa1c03f6 	mov	x22, x28
  424c44:	91012297 	add	x23, x20, #0x48
  424c48:	17ffe116 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424c4c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2004
  424c50:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424c54:	91012297 	add	x23, x20, #0x48
  424c58:	17ffe112 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2003 (discriminator 1)
  424c5c:	aa1a03e0 	mov	x0, x26
  424c60:	9402d04c 	bl	4d8d90 <PyObject_Free>
  424c64:	17fff6da 	b	4227cc <_PyEval_EvalFrameDefault+0x58bc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2002 (discriminator 1)
  424c68:	aa1b03e0 	mov	x0, x27
  424c6c:	9402d049 	bl	4d8d90 <PyObject_Free>
  424c70:	17fff6d3 	b	4227bc <_PyEval_EvalFrameDefault+0x58ac>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7326
  424c74:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7327
  424c78:	f9408803 	ldr	x3, [x0, #272]
  424c7c:	aa1603e0 	mov	x0, x22
  424c80:	f9400422 	ldr	x2, [x1, #8]
  424c84:	d63f0060 	blr	x3
  424c88:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7328
  424c8c:	b4000b40 	cbz	x0, 424df4 <_PyEval_EvalFrameDefault+0x7ee4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 1)
  424c90:	f94022a2 	ldr	x2, [x21, #64]
  424c94:	b4000d82 	cbz	x2, 424e44 <_PyEval_EvalFrameDefault+0x7f34>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 3)
  424c98:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424c9c:	b9402ea0 	ldr	w0, [x21, #44]
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 3)
  424ca0:	f9402aa1 	ldr	x1, [x21, #80]
  424ca4:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424ca8:	350000e0 	cbnz	w0, 424cc4 <_PyEval_EvalFrameDefault+0x7db4>
  424cac:	aa0203e0 	mov	x0, x2
  424cb0:	aa1b03e5 	mov	x5, x27
  424cb4:	52800084 	mov	w4, #0x4                   	// #4
  424cb8:	aa1503e2 	mov	x2, x21
  424cbc:	94053f11 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331
  424cc0:	35000380 	cbnz	w0, 424d30 <_PyEval_EvalFrameDefault+0x7e20>
  424cc4:	f9403be3 	ldr	x3, [sp, #112]
  424cc8:	91002301 	add	x1, x24, #0x8
  424ccc:	d1000722 	sub	x2, x25, #0x1
  424cd0:	aa1b03e0 	mov	x0, x27
  424cd4:	94015b73 	bl	47baa0 <PyObject_Vectorcall>
  424cd8:	aa0003f8 	mov	x24, x0
  424cdc:	f94022a0 	ldr	x0, [x21, #64]
  424ce0:	b40002a0 	cbz	x0, 424d34 <_PyEval_EvalFrameDefault+0x7e24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 7)
  424ce4:	f9401ea2 	ldr	x2, [x21, #56]
  424ce8:	f9402aa1 	ldr	x1, [x21, #80]
  424cec:	f9400443 	ldr	x3, [x2, #8]
  424cf0:	b4000958 	cbz	x24, 424e18 <_PyEval_EvalFrameDefault+0x7f08>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 9)
  424cf4:	b9402ea2 	ldr	w2, [x21, #44]
  424cf8:	350001e2 	cbnz	w2, 424d34 <_PyEval_EvalFrameDefault+0x7e24>
  424cfc:	aa1b03e5 	mov	x5, x27
  424d00:	528000c4 	mov	w4, #0x6                   	// #6
  424d04:	aa1503e2 	mov	x2, x21
  424d08:	94053efe 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331
  424d0c:	34000140 	cbz	w0, 424d34 <_PyEval_EvalFrameDefault+0x7e24>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 10)
  424d10:	f9400300 	ldr	x0, [x24]
  424d14:	d1000400 	sub	x0, x0, #0x1
  424d18:	f9000300 	str	x0, [x24]
  424d1c:	b50000a0 	cbnz	x0, 424d30 <_PyEval_EvalFrameDefault+0x7e20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331
  424d20:	f9400701 	ldr	x1, [x24, #8]
  424d24:	aa1803e0 	mov	x0, x24
  424d28:	f9401821 	ldr	x1, [x1, #48]
  424d2c:	d63f0020 	blr	x1
  424d30:	d2800018 	mov	x24, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7334
  424d34:	f9400360 	ldr	x0, [x27]
  424d38:	d1000400 	sub	x0, x0, #0x1
  424d3c:	f9000360 	str	x0, [x27]
  424d40:	b5feeee0 	cbnz	x0, 422b1c <_PyEval_EvalFrameDefault+0x5c0c>
  424d44:	f9400761 	ldr	x1, [x27, #8]
  424d48:	aa1b03e0 	mov	x0, x27
  424d4c:	f9401821 	ldr	x1, [x1, #48]
  424d50:	d63f0020 	blr	x1
  424d54:	17fff772 	b	422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 1)
  424d58:	f94022a0 	ldr	x0, [x21, #64]
  424d5c:	b4000500 	cbz	x0, 424dfc <_PyEval_EvalFrameDefault+0x7eec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 3)
  424d60:	f9401ea3 	ldr	x3, [x21, #56]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424d64:	b9402ea2 	ldr	w2, [x21, #44]
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 3)
  424d68:	f9402aa1 	ldr	x1, [x21, #80]
  424d6c:	f9400463 	ldr	x3, [x3, #8]
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 3)
  424d70:	350000c2 	cbnz	w2, 424d88 <_PyEval_EvalFrameDefault+0x7e78>
  424d74:	aa1603e5 	mov	x5, x22
  424d78:	52800084 	mov	w4, #0x4                   	// #4
  424d7c:	aa1503e2 	mov	x2, x21
  424d80:	94053ee0 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315
  424d84:	35000380 	cbnz	w0, 424df4 <_PyEval_EvalFrameDefault+0x7ee4>
  424d88:	f9403be3 	ldr	x3, [sp, #112]
  424d8c:	aa1803e1 	mov	x1, x24
  424d90:	93407f62 	sxtw	x2, w27
  424d94:	aa1603e0 	mov	x0, x22
  424d98:	94015b42 	bl	47baa0 <PyObject_Vectorcall>
  424d9c:	aa0003f8 	mov	x24, x0
  424da0:	f94022a0 	ldr	x0, [x21, #64]
  424da4:	b4feebc0 	cbz	x0, 422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 7)
  424da8:	f9401ea2 	ldr	x2, [x21, #56]
  424dac:	f9402aa1 	ldr	x1, [x21, #80]
  424db0:	f9400443 	ldr	x3, [x2, #8]
  424db4:	b40003d8 	cbz	x24, 424e2c <_PyEval_EvalFrameDefault+0x7f1c>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888 (discriminator 9)
  424db8:	b9402ea2 	ldr	w2, [x21, #44]
  424dbc:	35feeb02 	cbnz	w2, 422b1c <_PyEval_EvalFrameDefault+0x5c0c>
  424dc0:	aa1603e5 	mov	x5, x22
  424dc4:	528000c4 	mov	w4, #0x6                   	// #6
  424dc8:	aa1503e2 	mov	x2, x21
  424dcc:	94053ecd 	bl	574900 <call_trace.part.0>
trace_call_function():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315
  424dd0:	34feea60 	cbz	w0, 422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 10)
  424dd4:	f9400300 	ldr	x0, [x24]
  424dd8:	d1000400 	sub	x0, x0, #0x1
  424ddc:	f9000300 	str	x0, [x24]
  424de0:	b50000a0 	cbnz	x0, 424df4 <_PyEval_EvalFrameDefault+0x7ee4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315
  424de4:	f9400701 	ldr	x1, [x24, #8]
  424de8:	aa1803e0 	mov	x0, x24
  424dec:	f9401821 	ldr	x1, [x1, #48]
  424df0:	d63f0020 	blr	x1
  424df4:	d2800018 	mov	x24, #0x0                   	// #0
  424df8:	17fff749 	b	422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 4)
  424dfc:	f9403be3 	ldr	x3, [sp, #112]
  424e00:	aa1803e1 	mov	x1, x24
  424e04:	93407f62 	sxtw	x2, w27
  424e08:	aa1603e0 	mov	x0, x22
  424e0c:	94015b25 	bl	47baa0 <PyObject_Vectorcall>
  424e10:	aa0003f8 	mov	x24, x0
  424e14:	17fff742 	b	422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 8)
  424e18:	aa1b03e5 	mov	x5, x27
  424e1c:	528000a4 	mov	w4, #0x5                   	// #5
  424e20:	aa1503e2 	mov	x2, x21
  424e24:	94054a0f 	bl	577660 <call_trace_protected>
  424e28:	17ffffc2 	b	424d30 <_PyEval_EvalFrameDefault+0x7e20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7315 (discriminator 8)
  424e2c:	aa1603e5 	mov	x5, x22
  424e30:	528000a4 	mov	w4, #0x5                   	// #5
  424e34:	aa1503e2 	mov	x2, x21
  424e38:	94054a0a 	bl	577660 <call_trace_protected>
  424e3c:	d2800018 	mov	x24, #0x0                   	// #0
  424e40:	17fff737 	b	422b1c <_PyEval_EvalFrameDefault+0x5c0c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7331 (discriminator 4)
  424e44:	f9403be3 	ldr	x3, [sp, #112]
  424e48:	91002301 	add	x1, x24, #0x8
  424e4c:	d1000722 	sub	x2, x25, #0x1
  424e50:	94015b14 	bl	47baa0 <PyObject_Vectorcall>
  424e54:	aa0003f8 	mov	x24, x0
  424e58:	17ffffb7 	b	424d34 <_PyEval_EvalFrameDefault+0x7e24>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e5c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4783
  424e60:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424e64:	aa1a03f3 	mov	x19, x26
  424e68:	91012297 	add	x23, x20, #0x48
  424e6c:	17ffe08d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e70:	f94032a0 	ldr	x0, [x21, #96]
  424e74:	aa1a03f3 	mov	x19, x26
  424e78:	17ffe08a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyList_AppendTakeRef():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_list.h:56
  424e7c:	aa1a03e0 	mov	x0, x26
  424e80:	94021768 	bl	4aac20 <_PyList_AppendTakeRefListResize>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5218
  424e84:	36fd7ce0 	tbz	w0, #31, 41fe20 <_PyEval_EvalFrameDefault+0x2f10>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424e88:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424e8c:	91012297 	add	x23, x20, #0x48
  424e90:	17ffe084 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2347 (discriminator 1)
  424e94:	aa1603e0 	mov	x0, x22
  424e98:	9402cfbe 	bl	4d8d90 <PyObject_Free>
  424e9c:	17ffeb5c 	b	41fc0c <_PyEval_EvalFrameDefault+0x2cfc>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424ea0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2295
  424ea4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ea8:	91012297 	add	x23, x20, #0x48
  424eac:	17ffe07d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424eb0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5293
  424eb4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424eb8:	91012297 	add	x23, x20, #0x48
  424ebc:	17ffe079 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2389
  424ec0:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424ec4:	b0001ba1 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  424ec8:	aa1503e0 	mov	x0, x21
  424ecc:	f9470021 	ldr	x1, [x1, #3584]
  424ed0:	91298042 	add	x2, x2, #0xa60
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424ed4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2389
  424ed8:	9405c1b2 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2391
  424edc:	f9400340 	ldr	x0, [x26]
  424ee0:	d1000400 	sub	x0, x0, #0x1
  424ee4:	f9000340 	str	x0, [x26]
  424ee8:	b40000e0 	cbz	x0, 424f04 <_PyEval_EvalFrameDefault+0x7ff4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424eec:	f94032a0 	ldr	x0, [x21, #96]
  424ef0:	17ffe06c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424ef4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2374
  424ef8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424efc:	91012297 	add	x23, x20, #0x48
  424f00:	17ffe068 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2391
  424f04:	f9400741 	ldr	x1, [x26, #8]
  424f08:	aa1a03e0 	mov	x0, x26
  424f0c:	f9401821 	ldr	x1, [x1, #48]
  424f10:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424f14:	f94032a0 	ldr	x0, [x21, #96]
  424f18:	17ffe062 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  424f1c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5056
  424f20:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424f24:	91012297 	add	x23, x20, #0x48
  424f28:	17ffe05e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2515
  424f2c:	b0001b84 	adrp	x4, 795000 <property_methods+0x68>
  424f30:	b0001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  424f34:	f9400c23 	ldr	x3, [x1, #24]
  424f38:	aa1503e0 	mov	x0, x21
  424f3c:	f9462081 	ldr	x1, [x4, #3136]
  424f40:	912cc042 	add	x2, x2, #0xb30
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2519
  424f44:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424f48:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2515
  424f4c:	9405c071 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  424f50:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2519
  424f54:	17ffe053 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7447
  424f58:	f9400001 	ldr	x1, [x0]
  424f5c:	d1000421 	sub	x1, x1, #0x1
  424f60:	f9000001 	str	x1, [x0]
  424f64:	b5000081 	cbnz	x1, 424f74 <_PyEval_EvalFrameDefault+0x8064>
  424f68:	f9400401 	ldr	x1, [x0, #8]
  424f6c:	f9401821 	ldr	x1, [x1, #48]
  424f70:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7448 (discriminator 3)
  424f74:	aa1a03e0 	mov	x0, x26
  424f78:	940238da 	bl	4b32e0 <_PyLong_AsInt>
  424f7c:	2a0003e4 	mov	w4, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7449 (discriminator 3)
  424f80:	3100041f 	cmn	w0, #0x1
  424f84:	54000061 	b.ne	424f90 <_PyEval_EvalFrameDefault+0x8080>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7449
  424f88:	f94032a0 	ldr	x0, [x21, #96]
  424f8c:	b50009a0 	cbnz	x0, 4250c0 <_PyEval_EvalFrameDefault+0x81b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7452
  424f90:	f9400681 	ldr	x1, [x20, #8]
  424f94:	f100033f 	cmp	x25, #0x0
  424f98:	aa1b03e0 	mov	x0, x27
  424f9c:	b0001c02 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  424fa0:	aa1603e3 	mov	x3, x22
  424fa4:	910c4042 	add	x2, x2, #0x310
  424fa8:	9a990042 	csel	x2, x2, x25, eq	// eq = none
  424fac:	94060ac9 	bl	5a7ad0 <PyImport_ImportModuleLevelObject>
  424fb0:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7458
  424fb4:	17ffe846 	b	41f0cc <_PyEval_EvalFrameDefault+0x21bc>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  424fb8:	aa1a03e0 	mov	x0, x26
  424fbc:	9402b0e5 	bl	4d1350 <PyModule_GetFilenameObject>
  424fc0:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7506
  424fc4:	b0001260 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  424fc8:	91002396 	add	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424fcc:	91012297 	add	x23, x20, #0x48
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7506
  424fd0:	913a8000 	add	x0, x0, #0xea0
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  424fd4:	f90053f6 	str	x22, [sp, #160]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  424fd8:	aa1703f9 	mov	x25, x23
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7506
  424fdc:	94042711 	bl	52ec20 <PyUnicode_FromString>
  424fe0:	f9003bff 	str	xzr, [sp, #112]
  424fe4:	aa0003fb 	mov	x27, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7507
  424fe8:	b4002ca0 	cbz	x0, 42557c <_PyEval_EvalFrameDefault+0x866c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7515
  424fec:	b4000098 	cbz	x24, 424ffc <_PyEval_EvalFrameDefault+0x80ec>
PyType_HasFeature():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:770
  424ff0:	f9400700 	ldr	x0, [x24, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:772
  424ff4:	f9405400 	ldr	x0, [x0, #168]
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7515
  424ff8:	37e02da0 	tbnz	w0, #28, 4255ac <_PyEval_EvalFrameDefault+0x869c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7516
  424ffc:	aa1503e0 	mov	x0, x21
  425000:	9405bd90 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7517
  425004:	90001260 	adrp	x0, 671000 <_IO_stdin_used+0x1bb40>
  425008:	f94043e1 	ldr	x1, [sp, #128]
  42500c:	aa1b03e2 	mov	x2, x27
  425010:	913ae000 	add	x0, x0, #0xeb8
  425014:	94042a9b 	bl	52fa80 <PyUnicode_FromFormat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7522
  425018:	f9403be1 	ldr	x1, [sp, #112]
  42501c:	d2800002 	mov	x2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7517
  425020:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7522
  425024:	9405c483 	bl	596230 <PyErr_SetImportError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7538
  425028:	b4000136 	cbz	x22, 42504c <_PyEval_EvalFrameDefault+0x813c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7538 (discriminator 1)
  42502c:	f94002c0 	ldr	x0, [x22]
  425030:	d1000400 	sub	x0, x0, #0x1
  425034:	f90002c0 	str	x0, [x22]
  425038:	b50000a0 	cbnz	x0, 42504c <_PyEval_EvalFrameDefault+0x813c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7538
  42503c:	f94006c1 	ldr	x1, [x22, #8]
  425040:	aa1603e0 	mov	x0, x22
  425044:	f9401821 	ldr	x1, [x1, #48]
  425048:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7539 (discriminator 5)
  42504c:	f9400360 	ldr	x0, [x27]
  425050:	d1000400 	sub	x0, x0, #0x1
  425054:	f9000360 	str	x0, [x27]
  425058:	b50000a0 	cbnz	x0, 42506c <_PyEval_EvalFrameDefault+0x815c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7539
  42505c:	f9400761 	ldr	x1, [x27, #8]
  425060:	aa1b03e0 	mov	x0, x27
  425064:	f9401821 	ldr	x1, [x1, #48]
  425068:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983 (discriminator 5)
  42506c:	f94053f6 	ldr	x22, [sp, #160]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 5)
  425070:	aa1903f7 	mov	x23, x25
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7540 (discriminator 5)
  425074:	b40035d8 	cbz	x24, 42572c <_PyEval_EvalFrameDefault+0x881c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7540 (discriminator 1)
  425078:	f9400300 	ldr	x0, [x24]
  42507c:	d1000400 	sub	x0, x0, #0x1
  425080:	f9000300 	str	x0, [x24]
  425084:	b4003460 	cbz	x0, 425710 <_PyEval_EvalFrameDefault+0x8800>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425088:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42508c:	f94032a0 	ldr	x0, [x21, #96]
  425090:	17ffe004 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_name():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7439
  425094:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425098:	aa1503e0 	mov	x0, x21
  42509c:	f944fc21 	ldr	x1, [x1, #2552]
  4250a0:	9405bcd0 	bl	5943e0 <_PyErr_ExceptionMatches>
  4250a4:	340000e0 	cbz	w0, 4250c0 <_PyEval_EvalFrameDefault+0x81b0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7440
  4250a8:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4250ac:	d0001ba1 	adrp	x1, 79b000 <_PyExc_ConnectionRefusedError+0x68>
  4250b0:	aa1503e0 	mov	x0, x21
  4250b4:	f946e021 	ldr	x1, [x1, #3520]
  4250b8:	91396042 	add	x2, x2, #0xe58
  4250bc:	9405c139 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7442
  4250c0:	d280001b 	mov	x27, #0x0                   	// #0
  4250c4:	17ffe802 	b	41f0cc <_PyEval_EvalFrameDefault+0x21bc>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250c8:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250cc:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4008
  4250d0:	4b1903e5 	neg	w5, w25
  4250d4:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250d8:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250dc:	91019000 	add	x0, x0, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4250e0:	f90002c1 	str	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4009
  4250e4:	b9400000 	ldr	w0, [x0]
  4250e8:	35fd2b60 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4010 (discriminator 2)
  4250ec:	79400260 	ldrh	w0, [x19]
  4250f0:	3943a3e2 	ldrb	w2, [sp, #232]
  4250f4:	53087c19 	lsr	w25, w0, #8
  4250f8:	910442e1 	add	x1, x23, #0x110
  4250fc:	aa1303f8 	mov	x24, x19
  425100:	2a020000 	orr	w0, w0, w2
  425104:	92401c03 	and	x3, x0, #0xff
  425108:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42510c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425110:	79400700 	ldrh	w0, [x24, #2]
  425114:	3943a3e3 	ldrb	w3, [sp, #232]
  425118:	53087c19 	lsr	w25, w0, #8
  42511c:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  425120:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3999
  425124:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425128:	2a030000 	orr	w0, w0, w3
  42512c:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  425130:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  425134:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  425138:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4004
  42513c:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425140:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425144:	aa1c03f6 	mov	x22, x28
  425148:	91012297 	add	x23, x20, #0x48
  42514c:	17ffdfd5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyCode_Warmup():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:108
  425150:	94068c58 	bl	5c82b0 <_PyCode_Quicken>
  425154:	17ffe92f 	b	41f610 <_PyEval_EvalFrameDefault+0x2700>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425158:	9406baa2 	bl	5d3be0 <PyThread_get_thread_ident>
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  42515c:	f9402b61 	ldr	x1, [x27, #80]
  425160:	eb01001f 	cmp	x0, x1
  425164:	54fd2d21 	b.ne	41f708 <_PyEval_EvalFrameDefault+0x27f8>  // b.any
  425168:	f9401b60 	ldr	x0, [x27, #48]
  42516c:	eb18001f 	cmp	x0, x24
  425170:	1a9f17f9 	cset	w25, eq	// eq = none
  425174:	17ffe966 	b	41f70c <_PyEval_EvalFrameDefault+0x27fc>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425178:	9406ba9a 	bl	5d3be0 <PyThread_get_thread_ident>
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  42517c:	f9402b63 	ldr	x3, [x27, #80]
  425180:	eb00007f 	cmp	x3, x0
  425184:	1a9f17e0 	cset	w0, eq	// eq = none
  425188:	17ffe965 	b	41f71c <_PyEval_EvalFrameDefault+0x280c>
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1216
  42518c:	f9400aba 	ldr	x26, [x21, #16]
UNSIGNAL_ASYNC_EXC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:315
  425190:	f9401740 	ldr	x0, [x26, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:317
  425194:	91018357 	add	x23, x26, #0x60
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1215
  425198:	f9004abf 	str	xzr, [x21, #144]
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  42519c:	91019358 	add	x24, x26, #0x64
  4251a0:	9101a342 	add	x2, x26, #0x68
UNSIGNAL_ASYNC_EXC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:317
  4251a4:	b9001eff 	str	wzr, [x23, #28]
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  4251a8:	b9400056 	ldr	w22, [x2]
  4251ac:	91058000 	add	x0, x0, #0x160
  4251b0:	b9400000 	ldr	w0, [x0]
  4251b4:	350003c0 	cbnz	w0, 42522c <_PyEval_EvalFrameDefault+0x831c>
  4251b8:	5280001b 	mov	w27, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 6)
  4251bc:	9101e35a 	add	x26, x26, #0x78
  4251c0:	b9400342 	ldr	w2, [x26]
  4251c4:	52800000 	mov	w0, #0x0                   	// #0
  4251c8:	350005c2 	cbnz	w2, 425280 <_PyEval_EvalFrameDefault+0x8370>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228 (discriminator 12)
  4251cc:	b9401ee2 	ldr	w2, [x23, #28]
  4251d0:	2a00037b 	orr	w27, w27, w0
  4251d4:	2a0202c0 	orr	w0, w22, w2
  4251d8:	2a1b0000 	orr	w0, w0, w27
  4251dc:	b9000300 	str	w0, [x24]
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1217 (discriminator 12)
  4251e0:	aa1503e0 	mov	x0, x21
  4251e4:	aa1903e1 	mov	x1, x25
  4251e8:	9405c04a 	bl	595310 <_PyErr_SetNone>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218 (discriminator 12)
  4251ec:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 12)
  4251f0:	91012297 	add	x23, x20, #0x48
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218 (discriminator 12)
  4251f4:	d1000400 	sub	x0, x0, #0x1
  4251f8:	f9000320 	str	x0, [x25]
  4251fc:	b4000340 	cbz	x0, 425264 <_PyEval_EvalFrameDefault+0x8354>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425200:	f94032a0 	ldr	x0, [x21, #96]
  425204:	aa1c03f6 	mov	x22, x28
  425208:	17ffdfa6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4016
  42520c:	54000241 	b.ne	425254 <_PyEval_EvalFrameDefault+0x8344>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4018
  425210:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4017
  425214:	4b1903e5 	neg	w5, w25
  425218:	8b25c673 	add	x19, x19, w5, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4018
  42521c:	91019000 	add	x0, x0, #0x64
  425220:	b9400000 	ldr	w0, [x0]
  425224:	34fd2cc0 	cbz	w0, 41f7bc <_PyEval_EvalFrameDefault+0x28ac>
  425228:	17ffe90b 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  42522c:	9406ba6d 	bl	5d3be0 <PyThread_get_thread_ident>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:20
  425230:	b0002322 	adrp	x2, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  425234:	911e6042 	add	x2, x2, #0x798
_Py_ThreadCanHandleSignals():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:52
  425238:	f9402843 	ldr	x3, [x2, #80]
  42523c:	eb03001f 	cmp	x0, x3
  425240:	54fffbc1 	b.ne	4251b8 <_PyEval_EvalFrameDefault+0x82a8>  // b.any
  425244:	f9401840 	ldr	x0, [x2, #48]
  425248:	eb1a001f 	cmp	x0, x26
  42524c:	1a9f17fb 	cset	w27, eq	// eq = none
  425250:	17ffffdb 	b	4251bc <_PyEval_EvalFrameDefault+0x82ac>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425254:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4001
  425258:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42525c:	91012297 	add	x23, x20, #0x48
  425260:	17ffdf90 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218
  425264:	f9400722 	ldr	x2, [x25, #8]
  425268:	aa1903e0 	mov	x0, x25
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42526c:	aa1c03f6 	mov	x22, x28
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1218
  425270:	f9401841 	ldr	x1, [x2, #48]
  425274:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425278:	f94032a0 	ldr	x0, [x21, #96]
  42527c:	17ffdf89 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_IsMainThread():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:19
  425280:	9406ba58 	bl	5d3be0 <PyThread_get_thread_ident>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:20
  425284:	b0002322 	adrp	x2, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
COMPUTE_EVAL_BREAKER():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:228
  425288:	f943f442 	ldr	x2, [x2, #2024]
  42528c:	eb00005f 	cmp	x2, x0
  425290:	1a9f17e0 	cset	w0, eq	// eq = none
  425294:	17ffffce 	b	4251cc <_PyEval_EvalFrameDefault+0x82bc>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  425298:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  42529c:	b94026a3 	ldr	w3, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  4252a0:	b9406021 	ldr	w1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  4252a4:	4b000068 	sub	w8, w3, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  4252a8:	6b01011f 	cmp	w8, w1
  4252ac:	540003eb 	b.lt	425328 <_PyEval_EvalFrameDefault+0x8418>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  4252b0:	b9402aa1 	ldr	w1, [x21, #40]
  4252b4:	34000101 	cbz	w1, 4252d4 <_PyEval_EvalFrameDefault+0x83c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  4252b8:	3100c81f 	cmn	w0, #0x32
  4252bc:	54fdacca 	b.ge	420854 <_PyEval_EvalFrameDefault+0x3944>  // b.tcont
  4252c0:	17ffe0a2 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4252c4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4994
  4252c8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4252cc:	91012297 	add	x23, x20, #0x48
  4252d0:	17ffdf74 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  4252d4:	7100001f 	cmp	w0, #0x0
  4252d8:	54fdabec 	b.gt	420854 <_PyEval_EvalFrameDefault+0x3944>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  4252dc:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4252e0:	900011a3 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  4252e4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  4252e8:	b9002aa4 	str	w4, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  4252ec:	f9463001 	ldr	x1, [x0, #3168]
  4252f0:	91262042 	add	x2, x2, #0x988
  4252f4:	9119c063 	add	x3, x3, #0x670
  4252f8:	aa1503e0 	mov	x0, x21
  4252fc:	9405bf85 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  425300:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  425304:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425308:	aa1c03f6 	mov	x22, x28
  42530c:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425310:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  425314:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  425318:	11000442 	add	w2, w2, #0x1
  42531c:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  425320:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  425324:	17ffdf5f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  425328:	0b010000 	add	w0, w0, w1
  42532c:	4b030000 	sub	w0, w0, w3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  425330:	290406a0 	stp	w0, w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  425334:	17ffed48 	b	420854 <_PyEval_EvalFrameDefault+0x3944>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425338:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4973
  42533c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425340:	91012297 	add	x23, x20, #0x48
  425344:	17ffdf57 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425348:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5022
  42534c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425350:	91012297 	add	x23, x20, #0x48
  425354:	17ffdf53 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  425358:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  42535c:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425360:	f9400c03 	ldr	x3, [x0, #24]
  425364:	aa1503e0 	mov	x0, x21
  425368:	912a4042 	add	x2, x2, #0xa90
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2466
  42536c:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  425370:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425374:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2467
  425378:	9405bf66 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  42537c:	f9400340 	ldr	x0, [x26]
  425380:	d1000400 	sub	x0, x0, #0x1
  425384:	f9000340 	str	x0, [x26]
  425388:	b4000080 	cbz	x0, 425398 <_PyEval_EvalFrameDefault+0x8488>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42538c:	f94032a0 	ldr	x0, [x21, #96]
  425390:	aa1c03f6 	mov	x22, x28
  425394:	17ffdf43 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  425398:	f9400741 	ldr	x1, [x26, #8]
  42539c:	aa1a03e0 	mov	x0, x26
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253a0:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2471
  4253a4:	f9401821 	ldr	x1, [x1, #48]
  4253a8:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253ac:	f94032a0 	ldr	x0, [x21, #96]
  4253b0:	17ffdf3c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2499
  4253b4:	f9402821 	ldr	x1, [x1, #80]
  4253b8:	f9400821 	ldr	x1, [x1, #16]
  4253bc:	d63f0020 	blr	x1
  4253c0:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2500
  4253c4:	b5fdba80 	cbnz	x0, 420b14 <_PyEval_EvalFrameDefault+0x3c04>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253c8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253cc:	aa1c03f6 	mov	x22, x28
  4253d0:	91012297 	add	x23, x20, #0x48
  4253d4:	17ffdf33 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253d8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5196
  4253dc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253e0:	91012297 	add	x23, x20, #0x48
  4253e4:	17ffdf2f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4253e8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5091
  4253ec:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253f0:	91012297 	add	x23, x20, #0x48
  4253f4:	17ffdf2b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  4253f8:	f9400360 	ldr	x0, [x27]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4253fc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  425400:	d1000400 	sub	x0, x0, #0x1
  425404:	f9000360 	str	x0, [x27]
  425408:	b4000120 	cbz	x0, 42542c <_PyEval_EvalFrameDefault+0x851c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42540c:	f94032a0 	ldr	x0, [x21, #96]
  425410:	17ffdf24 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3745
  425414:	53087e73 	lsr	w19, w19, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3757
  425418:	71001c1f 	cmp	w0, #0x7
  42541c:	5400014c 	b.gt	425444 <_PyEval_EvalFrameDefault+0x8534>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3766
  425420:	11000673 	add	w19, w19, #0x1
  425424:	8b33c6d3 	add	x19, x22, w19, sxtw #1
  425428:	17ffe6fa 	b	41f010 <_PyEval_EvalFrameDefault+0x2100>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3959
  42542c:	f9400761 	ldr	x1, [x27, #8]
  425430:	aa1b03e0 	mov	x0, x27
  425434:	f9401821 	ldr	x1, [x1, #48]
  425438:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42543c:	f94032a0 	ldr	x0, [x21, #96]
  425440:	17ffdf18 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3761
  425444:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3760
  425448:	52800021 	mov	w1, #0x1                   	// #1
  42544c:	4b130021 	sub	w1, w1, w19
  425450:	8b21c6d3 	add	x19, x22, w1, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3761
  425454:	91019000 	add	x0, x0, #0x64
  425458:	b9400000 	ldr	w0, [x0]
  42545c:	34fcdda0 	cbz	w0, 41f010 <_PyEval_EvalFrameDefault+0x2100>
  425460:	17ffe87d 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3748 (discriminator 1)
  425464:	aa0103e0 	mov	x0, x1
  425468:	9401e476 	bl	49e640 <_PyFloat_ExactDealloc>
  42546c:	17ffe6e2 	b	41eff4 <_PyEval_EvalFrameDefault+0x20e4>
  425470:	f9005fe1 	str	x1, [sp, #184]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3747 (discriminator 1)
  425474:	9401e473 	bl	49e640 <_PyFloat_ExactDealloc>
  425478:	f9405fe1 	ldr	x1, [sp, #184]
  42547c:	17ffe6da 	b	41efe4 <_PyEval_EvalFrameDefault+0x20d4>
check_except_star_type_valid():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7688
  425480:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425484:	aa1903e0 	mov	x0, x25
  425488:	f9462421 	ldr	x1, [x1, #3144]
  42548c:	9400ef45 	bl	4611a0 <PyObject_IsSubclass>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7689
  425490:	7100001f 	cmp	w0, #0x0
  425494:	5400010b 	b.lt	4254b4 <_PyEval_EvalFrameDefault+0x85a4>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7693
  425498:	54fcfc80 	b.eq	41f428 <_PyEval_EvalFrameDefault+0x2518>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7694
  42549c:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4254a0:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  4254a4:	aa1503e0 	mov	x0, x21
  4254a8:	f9462021 	ldr	x1, [x1, #3136]
  4254ac:	91382042 	add	x2, x2, #0xe08
  4254b0:	9405c03c 	bl	5955a0 <_PyErr_SetString>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254b4:	f9400320 	ldr	x0, [x25]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254b8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254bc:	d1000400 	sub	x0, x0, #0x1
  4254c0:	f9000320 	str	x0, [x25]
  4254c4:	b40000c0 	cbz	x0, 4254dc <_PyEval_EvalFrameDefault+0x85cc>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4254c8:	f94032a0 	ldr	x0, [x21, #96]
  4254cc:	17ffdef5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4254d0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254d4:	91012297 	add	x23, x20, #0x48
  4254d8:	17ffdef2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3888
  4254dc:	f9400721 	ldr	x1, [x25, #8]
  4254e0:	aa1903e0 	mov	x0, x25
  4254e4:	f9401821 	ldr	x1, [x1, #48]
  4254e8:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4254ec:	f94032a0 	ldr	x0, [x21, #96]
  4254f0:	17ffdeec 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4254f4:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3699
  4254f8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4254fc:	91012297 	add	x23, x20, #0x48
  425500:	17ffdee8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425504:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3943
  425508:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42550c:	91012297 	add	x23, x20, #0x48
  425510:	17ffdee4 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7493
  425514:	f9400360 	ldr	x0, [x27]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425518:	91002396 	add	x22, x28, #0x8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42551c:	91012297 	add	x23, x20, #0x48
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7493
  425520:	d1000400 	sub	x0, x0, #0x1
  425524:	f9000360 	str	x0, [x27]
  425528:	b40001c0 	cbz	x0, 425560 <_PyEval_EvalFrameDefault+0x8650>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  42552c:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425530:	f94032a0 	ldr	x0, [x21, #96]
  425534:	17ffdedb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7488 (discriminator 1)
  425538:	f9400001 	ldr	x1, [x0]
  42553c:	d1000421 	sub	x1, x1, #0x1
  425540:	f9000001 	str	x1, [x0]
  425544:	b5ffd3a1 	cbnz	x1, 424fb8 <_PyEval_EvalFrameDefault+0x80a8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7488
  425548:	f9401841 	ldr	x1, [x2, #48]
  42554c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  425550:	aa1a03e0 	mov	x0, x26
  425554:	9402af7f 	bl	4d1350 <PyModule_GetFilenameObject>
  425558:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7505
  42555c:	17fffe9a 	b	424fc4 <_PyEval_EvalFrameDefault+0x80b4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7493
  425560:	f9400761 	ldr	x1, [x27, #8]
  425564:	aa1b03e0 	mov	x0, x27
  425568:	f9401821 	ldr	x1, [x1, #48]
  42556c:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425570:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425574:	f94032a0 	ldr	x0, [x21, #96]
  425578:	17ffdeca 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7508
  42557c:	b40005d8 	cbz	x24, 425634 <_PyEval_EvalFrameDefault+0x8724>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7508 (discriminator 1)
  425580:	f9400300 	ldr	x0, [x24]
  425584:	d1000400 	sub	x0, x0, #0x1
  425588:	f9000300 	str	x0, [x24]
  42558c:	b50004e0 	cbnz	x0, 425628 <_PyEval_EvalFrameDefault+0x8718>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7508
  425590:	f9400701 	ldr	x1, [x24, #8]
  425594:	aa1803e0 	mov	x0, x24
  425598:	f9401821 	ldr	x1, [x1, #48]
  42559c:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  4255a0:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4255a4:	f94032a0 	ldr	x0, [x21, #96]
  4255a8:	17ffdebe 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7525
  4255ac:	b0002361 	adrp	x1, 892000 <_PyRuntime+0x7868>
  4255b0:	aa1a03e0 	mov	x0, x26
  4255b4:	910bc021 	add	x1, x1, #0x2f0
  4255b8:	9402b7e2 	bl	4d3540 <PyObject_GetAttr>
  4255bc:	aa0003f7 	mov	x23, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7527
  4255c0:	9402b0cc 	bl	4d18f0 <_PyModuleSpec_IsInitializing>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7529
  4255c4:	90001261 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  4255c8:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4255cc:	7100001f 	cmp	w0, #0x0
  4255d0:	9126c021 	add	x1, x1, #0x9b0
  4255d4:	91286042 	add	x2, x2, #0xa18
  4255d8:	9a810056 	csel	x22, x2, x1, eq	// eq = none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7531
  4255dc:	b4000137 	cbz	x23, 425600 <_PyEval_EvalFrameDefault+0x86f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7531 (discriminator 1)
  4255e0:	f94002e0 	ldr	x0, [x23]
  4255e4:	d1000400 	sub	x0, x0, #0x1
  4255e8:	f90002e0 	str	x0, [x23]
  4255ec:	b50000a0 	cbnz	x0, 425600 <_PyEval_EvalFrameDefault+0x86f0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7531
  4255f0:	f94006e1 	ldr	x1, [x23, #8]
  4255f4:	aa1703e0 	mov	x0, x23
  4255f8:	f9401821 	ldr	x1, [x1, #48]
  4255fc:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7533 (discriminator 5)
  425600:	f94043e1 	ldr	x1, [sp, #128]
  425604:	aa1b03e2 	mov	x2, x27
  425608:	aa1603e0 	mov	x0, x22
  42560c:	aa1803e3 	mov	x3, x24
  425610:	9404291c 	bl	52fa80 <PyUnicode_FromFormat>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7535 (discriminator 5)
  425614:	f9403be1 	ldr	x1, [sp, #112]
  425618:	aa1803e2 	mov	x2, x24
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7533 (discriminator 5)
  42561c:	aa0003f6 	mov	x22, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7535 (discriminator 5)
  425620:	9405c304 	bl	596230 <PyErr_SetImportError>
  425624:	17fffe81 	b	425028 <_PyEval_EvalFrameDefault+0x8118>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425628:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42562c:	f94032a0 	ldr	x0, [x21, #96]
  425630:	17ffde9c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425634:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425638:	f94032a0 	ldr	x0, [x21, #96]
  42563c:	17ffde99 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7498
  425640:	f94032a0 	ldr	x0, [x21, #96]
  425644:	b4000140 	cbz	x0, 42566c <_PyEval_EvalFrameDefault+0x875c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7501
  425648:	f9400360 	ldr	x0, [x27]
  42564c:	d1000400 	sub	x0, x0, #0x1
  425650:	f9000360 	str	x0, [x27]
  425654:	b4fcde40 	cbz	x0, 41f21c <_PyEval_EvalFrameDefault+0x230c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983 (discriminator 3)
  425658:	aa1c03f6 	mov	x22, x28
  42565c:	f80086df 	str	xzr, [x22], #8
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425660:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425664:	91012297 	add	x23, x20, #0x48
  425668:	17ffde8e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  42566c:	aa1a03e0 	mov	x0, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7483
  425670:	f9003bfb 	str	x27, [sp, #112]
  425674:	91012299 	add	x25, x20, #0x48
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7504
  425678:	9402af36 	bl	4d1350 <PyModule_GetFilenameObject>
  42567c:	91002381 	add	x1, x28, #0x8
  425680:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7505
  425684:	f90053e1 	str	x1, [sp, #160]
  425688:	17fffe59 	b	424fec <_PyEval_EvalFrameDefault+0x80dc>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  42568c:	f9400340 	ldr	x0, [x26]
  425690:	91000800 	add	x0, x0, #0x2
  425694:	f9000340 	str	x0, [x26]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425698:	f9400320 	ldr	x0, [x25]
  42569c:	d1000400 	sub	x0, x0, #0x1
  4256a0:	f9000320 	str	x0, [x25]
  4256a4:	b4004820 	cbz	x0, 425fa8 <_PyEval_EvalFrameDefault+0x9098>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6678
  4256a8:	90001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  4256ac:	910c4016 	add	x22, x0, #0x310
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3908
  4256b0:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3907
  4256b4:	90001c01 	adrp	x1, 7a5000 <PyModuleDef_Type+0x190>
  4256b8:	910c4021 	add	x1, x1, #0x310
  4256bc:	f81f8381 	stur	x1, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3908
  4256c0:	d1000400 	sub	x0, x0, #0x1
  4256c4:	f90002c0 	str	x0, [x22]
  4256c8:	b5fcf320 	cbnz	x0, 41f52c <_PyEval_EvalFrameDefault+0x261c>
  4256cc:	f94006c1 	ldr	x1, [x22, #8]
  4256d0:	aa1603e0 	mov	x0, x22
  4256d4:	f9401821 	ldr	x1, [x1, #48]
  4256d8:	d63f0020 	blr	x1
  4256dc:	17ffe794 	b	41f52c <_PyEval_EvalFrameDefault+0x261c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  4256e0:	f9400722 	ldr	x2, [x25, #8]
  4256e4:	aa1903e0 	mov	x0, x25
  4256e8:	f9401842 	ldr	x2, [x2, #48]
  4256ec:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3901
  4256f0:	17ffe779 	b	41f4d4 <_PyEval_EvalFrameDefault+0x25c4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  4256f4:	f9400320 	ldr	x0, [x25]
  4256f8:	d1000400 	sub	x0, x0, #0x1
  4256fc:	f9000320 	str	x0, [x25]
  425700:	b40001c0 	cbz	x0, 425738 <_PyEval_EvalFrameDefault+0x8828>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425704:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425708:	91012297 	add	x23, x20, #0x48
  42570c:	17ffde65 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
import_from():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7540
  425710:	f9400701 	ldr	x1, [x24, #8]
  425714:	aa1803e0 	mov	x0, x24
  425718:	f9401821 	ldr	x1, [x1, #48]
  42571c:	d63f0020 	blr	x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  425720:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425724:	f94032a0 	ldr	x0, [x21, #96]
  425728:	17ffde5e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3983
  42572c:	f900039f 	str	xzr, [x28]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425730:	f94032a0 	ldr	x0, [x21, #96]
  425734:	17ffde5b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425738:	f9400721 	ldr	x1, [x25, #8]
  42573c:	aa1903e0 	mov	x0, x25
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425740:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425744:	f9401821 	ldr	x1, [x1, #48]
  425748:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42574c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425750:	17ffde54 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3236
  425754:	91002381 	add	x1, x28, #0x8
  425758:	17ffe266 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  42575c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3183
  425760:	f9401283 	ldr	x3, [x20, #32]
  425764:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425768:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  42576c:	b5fbc9c0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  425770:	294a0861 	ldp	w1, w2, [x3, #80]
  425774:	f9403063 	ldr	x3, [x3, #96]
  425778:	aa1503e0 	mov	x0, x21
  42577c:	2a1903e4 	mov	w4, w25
  425780:	94054540 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425784:	f94032a0 	ldr	x0, [x21, #96]
  425788:	17ffde46 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3005
  42578c:	f94032a0 	ldr	x0, [x21, #96]
  425790:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425794:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3005
  425798:	b5fbc860 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3008
  42579c:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4257a0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4257a4:	aa1a03e3 	mov	x3, x26
  4257a8:	f9446801 	ldr	x1, [x0, #2256]
  4257ac:	91346042 	add	x2, x2, #0xd18
  4257b0:	aa1503e0 	mov	x0, x21
  4257b4:	94053c1f 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4257b8:	f94032a0 	ldr	x0, [x21, #96]
  4257bc:	17ffde39 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3224
  4257c0:	9100239b 	add	x27, x28, #0x8
  4257c4:	17ffe1d6 	b	41df1c <_PyEval_EvalFrameDefault+0x100c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2938
  4257c8:	94026cda 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2939
  4257cc:	b4000200 	cbz	x0, 42580c <_PyEval_EvalFrameDefault+0x88fc>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  4257d0:	f9400001 	ldr	x1, [x0]
  4257d4:	91000421 	add	x1, x1, #0x1
  4257d8:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  4257dc:	17ffe083 	b	41d9e8 <_PyEval_EvalFrameDefault+0xad8>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2933
  4257e0:	d0001b80 	adrp	x0, 797000 <_PyExc_UserWarning+0xd0>
  4257e4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4257e8:	aa1a03e3 	mov	x3, x26
  4257ec:	f943a001 	ldr	x1, [x0, #1856]
  4257f0:	9134e042 	add	x2, x2, #0xd38
  4257f4:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2935
  4257f8:	aa1c03f6 	mov	x22, x28
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2933
  4257fc:	9405be45 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425800:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425804:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2935
  425808:	17ffde26 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2942
  42580c:	f94032a0 	ldr	x0, [x21, #96]
  425810:	b5000700 	cbnz	x0, 4258f0 <_PyEval_EvalFrameDefault+0x89e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2955
  425814:	f9400680 	ldr	x0, [x20, #8]
  425818:	aa1a03e1 	mov	x1, x26
  42581c:	94026cc5 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2956
  425820:	b5fffd80 	cbnz	x0, 4257d0 <_PyEval_EvalFrameDefault+0x88c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2959
  425824:	f94032a0 	ldr	x0, [x21, #96]
  425828:	b5000640 	cbnz	x0, 4258f0 <_PyEval_EvalFrameDefault+0x89e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2963
  42582c:	f9400a80 	ldr	x0, [x20, #16]
  425830:	f9400401 	ldr	x1, [x0, #8]
  425834:	eb16003f 	cmp	x1, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2964
  425838:	aa1a03e1 	mov	x1, x26
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2963
  42583c:	54000340 	b.eq	4258a4 <_PyEval_EvalFrameDefault+0x8994>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2976
  425840:	9400e84c 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2977
  425844:	b5fc0d20 	cbnz	x0, 41d9e8 <_PyEval_EvalFrameDefault+0xad8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2978
  425848:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  42584c:	aa1503e0 	mov	x0, x21
  425850:	aa1c03f6 	mov	x22, x28
  425854:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425858:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2978
  42585c:	9405bae1 	bl	5943e0 <_PyErr_ExceptionMatches>
  425860:	350004e0 	cbnz	w0, 4258fc <_PyEval_EvalFrameDefault+0x89ec>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425864:	f94032a0 	ldr	x0, [x21, #96]
  425868:	17ffde0e 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2949
  42586c:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425870:	aa1503e0 	mov	x0, x21
  425874:	f944fc21 	ldr	x1, [x1, #2552]
  425878:	9405bada 	bl	5943e0 <_PyErr_ExceptionMatches>
  42587c:	34000520 	cbz	w0, 425920 <_PyEval_EvalFrameDefault+0x8a10>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2951
  425880:	aa1503e0 	mov	x0, x21
  425884:	9405bb6f 	bl	594640 <_PyErr_Clear>
  425888:	17ffffe3 	b	425814 <_PyEval_EvalFrameDefault+0x8904>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3245
  42588c:	b0001300 	adrp	x0, 686000 <__func__.0+0x188>
  425890:	4e183c21 	mov	x1, v1.d[1]
  425894:	3dc00400 	ldr	q0, [x0, #16]
  425898:	4ee08421 	add	v1.2d, v1.2d, v0.2d
  42589c:	4e183c3c 	mov	x28, v1.d[1]
  4258a0:	17ffe1ef 	b	41e05c <_PyEval_EvalFrameDefault+0x114c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2964
  4258a4:	94026ca3 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2965
  4258a8:	b5fff940 	cbnz	x0, 4257d0 <_PyEval_EvalFrameDefault+0x88c0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2966
  4258ac:	f94032a0 	ldr	x0, [x21, #96]
  4258b0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4258b4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2966
  4258b8:	b5fbbf60 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2967
  4258bc:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  4258c0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4258c4:	aa1a03e3 	mov	x3, x26
  4258c8:	f9446801 	ldr	x1, [x0, #2256]
  4258cc:	91346042 	add	x2, x2, #0xd18
  4258d0:	aa1503e0 	mov	x0, x21
  4258d4:	94053bd7 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4258d8:	f94032a0 	ldr	x0, [x21, #96]
  4258dc:	17ffddf1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3149
  4258e0:	94026c94 	bl	4c0b30 <PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3150
  4258e4:	b5000d60 	cbnz	x0, 425a90 <_PyEval_EvalFrameDefault+0x8b80>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3153
  4258e8:	f94032a0 	ldr	x0, [x21, #96]
  4258ec:	b4000ca0 	cbz	x0, 425a80 <_PyEval_EvalFrameDefault+0x8b70>
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4258f0:	aa1c03f6 	mov	x22, x28
  4258f4:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4258f8:	17ffddeb 	b	41d0a4 <_PyEval_EvalFrameDefault+0x194>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2979
  4258fc:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  425900:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425904:	aa1a03e3 	mov	x3, x26
  425908:	f9446801 	ldr	x1, [x0, #2256]
  42590c:	91346042 	add	x2, x2, #0xd18
  425910:	aa1503e0 	mov	x0, x21
  425914:	94053bc7 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425918:	f94032a0 	ldr	x0, [x21, #96]
  42591c:	17ffdde1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425920:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425924:	aa1c03f6 	mov	x22, x28
  425928:	91012297 	add	x23, x20, #0x48
  42592c:	17ffdddd 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_EnsureFuncTstateNotNULL():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:100
  425930:	f0001480 	adrp	x0, 6b8000 <builtin___import____doc__+0x200>
  425934:	91060000 	add	x0, x0, #0x180
  425938:	9103a000 	add	x0, x0, #0xe8
  42593c:	940547d5 	bl	577890 <_Py_FatalError_TstateNULL>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  425940:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425944:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  425948:	d1000400 	sub	x0, x0, #0x1
  42594c:	f9000340 	str	x0, [x26]
  425950:	b40001e0 	cbz	x0, 42598c <_PyEval_EvalFrameDefault+0x8a7c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425954:	f94032a0 	ldr	x0, [x21, #96]
  425958:	17ffddd2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  42595c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2881
  425960:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425964:	91012297 	add	x23, x20, #0x48
  425968:	17ffddce 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42596c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2894
  425970:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425974:	91012297 	add	x23, x20, #0x48
  425978:	17ffddca 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42597c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2905
  425980:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425984:	91012297 	add	x23, x20, #0x48
  425988:	17ffddc6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2867
  42598c:	f9400741 	ldr	x1, [x26, #8]
  425990:	aa1a03e0 	mov	x0, x26
  425994:	f9401821 	ldr	x1, [x1, #48]
  425998:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42599c:	f94032a0 	ldr	x0, [x21, #96]
  4259a0:	17ffddc0 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4259a4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4259a8:	aa1c03f6 	mov	x22, x28
  4259ac:	91012297 	add	x23, x20, #0x48
  4259b0:	17ffddbc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3021
  4259b4:	f0001b96 	adrp	x22, 798000 <_PyExc_AssertionError+0x98>
  4259b8:	aa1503e0 	mov	x0, x21
  4259bc:	f944fec1 	ldr	x1, [x22, #2552]
  4259c0:	9405ba88 	bl	5943e0 <_PyErr_ExceptionMatches>
  4259c4:	34000800 	cbz	w0, 425ac4 <_PyEval_EvalFrameDefault+0x8bb4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3024
  4259c8:	aa1503e0 	mov	x0, x21
  4259cc:	9405bb1d 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3027
  4259d0:	f9400a80 	ldr	x0, [x20, #16]
  4259d4:	aa1a03e1 	mov	x1, x26
  4259d8:	9400e7e6 	bl	45f970 <PyObject_GetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3028
  4259dc:	b5fc2400 	cbnz	x0, 41de5c <_PyEval_EvalFrameDefault+0xf4c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3029
  4259e0:	f944fec1 	ldr	x1, [x22, #2552]
  4259e4:	aa1503e0 	mov	x0, x21
  4259e8:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4259ec:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3029
  4259f0:	9405ba7c 	bl	5943e0 <_PyErr_ExceptionMatches>
  4259f4:	35000560 	cbnz	w0, 425aa0 <_PyEval_EvalFrameDefault+0x8b90>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4259f8:	f94032a0 	ldr	x0, [x21, #96]
  4259fc:	17ffdda9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  425a00:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3139
  425a04:	f9401283 	ldr	x3, [x20, #32]
  425a08:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a0c:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  425a10:	b5fbb4a0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  425a14:	294a0861 	ldp	w1, w2, [x3, #80]
  425a18:	f9403063 	ldr	x3, [x3, #96]
  425a1c:	aa1503e0 	mov	x0, x21
  425a20:	2a1903e4 	mov	w4, w25
  425a24:	94054497 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425a28:	f94032a0 	ldr	x0, [x21, #96]
  425a2c:	17ffdd9d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425a30:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a34:	aa1c03f6 	mov	x22, x28
  425a38:	91012297 	add	x23, x20, #0x48
  425a3c:	17ffdd99 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2919
  425a40:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425a44:	aa1503e0 	mov	x0, x21
  425a48:	aa1c03f6 	mov	x22, x28
  425a4c:	f944fc21 	ldr	x1, [x1, #2552]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425a50:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2919
  425a54:	9405ba63 	bl	5943e0 <_PyErr_ExceptionMatches>
  425a58:	350003e0 	cbnz	w0, 425ad4 <_PyEval_EvalFrameDefault+0x8bc4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425a5c:	f94032a0 	ldr	x0, [x21, #96]
  425a60:	17ffdd90 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3160
  425a64:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425a68:	aa1503e0 	mov	x0, x21
  425a6c:	f944fc21 	ldr	x1, [x1, #2552]
  425a70:	9405ba5c 	bl	5943e0 <_PyErr_ExceptionMatches>
  425a74:	340005a0 	cbz	w0, 425b28 <_PyEval_EvalFrameDefault+0x8c18>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3163
  425a78:	aa1503e0 	mov	x0, x21
  425a7c:	9405baf1 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3167
  425a80:	8b160e96 	add	x22, x20, x22, lsl #3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3168
  425a84:	f94026c0 	ldr	x0, [x22, #72]
  425a88:	f9400800 	ldr	x0, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3169
  425a8c:	b4000360 	cbz	x0, 425af8 <_PyEval_EvalFrameDefault+0x8be8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425a90:	f9400001 	ldr	x1, [x0]
  425a94:	91000421 	add	x1, x1, #0x1
  425a98:	f9000001 	str	x1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:504
  425a9c:	17ffdfed 	b	41da50 <_PyEval_EvalFrameDefault+0xb40>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3030
  425aa0:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  425aa4:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425aa8:	aa1a03e3 	mov	x3, x26
  425aac:	f9446801 	ldr	x1, [x0, #2256]
  425ab0:	91346042 	add	x2, x2, #0xd18
  425ab4:	aa1503e0 	mov	x0, x21
  425ab8:	94053b5e 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425abc:	f94032a0 	ldr	x0, [x21, #96]
  425ac0:	17ffdd78 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425ac4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425ac8:	aa1c03f6 	mov	x22, x28
  425acc:	91012297 	add	x23, x20, #0x48
  425ad0:	17ffdd74 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2920
  425ad4:	90001ba0 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  425ad8:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425adc:	aa1a03e3 	mov	x3, x26
  425ae0:	f9446801 	ldr	x1, [x0, #2256]
  425ae4:	91346042 	add	x2, x2, #0xd18
  425ae8:	aa1503e0 	mov	x0, x21
  425aec:	94053b51 	bl	574830 <format_exc_check_arg>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425af0:	f94032a0 	ldr	x0, [x21, #96]
  425af4:	17ffdd6b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  425af8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3170
  425afc:	f9401283 	ldr	x3, [x20, #32]
  425b00:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b04:	91012297 	add	x23, x20, #0x48
format_exc_unbound():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7802
  425b08:	b5fbace0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
  425b0c:	294a0861 	ldp	w1, w2, [x3, #80]
  425b10:	f9403063 	ldr	x3, [x3, #96]
  425b14:	aa1503e0 	mov	x0, x21
  425b18:	2a1903e4 	mov	w4, w25
  425b1c:	94054459 	bl	576c80 <format_exc_unbound.part.0.isra.0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b20:	f94032a0 	ldr	x0, [x21, #96]
  425b24:	17ffdd5f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425b28:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b2c:	aa1c03f6 	mov	x22, x28
  425b30:	91012297 	add	x23, x20, #0x48
  425b34:	17ffdd5b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3416
  425b38:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425b3c:	aa1503e0 	mov	x0, x21
  425b40:	f9462821 	ldr	x1, [x1, #3152]
  425b44:	9405ba27 	bl	5943e0 <_PyErr_ExceptionMatches>
  425b48:	35000e00 	cbnz	w0, 425d08 <_PyEval_EvalFrameDefault+0x8df8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425b4c:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b50:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425b54:	d1000400 	sub	x0, x0, #0x1
  425b58:	f9000340 	str	x0, [x26]
  425b5c:	b4000840 	cbz	x0, 425c64 <_PyEval_EvalFrameDefault+0x8d54>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b60:	f94032a0 	ldr	x0, [x21, #96]
  425b64:	17ffdd4f 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425b68:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b6c:	aa1c03f6 	mov	x22, x28
  425b70:	91012297 	add	x23, x20, #0x48
  425b74:	17ffdd4b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3393
  425b78:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425b7c:	d0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  425b80:	aa1503e0 	mov	x0, x21
  425b84:	f943a021 	ldr	x1, [x1, #1856]
  425b88:	9136e042 	add	x2, x2, #0xdb8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3395
  425b8c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425b90:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3393
  425b94:	9405be83 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425b98:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3395
  425b9c:	17ffdd41 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3337
  425ba0:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425ba4:	d0001b81 	adrp	x1, 797000 <_PyExc_UserWarning+0xd0>
  425ba8:	aa1503e0 	mov	x0, x21
  425bac:	f943a021 	ldr	x1, [x1, #1856]
  425bb0:	91362042 	add	x2, x2, #0xd88
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3339
  425bb4:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bb8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3337
  425bbc:	9405bd55 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425bc0:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3339
  425bc4:	17ffdd37 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425bc8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bcc:	aa1c03f6 	mov	x22, x28
  425bd0:	91012297 	add	x23, x20, #0x48
  425bd4:	17ffdd33 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425bd8:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425bdc:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425be0:	d1000400 	sub	x0, x0, #0x1
  425be4:	f9000340 	str	x0, [x26]
  425be8:	b40007c0 	cbz	x0, 425ce0 <_PyEval_EvalFrameDefault+0x8dd0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425bec:	f94032a0 	ldr	x0, [x21, #96]
  425bf0:	17ffdd2c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3366
  425bf4:	f0001b81 	adrp	x1, 798000 <_PyExc_AssertionError+0x98>
  425bf8:	aa1503e0 	mov	x0, x21
  425bfc:	f944fc21 	ldr	x1, [x1, #2552]
  425c00:	9405b9f8 	bl	5943e0 <_PyErr_ExceptionMatches>
  425c04:	340009c0 	cbz	w0, 425d3c <_PyEval_EvalFrameDefault+0x8e2c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3369
  425c08:	aa1503e0 	mov	x0, x21
  425c0c:	9405ba8d 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3370
  425c10:	940264bc 	bl	4bef00 <PyDict_New>
  425c14:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3371
  425c18:	b40008a0 	cbz	x0, 425d2c <_PyEval_EvalFrameDefault+0x8e1c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3374
  425c1c:	9110c2c1 	add	x1, x22, #0x430
  425c20:	aa0003e2 	mov	x2, x0
  425c24:	f9400e80 	ldr	x0, [x20, #24]
  425c28:	9400e846 	bl	45fd40 <PyObject_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3376
  425c2c:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3374
  425c30:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3376
  425c34:	d1000420 	sub	x0, x1, #0x1
  425c38:	f9000340 	str	x0, [x26]
  425c3c:	b50000a0 	cbnz	x0, 425c50 <_PyEval_EvalFrameDefault+0x8d40>
  425c40:	f9400741 	ldr	x1, [x26, #8]
  425c44:	aa1a03e0 	mov	x0, x26
  425c48:	f9401821 	ldr	x1, [x1, #48]
  425c4c:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3377 (discriminator 3)
  425c50:	34fc4ff6 	cbz	w22, 41e64c <_PyEval_EvalFrameDefault+0x173c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425c54:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425c58:	aa1c03f6 	mov	x22, x28
  425c5c:	91012297 	add	x23, x20, #0x48
  425c60:	17ffdd10 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3421
  425c64:	f9400741 	ldr	x1, [x26, #8]
  425c68:	aa1a03e0 	mov	x0, x26
  425c6c:	f9401821 	ldr	x1, [x1, #48]
  425c70:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425c74:	f94032a0 	ldr	x0, [x21, #96]
  425c78:	17ffdd0a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3343
  425c7c:	94026bd1 	bl	4c0bc0 <_PyDict_GetItemWithError>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3345
  425c80:	b5fc4e60 	cbnz	x0, 41e64c <_PyEval_EvalFrameDefault+0x173c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3346
  425c84:	f94032a0 	ldr	x0, [x21, #96]
  425c88:	b5ffe340 	cbnz	x0, 4258f0 <_PyEval_EvalFrameDefault+0x89e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3350
  425c8c:	9402649d 	bl	4bef00 <PyDict_New>
  425c90:	aa0003fa 	mov	x26, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3351
  425c94:	b4000320 	cbz	x0, 425cf8 <_PyEval_EvalFrameDefault+0x8de8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3354
  425c98:	9110c2c1 	add	x1, x22, #0x430
  425c9c:	aa0003e2 	mov	x2, x0
  425ca0:	f9400e80 	ldr	x0, [x20, #24]
  425ca4:	94026cb7 	bl	4c0f80 <PyDict_SetItem>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3356
  425ca8:	f9400341 	ldr	x1, [x26]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3354
  425cac:	2a0003f6 	mov	w22, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3356
  425cb0:	d1000420 	sub	x0, x1, #0x1
  425cb4:	f9000340 	str	x0, [x26]
  425cb8:	b50000a0 	cbnz	x0, 425ccc <_PyEval_EvalFrameDefault+0x8dbc>
  425cbc:	f9400741 	ldr	x1, [x26, #8]
  425cc0:	aa1a03e0 	mov	x0, x26
  425cc4:	f9401821 	ldr	x1, [x1, #48]
  425cc8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3357 (discriminator 3)
  425ccc:	34fc4c16 	cbz	w22, 41e64c <_PyEval_EvalFrameDefault+0x173c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425cd0:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425cd4:	aa1c03f6 	mov	x22, x28
  425cd8:	91012297 	add	x23, x20, #0x48
  425cdc:	17ffdcf1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3309
  425ce0:	f9400741 	ldr	x1, [x26, #8]
  425ce4:	aa1a03e0 	mov	x0, x26
  425ce8:	f9401821 	ldr	x1, [x1, #48]
  425cec:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425cf0:	f94032a0 	ldr	x0, [x21, #96]
  425cf4:	17ffdceb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425cf8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425cfc:	aa1c03f6 	mov	x22, x28
  425d00:	91012297 	add	x23, x20, #0x48
  425d04:	17ffdce7 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3417
  425d08:	f9400743 	ldr	x3, [x26, #8]
  425d0c:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425d10:	90001b81 	adrp	x1, 795000 <property_methods+0x68>
  425d14:	aa1503e0 	mov	x0, x21
  425d18:	f9462021 	ldr	x1, [x1, #3136]
  425d1c:	91378042 	add	x2, x2, #0xde0
  425d20:	f9400c63 	ldr	x3, [x3, #24]
  425d24:	9405bcfb 	bl	595110 <_PyErr_Format>
  425d28:	17ffff89 	b	425b4c <_PyEval_EvalFrameDefault+0x8c3c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d2c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d30:	aa1c03f6 	mov	x22, x28
  425d34:	91012297 	add	x23, x20, #0x48
  425d38:	17ffdcda 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d3c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d40:	aa1c03f6 	mov	x22, x28
  425d44:	91012297 	add	x23, x20, #0x48
  425d48:	17ffdcd6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3433
  425d4c:	12800021 	mov	w1, #0xfffffffe            	// #-2
  425d50:	aa1503e0 	mov	x0, x21
  425d54:	aa1a03e2 	mov	x2, x26
  425d58:	4b190021 	sub	w1, w1, w25
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d5c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3433
  425d60:	f861dac1 	ldr	x1, [x22, w1, sxtw #3]
  425d64:	94053a3b 	bl	574650 <format_kwargs_error>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3434
  425d68:	f9400340 	ldr	x0, [x26]
  425d6c:	d1000400 	sub	x0, x0, #0x1
  425d70:	f9000340 	str	x0, [x26]
  425d74:	b4001fc0 	cbz	x0, 42616c <_PyEval_EvalFrameDefault+0x925c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425d78:	f94032a0 	ldr	x0, [x21, #96]
  425d7c:	17ffdcc9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425d80:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3285
  425d84:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425d88:	91012297 	add	x23, x20, #0x48
  425d8c:	17ffdcc5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 1)
  425d90:	aa1b03e0 	mov	x0, x27
  425d94:	94070377 	bl	5e6b70 <PyObject_IS_GC>
  425d98:	34fc2e20 	cbz	w0, 41e35c <_PyEval_EvalFrameDefault+0x144c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 2)
  425d9c:	f9400761 	ldr	x1, [x27, #8]
  425da0:	d0001c00 	adrp	x0, 7a7000 <frozenset_methods+0x190>
  425da4:	91268000 	add	x0, x0, #0x9a0
  425da8:	eb00003f 	cmp	x1, x0
  425dac:	54000360 	b.eq	425e18 <_PyEval_EvalFrameDefault+0x8f08>  // b.none
_PyRuntimeState_GetThreadState():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pystate.h:76
  425db0:	b0002320 	adrp	x0, 88a000 <importlib__bootstrap_toplevel_consts_7_consts_2_localspluskinds+0x10>
  425db4:	9127a000 	add	x0, x0, #0x9e8
  425db8:	f9400000 	ldr	x0, [x0]
_PyObject_GC_TRACK():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:139
  425dbc:	f9400802 	ldr	x2, [x0, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dc0:	f85f82c0 	ldur	x0, [x22, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:132
  425dc4:	d10042c1 	sub	x1, x22, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:139
  425dc8:	f9417442 	ldr	x2, [x2, #744]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dcc:	92400400 	and	x0, x0, #0x3
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:140
  425dd0:	f9400443 	ldr	x3, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:141
  425dd4:	f9000061 	str	x1, [x3]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:142
  425dd8:	aa030000 	orr	x0, x0, x3
  425ddc:	a93f02c2 	stp	x2, x0, [x22, #-16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:144
  425de0:	f9000441 	str	x1, [x2, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:145
  425de4:	17ffe15e 	b	41e35c <_PyEval_EvalFrameDefault+0x144c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3655
  425de8:	52800304 	mov	w4, #0x18                  	// #24
  425dec:	9ba10881 	umaddl	x1, w4, w1, x2
  425df0:	8b010001 	add	x1, x0, x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3656
  425df4:	f9400420 	ldr	x0, [x1, #8]
  425df8:	eb08001f 	cmp	x0, x8
  425dfc:	54fbc501 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3657 (discriminator 2)
  425e00:	f9400820 	ldr	x0, [x1, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3658 (discriminator 2)
  425e04:	b4fbc4c0 	cbz	x0, 41d69c <_PyEval_EvalFrameDefault+0x78c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3660 (discriminator 2)
  425e08:	f85f039b 	ldur	x27, [x28, #-16]
  425e0c:	d100439c 	sub	x28, x28, #0x10
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3661 (discriminator 2)
  425e10:	f900083b 	str	x27, [x1, #16]
  425e14:	17ffe149 	b	41e338 <_PyEval_EvalFrameDefault+0x1428>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3666 (discriminator 3)
  425e18:	f85f0360 	ldur	x0, [x27, #-16]
  425e1c:	b4fc2a00 	cbz	x0, 41e35c <_PyEval_EvalFrameDefault+0x144c>
  425e20:	17ffffe4 	b	425db0 <_PyEval_EvalFrameDefault+0x8ea0>
_PyDictValues_AddToInsertionOrder():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:168
  425e24:	385fe020 	ldurb	w0, [x1, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:171
  425e28:	2a2003e2 	mvn	w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:172
  425e2c:	11000400 	add	w0, w0, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:171
  425e30:	8b22c022 	add	x2, x1, w2, sxtw
  425e34:	381fe043 	sturb	w3, [x2, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:172
  425e38:	381fe020 	sturb	w0, [x1, #-2]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_dict.h:173
  425e3c:	17ffe10c 	b	41e26c <_PyEval_EvalFrameDefault+0x135c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3268
  425e40:	90001b97 	adrp	x23, 795000 <property_methods+0x68>
  425e44:	aa1503e0 	mov	x0, x21
  425e48:	f94622e1 	ldr	x1, [x23, #3136]
  425e4c:	9405b965 	bl	5943e0 <_PyErr_ExceptionMatches>
  425e50:	34000080 	cbz	w0, 425e60 <_PyEval_EvalFrameDefault+0x8f50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3269
  425e54:	f9400740 	ldr	x0, [x26, #8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3268
  425e58:	f9406c00 	ldr	x0, [x0, #216]
  425e5c:	b4000100 	cbz	x0, 425e7c <_PyEval_EvalFrameDefault+0x8f6c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425e60:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425e64:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425e68:	d1000400 	sub	x0, x0, #0x1
  425e6c:	f9000340 	str	x0, [x26]
  425e70:	b4000200 	cbz	x0, 425eb0 <_PyEval_EvalFrameDefault+0x8fa0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425e74:	f94032a0 	ldr	x0, [x21, #96]
  425e78:	17ffdc8a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3269
  425e7c:	aa1a03e0 	mov	x0, x26
  425e80:	9400e4d0 	bl	45f1c0 <PySequence_Check>
  425e84:	35fffee0 	cbnz	w0, 425e60 <_PyEval_EvalFrameDefault+0x8f50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3271
  425e88:	aa1503e0 	mov	x0, x21
  425e8c:	9405b9ed 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3272
  425e90:	f9400743 	ldr	x3, [x26, #8]
  425e94:	90001262 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  425e98:	f94622e1 	ldr	x1, [x23, #3136]
  425e9c:	aa1503e0 	mov	x0, x21
  425ea0:	91356042 	add	x2, x2, #0xd58
  425ea4:	f9400c63 	ldr	x3, [x3, #24]
  425ea8:	9405bc9a 	bl	595110 <_PyErr_Format>
  425eac:	17ffffed 	b	425e60 <_PyEval_EvalFrameDefault+0x8f50>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3276
  425eb0:	f9400741 	ldr	x1, [x26, #8]
  425eb4:	aa1a03e0 	mov	x0, x26
  425eb8:	f9401821 	ldr	x1, [x1, #48]
  425ebc:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ec0:	f94032a0 	ldr	x0, [x21, #96]
  425ec4:	17ffdc77 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  425ec8:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3446
  425ecc:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425ed0:	91012297 	add	x23, x20, #0x48
  425ed4:	17ffdc73 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425ed8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425edc:	91012297 	add	x23, x20, #0x48
  425ee0:	17ffdc70 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3830
  425ee4:	53087e73 	lsr	w19, w19, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3844
  425ee8:	71001c1f 	cmp	w0, #0x7
  425eec:	540000ec 	b.gt	425f08 <_PyEval_EvalFrameDefault+0x8ff8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3853
  425ef0:	11000673 	add	w19, w19, #0x1
  425ef4:	8b33c753 	add	x19, x26, w19, sxtw #1
  425ef8:	17ffe416 	b	41ef50 <_PyEval_EvalFrameDefault+0x2040>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3837 (discriminator 1)
  425efc:	aa1b03e0 	mov	x0, x27
  425f00:	94044cb8 	bl	5391e0 <_PyUnicode_ExactDealloc>
  425f04:	17ffe40b 	b	41ef30 <_PyEval_EvalFrameDefault+0x2020>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3848
  425f08:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3847
  425f0c:	52800021 	mov	w1, #0x1                   	// #1
  425f10:	4b130021 	sub	w1, w1, w19
  425f14:	8b21c753 	add	x19, x26, w1, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3848
  425f18:	91019000 	add	x0, x0, #0x64
  425f1c:	b9400000 	ldr	w0, [x0]
  425f20:	34fc8180 	cbz	w0, 41ef50 <_PyEval_EvalFrameDefault+0x2040>
  425f24:	17ffe5cc 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3836 (discriminator 1)
  425f28:	aa0203e0 	mov	x0, x2
  425f2c:	94044cad 	bl	5391e0 <_PyUnicode_ExactDealloc>
  425f30:	17ffe3fc 	b	41ef20 <_PyEval_EvalFrameDefault+0x2010>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425f34:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425f38:	aa1c03f6 	mov	x22, x28
  425f3c:	91012297 	add	x23, x20, #0x48
  425f40:	17ffdc58 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425f44:	f9400320 	ldr	x0, [x25]
  425f48:	d1000400 	sub	x0, x0, #0x1
  425f4c:	f9000320 	str	x0, [x25]
  425f50:	b4ffbf40 	cbz	x0, 425738 <_PyEval_EvalFrameDefault+0x8828>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  425f54:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  425f58:	91012297 	add	x23, x20, #0x48
  425f5c:	17ffdc51 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f60:	f9400340 	ldr	x0, [x26]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f64:	aa1a03f8 	mov	x24, x26
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425f68:	91000400 	add	x0, x0, #0x1
  425f6c:	f9000340 	str	x0, [x26]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:619
  425f70:	17ffe552 	b	41f4b8 <_PyEval_EvalFrameDefault+0x25a8>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  425f74:	f9400740 	ldr	x0, [x26, #8]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6685
  425f78:	f9462421 	ldr	x1, [x1, #3144]
PyObject_TypeCheck():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:263
  425f7c:	eb00003f 	cmp	x1, x0
  425f80:	54000240 	b.eq	425fc8 <_PyEval_EvalFrameDefault+0x90b8>  // b.none
  425f84:	94031963 	bl	4ec510 <PyType_IsSubtype>
  425f88:	35000200 	cbnz	w0, 425fc8 <_PyEval_EvalFrameDefault+0x90b8>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502 (discriminator 6)
  425f8c:	f9418b60 	ldr	x0, [x27, #784]
  425f90:	91000800 	add	x0, x0, #0x2
  425f94:	f9018b60 	str	x0, [x27, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896 (discriminator 6)
  425f98:	f9400320 	ldr	x0, [x25]
  425f9c:	d1000400 	sub	x0, x0, #0x1
  425fa0:	f9000320 	str	x0, [x25]
  425fa4:	b5ffb820 	cbnz	x0, 4256a8 <_PyEval_EvalFrameDefault+0x8798>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6654
  425fa8:	90001c00 	adrp	x0, 7a5000 <PyModuleDef_Type+0x190>
  425fac:	910c4016 	add	x22, x0, #0x310
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6653
  425fb0:	aa1603f8 	mov	x24, x22
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  425fb4:	f9400722 	ldr	x2, [x25, #8]
  425fb8:	aa1903e0 	mov	x0, x25
  425fbc:	f9401842 	ldr	x2, [x2, #48]
  425fc0:	d63f0040 	blr	x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3901
  425fc4:	17ffe546 	b	41f4dc <_PyEval_EvalFrameDefault+0x25cc>
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6686
  425fc8:	d00011a2 	adrp	x2, 65b000 <_IO_stdin_used+0x5b40>
  425fcc:	f0001181 	adrp	x1, 658000 <_IO_stdin_used+0x2b40>
  425fd0:	aa1903e3 	mov	x3, x25
  425fd4:	911a4042 	add	x2, x2, #0x690
  425fd8:	91340021 	add	x1, x1, #0xd00
  425fdc:	aa1a03e0 	mov	x0, x26
  425fe0:	94015a74 	bl	47c9b0 <PyObject_CallMethod>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6688
  425fe4:	b4000a60 	cbz	x0, 426130 <_PyEval_EvalFrameDefault+0x9220>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6694
  425fe8:	a941d818 	ldp	x24, x22, [x0, #24]
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  425fec:	f9400304 	ldr	x4, [x24]
  425ff0:	91000484 	add	x4, x4, #0x1
  425ff4:	f9000304 	str	x4, [x24]
  425ff8:	f94002c4 	ldr	x4, [x22]
  425ffc:	91000484 	add	x4, x4, #0x1
  426000:	f90002c4 	str	x4, [x22]
exception_group_match():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6695
  426004:	f9400004 	ldr	x4, [x0]
  426008:	d1000484 	sub	x4, x4, #0x1
  42600c:	f9000004 	str	x4, [x0]
  426010:	b5000864 	cbnz	x4, 42611c <_PyEval_EvalFrameDefault+0x920c>
  426014:	f9400402 	ldr	x2, [x0, #8]
  426018:	f9401842 	ldr	x2, [x2, #48]
  42601c:	d63f0040 	blr	x2
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  426020:	f9400320 	ldr	x0, [x25]
  426024:	d1000400 	sub	x0, x0, #0x1
  426028:	f9000320 	str	x0, [x25]
  42602c:	b5fca580 	cbnz	x0, 41f4dc <_PyEval_EvalFrameDefault+0x25cc>
  426030:	17ffffe1 	b	425fb4 <_PyEval_EvalFrameDefault+0x90a4>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426034:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426038:	aa1c03f6 	mov	x22, x28
  42603c:	91012297 	add	x23, x20, #0x48
  426040:	17ffdc18 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426044:	90001302 	adrp	x2, 686000 <__func__.0+0x188>
  426048:	9e670380 	fmov	d0, x28
  42604c:	d1002021 	sub	x1, x1, #0x8
  426050:	53017f23 	lsr	w3, w25, #1
  426054:	3dc00042 	ldr	q2, [x2]
  426058:	d1002382 	sub	x2, x28, #0x8
  42605c:	8b010081 	add	x1, x4, x1
  426060:	4e181c40 	mov	v0.d[1], x2
  426064:	cb235022 	sub	x2, x1, w3, uxtw #4
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426068:	3cdf04e3 	ldr	q3, [x7], #-16
  42606c:	4ea01c01 	mov	v1.16b, v0.16b
  426070:	4ee28400 	add	v0.2d, v0.2d, v2.2d
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  426074:	3c9f0423 	str	q3, [x1], #-16
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  426078:	eb02003f 	cmp	x1, x2
  42607c:	54ffff61 	b.ne	426068 <_PyEval_EvalFrameDefault+0x9158>  // b.any
  426080:	121f7b22 	and	w2, w25, #0xfffffffe
  426084:	927f7b21 	and	x1, x25, #0xfffffffe
  426088:	cb010f81 	sub	x1, x28, x1, lsl #3
  42608c:	4b020000 	sub	w0, w0, w2
  426090:	360059f9 	tbz	w25, #0, 426bcc <_PyEval_EvalFrameDefault+0x9cbc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426094:	f85f8022 	ldur	x2, [x1, #-8]
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  426098:	8b20cc80 	add	x0, x4, w0, sxtw #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  42609c:	d100203c 	sub	x28, x1, #0x8
PyTuple_SET_ITEM():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/cpython/tupleobject.h:36
  4260a0:	f9000c02 	str	x2, [x0, #24]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3232
  4260a4:	17ffe013 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4260a8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4260ac:	aa1c03f6 	mov	x22, x28
  4260b0:	91012297 	add	x23, x20, #0x48
  4260b4:	17ffdbfb 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  4260b8:	f90043e2 	str	x2, [sp, #128]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3790 (discriminator 1)
  4260bc:	9402cb35 	bl	4d8d90 <PyObject_Free>
  4260c0:	f94043e2 	ldr	x2, [sp, #128]
  4260c4:	17ffe364 	b	41ee54 <_PyEval_EvalFrameDefault+0x1f44>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3804
  4260c8:	f94037e1 	ldr	x1, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3803
  4260cc:	52800022 	mov	w2, #0x1                   	// #1
  4260d0:	4b000040 	sub	w0, w2, w0
  4260d4:	8b20c6d3 	add	x19, x22, w0, sxtw #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3804
  4260d8:	91019021 	add	x1, x1, #0x64
  4260dc:	b9400020 	ldr	w0, [x1]
  4260e0:	34fc6d80 	cbz	w0, 41ee90 <_PyEval_EvalFrameDefault+0x1f80>
  4260e4:	17ffe55c 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3791 (discriminator 1)
  4260e8:	aa0203e0 	mov	x0, x2
  4260ec:	9402cb29 	bl	4d8d90 <PyObject_Free>
  4260f0:	17ffe35d 	b	41ee64 <_PyEval_EvalFrameDefault+0x1f54>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4260f4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4260f8:	aa1c03f6 	mov	x22, x28
  4260fc:	91012297 	add	x23, x20, #0x48
  426100:	17ffdbe8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3248
  426104:	91002381 	add	x1, x28, #0x8
  426108:	17ffdfd5 	b	41e05c <_PyEval_EvalFrameDefault+0x114c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42610c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426110:	aa1c03f6 	mov	x22, x28
  426114:	91012297 	add	x23, x20, #0x48
  426118:	17ffdbe2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3896
  42611c:	f9400320 	ldr	x0, [x25]
  426120:	d1000400 	sub	x0, x0, #0x1
  426124:	f9000320 	str	x0, [x25]
  426128:	b4fff460 	cbz	x0, 425fb4 <_PyEval_EvalFrameDefault+0x90a4>
  42612c:	17ffe4ec 	b	41f4dc <_PyEval_EvalFrameDefault+0x25cc>
  426130:	f9400320 	ldr	x0, [x25]
  426134:	d1000400 	sub	x0, x0, #0x1
  426138:	f9000320 	str	x0, [x25]
  42613c:	b4ffafe0 	cbz	x0, 425738 <_PyEval_EvalFrameDefault+0x8828>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426140:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426144:	91012297 	add	x23, x20, #0x48
  426148:	17ffdbd6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3548
  42614c:	52800309 	mov	w9, #0x18                  	// #24
  426150:	9ba21122 	umaddl	x2, w9, w2, x4
  426154:	8b020021 	add	x1, x1, x2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3549
  426158:	f9400422 	ldr	x2, [x1, #8]
  42615c:	eb0a005f 	cmp	x2, x10
  426160:	54fba9e1 	b.ne	41d69c <_PyEval_EvalFrameDefault+0x78c>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3550 (discriminator 2)
  426164:	f9400821 	ldr	x1, [x1, #16]
  426168:	17ffe2df 	b	41ece4 <_PyEval_EvalFrameDefault+0x1dd4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3434
  42616c:	f9400741 	ldr	x1, [x26, #8]
  426170:	aa1a03e0 	mov	x0, x26
  426174:	f9401821 	ldr	x1, [x1, #48]
  426178:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42617c:	f94032a0 	ldr	x0, [x21, #96]
  426180:	17ffdbc8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426184:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426188:	91012297 	add	x23, x20, #0x48
  42618c:	17ffdbc5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426190:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426194:	91012297 	add	x23, x20, #0x48
  426198:	17ffdbc2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42619c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261a0:	aa1c03f6 	mov	x22, x28
  4261a4:	91012297 	add	x23, x20, #0x48
  4261a8:	17ffdbbe 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261ac:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261b0:	aa1c03f6 	mov	x22, x28
  4261b4:	91012297 	add	x23, x20, #0x48
  4261b8:	17ffdbba 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261bc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2040
  4261c0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261c4:	91012297 	add	x23, x20, #0x48
  4261c8:	17ffdbb6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4261cc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2100
  4261d0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4261d4:	91012297 	add	x23, x20, #0x48
  4261d8:	17ffdbb2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2099 (discriminator 1)
  4261dc:	aa1a03e0 	mov	x0, x26
  4261e0:	9401e118 	bl	49e640 <_PyFloat_ExactDealloc>
  4261e4:	17fff134 	b	4226b4 <_PyEval_EvalFrameDefault+0x57a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2098 (discriminator 1)
  4261e8:	aa1b03e0 	mov	x0, x27
  4261ec:	9401e115 	bl	49e640 <_PyFloat_ExactDealloc>
  4261f0:	17fff12d 	b	4226a4 <_PyEval_EvalFrameDefault+0x5794>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2043 (discriminator 1)
  4261f4:	aa1603e0 	mov	x0, x22
  4261f8:	94044bfa 	bl	5391e0 <_PyUnicode_ExactDealloc>
  4261fc:	17fff0e3 	b	422588 <_PyEval_EvalFrameDefault+0x5678>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2042 (discriminator 1)
  426200:	aa1a03e0 	mov	x0, x26
  426204:	94044bf7 	bl	5391e0 <_PyUnicode_ExactDealloc>
  426208:	17fff0dc 	b	422578 <_PyEval_EvalFrameDefault+0x5668>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42620c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2076
  426210:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426214:	91012297 	add	x23, x20, #0x48
  426218:	17ffdba2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2078 (discriminator 1)
  42621c:	aa1a03e0 	mov	x0, x26
  426220:	94044bf0 	bl	5391e0 <_PyUnicode_ExactDealloc>
  426224:	17fff100 	b	422624 <_PyEval_EvalFrameDefault+0x5714>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426228:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  42622c:	91012297 	add	x23, x20, #0x48
  426230:	17ffdb9c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  426234:	aa1c03f6 	mov	x22, x28
  426238:	d2800001 	mov	x1, #0x0                   	// #0
  42623c:	d2800002 	mov	x2, #0x0                   	// #0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2412
  426240:	aa1503e0 	mov	x0, x21
_PyFrame_Stackbase():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:73
  426244:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2412
  426248:	940541a2 	bl	5768d0 <do_raise>
  42624c:	35fb74e0 	cbnz	w0, 41d0e8 <_PyEval_EvalFrameDefault+0x1d8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426250:	f94032a0 	ldr	x0, [x21, #96]
  426254:	17ffdb93 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2406
  426258:	f85f8382 	ldur	x2, [x28, #-8]
  42625c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2409
  426260:	f85f8381 	ldur	x1, [x28, #-8]
  426264:	d1002396 	sub	x22, x28, #0x8
  426268:	17fffff6 	b	426240 <_PyEval_EvalFrameDefault+0x9330>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2404
  42626c:	d2800002 	mov	x2, #0x0                   	// #0
  426270:	17fffffc 	b	426260 <_PyEval_EvalFrameDefault+0x9350>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426274:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4033
  426278:	8b39c678 	add	x24, x19, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  42627c:	d1000400 	sub	x0, x0, #0x1
  426280:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4046 (discriminator 9)
  426284:	79400300 	ldrh	w0, [x24]
  426288:	3943a3e2 	ldrb	w2, [sp, #232]
  42628c:	53087c19 	lsr	w25, w0, #8
  426290:	910442e1 	add	x1, x23, #0x110
  426294:	2a020000 	orr	w0, w0, w2
  426298:	92401c03 	and	x3, x0, #0xff
  42629c:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4262a0:	d61f0020 	br	x1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4262a4:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4025
  4262a8:	aa1303f8 	mov	x24, x19
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  4262ac:	d1000400 	sub	x0, x0, #0x1
  4262b0:	f90002c0 	str	x0, [x22]
  4262b4:	17fffff4 	b	426284 <_PyEval_EvalFrameDefault+0x9374>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2434
  4262b8:	f9401a93 	ldr	x19, [x20, #48]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  4262bc:	aa1403e0 	mov	x0, x20
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6433
  4262c0:	b90022a1 	str	w1, [x21, #32]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2434
  4262c4:	f9007bf3 	str	x19, [sp, #240]
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6436
  4262c8:	9405ca0a 	bl	598af0 <_PyFrame_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  4262cc:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6438
  4262d0:	aa1403e1 	mov	x1, x20
  4262d4:	aa1503e0 	mov	x0, x21
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2437
  4262d8:	aa1303f4 	mov	x20, x19
_PyEvalFrameClearAndPop():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6437
  4262dc:	11000442 	add	w2, w2, #0x1
  4262e0:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6438
  4262e4:	94066d7f 	bl	5c18e0 <_PyThreadState_PopFrame>
_PyFrame_StackPush():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:89
  4262e8:	b9404266 	ldr	w6, [x19, #64]
  4262ec:	8b26ce60 	add	x0, x19, w6, sxtw #3
  4262f0:	f9002416 	str	x22, [x0, #72]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:90
  4262f4:	110004c6 	add	w6, w6, #0x1
  4262f8:	b9004266 	str	w6, [x19, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2437
  4262fc:	17ffdb25 	b	41cf90 <_PyEval_EvalFrameDefault+0x80>
trace_function_exit():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1600
  426300:	f94026a0 	ldr	x0, [x21, #72]
  426304:	b4000100 	cbz	x0, 426324 <_PyEval_EvalFrameDefault+0x9414>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1601
  426308:	f9402ea1 	ldr	x1, [x21, #88]
  42630c:	aa1603e5 	mov	x5, x22
  426310:	52800064 	mov	w4, #0x3                   	// #3
  426314:	aa1403e3 	mov	x3, x20
  426318:	aa1503e2 	mov	x2, x21
  42631c:	940544d1 	bl	577660 <call_trace_protected>
  426320:	35000140 	cbnz	w0, 426348 <_PyEval_EvalFrameDefault+0x9438>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1606
  426324:	f94022a0 	ldr	x0, [x21, #64]
  426328:	b4fdec60 	cbz	x0, 4220b4 <_PyEval_EvalFrameDefault+0x51a4>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1607
  42632c:	f9402aa1 	ldr	x1, [x21, #80]
  426330:	aa1603e5 	mov	x5, x22
  426334:	52800064 	mov	w4, #0x3                   	// #3
  426338:	aa1403e3 	mov	x3, x20
  42633c:	aa1503e2 	mov	x2, x21
  426340:	940544c8 	bl	577660 <call_trace_protected>
  426344:	34fdeb80 	cbz	w0, 4220b4 <_PyEval_EvalFrameDefault+0x51a4>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2643
  426348:	f94002c0 	ldr	x0, [x22]
  42634c:	d1000400 	sub	x0, x0, #0x1
  426350:	f90002c0 	str	x0, [x22]
  426354:	b5fb7a80 	cbnz	x0, 41d2a4 <_PyEval_EvalFrameDefault+0x394>
  426358:	f94006c1 	ldr	x1, [x22, #8]
  42635c:	aa1603e0 	mov	x0, x22
  426360:	f9401821 	ldr	x1, [x1, #48]
  426364:	d63f0020 	blr	x1
_Py_LeaveRecursiveCallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_ceval.h:123
  426368:	b94022a1 	ldr	w1, [x21, #32]
  42636c:	11000420 	add	w0, w1, #0x1
  426370:	17ffdbcf 	b	41d2ac <_PyEval_EvalFrameDefault+0x39c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2594
  426374:	f94026a0 	ldr	x0, [x21, #72]
  426378:	b40000c0 	cbz	x0, 426390 <_PyEval_EvalFrameDefault+0x9480>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2595
  42637c:	d0001ba1 	adrp	x1, 79c000 <ImportError_members+0x60>
  426380:	aa1503e0 	mov	x0, x21
  426384:	f9441021 	ldr	x1, [x1, #2080]
  426388:	9405b816 	bl	5943e0 <_PyErr_ExceptionMatches>
  42638c:	35000580 	cbnz	w0, 42643c <_PyEval_EvalFrameDefault+0x952c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2597
  426390:	910303e0 	add	x0, sp, #0xc0
  426394:	9401c6f3 	bl	497f60 <_PyGen_FetchStopIterationValue>
  426398:	350003c0 	cbnz	w0, 426410 <_PyEval_EvalFrameDefault+0x9500>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  42639c:	f9400300 	ldr	x0, [x24]
  4263a0:	d1000400 	sub	x0, x0, #0x1
  4263a4:	f9000300 	str	x0, [x24]
  4263a8:	b50000a0 	cbnz	x0, 4263bc <_PyEval_EvalFrameDefault+0x94ac>
  4263ac:	f9400701 	ldr	x1, [x24, #8]
  4263b0:	aa1803e0 	mov	x0, x24
  4263b4:	f9401821 	ldr	x1, [x1, #48]
  4263b8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2615
  4263bc:	f9400340 	ldr	x0, [x26]
  4263c0:	d1000400 	sub	x0, x0, #0x1
  4263c4:	f9000340 	str	x0, [x26]
  4263c8:	b50000a0 	cbnz	x0, 4263dc <_PyEval_EvalFrameDefault+0x94cc>
  4263cc:	f9400741 	ldr	x1, [x26, #8]
  4263d0:	f94043e0 	ldr	x0, [sp, #128]
  4263d4:	f9401821 	ldr	x1, [x1, #48]
  4263d8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2616 (discriminator 3)
  4263dc:	f94063e2 	ldr	x2, [sp, #192]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2617 (discriminator 3)
  4263e0:	937f7f27 	sbfiz	x7, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2618 (discriminator 3)
  4263e4:	78676a60 	ldrh	w0, [x19, x7]
  4263e8:	53087c19 	lsr	w25, w0, #8
  4263ec:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2580 (discriminator 3)
  4263f0:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2617 (discriminator 3)
  4263f4:	8b070278 	add	x24, x19, x7
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2616 (discriminator 3)
  4263f8:	f81f82c2 	stur	x2, [x22, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2618 (discriminator 3)
  4263fc:	3943a3e2 	ldrb	w2, [sp, #232]
  426400:	2a020000 	orr	w0, w0, w2
  426404:	92401c03 	and	x3, x0, #0xff
  426408:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42640c:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  426410:	f9400360 	ldr	x0, [x27]
  426414:	d1000400 	sub	x0, x0, #0x1
  426418:	f9000360 	str	x0, [x27]
  42641c:	b50000a0 	cbnz	x0, 426430 <_PyEval_EvalFrameDefault+0x9520>
  426420:	f9400761 	ldr	x1, [x27, #8]
  426424:	aa1b03e0 	mov	x0, x27
  426428:	f9401821 	ldr	x1, [x1, #48]
  42642c:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426430:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426434:	91012297 	add	x23, x20, #0x48
  426438:	17ffdb1a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2596
  42643c:	f94026a0 	ldr	x0, [x21, #72]
  426440:	f9402ea1 	ldr	x1, [x21, #88]
  426444:	aa1403e3 	mov	x3, x20
  426448:	aa1503e2 	mov	x2, x21
  42644c:	94053975 	bl	574a20 <call_exc_trace>
  426450:	17ffffd0 	b	426390 <_PyEval_EvalFrameDefault+0x9480>
trace_function_exit():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1600
  426454:	f94026a0 	ldr	x0, [x21, #72]
  426458:	b4000100 	cbz	x0, 426478 <_PyEval_EvalFrameDefault+0x9568>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1601
  42645c:	f9402ea1 	ldr	x1, [x21, #88]
  426460:	aa1603e5 	mov	x5, x22
  426464:	52800064 	mov	w4, #0x3                   	// #3
  426468:	aa1403e3 	mov	x3, x20
  42646c:	aa1503e2 	mov	x2, x21
  426470:	9405447c 	bl	577660 <call_trace_protected>
  426474:	35fff6a0 	cbnz	w0, 426348 <_PyEval_EvalFrameDefault+0x9438>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1606
  426478:	f94022a0 	ldr	x0, [x21, #64]
  42647c:	b4000100 	cbz	x0, 42649c <_PyEval_EvalFrameDefault+0x958c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1607
  426480:	f9402aa1 	ldr	x1, [x21, #80]
  426484:	aa1603e5 	mov	x5, x22
  426488:	52800064 	mov	w4, #0x3                   	// #3
  42648c:	aa1403e3 	mov	x3, x20
  426490:	aa1503e2 	mov	x2, x21
  426494:	94054473 	bl	577660 <call_trace_protected>
  426498:	35fff580 	cbnz	w0, 426348 <_PyEval_EvalFrameDefault+0x9438>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2648
  42649c:	3943a3e1 	ldrb	w1, [sp, #232]
  4264a0:	17ffef36 	b	422178 <_PyEval_EvalFrameDefault+0x5268>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264a4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264a8:	aa1c03f6 	mov	x22, x28
  4264ac:	91012297 	add	x23, x20, #0x48
  4264b0:	17ffdafc 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264b4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264b8:	aa1c03f6 	mov	x22, x28
  4264bc:	91012297 	add	x23, x20, #0x48
  4264c0:	17ffdaf8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264c4:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  4264c8:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4264cc:	f9400c03 	ldr	x3, [x0, #24]
  4264d0:	aa1503e0 	mov	x0, x21
  4264d4:	912b6042 	add	x2, x2, #0xad8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2478
  4264d8:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264dc:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4264e0:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2479
  4264e4:	9405bb0b 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  4264e8:	f94002c0 	ldr	x0, [x22]
  4264ec:	d1000400 	sub	x0, x0, #0x1
  4264f0:	f90002c0 	str	x0, [x22]
  4264f4:	b4000980 	cbz	x0, 426624 <_PyEval_EvalFrameDefault+0x9714>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4264f8:	f94032a0 	ldr	x0, [x21, #96]
  4264fc:	aa1c03f6 	mov	x22, x28
  426500:	17ffdae8 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426504:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426508:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2461
  42650c:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426510:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2462
  426514:	17ffdae3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426518:	f9400740 	ldr	x0, [x26, #8]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  42651c:	aa1c03f6 	mov	x22, x28
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426520:	f9402801 	ldr	x1, [x0, #80]
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7817
  426524:	f9400c03 	ldr	x3, [x0, #24]
  426528:	b40001c1 	cbz	x1, 426560 <_PyEval_EvalFrameDefault+0x9650>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7817 (discriminator 1)
  42652c:	f9400021 	ldr	x1, [x1]
  426530:	b4000181 	cbz	x1, 426560 <_PyEval_EvalFrameDefault+0x9650>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  426534:	f9400341 	ldr	x1, [x26]
  426538:	d1000421 	sub	x1, x1, #0x1
  42653c:	f9000341 	str	x1, [x26]
  426540:	b5000081 	cbnz	x1, 426550 <_PyEval_EvalFrameDefault+0x9640>
  426544:	f9401801 	ldr	x1, [x0, #48]
  426548:	aa1a03e0 	mov	x0, x26
  42654c:	d63f0020 	blr	x1
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426550:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567
  426554:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426558:	f94032a0 	ldr	x0, [x21, #96]
  42655c:	17ffdad1 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7818
  426560:	7100073f 	cmp	w25, #0x1
  426564:	54000580 	b.eq	426614 <_PyEval_EvalFrameDefault+0x9704>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7824
  426568:	71000b3f 	cmp	w25, #0x2
  42656c:	54fffe41 	b.ne	426534 <_PyEval_EvalFrameDefault+0x9624>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7825
  426570:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426574:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  426578:	91306042 	add	x2, x2, #0xc18
  42657c:	f9462001 	ldr	x1, [x0, #3136]
  426580:	aa1503e0 	mov	x0, x21
  426584:	9405bae3 	bl	595110 <_PyErr_Format>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2551
  426588:	f9400340 	ldr	x0, [x26]
  42658c:	d1000400 	sub	x0, x0, #0x1
  426590:	f9000340 	str	x0, [x26]
  426594:	b5fffde0 	cbnz	x0, 426550 <_PyEval_EvalFrameDefault+0x9640>
Py_TYPE():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:133
  426598:	f9400740 	ldr	x0, [x26, #8]
  42659c:	17ffffea 	b	426544 <_PyEval_EvalFrameDefault+0x9634>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2554
  4265a0:	aa1b03e0 	mov	x0, x27
  4265a4:	9401bb23 	bl	495230 <_PyGen_yf>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2555
  4265a8:	b4fe6400 	cbz	x0, 423228 <_PyEval_EvalFrameDefault+0x6318>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2559
  4265ac:	f9400002 	ldr	x2, [x0]
  4265b0:	aa1c03f6 	mov	x22, x28
  4265b4:	d1000442 	sub	x2, x2, #0x1
  4265b8:	f9000002 	str	x2, [x0]
  4265bc:	b5000082 	cbnz	x2, 4265cc <_PyEval_EvalFrameDefault+0x96bc>
  4265c0:	f9400401 	ldr	x1, [x0, #8]
  4265c4:	f9401821 	ldr	x1, [x1, #48]
  4265c8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2560 (discriminator 3)
  4265cc:	f9400360 	ldr	x0, [x27]
  4265d0:	d1000400 	sub	x0, x0, #0x1
  4265d4:	f9000360 	str	x0, [x27]
  4265d8:	b50000a0 	cbnz	x0, 4265ec <_PyEval_EvalFrameDefault+0x96dc>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2560
  4265dc:	f9400761 	ldr	x1, [x27, #8]
  4265e0:	aa1b03e0 	mov	x0, x27
  4265e4:	f9401821 	ldr	x1, [x1, #48]
  4265e8:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2561 (discriminator 5)
  4265ec:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4265f0:	f0001b81 	adrp	x1, 799000 <_PyExc_TabError+0x120>
  4265f4:	aa1503e0 	mov	x0, x21
  4265f8:	f9470021 	ldr	x1, [x1, #3584]
  4265fc:	9131e042 	add	x2, x2, #0xc78
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 5)
  426600:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2561 (discriminator 5)
  426604:	9405bbe7 	bl	5955a0 <_PyErr_SetString>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2567 (discriminator 5)
  426608:	f81f839f 	stur	xzr, [x28, #-8]
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23 (discriminator 5)
  42660c:	f94032a0 	ldr	x0, [x21, #96]
  426610:	17ffdaa4 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
format_awaitable_error():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:7819
  426614:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426618:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  42661c:	912ee042 	add	x2, x2, #0xbb8
  426620:	17ffffd7 	b	42657c <_PyEval_EvalFrameDefault+0x966c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  426624:	f94006c1 	ldr	x1, [x22, #8]
  426628:	aa1603e0 	mov	x0, x22
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42662c:	aa1c03f6 	mov	x22, x28
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2483
  426630:	f9401821 	ldr	x1, [x1, #48]
  426634:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426638:	f94032a0 	ldr	x0, [x21, #96]
  42663c:	17ffda99 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426640:	79400700 	ldrh	w0, [x24, #2]
  426644:	3943a3e3 	ldrb	w3, [sp, #232]
  426648:	53087c19 	lsr	w25, w0, #8
  42664c:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426650:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4049
  426654:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426658:	2a030000 	orr	w0, w0, w3
  42665c:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426660:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  426664:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426668:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4053
  42666c:	d61f0020 	br	x1
eval_frame_handle_pending():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1199
  426670:	f0001241 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  426674:	912442e0 	add	x0, x23, #0x910
  426678:	91290021 	add	x1, x1, #0xa40
  42667c:	94065dbd 	bl	5bdd70 <_Py_FatalErrorFunc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2587 (discriminator 1)
  426680:	f94043e0 	ldr	x0, [sp, #128]
  426684:	9400ef93 	bl	4624d0 <PyIter_Check>
  426688:	34fe6000 	cbz	w0, 423288 <_PyEval_EvalFrameDefault+0x6378>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2588
  42668c:	f9400741 	ldr	x1, [x26, #8]
  426690:	f94043e0 	ldr	x0, [sp, #128]
  426694:	f9407021 	ldr	x1, [x1, #224]
  426698:	d63f0020 	blr	x1
  42669c:	17fff304 	b	4232ac <_PyEval_EvalFrameDefault+0x639c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2585
  4266a0:	f94043e0 	ldr	x0, [sp, #128]
  4266a4:	aa1803e1 	mov	x1, x24
  4266a8:	910303e2 	add	x2, sp, #0xc0
  4266ac:	9400efb9 	bl	462590 <PyIter_Send>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4266b0:	f9400301 	ldr	x1, [x24]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2585
  4266b4:	2a0003fb 	mov	w27, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2608
  4266b8:	d1000420 	sub	x0, x1, #0x1
  4266bc:	f9000300 	str	x0, [x24]
  4266c0:	b50000a0 	cbnz	x0, 4266d4 <_PyEval_EvalFrameDefault+0x97c4>
  4266c4:	f9400701 	ldr	x1, [x24, #8]
  4266c8:	aa1803e0 	mov	x0, x24
  4266cc:	f9401821 	ldr	x1, [x1, #48]
  4266d0:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2609 (discriminator 3)
  4266d4:	3100077f 	cmn	w27, #0x1
  4266d8:	54ffeac0 	b.eq	426430 <_PyEval_EvalFrameDefault+0x9520>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2613
  4266dc:	34ffe71b 	cbz	w27, 4263bc <_PyEval_EvalFrameDefault+0x94ac>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2622
  4266e0:	f94063e0 	ldr	x0, [sp, #192]
  4266e4:	17fff2fd 	b	4232d8 <_PyEval_EvalFrameDefault+0x63c8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5382
  4266e8:	f94002c0 	ldr	x0, [x22]
  4266ec:	d1000400 	sub	x0, x0, #0x1
  4266f0:	f90002c0 	str	x0, [x22]
  4266f4:	b50000a0 	cbnz	x0, 426708 <_PyEval_EvalFrameDefault+0x97f8>
  4266f8:	f94006c1 	ldr	x1, [x22, #8]
  4266fc:	aa1603e0 	mov	x0, x22
  426700:	f9401821 	ldr	x1, [x1, #48]
  426704:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5383 (discriminator 3)
  426708:	f85e8381 	ldur	x1, [x28, #-24]
  42670c:	aa1503e0 	mov	x0, x21
  426710:	aa1b03e2 	mov	x2, x27
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 3)
  426714:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5383 (discriminator 3)
  426718:	940537ce 	bl	574650 <format_kwargs_error>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5384 (discriminator 3)
  42671c:	f9400360 	ldr	x0, [x27]
  426720:	d1000400 	sub	x0, x0, #0x1
  426724:	f9000360 	str	x0, [x27]
  426728:	b40003c0 	cbz	x0, 4267a0 <_PyEval_EvalFrameDefault+0x9890>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  42672c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  426730:	f94043f6 	ldr	x22, [sp, #128]
  426734:	17ffda5b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426738:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  42673c:	f94043f6 	ldr	x22, [sp, #128]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426740:	91012297 	add	x23, x20, #0x48
  426744:	17ffda57 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426748:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  42674c:	f94037e0 	ldr	x0, [sp, #104]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4057
  426750:	4b1903e5 	neg	w5, w25
  426754:	8b25c673 	add	x19, x19, w5, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426758:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  42675c:	91019000 	add	x0, x0, #0x64
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426760:	f90002c1 	str	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4058
  426764:	b9400000 	ldr	w0, [x0]
  426768:	35fc7760 	cbnz	w0, 41f654 <_PyEval_EvalFrameDefault+0x2744>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4059 (discriminator 2)
  42676c:	79400260 	ldrh	w0, [x19]
  426770:	3943a3e2 	ldrb	w2, [sp, #232]
  426774:	53087c19 	lsr	w25, w0, #8
  426778:	910442e1 	add	x1, x23, #0x110
  42677c:	aa1303f8 	mov	x24, x19
  426780:	2a020000 	orr	w0, w0, w2
  426784:	92401c03 	and	x3, x0, #0xff
  426788:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  42678c:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426790:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5411
  426794:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426798:	91012297 	add	x23, x20, #0x48
  42679c:	17ffda41 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5384
  4267a0:	f9400761 	ldr	x1, [x27, #8]
  4267a4:	aa1b03e0 	mov	x0, x27
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5376
  4267a8:	f94043f6 	ldr	x22, [sp, #128]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5384
  4267ac:	f9401821 	ldr	x1, [x1, #48]
  4267b0:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4267b4:	f94032a0 	ldr	x0, [x21, #96]
  4267b8:	17ffda3a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4400
  4267bc:	f94032a0 	ldr	x0, [x21, #96]
  4267c0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4267c4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4400
  4267c8:	b5fb46e0 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4401
  4267cc:	f9400763 	ldr	x3, [x27, #8]
  4267d0:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  4267d4:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  4267d8:	aa1503e0 	mov	x0, x21
  4267dc:	f9462021 	ldr	x1, [x1, #3136]
  4267e0:	913fc042 	add	x2, x2, #0xff0
  4267e4:	f9400c63 	ldr	x3, [x3, #24]
  4267e8:	9405ba4a 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4267ec:	f94032a0 	ldr	x0, [x21, #96]
  4267f0:	17ffda2c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5657
  4267f4:	7100043f 	cmp	w1, #0x1
  4267f8:	54003689 	b.ls	426ec8 <_PyEval_EvalFrameDefault+0x9fb8>  // b.plast
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  4267fc:	3943a3e0 	ldrb	w0, [sp, #232]
  426800:	35000200 	cbnz	w0, 426840 <_PyEval_EvalFrameDefault+0x9930>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426804:	92401c40 	and	x0, x2, #0xff
  426808:	53087c41 	lsr	w1, w2, #8
  42680c:	2a0103f9 	mov	w25, w1
  426810:	38606a63 	ldrb	w3, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704
  426814:	910442e0 	add	x0, x23, #0x110
  426818:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  42681c:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426820:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426824:	aa1c03f6 	mov	x22, x28
  426828:	91012297 	add	x23, x20, #0x48
  42682c:	17ffda1d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426830:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426834:	aa1c03f6 	mov	x22, x28
  426838:	91012297 	add	x23, x20, #0x48
  42683c:	17ffda19 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426840:	91012299 	add	x25, x20, #0x48
trace_function_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1561
  426844:	f94026a0 	ldr	x0, [x21, #72]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426848:	cb190381 	sub	x1, x28, x25
  42684c:	9343fc21 	asr	x1, x1, #3
  426850:	b9004281 	str	w1, [x20, #64]
trace_function_entry():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1561
  426854:	b4000120 	cbz	x0, 426878 <_PyEval_EvalFrameDefault+0x9968>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1575
  426858:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  42685c:	f9402ea1 	ldr	x1, [x21, #88]
  426860:	52800004 	mov	w4, #0x0                   	// #0
  426864:	aa1403e3 	mov	x3, x20
  426868:	910c40a5 	add	x5, x5, #0x310
  42686c:	aa1503e2 	mov	x2, x21
  426870:	9405437c 	bl	577660 <call_trace_protected>
  426874:	35003360 	cbnz	w0, 426ee0 <_PyEval_EvalFrameDefault+0x9fd0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1583
  426878:	f94022a0 	ldr	x0, [x21, #64]
  42687c:	b4000120 	cbz	x0, 4268a0 <_PyEval_EvalFrameDefault+0x9990>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:1586
  426880:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426884:	f9402aa1 	ldr	x1, [x21, #80]
  426888:	52800004 	mov	w4, #0x0                   	// #0
  42688c:	aa1403e3 	mov	x3, x20
  426890:	910c40a5 	add	x5, x5, #0x310
  426894:	aa1503e2 	mov	x2, x21
  426898:	94054372 	bl	577660 <call_trace_protected>
  42689c:	35003320 	cbnz	w0, 426f00 <_PyEval_EvalFrameDefault+0x9ff0>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  4268a0:	79400300 	ldrh	w0, [x24]
  4268a4:	53087c01 	lsr	w1, w0, #8
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  4268a8:	b9804286 	ldrsw	x6, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  4268ac:	12800002 	mov	w2, #0xffffffff            	// #-1
  4268b0:	b9004282 	str	w2, [x20, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  4268b4:	92401c00 	and	x0, x0, #0xff
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  4268b8:	8b060f3c 	add	x28, x25, x6, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  4268bc:	2a0103f9 	mov	w25, w1
  4268c0:	38606a63 	ldrb	w3, [x19, x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704
  4268c4:	910442e0 	add	x0, x23, #0x110
  4268c8:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  4268cc:	d61f0020 	br	x1
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:90
  4268d0:	aa1603e0 	mov	x0, x22
  4268d4:	d2800004 	mov	x4, #0x0                   	// #0
  4268d8:	d2800003 	mov	x3, #0x0                   	// #0
  4268dc:	d2800002 	mov	x2, #0x0                   	// #0
  4268e0:	aa1a03e1 	mov	x1, x26
  4268e4:	940150ef 	bl	47aca0 <_PyObject_MakeTpCall>
  4268e8:	aa0003f6 	mov	x22, x0
  4268ec:	17ffeb55 	b	421640 <_PyEval_EvalFrameDefault+0x4730>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4374
  4268f0:	f94032a0 	ldr	x0, [x21, #96]
  4268f4:	aa1c03f6 	mov	x22, x28
  4268f8:	b4000840 	cbz	x0, 426a00 <_PyEval_EvalFrameDefault+0x9af0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  4268fc:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426900:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  426904:	d1000400 	sub	x0, x0, #0x1
  426908:	f9000340 	str	x0, [x26]
  42690c:	b40006e0 	cbz	x0, 4269e8 <_PyEval_EvalFrameDefault+0x9ad8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426910:	f94032a0 	ldr	x0, [x21, #96]
  426914:	17ffd9e3 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4364
  426918:	f94032a0 	ldr	x0, [x21, #96]
  42691c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426920:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4364
  426924:	b5fb3c00 	cbnz	x0, 41d0a4 <_PyEval_EvalFrameDefault+0x194>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4365
  426928:	f9400763 	ldr	x3, [x27, #8]
  42692c:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426930:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426934:	aa1503e0 	mov	x0, x21
  426938:	f9462021 	ldr	x1, [x1, #3136]
  42693c:	913ce042 	add	x2, x2, #0xf38
  426940:	f9400c63 	ldr	x3, [x3, #24]
  426944:	9405b9f3 	bl	595110 <_PyErr_Format>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426948:	f94032a0 	ldr	x0, [x21, #96]
  42694c:	17ffd9d5 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4343
  426950:	f94032a0 	ldr	x0, [x21, #96]
  426954:	b40001c0 	cbz	x0, 42698c <_PyEval_EvalFrameDefault+0x9a7c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4344
  426958:	d0001ba1 	adrp	x1, 79c000 <ImportError_members+0x60>
  42695c:	aa1503e0 	mov	x0, x21
  426960:	f9441021 	ldr	x1, [x1, #2080]
  426964:	9405b69f 	bl	5943e0 <_PyErr_ExceptionMatches>
  426968:	34000380 	cbz	w0, 4269d8 <_PyEval_EvalFrameDefault+0x9ac8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4347
  42696c:	f94026a0 	ldr	x0, [x21, #72]
  426970:	b40000a0 	cbz	x0, 426984 <_PyEval_EvalFrameDefault+0x9a74>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4348
  426974:	f9402ea1 	ldr	x1, [x21, #88]
  426978:	aa1403e3 	mov	x3, x20
  42697c:	aa1503e2 	mov	x2, x21
  426980:	94053828 	bl	574a20 <call_exc_trace>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4350
  426984:	aa1503e0 	mov	x0, x21
  426988:	9405b72e 	bl	594640 <_PyErr_Clear>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4354
  42698c:	f94002c0 	ldr	x0, [x22]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4353
  426990:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4354
  426994:	d1000400 	sub	x0, x0, #0x1
  426998:	f90002c0 	str	x0, [x22]
  42699c:	b50000a0 	cbnz	x0, 4269b0 <_PyEval_EvalFrameDefault+0x9aa0>
  4269a0:	f94006c1 	ldr	x1, [x22, #8]
  4269a4:	aa1603e0 	mov	x0, x22
  4269a8:	f9401821 	ldr	x1, [x1, #48]
  4269ac:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4355 (discriminator 3)
  4269b0:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4356 (discriminator 3)
  4269b4:	3943a3e2 	ldrb	w2, [sp, #232]
  4269b8:	78656a60 	ldrh	w0, [x19, x5]
  4269bc:	53087c19 	lsr	w25, w0, #8
  4269c0:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4355 (discriminator 3)
  4269c4:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4356 (discriminator 3)
  4269c8:	2a020000 	orr	w0, w0, w2
  4269cc:	92401c03 	and	x3, x0, #0xff
  4269d0:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  4269d4:	d61f0020 	br	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4269d8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  4269dc:	aa1c03f6 	mov	x22, x28
  4269e0:	91012297 	add	x23, x20, #0x48
  4269e4:	17ffd9af 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4381
  4269e8:	f9400741 	ldr	x1, [x26, #8]
  4269ec:	aa1a03e0 	mov	x0, x26
  4269f0:	f9401821 	ldr	x1, [x1, #48]
  4269f4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  4269f8:	f94032a0 	ldr	x0, [x21, #96]
  4269fc:	17ffd9a9 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4375
  426a00:	f9400763 	ldr	x3, [x27, #8]
  426a04:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426a08:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426a0c:	aa1503e0 	mov	x0, x21
  426a10:	f9462021 	ldr	x1, [x1, #3136]
  426a14:	913e2042 	add	x2, x2, #0xf88
  426a18:	f9400c63 	ldr	x3, [x3, #24]
  426a1c:	9405b9bd 	bl	595110 <_PyErr_Format>
  426a20:	17ffffb7 	b	4268fc <_PyEval_EvalFrameDefault+0x99ec>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4304
  426a24:	f9401280 	ldr	x0, [x20, #32]
  426a28:	b9403000 	ldr	w0, [x0, #48]
  426a2c:	7219041f 	tst	w0, #0x180
  426a30:	54fd6641 	b.ne	4216f8 <_PyEval_EvalFrameDefault+0x47e8>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4307
  426a34:	f9400340 	ldr	x0, [x26]
  426a38:	aa1c03f6 	mov	x22, x28
  426a3c:	d1000400 	sub	x0, x0, #0x1
  426a40:	f9000340 	str	x0, [x26]
  426a44:	b5000080 	cbnz	x0, 426a54 <_PyEval_EvalFrameDefault+0x9b44>
  426a48:	f9401821 	ldr	x1, [x1, #48]
  426a4c:	aa1a03e0 	mov	x0, x26
  426a50:	d63f0020 	blr	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a54:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426a58:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
  426a5c:	aa1503e0 	mov	x0, x21
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4308 (discriminator 3)
  426a60:	f81f839f 	stur	xzr, [x28, #-8]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a64:	913bc042 	add	x2, x2, #0xef0
  426a68:	f9462021 	ldr	x1, [x1, #3136]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136 (discriminator 3)
  426a6c:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4309 (discriminator 3)
  426a70:	9405bacc 	bl	5955a0 <_PyErr_SetString>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23 (discriminator 3)
  426a74:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4312 (discriminator 3)
  426a78:	17ffd98a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426a7c:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426a80:	aa1c03f6 	mov	x22, x28
  426a84:	91012297 	add	x23, x20, #0x48
  426a88:	17ffd986 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2524
  426a8c:	f9400742 	ldr	x2, [x26, #8]
  426a90:	f0001241 	adrp	x1, 671000 <_IO_stdin_used+0x1bb40>
  426a94:	f0001b60 	adrp	x0, 795000 <property_methods+0x68>
  426a98:	aa1c03f6 	mov	x22, x28
  426a9c:	f9462000 	ldr	x0, [x0, #3136]
  426aa0:	912de021 	add	x1, x1, #0xb78
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426aa4:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2524
  426aa8:	f9400c42 	ldr	x2, [x2, #24]
  426aac:	9405c295 	bl	597500 <_PyErr_FormatFromCause>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2530
  426ab0:	f9400340 	ldr	x0, [x26]
  426ab4:	d1000400 	sub	x0, x0, #0x1
  426ab8:	f9000340 	str	x0, [x26]
  426abc:	b40000e0 	cbz	x0, 426ad8 <_PyEval_EvalFrameDefault+0x9bc8>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ac0:	f94032a0 	ldr	x0, [x21, #96]
  426ac4:	17ffd977 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426ac8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426acc:	aa1c03f6 	mov	x22, x28
  426ad0:	91012297 	add	x23, x20, #0x48
  426ad4:	17ffd973 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2530
  426ad8:	f9400741 	ldr	x1, [x26, #8]
  426adc:	aa1a03e0 	mov	x0, x26
  426ae0:	f9401821 	ldr	x1, [x1, #48]
  426ae4:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ae8:	f94032a0 	ldr	x0, [x21, #96]
  426aec:	17ffd96d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyObject_VectorcallTstate():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_call.h:90
  426af0:	aa1603e0 	mov	x0, x22
  426af4:	d2800004 	mov	x4, #0x0                   	// #0
  426af8:	d2800003 	mov	x3, #0x0                   	// #0
  426afc:	d2800002 	mov	x2, #0x0                   	// #0
  426b00:	aa1a03e1 	mov	x1, x26
  426b04:	94015067 	bl	47aca0 <_PyObject_MakeTpCall>
  426b08:	aa0003f6 	mov	x22, x0
  426b0c:	17ffea4b 	b	421438 <_PyEval_EvalFrameDefault+0x4528>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4410
  426b10:	f94032a0 	ldr	x0, [x21, #96]
  426b14:	aa1c03f6 	mov	x22, x28
  426b18:	b40002c0 	cbz	x0, 426b70 <_PyEval_EvalFrameDefault+0x9c60>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b1c:	f9400340 	ldr	x0, [x26]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b20:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b24:	d1000400 	sub	x0, x0, #0x1
  426b28:	f9000340 	str	x0, [x26]
  426b2c:	b4000160 	cbz	x0, 426b58 <_PyEval_EvalFrameDefault+0x9c48>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b30:	f94032a0 	ldr	x0, [x21, #96]
  426b34:	17ffd95b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426b38:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b3c:	aa1c03f6 	mov	x22, x28
  426b40:	91012297 	add	x23, x20, #0x48
  426b44:	17ffd957 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b48:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:2359
  426b4c:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b50:	91012297 	add	x23, x20, #0x48
  426b54:	17ffd953 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4417
  426b58:	f9400741 	ldr	x1, [x26, #8]
  426b5c:	aa1a03e0 	mov	x0, x26
  426b60:	f9401821 	ldr	x1, [x1, #48]
  426b64:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b68:	f94032a0 	ldr	x0, [x21, #96]
  426b6c:	17ffd94d 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4411
  426b70:	f9400763 	ldr	x3, [x27, #8]
  426b74:	90001262 	adrp	x2, 672000 <_IO_stdin_used+0x1cb40>
  426b78:	f0001b61 	adrp	x1, 795000 <property_methods+0x68>
  426b7c:	aa1503e0 	mov	x0, x21
  426b80:	f9462021 	ldr	x1, [x1, #3136]
  426b84:	9100c042 	add	x2, x2, #0x30
  426b88:	f9400c63 	ldr	x3, [x3, #24]
  426b8c:	9405b961 	bl	595110 <_PyErr_Format>
  426b90:	17ffffe3 	b	426b1c <_PyEval_EvalFrameDefault+0x9c0c>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426b94:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426b98:	aa1c03f6 	mov	x22, x28
  426b9c:	91012297 	add	x23, x20, #0x48
  426ba0:	17ffd940 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ba4:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426ba8:	aa1c03f6 	mov	x22, x28
  426bac:	91012297 	add	x23, x20, #0x48
  426bb0:	17ffd93c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
Py_INCREF():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/object.h:502
  426bb4:	f0001be2 	adrp	x2, 7a5000 <PyModuleDef_Type+0x190>
  426bb8:	f9418843 	ldr	x3, [x2, #784]
  426bbc:	910c4040 	add	x0, x2, #0x310
  426bc0:	91000463 	add	x3, x3, #0x1
  426bc4:	f9018843 	str	x3, [x2, #784]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4469
  426bc8:	17ffeafa 	b	4217b0 <_PyEval_EvalFrameDefault+0x48a0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:3233
  426bcc:	90001300 	adrp	x0, 686000 <__func__.0+0x188>
  426bd0:	4e183c21 	mov	x1, v1.d[1]
  426bd4:	3dc00400 	ldr	q0, [x0, #16]
  426bd8:	4ee08421 	add	v1.2d, v1.2d, v0.2d
  426bdc:	4e183c3c 	mov	x28, v1.d[1]
  426be0:	17ffdd44 	b	41e0f0 <_PyEval_EvalFrameDefault+0x11e0>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426be4:	79400701 	ldrh	w1, [x24, #2]
  426be8:	3943a3e3 	ldrb	w3, [sp, #232]
  426bec:	53087c39 	lsr	w25, w1, #8
  426bf0:	910442e4 	add	x4, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426bf4:	f9400002 	ldr	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426bf8:	aa1603f8 	mov	x24, x22
  426bfc:	2a030021 	orr	w1, w1, w3
  426c00:	92401c23 	and	x3, x1, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426c04:	d1000442 	sub	x2, x2, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426c08:	f8637881 	ldr	x1, [x4, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426c0c:	f9000002 	str	x2, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4106
  426c10:	d61f0020 	br	x1
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426c14:	91012299 	add	x25, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5677
  426c18:	f9402eba 	ldr	x26, [x21, #88]
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:539
  426c1c:	f9405002 	ldr	x2, [x0, #160]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  426c20:	9102e003 	add	x3, x0, #0xb8
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426c24:	cb190381 	sub	x1, x28, x25
  426c28:	9343fc21 	asr	x1, x1, #3
  426c2c:	b9004281 	str	w1, [x20, #64]
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:539
  426c30:	aa0303e1 	mov	x1, x3
  426c34:	b4001dc2 	cbz	x2, 426fec <_PyEval_EvalFrameDefault+0xa0dc>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  426c38:	cb030363 	sub	x3, x27, x3
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6949
  426c3c:	cb010081 	sub	x1, x4, x1
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426c40:	79c06c00 	ldrsh	w0, [x0, #54]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5653
  426c44:	9341fc7c 	asr	x28, x3, #1
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6949
  426c48:	9341fc21 	asr	x1, x1, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6943
  426c4c:	6b05039f 	cmp	w28, w5
  426c50:	54001c4d 	b.le	426fd8 <_PyEval_EvalFrameDefault+0xa0c8>
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426c54:	7100081f 	cmp	w0, #0x2
  426c58:	54000420 	b.eq	426cdc <_PyEval_EvalFrameDefault+0x9dcc>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:556
  426c5c:	b87cd843 	ldr	w3, [x2, w28, sxtw #2]
  426c60:	b861d841 	ldr	w1, [x2, w1, sxtw #2]
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:167
  426c64:	f940169b 	ldr	x27, [x20, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:168
  426c68:	b4001d7b 	cbz	x27, 427014 <_PyEval_EvalFrameDefault+0xa104>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6954
  426c6c:	3100043f 	cmn	w1, #0x1
  426c70:	54000d00 	b.eq	426e10 <_PyEval_EvalFrameDefault+0x9f00>  // b.none
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6954 (discriminator 1)
  426c74:	3940b360 	ldrb	w0, [x27, #44]
  426c78:	350005c0 	cbnz	w0, 426d30 <_PyEval_EvalFrameDefault+0x9e20>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426c7c:	3940b760 	ldrb	w0, [x27, #45]
  426c80:	35000340 	cbnz	w0, 426ce8 <_PyEval_EvalFrameDefault+0x9dd8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957
  426c84:	f9401e80 	ldr	x0, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426c88:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426c8c:	12800001 	mov	w1, #0xffffffff            	// #-1
  426c90:	b9004281 	str	w1, [x20, #64]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6960
  426c94:	79400001 	ldrh	w1, [x0]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426c98:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426c9c:	92401c22 	and	x2, x1, #0xff
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5698
  426ca0:	aa0003f8 	mov	x24, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426ca4:	53087c21 	lsr	w1, w1, #8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704
  426ca8:	910442e0 	add	x0, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426cac:	38626a63 	ldrb	w3, [x19, x2]
  426cb0:	2a0103f9 	mov	w25, w1
  426cb4:	aa1603fc 	mov	x28, x22
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5704
  426cb8:	f8637801 	ldr	x1, [x0, x3, lsl #3]
  426cbc:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4040
  426cc0:	54000061 	b.ne	426ccc <_PyEval_EvalFrameDefault+0x9dbc>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4041
  426cc4:	8b39c678 	add	x24, x19, w25, sxtw #1
  426cc8:	17fffd6f 	b	426284 <_PyEval_EvalFrameDefault+0x9374>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ccc:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4027
  426cd0:	aa1c03f6 	mov	x22, x28
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426cd4:	91012297 	add	x23, x20, #0x48
  426cd8:	17ffd8f2 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  426cdc:	78fcd843 	ldrsh	w3, [x2, w28, sxtw #1]
  426ce0:	78e1d841 	ldrsh	w1, [x2, w1, sxtw #1]
  426ce4:	17ffffe0 	b	426c64 <_PyEval_EvalFrameDefault+0x9d54>
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888
  426ce8:	b9402ea0 	ldr	w0, [x21, #44]
  426cec:	35000500 	cbnz	w0, 426d8c <_PyEval_EvalFrameDefault+0x9e7c>
  426cf0:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426cf4:	aa1a03e1 	mov	x1, x26
  426cf8:	aa1603e0 	mov	x0, x22
  426cfc:	910c40a5 	add	x5, x5, #0x310
  426d00:	528000e4 	mov	w4, #0x7                   	// #7
  426d04:	aa1403e3 	mov	x3, x20
  426d08:	aa1503e2 	mov	x2, x21
  426d0c:	940536fd 	bl	574900 <call_trace.part.0>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d10:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426d14:	12800001 	mov	w1, #0xffffffff            	// #-1
  426d18:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d1c:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5689
  426d20:	350002e0 	cbnz	w0, 426d7c <_PyEval_EvalFrameDefault+0x9e6c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5698
  426d24:	f9401e80 	ldr	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426d28:	79400001 	ldrh	w1, [x0]
  426d2c:	17ffffdc 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956
  426d30:	6b03003f 	cmp	w1, w3
  426d34:	54000500 	b.eq	426dd4 <_PyEval_EvalFrameDefault+0x9ec4>  // b.none
call_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6888
  426d38:	b9402ea0 	ldr	w0, [x21, #44]
  426d3c:	35000380 	cbnz	w0, 426dac <_PyEval_EvalFrameDefault+0x9e9c>
  426d40:	f0001be5 	adrp	x5, 7a5000 <PyModuleDef_Type+0x190>
  426d44:	aa1a03e1 	mov	x1, x26
  426d48:	52800044 	mov	w4, #0x2                   	// #2
  426d4c:	aa1403e3 	mov	x3, x20
  426d50:	910c40a5 	add	x5, x5, #0x310
  426d54:	aa1503e2 	mov	x2, x21
  426d58:	aa1603e0 	mov	x0, x22
  426d5c:	940536e9 	bl	574900 <call_trace.part.0>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426d60:	3940b761 	ldrb	w1, [x27, #45]
  426d64:	34fffd61 	cbz	w1, 426d10 <_PyEval_EvalFrameDefault+0x9e00>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966 (discriminator 1)
  426d68:	34fffc00 	cbz	w0, 426ce8 <_PyEval_EvalFrameDefault+0x9dd8>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d6c:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426d70:	12800000 	mov	w0, #0xffffffff            	// #-1
  426d74:	b9004280 	str	w0, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d78:	8b160f36 	add	x22, x25, x22, lsl #3
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426d7c:	f94032a0 	ldr	x0, [x21, #96]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5693
  426d80:	91000b13 	add	x19, x24, #0x2
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426d84:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5694
  426d88:	17ffd8c6 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426d8c:	f9401e84 	ldr	x4, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426d90:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426d94:	12800002 	mov	w2, #0xffffffff            	// #-1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5702
  426d98:	79400081 	ldrh	w1, [x4]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5698
  426d9c:	aa0403e0 	mov	x0, x4
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426da0:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426da4:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5689
  426da8:	17ffffbd 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957
  426dac:	f9401e80 	ldr	x0, [x20, #56]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426db0:	3940b762 	ldrb	w2, [x27, #45]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426db4:	b9404296 	ldr	w22, [x20, #64]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6960
  426db8:	79400001 	ldrh	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957
  426dbc:	aa0003e4 	mov	x4, x0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426dc0:	35fffe82 	cbnz	w2, 426d90 <_PyEval_EvalFrameDefault+0x9e80>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426dc4:	12800002 	mov	w2, #0xffffffff            	// #-1
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426dc8:	8b36cf36 	add	x22, x25, w22, sxtw #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426dcc:	b9004282 	str	w2, [x20, #64]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5689
  426dd0:	17ffffb3 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957 (discriminator 2)
  426dd4:	f9401281 	ldr	x1, [x20, #32]
  426dd8:	f9401e80 	ldr	x0, [x20, #56]
  426ddc:	9102e021 	add	x1, x1, #0xb8
  426de0:	cb010001 	sub	x1, x0, x1
  426de4:	9341fc21 	asr	x1, x1, #1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6956 (discriminator 2)
  426de8:	6b01039f 	cmp	w28, w1
  426dec:	5400126c 	b.gt	427038 <_PyEval_EvalFrameDefault+0xa128>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426df0:	3940b761 	ldrb	w1, [x27, #45]
  426df4:	35fff7a1 	cbnz	w1, 426ce8 <_PyEval_EvalFrameDefault+0x9dd8>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426df8:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426dfc:	12800002 	mov	w2, #0xffffffff            	// #-1
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6960
  426e00:	79400001 	ldrh	w1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426e04:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e08:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5689
  426e0c:	17ffffa4 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  426e10:	3940b760 	ldrb	w0, [x27, #45]
  426e14:	35fff6a0 	cbnz	w0, 426ce8 <_PyEval_EvalFrameDefault+0x9dd8>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957
  426e18:	f9401e80 	ldr	x0, [x20, #56]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e1c:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  426e20:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426e24:	8b160f36 	add	x22, x25, x22, lsl #3
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6960
  426e28:	79400001 	ldrh	w1, [x0]
  426e2c:	17ffff9c 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4176
  426e30:	937f7f25 	sbfiz	x5, x25, #1, #32
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4177
  426e34:	3943a3e2 	ldrb	w2, [sp, #232]
  426e38:	78656a60 	ldrh	w0, [x19, x5]
  426e3c:	53087c19 	lsr	w25, w0, #8
  426e40:	910442e1 	add	x1, x23, #0x110
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4176
  426e44:	8b050278 	add	x24, x19, x5
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4177
  426e48:	2a020000 	orr	w0, w0, w2
  426e4c:	92401c03 	and	x3, x0, #0xff
  426e50:	f8637821 	ldr	x1, [x1, x3, lsl #3]
  426e54:	d61f0020 	br	x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e58:	79400700 	ldrh	w0, [x24, #2]
  426e5c:	3943a3e3 	ldrb	w3, [sp, #232]
  426e60:	53087c19 	lsr	w25, w0, #8
  426e64:	910442e2 	add	x2, x23, #0x110
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e68:	f94002c1 	ldr	x1, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4171
  426e6c:	d100239c 	sub	x28, x28, #0x8
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4167
  426e70:	aa1303f8 	mov	x24, x19
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e74:	2a030000 	orr	w0, w0, w3
  426e78:	92401c03 	and	x3, x0, #0xff
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e7c:	d1000420 	sub	x0, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e80:	f8637841 	ldr	x1, [x2, x3, lsl #3]
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e84:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4173
  426e88:	d61f0020 	br	x1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e8c:	d1000421 	sub	x1, x1, #0x1
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4135
  426e90:	8b39c718 	add	x24, x24, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426e94:	f9000001 	str	x1, [x0]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4135
  426e98:	17ffe4af 	b	420154 <_PyEval_EvalFrameDefault+0x3244>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426e9c:	f9400aa1 	ldr	x1, [x21, #16]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  426ea0:	b94026a2 	ldr	w2, [x21, #36]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426ea4:	b9406021 	ldr	w1, [x1, #96]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:822
  426ea8:	4b000048 	sub	w8, w2, w0
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:823
  426eac:	6b01011f 	cmp	w8, w1
  426eb0:	5400062b 	b.lt	426f74 <_PyEval_EvalFrameDefault+0xa064>  // b.tstop
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:836
  426eb4:	b9402aa1 	ldr	w1, [x21, #40]
  426eb8:	34000341 	cbz	w1, 426f20 <_PyEval_EvalFrameDefault+0xa010>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:837
  426ebc:	3100c81f 	cmn	w0, #0x32
  426ec0:	54fc8dea 	b.ge	42007c <_PyEval_EvalFrameDefault+0x316c>  // b.tcont
  426ec4:	17ffd9a1 	b	41d548 <_PyEval_EvalFrameDefault+0x638>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5658
  426ec8:	f94037e0 	ldr	x0, [sp, #104]
  426ecc:	91019000 	add	x0, x0, #0x64
  426ed0:	b9400000 	ldr	w0, [x0]
  426ed4:	34ffc940 	cbz	w0, 4267fc <_PyEval_EvalFrameDefault+0x98ec>
  426ed8:	aa1803f3 	mov	x19, x24
  426edc:	17ffe1de 	b	41f654 <_PyEval_EvalFrameDefault+0x2744>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426ee0:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426ee4:	12800001 	mov	w1, #0xffffffff            	// #-1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426ee8:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426eec:	aa1803f3 	mov	x19, x24
  426ef0:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426ef4:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426ef8:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426efc:	17ffd869 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426f00:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426f04:	12800001 	mov	w1, #0xffffffff            	// #-1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426f08:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426f0c:	aa1803f3 	mov	x19, x24
  426f10:	aa1903f7 	mov	x23, x25
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426f14:	b9004281 	str	w1, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  426f18:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5661
  426f1c:	17ffd861 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:843
  426f20:	7100001f 	cmp	w0, #0x0
  426f24:	54fc8acc 	b.gt	42007c <_PyEval_EvalFrameDefault+0x316c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  426f28:	f0001b80 	adrp	x0, 799000 <_PyExc_TabError+0x120>
  426f2c:	f0001183 	adrp	x3, 659000 <_IO_stdin_used+0x3b40>
  426f30:	f0001242 	adrp	x2, 671000 <_IO_stdin_used+0x1bb40>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:844
  426f34:	b9002aa4 	str	w4, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:845
  426f38:	f9463001 	ldr	x1, [x0, #3168]
  426f3c:	91262042 	add	x2, x2, #0x988
  426f40:	9119c063 	add	x3, x3, #0x670
  426f44:	aa1503e0 	mov	x0, x21
  426f48:	9405b872 	bl	595110 <_PyErr_Format>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  426f4c:	b94022a2 	ldr	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f50:	b9402aa1 	ldr	w1, [x21, #40]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426f54:	aa1c03f6 	mov	x22, x28
  426f58:	91012297 	add	x23, x20, #0x48
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426f5c:	f94032a0 	ldr	x0, [x21, #96]
_Py_CheckRecursiveCall():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f60:	51000421 	sub	w1, w1, #0x1
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:849
  426f64:	11000442 	add	w2, w2, #0x1
  426f68:	b90022a2 	str	w2, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:848
  426f6c:	b9002aa1 	str	w1, [x21, #40]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:850
  426f70:	17ffd84c 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:825
  426f74:	0b010000 	add	w0, w0, w1
  426f78:	4b020000 	sub	w0, w0, w2
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:824
  426f7c:	290406a0 	stp	w0, w1, [x21, #32]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:827
  426f80:	17ffe43f 	b	42007c <_PyEval_EvalFrameDefault+0x316c>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f84:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4081
  426f88:	8b39c678 	add	x24, x19, w25, sxtw #1
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f8c:	d1000400 	sub	x0, x0, #0x1
  426f90:	f90002c0 	str	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4081
  426f94:	17ffe834 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426f98:	f94002c0 	ldr	x0, [x22]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:4074
  426f9c:	aa1303f8 	mov	x24, x19
_Py_DECREF_NO_DEALLOC():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_object.h:57
  426fa0:	d1000400 	sub	x0, x0, #0x1
  426fa4:	f90002c0 	str	x0, [x22]
  426fa8:	17ffe82f 	b	421064 <_PyEval_EvalFrameDefault+0x4154>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426fac:	f94032a0 	ldr	x0, [x21, #96]
_PyFrame_SetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:136
  426fb0:	91012297 	add	x23, x20, #0x48
  426fb4:	17ffd83b 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  426fb8:	91012297 	add	x23, x20, #0x48
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5535
  426fbc:	b4000618 	cbz	x24, 42707c <_PyEval_EvalFrameDefault+0xa16c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5535 (discriminator 1)
  426fc0:	f9400300 	ldr	x0, [x24]
  426fc4:	d1000400 	sub	x0, x0, #0x1
  426fc8:	f9000300 	str	x0, [x24]
  426fcc:	b40004c0 	cbz	x0, 427064 <_PyEval_EvalFrameDefault+0xa154>
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  426fd0:	f94032a0 	ldr	x0, [x21, #96]
  426fd4:	17ffd833 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6944
  426fd8:	12800003 	mov	w3, #0xffffffff            	// #-1
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:551
  426fdc:	7100081f 	cmp	w0, #0x2
  426fe0:	54ffe401 	b.ne	426c60 <_PyEval_EvalFrameDefault+0x9d50>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  426fe4:	78e1d841 	ldrsh	w1, [x2, w1, sxtw #1]
  426fe8:	17ffff1f 	b	426c64 <_PyEval_EvalFrameDefault+0x9d54>
_PyCode_InitLineArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:542
  426fec:	f90043e3 	str	x3, [sp, #128]
  426ff0:	94016e78 	bl	4829d0 <_PyCode_CreateLineArray>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6939
  426ff4:	35ffebc0 	cbnz	w0, 426d6c <_PyEval_EvalFrameDefault+0x9e5c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6943
  426ff8:	f9401280 	ldr	x0, [x20, #32]
  426ffc:	f9401e84 	ldr	x4, [x20, #56]
  427000:	f94043e3 	ldr	x3, [sp, #128]
_PyCode_LineNumberFromArray():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_code.h:552
  427004:	f9405002 	ldr	x2, [x0, #160]
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6943
  427008:	b940a805 	ldr	w5, [x0, #168]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6949
  42700c:	9102e001 	add	x1, x0, #0xb8
  427010:	17ffff0a 	b	426c38 <_PyEval_EvalFrameDefault+0x9d28>
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:171
  427014:	aa1403e0 	mov	x0, x20
  427018:	b90083e1 	str	w1, [sp, #128]
  42701c:	b900bbe3 	str	w3, [sp, #184]
  427020:	9405c664 	bl	5989b0 <_PyFrame_MakeAndSetFrameObject>
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6951
  427024:	b94083e1 	ldr	w1, [sp, #128]
  427028:	b940bbe3 	ldr	w3, [sp, #184]
_PyFrame_GetFrameObject():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:171
  42702c:	aa0003fb 	mov	x27, x0
maybe_call_line_trace():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6951
  427030:	b5ffe1e0 	cbnz	x0, 426c6c <_PyEval_EvalFrameDefault+0x9d5c>
  427034:	17ffff4e 	b	426d6c <_PyEval_EvalFrameDefault+0x9e5c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6960
  427038:	79400001 	ldrh	w1, [x0]
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6957
  42703c:	12001c22 	and	w2, w1, #0xff
  427040:	7101ec5f 	cmp	w2, #0x7b
  427044:	54ffe7a1 	b.ne	426d38 <_PyEval_EvalFrameDefault+0x9e28>  // b.any
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:6966
  427048:	3940b762 	ldrb	w2, [x27, #45]
  42704c:	35ffe4e2 	cbnz	w2, 426ce8 <_PyEval_EvalFrameDefault+0x9dd8>
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  427050:	b9804296 	ldrsw	x22, [x20, #64]
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5682
  427054:	12800002 	mov	w2, #0xffffffff            	// #-1
  427058:	b9004282 	str	w2, [x20, #64]
_PyFrame_GetStackPointer():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_frame.h:130
  42705c:	8b160f36 	add	x22, x25, x22, lsl #3
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5689
  427060:	17ffff0f 	b	426c9c <_PyEval_EvalFrameDefault+0x9d8c>
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5535
  427064:	f9400702 	ldr	x2, [x24, #8]
  427068:	aa1803e0 	mov	x0, x24
  42706c:	f9401841 	ldr	x1, [x2, #48]
  427070:	d63f0020 	blr	x1
_PyErr_Occurred():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Include/internal/pycore_pyerrors.h:23
  427074:	f94032a0 	ldr	x0, [x21, #96]
  427078:	17ffd80a 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
  42707c:	f94032a0 	ldr	x0, [x21, #96]
  427080:	17ffd808 	b	41d0a0 <_PyEval_EvalFrameDefault+0x190>
_PyEval_EvalFrameDefault():
/data/gdn-cpython-study/aarch64-exact-call.E95zqr/src/Python/ceval.c:5640
  427084:	f9001e98 	str	x24, [x20, #56]

Disassembly of section .fini:
