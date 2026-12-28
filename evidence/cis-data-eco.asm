
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385038 <r_lld_con_tx_prog_new_packet_hack>:
40385038:	3fce07b7          	lui	a5,0x3fce0
4038503c:	00251713          	slli	a4,a0,0x2
40385040:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385044:	7159                	addi	sp,sp,-112
40385046:	97ba                	add	a5,a5,a4
40385048:	c8da                	sw	s6,80(sp)
4038504a:	0007ab03          	lw	s6,0(a5)
4038504e:	d0ca                	sw	s2,96(sp)
40385050:	cece                	sw	s3,92(sp)
40385052:	084b5783          	lhu	a5,132(s6)
40385056:	ccd2                	sw	s4,88(sp)
40385058:	c0ea                	sw	s10,64(sp)
4038505a:	d686                	sw	ra,108(sp)
4038505c:	d4a2                	sw	s0,104(sp)
4038505e:	d2a6                	sw	s1,100(sp)
40385060:	cad6                	sw	s5,84(sp)
40385062:	c6de                	sw	s7,76(sp)
40385064:	c4e2                	sw	s8,72(sp)
40385066:	c2e6                	sw	s9,68(sp)
40385068:	de6e                	sw	s11,60(sp)
4038506a:	c62a                	sw	a0,12(sp)
4038506c:	ce3a                	sw	a4,28(sp)
4038506e:	8bc1                	andi	a5,a5,16
40385070:	024b2d03          	lw	s10,36(s6)
40385074:	030b2903          	lw	s2,48(s6)
40385078:	8a2e                	mv	s4,a1
4038507a:	4981                	li	s3,0
4038507c:	cb99                	beqz	a5,40385092 <r_lld_con_tx_prog_new_packet_hack+0x5a>
4038507e:	00090a63          	beqz	s2,40385092 <r_lld_con_tx_prog_new_packet_hack+0x5a>
40385082:	082b5783          	lhu	a5,130(s6)
40385086:	4985                	li	s3,1
40385088:	e789                	bnez	a5,40385092 <r_lld_con_tx_prog_new_packet_hack+0x5a>
4038508a:	00092983          	lw	s3,0(s2)
4038508e:	013039b3          	snez	s3,s3
40385092:	4732                	lw	a4,12(sp)
40385094:	47a5                	li	a5,9
40385096:	092b4a83          	lbu	s5,146(s6)
4038509a:	02f707b3          	mul	a5,a4,a5
4038509e:	c84e                	sw	s3,16(sp)
403850a0:	3fce0437          	lui	s0,0x3fce0
403850a4:	3fce0db7          	lui	s11,0x3fce0
403850a8:	d03e                	sw	a5,32(sp)
403850aa:	77f5                	lui	a5,0xffffd
403850ac:	17fd                	addi	a5,a5,-1 # ffffcfff <SYSTEM+0x9ff3cfff>
403850ae:	d23e                	sw	a5,36(sp)
403850b0:	3fce07b7          	lui	a5,0x3fce0
403850b4:	96c78793          	addi	a5,a5,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
403850b8:	d43e                	sw	a5,40(sp)
403850ba:	4785                	li	a5,1
403850bc:	0357f163          	bgeu	a5,s5,403850de <r_lld_con_tx_prog_new_packet_hack+0xa6>
403850c0:	50b6                	lw	ra,108(sp)
403850c2:	5426                	lw	s0,104(sp)
403850c4:	5496                	lw	s1,100(sp)
403850c6:	5906                	lw	s2,96(sp)
403850c8:	49f6                	lw	s3,92(sp)
403850ca:	4a66                	lw	s4,88(sp)
403850cc:	4ad6                	lw	s5,84(sp)
403850ce:	4b46                	lw	s6,80(sp)
403850d0:	4bb6                	lw	s7,76(sp)
403850d2:	4c26                	lw	s8,72(sp)
403850d4:	4c96                	lw	s9,68(sp)
403850d6:	4d06                	lw	s10,64(sp)
403850d8:	5df2                	lw	s11,60(sp)
403850da:	6165                	addi	sp,sp,112
403850dc:	8082                	ret
403850de:	1c0d0a63          	beqz	s10,403852b2 <r_lld_con_tx_prog_new_packet_hack+0x27a>
403850e2:	4709                	li	a4,2
403850e4:	00ea1b63          	bne	s4,a4,403850fa <r_lld_con_tx_prog_new_packet_hack+0xc2>
403850e8:	4742                	lw	a4,16(sp)
403850ea:	cb01                	beqz	a4,403850fa <r_lld_con_tx_prog_new_packet_hack+0xc2>
403850ec:	00fa8763          	beq	s5,a5,403850fa <r_lld_con_tx_prog_new_packet_hack+0xc2>
403850f0:	57a2                	lw	a5,40(sp)
403850f2:	0427c783          	lbu	a5,66(a5)
403850f6:	1c079163          	bnez	a5,403852b8 <r_lld_con_tx_prog_new_packet_hack+0x280>
403850fa:	006d4783          	lbu	a5,6(s10)
403850fe:	004d5483          	lhu	s1,4(s10)
40385102:	498d                	li	s3,3
40385104:	020b2223          	sw	zero,36(s6)
40385108:	4d01                	li	s10,0
4038510a:	08eb4683          	lbu	a3,142(s6)
4038510e:	4625                	li	a2,9
40385110:	02c686b3          	mul	a3,a3,a2
40385114:	084b5603          	lhu	a2,132(s6)
40385118:	01067593          	andi	a1,a2,16
4038511c:	0ff6f713          	zext.b	a4,a3
40385120:	ca3a                	sw	a4,20(sp)
40385122:	091b4703          	lbu	a4,145(s6)
40385126:	cc3a                	sw	a4,24(sp)
40385128:	46e2                	lw	a3,24(sp)
4038512a:	4752                	lw	a4,20(sp)
4038512c:	00d70c33          	add	s8,a4,a3
40385130:	0ffc7c13          	zext.b	s8,s8
40385134:	4681                	li	a3,0
40385136:	c999                	beqz	a1,4038514c <r_lld_con_tx_prog_new_packet_hack+0x114>
40385138:	00090a63          	beqz	s2,4038514c <r_lld_con_tx_prog_new_packet_hack+0x114>
4038513c:	082b5583          	lhu	a1,130(s6)
40385140:	4685                	li	a3,1
40385142:	e589                	bnez	a1,4038514c <r_lld_con_tx_prog_new_packet_hack+0x114>
40385144:	00092683          	lw	a3,0(s2)
40385148:	00d036b3          	snez	a3,a3
4038514c:	c836                	sw	a3,16(sp)
4038514e:	04067593          	andi	a1,a2,64
40385152:	c581                	beqz	a1,4038515a <r_lld_con_tx_prog_new_packet_hack+0x122>
40385154:	0791                	addi	a5,a5,4
40385156:	07c2                	slli	a5,a5,0x10
40385158:	83c1                	srli	a5,a5,0x10
4038515a:	6589                	lui	a1,0x2
4038515c:	8df1                	and	a1,a1,a2
4038515e:	1c059263          	bnez	a1,40385322 <r_lld_con_tx_prog_new_packet_hack+0x2ea>
40385162:	e299                	bnez	a3,40385168 <r_lld_con_tx_prog_new_packet_hack+0x130>
40385164:	00167693          	andi	a3,a2,1
40385168:	0ff7f793          	zext.b	a5,a5
4038516c:	07a2                	slli	a5,a5,0x8
4038516e:	0692                	slli	a3,a3,0x4
40385170:	0137e7b3          	or	a5,a5,s3
40385174:	8fd5                	or	a5,a5,a3
40385176:	f8042683          	lw	a3,-128(s0) # 3fcdff80 <r_plf_funcs_p>
4038517a:	6c85                	lui	s9,0x1
4038517c:	07c2                	slli	a5,a5,0x10
4038517e:	0bc6a683          	lw	a3,188(a3)
40385182:	87c1                	srai	a5,a5,0x10
40385184:	400c8513          	addi	a0,s9,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40385188:	d63e                	sw	a5,44(sp)
4038518a:	9682                	jalr	a3
4038518c:	47b9                	li	a5,14
4038518e:	02fc0bb3          	mul	s7,s8,a5
40385192:	57b2                	lw	a5,44(sp)
40385194:	07c2                	slli	a5,a5,0x10
40385196:	83c1                	srli	a5,a5,0x10
40385198:	002b8693          	addi	a3,s7,2
4038519c:	96aa                	add	a3,a3,a0
4038519e:	00f69023          	sh	a5,0(a3)
403851a2:	f8042783          	lw	a5,-128(s0)
403851a6:	400c8513          	addi	a0,s9,1024
403851aa:	0bc7a783          	lw	a5,188(a5)
403851ae:	9782                	jalr	a5
403851b0:	004b8793          	addi	a5,s7,4
403851b4:	97aa                	add	a5,a5,a0
403851b6:	00979023          	sh	s1,0(a5)
403851ba:	084b5783          	lhu	a5,132(s6)
403851be:	6689                	lui	a3,0x2
403851c0:	8ff5                	and	a5,a5,a3
403851c2:	eba5                	bnez	a5,40385232 <r_lld_con_tx_prog_new_packet_hack+0x1fa>
403851c4:	f8042783          	lw	a5,-128(s0)
403851c8:	400c8513          	addi	a0,s9,1024
403851cc:	0bc7a783          	lw	a5,188(a5)
403851d0:	9782                	jalr	a5
403851d2:	46e2                	lw	a3,24(sp)
403851d4:	4739                	li	a4,14
403851d6:	00168793          	addi	a5,a3,1 # 2001 <CSR_UINTSTATUS+0x1350>
403851da:	46d2                	lw	a3,20(sp)
403851dc:	8b85                	andi	a5,a5,1
403851de:	97b6                	add	a5,a5,a3
403851e0:	0ff7f793          	zext.b	a5,a5
403851e4:	02e787b3          	mul	a5,a5,a4
403851e8:	953e                	add	a0,a0,a5
403851ea:	00055683          	lhu	a3,0(a0)
403851ee:	ca3e                	sw	a5,20(sp)
403851f0:	82bd                	srli	a3,a3,0xf
403851f2:	e2a1                	bnez	a3,40385232 <r_lld_con_tx_prog_new_packet_hack+0x1fa>
403851f4:	f8042683          	lw	a3,-128(s0)
403851f8:	400c8513          	addi	a0,s9,1024
403851fc:	0bc6a683          	lw	a3,188(a3)
40385200:	9682                	jalr	a3
40385202:	47d2                	lw	a5,20(sp)
40385204:	f8042603          	lw	a2,-128(s0)
40385208:	0789                	addi	a5,a5,2
4038520a:	953e                	add	a0,a0,a5
4038520c:	00055683          	lhu	a3,0(a0)
40385210:	0bc62603          	lw	a2,188(a2)
40385214:	400c8513          	addi	a0,s9,1024
40385218:	06c2                	slli	a3,a3,0x10
4038521a:	82c1                	srli	a3,a3,0x10
4038521c:	cc3e                	sw	a5,24(sp)
4038521e:	ca36                	sw	a3,20(sp)
40385220:	9602                	jalr	a2
40385222:	46d2                	lw	a3,20(sp)
40385224:	47e2                	lw	a5,24(sp)
40385226:	9abd                	andi	a3,a3,-17
40385228:	953e                	add	a0,a0,a5
4038522a:	0106e693          	ori	a3,a3,16
4038522e:	00d51023          	sh	a3,0(a0)
40385232:	478d                	li	a5,3
40385234:	02f99163          	bne	s3,a5,40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385238:	f8cda783          	lw	a5,-116(s11) # 3fcdff8c <r_ip_funcs_p>
4038523c:	6685                	lui	a3,0x1
4038523e:	97b6                	add	a5,a5,a3
40385240:	91c7a783          	lw	a5,-1764(a5)
40385244:	9782                	jalr	a5
40385246:	4789                	li	a5,2
40385248:	0cfa0f63          	beq	s4,a5,40385326 <r_lld_con_tx_prog_new_packet_hack+0x2ee>
4038524c:	0f47fd63          	bgeu	a5,s4,40385346 <r_lld_con_tx_prog_new_packet_hack+0x30e>
40385250:	47e1                	li	a5,24
40385252:	18fa0b63          	beq	s4,a5,403853e8 <r_lld_con_tx_prog_new_packet_hack+0x3b0>
40385256:	f8042783          	lw	a5,-128(s0)
4038525a:	6c05                	lui	s8,0x1
4038525c:	400c0513          	addi	a0,s8,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40385260:	0bc7a783          	lw	a5,188(a5)
40385264:	0a85                	addi	s5,s5,1
40385266:	0ffafa93          	zext.b	s5,s5
4038526a:	9782                	jalr	a5
4038526c:	955e                	add	a0,a0,s7
4038526e:	f8042783          	lw	a5,-128(s0)
40385272:	00055483          	lhu	s1,0(a0)
40385276:	400c0513          	addi	a0,s8,1024
4038527a:	0bc7a783          	lw	a5,188(a5)
4038527e:	04c2                	slli	s1,s1,0x10
40385280:	80c1                	srli	s1,s1,0x10
40385282:	9782                	jalr	a5
40385284:	04c6                	slli	s1,s1,0x11
40385286:	9baa                	add	s7,s7,a0
40385288:	80c5                	srli	s1,s1,0x11
4038528a:	009b9023          	sh	s1,0(s7)
4038528e:	091b4783          	lbu	a5,145(s6)
40385292:	855a                	mv	a0,s6
40385294:	0785                	addi	a5,a5,1
40385296:	8b85                	andi	a5,a5,1
40385298:	08fb08a3          	sb	a5,145(s6)
4038529c:	f8cda783          	lw	a5,-116(s11)
403852a0:	78c7a783          	lw	a5,1932(a5)
403852a4:	9782                	jalr	a5
403852a6:	092b4783          	lbu	a5,146(s6)
403852aa:	0785                	addi	a5,a5,1
403852ac:	08fb0923          	sb	a5,146(s6)
403852b0:	b529                	j	403850ba <r_lld_con_tx_prog_new_packet_hack+0x82>
403852b2:	47c2                	lw	a5,16(sp)
403852b4:	e00786e3          	beqz	a5,403850c0 <r_lld_con_tx_prog_new_packet_hack+0x88>
403852b8:	082b5783          	lhu	a5,130(s6)
403852bc:	ef89                	bnez	a5,403852d6 <r_lld_con_tx_prog_new_packet_hack+0x29e>
403852be:	00092783          	lw	a5,0(s2)
403852c2:	cb91                	beqz	a5,403852d6 <r_lld_con_tx_prog_new_packet_hack+0x29e>
403852c4:	0067d703          	lhu	a4,6(a5)
403852c8:	02fb2823          	sw	a5,48(s6)
403852cc:	893e                	mv	s2,a5
403852ce:	3ff77713          	andi	a4,a4,1023
403852d2:	08eb1123          	sh	a4,130(s6)
403852d6:	00695683          	lhu	a3,6(s2)
403852da:	082b5603          	lhu	a2,130(s6)
403852de:	00495483          	lhu	s1,4(s2)
403852e2:	3ff6f793          	andi	a5,a3,1023
403852e6:	4585                	li	a1,1
403852e8:	8c91                	sub	s1,s1,a2
403852ea:	94be                	add	s1,s1,a5
403852ec:	40c6d793          	srai	a5,a3,0xc
403852f0:	04c2                	slli	s1,s1,0x10
403852f2:	8b8d                	andi	a5,a5,3
403852f4:	80c1                	srli	s1,s1,0x10
403852f6:	4989                	li	s3,2
403852f8:	00b79363          	bne	a5,a1,403852fe <r_lld_con_tx_prog_new_packet_hack+0x2c6>
403852fc:	4985                	li	s3,1
403852fe:	08cb4583          	lbu	a1,140(s6)
40385302:	00b67363          	bgeu	a2,a1,40385308 <r_lld_con_tx_prog_new_packet_hack+0x2d0>
40385306:	85b2                	mv	a1,a2
40385308:	5712                	lw	a4,36(sp)
4038530a:	6505                	lui	a0,0x1
4038530c:	01059793          	slli	a5,a1,0x10
40385310:	8ef9                	and	a3,a3,a4
40385312:	8ec9                	or	a3,a3,a0
40385314:	00d91323          	sh	a3,6(s2)
40385318:	8e0d                	sub	a2,a2,a1
4038531a:	83c1                	srli	a5,a5,0x10
4038531c:	08cb1123          	sh	a2,130(s6)
40385320:	b3ed                	j	4038510a <r_lld_con_tx_prog_new_packet_hack+0xd2>
40385322:	4681                	li	a3,0
40385324:	b591                	j	40385168 <r_lld_con_tx_prog_new_packet_hack+0x130>
40385326:	47f2                	lw	a5,28(sp)
40385328:	4705                	li	a4,1
4038532a:	5682                	lw	a3,32(sp)
4038532c:	953e                	add	a0,a0,a5
4038532e:	00e50023          	sb	a4,0(a0) # 1000 <CSR_UINTSTATUS+0x34f>
40385332:	018500a3          	sb	s8,1(a0)
40385336:	090b4783          	lbu	a5,144(s6)
4038533a:	97b6                	add	a5,a5,a3
4038533c:	f0fc1de3          	bne	s8,a5,40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385340:	00e50123          	sb	a4,2(a0)
40385344:	bf09                	j	40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385346:	0a0a1363          	bnez	s4,403853ec <r_lld_con_tx_prog_new_packet_hack+0x3b4>
4038534a:	4785                	li	a5,1
4038534c:	49a9                	li	s3,10
4038534e:	4732                	lw	a4,12(sp)
40385350:	00171693          	slli	a3,a4,0x1
40385354:	9536                	add	a0,a0,a3
40385356:	02f50ea3          	sb	a5,61(a0)
4038535a:	f8042783          	lw	a5,-128(s0)
4038535e:	03850e23          	sb	s8,60(a0)
40385362:	01348c33          	add	s8,s1,s3
40385366:	0bc7a783          	lw	a5,188(a5)
4038536a:	0c42                	slli	s8,s8,0x10
4038536c:	010c5c13          	srli	s8,s8,0x10
40385370:	8562                	mv	a0,s8
40385372:	9782                	jalr	a5
40385374:	00154c83          	lbu	s9,1(a0)
40385378:	00054783          	lbu	a5,0(a0)
4038537c:	044b5703          	lhu	a4,68(s6)
40385380:	0ca2                	slli	s9,s9,0x8
40385382:	00fcecb3          	or	s9,s9,a5
40385386:	07971663          	bne	a4,s9,403853f2 <r_lld_con_tx_prog_new_packet_hack+0x3ba>
4038538a:	f8042783          	lw	a5,-128(s0)
4038538e:	8526                	mv	a0,s1
40385390:	ca3a                	sw	a4,20(sp)
40385392:	0bc7a783          	lw	a5,188(a5)
40385396:	9782                	jalr	a5
40385398:	00054783          	lbu	a5,0(a0)
4038539c:	4752                	lw	a4,20(sp)
4038539e:	05479a63          	bne	a5,s4,403853f2 <r_lld_con_tx_prog_new_packet_hack+0x3ba>
403853a2:	07eb5783          	lhu	a5,126(s6)
403853a6:	07cb5483          	lhu	s1,124(s6)
403853aa:	94be                	add	s1,s1,a5
403853ac:	072b5783          	lhu	a5,114(s6)
403853b0:	04a5                	addi	s1,s1,9
403853b2:	94be                	add	s1,s1,a5
403853b4:	f8042783          	lw	a5,-128(s0)
403853b8:	04c2                	slli	s1,s1,0x10
403853ba:	80c1                	srli	s1,s1,0x10
403853bc:	0bc7a683          	lw	a3,188(a5)
403853c0:	00148793          	addi	a5,s1,1
403853c4:	8f99                	sub	a5,a5,a4
403853c6:	07c2                	slli	a5,a5,0x10
403853c8:	6721                	lui	a4,0x8
403853ca:	83c1                	srli	a5,a5,0x10
403853cc:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
403853ce:	e8f764e3          	bltu	a4,a5,40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403853d2:	8562                	mv	a0,s8
403853d4:	9682                	jalr	a3
403853d6:	0084d793          	srli	a5,s1,0x8
403853da:	00950023          	sb	s1,0(a0)
403853de:	00f500a3          	sb	a5,1(a0)
403853e2:	049b1223          	sh	s1,68(s6)
403853e6:	bd85                	j	40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403853e8:	478d                	li	a5,3
403853ea:	b795                	j	4038534e <r_lld_con_tx_prog_new_packet_hack+0x316>
403853ec:	4789                	li	a5,2
403853ee:	4999                	li	s3,6
403853f0:	bfb9                	j	4038534e <r_lld_con_tx_prog_new_packet_hack+0x316>
403853f2:	3fce07b7          	lui	a5,0x3fce0
403853f6:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
403853fa:	02f05c63          	blez	a5,40385432 <r_lld_con_tx_prog_new_packet_hack+0x3fa>
403853fe:	07eb5783          	lhu	a5,126(s6)
40385402:	07cb5583          	lhu	a1,124(s6)
40385406:	8526                	mv	a0,s1
40385408:	95be                	add	a1,a1,a5
4038540a:	f8042783          	lw	a5,-128(s0)
4038540e:	ca2e                	sw	a1,20(sp)
40385410:	0bc7a783          	lw	a5,188(a5)
40385414:	9782                	jalr	a5
40385416:	00054603          	lbu	a2,0(a0)
4038541a:	044b5783          	lhu	a5,68(s6)
4038541e:	046b4703          	lbu	a4,70(s6)
40385422:	45d2                	lw	a1,20(sp)
40385424:	86e6                	mv	a3,s9
40385426:	0c818513          	addi	a0,gp,200 # 3fcbaac8 <__c.1>
4038542a:	ffc7b097          	auipc	ra,0xffc7b
4038542e:	c16080e7          	jalr	-1002(ra) # 40000040 <esp_rom_printf>
40385432:	f8cda783          	lw	a5,-116(s11)
40385436:	4532                	lw	a0,12(sp)
40385438:	7d47a783          	lw	a5,2004(a5)
4038543c:	9782                	jalr	a5
4038543e:	bd21                	j	40385256 <r_lld_con_tx_prog_new_packet_hack+0x21e>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403aae6c <r_lld_llcp_rx_ind_handler_hack>:
403aae6c:	7119                	addi	sp,sp,-128
403aae6e:	d0da                	sw	s6,96(sp)
403aae70:	3fce07b7          	lui	a5,0x3fce0
403aae74:	00865b13          	srli	s6,a2,0x8
403aae78:	002b1713          	slli	a4,s6,0x2
403aae7c:	cec78793          	addi	a5,a5,-788 # 3fcdfcec <llc_env>
403aae80:	97ba                	add	a5,a5,a4
403aae82:	d6ce                	sw	s3,108(sp)
403aae84:	0007a983          	lw	s3,0(a5)
403aae88:	daa6                	sw	s1,116(sp)
403aae8a:	d8ca                	sw	s2,112(sp)
403aae8c:	d4d2                	sw	s4,104(sp)
403aae8e:	d2d6                	sw	s5,100(sp)
403aae90:	de86                	sw	ra,124(sp)
403aae92:	dca2                	sw	s0,120(sp)
403aae94:	cede                	sw	s7,92(sp)
403aae96:	84ae                	mv	s1,a1
403aae98:	8a32                	mv	s4,a2
403aae9a:	895a                	mv	s2,s6
403aae9c:	3fce0ab7          	lui	s5,0x3fce0
403aaea0:	00099e63          	bnez	s3,403aaebc <r_lld_llcp_rx_ind_handler_hack+0x50>
403aaea4:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
403aaea8:	3fcc1637          	lui	a2,0x3fcc1
403aaeac:	0fe00693          	li	a3,254
403aaeb0:	47dc                	lw	a5,12(a5)
403aaeb2:	b5460613          	addi	a2,a2,-1196 # 3fcc0b54 <__c.2+0x5f74>
403aaeb6:	4581                	li	a1,0
403aaeb8:	855a                	mv	a0,s6
403aaeba:	9782                	jalr	a5
403aaebc:	3fce0437          	lui	s0,0x3fce0
403aaec0:	f8c42783          	lw	a5,-116(s0) # 3fcdff8c <r_ip_funcs_p>
403aaec4:	5c47a783          	lw	a5,1476(a5)
403aaec8:	9782                	jalr	a5
403aaeca:	8baa                	mv	s7,a0
403aaecc:	1c098463          	beqz	s3,403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403aaed0:	0429d783          	lhu	a5,66(s3)
403aaed4:	0407f793          	andi	a5,a5,64
403aaed8:	1a079e63          	bnez	a5,403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403aaedc:	448c                	lw	a1,8(s1)
403aaede:	466d                	li	a2,27
403aaee0:	0048                	addi	a0,sp,4
403aaee2:	bc3e70ef          	jal	40392aa4 <memcpy>
403aaee6:	00414783          	lbu	a5,4(sp)
403aaeea:	02200713          	li	a4,34
403aaeee:	02f10023          	sb	a5,32(sp)
403aaef2:	02f77663          	bgeu	a4,a5,403aaf1e <r_lld_llcp_rx_ind_handler_hack+0xb2>
403aaef6:	47e5                	li	a5,25
403aaef8:	00f100a3          	sb	a5,1(sp)
403aaefc:	0449c783          	lbu	a5,68(s3)
403aaf00:	470d                	li	a4,3
403aaf02:	8b8d                	andi	a5,a5,3
403aaf04:	18e78863          	beq	a5,a4,403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403aaf08:	cb85                	beqz	a5,403aaf38 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403aaf0a:	f8c42783          	lw	a5,-116(s0)
403aaf0e:	4605                	li	a2,1
403aaf10:	03d00593          	li	a1,61
403aaf14:	55c7a783          	lw	a5,1372(a5)
403aaf18:	854a                	mv	a0,s2
403aaf1a:	9782                	jalr	a5
403aaf1c:	aaa5                	j	403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403aaf1e:	46b1                	li	a3,12
403aaf20:	02d787b3          	mul	a5,a5,a3
403aaf24:	0024c703          	lbu	a4,2(s1)
403aaf28:	97de                	add	a5,a5,s7
403aaf2a:	0087d683          	lhu	a3,8(a5)
403aaf2e:	10e68863          	beq	a3,a4,403ab03e <r_lld_llcp_rx_ind_handler_hack+0x1d2>
403aaf32:	47e5                	li	a5,25
403aaf34:	00f100a3          	sb	a5,1(sp)
403aaf38:	f80aa783          	lw	a5,-128(s5)
403aaf3c:	0f07a783          	lw	a5,240(a5)
403aaf40:	9782                	jalr	a5
403aaf42:	01854783          	lbu	a5,24(a0)
403aaf46:	eb89                	bnez	a5,403aaf58 <r_lld_llcp_rx_ind_handler_hack+0xec>
403aaf48:	02014703          	lbu	a4,32(sp)
403aaf4c:	47d5                	li	a5,21
403aaf4e:	00e7f563          	bgeu	a5,a4,403aaf58 <r_lld_llcp_rx_ind_handler_hack+0xec>
403aaf52:	47e5                	li	a5,25
403aaf54:	00f100a3          	sb	a5,1(sp)
403aaf58:	00114783          	lbu	a5,1(sp)
403aaf5c:	1a079063          	bnez	a5,403ab0fc <r_lld_llcp_rx_ind_handler_hack+0x290>
403aaf60:	02014583          	lbu	a1,32(sp)
403aaf64:	02200793          	li	a5,34
403aaf68:	00b7fd63          	bgeu	a5,a1,403aaf82 <r_lld_llcp_rx_ind_handler_hack+0x116>
403aaf6c:	f80aa783          	lw	a5,-128(s5)
403aaf70:	3fcc1637          	lui	a2,0x3fcc1
403aaf74:	19200693          	li	a3,402
403aaf78:	47dc                	lw	a5,12(a5)
403aaf7a:	b5460613          	addi	a2,a2,-1196 # 3fcc0b54 <__c.2+0x5f74>
403aaf7e:	8552                	mv	a0,s4
403aaf80:	9782                	jalr	a5
403aaf82:	f8c42783          	lw	a5,-116(s0)
403aaf86:	6a05                	lui	s4,0x1
403aaf88:	0004d603          	lhu	a2,0(s1)
403aaf8c:	97d2                	add	a5,a5,s4
403aaf8e:	8ec7a783          	lw	a5,-1812(a5)
403aaf92:	100c                	addi	a1,sp,32
403aaf94:	854a                	mv	a0,s2
403aaf96:	9782                	jalr	a5
403aaf98:	f8c42783          	lw	a5,-116(s0)
403aaf9c:	00a100a3          	sb	a0,1(sp)
403aafa0:	02014503          	lbu	a0,32(sp)
403aafa4:	97d2                	add	a5,a5,s4
403aafa6:	8e87a783          	lw	a5,-1816(a5)
403aafaa:	9782                	jalr	a5
403aafac:	00114703          	lbu	a4,1(sp)
403aafb0:	87aa                	mv	a5,a0
403aafb2:	e70d                	bnez	a4,403aafdc <r_lld_llcp_rx_ind_handler_hack+0x170>
403aafb4:	c505                	beqz	a0,403aafdc <r_lld_llcp_rx_ind_handler_hack+0x170>
403aafb6:	0004d603          	lhu	a2,0(s1)
403aafba:	100c                	addi	a1,sp,32
403aafbc:	854a                	mv	a0,s2
403aafbe:	9782                	jalr	a5
403aafc0:	f8c42783          	lw	a5,-116(s0)
403aafc4:	0004d683          	lhu	a3,0(s1)
403aafc8:	00a100a3          	sb	a0,1(sp)
403aafcc:	97d2                	add	a5,a5,s4
403aafce:	8f07a783          	lw	a5,-1808(a5)
403aafd2:	1010                	addi	a2,sp,32
403aafd4:	85ca                	mv	a1,s2
403aafd6:	00110513          	addi	a0,sp,1
403aafda:	9782                	jalr	a5
403aafdc:	02014603          	lbu	a2,32(sp)
403aafe0:	4699                	li	a3,6
403aafe2:	00114703          	lbu	a4,1(sp)
403aafe6:	f8c42783          	lw	a5,-116(s0)
403aafea:	02d61463          	bne	a2,a3,403ab012 <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aafee:	e315                	bnez	a4,403ab012 <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aaff0:	0429d703          	lhu	a4,66(s3)
403aaff4:	8b05                	andi	a4,a4,1
403aaff6:	ef11                	bnez	a4,403ab012 <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aaff8:	6705                	lui	a4,0x1
403aaffa:	97ba                	add	a5,a5,a4
403aaffc:	9107a783          	lw	a5,-1776(a5)
403ab000:	9782                	jalr	a5
403ab002:	00055783          	lhu	a5,0(a0)
403ab006:	4705                	li	a4,1
403ab008:	01671733          	sll	a4,a4,s6
403ab00c:	8fd9                	or	a5,a5,a4
403ab00e:	00f51023          	sh	a5,0(a0)
403ab012:	00114583          	lbu	a1,1(sp)
403ab016:	02800713          	li	a4,40
403ab01a:	f8c42783          	lw	a5,-116(s0)
403ab01e:	0ee58f63          	beq	a1,a4,403ab11c <r_lld_llcp_rx_ind_handler_hack+0x2b0>
403ab022:	03d00713          	li	a4,61
403ab026:	0ee58b63          	beq	a1,a4,403ab11c <r_lld_llcp_rx_ind_handler_hack+0x2b0>
403ab02a:	c5ad                	beqz	a1,403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403ab02c:	862e                	mv	a2,a1
403ab02e:	5bc7a783          	lw	a5,1468(a5)
403ab032:	02014583          	lbu	a1,32(sp)
403ab036:	4681                	li	a3,0
403ab038:	854a                	mv	a0,s2
403ab03a:	9782                	jalr	a5
403ab03c:	a8a1                	j	403ab094 <r_lld_llcp_rx_ind_handler_hack+0x228>
403ab03e:	03000713          	li	a4,48
403ab042:	00e11123          	sh	a4,2(sp)
403ab046:	3fce0737          	lui	a4,0x3fce0
403ab04a:	f8872703          	lw	a4,-120(a4) # 3fcdff88 <r_modules_funcs_p>
403ab04e:	00210613          	addi	a2,sp,2
403ab052:	004c                	addi	a1,sp,4
403ab054:	01872803          	lw	a6,24(a4)
403ab058:	43d8                	lw	a4,4(a5)
403ab05a:	1008                	addi	a0,sp,32
403ab05c:	9802                	jalr	a6
403ab05e:	c111                	beqz	a0,403ab062 <r_lld_llcp_rx_ind_handler_hack+0x1f6>
403ab060:	4579                	li	a0,30
403ab062:	0449c703          	lbu	a4,68(s3)
403ab066:	00a100a3          	sb	a0,1(sp)
403ab06a:	4789                	li	a5,2
403ab06c:	8b0d                	andi	a4,a4,3
403ab06e:	ecf705e3          	beq	a4,a5,403aaf38 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403ab072:	468d                	li	a3,3
403ab074:	02014783          	lbu	a5,32(sp)
403ab078:	06d70a63          	beq	a4,a3,403ab0ec <r_lld_llcp_rx_ind_handler_hack+0x280>
403ab07c:	4685                	li	a3,1
403ab07e:	04d70d63          	beq	a4,a3,403ab0d8 <r_lld_llcp_rx_ind_handler_hack+0x26c>
403ab082:	4731                	li	a4,12
403ab084:	02e787b3          	mul	a5,a5,a4
403ab088:	97de                	add	a5,a5,s7
403ab08a:	00a7c783          	lbu	a5,10(a5)
403ab08e:	8b85                	andi	a5,a5,1
403ab090:	ea0794e3          	bnez	a5,403aaf38 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403ab094:	f8c42783          	lw	a5,-116(s0)
403ab098:	448c                	lw	a1,8(s1)
403ab09a:	0044d503          	lhu	a0,4(s1)
403ab09e:	1047a783          	lw	a5,260(a5)
403ab0a2:	9782                	jalr	a5
403ab0a4:	f80aa783          	lw	a5,-128(s5)
403ab0a8:	0f07a783          	lw	a5,240(a5)
403ab0ac:	9782                	jalr	a5
403ab0ae:	02054783          	lbu	a5,32(a0)
403ab0b2:	c799                	beqz	a5,403ab0c0 <r_lld_llcp_rx_ind_handler_hack+0x254>
403ab0b4:	f8c42783          	lw	a5,-116(s0)
403ab0b8:	854a                	mv	a0,s2
403ab0ba:	6107a783          	lw	a5,1552(a5)
403ab0be:	9782                	jalr	a5
403ab0c0:	50f6                	lw	ra,124(sp)
403ab0c2:	5466                	lw	s0,120(sp)
403ab0c4:	54d6                	lw	s1,116(sp)
403ab0c6:	5946                	lw	s2,112(sp)
403ab0c8:	59b6                	lw	s3,108(sp)
403ab0ca:	5a26                	lw	s4,104(sp)
403ab0cc:	5a96                	lw	s5,100(sp)
403ab0ce:	5b06                	lw	s6,96(sp)
403ab0d0:	4bf6                	lw	s7,92(sp)
403ab0d2:	4501                	li	a0,0
403ab0d4:	6109                	addi	sp,sp,128
403ab0d6:	8082                	ret
403ab0d8:	4731                	li	a4,12
403ab0da:	02e787b3          	mul	a5,a5,a4
403ab0de:	97de                	add	a5,a5,s7
403ab0e0:	00a7c783          	lbu	a5,10(a5)
403ab0e4:	8b91                	andi	a5,a5,4
403ab0e6:	e40799e3          	bnez	a5,403aaf38 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403ab0ea:	b505                	j	403aaf0a <r_lld_llcp_rx_ind_handler_hack+0x9e>
403ab0ec:	4731                	li	a4,12
403ab0ee:	02e787b3          	mul	a5,a5,a4
403ab0f2:	9bbe                	add	s7,s7,a5
403ab0f4:	00abc783          	lbu	a5,10(s7)
403ab0f8:	8ba1                	andi	a5,a5,8
403ab0fa:	bf59                	j	403ab090 <r_lld_llcp_rx_ind_handler_hack+0x224>
403ab0fc:	46e5                	li	a3,25
403ab0fe:	f8c42703          	lw	a4,-116(s0)
403ab102:	f0d798e3          	bne	a5,a3,403ab012 <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403ab106:	5c072783          	lw	a5,1472(a4)
403ab10a:	0004d603          	lhu	a2,0(s1)
403ab10e:	02014583          	lbu	a1,32(sp)
403ab112:	854a                	mv	a0,s2
403ab114:	9782                	jalr	a5
403ab116:	00a100a3          	sb	a0,1(sp)
403ab11a:	bde5                	j	403ab012 <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403ab11c:	55c7a783          	lw	a5,1372(a5)
403ab120:	4605                	li	a2,1
403ab122:	bbdd                	j	403aaf18 <r_lld_llcp_rx_ind_handler_hack+0xac>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403ab1fe <r_llc_llcp_tx_check_hack>:
403ab1fe:	3fce07b7          	lui	a5,0x3fce0
403ab202:	00251713          	slli	a4,a0,0x2
403ab206:	cec78793          	addi	a5,a5,-788 # 3fcdfcec <llc_env>
403ab20a:	7179                	addi	sp,sp,-48
403ab20c:	97ba                	add	a5,a5,a4
403ab20e:	d226                	sw	s1,36(sp)
403ab210:	4384                	lw	s1,0(a5)
403ab212:	d606                	sw	ra,44(sp)
403ab214:	d422                	sw	s0,40(sp)
403ab216:	0424d783          	lhu	a5,66(s1)
403ab21a:	d04a                	sw	s2,32(sp)
403ab21c:	ce4e                	sw	s3,28(sp)
403ab21e:	cc52                	sw	s4,24(sp)
403ab220:	ca56                	sw	s5,20(sp)
403ab222:	c85a                	sw	s6,16(sp)
403ab224:	8b89                	andi	a5,a5,2
403ab226:	eb8d                	bnez	a5,403ab258 <r_llc_llcp_tx_check_hack+0x5a>
403ab228:	3fcc67b7          	lui	a5,0x3fcc6
403ab22c:	b2478713          	addi	a4,a5,-1244 # 3fcc5b24 <llc_enc_state>
403ab230:	00275803          	lhu	a6,2(a4)
403ab234:	5480                	lw	s0,40(s1)
403ab236:	3fcc3637          	lui	a2,0x3fcc3
403ab23a:	40a856b3          	sra	a3,a6,a0
403ab23e:	89aa                	mv	s3,a0
403ab240:	8a85                	andi	a3,a3,1
403ab242:	4a05                	li	s4,1
403ab244:	b2478513          	addi	a0,a5,-1244
403ab248:	6b860613          	addi	a2,a2,1720 # 3fcc36b8 <llcp_pdu_handler>
403ab24c:	48b1                	li	a7,12
403ab24e:	4309                	li	t1,2
403ab250:	4e0d                	li	t3,3
403ab252:	4e85                	li	t4,1
403ab254:	4f19                	li	t5,6
403ab256:	e819                	bnez	s0,403ab26c <r_llc_llcp_tx_check_hack+0x6e>
403ab258:	50b2                	lw	ra,44(sp)
403ab25a:	5422                	lw	s0,40(sp)
403ab25c:	5492                	lw	s1,36(sp)
403ab25e:	5902                	lw	s2,32(sp)
403ab260:	49f2                	lw	s3,28(sp)
403ab262:	4a62                	lw	s4,24(sp)
403ab264:	4ad2                	lw	s5,20(sp)
403ab266:	4b42                	lw	s6,16(sp)
403ab268:	6145                	addi	sp,sp,48
403ab26a:	8082                	ret
403ab26c:	00944583          	lbu	a1,9(s0)
403ab270:	0444c703          	lbu	a4,68(s1)
403ab274:	031587b3          	mul	a5,a1,a7
403ab278:	8709                	srai	a4,a4,0x2
403ab27a:	8b0d                	andi	a4,a4,3
403ab27c:	97b2                	add	a5,a5,a2
403ab27e:	00a7c783          	lbu	a5,10(a5)
403ab282:	0a670c63          	beq	a4,t1,403ab33a <r_llc_llcp_tx_check_hack+0x13c>
403ab286:	0bc70c63          	beq	a4,t3,403ab33e <r_llc_llcp_tx_check_hack+0x140>
403ab28a:	0bd70663          	beq	a4,t4,403ab336 <r_llc_llcp_tx_check_hack+0x138>
403ab28e:	8b85                	andi	a5,a5,1
403ab290:	cacd                	beqz	a3,403ab342 <r_llc_llcp_tx_check_hack+0x144>
403ab292:	0be59963          	bne	a1,t5,403ab344 <r_llc_llcp_tx_check_hack+0x146>
403ab296:	c7dd                	beqz	a5,403ab344 <r_llc_llcp_tx_check_hack+0x146>
403ab298:	4785                	li	a5,1
403ab29a:	013797b3          	sll	a5,a5,s3
403ab29e:	fff7c793          	not	a5,a5
403ab2a2:	00f877b3          	and	a5,a6,a5
403ab2a6:	00f51123          	sh	a5,2(a0)
403ab2aa:	3fce0ab7          	lui	s5,0x3fce0
403ab2ae:	f8caa783          	lw	a5,-116(s5) # 3fcdff8c <r_ip_funcs_p>
403ab2b2:	3fce0b37          	lui	s6,0x3fce0
403ab2b6:	0f47a783          	lw	a5,244(a5)
403ab2ba:	9782                	jalr	a5
403ab2bc:	892a                	mv	s2,a0
403ab2be:	e919                	bnez	a0,403ab2d4 <r_llc_llcp_tx_check_hack+0xd6>
403ab2c0:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
403ab2c4:	3fcc15b7          	lui	a1,0x3fcc1
403ab2c8:	3a500613          	li	a2,933
403ab2cc:	479c                	lw	a5,8(a5)
403ab2ce:	b5458593          	addi	a1,a1,-1196 # 3fcc0b54 <__c.2+0x5f74>
403ab2d2:	9782                	jalr	a5
403ab2d4:	f80b2783          	lw	a5,-128(s6)
403ab2d8:	00844603          	lbu	a2,8(s0)
403ab2dc:	00495503          	lhu	a0,4(s2)
403ab2e0:	0bc7a783          	lw	a5,188(a5)
403ab2e4:	c632                	sw	a2,12(sp)
403ab2e6:	9782                	jalr	a5
403ab2e8:	4632                	lw	a2,12(sp)
403ab2ea:	00940593          	addi	a1,s0,9
403ab2ee:	fb6e70ef          	jal	40392aa4 <memcpy>
403ab2f2:	00844783          	lbu	a5,8(s0)
403ab2f6:	85ca                	mv	a1,s2
403ab2f8:	854e                	mv	a0,s3
403ab2fa:	00f90323          	sb	a5,6(s2)
403ab2fe:	0424d783          	lhu	a5,66(s1)
403ab302:	0027e793          	ori	a5,a5,2
403ab306:	04f49123          	sh	a5,66(s1)
403ab30a:	f8caa783          	lw	a5,-116(s5)
403ab30e:	3687a783          	lw	a5,872(a5)
403ab312:	9782                	jalr	a5
403ab314:	c91d                	beqz	a0,403ab34a <r_llc_llcp_tx_check_hack+0x14c>
403ab316:	f8caa783          	lw	a5,-116(s5)
403ab31a:	5422                	lw	s0,40(sp)
403ab31c:	00495503          	lhu	a0,4(s2)
403ab320:	50b2                	lw	ra,44(sp)
403ab322:	5492                	lw	s1,36(sp)
403ab324:	5902                	lw	s2,32(sp)
403ab326:	49f2                	lw	s3,28(sp)
403ab328:	4a62                	lw	s4,24(sp)
403ab32a:	4ad2                	lw	s5,20(sp)
403ab32c:	4b42                	lw	s6,16(sp)
403ab32e:	0f87a783          	lw	a5,248(a5)
403ab332:	6145                	addi	sp,sp,48
403ab334:	8782                	jr	a5
403ab336:	8389                	srli	a5,a5,0x2
403ab338:	bf99                	j	403ab28e <r_llc_llcp_tx_check_hack+0x90>
403ab33a:	8385                	srli	a5,a5,0x1
403ab33c:	bf89                	j	403ab28e <r_llc_llcp_tx_check_hack+0x90>
403ab33e:	838d                	srli	a5,a5,0x3
403ab340:	b7b9                	j	403ab28e <r_llc_llcp_tx_check_hack+0x90>
403ab342:	f7a5                	bnez	a5,403ab2aa <r_llc_llcp_tx_check_hack+0xac>
403ab344:	4000                	lw	s0,0(s0)
403ab346:	4a01                	li	s4,0
403ab348:	b739                	j	403ab256 <r_llc_llcp_tx_check_hack+0x58>
403ab34a:	f00a17e3          	bnez	s4,403ab258 <r_llc_llcp_tx_check_hack+0x5a>
403ab34e:	3fce0937          	lui	s2,0x3fce0
403ab352:	f8892783          	lw	a5,-120(s2) # 3fcdff88 <r_modules_funcs_p>
403ab356:	02848493          	addi	s1,s1,40
403ab35a:	85a2                	mv	a1,s0
403ab35c:	4fdc                	lw	a5,28(a5)
403ab35e:	8526                	mv	a0,s1
403ab360:	9782                	jalr	a5
403ab362:	f8892783          	lw	a5,-120(s2)
403ab366:	85a2                	mv	a1,s0
403ab368:	5422                	lw	s0,40(sp)
403ab36a:	50b2                	lw	ra,44(sp)
403ab36c:	5902                	lw	s2,32(sp)
403ab36e:	49f2                	lw	s3,28(sp)
403ab370:	4a62                	lw	s4,24(sp)
403ab372:	4ad2                	lw	s5,20(sp)
403ab374:	4b42                	lw	s6,16(sp)
403ab376:	47fc                	lw	a5,76(a5)
403ab378:	8526                	mv	a0,s1
403ab37a:	5492                	lw	s1,36(sp)
403ab37c:	6145                	addi	sp,sp,48
403ab37e:	8782                	jr	a5

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40388286 <r_sch_prog_ble_push_hack>:
40388286:	715d                	addi	sp,sp,-80
40388288:	c0ca                	sw	s2,64(sp)
4038828a:	3fce07b7          	lui	a5,0x3fce0
4038828e:	c686                	sw	ra,76(sp)
40388290:	c4a2                	sw	s0,72(sp)
40388292:	c2a6                	sw	s1,68(sp)
40388294:	de4e                	sw	s3,60(sp)
40388296:	dc52                	sw	s4,56(sp)
40388298:	da56                	sw	s5,52(sp)
4038829a:	d85a                	sw	s6,48(sp)
4038829c:	d65e                	sw	s7,44(sp)
4038829e:	d462                	sw	s8,40(sp)
403882a0:	ba17c903          	lbu	s2,-1119(a5) # 3fcdfba1 <sch_prog_env+0x101>
403882a4:	01954783          	lbu	a5,25(a0)
403882a8:	28079763          	bnez	a5,40388536 <r_sch_prog_ble_push_hack+0x2b0>
403882ac:	01c54983          	lbu	s3,28(a0)
403882b0:	01754483          	lbu	s1,23(a0)
403882b4:	842a                	mv	s0,a0
403882b6:	8aae                	mv	s5,a1
403882b8:	00098463          	beqz	s3,403882c0 <r_sch_prog_ble_push_hack+0x3a>
403882bc:	01d54983          	lbu	s3,29(a0)
403882c0:	04a2                	slli	s1,s1,0x8
403882c2:	67b9                	lui	a5,0xe
403882c4:	8fe5                	and	a5,a5,s1
403882c6:	3fce0a37          	lui	s4,0x3fce0
403882ca:	cf81                	beqz	a5,403882e2 <r_sch_prog_ble_push_hack+0x5c>
403882cc:	f80a2783          	lw	a5,-128(s4) # 3fcdff80 <r_plf_funcs_p>
403882d0:	3fcc15b7          	lui	a1,0x3fcc1
403882d4:	32300613          	li	a2,803
403882d8:	479c                	lw	a5,8(a5)
403882da:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
403882de:	4501                	li	a0,0
403882e0:	9782                	jalr	a5
403882e2:	ffc9f793          	andi	a5,s3,-4
403882e6:	cf81                	beqz	a5,403882fe <r_sch_prog_ble_push_hack+0x78>
403882e8:	f80a2783          	lw	a5,-128(s4)
403882ec:	3fcc15b7          	lui	a1,0x3fcc1
403882f0:	32400613          	li	a2,804
403882f4:	479c                	lw	a5,8(a5)
403882f6:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
403882fa:	4501                	li	a0,0
403882fc:	9782                	jalr	a5
403882fe:	f80a2783          	lw	a5,-128(s4)
40388302:	0134e4b3          	or	s1,s1,s3
40388306:	04c2                	slli	s1,s1,0x10
40388308:	0bc7a783          	lw	a5,188(a5) # e0bc <CSR_UINTSTATUS+0xd40b>
4038830c:	4501                	li	a0,0
4038830e:	00491993          	slli	s3,s2,0x4
40388312:	9782                	jalr	a5
40388314:	84c1                	srai	s1,s1,0x10
40388316:	00e98793          	addi	a5,s3,14
4038831a:	04c2                	slli	s1,s1,0x10
4038831c:	97aa                	add	a5,a5,a0
4038831e:	80c1                	srli	s1,s1,0x10
40388320:	00979023          	sh	s1,0(a5)
40388324:	01844483          	lbu	s1,24(s0)
40388328:	05a00793          	li	a5,90
4038832c:	4501                	li	a0,0
4038832e:	02f484b3          	mul	s1,s1,a5
40388332:	f80a2783          	lw	a5,-128(s4)
40388336:	0aaa                	slli	s5,s5,0xa
40388338:	0bc7a783          	lw	a5,188(a5)
4038833c:	9782                	jalr	a5
4038833e:	00898793          	addi	a5,s3,8
40388342:	97aa                	add	a5,a5,a0
40388344:	40048493          	addi	s1,s1,1024
40388348:	8085                	srli	s1,s1,0x1
4038834a:	00979023          	sh	s1,0(a5)
4038834e:	01c44783          	lbu	a5,28(s0)
40388352:	01a44483          	lbu	s1,26(s0)
40388356:	01444703          	lbu	a4,20(s0)
4038835a:	14078a63          	beqz	a5,403884ae <r_sch_prog_ble_push_hack+0x228>
4038835e:	46fd                	li	a3,31
40388360:	01b44b83          	lbu	s7,27(s0)
40388364:	0ff77793          	zext.b	a5,a4
40388368:	00e6f363          	bgeu	a3,a4,4038836e <r_sch_prog_ble_push_hack+0xe8>
4038836c:	47fd                	li	a5,31
4038836e:	01e44c03          	lbu	s8,30(s0)
40388372:	00b79b13          	slli	s6,a5,0xb
40388376:	0c26                	slli	s8,s8,0x9
40388378:	dffc7793          	andi	a5,s8,-513
4038837c:	cf81                	beqz	a5,40388394 <r_sch_prog_ble_push_hack+0x10e>
4038837e:	f80a2783          	lw	a5,-128(s4)
40388382:	3fcc15b7          	lui	a1,0x3fcc1
40388386:	10600613          	li	a2,262
4038838a:	479c                	lw	a5,8(a5)
4038838c:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
40388390:	4501                	li	a0,0
40388392:	9782                	jalr	a5
40388394:	04a2                	slli	s1,s1,0x8
40388396:	eff4f793          	andi	a5,s1,-257
4038839a:	cf81                	beqz	a5,403883b2 <r_sch_prog_ble_push_hack+0x12c>
4038839c:	f80a2783          	lw	a5,-128(s4)
403883a0:	3fcc15b7          	lui	a1,0x3fcc1
403883a4:	10700613          	li	a2,263
403883a8:	479c                	lw	a5,8(a5)
403883aa:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
403883ae:	4501                	li	a0,0
403883b0:	9782                	jalr	a5
403883b2:	0b9e                	slli	s7,s7,0x7
403883b4:	f7fbf793          	andi	a5,s7,-129
403883b8:	cf81                	beqz	a5,403883d0 <r_sch_prog_ble_push_hack+0x14a>
403883ba:	f80a2783          	lw	a5,-128(s4)
403883be:	3fcc15b7          	lui	a1,0x3fcc1
403883c2:	10800613          	li	a2,264
403883c6:	479c                	lw	a5,8(a5)
403883c8:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
403883cc:	4501                	li	a0,0
403883ce:	9782                	jalr	a5
403883d0:	f80a2783          	lw	a5,-128(s4)
403883d4:	4501                	li	a0,0
403883d6:	0bc7a783          	lw	a5,188(a5)
403883da:	9782                	jalr	a5
403883dc:	015b67b3          	or	a5,s6,s5
403883e0:	0187e7b3          	or	a5,a5,s8
403883e4:	8fc5                	or	a5,a5,s1
403883e6:	0177e7b3          	or	a5,a5,s7
403883ea:	954e                	add	a0,a0,s3
403883ec:	0427e793          	ori	a5,a5,66
403883f0:	07c2                	slli	a5,a5,0x10
403883f2:	83c1                	srli	a5,a5,0x10
403883f4:	00f51023          	sh	a5,0(a0)
403883f8:	3fce07b7          	lui	a5,0x3fce0
403883fc:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40388400:	2c47a783          	lw	a5,708(a5)
40388404:	9782                	jalr	a5
40388406:	100007b7          	lui	a5,0x10000
4038840a:	cc2a                	sw	a0,24(sp)
4038840c:	ce2e                	sw	a1,28(sp)
4038840e:	86aa                	mv	a3,a0
40388410:	15e58713          	addi	a4,a1,350
40388414:	27000613          	li	a2,624
40388418:	17fd                	addi	a5,a5,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
4038841a:	0ce66e63          	bltu	a2,a4,403884f6 <r_sch_prog_ble_push_hack+0x270>
4038841e:	4048                	lw	a0,4(s0)
40388420:	08000637          	lui	a2,0x8000
40388424:	1679                	addi	a2,a2,-2 # 7fffffe <CSR_UINTSTATUS+0x7fff34d>
40388426:	40d505b3          	sub	a1,a0,a3
4038842a:	8dfd                	and	a1,a1,a5
4038842c:	1dd18793          	addi	a5,gp,477 # 3fcbabdd <kick_delay>
40388430:	00b66763          	bltu	a2,a1,4038843e <r_sch_prog_ble_push_hack+0x1b8>
40388434:	0cd51863          	bne	a0,a3,40388504 <r_sch_prog_ble_push_hack+0x27e>
40388438:	4410                	lw	a2,8(s0)
4038843a:	0ce67563          	bgeu	a2,a4,40388504 <r_sch_prog_ble_push_hack+0x27e>
4038843e:	4605                	li	a2,1
40388440:	00c78023          	sb	a2,0(a5)
40388444:	f80a2783          	lw	a5,-128(s4)
40388448:	4501                	li	a0,0
4038844a:	c63a                	sw	a4,12(sp)
4038844c:	0bc7a783          	lw	a5,188(a5)
40388450:	c436                	sw	a3,8(sp)
40388452:	9782                	jalr	a5
40388454:	f80a2783          	lw	a5,-128(s4)
40388458:	954e                	add	a0,a0,s3
4038845a:	00055483          	lhu	s1,0(a0)
4038845e:	0bc7a783          	lw	a5,188(a5)
40388462:	4501                	li	a0,0
40388464:	04c2                	slli	s1,s1,0x10
40388466:	9782                	jalr	a5
40388468:	80c1                	srli	s1,s1,0x10
4038846a:	3fce07b7          	lui	a5,0x3fce0
4038846e:	fc74f493          	andi	s1,s1,-57
40388472:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
40388476:	99aa                	add	s3,s3,a0
40388478:	0304e493          	ori	s1,s1,48
4038847c:	00999023          	sh	s1,0(s3)
40388480:	0af05b63          	blez	a5,40388536 <r_sch_prog_ble_push_hack+0x2b0>
40388484:	4410                	lw	a2,8(s0)
40388486:	404c                	lw	a1,4(s0)
40388488:	4426                	lw	s0,72(sp)
4038848a:	4732                	lw	a4,12(sp)
4038848c:	46a2                	lw	a3,8(sp)
4038848e:	40b6                	lw	ra,76(sp)
40388490:	4496                	lw	s1,68(sp)
40388492:	4906                	lw	s2,64(sp)
40388494:	59f2                	lw	s3,60(sp)
40388496:	5a62                	lw	s4,56(sp)
40388498:	5ad2                	lw	s5,52(sp)
4038849a:	5b42                	lw	s6,48(sp)
4038849c:	5bb2                	lw	s7,44(sp)
4038849e:	5c22                	lw	s8,40(sp)
403884a0:	1c818513          	addi	a0,gp,456 # 3fcbabc8 <__c.0>
403884a4:	6161                	addi	sp,sp,80
403884a6:	ffc78317          	auipc	t1,0xffc78
403884aa:	b9a30067          	jr	-1126(t1) # 40000040 <esp_rom_printf>
403884ae:	46fd                	li	a3,31
403884b0:	0ff77793          	zext.b	a5,a4
403884b4:	00e6f363          	bgeu	a3,a4,403884ba <r_sch_prog_ble_push_hack+0x234>
403884b8:	47fd                	li	a5,31
403884ba:	04a2                	slli	s1,s1,0x8
403884bc:	00b79b13          	slli	s6,a5,0xb
403884c0:	eff4f793          	andi	a5,s1,-257
403884c4:	cf81                	beqz	a5,403884dc <r_sch_prog_ble_push_hack+0x256>
403884c6:	f80a2783          	lw	a5,-128(s4)
403884ca:	3fcc15b7          	lui	a1,0x3fcc1
403884ce:	10700613          	li	a2,263
403884d2:	479c                	lw	a5,8(a5)
403884d4:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
403884d8:	4501                	li	a0,0
403884da:	9782                	jalr	a5
403884dc:	f80a2783          	lw	a5,-128(s4)
403884e0:	4501                	li	a0,0
403884e2:	0bc7a783          	lw	a5,188(a5)
403884e6:	9782                	jalr	a5
403884e8:	015b67b3          	or	a5,s6,s5
403884ec:	8fc5                	or	a5,a5,s1
403884ee:	954e                	add	a0,a0,s3
403884f0:	0027e793          	ori	a5,a5,2
403884f4:	bdf5                	j	403883f0 <r_sch_prog_ble_push_hack+0x16a>
403884f6:	00168513          	addi	a0,a3,1
403884fa:	d8f70713          	addi	a4,a4,-625
403884fe:	00f576b3          	and	a3,a0,a5
40388502:	bf21                	j	4038841a <r_sch_prog_ble_push_hack+0x194>
40388504:	00078023          	sb	zero,0(a5)
40388508:	ff097793          	andi	a5,s2,-16
4038850c:	cf89                	beqz	a5,40388526 <r_sch_prog_ble_push_hack+0x2a0>
4038850e:	f80a2783          	lw	a5,-128(s4)
40388512:	6609                	lui	a2,0x2
40388514:	3fcc15b7          	lui	a1,0x3fcc1
40388518:	479c                	lw	a5,8(a5)
4038851a:	9f860613          	addi	a2,a2,-1544 # 19f8 <CSR_UINTSTATUS+0xd47>
4038851e:	d2c58593          	addi	a1,a1,-724 # 3fcc0d2c <__c.2+0x614c>
40388522:	4501                	li	a0,0
40388524:	9782                	jalr	a5
40388526:	800007b7          	lui	a5,0x80000
4038852a:	00f96933          	or	s2,s2,a5
4038852e:	600317b7          	lui	a5,0x60031
40388532:	1127a023          	sw	s2,256(a5) # 60031100 <SYSTIMER+0xe100>
40388536:	40b6                	lw	ra,76(sp)
40388538:	4426                	lw	s0,72(sp)
4038853a:	4496                	lw	s1,68(sp)
4038853c:	4906                	lw	s2,64(sp)
4038853e:	59f2                	lw	s3,60(sp)
40388540:	5a62                	lw	s4,56(sp)
40388542:	5ad2                	lw	s5,52(sp)
40388544:	5b42                	lw	s6,48(sp)
40388546:	5bb2                	lw	s7,44(sp)
40388548:	5c22                	lw	s8,40(sp)
4038854a:	6161                	addi	sp,sp,80
4038854c:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403b7692 <btdm_vnd_offload_task_register>:
403b7692:	87aa                	mv	a5,a0
403b7694:	4705                	li	a4,1
403b7696:	557d                	li	a0,-1
403b7698:	00f76c63          	bltu	a4,a5,403b76b0 <btdm_vnd_offload_task_register+0x1e>
403b769c:	c991                	beqz	a1,403b76b0 <btdm_vnd_offload_task_register+0x1e>
403b769e:	3fcc6737          	lui	a4,0x3fcc6
403b76a2:	db870713          	addi	a4,a4,-584 # 3fcc5db8 <btdm_ol_task_env>
403b76a6:	078a                	slli	a5,a5,0x2
403b76a8:	97ba                	add	a5,a5,a4
403b76aa:	c38c                	sw	a1,0(a5)
403b76ac:	4501                	li	a0,0
403b76ae:	8082                	ret
403b76b0:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403886a6 <r_btdm_vnd_offload_process>:
403886a6:	87aa                	mv	a5,a0
403886a8:	4705                	li	a4,1
403886aa:	852e                	mv	a0,a1
403886ac:	00f76a63          	bltu	a4,a5,403886c0 <r_btdm_vnd_offload_process+0x1a>
403886b0:	3fcc6737          	lui	a4,0x3fcc6
403886b4:	078a                	slli	a5,a5,0x2
403886b6:	db870713          	addi	a4,a4,-584 # 3fcc5db8 <btdm_ol_task_env>
403886ba:	97ba                	add	a5,a5,a4
403886bc:	439c                	lw	a5,0(a5)
403886be:	8782                	jr	a5
403886c0:	8082                	ret
