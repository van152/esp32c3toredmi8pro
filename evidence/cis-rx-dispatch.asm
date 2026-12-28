
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40019e18 <r_lld_con_rx_llcp_check>:
40019e18:	3fce07b7          	lui	a5,0x3fce0
40019e1c:	f9c7a783          	lw	a5,-100(a5) # 3fcdff9c <p_lld_env>
40019e20:	1101                	addi	sp,sp,-32
40019e22:	cc22                	sw	s0,24(sp)
40019e24:	c84a                	sw	s2,16(sp)
40019e26:	c64e                	sw	s3,12(sp)
40019e28:	c452                	sw	s4,8(sp)
40019e2a:	c256                	sw	s5,4(sp)
40019e2c:	c05a                	sw	s6,0(sp)
40019e2e:	ce06                	sw	ra,28(sp)
40019e30:	ca26                	sw	s1,20(sp)
40019e32:	3fce0b37          	lui	s6,0x3fce0
40019e36:	0d87c483          	lbu	s1,216(a5)
40019e3a:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
40019e3e:	842a                	mv	s0,a0
40019e40:	6505                	lui	a0,0x1
40019e42:	0bc7a783          	lw	a5,188(a5)
40019e46:	892e                	mv	s2,a1
40019e48:	8ab2                	mv	s5,a2
40019e4a:	89b6                	mv	s3,a3
40019e4c:	9782                	jalr	a5
40019e4e:	47d1                	li	a5,20
40019e50:	02f484b3          	mul	s1,s1,a5
40019e54:	478d                	li	a5,3
40019e56:	04c9                	addi	s1,s1,18
40019e58:	94aa                	add	s1,s1,a0
40019e5a:	0004da03          	lhu	s4,0(s1)
40019e5e:	0a42                	slli	s4,s4,0x10
40019e60:	010a5a13          	srli	s4,s4,0x10
40019e64:	06fa9c63          	bne	s5,a5,40019edc <r_lld_con_rx_llcp_check+0xc4>
40019e68:	3fce04b7          	lui	s1,0x3fce0
40019e6c:	f884a783          	lw	a5,-120(s1) # 3fcdff88 <r_modules_funcs_p>
40019e70:	00c98693          	addi	a3,s3,12
40019e74:	00841593          	slli	a1,s0,0x8
40019e78:	0c87a783          	lw	a5,200(a5)
40019e7c:	06c2                	slli	a3,a3,0x10
40019e7e:	82c1                	srli	a3,a3,0x10
40019e80:	0ff00613          	li	a2,255
40019e84:	0015e593          	ori	a1,a1,1
40019e88:	20b00513          	li	a0,523
40019e8c:	9782                	jalr	a5
40019e8e:	01350123          	sb	s3,2(a0) # 1002 <RvExcFrameSize+0xf72>
40019e92:	f80b2783          	lw	a5,-128(s6)
40019e96:	842a                	mv	s0,a0
40019e98:	01451223          	sh	s4,4(a0)
40019e9c:	0bc7a783          	lw	a5,188(a5)
40019ea0:	8552                	mv	a0,s4
40019ea2:	9782                	jalr	a5
40019ea4:	07c95783          	lhu	a5,124(s2)
40019ea8:	c408                	sw	a0,8(s0)
40019eaa:	00f41023          	sh	a5,0(s0)
40019eae:	f884a783          	lw	a5,-120(s1)
40019eb2:	8522                	mv	a0,s0
40019eb4:	0e07a783          	lw	a5,224(a5)
40019eb8:	9782                	jalr	a5
40019eba:	08495783          	lhu	a5,132(s2)
40019ebe:	4501                	li	a0,0
40019ec0:	0047e793          	ori	a5,a5,4
40019ec4:	08f91223          	sh	a5,132(s2)
40019ec8:	40f2                	lw	ra,28(sp)
40019eca:	4462                	lw	s0,24(sp)
40019ecc:	44d2                	lw	s1,20(sp)
40019ece:	4942                	lw	s2,16(sp)
40019ed0:	49b2                	lw	s3,12(sp)
40019ed2:	4a22                	lw	s4,8(sp)
40019ed4:	4a92                	lw	s5,4(sp)
40019ed6:	4b02                	lw	s6,0(sp)
40019ed8:	6105                	addi	sp,sp,32
40019eda:	8082                	ret
40019edc:	fffa8793          	addi	a5,s5,-1
40019ee0:	0ff7f793          	zext.b	a5,a5
40019ee4:	4705                	li	a4,1
40019ee6:	04f76163          	bltu	a4,a5,40019f28 <r_lld_con_rx_llcp_check+0x110>
40019eea:	3fce04b7          	lui	s1,0x3fce0
40019eee:	f884a783          	lw	a5,-120(s1) # 3fcdff88 <r_modules_funcs_p>
40019ef2:	00841593          	slli	a1,s0,0x8
40019ef6:	46b1                	li	a3,12
40019ef8:	0c87a783          	lw	a5,200(a5)
40019efc:	0ff00613          	li	a2,255
40019f00:	0015e593          	ori	a1,a1,1
40019f04:	20d00513          	li	a0,525
40019f08:	9782                	jalr	a5
40019f0a:	f80b2783          	lw	a5,-128(s6)
40019f0e:	842a                	mv	s0,a0
40019f10:	01451023          	sh	s4,0(a0)
40019f14:	0bc7a783          	lw	a5,188(a5)
40019f18:	8552                	mv	a0,s4
40019f1a:	9782                	jalr	a5
40019f1c:	c048                	sw	a0,4(s0)
40019f1e:	01341423          	sh	s3,8(s0)
40019f22:	01540523          	sb	s5,10(s0)
40019f26:	b761                	j	40019eae <r_lld_con_rx_llcp_check+0x96>
40019f28:	f80b2783          	lw	a5,-128(s6)
40019f2c:	3ff1b637          	lui	a2,0x3ff1b
40019f30:	8556                	mv	a0,s5
40019f32:	47dc                	lw	a5,12(a5)
40019f34:	5c200693          	li	a3,1474
40019f38:	dcc60613          	addi	a2,a2,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
40019f3c:	85a2                	mv	a1,s0
40019f3e:	9782                	jalr	a5
40019f40:	4505                	li	a0,1
40019f42:	b759                	j	40019ec8 <r_lld_con_rx_llcp_check+0xb0>

Disassembly of section .text:

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403858fe <r_lld_con_rx_hack>:
403858fe:	3fce07b7          	lui	a5,0x3fce0
40385902:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385906:	711d                	addi	sp,sp,-96
40385908:	cca2                	sw	s0,88(sp)
4038590a:	2c47a783          	lw	a5,708(a5)
4038590e:	c4d2                	sw	s4,72(sp)
40385910:	c2d6                	sw	s5,68(sp)
40385912:	de5e                	sw	s7,60(sp)
40385914:	da66                	sw	s9,52(sp)
40385916:	d66e                	sw	s11,44(sp)
40385918:	ce86                	sw	ra,92(sp)
4038591a:	caa6                	sw	s1,84(sp)
4038591c:	c8ca                	sw	s2,80(sp)
4038591e:	c6ce                	sw	s3,76(sp)
40385920:	c0da                	sw	s6,64(sp)
40385922:	dc62                	sw	s8,56(sp)
40385924:	d86a                	sw	s10,48(sp)
40385926:	8aaa                	mv	s5,a0
40385928:	9782                	jalr	a5
4038592a:	3fce07b7          	lui	a5,0x3fce0
4038592e:	002a9693          	slli	a3,s5,0x2
40385932:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385936:	97b6                	add	a5,a5,a3
40385938:	0007ac83          	lw	s9,0(a5)
4038593c:	3fcc6437          	lui	s0,0x3fcc6
40385940:	04440413          	addi	s0,s0,68 # 3fcc6044 <lld_con_fake_rx>
40385944:	084cd703          	lhu	a4,132(s9)
40385948:	c02a                	sw	a0,0(sp)
4038594a:	cc2a                	sw	a0,24(sp)
4038594c:	9b6d                	andi	a4,a4,-5
4038594e:	08ec9223          	sh	a4,132(s9)
40385952:	05a00713          	li	a4,90
40385956:	02ea8733          	mul	a4,s5,a4
4038595a:	ce2e                	sw	a1,28(sp)
4038595c:	3fce0bb7          	lui	s7,0x3fce0
40385960:	3fce0db7          	lui	s11,0x3fce0
40385964:	3fce0a37          	lui	s4,0x3fce0
40385968:	9436                	add	s0,s0,a3
4038596a:	05070793          	addi	a5,a4,80
4038596e:	3fce0737          	lui	a4,0x3fce0
40385972:	c23e                	sw	a5,4(sp)
40385974:	96c70793          	addi	a5,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40385978:	c43e                	sw	a5,8(sp)
4038597a:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
4038597e:	8556                	mv	a0,s5
40385980:	2a472703          	lw	a4,676(a4)
40385984:	9702                	jalr	a4
40385986:	8b2a                	mv	s6,a0
40385988:	e105                	bnez	a0,403859a8 <r_lld_con_rx_hack+0xaa>
4038598a:	40f6                	lw	ra,92(sp)
4038598c:	4466                	lw	s0,88(sp)
4038598e:	44d6                	lw	s1,84(sp)
40385990:	4946                	lw	s2,80(sp)
40385992:	49b6                	lw	s3,76(sp)
40385994:	4a26                	lw	s4,72(sp)
40385996:	4a96                	lw	s5,68(sp)
40385998:	4b06                	lw	s6,64(sp)
4038599a:	5bf2                	lw	s7,60(sp)
4038599c:	5c62                	lw	s8,56(sp)
4038599e:	5cd2                	lw	s9,52(sp)
403859a0:	5d42                	lw	s10,48(sp)
403859a2:	5db2                	lw	s11,44(sp)
403859a4:	6125                	addi	sp,sp,96
403859a6:	8082                	ret
403859a8:	f9cda703          	lw	a4,-100(s11) # 3fcdff9c <p_lld_env>
403859ac:	6505                	lui	a0,0x1
403859ae:	0d874903          	lbu	s2,216(a4)
403859b2:	f80a2703          	lw	a4,-128(s4) # 3fcdff80 <r_plf_funcs_p>
403859b6:	0bc72703          	lw	a4,188(a4)
403859ba:	9702                	jalr	a4
403859bc:	4751                	li	a4,20
403859be:	02e90933          	mul	s2,s2,a4
403859c2:	f80a2683          	lw	a3,-128(s4)
403859c6:	0bc6a683          	lw	a3,188(a3)
403859ca:	00290713          	addi	a4,s2,2
403859ce:	972a                	add	a4,a4,a0
403859d0:	00075703          	lhu	a4,0(a4)
403859d4:	6505                	lui	a0,0x1
403859d6:	01071d13          	slli	s10,a4,0x10
403859da:	9682                	jalr	a3
403859dc:	00490693          	addi	a3,s2,4
403859e0:	96aa                	add	a3,a3,a0
403859e2:	0006d483          	lhu	s1,0(a3)
403859e6:	f80a2683          	lw	a3,-128(s4)
403859ea:	6505                	lui	a0,0x1
403859ec:	010d5d13          	srli	s10,s10,0x10
403859f0:	0bc6a683          	lw	a3,188(a3)
403859f4:	04c2                	slli	s1,s1,0x10
403859f6:	80c1                	srli	s1,s1,0x10
403859f8:	9682                	jalr	a3
403859fa:	00690693          	addi	a3,s2,6
403859fe:	96aa                	add	a3,a3,a0
40385a00:	0006dc03          	lhu	s8,0(a3)
40385a04:	001d7793          	andi	a5,s10,1
40385a08:	4605                	li	a2,1
40385a0a:	00ec5c13          	srli	s8,s8,0xe
40385a0e:	ffec0693          	addi	a3,s8,-2
40385a12:	0ff6f693          	zext.b	a3,a3
40385a16:	c63e                	sw	a5,12(sp)
40385a18:	18d66b63          	bltu	a2,a3,40385bae <r_lld_con_rx_hack+0x2b0>
40385a1c:	02fd7693          	andi	a3,s10,47
40385a20:	0084d613          	srli	a2,s1,0x8
40385a24:	8ed1                	or	a3,a3,a2
40385a26:	10069063          	bnez	a3,40385b26 <r_lld_con_rx_hack+0x228>
40385a2a:	f80a2683          	lw	a3,-128(s4)
40385a2e:	6505                	lui	a0,0x1
40385a30:	0bc6a683          	lw	a3,188(a3)
40385a34:	9682                	jalr	a3
40385a36:	00a90693          	addi	a3,s2,10
40385a3a:	96aa                	add	a3,a3,a0
40385a3c:	0006d683          	lhu	a3,0(a3)
40385a40:	767d                	lui	a2,0xfffff
40385a42:	01069993          	slli	s3,a3,0x10
40385a46:	8ef1                	and	a3,a3,a2
40385a48:	0109d993          	srli	s3,s3,0x10
40385a4c:	ce81                	beqz	a3,40385a64 <r_lld_con_rx_hack+0x166>
40385a4e:	f80a2683          	lw	a3,-128(s4)
40385a52:	3fcc15b7          	lui	a1,0x3fcc1
40385a56:	3e800613          	li	a2,1000
40385a5a:	4694                	lw	a3,8(a3)
40385a5c:	f4c58593          	addi	a1,a1,-180 # 3fcc0f4c <__c.2+0x616c>
40385a60:	4501                	li	a0,0
40385a62:	9682                	jalr	a3
40385a64:	f80a2683          	lw	a3,-128(s4)
40385a68:	6505                	lui	a0,0x1
40385a6a:	09c2                	slli	s3,s3,0x10
40385a6c:	0bc6a683          	lw	a3,188(a3)
40385a70:	9682                	jalr	a3
40385a72:	00890693          	addi	a3,s2,8
40385a76:	96aa                	add	a3,a3,a0
40385a78:	0006d683          	lhu	a3,0(a3)
40385a7c:	6505                	lui	a0,0x1
40385a7e:	00d9e9b3          	or	s3,s3,a3
40385a82:	f80a2683          	lw	a3,-128(s4)
40385a86:	0bc6a683          	lw	a3,188(a3)
40385a8a:	9682                	jalr	a3
40385a8c:	00c90693          	addi	a3,s2,12
40385a90:	96aa                	add	a3,a3,a0
40385a92:	0006d683          	lhu	a3,0(a3)
40385a96:	4782                	lw	a5,0(sp)
40385a98:	27000593          	li	a1,624
40385a9c:	3ff6f693          	andi	a3,a3,1023
40385aa0:	10000637          	lui	a2,0x10000
40385aa4:	8d95                	sub	a1,a1,a3
40385aa6:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
40385aa8:	413786b3          	sub	a3,a5,s3
40385aac:	8ef1                	and	a3,a3,a2
40385aae:	08000537          	lui	a0,0x8000
40385ab2:	04d57463          	bgeu	a0,a3,40385afa <r_lld_con_rx_hack+0x1fc>
40385ab6:	40f989b3          	sub	s3,s3,a5
40385aba:	00c9f6b3          	and	a3,s3,a2
40385abe:	d8f00993          	li	s3,-625
40385ac2:	033689b3          	mul	s3,a3,s3
40385ac6:	47a2                	lw	a5,8(sp)
40385ac8:	4672                	lw	a2,28(sp)
40385aca:	03e7d683          	lhu	a3,62(a5)
40385ace:	8e0d                	sub	a2,a2,a1
40385ad0:	964e                	add	a2,a2,s3
40385ad2:	0686                	slli	a3,a3,0x1
40385ad4:	4589                	li	a1,2
40385ad6:	9636                	add	a2,a2,a3
40385ad8:	084cd683          	lhu	a3,132(s9)
40385adc:	02bc1463          	bne	s8,a1,40385b04 <r_lld_con_rx_hack+0x206>
40385ae0:	2ff00593          	li	a1,767
40385ae4:	02c5c363          	blt	a1,a2,40385b0a <r_lld_con_rx_hack+0x20c>
40385ae8:	7661                	lui	a2,0xffff8
40385aea:	8ed1                	or	a3,a3,a2
40385aec:	08dc9223          	sh	a3,132(s9)
40385af0:	01a40123          	sb	s10,2(s0)
40385af4:	00941023          	sh	s1,0(s0)
40385af8:	a03d                	j	40385b26 <r_lld_con_rx_hack+0x228>
40385afa:	27100613          	li	a2,625
40385afe:	02c689b3          	mul	s3,a3,a2
40385b02:	b7d1                	j	40385ac6 <r_lld_con_rx_hack+0x1c8>
40385b04:	0fb00593          	li	a1,251
40385b08:	bff1                	j	40385ae4 <r_lld_con_rx_hack+0x1e6>
40385b0a:	00244603          	lbu	a2,2(s0)
40385b0e:	02e67613          	andi	a2,a2,46
40385b12:	ea11                	bnez	a2,40385b26 <r_lld_con_rx_hack+0x228>
40385b14:	00045603          	lhu	a2,0(s0)
40385b18:	009645b3          	xor	a1,a2,s1
40385b1c:	0ff5f593          	zext.b	a1,a1
40385b20:	e199                	bnez	a1,40385b26 <r_lld_con_rx_hack+0x228>
40385b22:	8221                	srli	a2,a2,0x8
40385b24:	f271                	bnez	a2,40385ae8 <r_lld_con_rx_hack+0x1ea>
40385b26:	084cd683          	lhu	a3,132(s9)
40385b2a:	01069613          	slli	a2,a3,0x10
40385b2e:	8641                	srai	a2,a2,0x10
40385b30:	00064863          	bltz	a2,40385b40 <r_lld_con_rx_hack+0x242>
40385b34:	767d                	lui	a2,0xfffff
40385b36:	7ff60613          	addi	a2,a2,2047 # fffff7ff <SYSTEM+0x9ff3f7ff>
40385b3a:	8ef1                	and	a3,a3,a2
40385b3c:	08dc9223          	sh	a3,132(s9)
40385b40:	001d7793          	andi	a5,s10,1
40385b44:	cf99                	beqz	a5,40385b62 <r_lld_con_rx_hack+0x264>
40385b46:	4b01                	li	s6,0
40385b48:	f8cba703          	lw	a4,-116(s7)
40385b4c:	85da                	mv	a1,s6
40385b4e:	8566                	mv	a0,s9
40385b50:	39072703          	lw	a4,912(a4)
40385b54:	9702                	jalr	a4
40385b56:	f8cba703          	lw	a4,-116(s7)
40385b5a:	2a872703          	lw	a4,680(a4)
40385b5e:	9702                	jalr	a4
40385b60:	bd29                	j	4038597a <r_lld_con_rx_hack+0x7c>
40385b62:	084c9683          	lh	a3,132(s9)
40385b66:	0006c663          	bltz	a3,40385b72 <r_lld_con_rx_hack+0x274>
40385b6a:	01a40123          	sb	s10,2(s0)
40385b6e:	00941023          	sh	s1,0(s0)
40385b72:	f8cba683          	lw	a3,-116(s7)
40385b76:	85e6                	mv	a1,s9
40385b78:	8556                	mv	a0,s5
40385b7a:	39c6a683          	lw	a3,924(a3)
40385b7e:	9682                	jalr	a3
40385b80:	008d7693          	andi	a3,s10,8
40385b84:	f2e9                	bnez	a3,40385b46 <r_lld_con_rx_hack+0x248>
40385b86:	050ca683          	lw	a3,80(s9)
40385b8a:	04dcac23          	sw	a3,88(s9)
40385b8e:	066d7693          	andi	a3,s10,102
40385b92:	fadd                	bnez	a3,40385b48 <r_lld_con_rx_hack+0x24a>
40385b94:	010d7713          	andi	a4,s10,16
40385b98:	084cd683          	lhu	a3,132(s9)
40385b9c:	cf09                	beqz	a4,40385bb6 <r_lld_con_rx_hack+0x2b8>
40385b9e:	0806e693          	ori	a3,a3,128
40385ba2:	4709                	li	a4,2
40385ba4:	08dc9223          	sh	a3,132(s9)
40385ba8:	08ec87a3          	sb	a4,143(s9)
40385bac:	bf71                	j	40385b48 <r_lld_con_rx_hack+0x24a>
40385bae:	001d7793          	andi	a5,s10,1
40385bb2:	fbd1                	bnez	a5,40385b46 <r_lld_con_rx_hack+0x248>
40385bb4:	bf7d                	j	40385b72 <r_lld_con_rx_hack+0x274>
40385bb6:	6711                	lui	a4,0x4
40385bb8:	8ed9                	or	a3,a3,a4
40385bba:	f80a2703          	lw	a4,-128(s4)
40385bbe:	08dc9223          	sh	a3,132(s9)
40385bc2:	40000513          	li	a0,1024
40385bc6:	0bc72703          	lw	a4,188(a4) # 40bc <CSR_UINTSTATUS+0x340b>
40385bca:	9702                	jalr	a4
40385bcc:	4792                	lw	a5,4(sp)
40385bce:	0084d693          	srli	a3,s1,0x8
40385bd2:	953e                	add	a0,a0,a5
40385bd4:	00055703          	lhu	a4,0(a0) # 8000000 <CSR_UINTSTATUS+0x7fff34f>
40385bd8:	08ec9c23          	sh	a4,152(s9)
40385bdc:	d6b5                	beqz	a3,40385b48 <r_lld_con_rx_hack+0x24a>
40385bde:	0034f613          	andi	a2,s1,3
40385be2:	d23d                	beqz	a2,40385b48 <r_lld_con_rx_hack+0x24a>
40385be4:	4711                	li	a4,4
40385be6:	00d77a63          	bgeu	a4,a3,40385bfa <r_lld_con_rx_hack+0x2fc>
40385bea:	084cd703          	lhu	a4,132(s9)
40385bee:	02077713          	andi	a4,a4,32
40385bf2:	c701                	beqz	a4,40385bfa <r_lld_con_rx_hack+0x2fc>
40385bf4:	16f1                	addi	a3,a3,-4
40385bf6:	06c2                	slli	a3,a3,0x10
40385bf8:	82c1                	srli	a3,a3,0x10
40385bfa:	f8cba703          	lw	a4,-116(s7)
40385bfe:	85e6                	mv	a1,s9
40385c00:	8556                	mv	a0,s5
40385c02:	39472703          	lw	a4,916(a4)
40385c06:	9702                	jalr	a4
40385c08:	f121                	bnez	a0,40385b48 <r_lld_con_rx_hack+0x24a>
40385c0a:	f80a2703          	lw	a4,-128(s4)
40385c0e:	6505                	lui	a0,0x1
40385c10:	0949                	addi	s2,s2,18
40385c12:	0bc72703          	lw	a4,188(a4)
40385c16:	9702                	jalr	a4
40385c18:	992a                	add	s2,s2,a0
40385c1a:	00091023          	sh	zero,0(s2)
40385c1e:	b72d                	j	40385b48 <r_lld_con_rx_hack+0x24a>
