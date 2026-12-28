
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

40002f88 <r_ble_util_buf_llcp_tx_alloc>:
40002f88:	1101                	addi	sp,sp,-32
40002f8a:	cc22                	sw	s0,24(sp)
40002f8c:	3fce0437          	lui	s0,0x3fce0
40002f90:	f8442783          	lw	a5,-124(s0) # 3fcdff84 <r_osi_funcs_p>
40002f94:	ce06                	sw	ra,28(sp)
40002f96:	4bdc                	lw	a5,20(a5)
40002f98:	9782                	jalr	a5
40002f9a:	3fce07b7          	lui	a5,0x3fce0
40002f9e:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40002fa2:	3fce0737          	lui	a4,0x3fce0
40002fa6:	fa072503          	lw	a0,-96(a4) # 3fcdffa0 <p_ble_util_buf_env>
40002faa:	43bc                	lw	a5,64(a5)
40002fac:	9782                	jalr	a5
40002fae:	f8442783          	lw	a5,-124(s0)
40002fb2:	c62a                	sw	a0,12(sp)
40002fb4:	4f9c                	lw	a5,24(a5)
40002fb6:	9782                	jalr	a5
40002fb8:	40f2                	lw	ra,28(sp)
40002fba:	4462                	lw	s0,24(sp)
40002fbc:	4532                	lw	a0,12(sp)
40002fbe:	6105                	addi	sp,sp,32
40002fc0:	8082                	ret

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

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40010f24 <r_lld_llcp_rx_ind_handler>:
40010f24:	00865513          	srli	a0,a2,0x8
40010f28:	3fce0737          	lui	a4,0x3fce0
40010f2c:	00251793          	slli	a5,a0,0x2
40010f30:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
40010f34:	7159                	addi	sp,sp,-112
40010f36:	97ba                	add	a5,a5,a4
40010f38:	cad6                	sw	s5,84(sp)
40010f3a:	0007aa83          	lw	s5,0(a5)
40010f3e:	d4a2                	sw	s0,104(sp)
40010f40:	d2a6                	sw	s1,100(sp)
40010f42:	cece                	sw	s3,92(sp)
40010f44:	d686                	sw	ra,108(sp)
40010f46:	d0ca                	sw	s2,96(sp)
40010f48:	ccd2                	sw	s4,88(sp)
40010f4a:	89ae                	mv	s3,a1
40010f4c:	0ff57413          	zext.b	s0,a0
40010f50:	3fce04b7          	lui	s1,0x3fce0
40010f54:	140a9d63          	bnez	s5,400110ae <r_lld_llcp_rx_ind_handler+0x18a>
40010f58:	3fce07b7          	lui	a5,0x3fce0
40010f5c:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
40010f60:	3ff1b637          	lui	a2,0x3ff1b
40010f64:	27200693          	li	a3,626
40010f68:	47dc                	lw	a5,12(a5)
40010f6a:	b2860613          	addi	a2,a2,-1240 # 3ff1ab28 <llcp_pdu_handler+0x1a4>
40010f6e:	4581                	li	a1,0
40010f70:	9782                	jalr	a5
40010f72:	f8c4a783          	lw	a5,-116(s1) # 3fcdff8c <r_ip_funcs_p>
40010f76:	0089a583          	lw	a1,8(s3)
40010f7a:	0049d503          	lhu	a0,4(s3)
40010f7e:	1047a783          	lw	a5,260(a5)
40010f82:	9782                	jalr	a5
40010f84:	f8c4a783          	lw	a5,-116(s1)
40010f88:	8522                	mv	a0,s0
40010f8a:	6107a783          	lw	a5,1552(a5)
40010f8e:	9782                	jalr	a5
40010f90:	50b6                	lw	ra,108(sp)
40010f92:	5426                	lw	s0,104(sp)
40010f94:	5496                	lw	s1,100(sp)
40010f96:	5906                	lw	s2,96(sp)
40010f98:	49f6                	lw	s3,92(sp)
40010f9a:	4a66                	lw	s4,88(sp)
40010f9c:	4ad6                	lw	s5,84(sp)
40010f9e:	4501                	li	a0,0
40010fa0:	6165                	addi	sp,sp,112
40010fa2:	8082                	ret
40010fa4:	4731                	li	a4,12
40010fa6:	02e58733          	mul	a4,a1,a4
40010faa:	3ff1b937          	lui	s2,0x3ff1b
40010fae:	98490793          	addi	a5,s2,-1660 # 3ff1a984 <llcp_pdu_handler>
40010fb2:	0029c603          	lbu	a2,2(s3)
40010fb6:	98490913          	addi	s2,s2,-1660
40010fba:	97ba                	add	a5,a5,a4
40010fbc:	0087d683          	lhu	a3,8(a5)
40010fc0:	12c69663          	bne	a3,a2,400110ec <r_lld_llcp_rx_ind_handler+0x1c8>
40010fc4:	03000713          	li	a4,48
40010fc8:	00e11123          	sh	a4,2(sp)
40010fcc:	3fce0737          	lui	a4,0x3fce0
40010fd0:	f8872703          	lw	a4,-120(a4) # 3fcdff88 <r_modules_funcs_p>
40010fd4:	00210613          	addi	a2,sp,2
40010fd8:	004c                	addi	a1,sp,4
40010fda:	01872803          	lw	a6,24(a4)
40010fde:	43d8                	lw	a4,4(a5)
40010fe0:	1008                	addi	a0,sp,32
40010fe2:	9802                	jalr	a6
40010fe4:	c111                	beqz	a0,40010fe8 <r_lld_llcp_rx_ind_handler+0xc4>
40010fe6:	4579                	li	a0,30
40010fe8:	02014583          	lbu	a1,32(sp)
40010fec:	47b1                	li	a5,12
40010fee:	044ac703          	lbu	a4,68(s5)
40010ff2:	02f587b3          	mul	a5,a1,a5
40010ff6:	4689                	li	a3,2
40010ff8:	8b0d                	andi	a4,a4,3
40010ffa:	97ca                	add	a5,a5,s2
40010ffc:	00a7c783          	lbu	a5,10(a5)
40011000:	02d70963          	beq	a4,a3,40011032 <r_lld_llcp_rx_ind_handler+0x10e>
40011004:	468d                	li	a3,3
40011006:	04d70263          	beq	a4,a3,4001104a <r_lld_llcp_rx_ind_handler+0x126>
4001100a:	4685                	li	a3,1
4001100c:	00d70563          	beq	a4,a3,40011016 <r_lld_llcp_rx_ind_handler+0xf2>
40011010:	8b85                	andi	a5,a5,1
40011012:	e781                	bnez	a5,4001101a <r_lld_llcp_rx_ind_handler+0xf6>
40011014:	bfb9                	j	40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
40011016:	8b91                	andi	a5,a5,4
40011018:	cf99                	beqz	a5,40011036 <r_lld_llcp_rx_ind_handler+0x112>
4001101a:	c915                	beqz	a0,4001104e <r_lld_llcp_rx_ind_handler+0x12a>
4001101c:	f8c4a783          	lw	a5,-116(s1)
40011020:	02014583          	lbu	a1,32(sp)
40011024:	862a                	mv	a2,a0
40011026:	5bc7a783          	lw	a5,1468(a5)
4001102a:	4681                	li	a3,0
4001102c:	8522                	mv	a0,s0
4001102e:	9782                	jalr	a5
40011030:	b789                	j	40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
40011032:	8b89                	andi	a5,a5,2
40011034:	b7d5                	j	40011018 <r_lld_llcp_rx_ind_handler+0xf4>
40011036:	f8c4a783          	lw	a5,-116(s1)
4001103a:	4605                	li	a2,1
4001103c:	03d00593          	li	a1,61
40011040:	55c7a783          	lw	a5,1372(a5)
40011044:	8522                	mv	a0,s0
40011046:	9782                	jalr	a5
40011048:	b72d                	j	40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
4001104a:	8ba1                	andi	a5,a5,8
4001104c:	b7d9                	j	40011012 <r_lld_llcp_rx_ind_handler+0xee>
4001104e:	02200793          	li	a5,34
40011052:	00b7ff63          	bgeu	a5,a1,40011070 <r_lld_llcp_rx_ind_handler+0x14c>
40011056:	3fce07b7          	lui	a5,0x3fce0
4001105a:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001105e:	3ff1b637          	lui	a2,0x3ff1b
40011062:	2f900693          	li	a3,761
40011066:	47dc                	lw	a5,12(a5)
40011068:	b2860613          	addi	a2,a2,-1240 # 3ff1ab28 <llcp_pdu_handler+0x1a4>
4001106c:	8552                	mv	a0,s4
4001106e:	9782                	jalr	a5
40011070:	02014783          	lbu	a5,32(sp)
40011074:	4731                	li	a4,12
40011076:	0009d603          	lhu	a2,0(s3)
4001107a:	02e787b3          	mul	a5,a5,a4
4001107e:	100c                	addi	a1,sp,32
40011080:	8522                	mv	a0,s0
40011082:	993e                	add	s2,s2,a5
40011084:	00092783          	lw	a5,0(s2)
40011088:	9782                	jalr	a5
4001108a:	02800793          	li	a5,40
4001108e:	00f50963          	beq	a0,a5,400110a0 <r_lld_llcp_rx_ind_handler+0x17c>
40011092:	03d00793          	li	a5,61
40011096:	00f50563          	beq	a0,a5,400110a0 <r_lld_llcp_rx_ind_handler+0x17c>
4001109a:	ec050ce3          	beqz	a0,40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
4001109e:	bfbd                	j	4001101c <r_lld_llcp_rx_ind_handler+0xf8>
400110a0:	f8c4a783          	lw	a5,-116(s1)
400110a4:	4605                	li	a2,1
400110a6:	85aa                	mv	a1,a0
400110a8:	55c7a783          	lw	a5,1372(a5)
400110ac:	bf61                	j	40011044 <r_lld_llcp_rx_ind_handler+0x120>
400110ae:	042ad783          	lhu	a5,66(s5)
400110b2:	0407f793          	andi	a5,a5,64
400110b6:	ea079ee3          	bnez	a5,40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
400110ba:	0089a583          	lw	a1,8(s3)
400110be:	8a32                	mv	s4,a2
400110c0:	0048                	addi	a0,sp,4
400110c2:	466d                	li	a2,27
400110c4:	6f6470ef          	jal	400587ba <memcpy>
400110c8:	00414583          	lbu	a1,4(sp)
400110cc:	02200793          	li	a5,34
400110d0:	02b10023          	sb	a1,32(sp)
400110d4:	ecb7f8e3          	bgeu	a5,a1,40010fa4 <r_lld_llcp_rx_ind_handler+0x80>
400110d8:	044ac783          	lbu	a5,68(s5)
400110dc:	8b8d                	andi	a5,a5,3
400110de:	c799                	beqz	a5,400110ec <r_lld_llcp_rx_ind_handler+0x1c8>
400110e0:	4709                	li	a4,2
400110e2:	f4f77ae3          	bgeu	a4,a5,40011036 <r_lld_llcp_rx_ind_handler+0x112>
400110e6:	470d                	li	a4,3
400110e8:	e8e785e3          	beq	a5,a4,40010f72 <r_lld_llcp_rx_ind_handler+0x4e>
400110ec:	f8c4a783          	lw	a5,-116(s1)
400110f0:	0009d603          	lhu	a2,0(s3)
400110f4:	8522                	mv	a0,s0
400110f6:	5c07a783          	lw	a5,1472(a5)
400110fa:	9782                	jalr	a5
400110fc:	b779                	j	4001108a <r_lld_llcp_rx_ind_handler+0x166>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001b47e <r_lld_con_tx_isr>:
4001b47e:	3fce07b7          	lui	a5,0x3fce0
4001b482:	00251693          	slli	a3,a0,0x2
4001b486:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001b48a:	97b6                	add	a5,a5,a3
4001b48c:	439c                	lw	a5,0(a5)
4001b48e:	c79d                	beqz	a5,4001b4bc <r_lld_con_tx_isr+0x3e>
4001b490:	1141                	addi	sp,sp,-16
4001b492:	c226                	sw	s1,4(sp)
4001b494:	3fce04b7          	lui	s1,0x3fce0
4001b498:	f8c4a783          	lw	a5,-116(s1) # 3fcdff8c <r_ip_funcs_p>
4001b49c:	c422                	sw	s0,8(sp)
4001b49e:	c606                	sw	ra,12(sp)
4001b4a0:	3b87a783          	lw	a5,952(a5)
4001b4a4:	842a                	mv	s0,a0
4001b4a6:	9782                	jalr	a5
4001b4a8:	f8c4a783          	lw	a5,-116(s1)
4001b4ac:	8522                	mv	a0,s0
4001b4ae:	4422                	lw	s0,8(sp)
4001b4b0:	40b2                	lw	ra,12(sp)
4001b4b2:	4492                	lw	s1,4(sp)
4001b4b4:	3d07a303          	lw	t1,976(a5)
4001b4b8:	0141                	addi	sp,sp,16
4001b4ba:	8302                	jr	t1
4001b4bc:	3fce07b7          	lui	a5,0x3fce0
4001b4c0:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001b4c4:	6685                	lui	a3,0x1
4001b4c6:	3ff1b637          	lui	a2,0x3ff1b
4001b4ca:	00c7a303          	lw	t1,12(a5)
4001b4ce:	9d968693          	addi	a3,a3,-1575 # 9d9 <RvExcFrameSize+0x949>
4001b4d2:	dcc60613          	addi	a2,a2,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b4d6:	4581                	li	a1,0
4001b4d8:	8302                	jr	t1

Disassembly of section .text:
