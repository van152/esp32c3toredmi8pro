
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40383a7e <r_lld_rxdesc_check_hack>:
40383a7e:	1141                	addi	sp,sp,-16
40383a80:	c422                	sw	s0,8(sp)
40383a82:	c226                	sw	s1,4(sp)
40383a84:	c606                	sw	ra,12(sp)
40383a86:	84aa                	mv	s1,a0
40383a88:	ffc7d097          	auipc	ra,0xffc7d
40383a8c:	7c4080e7          	jalr	1988(ra) # 4000124c <r_lld_rxdesc_check>
40383a90:	3fcc87b7          	lui	a5,0x3fcc8
40383a94:	f047c783          	lbu	a5,-252(a5) # 3fcc7f04 <lld_pkt_record_en>
40383a98:	842a                	mv	s0,a0
40383a9a:	cb91                	beqz	a5,40383aae <r_lld_rxdesc_check_hack+0x30>
40383a9c:	c909                	beqz	a0,40383aae <r_lld_rxdesc_check_hack+0x30>
40383a9e:	3fce07b7          	lui	a5,0x3fce0
40383aa2:	f9c7a783          	lw	a5,-100(a5) # 3fcdff9c <p_lld_env>
40383aa6:	8526                	mv	a0,s1
40383aa8:	0d87c583          	lbu	a1,216(a5)
40383aac:	3f35                	jal	403839e8 <lld_le_pkt_err_set>
40383aae:	40b2                	lw	ra,12(sp)
40383ab0:	8522                	mv	a0,s0
40383ab2:	4422                	lw	s0,8(sp)
40383ab4:	4492                	lw	s1,4(sp)
40383ab6:	0141                	addi	sp,sp,16
40383ab8:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

4038119e <__wrap_r_lld_rxdesc_check_hack>:
4038119e:	1141                	addi	sp,sp,-16
403811a0:	c422                	sw	s0,8(sp)
403811a2:	c606                	sw	ra,12(sp)
403811a4:	842a                	mv	s0,a0
403811a6:	0d9020ef          	jal	40383a7e <r_lld_rxdesc_check_hack>
403811aa:	c94d                	beqz	a0,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811ac:	3fcc87b7          	lui	a5,0x3fcc8
403811b0:	e147a783          	lw	a5,-492(a5) # 3fcc7e14 <active>
403811b4:	c7c5                	beqz	a5,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811b6:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
403811ba:	00643713          	sltiu	a4,s0,6
403811be:	cf59                	beqz	a4,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811c0:	08879e63          	bne	a5,s0,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811c4:	3fcc87b7          	lui	a5,0x3fcc8
403811c8:	df07a703          	lw	a4,-528(a5) # 3fcc7df0 <rx_desc>
403811cc:	cb41                	beqz	a4,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811ce:	3fce07b7          	lui	a5,0x3fce0
403811d2:	f9c7a683          	lw	a3,-100(a5) # 3fcdff9c <p_lld_env>
403811d6:	c2d9                	beqz	a3,4038125c <__wrap_r_lld_rxdesc_check_hack+0xbe>
403811d8:	f9c7a783          	lw	a5,-100(a5)
403811dc:	3fcc8837          	lui	a6,0x3fcc8
403811e0:	0d87c783          	lbu	a5,216(a5)
403811e4:	dec82683          	lw	a3,-532(a6) # 3fcc7dec <acl_seen>
403811e8:	0ff7f613          	zext.b	a2,a5
403811ec:	00a7b793          	sltiu	a5,a5,10
403811f0:	c3ad                	beqz	a5,40381252 <__wrap_r_lld_rxdesc_check_hack+0xb4>
403811f2:	0406b793          	sltiu	a5,a3,64
403811f6:	cfb1                	beqz	a5,40381252 <__wrap_r_lld_rxdesc_check_hack+0xb4>
403811f8:	47d1                	li	a5,20
403811fa:	02f607b3          	mul	a5,a2,a5
403811fe:	45b1                	li	a1,12
40381200:	973e                	add	a4,a4,a5
40381202:	05a00793          	li	a5,90
40381206:	02f40433          	mul	s0,s0,a5
4038120a:	3fcc87b7          	lui	a5,0x3fcc8
4038120e:	e187a603          	lw	a2,-488(a5) # 3fcc7e18 <cs>
40381212:	3fcc77b7          	lui	a5,0x3fcc7
40381216:	2d478793          	addi	a5,a5,724 # 3fcc72d4 <acl_rx>
4038121a:	02b685b3          	mul	a1,a3,a1
4038121e:	9622                	add	a2,a2,s0
40381220:	05065883          	lhu	a7,80(a2)
40381224:	97ae                	add	a5,a5,a1
40381226:	00275583          	lhu	a1,2(a4)
4038122a:	01179023          	sh	a7,0(a5)
4038122e:	00b79123          	sh	a1,2(a5)
40381232:	00475583          	lhu	a1,4(a4)
40381236:	00c75703          	lhu	a4,12(a4)
4038123a:	00b79223          	sh	a1,4(a5)
4038123e:	00e79323          	sh	a4,6(a5)
40381242:	04465703          	lhu	a4,68(a2)
40381246:	00e79423          	sh	a4,8(a5)
4038124a:	04a65703          	lhu	a4,74(a2)
4038124e:	00e79523          	sh	a4,10(a5)
40381252:	0330000f          	fence	rw,rw
40381256:	0685                	addi	a3,a3,1
40381258:	ded82623          	sw	a3,-532(a6)
4038125c:	40b2                	lw	ra,12(sp)
4038125e:	4422                	lw	s0,8(sp)
40381260:	0141                	addi	sp,sp,16
40381262:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385e4c <r_lld_con_rx_hack>:
40385e4c:	3fce07b7          	lui	a5,0x3fce0
40385e50:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385e54:	711d                	addi	sp,sp,-96
40385e56:	cca2                	sw	s0,88(sp)
40385e58:	2c47a783          	lw	a5,708(a5)
40385e5c:	c4d2                	sw	s4,72(sp)
40385e5e:	c2d6                	sw	s5,68(sp)
40385e60:	de5e                	sw	s7,60(sp)
40385e62:	da66                	sw	s9,52(sp)
40385e64:	d66e                	sw	s11,44(sp)
40385e66:	ce86                	sw	ra,92(sp)
40385e68:	caa6                	sw	s1,84(sp)
40385e6a:	c8ca                	sw	s2,80(sp)
40385e6c:	c6ce                	sw	s3,76(sp)
40385e6e:	c0da                	sw	s6,64(sp)
40385e70:	dc62                	sw	s8,56(sp)
40385e72:	d86a                	sw	s10,48(sp)
40385e74:	8aaa                	mv	s5,a0
40385e76:	9782                	jalr	a5
40385e78:	3fce07b7          	lui	a5,0x3fce0
40385e7c:	002a9693          	slli	a3,s5,0x2
40385e80:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385e84:	97b6                	add	a5,a5,a3
40385e86:	0007ac83          	lw	s9,0(a5)
40385e8a:	3fcc8437          	lui	s0,0x3fcc8
40385e8e:	04c40413          	addi	s0,s0,76 # 3fcc804c <lld_con_fake_rx>
40385e92:	084cd703          	lhu	a4,132(s9)
40385e96:	c02a                	sw	a0,0(sp)
40385e98:	cc2a                	sw	a0,24(sp)
40385e9a:	9b6d                	andi	a4,a4,-5
40385e9c:	08ec9223          	sh	a4,132(s9)
40385ea0:	05a00713          	li	a4,90
40385ea4:	02ea8733          	mul	a4,s5,a4
40385ea8:	ce2e                	sw	a1,28(sp)
40385eaa:	3fce0bb7          	lui	s7,0x3fce0
40385eae:	3fce0db7          	lui	s11,0x3fce0
40385eb2:	3fce0a37          	lui	s4,0x3fce0
40385eb6:	9436                	add	s0,s0,a3
40385eb8:	05070793          	addi	a5,a4,80
40385ebc:	3fce0737          	lui	a4,0x3fce0
40385ec0:	c23e                	sw	a5,4(sp)
40385ec2:	96c70793          	addi	a5,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40385ec6:	c43e                	sw	a5,8(sp)
40385ec8:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
40385ecc:	8556                	mv	a0,s5
40385ece:	2a472703          	lw	a4,676(a4)
40385ed2:	9702                	jalr	a4
40385ed4:	8b2a                	mv	s6,a0
40385ed6:	e105                	bnez	a0,40385ef6 <r_lld_con_rx_hack+0xaa>
40385ed8:	40f6                	lw	ra,92(sp)
40385eda:	4466                	lw	s0,88(sp)
40385edc:	44d6                	lw	s1,84(sp)
40385ede:	4946                	lw	s2,80(sp)
40385ee0:	49b6                	lw	s3,76(sp)
40385ee2:	4a26                	lw	s4,72(sp)
40385ee4:	4a96                	lw	s5,68(sp)
40385ee6:	4b06                	lw	s6,64(sp)
40385ee8:	5bf2                	lw	s7,60(sp)
40385eea:	5c62                	lw	s8,56(sp)
40385eec:	5cd2                	lw	s9,52(sp)
40385eee:	5d42                	lw	s10,48(sp)
40385ef0:	5db2                	lw	s11,44(sp)
40385ef2:	6125                	addi	sp,sp,96
40385ef4:	8082                	ret
40385ef6:	f9cda703          	lw	a4,-100(s11) # 3fcdff9c <p_lld_env>
40385efa:	6505                	lui	a0,0x1
40385efc:	0d874903          	lbu	s2,216(a4)
40385f00:	f80a2703          	lw	a4,-128(s4) # 3fcdff80 <r_plf_funcs_p>
40385f04:	0bc72703          	lw	a4,188(a4)
40385f08:	9702                	jalr	a4
40385f0a:	4751                	li	a4,20
40385f0c:	02e90933          	mul	s2,s2,a4
40385f10:	f80a2683          	lw	a3,-128(s4)
40385f14:	0bc6a683          	lw	a3,188(a3)
40385f18:	00290713          	addi	a4,s2,2
40385f1c:	972a                	add	a4,a4,a0
40385f1e:	00075703          	lhu	a4,0(a4)
40385f22:	6505                	lui	a0,0x1
40385f24:	01071d13          	slli	s10,a4,0x10
40385f28:	9682                	jalr	a3
40385f2a:	00490693          	addi	a3,s2,4
40385f2e:	96aa                	add	a3,a3,a0
40385f30:	0006d483          	lhu	s1,0(a3)
40385f34:	f80a2683          	lw	a3,-128(s4)
40385f38:	6505                	lui	a0,0x1
40385f3a:	010d5d13          	srli	s10,s10,0x10
40385f3e:	0bc6a683          	lw	a3,188(a3)
40385f42:	04c2                	slli	s1,s1,0x10
40385f44:	80c1                	srli	s1,s1,0x10
40385f46:	9682                	jalr	a3
40385f48:	00690693          	addi	a3,s2,6
40385f4c:	96aa                	add	a3,a3,a0
40385f4e:	0006dc03          	lhu	s8,0(a3)
40385f52:	001d7793          	andi	a5,s10,1
40385f56:	4605                	li	a2,1
40385f58:	00ec5c13          	srli	s8,s8,0xe
40385f5c:	ffec0693          	addi	a3,s8,-2
40385f60:	0ff6f693          	zext.b	a3,a3
40385f64:	c63e                	sw	a5,12(sp)
40385f66:	18d66b63          	bltu	a2,a3,403860fc <r_lld_con_rx_hack+0x2b0>
40385f6a:	02fd7693          	andi	a3,s10,47
40385f6e:	0084d613          	srli	a2,s1,0x8
40385f72:	8ed1                	or	a3,a3,a2
40385f74:	10069063          	bnez	a3,40386074 <r_lld_con_rx_hack+0x228>
40385f78:	f80a2683          	lw	a3,-128(s4)
40385f7c:	6505                	lui	a0,0x1
40385f7e:	0bc6a683          	lw	a3,188(a3)
40385f82:	9682                	jalr	a3
40385f84:	00a90693          	addi	a3,s2,10
40385f88:	96aa                	add	a3,a3,a0
40385f8a:	0006d683          	lhu	a3,0(a3)
40385f8e:	767d                	lui	a2,0xfffff
40385f90:	01069993          	slli	s3,a3,0x10
40385f94:	8ef1                	and	a3,a3,a2
40385f96:	0109d993          	srli	s3,s3,0x10
40385f9a:	ce81                	beqz	a3,40385fb2 <r_lld_con_rx_hack+0x166>
40385f9c:	f80a2683          	lw	a3,-128(s4)
40385fa0:	3fcc25b7          	lui	a1,0x3fcc2
40385fa4:	3e800613          	li	a2,1000
40385fa8:	4694                	lw	a3,8(a3)
40385faa:	64858593          	addi	a1,a1,1608 # 3fcc2648 <__c.2+0x6668>
40385fae:	4501                	li	a0,0
40385fb0:	9682                	jalr	a3
40385fb2:	f80a2683          	lw	a3,-128(s4)
40385fb6:	6505                	lui	a0,0x1
40385fb8:	09c2                	slli	s3,s3,0x10
40385fba:	0bc6a683          	lw	a3,188(a3)
40385fbe:	9682                	jalr	a3
40385fc0:	00890693          	addi	a3,s2,8
40385fc4:	96aa                	add	a3,a3,a0
40385fc6:	0006d683          	lhu	a3,0(a3)
40385fca:	6505                	lui	a0,0x1
40385fcc:	00d9e9b3          	or	s3,s3,a3
40385fd0:	f80a2683          	lw	a3,-128(s4)
40385fd4:	0bc6a683          	lw	a3,188(a3)
40385fd8:	9682                	jalr	a3
40385fda:	00c90693          	addi	a3,s2,12
40385fde:	96aa                	add	a3,a3,a0
40385fe0:	0006d683          	lhu	a3,0(a3)
40385fe4:	4782                	lw	a5,0(sp)
40385fe6:	27000593          	li	a1,624
40385fea:	3ff6f693          	andi	a3,a3,1023
40385fee:	10000637          	lui	a2,0x10000
40385ff2:	8d95                	sub	a1,a1,a3
40385ff4:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
40385ff6:	413786b3          	sub	a3,a5,s3
40385ffa:	8ef1                	and	a3,a3,a2
40385ffc:	08000537          	lui	a0,0x8000
40386000:	04d57463          	bgeu	a0,a3,40386048 <r_lld_con_rx_hack+0x1fc>
40386004:	40f989b3          	sub	s3,s3,a5
40386008:	00c9f6b3          	and	a3,s3,a2
4038600c:	d8f00993          	li	s3,-625
40386010:	033689b3          	mul	s3,a3,s3
40386014:	47a2                	lw	a5,8(sp)
40386016:	4672                	lw	a2,28(sp)
40386018:	03e7d683          	lhu	a3,62(a5)
4038601c:	8e0d                	sub	a2,a2,a1
4038601e:	964e                	add	a2,a2,s3
40386020:	0686                	slli	a3,a3,0x1
40386022:	4589                	li	a1,2
40386024:	9636                	add	a2,a2,a3
40386026:	084cd683          	lhu	a3,132(s9)
4038602a:	02bc1463          	bne	s8,a1,40386052 <r_lld_con_rx_hack+0x206>
4038602e:	2ff00593          	li	a1,767
40386032:	02c5c363          	blt	a1,a2,40386058 <r_lld_con_rx_hack+0x20c>
40386036:	7661                	lui	a2,0xffff8
40386038:	8ed1                	or	a3,a3,a2
4038603a:	08dc9223          	sh	a3,132(s9)
4038603e:	01a40123          	sb	s10,2(s0)
40386042:	00941023          	sh	s1,0(s0)
40386046:	a03d                	j	40386074 <r_lld_con_rx_hack+0x228>
40386048:	27100613          	li	a2,625
4038604c:	02c689b3          	mul	s3,a3,a2
40386050:	b7d1                	j	40386014 <r_lld_con_rx_hack+0x1c8>
40386052:	0fb00593          	li	a1,251
40386056:	bff1                	j	40386032 <r_lld_con_rx_hack+0x1e6>
40386058:	00244603          	lbu	a2,2(s0)
4038605c:	02e67613          	andi	a2,a2,46
40386060:	ea11                	bnez	a2,40386074 <r_lld_con_rx_hack+0x228>
40386062:	00045603          	lhu	a2,0(s0)
40386066:	009645b3          	xor	a1,a2,s1
4038606a:	0ff5f593          	zext.b	a1,a1
4038606e:	e199                	bnez	a1,40386074 <r_lld_con_rx_hack+0x228>
40386070:	8221                	srli	a2,a2,0x8
40386072:	f271                	bnez	a2,40386036 <r_lld_con_rx_hack+0x1ea>
40386074:	084cd683          	lhu	a3,132(s9)
40386078:	01069613          	slli	a2,a3,0x10
4038607c:	8641                	srai	a2,a2,0x10
4038607e:	00064863          	bltz	a2,4038608e <r_lld_con_rx_hack+0x242>
40386082:	767d                	lui	a2,0xfffff
40386084:	7ff60613          	addi	a2,a2,2047 # fffff7ff <SYSTEM+0x9ff3f7ff>
40386088:	8ef1                	and	a3,a3,a2
4038608a:	08dc9223          	sh	a3,132(s9)
4038608e:	001d7793          	andi	a5,s10,1
40386092:	cf99                	beqz	a5,403860b0 <r_lld_con_rx_hack+0x264>
40386094:	4b01                	li	s6,0
40386096:	f8cba703          	lw	a4,-116(s7)
4038609a:	85da                	mv	a1,s6
4038609c:	8566                	mv	a0,s9
4038609e:	39072703          	lw	a4,912(a4)
403860a2:	9702                	jalr	a4
403860a4:	f8cba703          	lw	a4,-116(s7)
403860a8:	2a872703          	lw	a4,680(a4)
403860ac:	9702                	jalr	a4
403860ae:	bd29                	j	40385ec8 <r_lld_con_rx_hack+0x7c>
403860b0:	084c9683          	lh	a3,132(s9)
403860b4:	0006c663          	bltz	a3,403860c0 <r_lld_con_rx_hack+0x274>
403860b8:	01a40123          	sb	s10,2(s0)
403860bc:	00941023          	sh	s1,0(s0)
403860c0:	f8cba683          	lw	a3,-116(s7)
403860c4:	85e6                	mv	a1,s9
403860c6:	8556                	mv	a0,s5
403860c8:	39c6a683          	lw	a3,924(a3)
403860cc:	9682                	jalr	a3
403860ce:	008d7693          	andi	a3,s10,8
403860d2:	f2e9                	bnez	a3,40386094 <r_lld_con_rx_hack+0x248>
403860d4:	050ca683          	lw	a3,80(s9)
403860d8:	04dcac23          	sw	a3,88(s9)
403860dc:	066d7693          	andi	a3,s10,102
403860e0:	fadd                	bnez	a3,40386096 <r_lld_con_rx_hack+0x24a>
403860e2:	010d7713          	andi	a4,s10,16
403860e6:	084cd683          	lhu	a3,132(s9)
403860ea:	cf09                	beqz	a4,40386104 <r_lld_con_rx_hack+0x2b8>
403860ec:	0806e693          	ori	a3,a3,128
403860f0:	4709                	li	a4,2
403860f2:	08dc9223          	sh	a3,132(s9)
403860f6:	08ec87a3          	sb	a4,143(s9)
403860fa:	bf71                	j	40386096 <r_lld_con_rx_hack+0x24a>
403860fc:	001d7793          	andi	a5,s10,1
40386100:	fbd1                	bnez	a5,40386094 <r_lld_con_rx_hack+0x248>
40386102:	bf7d                	j	403860c0 <r_lld_con_rx_hack+0x274>
40386104:	6711                	lui	a4,0x4
40386106:	8ed9                	or	a3,a3,a4
40386108:	f80a2703          	lw	a4,-128(s4)
4038610c:	08dc9223          	sh	a3,132(s9)
40386110:	40000513          	li	a0,1024
40386114:	0bc72703          	lw	a4,188(a4) # 40bc <CSR_UINTSTATUS+0x340b>
40386118:	9702                	jalr	a4
4038611a:	4792                	lw	a5,4(sp)
4038611c:	0084d693          	srli	a3,s1,0x8
40386120:	953e                	add	a0,a0,a5
40386122:	00055703          	lhu	a4,0(a0) # 8000000 <CSR_UINTSTATUS+0x7fff34f>
40386126:	08ec9c23          	sh	a4,152(s9)
4038612a:	d6b5                	beqz	a3,40386096 <r_lld_con_rx_hack+0x24a>
4038612c:	0034f613          	andi	a2,s1,3
40386130:	d23d                	beqz	a2,40386096 <r_lld_con_rx_hack+0x24a>
40386132:	4711                	li	a4,4
40386134:	00d77a63          	bgeu	a4,a3,40386148 <r_lld_con_rx_hack+0x2fc>
40386138:	084cd703          	lhu	a4,132(s9)
4038613c:	02077713          	andi	a4,a4,32
40386140:	c701                	beqz	a4,40386148 <r_lld_con_rx_hack+0x2fc>
40386142:	16f1                	addi	a3,a3,-4
40386144:	06c2                	slli	a3,a3,0x10
40386146:	82c1                	srli	a3,a3,0x10
40386148:	f8cba703          	lw	a4,-116(s7)
4038614c:	85e6                	mv	a1,s9
4038614e:	8556                	mv	a0,s5
40386150:	39472703          	lw	a4,916(a4)
40386154:	9702                	jalr	a4
40386156:	f121                	bnez	a0,40386096 <r_lld_con_rx_hack+0x24a>
40386158:	f80a2703          	lw	a4,-128(s4)
4038615c:	6505                	lui	a0,0x1
4038615e:	0949                	addi	s2,s2,18
40386160:	0bc72703          	lw	a4,188(a4)
40386164:	9702                	jalr	a4
40386166:	992a                	add	s2,s2,a0
40386168:	00091023          	sh	zero,0(s2)
4038616c:	b72d                	j	40386096 <r_lld_con_rx_hack+0x24a>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403814f0 <__wrap_r_sch_prog_ble_push_hack>:
403814f0:	1141                	addi	sp,sp,-16
403814f2:	c422                	sw	s0,8(sp)
403814f4:	c226                	sw	s1,4(sp)
403814f6:	c606                	sw	ra,12(sp)
403814f8:	842a                	mv	s0,a0
403814fa:	3fcc84b7          	lui	s1,0x3fcc8
403814fe:	34e070ef          	jal	4038884c <r_sch_prog_ble_push_hack>
40381502:	e144a783          	lw	a5,-492(s1) # 3fcc7e14 <active>
40381506:	cf8d                	beqz	a5,40381540 <__wrap_r_sch_prog_ble_push_hack+0x50>
40381508:	8501a683          	lw	a3,-1968(gp) # 3fcbb650 <owner>
4038150c:	4715                	li	a4,5
4038150e:	02d76963          	bltu	a4,a3,40381540 <__wrap_r_sch_prog_ble_push_hack+0x50>
40381512:	8501a703          	lw	a4,-1968(gp) # 3fcbb650 <owner>
40381516:	01844683          	lbu	a3,24(s0)
4038151a:	02e69363          	bne	a3,a4,40381540 <__wrap_r_sch_prog_ble_push_hack+0x50>
4038151e:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40381522:	05a00713          	li	a4,90
40381526:	8522                	mv	a0,s0
40381528:	02e787b3          	mul	a5,a5,a4
4038152c:	3fcc8737          	lui	a4,0x3fcc8
40381530:	e1872703          	lw	a4,-488(a4) # 3fcc7e18 <cs>
40381534:	05078793          	addi	a5,a5,80
40381538:	97ba                	add	a5,a5,a4
4038153a:	0007d583          	lhu	a1,0(a5)
4038153e:	21d9                	jal	40381a04 <iso_anchor>
40381540:	e144a783          	lw	a5,-492(s1)
40381544:	c3c5                	beqz	a5,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
40381546:	8501a683          	lw	a3,-1968(gp) # 3fcbb650 <owner>
4038154a:	4795                	li	a5,5
4038154c:	08d7ec63          	bltu	a5,a3,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
40381550:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40381554:	01844683          	lbu	a3,24(s0)
40381558:	08f69663          	bne	a3,a5,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
4038155c:	01944783          	lbu	a5,25(s0)
40381560:	e3d1                	bnez	a5,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
40381562:	3fcc77b7          	lui	a5,0x3fcc7
40381566:	7847a683          	lw	a3,1924(a5) # 3fcc7784 <trace>
4038156a:	47fd                	li	a5,31
4038156c:	06f69c63          	bne	a3,a5,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
40381570:	8501a683          	lw	a3,-1968(gp) # 3fcbb650 <owner>
40381574:	3fce07b7          	lui	a5,0x3fce0
40381578:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4038157c:	068a                	slli	a3,a3,0x2
4038157e:	97b6                	add	a5,a5,a3
40381580:	4394                	lw	a3,0(a5)
40381582:	c2ad                	beqz	a3,403815e4 <__wrap_r_sch_prog_ble_push_hack+0xf4>
40381584:	3fcc77b7          	lui	a5,0x3fcc7
40381588:	5d478793          	addi	a5,a5,1492 # 3fcc75d4 <capture>
4038158c:	4ea8                	lw	a0,88(a3)
4038158e:	1787a603          	lw	a2,376(a5)
40381592:	0605                	addi	a2,a2,1
40381594:	16c7ac23          	sw	a2,376(a5)
40381598:	1807a603          	lw	a2,384(a5)
4038159c:	02a60c63          	beq	a2,a0,403815d4 <__wrap_r_sch_prog_ble_push_hack+0xe4>
403815a0:	18078593          	addi	a1,a5,384
403815a4:	c188                	sw	a0,0(a1)
403815a6:	10078513          	addi	a0,a5,256
403815aa:	5d70                	lw	a2,124(a0)
403815ac:	0605                	addi	a2,a2,1
403815ae:	dd70                	sw	a2,124(a0)
403815b0:	8501a703          	lw	a4,-1968(gp) # 3fcbb650 <owner>
403815b4:	05a00613          	li	a2,90
403815b8:	02c70733          	mul	a4,a4,a2
403815bc:	3fcc8637          	lui	a2,0x3fcc8
403815c0:	e1862603          	lw	a2,-488(a2) # 3fcc7e18 <cs>
403815c4:	05070713          	addi	a4,a4,80
403815c8:	9732                	add	a4,a4,a2
403815ca:	00075703          	lhu	a4,0(a4)
403815ce:	0742                	slli	a4,a4,0x10
403815d0:	8341                	srli	a4,a4,0x10
403815d2:	c1d8                	sw	a4,4(a1)
403815d4:	0986c603          	lbu	a2,152(a3)
403815d8:	0996c703          	lbu	a4,153(a3)
403815dc:	0722                	slli	a4,a4,0x8
403815de:	9732                	add	a4,a4,a2
403815e0:	18e7a423          	sw	a4,392(a5)
403815e4:	e144a783          	lw	a5,-492(s1)
403815e8:	c7ed                	beqz	a5,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
403815ea:	3fcc77b7          	lui	a5,0x3fcc7
403815ee:	78478793          	addi	a5,a5,1924 # 3fcc7784 <trace>
403815f2:	4398                	lw	a4,0(a5)
403815f4:	cf79                	beqz	a4,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
403815f6:	5398                	lw	a4,32(a5)
403815f8:	ef69                	bnez	a4,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
403815fa:	8501a583          	lw	a1,-1968(gp) # 3fcbb650 <owner>
403815fe:	3fce0737          	lui	a4,0x3fce0
40381602:	aa070713          	addi	a4,a4,-1376 # 3fcdfaa0 <sch_prog_env>
40381606:	10174703          	lbu	a4,257(a4)
4038160a:	0065b693          	sltiu	a3,a1,6
4038160e:	0ff77713          	zext.b	a4,a4
40381612:	c2e1                	beqz	a3,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
40381614:	01073693          	sltiu	a3,a4,16
40381618:	cecd                	beqz	a3,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
4038161a:	3fcc86b7          	lui	a3,0x3fcc8
4038161e:	e1c6a503          	lw	a0,-484(a3) # 3fcc7e1c <et>
40381622:	0712                	slli	a4,a4,0x4
40381624:	00870693          	addi	a3,a4,8
40381628:	96aa                	add	a3,a3,a0
4038162a:	0006d603          	lhu	a2,0(a3)
4038162e:	02d00693          	li	a3,45
40381632:	02d586b3          	mul	a3,a1,a3
40381636:	20068693          	addi	a3,a3,512
4038163a:	08d61c63          	bne	a2,a3,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
4038163e:	46a5                	li	a3,9
40381640:	02d586b3          	mul	a3,a1,a3
40381644:	43d0                	lw	a2,4(a5)
40381646:	96b2                	add	a3,a3,a2
40381648:	4639                	li	a2,14
4038164a:	02c686b3          	mul	a3,a3,a2
4038164e:	3fcc8637          	lui	a2,0x3fcc8
40381652:	e2062603          	lw	a2,-480(a2) # 3fcc7e20 <desc>
40381656:	9636                	add	a2,a2,a3
40381658:	00065683          	lhu	a3,0(a2)
4038165c:	06c2                	slli	a3,a3,0x10
4038165e:	86c1                	srai	a3,a3,0x10
40381660:	0606c963          	bltz	a3,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
40381664:	00465803          	lhu	a6,4(a2)
40381668:	47d4                	lw	a3,12(a5)
4038166a:	06d81463          	bne	a6,a3,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
4038166e:	00270693          	addi	a3,a4,2
40381672:	0711                	addi	a4,a4,4
40381674:	96aa                	add	a3,a3,a0
40381676:	953a                	add	a0,a0,a4
40381678:	0006d683          	lhu	a3,0(a3)
4038167c:	00055703          	lhu	a4,0(a0)
40381680:	0742                	slli	a4,a4,0x10
40381682:	9736                	add	a4,a4,a3
40381684:	cfd8                	sw	a4,28(a5)
40381686:	05a00713          	li	a4,90
4038168a:	02e58733          	mul	a4,a1,a4
4038168e:	3fcc86b7          	lui	a3,0x3fcc8
40381692:	e186a683          	lw	a3,-488(a3) # 3fcc7e18 <cs>
40381696:	05070713          	addi	a4,a4,80
4038169a:	9736                	add	a4,a4,a3
4038169c:	00075703          	lhu	a4,0(a4)
403816a0:	0742                	slli	a4,a4,0x10
403816a2:	8341                	srli	a4,a4,0x10
403816a4:	cf98                	sw	a4,24(a5)
403816a6:	4705                	li	a4,1
403816a8:	d398                	sw	a4,32(a5)
403816aa:	3fcc7737          	lui	a4,0x3fcc7
403816ae:	5d470713          	addi	a4,a4,1492 # 3fcc75d4 <capture>
403816b2:	4758                	lw	a4,12(a4)
403816b4:	cf19                	beqz	a4,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
403816b6:	4398                	lw	a4,0(a5)
403816b8:	47fd                	li	a5,31
403816ba:	00f71c63          	bne	a4,a5,403816d2 <__wrap_r_sch_prog_ble_push_hack+0x1e2>
403816be:	4422                	lw	s0,8(sp)
403816c0:	40b2                	lw	ra,12(sp)
403816c2:	4492                	lw	s1,4(sp)
403816c4:	3fcc7537          	lui	a0,0x3fcc7
403816c8:	64450513          	addi	a0,a0,1604 # 3fcc7644 <capture+0x70>
403816cc:	0141                	addi	sp,sp,16
403816ce:	9bbff06f          	j	40381088 <snapshot>
403816d2:	40b2                	lw	ra,12(sp)
403816d4:	4422                	lw	s0,8(sp)
403816d6:	4492                	lw	s1,4(sp)
403816d8:	0141                	addi	sp,sp,16
403816da:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40398942 <radio_cis>:
40398942:	7159                	addi	sp,sp,-112
40398944:	d0ca                	sw	s2,96(sp)
40398946:	8501a703          	lw	a4,-1968(gp) # 3fcbb650 <owner>
4039894a:	d686                	sw	ra,108(sp)
4039894c:	d4a2                	sw	s0,104(sp)
4039894e:	d2a6                	sw	s1,100(sp)
40398950:	cece                	sw	s3,92(sp)
40398952:	ccd2                	sw	s4,88(sp)
40398954:	cad6                	sw	s5,84(sp)
40398956:	c8da                	sw	s6,80(sp)
40398958:	c6de                	sw	s7,76(sp)
4039895a:	c4e2                	sw	s8,72(sp)
4039895c:	c2e6                	sw	s9,68(sp)
4039895e:	c0ea                	sw	s10,64(sp)
40398960:	4795                	li	a5,5
40398962:	42e7e263          	bltu	a5,a4,40398d86 <radio_cis+0x444>
40398966:	47e1                	li	a5,24
40398968:	85aa                	mv	a1,a0
4039896a:	02f50863          	beq	a0,a5,4039899a <radio_cis+0x58>
4039896e:	3fcc0537          	lui	a0,0x3fcc0
40398972:	a4450513          	addi	a0,a0,-1468 # 3fcbfa44 <__c.2+0x3a64>
40398976:	170210ef          	jal	403b9ae6 <printf>
4039897a:	f7800513          	li	a0,-136
4039897e:	50b6                	lw	ra,108(sp)
40398980:	5426                	lw	s0,104(sp)
40398982:	5496                	lw	s1,100(sp)
40398984:	5906                	lw	s2,96(sp)
40398986:	49f6                	lw	s3,92(sp)
40398988:	4a66                	lw	s4,88(sp)
4039898a:	4ad6                	lw	s5,84(sp)
4039898c:	4b46                	lw	s6,80(sp)
4039898e:	4bb6                	lw	s7,76(sp)
40398990:	4c26                	lw	s8,72(sp)
40398992:	4c96                	lw	s9,68(sp)
40398994:	4d06                	lw	s10,64(sp)
40398996:	6165                	addi	sp,sp,112
40398998:	8082                	ret
4039899a:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
4039899e:	05a00713          	li	a4,90
403989a2:	3fcc89b7          	lui	s3,0x3fcc8
403989a6:	02e787b3          	mul	a5,a5,a4
403989aa:	e189a703          	lw	a4,-488(s3) # 3fcc7e18 <cs>
403989ae:	4671                	li	a2,28
403989b0:	4581                	li	a1,0
403989b2:	1048                	addi	a0,sp,36
403989b4:	3fcc7437          	lui	s0,0x3fcc7
403989b8:	76040413          	addi	s0,s0,1888 # 3fcc7760 <reply>
403989bc:	05078793          	addi	a5,a5,80
403989c0:	97ba                	add	a5,a5,a4
403989c2:	0007d483          	lhu	s1,0(a5)
403989c6:	020007b7          	lui	a5,0x2000
403989ca:	07fd                	addi	a5,a5,31 # 200001f <CSR_UINTSTATUS+0x1fff36e>
403989cc:	ce3e                	sw	a5,28(sp)
403989ce:	4789                	li	a5,2
403989d0:	d03e                	sw	a5,32(sp)
403989d2:	ffc68097          	auipc	ra,0xffc68
403989d6:	982080e7          	jalr	-1662(ra) # 40000354 <memset>
403989da:	6789                	lui	a5,0x2
403989dc:	71078793          	addi	a5,a5,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
403989e0:	02f112a3          	sh	a5,37(sp)
403989e4:	02f11423          	sh	a5,40(sp)
403989e8:	478d                	li	a5,3
403989ea:	02f107a3          	sb	a5,47(sp)
403989ee:	4e200793          	li	a5,1250
403989f2:	02f11823          	sh	a5,48(sp)
403989f6:	080107b7          	lui	a5,0x8010
403989fa:	10178793          	addi	a5,a5,257 # 8010101 <CSR_UINTSTATUS+0x800f450>
403989fe:	02f129a3          	sw	a5,51(sp)
40398a02:	6785                	lui	a5,0x1
40398a04:	dac78793          	addi	a5,a5,-596 # dac <CSR_UINTSTATUS+0xfb>
40398a08:	02f11c23          	sh	a5,56(sp)
40398a0c:	04c2                	slli	s1,s1,0x10
40398a0e:	6785                	lui	a5,0x1
40398a10:	80c1                	srli	s1,s1,0x10
40398a12:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
40398a16:	02800713          	li	a4,40
40398a1a:	02f11da3          	sh	a5,59(sp)
40398a1e:	02048793          	addi	a5,s1,32
40398a22:	02f11f23          	sh	a5,62(sp)
40398a26:	00042023          	sw	zero,0(s0)
40398a2a:	02e100a3          	sb	a4,33(sp)
40398a2e:	02e105a3          	sb	a4,43(sp)
40398a32:	3fcc87b7          	lui	a5,0x3fcc8
40398a36:	4705                	li	a4,1
40398a38:	e0e7aa23          	sw	a4,-492(a5) # 3fcc7e14 <active>
40398a3c:	03e14603          	lbu	a2,62(sp)
40398a40:	03f14783          	lbu	a5,63(sp)
40398a44:	3fcc0537          	lui	a0,0x3fcc0
40398a48:	85a6                	mv	a1,s1
40398a4a:	07a2                	slli	a5,a5,0x8
40398a4c:	963e                	add	a2,a2,a5
40398a4e:	a7450513          	addi	a0,a0,-1420 # 3fcbfa74 <__c.2+0x3a94>
40398a52:	094210ef          	jal	403b9ae6 <printf>
40398a56:	8c9e70ef          	jal	4038031e <esp_timer_get_time>
40398a5a:	84aa                	mv	s1,a0
40398a5c:	8aae                	mv	s5,a1
40398a5e:	0868                	addi	a0,sp,28
40398a60:	02400593          	li	a1,36
40398a64:	81dff0ef          	jal	40398280 <transmit>
40398a68:	f919                	bnez	a0,4039897e <radio_cis+0x3c>
40398a6a:	02626a37          	lui	s4,0x2626
40398a6e:	a00a0a13          	addi	s4,s4,-1536 # 2625a00 <CSR_UINTSTATUS+0x2624d4f>
40398a72:	9a26                	add	s4,s4,s1
40398a74:	009a34b3          	sltu	s1,s4,s1
40398a78:	8a7e70ef          	jal	4038031e <esp_timer_get_time>
40398a7c:	3fce0b37          	lui	s6,0x3fce0
40398a80:	94d6                	add	s1,s1,s5
40398a82:	c9cb0b13          	addi	s6,s6,-868 # 3fcdfc9c <lld_con_env>
40398a86:	8aaa                	mv	s5,a0
40398a88:	401c                	lw	a5,0(s0)
40398a8a:	2a078863          	beqz	a5,40398d3a <radio_cis+0x3f8>
40398a8e:	a25ff0ef          	jal	403984b2 <radio_drain>
40398a92:	88de70ef          	jal	4038031e <esp_timer_get_time>
40398a96:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40398a9a:	05a00713          	li	a4,90
40398a9e:	3fcc86b7          	lui	a3,0x3fcc8
40398aa2:	02e787b3          	mul	a5,a5,a4
40398aa6:	e189a703          	lw	a4,-488(s3)
40398aaa:	dd06a683          	lw	a3,-560(a3) # 3fcc7dd0 <written>
40398aae:	415505b3          	sub	a1,a0,s5
40398ab2:	3fcc0537          	lui	a0,0x3fcc0
40398ab6:	a9050513          	addi	a0,a0,-1392 # 3fcbfa90 <__c.2+0x3ab0>
40398aba:	05078793          	addi	a5,a5,80
40398abe:	97ba                	add	a5,a5,a4
40398ac0:	3fcc8737          	lui	a4,0x3fcc8
40398ac4:	0007d603          	lhu	a2,0(a5)
40398ac8:	dc872703          	lw	a4,-568(a4) # 3fcc7dc8 <lost>
40398acc:	401c                	lw	a5,0(s0)
40398ace:	018210ef          	jal	403b9ae6 <printf>
40398ad2:	3fcc77b7          	lui	a5,0x3fcc7
40398ad6:	5d478793          	addi	a5,a5,1492 # 3fcc75d4 <capture>
40398ada:	10078713          	addi	a4,a5,256
40398ade:	18078793          	addi	a5,a5,384
40398ae2:	5f2c                	lw	a1,120(a4)
40398ae4:	5f70                	lw	a2,124(a4)
40398ae6:	43d4                	lw	a3,4(a5)
40398ae8:	4798                	lw	a4,8(a5)
40398aea:	439c                	lw	a5,0(a5)
40398aec:	3fcc0537          	lui	a0,0x3fcc0
40398af0:	acc50513          	addi	a0,a0,-1332 # 3fcbfacc <__c.2+0x3aec>
40398af4:	7f3200ef          	jal	403b9ae6 <printf>
40398af8:	401c                	lw	a5,0(s0)
40398afa:	26078563          	beqz	a5,40398d64 <radio_cis+0x422>
40398afe:	0330000f          	fence	rw,rw
40398b02:	4010                	lw	a2,0(s0)
40398b04:	02f00793          	li	a5,47
40398b08:	fff60713          	addi	a4,a2,-1
40398b0c:	00e7ec63          	bltu	a5,a4,40398b24 <radio_cis+0x1e2>
40398b10:	3fcc75b7          	lui	a1,0x3fcc7
40398b14:	3fcc0537          	lui	a0,0x3fcc0
40398b18:	76858593          	addi	a1,a1,1896 # 3fcc7768 <reply+0x8>
40398b1c:	b2850513          	addi	a0,a0,-1240 # 3fcbfb28 <__c.2+0x3b48>
40398b20:	b78ff0ef          	jal	40397e98 <printp.part.0>
40398b24:	00844703          	lbu	a4,8(s0)
40398b28:	02000793          	li	a5,32
40398b2c:	f7d00513          	li	a0,-131
40398b30:	e4f717e3          	bne	a4,a5,4039897e <radio_cis+0x3c>
40398b34:	4018                	lw	a4,0(s0)
40398b36:	47a5                	li	a5,9
40398b38:	e4f713e3          	bne	a4,a5,4039897e <radio_cis+0x3c>
40398b3c:	00944703          	lbu	a4,9(s0)
40398b40:	00a44a83          	lbu	s5,10(s0)
40398b44:	00b44783          	lbu	a5,11(s0)
40398b48:	3fcc0537          	lui	a0,0x3fcc0
40398b4c:	0aa2                	slli	s5,s5,0x8
40398b4e:	07c2                	slli	a5,a5,0x10
40398b50:	9abe                	add	s5,s5,a5
40398b52:	9aba                	add	s5,s5,a4
40398b54:	00c44703          	lbu	a4,12(s0)
40398b58:	00d44603          	lbu	a2,13(s0)
40398b5c:	00e44783          	lbu	a5,14(s0)
40398b60:	85d6                	mv	a1,s5
40398b62:	0622                	slli	a2,a2,0x8
40398b64:	07c2                	slli	a5,a5,0x10
40398b66:	963e                	add	a2,a2,a5
40398b68:	00f44783          	lbu	a5,15(s0)
40398b6c:	01044483          	lbu	s1,16(s0)
40398b70:	00e60b33          	add	s6,a2,a4
40398b74:	4058                	lw	a4,4(s0)
40398b76:	04a2                	slli	s1,s1,0x8
40398b78:	94be                	add	s1,s1,a5
40398b7a:	86a6                	mv	a3,s1
40398b7c:	865a                	mv	a2,s6
40398b7e:	b2c50513          	addi	a0,a0,-1236 # 3fcbfb2c <__c.2+0x3b4c>
40398b82:	765200ef          	jal	403b9ae6 <printf>
40398b86:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40398b8a:	05a00713          	li	a4,90
40398b8e:	015b3533          	sltu	a0,s6,s5
40398b92:	02e787b3          	mul	a5,a5,a4
40398b96:	e189a703          	lw	a4,-488(s3)
40398b9a:	05078793          	addi	a5,a5,80
40398b9e:	97ba                	add	a5,a5,a4
40398ba0:	1f4ab713          	sltiu	a4,s5,500
40398ba4:	0007d583          	lhu	a1,0(a5)
40398ba8:	8d59                	or	a0,a0,a4
40398baa:	6719                	lui	a4,0x6
40398bac:	03e14683          	lbu	a3,62(sp)
40398bb0:	5f370713          	addi	a4,a4,1523 # 65f3 <CSR_UINTSTATUS+0x5942>
40398bb4:	01673733          	sltu	a4,a4,s6
40398bb8:	03f14783          	lbu	a5,63(sp)
40398bbc:	05c2                	slli	a1,a1,0x10
40398bbe:	8f49                	or	a4,a4,a0
40398bc0:	81c1                	srli	a1,a1,0x10
40398bc2:	0ff6f693          	zext.b	a3,a3
40398bc6:	1c071363          	bnez	a4,40398d8c <radio_cis+0x44a>
40398bca:	07a2                	slli	a5,a5,0x8
40398bcc:	97b6                	add	a5,a5,a3
40398bce:	40f487b3          	sub	a5,s1,a5
40398bd2:	07c2                	slli	a5,a5,0x10
40398bd4:	6711                	lui	a4,0x4
40398bd6:	177d                	addi	a4,a4,-1 # 3fff <CSR_UINTSTATUS+0x334e>
40398bd8:	87c1                	srai	a5,a5,0x10
40398bda:	97ba                	add	a5,a5,a4
40398bdc:	6721                	lui	a4,0x8
40398bde:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
40398be0:	1af76663          	bltu	a4,a5,40398d8c <radio_cis+0x44a>
40398be4:	6a09                	lui	s4,0x2
40398be6:	710a0a13          	addi	s4,s4,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40398bea:	034afa33          	remu	s4,s5,s4
40398bee:	6785                	lui	a5,0x1
40398bf0:	9c478793          	addi	a5,a5,-1596 # 9c4 <ALIGN_VECTOR_TABLE+0x8c4>
40398bf4:	f7c00513          	li	a0,-132
40398bf8:	800a0713          	addi	a4,s4,-2048
40398bfc:	a5470713          	addi	a4,a4,-1452
40398c00:	d6e7efe3          	bltu	a5,a4,4039897e <radio_cis+0x3c>
40398c04:	6785                	lui	a5,0x1
40398c06:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
40398c0a:	415b0633          	sub	a2,s6,s5
40398c0e:	414787b3          	sub	a5,a5,s4
40398c12:	d6c7e6e3          	bltu	a5,a2,4039897e <radio_cis+0x3c>
40398c16:	40b487b3          	sub	a5,s1,a1
40398c1a:	07c2                	slli	a5,a5,0x10
40398c1c:	83c1                	srli	a5,a5,0x10
40398c1e:	6711                	lui	a4,0x4
40398c20:	17e1                	addi	a5,a5,-8
40398c22:	175d                	addi	a4,a4,-9 # 3ff7 <CSR_UINTSTATUS+0x3346>
40398c24:	00f77663          	bgeu	a4,a5,40398c30 <radio_cis+0x2ee>
40398c28:	00a58493          	addi	s1,a1,10
40398c2c:	04c2                	slli	s1,s1,0x10
40398c2e:	80c1                	srli	s1,s1,0x10
40398c30:	3fcc0537          	lui	a0,0x3fcc0
40398c34:	86d2                	mv	a3,s4
40398c36:	8626                	mv	a2,s1
40398c38:	b5850513          	addi	a0,a0,-1192 # 3fcbfb58 <__c.2+0x3b78>
40398c3c:	6ab200ef          	jal	403b9ae6 <printf>
40398c40:	02100793          	li	a5,33
40398c44:	c63e                	sw	a5,12(sp)
40398c46:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40398c4a:	05a00693          	li	a3,90
40398c4e:	e189a703          	lw	a4,-488(s3)
40398c52:	02d787b3          	mul	a5,a5,a3
40398c56:	c802                	sw	zero,16(sp)
40398c58:	ca02                	sw	zero,20(sp)
40398c5a:	cc02                	sw	zero,24(sp)
40398c5c:	8e89cb37          	lui	s6,0x8e89c
40398c60:	80000bb7          	lui	s7,0x80000
40398c64:	ed6b0b13          	addi	s6,s6,-298 # 8e89bed6 <SYSTEM+0x2e7dbed6>
40398c68:	1bfd                	addi	s7,s7,-1 # 7fffffff <SYSTEM+0x1ff3ffff>
40398c6a:	4ce1                	li	s9,24
40398c6c:	4c69                	li	s8,26
40398c6e:	00c78693          	addi	a3,a5,12
40398c72:	07b9                	addi	a5,a5,14
40398c74:	96ba                	add	a3,a3,a4
40398c76:	973e                	add	a4,a4,a5
40398c78:	0006d683          	lhu	a3,0(a3)
40398c7c:	00075a83          	lhu	s5,0(a4)
40398c80:	0ac2                	slli	s5,s5,0x10
40398c82:	00daeab3          	or	s5,s5,a3
40398c86:	c3ee90ef          	jal	403820c4 <esp_random>
40398c8a:	01654733          	xor	a4,a0,s6
40398c8e:	fff70793          	addi	a5,a4,-1
40398c92:	8ff9                	and	a5,a5,a4
40398c94:	8d2a                	mv	s10,a0
40398c96:	dbe5                	beqz	a5,40398c86 <radio_cis+0x344>
40398c98:	00aac733          	xor	a4,s5,a0
40398c9c:	fff70793          	addi	a5,a4,-1
40398ca0:	8ff9                	and	a5,a5,a4
40398ca2:	d3f5                	beqz	a5,40398c86 <radio_cis+0x344>
40398ca4:	01051793          	slli	a5,a0,0x10
40398ca8:	83c1                	srli	a5,a5,0x10
40398caa:	01055713          	srli	a4,a0,0x10
40398cae:	00e79a63          	bne	a5,a4,40398cc2 <radio_cis+0x380>
40398cb2:	00855793          	srli	a5,a0,0x8
40398cb6:	0ff57713          	zext.b	a4,a0
40398cba:	0ff7f793          	zext.b	a5,a5
40398cbe:	fcf704e3          	beq	a4,a5,40398c86 <radio_cis+0x344>
40398cc2:	001d5993          	srli	s3,s10,0x1
40398cc6:	01a9c9b3          	xor	s3,s3,s10
40398cca:	0179f9b3          	and	s3,s3,s7
40398cce:	854e                	mv	a0,s3
40398cd0:	ffc68097          	auipc	ra,0xffc68
40398cd4:	bb8080e7          	jalr	-1096(ra) # 40000888 <__popcountsi2>
40398cd8:	faacc7e3          	blt	s9,a0,40398c86 <radio_cis+0x344>
40398cdc:	01a9d713          	srli	a4,s3,0x1a
40398ce0:	fff70793          	addi	a5,a4,-1
40398ce4:	8ff9                	and	a5,a5,a4
40398ce6:	d3c5                	beqz	a5,40398c86 <radio_cis+0x344>
40398ce8:	4781                	li	a5,0
40398cea:	00f9d733          	srl	a4,s3,a5
40398cee:	03f77713          	andi	a4,a4,63
40398cf2:	db51                	beqz	a4,40398c86 <radio_cis+0x344>
40398cf4:	0785                	addi	a5,a5,1
40398cf6:	ff879ae3          	bne	a5,s8,40398cea <radio_cis+0x3a8>
40398cfa:	a60017b7          	lui	a5,0xa6001
40398cfe:	ea678793          	addi	a5,a5,-346 # a6000ea6 <SYSTEM+0x45f40ea6>
40398d02:	ca3e                	sw	a5,20(sp)
40398d04:	45c1                	li	a1,16
40398d06:	47b9                	li	a5,14
40398d08:	0068                	addi	a0,sp,12
40398d0a:	01a126a3          	sw	s10,13(sp)
40398d0e:	014118a3          	sh	s4,17(sp)
40398d12:	000109a3          	sb	zero,19(sp)
40398d16:	00f11c23          	sh	a5,24(sp)
40398d1a:	00911d23          	sh	s1,26(sp)
40398d1e:	00042023          	sw	zero,0(s0)
40398d22:	d5eff0ef          	jal	40398280 <transmit>
40398d26:	c4051ce3          	bnez	a0,4039897e <radio_cis+0x3c>
40398d2a:	8501a503          	lw	a0,-1968(gp) # 3fcbb650 <owner>
40398d2e:	00d10693          	addi	a3,sp,13
40398d32:	8652                	mv	a2,s4
40398d34:	85a6                	mv	a1,s1
40398d36:	206d                	jal	40398de0 <iso_start>
40398d38:	b199                	j	4039897e <radio_cis+0x3c>
40398d3a:	de4e70ef          	jal	4038031e <esp_timer_get_time>
40398d3e:	0095c663          	blt	a1,s1,40398d4a <radio_cis+0x408>
40398d42:	d4b496e3          	bne	s1,a1,40398a8e <radio_cis+0x14c>
40398d46:	d54574e3          	bgeu	a0,s4,40398a8e <radio_cis+0x14c>
40398d4a:	8501a783          	lw	a5,-1968(gp) # 3fcbb650 <owner>
40398d4e:	078a                	slli	a5,a5,0x2
40398d50:	97da                	add	a5,a5,s6
40398d52:	439c                	lw	a5,0(a5)
40398d54:	d2078de3          	beqz	a5,40398a8e <radio_cis+0x14c>
40398d58:	f5aff0ef          	jal	403984b2 <radio_drain>
40398d5c:	4505                	li	a0,1
40398d5e:	8bff80ef          	jal	4039161c <vTaskDelay>
40398d62:	b31d                	j	40398a88 <radio_cis+0x146>
40398d64:	8501a703          	lw	a4,-1968(gp) # 3fcbb650 <owner>
40398d68:	3fce07b7          	lui	a5,0x3fce0
40398d6c:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40398d70:	070a                	slli	a4,a4,0x2
40398d72:	97ba                	add	a5,a5,a4
40398d74:	4388                	lw	a0,0(a5)
40398d76:	00153513          	seqz	a0,a0
40398d7a:	40a00533          	neg	a0,a0
40398d7e:	9971                	andi	a0,a0,-4
40398d80:	f7e50513          	addi	a0,a0,-130
40398d84:	beed                	j	4039897e <radio_cis+0x3c>
40398d86:	f7f00513          	li	a0,-129
40398d8a:	bed5                	j	4039897e <radio_cis+0x3c>
40398d8c:	f7c00513          	li	a0,-132
40398d90:	b6fd                	j	4039897e <radio_cis+0x3c>
