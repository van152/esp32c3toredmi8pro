
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4000f96a <llc_ll_feature_req_pdu_send>:
4000f96a:	3fce0737          	lui	a4,0x3fce0
4000f96e:	00251793          	slli	a5,a0,0x2
4000f972:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
4000f976:	97ba                	add	a5,a5,a4
4000f978:	439c                	lw	a5,0(a5)
4000f97a:	1101                	addi	sp,sp,-32
4000f97c:	cc22                	sw	s0,24(sp)
4000f97e:	0427d783          	lhu	a5,66(a5)
4000f982:	ce06                	sw	ra,28(sp)
4000f984:	ca26                	sw	s1,20(sp)
4000f986:	8b85                	andi	a5,a5,1
4000f988:	842a                	mv	s0,a0
4000f98a:	c3b9                	beqz	a5,4000f9d0 <llc_ll_feature_req_pdu_send+0x66>
4000f98c:	47a1                	li	a5,8
4000f98e:	3fce04b7          	lui	s1,0x3fce0
4000f992:	00f10223          	sb	a5,4(sp)
4000f996:	f8c4a783          	lw	a5,-116(s1) # 3fcdff8c <r_ip_funcs_p>
4000f99a:	4e47a783          	lw	a5,1252(a5)
4000f99e:	9782                	jalr	a5
4000f9a0:	85aa                	mv	a1,a0
4000f9a2:	4621                	li	a2,8
4000f9a4:	00510513          	addi	a0,sp,5
4000f9a8:	613480ef          	jal	400587ba <memcpy>
4000f9ac:	00814783          	lbu	a5,8(sp)
4000f9b0:	004c                	addi	a1,sp,4
4000f9b2:	8522                	mv	a0,s0
4000f9b4:	9bdd                	andi	a5,a5,-9
4000f9b6:	00f10423          	sb	a5,8(sp)
4000f9ba:	f8c4a783          	lw	a5,-116(s1)
4000f9be:	4601                	li	a2,0
4000f9c0:	5b47a783          	lw	a5,1460(a5)
4000f9c4:	9782                	jalr	a5
4000f9c6:	40f2                	lw	ra,28(sp)
4000f9c8:	4462                	lw	s0,24(sp)
4000f9ca:	44d2                	lw	s1,20(sp)
4000f9cc:	6105                	addi	sp,sp,32
4000f9ce:	8082                	ret
4000f9d0:	47b9                	li	a5,14
4000f9d2:	bf75                	j	4000f98e <llc_ll_feature_req_pdu_send+0x24>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4000f9d4 <llc_ll_feature_rsp_pdu_send>:
4000f9d4:	1101                	addi	sp,sp,-32
4000f9d6:	ca26                	sw	s1,20(sp)
4000f9d8:	47a5                	li	a5,9
4000f9da:	3fce04b7          	lui	s1,0x3fce0
4000f9de:	00f10223          	sb	a5,4(sp)
4000f9e2:	f8c4a783          	lw	a5,-116(s1) # 3fcdff8c <r_ip_funcs_p>
4000f9e6:	ce06                	sw	ra,28(sp)
4000f9e8:	cc22                	sw	s0,24(sp)
4000f9ea:	4e47a783          	lw	a5,1252(a5)
4000f9ee:	842a                	mv	s0,a0
4000f9f0:	9782                	jalr	a5
4000f9f2:	85aa                	mv	a1,a0
4000f9f4:	4621                	li	a2,8
4000f9f6:	00510513          	addi	a0,sp,5
4000f9fa:	5c1480ef          	jal	400587ba <memcpy>
4000f9fe:	3fce0737          	lui	a4,0x3fce0
4000fa02:	00241793          	slli	a5,s0,0x2
4000fa06:	cec70713          	addi	a4,a4,-788 # 3fcdfcec <llc_env>
4000fa0a:	97ba                	add	a5,a5,a4
4000fa0c:	439c                	lw	a5,0(a5)
4000fa0e:	00514703          	lbu	a4,5(sp)
4000fa12:	004c                	addi	a1,sp,4
4000fa14:	0307c783          	lbu	a5,48(a5)
4000fa18:	8522                	mv	a0,s0
4000fa1a:	4601                	li	a2,0
4000fa1c:	8ff9                	and	a5,a5,a4
4000fa1e:	00f102a3          	sb	a5,5(sp)
4000fa22:	00814783          	lbu	a5,8(sp)
4000fa26:	9bdd                	andi	a5,a5,-9
4000fa28:	00f10423          	sb	a5,8(sp)
4000fa2c:	f8c4a783          	lw	a5,-116(s1)
4000fa30:	5b47a783          	lw	a5,1460(a5)
4000fa34:	9782                	jalr	a5
4000fa36:	40f2                	lw	ra,28(sp)
4000fa38:	4462                	lw	s0,24(sp)
4000fa3a:	44d2                	lw	s1,20(sp)
4000fa3c:	6105                	addi	sp,sp,32
4000fa3e:	8082                	ret

Disassembly of section .text:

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

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv

Contents of section .rodata.interface:
 3ff1ef1c fff90108 00000000                    ........        

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403ae93c <r_llm_le_features_get_hack>:
403ae93c:	3fce07b7          	lui	a5,0x3fce0
403ae940:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
403ae944:	1141                	addi	sp,sp,-16
403ae946:	c606                	sw	ra,12(sp)
403ae948:	0f07a783          	lw	a5,240(a5)
403ae94c:	9782                	jalr	a5
403ae94e:	01854783          	lbu	a5,24(a0)
403ae952:	eb81                	bnez	a5,403ae962 <r_llm_le_features_get_hack+0x26>
403ae954:	3fcc4537          	lui	a0,0x3fcc4
403ae958:	3c850513          	addi	a0,a0,968 # 3fcc43c8 <llm_local_le_feats_42>
403ae95c:	40b2                	lw	ra,12(sp)
403ae95e:	0141                	addi	sp,sp,16
403ae960:	8082                	ret
403ae962:	3ff1f537          	lui	a0,0x3ff1f
403ae966:	f1c50513          	addi	a0,a0,-228 # 3ff1ef1c <llm_local_le_feats>
403ae96a:	bfcd                	j	403ae95c <r_llm_le_features_get_hack+0x20>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385a02 <r_lld_con_rx_hack>:
40385a02:	3fce07b7          	lui	a5,0x3fce0
40385a06:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385a0a:	711d                	addi	sp,sp,-96
40385a0c:	cca2                	sw	s0,88(sp)
40385a0e:	2c47a783          	lw	a5,708(a5)
40385a12:	c4d2                	sw	s4,72(sp)
40385a14:	c2d6                	sw	s5,68(sp)
40385a16:	de5e                	sw	s7,60(sp)
40385a18:	da66                	sw	s9,52(sp)
40385a1a:	d66e                	sw	s11,44(sp)
40385a1c:	ce86                	sw	ra,92(sp)
40385a1e:	caa6                	sw	s1,84(sp)
40385a20:	c8ca                	sw	s2,80(sp)
40385a22:	c6ce                	sw	s3,76(sp)
40385a24:	c0da                	sw	s6,64(sp)
40385a26:	dc62                	sw	s8,56(sp)
40385a28:	d86a                	sw	s10,48(sp)
40385a2a:	8aaa                	mv	s5,a0
40385a2c:	9782                	jalr	a5
40385a2e:	3fce07b7          	lui	a5,0x3fce0
40385a32:	002a9693          	slli	a3,s5,0x2
40385a36:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385a3a:	97b6                	add	a5,a5,a3
40385a3c:	0007ac83          	lw	s9,0(a5)
40385a40:	3fcc7437          	lui	s0,0x3fcc7
40385a44:	c2440413          	addi	s0,s0,-988 # 3fcc6c24 <lld_con_fake_rx>
40385a48:	084cd703          	lhu	a4,132(s9)
40385a4c:	c02a                	sw	a0,0(sp)
40385a4e:	cc2a                	sw	a0,24(sp)
40385a50:	9b6d                	andi	a4,a4,-5
40385a52:	08ec9223          	sh	a4,132(s9)
40385a56:	05a00713          	li	a4,90
40385a5a:	02ea8733          	mul	a4,s5,a4
40385a5e:	ce2e                	sw	a1,28(sp)
40385a60:	3fce0bb7          	lui	s7,0x3fce0
40385a64:	3fce0db7          	lui	s11,0x3fce0
40385a68:	3fce0a37          	lui	s4,0x3fce0
40385a6c:	9436                	add	s0,s0,a3
40385a6e:	05070793          	addi	a5,a4,80
40385a72:	3fce0737          	lui	a4,0x3fce0
40385a76:	c23e                	sw	a5,4(sp)
40385a78:	96c70793          	addi	a5,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40385a7c:	c43e                	sw	a5,8(sp)
40385a7e:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
40385a82:	8556                	mv	a0,s5
40385a84:	2a472703          	lw	a4,676(a4)
40385a88:	9702                	jalr	a4
40385a8a:	8b2a                	mv	s6,a0
40385a8c:	e105                	bnez	a0,40385aac <r_lld_con_rx_hack+0xaa>
40385a8e:	40f6                	lw	ra,92(sp)
40385a90:	4466                	lw	s0,88(sp)
40385a92:	44d6                	lw	s1,84(sp)
40385a94:	4946                	lw	s2,80(sp)
40385a96:	49b6                	lw	s3,76(sp)
40385a98:	4a26                	lw	s4,72(sp)
40385a9a:	4a96                	lw	s5,68(sp)
40385a9c:	4b06                	lw	s6,64(sp)
40385a9e:	5bf2                	lw	s7,60(sp)
40385aa0:	5c62                	lw	s8,56(sp)
40385aa2:	5cd2                	lw	s9,52(sp)
40385aa4:	5d42                	lw	s10,48(sp)
40385aa6:	5db2                	lw	s11,44(sp)
40385aa8:	6125                	addi	sp,sp,96
40385aaa:	8082                	ret
40385aac:	f9cda703          	lw	a4,-100(s11) # 3fcdff9c <p_lld_env>
40385ab0:	6505                	lui	a0,0x1
40385ab2:	0d874903          	lbu	s2,216(a4)
40385ab6:	f80a2703          	lw	a4,-128(s4) # 3fcdff80 <r_plf_funcs_p>
40385aba:	0bc72703          	lw	a4,188(a4)
40385abe:	9702                	jalr	a4
40385ac0:	4751                	li	a4,20
40385ac2:	02e90933          	mul	s2,s2,a4
40385ac6:	f80a2683          	lw	a3,-128(s4)
40385aca:	0bc6a683          	lw	a3,188(a3)
40385ace:	00290713          	addi	a4,s2,2
40385ad2:	972a                	add	a4,a4,a0
40385ad4:	00075703          	lhu	a4,0(a4)
40385ad8:	6505                	lui	a0,0x1
40385ada:	01071d13          	slli	s10,a4,0x10
40385ade:	9682                	jalr	a3
40385ae0:	00490693          	addi	a3,s2,4
40385ae4:	96aa                	add	a3,a3,a0
40385ae6:	0006d483          	lhu	s1,0(a3)
40385aea:	f80a2683          	lw	a3,-128(s4)
40385aee:	6505                	lui	a0,0x1
40385af0:	010d5d13          	srli	s10,s10,0x10
40385af4:	0bc6a683          	lw	a3,188(a3)
40385af8:	04c2                	slli	s1,s1,0x10
40385afa:	80c1                	srli	s1,s1,0x10
40385afc:	9682                	jalr	a3
40385afe:	00690693          	addi	a3,s2,6
40385b02:	96aa                	add	a3,a3,a0
40385b04:	0006dc03          	lhu	s8,0(a3)
40385b08:	001d7793          	andi	a5,s10,1
40385b0c:	4605                	li	a2,1
40385b0e:	00ec5c13          	srli	s8,s8,0xe
40385b12:	ffec0693          	addi	a3,s8,-2
40385b16:	0ff6f693          	zext.b	a3,a3
40385b1a:	c63e                	sw	a5,12(sp)
40385b1c:	18d66b63          	bltu	a2,a3,40385cb2 <r_lld_con_rx_hack+0x2b0>
40385b20:	02fd7693          	andi	a3,s10,47
40385b24:	0084d613          	srli	a2,s1,0x8
40385b28:	8ed1                	or	a3,a3,a2
40385b2a:	10069063          	bnez	a3,40385c2a <r_lld_con_rx_hack+0x228>
40385b2e:	f80a2683          	lw	a3,-128(s4)
40385b32:	6505                	lui	a0,0x1
40385b34:	0bc6a683          	lw	a3,188(a3)
40385b38:	9682                	jalr	a3
40385b3a:	00a90693          	addi	a3,s2,10
40385b3e:	96aa                	add	a3,a3,a0
40385b40:	0006d683          	lhu	a3,0(a3)
40385b44:	767d                	lui	a2,0xfffff
40385b46:	01069993          	slli	s3,a3,0x10
40385b4a:	8ef1                	and	a3,a3,a2
40385b4c:	0109d993          	srli	s3,s3,0x10
40385b50:	ce81                	beqz	a3,40385b68 <r_lld_con_rx_hack+0x166>
40385b52:	f80a2683          	lw	a3,-128(s4)
40385b56:	3fcc15b7          	lui	a1,0x3fcc1
40385b5a:	3e800613          	li	a2,1000
40385b5e:	4694                	lw	a3,8(a3)
40385b60:	6f058593          	addi	a1,a1,1776 # 3fcc16f0 <__c.2+0x6310>
40385b64:	4501                	li	a0,0
40385b66:	9682                	jalr	a3
40385b68:	f80a2683          	lw	a3,-128(s4)
40385b6c:	6505                	lui	a0,0x1
40385b6e:	09c2                	slli	s3,s3,0x10
40385b70:	0bc6a683          	lw	a3,188(a3)
40385b74:	9682                	jalr	a3
40385b76:	00890693          	addi	a3,s2,8
40385b7a:	96aa                	add	a3,a3,a0
40385b7c:	0006d683          	lhu	a3,0(a3)
40385b80:	6505                	lui	a0,0x1
40385b82:	00d9e9b3          	or	s3,s3,a3
40385b86:	f80a2683          	lw	a3,-128(s4)
40385b8a:	0bc6a683          	lw	a3,188(a3)
40385b8e:	9682                	jalr	a3
40385b90:	00c90693          	addi	a3,s2,12
40385b94:	96aa                	add	a3,a3,a0
40385b96:	0006d683          	lhu	a3,0(a3)
40385b9a:	4782                	lw	a5,0(sp)
40385b9c:	27000593          	li	a1,624
40385ba0:	3ff6f693          	andi	a3,a3,1023
40385ba4:	10000637          	lui	a2,0x10000
40385ba8:	8d95                	sub	a1,a1,a3
40385baa:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
40385bac:	413786b3          	sub	a3,a5,s3
40385bb0:	8ef1                	and	a3,a3,a2
40385bb2:	08000537          	lui	a0,0x8000
40385bb6:	04d57463          	bgeu	a0,a3,40385bfe <r_lld_con_rx_hack+0x1fc>
40385bba:	40f989b3          	sub	s3,s3,a5
40385bbe:	00c9f6b3          	and	a3,s3,a2
40385bc2:	d8f00993          	li	s3,-625
40385bc6:	033689b3          	mul	s3,a3,s3
40385bca:	47a2                	lw	a5,8(sp)
40385bcc:	4672                	lw	a2,28(sp)
40385bce:	03e7d683          	lhu	a3,62(a5)
40385bd2:	8e0d                	sub	a2,a2,a1
40385bd4:	964e                	add	a2,a2,s3
40385bd6:	0686                	slli	a3,a3,0x1
40385bd8:	4589                	li	a1,2
40385bda:	9636                	add	a2,a2,a3
40385bdc:	084cd683          	lhu	a3,132(s9)
40385be0:	02bc1463          	bne	s8,a1,40385c08 <r_lld_con_rx_hack+0x206>
40385be4:	2ff00593          	li	a1,767
40385be8:	02c5c363          	blt	a1,a2,40385c0e <r_lld_con_rx_hack+0x20c>
40385bec:	7661                	lui	a2,0xffff8
40385bee:	8ed1                	or	a3,a3,a2
40385bf0:	08dc9223          	sh	a3,132(s9)
40385bf4:	01a40123          	sb	s10,2(s0)
40385bf8:	00941023          	sh	s1,0(s0)
40385bfc:	a03d                	j	40385c2a <r_lld_con_rx_hack+0x228>
40385bfe:	27100613          	li	a2,625
40385c02:	02c689b3          	mul	s3,a3,a2
40385c06:	b7d1                	j	40385bca <r_lld_con_rx_hack+0x1c8>
40385c08:	0fb00593          	li	a1,251
40385c0c:	bff1                	j	40385be8 <r_lld_con_rx_hack+0x1e6>
40385c0e:	00244603          	lbu	a2,2(s0)
40385c12:	02e67613          	andi	a2,a2,46
40385c16:	ea11                	bnez	a2,40385c2a <r_lld_con_rx_hack+0x228>
40385c18:	00045603          	lhu	a2,0(s0)
40385c1c:	009645b3          	xor	a1,a2,s1
40385c20:	0ff5f593          	zext.b	a1,a1
40385c24:	e199                	bnez	a1,40385c2a <r_lld_con_rx_hack+0x228>
40385c26:	8221                	srli	a2,a2,0x8
40385c28:	f271                	bnez	a2,40385bec <r_lld_con_rx_hack+0x1ea>
40385c2a:	084cd683          	lhu	a3,132(s9)
40385c2e:	01069613          	slli	a2,a3,0x10
40385c32:	8641                	srai	a2,a2,0x10
40385c34:	00064863          	bltz	a2,40385c44 <r_lld_con_rx_hack+0x242>
40385c38:	767d                	lui	a2,0xfffff
40385c3a:	7ff60613          	addi	a2,a2,2047 # fffff7ff <SYSTEM+0x9ff3f7ff>
40385c3e:	8ef1                	and	a3,a3,a2
40385c40:	08dc9223          	sh	a3,132(s9)
40385c44:	001d7793          	andi	a5,s10,1
40385c48:	cf99                	beqz	a5,40385c66 <r_lld_con_rx_hack+0x264>
40385c4a:	4b01                	li	s6,0
40385c4c:	f8cba703          	lw	a4,-116(s7)
40385c50:	85da                	mv	a1,s6
40385c52:	8566                	mv	a0,s9
40385c54:	39072703          	lw	a4,912(a4)
40385c58:	9702                	jalr	a4
40385c5a:	f8cba703          	lw	a4,-116(s7)
40385c5e:	2a872703          	lw	a4,680(a4)
40385c62:	9702                	jalr	a4
40385c64:	bd29                	j	40385a7e <r_lld_con_rx_hack+0x7c>
40385c66:	084c9683          	lh	a3,132(s9)
40385c6a:	0006c663          	bltz	a3,40385c76 <r_lld_con_rx_hack+0x274>
40385c6e:	01a40123          	sb	s10,2(s0)
40385c72:	00941023          	sh	s1,0(s0)
40385c76:	f8cba683          	lw	a3,-116(s7)
40385c7a:	85e6                	mv	a1,s9
40385c7c:	8556                	mv	a0,s5
40385c7e:	39c6a683          	lw	a3,924(a3)
40385c82:	9682                	jalr	a3
40385c84:	008d7693          	andi	a3,s10,8
40385c88:	f2e9                	bnez	a3,40385c4a <r_lld_con_rx_hack+0x248>
40385c8a:	050ca683          	lw	a3,80(s9)
40385c8e:	04dcac23          	sw	a3,88(s9)
40385c92:	066d7693          	andi	a3,s10,102
40385c96:	fadd                	bnez	a3,40385c4c <r_lld_con_rx_hack+0x24a>
40385c98:	010d7713          	andi	a4,s10,16
40385c9c:	084cd683          	lhu	a3,132(s9)
40385ca0:	cf09                	beqz	a4,40385cba <r_lld_con_rx_hack+0x2b8>
40385ca2:	0806e693          	ori	a3,a3,128
40385ca6:	4709                	li	a4,2
40385ca8:	08dc9223          	sh	a3,132(s9)
40385cac:	08ec87a3          	sb	a4,143(s9)
40385cb0:	bf71                	j	40385c4c <r_lld_con_rx_hack+0x24a>
40385cb2:	001d7793          	andi	a5,s10,1
40385cb6:	fbd1                	bnez	a5,40385c4a <r_lld_con_rx_hack+0x248>
40385cb8:	bf7d                	j	40385c76 <r_lld_con_rx_hack+0x274>
40385cba:	6711                	lui	a4,0x4
40385cbc:	8ed9                	or	a3,a3,a4
40385cbe:	f80a2703          	lw	a4,-128(s4)
40385cc2:	08dc9223          	sh	a3,132(s9)
40385cc6:	40000513          	li	a0,1024
40385cca:	0bc72703          	lw	a4,188(a4) # 40bc <CSR_UINTSTATUS+0x340b>
40385cce:	9702                	jalr	a4
40385cd0:	4792                	lw	a5,4(sp)
40385cd2:	0084d693          	srli	a3,s1,0x8
40385cd6:	953e                	add	a0,a0,a5
40385cd8:	00055703          	lhu	a4,0(a0) # 8000000 <CSR_UINTSTATUS+0x7fff34f>
40385cdc:	08ec9c23          	sh	a4,152(s9)
40385ce0:	d6b5                	beqz	a3,40385c4c <r_lld_con_rx_hack+0x24a>
40385ce2:	0034f613          	andi	a2,s1,3
40385ce6:	d23d                	beqz	a2,40385c4c <r_lld_con_rx_hack+0x24a>
40385ce8:	4711                	li	a4,4
40385cea:	00d77a63          	bgeu	a4,a3,40385cfe <r_lld_con_rx_hack+0x2fc>
40385cee:	084cd703          	lhu	a4,132(s9)
40385cf2:	02077713          	andi	a4,a4,32
40385cf6:	c701                	beqz	a4,40385cfe <r_lld_con_rx_hack+0x2fc>
40385cf8:	16f1                	addi	a3,a3,-4
40385cfa:	06c2                	slli	a3,a3,0x10
40385cfc:	82c1                	srli	a3,a3,0x10
40385cfe:	f8cba703          	lw	a4,-116(s7)
40385d02:	85e6                	mv	a1,s9
40385d04:	8556                	mv	a0,s5
40385d06:	39472703          	lw	a4,916(a4)
40385d0a:	9702                	jalr	a4
40385d0c:	f121                	bnez	a0,40385c4c <r_lld_con_rx_hack+0x24a>
40385d0e:	f80a2703          	lw	a4,-128(s4)
40385d12:	6505                	lui	a0,0x1
40385d14:	0949                	addi	s2,s2,18
40385d16:	0bc72703          	lw	a4,188(a4)
40385d1a:	9702                	jalr	a4
40385d1c:	992a                	add	s2,s2,a0
40385d1e:	00091023          	sh	zero,0(s2)
40385d22:	b72d                	j	40385c4c <r_lld_con_rx_hack+0x24a>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40381292 <__wrap_r_lld_llcp_rx_ind_handler_hack>:
40381292:	7179                	addi	sp,sp,-48
40381294:	ca56                	sw	s5,20(sp)
40381296:	3fcc7ab7          	lui	s5,0x3fcc7
4038129a:	d422                	sw	s0,40(sp)
4038129c:	d04a                	sw	s2,32(sp)
4038129e:	842e                	mv	s0,a1
403812a0:	892a                	mv	s2,a0
403812a2:	9d4a8793          	addi	a5,s5,-1580 # 3fcc69d4 <written>
403812a6:	d606                	sw	ra,44(sp)
403812a8:	d226                	sw	s1,36(sp)
403812aa:	ce4e                	sw	s3,28(sp)
403812ac:	cc52                	sw	s4,24(sp)
403812ae:	0007a983          	lw	s3,0(a5)
403812b2:	3fcc77b7          	lui	a5,0x3fcc7
403812b6:	9d078793          	addi	a5,a5,-1584 # 3fcc69d0 <read_pos>
403812ba:	439c                	lw	a5,0(a5)
403812bc:	0230000f          	fence	r,rw
403812c0:	477d                	li	a4,31
403812c2:	40f987b3          	sub	a5,s3,a5
403812c6:	3fcc7a37          	lui	s4,0x3fcc7
403812ca:	0cf77963          	bgeu	a4,a5,4038139c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x10a>
403812ce:	3fcc7737          	lui	a4,0x3fcc7
403812d2:	9cc72783          	lw	a5,-1588(a4) # 3fcc69cc <lost>
403812d6:	0785                	addi	a5,a5,1
403812d8:	9cf72623          	sw	a5,-1588(a4)
403812dc:	9eca2783          	lw	a5,-1556(s4) # 3fcc69ec <active>
403812e0:	df590713          	addi	a4,s2,-523
403812e4:	16071c63          	bnez	a4,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403812e8:	16078a63          	beqz	a5,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403812ec:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
403812f0:	00865713          	srli	a4,a2,0x8
403812f4:	16f71463          	bne	a4,a5,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403812f8:	16040263          	beqz	s0,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403812fc:	00244483          	lbu	s1,2(s0)
40381300:	14048e63          	beqz	s1,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
40381304:	440c                	lw	a1,8(s0)
40381306:	0005c783          	lbu	a5,0(a1)
4038130a:	fe078713          	addi	a4,a5,-32
4038130e:	e701                	bnez	a4,40381316 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x84>
40381310:	ff748713          	addi	a4,s1,-9
40381314:	c715                	beqz	a4,40381340 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
40381316:	fde78713          	addi	a4,a5,-34
4038131a:	e701                	bnez	a4,40381322 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x90>
4038131c:	ffc48713          	addi	a4,s1,-4
40381320:	c305                	beqz	a4,40381340 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
40381322:	ff978513          	addi	a0,a5,-7
40381326:	ffe48713          	addi	a4,s1,-2
4038132a:	10051e63          	bnez	a0,40381446 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1b4>
4038132e:	10071c63          	bnez	a4,40381446 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1b4>
40381332:	0015c783          	lbu	a5,1(a1)
40381336:	1785                	addi	a5,a5,-31
40381338:	0fd7f793          	andi	a5,a5,253
4038133c:	12079063          	bnez	a5,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
40381340:	3fcc6537          	lui	a0,0x3fcc6
40381344:	8626                	mv	a2,s1
40381346:	38050513          	addi	a0,a0,896 # 3fcc6380 <reply+0x8>
4038134a:	c42e                	sw	a1,8(sp)
4038134c:	0d5110ef          	jal	40392c20 <memcpy>
40381350:	00044703          	lbu	a4,0(s0)
40381354:	00144783          	lbu	a5,1(s0)
40381358:	07a2                	slli	a5,a5,0x8
4038135a:	97ba                	add	a5,a5,a4
4038135c:	3fcc6737          	lui	a4,0x3fcc6
40381360:	37870713          	addi	a4,a4,888 # 3fcc6378 <reply>
40381364:	c35c                	sw	a5,4(a4)
40381366:	0330000f          	fence	rw,rw
4038136a:	3fce07b7          	lui	a5,0x3fce0
4038136e:	c304                	sw	s1,0(a4)
40381370:	f8c7a703          	lw	a4,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40381374:	00444503          	lbu	a0,4(s0)
40381378:	00544783          	lbu	a5,5(s0)
4038137c:	45a2                	lw	a1,8(sp)
4038137e:	10472703          	lw	a4,260(a4)
40381382:	07a2                	slli	a5,a5,0x8
40381384:	953e                	add	a0,a0,a5
40381386:	9702                	jalr	a4
40381388:	50b2                	lw	ra,44(sp)
4038138a:	5422                	lw	s0,40(sp)
4038138c:	5492                	lw	s1,36(sp)
4038138e:	5902                	lw	s2,32(sp)
40381390:	49f2                	lw	s3,28(sp)
40381392:	4a62                	lw	s4,24(sp)
40381394:	4ad2                	lw	s5,20(sp)
40381396:	4501                	li	a0,0
40381398:	6145                	addi	sp,sp,48
4038139a:	8082                	ret
4038139c:	c636                	sw	a3,12(sp)
4038139e:	c432                	sw	a2,8(sp)
403813a0:	f7ffe0ef          	jal	4038031e <esp_timer_get_time>
403813a4:	4622                	lw	a2,8(sp)
403813a6:	46b2                	lw	a3,12(sp)
403813a8:	01f9f493          	andi	s1,s3,31
403813ac:	3fcc67b7          	lui	a5,0x3fcc6
403813b0:	f7878793          	addi	a5,a5,-136 # 3fcc5f78 <records>
403813b4:	00549713          	slli	a4,s1,0x5
403813b8:	00e785b3          	add	a1,a5,a4
403813bc:	c188                	sw	a0,0(a1)
403813be:	01259223          	sh	s2,4(a1)
403813c2:	00c59323          	sh	a2,6(a1)
403813c6:	00d59423          	sh	a3,8(a1)
403813ca:	4581                	li	a1,0
403813cc:	c419                	beqz	s0,403813da <__wrap_r_lld_llcp_rx_ind_handler_hack+0x148>
403813ce:	00044503          	lbu	a0,0(s0)
403813d2:	00144583          	lbu	a1,1(s0)
403813d6:	05a2                	slli	a1,a1,0x8
403813d8:	95aa                	add	a1,a1,a0
403813da:	00e78533          	add	a0,a5,a4
403813de:	00b51523          	sh	a1,10(a0)
403813e2:	8501a583          	lw	a1,-1968(gp) # 3fcbaa50 <owner>
403813e6:	00b50723          	sb	a1,14(a0)
403813ea:	9eca2583          	lw	a1,-1556(s4)
403813ee:	00b506a3          	sb	a1,13(a0)
403813f2:	cc15                	beqz	s0,4038142e <__wrap_r_lld_llcp_rx_ind_handler_hack+0x19c>
403813f4:	00244583          	lbu	a1,2(s0)
403813f8:	4501                	li	a0,0
403813fa:	c981                	beqz	a1,4038140a <__wrap_r_lld_llcp_rx_ind_handler_hack+0x178>
403813fc:	4408                	lw	a0,8(s0)
403813fe:	00a03833          	snez	a6,a0
40381402:	41000833          	neg	a6,a6
40381406:	0105f5b3          	and	a1,a1,a6
4038140a:	97ba                	add	a5,a5,a4
4038140c:	00b78623          	sb	a1,12(a5)
40381410:	4701                	li	a4,0
40381412:	ff070813          	addi	a6,a4,-16
40381416:	00080463          	beqz	a6,4038141e <__wrap_r_lld_llcp_rx_ind_handler_hack+0x18c>
4038141a:	00b76d63          	bltu	a4,a1,40381434 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1a2>
4038141e:	0985                	addi	s3,s3,1
40381420:	9d4a8793          	addi	a5,s5,-1580
40381424:	0310000f          	fence	rw,w
40381428:	0137a023          	sw	s3,0(a5)
4038142c:	bd45                	j	403812dc <__wrap_r_lld_llcp_rx_ind_handler_hack+0x4a>
4038142e:	4501                	li	a0,0
40381430:	4581                	li	a1,0
40381432:	bfe1                	j	4038140a <__wrap_r_lld_llcp_rx_ind_handler_hack+0x178>
40381434:	00e50833          	add	a6,a0,a4
40381438:	00084803          	lbu	a6,0(a6)
4038143c:	0785                	addi	a5,a5,1
4038143e:	0705                	addi	a4,a4,1
40381440:	01078723          	sb	a6,14(a5)
40381444:	b7f9                	j	40381412 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x180>
40381446:	fef78513          	addi	a0,a5,-17
4038144a:	e509                	bnez	a0,40381454 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1c2>
4038144c:	ffd48513          	addi	a0,s1,-3
40381450:	ee0501e3          	beqz	a0,40381332 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xa0>
40381454:	17cd                	addi	a5,a5,-13
40381456:	e399                	bnez	a5,4038145c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
40381458:	ee0704e3          	beqz	a4,40381340 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
4038145c:	85a2                	mv	a1,s0
4038145e:	5422                	lw	s0,40(sp)
40381460:	50b2                	lw	ra,44(sp)
40381462:	5492                	lw	s1,36(sp)
40381464:	49f2                	lw	s3,28(sp)
40381466:	4a62                	lw	s4,24(sp)
40381468:	4ad2                	lw	s5,20(sp)
4038146a:	854a                	mv	a0,s2
4038146c:	5902                	lw	s2,32(sp)
4038146e:	6145                	addi	sp,sp,48
40381470:	3182a06f          	j	403ab788 <r_lld_llcp_rx_ind_handler_hack>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40397ee0 <radio_cis>:
40397ee0:	7159                	addi	sp,sp,-112
40397ee2:	cece                	sw	s3,92(sp)
40397ee4:	8501a703          	lw	a4,-1968(gp) # 3fcbaa50 <owner>
40397ee8:	d686                	sw	ra,108(sp)
40397eea:	d4a2                	sw	s0,104(sp)
40397eec:	d2a6                	sw	s1,100(sp)
40397eee:	d0ca                	sw	s2,96(sp)
40397ef0:	ccd2                	sw	s4,88(sp)
40397ef2:	cad6                	sw	s5,84(sp)
40397ef4:	c8da                	sw	s6,80(sp)
40397ef6:	c6de                	sw	s7,76(sp)
40397ef8:	c4e2                	sw	s8,72(sp)
40397efa:	c2e6                	sw	s9,68(sp)
40397efc:	c0ea                	sw	s10,64(sp)
40397efe:	4795                	li	a5,5
40397f00:	f7f00513          	li	a0,-129
40397f04:	34e7ee63          	bltu	a5,a4,40398260 <radio_cis+0x380>
40397f08:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
40397f0c:	05a00713          	li	a4,90
40397f10:	3fcc7b37          	lui	s6,0x3fcc7
40397f14:	02e787b3          	mul	a5,a5,a4
40397f18:	9f0b2703          	lw	a4,-1552(s6) # 3fcc69f0 <cs>
40397f1c:	4671                	li	a2,28
40397f1e:	4581                	li	a1,0
40397f20:	1048                	addi	a0,sp,36
40397f22:	3fcc6437          	lui	s0,0x3fcc6
40397f26:	37840413          	addi	s0,s0,888 # 3fcc6378 <reply>
40397f2a:	05078793          	addi	a5,a5,80
40397f2e:	97ba                	add	a5,a5,a4
40397f30:	0007d483          	lhu	s1,0(a5)
40397f34:	020007b7          	lui	a5,0x2000
40397f38:	07fd                	addi	a5,a5,31 # 200001f <CSR_UINTSTATUS+0x1fff36e>
40397f3a:	ce3e                	sw	a5,28(sp)
40397f3c:	4789                	li	a5,2
40397f3e:	d03e                	sw	a5,32(sp)
40397f40:	ffc68097          	auipc	ra,0xffc68
40397f44:	414080e7          	jalr	1044(ra) # 40000354 <memset>
40397f48:	6789                	lui	a5,0x2
40397f4a:	71078793          	addi	a5,a5,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40397f4e:	02f112a3          	sh	a5,37(sp)
40397f52:	02f11423          	sh	a5,40(sp)
40397f56:	478d                	li	a5,3
40397f58:	02f107a3          	sb	a5,47(sp)
40397f5c:	4e200793          	li	a5,1250
40397f60:	02f11823          	sh	a5,48(sp)
40397f64:	080107b7          	lui	a5,0x8010
40397f68:	10178793          	addi	a5,a5,257 # 8010101 <CSR_UINTSTATUS+0x800f450>
40397f6c:	02f129a3          	sw	a5,51(sp)
40397f70:	6785                	lui	a5,0x1
40397f72:	dac78793          	addi	a5,a5,-596 # dac <CSR_UINTSTATUS+0xfb>
40397f76:	02f11c23          	sh	a5,56(sp)
40397f7a:	04c2                	slli	s1,s1,0x10
40397f7c:	6785                	lui	a5,0x1
40397f7e:	80c1                	srli	s1,s1,0x10
40397f80:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
40397f84:	02800713          	li	a4,40
40397f88:	02f11da3          	sh	a5,59(sp)
40397f8c:	00c48793          	addi	a5,s1,12
40397f90:	02f11f23          	sh	a5,62(sp)
40397f94:	00042023          	sw	zero,0(s0)
40397f98:	02e100a3          	sb	a4,33(sp)
40397f9c:	02e105a3          	sb	a4,43(sp)
40397fa0:	3fcc77b7          	lui	a5,0x3fcc7
40397fa4:	4705                	li	a4,1
40397fa6:	9ee7a623          	sw	a4,-1556(a5) # 3fcc69ec <active>
40397faa:	03e14603          	lbu	a2,62(sp)
40397fae:	03f14783          	lbu	a5,63(sp)
40397fb2:	3fcbf537          	lui	a0,0x3fcbf
40397fb6:	85a6                	mv	a1,s1
40397fb8:	07a2                	slli	a5,a5,0x8
40397fba:	963e                	add	a2,a2,a5
40397fbc:	ba050513          	addi	a0,a0,-1120 # 3fcbeba0 <__c.2+0x37c0>
40397fc0:	00a210ef          	jal	403b8fca <printf>
40397fc4:	02400593          	li	a1,36
40397fc8:	0868                	addi	a0,sp,28
40397fca:	addff0ef          	jal	40397aa6 <transmit>
40397fce:	28051963          	bnez	a0,40398260 <radio_cis+0x380>
40397fd2:	b4ce80ef          	jal	4038031e <esp_timer_get_time>
40397fd6:	3fce0937          	lui	s2,0x3fce0
40397fda:	84aa                	mv	s1,a0
40397fdc:	8a2e                	mv	s4,a1
40397fde:	c9c90913          	addi	s2,s2,-868 # 3fcdfc9c <lld_con_env>
40397fe2:	401c                	lw	a5,0(s0)
40397fe4:	20078f63          	beqz	a5,40398202 <radio_cis+0x322>
40397fe8:	c29ff0ef          	jal	40397c10 <radio_drain>
40397fec:	b32e80ef          	jal	4038031e <esp_timer_get_time>
40397ff0:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
40397ff4:	05a00a93          	li	s5,90
40397ff8:	9f0b2703          	lw	a4,-1552(s6)
40397ffc:	035787b3          	mul	a5,a5,s5
40398000:	3fcc76b7          	lui	a3,0x3fcc7
40398004:	9d46a683          	lw	a3,-1580(a3) # 3fcc69d4 <written>
40398008:	409505b3          	sub	a1,a0,s1
4039800c:	3fcbf537          	lui	a0,0x3fcbf
40398010:	bbc50513          	addi	a0,a0,-1092 # 3fcbebbc <__c.2+0x37dc>
40398014:	05078793          	addi	a5,a5,80
40398018:	97ba                	add	a5,a5,a4
4039801a:	3fcc7737          	lui	a4,0x3fcc7
4039801e:	0007d603          	lhu	a2,0(a5)
40398022:	9cc72703          	lw	a4,-1588(a4) # 3fcc69cc <lost>
40398026:	401c                	lw	a5,0(s0)
40398028:	7a3200ef          	jal	403b8fca <printf>
4039802c:	401c                	lw	a5,0(s0)
4039802e:	20078963          	beqz	a5,40398240 <radio_cis+0x360>
40398032:	0330000f          	fence	rw,rw
40398036:	4010                	lw	a2,0(s0)
40398038:	3fcc65b7          	lui	a1,0x3fcc6
4039803c:	3fcbf537          	lui	a0,0x3fcbf
40398040:	bf850513          	addi	a0,a0,-1032 # 3fcbebf8 <__c.2+0x3818>
40398044:	38058593          	addi	a1,a1,896 # 3fcc6380 <reply+0x8>
40398048:	fcaff0ef          	jal	40397812 <printp>
4039804c:	00844703          	lbu	a4,8(s0)
40398050:	02000793          	li	a5,32
40398054:	f7d00513          	li	a0,-131
40398058:	20f71463          	bne	a4,a5,40398260 <radio_cis+0x380>
4039805c:	4018                	lw	a4,0(s0)
4039805e:	47a5                	li	a5,9
40398060:	20f71063          	bne	a4,a5,40398260 <radio_cis+0x380>
40398064:	00944703          	lbu	a4,9(s0)
40398068:	00a44903          	lbu	s2,10(s0)
4039806c:	00b44783          	lbu	a5,11(s0)
40398070:	3fcbf537          	lui	a0,0x3fcbf
40398074:	0922                	slli	s2,s2,0x8
40398076:	07c2                	slli	a5,a5,0x10
40398078:	993e                	add	s2,s2,a5
4039807a:	993a                	add	s2,s2,a4
4039807c:	00c44703          	lbu	a4,12(s0)
40398080:	00d44a03          	lbu	s4,13(s0)
40398084:	00e44783          	lbu	a5,14(s0)
40398088:	85ca                	mv	a1,s2
4039808a:	0a22                	slli	s4,s4,0x8
4039808c:	07c2                	slli	a5,a5,0x10
4039808e:	9a3e                	add	s4,s4,a5
40398090:	00f44783          	lbu	a5,15(s0)
40398094:	01044483          	lbu	s1,16(s0)
40398098:	9a3a                	add	s4,s4,a4
4039809a:	4058                	lw	a4,4(s0)
4039809c:	04a2                	slli	s1,s1,0x8
4039809e:	94be                	add	s1,s1,a5
403980a0:	86a6                	mv	a3,s1
403980a2:	8652                	mv	a2,s4
403980a4:	bfc50513          	addi	a0,a0,-1028 # 3fcbebfc <__c.2+0x381c>
403980a8:	723200ef          	jal	403b8fca <printf>
403980ac:	6785                	lui	a5,0x1
403980ae:	dac78793          	addi	a5,a5,-596 # dac <CSR_UINTSTATUS+0xfb>
403980b2:	012a3733          	sltu	a4,s4,s2
403980b6:	00f937b3          	sltu	a5,s2,a5
403980ba:	8fd9                	or	a5,a5,a4
403980bc:	1c079063          	bnez	a5,4039827c <radio_cis+0x39c>
403980c0:	6785                	lui	a5,0x1
403980c2:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
403980c6:	1b47eb63          	bltu	a5,s4,4039827c <radio_cis+0x39c>
403980ca:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
403980ce:	9f0b2703          	lw	a4,-1552(s6)
403980d2:	66a1                	lui	a3,0x8
403980d4:	035787b3          	mul	a5,a5,s5
403980d8:	16f1                	addi	a3,a3,-4 # 7ffc <CSR_UINTSTATUS+0x734b>
403980da:	05078793          	addi	a5,a5,80
403980de:	97ba                	add	a5,a5,a4
403980e0:	0007d783          	lhu	a5,0(a5)
403980e4:	40f487b3          	sub	a5,s1,a5
403980e8:	07c2                	slli	a5,a5,0x10
403980ea:	83c1                	srli	a5,a5,0x10
403980ec:	17f5                	addi	a5,a5,-3
403980ee:	00f6fe63          	bgeu	a3,a5,4039810a <radio_cis+0x22a>
403980f2:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
403980f6:	035787b3          	mul	a5,a5,s5
403980fa:	05078793          	addi	a5,a5,80
403980fe:	97ba                	add	a5,a5,a4
40398100:	0007d483          	lhu	s1,0(a5)
40398104:	0499                	addi	s1,s1,6
40398106:	04c2                	slli	s1,s1,0x10
40398108:	80c1                	srli	s1,s1,0x10
4039810a:	02100793          	li	a5,33
4039810e:	c63e                	sw	a5,12(sp)
40398110:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
40398114:	05a00693          	li	a3,90
40398118:	c802                	sw	zero,16(sp)
4039811a:	02d787b3          	mul	a5,a5,a3
4039811e:	ca02                	sw	zero,20(sp)
40398120:	cc02                	sw	zero,24(sp)
40398122:	8e89cbb7          	lui	s7,0x8e89c
40398126:	80000c37          	lui	s8,0x80000
4039812a:	ed6b8b93          	addi	s7,s7,-298 # 8e89bed6 <SYSTEM+0x2e7dbed6>
4039812e:	1c7d                	addi	s8,s8,-1 # 7fffffff <SYSTEM+0x1ff3ffff>
40398130:	4d61                	li	s10,24
40398132:	4ce9                	li	s9,26
40398134:	00c78693          	addi	a3,a5,12
40398138:	07b9                	addi	a5,a5,14
4039813a:	96ba                	add	a3,a3,a4
4039813c:	973e                	add	a4,a4,a5
4039813e:	0006d683          	lhu	a3,0(a3)
40398142:	00075b03          	lhu	s6,0(a4)
40398146:	0b42                	slli	s6,s6,0x10
40398148:	00db6b33          	or	s6,s6,a3
4039814c:	b2fe90ef          	jal	40381c7a <esp_random>
40398150:	01754733          	xor	a4,a0,s7
40398154:	fff70793          	addi	a5,a4,-1
40398158:	8ff9                	and	a5,a5,a4
4039815a:	8a2a                	mv	s4,a0
4039815c:	dbe5                	beqz	a5,4039814c <radio_cis+0x26c>
4039815e:	00ab4733          	xor	a4,s6,a0
40398162:	fff70793          	addi	a5,a4,-1
40398166:	8ff9                	and	a5,a5,a4
40398168:	d3f5                	beqz	a5,4039814c <radio_cis+0x26c>
4039816a:	01051793          	slli	a5,a0,0x10
4039816e:	83c1                	srli	a5,a5,0x10
40398170:	01055713          	srli	a4,a0,0x10
40398174:	00e79a63          	bne	a5,a4,40398188 <radio_cis+0x2a8>
40398178:	00855793          	srli	a5,a0,0x8
4039817c:	0ff57713          	zext.b	a4,a0
40398180:	0ff7f793          	zext.b	a5,a5
40398184:	fcf704e3          	beq	a4,a5,4039814c <radio_cis+0x26c>
40398188:	001a5a93          	srli	s5,s4,0x1
4039818c:	014acab3          	xor	s5,s5,s4
40398190:	018afab3          	and	s5,s5,s8
40398194:	8556                	mv	a0,s5
40398196:	ffc68097          	auipc	ra,0xffc68
4039819a:	6f2080e7          	jalr	1778(ra) # 40000888 <__popcountsi2>
4039819e:	faad47e3          	blt	s10,a0,4039814c <radio_cis+0x26c>
403981a2:	01aad713          	srli	a4,s5,0x1a
403981a6:	fff70793          	addi	a5,a4,-1
403981aa:	8ff9                	and	a5,a5,a4
403981ac:	d3c5                	beqz	a5,4039814c <radio_cis+0x26c>
403981ae:	4781                	li	a5,0
403981b0:	00fad733          	srl	a4,s5,a5
403981b4:	03f77713          	andi	a4,a4,63
403981b8:	db51                	beqz	a4,4039814c <radio_cis+0x26c>
403981ba:	0785                	addi	a5,a5,1
403981bc:	ff979ae3          	bne	a5,s9,403981b0 <radio_cis+0x2d0>
403981c0:	01095793          	srli	a5,s2,0x10
403981c4:	00f109a3          	sb	a5,19(sp)
403981c8:	a60017b7          	lui	a5,0xa6001
403981cc:	ea678793          	addi	a5,a5,-346 # a6000ea6 <SYSTEM+0x45f40ea6>
403981d0:	ca3e                	sw	a5,20(sp)
403981d2:	45c1                	li	a1,16
403981d4:	47b9                	li	a5,14
403981d6:	0068                	addi	a0,sp,12
403981d8:	014126a3          	sw	s4,13(sp)
403981dc:	012118a3          	sh	s2,17(sp)
403981e0:	00f11c23          	sh	a5,24(sp)
403981e4:	00911d23          	sh	s1,26(sp)
403981e8:	00042023          	sw	zero,0(s0)
403981ec:	8bbff0ef          	jal	40397aa6 <transmit>
403981f0:	e925                	bnez	a0,40398260 <radio_cis+0x380>
403981f2:	8501a503          	lw	a0,-1968(gp) # 3fcbaa50 <owner>
403981f6:	00d10693          	addi	a3,sp,13
403981fa:	864a                	mv	a2,s2
403981fc:	85a6                	mv	a1,s1
403981fe:	20d9                	jal	403982c4 <iso_start>
40398200:	a085                	j	40398260 <radio_cis+0x380>
40398202:	91ce80ef          	jal	4038031e <esp_timer_get_time>
40398206:	40950733          	sub	a4,a0,s1
4039820a:	00e53533          	sltu	a0,a0,a4
4039820e:	414585b3          	sub	a1,a1,s4
40398212:	8d89                	sub	a1,a1,a0
40398214:	dcb04ae3          	bgtz	a1,40397fe8 <radio_cis+0x108>
40398218:	e599                	bnez	a1,40398226 <radio_cis+0x346>
4039821a:	005b97b7          	lui	a5,0x5b9
4039821e:	d7f78793          	addi	a5,a5,-641 # 5b8d7f <CSR_UINTSTATUS+0x5b80ce>
40398222:	dce7e3e3          	bltu	a5,a4,40397fe8 <radio_cis+0x108>
40398226:	8501a783          	lw	a5,-1968(gp) # 3fcbaa50 <owner>
4039822a:	078a                	slli	a5,a5,0x2
4039822c:	97ca                	add	a5,a5,s2
4039822e:	439c                	lw	a5,0(a5)
40398230:	da078ce3          	beqz	a5,40397fe8 <radio_cis+0x108>
40398234:	9ddff0ef          	jal	40397c10 <radio_drain>
40398238:	4505                	li	a0,1
4039823a:	f99f80ef          	jal	403911d2 <vTaskDelay>
4039823e:	b355                	j	40397fe2 <radio_cis+0x102>
40398240:	8501a703          	lw	a4,-1968(gp) # 3fcbaa50 <owner>
40398244:	3fce07b7          	lui	a5,0x3fce0
40398248:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4039824c:	070a                	slli	a4,a4,0x2
4039824e:	97ba                	add	a5,a5,a4
40398250:	4388                	lw	a0,0(a5)
40398252:	00153513          	seqz	a0,a0
40398256:	40a00533          	neg	a0,a0
4039825a:	9971                	andi	a0,a0,-4
4039825c:	f7e50513          	addi	a0,a0,-130
40398260:	50b6                	lw	ra,108(sp)
40398262:	5426                	lw	s0,104(sp)
40398264:	5496                	lw	s1,100(sp)
40398266:	5906                	lw	s2,96(sp)
40398268:	49f6                	lw	s3,92(sp)
4039826a:	4a66                	lw	s4,88(sp)
4039826c:	4ad6                	lw	s5,84(sp)
4039826e:	4b46                	lw	s6,80(sp)
40398270:	4bb6                	lw	s7,76(sp)
40398272:	4c26                	lw	s8,72(sp)
40398274:	4c96                	lw	s9,68(sp)
40398276:	4d06                	lw	s10,64(sp)
40398278:	6165                	addi	sp,sp,112
4039827a:	8082                	ret
4039827c:	f7c00513          	li	a0,-132
40398280:	b7c5                	j	40398260 <radio_cis+0x380>
