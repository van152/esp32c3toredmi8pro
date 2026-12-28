
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385536 <r_lld_con_tx_prog_new_packet_hack>:
40385536:	3fce07b7          	lui	a5,0x3fce0
4038553a:	00251713          	slli	a4,a0,0x2
4038553e:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385542:	7159                	addi	sp,sp,-112
40385544:	97ba                	add	a5,a5,a4
40385546:	c8da                	sw	s6,80(sp)
40385548:	0007ab03          	lw	s6,0(a5)
4038554c:	d0ca                	sw	s2,96(sp)
4038554e:	cece                	sw	s3,92(sp)
40385550:	084b5783          	lhu	a5,132(s6)
40385554:	ccd2                	sw	s4,88(sp)
40385556:	c0ea                	sw	s10,64(sp)
40385558:	d686                	sw	ra,108(sp)
4038555a:	d4a2                	sw	s0,104(sp)
4038555c:	d2a6                	sw	s1,100(sp)
4038555e:	cad6                	sw	s5,84(sp)
40385560:	c6de                	sw	s7,76(sp)
40385562:	c4e2                	sw	s8,72(sp)
40385564:	c2e6                	sw	s9,68(sp)
40385566:	de6e                	sw	s11,60(sp)
40385568:	c62a                	sw	a0,12(sp)
4038556a:	ce3a                	sw	a4,28(sp)
4038556c:	8bc1                	andi	a5,a5,16
4038556e:	024b2d03          	lw	s10,36(s6)
40385572:	030b2903          	lw	s2,48(s6)
40385576:	8a2e                	mv	s4,a1
40385578:	4981                	li	s3,0
4038557a:	cb99                	beqz	a5,40385590 <r_lld_con_tx_prog_new_packet_hack+0x5a>
4038557c:	00090a63          	beqz	s2,40385590 <r_lld_con_tx_prog_new_packet_hack+0x5a>
40385580:	082b5783          	lhu	a5,130(s6)
40385584:	4985                	li	s3,1
40385586:	e789                	bnez	a5,40385590 <r_lld_con_tx_prog_new_packet_hack+0x5a>
40385588:	00092983          	lw	s3,0(s2)
4038558c:	013039b3          	snez	s3,s3
40385590:	4732                	lw	a4,12(sp)
40385592:	47a5                	li	a5,9
40385594:	092b4a83          	lbu	s5,146(s6)
40385598:	02f707b3          	mul	a5,a4,a5
4038559c:	c84e                	sw	s3,16(sp)
4038559e:	3fce0437          	lui	s0,0x3fce0
403855a2:	3fce0db7          	lui	s11,0x3fce0
403855a6:	d03e                	sw	a5,32(sp)
403855a8:	77f5                	lui	a5,0xffffd
403855aa:	17fd                	addi	a5,a5,-1 # ffffcfff <SYSTEM+0x9ff3cfff>
403855ac:	d23e                	sw	a5,36(sp)
403855ae:	3fce07b7          	lui	a5,0x3fce0
403855b2:	96c78793          	addi	a5,a5,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
403855b6:	d43e                	sw	a5,40(sp)
403855b8:	4785                	li	a5,1
403855ba:	0357f163          	bgeu	a5,s5,403855dc <r_lld_con_tx_prog_new_packet_hack+0xa6>
403855be:	50b6                	lw	ra,108(sp)
403855c0:	5426                	lw	s0,104(sp)
403855c2:	5496                	lw	s1,100(sp)
403855c4:	5906                	lw	s2,96(sp)
403855c6:	49f6                	lw	s3,92(sp)
403855c8:	4a66                	lw	s4,88(sp)
403855ca:	4ad6                	lw	s5,84(sp)
403855cc:	4b46                	lw	s6,80(sp)
403855ce:	4bb6                	lw	s7,76(sp)
403855d0:	4c26                	lw	s8,72(sp)
403855d2:	4c96                	lw	s9,68(sp)
403855d4:	4d06                	lw	s10,64(sp)
403855d6:	5df2                	lw	s11,60(sp)
403855d8:	6165                	addi	sp,sp,112
403855da:	8082                	ret
403855dc:	1c0d0a63          	beqz	s10,403857b0 <r_lld_con_tx_prog_new_packet_hack+0x27a>
403855e0:	4709                	li	a4,2
403855e2:	00ea1b63          	bne	s4,a4,403855f8 <r_lld_con_tx_prog_new_packet_hack+0xc2>
403855e6:	4742                	lw	a4,16(sp)
403855e8:	cb01                	beqz	a4,403855f8 <r_lld_con_tx_prog_new_packet_hack+0xc2>
403855ea:	00fa8763          	beq	s5,a5,403855f8 <r_lld_con_tx_prog_new_packet_hack+0xc2>
403855ee:	57a2                	lw	a5,40(sp)
403855f0:	0427c783          	lbu	a5,66(a5)
403855f4:	1c079163          	bnez	a5,403857b6 <r_lld_con_tx_prog_new_packet_hack+0x280>
403855f8:	006d4783          	lbu	a5,6(s10)
403855fc:	004d5483          	lhu	s1,4(s10)
40385600:	498d                	li	s3,3
40385602:	020b2223          	sw	zero,36(s6)
40385606:	4d01                	li	s10,0
40385608:	08eb4683          	lbu	a3,142(s6)
4038560c:	4625                	li	a2,9
4038560e:	02c686b3          	mul	a3,a3,a2
40385612:	084b5603          	lhu	a2,132(s6)
40385616:	01067593          	andi	a1,a2,16
4038561a:	0ff6f713          	zext.b	a4,a3
4038561e:	ca3a                	sw	a4,20(sp)
40385620:	091b4703          	lbu	a4,145(s6)
40385624:	cc3a                	sw	a4,24(sp)
40385626:	46e2                	lw	a3,24(sp)
40385628:	4752                	lw	a4,20(sp)
4038562a:	00d70c33          	add	s8,a4,a3
4038562e:	0ffc7c13          	zext.b	s8,s8
40385632:	4681                	li	a3,0
40385634:	c999                	beqz	a1,4038564a <r_lld_con_tx_prog_new_packet_hack+0x114>
40385636:	00090a63          	beqz	s2,4038564a <r_lld_con_tx_prog_new_packet_hack+0x114>
4038563a:	082b5583          	lhu	a1,130(s6)
4038563e:	4685                	li	a3,1
40385640:	e589                	bnez	a1,4038564a <r_lld_con_tx_prog_new_packet_hack+0x114>
40385642:	00092683          	lw	a3,0(s2)
40385646:	00d036b3          	snez	a3,a3
4038564a:	c836                	sw	a3,16(sp)
4038564c:	04067593          	andi	a1,a2,64
40385650:	c581                	beqz	a1,40385658 <r_lld_con_tx_prog_new_packet_hack+0x122>
40385652:	0791                	addi	a5,a5,4
40385654:	07c2                	slli	a5,a5,0x10
40385656:	83c1                	srli	a5,a5,0x10
40385658:	6589                	lui	a1,0x2
4038565a:	8df1                	and	a1,a1,a2
4038565c:	1c059263          	bnez	a1,40385820 <r_lld_con_tx_prog_new_packet_hack+0x2ea>
40385660:	e299                	bnez	a3,40385666 <r_lld_con_tx_prog_new_packet_hack+0x130>
40385662:	00167693          	andi	a3,a2,1
40385666:	0ff7f793          	zext.b	a5,a5
4038566a:	07a2                	slli	a5,a5,0x8
4038566c:	0692                	slli	a3,a3,0x4
4038566e:	0137e7b3          	or	a5,a5,s3
40385672:	8fd5                	or	a5,a5,a3
40385674:	f8042683          	lw	a3,-128(s0) # 3fcdff80 <r_plf_funcs_p>
40385678:	6c85                	lui	s9,0x1
4038567a:	07c2                	slli	a5,a5,0x10
4038567c:	0bc6a683          	lw	a3,188(a3)
40385680:	87c1                	srai	a5,a5,0x10
40385682:	400c8513          	addi	a0,s9,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40385686:	d63e                	sw	a5,44(sp)
40385688:	9682                	jalr	a3
4038568a:	47b9                	li	a5,14
4038568c:	02fc0bb3          	mul	s7,s8,a5
40385690:	57b2                	lw	a5,44(sp)
40385692:	07c2                	slli	a5,a5,0x10
40385694:	83c1                	srli	a5,a5,0x10
40385696:	002b8693          	addi	a3,s7,2
4038569a:	96aa                	add	a3,a3,a0
4038569c:	00f69023          	sh	a5,0(a3)
403856a0:	f8042783          	lw	a5,-128(s0)
403856a4:	400c8513          	addi	a0,s9,1024
403856a8:	0bc7a783          	lw	a5,188(a5)
403856ac:	9782                	jalr	a5
403856ae:	004b8793          	addi	a5,s7,4
403856b2:	97aa                	add	a5,a5,a0
403856b4:	00979023          	sh	s1,0(a5)
403856b8:	084b5783          	lhu	a5,132(s6)
403856bc:	6689                	lui	a3,0x2
403856be:	8ff5                	and	a5,a5,a3
403856c0:	eba5                	bnez	a5,40385730 <r_lld_con_tx_prog_new_packet_hack+0x1fa>
403856c2:	f8042783          	lw	a5,-128(s0)
403856c6:	400c8513          	addi	a0,s9,1024
403856ca:	0bc7a783          	lw	a5,188(a5)
403856ce:	9782                	jalr	a5
403856d0:	46e2                	lw	a3,24(sp)
403856d2:	4739                	li	a4,14
403856d4:	00168793          	addi	a5,a3,1 # 2001 <CSR_UINTSTATUS+0x1350>
403856d8:	46d2                	lw	a3,20(sp)
403856da:	8b85                	andi	a5,a5,1
403856dc:	97b6                	add	a5,a5,a3
403856de:	0ff7f793          	zext.b	a5,a5
403856e2:	02e787b3          	mul	a5,a5,a4
403856e6:	953e                	add	a0,a0,a5
403856e8:	00055683          	lhu	a3,0(a0)
403856ec:	ca3e                	sw	a5,20(sp)
403856ee:	82bd                	srli	a3,a3,0xf
403856f0:	e2a1                	bnez	a3,40385730 <r_lld_con_tx_prog_new_packet_hack+0x1fa>
403856f2:	f8042683          	lw	a3,-128(s0)
403856f6:	400c8513          	addi	a0,s9,1024
403856fa:	0bc6a683          	lw	a3,188(a3)
403856fe:	9682                	jalr	a3
40385700:	47d2                	lw	a5,20(sp)
40385702:	f8042603          	lw	a2,-128(s0)
40385706:	0789                	addi	a5,a5,2
40385708:	953e                	add	a0,a0,a5
4038570a:	00055683          	lhu	a3,0(a0)
4038570e:	0bc62603          	lw	a2,188(a2)
40385712:	400c8513          	addi	a0,s9,1024
40385716:	06c2                	slli	a3,a3,0x10
40385718:	82c1                	srli	a3,a3,0x10
4038571a:	cc3e                	sw	a5,24(sp)
4038571c:	ca36                	sw	a3,20(sp)
4038571e:	9602                	jalr	a2
40385720:	46d2                	lw	a3,20(sp)
40385722:	47e2                	lw	a5,24(sp)
40385724:	9abd                	andi	a3,a3,-17
40385726:	953e                	add	a0,a0,a5
40385728:	0106e693          	ori	a3,a3,16
4038572c:	00d51023          	sh	a3,0(a0)
40385730:	478d                	li	a5,3
40385732:	02f99163          	bne	s3,a5,40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385736:	f8cda783          	lw	a5,-116(s11) # 3fcdff8c <r_ip_funcs_p>
4038573a:	6685                	lui	a3,0x1
4038573c:	97b6                	add	a5,a5,a3
4038573e:	91c7a783          	lw	a5,-1764(a5)
40385742:	9782                	jalr	a5
40385744:	4789                	li	a5,2
40385746:	0cfa0f63          	beq	s4,a5,40385824 <r_lld_con_tx_prog_new_packet_hack+0x2ee>
4038574a:	0f47fd63          	bgeu	a5,s4,40385844 <r_lld_con_tx_prog_new_packet_hack+0x30e>
4038574e:	47e1                	li	a5,24
40385750:	18fa0b63          	beq	s4,a5,403858e6 <r_lld_con_tx_prog_new_packet_hack+0x3b0>
40385754:	f8042783          	lw	a5,-128(s0)
40385758:	6c05                	lui	s8,0x1
4038575a:	400c0513          	addi	a0,s8,1024 # 1400 <CSR_UINTSTATUS+0x74f>
4038575e:	0bc7a783          	lw	a5,188(a5)
40385762:	0a85                	addi	s5,s5,1
40385764:	0ffafa93          	zext.b	s5,s5
40385768:	9782                	jalr	a5
4038576a:	955e                	add	a0,a0,s7
4038576c:	f8042783          	lw	a5,-128(s0)
40385770:	00055483          	lhu	s1,0(a0)
40385774:	400c0513          	addi	a0,s8,1024
40385778:	0bc7a783          	lw	a5,188(a5)
4038577c:	04c2                	slli	s1,s1,0x10
4038577e:	80c1                	srli	s1,s1,0x10
40385780:	9782                	jalr	a5
40385782:	04c6                	slli	s1,s1,0x11
40385784:	9baa                	add	s7,s7,a0
40385786:	80c5                	srli	s1,s1,0x11
40385788:	009b9023          	sh	s1,0(s7)
4038578c:	091b4783          	lbu	a5,145(s6)
40385790:	855a                	mv	a0,s6
40385792:	0785                	addi	a5,a5,1
40385794:	8b85                	andi	a5,a5,1
40385796:	08fb08a3          	sb	a5,145(s6)
4038579a:	f8cda783          	lw	a5,-116(s11)
4038579e:	78c7a783          	lw	a5,1932(a5)
403857a2:	9782                	jalr	a5
403857a4:	092b4783          	lbu	a5,146(s6)
403857a8:	0785                	addi	a5,a5,1
403857aa:	08fb0923          	sb	a5,146(s6)
403857ae:	b529                	j	403855b8 <r_lld_con_tx_prog_new_packet_hack+0x82>
403857b0:	47c2                	lw	a5,16(sp)
403857b2:	e00786e3          	beqz	a5,403855be <r_lld_con_tx_prog_new_packet_hack+0x88>
403857b6:	082b5783          	lhu	a5,130(s6)
403857ba:	ef89                	bnez	a5,403857d4 <r_lld_con_tx_prog_new_packet_hack+0x29e>
403857bc:	00092783          	lw	a5,0(s2)
403857c0:	cb91                	beqz	a5,403857d4 <r_lld_con_tx_prog_new_packet_hack+0x29e>
403857c2:	0067d703          	lhu	a4,6(a5)
403857c6:	02fb2823          	sw	a5,48(s6)
403857ca:	893e                	mv	s2,a5
403857cc:	3ff77713          	andi	a4,a4,1023
403857d0:	08eb1123          	sh	a4,130(s6)
403857d4:	00695683          	lhu	a3,6(s2)
403857d8:	082b5603          	lhu	a2,130(s6)
403857dc:	00495483          	lhu	s1,4(s2)
403857e0:	3ff6f793          	andi	a5,a3,1023
403857e4:	4585                	li	a1,1
403857e6:	8c91                	sub	s1,s1,a2
403857e8:	94be                	add	s1,s1,a5
403857ea:	40c6d793          	srai	a5,a3,0xc
403857ee:	04c2                	slli	s1,s1,0x10
403857f0:	8b8d                	andi	a5,a5,3
403857f2:	80c1                	srli	s1,s1,0x10
403857f4:	4989                	li	s3,2
403857f6:	00b79363          	bne	a5,a1,403857fc <r_lld_con_tx_prog_new_packet_hack+0x2c6>
403857fa:	4985                	li	s3,1
403857fc:	08cb4583          	lbu	a1,140(s6)
40385800:	00b67363          	bgeu	a2,a1,40385806 <r_lld_con_tx_prog_new_packet_hack+0x2d0>
40385804:	85b2                	mv	a1,a2
40385806:	5712                	lw	a4,36(sp)
40385808:	6505                	lui	a0,0x1
4038580a:	01059793          	slli	a5,a1,0x10
4038580e:	8ef9                	and	a3,a3,a4
40385810:	8ec9                	or	a3,a3,a0
40385812:	00d91323          	sh	a3,6(s2)
40385816:	8e0d                	sub	a2,a2,a1
40385818:	83c1                	srli	a5,a5,0x10
4038581a:	08cb1123          	sh	a2,130(s6)
4038581e:	b3ed                	j	40385608 <r_lld_con_tx_prog_new_packet_hack+0xd2>
40385820:	4681                	li	a3,0
40385822:	b591                	j	40385666 <r_lld_con_tx_prog_new_packet_hack+0x130>
40385824:	47f2                	lw	a5,28(sp)
40385826:	4705                	li	a4,1
40385828:	5682                	lw	a3,32(sp)
4038582a:	953e                	add	a0,a0,a5
4038582c:	00e50023          	sb	a4,0(a0) # 1000 <CSR_UINTSTATUS+0x34f>
40385830:	018500a3          	sb	s8,1(a0)
40385834:	090b4783          	lbu	a5,144(s6)
40385838:	97b6                	add	a5,a5,a3
4038583a:	f0fc1de3          	bne	s8,a5,40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>
4038583e:	00e50123          	sb	a4,2(a0)
40385842:	bf09                	j	40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385844:	0a0a1363          	bnez	s4,403858ea <r_lld_con_tx_prog_new_packet_hack+0x3b4>
40385848:	4785                	li	a5,1
4038584a:	49a9                	li	s3,10
4038584c:	4732                	lw	a4,12(sp)
4038584e:	00171693          	slli	a3,a4,0x1
40385852:	9536                	add	a0,a0,a3
40385854:	02f50ea3          	sb	a5,61(a0)
40385858:	f8042783          	lw	a5,-128(s0)
4038585c:	03850e23          	sb	s8,60(a0)
40385860:	01348c33          	add	s8,s1,s3
40385864:	0bc7a783          	lw	a5,188(a5)
40385868:	0c42                	slli	s8,s8,0x10
4038586a:	010c5c13          	srli	s8,s8,0x10
4038586e:	8562                	mv	a0,s8
40385870:	9782                	jalr	a5
40385872:	00154c83          	lbu	s9,1(a0)
40385876:	00054783          	lbu	a5,0(a0)
4038587a:	044b5703          	lhu	a4,68(s6)
4038587e:	0ca2                	slli	s9,s9,0x8
40385880:	00fcecb3          	or	s9,s9,a5
40385884:	07971663          	bne	a4,s9,403858f0 <r_lld_con_tx_prog_new_packet_hack+0x3ba>
40385888:	f8042783          	lw	a5,-128(s0)
4038588c:	8526                	mv	a0,s1
4038588e:	ca3a                	sw	a4,20(sp)
40385890:	0bc7a783          	lw	a5,188(a5)
40385894:	9782                	jalr	a5
40385896:	00054783          	lbu	a5,0(a0)
4038589a:	4752                	lw	a4,20(sp)
4038589c:	05479a63          	bne	a5,s4,403858f0 <r_lld_con_tx_prog_new_packet_hack+0x3ba>
403858a0:	07eb5783          	lhu	a5,126(s6)
403858a4:	07cb5483          	lhu	s1,124(s6)
403858a8:	94be                	add	s1,s1,a5
403858aa:	072b5783          	lhu	a5,114(s6)
403858ae:	04a5                	addi	s1,s1,9
403858b0:	94be                	add	s1,s1,a5
403858b2:	f8042783          	lw	a5,-128(s0)
403858b6:	04c2                	slli	s1,s1,0x10
403858b8:	80c1                	srli	s1,s1,0x10
403858ba:	0bc7a683          	lw	a3,188(a5)
403858be:	00148793          	addi	a5,s1,1
403858c2:	8f99                	sub	a5,a5,a4
403858c4:	07c2                	slli	a5,a5,0x10
403858c6:	6721                	lui	a4,0x8
403858c8:	83c1                	srli	a5,a5,0x10
403858ca:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
403858cc:	e8f764e3          	bltu	a4,a5,40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403858d0:	8562                	mv	a0,s8
403858d2:	9682                	jalr	a3
403858d4:	0084d793          	srli	a5,s1,0x8
403858d8:	00950023          	sb	s1,0(a0)
403858dc:	00f500a3          	sb	a5,1(a0)
403858e0:	049b1223          	sh	s1,68(s6)
403858e4:	bd85                	j	40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403858e6:	478d                	li	a5,3
403858e8:	b795                	j	4038584c <r_lld_con_tx_prog_new_packet_hack+0x316>
403858ea:	4789                	li	a5,2
403858ec:	4999                	li	s3,6
403858ee:	bfb9                	j	4038584c <r_lld_con_tx_prog_new_packet_hack+0x316>
403858f0:	3fce07b7          	lui	a5,0x3fce0
403858f4:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
403858f8:	02f05c63          	blez	a5,40385930 <r_lld_con_tx_prog_new_packet_hack+0x3fa>
403858fc:	07eb5783          	lhu	a5,126(s6)
40385900:	07cb5583          	lhu	a1,124(s6)
40385904:	8526                	mv	a0,s1
40385906:	95be                	add	a1,a1,a5
40385908:	f8042783          	lw	a5,-128(s0)
4038590c:	ca2e                	sw	a1,20(sp)
4038590e:	0bc7a783          	lw	a5,188(a5)
40385912:	9782                	jalr	a5
40385914:	00054603          	lbu	a2,0(a0)
40385918:	044b5783          	lhu	a5,68(s6)
4038591c:	046b4703          	lbu	a4,70(s6)
40385920:	45d2                	lw	a1,20(sp)
40385922:	86e6                	mv	a3,s9
40385924:	0c818513          	addi	a0,gp,200 # 3fcbbcc8 <__c.1>
40385928:	ffc7a097          	auipc	ra,0xffc7a
4038592c:	718080e7          	jalr	1816(ra) # 40000040 <esp_rom_printf>
40385930:	f8cda783          	lw	a5,-116(s11)
40385934:	4532                	lw	a0,12(sp)
40385936:	7d47a783          	lw	a5,2004(a5)
4038593a:	9782                	jalr	a5
4038593c:	bd21                	j	40385754 <r_lld_con_tx_prog_new_packet_hack+0x21e>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403860a6 <r_lld_con_tx_eco>:
403860a6:	1101                	addi	sp,sp,-32
403860a8:	3fce07b7          	lui	a5,0x3fce0
403860ac:	c64e                	sw	s3,12(sp)
403860ae:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
403860b2:	00251993          	slli	s3,a0,0x2
403860b6:	97ce                	add	a5,a5,s3
403860b8:	c256                	sw	s5,4(sp)
403860ba:	0007aa83          	lw	s5,0(a5)
403860be:	ca26                	sw	s1,20(sp)
403860c0:	ce06                	sw	ra,28(sp)
403860c2:	084a9783          	lh	a5,132(s5)
403860c6:	cc22                	sw	s0,24(sp)
403860c8:	c84a                	sw	s2,16(sp)
403860ca:	c452                	sw	s4,8(sp)
403860cc:	c05a                	sw	s6,0(sp)
403860ce:	08eac903          	lbu	s2,142(s5)
403860d2:	090ac403          	lbu	s0,144(s5)
403860d6:	84aa                	mv	s1,a0
403860d8:	0607dc63          	bgez	a5,40386150 <r_lld_con_tx_eco+0xaa>
403860dc:	3fce0b37          	lui	s6,0x3fce0
403860e0:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
403860e4:	6a05                	lui	s4,0x1
403860e6:	400a0513          	addi	a0,s4,1024 # 1400 <CSR_UINTSTATUS+0x74f>
403860ea:	0bc7a783          	lw	a5,188(a5)
403860ee:	9782                	jalr	a5
403860f0:	47a5                	li	a5,9
403860f2:	02f90933          	mul	s2,s2,a5
403860f6:	47b9                	li	a5,14
403860f8:	944a                	add	s0,s0,s2
403860fa:	0ff47413          	zext.b	s0,s0
403860fe:	02f40433          	mul	s0,s0,a5
40386102:	9522                	add	a0,a0,s0
40386104:	00055783          	lhu	a5,0(a0)
40386108:	83bd                	srli	a5,a5,0xf
4038610a:	c3b9                	beqz	a5,40386150 <r_lld_con_tx_eco+0xaa>
4038610c:	f80b2783          	lw	a5,-128(s6)
40386110:	400a0513          	addi	a0,s4,1024
40386114:	0bc7a783          	lw	a5,188(a5)
40386118:	9782                	jalr	a5
4038611a:	9522                	add	a0,a0,s0
4038611c:	f80b2783          	lw	a5,-128(s6)
40386120:	00055903          	lhu	s2,0(a0)
40386124:	400a0513          	addi	a0,s4,1024
40386128:	0bc7a783          	lw	a5,188(a5)
4038612c:	0942                	slli	s2,s2,0x10
4038612e:	01095913          	srli	s2,s2,0x10
40386132:	9782                	jalr	a5
40386134:	0946                	slli	s2,s2,0x11
40386136:	942a                	add	s0,s0,a0
40386138:	01195913          	srli	s2,s2,0x11
4038613c:	01241023          	sh	s2,0(s0)
40386140:	084ad783          	lhu	a5,132(s5)
40386144:	800a0a13          	addi	s4,s4,-2048
40386148:	0147e7b3          	or	a5,a5,s4
4038614c:	08fa9223          	sh	a5,132(s5)
40386150:	8526                	mv	a0,s1
40386152:	ffc7b097          	auipc	ra,0xffc7b
40386156:	fd6080e7          	jalr	-42(ra) # 40001128 <r_lld_con_tx>
4038615a:	3fce07b7          	lui	a5,0x3fce0
4038615e:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40386162:	6705                	lui	a4,0x1
40386164:	97ba                	add	a5,a5,a4
40386166:	91c7a783          	lw	a5,-1764(a5)
4038616a:	9782                	jalr	a5
4038616c:	954e                	add	a0,a0,s3
4038616e:	00054783          	lbu	a5,0(a0)
40386172:	c38d                	beqz	a5,40386194 <r_lld_con_tx_eco+0xee>
40386174:	00254783          	lbu	a5,2(a0)
40386178:	ef91                	bnez	a5,40386194 <r_lld_con_tx_eco+0xee>
4038617a:	47a5                	li	a5,9
4038617c:	02f484b3          	mul	s1,s1,a5
40386180:	090ac783          	lbu	a5,144(s5)
40386184:	94be                	add	s1,s1,a5
40386186:	00154783          	lbu	a5,1(a0)
4038618a:	00f49563          	bne	s1,a5,40386194 <r_lld_con_tx_eco+0xee>
4038618e:	4785                	li	a5,1
40386190:	00f50123          	sb	a5,2(a0)
40386194:	40f2                	lw	ra,28(sp)
40386196:	4462                	lw	s0,24(sp)
40386198:	44d2                	lw	s1,20(sp)
4038619a:	4942                	lw	s2,16(sp)
4038619c:	49b2                	lw	s3,12(sp)
4038619e:	4a22                	lw	s4,8(sp)
403861a0:	4a92                	lw	s5,4(sp)
403861a2:	4b02                	lw	s6,0(sp)
403861a4:	6105                	addi	sp,sp,32
403861a6:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385d84 <r_lld_con_rx_hack>:
40385d84:	3fce07b7          	lui	a5,0x3fce0
40385d88:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385d8c:	711d                	addi	sp,sp,-96
40385d8e:	cca2                	sw	s0,88(sp)
40385d90:	2c47a783          	lw	a5,708(a5)
40385d94:	c4d2                	sw	s4,72(sp)
40385d96:	c2d6                	sw	s5,68(sp)
40385d98:	de5e                	sw	s7,60(sp)
40385d9a:	da66                	sw	s9,52(sp)
40385d9c:	d66e                	sw	s11,44(sp)
40385d9e:	ce86                	sw	ra,92(sp)
40385da0:	caa6                	sw	s1,84(sp)
40385da2:	c8ca                	sw	s2,80(sp)
40385da4:	c6ce                	sw	s3,76(sp)
40385da6:	c0da                	sw	s6,64(sp)
40385da8:	dc62                	sw	s8,56(sp)
40385daa:	d86a                	sw	s10,48(sp)
40385dac:	8aaa                	mv	s5,a0
40385dae:	9782                	jalr	a5
40385db0:	3fce07b7          	lui	a5,0x3fce0
40385db4:	002a9693          	slli	a3,s5,0x2
40385db8:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385dbc:	97b6                	add	a5,a5,a3
40385dbe:	0007ac83          	lw	s9,0(a5)
40385dc2:	3fcc8437          	lui	s0,0x3fcc8
40385dc6:	ae440413          	addi	s0,s0,-1308 # 3fcc7ae4 <lld_con_fake_rx>
40385dca:	084cd703          	lhu	a4,132(s9)
40385dce:	c02a                	sw	a0,0(sp)
40385dd0:	cc2a                	sw	a0,24(sp)
40385dd2:	9b6d                	andi	a4,a4,-5
40385dd4:	08ec9223          	sh	a4,132(s9)
40385dd8:	05a00713          	li	a4,90
40385ddc:	02ea8733          	mul	a4,s5,a4
40385de0:	ce2e                	sw	a1,28(sp)
40385de2:	3fce0bb7          	lui	s7,0x3fce0
40385de6:	3fce0db7          	lui	s11,0x3fce0
40385dea:	3fce0a37          	lui	s4,0x3fce0
40385dee:	9436                	add	s0,s0,a3
40385df0:	05070793          	addi	a5,a4,80
40385df4:	3fce0737          	lui	a4,0x3fce0
40385df8:	c23e                	sw	a5,4(sp)
40385dfa:	96c70793          	addi	a5,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40385dfe:	c43e                	sw	a5,8(sp)
40385e00:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
40385e04:	8556                	mv	a0,s5
40385e06:	2a472703          	lw	a4,676(a4)
40385e0a:	9702                	jalr	a4
40385e0c:	8b2a                	mv	s6,a0
40385e0e:	e105                	bnez	a0,40385e2e <r_lld_con_rx_hack+0xaa>
40385e10:	40f6                	lw	ra,92(sp)
40385e12:	4466                	lw	s0,88(sp)
40385e14:	44d6                	lw	s1,84(sp)
40385e16:	4946                	lw	s2,80(sp)
40385e18:	49b6                	lw	s3,76(sp)
40385e1a:	4a26                	lw	s4,72(sp)
40385e1c:	4a96                	lw	s5,68(sp)
40385e1e:	4b06                	lw	s6,64(sp)
40385e20:	5bf2                	lw	s7,60(sp)
40385e22:	5c62                	lw	s8,56(sp)
40385e24:	5cd2                	lw	s9,52(sp)
40385e26:	5d42                	lw	s10,48(sp)
40385e28:	5db2                	lw	s11,44(sp)
40385e2a:	6125                	addi	sp,sp,96
40385e2c:	8082                	ret
40385e2e:	f9cda703          	lw	a4,-100(s11) # 3fcdff9c <p_lld_env>
40385e32:	6505                	lui	a0,0x1
40385e34:	0d874903          	lbu	s2,216(a4)
40385e38:	f80a2703          	lw	a4,-128(s4) # 3fcdff80 <r_plf_funcs_p>
40385e3c:	0bc72703          	lw	a4,188(a4)
40385e40:	9702                	jalr	a4
40385e42:	4751                	li	a4,20
40385e44:	02e90933          	mul	s2,s2,a4
40385e48:	f80a2683          	lw	a3,-128(s4)
40385e4c:	0bc6a683          	lw	a3,188(a3)
40385e50:	00290713          	addi	a4,s2,2
40385e54:	972a                	add	a4,a4,a0
40385e56:	00075703          	lhu	a4,0(a4)
40385e5a:	6505                	lui	a0,0x1
40385e5c:	01071d13          	slli	s10,a4,0x10
40385e60:	9682                	jalr	a3
40385e62:	00490693          	addi	a3,s2,4
40385e66:	96aa                	add	a3,a3,a0
40385e68:	0006d483          	lhu	s1,0(a3)
40385e6c:	f80a2683          	lw	a3,-128(s4)
40385e70:	6505                	lui	a0,0x1
40385e72:	010d5d13          	srli	s10,s10,0x10
40385e76:	0bc6a683          	lw	a3,188(a3)
40385e7a:	04c2                	slli	s1,s1,0x10
40385e7c:	80c1                	srli	s1,s1,0x10
40385e7e:	9682                	jalr	a3
40385e80:	00690693          	addi	a3,s2,6
40385e84:	96aa                	add	a3,a3,a0
40385e86:	0006dc03          	lhu	s8,0(a3)
40385e8a:	001d7793          	andi	a5,s10,1
40385e8e:	4605                	li	a2,1
40385e90:	00ec5c13          	srli	s8,s8,0xe
40385e94:	ffec0693          	addi	a3,s8,-2
40385e98:	0ff6f693          	zext.b	a3,a3
40385e9c:	c63e                	sw	a5,12(sp)
40385e9e:	18d66b63          	bltu	a2,a3,40386034 <r_lld_con_rx_hack+0x2b0>
40385ea2:	02fd7693          	andi	a3,s10,47
40385ea6:	0084d613          	srli	a2,s1,0x8
40385eaa:	8ed1                	or	a3,a3,a2
40385eac:	10069063          	bnez	a3,40385fac <r_lld_con_rx_hack+0x228>
40385eb0:	f80a2683          	lw	a3,-128(s4)
40385eb4:	6505                	lui	a0,0x1
40385eb6:	0bc6a683          	lw	a3,188(a3)
40385eba:	9682                	jalr	a3
40385ebc:	00a90693          	addi	a3,s2,10
40385ec0:	96aa                	add	a3,a3,a0
40385ec2:	0006d683          	lhu	a3,0(a3)
40385ec6:	767d                	lui	a2,0xfffff
40385ec8:	01069993          	slli	s3,a3,0x10
40385ecc:	8ef1                	and	a3,a3,a2
40385ece:	0109d993          	srli	s3,s3,0x10
40385ed2:	ce81                	beqz	a3,40385eea <r_lld_con_rx_hack+0x166>
40385ed4:	f80a2683          	lw	a3,-128(s4)
40385ed8:	3fcc25b7          	lui	a1,0x3fcc2
40385edc:	3e800613          	li	a2,1000
40385ee0:	4694                	lw	a3,8(a3)
40385ee2:	3e058593          	addi	a1,a1,992 # 3fcc23e0 <__c.2+0x6600>
40385ee6:	4501                	li	a0,0
40385ee8:	9682                	jalr	a3
40385eea:	f80a2683          	lw	a3,-128(s4)
40385eee:	6505                	lui	a0,0x1
40385ef0:	09c2                	slli	s3,s3,0x10
40385ef2:	0bc6a683          	lw	a3,188(a3)
40385ef6:	9682                	jalr	a3
40385ef8:	00890693          	addi	a3,s2,8
40385efc:	96aa                	add	a3,a3,a0
40385efe:	0006d683          	lhu	a3,0(a3)
40385f02:	6505                	lui	a0,0x1
40385f04:	00d9e9b3          	or	s3,s3,a3
40385f08:	f80a2683          	lw	a3,-128(s4)
40385f0c:	0bc6a683          	lw	a3,188(a3)
40385f10:	9682                	jalr	a3
40385f12:	00c90693          	addi	a3,s2,12
40385f16:	96aa                	add	a3,a3,a0
40385f18:	0006d683          	lhu	a3,0(a3)
40385f1c:	4782                	lw	a5,0(sp)
40385f1e:	27000593          	li	a1,624
40385f22:	3ff6f693          	andi	a3,a3,1023
40385f26:	10000637          	lui	a2,0x10000
40385f2a:	8d95                	sub	a1,a1,a3
40385f2c:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
40385f2e:	413786b3          	sub	a3,a5,s3
40385f32:	8ef1                	and	a3,a3,a2
40385f34:	08000537          	lui	a0,0x8000
40385f38:	04d57463          	bgeu	a0,a3,40385f80 <r_lld_con_rx_hack+0x1fc>
40385f3c:	40f989b3          	sub	s3,s3,a5
40385f40:	00c9f6b3          	and	a3,s3,a2
40385f44:	d8f00993          	li	s3,-625
40385f48:	033689b3          	mul	s3,a3,s3
40385f4c:	47a2                	lw	a5,8(sp)
40385f4e:	4672                	lw	a2,28(sp)
40385f50:	03e7d683          	lhu	a3,62(a5)
40385f54:	8e0d                	sub	a2,a2,a1
40385f56:	964e                	add	a2,a2,s3
40385f58:	0686                	slli	a3,a3,0x1
40385f5a:	4589                	li	a1,2
40385f5c:	9636                	add	a2,a2,a3
40385f5e:	084cd683          	lhu	a3,132(s9)
40385f62:	02bc1463          	bne	s8,a1,40385f8a <r_lld_con_rx_hack+0x206>
40385f66:	2ff00593          	li	a1,767
40385f6a:	02c5c363          	blt	a1,a2,40385f90 <r_lld_con_rx_hack+0x20c>
40385f6e:	7661                	lui	a2,0xffff8
40385f70:	8ed1                	or	a3,a3,a2
40385f72:	08dc9223          	sh	a3,132(s9)
40385f76:	01a40123          	sb	s10,2(s0)
40385f7a:	00941023          	sh	s1,0(s0)
40385f7e:	a03d                	j	40385fac <r_lld_con_rx_hack+0x228>
40385f80:	27100613          	li	a2,625
40385f84:	02c689b3          	mul	s3,a3,a2
40385f88:	b7d1                	j	40385f4c <r_lld_con_rx_hack+0x1c8>
40385f8a:	0fb00593          	li	a1,251
40385f8e:	bff1                	j	40385f6a <r_lld_con_rx_hack+0x1e6>
40385f90:	00244603          	lbu	a2,2(s0)
40385f94:	02e67613          	andi	a2,a2,46
40385f98:	ea11                	bnez	a2,40385fac <r_lld_con_rx_hack+0x228>
40385f9a:	00045603          	lhu	a2,0(s0)
40385f9e:	009645b3          	xor	a1,a2,s1
40385fa2:	0ff5f593          	zext.b	a1,a1
40385fa6:	e199                	bnez	a1,40385fac <r_lld_con_rx_hack+0x228>
40385fa8:	8221                	srli	a2,a2,0x8
40385faa:	f271                	bnez	a2,40385f6e <r_lld_con_rx_hack+0x1ea>
40385fac:	084cd683          	lhu	a3,132(s9)
40385fb0:	01069613          	slli	a2,a3,0x10
40385fb4:	8641                	srai	a2,a2,0x10
40385fb6:	00064863          	bltz	a2,40385fc6 <r_lld_con_rx_hack+0x242>
40385fba:	767d                	lui	a2,0xfffff
40385fbc:	7ff60613          	addi	a2,a2,2047 # fffff7ff <SYSTEM+0x9ff3f7ff>
40385fc0:	8ef1                	and	a3,a3,a2
40385fc2:	08dc9223          	sh	a3,132(s9)
40385fc6:	001d7793          	andi	a5,s10,1
40385fca:	cf99                	beqz	a5,40385fe8 <r_lld_con_rx_hack+0x264>
40385fcc:	4b01                	li	s6,0
40385fce:	f8cba703          	lw	a4,-116(s7)
40385fd2:	85da                	mv	a1,s6
40385fd4:	8566                	mv	a0,s9
40385fd6:	39072703          	lw	a4,912(a4)
40385fda:	9702                	jalr	a4
40385fdc:	f8cba703          	lw	a4,-116(s7)
40385fe0:	2a872703          	lw	a4,680(a4)
40385fe4:	9702                	jalr	a4
40385fe6:	bd29                	j	40385e00 <r_lld_con_rx_hack+0x7c>
40385fe8:	084c9683          	lh	a3,132(s9)
40385fec:	0006c663          	bltz	a3,40385ff8 <r_lld_con_rx_hack+0x274>
40385ff0:	01a40123          	sb	s10,2(s0)
40385ff4:	00941023          	sh	s1,0(s0)
40385ff8:	f8cba683          	lw	a3,-116(s7)
40385ffc:	85e6                	mv	a1,s9
40385ffe:	8556                	mv	a0,s5
40386000:	39c6a683          	lw	a3,924(a3)
40386004:	9682                	jalr	a3
40386006:	008d7693          	andi	a3,s10,8
4038600a:	f2e9                	bnez	a3,40385fcc <r_lld_con_rx_hack+0x248>
4038600c:	050ca683          	lw	a3,80(s9)
40386010:	04dcac23          	sw	a3,88(s9)
40386014:	066d7693          	andi	a3,s10,102
40386018:	fadd                	bnez	a3,40385fce <r_lld_con_rx_hack+0x24a>
4038601a:	010d7713          	andi	a4,s10,16
4038601e:	084cd683          	lhu	a3,132(s9)
40386022:	cf09                	beqz	a4,4038603c <r_lld_con_rx_hack+0x2b8>
40386024:	0806e693          	ori	a3,a3,128
40386028:	4709                	li	a4,2
4038602a:	08dc9223          	sh	a3,132(s9)
4038602e:	08ec87a3          	sb	a4,143(s9)
40386032:	bf71                	j	40385fce <r_lld_con_rx_hack+0x24a>
40386034:	001d7793          	andi	a5,s10,1
40386038:	fbd1                	bnez	a5,40385fcc <r_lld_con_rx_hack+0x248>
4038603a:	bf7d                	j	40385ff8 <r_lld_con_rx_hack+0x274>
4038603c:	6711                	lui	a4,0x4
4038603e:	8ed9                	or	a3,a3,a4
40386040:	f80a2703          	lw	a4,-128(s4)
40386044:	08dc9223          	sh	a3,132(s9)
40386048:	40000513          	li	a0,1024
4038604c:	0bc72703          	lw	a4,188(a4) # 40bc <CSR_UINTSTATUS+0x340b>
40386050:	9702                	jalr	a4
40386052:	4792                	lw	a5,4(sp)
40386054:	0084d693          	srli	a3,s1,0x8
40386058:	953e                	add	a0,a0,a5
4038605a:	00055703          	lhu	a4,0(a0) # 8000000 <CSR_UINTSTATUS+0x7fff34f>
4038605e:	08ec9c23          	sh	a4,152(s9)
40386062:	d6b5                	beqz	a3,40385fce <r_lld_con_rx_hack+0x24a>
40386064:	0034f613          	andi	a2,s1,3
40386068:	d23d                	beqz	a2,40385fce <r_lld_con_rx_hack+0x24a>
4038606a:	4711                	li	a4,4
4038606c:	00d77a63          	bgeu	a4,a3,40386080 <r_lld_con_rx_hack+0x2fc>
40386070:	084cd703          	lhu	a4,132(s9)
40386074:	02077713          	andi	a4,a4,32
40386078:	c701                	beqz	a4,40386080 <r_lld_con_rx_hack+0x2fc>
4038607a:	16f1                	addi	a3,a3,-4
4038607c:	06c2                	slli	a3,a3,0x10
4038607e:	82c1                	srli	a3,a3,0x10
40386080:	f8cba703          	lw	a4,-116(s7)
40386084:	85e6                	mv	a1,s9
40386086:	8556                	mv	a0,s5
40386088:	39472703          	lw	a4,916(a4)
4038608c:	9702                	jalr	a4
4038608e:	f121                	bnez	a0,40385fce <r_lld_con_rx_hack+0x24a>
40386090:	f80a2703          	lw	a4,-128(s4)
40386094:	6505                	lui	a0,0x1
40386096:	0949                	addi	s2,s2,18
40386098:	0bc72703          	lw	a4,188(a4)
4038609c:	9702                	jalr	a4
4038609e:	992a                	add	s2,s2,a0
403860a0:	00091023          	sh	zero,0(s2)
403860a4:	b72d                	j	40385fce <r_lld_con_rx_hack+0x24a>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40381120 <__wrap_r_ble_util_buf_llcp_tx_free>:
40381120:	1141                	addi	sp,sp,-16
40381122:	c422                	sw	s0,8(sp)
40381124:	3fcc7437          	lui	s0,0x3fcc7
40381128:	07440413          	addi	s0,s0,116 # 3fcc7074 <capture>
4038112c:	445c                	lw	a5,12(s0)
4038112e:	c606                	sw	ra,12(sp)
40381130:	c3a5                	beqz	a5,40381190 <__wrap_r_ble_util_buf_llcp_tx_free+0x70>
40381132:	00445783          	lhu	a5,4(s0)
40381136:	04a79d63          	bne	a5,a0,40381190 <__wrap_r_ble_util_buf_llcp_tx_free+0x70>
4038113a:	8501a683          	lw	a3,-1968(gp) # 3fcbb450 <owner>
4038113e:	4715                	li	a4,5
40381140:	04d76063          	bltu	a4,a3,40381180 <__wrap_r_ble_util_buf_llcp_tx_free+0x60>
40381144:	3fcc7737          	lui	a4,0x3fcc7
40381148:	22470713          	addi	a4,a4,548 # 3fcc7224 <trace>
4038114c:	4310                	lw	a2,0(a4)
4038114e:	46fd                	li	a3,31
40381150:	02d61863          	bne	a2,a3,40381180 <__wrap_r_ble_util_buf_llcp_tx_free+0x60>
40381154:	8501a583          	lw	a1,-1968(gp) # 3fcbb450 <owner>
40381158:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
4038115c:	46a5                	li	a3,9
4038115e:	4358                	lw	a4,4(a4)
40381160:	02d787b3          	mul	a5,a5,a3
40381164:	3fcc7537          	lui	a0,0x3fcc7
40381168:	13c50513          	addi	a0,a0,316 # 3fcc713c <capture+0xc8>
4038116c:	97ba                	add	a5,a5,a4
4038116e:	4739                	li	a4,14
40381170:	02e787b3          	mul	a5,a5,a4
40381174:	3fcc8737          	lui	a4,0x3fcc8
40381178:	8bc72603          	lw	a2,-1860(a4) # 3fcc78bc <desc>
4038117c:	963e                	add	a2,a2,a5
4038117e:	3729                	jal	40381088 <snapshot>
40381180:	0330000f          	fence	rw,rw
40381184:	4785                	li	a5,1
40381186:	40b2                	lw	ra,12(sp)
40381188:	c81c                	sw	a5,16(s0)
4038118a:	4422                	lw	s0,8(sp)
4038118c:	0141                	addi	sp,sp,16
4038118e:	8082                	ret
40381190:	4422                	lw	s0,8(sp)
40381192:	40b2                	lw	ra,12(sp)
40381194:	0141                	addi	sp,sp,16
40381196:	ffc80317          	auipc	t1,0xffc80
4038119a:	9da30067          	jr	-1574(t1) # 40000b70 <r_ble_util_buf_llcp_tx_free>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40381088 <snapshot>:
40381088:	05a00793          	li	a5,90
4038108c:	02f585b3          	mul	a1,a1,a5
40381090:	3fcc87b7          	lui	a5,0x3fcc8
40381094:	8b47a783          	lw	a5,-1868(a5) # 3fcc78b4 <cs>
40381098:	46b9                	li	a3,14
4038109a:	97ae                	add	a5,a5,a1
4038109c:	0007d703          	lhu	a4,0(a5)
403810a0:	00e51023          	sh	a4,0(a0)
403810a4:	0027d703          	lhu	a4,2(a5)
403810a8:	00e51123          	sh	a4,2(a0)
403810ac:	0047d703          	lhu	a4,4(a5)
403810b0:	00e51223          	sh	a4,4(a0)
403810b4:	4701                	li	a4,0
403810b6:	00e605b3          	add	a1,a2,a4
403810ba:	0005d803          	lhu	a6,0(a1)
403810be:	00e505b3          	add	a1,a0,a4
403810c2:	0709                	addi	a4,a4,2
403810c4:	01059323          	sh	a6,6(a1)
403810c8:	fed717e3          	bne	a4,a3,403810b6 <snapshot+0x2e>
403810cc:	04478713          	addi	a4,a5,68
403810d0:	01450693          	addi	a3,a0,20
403810d4:	05078613          	addi	a2,a5,80
403810d8:	00075583          	lhu	a1,0(a4)
403810dc:	0709                	addi	a4,a4,2
403810de:	0689                	addi	a3,a3,2
403810e0:	feb69f23          	sh	a1,-2(a3)
403810e4:	fec71ae3          	bne	a4,a2,403810d8 <snapshot+0x50>
403810e8:	0507d783          	lhu	a5,80(a5)
403810ec:	03000713          	li	a4,48
403810f0:	02f51023          	sh	a5,32(a0)
403810f4:	3fcc77b7          	lui	a5,0x3fcc7
403810f8:	07478793          	addi	a5,a5,116 # 3fcc7074 <capture>
403810fc:	478c                	lw	a1,8(a5)
403810fe:	4781                	li	a5,0
40381100:	00f586b3          	add	a3,a1,a5
40381104:	0006c603          	lbu	a2,0(a3)
40381108:	00f506b3          	add	a3,a0,a5
4038110c:	0785                	addi	a5,a5,1
4038110e:	02c68123          	sb	a2,34(a3)
40381112:	fee797e3          	bne	a5,a4,40381100 <snapshot+0x78>
40381116:	0330000f          	fence	rw,rw
4038111a:	4785                	li	a5,1
4038111c:	c97c                	sw	a5,84(a0)
4038111e:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40397f1a <submit>:
40397f1a:	3fcc87b7          	lui	a5,0x3fcc8
40397f1e:	86478793          	addi	a5,a5,-1948 # 3fcc7864 <iso_token>
40397f22:	00f51463          	bne	a0,a5,40397f2a <submit+0x10>
40397f26:	7590006f          	j	40398e7e <iso_push>
40397f2a:	7179                	addi	sp,sp,-48
40397f2c:	cc52                	sw	s4,24(sp)
40397f2e:	3fcc7a37          	lui	s4,0x3fcc7
40397f32:	d606                	sw	ra,44(sp)
40397f34:	d422                	sw	s0,40(sp)
40397f36:	d226                	sw	s1,36(sp)
40397f38:	d04a                	sw	s2,32(sp)
40397f3a:	ce4e                	sw	s3,28(sp)
40397f3c:	ca56                	sw	s5,20(sp)
40397f3e:	c85a                	sw	s6,16(sp)
40397f40:	c65e                	sw	s7,12(sp)
40397f42:	c462                	sw	s8,8(sp)
40397f44:	24ca0a13          	addi	s4,s4,588 # 3fcc724c <txbuf>
40397f48:	03450363          	beq	a0,s4,40397f6e <submit+0x54>
40397f4c:	3fcc87b7          	lui	a5,0x3fcc8
40397f50:	8607a783          	lw	a5,-1952(a5) # 3fcc7860 <prior>
40397f54:	cfdd                	beqz	a5,40398012 <submit+0xf8>
40397f56:	5422                	lw	s0,40(sp)
40397f58:	50b2                	lw	ra,44(sp)
40397f5a:	5492                	lw	s1,36(sp)
40397f5c:	5902                	lw	s2,32(sp)
40397f5e:	49f2                	lw	s3,28(sp)
40397f60:	4a62                	lw	s4,24(sp)
40397f62:	4ad2                	lw	s5,20(sp)
40397f64:	4b42                	lw	s6,16(sp)
40397f66:	4bb2                	lw	s7,12(sp)
40397f68:	4c22                	lw	s8,8(sp)
40397f6a:	6145                	addi	sp,sp,48
40397f6c:	8782                	jr	a5
40397f6e:	8501aa83          	lw	s5,-1968(gp) # 3fcbb450 <owner>
40397f72:	4795                	li	a5,5
40397f74:	f8800493          	li	s1,-120
40397f78:	0957e263          	bltu	a5,s5,40397ffc <submit+0xe2>
40397f7c:	3fce07b7          	lui	a5,0x3fce0
40397f80:	002a9693          	slli	a3,s5,0x2
40397f84:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40397f88:	3fce0737          	lui	a4,0x3fce0
40397f8c:	97b6                	add	a5,a5,a3
40397f8e:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
40397f92:	439c                	lw	a5,0(a5)
40397f94:	9736                	add	a4,a4,a3
40397f96:	00072983          	lw	s3,0(a4)
40397f9a:	20078c63          	beqz	a5,403981b2 <submit+0x298>
40397f9e:	20098a63          	beqz	s3,403981b2 <submit+0x298>
40397fa2:	0847c703          	lbu	a4,132(a5)
40397fa6:	0857c683          	lbu	a3,133(a5)
40397faa:	f8700493          	li	s1,-121
40397fae:	06077713          	andi	a4,a4,96
40397fb2:	06000693          	li	a3,96
40397fb6:	04d71363          	bne	a4,a3,40397ffc <submit+0xe2>
40397fba:	0289a703          	lw	a4,40(s3)
40397fbe:	f8600493          	li	s1,-122
40397fc2:	ef0d                	bnez	a4,40397ffc <submit+0xe2>
40397fc4:	53d8                	lw	a4,36(a5)
40397fc6:	eb1d                	bnez	a4,40397ffc <submit+0xe2>
40397fc8:	0927c783          	lbu	a5,146(a5)
40397fcc:	eb85                	bnez	a5,40397ffc <submit+0xe2>
40397fce:	0429d783          	lhu	a5,66(s3)
40397fd2:	0427f793          	andi	a5,a5,66
40397fd6:	e39d                	bnez	a5,40397ffc <submit+0xe2>
40397fd8:	3fcc8b37          	lui	s6,0x3fcc8
40397fdc:	8a8b2783          	lw	a5,-1880(s6) # 3fcc78a8 <extra>
40397fe0:	ef91                	bnez	a5,40397ffc <submit+0xe2>
40397fe2:	000a4703          	lbu	a4,0(s4)
40397fe6:	47fd                	li	a5,31
40397fe8:	1af71463          	bne	a4,a5,40398190 <submit+0x276>
40397fec:	3fcc7437          	lui	s0,0x3fcc7
40397ff0:	07440413          	addi	s0,s0,116 # 3fcc7074 <capture>
40397ff4:	445c                	lw	a5,12(s0)
40397ff6:	cb95                	beqz	a5,4039802a <submit+0x110>
40397ff8:	f8500493          	li	s1,-123
40397ffc:	3fcc87b7          	lui	a5,0x3fcc8
40398000:	8a97a023          	sw	s1,-1888(a5) # 3fcc78a0 <submit_rc>
40398004:	0330000f          	fence	rw,rw
40398008:	3fcc87b7          	lui	a5,0x3fcc8
4039800c:	4705                	li	a4,1
4039800e:	8ae7a223          	sw	a4,-1884(a5) # 3fcc78a4 <completed>
40398012:	50b2                	lw	ra,44(sp)
40398014:	5422                	lw	s0,40(sp)
40398016:	5492                	lw	s1,36(sp)
40398018:	5902                	lw	s2,32(sp)
4039801a:	49f2                	lw	s3,28(sp)
4039801c:	4a62                	lw	s4,24(sp)
4039801e:	4ad2                	lw	s5,20(sp)
40398020:	4b42                	lw	s6,16(sp)
40398022:	4bb2                	lw	s7,12(sp)
40398024:	4c22                	lw	s8,8(sp)
40398026:	6145                	addi	sp,sp,48
40398028:	8082                	ret
4039802a:	3fce0937          	lui	s2,0x3fce0
4039802e:	f8c92783          	lw	a5,-116(s2) # 3fcdff8c <r_ip_funcs_p>
40398032:	0f87a703          	lw	a4,248(a5)
40398036:	403817b7          	lui	a5,0x40381
4039803a:	12078793          	addi	a5,a5,288 # 40381120 <__wrap_r_ble_util_buf_llcp_tx_free>
4039803e:	faf71de3          	bne	a4,a5,40397ff8 <submit+0xde>
40398042:	18c00613          	li	a2,396
40398046:	4581                	li	a1,0
40398048:	8522                	mv	a0,s0
4039804a:	ffc68097          	auipc	ra,0xffc68
4039804e:	30a080e7          	jalr	778(ra) # 40000354 <memset>
40398052:	f8c92783          	lw	a5,-116(s2)
40398056:	08000513          	li	a0,128
4039805a:	0c47a783          	lw	a5,196(a5)
4039805e:	9782                	jalr	a5
40398060:	84aa                	mv	s1,a0
40398062:	d959                	beqz	a0,40397ff8 <submit+0xde>
40398064:	ffc69097          	auipc	ra,0xffc69
40398068:	c68080e7          	jalr	-920(ra) # 40000ccc <r_emi_get_mem_addr_by_offset>
4039806c:	009567b3          	or	a5,a0,s1
40398070:	8b8d                	andi	a5,a5,3
40398072:	e799                	bnez	a5,40398080 <submit+0x166>
40398074:	3ff4f793          	andi	a5,s1,1023
40398078:	38000713          	li	a4,896
4039807c:	00f77963          	bgeu	a4,a5,4039808e <submit+0x174>
40398080:	f8c92783          	lw	a5,-116(s2)
40398084:	8526                	mv	a0,s1
40398086:	0cc7a783          	lw	a5,204(a5)
4039808a:	9782                	jalr	a5
4039808c:	b7b5                	j	40397ff8 <submit+0xde>
4039808e:	00941223          	sh	s1,4(s0)
40398092:	c408                	sw	a0,8(s0)
40398094:	02400793          	li	a5,36
40398098:	03000713          	li	a4,48
4039809c:	00f506b3          	add	a3,a0,a5
403980a0:	07c78613          	addi	a2,a5,124
403980a4:	00c68023          	sb	a2,0(a3)
403980a8:	0785                	addi	a5,a5,1
403980aa:	fee799e3          	bne	a5,a4,4039809c <submit+0x182>
403980ae:	0330000f          	fence	rw,rw
403980b2:	4785                	li	a5,1
403980b4:	c45c                	sw	a5,12(s0)
403980b6:	3fce0bb7          	lui	s7,0x3fce0
403980ba:	f88ba783          	lw	a5,-120(s7) # 3fcdff88 <r_modules_funcs_p>
403980be:	4589                	li	a1,2
403980c0:	03000513          	li	a0,48
403980c4:	1207a783          	lw	a5,288(a5)
403980c8:	9782                	jalr	a5
403980ca:	892a                	mv	s2,a0
403980cc:	c979                	beqz	a0,403981a2 <submit+0x288>
403980ce:	3fcc84b7          	lui	s1,0x3fcc8
403980d2:	89c4a603          	lw	a2,-1892(s1) # 3fcc789c <txlen>
403980d6:	403987b7          	lui	a5,0x40398
403980da:	d4478793          	addi	a5,a5,-700 # 40397d44 <confirmed>
403980de:	c15c                	sw	a5,4(a0)
403980e0:	00c50423          	sb	a2,8(a0)
403980e4:	85d2                	mv	a1,s4
403980e6:	00052023          	sw	zero,0(a0)
403980ea:	0525                	addi	a0,a0,9
403980ec:	eb7fa0ef          	jal	40392fa2 <memcpy>
403980f0:	00445503          	lhu	a0,4(s0)
403980f4:	ffc69097          	auipc	ra,0xffc69
403980f8:	bd8080e7          	jalr	-1064(ra) # 40000ccc <r_emi_get_mem_addr_by_offset>
403980fc:	89c4a483          	lw	s1,-1892(s1)
40398100:	85d2                	mv	a1,s4
40398102:	8626                	mv	a2,s1
40398104:	e9ffa0ef          	jal	40392fa2 <memcpy>
40398108:	f88ba783          	lw	a5,-120(s7)
4039810c:	00940323          	sb	s1,6(s0)
40398110:	85ca                	mv	a1,s2
40398112:	43fc                	lw	a5,68(a5)
40398114:	02898513          	addi	a0,s3,40
40398118:	9782                	jalr	a5
4039811a:	0429d783          	lhu	a5,66(s3)
4039811e:	0027e793          	ori	a5,a5,2
40398122:	04f99123          	sh	a5,66(s3)
40398126:	0330000f          	fence	rw,rw
4039812a:	3fce07b7          	lui	a5,0x3fce0
4039812e:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40398132:	85a2                	mv	a1,s0
40398134:	8556                	mv	a0,s5
40398136:	3687a783          	lw	a5,872(a5)
4039813a:	9782                	jalr	a5
4039813c:	84aa                	mv	s1,a0
4039813e:	ea050fe3          	beqz	a0,40397ffc <submit+0xe2>
40398142:	0429d783          	lhu	a5,66(s3)
40398146:	6741                	lui	a4,0x10
40398148:	1775                	addi	a4,a4,-3 # fffd <CSR_UINTSTATUS+0xf34c>
4039814a:	8ff9                	and	a5,a5,a4
4039814c:	04f99123          	sh	a5,66(s3)
40398150:	f88ba783          	lw	a5,-120(s7)
40398154:	02898513          	addi	a0,s3,40
40398158:	85ca                	mv	a1,s2
4039815a:	4fdc                	lw	a5,28(a5)
4039815c:	9782                	jalr	a5
4039815e:	f88ba783          	lw	a5,-120(s7)
40398162:	854a                	mv	a0,s2
40398164:	1107a783          	lw	a5,272(a5)
40398168:	9782                	jalr	a5
4039816a:	3fcc77b7          	lui	a5,0x3fcc7
4039816e:	07478793          	addi	a5,a5,116 # 3fcc7074 <capture>
40398172:	02f41b63          	bne	s0,a5,403981a8 <submit+0x28e>
40398176:	4785                	li	a5,1
40398178:	c81c                	sw	a5,16(s0)
4039817a:	8a8b2783          	lw	a5,-1880(s6)
4039817e:	e6078fe3          	beqz	a5,40397ffc <submit+0xe2>
40398182:	8a8b2503          	lw	a0,-1880(s6)
40398186:	a7bff0ef          	jal	40397c00 <release_slot>
4039818a:	8a0b2423          	sw	zero,-1880(s6)
4039818e:	b5bd                	j	40397ffc <submit+0xe2>
40398190:	3fcc87b7          	lui	a5,0x3fcc8
40398194:	89c7a503          	lw	a0,-1892(a5) # 3fcc789c <txlen>
40398198:	a77ff0ef          	jal	40397c0e <reserve>
4039819c:	842a                	mv	s0,a0
4039819e:	fd01                	bnez	a0,403980b6 <submit+0x19c>
403981a0:	bda1                	j	40397ff8 <submit+0xde>
403981a2:	f8400493          	li	s1,-124
403981a6:	b7d1                	j	4039816a <submit+0x250>
403981a8:	00445503          	lhu	a0,4(s0)
403981ac:	a55ff0ef          	jal	40397c00 <release_slot>
403981b0:	b7e9                	j	4039817a <submit+0x260>
403981b2:	f8700493          	li	s1,-121
403981b6:	b599                	j	40397ffc <submit+0xe2>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40397d44 <confirmed>:
40397d44:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40397d48:	08a79363          	bne	a5,a0,40397dce <confirmed+0x8a>
40397d4c:	3fcc77b7          	lui	a5,0x3fcc7
40397d50:	24c7c783          	lbu	a5,588(a5) # 3fcc724c <txbuf>
40397d54:	1101                	addi	sp,sp,-32
40397d56:	cc22                	sw	s0,24(sp)
40397d58:	ce06                	sw	ra,28(sp)
40397d5a:	ca26                	sw	s1,20(sp)
40397d5c:	842e                	mv	s0,a1
40397d5e:	06b79363          	bne	a5,a1,40397dc4 <confirmed+0x80>
40397d62:	3fcc84b7          	lui	s1,0x3fcc8
40397d66:	8a84a783          	lw	a5,-1880(s1) # 3fcc78a8 <extra>
40397d6a:	85aa                	mv	a1,a0
40397d6c:	cb89                	beqz	a5,40397d7e <confirmed+0x3a>
40397d6e:	c62a                	sw	a0,12(sp)
40397d70:	8a84a503          	lw	a0,-1880(s1)
40397d74:	e8dff0ef          	jal	40397c00 <release_slot>
40397d78:	45b2                	lw	a1,12(sp)
40397d7a:	8a04a423          	sw	zero,-1880(s1)
40397d7e:	3fcc74b7          	lui	s1,0x3fcc7
40397d82:	47fd                	li	a5,31
40397d84:	22448493          	addi	s1,s1,548 # 3fcc7224 <trace>
40397d88:	02f41b63          	bne	s0,a5,40397dbe <confirmed+0x7a>
40397d8c:	3fcc77b7          	lui	a5,0x3fcc7
40397d90:	07478793          	addi	a5,a5,116 # 3fcc7074 <capture>
40397d94:	47dc                	lw	a5,12(a5)
40397d96:	c785                	beqz	a5,40397dbe <confirmed+0x7a>
40397d98:	47a5                	li	a5,9
40397d9a:	02f587b3          	mul	a5,a1,a5
40397d9e:	40d8                	lw	a4,4(s1)
40397da0:	3fcc7537          	lui	a0,0x3fcc7
40397da4:	19450513          	addi	a0,a0,404 # 3fcc7194 <capture+0x120>
40397da8:	97ba                	add	a5,a5,a4
40397daa:	4739                	li	a4,14
40397dac:	02e787b3          	mul	a5,a5,a4
40397db0:	3fcc8737          	lui	a4,0x3fcc8
40397db4:	8bc72603          	lw	a2,-1860(a4) # 3fcc78bc <desc>
40397db8:	963e                	add	a2,a2,a5
40397dba:	acee90ef          	jal	40381088 <snapshot>
40397dbe:	0330000f          	fence	rw,rw
40397dc2:	c8c0                	sw	s0,20(s1)
40397dc4:	40f2                	lw	ra,28(sp)
40397dc6:	4462                	lw	s0,24(sp)
40397dc8:	44d2                	lw	s1,20(sp)
40397dca:	6105                	addi	sp,sp,32
40397dcc:	8082                	ret
40397dce:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403981b8 <transmit>:
403981b8:	3fcc87b7          	lui	a5,0x3fcc8
403981bc:	8ac7a783          	lw	a5,-1876(a5) # 3fcc78ac <registered>
403981c0:	1c078c63          	beqz	a5,40398398 <transmit+0x1e0>
403981c4:	715d                	addi	sp,sp,-80
403981c6:	d85a                	sw	s6,48(sp)
403981c8:	8501a683          	lw	a3,-1968(gp) # 3fcbb450 <owner>
403981cc:	c686                	sw	ra,76(sp)
403981ce:	c4a2                	sw	s0,72(sp)
403981d0:	c2a6                	sw	s1,68(sp)
403981d2:	c0ca                	sw	s2,64(sp)
403981d4:	de4e                	sw	s3,60(sp)
403981d6:	dc52                	sw	s4,56(sp)
403981d8:	da56                	sw	s5,52(sp)
403981da:	d65e                	sw	s7,44(sp)
403981dc:	d462                	sw	s8,40(sp)
403981de:	4715                	li	a4,5
403981e0:	f8300793          	li	a5,-125
403981e4:	16d76e63          	bltu	a4,a3,40398360 <transmit+0x1a8>
403981e8:	3fcc7437          	lui	s0,0x3fcc7
403981ec:	22440413          	addi	s0,s0,548 # 3fcc7224 <trace>
403981f0:	892e                	mv	s2,a1
403981f2:	84aa                	mv	s1,a0
403981f4:	02800613          	li	a2,40
403981f8:	4581                	li	a1,0
403981fa:	8522                	mv	a0,s0
403981fc:	ffc68097          	auipc	ra,0xffc68
40398200:	158080e7          	jalr	344(ra) # 40000354 <memset>
40398204:	3fcc77b7          	lui	a5,0x3fcc7
40398208:	24c78c13          	addi	s8,a5,588 # 3fcc724c <txbuf>
4039820c:	864a                	mv	a2,s2
4039820e:	85a6                	mv	a1,s1
40398210:	8562                	mv	a0,s8
40398212:	d91fa0ef          	jal	40392fa2 <memcpy>
40398216:	3fcbf537          	lui	a0,0x3fcbf
4039821a:	3fcc87b7          	lui	a5,0x3fcc8
4039821e:	864a                	mv	a2,s2
40398220:	85a6                	mv	a1,s1
40398222:	90450513          	addi	a0,a0,-1788 # 3fcbe904 <__c.2+0x2b24>
40398226:	8927ae23          	sw	s2,-1892(a5) # 3fcc789c <txlen>
4039822a:	06400993          	li	s3,100
4039822e:	ba3ff0ef          	jal	40397dd0 <printp.part.0>
40398232:	3fcc8a37          	lui	s4,0x3fcc8
40398236:	3fcc8937          	lui	s2,0x3fcc8
4039823a:	f8600b93          	li	s7,-122
4039823e:	8a0a2223          	sw	zero,-1884(s4) # 3fcc78a4 <completed>
40398242:	0330000f          	fence	rw,rw
40398246:	4505                	li	a0,1
40398248:	85e2                	mv	a1,s8
4039824a:	937f00ef          	jal	40388b80 <r_btdm_vnd_offload_post>
4039824e:	14051963          	bnez	a0,403983a0 <transmit+0x1e8>
40398252:	09600a93          	li	s5,150
40398256:	8a4a2783          	lw	a5,-1884(s4)
4039825a:	e799                	bnez	a5,40398268 <transmit+0xb0>
4039825c:	4505                	li	a0,1
4039825e:	1afd                	addi	s5,s5,-1
40398260:	af4f90ef          	jal	40391554 <vTaskDelay>
40398264:	fe0a99e3          	bnez	s5,40398256 <transmit+0x9e>
40398268:	8a4a2783          	lw	a5,-1884(s4)
4039826c:	e781                	bnez	a5,40398274 <transmit+0xbc>
4039826e:	f8100793          	li	a5,-127
40398272:	a0fd                	j	40398360 <transmit+0x1a8>
40398274:	8a092783          	lw	a5,-1888(s2) # 3fcc78a0 <submit_rc>
40398278:	11778163          	beq	a5,s7,4039837a <transmit+0x1c2>
4039827c:	25800993          	li	s3,600
40398280:	8a092783          	lw	a5,-1888(s2)
40398284:	eb89                	bnez	a5,40398296 <transmit+0xde>
40398286:	485c                	lw	a5,20(s0)
40398288:	e799                	bnez	a5,40398296 <transmit+0xde>
4039828a:	4505                	li	a0,1
4039828c:	19fd                	addi	s3,s3,-1
4039828e:	ac6f90ef          	jal	40391554 <vTaskDelay>
40398292:	fe0997e3          	bnez	s3,40398280 <transmit+0xc8>
40398296:	8a092583          	lw	a1,-1888(s2)
4039829a:	4010                	lw	a2,0(s0)
4039829c:	8501a683          	lw	a3,-1968(gp) # 3fcbb450 <owner>
403982a0:	4058                	lw	a4,4(s0)
403982a2:	445c                	lw	a5,12(s0)
403982a4:	00842803          	lw	a6,8(s0)
403982a8:	01042883          	lw	a7,16(s0)
403982ac:	5048                	lw	a0,36(s0)
403982ae:	02042303          	lw	t1,32(s0)
403982b2:	01c42e03          	lw	t3,28(s0)
403982b6:	01842e83          	lw	t4,24(s0)
403982ba:	01442f03          	lw	t5,20(s0)
403982be:	c02a                	sw	a0,0(sp)
403982c0:	3fcbf537          	lui	a0,0x3fcbf
403982c4:	c87a                	sw	t5,16(sp)
403982c6:	c676                	sw	t4,12(sp)
403982c8:	c472                	sw	t3,8(sp)
403982ca:	c21a                	sw	t1,4(sp)
403982cc:	59850513          	addi	a0,a0,1432 # 3fcbf598 <__c.2+0x37b8>
403982d0:	6be210ef          	jal	403b998e <printf>
403982d4:	0004c703          	lbu	a4,0(s1)
403982d8:	47fd                	li	a5,31
403982da:	06f71e63          	bne	a4,a5,40398356 <transmit+0x19e>
403982de:	3fcc76b7          	lui	a3,0x3fcc7
403982e2:	07468693          	addi	a3,a3,116 # 3fcc7074 <capture>
403982e6:	46d8                	lw	a4,12(a3)
403982e8:	0046d583          	lhu	a1,4(a3)
403982ec:	4a9c                	lw	a5,16(a3)
403982ee:	4694                	lw	a3,8(a3)
403982f0:	3fcbf537          	lui	a0,0x3fcbf
403982f4:	0035f613          	andi	a2,a1,3
403982f8:	8a8d                	andi	a3,a3,3
403982fa:	60850513          	addi	a0,a0,1544 # 3fcbf608 <__c.2+0x3828>
403982fe:	690210ef          	jal	403b998e <printf>
40398302:	3fcc75b7          	lui	a1,0x3fcc7
40398306:	3fcbf537          	lui	a0,0x3fcbf
4039830a:	08c58593          	addi	a1,a1,140 # 3fcc708c <capture+0x18>
4039830e:	65450513          	addi	a0,a0,1620 # 3fcbf654 <__c.2+0x3874>
40398312:	b1fff0ef          	jal	40397e30 <show_image>
40398316:	3fcc75b7          	lui	a1,0x3fcc7
4039831a:	3fcbf537          	lui	a0,0x3fcbf
4039831e:	0e458593          	addi	a1,a1,228 # 3fcc70e4 <capture+0x70>
40398322:	66050513          	addi	a0,a0,1632 # 3fcbf660 <__c.2+0x3880>
40398326:	b0bff0ef          	jal	40397e30 <show_image>
4039832a:	3fcc75b7          	lui	a1,0x3fcc7
4039832e:	3fcbf537          	lui	a0,0x3fcbf
40398332:	13c58593          	addi	a1,a1,316 # 3fcc713c <capture+0xc8>
40398336:	66450513          	addi	a0,a0,1636 # 3fcbf664 <__c.2+0x3884>
4039833a:	af7ff0ef          	jal	40397e30 <show_image>
4039833e:	3fcc75b7          	lui	a1,0x3fcc7
40398342:	3fcbf537          	lui	a0,0x3fcbf
40398346:	19458593          	addi	a1,a1,404 # 3fcc7194 <capture+0x120>
4039834a:	66c50513          	addi	a0,a0,1644 # 3fcbf66c <__c.2+0x388c>
4039834e:	ae3ff0ef          	jal	40397e30 <show_image>
40398352:	9cbff0ef          	jal	40397d1c <release_capture>
40398356:	8a092783          	lw	a5,-1888(s2)
4039835a:	c79d                	beqz	a5,40398388 <transmit+0x1d0>
4039835c:	8a092783          	lw	a5,-1888(s2)
40398360:	40b6                	lw	ra,76(sp)
40398362:	4426                	lw	s0,72(sp)
40398364:	4496                	lw	s1,68(sp)
40398366:	4906                	lw	s2,64(sp)
40398368:	59f2                	lw	s3,60(sp)
4039836a:	5a62                	lw	s4,56(sp)
4039836c:	5ad2                	lw	s5,52(sp)
4039836e:	5b42                	lw	s6,48(sp)
40398370:	5bb2                	lw	s7,44(sp)
40398372:	5c22                	lw	s8,40(sp)
40398374:	853e                	mv	a0,a5
40398376:	6161                	addi	sp,sp,80
40398378:	8082                	ret
4039837a:	4509                	li	a0,2
4039837c:	19fd                	addi	s3,s3,-1
4039837e:	9d6f90ef          	jal	40391554 <vTaskDelay>
40398382:	ea099ee3          	bnez	s3,4039823e <transmit+0x86>
40398386:	bddd                	j	4039827c <transmit+0xc4>
40398388:	4854                	lw	a3,20(s0)
4039838a:	0004c703          	lbu	a4,0(s1)
4039838e:	fce689e3          	beq	a3,a4,40398360 <transmit+0x1a8>
40398392:	f8000793          	li	a5,-128
40398396:	b7e9                	j	40398360 <transmit+0x1a8>
40398398:	f8300793          	li	a5,-125
4039839c:	853e                	mv	a0,a5
4039839e:	8082                	ret
403983a0:	f8200793          	li	a5,-126
403983a4:	bf75                	j	40398360 <transmit+0x1a8>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403987ea <radio_cis>:
403987ea:	7159                	addi	sp,sp,-112
403987ec:	d0ca                	sw	s2,96(sp)
403987ee:	8501a703          	lw	a4,-1968(gp) # 3fcbb450 <owner>
403987f2:	d686                	sw	ra,108(sp)
403987f4:	d4a2                	sw	s0,104(sp)
403987f6:	d2a6                	sw	s1,100(sp)
403987f8:	cece                	sw	s3,92(sp)
403987fa:	ccd2                	sw	s4,88(sp)
403987fc:	cad6                	sw	s5,84(sp)
403987fe:	c8da                	sw	s6,80(sp)
40398800:	c6de                	sw	s7,76(sp)
40398802:	c4e2                	sw	s8,72(sp)
40398804:	c2e6                	sw	s9,68(sp)
40398806:	c0ea                	sw	s10,64(sp)
40398808:	4795                	li	a5,5
4039880a:	42e7e263          	bltu	a5,a4,40398c2e <radio_cis+0x444>
4039880e:	47e1                	li	a5,24
40398810:	85aa                	mv	a1,a0
40398812:	02f50863          	beq	a0,a5,40398842 <radio_cis+0x58>
40398816:	3fcbf537          	lui	a0,0x3fcbf
4039881a:	7dc50513          	addi	a0,a0,2012 # 3fcbf7dc <__c.2+0x39fc>
4039881e:	170210ef          	jal	403b998e <printf>
40398822:	f7800513          	li	a0,-136
40398826:	50b6                	lw	ra,108(sp)
40398828:	5426                	lw	s0,104(sp)
4039882a:	5496                	lw	s1,100(sp)
4039882c:	5906                	lw	s2,96(sp)
4039882e:	49f6                	lw	s3,92(sp)
40398830:	4a66                	lw	s4,88(sp)
40398832:	4ad6                	lw	s5,84(sp)
40398834:	4b46                	lw	s6,80(sp)
40398836:	4bb6                	lw	s7,76(sp)
40398838:	4c26                	lw	s8,72(sp)
4039883a:	4c96                	lw	s9,68(sp)
4039883c:	4d06                	lw	s10,64(sp)
4039883e:	6165                	addi	sp,sp,112
40398840:	8082                	ret
40398842:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40398846:	05a00713          	li	a4,90
4039884a:	3fcc89b7          	lui	s3,0x3fcc8
4039884e:	02e787b3          	mul	a5,a5,a4
40398852:	8b49a703          	lw	a4,-1868(s3) # 3fcc78b4 <cs>
40398856:	4671                	li	a2,28
40398858:	4581                	li	a1,0
4039885a:	1048                	addi	a0,sp,36
4039885c:	3fcc7437          	lui	s0,0x3fcc7
40398860:	20040413          	addi	s0,s0,512 # 3fcc7200 <reply>
40398864:	05078793          	addi	a5,a5,80
40398868:	97ba                	add	a5,a5,a4
4039886a:	0007d483          	lhu	s1,0(a5)
4039886e:	020007b7          	lui	a5,0x2000
40398872:	07fd                	addi	a5,a5,31 # 200001f <CSR_UINTSTATUS+0x1fff36e>
40398874:	ce3e                	sw	a5,28(sp)
40398876:	4789                	li	a5,2
40398878:	d03e                	sw	a5,32(sp)
4039887a:	ffc68097          	auipc	ra,0xffc68
4039887e:	ada080e7          	jalr	-1318(ra) # 40000354 <memset>
40398882:	6789                	lui	a5,0x2
40398884:	71078793          	addi	a5,a5,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40398888:	02f112a3          	sh	a5,37(sp)
4039888c:	02f11423          	sh	a5,40(sp)
40398890:	478d                	li	a5,3
40398892:	02f107a3          	sb	a5,47(sp)
40398896:	4e200793          	li	a5,1250
4039889a:	02f11823          	sh	a5,48(sp)
4039889e:	080107b7          	lui	a5,0x8010
403988a2:	10178793          	addi	a5,a5,257 # 8010101 <CSR_UINTSTATUS+0x800f450>
403988a6:	02f129a3          	sw	a5,51(sp)
403988aa:	6785                	lui	a5,0x1
403988ac:	dac78793          	addi	a5,a5,-596 # dac <CSR_UINTSTATUS+0xfb>
403988b0:	02f11c23          	sh	a5,56(sp)
403988b4:	04c2                	slli	s1,s1,0x10
403988b6:	6785                	lui	a5,0x1
403988b8:	80c1                	srli	s1,s1,0x10
403988ba:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
403988be:	02800713          	li	a4,40
403988c2:	02f11da3          	sh	a5,59(sp)
403988c6:	00c48793          	addi	a5,s1,12
403988ca:	02f11f23          	sh	a5,62(sp)
403988ce:	00042023          	sw	zero,0(s0)
403988d2:	02e100a3          	sb	a4,33(sp)
403988d6:	02e105a3          	sb	a4,43(sp)
403988da:	3fcc87b7          	lui	a5,0x3fcc8
403988de:	4705                	li	a4,1
403988e0:	8ae7a823          	sw	a4,-1872(a5) # 3fcc78b0 <active>
403988e4:	03e14603          	lbu	a2,62(sp)
403988e8:	03f14783          	lbu	a5,63(sp)
403988ec:	3fcc0537          	lui	a0,0x3fcc0
403988f0:	85a6                	mv	a1,s1
403988f2:	07a2                	slli	a5,a5,0x8
403988f4:	963e                	add	a2,a2,a5
403988f6:	80c50513          	addi	a0,a0,-2036 # 3fcbf80c <__c.2+0x3a2c>
403988fa:	094210ef          	jal	403b998e <printf>
403988fe:	a21e70ef          	jal	4038031e <esp_timer_get_time>
40398902:	84aa                	mv	s1,a0
40398904:	8aae                	mv	s5,a1
40398906:	0868                	addi	a0,sp,28
40398908:	02400593          	li	a1,36
4039890c:	8adff0ef          	jal	403981b8 <transmit>
40398910:	f919                	bnez	a0,40398826 <radio_cis+0x3c>
40398912:	02626a37          	lui	s4,0x2626
40398916:	a00a0a13          	addi	s4,s4,-1536 # 2625a00 <CSR_UINTSTATUS+0x2624d4f>
4039891a:	9a26                	add	s4,s4,s1
4039891c:	009a34b3          	sltu	s1,s4,s1
40398920:	9ffe70ef          	jal	4038031e <esp_timer_get_time>
40398924:	3fce0b37          	lui	s6,0x3fce0
40398928:	94d6                	add	s1,s1,s5
4039892a:	c9cb0b13          	addi	s6,s6,-868 # 3fcdfc9c <lld_con_env>
4039892e:	8aaa                	mv	s5,a0
40398930:	401c                	lw	a5,0(s0)
40398932:	2a078863          	beqz	a5,40398be2 <radio_cis+0x3f8>
40398936:	ab5ff0ef          	jal	403983ea <radio_drain>
4039893a:	9e5e70ef          	jal	4038031e <esp_timer_get_time>
4039893e:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40398942:	05a00713          	li	a4,90
40398946:	3fcc86b7          	lui	a3,0x3fcc8
4039894a:	02e787b3          	mul	a5,a5,a4
4039894e:	8b49a703          	lw	a4,-1868(s3)
40398952:	8706a683          	lw	a3,-1936(a3) # 3fcc7870 <written>
40398956:	415505b3          	sub	a1,a0,s5
4039895a:	3fcc0537          	lui	a0,0x3fcc0
4039895e:	82850513          	addi	a0,a0,-2008 # 3fcbf828 <__c.2+0x3a48>
40398962:	05078793          	addi	a5,a5,80
40398966:	97ba                	add	a5,a5,a4
40398968:	3fcc8737          	lui	a4,0x3fcc8
4039896c:	0007d603          	lhu	a2,0(a5)
40398970:	86872703          	lw	a4,-1944(a4) # 3fcc7868 <lost>
40398974:	401c                	lw	a5,0(s0)
40398976:	018210ef          	jal	403b998e <printf>
4039897a:	3fcc77b7          	lui	a5,0x3fcc7
4039897e:	07478793          	addi	a5,a5,116 # 3fcc7074 <capture>
40398982:	10078713          	addi	a4,a5,256
40398986:	18078793          	addi	a5,a5,384
4039898a:	5f2c                	lw	a1,120(a4)
4039898c:	5f70                	lw	a2,124(a4)
4039898e:	43d4                	lw	a3,4(a5)
40398990:	4798                	lw	a4,8(a5)
40398992:	439c                	lw	a5,0(a5)
40398994:	3fcc0537          	lui	a0,0x3fcc0
40398998:	86450513          	addi	a0,a0,-1948 # 3fcbf864 <__c.2+0x3a84>
4039899c:	7f3200ef          	jal	403b998e <printf>
403989a0:	401c                	lw	a5,0(s0)
403989a2:	26078563          	beqz	a5,40398c0c <radio_cis+0x422>
403989a6:	0330000f          	fence	rw,rw
403989aa:	4010                	lw	a2,0(s0)
403989ac:	02f00793          	li	a5,47
403989b0:	fff60713          	addi	a4,a2,-1
403989b4:	00e7ec63          	bltu	a5,a4,403989cc <radio_cis+0x1e2>
403989b8:	3fcc75b7          	lui	a1,0x3fcc7
403989bc:	3fcc0537          	lui	a0,0x3fcc0
403989c0:	20858593          	addi	a1,a1,520 # 3fcc7208 <reply+0x8>
403989c4:	8c050513          	addi	a0,a0,-1856 # 3fcbf8c0 <__c.2+0x3ae0>
403989c8:	c08ff0ef          	jal	40397dd0 <printp.part.0>
403989cc:	00844703          	lbu	a4,8(s0)
403989d0:	02000793          	li	a5,32
403989d4:	f7d00513          	li	a0,-131
403989d8:	e4f717e3          	bne	a4,a5,40398826 <radio_cis+0x3c>
403989dc:	4018                	lw	a4,0(s0)
403989de:	47a5                	li	a5,9
403989e0:	e4f713e3          	bne	a4,a5,40398826 <radio_cis+0x3c>
403989e4:	00944703          	lbu	a4,9(s0)
403989e8:	00a44a83          	lbu	s5,10(s0)
403989ec:	00b44783          	lbu	a5,11(s0)
403989f0:	3fcc0537          	lui	a0,0x3fcc0
403989f4:	0aa2                	slli	s5,s5,0x8
403989f6:	07c2                	slli	a5,a5,0x10
403989f8:	9abe                	add	s5,s5,a5
403989fa:	9aba                	add	s5,s5,a4
403989fc:	00c44703          	lbu	a4,12(s0)
40398a00:	00d44603          	lbu	a2,13(s0)
40398a04:	00e44783          	lbu	a5,14(s0)
40398a08:	85d6                	mv	a1,s5
40398a0a:	0622                	slli	a2,a2,0x8
40398a0c:	07c2                	slli	a5,a5,0x10
40398a0e:	963e                	add	a2,a2,a5
40398a10:	00f44783          	lbu	a5,15(s0)
40398a14:	01044483          	lbu	s1,16(s0)
40398a18:	00e60b33          	add	s6,a2,a4
40398a1c:	4058                	lw	a4,4(s0)
40398a1e:	04a2                	slli	s1,s1,0x8
40398a20:	94be                	add	s1,s1,a5
40398a22:	86a6                	mv	a3,s1
40398a24:	865a                	mv	a2,s6
40398a26:	8c450513          	addi	a0,a0,-1852 # 3fcbf8c4 <__c.2+0x3ae4>
40398a2a:	765200ef          	jal	403b998e <printf>
40398a2e:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40398a32:	05a00713          	li	a4,90
40398a36:	015b3533          	sltu	a0,s6,s5
40398a3a:	02e787b3          	mul	a5,a5,a4
40398a3e:	8b49a703          	lw	a4,-1868(s3)
40398a42:	05078793          	addi	a5,a5,80
40398a46:	97ba                	add	a5,a5,a4
40398a48:	1f4ab713          	sltiu	a4,s5,500
40398a4c:	0007d583          	lhu	a1,0(a5)
40398a50:	8d59                	or	a0,a0,a4
40398a52:	6719                	lui	a4,0x6
40398a54:	03e14683          	lbu	a3,62(sp)
40398a58:	5f370713          	addi	a4,a4,1523 # 65f3 <CSR_UINTSTATUS+0x5942>
40398a5c:	01673733          	sltu	a4,a4,s6
40398a60:	03f14783          	lbu	a5,63(sp)
40398a64:	05c2                	slli	a1,a1,0x10
40398a66:	8f49                	or	a4,a4,a0
40398a68:	81c1                	srli	a1,a1,0x10
40398a6a:	0ff6f693          	zext.b	a3,a3
40398a6e:	1c071363          	bnez	a4,40398c34 <radio_cis+0x44a>
40398a72:	07a2                	slli	a5,a5,0x8
40398a74:	97b6                	add	a5,a5,a3
40398a76:	40f487b3          	sub	a5,s1,a5
40398a7a:	07c2                	slli	a5,a5,0x10
40398a7c:	6711                	lui	a4,0x4
40398a7e:	177d                	addi	a4,a4,-1 # 3fff <CSR_UINTSTATUS+0x334e>
40398a80:	87c1                	srai	a5,a5,0x10
40398a82:	97ba                	add	a5,a5,a4
40398a84:	6721                	lui	a4,0x8
40398a86:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
40398a88:	1af76663          	bltu	a4,a5,40398c34 <radio_cis+0x44a>
40398a8c:	6a09                	lui	s4,0x2
40398a8e:	710a0a13          	addi	s4,s4,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40398a92:	034afa33          	remu	s4,s5,s4
40398a96:	6785                	lui	a5,0x1
40398a98:	9c478793          	addi	a5,a5,-1596 # 9c4 <ALIGN_VECTOR_TABLE+0x8c4>
40398a9c:	f7c00513          	li	a0,-132
40398aa0:	800a0713          	addi	a4,s4,-2048
40398aa4:	a5470713          	addi	a4,a4,-1452
40398aa8:	d6e7efe3          	bltu	a5,a4,40398826 <radio_cis+0x3c>
40398aac:	6785                	lui	a5,0x1
40398aae:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
40398ab2:	415b0633          	sub	a2,s6,s5
40398ab6:	414787b3          	sub	a5,a5,s4
40398aba:	d6c7e6e3          	bltu	a5,a2,40398826 <radio_cis+0x3c>
40398abe:	40b487b3          	sub	a5,s1,a1
40398ac2:	07c2                	slli	a5,a5,0x10
40398ac4:	83c1                	srli	a5,a5,0x10
40398ac6:	6711                	lui	a4,0x4
40398ac8:	17e1                	addi	a5,a5,-8
40398aca:	175d                	addi	a4,a4,-9 # 3ff7 <CSR_UINTSTATUS+0x3346>
40398acc:	00f77663          	bgeu	a4,a5,40398ad8 <radio_cis+0x2ee>
40398ad0:	00a58493          	addi	s1,a1,10
40398ad4:	04c2                	slli	s1,s1,0x10
40398ad6:	80c1                	srli	s1,s1,0x10
40398ad8:	3fcc0537          	lui	a0,0x3fcc0
40398adc:	86d2                	mv	a3,s4
40398ade:	8626                	mv	a2,s1
40398ae0:	8f050513          	addi	a0,a0,-1808 # 3fcbf8f0 <__c.2+0x3b10>
40398ae4:	6ab200ef          	jal	403b998e <printf>
40398ae8:	02100793          	li	a5,33
40398aec:	c63e                	sw	a5,12(sp)
40398aee:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40398af2:	05a00693          	li	a3,90
40398af6:	8b49a703          	lw	a4,-1868(s3)
40398afa:	02d787b3          	mul	a5,a5,a3
40398afe:	c802                	sw	zero,16(sp)
40398b00:	ca02                	sw	zero,20(sp)
40398b02:	cc02                	sw	zero,24(sp)
40398b04:	8e89cb37          	lui	s6,0x8e89c
40398b08:	80000bb7          	lui	s7,0x80000
40398b0c:	ed6b0b13          	addi	s6,s6,-298 # 8e89bed6 <SYSTEM+0x2e7dbed6>
40398b10:	1bfd                	addi	s7,s7,-1 # 7fffffff <SYSTEM+0x1ff3ffff>
40398b12:	4ce1                	li	s9,24
40398b14:	4c69                	li	s8,26
40398b16:	00c78693          	addi	a3,a5,12
40398b1a:	07b9                	addi	a5,a5,14
40398b1c:	96ba                	add	a3,a3,a4
40398b1e:	973e                	add	a4,a4,a5
40398b20:	0006d683          	lhu	a3,0(a3)
40398b24:	00075a83          	lhu	s5,0(a4)
40398b28:	0ac2                	slli	s5,s5,0x10
40398b2a:	00daeab3          	or	s5,s5,a3
40398b2e:	ccee90ef          	jal	40381ffc <esp_random>
40398b32:	01654733          	xor	a4,a0,s6
40398b36:	fff70793          	addi	a5,a4,-1
40398b3a:	8ff9                	and	a5,a5,a4
40398b3c:	8d2a                	mv	s10,a0
40398b3e:	dbe5                	beqz	a5,40398b2e <radio_cis+0x344>
40398b40:	00aac733          	xor	a4,s5,a0
40398b44:	fff70793          	addi	a5,a4,-1
40398b48:	8ff9                	and	a5,a5,a4
40398b4a:	d3f5                	beqz	a5,40398b2e <radio_cis+0x344>
40398b4c:	01051793          	slli	a5,a0,0x10
40398b50:	83c1                	srli	a5,a5,0x10
40398b52:	01055713          	srli	a4,a0,0x10
40398b56:	00e79a63          	bne	a5,a4,40398b6a <radio_cis+0x380>
40398b5a:	00855793          	srli	a5,a0,0x8
40398b5e:	0ff57713          	zext.b	a4,a0
40398b62:	0ff7f793          	zext.b	a5,a5
40398b66:	fcf704e3          	beq	a4,a5,40398b2e <radio_cis+0x344>
40398b6a:	001d5993          	srli	s3,s10,0x1
40398b6e:	01a9c9b3          	xor	s3,s3,s10
40398b72:	0179f9b3          	and	s3,s3,s7
40398b76:	854e                	mv	a0,s3
40398b78:	ffc68097          	auipc	ra,0xffc68
40398b7c:	d10080e7          	jalr	-752(ra) # 40000888 <__popcountsi2>
40398b80:	faacc7e3          	blt	s9,a0,40398b2e <radio_cis+0x344>
40398b84:	01a9d713          	srli	a4,s3,0x1a
40398b88:	fff70793          	addi	a5,a4,-1
40398b8c:	8ff9                	and	a5,a5,a4
40398b8e:	d3c5                	beqz	a5,40398b2e <radio_cis+0x344>
40398b90:	4781                	li	a5,0
40398b92:	00f9d733          	srl	a4,s3,a5
40398b96:	03f77713          	andi	a4,a4,63
40398b9a:	db51                	beqz	a4,40398b2e <radio_cis+0x344>
40398b9c:	0785                	addi	a5,a5,1
40398b9e:	ff879ae3          	bne	a5,s8,40398b92 <radio_cis+0x3a8>
40398ba2:	a60017b7          	lui	a5,0xa6001
40398ba6:	ea678793          	addi	a5,a5,-346 # a6000ea6 <SYSTEM+0x45f40ea6>
40398baa:	ca3e                	sw	a5,20(sp)
40398bac:	45c1                	li	a1,16
40398bae:	47b9                	li	a5,14
40398bb0:	0068                	addi	a0,sp,12
40398bb2:	01a126a3          	sw	s10,13(sp)
40398bb6:	014118a3          	sh	s4,17(sp)
40398bba:	000109a3          	sb	zero,19(sp)
40398bbe:	00f11c23          	sh	a5,24(sp)
40398bc2:	00911d23          	sh	s1,26(sp)
40398bc6:	00042023          	sw	zero,0(s0)
40398bca:	deeff0ef          	jal	403981b8 <transmit>
40398bce:	c4051ce3          	bnez	a0,40398826 <radio_cis+0x3c>
40398bd2:	8501a503          	lw	a0,-1968(gp) # 3fcbb450 <owner>
40398bd6:	00d10693          	addi	a3,sp,13
40398bda:	8652                	mv	a2,s4
40398bdc:	85a6                	mv	a1,s1
40398bde:	206d                	jal	40398c88 <iso_start>
40398be0:	b199                	j	40398826 <radio_cis+0x3c>
40398be2:	f3ce70ef          	jal	4038031e <esp_timer_get_time>
40398be6:	0095c663          	blt	a1,s1,40398bf2 <radio_cis+0x408>
40398bea:	d4b496e3          	bne	s1,a1,40398936 <radio_cis+0x14c>
40398bee:	d54574e3          	bgeu	a0,s4,40398936 <radio_cis+0x14c>
40398bf2:	8501a783          	lw	a5,-1968(gp) # 3fcbb450 <owner>
40398bf6:	078a                	slli	a5,a5,0x2
40398bf8:	97da                	add	a5,a5,s6
40398bfa:	439c                	lw	a5,0(a5)
40398bfc:	d2078de3          	beqz	a5,40398936 <radio_cis+0x14c>
40398c00:	feaff0ef          	jal	403983ea <radio_drain>
40398c04:	4505                	li	a0,1
40398c06:	94ff80ef          	jal	40391554 <vTaskDelay>
40398c0a:	b31d                	j	40398930 <radio_cis+0x146>
40398c0c:	8501a703          	lw	a4,-1968(gp) # 3fcbb450 <owner>
40398c10:	3fce07b7          	lui	a5,0x3fce0
40398c14:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40398c18:	070a                	slli	a4,a4,0x2
40398c1a:	97ba                	add	a5,a5,a4
40398c1c:	4388                	lw	a0,0(a5)
40398c1e:	00153513          	seqz	a0,a0
40398c22:	40a00533          	neg	a0,a0
40398c26:	9971                	andi	a0,a0,-4
40398c28:	f7e50513          	addi	a0,a0,-130
40398c2c:	beed                	j	40398826 <radio_cis+0x3c>
40398c2e:	f7f00513          	li	a0,-129
40398c32:	bed5                	j	40398826 <radio_cis+0x3c>
40398c34:	f7c00513          	li	a0,-132
40398c38:	b6fd                	j	40398826 <radio_cis+0x3c>
