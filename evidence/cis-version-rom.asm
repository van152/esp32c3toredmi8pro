
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40013390 <hci_rd_rem_ver_info_cmd_handler>:
40013390:	1101                	addi	sp,sp,-32
40013392:	3fce07b7          	lui	a5,0x3fce0
40013396:	ca26                	sw	s1,20(sp)
40013398:	cec78793          	addi	a5,a5,-788 # 3fcdfcec <llc_env>
4001339c:	00251493          	slli	s1,a0,0x2
400133a0:	94be                	add	s1,s1,a5
400133a2:	3fce07b7          	lui	a5,0x3fce0
400133a6:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
400133aa:	cc22                	sw	s0,24(sp)
400133ac:	c84a                	sw	s2,16(sp)
400133ae:	5f9c                	lw	a5,56(a5)
400133b0:	c64e                	sw	s3,12(sp)
400133b2:	c452                	sw	s4,8(sp)
400133b4:	ce06                	sw	ra,28(sp)
400133b6:	c256                	sw	s5,4(sp)
400133b8:	8a32                	mv	s4,a2
400133ba:	842a                	mv	s0,a0
400133bc:	0004a983          	lw	s3,0(s1)
400133c0:	9782                	jalr	a5
400133c2:	00d54783          	lbu	a5,13(a0)
400133c6:	3fce0937          	lui	s2,0x3fce0
400133ca:	4631                	li	a2,12
400133cc:	08f47063          	bgeu	s0,a5,4001344c <hci_rd_rem_ver_info_cmd_handler+0xbc>
400133d0:	409c                	lw	a5,0(s1)
400133d2:	4631                	li	a2,12
400133d4:	cfa5                	beqz	a5,4001344c <hci_rd_rem_ver_info_cmd_handler+0xbc>
400133d6:	0447c783          	lbu	a5,68(a5)
400133da:	470d                	li	a4,3
400133dc:	8b8d                	andi	a5,a5,3
400133de:	06e78763          	beq	a5,a4,4001344c <hci_rd_rem_ver_info_cmd_handler+0xbc>
400133e2:	0459c783          	lbu	a5,69(s3)
400133e6:	03a00613          	li	a2,58
400133ea:	8b89                	andi	a5,a5,2
400133ec:	e3a5                	bnez	a5,4001344c <hci_rd_rem_ver_info_cmd_handler+0xbc>
400133ee:	3fce0ab7          	lui	s5,0x3fce0
400133f2:	f88aa783          	lw	a5,-120(s5) # 3fcdff88 <r_modules_funcs_p>
400133f6:	00841613          	slli	a2,s0,0x8
400133fa:	00166613          	ori	a2,a2,1
400133fe:	0c87a783          	lw	a5,200(a5)
40013402:	46b1                	li	a3,12
40013404:	85b2                	mv	a1,a2
40013406:	10600513          	li	a0,262
4001340a:	9782                	jalr	a5
4001340c:	4789                	li	a5,2
4001340e:	00f50223          	sb	a5,4(a0)
40013412:	f8c92783          	lw	a5,-116(s2) # 3fcdff8c <r_ip_funcs_p>
40013416:	4601                	li	a2,0
40013418:	85a2                	mv	a1,s0
4001341a:	6847a783          	lw	a5,1668(a5)
4001341e:	84aa                	mv	s1,a0
40013420:	9782                	jalr	a5
40013422:	f8c92783          	lw	a5,-116(s2)
40013426:	8526                	mv	a0,s1
40013428:	62c7a783          	lw	a5,1580(a5)
4001342c:	c09c                	sw	a5,0(s1)
4001342e:	4785                	li	a5,1
40013430:	00f48423          	sb	a5,8(s1)
40013434:	f88aa783          	lw	a5,-120(s5)
40013438:	0e07a783          	lw	a5,224(a5)
4001343c:	9782                	jalr	a5
4001343e:	0459c783          	lbu	a5,69(s3)
40013442:	4601                	li	a2,0
40013444:	0027e793          	ori	a5,a5,2
40013448:	04f982a3          	sb	a5,69(s3)
4001344c:	f8c92783          	lw	a5,-116(s2)
40013450:	8522                	mv	a0,s0
40013452:	85d2                	mv	a1,s4
40013454:	6347a783          	lw	a5,1588(a5)
40013458:	9782                	jalr	a5
4001345a:	40f2                	lw	ra,28(sp)
4001345c:	4462                	lw	s0,24(sp)
4001345e:	44d2                	lw	s1,20(sp)
40013460:	4942                	lw	s2,16(sp)
40013462:	49b2                	lw	s3,12(sp)
40013464:	4a22                	lw	s4,8(sp)
40013466:	4a92                	lw	s5,4(sp)
40013468:	4501                	li	a0,0
4001346a:	6105                	addi	sp,sp,32
4001346c:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40013066 <llc_llcp_version_ind_pdu_send>:
40013066:	6785                	lui	a5,0x1
40013068:	1101                	addi	sp,sp,-32
4001306a:	90c78793          	addi	a5,a5,-1780 # 90c <RvExcFrameSize+0x87c>
4001306e:	00f11423          	sh	a5,8(sp)
40013072:	3fce07b7          	lui	a5,0x3fce0
40013076:	9a07d783          	lhu	a5,-1632(a5) # 3fcdf9a0 <sdk_cfg_priv_opts+0x34>
4001307a:	ce06                	sw	ra,28(sp)
4001307c:	002c                	addi	a1,sp,8
4001307e:	00f11523          	sh	a5,10(sp)
40013082:	47d9                	li	a5,22
40013084:	00f11623          	sh	a5,12(sp)
40013088:	3fce07b7          	lui	a5,0x3fce0
4001308c:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40013090:	4601                	li	a2,0
40013092:	5b47a783          	lw	a5,1460(a5)
40013096:	9782                	jalr	a5
40013098:	40f2                	lw	ra,28(sp)
4001309a:	6105                	addi	sp,sp,32
4001309c:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001309e <r_llc_hci_version_info_send>:
4001309e:	3fce07b7          	lui	a5,0x3fce0
400130a2:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
400130a6:	1141                	addi	sp,sp,-16
400130a8:	c226                	sw	s1,4(sp)
400130aa:	0c87a783          	lw	a5,200(a5)
400130ae:	c04a                	sw	s2,0(sp)
400130b0:	84ae                	mv	s1,a1
400130b2:	892a                	mv	s2,a0
400130b4:	85aa                	mv	a1,a0
400130b6:	6505                	lui	a0,0x1
400130b8:	c422                	sw	s0,8(sp)
400130ba:	c606                	sw	ra,12(sp)
400130bc:	8432                	mv	s0,a2
400130be:	46a9                	li	a3,10
400130c0:	4631                	li	a2,12
400130c2:	10350513          	addi	a0,a0,259 # 1103 <RvExcFrameSize+0x1073>
400130c6:	9782                	jalr	a5
400130c8:	01251123          	sh	s2,2(a0)
400130cc:	00950023          	sb	s1,0(a0)
400130d0:	ec89                	bnez	s1,400130ea <r_llc_hci_version_info_send+0x4c>
400130d2:	00245783          	lhu	a5,2(s0)
400130d6:	00f51323          	sh	a5,6(a0)
400130da:	00445783          	lhu	a5,4(s0)
400130de:	00f51423          	sh	a5,8(a0)
400130e2:	00044783          	lbu	a5,0(s0)
400130e6:	00f50223          	sb	a5,4(a0)
400130ea:	3fce07b7          	lui	a5,0x3fce0
400130ee:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
400130f2:	4422                	lw	s0,8(sp)
400130f4:	40b2                	lw	ra,12(sp)
400130f6:	4492                	lw	s1,4(sp)
400130f8:	4902                	lw	s2,0(sp)
400130fa:	08c7a303          	lw	t1,140(a5)
400130fe:	0141                	addi	sp,sp,16
40013100:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40013306 <ll_version_ind_handler>:
40013306:	3fce0737          	lui	a4,0x3fce0
4001330a:	1141                	addi	sp,sp,-16
4001330c:	00251793          	slli	a5,a0,0x2
40013310:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
40013314:	c422                	sw	s0,8(sp)
40013316:	c226                	sw	s1,4(sp)
40013318:	c04a                	sw	s2,0(sp)
4001331a:	c606                	sw	ra,12(sp)
4001331c:	97ba                	add	a5,a5,a4
4001331e:	4380                	lw	s0,0(a5)
40013320:	0015c783          	lbu	a5,1(a1)
40013324:	3fce0937          	lui	s2,0x3fce0
40013328:	84aa                	mv	s1,a0
4001332a:	02f40c23          	sb	a5,56(s0)
4001332e:	0025d783          	lhu	a5,2(a1)
40013332:	02f41d23          	sh	a5,58(s0)
40013336:	0045d783          	lhu	a5,4(a1)
4001333a:	4581                	li	a1,0
4001333c:	02f41e23          	sh	a5,60(s0)
40013340:	04245783          	lhu	a5,66(s0)
40013344:	0047e793          	ori	a5,a5,4
40013348:	04f41123          	sh	a5,66(s0)
4001334c:	f8c92783          	lw	a5,-116(s2) # 3fcdff8c <r_ip_funcs_p>
40013350:	6787a783          	lw	a5,1656(a5)
40013354:	9782                	jalr	a5
40013356:	4789                	li	a5,2
40013358:	02f51063          	bne	a0,a5,40013378 <ll_version_ind_handler+0x72>
4001335c:	f8c92783          	lw	a5,-116(s2)
40013360:	4581                	li	a1,0
40013362:	8526                	mv	a0,s1
40013364:	6287a783          	lw	a5,1576(a5)
40013368:	9782                	jalr	a5
4001336a:	40b2                	lw	ra,12(sp)
4001336c:	4422                	lw	s0,8(sp)
4001336e:	4492                	lw	s1,4(sp)
40013370:	4902                	lw	s2,0(sp)
40013372:	4501                	li	a0,0
40013374:	0141                	addi	sp,sp,16
40013376:	8082                	ret
40013378:	04245783          	lhu	a5,66(s0)
4001337c:	8ba1                	andi	a5,a5,8
4001337e:	f7f5                	bnez	a5,4001336a <ll_version_ind_handler+0x64>
40013380:	8526                	mv	a0,s1
40013382:	31d5                	jal	40013066 <llc_llcp_version_ind_pdu_send>
40013384:	04245783          	lhu	a5,66(s0)
40013388:	9bdd                	andi	a5,a5,-9
4001338a:	04f41123          	sh	a5,66(s0)
4001338e:	bff1                	j	4001336a <ll_version_ind_handler+0x64>

Disassembly of section .text:
