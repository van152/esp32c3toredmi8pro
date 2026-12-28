
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40384ec2 <r_lld_con_tx_prog_new_packet_hack>:
40384ec2:	3fce07b7          	lui	a5,0x3fce0
40384ec6:	00251713          	slli	a4,a0,0x2
40384eca:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40384ece:	7159                	addi	sp,sp,-112
40384ed0:	97ba                	add	a5,a5,a4
40384ed2:	c8da                	sw	s6,80(sp)
40384ed4:	0007ab03          	lw	s6,0(a5)
40384ed8:	d0ca                	sw	s2,96(sp)
40384eda:	cece                	sw	s3,92(sp)
40384edc:	084b5783          	lhu	a5,132(s6)
40384ee0:	ccd2                	sw	s4,88(sp)
40384ee2:	c0ea                	sw	s10,64(sp)
40384ee4:	d686                	sw	ra,108(sp)
40384ee6:	d4a2                	sw	s0,104(sp)
40384ee8:	d2a6                	sw	s1,100(sp)
40384eea:	cad6                	sw	s5,84(sp)
40384eec:	c6de                	sw	s7,76(sp)
40384eee:	c4e2                	sw	s8,72(sp)
40384ef0:	c2e6                	sw	s9,68(sp)
40384ef2:	de6e                	sw	s11,60(sp)
40384ef4:	c62a                	sw	a0,12(sp)
40384ef6:	ce3a                	sw	a4,28(sp)
40384ef8:	8bc1                	andi	a5,a5,16
40384efa:	024b2d03          	lw	s10,36(s6)
40384efe:	030b2903          	lw	s2,48(s6)
40384f02:	8a2e                	mv	s4,a1
40384f04:	4981                	li	s3,0
40384f06:	cb99                	beqz	a5,40384f1c <r_lld_con_tx_prog_new_packet_hack+0x5a>
40384f08:	00090a63          	beqz	s2,40384f1c <r_lld_con_tx_prog_new_packet_hack+0x5a>
40384f0c:	082b5783          	lhu	a5,130(s6)
40384f10:	4985                	li	s3,1
40384f12:	e789                	bnez	a5,40384f1c <r_lld_con_tx_prog_new_packet_hack+0x5a>
40384f14:	00092983          	lw	s3,0(s2)
40384f18:	013039b3          	snez	s3,s3
40384f1c:	4732                	lw	a4,12(sp)
40384f1e:	47a5                	li	a5,9
40384f20:	092b4a83          	lbu	s5,146(s6)
40384f24:	02f707b3          	mul	a5,a4,a5
40384f28:	c84e                	sw	s3,16(sp)
40384f2a:	3fce0437          	lui	s0,0x3fce0
40384f2e:	3fce0db7          	lui	s11,0x3fce0
40384f32:	d03e                	sw	a5,32(sp)
40384f34:	77f5                	lui	a5,0xffffd
40384f36:	17fd                	addi	a5,a5,-1 # ffffcfff <SYSTEM+0x9ff3cfff>
40384f38:	d23e                	sw	a5,36(sp)
40384f3a:	3fce07b7          	lui	a5,0x3fce0
40384f3e:	96c78793          	addi	a5,a5,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40384f42:	d43e                	sw	a5,40(sp)
40384f44:	4785                	li	a5,1
40384f46:	0357f163          	bgeu	a5,s5,40384f68 <r_lld_con_tx_prog_new_packet_hack+0xa6>
40384f4a:	50b6                	lw	ra,108(sp)
40384f4c:	5426                	lw	s0,104(sp)
40384f4e:	5496                	lw	s1,100(sp)
40384f50:	5906                	lw	s2,96(sp)
40384f52:	49f6                	lw	s3,92(sp)
40384f54:	4a66                	lw	s4,88(sp)
40384f56:	4ad6                	lw	s5,84(sp)
40384f58:	4b46                	lw	s6,80(sp)
40384f5a:	4bb6                	lw	s7,76(sp)
40384f5c:	4c26                	lw	s8,72(sp)
40384f5e:	4c96                	lw	s9,68(sp)
40384f60:	4d06                	lw	s10,64(sp)
40384f62:	5df2                	lw	s11,60(sp)
40384f64:	6165                	addi	sp,sp,112
40384f66:	8082                	ret
40384f68:	1c0d0a63          	beqz	s10,4038513c <r_lld_con_tx_prog_new_packet_hack+0x27a>
40384f6c:	4709                	li	a4,2
40384f6e:	00ea1b63          	bne	s4,a4,40384f84 <r_lld_con_tx_prog_new_packet_hack+0xc2>
40384f72:	4742                	lw	a4,16(sp)
40384f74:	cb01                	beqz	a4,40384f84 <r_lld_con_tx_prog_new_packet_hack+0xc2>
40384f76:	00fa8763          	beq	s5,a5,40384f84 <r_lld_con_tx_prog_new_packet_hack+0xc2>
40384f7a:	57a2                	lw	a5,40(sp)
40384f7c:	0427c783          	lbu	a5,66(a5)
40384f80:	1c079163          	bnez	a5,40385142 <r_lld_con_tx_prog_new_packet_hack+0x280>
40384f84:	006d4783          	lbu	a5,6(s10)
40384f88:	004d5483          	lhu	s1,4(s10)
40384f8c:	498d                	li	s3,3
40384f8e:	020b2223          	sw	zero,36(s6)
40384f92:	4d01                	li	s10,0
40384f94:	08eb4683          	lbu	a3,142(s6)
40384f98:	4625                	li	a2,9
40384f9a:	02c686b3          	mul	a3,a3,a2
40384f9e:	084b5603          	lhu	a2,132(s6)
40384fa2:	01067593          	andi	a1,a2,16
40384fa6:	0ff6f713          	zext.b	a4,a3
40384faa:	ca3a                	sw	a4,20(sp)
40384fac:	091b4703          	lbu	a4,145(s6)
40384fb0:	cc3a                	sw	a4,24(sp)
40384fb2:	46e2                	lw	a3,24(sp)
40384fb4:	4752                	lw	a4,20(sp)
40384fb6:	00d70c33          	add	s8,a4,a3
40384fba:	0ffc7c13          	zext.b	s8,s8
40384fbe:	4681                	li	a3,0
40384fc0:	c999                	beqz	a1,40384fd6 <r_lld_con_tx_prog_new_packet_hack+0x114>
40384fc2:	00090a63          	beqz	s2,40384fd6 <r_lld_con_tx_prog_new_packet_hack+0x114>
40384fc6:	082b5583          	lhu	a1,130(s6)
40384fca:	4685                	li	a3,1
40384fcc:	e589                	bnez	a1,40384fd6 <r_lld_con_tx_prog_new_packet_hack+0x114>
40384fce:	00092683          	lw	a3,0(s2)
40384fd2:	00d036b3          	snez	a3,a3
40384fd6:	c836                	sw	a3,16(sp)
40384fd8:	04067593          	andi	a1,a2,64
40384fdc:	c581                	beqz	a1,40384fe4 <r_lld_con_tx_prog_new_packet_hack+0x122>
40384fde:	0791                	addi	a5,a5,4
40384fe0:	07c2                	slli	a5,a5,0x10
40384fe2:	83c1                	srli	a5,a5,0x10
40384fe4:	6589                	lui	a1,0x2
40384fe6:	8df1                	and	a1,a1,a2
40384fe8:	1c059263          	bnez	a1,403851ac <r_lld_con_tx_prog_new_packet_hack+0x2ea>
40384fec:	e299                	bnez	a3,40384ff2 <r_lld_con_tx_prog_new_packet_hack+0x130>
40384fee:	00167693          	andi	a3,a2,1
40384ff2:	0ff7f793          	zext.b	a5,a5
40384ff6:	07a2                	slli	a5,a5,0x8
40384ff8:	0692                	slli	a3,a3,0x4
40384ffa:	0137e7b3          	or	a5,a5,s3
40384ffe:	8fd5                	or	a5,a5,a3
40385000:	f8042683          	lw	a3,-128(s0) # 3fcdff80 <r_plf_funcs_p>
40385004:	6c85                	lui	s9,0x1
40385006:	07c2                	slli	a5,a5,0x10
40385008:	0bc6a683          	lw	a3,188(a3)
4038500c:	87c1                	srai	a5,a5,0x10
4038500e:	400c8513          	addi	a0,s9,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40385012:	d63e                	sw	a5,44(sp)
40385014:	9682                	jalr	a3
40385016:	47b9                	li	a5,14
40385018:	02fc0bb3          	mul	s7,s8,a5
4038501c:	57b2                	lw	a5,44(sp)
4038501e:	07c2                	slli	a5,a5,0x10
40385020:	83c1                	srli	a5,a5,0x10
40385022:	002b8693          	addi	a3,s7,2
40385026:	96aa                	add	a3,a3,a0
40385028:	00f69023          	sh	a5,0(a3)
4038502c:	f8042783          	lw	a5,-128(s0)
40385030:	400c8513          	addi	a0,s9,1024
40385034:	0bc7a783          	lw	a5,188(a5)
40385038:	9782                	jalr	a5
4038503a:	004b8793          	addi	a5,s7,4
4038503e:	97aa                	add	a5,a5,a0
40385040:	00979023          	sh	s1,0(a5)
40385044:	084b5783          	lhu	a5,132(s6)
40385048:	6689                	lui	a3,0x2
4038504a:	8ff5                	and	a5,a5,a3
4038504c:	eba5                	bnez	a5,403850bc <r_lld_con_tx_prog_new_packet_hack+0x1fa>
4038504e:	f8042783          	lw	a5,-128(s0)
40385052:	400c8513          	addi	a0,s9,1024
40385056:	0bc7a783          	lw	a5,188(a5)
4038505a:	9782                	jalr	a5
4038505c:	46e2                	lw	a3,24(sp)
4038505e:	4739                	li	a4,14
40385060:	00168793          	addi	a5,a3,1 # 2001 <CSR_UINTSTATUS+0x1350>
40385064:	46d2                	lw	a3,20(sp)
40385066:	8b85                	andi	a5,a5,1
40385068:	97b6                	add	a5,a5,a3
4038506a:	0ff7f793          	zext.b	a5,a5
4038506e:	02e787b3          	mul	a5,a5,a4
40385072:	953e                	add	a0,a0,a5
40385074:	00055683          	lhu	a3,0(a0)
40385078:	ca3e                	sw	a5,20(sp)
4038507a:	82bd                	srli	a3,a3,0xf
4038507c:	e2a1                	bnez	a3,403850bc <r_lld_con_tx_prog_new_packet_hack+0x1fa>
4038507e:	f8042683          	lw	a3,-128(s0)
40385082:	400c8513          	addi	a0,s9,1024
40385086:	0bc6a683          	lw	a3,188(a3)
4038508a:	9682                	jalr	a3
4038508c:	47d2                	lw	a5,20(sp)
4038508e:	f8042603          	lw	a2,-128(s0)
40385092:	0789                	addi	a5,a5,2
40385094:	953e                	add	a0,a0,a5
40385096:	00055683          	lhu	a3,0(a0)
4038509a:	0bc62603          	lw	a2,188(a2)
4038509e:	400c8513          	addi	a0,s9,1024
403850a2:	06c2                	slli	a3,a3,0x10
403850a4:	82c1                	srli	a3,a3,0x10
403850a6:	cc3e                	sw	a5,24(sp)
403850a8:	ca36                	sw	a3,20(sp)
403850aa:	9602                	jalr	a2
403850ac:	46d2                	lw	a3,20(sp)
403850ae:	47e2                	lw	a5,24(sp)
403850b0:	9abd                	andi	a3,a3,-17
403850b2:	953e                	add	a0,a0,a5
403850b4:	0106e693          	ori	a3,a3,16
403850b8:	00d51023          	sh	a3,0(a0)
403850bc:	478d                	li	a5,3
403850be:	02f99163          	bne	s3,a5,403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403850c2:	f8cda783          	lw	a5,-116(s11) # 3fcdff8c <r_ip_funcs_p>
403850c6:	6685                	lui	a3,0x1
403850c8:	97b6                	add	a5,a5,a3
403850ca:	91c7a783          	lw	a5,-1764(a5)
403850ce:	9782                	jalr	a5
403850d0:	4789                	li	a5,2
403850d2:	0cfa0f63          	beq	s4,a5,403851b0 <r_lld_con_tx_prog_new_packet_hack+0x2ee>
403850d6:	0f47fd63          	bgeu	a5,s4,403851d0 <r_lld_con_tx_prog_new_packet_hack+0x30e>
403850da:	47e1                	li	a5,24
403850dc:	18fa0b63          	beq	s4,a5,40385272 <r_lld_con_tx_prog_new_packet_hack+0x3b0>
403850e0:	f8042783          	lw	a5,-128(s0)
403850e4:	6c05                	lui	s8,0x1
403850e6:	400c0513          	addi	a0,s8,1024 # 1400 <CSR_UINTSTATUS+0x74f>
403850ea:	0bc7a783          	lw	a5,188(a5)
403850ee:	0a85                	addi	s5,s5,1
403850f0:	0ffafa93          	zext.b	s5,s5
403850f4:	9782                	jalr	a5
403850f6:	955e                	add	a0,a0,s7
403850f8:	f8042783          	lw	a5,-128(s0)
403850fc:	00055483          	lhu	s1,0(a0)
40385100:	400c0513          	addi	a0,s8,1024
40385104:	0bc7a783          	lw	a5,188(a5)
40385108:	04c2                	slli	s1,s1,0x10
4038510a:	80c1                	srli	s1,s1,0x10
4038510c:	9782                	jalr	a5
4038510e:	04c6                	slli	s1,s1,0x11
40385110:	9baa                	add	s7,s7,a0
40385112:	80c5                	srli	s1,s1,0x11
40385114:	009b9023          	sh	s1,0(s7)
40385118:	091b4783          	lbu	a5,145(s6)
4038511c:	855a                	mv	a0,s6
4038511e:	0785                	addi	a5,a5,1
40385120:	8b85                	andi	a5,a5,1
40385122:	08fb08a3          	sb	a5,145(s6)
40385126:	f8cda783          	lw	a5,-116(s11)
4038512a:	78c7a783          	lw	a5,1932(a5)
4038512e:	9782                	jalr	a5
40385130:	092b4783          	lbu	a5,146(s6)
40385134:	0785                	addi	a5,a5,1
40385136:	08fb0923          	sb	a5,146(s6)
4038513a:	b529                	j	40384f44 <r_lld_con_tx_prog_new_packet_hack+0x82>
4038513c:	47c2                	lw	a5,16(sp)
4038513e:	e00786e3          	beqz	a5,40384f4a <r_lld_con_tx_prog_new_packet_hack+0x88>
40385142:	082b5783          	lhu	a5,130(s6)
40385146:	ef89                	bnez	a5,40385160 <r_lld_con_tx_prog_new_packet_hack+0x29e>
40385148:	00092783          	lw	a5,0(s2)
4038514c:	cb91                	beqz	a5,40385160 <r_lld_con_tx_prog_new_packet_hack+0x29e>
4038514e:	0067d703          	lhu	a4,6(a5)
40385152:	02fb2823          	sw	a5,48(s6)
40385156:	893e                	mv	s2,a5
40385158:	3ff77713          	andi	a4,a4,1023
4038515c:	08eb1123          	sh	a4,130(s6)
40385160:	00695683          	lhu	a3,6(s2)
40385164:	082b5603          	lhu	a2,130(s6)
40385168:	00495483          	lhu	s1,4(s2)
4038516c:	3ff6f793          	andi	a5,a3,1023
40385170:	4585                	li	a1,1
40385172:	8c91                	sub	s1,s1,a2
40385174:	94be                	add	s1,s1,a5
40385176:	40c6d793          	srai	a5,a3,0xc
4038517a:	04c2                	slli	s1,s1,0x10
4038517c:	8b8d                	andi	a5,a5,3
4038517e:	80c1                	srli	s1,s1,0x10
40385180:	4989                	li	s3,2
40385182:	00b79363          	bne	a5,a1,40385188 <r_lld_con_tx_prog_new_packet_hack+0x2c6>
40385186:	4985                	li	s3,1
40385188:	08cb4583          	lbu	a1,140(s6)
4038518c:	00b67363          	bgeu	a2,a1,40385192 <r_lld_con_tx_prog_new_packet_hack+0x2d0>
40385190:	85b2                	mv	a1,a2
40385192:	5712                	lw	a4,36(sp)
40385194:	6505                	lui	a0,0x1
40385196:	01059793          	slli	a5,a1,0x10
4038519a:	8ef9                	and	a3,a3,a4
4038519c:	8ec9                	or	a3,a3,a0
4038519e:	00d91323          	sh	a3,6(s2)
403851a2:	8e0d                	sub	a2,a2,a1
403851a4:	83c1                	srli	a5,a5,0x10
403851a6:	08cb1123          	sh	a2,130(s6)
403851aa:	b3ed                	j	40384f94 <r_lld_con_tx_prog_new_packet_hack+0xd2>
403851ac:	4681                	li	a3,0
403851ae:	b591                	j	40384ff2 <r_lld_con_tx_prog_new_packet_hack+0x130>
403851b0:	47f2                	lw	a5,28(sp)
403851b2:	4705                	li	a4,1
403851b4:	5682                	lw	a3,32(sp)
403851b6:	953e                	add	a0,a0,a5
403851b8:	00e50023          	sb	a4,0(a0) # 1000 <CSR_UINTSTATUS+0x34f>
403851bc:	018500a3          	sb	s8,1(a0)
403851c0:	090b4783          	lbu	a5,144(s6)
403851c4:	97b6                	add	a5,a5,a3
403851c6:	f0fc1de3          	bne	s8,a5,403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403851ca:	00e50123          	sb	a4,2(a0)
403851ce:	bf09                	j	403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>
403851d0:	0a0a1363          	bnez	s4,40385276 <r_lld_con_tx_prog_new_packet_hack+0x3b4>
403851d4:	4785                	li	a5,1
403851d6:	49a9                	li	s3,10
403851d8:	4732                	lw	a4,12(sp)
403851da:	00171693          	slli	a3,a4,0x1
403851de:	9536                	add	a0,a0,a3
403851e0:	02f50ea3          	sb	a5,61(a0)
403851e4:	f8042783          	lw	a5,-128(s0)
403851e8:	03850e23          	sb	s8,60(a0)
403851ec:	01348c33          	add	s8,s1,s3
403851f0:	0bc7a783          	lw	a5,188(a5)
403851f4:	0c42                	slli	s8,s8,0x10
403851f6:	010c5c13          	srli	s8,s8,0x10
403851fa:	8562                	mv	a0,s8
403851fc:	9782                	jalr	a5
403851fe:	00154c83          	lbu	s9,1(a0)
40385202:	00054783          	lbu	a5,0(a0)
40385206:	044b5703          	lhu	a4,68(s6)
4038520a:	0ca2                	slli	s9,s9,0x8
4038520c:	00fcecb3          	or	s9,s9,a5
40385210:	07971663          	bne	a4,s9,4038527c <r_lld_con_tx_prog_new_packet_hack+0x3ba>
40385214:	f8042783          	lw	a5,-128(s0)
40385218:	8526                	mv	a0,s1
4038521a:	ca3a                	sw	a4,20(sp)
4038521c:	0bc7a783          	lw	a5,188(a5)
40385220:	9782                	jalr	a5
40385222:	00054783          	lbu	a5,0(a0)
40385226:	4752                	lw	a4,20(sp)
40385228:	05479a63          	bne	a5,s4,4038527c <r_lld_con_tx_prog_new_packet_hack+0x3ba>
4038522c:	07eb5783          	lhu	a5,126(s6)
40385230:	07cb5483          	lhu	s1,124(s6)
40385234:	94be                	add	s1,s1,a5
40385236:	072b5783          	lhu	a5,114(s6)
4038523a:	04a5                	addi	s1,s1,9
4038523c:	94be                	add	s1,s1,a5
4038523e:	f8042783          	lw	a5,-128(s0)
40385242:	04c2                	slli	s1,s1,0x10
40385244:	80c1                	srli	s1,s1,0x10
40385246:	0bc7a683          	lw	a3,188(a5)
4038524a:	00148793          	addi	a5,s1,1
4038524e:	8f99                	sub	a5,a5,a4
40385250:	07c2                	slli	a5,a5,0x10
40385252:	6721                	lui	a4,0x8
40385254:	83c1                	srli	a5,a5,0x10
40385256:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
40385258:	e8f764e3          	bltu	a4,a5,403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>
4038525c:	8562                	mv	a0,s8
4038525e:	9682                	jalr	a3
40385260:	0084d793          	srli	a5,s1,0x8
40385264:	00950023          	sb	s1,0(a0)
40385268:	00f500a3          	sb	a5,1(a0)
4038526c:	049b1223          	sh	s1,68(s6)
40385270:	bd85                	j	403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>
40385272:	478d                	li	a5,3
40385274:	b795                	j	403851d8 <r_lld_con_tx_prog_new_packet_hack+0x316>
40385276:	4789                	li	a5,2
40385278:	4999                	li	s3,6
4038527a:	bfb9                	j	403851d8 <r_lld_con_tx_prog_new_packet_hack+0x316>
4038527c:	3fce07b7          	lui	a5,0x3fce0
40385280:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
40385284:	02f05c63          	blez	a5,403852bc <r_lld_con_tx_prog_new_packet_hack+0x3fa>
40385288:	07eb5783          	lhu	a5,126(s6)
4038528c:	07cb5583          	lhu	a1,124(s6)
40385290:	8526                	mv	a0,s1
40385292:	95be                	add	a1,a1,a5
40385294:	f8042783          	lw	a5,-128(s0)
40385298:	ca2e                	sw	a1,20(sp)
4038529a:	0bc7a783          	lw	a5,188(a5)
4038529e:	9782                	jalr	a5
403852a0:	00054603          	lbu	a2,0(a0)
403852a4:	044b5783          	lhu	a5,68(s6)
403852a8:	046b4703          	lbu	a4,70(s6)
403852ac:	45d2                	lw	a1,20(sp)
403852ae:	86e6                	mv	a3,s9
403852b0:	0c818513          	addi	a0,gp,200 # 3fcb9ec8 <__c.1>
403852b4:	ffc7b097          	auipc	ra,0xffc7b
403852b8:	d8c080e7          	jalr	-628(ra) # 40000040 <esp_rom_printf>
403852bc:	f8cda783          	lw	a5,-116(s11)
403852c0:	4532                	lw	a0,12(sp)
403852c2:	7d47a783          	lw	a5,2004(a5)
403852c6:	9782                	jalr	a5
403852c8:	bd21                	j	403850e0 <r_lld_con_tx_prog_new_packet_hack+0x21e>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403aa276 <r_lld_llcp_rx_ind_handler_hack>:
403aa276:	7119                	addi	sp,sp,-128
403aa278:	d0da                	sw	s6,96(sp)
403aa27a:	3fce07b7          	lui	a5,0x3fce0
403aa27e:	00865b13          	srli	s6,a2,0x8
403aa282:	002b1713          	slli	a4,s6,0x2
403aa286:	cec78793          	addi	a5,a5,-788 # 3fcdfcec <llc_env>
403aa28a:	97ba                	add	a5,a5,a4
403aa28c:	d6ce                	sw	s3,108(sp)
403aa28e:	0007a983          	lw	s3,0(a5)
403aa292:	daa6                	sw	s1,116(sp)
403aa294:	d8ca                	sw	s2,112(sp)
403aa296:	d4d2                	sw	s4,104(sp)
403aa298:	d2d6                	sw	s5,100(sp)
403aa29a:	de86                	sw	ra,124(sp)
403aa29c:	dca2                	sw	s0,120(sp)
403aa29e:	cede                	sw	s7,92(sp)
403aa2a0:	84ae                	mv	s1,a1
403aa2a2:	8a32                	mv	s4,a2
403aa2a4:	895a                	mv	s2,s6
403aa2a6:	3fce0ab7          	lui	s5,0x3fce0
403aa2aa:	00099e63          	bnez	s3,403aa2c6 <r_lld_llcp_rx_ind_handler_hack+0x50>
403aa2ae:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
403aa2b2:	3fcc0637          	lui	a2,0x3fcc0
403aa2b6:	0fe00693          	li	a3,254
403aa2ba:	47dc                	lw	a5,12(a5)
403aa2bc:	e5c60613          	addi	a2,a2,-420 # 3fcbfe5c <__c.2+0x5e7c>
403aa2c0:	4581                	li	a1,0
403aa2c2:	855a                	mv	a0,s6
403aa2c4:	9782                	jalr	a5
403aa2c6:	3fce0437          	lui	s0,0x3fce0
403aa2ca:	f8c42783          	lw	a5,-116(s0) # 3fcdff8c <r_ip_funcs_p>
403aa2ce:	5c47a783          	lw	a5,1476(a5)
403aa2d2:	9782                	jalr	a5
403aa2d4:	8baa                	mv	s7,a0
403aa2d6:	1c098463          	beqz	s3,403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa2da:	0429d783          	lhu	a5,66(s3)
403aa2de:	0407f793          	andi	a5,a5,64
403aa2e2:	1a079e63          	bnez	a5,403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa2e6:	448c                	lw	a1,8(s1)
403aa2e8:	466d                	li	a2,27
403aa2ea:	0048                	addi	a0,sp,4
403aa2ec:	e42e80ef          	jal	4039292e <memcpy>
403aa2f0:	00414783          	lbu	a5,4(sp)
403aa2f4:	02200713          	li	a4,34
403aa2f8:	02f10023          	sb	a5,32(sp)
403aa2fc:	02f77663          	bgeu	a4,a5,403aa328 <r_lld_llcp_rx_ind_handler_hack+0xb2>
403aa300:	47e5                	li	a5,25
403aa302:	00f100a3          	sb	a5,1(sp)
403aa306:	0449c783          	lbu	a5,68(s3)
403aa30a:	470d                	li	a4,3
403aa30c:	8b8d                	andi	a5,a5,3
403aa30e:	18e78863          	beq	a5,a4,403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa312:	cb85                	beqz	a5,403aa342 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403aa314:	f8c42783          	lw	a5,-116(s0)
403aa318:	4605                	li	a2,1
403aa31a:	03d00593          	li	a1,61
403aa31e:	55c7a783          	lw	a5,1372(a5)
403aa322:	854a                	mv	a0,s2
403aa324:	9782                	jalr	a5
403aa326:	aaa5                	j	403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa328:	46b1                	li	a3,12
403aa32a:	02d787b3          	mul	a5,a5,a3
403aa32e:	0024c703          	lbu	a4,2(s1)
403aa332:	97de                	add	a5,a5,s7
403aa334:	0087d683          	lhu	a3,8(a5)
403aa338:	10e68863          	beq	a3,a4,403aa448 <r_lld_llcp_rx_ind_handler_hack+0x1d2>
403aa33c:	47e5                	li	a5,25
403aa33e:	00f100a3          	sb	a5,1(sp)
403aa342:	f80aa783          	lw	a5,-128(s5)
403aa346:	0f07a783          	lw	a5,240(a5)
403aa34a:	9782                	jalr	a5
403aa34c:	01854783          	lbu	a5,24(a0)
403aa350:	eb89                	bnez	a5,403aa362 <r_lld_llcp_rx_ind_handler_hack+0xec>
403aa352:	02014703          	lbu	a4,32(sp)
403aa356:	47d5                	li	a5,21
403aa358:	00e7f563          	bgeu	a5,a4,403aa362 <r_lld_llcp_rx_ind_handler_hack+0xec>
403aa35c:	47e5                	li	a5,25
403aa35e:	00f100a3          	sb	a5,1(sp)
403aa362:	00114783          	lbu	a5,1(sp)
403aa366:	1a079063          	bnez	a5,403aa506 <r_lld_llcp_rx_ind_handler_hack+0x290>
403aa36a:	02014583          	lbu	a1,32(sp)
403aa36e:	02200793          	li	a5,34
403aa372:	00b7fd63          	bgeu	a5,a1,403aa38c <r_lld_llcp_rx_ind_handler_hack+0x116>
403aa376:	f80aa783          	lw	a5,-128(s5)
403aa37a:	3fcc0637          	lui	a2,0x3fcc0
403aa37e:	19200693          	li	a3,402
403aa382:	47dc                	lw	a5,12(a5)
403aa384:	e5c60613          	addi	a2,a2,-420 # 3fcbfe5c <__c.2+0x5e7c>
403aa388:	8552                	mv	a0,s4
403aa38a:	9782                	jalr	a5
403aa38c:	f8c42783          	lw	a5,-116(s0)
403aa390:	6a05                	lui	s4,0x1
403aa392:	0004d603          	lhu	a2,0(s1)
403aa396:	97d2                	add	a5,a5,s4
403aa398:	8ec7a783          	lw	a5,-1812(a5)
403aa39c:	100c                	addi	a1,sp,32
403aa39e:	854a                	mv	a0,s2
403aa3a0:	9782                	jalr	a5
403aa3a2:	f8c42783          	lw	a5,-116(s0)
403aa3a6:	00a100a3          	sb	a0,1(sp)
403aa3aa:	02014503          	lbu	a0,32(sp)
403aa3ae:	97d2                	add	a5,a5,s4
403aa3b0:	8e87a783          	lw	a5,-1816(a5)
403aa3b4:	9782                	jalr	a5
403aa3b6:	00114703          	lbu	a4,1(sp)
403aa3ba:	87aa                	mv	a5,a0
403aa3bc:	e70d                	bnez	a4,403aa3e6 <r_lld_llcp_rx_ind_handler_hack+0x170>
403aa3be:	c505                	beqz	a0,403aa3e6 <r_lld_llcp_rx_ind_handler_hack+0x170>
403aa3c0:	0004d603          	lhu	a2,0(s1)
403aa3c4:	100c                	addi	a1,sp,32
403aa3c6:	854a                	mv	a0,s2
403aa3c8:	9782                	jalr	a5
403aa3ca:	f8c42783          	lw	a5,-116(s0)
403aa3ce:	0004d683          	lhu	a3,0(s1)
403aa3d2:	00a100a3          	sb	a0,1(sp)
403aa3d6:	97d2                	add	a5,a5,s4
403aa3d8:	8f07a783          	lw	a5,-1808(a5)
403aa3dc:	1010                	addi	a2,sp,32
403aa3de:	85ca                	mv	a1,s2
403aa3e0:	00110513          	addi	a0,sp,1
403aa3e4:	9782                	jalr	a5
403aa3e6:	02014603          	lbu	a2,32(sp)
403aa3ea:	4699                	li	a3,6
403aa3ec:	00114703          	lbu	a4,1(sp)
403aa3f0:	f8c42783          	lw	a5,-116(s0)
403aa3f4:	02d61463          	bne	a2,a3,403aa41c <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aa3f8:	e315                	bnez	a4,403aa41c <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aa3fa:	0429d703          	lhu	a4,66(s3)
403aa3fe:	8b05                	andi	a4,a4,1
403aa400:	ef11                	bnez	a4,403aa41c <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aa402:	6705                	lui	a4,0x1
403aa404:	97ba                	add	a5,a5,a4
403aa406:	9107a783          	lw	a5,-1776(a5)
403aa40a:	9782                	jalr	a5
403aa40c:	00055783          	lhu	a5,0(a0)
403aa410:	4705                	li	a4,1
403aa412:	01671733          	sll	a4,a4,s6
403aa416:	8fd9                	or	a5,a5,a4
403aa418:	00f51023          	sh	a5,0(a0)
403aa41c:	00114583          	lbu	a1,1(sp)
403aa420:	02800713          	li	a4,40
403aa424:	f8c42783          	lw	a5,-116(s0)
403aa428:	0ee58f63          	beq	a1,a4,403aa526 <r_lld_llcp_rx_ind_handler_hack+0x2b0>
403aa42c:	03d00713          	li	a4,61
403aa430:	0ee58b63          	beq	a1,a4,403aa526 <r_lld_llcp_rx_ind_handler_hack+0x2b0>
403aa434:	c5ad                	beqz	a1,403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa436:	862e                	mv	a2,a1
403aa438:	5bc7a783          	lw	a5,1468(a5)
403aa43c:	02014583          	lbu	a1,32(sp)
403aa440:	4681                	li	a3,0
403aa442:	854a                	mv	a0,s2
403aa444:	9782                	jalr	a5
403aa446:	a8a1                	j	403aa49e <r_lld_llcp_rx_ind_handler_hack+0x228>
403aa448:	03000713          	li	a4,48
403aa44c:	00e11123          	sh	a4,2(sp)
403aa450:	3fce0737          	lui	a4,0x3fce0
403aa454:	f8872703          	lw	a4,-120(a4) # 3fcdff88 <r_modules_funcs_p>
403aa458:	00210613          	addi	a2,sp,2
403aa45c:	004c                	addi	a1,sp,4
403aa45e:	01872803          	lw	a6,24(a4)
403aa462:	43d8                	lw	a4,4(a5)
403aa464:	1008                	addi	a0,sp,32
403aa466:	9802                	jalr	a6
403aa468:	c111                	beqz	a0,403aa46c <r_lld_llcp_rx_ind_handler_hack+0x1f6>
403aa46a:	4579                	li	a0,30
403aa46c:	0449c703          	lbu	a4,68(s3)
403aa470:	00a100a3          	sb	a0,1(sp)
403aa474:	4789                	li	a5,2
403aa476:	8b0d                	andi	a4,a4,3
403aa478:	ecf705e3          	beq	a4,a5,403aa342 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403aa47c:	468d                	li	a3,3
403aa47e:	02014783          	lbu	a5,32(sp)
403aa482:	06d70a63          	beq	a4,a3,403aa4f6 <r_lld_llcp_rx_ind_handler_hack+0x280>
403aa486:	4685                	li	a3,1
403aa488:	04d70d63          	beq	a4,a3,403aa4e2 <r_lld_llcp_rx_ind_handler_hack+0x26c>
403aa48c:	4731                	li	a4,12
403aa48e:	02e787b3          	mul	a5,a5,a4
403aa492:	97de                	add	a5,a5,s7
403aa494:	00a7c783          	lbu	a5,10(a5)
403aa498:	8b85                	andi	a5,a5,1
403aa49a:	ea0794e3          	bnez	a5,403aa342 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403aa49e:	f8c42783          	lw	a5,-116(s0)
403aa4a2:	448c                	lw	a1,8(s1)
403aa4a4:	0044d503          	lhu	a0,4(s1)
403aa4a8:	1047a783          	lw	a5,260(a5)
403aa4ac:	9782                	jalr	a5
403aa4ae:	f80aa783          	lw	a5,-128(s5)
403aa4b2:	0f07a783          	lw	a5,240(a5)
403aa4b6:	9782                	jalr	a5
403aa4b8:	02054783          	lbu	a5,32(a0)
403aa4bc:	c799                	beqz	a5,403aa4ca <r_lld_llcp_rx_ind_handler_hack+0x254>
403aa4be:	f8c42783          	lw	a5,-116(s0)
403aa4c2:	854a                	mv	a0,s2
403aa4c4:	6107a783          	lw	a5,1552(a5)
403aa4c8:	9782                	jalr	a5
403aa4ca:	50f6                	lw	ra,124(sp)
403aa4cc:	5466                	lw	s0,120(sp)
403aa4ce:	54d6                	lw	s1,116(sp)
403aa4d0:	5946                	lw	s2,112(sp)
403aa4d2:	59b6                	lw	s3,108(sp)
403aa4d4:	5a26                	lw	s4,104(sp)
403aa4d6:	5a96                	lw	s5,100(sp)
403aa4d8:	5b06                	lw	s6,96(sp)
403aa4da:	4bf6                	lw	s7,92(sp)
403aa4dc:	4501                	li	a0,0
403aa4de:	6109                	addi	sp,sp,128
403aa4e0:	8082                	ret
403aa4e2:	4731                	li	a4,12
403aa4e4:	02e787b3          	mul	a5,a5,a4
403aa4e8:	97de                	add	a5,a5,s7
403aa4ea:	00a7c783          	lbu	a5,10(a5)
403aa4ee:	8b91                	andi	a5,a5,4
403aa4f0:	e40799e3          	bnez	a5,403aa342 <r_lld_llcp_rx_ind_handler_hack+0xcc>
403aa4f4:	b505                	j	403aa314 <r_lld_llcp_rx_ind_handler_hack+0x9e>
403aa4f6:	4731                	li	a4,12
403aa4f8:	02e787b3          	mul	a5,a5,a4
403aa4fc:	9bbe                	add	s7,s7,a5
403aa4fe:	00abc783          	lbu	a5,10(s7)
403aa502:	8ba1                	andi	a5,a5,8
403aa504:	bf59                	j	403aa49a <r_lld_llcp_rx_ind_handler_hack+0x224>
403aa506:	46e5                	li	a3,25
403aa508:	f8c42703          	lw	a4,-116(s0)
403aa50c:	f0d798e3          	bne	a5,a3,403aa41c <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aa510:	5c072783          	lw	a5,1472(a4)
403aa514:	0004d603          	lhu	a2,0(s1)
403aa518:	02014583          	lbu	a1,32(sp)
403aa51c:	854a                	mv	a0,s2
403aa51e:	9782                	jalr	a5
403aa520:	00a100a3          	sb	a0,1(sp)
403aa524:	bde5                	j	403aa41c <r_lld_llcp_rx_ind_handler_hack+0x1a6>
403aa526:	55c7a783          	lw	a5,1372(a5)
403aa52a:	4605                	li	a2,1
403aa52c:	bbdd                	j	403aa322 <r_lld_llcp_rx_ind_handler_hack+0xac>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403aa608 <r_llc_llcp_tx_check_hack>:
403aa608:	3fce07b7          	lui	a5,0x3fce0
403aa60c:	00251713          	slli	a4,a0,0x2
403aa610:	cec78793          	addi	a5,a5,-788 # 3fcdfcec <llc_env>
403aa614:	7179                	addi	sp,sp,-48
403aa616:	97ba                	add	a5,a5,a4
403aa618:	d226                	sw	s1,36(sp)
403aa61a:	4384                	lw	s1,0(a5)
403aa61c:	d606                	sw	ra,44(sp)
403aa61e:	d422                	sw	s0,40(sp)
403aa620:	0424d783          	lhu	a5,66(s1)
403aa624:	d04a                	sw	s2,32(sp)
403aa626:	ce4e                	sw	s3,28(sp)
403aa628:	cc52                	sw	s4,24(sp)
403aa62a:	ca56                	sw	s5,20(sp)
403aa62c:	c85a                	sw	s6,16(sp)
403aa62e:	8b89                	andi	a5,a5,2
403aa630:	eb8d                	bnez	a5,403aa662 <r_llc_llcp_tx_check_hack+0x5a>
403aa632:	3fcc57b7          	lui	a5,0x3fcc5
403aa636:	ca478713          	addi	a4,a5,-860 # 3fcc4ca4 <llc_enc_state>
403aa63a:	00275803          	lhu	a6,2(a4)
403aa63e:	5480                	lw	s0,40(s1)
403aa640:	3fcc3637          	lui	a2,0x3fcc3
403aa644:	40a856b3          	sra	a3,a6,a0
403aa648:	89aa                	mv	s3,a0
403aa64a:	8a85                	andi	a3,a3,1
403aa64c:	4a05                	li	s4,1
403aa64e:	ca478513          	addi	a0,a5,-860
403aa652:	99860613          	addi	a2,a2,-1640 # 3fcc2998 <llcp_pdu_handler>
403aa656:	48b1                	li	a7,12
403aa658:	4309                	li	t1,2
403aa65a:	4e0d                	li	t3,3
403aa65c:	4e85                	li	t4,1
403aa65e:	4f19                	li	t5,6
403aa660:	e819                	bnez	s0,403aa676 <r_llc_llcp_tx_check_hack+0x6e>
403aa662:	50b2                	lw	ra,44(sp)
403aa664:	5422                	lw	s0,40(sp)
403aa666:	5492                	lw	s1,36(sp)
403aa668:	5902                	lw	s2,32(sp)
403aa66a:	49f2                	lw	s3,28(sp)
403aa66c:	4a62                	lw	s4,24(sp)
403aa66e:	4ad2                	lw	s5,20(sp)
403aa670:	4b42                	lw	s6,16(sp)
403aa672:	6145                	addi	sp,sp,48
403aa674:	8082                	ret
403aa676:	00944583          	lbu	a1,9(s0)
403aa67a:	0444c703          	lbu	a4,68(s1)
403aa67e:	031587b3          	mul	a5,a1,a7
403aa682:	8709                	srai	a4,a4,0x2
403aa684:	8b0d                	andi	a4,a4,3
403aa686:	97b2                	add	a5,a5,a2
403aa688:	00a7c783          	lbu	a5,10(a5)
403aa68c:	0a670c63          	beq	a4,t1,403aa744 <r_llc_llcp_tx_check_hack+0x13c>
403aa690:	0bc70c63          	beq	a4,t3,403aa748 <r_llc_llcp_tx_check_hack+0x140>
403aa694:	0bd70663          	beq	a4,t4,403aa740 <r_llc_llcp_tx_check_hack+0x138>
403aa698:	8b85                	andi	a5,a5,1
403aa69a:	cacd                	beqz	a3,403aa74c <r_llc_llcp_tx_check_hack+0x144>
403aa69c:	0be59963          	bne	a1,t5,403aa74e <r_llc_llcp_tx_check_hack+0x146>
403aa6a0:	c7dd                	beqz	a5,403aa74e <r_llc_llcp_tx_check_hack+0x146>
403aa6a2:	4785                	li	a5,1
403aa6a4:	013797b3          	sll	a5,a5,s3
403aa6a8:	fff7c793          	not	a5,a5
403aa6ac:	00f877b3          	and	a5,a6,a5
403aa6b0:	00f51123          	sh	a5,2(a0)
403aa6b4:	3fce0ab7          	lui	s5,0x3fce0
403aa6b8:	f8caa783          	lw	a5,-116(s5) # 3fcdff8c <r_ip_funcs_p>
403aa6bc:	3fce0b37          	lui	s6,0x3fce0
403aa6c0:	0f47a783          	lw	a5,244(a5)
403aa6c4:	9782                	jalr	a5
403aa6c6:	892a                	mv	s2,a0
403aa6c8:	e919                	bnez	a0,403aa6de <r_llc_llcp_tx_check_hack+0xd6>
403aa6ca:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
403aa6ce:	3fcc05b7          	lui	a1,0x3fcc0
403aa6d2:	3a500613          	li	a2,933
403aa6d6:	479c                	lw	a5,8(a5)
403aa6d8:	e5c58593          	addi	a1,a1,-420 # 3fcbfe5c <__c.2+0x5e7c>
403aa6dc:	9782                	jalr	a5
403aa6de:	f80b2783          	lw	a5,-128(s6)
403aa6e2:	00844603          	lbu	a2,8(s0)
403aa6e6:	00495503          	lhu	a0,4(s2)
403aa6ea:	0bc7a783          	lw	a5,188(a5)
403aa6ee:	c632                	sw	a2,12(sp)
403aa6f0:	9782                	jalr	a5
403aa6f2:	4632                	lw	a2,12(sp)
403aa6f4:	00940593          	addi	a1,s0,9
403aa6f8:	a36e80ef          	jal	4039292e <memcpy>
403aa6fc:	00844783          	lbu	a5,8(s0)
403aa700:	85ca                	mv	a1,s2
403aa702:	854e                	mv	a0,s3
403aa704:	00f90323          	sb	a5,6(s2)
403aa708:	0424d783          	lhu	a5,66(s1)
403aa70c:	0027e793          	ori	a5,a5,2
403aa710:	04f49123          	sh	a5,66(s1)
403aa714:	f8caa783          	lw	a5,-116(s5)
403aa718:	3687a783          	lw	a5,872(a5)
403aa71c:	9782                	jalr	a5
403aa71e:	c91d                	beqz	a0,403aa754 <r_llc_llcp_tx_check_hack+0x14c>
403aa720:	f8caa783          	lw	a5,-116(s5)
403aa724:	5422                	lw	s0,40(sp)
403aa726:	00495503          	lhu	a0,4(s2)
403aa72a:	50b2                	lw	ra,44(sp)
403aa72c:	5492                	lw	s1,36(sp)
403aa72e:	5902                	lw	s2,32(sp)
403aa730:	49f2                	lw	s3,28(sp)
403aa732:	4a62                	lw	s4,24(sp)
403aa734:	4ad2                	lw	s5,20(sp)
403aa736:	4b42                	lw	s6,16(sp)
403aa738:	0f87a783          	lw	a5,248(a5)
403aa73c:	6145                	addi	sp,sp,48
403aa73e:	8782                	jr	a5
403aa740:	8389                	srli	a5,a5,0x2
403aa742:	bf99                	j	403aa698 <r_llc_llcp_tx_check_hack+0x90>
403aa744:	8385                	srli	a5,a5,0x1
403aa746:	bf89                	j	403aa698 <r_llc_llcp_tx_check_hack+0x90>
403aa748:	838d                	srli	a5,a5,0x3
403aa74a:	b7b9                	j	403aa698 <r_llc_llcp_tx_check_hack+0x90>
403aa74c:	f7a5                	bnez	a5,403aa6b4 <r_llc_llcp_tx_check_hack+0xac>
403aa74e:	4000                	lw	s0,0(s0)
403aa750:	4a01                	li	s4,0
403aa752:	b739                	j	403aa660 <r_llc_llcp_tx_check_hack+0x58>
403aa754:	f00a17e3          	bnez	s4,403aa662 <r_llc_llcp_tx_check_hack+0x5a>
403aa758:	3fce0937          	lui	s2,0x3fce0
403aa75c:	f8892783          	lw	a5,-120(s2) # 3fcdff88 <r_modules_funcs_p>
403aa760:	02848493          	addi	s1,s1,40
403aa764:	85a2                	mv	a1,s0
403aa766:	4fdc                	lw	a5,28(a5)
403aa768:	8526                	mv	a0,s1
403aa76a:	9782                	jalr	a5
403aa76c:	f8892783          	lw	a5,-120(s2)
403aa770:	85a2                	mv	a1,s0
403aa772:	5422                	lw	s0,40(sp)
403aa774:	50b2                	lw	ra,44(sp)
403aa776:	5902                	lw	s2,32(sp)
403aa778:	49f2                	lw	s3,28(sp)
403aa77a:	4a62                	lw	s4,24(sp)
403aa77c:	4ad2                	lw	s5,20(sp)
403aa77e:	4b42                	lw	s6,16(sp)
403aa780:	47fc                	lw	a5,76(a5)
403aa782:	8526                	mv	a0,s1
403aa784:	5492                	lw	s1,36(sp)
403aa786:	6145                	addi	sp,sp,48
403aa788:	8782                	jr	a5

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

4038124a <__wrap_r_lld_llcp_rx_ind_handler_hack>:
4038124a:	3fcc57b7          	lui	a5,0x3fcc5
4038124e:	1101                	addi	sp,sp,-32
40381250:	bec7a783          	lw	a5,-1044(a5) # 3fcc4bec <active>
40381254:	cc22                	sw	s0,24(sp)
40381256:	ce06                	sw	ra,28(sp)
40381258:	ca26                	sw	s1,20(sp)
4038125a:	df550713          	addi	a4,a0,-523
4038125e:	842e                	mv	s0,a1
40381260:	ef4d                	bnez	a4,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381262:	cfc5                	beqz	a5,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381264:	8501a783          	lw	a5,-1968(gp) # 3fcb9650 <owner>
40381268:	00865713          	srli	a4,a2,0x8
4038126c:	0af71763          	bne	a4,a5,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381270:	c5cd                	beqz	a1,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381272:	0025c483          	lbu	s1,2(a1)
40381276:	c0d5                	beqz	s1,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381278:	458c                	lw	a1,8(a1)
4038127a:	0005c783          	lbu	a5,0(a1)
4038127e:	fe078713          	addi	a4,a5,-32
40381282:	e701                	bnez	a4,4038128a <__wrap_r_lld_llcp_rx_ind_handler_hack+0x40>
40381284:	ff748713          	addi	a4,s1,-9
40381288:	c705                	beqz	a4,403812b0 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x66>
4038128a:	fde78713          	addi	a4,a5,-34
4038128e:	e701                	bnez	a4,40381296 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x4c>
40381290:	ffc48713          	addi	a4,s1,-4
40381294:	cf11                	beqz	a4,403812b0 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x66>
40381296:	ff978813          	addi	a6,a5,-7
4038129a:	ffe48713          	addi	a4,s1,-2
4038129e:	06081363          	bnez	a6,40381304 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xba>
403812a2:	e32d                	bnez	a4,40381304 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xba>
403812a4:	0015c783          	lbu	a5,1(a1)
403812a8:	1785                	addi	a5,a5,-31
403812aa:	0fd7f793          	andi	a5,a5,253
403812ae:	e7b5                	bnez	a5,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
403812b0:	3fcc4537          	lui	a0,0x3fcc4
403812b4:	8626                	mv	a2,s1
403812b6:	74050513          	addi	a0,a0,1856 # 3fcc4740 <reply+0x8>
403812ba:	c62e                	sw	a1,12(sp)
403812bc:	672110ef          	jal	4039292e <memcpy>
403812c0:	00044703          	lbu	a4,0(s0)
403812c4:	00144783          	lbu	a5,1(s0)
403812c8:	07a2                	slli	a5,a5,0x8
403812ca:	97ba                	add	a5,a5,a4
403812cc:	3fcc4737          	lui	a4,0x3fcc4
403812d0:	73870713          	addi	a4,a4,1848 # 3fcc4738 <reply>
403812d4:	c35c                	sw	a5,4(a4)
403812d6:	0330000f          	fence	rw,rw
403812da:	3fce07b7          	lui	a5,0x3fce0
403812de:	c304                	sw	s1,0(a4)
403812e0:	f8c7a703          	lw	a4,-116(a5) # 3fcdff8c <r_ip_funcs_p>
403812e4:	00444503          	lbu	a0,4(s0)
403812e8:	00544783          	lbu	a5,5(s0)
403812ec:	45b2                	lw	a1,12(sp)
403812ee:	10472703          	lw	a4,260(a4)
403812f2:	07a2                	slli	a5,a5,0x8
403812f4:	953e                	add	a0,a0,a5
403812f6:	9702                	jalr	a4
403812f8:	40f2                	lw	ra,28(sp)
403812fa:	4462                	lw	s0,24(sp)
403812fc:	44d2                	lw	s1,20(sp)
403812fe:	4501                	li	a0,0
40381300:	6105                	addi	sp,sp,32
40381302:	8082                	ret
40381304:	fef78813          	addi	a6,a5,-17
40381308:	00081663          	bnez	a6,40381314 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xca>
4038130c:	ffd48813          	addi	a6,s1,-3
40381310:	f8080ae3          	beqz	a6,403812a4 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x5a>
40381314:	17cd                	addi	a5,a5,-13
40381316:	e391                	bnez	a5,4038131a <__wrap_r_lld_llcp_rx_ind_handler_hack+0xd0>
40381318:	df41                	beqz	a4,403812b0 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x66>
4038131a:	85a2                	mv	a1,s0
4038131c:	4462                	lw	s0,24(sp)
4038131e:	40f2                	lw	ra,28(sp)
40381320:	44d2                	lw	s1,20(sp)
40381322:	6105                	addi	sp,sp,32
40381324:	7532806f          	j	403aa276 <r_lld_llcp_rx_ind_handler_hack>
