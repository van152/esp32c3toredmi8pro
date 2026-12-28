
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385e8a <r_lld_con_tx_eco>:
40385e8a:	1101                	addi	sp,sp,-32
40385e8c:	3fce07b7          	lui	a5,0x3fce0
40385e90:	c64e                	sw	s3,12(sp)
40385e92:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385e96:	00251993          	slli	s3,a0,0x2
40385e9a:	97ce                	add	a5,a5,s3
40385e9c:	c256                	sw	s5,4(sp)
40385e9e:	0007aa83          	lw	s5,0(a5)
40385ea2:	ca26                	sw	s1,20(sp)
40385ea4:	ce06                	sw	ra,28(sp)
40385ea6:	084a9783          	lh	a5,132(s5)
40385eaa:	cc22                	sw	s0,24(sp)
40385eac:	c84a                	sw	s2,16(sp)
40385eae:	c452                	sw	s4,8(sp)
40385eb0:	c05a                	sw	s6,0(sp)
40385eb2:	08eac903          	lbu	s2,142(s5)
40385eb6:	090ac403          	lbu	s0,144(s5)
40385eba:	84aa                	mv	s1,a0
40385ebc:	0607dc63          	bgez	a5,40385f34 <r_lld_con_tx_eco+0xaa>
40385ec0:	3fce0b37          	lui	s6,0x3fce0
40385ec4:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
40385ec8:	6a05                	lui	s4,0x1
40385eca:	400a0513          	addi	a0,s4,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40385ece:	0bc7a783          	lw	a5,188(a5)
40385ed2:	9782                	jalr	a5
40385ed4:	47a5                	li	a5,9
40385ed6:	02f90933          	mul	s2,s2,a5
40385eda:	47b9                	li	a5,14
40385edc:	944a                	add	s0,s0,s2
40385ede:	0ff47413          	zext.b	s0,s0
40385ee2:	02f40433          	mul	s0,s0,a5
40385ee6:	9522                	add	a0,a0,s0
40385ee8:	00055783          	lhu	a5,0(a0)
40385eec:	83bd                	srli	a5,a5,0xf
40385eee:	c3b9                	beqz	a5,40385f34 <r_lld_con_tx_eco+0xaa>
40385ef0:	f80b2783          	lw	a5,-128(s6)
40385ef4:	400a0513          	addi	a0,s4,1024
40385ef8:	0bc7a783          	lw	a5,188(a5)
40385efc:	9782                	jalr	a5
40385efe:	9522                	add	a0,a0,s0
40385f00:	f80b2783          	lw	a5,-128(s6)
40385f04:	00055903          	lhu	s2,0(a0)
40385f08:	400a0513          	addi	a0,s4,1024
40385f0c:	0bc7a783          	lw	a5,188(a5)
40385f10:	0942                	slli	s2,s2,0x10
40385f12:	01095913          	srli	s2,s2,0x10
40385f16:	9782                	jalr	a5
40385f18:	0946                	slli	s2,s2,0x11
40385f1a:	942a                	add	s0,s0,a0
40385f1c:	01195913          	srli	s2,s2,0x11
40385f20:	01241023          	sh	s2,0(s0)
40385f24:	084ad783          	lhu	a5,132(s5)
40385f28:	800a0a13          	addi	s4,s4,-2048
40385f2c:	0147e7b3          	or	a5,a5,s4
40385f30:	08fa9223          	sh	a5,132(s5)
40385f34:	8526                	mv	a0,s1
40385f36:	ffc7b097          	auipc	ra,0xffc7b
40385f3a:	1f2080e7          	jalr	498(ra) # 40001128 <r_lld_con_tx>
40385f3e:	3fce07b7          	lui	a5,0x3fce0
40385f42:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40385f46:	6705                	lui	a4,0x1
40385f48:	97ba                	add	a5,a5,a4
40385f4a:	91c7a783          	lw	a5,-1764(a5)
40385f4e:	9782                	jalr	a5
40385f50:	954e                	add	a0,a0,s3
40385f52:	00054783          	lbu	a5,0(a0)
40385f56:	c38d                	beqz	a5,40385f78 <r_lld_con_tx_eco+0xee>
40385f58:	00254783          	lbu	a5,2(a0)
40385f5c:	ef91                	bnez	a5,40385f78 <r_lld_con_tx_eco+0xee>
40385f5e:	47a5                	li	a5,9
40385f60:	02f484b3          	mul	s1,s1,a5
40385f64:	090ac783          	lbu	a5,144(s5)
40385f68:	94be                	add	s1,s1,a5
40385f6a:	00154783          	lbu	a5,1(a0)
40385f6e:	00f49563          	bne	s1,a5,40385f78 <r_lld_con_tx_eco+0xee>
40385f72:	4785                	li	a5,1
40385f74:	00f50123          	sb	a5,2(a0)
40385f78:	40f2                	lw	ra,28(sp)
40385f7a:	4462                	lw	s0,24(sp)
40385f7c:	44d2                	lw	s1,20(sp)
40385f7e:	4942                	lw	s2,16(sp)
40385f80:	49b2                	lw	s3,12(sp)
40385f82:	4a22                	lw	s4,8(sp)
40385f84:	4a92                	lw	s5,4(sp)
40385f86:	4b02                	lw	s6,0(sp)
40385f88:	6105                	addi	sp,sp,32
40385f8a:	8082                	ret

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

4001110c <lld_llcp_tx_cfm_handler>:
4001110c:	00865513          	srli	a0,a2,0x8
40011110:	3fce0737          	lui	a4,0x3fce0
40011114:	00251793          	slli	a5,a0,0x2
40011118:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
4001111c:	1101                	addi	sp,sp,-32
4001111e:	97ba                	add	a5,a5,a4
40011120:	cc22                	sw	s0,24(sp)
40011122:	4380                	lw	s0,0(a5)
40011124:	c64e                	sw	s3,12(sp)
40011126:	ce06                	sw	ra,28(sp)
40011128:	ca26                	sw	s1,20(sp)
4001112a:	c84a                	sw	s2,16(sp)
4001112c:	0ff57993          	zext.b	s3,a0
40011130:	ec15                	bnez	s0,4001116c <lld_llcp_tx_cfm_handler+0x60>
40011132:	3fce07b7          	lui	a5,0x3fce0
40011136:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001113a:	3ff1b637          	lui	a2,0x3ff1b
4001113e:	35a00693          	li	a3,858
40011142:	47dc                	lw	a5,12(a5)
40011144:	b2860613          	addi	a2,a2,-1240 # 3ff1ab28 <llcp_pdu_handler+0x1a4>
40011148:	4581                	li	a1,0
4001114a:	9782                	jalr	a5
4001114c:	3fce07b7          	lui	a5,0x3fce0
40011150:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40011154:	854e                	mv	a0,s3
40011156:	5b87a783          	lw	a5,1464(a5)
4001115a:	9782                	jalr	a5
4001115c:	40f2                	lw	ra,28(sp)
4001115e:	4462                	lw	s0,24(sp)
40011160:	44d2                	lw	s1,20(sp)
40011162:	4942                	lw	s2,16(sp)
40011164:	49b2                	lw	s3,12(sp)
40011166:	4501                	li	a0,0
40011168:	6105                	addi	sp,sp,32
4001116a:	8082                	ret
4001116c:	3fce04b7          	lui	s1,0x3fce0
40011170:	f884a783          	lw	a5,-120(s1) # 3fcdff88 <r_modules_funcs_p>
40011174:	02840513          	addi	a0,s0,40
40011178:	43bc                	lw	a5,64(a5)
4001117a:	9782                	jalr	a5
4001117c:	415c                	lw	a5,4(a0)
4001117e:	892a                	mv	s2,a0
40011180:	c789                	beqz	a5,4001118a <lld_llcp_tx_cfm_handler+0x7e>
40011182:	00994583          	lbu	a1,9(s2)
40011186:	854e                	mv	a0,s3
40011188:	9782                	jalr	a5
4001118a:	f884a783          	lw	a5,-120(s1)
4001118e:	854a                	mv	a0,s2
40011190:	1107a783          	lw	a5,272(a5)
40011194:	9782                	jalr	a5
40011196:	04245783          	lhu	a5,66(s0)
4001119a:	9bf5                	andi	a5,a5,-3
4001119c:	04f41123          	sh	a5,66(s0)
400111a0:	b775                	j	4001114c <lld_llcp_tx_cfm_handler+0x40>

Disassembly of section .text:
