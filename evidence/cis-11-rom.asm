
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40003322 <r_ble_util_buf_acl_tx_alloc>:
40003322:	10000793          	li	a5,256
40003326:	00a7d463          	bge	a5,a0,4000332e <r_ble_util_buf_acl_tx_alloc+0xc>
4000332a:	4501                	li	a0,0
4000332c:	8082                	ret
4000332e:	1101                	addi	sp,sp,-32
40003330:	ca26                	sw	s1,20(sp)
40003332:	3fce04b7          	lui	s1,0x3fce0
40003336:	f844a783          	lw	a5,-124(s1) # 3fcdff84 <r_osi_funcs_p>
4000333a:	ce06                	sw	ra,28(sp)
4000333c:	cc22                	sw	s0,24(sp)
4000333e:	4bdc                	lw	a5,20(a5)
40003340:	c84a                	sw	s2,16(sp)
40003342:	c452                	sw	s4,8(sp)
40003344:	c256                	sw	s5,4(sp)
40003346:	c64e                	sw	s3,12(sp)
40003348:	8a2a                	mv	s4,a0
4000334a:	3fce0ab7          	lui	s5,0x3fce0
4000334e:	9782                	jalr	a5
40003350:	f88aa783          	lw	a5,-120(s5) # 3fcdff88 <r_modules_funcs_p>
40003354:	3fce0437          	lui	s0,0x3fce0
40003358:	fa042503          	lw	a0,-96(s0) # 3fcdffa0 <p_ble_util_buf_env>
4000335c:	43bc                	lw	a5,64(a5)
4000335e:	fa040413          	addi	s0,s0,-96
40003362:	0541                	addi	a0,a0,16
40003364:	9782                	jalr	a5
40003366:	f844a783          	lw	a5,-124(s1)
4000336a:	892a                	mv	s2,a0
4000336c:	4f9c                	lw	a5,24(a5)
4000336e:	9782                	jalr	a5
40003370:	06090a63          	beqz	s2,400033e4 <r_ble_util_buf_acl_tx_alloc+0xc2>
40003374:	00495583          	lhu	a1,4(s2)
40003378:	77d9                	lui	a5,0xffff6
4000337a:	40078793          	addi	a5,a5,1024 # ffff6400 <SPIMEM0+0x9fff3400>
4000337e:	97ae                	add	a5,a5,a1
40003380:	83a9                	srli	a5,a5,0xa
40003382:	0ff7f993          	zext.b	s3,a5
40003386:	472d                	li	a4,11
40003388:	01377f63          	bgeu	a4,s3,400033a6 <r_ble_util_buf_acl_tx_alloc+0x84>
4000338c:	3fce0737          	lui	a4,0x3fce0
40003390:	f8072703          	lw	a4,-128(a4) # 3fcdff80 <r_plf_funcs_p>
40003394:	3ff1a637          	lui	a2,0x3ff1a
40003398:	0ff00693          	li	a3,255
4000339c:	4758                	lw	a4,12(a4)
4000339e:	41c60613          	addi	a2,a2,1052 # 3ff1a41c <CSWTCH.72+0xf0>
400033a2:	854e                	mv	a0,s3
400033a4:	9702                	jalr	a4
400033a6:	401c                	lw	a5,0(s0)
400033a8:	1bb7c783          	lbu	a5,443(a5)
400033ac:	04f9e663          	bltu	s3,a5,400033f8 <r_ble_util_buf_acl_tx_alloc+0xd6>
400033b0:	3fce07b7          	lui	a5,0x3fce0
400033b4:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
400033b8:	00495503          	lhu	a0,4(s2)
400033bc:	85d2                	mv	a1,s4
400033be:	09c7a783          	lw	a5,156(a5)
400033c2:	9782                	jalr	a5
400033c4:	c915                	beqz	a0,400033f8 <r_ble_util_buf_acl_tx_alloc+0xd6>
400033c6:	f844a783          	lw	a5,-124(s1)
400033ca:	4bdc                	lw	a5,20(a5)
400033cc:	9782                	jalr	a5
400033ce:	f88aa783          	lw	a5,-120(s5)
400033d2:	4008                	lw	a0,0(s0)
400033d4:	85ca                	mv	a1,s2
400033d6:	43fc                	lw	a5,68(a5)
400033d8:	0541                	addi	a0,a0,16
400033da:	9782                	jalr	a5
400033dc:	f844a783          	lw	a5,-124(s1)
400033e0:	4f9c                	lw	a5,24(a5)
400033e2:	9782                	jalr	a5
400033e4:	4501                	li	a0,0
400033e6:	40f2                	lw	ra,28(sp)
400033e8:	4462                	lw	s0,24(sp)
400033ea:	44d2                	lw	s1,20(sp)
400033ec:	4942                	lw	s2,16(sp)
400033ee:	49b2                	lw	s3,12(sp)
400033f0:	4a22                	lw	s4,8(sp)
400033f2:	4a92                	lw	s5,4(sp)
400033f4:	6105                	addi	sp,sp,32
400033f6:	8082                	ret
400033f8:	00495503          	lhu	a0,4(s2)
400033fc:	b7ed                	j	400033e6 <r_ble_util_buf_acl_tx_alloc+0xc4>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40003450 <r_ble_util_buf_acl_tx_free>:
40003450:	1101                	addi	sp,sp,-32
40003452:	cc22                	sw	s0,24(sp)
40003454:	7459                	lui	s0,0xffff6
40003456:	40040413          	addi	s0,s0,1024 # ffff6400 <SPIMEM0+0x9fff3400>
4000345a:	942a                	add	s0,s0,a0
4000345c:	8029                	srli	s0,s0,0xa
4000345e:	c64e                	sw	s3,12(sp)
40003460:	c256                	sw	s5,4(sp)
40003462:	ce06                	sw	ra,28(sp)
40003464:	0ff47a93          	zext.b	s5,s0
40003468:	ca26                	sw	s1,20(sp)
4000346a:	c84a                	sw	s2,16(sp)
4000346c:	c452                	sw	s4,8(sp)
4000346e:	47ad                	li	a5,11
40003470:	89aa                	mv	s3,a0
40003472:	0ff47413          	zext.b	s0,s0
40003476:	0357f063          	bgeu	a5,s5,40003496 <r_ble_util_buf_acl_tx_free+0x46>
4000347a:	3fce07b7          	lui	a5,0x3fce0
4000347e:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40003482:	3ff1a637          	lui	a2,0x3ff1a
40003486:	85aa                	mv	a1,a0
40003488:	47dc                	lw	a5,12(a5)
4000348a:	12300693          	li	a3,291
4000348e:	41c60613          	addi	a2,a2,1052 # 3ff1a41c <CSWTCH.72+0xf0>
40003492:	8522                	mv	a0,s0
40003494:	9782                	jalr	a5
40003496:	3fce04b7          	lui	s1,0x3fce0
4000349a:	fa048493          	addi	s1,s1,-96 # 3fcdffa0 <p_ble_util_buf_env>
4000349e:	409c                	lw	a5,0(s1)
400034a0:	02140413          	addi	s0,s0,33
400034a4:	040e                	slli	s0,s0,0x3
400034a6:	1bb7c783          	lbu	a5,443(a5)
400034aa:	3fce0937          	lui	s2,0x3fce0
400034ae:	3fce0a37          	lui	s4,0x3fce0
400034b2:	02fafb63          	bgeu	s5,a5,400034e8 <r_ble_util_buf_acl_tx_free+0x98>
400034b6:	f8492783          	lw	a5,-124(s2) # 3fcdff84 <r_osi_funcs_p>
400034ba:	4bdc                	lw	a5,20(a5)
400034bc:	9782                	jalr	a5
400034be:	f88a2783          	lw	a5,-120(s4) # 3fcdff88 <r_modules_funcs_p>
400034c2:	4088                	lw	a0,0(s1)
400034c4:	47fc                	lw	a5,76(a5)
400034c6:	008505b3          	add	a1,a0,s0
400034ca:	0541                	addi	a0,a0,16
400034cc:	9782                	jalr	a5
400034ce:	f8492783          	lw	a5,-124(s2)
400034d2:	4462                	lw	s0,24(sp)
400034d4:	40f2                	lw	ra,28(sp)
400034d6:	44d2                	lw	s1,20(sp)
400034d8:	4942                	lw	s2,16(sp)
400034da:	49b2                	lw	s3,12(sp)
400034dc:	4a22                	lw	s4,8(sp)
400034de:	4a92                	lw	s5,4(sp)
400034e0:	0187a303          	lw	t1,24(a5)
400034e4:	6105                	addi	sp,sp,32
400034e6:	8302                	jr	t1
400034e8:	3fce07b7          	lui	a5,0x3fce0
400034ec:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
400034f0:	854e                	mv	a0,s3
400034f2:	0b47a783          	lw	a5,180(a5)
400034f6:	9782                	jalr	a5
400034f8:	f8492783          	lw	a5,-124(s2)
400034fc:	4bdc                	lw	a5,20(a5)
400034fe:	9782                	jalr	a5
40003500:	f88a2783          	lw	a5,-120(s4)
40003504:	4088                	lw	a0,0(s1)
40003506:	43fc                	lw	a5,68(a5)
40003508:	bf7d                	j	400034c6 <r_ble_util_buf_acl_tx_free+0x76>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40002fc2 <r_ble_util_buf_llcp_tx_free>:
40002fc2:	77f9                	lui	a5,0xffffe
40002fc4:	40078793          	addi	a5,a5,1024 # ffffe400 <SPIMEM0+0x9fffb400>
40002fc8:	476d                	li	a4,27
40002fca:	97aa                	add	a5,a5,a0
40002fcc:	02e7d7b3          	divu	a5,a5,a4
40002fd0:	1141                	addi	sp,sp,-16
40002fd2:	c422                	sw	s0,8(sp)
40002fd4:	c606                	sw	ra,12(sp)
40002fd6:	c226                	sw	s1,4(sp)
40002fd8:	474d                	li	a4,19
40002fda:	0ff7f413          	zext.b	s0,a5
40002fde:	0ff7f793          	zext.b	a5,a5
40002fe2:	02f77063          	bgeu	a4,a5,40003002 <r_ble_util_buf_llcp_tx_free+0x40>
40002fe6:	3fce07b7          	lui	a5,0x3fce0
40002fea:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40002fee:	3ff1a637          	lui	a2,0x3ff1a
40002ff2:	85aa                	mv	a1,a0
40002ff4:	47dc                	lw	a5,12(a5)
40002ff6:	08000693          	li	a3,128
40002ffa:	41c60613          	addi	a2,a2,1052 # 3ff1a41c <CSWTCH.72+0xf0>
40002ffe:	8522                	mv	a0,s0
40003000:	9782                	jalr	a5
40003002:	3fce04b7          	lui	s1,0x3fce0
40003006:	f844a783          	lw	a5,-124(s1) # 3fcdff84 <r_osi_funcs_p>
4000300a:	4bdc                	lw	a5,20(a5)
4000300c:	9782                	jalr	a5
4000300e:	3fce07b7          	lui	a5,0x3fce0
40003012:	fa07a503          	lw	a0,-96(a5) # 3fcdffa0 <p_ble_util_buf_env>
40003016:	3fce07b7          	lui	a5,0x3fce0
4000301a:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
4000301e:	00440593          	addi	a1,s0,4
40003022:	058e                	slli	a1,a1,0x3
40003024:	43fc                	lw	a5,68(a5)
40003026:	95aa                	add	a1,a1,a0
40003028:	9782                	jalr	a5
4000302a:	f844a783          	lw	a5,-124(s1)
4000302e:	4422                	lw	s0,8(sp)
40003030:	40b2                	lw	ra,12(sp)
40003032:	4492                	lw	s1,4(sp)
40003034:	0187a303          	lw	t1,24(a5)
40003038:	0141                	addi	sp,sp,16
4000303a:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001c1c4 <r_lld_con_llcp_tx>:
4001c1c4:	7179                	addi	sp,sp,-48
4001c1c6:	cc52                	sw	s4,24(sp)
4001c1c8:	3fce0a37          	lui	s4,0x3fce0
4001c1cc:	f84a2783          	lw	a5,-124(s4) # 3fcdff84 <r_osi_funcs_p>
4001c1d0:	d422                	sw	s0,40(sp)
4001c1d2:	d226                	sw	s1,36(sp)
4001c1d4:	4bdc                	lw	a5,20(a5)
4001c1d6:	d04a                	sw	s2,32(sp)
4001c1d8:	ce4e                	sw	s3,28(sp)
4001c1da:	ca56                	sw	s5,20(sp)
4001c1dc:	d606                	sw	ra,44(sp)
4001c1de:	c85a                	sw	s6,16(sp)
4001c1e0:	c65e                	sw	s7,12(sp)
4001c1e2:	c462                	sw	s8,8(sp)
4001c1e4:	c266                	sw	s9,4(sp)
4001c1e6:	8aaa                	mv	s5,a0
4001c1e8:	892e                	mv	s2,a1
4001c1ea:	9782                	jalr	a5
4001c1ec:	3fce07b7          	lui	a5,0x3fce0
4001c1f0:	c9c78713          	addi	a4,a5,-868 # 3fcdfc9c <lld_con_env>
4001c1f4:	002a9493          	slli	s1,s5,0x2
4001c1f8:	9726                	add	a4,a4,s1
4001c1fa:	4300                	lw	s0,0(a4)
4001c1fc:	49b1                	li	s3,12
4001c1fe:	c821                	beqz	s0,4001c24e <r_lld_con_llcp_tx+0x8a>
4001c200:	c9c78b13          	addi	s6,a5,-868
4001c204:	505c                	lw	a5,36(s0)
4001c206:	cf99                	beqz	a5,4001c224 <r_lld_con_llcp_tx+0x60>
4001c208:	3fce07b7          	lui	a5,0x3fce0
4001c20c:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001c210:	6605                	lui	a2,0x1
4001c212:	3ff1b5b7          	lui	a1,0x3ff1b
4001c216:	479c                	lw	a5,8(a5)
4001c218:	bff60613          	addi	a2,a2,-1025 # bff <RvExcFrameSize+0xb6f>
4001c21c:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001c220:	4501                	li	a0,0
4001c222:	9782                	jalr	a5
4001c224:	08445783          	lhu	a5,132(s0)
4001c228:	03242223          	sw	s2,36(s0)
4001c22c:	3fce0937          	lui	s2,0x3fce0
4001c230:	0087e793          	ori	a5,a5,8
4001c234:	08f41223          	sh	a5,132(s0)
4001c238:	f8c92783          	lw	a5,-116(s2) # 3fcdff8c <r_ip_funcs_p>
4001c23c:	8556                	mv	a0,s5
4001c23e:	3d07a783          	lw	a5,976(a5)
4001c242:	9782                	jalr	a5
4001c244:	08f44983          	lbu	s3,143(s0)
4001c248:	02098563          	beqz	s3,4001c272 <r_lld_con_llcp_tx+0xae>
4001c24c:	4981                	li	s3,0
4001c24e:	f84a2783          	lw	a5,-124(s4)
4001c252:	4f9c                	lw	a5,24(a5)
4001c254:	9782                	jalr	a5
4001c256:	50b2                	lw	ra,44(sp)
4001c258:	5422                	lw	s0,40(sp)
4001c25a:	854e                	mv	a0,s3
4001c25c:	5492                	lw	s1,36(sp)
4001c25e:	5902                	lw	s2,32(sp)
4001c260:	49f2                	lw	s3,28(sp)
4001c262:	4a62                	lw	s4,24(sp)
4001c264:	4ad2                	lw	s5,20(sp)
4001c266:	4b42                	lw	s6,16(sp)
4001c268:	4bb2                	lw	s7,12(sp)
4001c26a:	4c22                	lw	s8,8(sp)
4001c26c:	4c92                	lw	s9,4(sp)
4001c26e:	6145                	addi	sp,sp,48
4001c270:	8082                	ret
4001c272:	08445783          	lhu	a5,132(s0)
4001c276:	8b85                	andi	a5,a5,1
4001c278:	dbf1                	beqz	a5,4001c24c <r_lld_con_llcp_tx+0x88>
4001c27a:	09644783          	lbu	a5,150(s0)
4001c27e:	d7f9                	beqz	a5,4001c24c <r_lld_con_llcp_tx+0x88>
4001c280:	009b07b3          	add	a5,s6,s1
4001c284:	0007ab03          	lw	s6,0(a5)
4001c288:	f8c92783          	lw	a5,-116(s2)
4001c28c:	100004b7          	lui	s1,0x10000
4001c290:	14fd                	addi	s1,s1,-1 # fffffff <RvExcFrameSize+0xfffff6f>
4001c292:	2647a783          	lw	a5,612(a5)
4001c296:	9782                	jalr	a5
4001c298:	443c                	lw	a5,72(s0)
4001c29a:	5078                	lw	a4,100(s0)
4001c29c:	8baa                	mv	s7,a0
4001c29e:	8f89                	sub	a5,a5,a0
4001c2a0:	8fe5                	and	a5,a5,s1
4001c2a2:	faf775e3          	bgeu	a4,a5,4001c24c <r_lld_con_llcp_tx+0x88>
4001c2a6:	f8c92783          	lw	a5,-116(s2)
4001c2aa:	855a                	mv	a0,s6
4001c2ac:	4581                	li	a1,0
4001c2ae:	6b87a783          	lw	a5,1720(a5)
4001c2b2:	6b05                	lui	s6,0x1
4001c2b4:	3fce0c37          	lui	s8,0x3fce0
4001c2b8:	9782                	jalr	a5
4001c2ba:	c1bb0b13          	addi	s6,s6,-997 # c1b <RvExcFrameSize+0xb8b>
4001c2be:	3ff1bcb7          	lui	s9,0x3ff1b
4001c2c2:	443c                	lw	a5,72(s0)
4001c2c4:	5078                	lw	a4,100(s0)
4001c2c6:	417787b3          	sub	a5,a5,s7
4001c2ca:	8fe5                	and	a5,a5,s1
4001c2cc:	00f76b63          	bltu	a4,a5,4001c2e2 <r_lld_con_llcp_tx+0x11e>
4001c2d0:	f8c92783          	lw	a5,-116(s2)
4001c2d4:	4601                	li	a2,0
4001c2d6:	85de                	mv	a1,s7
4001c2d8:	3a87a783          	lw	a5,936(a5)
4001c2dc:	8556                	mv	a0,s5
4001c2de:	9782                	jalr	a5
4001c2e0:	b7bd                	j	4001c24e <r_lld_con_llcp_tx+0x8a>
4001c2e2:	07e45783          	lhu	a5,126(s0)
4001c2e6:	eb89                	bnez	a5,4001c2f8 <r_lld_con_llcp_tx+0x134>
4001c2e8:	f80c2783          	lw	a5,-128(s8) # 3fcdff80 <r_plf_funcs_p>
4001c2ec:	865a                	mv	a2,s6
4001c2ee:	dccc8593          	addi	a1,s9,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001c2f2:	479c                	lw	a5,8(a5)
4001c2f4:	4501                	li	a0,0
4001c2f6:	9782                	jalr	a5
4001c2f8:	443c                	lw	a5,72(s0)
4001c2fa:	5078                	lw	a4,100(s0)
4001c2fc:	8f99                	sub	a5,a5,a4
4001c2fe:	8fe5                	and	a5,a5,s1
4001c300:	c43c                	sw	a5,72(s0)
4001c302:	07e45783          	lhu	a5,126(s0)
4001c306:	17fd                	addi	a5,a5,-1
4001c308:	06f41f23          	sh	a5,126(s0)
4001c30c:	bf5d                	j	4001c2c2 <r_lld_con_llcp_tx+0xfe>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001ab9a <r_lld_con_tx_prog>:
4001ab9a:	3fce07b7          	lui	a5,0x3fce0
4001ab9e:	00251713          	slli	a4,a0,0x2
4001aba2:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001aba6:	97ba                	add	a5,a5,a4
4001aba8:	439c                	lw	a5,0(a5)
4001abaa:	5b98                	lw	a4,48(a5)
4001abac:	eb11                	bnez	a4,4001abc0 <r_lld_con_tx_prog+0x26>
4001abae:	5798                	lw	a4,40(a5)
4001abb0:	db98                	sw	a4,48(a5)
4001abb2:	c719                	beqz	a4,4001abc0 <r_lld_con_tx_prog+0x26>
4001abb4:	00675703          	lhu	a4,6(a4)
4001abb8:	3ff77713          	andi	a4,a4,1023
4001abbc:	08e79123          	sh	a4,130(a5)
4001abc0:	0847d683          	lhu	a3,132(a5)
4001abc4:	4701                	li	a4,0
4001abc6:	8ac1                	andi	a3,a3,16
4001abc8:	ca91                	beqz	a3,4001abdc <r_lld_con_tx_prog+0x42>
4001abca:	5b94                	lw	a3,48(a5)
4001abcc:	ca81                	beqz	a3,4001abdc <r_lld_con_tx_prog+0x42>
4001abce:	0827d603          	lhu	a2,130(a5)
4001abd2:	4705                	li	a4,1
4001abd4:	e601                	bnez	a2,4001abdc <r_lld_con_tx_prog+0x42>
4001abd6:	4298                	lw	a4,0(a3)
4001abd8:	00e03733          	snez	a4,a4
4001abdc:	53d4                	lw	a3,36(a5)
4001abde:	e291                	bnez	a3,4001abe2 <r_lld_con_tx_prog+0x48>
4001abe0:	cb61                	beqz	a4,4001acb0 <r_lld_con_tx_prog+0x116>
4001abe2:	1101                	addi	sp,sp,-32
4001abe4:	cc22                	sw	s0,24(sp)
4001abe6:	ce06                	sw	ra,28(sp)
4001abe8:	ca26                	sw	s1,20(sp)
4001abea:	c84a                	sw	s2,16(sp)
4001abec:	c64e                	sw	s3,12(sp)
4001abee:	0927c603          	lbu	a2,146(a5)
4001abf2:	4709                	li	a4,2
4001abf4:	842a                	mv	s0,a0
4001abf6:	08e61163          	bne	a2,a4,4001ac78 <r_lld_con_tx_prog+0xde>
4001abfa:	0917c403          	lbu	s0,145(a5)
4001abfe:	08e7c783          	lbu	a5,142(a5)
4001ac02:	4725                	li	a4,9
4001ac04:	0405                	addi	s0,s0,1
4001ac06:	02e787b3          	mul	a5,a5,a4
4001ac0a:	8805                	andi	s0,s0,1
4001ac0c:	3fce09b7          	lui	s3,0x3fce0
4001ac10:	6905                	lui	s2,0x1
4001ac12:	40090513          	addi	a0,s2,1024 # 1400 <RvExcFrameSize+0x1370>
4001ac16:	943e                	add	s0,s0,a5
4001ac18:	f809a783          	lw	a5,-128(s3) # 3fcdff80 <r_plf_funcs_p>
4001ac1c:	0ff47413          	zext.b	s0,s0
4001ac20:	0bc7a783          	lw	a5,188(a5)
4001ac24:	9782                	jalr	a5
4001ac26:	47b9                	li	a5,14
4001ac28:	02f40433          	mul	s0,s0,a5
4001ac2c:	9522                	add	a0,a0,s0
4001ac2e:	00055783          	lhu	a5,0(a0)
4001ac32:	83bd                	srli	a5,a5,0xf
4001ac34:	eb9d                	bnez	a5,4001ac6a <r_lld_con_tx_prog+0xd0>
4001ac36:	f809a783          	lw	a5,-128(s3)
4001ac3a:	40090513          	addi	a0,s2,1024
4001ac3e:	0409                	addi	s0,s0,2
4001ac40:	0bc7a783          	lw	a5,188(a5)
4001ac44:	9782                	jalr	a5
4001ac46:	9522                	add	a0,a0,s0
4001ac48:	f809a783          	lw	a5,-128(s3)
4001ac4c:	00055483          	lhu	s1,0(a0)
4001ac50:	40090513          	addi	a0,s2,1024
4001ac54:	0bc7a783          	lw	a5,188(a5)
4001ac58:	04c2                	slli	s1,s1,0x10
4001ac5a:	80c1                	srli	s1,s1,0x10
4001ac5c:	9782                	jalr	a5
4001ac5e:	98bd                	andi	s1,s1,-17
4001ac60:	9522                	add	a0,a0,s0
4001ac62:	0104e493          	ori	s1,s1,16
4001ac66:	00951023          	sh	s1,0(a0)
4001ac6a:	40f2                	lw	ra,28(sp)
4001ac6c:	4462                	lw	s0,24(sp)
4001ac6e:	44d2                	lw	s1,20(sp)
4001ac70:	4942                	lw	s2,16(sp)
4001ac72:	49b2                	lw	s3,12(sp)
4001ac74:	6105                	addi	sp,sp,32
4001ac76:	8082                	ret
4001ac78:	02300593          	li	a1,35
4001ac7c:	ce81                	beqz	a3,4001ac94 <r_lld_con_tx_prog+0xfa>
4001ac7e:	3fce07b7          	lui	a5,0x3fce0
4001ac82:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001ac86:	0046d503          	lhu	a0,4(a3)
4001ac8a:	0bc7a783          	lw	a5,188(a5)
4001ac8e:	9782                	jalr	a5
4001ac90:	00054583          	lbu	a1,0(a0)
4001ac94:	3fce07b7          	lui	a5,0x3fce0
4001ac98:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001ac9c:	8522                	mv	a0,s0
4001ac9e:	4462                	lw	s0,24(sp)
4001aca0:	40f2                	lw	ra,28(sp)
4001aca2:	44d2                	lw	s1,20(sp)
4001aca4:	4942                	lw	s2,16(sp)
4001aca6:	49b2                	lw	s3,12(sp)
4001aca8:	7907a303          	lw	t1,1936(a5)
4001acac:	6105                	addi	sp,sp,32
4001acae:	8302                	jr	t1
4001acb0:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001a8e2 <r_lld_con_tx_prog_new_packet>:
4001a8e2:	3fce07b7          	lui	a5,0x3fce0
4001a8e6:	050a                	slli	a0,a0,0x2
4001a8e8:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001a8ec:	711d                	addi	sp,sp,-96
4001a8ee:	97aa                	add	a5,a5,a0
4001a8f0:	de5e                	sw	s7,60(sp)
4001a8f2:	0007ab83          	lw	s7,0(a5)
4001a8f6:	caa6                	sw	s1,84(sp)
4001a8f8:	c0da                	sw	s6,64(sp)
4001a8fa:	084bd783          	lhu	a5,132(s7)
4001a8fe:	d66e                	sw	s11,44(sp)
4001a900:	ce86                	sw	ra,92(sp)
4001a902:	cca2                	sw	s0,88(sp)
4001a904:	c8ca                	sw	s2,80(sp)
4001a906:	c6ce                	sw	s3,76(sp)
4001a908:	c4d2                	sw	s4,72(sp)
4001a90a:	c2d6                	sw	s5,68(sp)
4001a90c:	dc62                	sw	s8,56(sp)
4001a90e:	da66                	sw	s9,52(sp)
4001a910:	d86a                	sw	s10,48(sp)
4001a912:	c42e                	sw	a1,8(sp)
4001a914:	8bc1                	andi	a5,a5,16
4001a916:	024bab03          	lw	s6,36(s7)
4001a91a:	030bad83          	lw	s11,48(s7)
4001a91e:	4481                	li	s1,0
4001a920:	cf81                	beqz	a5,4001a938 <r_lld_con_tx_prog_new_packet+0x56>
4001a922:	84ee                	mv	s1,s11
4001a924:	000d8a63          	beqz	s11,4001a938 <r_lld_con_tx_prog_new_packet+0x56>
4001a928:	082bd783          	lhu	a5,130(s7)
4001a92c:	4485                	li	s1,1
4001a92e:	e789                	bnez	a5,4001a938 <r_lld_con_tx_prog_new_packet+0x56>
4001a930:	000da483          	lw	s1,0(s11)
4001a934:	009034b3          	snez	s1,s1
4001a938:	77f5                	lui	a5,0xffffd
4001a93a:	17fd                	addi	a5,a5,-1 # ffffcfff <SPIMEM0+0x9fff9fff>
4001a93c:	3fce0c37          	lui	s8,0x3fce0
4001a940:	6ca1                	lui	s9,0x8
4001a942:	c63e                	sw	a5,12(sp)
4001a944:	092bc983          	lbu	s3,146(s7)
4001a948:	96cc0793          	addi	a5,s8,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
4001a94c:	c83e                	sw	a5,16(sp)
4001a94e:	fffc8793          	addi	a5,s9,-1 # 7fff <RvExcFrameSize+0x7f6f>
4001a952:	3fce0c37          	lui	s8,0x3fce0
4001a956:	ca3e                	sw	a5,20(sp)
4001a958:	3fce0cb7          	lui	s9,0x3fce0
4001a95c:	4785                	li	a5,1
4001a95e:	0337f163          	bgeu	a5,s3,4001a980 <r_lld_con_tx_prog_new_packet+0x9e>
4001a962:	40f6                	lw	ra,92(sp)
4001a964:	4466                	lw	s0,88(sp)
4001a966:	44d6                	lw	s1,84(sp)
4001a968:	4946                	lw	s2,80(sp)
4001a96a:	49b6                	lw	s3,76(sp)
4001a96c:	4a26                	lw	s4,72(sp)
4001a96e:	4a96                	lw	s5,68(sp)
4001a970:	4b06                	lw	s6,64(sp)
4001a972:	5bf2                	lw	s7,60(sp)
4001a974:	5c62                	lw	s8,56(sp)
4001a976:	5cd2                	lw	s9,52(sp)
4001a978:	5d42                	lw	s10,48(sp)
4001a97a:	5db2                	lw	s11,44(sp)
4001a97c:	6125                	addi	sp,sp,96
4001a97e:	8082                	ret
4001a980:	1a0b0263          	beqz	s6,4001ab24 <r_lld_con_tx_prog_new_packet+0x242>
4001a984:	4722                	lw	a4,8(sp)
4001a986:	4589                	li	a1,2
4001a988:	00b71a63          	bne	a4,a1,4001a99c <r_lld_con_tx_prog_new_packet+0xba>
4001a98c:	c881                	beqz	s1,4001a99c <r_lld_con_tx_prog_new_packet+0xba>
4001a98e:	00f98763          	beq	s3,a5,4001a99c <r_lld_con_tx_prog_new_packet+0xba>
4001a992:	47c2                	lw	a5,16(sp)
4001a994:	0427c783          	lbu	a5,66(a5)
4001a998:	18079863          	bnez	a5,4001ab28 <r_lld_con_tx_prog_new_packet+0x246>
4001a99c:	006b4783          	lbu	a5,6(s6)
4001a9a0:	004b5803          	lhu	a6,4(s6)
4001a9a4:	488d                	li	a7,3
4001a9a6:	020ba223          	sw	zero,36(s7)
4001a9aa:	4b01                	li	s6,0
4001a9ac:	08ebc403          	lbu	s0,142(s7)
4001a9b0:	45a5                	li	a1,9
4001a9b2:	091bca03          	lbu	s4,145(s7)
4001a9b6:	02b40433          	mul	s0,s0,a1
4001a9ba:	084bd503          	lhu	a0,132(s7)
4001a9be:	4581                	li	a1,0
4001a9c0:	01057313          	andi	t1,a0,16
4001a9c4:	0ff47413          	zext.b	s0,s0
4001a9c8:	01440933          	add	s2,s0,s4
4001a9cc:	0ff97913          	zext.b	s2,s2
4001a9d0:	00030e63          	beqz	t1,4001a9ec <r_lld_con_tx_prog_new_packet+0x10a>
4001a9d4:	85ee                	mv	a1,s11
4001a9d6:	000d8b63          	beqz	s11,4001a9ec <r_lld_con_tx_prog_new_packet+0x10a>
4001a9da:	082bd303          	lhu	t1,130(s7)
4001a9de:	4585                	li	a1,1
4001a9e0:	00031663          	bnez	t1,4001a9ec <r_lld_con_tx_prog_new_packet+0x10a>
4001a9e4:	000da583          	lw	a1,0(s11)
4001a9e8:	00b035b3          	snez	a1,a1
4001a9ec:	04057313          	andi	t1,a0,64
4001a9f0:	84ae                	mv	s1,a1
4001a9f2:	00030563          	beqz	t1,4001a9fc <r_lld_con_tx_prog_new_packet+0x11a>
4001a9f6:	0791                	addi	a5,a5,4
4001a9f8:	07c2                	slli	a5,a5,0x10
4001a9fa:	83c1                	srli	a5,a5,0x10
4001a9fc:	01251713          	slli	a4,a0,0x12
4001aa00:	18074b63          	bltz	a4,4001ab96 <r_lld_con_tx_prog_new_packet+0x2b4>
4001aa04:	e199                	bnez	a1,4001aa0a <r_lld_con_tx_prog_new_packet+0x128>
4001aa06:	00157593          	andi	a1,a0,1
4001aa0a:	0ff7f793          	zext.b	a5,a5
4001aa0e:	07a2                	slli	a5,a5,0x8
4001aa10:	0117e7b3          	or	a5,a5,a7
4001aa14:	0592                	slli	a1,a1,0x4
4001aa16:	4d39                	li	s10,14
4001aa18:	8fcd                	or	a5,a5,a1
4001aa1a:	03a90933          	mul	s2,s2,s10
4001aa1e:	f80c2583          	lw	a1,-128(s8) # 3fcdff80 <r_plf_funcs_p>
4001aa22:	6a85                	lui	s5,0x1
4001aa24:	07c2                	slli	a5,a5,0x10
4001aa26:	0bc5a583          	lw	a1,188(a1)
4001aa2a:	87c1                	srai	a5,a5,0x10
4001aa2c:	400a8513          	addi	a0,s5,1024 # 1400 <RvExcFrameSize+0x1370>
4001aa30:	ce42                	sw	a6,28(sp)
4001aa32:	cc3e                	sw	a5,24(sp)
4001aa34:	9582                	jalr	a1
4001aa36:	47e2                	lw	a5,24(sp)
4001aa38:	00290593          	addi	a1,s2,2
4001aa3c:	952e                	add	a0,a0,a1
4001aa3e:	07c2                	slli	a5,a5,0x10
4001aa40:	83c1                	srli	a5,a5,0x10
4001aa42:	00f51023          	sh	a5,0(a0)
4001aa46:	f80c2783          	lw	a5,-128(s8)
4001aa4a:	400a8513          	addi	a0,s5,1024
4001aa4e:	0bc7a783          	lw	a5,188(a5)
4001aa52:	9782                	jalr	a5
4001aa54:	4872                	lw	a6,28(sp)
4001aa56:	00490793          	addi	a5,s2,4
4001aa5a:	953e                	add	a0,a0,a5
4001aa5c:	01051023          	sh	a6,0(a0)
4001aa60:	084bd783          	lhu	a5,132(s7)
4001aa64:	01279713          	slli	a4,a5,0x12
4001aa68:	06074063          	bltz	a4,4001aac8 <r_lld_con_tx_prog_new_packet+0x1e6>
4001aa6c:	0a05                	addi	s4,s4,1
4001aa6e:	001a7a13          	andi	s4,s4,1
4001aa72:	9452                	add	s0,s0,s4
4001aa74:	0ff47413          	zext.b	s0,s0
4001aa78:	03a40d33          	mul	s10,s0,s10
4001aa7c:	f80c2783          	lw	a5,-128(s8)
4001aa80:	400a8513          	addi	a0,s5,1024
4001aa84:	0bc7a783          	lw	a5,188(a5)
4001aa88:	9782                	jalr	a5
4001aa8a:	956a                	add	a0,a0,s10
4001aa8c:	00055783          	lhu	a5,0(a0)
4001aa90:	83bd                	srli	a5,a5,0xf
4001aa92:	eb9d                	bnez	a5,4001aac8 <r_lld_con_tx_prog_new_packet+0x1e6>
4001aa94:	f80c2783          	lw	a5,-128(s8)
4001aa98:	400a8513          	addi	a0,s5,1024
4001aa9c:	0d09                	addi	s10,s10,2
4001aa9e:	0bc7a783          	lw	a5,188(a5)
4001aaa2:	9782                	jalr	a5
4001aaa4:	956a                	add	a0,a0,s10
4001aaa6:	f80c2783          	lw	a5,-128(s8)
4001aaaa:	00055403          	lhu	s0,0(a0)
4001aaae:	400a8513          	addi	a0,s5,1024
4001aab2:	0bc7a783          	lw	a5,188(a5)
4001aab6:	0442                	slli	s0,s0,0x10
4001aab8:	8041                	srli	s0,s0,0x10
4001aaba:	9782                	jalr	a5
4001aabc:	983d                	andi	s0,s0,-17
4001aabe:	9d2a                	add	s10,s10,a0
4001aac0:	01046413          	ori	s0,s0,16
4001aac4:	008d1023          	sh	s0,0(s10)
4001aac8:	f80c2783          	lw	a5,-128(s8)
4001aacc:	6a05                	lui	s4,0x1
4001aace:	400a0513          	addi	a0,s4,1024 # 1400 <RvExcFrameSize+0x1370>
4001aad2:	0bc7a783          	lw	a5,188(a5)
4001aad6:	0985                	addi	s3,s3,1
4001aad8:	0ff9f993          	zext.b	s3,s3
4001aadc:	9782                	jalr	a5
4001aade:	f80c2783          	lw	a5,-128(s8)
4001aae2:	954a                	add	a0,a0,s2
4001aae4:	00055403          	lhu	s0,0(a0)
4001aae8:	0bc7a783          	lw	a5,188(a5)
4001aaec:	400a0513          	addi	a0,s4,1024
4001aaf0:	0442                	slli	s0,s0,0x10
4001aaf2:	9782                	jalr	a5
4001aaf4:	47d2                	lw	a5,20(sp)
4001aaf6:	8041                	srli	s0,s0,0x10
4001aaf8:	954a                	add	a0,a0,s2
4001aafa:	8c7d                	and	s0,s0,a5
4001aafc:	00851023          	sh	s0,0(a0)
4001ab00:	091bc783          	lbu	a5,145(s7)
4001ab04:	855e                	mv	a0,s7
4001ab06:	0785                	addi	a5,a5,1
4001ab08:	8b85                	andi	a5,a5,1
4001ab0a:	08fb88a3          	sb	a5,145(s7)
4001ab0e:	f8cca783          	lw	a5,-116(s9) # 3fcdff8c <r_ip_funcs_p>
4001ab12:	78c7a783          	lw	a5,1932(a5)
4001ab16:	9782                	jalr	a5
4001ab18:	092bc783          	lbu	a5,146(s7)
4001ab1c:	0785                	addi	a5,a5,1
4001ab1e:	08fb8923          	sb	a5,146(s7)
4001ab22:	bd2d                	j	4001a95c <r_lld_con_tx_prog_new_packet+0x7a>
4001ab24:	e2048fe3          	beqz	s1,4001a962 <r_lld_con_tx_prog_new_packet+0x80>
4001ab28:	082bd783          	lhu	a5,130(s7)
4001ab2c:	ef89                	bnez	a5,4001ab46 <r_lld_con_tx_prog_new_packet+0x264>
4001ab2e:	000da783          	lw	a5,0(s11)
4001ab32:	cb91                	beqz	a5,4001ab46 <r_lld_con_tx_prog_new_packet+0x264>
4001ab34:	0067d683          	lhu	a3,6(a5)
4001ab38:	02fba823          	sw	a5,48(s7)
4001ab3c:	8dbe                	mv	s11,a5
4001ab3e:	3ff6f693          	andi	a3,a3,1023
4001ab42:	08db9123          	sh	a3,130(s7)
4001ab46:	006dd583          	lhu	a1,6(s11)
4001ab4a:	082bd503          	lhu	a0,130(s7)
4001ab4e:	004dd803          	lhu	a6,4(s11)
4001ab52:	3ff5f793          	andi	a5,a1,1023
4001ab56:	4305                	li	t1,1
4001ab58:	40a80833          	sub	a6,a6,a0
4001ab5c:	983e                	add	a6,a6,a5
4001ab5e:	40c5d793          	srai	a5,a1,0xc
4001ab62:	0842                	slli	a6,a6,0x10
4001ab64:	8b8d                	andi	a5,a5,3
4001ab66:	01085813          	srli	a6,a6,0x10
4001ab6a:	4889                	li	a7,2
4001ab6c:	00679363          	bne	a5,t1,4001ab72 <r_lld_con_tx_prog_new_packet+0x290>
4001ab70:	4885                	li	a7,1
4001ab72:	08cbc783          	lbu	a5,140(s7)
4001ab76:	00f57363          	bgeu	a0,a5,4001ab7c <r_lld_con_tx_prog_new_packet+0x29a>
4001ab7a:	87aa                	mv	a5,a0
4001ab7c:	4732                	lw	a4,12(sp)
4001ab7e:	07c2                	slli	a5,a5,0x10
4001ab80:	6305                	lui	t1,0x1
4001ab82:	8df9                	and	a1,a1,a4
4001ab84:	83c1                	srli	a5,a5,0x10
4001ab86:	0065e5b3          	or	a1,a1,t1
4001ab8a:	00bd9323          	sh	a1,6(s11)
4001ab8e:	8d1d                	sub	a0,a0,a5
4001ab90:	08ab9123          	sh	a0,130(s7)
4001ab94:	bd21                	j	4001a9ac <r_lld_con_tx_prog_new_packet+0xca>
4001ab96:	4581                	li	a1,0
4001ab98:	bd8d                	j	4001aa0a <r_lld_con_tx_prog_new_packet+0x128>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001cb66 <r_lld_con_tx_enc>:
4001cb66:	3fce07b7          	lui	a5,0x3fce0
4001cb6a:	00251713          	slli	a4,a0,0x2
4001cb6e:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001cb72:	1101                	addi	sp,sp,-32
4001cb74:	97ba                	add	a5,a5,a4
4001cb76:	c64e                	sw	s3,12(sp)
4001cb78:	0007a983          	lw	s3,0(a5)
4001cb7c:	ce06                	sw	ra,28(sp)
4001cb7e:	cc22                	sw	s0,24(sp)
4001cb80:	ca26                	sw	s1,20(sp)
4001cb82:	c84a                	sw	s2,16(sp)
4001cb84:	c452                	sw	s4,8(sp)
4001cb86:	06098363          	beqz	s3,4001cbec <r_lld_con_tx_enc+0x86>
4001cb8a:	3fce0a37          	lui	s4,0x3fce0
4001cb8e:	f80a2783          	lw	a5,-128(s4) # 3fcdff80 <r_plf_funcs_p>
4001cb92:	842a                	mv	s0,a0
4001cb94:	40000513          	li	a0,1024
4001cb98:	0bc7a783          	lw	a5,188(a5)
4001cb9c:	892e                	mv	s2,a1
4001cb9e:	9782                	jalr	a5
4001cba0:	05a00793          	li	a5,90
4001cba4:	02f40433          	mul	s0,s0,a5
4001cba8:	00991793          	slli	a5,s2,0x9
4001cbac:	091a                	slli	s2,s2,0x6
4001cbae:	0409                	addi	s0,s0,2
4001cbb0:	9522                	add	a0,a0,s0
4001cbb2:	00055483          	lhu	s1,0(a0)
4001cbb6:	40000513          	li	a0,1024
4001cbba:	04c2                	slli	s1,s1,0x10
4001cbbc:	80c1                	srli	s1,s1,0x10
4001cbbe:	dff4f493          	andi	s1,s1,-513
4001cbc2:	8cdd                	or	s1,s1,a5
4001cbc4:	f80a2783          	lw	a5,-128(s4)
4001cbc8:	04c2                	slli	s1,s1,0x10
4001cbca:	84c1                	srai	s1,s1,0x10
4001cbcc:	0bc7a783          	lw	a5,188(a5)
4001cbd0:	04c2                	slli	s1,s1,0x10
4001cbd2:	80c1                	srli	s1,s1,0x10
4001cbd4:	9782                	jalr	a5
4001cbd6:	9522                	add	a0,a0,s0
4001cbd8:	00951023          	sh	s1,0(a0)
4001cbdc:	0849d783          	lhu	a5,132(s3)
4001cbe0:	fbf7f793          	andi	a5,a5,-65
4001cbe4:	0127e933          	or	s2,a5,s2
4001cbe8:	09299223          	sh	s2,132(s3)
4001cbec:	40f2                	lw	ra,28(sp)
4001cbee:	4462                	lw	s0,24(sp)
4001cbf0:	44d2                	lw	s1,20(sp)
4001cbf2:	4942                	lw	s2,16(sp)
4001cbf4:	49b2                	lw	s3,12(sp)
4001cbf6:	4a22                	lw	s4,8(sp)
4001cbf8:	6105                	addi	sp,sp,32
4001cbfa:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001a394 <r_lld_con_tx>:
4001a394:	3fce07b7          	lui	a5,0x3fce0
4001a398:	00251713          	slli	a4,a0,0x2
4001a39c:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001a3a0:	711d                	addi	sp,sp,-96
4001a3a2:	97ba                	add	a5,a5,a4
4001a3a4:	caa6                	sw	s1,84(sp)
4001a3a6:	4384                	lw	s1,0(a5)
4001a3a8:	c8ca                	sw	s2,80(sp)
4001a3aa:	c6ce                	sw	s3,76(sp)
4001a3ac:	c4d2                	sw	s4,72(sp)
4001a3ae:	c2d6                	sw	s5,68(sp)
4001a3b0:	ce86                	sw	ra,92(sp)
4001a3b2:	cca2                	sw	s0,88(sp)
4001a3b4:	c0da                	sw	s6,64(sp)
4001a3b6:	de5e                	sw	s7,60(sp)
4001a3b8:	dc62                	sw	s8,56(sp)
4001a3ba:	da66                	sw	s9,52(sp)
4001a3bc:	d86a                	sw	s10,48(sp)
4001a3be:	d66e                	sw	s11,44(sp)
4001a3c0:	08e4c403          	lbu	s0,142(s1)
4001a3c4:	47a5                	li	a5,9
4001a3c6:	0522                	slli	a0,a0,0x8
4001a3c8:	02f40433          	mul	s0,s0,a5
4001a3cc:	0904c783          	lbu	a5,144(s1)
4001a3d0:	00156913          	ori	s2,a0,1
4001a3d4:	943e                	add	s0,s0,a5
4001a3d6:	3ff1f7b7          	lui	a5,0x3ff1f
4001a3da:	eac7c983          	lbu	s3,-340(a5) # 3ff1eeac <rwip_coex_cfg>
4001a3de:	0ff47413          	zext.b	s0,s0
4001a3e2:	00899a13          	slli	s4,s3,0x8
4001a3e6:	0019fa93          	andi	s5,s3,1
4001a3ea:	200a7a13          	andi	s4,s4,512
4001a3ee:	0924c783          	lbu	a5,146(s1)
4001a3f2:	c39d                	beqz	a5,4001a418 <r_lld_con_tx+0x84>
4001a3f4:	3fce0b37          	lui	s6,0x3fce0
4001a3f8:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
4001a3fc:	6c05                	lui	s8,0x1
4001a3fe:	400c0513          	addi	a0,s8,1024 # 1400 <RvExcFrameSize+0x1370>
4001a402:	0bc7a783          	lw	a5,188(a5)
4001a406:	9782                	jalr	a5
4001a408:	47b9                	li	a5,14
4001a40a:	02f40433          	mul	s0,s0,a5
4001a40e:	9522                	add	a0,a0,s0
4001a410:	00055783          	lhu	a5,0(a0)
4001a414:	83bd                	srli	a5,a5,0xf
4001a416:	eb9d                	bnez	a5,4001a44c <r_lld_con_tx+0xb8>
4001a418:	0924c703          	lbu	a4,146(s1)
4001a41c:	08449783          	lh	a5,132(s1)
4001a420:	40f6                	lw	ra,92(sp)
4001a422:	00e03733          	snez	a4,a4
4001a426:	4466                	lw	s0,88(sp)
4001a428:	9bdd                	andi	a5,a5,-9
4001a42a:	070e                	slli	a4,a4,0x3
4001a42c:	8fd9                	or	a5,a5,a4
4001a42e:	08f49223          	sh	a5,132(s1)
4001a432:	4946                	lw	s2,80(sp)
4001a434:	44d6                	lw	s1,84(sp)
4001a436:	49b6                	lw	s3,76(sp)
4001a438:	4a26                	lw	s4,72(sp)
4001a43a:	4a96                	lw	s5,68(sp)
4001a43c:	4b06                	lw	s6,64(sp)
4001a43e:	5bf2                	lw	s7,60(sp)
4001a440:	5c62                	lw	s8,56(sp)
4001a442:	5cd2                	lw	s9,52(sp)
4001a444:	5d42                	lw	s10,48(sp)
4001a446:	5db2                	lw	s11,44(sp)
4001a448:	6125                	addi	sp,sp,96
4001a44a:	8082                	ret
4001a44c:	f80b2783          	lw	a5,-128(s6)
4001a450:	400c0513          	addi	a0,s8,1024
4001a454:	00240b93          	addi	s7,s0,2
4001a458:	0bc7a783          	lw	a5,188(a5)
4001a45c:	0411                	addi	s0,s0,4
4001a45e:	9782                	jalr	a5
4001a460:	f80b2783          	lw	a5,-128(s6)
4001a464:	955e                	add	a0,a0,s7
4001a466:	00055d03          	lhu	s10,0(a0)
4001a46a:	0bc7a783          	lw	a5,188(a5)
4001a46e:	400c0513          	addi	a0,s8,1024
4001a472:	003d7d13          	andi	s10,s10,3
4001a476:	9782                	jalr	a5
4001a478:	942a                	add	s0,s0,a0
4001a47a:	00045c83          	lhu	s9,0(s0)
4001a47e:	0cc2                	slli	s9,s9,0x10
4001a480:	010cdc93          	srli	s9,s9,0x10
4001a484:	200d0a63          	beqz	s10,4001a698 <r_lld_con_tx+0x304>
4001a488:	4789                	li	a5,2
4001a48a:	03a7fa63          	bgeu	a5,s10,4001a4be <r_lld_con_tx+0x12a>
4001a48e:	478d                	li	a5,3
4001a490:	20fd1463          	bne	s10,a5,4001a698 <r_lld_con_tx+0x304>
4001a494:	3fce07b7          	lui	a5,0x3fce0
4001a498:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001a49c:	8566                	mv	a0,s9
4001a49e:	0f87a783          	lw	a5,248(a5)
4001a4a2:	9782                	jalr	a5
4001a4a4:	3fce07b7          	lui	a5,0x3fce0
4001a4a8:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
4001a4ac:	0ff00613          	li	a2,255
4001a4b0:	85ca                	mv	a1,s2
4001a4b2:	0e47a783          	lw	a5,228(a5)
4001a4b6:	20c00513          	li	a0,524
4001a4ba:	9782                	jalr	a5
4001a4bc:	a04d                	j	4001a55e <r_lld_con_tx+0x1ca>
4001a4be:	f80b2783          	lw	a5,-128(s6)
4001a4c2:	400c0513          	addi	a0,s8,1024
4001a4c6:	0bc7a783          	lw	a5,188(a5)
4001a4ca:	9782                	jalr	a5
4001a4cc:	955e                	add	a0,a0,s7
4001a4ce:	00055403          	lhu	s0,0(a0)
4001a4d2:	4791                	li	a5,4
4001a4d4:	8021                	srli	s0,s0,0x8
4001a4d6:	0887f363          	bgeu	a5,s0,4001a55c <r_lld_con_tx+0x1c8>
4001a4da:	0844d783          	lhu	a5,132(s1)
4001a4de:	0407f793          	andi	a5,a5,64
4001a4e2:	c781                	beqz	a5,4001a4ea <r_lld_con_tx+0x156>
4001a4e4:	1471                	addi	s0,s0,-4
4001a4e6:	0442                	slli	s0,s0,0x10
4001a4e8:	8041                	srli	s0,s0,0x10
4001a4ea:	0284ac03          	lw	s8,40(s1)
4001a4ee:	000c1d63          	bnez	s8,4001a508 <r_lld_con_tx+0x174>
4001a4f2:	f80b2783          	lw	a5,-128(s6)
4001a4f6:	3ff1b5b7          	lui	a1,0x3ff1b
4001a4fa:	70600613          	li	a2,1798
4001a4fe:	479c                	lw	a5,8(a5)
4001a500:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a504:	4501                	li	a0,0
4001a506:	9782                	jalr	a5
4001a508:	006c5783          	lhu	a5,6(s8)
4001a50c:	004c5703          	lhu	a4,4(s8)
4001a510:	9466                	add	s0,s0,s9
4001a512:	3ff7f793          	andi	a5,a5,1023
4001a516:	97ba                	add	a5,a5,a4
4001a518:	04f44363          	blt	s0,a5,4001a55e <r_lld_con_tx+0x1ca>
4001a51c:	3fce0437          	lui	s0,0x3fce0
4001a520:	f8842783          	lw	a5,-120(s0) # 3fcdff88 <r_modules_funcs_p>
4001a524:	02848513          	addi	a0,s1,40
4001a528:	43bc                	lw	a5,64(a5)
4001a52a:	9782                	jalr	a5
4001a52c:	589c                	lw	a5,48(s1)
4001a52e:	01879463          	bne	a5,s8,4001a536 <r_lld_con_tx+0x1a2>
4001a532:	0204a823          	sw	zero,48(s1)
4001a536:	3fce07b7          	lui	a5,0x3fce0
4001a53a:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001a53e:	004c5503          	lhu	a0,4(s8)
4001a542:	0d07a783          	lw	a5,208(a5)
4001a546:	9782                	jalr	a5
4001a548:	f8842783          	lw	a5,-120(s0)
4001a54c:	0ff00613          	li	a2,255
4001a550:	85ca                	mv	a1,s2
4001a552:	0e47a783          	lw	a5,228(a5)
4001a556:	20e00513          	li	a0,526
4001a55a:	b785                	j	4001a4ba <r_lld_con_tx+0x126>
4001a55c:	f459                	bnez	s0,4001a4ea <r_lld_con_tx+0x156>
4001a55e:	f80b2783          	lw	a5,-128(s6)
4001a562:	6c05                	lui	s8,0x1
4001a564:	400c0513          	addi	a0,s8,1024 # 1400 <RvExcFrameSize+0x1370>
4001a568:	0bc7a783          	lw	a5,188(a5)
4001a56c:	9782                	jalr	a5
4001a56e:	955e                	add	a0,a0,s7
4001a570:	00055403          	lhu	s0,0(a0)
4001a574:	f80b2783          	lw	a5,-128(s6)
4001a578:	400c0513          	addi	a0,s8,1024
4001a57c:	0442                	slli	s0,s0,0x10
4001a57e:	0bc7a783          	lw	a5,188(a5)
4001a582:	8041                	srli	s0,s0,0x10
4001a584:	983d                	andi	s0,s0,-17
4001a586:	9782                	jalr	a5
4001a588:	0442                	slli	s0,s0,0x10
4001a58a:	955e                	add	a0,a0,s7
4001a58c:	8041                	srli	s0,s0,0x10
4001a58e:	00851023          	sh	s0,0(a0)
4001a592:	0924c783          	lbu	a5,146(s1)
4001a596:	17fd                	addi	a5,a5,-1
4001a598:	0ff7f793          	zext.b	a5,a5
4001a59c:	08f48923          	sb	a5,146(s1)
4001a5a0:	efe9                	bnez	a5,4001a67a <r_lld_con_tx+0x2e6>
4001a5a2:	f80b2783          	lw	a5,-128(s6)
4001a5a6:	08e4c583          	lbu	a1,142(s1)
4001a5aa:	00010f23          	sb	zero,30(sp)
4001a5ae:	0bc7a783          	lw	a5,188(a5)
4001a5b2:	00010fa3          	sb	zero,31(sp)
4001a5b6:	40000513          	li	a0,1024
4001a5ba:	c62e                	sw	a1,12(sp)
4001a5bc:	9782                	jalr	a5
4001a5be:	45b2                	lw	a1,12(sp)
4001a5c0:	05a00b93          	li	s7,90
4001a5c4:	3fce07b7          	lui	a5,0x3fce0
4001a5c8:	03758bb3          	mul	s7,a1,s7
4001a5cc:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
4001a5d0:	01f10693          	addi	a3,sp,31
4001a5d4:	01e10613          	addi	a2,sp,30
4001a5d8:	1e07a783          	lw	a5,480(a5)
4001a5dc:	00699c93          	slli	s9,s3,0x6
4001a5e0:	00aa9d13          	slli	s10,s5,0xa
4001a5e4:	100cfc93          	andi	s9,s9,256
4001a5e8:	955e                	add	a0,a0,s7
4001a5ea:	00055503          	lhu	a0,0(a0)
4001a5ee:	897d                	andi	a0,a0,31
4001a5f0:	9782                	jalr	a5
4001a5f2:	f80b2783          	lw	a5,-128(s6)
4001a5f6:	40000513          	li	a0,1024
4001a5fa:	01e14403          	lbu	s0,30(sp)
4001a5fe:	0bc7a783          	lw	a5,188(a5)
4001a602:	01f14d83          	lbu	s11,31(sp)
4001a606:	041e                	slli	s0,s0,0x7
4001a608:	9782                	jalr	a5
4001a60a:	955e                	add	a0,a0,s7
4001a60c:	00055c03          	lhu	s8,0(a0)
4001a610:	f7f47793          	andi	a5,s0,-129
4001a614:	01fc7c13          	andi	s8,s8,31
4001a618:	cf81                	beqz	a5,4001a630 <r_lld_con_tx+0x29c>
4001a61a:	f80b2783          	lw	a5,-128(s6)
4001a61e:	3ff1b5b7          	lui	a1,0x3ff1b
4001a622:	04200613          	li	a2,66
4001a626:	479c                	lw	a5,8(a5)
4001a628:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a62c:	4501                	li	a0,0
4001a62e:	9782                	jalr	a5
4001a630:	0d9a                	slli	s11,s11,0x6
4001a632:	fbfdf793          	andi	a5,s11,-65
4001a636:	cf81                	beqz	a5,4001a64e <r_lld_con_tx+0x2ba>
4001a638:	f80b2783          	lw	a5,-128(s6)
4001a63c:	3ff1b5b7          	lui	a1,0x3ff1b
4001a640:	04300613          	li	a2,67
4001a644:	479c                	lw	a5,8(a5)
4001a646:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a64a:	4501                	li	a0,0
4001a64c:	9782                	jalr	a5
4001a64e:	f80b2783          	lw	a5,-128(s6)
4001a652:	01b46433          	or	s0,s0,s11
4001a656:	01a46433          	or	s0,s0,s10
4001a65a:	01446433          	or	s0,s0,s4
4001a65e:	0bc7a783          	lw	a5,188(a5)
4001a662:	01946433          	or	s0,s0,s9
4001a666:	01846433          	or	s0,s0,s8
4001a66a:	40000513          	li	a0,1024
4001a66e:	9782                	jalr	a5
4001a670:	0442                	slli	s0,s0,0x10
4001a672:	955e                	add	a0,a0,s7
4001a674:	8041                	srli	s0,s0,0x10
4001a676:	00851023          	sh	s0,0(a0)
4001a67a:	08e4c783          	lbu	a5,142(s1)
4001a67e:	4725                	li	a4,9
4001a680:	0904c403          	lbu	s0,144(s1)
4001a684:	02e787b3          	mul	a5,a5,a4
4001a688:	0405                	addi	s0,s0,1
4001a68a:	8805                	andi	s0,s0,1
4001a68c:	08848823          	sb	s0,144(s1)
4001a690:	943e                	add	s0,s0,a5
4001a692:	0ff47413          	zext.b	s0,s0
4001a696:	bba1                	j	4001a3ee <r_lld_con_tx+0x5a>
4001a698:	f80b2783          	lw	a5,-128(s6)
4001a69c:	3ff1b5b7          	lui	a1,0x3ff1b
4001a6a0:	72600613          	li	a2,1830
4001a6a4:	479c                	lw	a5,8(a5)
4001a6a6:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a6aa:	4501                	li	a0,0
4001a6ac:	9782                	jalr	a5
4001a6ae:	bd45                	j	4001a55e <r_lld_con_tx+0x1ca>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001964c <r_lld_con_cleanup>:
4001964c:	715d                	addi	sp,sp,-80
4001964e:	3fce06b7          	lui	a3,0x3fce0
40019652:	c0ca                	sw	s2,64(sp)
40019654:	c9c68793          	addi	a5,a3,-868 # 3fcdfc9c <lld_con_env>
40019658:	00251913          	slli	s2,a0,0x2
4001965c:	97ca                	add	a5,a5,s2
4001965e:	d462                	sw	s8,40(sp)
40019660:	0007ac03          	lw	s8,0(a5)
40019664:	c9c68793          	addi	a5,a3,-868
40019668:	c686                	sw	ra,76(sp)
4001966a:	c4a2                	sw	s0,72(sp)
4001966c:	c2a6                	sw	s1,68(sp)
4001966e:	de4e                	sw	s3,60(sp)
40019670:	dc52                	sw	s4,56(sp)
40019672:	da56                	sw	s5,52(sp)
40019674:	d85a                	sw	s6,48(sp)
40019676:	d65e                	sw	s7,44(sp)
40019678:	d266                	sw	s9,36(sp)
4001967a:	d06a                	sw	s10,32(sp)
4001967c:	ce6e                	sw	s11,28(sp)
4001967e:	c43e                	sw	a5,8(sp)
40019680:	1c0c0463          	beqz	s8,40019848 <r_lld_con_cleanup+0x1fc>
40019684:	8a32                	mv	s4,a2
40019686:	84aa                	mv	s1,a0
40019688:	3fce0437          	lui	s0,0x3fce0
4001968c:	e5b5                	bnez	a1,400196f8 <r_lld_con_cleanup+0xac>
4001968e:	3fce07b7          	lui	a5,0x3fce0
40019692:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40019696:	85a6                	mv	a1,s1
40019698:	4511                	li	a0,4
4001969a:	7307a783          	lw	a5,1840(a5)
4001969e:	9782                	jalr	a5
400196a0:	47a2                	lw	a5,8(sp)
400196a2:	993e                	add	s2,s2,a5
400196a4:	f8842783          	lw	a5,-120(s0) # 3fcdff88 <r_modules_funcs_p>
400196a8:	00092503          	lw	a0,0(s2)
400196ac:	1107a783          	lw	a5,272(a5)
400196b0:	9782                	jalr	a5
400196b2:	3fce07b7          	lui	a5,0x3fce0
400196b6:	ed878793          	addi	a5,a5,-296 # 3fcdfed8 <g_event_empty>
400196ba:	97a6                	add	a5,a5,s1
400196bc:	00078023          	sb	zero,0(a5)
400196c0:	f8842783          	lw	a5,-120(s0)
400196c4:	00092023          	sw	zero,0(s2)
400196c8:	8526                	mv	a0,s1
400196ca:	2007a783          	lw	a5,512(a5)
400196ce:	9782                	jalr	a5
400196d0:	f8842783          	lw	a5,-120(s0)
400196d4:	4426                	lw	s0,72(sp)
400196d6:	40b6                	lw	ra,76(sp)
400196d8:	4906                	lw	s2,64(sp)
400196da:	59f2                	lw	s3,60(sp)
400196dc:	5a62                	lw	s4,56(sp)
400196de:	5ad2                	lw	s5,52(sp)
400196e0:	5b42                	lw	s6,48(sp)
400196e2:	5bb2                	lw	s7,44(sp)
400196e4:	5c22                	lw	s8,40(sp)
400196e6:	5c92                	lw	s9,36(sp)
400196e8:	5d02                	lw	s10,32(sp)
400196ea:	4df2                	lw	s11,28(sp)
400196ec:	1d87a303          	lw	t1,472(a5)
400196f0:	8526                	mv	a0,s1
400196f2:	4496                	lw	s1,68(sp)
400196f4:	6161                	addi	sp,sp,80
400196f6:	8302                	jr	t1
400196f8:	f8842783          	lw	a5,-120(s0)
400196fc:	00851993          	slli	s3,a0,0x8
40019700:	0019e993          	ori	s3,s3,1
40019704:	0c87a783          	lw	a5,200(a5)
40019708:	4685                	li	a3,1
4001970a:	0ff00613          	li	a2,255
4001970e:	85ce                	mv	a1,s3
40019710:	21200513          	li	a0,530
40019714:	9782                	jalr	a5
40019716:	01450023          	sb	s4,0(a0)
4001971a:	f8842783          	lw	a5,-120(s0)
4001971e:	028c0b13          	addi	s6,s8,40
40019722:	6a05                	lui	s4,0x1
40019724:	0e07a783          	lw	a5,224(a5)
40019728:	3fce0cb7          	lui	s9,0x3fce0
4001972c:	400a0a13          	addi	s4,s4,1024 # 1400 <RvExcFrameSize+0x1370>
40019730:	9782                	jalr	a5
40019732:	f8842783          	lw	a5,-120(s0)
40019736:	855a                	mv	a0,s6
40019738:	3ff1bbb7          	lui	s7,0x3ff1b
4001973c:	43bc                	lw	a5,64(a5)
4001973e:	4d09                	li	s10,2
40019740:	3fce0db7          	lui	s11,0x3fce0
40019744:	9782                	jalr	a5
40019746:	8aaa                	mv	s5,a0
40019748:	092c4783          	lbu	a5,146(s8)
4001974c:	efb1                	bnez	a5,400197a8 <r_lld_con_cleanup+0x15c>
4001974e:	024c2783          	lw	a5,36(s8)
40019752:	3fce0bb7          	lui	s7,0x3fce0
40019756:	cb81                	beqz	a5,40019766 <r_lld_con_cleanup+0x11a>
40019758:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
4001975c:	0047d503          	lhu	a0,4(a5)
40019760:	0f872703          	lw	a4,248(a4)
40019764:	9702                	jalr	a4
40019766:	3fce0a37          	lui	s4,0x3fce0
4001976a:	96ca0a13          	addi	s4,s4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
4001976e:	f8cba783          	lw	a5,-116(s7)
40019772:	f00a8ee3          	beqz	s5,4001968e <r_lld_con_cleanup+0x42>
40019776:	0d07a783          	lw	a5,208(a5)
4001977a:	004ad503          	lhu	a0,4(s5)
4001977e:	9782                	jalr	a5
40019780:	041a4783          	lbu	a5,65(s4)
40019784:	cb99                	beqz	a5,4001979a <r_lld_con_cleanup+0x14e>
40019786:	f8842783          	lw	a5,-120(s0)
4001978a:	0ff00613          	li	a2,255
4001978e:	85ce                	mv	a1,s3
40019790:	0e47a783          	lw	a5,228(a5)
40019794:	20e00513          	li	a0,526
40019798:	9782                	jalr	a5
4001979a:	f8842783          	lw	a5,-120(s0)
4001979e:	855a                	mv	a0,s6
400197a0:	43bc                	lw	a5,64(a5)
400197a2:	9782                	jalr	a5
400197a4:	8aaa                	mv	s5,a0
400197a6:	b7e1                	j	4001976e <r_lld_con_cleanup+0x122>
400197a8:	08ec4783          	lbu	a5,142(s8)
400197ac:	4725                	li	a4,9
400197ae:	090c4603          	lbu	a2,144(s8)
400197b2:	02e787b3          	mul	a5,a5,a4
400197b6:	8552                	mv	a0,s4
400197b8:	97b2                	add	a5,a5,a2
400197ba:	f80ca603          	lw	a2,-128(s9) # 3fcdff80 <r_plf_funcs_p>
400197be:	0ff7f793          	zext.b	a5,a5
400197c2:	c63e                	sw	a5,12(sp)
400197c4:	0bc62603          	lw	a2,188(a2)
400197c8:	9602                	jalr	a2
400197ca:	47b2                	lw	a5,12(sp)
400197cc:	4739                	li	a4,14
400197ce:	02e787b3          	mul	a5,a5,a4
400197d2:	00278613          	addi	a2,a5,2
400197d6:	9532                	add	a0,a0,a2
400197d8:	00055603          	lhu	a2,0(a0)
400197dc:	c63e                	sw	a5,12(sp)
400197de:	8a0d                	andi	a2,a2,3
400197e0:	ce31                	beqz	a2,4001983c <r_lld_con_cleanup+0x1f0>
400197e2:	04cd7163          	bgeu	s10,a2,40019824 <r_lld_con_cleanup+0x1d8>
400197e6:	458d                	li	a1,3
400197e8:	04b61a63          	bne	a2,a1,4001983c <r_lld_con_cleanup+0x1f0>
400197ec:	f80ca603          	lw	a2,-128(s9)
400197f0:	8552                	mv	a0,s4
400197f2:	0bc62603          	lw	a2,188(a2)
400197f6:	9602                	jalr	a2
400197f8:	47b2                	lw	a5,12(sp)
400197fa:	0791                	addi	a5,a5,4
400197fc:	97aa                	add	a5,a5,a0
400197fe:	0007d503          	lhu	a0,0(a5)
40019802:	f8cda783          	lw	a5,-116(s11) # 3fcdff8c <r_ip_funcs_p>
40019806:	0f87a783          	lw	a5,248(a5)
4001980a:	9782                	jalr	a5
4001980c:	024c2783          	lw	a5,36(s8)
40019810:	cb91                	beqz	a5,40019824 <r_lld_con_cleanup+0x1d8>
40019812:	f80ca783          	lw	a5,-128(s9)
40019816:	3dc00613          	li	a2,988
4001981a:	479c                	lw	a5,8(a5)
4001981c:	dccb8593          	addi	a1,s7,-564
40019820:	4501                	li	a0,0
40019822:	9782                	jalr	a5
40019824:	092c4783          	lbu	a5,146(s8)
40019828:	17fd                	addi	a5,a5,-1
4001982a:	08fc0923          	sb	a5,146(s8)
4001982e:	090c4783          	lbu	a5,144(s8)
40019832:	0785                	addi	a5,a5,1
40019834:	8b85                	andi	a5,a5,1
40019836:	08fc0823          	sb	a5,144(s8)
4001983a:	b739                	j	40019748 <r_lld_con_cleanup+0xfc>
4001983c:	f80ca783          	lw	a5,-128(s9)
40019840:	3e500613          	li	a2,997
40019844:	479c                	lw	a5,8(a5)
40019846:	bfd9                	j	4001981c <r_lld_con_cleanup+0x1d0>
40019848:	40b6                	lw	ra,76(sp)
4001984a:	4426                	lw	s0,72(sp)
4001984c:	4496                	lw	s1,68(sp)
4001984e:	4906                	lw	s2,64(sp)
40019850:	59f2                	lw	s3,60(sp)
40019852:	5a62                	lw	s4,56(sp)
40019854:	5ad2                	lw	s5,52(sp)
40019856:	5b42                	lw	s6,48(sp)
40019858:	5bb2                	lw	s7,44(sp)
4001985a:	5c22                	lw	s8,40(sp)
4001985c:	5c92                	lw	s9,36(sp)
4001985e:	5d02                	lw	s10,32(sp)
40019860:	4df2                	lw	s11,28(sp)
40019862:	6161                	addi	sp,sp,80
40019864:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40006976 <r_emi_get_mem_addr_by_offset>:
40006976:	1101                	addi	sp,sp,-32
40006978:	c84a                	sw	s2,16(sp)
4000697a:	c64e                	sw	s3,12(sp)
4000697c:	ce06                	sw	ra,28(sp)
4000697e:	cc22                	sw	s0,24(sp)
40006980:	ca26                	sw	s1,20(sp)
40006982:	c452                	sw	s4,8(sp)
40006984:	00a55913          	srli	s2,a0,0xa
40006988:	03200793          	li	a5,50
4000698c:	89aa                	mv	s3,a0
4000698e:	0127ff63          	bgeu	a5,s2,400069ac <r_emi_get_mem_addr_by_offset+0x36>
40006992:	3fce07b7          	lui	a5,0x3fce0
40006996:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4000699a:	3ff1a637          	lui	a2,0x3ff1a
4000699e:	09f00693          	li	a3,159
400069a2:	47dc                	lw	a5,12(a5)
400069a4:	53060613          	addi	a2,a2,1328 # 3ff1a530 <CSWTCH.72+0x204>
400069a8:	85ca                	mv	a1,s2
400069aa:	9782                	jalr	a5
400069ac:	3ff1f7b7          	lui	a5,0x3ff1f
400069b0:	51878793          	addi	a5,a5,1304 # 3ff1f518 <em_base_reg_lut>
400069b4:	00291493          	slli	s1,s2,0x2
400069b8:	94be                	add	s1,s1,a5
400069ba:	0004ca03          	lbu	s4,0(s1)
400069be:	03700793          	li	a5,55
400069c2:	0347f063          	bgeu	a5,s4,400069e2 <r_emi_get_mem_addr_by_offset+0x6c>
400069c6:	3fce07b7          	lui	a5,0x3fce0
400069ca:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
400069ce:	6609                	lui	a2,0x2
400069d0:	3ff1a5b7          	lui	a1,0x3ff1a
400069d4:	479c                	lw	a5,8(a5)
400069d6:	7b960613          	addi	a2,a2,1977 # 27b9 <RvExcFrameSize+0x2729>
400069da:	53058593          	addi	a1,a1,1328 # 3ff1a530 <CSWTCH.72+0x204>
400069de:	4501                	li	a0,0
400069e0:	9782                	jalr	a5
400069e2:	02f00793          	li	a5,47
400069e6:	1800c437          	lui	s0,0x1800c
400069ea:	0b47c163          	blt	a5,s4,40006a8c <r_emi_get_mem_addr_by_offset+0x116>
400069ee:	48140413          	addi	s0,s0,1153 # 1800c481 <RvExcFrameSize+0x1800c3f1>
400069f2:	9452                	add	s0,s0,s4
400069f4:	040a                	slli	s0,s0,0x2
400069f6:	4008                	lw	a0,0(s0)
400069f8:	0024d583          	lhu	a1,2(s1)
400069fc:	8149                	srli	a0,a0,0x12
400069fe:	050a                	slli	a0,a0,0x2
40006a00:	00a58e63          	beq	a1,a0,40006a1c <r_emi_get_mem_addr_by_offset+0xa6>
40006a04:	3fce07b7          	lui	a5,0x3fce0
40006a08:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40006a0c:	3ff1a637          	lui	a2,0x3ff1a
40006a10:	0a400693          	li	a3,164
40006a14:	47dc                	lw	a5,12(a5)
40006a16:	53060613          	addi	a2,a2,1328 # 3ff1a530 <CSWTCH.72+0x204>
40006a1a:	9782                	jalr	a5
40006a1c:	0024d483          	lhu	s1,2(s1)
40006a20:	409984b3          	sub	s1,s3,s1
40006a24:	0204d063          	bgez	s1,40006a44 <r_emi_get_mem_addr_by_offset+0xce>
40006a28:	3fce07b7          	lui	a5,0x3fce0
40006a2c:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40006a30:	3ff1a637          	lui	a2,0x3ff1a
40006a34:	0a700693          	li	a3,167
40006a38:	47dc                	lw	a5,12(a5)
40006a3a:	53060613          	addi	a2,a2,1328 # 3ff1a530 <CSWTCH.72+0x204>
40006a3e:	85ca                	mv	a1,s2
40006a40:	8526                	mv	a0,s1
40006a42:	9782                	jalr	a5
40006a44:	03700793          	li	a5,55
40006a48:	0347f063          	bgeu	a5,s4,40006a68 <r_emi_get_mem_addr_by_offset+0xf2>
40006a4c:	3fce07b7          	lui	a5,0x3fce0
40006a50:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40006a54:	6609                	lui	a2,0x2
40006a56:	3ff1a5b7          	lui	a1,0x3ff1a
40006a5a:	479c                	lw	a5,8(a5)
40006a5c:	7c860613          	addi	a2,a2,1992 # 27c8 <RvExcFrameSize+0x2738>
40006a60:	53058593          	addi	a1,a1,1328 # 3ff1a530 <CSWTCH.72+0x204>
40006a64:	4501                	li	a0,0
40006a66:	9782                	jalr	a5
40006a68:	4008                	lw	a0,0(s0)
40006a6a:	001007b7          	lui	a5,0x100
40006a6e:	17f1                	addi	a5,a5,-4 # ffffc <RvExcFrameSize+0xfff6c>
40006a70:	40f2                	lw	ra,28(sp)
40006a72:	4462                	lw	s0,24(sp)
40006a74:	050a                	slli	a0,a0,0x2
40006a76:	8d7d                	and	a0,a0,a5
40006a78:	3fc007b7          	lui	a5,0x3fc00
40006a7c:	8d5d                	or	a0,a0,a5
40006a7e:	9526                	add	a0,a0,s1
40006a80:	4942                	lw	s2,16(sp)
40006a82:	44d2                	lw	s1,20(sp)
40006a84:	49b2                	lw	s3,12(sp)
40006a86:	4a22                	lw	s4,8(sp)
40006a88:	6105                	addi	sp,sp,32
40006a8a:	8082                	ret
40006a8c:	48840413          	addi	s0,s0,1160
40006a90:	b78d                	j	400069f2 <r_emi_get_mem_addr_by_offset+0x7c>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001a04e <r_lld_con_rx_sync_time_update>:
4001a04e:	3fce07b7          	lui	a5,0x3fce0
4001a052:	f9c7a783          	lw	a5,-100(a5) # 3fcdff9c <p_lld_env>
4001a056:	1101                	addi	sp,sp,-32
4001a058:	cc22                	sw	s0,24(sp)
4001a05a:	c84a                	sw	s2,16(sp)
4001a05c:	c64e                	sw	s3,12(sp)
4001a05e:	ce06                	sw	ra,28(sp)
4001a060:	ca26                	sw	s1,20(sp)
4001a062:	c452                	sw	s4,8(sp)
4001a064:	c256                	sw	s5,4(sp)
4001a066:	0d87ca03          	lbu	s4,216(a5)
4001a06a:	0845d783          	lhu	a5,132(a1)
4001a06e:	892a                	mv	s2,a0
4001a070:	89ae                	mv	s3,a1
4001a072:	8b85                	andi	a5,a5,1
4001a074:	4401                	li	s0,0
4001a076:	cfb9                	beqz	a5,4001a0d4 <r_lld_con_rx_sync_time_update+0x86>
4001a078:	44d1                	li	s1,20
4001a07a:	029a04b3          	mul	s1,s4,s1
4001a07e:	3fce0ab7          	lui	s5,0x3fce0
4001a082:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
4001a086:	6505                	lui	a0,0x1
4001a088:	0bc7a783          	lw	a5,188(a5)
4001a08c:	9782                	jalr	a5
4001a08e:	00a48793          	addi	a5,s1,10
4001a092:	953e                	add	a0,a0,a5
4001a094:	00055403          	lhu	s0,0(a0) # 1000 <RvExcFrameSize+0xf70>
4001a098:	77fd                	lui	a5,0xfffff
4001a09a:	0442                	slli	s0,s0,0x10
4001a09c:	8041                	srli	s0,s0,0x10
4001a09e:	8fe1                	and	a5,a5,s0
4001a0a0:	cf81                	beqz	a5,4001a0b8 <r_lld_con_rx_sync_time_update+0x6a>
4001a0a2:	f80aa783          	lw	a5,-128(s5)
4001a0a6:	3ff1b5b7          	lui	a1,0x3ff1b
4001a0aa:	3e500613          	li	a2,997
4001a0ae:	479c                	lw	a5,8(a5)
4001a0b0:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a0b4:	4501                	li	a0,0
4001a0b6:	9782                	jalr	a5
4001a0b8:	f80aa783          	lw	a5,-128(s5)
4001a0bc:	6505                	lui	a0,0x1
4001a0be:	04a1                	addi	s1,s1,8
4001a0c0:	0bc7a783          	lw	a5,188(a5) # fffff0bc <SPIMEM0+0x9fffc0bc>
4001a0c4:	0442                	slli	s0,s0,0x10
4001a0c6:	9782                	jalr	a5
4001a0c8:	94aa                	add	s1,s1,a0
4001a0ca:	0004d783          	lhu	a5,0(s1)
4001a0ce:	8c5d                	or	s0,s0,a5
4001a0d0:	0489a823          	sw	s0,80(s3)
4001a0d4:	0849d783          	lhu	a5,132(s3)
4001a0d8:	1007f713          	andi	a4,a5,256
4001a0dc:	12071363          	bnez	a4,4001a202 <r_lld_con_rx_sync_time_update+0x1b4>
4001a0e0:	1007e713          	ori	a4,a5,256
4001a0e4:	08e99223          	sh	a4,132(s3)
4001a0e8:	8b85                	andi	a5,a5,1
4001a0ea:	e795                	bnez	a5,4001a116 <r_lld_con_rx_sync_time_update+0xc8>
4001a0ec:	0489a783          	lw	a5,72(s3)
4001a0f0:	04f9a823          	sw	a5,80(s3)
4001a0f4:	3fce07b7          	lui	a5,0x3fce0
4001a0f8:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001a0fc:	4462                	lw	s0,24(sp)
4001a0fe:	40f2                	lw	ra,28(sp)
4001a100:	44d2                	lw	s1,20(sp)
4001a102:	4a22                	lw	s4,8(sp)
4001a104:	4a92                	lw	s5,4(sp)
4001a106:	3987a303          	lw	t1,920(a5)
4001a10a:	85ce                	mv	a1,s3
4001a10c:	854a                	mv	a0,s2
4001a10e:	49b2                	lw	s3,12(sp)
4001a110:	4942                	lw	s2,16(sp)
4001a112:	6105                	addi	sp,sp,32
4001a114:	8302                	jr	t1
4001a116:	3fce0ab7          	lui	s5,0x3fce0
4001a11a:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
4001a11e:	6505                	lui	a0,0x1
4001a120:	0bc7a783          	lw	a5,188(a5)
4001a124:	9782                	jalr	a5
4001a126:	47d1                	li	a5,20
4001a128:	02fa07b3          	mul	a5,s4,a5
4001a12c:	0939c703          	lbu	a4,147(s3)
4001a130:	3fce0637          	lui	a2,0x3fce0
4001a134:	c9460613          	addi	a2,a2,-876 # 3fcdfc94 <lld_exp_sync_pos_tab>
4001a138:	07b1                	addi	a5,a5,12
4001a13a:	953e                	add	a0,a0,a5
4001a13c:	00171793          	slli	a5,a4,0x1
4001a140:	97b2                	add	a5,a5,a2
4001a142:	0007d783          	lhu	a5,0(a5)
4001a146:	00055683          	lhu	a3,0(a0) # 1000 <RvExcFrameSize+0xf70>
4001a14a:	00179613          	slli	a2,a5,0x1
4001a14e:	27000793          	li	a5,624
4001a152:	8f91                	sub	a5,a5,a2
4001a154:	3fce0637          	lui	a2,0x3fce0
4001a158:	3ff6f693          	andi	a3,a3,1023
4001a15c:	96c60613          	addi	a2,a2,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
4001a160:	8f95                	sub	a5,a5,a3
4001a162:	03c64583          	lbu	a1,60(a2)
4001a166:	07c2                	slli	a5,a5,0x10
4001a168:	83c1                	srli	a5,a5,0x10
4001a16a:	01079493          	slli	s1,a5,0x10
4001a16e:	8985                	andi	a1,a1,1
4001a170:	84c1                	srai	s1,s1,0x10
4001a172:	86d6                	mv	a3,s5
4001a174:	cd91                	beqz	a1,4001a190 <r_lld_con_rx_sync_time_update+0x142>
4001a176:	1779                	addi	a4,a4,-2
4001a178:	0ff77713          	zext.b	a4,a4
4001a17c:	4585                	li	a1,1
4001a17e:	00e5e963          	bltu	a1,a4,4001a190 <r_lld_con_rx_sync_time_update+0x142>
4001a182:	03e65703          	lhu	a4,62(a2)
4001a186:	0706                	slli	a4,a4,0x1
4001a188:	8f99                	sub	a5,a5,a4
4001a18a:	01079493          	slli	s1,a5,0x10
4001a18e:	84c1                	srai	s1,s1,0x10
4001a190:	4e148793          	addi	a5,s1,1249
4001a194:	07c2                	slli	a5,a5,0x10
4001a196:	83c1                	srli	a5,a5,0x10
4001a198:	75100713          	li	a4,1873
4001a19c:	00f77d63          	bgeu	a4,a5,4001a1b6 <r_lld_con_rx_sync_time_update+0x168>
4001a1a0:	f806a783          	lw	a5,-128(a3)
4001a1a4:	3ff1b5b7          	lui	a1,0x3ff1b
4001a1a8:	62300613          	li	a2,1571
4001a1ac:	479c                	lw	a5,8(a5)
4001a1ae:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001a1b2:	4501                	li	a0,0
4001a1b4:	9782                	jalr	a5
4001a1b6:	10000737          	lui	a4,0x10000
4001a1ba:	177d                	addi	a4,a4,-1 # fffffff <RvExcFrameSize+0xfffff6f>
4001a1bc:	0204cb63          	bltz	s1,4001a1f2 <r_lld_con_rx_sync_time_update+0x1a4>
4001a1c0:	0469c783          	lbu	a5,70(s3)
4001a1c4:	4705                	li	a4,1
4001a1c6:	00e79f63          	bne	a5,a4,4001a1e4 <r_lld_con_rx_sync_time_update+0x196>
4001a1ca:	0429c703          	lbu	a4,66(s3)
4001a1ce:	cb19                	beqz	a4,4001a1e4 <r_lld_con_rx_sync_time_update+0x196>
4001a1d0:	3fce0737          	lui	a4,0x3fce0
4001a1d4:	f8c72703          	lw	a4,-116(a4) # 3fcdff8c <r_ip_funcs_p>
4001a1d8:	04f981a3          	sb	a5,67(s3)
4001a1dc:	854a                	mv	a0,s2
4001a1de:	3d472783          	lw	a5,980(a4)
4001a1e2:	9782                	jalr	a5
4001a1e4:	06999723          	sh	s1,110(s3)
4001a1e8:	0489a423          	sw	s0,72(s3)
4001a1ec:	0489aa23          	sw	s0,84(s3)
4001a1f0:	b711                	j	4001a0f4 <r_lld_con_rx_sync_time_update+0xa6>
4001a1f2:	27148793          	addi	a5,s1,625
4001a1f6:	01079493          	slli	s1,a5,0x10
4001a1fa:	147d                	addi	s0,s0,-1
4001a1fc:	84c1                	srai	s1,s1,0x10
4001a1fe:	8c79                	and	s0,s0,a4
4001a200:	bf75                	j	4001a1bc <r_lld_con_rx_sync_time_update+0x16e>
4001a202:	40f2                	lw	ra,28(sp)
4001a204:	4462                	lw	s0,24(sp)
4001a206:	44d2                	lw	s1,20(sp)
4001a208:	4942                	lw	s2,16(sp)
4001a20a:	49b2                	lw	s3,12(sp)
4001a20c:	4a22                	lw	s4,8(sp)
4001a20e:	4a92                	lw	s5,4(sp)
4001a210:	6105                	addi	sp,sp,32
4001a212:	8082                	ret

Disassembly of section .text:
