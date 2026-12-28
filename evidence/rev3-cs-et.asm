
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001b64a <r_lld_con_start>:
4001b64a:	7119                	addi	sp,sp,-128
4001b64c:	daa6                	sw	s1,116(sp)
4001b64e:	3fce04b7          	lui	s1,0x3fce0
4001b652:	00251793          	slli	a5,a0,0x2
4001b656:	c9c48493          	addi	s1,s1,-868 # 3fcdfc9c <lld_con_env>
4001b65a:	94be                	add	s1,s1,a5
4001b65c:	409c                	lw	a5,0(s1)
4001b65e:	de86                	sw	ra,124(sp)
4001b660:	dca2                	sw	s0,120(sp)
4001b662:	d8ca                	sw	s2,112(sp)
4001b664:	d6ce                	sw	s3,108(sp)
4001b666:	d4d2                	sw	s4,104(sp)
4001b668:	d2d6                	sw	s5,100(sp)
4001b66a:	d0da                	sw	s6,96(sp)
4001b66c:	cede                	sw	s7,92(sp)
4001b66e:	cce2                	sw	s8,88(sp)
4001b670:	cae6                	sw	s9,84(sp)
4001b672:	c8ea                	sw	s10,80(sp)
4001b674:	c6ee                	sw	s11,76(sp)
4001b676:	2a0795e3          	bnez	a5,4001c120 <r_lld_con_start+0xad6>
4001b67a:	3fce0c37          	lui	s8,0x3fce0
4001b67e:	f88c2783          	lw	a5,-120(s8) # 3fcdff88 <r_modules_funcs_p>
4001b682:	892e                	mv	s2,a1
4001b684:	89aa                	mv	s3,a0
4001b686:	1207a783          	lw	a5,288(a5)
4001b68a:	4581                	li	a1,0
4001b68c:	09c00513          	li	a0,156
4001b690:	9782                	jalr	a5
4001b692:	c088                	sw	a0,0(s1)
4001b694:	842a                	mv	s0,a0
4001b696:	3fce04b7          	lui	s1,0x3fce0
4001b69a:	260508e3          	beqz	a0,4001c10a <r_lld_con_start+0xac0>
4001b69e:	3fce0bb7          	lui	s7,0x3fce0
4001b6a2:	f8cba783          	lw	a5,-116(s7) # 3fcdff8c <r_ip_funcs_p>
4001b6a6:	2647a783          	lw	a5,612(a5)
4001b6aa:	9782                	jalr	a5
4001b6ac:	d42a                	sw	a0,40(sp)
4001b6ae:	4581                	li	a1,0
4001b6b0:	09c00613          	li	a2,156
4001b6b4:	8522                	mv	a0,s0
4001b6b6:	02010f23          	sb	zero,62(sp)
4001b6ba:	02010fa3          	sb	zero,63(sp)
4001b6be:	2203d0ef          	jal	400588de <memset>
4001b6c2:	f8cba783          	lw	a5,-116(s7)
4001b6c6:	33c7a703          	lw	a4,828(a5)
4001b6ca:	3487a783          	lw	a5,840(a5)
4001b6ce:	00042e23          	sw	zero,28(s0)
4001b6d2:	d018                	sw	a4,32(s0)
4001b6d4:	cc1c                	sw	a5,24(s0)
4001b6d6:	3ff1f7b7          	lui	a5,0x3ff1f
4001b6da:	e9e7c783          	lbu	a5,-354(a5) # 3ff1ee9e <rwip_priority+0xa>
4001b6de:	00042423          	sw	zero,8(s0)
4001b6e2:	09340723          	sb	s3,142(s0)
4001b6e6:	00f40b23          	sb	a5,22(s0)
4001b6ea:	6789                	lui	a5,0x2
4001b6ec:	00f41a23          	sh	a5,20(s0)
4001b6f0:	02494583          	lbu	a1,36(s2)
4001b6f4:	ffe5f793          	andi	a5,a1,-2
4001b6f8:	cf89                	beqz	a5,4001b712 <r_lld_con_start+0xc8>
4001b6fa:	f804a783          	lw	a5,-128(s1) # 3fcdff80 <r_plf_funcs_p>
4001b6fe:	6685                	lui	a3,0x1
4001b700:	3ff1b637          	lui	a2,0x3ff1b
4001b704:	47dc                	lw	a5,12(a5)
4001b706:	ade68693          	addi	a3,a3,-1314 # ade <RvExcFrameSize+0xa4e>
4001b70a:	dcc60613          	addi	a2,a2,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b70e:	4505                	li	a0,1
4001b710:	9782                	jalr	a5
4001b712:	08445783          	lhu	a5,132(s0)
4001b716:	02494703          	lbu	a4,36(s2)
4001b71a:	3ff1f6b7          	lui	a3,0x3ff1f
4001b71e:	9bf9                	andi	a5,a5,-2
4001b720:	8fd9                	or	a5,a5,a4
4001b722:	00794703          	lbu	a4,7(s2)
4001b726:	69c68693          	addi	a3,a3,1692 # 3ff1f69c <co_sca2ppm>
4001b72a:	4605                	li	a2,1
4001b72c:	070a                	slli	a4,a4,0x2
4001b72e:	06e41823          	sh	a4,112(s0)
4001b732:	00895703          	lhu	a4,8(s2)
4001b736:	070a                	slli	a4,a4,0x2
4001b738:	d038                	sw	a4,96(s0)
4001b73a:	00a95703          	lhu	a4,10(s2)
4001b73e:	070a                	slli	a4,a4,0x2
4001b740:	d078                	sw	a4,100(s0)
4001b742:	00c95703          	lhu	a4,12(s2)
4001b746:	06e41923          	sh	a4,114(s0)
4001b74a:	00e95703          	lhu	a4,14(s2)
4001b74e:	0716                	slli	a4,a4,0x5
4001b750:	d438                	sw	a4,104(s0)
4001b752:	01594703          	lbu	a4,21(s2)
4001b756:	08e406a3          	sb	a4,141(s0)
4001b75a:	01694703          	lbu	a4,22(s2)
4001b75e:	08041823          	sh	zero,144(s0)
4001b762:	08040923          	sb	zero,146(s0)
4001b766:	0706                	slli	a4,a4,0x1
4001b768:	9736                	add	a4,a4,a3
4001b76a:	00075703          	lhu	a4,0(a4)
4001b76e:	02042223          	sw	zero,36(s0)
4001b772:	02042823          	sw	zero,48(s0)
4001b776:	06e41d23          	sh	a4,122(s0)
4001b77a:	bff7f713          	andi	a4,a5,-1025
4001b77e:	01076713          	ori	a4,a4,16
4001b782:	08e41223          	sh	a4,132(s0)
4001b786:	476d                	li	a4,27
4001b788:	08e41323          	sh	a4,134(s0)
4001b78c:	06042e23          	sw	zero,124(s0)
4001b790:	08042023          	sw	zero,128(s0)
4001b794:	02594683          	lbu	a3,37(s2)
4001b798:	ffe68713          	addi	a4,a3,-2
4001b79c:	0ff77713          	zext.b	a4,a4
4001b7a0:	0ee671e3          	bgeu	a2,a4,4001c082 <r_lld_con_start+0xa38>
4001b7a4:	14800713          	li	a4,328
4001b7a8:	08e41423          	sh	a4,136(s0)
4001b7ac:	08e41523          	sh	a4,138(s0)
4001b7b0:	476d                	li	a4,27
4001b7b2:	08e40623          	sb	a4,140(s0)
4001b7b6:	08d409a3          	sb	a3,147(s0)
4001b7ba:	08d40a23          	sb	a3,148(s0)
4001b7be:	08040aa3          	sb	zero,149(s0)
4001b7c2:	8b85                	andi	a5,a5,1
4001b7c4:	cb81                	beqz	a5,4001b7d4 <r_lld_con_start+0x18a>
4001b7c6:	f8cba783          	lw	a5,-116(s7)
4001b7ca:	08e44503          	lbu	a0,142(s0)
4001b7ce:	36c7a783          	lw	a5,876(a5) # 236c <RvExcFrameSize+0x22dc>
4001b7d2:	9782                	jalr	a5
4001b7d4:	02494b03          	lbu	s6,36(s2)
4001b7d8:	f88c2783          	lw	a5,-120(s8)
4001b7dc:	03f10693          	addi	a3,sp,63
4001b7e0:	01603b33          	snez	s6,s6
4001b7e4:	1e07a783          	lw	a5,480(a5)
4001b7e8:	0b09                	addi	s6,s6,2
4001b7ea:	03e10613          	addi	a2,sp,62
4001b7ee:	85ce                	mv	a1,s3
4001b7f0:	855a                	mv	a0,s6
4001b7f2:	9782                	jalr	a5
4001b7f4:	3ff1f7b7          	lui	a5,0x3ff1f
4001b7f8:	eac7ca03          	lbu	s4,-340(a5) # 3ff1eeac <rwip_coex_cfg>
4001b7fc:	03f14d83          	lbu	s11,63(sp)
4001b800:	001a7a93          	andi	s5,s4,1
4001b804:	00aa9d13          	slli	s10,s5,0xa
4001b808:	008a1a93          	slli	s5,s4,0x8
4001b80c:	200afc93          	andi	s9,s5,512
4001b810:	03e14a83          	lbu	s5,62(sp)
4001b814:	0a1a                	slli	s4,s4,0x6
4001b816:	100a7a13          	andi	s4,s4,256
4001b81a:	0a9e                	slli	s5,s5,0x7
4001b81c:	f7faf713          	andi	a4,s5,-129
4001b820:	cf01                	beqz	a4,4001b838 <r_lld_con_start+0x1ee>
4001b822:	f804a703          	lw	a4,-128(s1)
4001b826:	3ff1b5b7          	lui	a1,0x3ff1b
4001b82a:	04200613          	li	a2,66
4001b82e:	4718                	lw	a4,8(a4)
4001b830:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b834:	4501                	li	a0,0
4001b836:	9702                	jalr	a4
4001b838:	0d9a                	slli	s11,s11,0x6
4001b83a:	fbfdf713          	andi	a4,s11,-65
4001b83e:	cf01                	beqz	a4,4001b856 <r_lld_con_start+0x20c>
4001b840:	f804a703          	lw	a4,-128(s1)
4001b844:	3ff1b5b7          	lui	a1,0x3ff1b
4001b848:	04300613          	li	a2,67
4001b84c:	4718                	lw	a4,8(a4)
4001b84e:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b852:	4501                	li	a0,0
4001b854:	9702                	jalr	a4
4001b856:	01baeab3          	or	s5,s5,s11
4001b85a:	01aaeab3          	or	s5,s5,s10
4001b85e:	019aeab3          	or	s5,s5,s9
4001b862:	014aeab3          	or	s5,s5,s4
4001b866:	05a00a13          	li	s4,90
4001b86a:	03498a33          	mul	s4,s3,s4
4001b86e:	f804a783          	lw	a5,-128(s1)
4001b872:	016aeab3          	or	s5,s5,s6
4001b876:	40000513          	li	a0,1024
4001b87a:	0bc7a783          	lw	a5,188(a5)
4001b87e:	0ac2                	slli	s5,s5,0x10
4001b880:	010ada93          	srli	s5,s5,0x10
4001b884:	9782                	jalr	a5
4001b886:	3fce0737          	lui	a4,0x3fce0
4001b88a:	96c70693          	addi	a3,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
4001b88e:	9552                	add	a0,a0,s4
4001b890:	01551023          	sh	s5,0(a0)
4001b894:	02594783          	lbu	a5,37(s2)
4001b898:	0436c683          	lbu	a3,67(a3)
4001b89c:	96c70d93          	addi	s11,a4,-1684
4001b8a0:	8abe                	mv	s5,a5
4001b8a2:	c28d                	beqz	a3,4001b8c4 <r_lld_con_start+0x27a>
4001b8a4:	ffe78713          	addi	a4,a5,-2
4001b8a8:	0ff77713          	zext.b	a4,a4
4001b8ac:	4685                	li	a3,1
4001b8ae:	00e6eb63          	bltu	a3,a4,4001b8c4 <r_lld_con_start+0x27a>
4001b8b2:	3fce0737          	lui	a4,0x3fce0
4001b8b6:	f9c72703          	lw	a4,-100(a4) # 3fcdff9c <p_lld_env>
4001b8ba:	0da74a83          	lbu	s5,218(a4)
4001b8be:	01503ab3          	snez	s5,s5
4001b8c2:	0a89                	addi	s5,s5,2
4001b8c4:	00279c93          	slli	s9,a5,0x2
4001b8c8:	ff3cf793          	andi	a5,s9,-13
4001b8cc:	cf81                	beqz	a5,4001b8e4 <r_lld_con_start+0x29a>
4001b8ce:	f804a783          	lw	a5,-128(s1)
4001b8d2:	3ff1b5b7          	lui	a1,0x3ff1b
4001b8d6:	18f00613          	li	a2,399
4001b8da:	479c                	lw	a5,8(a5)
4001b8dc:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b8e0:	4501                	li	a0,0
4001b8e2:	9782                	jalr	a5
4001b8e4:	ffcaf793          	andi	a5,s5,-4
4001b8e8:	cf81                	beqz	a5,4001b900 <r_lld_con_start+0x2b6>
4001b8ea:	f804a783          	lw	a5,-128(s1)
4001b8ee:	3ff1b5b7          	lui	a1,0x3ff1b
4001b8f2:	19000613          	li	a2,400
4001b8f6:	479c                	lw	a5,8(a5)
4001b8f8:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b8fc:	4501                	li	a0,0
4001b8fe:	9782                	jalr	a5
4001b900:	f804a783          	lw	a5,-128(s1)
4001b904:	40000513          	li	a0,1024
4001b908:	015ceab3          	or	s5,s9,s5
4001b90c:	0bc7a783          	lw	a5,188(a5)
4001b910:	9782                	jalr	a5
4001b912:	004a0793          	addi	a5,s4,4
4001b916:	953e                	add	a0,a0,a5
4001b918:	6785                	lui	a5,0x1
4001b91a:	10078793          	addi	a5,a5,256 # 1100 <RvExcFrameSize+0x1070>
4001b91e:	00faeab3          	or	s5,s5,a5
4001b922:	01551023          	sh	s5,0(a0)
4001b926:	fe09f793          	andi	a5,s3,-32
4001b92a:	cf81                	beqz	a5,4001b942 <r_lld_con_start+0x2f8>
4001b92c:	f804a783          	lw	a5,-128(s1)
4001b930:	3ff1b5b7          	lui	a1,0x3ff1b
4001b934:	0e600613          	li	a2,230
4001b938:	479c                	lw	a5,8(a5)
4001b93a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b93e:	4501                	li	a0,0
4001b940:	9782                	jalr	a5
4001b942:	f804a783          	lw	a5,-128(s1)
4001b946:	40000513          	li	a0,1024
4001b94a:	0bc7a783          	lw	a5,188(a5)
4001b94e:	9782                	jalr	a5
4001b950:	002a0793          	addi	a5,s4,2
4001b954:	953e                	add	a0,a0,a5
4001b956:	6785                	lui	a5,0x1
4001b958:	80078793          	addi	a5,a5,-2048 # 800 <RvExcFrameSize+0x770>
4001b95c:	00f9e7b3          	or	a5,s3,a5
4001b960:	07c2                	slli	a5,a5,0x10
4001b962:	83c1                	srli	a5,a5,0x10
4001b964:	00f51023          	sh	a5,0(a0)
4001b968:	00194a83          	lbu	s5,1(s2)
4001b96c:	00094783          	lbu	a5,0(s2)
4001b970:	40000513          	li	a0,1024
4001b974:	0aa2                	slli	s5,s5,0x8
4001b976:	00faeab3          	or	s5,s5,a5
4001b97a:	f804a783          	lw	a5,-128(s1)
4001b97e:	0bc7a783          	lw	a5,188(a5)
4001b982:	9782                	jalr	a5
4001b984:	00ca0793          	addi	a5,s4,12
4001b988:	953e                	add	a0,a0,a5
4001b98a:	01551023          	sh	s5,0(a0)
4001b98e:	00394a83          	lbu	s5,3(s2)
4001b992:	00294783          	lbu	a5,2(s2)
4001b996:	40000513          	li	a0,1024
4001b99a:	0aa2                	slli	s5,s5,0x8
4001b99c:	00faeab3          	or	s5,s5,a5
4001b9a0:	f804a783          	lw	a5,-128(s1)
4001b9a4:	0bc7a783          	lw	a5,188(a5)
4001b9a8:	9782                	jalr	a5
4001b9aa:	00ea0793          	addi	a5,s4,14
4001b9ae:	953e                	add	a0,a0,a5
4001b9b0:	01551023          	sh	s5,0(a0)
4001b9b4:	00594a83          	lbu	s5,5(s2)
4001b9b8:	00494783          	lbu	a5,4(s2)
4001b9bc:	40000513          	li	a0,1024
4001b9c0:	0aa2                	slli	s5,s5,0x8
4001b9c2:	00faeab3          	or	s5,s5,a5
4001b9c6:	f804a783          	lw	a5,-128(s1)
4001b9ca:	0bc7a783          	lw	a5,188(a5)
4001b9ce:	9782                	jalr	a5
4001b9d0:	010a0793          	addi	a5,s4,16
4001b9d4:	953e                	add	a0,a0,a5
4001b9d6:	f804a783          	lw	a5,-128(s1)
4001b9da:	01551023          	sh	s5,0(a0)
4001b9de:	00694a83          	lbu	s5,6(s2)
4001b9e2:	0bc7a783          	lw	a5,188(a5)
4001b9e6:	40000513          	li	a0,1024
4001b9ea:	0ac2                	slli	s5,s5,0x10
4001b9ec:	9782                	jalr	a5
4001b9ee:	012a0793          	addi	a5,s4,18
4001b9f2:	953e                	add	a0,a0,a5
4001b9f4:	010ada93          	srli	s5,s5,0x10
4001b9f8:	01551023          	sh	s5,0(a0)
4001b9fc:	08d44a83          	lbu	s5,141(s0)
4001ba00:	02694783          	lbu	a5,38(s2)
4001ba04:	40000513          	li	a0,1024
4001ba08:	01fafa93          	andi	s5,s5,31
4001ba0c:	07ba                	slli	a5,a5,0xe
4001ba0e:	0aa2                	slli	s5,s5,0x8
4001ba10:	00faeab3          	or	s5,s5,a5
4001ba14:	77e1                	lui	a5,0xffff8
4001ba16:	00faeab3          	or	s5,s5,a5
4001ba1a:	f804a783          	lw	a5,-128(s1)
4001ba1e:	0ac2                	slli	s5,s5,0x10
4001ba20:	410ada93          	srai	s5,s5,0x10
4001ba24:	0bc7a783          	lw	a5,188(a5) # ffff80bc <SPIMEM0+0x9fff50bc>
4001ba28:	0ac2                	slli	s5,s5,0x10
4001ba2a:	010ada93          	srli	s5,s5,0x10
4001ba2e:	9782                	jalr	a5
4001ba30:	016a0793          	addi	a5,s4,22
4001ba34:	953e                	add	a0,a0,a5
4001ba36:	01551023          	sh	s5,0(a0)
4001ba3a:	02694783          	lbu	a5,38(s2)
4001ba3e:	08445703          	lhu	a4,132(s0)
4001ba42:	40000513          	li	a0,1024
4001ba46:	0017c793          	xori	a5,a5,1
4001ba4a:	dff77713          	andi	a4,a4,-513
4001ba4e:	07a6                	slli	a5,a5,0x9
4001ba50:	8fd9                	or	a5,a5,a4
4001ba52:	08f41223          	sh	a5,132(s0)
4001ba56:	f804a783          	lw	a5,-128(s1)
4001ba5a:	0bc7a783          	lw	a5,188(a5)
4001ba5e:	9782                	jalr	a5
4001ba60:	018a0793          	addi	a5,s4,24
4001ba64:	953e                	add	a0,a0,a5
4001ba66:	f8cba783          	lw	a5,-116(s7)
4001ba6a:	85da                	mv	a1,s6
4001ba6c:	00051023          	sh	zero,0(a0)
4001ba70:	3ac7a783          	lw	a5,940(a5)
4001ba74:	854e                	mv	a0,s3
4001ba76:	9782                	jalr	a5
4001ba78:	f8cba783          	lw	a5,-116(s7)
4001ba7c:	854e                	mv	a0,s3
4001ba7e:	34c7a783          	lw	a5,844(a5)
4001ba82:	9782                	jalr	a5
4001ba84:	f804a783          	lw	a5,-128(s1)
4001ba88:	40000513          	li	a0,1024
4001ba8c:	0bc7a783          	lw	a5,188(a5)
4001ba90:	9782                	jalr	a5
4001ba92:	028a0793          	addi	a5,s4,40
4001ba96:	953e                	add	a0,a0,a5
4001ba98:	0fb00793          	li	a5,251
4001ba9c:	00f51023          	sh	a5,0(a0)
4001baa0:	f804a783          	lw	a5,-128(s1)
4001baa4:	40000513          	li	a0,1024
4001baa8:	0bc7a783          	lw	a5,188(a5)
4001baac:	9782                	jalr	a5
4001baae:	02aa0793          	addi	a5,s4,42
4001bab2:	953e                	add	a0,a0,a5
4001bab4:	f804a783          	lw	a5,-128(s1)
4001bab8:	00051023          	sh	zero,0(a0)
4001babc:	40000513          	li	a0,1024
4001bac0:	0bc7a783          	lw	a5,188(a5)
4001bac4:	01adca83          	lbu	s5,26(s11)
4001bac8:	9782                	jalr	a5
4001baca:	01aa0793          	addi	a5,s4,26
4001bace:	953e                	add	a0,a0,a5
4001bad0:	01551023          	sh	s5,0(a0)
4001bad4:	01194a83          	lbu	s5,17(s2)
4001bad8:	01094783          	lbu	a5,16(s2)
4001badc:	40000513          	li	a0,1024
4001bae0:	0aa2                	slli	s5,s5,0x8
4001bae2:	00faeab3          	or	s5,s5,a5
4001bae6:	f804a783          	lw	a5,-128(s1)
4001baea:	0bc7a783          	lw	a5,188(a5)
4001baee:	9782                	jalr	a5
4001baf0:	022a0793          	addi	a5,s4,34
4001baf4:	953e                	add	a0,a0,a5
4001baf6:	01551023          	sh	s5,0(a0)
4001bafa:	01394a83          	lbu	s5,19(s2)
4001bafe:	01294783          	lbu	a5,18(s2)
4001bb02:	40000513          	li	a0,1024
4001bb06:	0aa2                	slli	s5,s5,0x8
4001bb08:	00faeab3          	or	s5,s5,a5
4001bb0c:	f804a783          	lw	a5,-128(s1)
4001bb10:	0bc7a783          	lw	a5,188(a5)
4001bb14:	9782                	jalr	a5
4001bb16:	024a0793          	addi	a5,s4,36
4001bb1a:	953e                	add	a0,a0,a5
4001bb1c:	01551023          	sh	s5,0(a0)
4001bb20:	01594a83          	lbu	s5,21(s2)
4001bb24:	01494783          	lbu	a5,20(s2)
4001bb28:	40000513          	li	a0,1024
4001bb2c:	0aa2                	slli	s5,s5,0x8
4001bb2e:	00faeab3          	or	s5,s5,a5
4001bb32:	f804a783          	lw	a5,-128(s1)
4001bb36:	0bc7a783          	lw	a5,188(a5)
4001bb3a:	9782                	jalr	a5
4001bb3c:	026a0793          	addi	a5,s4,38
4001bb40:	953e                	add	a0,a0,a5
4001bb42:	f88c2783          	lw	a5,-120(s8)
4001bb46:	01551023          	sh	s5,0(a0)
4001bb4a:	02494503          	lbu	a0,36(s2)
4001bb4e:	1a07a783          	lw	a5,416(a5)
4001bb52:	00a03533          	snez	a0,a0
4001bb56:	9782                	jalr	a5
4001bb58:	8b2a                	mv	s6,a0
4001bb5a:	30050763          	beqz	a0,4001be68 <r_lld_con_start+0x81e>
4001bb5e:	47ad                	li	a5,11
4001bb60:	00154c83          	lbu	s9,1(a0)
4001bb64:	0137fe63          	bgeu	a5,s3,4001bb80 <r_lld_con_start+0x536>
4001bb68:	f804a783          	lw	a5,-128(s1)
4001bb6c:	660d                	lui	a2,0x3
4001bb6e:	3ff1b5b7          	lui	a1,0x3ff1b
4001bb72:	479c                	lw	a5,8(a5)
4001bb74:	99b60613          	addi	a2,a2,-1637 # 299b <RvExcFrameSize+0x290b>
4001bb78:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bb7c:	4501                	li	a0,0
4001bb7e:	9782                	jalr	a5
4001bb80:	0ca2                	slli	s9,s9,0x8
4001bb82:	673d                	lui	a4,0xf
4001bb84:	00ecf733          	and	a4,s9,a4
4001bb88:	cf09                	beqz	a4,4001bba2 <r_lld_con_start+0x558>
4001bb8a:	f804a783          	lw	a5,-128(s1)
4001bb8e:	660d                	lui	a2,0x3
4001bb90:	3ff1b5b7          	lui	a1,0x3ff1b
4001bb94:	479c                	lw	a5,8(a5)
4001bb96:	99d60613          	addi	a2,a2,-1635 # 299d <RvExcFrameSize+0x290d>
4001bb9a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bb9e:	4501                	li	a0,0
4001bba0:	9782                	jalr	a5
4001bba2:	1800cab7          	lui	s5,0x1800c
4001bba6:	4cba8a93          	addi	s5,s5,1227 # 1800c4cb <RvExcFrameSize+0x1800c43b>
4001bbaa:	9ace                	add	s5,s5,s3
4001bbac:	0a8a                	slli	s5,s5,0x2
4001bbae:	000aa783          	lw	a5,0(s5)
4001bbb2:	777d                	lui	a4,0xfffff
4001bbb4:	0ff70713          	addi	a4,a4,255 # fffff0ff <SPIMEM0+0x9fffc0ff>
4001bbb8:	8ff9                	and	a5,a5,a4
4001bbba:	0197e7b3          	or	a5,a5,s9
4001bbbe:	00faa023          	sw	a5,0(s5)
4001bbc2:	47ad                	li	a5,11
4001bbc4:	000b4c83          	lbu	s9,0(s6)
4001bbc8:	0137fe63          	bgeu	a5,s3,4001bbe4 <r_lld_con_start+0x59a>
4001bbcc:	f804a783          	lw	a5,-128(s1)
4001bbd0:	660d                	lui	a2,0x3
4001bbd2:	3ff1b5b7          	lui	a1,0x3ff1b
4001bbd6:	479c                	lw	a5,8(a5)
4001bbd8:	94a60613          	addi	a2,a2,-1718 # 294a <RvExcFrameSize+0x28ba>
4001bbdc:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bbe0:	4501                	li	a0,0
4001bbe2:	9782                	jalr	a5
4001bbe4:	000aa783          	lw	a5,0(s5)
4001bbe8:	c0000737          	lui	a4,0xc0000
4001bbec:	177d                	addi	a4,a4,-1 # bfffffff <SPIMEM0+0x5fffcfff>
4001bbee:	8ff9                	and	a5,a5,a4
4001bbf0:	0cfa                	slli	s9,s9,0x1e
4001bbf2:	00fcecb3          	or	s9,s9,a5
4001bbf6:	019aa023          	sw	s9,0(s5)
4001bbfa:	47ad                	li	a5,11
4001bbfc:	003b4c83          	lbu	s9,3(s6)
4001bc00:	0137fe63          	bgeu	a5,s3,4001bc1c <r_lld_con_start+0x5d2>
4001bc04:	f804a783          	lw	a5,-128(s1)
4001bc08:	660d                	lui	a2,0x3
4001bc0a:	3ff1b5b7          	lui	a1,0x3ff1b
4001bc0e:	479c                	lw	a5,8(a5)
4001bc10:	9bb60613          	addi	a2,a2,-1605 # 29bb <RvExcFrameSize+0x292b>
4001bc14:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bc18:	4501                	li	a0,0
4001bc1a:	9782                	jalr	a5
4001bc1c:	ff0cf793          	andi	a5,s9,-16
4001bc20:	cf89                	beqz	a5,4001bc3a <r_lld_con_start+0x5f0>
4001bc22:	f804a783          	lw	a5,-128(s1)
4001bc26:	660d                	lui	a2,0x3
4001bc28:	3ff1b5b7          	lui	a1,0x3ff1b
4001bc2c:	479c                	lw	a5,8(a5)
4001bc2e:	9bd60613          	addi	a2,a2,-1603 # 29bd <RvExcFrameSize+0x292d>
4001bc32:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bc36:	4501                	li	a0,0
4001bc38:	9782                	jalr	a5
4001bc3a:	000aa783          	lw	a5,0(s5)
4001bc3e:	9bc1                	andi	a5,a5,-16
4001bc40:	0197e7b3          	or	a5,a5,s9
4001bc44:	00faa023          	sw	a5,0(s5)
4001bc48:	47ad                	li	a5,11
4001bc4a:	002b4c83          	lbu	s9,2(s6)
4001bc4e:	0137fe63          	bgeu	a5,s3,4001bc6a <r_lld_con_start+0x620>
4001bc52:	f804a783          	lw	a5,-128(s1)
4001bc56:	660d                	lui	a2,0x3
4001bc58:	3ff1b5b7          	lui	a1,0x3ff1b
4001bc5c:	479c                	lw	a5,8(a5)
4001bc5e:	95a60613          	addi	a2,a2,-1702 # 295a <RvExcFrameSize+0x28ca>
4001bc62:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bc66:	4501                	li	a0,0
4001bc68:	9782                	jalr	a5
4001bc6a:	000aa783          	lw	a5,0(s5)
4001bc6e:	e0000737          	lui	a4,0xe0000
4001bc72:	177d                	addi	a4,a4,-1 # dfffffff <SPIMEM0+0x7fffcfff>
4001bc74:	8ff9                	and	a5,a5,a4
4001bc76:	0cf6                	slli	s9,s9,0x1d
4001bc78:	00fcecb3          	or	s9,s9,a5
4001bc7c:	019aa023          	sw	s9,0(s5)
4001bc80:	47ad                	li	a5,11
4001bc82:	007b4c83          	lbu	s9,7(s6)
4001bc86:	0137fe63          	bgeu	a5,s3,4001bca2 <r_lld_con_start+0x658>
4001bc8a:	f804a783          	lw	a5,-128(s1)
4001bc8e:	660d                	lui	a2,0x3
4001bc90:	3ff1b5b7          	lui	a1,0x3ff1b
4001bc94:	479c                	lw	a5,8(a5)
4001bc96:	98b60613          	addi	a2,a2,-1653 # 298b <RvExcFrameSize+0x28fb>
4001bc9a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bc9e:	4501                	li	a0,0
4001bca0:	9782                	jalr	a5
4001bca2:	0cb2                	slli	s9,s9,0xc
4001bca4:	000f07b7          	lui	a5,0xf0
4001bca8:	00fcf7b3          	and	a5,s9,a5
4001bcac:	cf89                	beqz	a5,4001bcc6 <r_lld_con_start+0x67c>
4001bcae:	f804a783          	lw	a5,-128(s1)
4001bcb2:	660d                	lui	a2,0x3
4001bcb4:	3ff1b5b7          	lui	a1,0x3ff1b
4001bcb8:	479c                	lw	a5,8(a5)
4001bcba:	98d60613          	addi	a2,a2,-1651 # 298d <RvExcFrameSize+0x28fd>
4001bcbe:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bcc2:	4501                	li	a0,0
4001bcc4:	9782                	jalr	a5
4001bcc6:	000aa783          	lw	a5,0(s5)
4001bcca:	7745                	lui	a4,0xffff1
4001bccc:	177d                	addi	a4,a4,-1 # ffff0fff <SPIMEM0+0x9ffedfff>
4001bcce:	8ff9                	and	a5,a5,a4
4001bcd0:	0197e7b3          	or	a5,a5,s9
4001bcd4:	00faa023          	sw	a5,0(s5)
4001bcd8:	47ad                	li	a5,11
4001bcda:	008b4c83          	lbu	s9,8(s6)
4001bcde:	0137fe63          	bgeu	a5,s3,4001bcfa <r_lld_con_start+0x6b0>
4001bce2:	f804a783          	lw	a5,-128(s1)
4001bce6:	660d                	lui	a2,0x3
4001bce8:	3ff1b5b7          	lui	a1,0x3ff1b
4001bcec:	479c                	lw	a5,8(a5)
4001bcee:	9ab60613          	addi	a2,a2,-1621 # 29ab <RvExcFrameSize+0x291b>
4001bcf2:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bcf6:	4501                	li	a0,0
4001bcf8:	9782                	jalr	a5
4001bcfa:	0c92                	slli	s9,s9,0x4
4001bcfc:	f0fcf793          	andi	a5,s9,-241
4001bd00:	cf89                	beqz	a5,4001bd1a <r_lld_con_start+0x6d0>
4001bd02:	f804a783          	lw	a5,-128(s1)
4001bd06:	660d                	lui	a2,0x3
4001bd08:	3ff1b5b7          	lui	a1,0x3ff1b
4001bd0c:	479c                	lw	a5,8(a5)
4001bd0e:	9ad60613          	addi	a2,a2,-1619 # 29ad <RvExcFrameSize+0x291d>
4001bd12:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bd16:	4501                	li	a0,0
4001bd18:	9782                	jalr	a5
4001bd1a:	000aa783          	lw	a5,0(s5)
4001bd1e:	f0f7f793          	andi	a5,a5,-241
4001bd22:	0197e7b3          	or	a5,a5,s9
4001bd26:	00faa023          	sw	a5,0(s5)
4001bd2a:	47ad                	li	a5,11
4001bd2c:	009b4c83          	lbu	s9,9(s6)
4001bd30:	0137fe63          	bgeu	a5,s3,4001bd4c <r_lld_con_start+0x702>
4001bd34:	f804a783          	lw	a5,-128(s1)
4001bd38:	660d                	lui	a2,0x3
4001bd3a:	3ff1b5b7          	lui	a1,0x3ff1b
4001bd3e:	479c                	lw	a5,8(a5)
4001bd40:	97b60613          	addi	a2,a2,-1669 # 297b <RvExcFrameSize+0x28eb>
4001bd44:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bd48:	4501                	li	a0,0
4001bd4a:	9782                	jalr	a5
4001bd4c:	0cc2                	slli	s9,s9,0x10
4001bd4e:	00f007b7          	lui	a5,0xf00
4001bd52:	00fcf7b3          	and	a5,s9,a5
4001bd56:	cf89                	beqz	a5,4001bd70 <r_lld_con_start+0x726>
4001bd58:	f804a783          	lw	a5,-128(s1)
4001bd5c:	660d                	lui	a2,0x3
4001bd5e:	3ff1b5b7          	lui	a1,0x3ff1b
4001bd62:	479c                	lw	a5,8(a5)
4001bd64:	97d60613          	addi	a2,a2,-1667 # 297d <RvExcFrameSize+0x28ed>
4001bd68:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bd6c:	4501                	li	a0,0
4001bd6e:	9782                	jalr	a5
4001bd70:	000aa783          	lw	a5,0(s5)
4001bd74:	fff10737          	lui	a4,0xfff10
4001bd78:	177d                	addi	a4,a4,-1 # fff0ffff <SPIMEM0+0x9ff0cfff>
4001bd7a:	8ff9                	and	a5,a5,a4
4001bd7c:	0197e7b3          	or	a5,a5,s9
4001bd80:	00faa023          	sw	a5,0(s5)
4001bd84:	47ad                	li	a5,11
4001bd86:	00ab5c83          	lhu	s9,10(s6)
4001bd8a:	0137fe63          	bgeu	a5,s3,4001bda6 <r_lld_con_start+0x75c>
4001bd8e:	f804a783          	lw	a5,-128(s1)
4001bd92:	660d                	lui	a2,0x3
4001bd94:	3ff1b5b7          	lui	a1,0x3ff1b
4001bd98:	479c                	lw	a5,8(a5)
4001bd9a:	96a60613          	addi	a2,a2,-1686 # 296a <RvExcFrameSize+0x28da>
4001bd9e:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bda2:	4501                	li	a0,0
4001bda4:	9782                	jalr	a5
4001bda6:	0cd2                	slli	s9,s9,0x14
4001bda8:	e00007b7          	lui	a5,0xe0000
4001bdac:	00fcf7b3          	and	a5,s9,a5
4001bdb0:	cf89                	beqz	a5,4001bdca <r_lld_con_start+0x780>
4001bdb2:	f804a783          	lw	a5,-128(s1)
4001bdb6:	660d                	lui	a2,0x3
4001bdb8:	3ff1b5b7          	lui	a1,0x3ff1b
4001bdbc:	479c                	lw	a5,8(a5)
4001bdbe:	96c60613          	addi	a2,a2,-1684 # 296c <RvExcFrameSize+0x28dc>
4001bdc2:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bdc6:	4501                	li	a0,0
4001bdc8:	9782                	jalr	a5
4001bdca:	000aa783          	lw	a5,0(s5)
4001bdce:	e0100737          	lui	a4,0xe0100
4001bdd2:	177d                	addi	a4,a4,-1 # e00fffff <SPIMEM0+0x800fcfff>
4001bdd4:	8ff9                	and	a5,a5,a4
4001bdd6:	0197e7b3          	or	a5,a5,s9
4001bdda:	00faa023          	sw	a5,0(s5)
4001bdde:	47ad                	li	a5,11
4001bde0:	006b4c83          	lbu	s9,6(s6)
4001bde4:	0137fe63          	bgeu	a5,s3,4001be00 <r_lld_con_start+0x7b6>
4001bde8:	f804a783          	lw	a5,-128(s1)
4001bdec:	660d                	lui	a2,0x3
4001bdee:	3ff1b5b7          	lui	a1,0x3ff1b
4001bdf2:	479c                	lw	a5,8(a5)
4001bdf4:	93a60613          	addi	a2,a2,-1734 # 293a <RvExcFrameSize+0x28aa>
4001bdf8:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bdfc:	4501                	li	a0,0
4001bdfe:	9782                	jalr	a5
4001be00:	000aa783          	lw	a5,0(s5)
4001be04:	80000737          	lui	a4,0x80000
4001be08:	fff74713          	not	a4,a4
4001be0c:	8ff9                	and	a5,a5,a4
4001be0e:	0cfe                	slli	s9,s9,0x1f
4001be10:	0197e7b3          	or	a5,a5,s9
4001be14:	00faa023          	sw	a5,0(s5)
4001be18:	3fce07b7          	lui	a5,0x3fce0
4001be1c:	9f47a703          	lw	a4,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
4001be20:	4789                	li	a5,2
4001be22:	04e7d363          	bge	a5,a4,4001be68 <r_lld_con_start+0x81e>
4001be26:	009b4683          	lbu	a3,9(s6)
4001be2a:	001b4883          	lbu	a7,1(s6)
4001be2e:	000b4803          	lbu	a6,0(s6)
4001be32:	003b4783          	lbu	a5,3(s6)
4001be36:	002b4703          	lbu	a4,2(s6)
4001be3a:	c836                	sw	a3,16(sp)
4001be3c:	008b4683          	lbu	a3,8(s6)
4001be40:	3ff1b537          	lui	a0,0x3ff1b
4001be44:	8656                	mv	a2,s5
4001be46:	c636                	sw	a3,12(sp)
4001be48:	007b4683          	lbu	a3,7(s6)
4001be4c:	85ce                	mv	a1,s3
4001be4e:	df450513          	addi	a0,a0,-524 # 3ff1adf4 <llc_msg_handler_tab+0x26c>
4001be52:	c436                	sw	a3,8(sp)
4001be54:	00ab5683          	lhu	a3,10(s6)
4001be58:	c236                	sw	a3,4(sp)
4001be5a:	006b4683          	lbu	a3,6(s6)
4001be5e:	c036                	sw	a3,0(sp)
4001be60:	02494683          	lbu	a3,36(s2)
4001be64:	0712c0ef          	jal	400486d4 <ets_printf>
4001be68:	6b05                	lui	s6,0x1
4001be6a:	4a81                	li	s5,0
4001be6c:	400b0b13          	addi	s6,s6,1024 # 1400 <RvExcFrameSize+0x1370>
4001be70:	08e44c83          	lbu	s9,142(s0)
4001be74:	47a5                	li	a5,9
4001be76:	855a                	mv	a0,s6
4001be78:	02fc8cb3          	mul	s9,s9,a5
4001be7c:	001a8793          	addi	a5,s5,1
4001be80:	d23e                	sw	a5,36(sp)
4001be82:	f804a783          	lw	a5,-128(s1)
4001be86:	0bc7a783          	lw	a5,188(a5)
4001be8a:	9782                	jalr	a5
4001be8c:	0ffcfc93          	zext.b	s9,s9
4001be90:	9ae6                	add	s5,s5,s9
4001be92:	47b9                	li	a5,14
4001be94:	0ffafa93          	zext.b	s5,s5
4001be98:	02fa8ab3          	mul	s5,s5,a5
4001be9c:	5792                	lw	a5,36(sp)
4001be9e:	6721                	lui	a4,0x8
4001bea0:	8b85                	andi	a5,a5,1
4001bea2:	97e6                	add	a5,a5,s9
4001bea4:	0ff7f793          	zext.b	a5,a5
4001bea8:	4cb9                	li	s9,14
4001beaa:	039787b3          	mul	a5,a5,s9
4001beae:	9556                	add	a0,a0,s5
4001beb0:	97da                	add	a5,a5,s6
4001beb2:	8fd9                	or	a5,a5,a4
4001beb4:	00f51023          	sh	a5,0(a0)
4001beb8:	f804a783          	lw	a5,-128(s1)
4001bebc:	855a                	mv	a0,s6
4001bebe:	0bc7a783          	lw	a5,188(a5)
4001bec2:	9782                	jalr	a5
4001bec4:	f804a783          	lw	a5,-128(s1)
4001bec8:	0509                	addi	a0,a0,2
4001beca:	9556                	add	a0,a0,s5
4001becc:	0bc7a783          	lw	a5,188(a5)
4001bed0:	00051023          	sh	zero,0(a0)
4001bed4:	855a                	mv	a0,s6
4001bed6:	9782                	jalr	a5
4001bed8:	0511                	addi	a0,a0,4
4001beda:	9556                	add	a0,a0,s5
4001bedc:	f88c2783          	lw	a5,-120(s8)
4001bee0:	00051023          	sh	zero,0(a0)
4001bee4:	02494503          	lbu	a0,36(s2)
4001bee8:	1a07a783          	lw	a5,416(a5)
4001beec:	00a03533          	snez	a0,a0
4001bef0:	9782                	jalr	a5
4001bef2:	8d2a                	mv	s10,a0
4001bef4:	c971                	beqz	a0,4001bfc8 <r_lld_con_start+0x97e>
4001bef6:	3fce07b7          	lui	a5,0x3fce0
4001befa:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
4001befe:	4709                	li	a4,2
4001bf00:	00f75c63          	bge	a4,a5,4001bf18 <r_lld_con_start+0x8ce>
4001bf04:	00554603          	lbu	a2,5(a0)
4001bf08:	00454583          	lbu	a1,4(a0)
4001bf0c:	3ff1b7b7          	lui	a5,0x3ff1b
4001bf10:	dd878513          	addi	a0,a5,-552 # 3ff1add8 <llc_msg_handler_tab+0x250>
4001bf14:	7c02c0ef          	jal	400486d4 <ets_printf>
4001bf18:	005d4c83          	lbu	s9,5(s10)
4001bf1c:	77fd                	lui	a5,0xfffff
4001bf1e:	0ff78793          	addi	a5,a5,255 # fffff0ff <SPIMEM0+0x9fffc0ff>
4001bf22:	0ca2                	slli	s9,s9,0x8
4001bf24:	00fcf7b3          	and	a5,s9,a5
4001bf28:	cf81                	beqz	a5,4001bf40 <r_lld_con_start+0x8f6>
4001bf2a:	f804a783          	lw	a5,-128(s1)
4001bf2e:	3ff1b737          	lui	a4,0x3ff1b
4001bf32:	33f00613          	li	a2,831
4001bf36:	479c                	lw	a5,8(a5)
4001bf38:	dcc70593          	addi	a1,a4,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001bf3c:	4501                	li	a0,0
4001bf3e:	9782                	jalr	a5
4001bf40:	f804a783          	lw	a5,-128(s1)
4001bf44:	855a                	mv	a0,s6
4001bf46:	0aa9                	addi	s5,s5,10
4001bf48:	0bc7a783          	lw	a5,188(a5)
4001bf4c:	9782                	jalr	a5
4001bf4e:	9556                	add	a0,a0,s5
4001bf50:	00055783          	lhu	a5,0(a0)
4001bf54:	777d                	lui	a4,0xfffff
4001bf56:	0ff70693          	addi	a3,a4,255 # fffff0ff <SPIMEM0+0x9fffc0ff>
4001bf5a:	8ff5                	and	a5,a5,a3
4001bf5c:	0197ecb3          	or	s9,a5,s9
4001bf60:	f804a783          	lw	a5,-128(s1)
4001bf64:	0cc2                	slli	s9,s9,0x10
4001bf66:	855a                	mv	a0,s6
4001bf68:	0bc7a783          	lw	a5,188(a5)
4001bf6c:	410cdc93          	srai	s9,s9,0x10
4001bf70:	0cc2                	slli	s9,s9,0x10
4001bf72:	9782                	jalr	a5
4001bf74:	f804a703          	lw	a4,-128(s1)
4001bf78:	9556                	add	a0,a0,s5
4001bf7a:	010cdc93          	srli	s9,s9,0x10
4001bf7e:	01951023          	sh	s9,0(a0)
4001bf82:	004d4c83          	lbu	s9,4(s10)
4001bf86:	0bc72703          	lw	a4,188(a4)
4001bf8a:	855a                	mv	a0,s6
4001bf8c:	00cc9793          	slli	a5,s9,0xc
4001bf90:	d63e                	sw	a5,44(sp)
4001bf92:	9702                	jalr	a4
4001bf94:	9556                	add	a0,a0,s5
4001bf96:	00055703          	lhu	a4,0(a0)
4001bf9a:	77fd                	lui	a5,0xfffff
4001bf9c:	fff78c93          	addi	s9,a5,-1 # ffffefff <SPIMEM0+0x9fffbfff>
4001bfa0:	57b2                	lw	a5,44(sp)
4001bfa2:	00ecfcb3          	and	s9,s9,a4
4001bfa6:	855a                	mv	a0,s6
4001bfa8:	00fcecb3          	or	s9,s9,a5
4001bfac:	f804a783          	lw	a5,-128(s1)
4001bfb0:	0cc2                	slli	s9,s9,0x10
4001bfb2:	410cdc93          	srai	s9,s9,0x10
4001bfb6:	0bc7a783          	lw	a5,188(a5)
4001bfba:	0cc2                	slli	s9,s9,0x10
4001bfbc:	010cdc93          	srli	s9,s9,0x10
4001bfc0:	9782                	jalr	a5
4001bfc2:	9556                	add	a0,a0,s5
4001bfc4:	01951023          	sh	s9,0(a0)
4001bfc8:	5792                	lw	a5,36(sp)
4001bfca:	4709                	li	a4,2
4001bfcc:	4a85                	li	s5,1
4001bfce:	eae791e3          	bne	a5,a4,4001be70 <r_lld_con_start+0x826>
4001bfd2:	08e44a83          	lbu	s5,142(s0)
4001bfd6:	07e00793          	li	a5,126
4001bfda:	40000513          	li	a0,1024
4001bfde:	02fa8ab3          	mul	s5,s5,a5
4001bfe2:	6785                	lui	a5,0x1
4001bfe4:	40078793          	addi	a5,a5,1024 # 1400 <RvExcFrameSize+0x1370>
4001bfe8:	0a71                	addi	s4,s4,28
4001bfea:	9abe                	add	s5,s5,a5
4001bfec:	f804a783          	lw	a5,-128(s1)
4001bff0:	0bc7a783          	lw	a5,188(a5)
4001bff4:	9782                	jalr	a5
4001bff6:	9a2a                	add	s4,s4,a0
4001bff8:	015a1023          	sh	s5,0(s4)
4001bffc:	08445603          	lhu	a2,132(s0)
4001c000:	8a05                	andi	a2,a2,1
4001c002:	e649                	bnez	a2,4001c08c <r_lld_con_start+0xa42>
4001c004:	02092703          	lw	a4,32(s2)
4001c008:	4781                	li	a5,0
4001c00a:	06041723          	sh	zero,110(s0)
4001c00e:	c838                	sw	a4,80(s0)
4001c010:	4834                	lw	a3,80(s0)
4001c012:	c438                	sw	a4,72(s0)
4001c014:	c874                	sw	a3,84(s0)
4001c016:	cc34                	sw	a3,88(s0)
4001c018:	e211                	bnez	a2,4001c01c <r_lld_con_start+0x9d2>
4001c01a:	4781                	li	a5,0
4001c01c:	07c2                	slli	a5,a5,0x10
4001c01e:	87c1                	srai	a5,a5,0x10
4001c020:	06f41623          	sh	a5,108(s0)
4001c024:	ce79                	beqz	a2,4001c102 <r_lld_con_start+0xab8>
4001c026:	07045703          	lhu	a4,112(s0)
4001c02a:	27100693          	li	a3,625
4001c02e:	02d70733          	mul	a4,a4,a3
4001c032:	c478                	sw	a4,76(s0)
4001c034:	e211                	bnez	a2,4001c038 <r_lld_con_start+0x9ee>
4001c036:	4781                	li	a5,0
4001c038:	c41c                	sw	a5,8(s0)
4001c03a:	f8cba783          	lw	a5,-116(s7)
4001c03e:	55a2                	lw	a1,40(sp)
4001c040:	4601                	li	a2,0
4001c042:	3a87a783          	lw	a5,936(a5)
4001c046:	854e                	mv	a0,s3
4001c048:	9782                	jalr	a5
4001c04a:	f8cba783          	lw	a5,-116(s7)
4001c04e:	01045683          	lhu	a3,16(s0)
4001c052:	5070                	lw	a2,100(s0)
4001c054:	72c7a783          	lw	a5,1836(a5)
4001c058:	08e44583          	lbu	a1,142(s0)
4001c05c:	4511                	li	a0,4
4001c05e:	4701                	li	a4,0
4001c060:	9782                	jalr	a5
4001c062:	4501                	li	a0,0
4001c064:	50f6                	lw	ra,124(sp)
4001c066:	5466                	lw	s0,120(sp)
4001c068:	54d6                	lw	s1,116(sp)
4001c06a:	5946                	lw	s2,112(sp)
4001c06c:	59b6                	lw	s3,108(sp)
4001c06e:	5a26                	lw	s4,104(sp)
4001c070:	5a96                	lw	s5,100(sp)
4001c072:	5b06                	lw	s6,96(sp)
4001c074:	4bf6                	lw	s7,92(sp)
4001c076:	4c66                	lw	s8,88(sp)
4001c078:	4cd6                	lw	s9,84(sp)
4001c07a:	4d46                	lw	s10,80(sp)
4001c07c:	4db6                	lw	s11,76(sp)
4001c07e:	6109                	addi	sp,sp,128
4001c080:	8082                	ret
4001c082:	6705                	lui	a4,0x1
4001c084:	a9070713          	addi	a4,a4,-1392 # a90 <RvExcFrameSize+0xa00>
4001c088:	f20ff06f          	j	4001b7a8 <r_lld_con_start+0x15e>
4001c08c:	02594583          	lbu	a1,37(s2)
4001c090:	3ff1f7b7          	lui	a5,0x3ff1f
4001c094:	66878793          	addi	a5,a5,1640 # 3ff1f668 <connect_req_dur_tab>
4001c098:	00159713          	slli	a4,a1,0x1
4001c09c:	97ba                	add	a5,a5,a4
4001c09e:	0007d783          	lhu	a5,0(a5)
4001c0a2:	01895703          	lhu	a4,24(s2)
4001c0a6:	01c92503          	lw	a0,28(s2)
4001c0aa:	0786                	slli	a5,a5,0x1
4001c0ac:	97ba                	add	a5,a5,a4
4001c0ae:	07c2                	slli	a5,a5,0x10
4001c0b0:	100006b7          	lui	a3,0x10000
4001c0b4:	83c1                	srli	a5,a5,0x10
4001c0b6:	872a                	mv	a4,a0
4001c0b8:	27000813          	li	a6,624
4001c0bc:	16fd                	addi	a3,a3,-1 # fffffff <RvExcFrameSize+0xfffff6f>
4001c0be:	02f86b63          	bltu	a6,a5,4001c0f4 <r_lld_con_start+0xaaa>
4001c0c2:	c828                	sw	a0,80(s0)
4001c0c4:	02794503          	lbu	a0,39(s2)
4001c0c8:	06f41723          	sh	a5,110(s0)
4001c0cc:	4691                	li	a3,4
4001c0ce:	c511                	beqz	a0,4001c0da <r_lld_con_start+0xa90>
4001c0d0:	4505                	li	a0,1
4001c0d2:	46a1                	li	a3,8
4001c0d4:	00b57363          	bgeu	a0,a1,4001c0da <r_lld_con_start+0xa90>
4001c0d8:	46b1                	li	a3,12
4001c0da:	502c                	lw	a1,96(s0)
4001c0dc:	972e                	add	a4,a4,a1
4001c0de:	07045583          	lhu	a1,112(s0)
4001c0e2:	9736                	add	a4,a4,a3
4001c0e4:	100006b7          	lui	a3,0x10000
4001c0e8:	16fd                	addi	a3,a3,-1 # fffffff <RvExcFrameSize+0xfffff6f>
4001c0ea:	8f75                	and	a4,a4,a3
4001c0ec:	8185                	srli	a1,a1,0x1
4001c0ee:	972e                	add	a4,a4,a1
4001c0f0:	8f75                	and	a4,a4,a3
4001c0f2:	bf39                	j	4001c010 <r_lld_con_start+0x9c6>
4001c0f4:	d8f78793          	addi	a5,a5,-625
4001c0f8:	07c2                	slli	a5,a5,0x10
4001c0fa:	0705                	addi	a4,a4,1
4001c0fc:	83c1                	srli	a5,a5,0x10
4001c0fe:	8f75                	and	a4,a4,a3
4001c100:	bf7d                	j	4001c0be <r_lld_con_start+0xa74>
4001c102:	01adc703          	lbu	a4,26(s11)
4001c106:	0706                	slli	a4,a4,0x1
4001c108:	b72d                	j	4001c032 <r_lld_con_start+0x9e8>
4001c10a:	f804a783          	lw	a5,-128(s1)
4001c10e:	6605                	lui	a2,0x1
4001c110:	3ff1b5b7          	lui	a1,0x3ff1b
4001c114:	479c                	lw	a5,8(a5)
4001c116:	bb360613          	addi	a2,a2,-1101 # bb3 <RvExcFrameSize+0xb23>
4001c11a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001c11e:	9782                	jalr	a5
4001c120:	4531                	li	a0,12
4001c122:	b789                	j	4001c064 <r_lld_con_start+0xa1a>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001acb2 <r_lld_con_evt_start_cbk>:
4001acb2:	711d                	addi	sp,sp,-96
4001acb4:	caa6                	sw	s1,84(sp)
4001acb6:	ce86                	sw	ra,92(sp)
4001acb8:	3fce04b7          	lui	s1,0x3fce0
4001acbc:	cca2                	sw	s0,88(sp)
4001acbe:	c8ca                	sw	s2,80(sp)
4001acc0:	c6ce                	sw	s3,76(sp)
4001acc2:	c4d2                	sw	s4,72(sp)
4001acc4:	c2d6                	sw	s5,68(sp)
4001acc6:	c0da                	sw	s6,64(sp)
4001acc8:	de5e                	sw	s7,60(sp)
4001acca:	f804a783          	lw	a5,-128(s1) # 3fcdff80 <r_plf_funcs_p>
4001acce:	4c050063          	beqz	a0,4001b18e <r_lld_con_evt_start_cbk+0x4dc>
4001acd2:	08e54a83          	lbu	s5,142(a0)
4001acd6:	0bc7a783          	lw	a5,188(a5)
4001acda:	05a00913          	li	s2,90
4001acde:	032a8933          	mul	s2,s5,s2
4001ace2:	842a                	mv	s0,a0
4001ace4:	40000513          	li	a0,1024
4001ace8:	9782                	jalr	a5
4001acea:	07e45783          	lhu	a5,126(s0)
4001acee:	07c45983          	lhu	s3,124(s0)
4001acf2:	3fce0a37          	lui	s4,0x3fce0
4001acf6:	99be                	add	s3,s3,a5
4001acf8:	f804a783          	lw	a5,-128(s1)
4001acfc:	09c2                	slli	s3,s3,0x10
4001acfe:	0109d993          	srli	s3,s3,0x10
4001ad02:	0bc7a783          	lw	a5,188(a5)
4001ad06:	954a                	add	a0,a0,s2
4001ad08:	00055b03          	lhu	s6,0(a0)
4001ad0c:	07341e23          	sh	s3,124(s0)
4001ad10:	40000513          	li	a0,1024
4001ad14:	9782                	jalr	a5
4001ad16:	05090793          	addi	a5,s2,80
4001ad1a:	953e                	add	a0,a0,a5
4001ad1c:	f8ca2783          	lw	a5,-116(s4) # 3fcdff8c <r_ip_funcs_p>
4001ad20:	0b42                	slli	s6,s6,0x10
4001ad22:	010b5b13          	srli	s6,s6,0x10
4001ad26:	3ac7a783          	lw	a5,940(a5)
4001ad2a:	01fb7593          	andi	a1,s6,31
4001ad2e:	01351023          	sh	s3,0(a0)
4001ad32:	8556                	mv	a0,s5
4001ad34:	9782                	jalr	a5
4001ad36:	f8ca2783          	lw	a5,-116(s4)
4001ad3a:	08e44503          	lbu	a0,142(s0)
4001ad3e:	3707a783          	lw	a5,880(a5)
4001ad42:	9782                	jalr	a5
4001ad44:	3fce07b7          	lui	a5,0x3fce0
4001ad48:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
4001ad4c:	40000513          	li	a0,1024
4001ad50:	1e07a983          	lw	s3,480(a5)
4001ad54:	f804a783          	lw	a5,-128(s1)
4001ad58:	0bc7a783          	lw	a5,188(a5)
4001ad5c:	9782                	jalr	a5
4001ad5e:	954a                	add	a0,a0,s2
4001ad60:	00055503          	lhu	a0,0(a0)
4001ad64:	0814                	addi	a3,sp,16
4001ad66:	00f10613          	addi	a2,sp,15
4001ad6a:	85d6                	mv	a1,s5
4001ad6c:	897d                	andi	a0,a0,31
4001ad6e:	9982                	jalr	s3
4001ad70:	00f14983          	lbu	s3,15(sp)
4001ad74:	00799b13          	slli	s6,s3,0x7
4001ad78:	f7fb7793          	andi	a5,s6,-129
4001ad7c:	cf81                	beqz	a5,4001ad94 <r_lld_con_evt_start_cbk+0xe2>
4001ad7e:	f804a783          	lw	a5,-128(s1)
4001ad82:	3ff1b5b7          	lui	a1,0x3ff1b
4001ad86:	08200613          	li	a2,130
4001ad8a:	479c                	lw	a5,8(a5)
4001ad8c:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001ad90:	4501                	li	a0,0
4001ad92:	9782                	jalr	a5
4001ad94:	f804a783          	lw	a5,-128(s1)
4001ad98:	40000513          	li	a0,1024
4001ad9c:	0bc7a783          	lw	a5,188(a5)
4001ada0:	9782                	jalr	a5
4001ada2:	954a                	add	a0,a0,s2
4001ada4:	00055983          	lhu	s3,0(a0)
4001ada8:	f804a783          	lw	a5,-128(s1)
4001adac:	40000513          	li	a0,1024
4001adb0:	09c2                	slli	s3,s3,0x10
4001adb2:	0109d993          	srli	s3,s3,0x10
4001adb6:	f7f9f993          	andi	s3,s3,-129
4001adba:	0169e9b3          	or	s3,s3,s6
4001adbe:	0bc7a783          	lw	a5,188(a5)
4001adc2:	09c2                	slli	s3,s3,0x10
4001adc4:	4109d993          	srai	s3,s3,0x10
4001adc8:	9782                	jalr	a5
4001adca:	09c2                	slli	s3,s3,0x10
4001adcc:	0109d993          	srli	s3,s3,0x10
4001add0:	954a                	add	a0,a0,s2
4001add2:	01351023          	sh	s3,0(a0)
4001add6:	01014983          	lbu	s3,16(sp)
4001adda:	00699b13          	slli	s6,s3,0x6
4001adde:	fbfb7793          	andi	a5,s6,-65
4001ade2:	cf81                	beqz	a5,4001adfa <r_lld_con_evt_start_cbk+0x148>
4001ade4:	f804a783          	lw	a5,-128(s1)
4001ade8:	3ff1b5b7          	lui	a1,0x3ff1b
4001adec:	08e00613          	li	a2,142
4001adf0:	479c                	lw	a5,8(a5)
4001adf2:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001adf6:	4501                	li	a0,0
4001adf8:	9782                	jalr	a5
4001adfa:	f804a783          	lw	a5,-128(s1)
4001adfe:	40000513          	li	a0,1024
4001ae02:	0bc7a783          	lw	a5,188(a5)
4001ae06:	9782                	jalr	a5
4001ae08:	954a                	add	a0,a0,s2
4001ae0a:	00055983          	lhu	s3,0(a0)
4001ae0e:	f804a783          	lw	a5,-128(s1)
4001ae12:	40000513          	li	a0,1024
4001ae16:	09c2                	slli	s3,s3,0x10
4001ae18:	0109d993          	srli	s3,s3,0x10
4001ae1c:	fbf9f993          	andi	s3,s3,-65
4001ae20:	0bc7a783          	lw	a5,188(a5)
4001ae24:	0169e9b3          	or	s3,s3,s6
4001ae28:	09c2                	slli	s3,s3,0x10
4001ae2a:	4109d993          	srai	s3,s3,0x10
4001ae2e:	9782                	jalr	a5
4001ae30:	09c2                	slli	s3,s3,0x10
4001ae32:	954a                	add	a0,a0,s2
4001ae34:	0109d993          	srli	s3,s3,0x10
4001ae38:	01351023          	sh	s3,0(a0)
4001ae3c:	08445783          	lhu	a5,132(s0)
4001ae40:	eff7f713          	andi	a4,a5,-257
4001ae44:	08e41223          	sh	a4,132(s0)
4001ae48:	2007f793          	andi	a5,a5,512
4001ae4c:	c3bd                	beqz	a5,4001aeb2 <r_lld_con_evt_start_cbk+0x200>
4001ae4e:	08d44783          	lbu	a5,141(s0)
4001ae52:	07e45b03          	lhu	s6,126(s0)
4001ae56:	40000513          	li	a0,1024
4001ae5a:	01690b93          	addi	s7,s2,22
4001ae5e:	02fb0b33          	mul	s6,s6,a5
4001ae62:	08045783          	lhu	a5,128(s0)
4001ae66:	9b3e                	add	s6,s6,a5
4001ae68:	02500793          	li	a5,37
4001ae6c:	02fb7b33          	remu	s6,s6,a5
4001ae70:	f804a783          	lw	a5,-128(s1)
4001ae74:	0bc7a783          	lw	a5,188(a5)
4001ae78:	9782                	jalr	a5
4001ae7a:	955e                	add	a0,a0,s7
4001ae7c:	00055983          	lhu	s3,0(a0)
4001ae80:	f804a783          	lw	a5,-128(s1)
4001ae84:	40000513          	li	a0,1024
4001ae88:	09c2                	slli	s3,s3,0x10
4001ae8a:	0109d993          	srli	s3,s3,0x10
4001ae8e:	fc09f993          	andi	s3,s3,-64
4001ae92:	0bc7a783          	lw	a5,188(a5)
4001ae96:	9782                	jalr	a5
4001ae98:	955e                	add	a0,a0,s7
4001ae9a:	0169e9b3          	or	s3,s3,s6
4001ae9e:	09c2                	slli	s3,s3,0x10
4001aea0:	4109d993          	srai	s3,s3,0x10
4001aea4:	09c2                	slli	s3,s3,0x10
4001aea6:	0109d993          	srli	s3,s3,0x10
4001aeaa:	01351023          	sh	s3,0(a0)
4001aeae:	09641023          	sh	s6,128(s0)
4001aeb2:	08445783          	lhu	a5,132(s0)
4001aeb6:	06041f23          	sh	zero,126(s0)
4001aeba:	8b85                	andi	a5,a5,1
4001aebc:	cfb1                	beqz	a5,4001af18 <r_lld_con_evt_start_cbk+0x266>
4001aebe:	447c                	lw	a5,76(s0)
4001aec0:	6691                	lui	a3,0x4
4001aec2:	f804a703          	lw	a4,-128(s1)
4001aec6:	0785                	addi	a5,a5,1
4001aec8:	8385                	srli	a5,a5,0x1
4001aeca:	01a90b13          	addi	s6,s2,26
4001aece:	2ad7e263          	bltu	a5,a3,4001b172 <r_lld_con_evt_start_cbk+0x4c0>
4001aed2:	27078793          	addi	a5,a5,624
4001aed6:	27100993          	li	s3,625
4001aeda:	0337d9b3          	divu	s3,a5,s3
4001aede:	01099793          	slli	a5,s3,0x10
4001aee2:	0007db63          	bgez	a5,4001aef8 <r_lld_con_evt_start_cbk+0x246>
4001aee6:	471c                	lw	a5,8(a4)
4001aee8:	3ff1b5b7          	lui	a1,0x3ff1b
4001aeec:	4ab00613          	li	a2,1195
4001aef0:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001aef4:	4501                	li	a0,0
4001aef6:	9782                	jalr	a5
4001aef8:	f804a783          	lw	a5,-128(s1)
4001aefc:	40000513          	li	a0,1024
4001af00:	0bc7a783          	lw	a5,188(a5)
4001af04:	9782                	jalr	a5
4001af06:	77e1                	lui	a5,0xffff8
4001af08:	00f9e9b3          	or	s3,s3,a5
4001af0c:	09c2                	slli	s3,s3,0x10
4001af0e:	955a                	add	a0,a0,s6
4001af10:	0109d993          	srli	s3,s3,0x10
4001af14:	01351023          	sh	s3,0(a0)
4001af18:	04644683          	lbu	a3,70(s0)
4001af1c:	1c068c63          	beqz	a3,4001b0f4 <r_lld_con_evt_start_cbk+0x442>
4001af20:	04445703          	lhu	a4,68(s0)
4001af24:	07c45783          	lhu	a5,124(s0)
4001af28:	8f99                	sub	a5,a5,a4
4001af2a:	07c2                	slli	a5,a5,0x10
4001af2c:	6721                	lui	a4,0x8
4001af2e:	83c1                	srli	a5,a5,0x10
4001af30:	1779                	addi	a4,a4,-2 # 7ffe <RvExcFrameSize+0x7f6e>
4001af32:	1cf76163          	bltu	a4,a5,4001b0f4 <r_lld_con_evt_start_cbk+0x442>
4001af36:	4789                	li	a5,2
4001af38:	0cf69c63          	bne	a3,a5,4001b010 <r_lld_con_evt_start_cbk+0x35e>
4001af3c:	03844783          	lbu	a5,56(s0)
4001af40:	0e07f793          	andi	a5,a5,224
4001af44:	cf89                	beqz	a5,4001af5e <r_lld_con_evt_start_cbk+0x2ac>
4001af46:	f804a783          	lw	a5,-128(s1)
4001af4a:	6605                	lui	a2,0x1
4001af4c:	3ff1b5b7          	lui	a1,0x3ff1b
4001af50:	479c                	lw	a5,8(a5)
4001af52:	86260613          	addi	a2,a2,-1950 # 862 <RvExcFrameSize+0x7d2>
4001af56:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001af5a:	4501                	li	a0,0
4001af5c:	9782                	jalr	a5
4001af5e:	03544983          	lbu	s3,53(s0)
4001af62:	03444783          	lbu	a5,52(s0)
4001af66:	40000513          	li	a0,1024
4001af6a:	09a2                	slli	s3,s3,0x8
4001af6c:	00f9e9b3          	or	s3,s3,a5
4001af70:	f804a783          	lw	a5,-128(s1)
4001af74:	0bc7a783          	lw	a5,188(a5) # ffff80bc <SPIMEM0+0x9fff50bc>
4001af78:	9782                	jalr	a5
4001af7a:	02290793          	addi	a5,s2,34
4001af7e:	953e                	add	a0,a0,a5
4001af80:	01351023          	sh	s3,0(a0)
4001af84:	03744983          	lbu	s3,55(s0)
4001af88:	03644783          	lbu	a5,54(s0)
4001af8c:	40000513          	li	a0,1024
4001af90:	09a2                	slli	s3,s3,0x8
4001af92:	00f9e9b3          	or	s3,s3,a5
4001af96:	f804a783          	lw	a5,-128(s1)
4001af9a:	0bc7a783          	lw	a5,188(a5)
4001af9e:	9782                	jalr	a5
4001afa0:	02490793          	addi	a5,s2,36
4001afa4:	953e                	add	a0,a0,a5
4001afa6:	01351023          	sh	s3,0(a0)
4001afaa:	03844b83          	lbu	s7,56(s0)
4001afae:	fe0bf793          	andi	a5,s7,-32
4001afb2:	cf81                	beqz	a5,4001afca <r_lld_con_evt_start_cbk+0x318>
4001afb4:	f804a783          	lw	a5,-128(s1)
4001afb8:	3ff1b5b7          	lui	a1,0x3ff1b
4001afbc:	64d00613          	li	a2,1613
4001afc0:	479c                	lw	a5,8(a5)
4001afc2:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001afc6:	4501                	li	a0,0
4001afc8:	9782                	jalr	a5
4001afca:	f804a783          	lw	a5,-128(s1)
4001afce:	40000513          	li	a0,1024
4001afd2:	02690b13          	addi	s6,s2,38
4001afd6:	0bc7a783          	lw	a5,188(a5)
4001afda:	9782                	jalr	a5
4001afdc:	955a                	add	a0,a0,s6
4001afde:	00055983          	lhu	s3,0(a0)
4001afe2:	f804a783          	lw	a5,-128(s1)
4001afe6:	40000513          	li	a0,1024
4001afea:	09c2                	slli	s3,s3,0x10
4001afec:	0109d993          	srli	s3,s3,0x10
4001aff0:	fe09f993          	andi	s3,s3,-32
4001aff4:	0179e9b3          	or	s3,s3,s7
4001aff8:	0bc7a783          	lw	a5,188(a5)
4001affc:	09c2                	slli	s3,s3,0x10
4001affe:	4109d993          	srai	s3,s3,0x10
4001b002:	9782                	jalr	a5
4001b004:	09c2                	slli	s3,s3,0x10
4001b006:	955a                	add	a0,a0,s6
4001b008:	0109d993          	srli	s3,s3,0x10
4001b00c:	01351023          	sh	s3,0(a0)
4001b010:	04644703          	lbu	a4,70(s0)
4001b014:	478d                	li	a5,3
4001b016:	0cf71763          	bne	a4,a5,4001b0e4 <r_lld_con_evt_start_cbk+0x432>
4001b01a:	03544983          	lbu	s3,53(s0)
4001b01e:	00299b13          	slli	s6,s3,0x2
4001b022:	ff3b7793          	andi	a5,s6,-13
4001b026:	cf81                	beqz	a5,4001b03e <r_lld_con_evt_start_cbk+0x38c>
4001b028:	f804a783          	lw	a5,-128(s1)
4001b02c:	3ff1b5b7          	lui	a1,0x3ff1b
4001b030:	1cb00613          	li	a2,459
4001b034:	479c                	lw	a5,8(a5)
4001b036:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b03a:	4501                	li	a0,0
4001b03c:	9782                	jalr	a5
4001b03e:	f804a783          	lw	a5,-128(s1)
4001b042:	40000513          	li	a0,1024
4001b046:	0911                	addi	s2,s2,4
4001b048:	0bc7a783          	lw	a5,188(a5)
4001b04c:	9782                	jalr	a5
4001b04e:	954a                	add	a0,a0,s2
4001b050:	00055983          	lhu	s3,0(a0)
4001b054:	f804a783          	lw	a5,-128(s1)
4001b058:	40000513          	li	a0,1024
4001b05c:	09c2                	slli	s3,s3,0x10
4001b05e:	0109d993          	srli	s3,s3,0x10
4001b062:	ff39f993          	andi	s3,s3,-13
4001b066:	0169e9b3          	or	s3,s3,s6
4001b06a:	0bc7a783          	lw	a5,188(a5)
4001b06e:	09c2                	slli	s3,s3,0x10
4001b070:	4109d993          	srai	s3,s3,0x10
4001b074:	9782                	jalr	a5
4001b076:	09c2                	slli	s3,s3,0x10
4001b078:	954a                	add	a0,a0,s2
4001b07a:	0109d993          	srli	s3,s3,0x10
4001b07e:	01351023          	sh	s3,0(a0)
4001b082:	03444b03          	lbu	s6,52(s0)
4001b086:	ffcb7793          	andi	a5,s6,-4
4001b08a:	cf81                	beqz	a5,4001b0a2 <r_lld_con_evt_start_cbk+0x3f0>
4001b08c:	f804a783          	lw	a5,-128(s1)
4001b090:	3ff1b5b7          	lui	a1,0x3ff1b
4001b094:	1d700613          	li	a2,471
4001b098:	479c                	lw	a5,8(a5)
4001b09a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b09e:	4501                	li	a0,0
4001b0a0:	9782                	jalr	a5
4001b0a2:	f804a783          	lw	a5,-128(s1)
4001b0a6:	40000513          	li	a0,1024
4001b0aa:	0bc7a783          	lw	a5,188(a5)
4001b0ae:	9782                	jalr	a5
4001b0b0:	954a                	add	a0,a0,s2
4001b0b2:	00055983          	lhu	s3,0(a0)
4001b0b6:	f804a783          	lw	a5,-128(s1)
4001b0ba:	40000513          	li	a0,1024
4001b0be:	09c2                	slli	s3,s3,0x10
4001b0c0:	0109d993          	srli	s3,s3,0x10
4001b0c4:	ffc9f993          	andi	s3,s3,-4
4001b0c8:	0169e9b3          	or	s3,s3,s6
4001b0cc:	0bc7a783          	lw	a5,188(a5)
4001b0d0:	09c2                	slli	s3,s3,0x10
4001b0d2:	4109d993          	srai	s3,s3,0x10
4001b0d6:	9782                	jalr	a5
4001b0d8:	09c2                	slli	s3,s3,0x10
4001b0da:	992a                	add	s2,s2,a0
4001b0dc:	0109d993          	srli	s3,s3,0x10
4001b0e0:	01391023          	sh	s3,0(s2)
4001b0e4:	04644783          	lbu	a5,70(s0)
4001b0e8:	4485                	li	s1,1
4001b0ea:	00979663          	bne	a5,s1,4001b0f6 <r_lld_con_evt_start_cbk+0x444>
4001b0ee:	04344483          	lbu	s1,67(s0)
4001b0f2:	e091                	bnez	s1,4001b0f6 <r_lld_con_evt_start_cbk+0x444>
4001b0f4:	4481                	li	s1,0
4001b0f6:	f8ca2703          	lw	a4,-116(s4)
4001b0fa:	0808                	addi	a0,sp,16
4001b0fc:	35872783          	lw	a5,856(a4)
4001b100:	03510423          	sb	s5,40(sp)
4001b104:	020102a3          	sb	zero,37(sp)
4001b108:	c83e                	sw	a5,16(sp)
4001b10a:	405c                	lw	a5,4(s0)
4001b10c:	020104a3          	sb	zero,41(sp)
4001b110:	d056                	sw	s5,32(sp)
4001b112:	ca3e                	sw	a5,20(sp)
4001b114:	441c                	lw	a5,8(s0)
4001b116:	02010523          	sb	zero,42(sp)
4001b11a:	02010623          	sb	zero,44(sp)
4001b11e:	cc3e                	sw	a5,24(sp)
4001b120:	481c                	lw	a5,16(s0)
4001b122:	ce3e                	sw	a5,28(sp)
4001b124:	01644783          	lbu	a5,22(s0)
4001b128:	02f10223          	sb	a5,36(sp)
4001b12c:	6785                	lui	a5,0x1
4001b12e:	f0078793          	addi	a5,a5,-256 # f00 <RvExcFrameSize+0xe70>
4001b132:	02f11323          	sh	a5,38(sp)
4001b136:	6c872783          	lw	a5,1736(a4)
4001b13a:	9782                	jalr	a5
4001b13c:	08f44703          	lbu	a4,143(s0)
4001b140:	4789                	li	a5,2
4001b142:	00f70563          	beq	a4,a5,4001b14c <r_lld_con_evt_start_cbk+0x49a>
4001b146:	4785                	li	a5,1
4001b148:	08f407a3          	sb	a5,143(s0)
4001b14c:	c881                	beqz	s1,4001b15c <r_lld_con_evt_start_cbk+0x4aa>
4001b14e:	f8ca2783          	lw	a5,-116(s4)
4001b152:	08e44503          	lbu	a0,142(s0)
4001b156:	3d47a783          	lw	a5,980(a5)
4001b15a:	9782                	jalr	a5
4001b15c:	40f6                	lw	ra,92(sp)
4001b15e:	4466                	lw	s0,88(sp)
4001b160:	44d6                	lw	s1,84(sp)
4001b162:	4946                	lw	s2,80(sp)
4001b164:	49b6                	lw	s3,76(sp)
4001b166:	4a26                	lw	s4,72(sp)
4001b168:	4a96                	lw	s5,68(sp)
4001b16a:	4b06                	lw	s6,64(sp)
4001b16c:	5bf2                	lw	s7,60(sp)
4001b16e:	6125                	addi	sp,sp,96
4001b170:	8082                	ret
4001b172:	00178993          	addi	s3,a5,1
4001b176:	0bc72783          	lw	a5,188(a4)
4001b17a:	0019d993          	srli	s3,s3,0x1
4001b17e:	40000513          	li	a0,1024
4001b182:	09c2                	slli	s3,s3,0x10
4001b184:	9782                	jalr	a5
4001b186:	0109d993          	srli	s3,s3,0x10
4001b18a:	955a                	add	a0,a0,s6
4001b18c:	b361                	j	4001af14 <r_lld_con_evt_start_cbk+0x262>
4001b18e:	479c                	lw	a5,8(a5)
4001b190:	6605                	lui	a2,0x1
4001b192:	3ff1b5b7          	lui	a1,0x3ff1b
4001b196:	93d60613          	addi	a2,a2,-1731 # 93d <RvExcFrameSize+0x8ad>
4001b19a:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b19e:	9782                	jalr	a5
4001b1a0:	bf75                	j	4001b15c <r_lld_con_evt_start_cbk+0x4aa>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001cbfc <r_lld_con_rx_enc>:
4001cbfc:	3fce07b7          	lui	a5,0x3fce0
4001cc00:	00251713          	slli	a4,a0,0x2
4001cc04:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001cc08:	1101                	addi	sp,sp,-32
4001cc0a:	97ba                	add	a5,a5,a4
4001cc0c:	c64e                	sw	s3,12(sp)
4001cc0e:	0007a983          	lw	s3,0(a5)
4001cc12:	ce06                	sw	ra,28(sp)
4001cc14:	cc22                	sw	s0,24(sp)
4001cc16:	ca26                	sw	s1,20(sp)
4001cc18:	c84a                	sw	s2,16(sp)
4001cc1a:	c452                	sw	s4,8(sp)
4001cc1c:	06098363          	beqz	s3,4001cc82 <r_lld_con_rx_enc+0x86>
4001cc20:	3fce0a37          	lui	s4,0x3fce0
4001cc24:	f80a2783          	lw	a5,-128(s4) # 3fcdff80 <r_plf_funcs_p>
4001cc28:	842a                	mv	s0,a0
4001cc2a:	40000513          	li	a0,1024
4001cc2e:	0bc7a783          	lw	a5,188(a5)
4001cc32:	892e                	mv	s2,a1
4001cc34:	9782                	jalr	a5
4001cc36:	05a00793          	li	a5,90
4001cc3a:	02f40433          	mul	s0,s0,a5
4001cc3e:	00891793          	slli	a5,s2,0x8
4001cc42:	0916                	slli	s2,s2,0x5
4001cc44:	0409                	addi	s0,s0,2
4001cc46:	9522                	add	a0,a0,s0
4001cc48:	00055483          	lhu	s1,0(a0)
4001cc4c:	40000513          	li	a0,1024
4001cc50:	04c2                	slli	s1,s1,0x10
4001cc52:	80c1                	srli	s1,s1,0x10
4001cc54:	eff4f493          	andi	s1,s1,-257
4001cc58:	8cdd                	or	s1,s1,a5
4001cc5a:	f80a2783          	lw	a5,-128(s4)
4001cc5e:	04c2                	slli	s1,s1,0x10
4001cc60:	84c1                	srai	s1,s1,0x10
4001cc62:	0bc7a783          	lw	a5,188(a5)
4001cc66:	04c2                	slli	s1,s1,0x10
4001cc68:	80c1                	srli	s1,s1,0x10
4001cc6a:	9782                	jalr	a5
4001cc6c:	9522                	add	a0,a0,s0
4001cc6e:	00951023          	sh	s1,0(a0)
4001cc72:	0849d783          	lhu	a5,132(s3)
4001cc76:	fdf7f793          	andi	a5,a5,-33
4001cc7a:	0127e933          	or	s2,a5,s2
4001cc7e:	09299223          	sh	s2,132(s3)
4001cc82:	40f2                	lw	ra,28(sp)
4001cc84:	4462                	lw	s0,24(sp)
4001cc86:	44d2                	lw	s1,20(sp)
4001cc88:	4942                	lw	s2,16(sp)
4001cc8a:	49b2                	lw	s3,12(sp)
4001cc8c:	4a22                	lw	s4,8(sp)
4001cc8e:	6105                	addi	sp,sp,32
4001cc90:	8082                	ret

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

4001b440 <r_lld_con_rx_isr>:
4001b440:	3fce07b7          	lui	a5,0x3fce0
4001b444:	00251713          	slli	a4,a0,0x2
4001b448:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001b44c:	97ba                	add	a5,a5,a4
4001b44e:	439c                	lw	a5,0(a5)
4001b450:	cb81                	beqz	a5,4001b460 <r_lld_con_rx_isr+0x20>
4001b452:	3fce07b7          	lui	a5,0x3fce0
4001b456:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001b45a:	38c7a303          	lw	t1,908(a5)
4001b45e:	8302                	jr	t1
4001b460:	3fce07b7          	lui	a5,0x3fce0
4001b464:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001b468:	6685                	lui	a3,0x1
4001b46a:	3ff1b637          	lui	a2,0x3ff1b
4001b46e:	00c7a303          	lw	t1,12(a5)
4001b472:	9bf68693          	addi	a3,a3,-1601 # 9bf <RvExcFrameSize+0x92f>
4001b476:	dcc60613          	addi	a2,a2,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b47a:	4581                	li	a1,0
4001b47c:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001b246 <r_lld_con_frm_isr>:
4001b246:	3fce07b7          	lui	a5,0x3fce0
4001b24a:	00251713          	slli	a4,a0,0x2
4001b24e:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001b252:	7179                	addi	sp,sp,-48
4001b254:	97ba                	add	a5,a5,a4
4001b256:	d422                	sw	s0,40(sp)
4001b258:	4380                	lw	s0,0(a5)
4001b25a:	d606                	sw	ra,44(sp)
4001b25c:	d226                	sw	s1,36(sp)
4001b25e:	d04a                	sw	s2,32(sp)
4001b260:	ce4e                	sw	s3,28(sp)
4001b262:	cc52                	sw	s4,24(sp)
4001b264:	ca56                	sw	s5,20(sp)
4001b266:	c85a                	sw	s6,16(sp)
4001b268:	c65e                	sw	s7,12(sp)
4001b26a:	1a040263          	beqz	s0,4001b40e <r_lld_con_frm_isr+0x1c8>
4001b26e:	3fce04b7          	lui	s1,0x3fce0
4001b272:	f8c4a783          	lw	a5,-116(s1) # 3fcdff8c <r_ip_funcs_p>
4001b276:	892a                	mv	s2,a0
4001b278:	4585                	li	a1,1
4001b27a:	6b87a783          	lw	a5,1720(a5)
4001b27e:	8522                	mv	a0,s0
4001b280:	8b32                	mv	s6,a2
4001b282:	9782                	jalr	a5
4001b284:	08f44703          	lbu	a4,143(s0)
4001b288:	4789                	li	a5,2
4001b28a:	8a26                	mv	s4,s1
4001b28c:	02f71b63          	bne	a4,a5,4001b2c2 <r_lld_con_frm_isr+0x7c>
4001b290:	f8c4a783          	lw	a5,-116(s1)
4001b294:	03d00613          	li	a2,61
4001b298:	3207a303          	lw	t1,800(a5)
4001b29c:	08445783          	lhu	a5,132(s0)
4001b2a0:	0807f793          	andi	a5,a5,128
4001b2a4:	e391                	bnez	a5,4001b2a8 <r_lld_con_frm_isr+0x62>
4001b2a6:	4659                	li	a2,22
4001b2a8:	5422                	lw	s0,40(sp)
4001b2aa:	50b2                	lw	ra,44(sp)
4001b2ac:	5492                	lw	s1,36(sp)
4001b2ae:	49f2                	lw	s3,28(sp)
4001b2b0:	4a62                	lw	s4,24(sp)
4001b2b2:	4ad2                	lw	s5,20(sp)
4001b2b4:	4b42                	lw	s6,16(sp)
4001b2b6:	4bb2                	lw	s7,12(sp)
4001b2b8:	854a                	mv	a0,s2
4001b2ba:	5902                	lw	s2,32(sp)
4001b2bc:	4585                	li	a1,1
4001b2be:	6145                	addi	sp,sp,48
4001b2c0:	8302                	jr	t1
4001b2c2:	f8c4a783          	lw	a5,-116(s1)
4001b2c6:	2647a783          	lw	a5,612(a5)
4001b2ca:	9782                	jalr	a5
4001b2cc:	3fce07b7          	lui	a5,0x3fce0
4001b2d0:	9ac7c783          	lbu	a5,-1620(a5) # 3fcdf9ac <sdk_cfg_priv_opts+0x40>
4001b2d4:	8aaa                	mv	s5,a0
4001b2d6:	c3d5                	beqz	a5,4001b37a <r_lld_con_frm_isr+0x134>
4001b2d8:	05a00493          	li	s1,90
4001b2dc:	029904b3          	mul	s1,s2,s1
4001b2e0:	3fce0bb7          	lui	s7,0x3fce0
4001b2e4:	f80ba783          	lw	a5,-128(s7) # 3fcdff80 <r_plf_funcs_p>
4001b2e8:	40000513          	li	a0,1024
4001b2ec:	0bc7a783          	lw	a5,188(a5)
4001b2f0:	9782                	jalr	a5
4001b2f2:	05648793          	addi	a5,s1,86
4001b2f6:	953e                	add	a0,a0,a5
4001b2f8:	f80ba783          	lw	a5,-128(s7)
4001b2fc:	00055983          	lhu	s3,0(a0)
4001b300:	40000513          	li	a0,1024
4001b304:	0bc7a783          	lw	a5,188(a5)
4001b308:	04e1                	addi	s1,s1,24
4001b30a:	09c2                	slli	s3,s3,0x10
4001b30c:	9782                	jalr	a5
4001b30e:	3fce07b7          	lui	a5,0x3fce0
4001b312:	ed878693          	addi	a3,a5,-296 # 3fcdfed8 <g_event_empty>
4001b316:	9526                	add	a0,a0,s1
4001b318:	96ca                	add	a3,a3,s2
4001b31a:	00055703          	lhu	a4,0(a0)
4001b31e:	0006c603          	lbu	a2,0(a3)
4001b322:	4685                	li	a3,1
4001b324:	8339                	srli	a4,a4,0xe
4001b326:	0109d993          	srli	s3,s3,0x10
4001b32a:	8b05                	andi	a4,a4,1
4001b32c:	ed878793          	addi	a5,a5,-296
4001b330:	0cd61863          	bne	a2,a3,4001b400 <r_lld_con_frm_isr+0x1ba>
4001b334:	0089d993          	srli	s3,s3,0x8
4001b338:	0c099463          	bnez	s3,4001b400 <r_lld_con_frm_isr+0x1ba>
4001b33c:	e371                	bnez	a4,4001b400 <r_lld_con_frm_isr+0x1ba>
4001b33e:	f80ba783          	lw	a5,-128(s7)
4001b342:	40000513          	li	a0,1024
4001b346:	0bc7a783          	lw	a5,188(a5)
4001b34a:	9782                	jalr	a5
4001b34c:	f80ba783          	lw	a5,-128(s7)
4001b350:	9526                	add	a0,a0,s1
4001b352:	00055983          	lhu	s3,0(a0)
4001b356:	0bc7a783          	lw	a5,188(a5)
4001b35a:	40000513          	li	a0,1024
4001b35e:	09c2                	slli	s3,s3,0x10
4001b360:	9782                	jalr	a5
4001b362:	77f1                	lui	a5,0xffffc
4001b364:	17fd                	addi	a5,a5,-1 # ffffbfff <SPIMEM0+0x9fff8fff>
4001b366:	0109d993          	srli	s3,s3,0x10
4001b36a:	00f9f9b3          	and	s3,s3,a5
4001b36e:	6791                	lui	a5,0x4
4001b370:	94aa                	add	s1,s1,a0
4001b372:	00f9e9b3          	or	s3,s3,a5
4001b376:	01349023          	sh	s3,0(s1)
4001b37a:	08445603          	lhu	a2,132(s0)
4001b37e:	4789                	li	a5,2
4001b380:	4715                	li	a4,5
4001b382:	00667693          	andi	a3,a2,6
4001b386:	00f69c63          	bne	a3,a5,4001b39e <r_lld_con_frm_isr+0x158>
4001b38a:	00867793          	andi	a5,a2,8
4001b38e:	eb81                	bnez	a5,4001b39e <r_lld_con_frm_isr+0x158>
4001b390:	04644683          	lbu	a3,70(s0)
4001b394:	4785                	li	a5,1
4001b396:	4711                	li	a4,4
4001b398:	00f69363          	bne	a3,a5,4001b39e <r_lld_con_frm_isr+0x158>
4001b39c:	4715                	li	a4,5
4001b39e:	443c                	lw	a5,72(s0)
4001b3a0:	5074                	lw	a3,100(s0)
4001b3a2:	0706                	slli	a4,a4,0x1
4001b3a4:	97b6                	add	a5,a5,a3
4001b3a6:	100006b7          	lui	a3,0x10000
4001b3aa:	16fd                	addi	a3,a3,-1 # fffffff <RvExcFrameSize+0xfffff6f>
4001b3ac:	8ff5                	and	a5,a5,a3
4001b3ae:	c43c                	sw	a5,72(s0)
4001b3b0:	07e45783          	lhu	a5,126(s0)
4001b3b4:	0785                	addi	a5,a5,1 # 4001 <RvExcFrameSize+0x3f71>
4001b3b6:	06f41f23          	sh	a5,126(s0)
4001b3ba:	3ff1f7b7          	lui	a5,0x3ff1f
4001b3be:	e9478793          	addi	a5,a5,-364 # 3ff1ee94 <rwip_priority>
4001b3c2:	97ba                	add	a5,a5,a4
4001b3c4:	040b0263          	beqz	s6,4001b408 <r_lld_con_frm_isr+0x1c2>
4001b3c8:	01644703          	lbu	a4,22(s0)
4001b3cc:	0017c783          	lbu	a5,1(a5)
4001b3d0:	97ba                	add	a5,a5,a4
4001b3d2:	0ff7f793          	zext.b	a5,a5
4001b3d6:	00f40b23          	sb	a5,22(s0)
4001b3da:	f8ca2783          	lw	a5,-116(s4)
4001b3de:	5422                	lw	s0,40(sp)
4001b3e0:	50b2                	lw	ra,44(sp)
4001b3e2:	5492                	lw	s1,36(sp)
4001b3e4:	49f2                	lw	s3,28(sp)
4001b3e6:	4a62                	lw	s4,24(sp)
4001b3e8:	4b42                	lw	s6,16(sp)
4001b3ea:	4bb2                	lw	s7,12(sp)
4001b3ec:	3a87a303          	lw	t1,936(a5)
4001b3f0:	85d6                	mv	a1,s5
4001b3f2:	854a                	mv	a0,s2
4001b3f4:	4ad2                	lw	s5,20(sp)
4001b3f6:	5902                	lw	s2,32(sp)
4001b3f8:	8621                	srai	a2,a2,0x8
4001b3fa:	8a05                	andi	a2,a2,1
4001b3fc:	6145                	addi	sp,sp,48
4001b3fe:	8302                	jr	t1
4001b400:	97ca                	add	a5,a5,s2
4001b402:	00e78023          	sb	a4,0(a5)
4001b406:	bf95                	j	4001b37a <r_lld_con_frm_isr+0x134>
4001b408:	0007c783          	lbu	a5,0(a5)
4001b40c:	b7e9                	j	4001b3d6 <r_lld_con_frm_isr+0x190>
4001b40e:	3fce07b7          	lui	a5,0x3fce0
4001b412:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001b416:	5422                	lw	s0,40(sp)
4001b418:	50b2                	lw	ra,44(sp)
4001b41a:	5492                	lw	s1,36(sp)
4001b41c:	5902                	lw	s2,32(sp)
4001b41e:	49f2                	lw	s3,28(sp)
4001b420:	4a62                	lw	s4,24(sp)
4001b422:	4ad2                	lw	s5,20(sp)
4001b424:	4b42                	lw	s6,16(sp)
4001b426:	4bb2                	lw	s7,12(sp)
4001b428:	0087a303          	lw	t1,8(a5)
4001b42c:	6605                	lui	a2,0x1
4001b42e:	3ff1b5b7          	lui	a1,0x3ff1b
4001b432:	9a960613          	addi	a2,a2,-1623 # 9a9 <RvExcFrameSize+0x919>
4001b436:	dcc58593          	addi	a1,a1,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b43a:	4501                	li	a0,0
4001b43c:	6145                	addi	sp,sp,48
4001b43e:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40030bda <r_sch_prog_ble_push>:
40030bda:	01954783          	lbu	a5,25(a0)
40030bde:	20079a63          	bnez	a5,40030df2 <r_sch_prog_ble_push+0x218>
40030be2:	7179                	addi	sp,sp,-48
40030be4:	c85a                	sw	s6,16(sp)
40030be6:	01c54b03          	lbu	s6,28(a0)
40030bea:	d04a                	sw	s2,32(sp)
40030bec:	d606                	sw	ra,44(sp)
40030bee:	d422                	sw	s0,40(sp)
40030bf0:	d226                	sw	s1,36(sp)
40030bf2:	ce4e                	sw	s3,28(sp)
40030bf4:	cc52                	sw	s4,24(sp)
40030bf6:	ca56                	sw	s5,20(sp)
40030bf8:	c65e                	sw	s7,12(sp)
40030bfa:	c462                	sw	s8,8(sp)
40030bfc:	3fce07b7          	lui	a5,0x3fce0
40030c00:	ba17c903          	lbu	s2,-1119(a5) # 3fcdfba1 <sch_prog_env+0x101>
40030c04:	01754703          	lbu	a4,23(a0)
40030c08:	000b0463          	beqz	s6,40030c10 <r_sch_prog_ble_push+0x36>
40030c0c:	01d54b03          	lbu	s6,29(a0)
40030c10:	00871993          	slli	s3,a4,0x8
40030c14:	67b9                	lui	a5,0xe
40030c16:	00f9f7b3          	and	a5,s3,a5
40030c1a:	842e                	mv	s0,a1
40030c1c:	8a2a                	mv	s4,a0
40030c1e:	3fce0ab7          	lui	s5,0x3fce0
40030c22:	cf81                	beqz	a5,40030c3a <r_sch_prog_ble_push+0x60>
40030c24:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
40030c28:	3ff1b5b7          	lui	a1,0x3ff1b
40030c2c:	32300613          	li	a2,803
40030c30:	479c                	lw	a5,8(a5)
40030c32:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030c36:	4501                	li	a0,0
40030c38:	9782                	jalr	a5
40030c3a:	ffcb7793          	andi	a5,s6,-4
40030c3e:	cf81                	beqz	a5,40030c56 <r_sch_prog_ble_push+0x7c>
40030c40:	f80aa783          	lw	a5,-128(s5)
40030c44:	3ff1b5b7          	lui	a1,0x3ff1b
40030c48:	32400613          	li	a2,804
40030c4c:	479c                	lw	a5,8(a5)
40030c4e:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030c52:	4501                	li	a0,0
40030c54:	9782                	jalr	a5
40030c56:	f80aa783          	lw	a5,-128(s5)
40030c5a:	0169e9b3          	or	s3,s3,s6
40030c5e:	09c2                	slli	s3,s3,0x10
40030c60:	0bc7a783          	lw	a5,188(a5) # e0bc <RvExcFrameSize+0xe02c>
40030c64:	4501                	li	a0,0
40030c66:	00491b13          	slli	s6,s2,0x4
40030c6a:	9782                	jalr	a5
40030c6c:	4109d993          	srai	s3,s3,0x10
40030c70:	00eb0793          	addi	a5,s6,14
40030c74:	09c2                	slli	s3,s3,0x10
40030c76:	953e                	add	a0,a0,a5
40030c78:	0109d993          	srli	s3,s3,0x10
40030c7c:	01351023          	sh	s3,0(a0)
40030c80:	018a4b83          	lbu	s7,24(s4)
40030c84:	05a00793          	li	a5,90
40030c88:	4501                	li	a0,0
40030c8a:	02fb8bb3          	mul	s7,s7,a5
40030c8e:	f80aa783          	lw	a5,-128(s5)
40030c92:	00a41993          	slli	s3,s0,0xa
40030c96:	0bc7a783          	lw	a5,188(a5)
40030c9a:	9782                	jalr	a5
40030c9c:	008b0793          	addi	a5,s6,8
40030ca0:	01ca4703          	lbu	a4,28(s4)
40030ca4:	400b8b93          	addi	s7,s7,1024
40030ca8:	001bdb93          	srli	s7,s7,0x1
40030cac:	953e                	add	a0,a0,a5
40030cae:	01751023          	sh	s7,0(a0)
40030cb2:	014a4783          	lbu	a5,20(s4)
40030cb6:	01aa4b83          	lbu	s7,26(s4)
40030cba:	c37d                	beqz	a4,40030da0 <r_sch_prog_ble_push+0x1c6>
40030cbc:	477d                	li	a4,31
40030cbe:	01ba4c03          	lbu	s8,27(s4)
40030cc2:	00f77363          	bgeu	a4,a5,40030cc8 <r_sch_prog_ble_push+0xee>
40030cc6:	47fd                	li	a5,31
40030cc8:	0ff7f793          	zext.b	a5,a5
40030ccc:	00b79493          	slli	s1,a5,0xb
40030cd0:	01ea4783          	lbu	a5,30(s4)
40030cd4:	00979a13          	slli	s4,a5,0x9
40030cd8:	dffa7793          	andi	a5,s4,-513
40030cdc:	cf81                	beqz	a5,40030cf4 <r_sch_prog_ble_push+0x11a>
40030cde:	f80aa783          	lw	a5,-128(s5)
40030ce2:	3ff1b5b7          	lui	a1,0x3ff1b
40030ce6:	10600613          	li	a2,262
40030cea:	479c                	lw	a5,8(a5)
40030cec:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030cf0:	4501                	li	a0,0
40030cf2:	9782                	jalr	a5
40030cf4:	0ba2                	slli	s7,s7,0x8
40030cf6:	effbf793          	andi	a5,s7,-257
40030cfa:	cf81                	beqz	a5,40030d12 <r_sch_prog_ble_push+0x138>
40030cfc:	f80aa783          	lw	a5,-128(s5)
40030d00:	3ff1b5b7          	lui	a1,0x3ff1b
40030d04:	10700613          	li	a2,263
40030d08:	479c                	lw	a5,8(a5)
40030d0a:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030d0e:	4501                	li	a0,0
40030d10:	9782                	jalr	a5
40030d12:	0c1e                	slli	s8,s8,0x7
40030d14:	f7fc7793          	andi	a5,s8,-129
40030d18:	cf81                	beqz	a5,40030d30 <r_sch_prog_ble_push+0x156>
40030d1a:	f80aa783          	lw	a5,-128(s5)
40030d1e:	3ff1b5b7          	lui	a1,0x3ff1b
40030d22:	10800613          	li	a2,264
40030d26:	479c                	lw	a5,8(a5)
40030d28:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030d2c:	4501                	li	a0,0
40030d2e:	9782                	jalr	a5
40030d30:	f80aa783          	lw	a5,-128(s5)
40030d34:	4501                	li	a0,0
40030d36:	0bc7a783          	lw	a5,188(a5)
40030d3a:	9782                	jalr	a5
40030d3c:	0134e7b3          	or	a5,s1,s3
40030d40:	0147e7b3          	or	a5,a5,s4
40030d44:	0177e7b3          	or	a5,a5,s7
40030d48:	0187e7b3          	or	a5,a5,s8
40030d4c:	0427e793          	ori	a5,a5,66
40030d50:	07c2                	slli	a5,a5,0x10
40030d52:	955a                	add	a0,a0,s6
40030d54:	83c1                	srli	a5,a5,0x10
40030d56:	00f51023          	sh	a5,0(a0)
40030d5a:	ff097793          	andi	a5,s2,-16
40030d5e:	cf89                	beqz	a5,40030d78 <r_sch_prog_ble_push+0x19e>
40030d60:	f80aa783          	lw	a5,-128(s5)
40030d64:	6609                	lui	a2,0x2
40030d66:	3ff1b5b7          	lui	a1,0x3ff1b
40030d6a:	479c                	lw	a5,8(a5)
40030d6c:	9f860613          	addi	a2,a2,-1544 # 19f8 <RvExcFrameSize+0x1968>
40030d70:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030d74:	4501                	li	a0,0
40030d76:	9782                	jalr	a5
40030d78:	800007b7          	lui	a5,0x80000
40030d7c:	50b2                	lw	ra,44(sp)
40030d7e:	5422                	lw	s0,40(sp)
40030d80:	00f96933          	or	s2,s2,a5
40030d84:	600317b7          	lui	a5,0x60031
40030d88:	1127a023          	sw	s2,256(a5) # 60031100 <SPIMEM0+0x2e100>
40030d8c:	5492                	lw	s1,36(sp)
40030d8e:	5902                	lw	s2,32(sp)
40030d90:	49f2                	lw	s3,28(sp)
40030d92:	4a62                	lw	s4,24(sp)
40030d94:	4ad2                	lw	s5,20(sp)
40030d96:	4b42                	lw	s6,16(sp)
40030d98:	4bb2                	lw	s7,12(sp)
40030d9a:	4c22                	lw	s8,8(sp)
40030d9c:	6145                	addi	sp,sp,48
40030d9e:	8082                	ret
40030da0:	477d                	li	a4,31
40030da2:	00f77363          	bgeu	a4,a5,40030da8 <r_sch_prog_ble_push+0x1ce>
40030da6:	47fd                	li	a5,31
40030da8:	0ff7f793          	zext.b	a5,a5
40030dac:	0ba2                	slli	s7,s7,0x8
40030dae:	00b79413          	slli	s0,a5,0xb
40030db2:	effbf793          	andi	a5,s7,-257
40030db6:	cf81                	beqz	a5,40030dce <r_sch_prog_ble_push+0x1f4>
40030db8:	f80aa783          	lw	a5,-128(s5)
40030dbc:	3ff1b5b7          	lui	a1,0x3ff1b
40030dc0:	10700613          	li	a2,263
40030dc4:	479c                	lw	a5,8(a5)
40030dc6:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030dca:	4501                	li	a0,0
40030dcc:	9782                	jalr	a5
40030dce:	f80aa783          	lw	a5,-128(s5)
40030dd2:	01346433          	or	s0,s0,s3
40030dd6:	01746433          	or	s0,s0,s7
40030dda:	0bc7a783          	lw	a5,188(a5)
40030dde:	4501                	li	a0,0
40030de0:	00246413          	ori	s0,s0,2
40030de4:	9782                	jalr	a5
40030de6:	0442                	slli	s0,s0,0x10
40030de8:	955a                	add	a0,a0,s6
40030dea:	8041                	srli	s0,s0,0x10
40030dec:	00851023          	sh	s0,0(a0)
40030df0:	b7ad                	j	40030d5a <r_sch_prog_ble_push+0x180>
40030df2:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001cc92 <r_lld_con_enc_key_load>:
4001cc92:	3fce07b7          	lui	a5,0x3fce0
4001cc96:	00251713          	slli	a4,a0,0x2
4001cc9a:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001cc9e:	97ba                	add	a5,a5,a4
4001cca0:	439c                	lw	a5,0(a5)
4001cca2:	14078163          	beqz	a5,4001cde4 <r_lld_con_enc_key_load+0x152>
4001cca6:	7179                	addi	sp,sp,-48
4001cca8:	d04a                	sw	s2,32(sp)
4001ccaa:	3fce0937          	lui	s2,0x3fce0
4001ccae:	f8092783          	lw	a5,-128(s2) # 3fcdff80 <r_plf_funcs_p>
4001ccb2:	d606                	sw	ra,44(sp)
4001ccb4:	d422                	sw	s0,40(sp)
4001ccb6:	0bc7a783          	lw	a5,188(a5)
4001ccba:	d226                	sw	s1,36(sp)
4001ccbc:	cc52                	sw	s4,24(sp)
4001ccbe:	ca56                	sw	s5,20(sp)
4001ccc0:	c85a                	sw	s6,16(sp)
4001ccc2:	c65e                	sw	s7,12(sp)
4001ccc4:	842a                	mv	s0,a0
4001ccc6:	ce4e                	sw	s3,28(sp)
4001ccc8:	40000513          	li	a0,1024
4001cccc:	84b2                	mv	s1,a2
4001ccce:	8a2e                	mv	s4,a1
4001ccd0:	9782                	jalr	a5
4001ccd2:	05a00793          	li	a5,90
4001ccd6:	02f40433          	mul	s0,s0,a5
4001ccda:	4a81                	li	s5,0
4001ccdc:	4b21                	li	s6,8
4001ccde:	04440793          	addi	a5,s0,68
4001cce2:	953e                	add	a0,a0,a5
4001cce4:	f8092783          	lw	a5,-128(s2)
4001cce8:	00051023          	sh	zero,0(a0)
4001ccec:	40000513          	li	a0,1024
4001ccf0:	0bc7a783          	lw	a5,188(a5)
4001ccf4:	03c40b93          	addi	s7,s0,60
4001ccf8:	9782                	jalr	a5
4001ccfa:	04640793          	addi	a5,s0,70
4001ccfe:	953e                	add	a0,a0,a5
4001cd00:	f8092783          	lw	a5,-128(s2)
4001cd04:	00051023          	sh	zero,0(a0)
4001cd08:	40000513          	li	a0,1024
4001cd0c:	0bc7a783          	lw	a5,188(a5)
4001cd10:	9782                	jalr	a5
4001cd12:	04840793          	addi	a5,s0,72
4001cd16:	953e                	add	a0,a0,a5
4001cd18:	f8092783          	lw	a5,-128(s2)
4001cd1c:	00051023          	sh	zero,0(a0)
4001cd20:	40000513          	li	a0,1024
4001cd24:	0bc7a783          	lw	a5,188(a5)
4001cd28:	9782                	jalr	a5
4001cd2a:	04a40793          	addi	a5,s0,74
4001cd2e:	953e                	add	a0,a0,a5
4001cd30:	f8092783          	lw	a5,-128(s2)
4001cd34:	00051023          	sh	zero,0(a0)
4001cd38:	40000513          	li	a0,1024
4001cd3c:	0bc7a783          	lw	a5,188(a5)
4001cd40:	9782                	jalr	a5
4001cd42:	04c40793          	addi	a5,s0,76
4001cd46:	953e                	add	a0,a0,a5
4001cd48:	f8092783          	lw	a5,-128(s2)
4001cd4c:	00051023          	sh	zero,0(a0)
4001cd50:	40000513          	li	a0,1024
4001cd54:	0bc7a783          	lw	a5,188(a5)
4001cd58:	9782                	jalr	a5
4001cd5a:	04e40793          	addi	a5,s0,78
4001cd5e:	953e                	add	a0,a0,a5
4001cd60:	00051023          	sh	zero,0(a0)
4001cd64:	0014c983          	lbu	s3,1(s1)
4001cd68:	0004c783          	lbu	a5,0(s1)
4001cd6c:	40000513          	li	a0,1024
4001cd70:	09a2                	slli	s3,s3,0x8
4001cd72:	00f9e9b3          	or	s3,s3,a5
4001cd76:	f8092783          	lw	a5,-128(s2)
4001cd7a:	0489                	addi	s1,s1,2
4001cd7c:	0bc7a783          	lw	a5,188(a5)
4001cd80:	9782                	jalr	a5
4001cd82:	955e                	add	a0,a0,s7
4001cd84:	9556                	add	a0,a0,s5
4001cd86:	01351023          	sh	s3,0(a0)
4001cd8a:	0a89                	addi	s5,s5,2
4001cd8c:	fd6a9ce3          	bne	s5,s6,4001cd64 <r_lld_con_enc_key_load+0xd2>
4001cd90:	4481                	li	s1,0
4001cd92:	4b3d                	li	s6,15
4001cd94:	02c40413          	addi	s0,s0,44
4001cd98:	4ac1                	li	s5,16
4001cd9a:	409b07b3          	sub	a5,s6,s1
4001cd9e:	0ff7f793          	zext.b	a5,a5
4001cda2:	97d2                	add	a5,a5,s4
4001cda4:	fff7c983          	lbu	s3,-1(a5)
4001cda8:	0007c783          	lbu	a5,0(a5)
4001cdac:	40000513          	li	a0,1024
4001cdb0:	09a2                	slli	s3,s3,0x8
4001cdb2:	00f9e9b3          	or	s3,s3,a5
4001cdb6:	f8092783          	lw	a5,-128(s2)
4001cdba:	0bc7a783          	lw	a5,188(a5)
4001cdbe:	9782                	jalr	a5
4001cdc0:	9522                	add	a0,a0,s0
4001cdc2:	9526                	add	a0,a0,s1
4001cdc4:	01351023          	sh	s3,0(a0)
4001cdc8:	0489                	addi	s1,s1,2
4001cdca:	fd5498e3          	bne	s1,s5,4001cd9a <r_lld_con_enc_key_load+0x108>
4001cdce:	50b2                	lw	ra,44(sp)
4001cdd0:	5422                	lw	s0,40(sp)
4001cdd2:	5492                	lw	s1,36(sp)
4001cdd4:	5902                	lw	s2,32(sp)
4001cdd6:	49f2                	lw	s3,28(sp)
4001cdd8:	4a62                	lw	s4,24(sp)
4001cdda:	4ad2                	lw	s5,20(sp)
4001cddc:	4b42                	lw	s6,16(sp)
4001cdde:	4bb2                	lw	s7,12(sp)
4001cde0:	6145                	addi	sp,sp,48
4001cde2:	8082                	ret
4001cde4:	8082                	ret

Disassembly of section .text:
