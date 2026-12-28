
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40030df6 <r_sch_prog_push>:
40030df6:	7179                	addi	sp,sp,-48
40030df8:	d04a                	sw	s2,32(sp)
40030dfa:	3fce0937          	lui	s2,0x3fce0
40030dfe:	aa090793          	addi	a5,s2,-1376 # 3fcdfaa0 <sch_prog_env>
40030e02:	d226                	sw	s1,36(sp)
40030e04:	ce4e                	sw	s3,28(sp)
40030e06:	ca56                	sw	s5,20(sp)
40030e08:	c85a                	sw	s6,16(sp)
40030e0a:	d606                	sw	ra,44(sp)
40030e0c:	d422                	sw	s0,40(sp)
40030e0e:	cc52                	sw	s4,24(sp)
40030e10:	c65e                	sw	s7,12(sp)
40030e12:	1017c403          	lbu	s0,257(a5)
40030e16:	1007cb83          	lbu	s7,256(a5)
40030e1a:	4158                	lw	a4,4(a0)
40030e1c:	fff40b13          	addi	s6,s0,-1
40030e20:	00fb7b13          	andi	s6,s6,15
40030e24:	0b12                	slli	s6,s6,0x4
40030e26:	97da                	add	a5,a5,s6
40030e28:	41740bb3          	sub	s7,s0,s7
40030e2c:	439c                	lw	a5,0(a5)
40030e2e:	00fbfb93          	andi	s7,s7,15
40030e32:	00ebb993          	sltiu	s3,s7,14
40030e36:	84aa                	mv	s1,a0
40030e38:	0019c993          	xori	s3,s3,1
40030e3c:	aa090913          	addi	s2,s2,-1376
40030e40:	3fce0ab7          	lui	s5,0x3fce0
40030e44:	00f71d63          	bne	a4,a5,40030e5e <r_sch_prog_push+0x68>
40030e48:	f80aa783          	lw	a5,-128(s5) # 3fcdff80 <r_plf_funcs_p>
40030e4c:	3ff1b5b7          	lui	a1,0x3ff1b
40030e50:	22b00613          	li	a2,555
40030e54:	479c                	lw	a5,8(a5)
40030e56:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030e5a:	4501                	li	a0,0
40030e5c:	9782                	jalr	a5
40030e5e:	f80aa783          	lw	a5,-128(s5)
40030e62:	4501                	li	a0,0
40030e64:	00441a13          	slli	s4,s0,0x4
40030e68:	0bc7a783          	lw	a5,188(a5)
40030e6c:	9782                	jalr	a5
40030e6e:	9552                	add	a0,a0,s4
40030e70:	00055783          	lhu	a5,0(a0)
40030e74:	4705                	li	a4,1
40030e76:	838d                	srli	a5,a5,0x3
40030e78:	8b9d                	andi	a5,a5,7
40030e7a:	20e79063          	bne	a5,a4,4003107a <r_sch_prog_push+0x284>
40030e7e:	f80aa783          	lw	a5,-128(s5)
40030e82:	10094503          	lbu	a0,256(s2)
40030e86:	3ff1b637          	lui	a2,0x3ff1b
40030e8a:	47dc                	lw	a5,12(a5)
40030e8c:	23000693          	li	a3,560
40030e90:	54060613          	addi	a2,a2,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030e94:	85a2                	mv	a1,s0
40030e96:	9782                	jalr	a5
40030e98:	47b5                	li	a5,13
40030e9a:	0577f963          	bgeu	a5,s7,40030eec <r_sch_prog_push+0xf6>
40030e9e:	f80aa783          	lw	a5,-128(s5)
40030ea2:	4501                	li	a0,0
40030ea4:	0107ab83          	lw	s7,16(a5)
40030ea8:	0bc7a783          	lw	a5,188(a5)
40030eac:	9782                	jalr	a5
40030eae:	ffe40793          	addi	a5,s0,-2
40030eb2:	8bbd                	andi	a5,a5,15
40030eb4:	0792                	slli	a5,a5,0x4
40030eb6:	953e                	add	a0,a0,a5
40030eb8:	f80aa783          	lw	a5,-128(s5)
40030ebc:	00055503          	lhu	a0,0(a0)
40030ec0:	0bc7a783          	lw	a5,188(a5)
40030ec4:	01051413          	slli	s0,a0,0x10
40030ec8:	4501                	li	a0,0
40030eca:	9782                	jalr	a5
40030ecc:	955a                	add	a0,a0,s6
40030ece:	00055583          	lhu	a1,0(a0)
40030ed2:	8041                	srli	s0,s0,0x10
40030ed4:	40345513          	srai	a0,s0,0x3
40030ed8:	818d                	srli	a1,a1,0x3
40030eda:	3ff1b637          	lui	a2,0x3ff1b
40030ede:	23300693          	li	a3,563
40030ee2:	54060613          	addi	a2,a2,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030ee6:	899d                	andi	a1,a1,7
40030ee8:	891d                	andi	a0,a0,7
40030eea:	9b82                	jalr	s7
40030eec:	40dc                	lw	a5,4(s1)
40030eee:	4894                	lw	a3,16(s1)
40030ef0:	01490733          	add	a4,s2,s4
40030ef4:	c31c                	sw	a5,0(a4)
40030ef6:	01079413          	slli	s0,a5,0x10
40030efa:	f80aa783          	lw	a5,-128(s5)
40030efe:	c714                	sw	a3,8(a4)
40030f00:	4094                	lw	a3,0(s1)
40030f02:	0bc7a783          	lw	a5,188(a5)
40030f06:	4501                	li	a0,0
40030f08:	c354                	sw	a3,4(a4)
40030f0a:	4685                	li	a3,1
40030f0c:	00d70623          	sb	a3,12(a4)
40030f10:	9782                	jalr	a5
40030f12:	002a0793          	addi	a5,s4,2
40030f16:	953e                	add	a0,a0,a5
40030f18:	8041                	srli	s0,s0,0x10
40030f1a:	00851023          	sh	s0,0(a0)
40030f1e:	0064d403          	lhu	s0,6(s1)
40030f22:	6785                	lui	a5,0x1
40030f24:	17fd                	addi	a5,a5,-1 # fff <RvExcFrameSize+0xf6f>
40030f26:	8c7d                	and	s0,s0,a5
40030f28:	f80aa783          	lw	a5,-128(s5)
40030f2c:	4501                	li	a0,0
40030f2e:	0bc7a783          	lw	a5,188(a5)
40030f32:	9782                	jalr	a5
40030f34:	004a0793          	addi	a5,s4,4
40030f38:	4498                	lw	a4,8(s1)
40030f3a:	953e                	add	a0,a0,a5
40030f3c:	00851023          	sh	s0,0(a0)
40030f40:	27000793          	li	a5,624
40030f44:	00e7fd63          	bgeu	a5,a4,40030f5e <r_sch_prog_push+0x168>
40030f48:	f80aa783          	lw	a5,-128(s5)
40030f4c:	3ff1b5b7          	lui	a1,0x3ff1b
40030f50:	23e00613          	li	a2,574
40030f54:	479c                	lw	a5,8(a5)
40030f56:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030f5a:	4501                	li	a0,0
40030f5c:	9782                	jalr	a5
40030f5e:	449c                	lw	a5,8(s1)
40030f60:	27000413          	li	s0,624
40030f64:	8c1d                	sub	s0,s0,a5
40030f66:	0442                	slli	s0,s0,0x10
40030f68:	8041                	srli	s0,s0,0x10
40030f6a:	c0047793          	andi	a5,s0,-1024
40030f6e:	cf81                	beqz	a5,40030f86 <r_sch_prog_push+0x190>
40030f70:	f80aa783          	lw	a5,-128(s5)
40030f74:	3ff1b5b7          	lui	a1,0x3ff1b
40030f78:	1f700613          	li	a2,503
40030f7c:	479c                	lw	a5,8(a5)
40030f7e:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030f82:	4501                	li	a0,0
40030f84:	9782                	jalr	a5
40030f86:	f80aa783          	lw	a5,-128(s5)
40030f8a:	4501                	li	a0,0
40030f8c:	00aa0b13          	addi	s6,s4,10
40030f90:	0bc7a783          	lw	a5,188(a5)
40030f94:	9782                	jalr	a5
40030f96:	006a0793          	addi	a5,s4,6
40030f9a:	953e                	add	a0,a0,a5
40030f9c:	44dc                	lw	a5,12(s1)
40030f9e:	00851023          	sh	s0,0(a0)
40030fa2:	6721                	lui	a4,0x8
40030fa4:	0ee7ea63          	bltu	a5,a4,40031098 <r_sch_prog_push+0x2a2>
40030fa8:	27178793          	addi	a5,a5,625
40030fac:	27100413          	li	s0,625
40030fb0:	0287d433          	divu	s0,a5,s0
40030fb4:	01041793          	slli	a5,s0,0x10
40030fb8:	0007dd63          	bgez	a5,40030fd2 <r_sch_prog_push+0x1dc>
40030fbc:	f80aa783          	lw	a5,-128(s5)
40030fc0:	3ff1b5b7          	lui	a1,0x3ff1b
40030fc4:	24900613          	li	a2,585
40030fc8:	479c                	lw	a5,8(a5)
40030fca:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030fce:	4501                	li	a0,0
40030fd0:	9782                	jalr	a5
40030fd2:	f80aa783          	lw	a5,-128(s5)
40030fd6:	4501                	li	a0,0
40030fd8:	0bc7a783          	lw	a5,188(a5)
40030fdc:	9782                	jalr	a5
40030fde:	77e1                	lui	a5,0xffff8
40030fe0:	8c5d                	or	s0,s0,a5
40030fe2:	0442                	slli	s0,s0,0x10
40030fe4:	955a                	add	a0,a0,s6
40030fe6:	8041                	srli	s0,s0,0x10
40030fe8:	00851023          	sh	s0,0(a0)
40030fec:	0164c783          	lbu	a5,22(s1)
40030ff0:	477d                	li	a4,31
40030ff2:	00f77363          	bgeu	a4,a5,40030ff8 <r_sch_prog_push+0x202>
40030ff6:	47fd                	li	a5,31
40030ff8:	0ff7f413          	zext.b	s0,a5
40030ffc:	0154c783          	lbu	a5,21(s1)
40031000:	477d                	li	a4,31
40031002:	0422                	slli	s0,s0,0x8
40031004:	00f77363          	bgeu	a4,a5,4003100a <r_sch_prog_push+0x214>
40031008:	47fd                	li	a5,31
4003100a:	0ff7f793          	zext.b	a5,a5
4003100e:	8c5d                	or	s0,s0,a5
40031010:	f80aa783          	lw	a5,-128(s5)
40031014:	4501                	li	a0,0
40031016:	0442                	slli	s0,s0,0x10
40031018:	0bc7a783          	lw	a5,188(a5) # ffff80bc <SPIMEM0+0x9fff50bc>
4003101c:	8441                	srai	s0,s0,0x10
4003101e:	0a31                	addi	s4,s4,12
40031020:	9782                	jalr	a5
40031022:	3fce07b7          	lui	a5,0x3fce0
40031026:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4003102a:	0442                	slli	s0,s0,0x10
4003102c:	9a2a                	add	s4,s4,a0
4003102e:	7a87a783          	lw	a5,1960(a5)
40031032:	8041                	srli	s0,s0,0x10
40031034:	008a1023          	sh	s0,0(s4)
40031038:	8526                	mv	a0,s1
4003103a:	85ce                	mv	a1,s3
4003103c:	9782                	jalr	a5
4003103e:	10194783          	lbu	a5,257(s2)
40031042:	5422                	lw	s0,40(sp)
40031044:	50b2                	lw	ra,44(sp)
40031046:	0785                	addi	a5,a5,1
40031048:	8bbd                	andi	a5,a5,15
4003104a:	10f900a3          	sb	a5,257(s2)
4003104e:	10294783          	lbu	a5,258(s2)
40031052:	5492                	lw	s1,36(sp)
40031054:	49f2                	lw	s3,28(sp)
40031056:	0785                	addi	a5,a5,1
40031058:	10f90123          	sb	a5,258(s2)
4003105c:	3fce07b7          	lui	a5,0x3fce0
40031060:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40031064:	5902                	lw	s2,32(sp)
40031066:	4a62                	lw	s4,24(sp)
40031068:	4ad2                	lw	s5,20(sp)
4003106a:	4b42                	lw	s6,16(sp)
4003106c:	4bb2                	lw	s7,12(sp)
4003106e:	2b47a303          	lw	t1,692(a5)
40031072:	20000513          	li	a0,512
40031076:	6145                	addi	sp,sp,48
40031078:	8302                	jr	t1
4003107a:	f80aa783          	lw	a5,-128(s5)
4003107e:	4501                	li	a0,0
40031080:	0bc7a783          	lw	a5,188(a5)
40031084:	9782                	jalr	a5
40031086:	9552                	add	a0,a0,s4
40031088:	00055783          	lhu	a5,0(a0)
4003108c:	4709                	li	a4,2
4003108e:	838d                	srli	a5,a5,0x3
40031090:	8b9d                	andi	a5,a5,7
40031092:	e0e793e3          	bne	a5,a4,40030e98 <r_sch_prog_push+0xa2>
40031096:	b3e5                	j	40030e7e <r_sch_prog_push+0x88>
40031098:	00178413          	addi	s0,a5,1
4003109c:	f80aa783          	lw	a5,-128(s5)
400310a0:	8005                	srli	s0,s0,0x1
400310a2:	4501                	li	a0,0
400310a4:	0bc7a783          	lw	a5,188(a5)
400310a8:	0442                	slli	s0,s0,0x10
400310aa:	8041                	srli	s0,s0,0x10
400310ac:	9782                	jalr	a5
400310ae:	955a                	add	a0,a0,s6
400310b0:	bf25                	j	40030fe8 <r_sch_prog_push+0x1f2>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40030824 <r_sch_prog_rx_isr>:
40030824:	1101                	addi	sp,sp,-32
40030826:	c84a                	sw	s2,16(sp)
40030828:	3fce0937          	lui	s2,0x3fce0
4003082c:	cc22                	sw	s0,24(sp)
4003082e:	ca26                	sw	s1,20(sp)
40030830:	ce06                	sw	ra,28(sp)
40030832:	c64e                	sw	s3,12(sp)
40030834:	aa090793          	addi	a5,s2,-1376 # 3fcdfaa0 <sch_prog_env>
40030838:	3fce04b7          	lui	s1,0x3fce0
4003083c:	1007c983          	lbu	s3,256(a5)
40030840:	f804a783          	lw	a5,-128(s1) # 3fcdff80 <r_plf_funcs_p>
40030844:	4501                	li	a0,0
40030846:	0992                	slli	s3,s3,0x4
40030848:	0bc7a783          	lw	a5,188(a5)
4003084c:	aa090413          	addi	s0,s2,-1376
40030850:	9782                	jalr	a5
40030852:	954e                	add	a0,a0,s3
40030854:	00055783          	lhu	a5,0(a0)
40030858:	838d                	srli	a5,a5,0x3
4003085a:	8b99                	andi	a5,a5,6
4003085c:	ef81                	bnez	a5,40030874 <r_sch_prog_rx_isr+0x50>
4003085e:	f804a783          	lw	a5,-128(s1)
40030862:	3ff1b5b7          	lui	a1,0x3ff1b
40030866:	0c900613          	li	a2,201
4003086a:	479c                	lw	a5,8(a5)
4003086c:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030870:	4501                	li	a0,0
40030872:	9782                	jalr	a5
40030874:	10244783          	lbu	a5,258(s0)
40030878:	ef81                	bnez	a5,40030890 <r_sch_prog_rx_isr+0x6c>
4003087a:	f804a783          	lw	a5,-128(s1)
4003087e:	3ff1b5b7          	lui	a1,0x3ff1b
40030882:	0cd00613          	li	a2,205
40030886:	479c                	lw	a5,8(a5)
40030888:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
4003088c:	4501                	li	a0,0
4003088e:	9782                	jalr	a5
40030890:	013407b3          	add	a5,s0,s3
40030894:	00c7c783          	lbu	a5,12(a5)
40030898:	ef81                	bnez	a5,400308b0 <r_sch_prog_rx_isr+0x8c>
4003089a:	f804a783          	lw	a5,-128(s1)
4003089e:	3ff1b5b7          	lui	a1,0x3ff1b
400308a2:	0d000613          	li	a2,208
400308a6:	479c                	lw	a5,8(a5)
400308a8:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
400308ac:	4501                	li	a0,0
400308ae:	9782                	jalr	a5
400308b0:	944e                	add	s0,s0,s3
400308b2:	00442303          	lw	t1,4(s0)
400308b6:	00030c63          	beqz	t1,400308ce <r_sch_prog_rx_isr+0xaa>
400308ba:	440c                	lw	a1,8(s0)
400308bc:	4008                	lw	a0,0(s0)
400308be:	4462                	lw	s0,24(sp)
400308c0:	40f2                	lw	ra,28(sp)
400308c2:	44d2                	lw	s1,20(sp)
400308c4:	4942                	lw	s2,16(sp)
400308c6:	49b2                	lw	s3,12(sp)
400308c8:	4609                	li	a2,2
400308ca:	6105                	addi	sp,sp,32
400308cc:	8302                	jr	t1
400308ce:	40f2                	lw	ra,28(sp)
400308d0:	4462                	lw	s0,24(sp)
400308d2:	44d2                	lw	s1,20(sp)
400308d4:	4942                	lw	s2,16(sp)
400308d6:	49b2                	lw	s3,12(sp)
400308d8:	6105                	addi	sp,sp,32
400308da:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

400308dc <r_sch_prog_tx_isr>:
400308dc:	1101                	addi	sp,sp,-32
400308de:	c84a                	sw	s2,16(sp)
400308e0:	3fce0937          	lui	s2,0x3fce0
400308e4:	cc22                	sw	s0,24(sp)
400308e6:	ca26                	sw	s1,20(sp)
400308e8:	ce06                	sw	ra,28(sp)
400308ea:	c64e                	sw	s3,12(sp)
400308ec:	aa090793          	addi	a5,s2,-1376 # 3fcdfaa0 <sch_prog_env>
400308f0:	3fce04b7          	lui	s1,0x3fce0
400308f4:	1007c983          	lbu	s3,256(a5)
400308f8:	f804a783          	lw	a5,-128(s1) # 3fcdff80 <r_plf_funcs_p>
400308fc:	4501                	li	a0,0
400308fe:	0992                	slli	s3,s3,0x4
40030900:	0bc7a783          	lw	a5,188(a5)
40030904:	aa090413          	addi	s0,s2,-1376
40030908:	9782                	jalr	a5
4003090a:	954e                	add	a0,a0,s3
4003090c:	00055783          	lhu	a5,0(a0)
40030910:	838d                	srli	a5,a5,0x3
40030912:	8b99                	andi	a5,a5,6
40030914:	ef81                	bnez	a5,4003092c <r_sch_prog_tx_isr+0x50>
40030916:	f804a783          	lw	a5,-128(s1)
4003091a:	3ff1b5b7          	lui	a1,0x3ff1b
4003091e:	0e800613          	li	a2,232
40030922:	479c                	lw	a5,8(a5)
40030924:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030928:	4501                	li	a0,0
4003092a:	9782                	jalr	a5
4003092c:	10244783          	lbu	a5,258(s0)
40030930:	ef81                	bnez	a5,40030948 <r_sch_prog_tx_isr+0x6c>
40030932:	f804a783          	lw	a5,-128(s1)
40030936:	3ff1b5b7          	lui	a1,0x3ff1b
4003093a:	0ec00613          	li	a2,236
4003093e:	479c                	lw	a5,8(a5)
40030940:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030944:	4501                	li	a0,0
40030946:	9782                	jalr	a5
40030948:	013407b3          	add	a5,s0,s3
4003094c:	00c7c783          	lbu	a5,12(a5)
40030950:	ef81                	bnez	a5,40030968 <r_sch_prog_tx_isr+0x8c>
40030952:	f804a783          	lw	a5,-128(s1)
40030956:	3ff1b5b7          	lui	a1,0x3ff1b
4003095a:	0ef00613          	li	a2,239
4003095e:	479c                	lw	a5,8(a5)
40030960:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030964:	4501                	li	a0,0
40030966:	9782                	jalr	a5
40030968:	944e                	add	s0,s0,s3
4003096a:	00442303          	lw	t1,4(s0)
4003096e:	00030c63          	beqz	t1,40030986 <r_sch_prog_tx_isr+0xaa>
40030972:	440c                	lw	a1,8(s0)
40030974:	4008                	lw	a0,0(s0)
40030976:	4462                	lw	s0,24(sp)
40030978:	40f2                	lw	ra,28(sp)
4003097a:	44d2                	lw	s1,20(sp)
4003097c:	4942                	lw	s2,16(sp)
4003097e:	49b2                	lw	s3,12(sp)
40030980:	460d                	li	a2,3
40030982:	6105                	addi	sp,sp,32
40030984:	8302                	jr	t1
40030986:	40f2                	lw	ra,28(sp)
40030988:	4462                	lw	s0,24(sp)
4003098a:	44d2                	lw	s1,20(sp)
4003098c:	4942                	lw	s2,16(sp)
4003098e:	49b2                	lw	s3,12(sp)
40030990:	6105                	addi	sp,sp,32
40030992:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40030ab8 <r_sch_prog_end_isr>:
40030ab8:	1101                	addi	sp,sp,-32
40030aba:	c452                	sw	s4,8(sp)
40030abc:	3fce0a37          	lui	s4,0x3fce0
40030ac0:	f80a2783          	lw	a5,-128(s4) # 3fcdff80 <r_plf_funcs_p>
40030ac4:	cc22                	sw	s0,24(sp)
40030ac6:	3fce0437          	lui	s0,0x3fce0
40030aca:	c256                	sw	s5,4(sp)
40030acc:	aa040a93          	addi	s5,s0,-1376 # 3fcdfaa0 <sch_prog_env>
40030ad0:	ca26                	sw	s1,20(sp)
40030ad2:	0bc7a783          	lw	a5,188(a5)
40030ad6:	100ac483          	lbu	s1,256(s5)
40030ada:	c84a                	sw	s2,16(sp)
40030adc:	c64e                	sw	s3,12(sp)
40030ade:	ce06                	sw	ra,28(sp)
40030ae0:	4501                	li	a0,0
40030ae2:	9782                	jalr	a5
40030ae4:	00449993          	slli	s3,s1,0x4
40030ae8:	954e                	add	a0,a0,s3
40030aea:	00055903          	lhu	s2,0(a0)
40030aee:	102ac783          	lbu	a5,258(s5)
40030af2:	aa040413          	addi	s0,s0,-1376
40030af6:	00395913          	srli	s2,s2,0x3
40030afa:	00797913          	andi	s2,s2,7
40030afe:	ef81                	bnez	a5,40030b16 <r_sch_prog_end_isr+0x5e>
40030b00:	f80a2783          	lw	a5,-128(s4)
40030b04:	3ff1b5b7          	lui	a1,0x3ff1b
40030b08:	18d00613          	li	a2,397
40030b0c:	479c                	lw	a5,8(a5)
40030b0e:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030b12:	4501                	li	a0,0
40030b14:	9782                	jalr	a5
40030b16:	013407b3          	add	a5,s0,s3
40030b1a:	00c7c783          	lbu	a5,12(a5)
40030b1e:	ef89                	bnez	a5,40030b38 <r_sch_prog_end_isr+0x80>
40030b20:	f80a2783          	lw	a5,-128(s4)
40030b24:	3ff1b637          	lui	a2,0x3ff1b
40030b28:	19000693          	li	a3,400
40030b2c:	47dc                	lw	a5,12(a5)
40030b2e:	54060613          	addi	a2,a2,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030b32:	85a6                	mv	a1,s1
40030b34:	854a                	mv	a0,s2
40030b36:	9782                	jalr	a5
40030b38:	ffd90793          	addi	a5,s2,-3
40030b3c:	0ff7f793          	zext.b	a5,a5
40030b40:	4709                	li	a4,2
40030b42:	04f76363          	bltu	a4,a5,40030b88 <r_sch_prog_end_isr+0xd0>
40030b46:	013407b3          	add	a5,s0,s3
40030b4a:	43d8                	lw	a4,4(a5)
40030b4c:	c335                	beqz	a4,40030bb0 <r_sch_prog_end_isr+0xf8>
40030b4e:	478c                	lw	a1,8(a5)
40030b50:	4388                	lw	a0,0(a5)
40030b52:	ffc90613          	addi	a2,s2,-4
40030b56:	00163613          	seqz	a2,a2
40030b5a:	9702                	jalr	a4
40030b5c:	10244783          	lbu	a5,258(s0)
40030b60:	10144703          	lbu	a4,257(s0)
40030b64:	99a2                	add	s3,s3,s0
40030b66:	17fd                	addi	a5,a5,-1
40030b68:	00098623          	sb	zero,12(s3)
40030b6c:	10f40123          	sb	a5,258(s0)
40030b70:	00970a63          	beq	a4,s1,40030b84 <r_sch_prog_end_isr+0xcc>
40030b74:	0485                	addi	s1,s1,1
40030b76:	88bd                	andi	s1,s1,15
40030b78:	00449793          	slli	a5,s1,0x4
40030b7c:	97a2                	add	a5,a5,s0
40030b7e:	00c7c783          	lbu	a5,12(a5)
40030b82:	d7fd                	beqz	a5,40030b70 <r_sch_prog_end_isr+0xb8>
40030b84:	10940023          	sb	s1,256(s0)
40030b88:	10244783          	lbu	a5,258(s0)
40030b8c:	ef95                	bnez	a5,40030bc8 <r_sch_prog_end_isr+0x110>
40030b8e:	3fce07b7          	lui	a5,0x3fce0
40030b92:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40030b96:	4462                	lw	s0,24(sp)
40030b98:	40f2                	lw	ra,28(sp)
40030b9a:	44d2                	lw	s1,20(sp)
40030b9c:	4942                	lw	s2,16(sp)
40030b9e:	49b2                	lw	s3,12(sp)
40030ba0:	4a22                	lw	s4,8(sp)
40030ba2:	4a92                	lw	s5,4(sp)
40030ba4:	2b07a303          	lw	t1,688(a5)
40030ba8:	20000513          	li	a0,512
40030bac:	6105                	addi	sp,sp,32
40030bae:	8302                	jr	t1
40030bb0:	f80a2783          	lw	a5,-128(s4)
40030bb4:	3ff1b5b7          	lui	a1,0x3ff1b
40030bb8:	1aa00613          	li	a2,426
40030bbc:	479c                	lw	a5,8(a5)
40030bbe:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030bc2:	4501                	li	a0,0
40030bc4:	9782                	jalr	a5
40030bc6:	bf59                	j	40030b5c <r_sch_prog_end_isr+0xa4>
40030bc8:	40f2                	lw	ra,28(sp)
40030bca:	4462                	lw	s0,24(sp)
40030bcc:	44d2                	lw	s1,20(sp)
40030bce:	4942                	lw	s2,16(sp)
40030bd0:	49b2                	lw	s3,12(sp)
40030bd2:	4a22                	lw	s4,8(sp)
40030bd4:	4a92                	lw	s5,4(sp)
40030bd6:	6105                	addi	sp,sp,32
40030bd8:	8082                	ret

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

40030994 <r_sch_prog_skip_isr>:
40030994:	7179                	addi	sp,sp,-48
40030996:	d422                	sw	s0,40(sp)
40030998:	3fce0437          	lui	s0,0x3fce0
4003099c:	aa040793          	addi	a5,s0,-1376 # 3fcdfaa0 <sch_prog_env>
400309a0:	d606                	sw	ra,44(sp)
400309a2:	d226                	sw	s1,36(sp)
400309a4:	d04a                	sw	s2,32(sp)
400309a6:	ce4e                	sw	s3,28(sp)
400309a8:	cc52                	sw	s4,24(sp)
400309aa:	ca56                	sw	s5,20(sp)
400309ac:	c85a                	sw	s6,16(sp)
400309ae:	c65e                	sw	s7,12(sp)
400309b0:	1027c783          	lbu	a5,258(a5)
400309b4:	aa040413          	addi	s0,s0,-1376
400309b8:	ef91                	bnez	a5,400309d4 <r_sch_prog_skip_isr+0x40>
400309ba:	3fce07b7          	lui	a5,0x3fce0
400309be:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
400309c2:	3ff1b5b7          	lui	a1,0x3ff1b
400309c6:	14100613          	li	a2,321
400309ca:	479c                	lw	a5,8(a5)
400309cc:	54058593          	addi	a1,a1,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
400309d0:	4501                	li	a0,0
400309d2:	9782                	jalr	a5
400309d4:	10044483          	lbu	s1,256(s0)
400309d8:	3fce09b7          	lui	s3,0x3fce0
400309dc:	4a99                	li	s5,6
400309de:	3ff1bb37          	lui	s6,0x3ff1b
400309e2:	10244783          	lbu	a5,258(s0)
400309e6:	c7d5                	beqz	a5,40030a92 <r_sch_prog_skip_isr+0xfe>
400309e8:	10144703          	lbu	a4,257(s0)
400309ec:	02971663          	bne	a4,s1,40030a18 <r_sch_prog_skip_isr+0x84>
400309f0:	4705                	li	a4,1
400309f2:	00e79863          	bne	a5,a4,40030a02 <r_sch_prog_skip_isr+0x6e>
400309f6:	10044783          	lbu	a5,256(s0)
400309fa:	0785                	addi	a5,a5,1
400309fc:	8bbd                	andi	a5,a5,15
400309fe:	10f400a3          	sb	a5,257(s0)
40030a02:	50b2                	lw	ra,44(sp)
40030a04:	5422                	lw	s0,40(sp)
40030a06:	5492                	lw	s1,36(sp)
40030a08:	5902                	lw	s2,32(sp)
40030a0a:	49f2                	lw	s3,28(sp)
40030a0c:	4a62                	lw	s4,24(sp)
40030a0e:	4ad2                	lw	s5,20(sp)
40030a10:	4b42                	lw	s6,16(sp)
40030a12:	4bb2                	lw	s7,12(sp)
40030a14:	6145                	addi	sp,sp,48
40030a16:	8082                	ret
40030a18:	00449b93          	slli	s7,s1,0x4
40030a1c:	01740933          	add	s2,s0,s7
40030a20:	00c94783          	lbu	a5,12(s2)
40030a24:	00148a13          	addi	s4,s1,1
40030a28:	cba1                	beqz	a5,40030a78 <r_sch_prog_skip_isr+0xe4>
40030a2a:	f809a783          	lw	a5,-128(s3) # 3fcdff80 <r_plf_funcs_p>
40030a2e:	4501                	li	a0,0
40030a30:	0bc7a783          	lw	a5,188(a5)
40030a34:	9782                	jalr	a5
40030a36:	955e                	add	a0,a0,s7
40030a38:	00055783          	lhu	a5,0(a0)
40030a3c:	838d                	srli	a5,a5,0x3
40030a3e:	8b9d                	andi	a5,a5,7
40030a40:	03579c63          	bne	a5,s5,40030a78 <r_sch_prog_skip_isr+0xe4>
40030a44:	00492783          	lw	a5,4(s2)
40030a48:	cb9d                	beqz	a5,40030a7e <r_sch_prog_skip_isr+0xea>
40030a4a:	00892583          	lw	a1,8(s2)
40030a4e:	00092503          	lw	a0,0(s2)
40030a52:	4611                	li	a2,4
40030a54:	9782                	jalr	a5
40030a56:	10044783          	lbu	a5,256(s0)
40030a5a:	00979663          	bne	a5,s1,40030a66 <r_sch_prog_skip_isr+0xd2>
40030a5e:	00fa7793          	andi	a5,s4,15
40030a62:	10f40023          	sb	a5,256(s0)
40030a66:	017407b3          	add	a5,s0,s7
40030a6a:	00078623          	sb	zero,12(a5)
40030a6e:	10244783          	lbu	a5,258(s0)
40030a72:	17fd                	addi	a5,a5,-1
40030a74:	10f40123          	sb	a5,258(s0)
40030a78:	00fa7493          	andi	s1,s4,15
40030a7c:	b79d                	j	400309e2 <r_sch_prog_skip_isr+0x4e>
40030a7e:	f809a783          	lw	a5,-128(s3)
40030a82:	15600613          	li	a2,342
40030a86:	540b0593          	addi	a1,s6,1344 # 3ff1b540 <CSWTCH.0+0x1cc>
40030a8a:	479c                	lw	a5,8(a5)
40030a8c:	4501                	li	a0,0
40030a8e:	9782                	jalr	a5
40030a90:	b7d9                	j	40030a56 <r_sch_prog_skip_isr+0xc2>
40030a92:	3fce07b7          	lui	a5,0x3fce0
40030a96:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40030a9a:	5422                	lw	s0,40(sp)
40030a9c:	50b2                	lw	ra,44(sp)
40030a9e:	5492                	lw	s1,36(sp)
40030aa0:	5902                	lw	s2,32(sp)
40030aa2:	49f2                	lw	s3,28(sp)
40030aa4:	4a62                	lw	s4,24(sp)
40030aa6:	4ad2                	lw	s5,20(sp)
40030aa8:	4b42                	lw	s6,16(sp)
40030aaa:	4bb2                	lw	s7,12(sp)
40030aac:	2b07a303          	lw	t1,688(a5)
40030ab0:	20000513          	li	a0,512
40030ab4:	6145                	addi	sp,sp,48
40030ab6:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4002022c <r_lld_rxdesc_check>:
4002022c:	7179                	addi	sp,sp,-48
4002022e:	d226                	sw	s1,36(sp)
40020230:	3fce04b7          	lui	s1,0x3fce0
40020234:	f9c4a783          	lw	a5,-100(s1) # 3fcdff9c <p_lld_env>
40020238:	d422                	sw	s0,40(sp)
4002023a:	cc52                	sw	s4,24(sp)
4002023c:	ca56                	sw	s5,20(sp)
4002023e:	c65e                	sw	s7,12(sp)
40020240:	c462                	sw	s8,8(sp)
40020242:	c266                	sw	s9,4(sp)
40020244:	c06a                	sw	s10,0(sp)
40020246:	d606                	sw	ra,44(sp)
40020248:	d04a                	sw	s2,32(sp)
4002024a:	ce4e                	sw	s3,28(sp)
4002024c:	c85a                	sw	s6,16(sp)
4002024e:	0d87c983          	lbu	s3,216(a5)
40020252:	6aa1                	lui	s5,0x8
40020254:	8c2a                	mv	s8,a0
40020256:	f9c48493          	addi	s1,s1,-100
4002025a:	3fce0437          	lui	s0,0x3fce0
4002025e:	3fce0cb7          	lui	s9,0x3fce0
40020262:	4d29                	li	s10,10
40020264:	4a51                	li	s4,20
40020266:	3ff1bbb7          	lui	s7,0x3ff1b
4002026a:	1afd                	addi	s5,s5,-1 # 7fff <RvExcFrameSize+0x7f6f>
4002026c:	409c                	lw	a5,0(s1)
4002026e:	1017c783          	lbu	a5,257(a5)
40020272:	cf9d                	beqz	a5,400202b0 <r_lld_rxdesc_check+0x84>
40020274:	f8042783          	lw	a5,-128(s0) # 3fcdff80 <r_plf_funcs_p>
40020278:	6505                	lui	a0,0x1
4002027a:	0bc7a783          	lw	a5,188(a5)
4002027e:	9782                	jalr	a5
40020280:	47d1                	li	a5,20
40020282:	02f989b3          	mul	s3,s3,a5
40020286:	954e                	add	a0,a0,s3
40020288:	00055783          	lhu	a5,0(a0) # 1000 <RvExcFrameSize+0xf70>
4002028c:	83bd                	srli	a5,a5,0xf
4002028e:	10079563          	bnez	a5,40020398 <r_lld_rxdesc_check+0x16c>
40020292:	4501                	li	a0,0
40020294:	50b2                	lw	ra,44(sp)
40020296:	5422                	lw	s0,40(sp)
40020298:	5492                	lw	s1,36(sp)
4002029a:	5902                	lw	s2,32(sp)
4002029c:	49f2                	lw	s3,28(sp)
4002029e:	4a62                	lw	s4,24(sp)
400202a0:	4ad2                	lw	s5,20(sp)
400202a2:	4b42                	lw	s6,16(sp)
400202a4:	4bb2                	lw	s7,12(sp)
400202a6:	4c22                	lw	s8,8(sp)
400202a8:	4c92                	lw	s9,4(sp)
400202aa:	4d02                	lw	s10,0(sp)
400202ac:	6145                	addi	sp,sp,48
400202ae:	8082                	ret
400202b0:	f8cca783          	lw	a5,-116(s9) # 3fcdff8c <r_ip_funcs_p>
400202b4:	1007a783          	lw	a5,256(a5)
400202b8:	9782                	jalr	a5
400202ba:	8b2a                	mv	s6,a0
400202bc:	dd45                	beqz	a0,40020274 <r_lld_rxdesc_check+0x48>
400202be:	409c                	lw	a5,0(s1)
400202c0:	6505                	lui	a0,0x1
400202c2:	0d97c903          	lbu	s2,217(a5)
400202c6:	0905                	addi	s2,s2,1
400202c8:	03a97933          	remu	s2,s2,s10
400202cc:	0d278ca3          	sb	s2,217(a5)
400202d0:	03490933          	mul	s2,s2,s4
400202d4:	f8042783          	lw	a5,-128(s0)
400202d8:	0bc7a783          	lw	a5,188(a5)
400202dc:	9782                	jalr	a5
400202de:	992a                	add	s2,s2,a0
400202e0:	00095783          	lhu	a5,0(s2)
400202e4:	83bd                	srli	a5,a5,0xf
400202e6:	ef91                	bnez	a5,40020302 <r_lld_rxdesc_check+0xd6>
400202e8:	409c                	lw	a5,0(s1)
400202ea:	f8042703          	lw	a4,-128(s0)
400202ee:	12f00693          	li	a3,303
400202f2:	0d87c583          	lbu	a1,216(a5)
400202f6:	4758                	lw	a4,12(a4)
400202f8:	0d97c503          	lbu	a0,217(a5)
400202fc:	f18b8613          	addi	a2,s7,-232 # 3ff1af18 <llc_msg_handler_tab+0x390>
40020300:	9702                	jalr	a4
40020302:	409c                	lw	a5,0(s1)
40020304:	6505                	lui	a0,0x1
40020306:	0d97c903          	lbu	s2,217(a5)
4002030a:	f8042783          	lw	a5,-128(s0)
4002030e:	03490933          	mul	s2,s2,s4
40020312:	0bc7a783          	lw	a5,188(a5)
40020316:	9782                	jalr	a5
40020318:	0949                	addi	s2,s2,18
4002031a:	992a                	add	s2,s2,a0
4002031c:	00095783          	lhu	a5,0(s2)
40020320:	07c2                	slli	a5,a5,0x10
40020322:	83c1                	srli	a5,a5,0x10
40020324:	cf91                	beqz	a5,40020340 <r_lld_rxdesc_check+0x114>
40020326:	409c                	lw	a5,0(s1)
40020328:	f8042703          	lw	a4,-128(s0)
4002032c:	13000693          	li	a3,304
40020330:	0d87c583          	lbu	a1,216(a5)
40020334:	4758                	lw	a4,12(a4)
40020336:	0d97c503          	lbu	a0,217(a5)
4002033a:	f18b8613          	addi	a2,s7,-232
4002033e:	9702                	jalr	a4
40020340:	409c                	lw	a5,0(s1)
40020342:	6505                	lui	a0,0x1
40020344:	0d97c903          	lbu	s2,217(a5)
40020348:	f8042783          	lw	a5,-128(s0)
4002034c:	03490933          	mul	s2,s2,s4
40020350:	0bc7a783          	lw	a5,188(a5)
40020354:	9782                	jalr	a5
40020356:	409c                	lw	a5,0(s1)
40020358:	0949                	addi	s2,s2,18
4002035a:	992a                	add	s2,s2,a0
4002035c:	01691023          	sh	s6,0(s2)
40020360:	0d97c903          	lbu	s2,217(a5)
40020364:	f8042783          	lw	a5,-128(s0)
40020368:	6505                	lui	a0,0x1
4002036a:	03490933          	mul	s2,s2,s4
4002036e:	0bc7a783          	lw	a5,188(a5)
40020372:	9782                	jalr	a5
40020374:	f8042783          	lw	a5,-128(s0)
40020378:	0bc7a783          	lw	a5,188(a5)
4002037c:	954a                	add	a0,a0,s2
4002037e:	00055b03          	lhu	s6,0(a0) # 1000 <RvExcFrameSize+0xf70>
40020382:	6505                	lui	a0,0x1
40020384:	9782                	jalr	a5
40020386:	0b42                	slli	s6,s6,0x10
40020388:	010b5b13          	srli	s6,s6,0x10
4002038c:	954a                	add	a0,a0,s2
4002038e:	015b7b33          	and	s6,s6,s5
40020392:	01651023          	sh	s6,0(a0) # 1000 <RvExcFrameSize+0xf70>
40020396:	bdd9                	j	4002026c <r_lld_rxdesc_check+0x40>
40020398:	f8042783          	lw	a5,-128(s0)
4002039c:	6505                	lui	a0,0x1
4002039e:	0bc7a783          	lw	a5,188(a5)
400203a2:	9782                	jalr	a5
400203a4:	00c98793          	addi	a5,s3,12
400203a8:	953e                	add	a0,a0,a5
400203aa:	00055783          	lhu	a5,0(a0) # 1000 <RvExcFrameSize+0xf70>
400203ae:	83ad                	srli	a5,a5,0xb
400203b0:	ef8791e3          	bne	a5,s8,40020292 <r_lld_rxdesc_check+0x66>
400203b4:	f8042783          	lw	a5,-128(s0)
400203b8:	6505                	lui	a0,0x1
400203ba:	0989                	addi	s3,s3,2
400203bc:	0bc7a783          	lw	a5,188(a5)
400203c0:	9782                	jalr	a5
400203c2:	99aa                	add	s3,s3,a0
400203c4:	0009d503          	lhu	a0,0(s3)
400203c8:	813d                	srli	a0,a0,0xf
400203ca:	00154513          	xori	a0,a0,1
400203ce:	b5d9                	j	40020294 <r_lld_rxdesc_check+0x68>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001ffe8 <r_lld_rxdesc_free>:
4001ffe8:	7179                	addi	sp,sp,-48
4001ffea:	d226                	sw	s1,36(sp)
4001ffec:	3fce04b7          	lui	s1,0x3fce0
4001fff0:	f9c4a783          	lw	a5,-100(s1) # 3fcdff9c <p_lld_env>
4001fff4:	d422                	sw	s0,40(sp)
4001fff6:	cc52                	sw	s4,24(sp)
4001fff8:	d606                	sw	ra,44(sp)
4001fffa:	d04a                	sw	s2,32(sp)
4001fffc:	ce4e                	sw	s3,28(sp)
4001fffe:	ca56                	sw	s5,20(sp)
40020000:	c85a                	sw	s6,16(sp)
40020002:	c65e                	sw	s7,12(sp)
40020004:	c462                	sw	s8,8(sp)
40020006:	0d87c983          	lbu	s3,216(a5)
4002000a:	4a51                	li	s4,20
4002000c:	3fce0437          	lui	s0,0x3fce0
40020010:	034989b3          	mul	s3,s3,s4
40020014:	f8042783          	lw	a5,-128(s0) # 3fcdff80 <r_plf_funcs_p>
40020018:	6505                	lui	a0,0x1
4002001a:	f9c48493          	addi	s1,s1,-100
4002001e:	0bc7a783          	lw	a5,188(a5)
40020022:	9782                	jalr	a5
40020024:	09c9                	addi	s3,s3,18
40020026:	99aa                	add	s3,s3,a0
40020028:	0009d783          	lhu	a5,0(s3)
4002002c:	07c2                	slli	a5,a5,0x10
4002002e:	83c1                	srli	a5,a5,0x10
40020030:	c79d                	beqz	a5,4002005e <r_lld_rxdesc_free+0x76>
40020032:	3fce07b7          	lui	a5,0x3fce0
40020036:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4002003a:	6505                	lui	a0,0x1
4002003c:	1087a983          	lw	s3,264(a5)
40020040:	409c                	lw	a5,0(s1)
40020042:	0d87c903          	lbu	s2,216(a5)
40020046:	f8042783          	lw	a5,-128(s0)
4002004a:	03490933          	mul	s2,s2,s4
4002004e:	0bc7a783          	lw	a5,188(a5)
40020052:	9782                	jalr	a5
40020054:	0949                	addi	s2,s2,18
40020056:	992a                	add	s2,s2,a0
40020058:	00095503          	lhu	a0,0(s2)
4002005c:	9982                	jalr	s3
4002005e:	409c                	lw	a5,0(s1)
40020060:	4ad1                	li	s5,20
40020062:	6505                	lui	a0,0x1
40020064:	0d87c903          	lbu	s2,216(a5)
40020068:	f8042783          	lw	a5,-128(s0)
4002006c:	7b61                	lui	s6,0xffff8
4002006e:	03590933          	mul	s2,s2,s5
40020072:	0bc7a783          	lw	a5,188(a5)
40020076:	9782                	jalr	a5
40020078:	409c                	lw	a5,0(s1)
4002007a:	0949                	addi	s2,s2,18
4002007c:	992a                	add	s2,s2,a0
4002007e:	00091023          	sh	zero,0(s2)
40020082:	0d87c983          	lbu	s3,216(a5)
40020086:	f8042783          	lw	a5,-128(s0)
4002008a:	6505                	lui	a0,0x1
4002008c:	035989b3          	mul	s3,s3,s5
40020090:	0bc7a783          	lw	a5,188(a5)
40020094:	9782                	jalr	a5
40020096:	f8042783          	lw	a5,-128(s0)
4002009a:	0bc7a783          	lw	a5,188(a5)
4002009e:	954e                	add	a0,a0,s3
400200a0:	00055903          	lhu	s2,0(a0) # 1000 <RvExcFrameSize+0xf70>
400200a4:	6505                	lui	a0,0x1
400200a6:	9782                	jalr	a5
400200a8:	954e                	add	a0,a0,s3
400200aa:	0942                	slli	s2,s2,0x10
400200ac:	69a1                	lui	s3,0x8
400200ae:	01095913          	srli	s2,s2,0x10
400200b2:	19fd                	addi	s3,s3,-1 # 7fff <RvExcFrameSize+0x7f6f>
400200b4:	013977b3          	and	a5,s2,s3
400200b8:	0167e7b3          	or	a5,a5,s6
400200bc:	07c2                	slli	a5,a5,0x10
400200be:	83c1                	srli	a5,a5,0x10
400200c0:	00f51023          	sh	a5,0(a0) # 1000 <RvExcFrameSize+0xf70>
400200c4:	409c                	lw	a5,0(s1)
400200c6:	6505                	lui	a0,0x1
400200c8:	0d87ca03          	lbu	s4,216(a5)
400200cc:	f8042783          	lw	a5,-128(s0)
400200d0:	035a0a33          	mul	s4,s4,s5
400200d4:	0bc7a783          	lw	a5,188(a5)
400200d8:	9782                	jalr	a5
400200da:	f8042783          	lw	a5,-128(s0)
400200de:	0bc7a783          	lw	a5,188(a5)
400200e2:	0a09                	addi	s4,s4,2
400200e4:	9552                	add	a0,a0,s4
400200e6:	00055903          	lhu	s2,0(a0) # 1000 <RvExcFrameSize+0xf70>
400200ea:	6505                	lui	a0,0x1
400200ec:	9782                	jalr	a5
400200ee:	0942                	slli	s2,s2,0x10
400200f0:	01095913          	srli	s2,s2,0x10
400200f4:	01397933          	and	s2,s2,s3
400200f8:	01696933          	or	s2,s2,s6
400200fc:	4098                	lw	a4,0(s1)
400200fe:	0942                	slli	s2,s2,0x10
40020100:	9552                	add	a0,a0,s4
40020102:	01095913          	srli	s2,s2,0x10
40020106:	01251023          	sh	s2,0(a0) # 1000 <RvExcFrameSize+0xf70>
4002010a:	0d874783          	lbu	a5,216(a4)
4002010e:	46a9                	li	a3,10
40020110:	0785                	addi	a5,a5,1
40020112:	02d7f7b3          	remu	a5,a5,a3
40020116:	0cf70c23          	sb	a5,216(a4)
4002011a:	10174783          	lbu	a5,257(a4)
4002011e:	ef91                	bnez	a5,4002013a <r_lld_rxdesc_free+0x152>
40020120:	3fce0bb7          	lui	s7,0x3fce0
40020124:	4c29                	li	s8,10
40020126:	4a51                	li	s4,20
40020128:	3ff1bb37          	lui	s6,0x3ff1b
4002012c:	f8cba783          	lw	a5,-116(s7) # 3fcdff8c <r_ip_funcs_p>
40020130:	1007a783          	lw	a5,256(a5)
40020134:	9782                	jalr	a5
40020136:	8aaa                	mv	s5,a0
40020138:	ed09                	bnez	a0,40020152 <r_lld_rxdesc_free+0x16a>
4002013a:	50b2                	lw	ra,44(sp)
4002013c:	5422                	lw	s0,40(sp)
4002013e:	5492                	lw	s1,36(sp)
40020140:	5902                	lw	s2,32(sp)
40020142:	49f2                	lw	s3,28(sp)
40020144:	4a62                	lw	s4,24(sp)
40020146:	4ad2                	lw	s5,20(sp)
40020148:	4b42                	lw	s6,16(sp)
4002014a:	4bb2                	lw	s7,12(sp)
4002014c:	4c22                	lw	s8,8(sp)
4002014e:	6145                	addi	sp,sp,48
40020150:	8082                	ret
40020152:	409c                	lw	a5,0(s1)
40020154:	6505                	lui	a0,0x1
40020156:	0d97c903          	lbu	s2,217(a5)
4002015a:	0905                	addi	s2,s2,1
4002015c:	03897933          	remu	s2,s2,s8
40020160:	0d278ca3          	sb	s2,217(a5)
40020164:	03490933          	mul	s2,s2,s4
40020168:	f8042783          	lw	a5,-128(s0)
4002016c:	0bc7a783          	lw	a5,188(a5)
40020170:	9782                	jalr	a5
40020172:	992a                	add	s2,s2,a0
40020174:	00095783          	lhu	a5,0(s2)
40020178:	83bd                	srli	a5,a5,0xf
4002017a:	ef91                	bnez	a5,40020196 <r_lld_rxdesc_free+0x1ae>
4002017c:	409c                	lw	a5,0(s1)
4002017e:	f8042703          	lw	a4,-128(s0)
40020182:	11600693          	li	a3,278
40020186:	0d87c583          	lbu	a1,216(a5)
4002018a:	4758                	lw	a4,12(a4)
4002018c:	0d97c503          	lbu	a0,217(a5)
40020190:	f18b0613          	addi	a2,s6,-232 # 3ff1af18 <llc_msg_handler_tab+0x390>
40020194:	9702                	jalr	a4
40020196:	409c                	lw	a5,0(s1)
40020198:	6505                	lui	a0,0x1
4002019a:	0d97c903          	lbu	s2,217(a5)
4002019e:	f8042783          	lw	a5,-128(s0)
400201a2:	03490933          	mul	s2,s2,s4
400201a6:	0bc7a783          	lw	a5,188(a5)
400201aa:	9782                	jalr	a5
400201ac:	0949                	addi	s2,s2,18
400201ae:	992a                	add	s2,s2,a0
400201b0:	00095783          	lhu	a5,0(s2)
400201b4:	07c2                	slli	a5,a5,0x10
400201b6:	83c1                	srli	a5,a5,0x10
400201b8:	cf91                	beqz	a5,400201d4 <r_lld_rxdesc_free+0x1ec>
400201ba:	409c                	lw	a5,0(s1)
400201bc:	f8042703          	lw	a4,-128(s0)
400201c0:	11700693          	li	a3,279
400201c4:	0d87c583          	lbu	a1,216(a5)
400201c8:	4758                	lw	a4,12(a4)
400201ca:	0d97c503          	lbu	a0,217(a5)
400201ce:	f18b0613          	addi	a2,s6,-232
400201d2:	9702                	jalr	a4
400201d4:	409c                	lw	a5,0(s1)
400201d6:	6505                	lui	a0,0x1
400201d8:	0d97c903          	lbu	s2,217(a5)
400201dc:	f8042783          	lw	a5,-128(s0)
400201e0:	03490933          	mul	s2,s2,s4
400201e4:	0bc7a783          	lw	a5,188(a5)
400201e8:	9782                	jalr	a5
400201ea:	409c                	lw	a5,0(s1)
400201ec:	0949                	addi	s2,s2,18
400201ee:	992a                	add	s2,s2,a0
400201f0:	01591023          	sh	s5,0(s2)
400201f4:	0d97c903          	lbu	s2,217(a5)
400201f8:	f8042783          	lw	a5,-128(s0)
400201fc:	6505                	lui	a0,0x1
400201fe:	03490933          	mul	s2,s2,s4
40020202:	0bc7a783          	lw	a5,188(a5)
40020206:	9782                	jalr	a5
40020208:	f8042783          	lw	a5,-128(s0)
4002020c:	0bc7a783          	lw	a5,188(a5)
40020210:	954a                	add	a0,a0,s2
40020212:	00055a83          	lhu	s5,0(a0) # 1000 <RvExcFrameSize+0xf70>
40020216:	6505                	lui	a0,0x1
40020218:	9782                	jalr	a5
4002021a:	0ac2                	slli	s5,s5,0x10
4002021c:	010ada93          	srli	s5,s5,0x10
40020220:	954a                	add	a0,a0,s2
40020222:	013afab3          	and	s5,s5,s3
40020226:	01551023          	sh	s5,0(a0) # 1000 <RvExcFrameSize+0xf70>
4002022a:	b709                	j	4002012c <r_lld_rxdesc_free+0x144>

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001b5de <r_lld_con_frm_cbk>:
4001b5de:	4791                	li	a5,4
4001b5e0:	872a                	mv	a4,a0
4001b5e2:	852e                	mv	a0,a1
4001b5e4:	85b2                	mv	a1,a2
4001b5e6:	04c7e463          	bltu	a5,a2,4001b62e <r_lld_con_frm_cbk+0x50>
4001b5ea:	3ff1a7b7          	lui	a5,0x3ff1a
4001b5ee:	d5878793          	addi	a5,a5,-680 # 3ff19d58 <_rodata_start+0x158>
4001b5f2:	00261593          	slli	a1,a2,0x2
4001b5f6:	95be                	add	a1,a1,a5
4001b5f8:	4194                	lw	a3,0(a1)
4001b5fa:	3fce07b7          	lui	a5,0x3fce0
4001b5fe:	0ff57513          	zext.b	a0,a0
4001b602:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
4001b606:	8682                	jr	a3
4001b608:	35c7a303          	lw	t1,860(a5)
4001b60c:	4601                	li	a2,0
4001b60e:	85ba                	mv	a1,a4
4001b610:	8302                	jr	t1
4001b612:	35c7a303          	lw	t1,860(a5)
4001b616:	4605                	li	a2,1
4001b618:	bfdd                	j	4001b60e <r_lld_con_frm_cbk+0x30>
4001b61a:	3a47a303          	lw	t1,932(a5)
4001b61e:	85ba                	mv	a1,a4
4001b620:	8302                	jr	t1
4001b622:	3c07a303          	lw	t1,960(a5)
4001b626:	bfe5                	j	4001b61e <r_lld_con_frm_cbk+0x40>
4001b628:	3607a303          	lw	t1,864(a5)
4001b62c:	8302                	jr	t1
4001b62e:	3fce07b7          	lui	a5,0x3fce0
4001b632:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4001b636:	6685                	lui	a3,0x1
4001b638:	3ff1b637          	lui	a2,0x3ff1b
4001b63c:	00c7a303          	lw	t1,12(a5)
4001b640:	aae68693          	addi	a3,a3,-1362 # aae <RvExcFrameSize+0xa1e>
4001b644:	dcc60613          	addi	a2,a2,-564 # 3ff1adcc <llc_msg_handler_tab+0x244>
4001b648:	8302                	jr	t1

Disassembly of section .text:

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001a214 <r_lld_con_rx>:
4001a214:	7139                	addi	sp,sp,-64
4001a216:	d256                	sw	s5,36(sp)
4001a218:	05a00a93          	li	s5,90
4001a21c:	3fce07b7          	lui	a5,0x3fce0
4001a220:	03550ab3          	mul	s5,a0,s5
4001a224:	00251713          	slli	a4,a0,0x2
4001a228:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
4001a22c:	97ba                	add	a5,a5,a4
4001a22e:	dc22                	sw	s0,56(sp)
4001a230:	4380                	lw	s0,0(a5)
4001a232:	d64e                	sw	s3,44(sp)
4001a234:	d452                	sw	s4,40(sp)
4001a236:	08445783          	lhu	a5,132(s0)
4001a23a:	d05a                	sw	s6,32(sp)
4001a23c:	cc62                	sw	s8,24(sp)
4001a23e:	c86a                	sw	s10,16(sp)
4001a240:	c66e                	sw	s11,12(sp)
4001a242:	de06                	sw	ra,60(sp)
4001a244:	da26                	sw	s1,52(sp)
4001a246:	d84a                	sw	s2,48(sp)
4001a248:	ce5e                	sw	s7,28(sp)
4001a24a:	ca66                	sw	s9,20(sp)
4001a24c:	9bed                	andi	a5,a5,-5
4001a24e:	89aa                	mv	s3,a0
4001a250:	08f41223          	sh	a5,132(s0)
4001a254:	050a8a93          	addi	s5,s5,80
4001a258:	3fce0a37          	lui	s4,0x3fce0
4001a25c:	3fce0c37          	lui	s8,0x3fce0
4001a260:	3fce0b37          	lui	s6,0x3fce0
4001a264:	4d11                	li	s10,4
4001a266:	4d89                	li	s11,2
4001a268:	f8ca2783          	lw	a5,-116(s4) # 3fcdff8c <r_ip_funcs_p>
4001a26c:	854e                	mv	a0,s3
4001a26e:	2a47a783          	lw	a5,676(a5)
4001a272:	9782                	jalr	a5
4001a274:	8baa                	mv	s7,a0
4001a276:	e105                	bnez	a0,4001a296 <r_lld_con_rx+0x82>
4001a278:	50f2                	lw	ra,60(sp)
4001a27a:	5462                	lw	s0,56(sp)
4001a27c:	54d2                	lw	s1,52(sp)
4001a27e:	5942                	lw	s2,48(sp)
4001a280:	59b2                	lw	s3,44(sp)
4001a282:	5a22                	lw	s4,40(sp)
4001a284:	5a92                	lw	s5,36(sp)
4001a286:	5b02                	lw	s6,32(sp)
4001a288:	4bf2                	lw	s7,28(sp)
4001a28a:	4c62                	lw	s8,24(sp)
4001a28c:	4cd2                	lw	s9,20(sp)
4001a28e:	4d42                	lw	s10,16(sp)
4001a290:	4db2                	lw	s11,12(sp)
4001a292:	6121                	addi	sp,sp,64
4001a294:	8082                	ret
4001a296:	f9cc2783          	lw	a5,-100(s8) # 3fcdff9c <p_lld_env>
4001a29a:	6505                	lui	a0,0x1
4001a29c:	0d87c483          	lbu	s1,216(a5)
4001a2a0:	f80b2783          	lw	a5,-128(s6) # 3fcdff80 <r_plf_funcs_p>
4001a2a4:	0bc7a783          	lw	a5,188(a5)
4001a2a8:	9782                	jalr	a5
4001a2aa:	47d1                	li	a5,20
4001a2ac:	02f484b3          	mul	s1,s1,a5
4001a2b0:	f80b2703          	lw	a4,-128(s6)
4001a2b4:	0bc72703          	lw	a4,188(a4)
4001a2b8:	00248793          	addi	a5,s1,2
4001a2bc:	953e                	add	a0,a0,a5
4001a2be:	00055783          	lhu	a5,0(a0) # 1000 <RvExcFrameSize+0xf70>
4001a2c2:	6505                	lui	a0,0x1
4001a2c4:	01079c93          	slli	s9,a5,0x10
4001a2c8:	9702                	jalr	a4
4001a2ca:	00448713          	addi	a4,s1,4
4001a2ce:	953a                	add	a0,a0,a4
4001a2d0:	00055903          	lhu	s2,0(a0) # 1000 <RvExcFrameSize+0xf70>
4001a2d4:	010cdc93          	srli	s9,s9,0x10
4001a2d8:	001cf713          	andi	a4,s9,1
4001a2dc:	0942                	slli	s2,s2,0x10
4001a2de:	01095913          	srli	s2,s2,0x10
4001a2e2:	cf19                	beqz	a4,4001a300 <r_lld_con_rx+0xec>
4001a2e4:	4b81                	li	s7,0
4001a2e6:	f8ca2783          	lw	a5,-116(s4)
4001a2ea:	85de                	mv	a1,s7
4001a2ec:	8522                	mv	a0,s0
4001a2ee:	3907a783          	lw	a5,912(a5)
4001a2f2:	9782                	jalr	a5
4001a2f4:	f8ca2783          	lw	a5,-116(s4)
4001a2f8:	2a87a783          	lw	a5,680(a5)
4001a2fc:	9782                	jalr	a5
4001a2fe:	b7ad                	j	4001a268 <r_lld_con_rx+0x54>
4001a300:	f8ca2703          	lw	a4,-116(s4)
4001a304:	85a2                	mv	a1,s0
4001a306:	854e                	mv	a0,s3
4001a308:	39c72703          	lw	a4,924(a4)
4001a30c:	9702                	jalr	a4
4001a30e:	008cf713          	andi	a4,s9,8
4001a312:	fb69                	bnez	a4,4001a2e4 <r_lld_con_rx+0xd0>
4001a314:	4838                	lw	a4,80(s0)
4001a316:	cc38                	sw	a4,88(s0)
4001a318:	066cf713          	andi	a4,s9,102
4001a31c:	f769                	bnez	a4,4001a2e6 <r_lld_con_rx+0xd2>
4001a31e:	010cf793          	andi	a5,s9,16
4001a322:	cb91                	beqz	a5,4001a336 <r_lld_con_rx+0x122>
4001a324:	08445783          	lhu	a5,132(s0)
4001a328:	09b407a3          	sb	s11,143(s0)
4001a32c:	0807e793          	ori	a5,a5,128
4001a330:	08f41223          	sh	a5,132(s0)
4001a334:	bf4d                	j	4001a2e6 <r_lld_con_rx+0xd2>
4001a336:	f80b2783          	lw	a5,-128(s6)
4001a33a:	40000513          	li	a0,1024
4001a33e:	0bc7a783          	lw	a5,188(a5)
4001a342:	9782                	jalr	a5
4001a344:	9556                	add	a0,a0,s5
4001a346:	00055783          	lhu	a5,0(a0)
4001a34a:	00895693          	srli	a3,s2,0x8
4001a34e:	08f41c23          	sh	a5,152(s0)
4001a352:	dad1                	beqz	a3,4001a2e6 <r_lld_con_rx+0xd2>
4001a354:	00397613          	andi	a2,s2,3
4001a358:	d659                	beqz	a2,4001a2e6 <r_lld_con_rx+0xd2>
4001a35a:	00dd7a63          	bgeu	s10,a3,4001a36e <r_lld_con_rx+0x15a>
4001a35e:	08445783          	lhu	a5,132(s0)
4001a362:	0207f793          	andi	a5,a5,32
4001a366:	c781                	beqz	a5,4001a36e <r_lld_con_rx+0x15a>
4001a368:	16f1                	addi	a3,a3,-4
4001a36a:	06c2                	slli	a3,a3,0x10
4001a36c:	82c1                	srli	a3,a3,0x10
4001a36e:	f8ca2783          	lw	a5,-116(s4)
4001a372:	85a2                	mv	a1,s0
4001a374:	854e                	mv	a0,s3
4001a376:	3947a783          	lw	a5,916(a5)
4001a37a:	9782                	jalr	a5
4001a37c:	f52d                	bnez	a0,4001a2e6 <r_lld_con_rx+0xd2>
4001a37e:	f80b2783          	lw	a5,-128(s6)
4001a382:	6505                	lui	a0,0x1
4001a384:	04c9                	addi	s1,s1,18
4001a386:	0bc7a783          	lw	a5,188(a5)
4001a38a:	9782                	jalr	a5
4001a38c:	94aa                	add	s1,s1,a0
4001a38e:	00049023          	sh	zero,0(s1)
4001a392:	bf91                	j	4001a2e6 <r_lld_con_rx+0xd2>

Disassembly of section .text:
