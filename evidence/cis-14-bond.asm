
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

Disassembly of section .text:

4004deb6 <esp_rom_spiflash_write>:
4004deb6:	3fce07b7          	lui	a5,0x3fce0
4004deba:	ff47a783          	lw	a5,-12(a5) # 3fcdfff4 <rom_spiflash_legacy_funcs>
4004debe:	0187a303          	lw	t1,24(a5)
4004dec2:	00030363          	beqz	t1,4004dec8 <esp_rom_spiflash_write+0x12>
4004dec6:	8302                	jr	t1
4004dec8:	60002737          	lui	a4,0x60002
4004decc:	4f1c                	lw	a5,24(a4)
4004dece:	e00006b7          	lui	a3,0xe0000
4004ded2:	7179                	addi	sp,sp,-48
4004ded4:	16fd                	addi	a3,a3,-1 # dfffffff <SPIMEM0+0x7fffcfff>
4004ded6:	d226                	sw	s1,36(sp)
4004ded8:	d04a                	sw	s2,32(sp)
4004deda:	c85a                	sw	s6,16(sp)
4004dedc:	8ff5                	and	a5,a5,a3
4004dede:	d606                	sw	ra,44(sp)
4004dee0:	d422                	sw	s0,40(sp)
4004dee2:	ce4e                	sw	s3,28(sp)
4004dee4:	cc52                	sw	s4,24(sp)
4004dee6:	ca56                	sw	s5,20(sp)
4004dee8:	c65e                	sw	s7,12(sp)
4004deea:	cf1c                	sw	a5,24(a4)
4004deec:	4f5c                	lw	a5,28(a4)
4004deee:	3fce0b37          	lui	s6,0x3fce0
4004def2:	040006b7          	lui	a3,0x4000
4004def6:	892a                	mv	s2,a0
4004def8:	16fd                	addi	a3,a3,-1 # 3ffffff <RvExcFrameSize+0x3ffff6f>
4004defa:	ff0b2503          	lw	a0,-16(s6) # 3fcdfff0 <rom_spiflash_legacy_data>
4004defe:	8ff5                	and	a5,a5,a3
4004df00:	5c0006b7          	lui	a3,0x5c000
4004df04:	8fd5                	or	a5,a5,a3
4004df06:	cf5c                	sw	a5,28(a4)
4004df08:	4158                	lw	a4,4(a0)
4004df0a:	012607b3          	add	a5,a2,s2
4004df0e:	84b2                	mv	s1,a2
4004df10:	ff0b0b13          	addi	s6,s6,-16
4004df14:	00f77e63          	bgeu	a4,a5,4004df30 <esp_rom_spiflash_write+0x7a>
4004df18:	4505                	li	a0,1
4004df1a:	50b2                	lw	ra,44(sp)
4004df1c:	5422                	lw	s0,40(sp)
4004df1e:	5492                	lw	s1,36(sp)
4004df20:	5902                	lw	s2,32(sp)
4004df22:	49f2                	lw	s3,28(sp)
4004df24:	4a62                	lw	s4,24(sp)
4004df26:	4ad2                	lw	s5,20(sp)
4004df28:	4b42                	lw	s6,16(sp)
4004df2a:	4bb2                	lw	s7,12(sp)
4004df2c:	6145                	addi	sp,sp,48
4004df2e:	8082                	ret
4004df30:	01052983          	lw	s3,16(a0)
4004df34:	8bae                	mv	s7,a1
4004df36:	03397ab3          	remu	s5,s2,s3
4004df3a:	41598433          	sub	s0,s3,s5
4004df3e:	00867a63          	bgeu	a2,s0,4004df52 <esp_rom_spiflash_write+0x9c>
4004df42:	86b2                	mv	a3,a2
4004df44:	862e                	mv	a2,a1
4004df46:	85ca                	mv	a1,s2
4004df48:	ed8ff0ef          	jal	4004d620 <SPI_page_program>
4004df4c:	00a03533          	snez	a0,a0
4004df50:	b7e9                	j	4004df1a <esp_rom_spiflash_write+0x64>
4004df52:	862e                	mv	a2,a1
4004df54:	86a2                	mv	a3,s0
4004df56:	85ca                	mv	a1,s2
4004df58:	ec8ff0ef          	jal	4004d620 <SPI_page_program>
4004df5c:	fd55                	bnez	a0,4004df18 <esp_rom_spiflash_write+0x62>
4004df5e:	41348a33          	sub	s4,s1,s3
4004df62:	9a56                	add	s4,s4,s5
4004df64:	033a5a33          	divu	s4,s4,s3
4004df68:	4a81                	li	s5,0
4004df6a:	ffc47613          	andi	a2,s0,-4
4004df6e:	000b2503          	lw	a0,0(s6)
4004df72:	012405b3          	add	a1,s0,s2
4004df76:	965e                	add	a2,a2,s7
4004df78:	014ae563          	bltu	s5,s4,4004df82 <esp_rom_spiflash_write+0xcc>
4004df7c:	408486b3          	sub	a3,s1,s0
4004df80:	b7e1                	j	4004df48 <esp_rom_spiflash_write+0x92>
4004df82:	86ce                	mv	a3,s3
4004df84:	e9cff0ef          	jal	4004d620 <SPI_page_program>
4004df88:	f941                	bnez	a0,4004df18 <esp_rom_spiflash_write+0x62>
4004df8a:	0a85                	addi	s5,s5,1
4004df8c:	944e                	add	s0,s0,s3
4004df8e:	0ffafa93          	zext.b	s5,s5
4004df92:	bfe1                	j	4004df6a <esp_rom_spiflash_write+0xb4>

/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

Disassembly of section .text:

4004df94 <esp_rom_spiflash_read>:
4004df94:	3fce07b7          	lui	a5,0x3fce0
4004df98:	ff47a783          	lw	a5,-12(a5) # 3fcdfff4 <rom_spiflash_legacy_funcs>
4004df9c:	0147a303          	lw	t1,20(a5)
4004dfa0:	00030363          	beqz	t1,4004dfa6 <esp_rom_spiflash_read+0x12>
4004dfa4:	8302                	jr	t1
4004dfa6:	1101                	addi	sp,sp,-32
4004dfa8:	c84a                	sw	s2,16(sp)
4004dfaa:	3fce0937          	lui	s2,0x3fce0
4004dfae:	cc22                	sw	s0,24(sp)
4004dfb0:	842a                	mv	s0,a0
4004dfb2:	ff092503          	lw	a0,-16(s2) # 3fcdfff0 <rom_spiflash_legacy_data>
4004dfb6:	ca26                	sw	s1,20(sp)
4004dfb8:	c632                	sw	a2,12(sp)
4004dfba:	84ae                	mv	s1,a1
4004dfbc:	ce06                	sw	ra,28(sp)
4004dfbe:	a40ff0ef          	jal	4004d1fe <Wait_SPI_Idle>
4004dfc2:	600027b7          	lui	a5,0x60002
4004dfc6:	4798                	lw	a4,8(a5)
4004dfc8:	01002637          	lui	a2,0x1002
4004dfcc:	ff090813          	addi	a6,s2,-16
4004dfd0:	00c775b3          	and	a1,a4,a2
4004dfd4:	46b2                	lw	a3,12(sp)
4004dfd6:	06c59363          	bne	a1,a2,4004e03c <esp_rom_spiflash_read+0xa8>
4004dfda:	4f98                	lw	a4,24(a5)
4004dfdc:	f8000637          	lui	a2,0xf8000
4004dfe0:	167d                	addi	a2,a2,-1 # f7ffffff <SPIMEM0+0x97ffcfff>
4004dfe2:	8f71                	and	a4,a4,a2
4004dfe4:	cf98                	sw	a4,24(a5)
4004dfe6:	4f98                	lw	a4,24(a5)
4004dfe8:	70000637          	lui	a2,0x70000
4004dfec:	040005b7          	lui	a1,0x4000
4004dff0:	8f51                	or	a4,a4,a2
4004dff2:	cf98                	sw	a4,24(a5)
4004dff4:	4fd8                	lw	a4,28(a5)
4004dff6:	15fd                	addi	a1,a1,-1 # 3ffffff <RvExcFrameSize+0x3ffff6f>
4004dff8:	0eb60613          	addi	a2,a2,235 # 700000eb <SPIMEM0+0xfffd0eb>
4004dffc:	8f6d                	and	a4,a4,a1
4004dffe:	5c0005b7          	lui	a1,0x5c000
4004e002:	8f4d                	or	a4,a4,a1
4004e004:	cfd8                	sw	a4,28(a5)
4004e006:	00082703          	lw	a4,0(a6)
4004e00a:	4fcc                	lw	a1,28(a5)
4004e00c:	01974703          	lbu	a4,25(a4)
4004e010:	fc05f593          	andi	a1,a1,-64
4004e014:	0715                	addi	a4,a4,5
4004e016:	03f77713          	andi	a4,a4,63
4004e01a:	8f4d                	or	a4,a4,a1
4004e01c:	cfd8                	sw	a4,28(a5)
4004e01e:	d390                	sw	a2,32(a5)
4004e020:	00082503          	lw	a0,0(a6)
4004e024:	8626                	mv	a2,s1
4004e026:	85a2                	mv	a1,s0
4004e028:	ff1fe0ef          	jal	4004d018 <SPI_read_data>
4004e02c:	40f2                	lw	ra,28(sp)
4004e02e:	4462                	lw	s0,24(sp)
4004e030:	44d2                	lw	s1,20(sp)
4004e032:	4942                	lw	s2,16(sp)
4004e034:	00a03533          	snez	a0,a0
4004e038:	6105                	addi	sp,sp,32
4004e03a:	8082                	ret
4004e03c:	f80005b7          	lui	a1,0xf8000
4004e040:	01271513          	slli	a0,a4,0x12
4004e044:	00082603          	lw	a2,0(a6)
4004e048:	15fd                	addi	a1,a1,-1 # f7ffffff <SPIMEM0+0x97ffcfff>
4004e04a:	0a055c63          	bgez	a0,4004e102 <esp_rom_spiflash_read+0x16e>
4004e04e:	4f88                	lw	a0,24(a5)
4004e050:	8de9                	and	a1,a1,a0
4004e052:	cf8c                	sw	a1,24(a5)
4004e054:	4f8c                	lw	a1,24(a5)
4004e056:	50000537          	lui	a0,0x50000
4004e05a:	8dc9                	or	a1,a1,a0
4004e05c:	cf8c                	sw	a1,24(a5)
4004e05e:	00871593          	slli	a1,a4,0x8
4004e062:	0405d163          	bgez	a1,4004e0a4 <esp_rom_spiflash_read+0x110>
4004e066:	4f98                	lw	a4,24(a5)
4004e068:	200005b7          	lui	a1,0x20000
4004e06c:	8f4d                	or	a4,a4,a1
4004e06e:	cf98                	sw	a4,24(a5)
4004e070:	4fd8                	lw	a4,28(a5)
4004e072:	040005b7          	lui	a1,0x4000
4004e076:	15fd                	addi	a1,a1,-1 # 3ffffff <RvExcFrameSize+0x3ffff6f>
4004e078:	8f6d                	and	a4,a4,a1
4004e07a:	5c0005b7          	lui	a1,0x5c000
4004e07e:	8f4d                	or	a4,a4,a1
4004e080:	cfd8                	sw	a4,28(a5)
4004e082:	01964703          	lbu	a4,25(a2)
4004e086:	4fcc                	lw	a1,28(a5)
4004e088:	070d                	addi	a4,a4,3
4004e08a:	fc05f613          	andi	a2,a1,-64
4004e08e:	03f77713          	andi	a4,a4,63
4004e092:	8f51                	or	a4,a4,a2
4004e094:	cfd8                	sw	a4,28(a5)
4004e096:	5398                	lw	a4,32(a5)
4004e098:	7641                	lui	a2,0xffff0
4004e09a:	8f71                	and	a4,a4,a2
4004e09c:	0bb76713          	ori	a4,a4,187
4004e0a0:	d398                	sw	a4,32(a5)
4004e0a2:	bfbd                	j	4004e020 <esp_rom_spiflash_read+0x8c>
4004e0a4:	00b71593          	slli	a1,a4,0xb
4004e0a8:	0405d263          	bgez	a1,4004e0ec <esp_rom_spiflash_read+0x158>
4004e0ac:	70000737          	lui	a4,0x70000
4004e0b0:	06b70713          	addi	a4,a4,107 # 7000006b <SPIMEM0+0xfffd06b>
4004e0b4:	d398                	sw	a4,32(a5)
4004e0b6:	60002737          	lui	a4,0x60002
4004e0ba:	4f1c                	lw	a5,24(a4)
4004e0bc:	200005b7          	lui	a1,0x20000
4004e0c0:	8fcd                	or	a5,a5,a1
4004e0c2:	cf1c                	sw	a5,24(a4)
4004e0c4:	4f5c                	lw	a5,28(a4)
4004e0c6:	040005b7          	lui	a1,0x4000
4004e0ca:	15fd                	addi	a1,a1,-1 # 3ffffff <RvExcFrameSize+0x3ffff6f>
4004e0cc:	8fed                	and	a5,a5,a1
4004e0ce:	5c0005b7          	lui	a1,0x5c000
4004e0d2:	8fcd                	or	a5,a5,a1
4004e0d4:	cf5c                	sw	a5,28(a4)
4004e0d6:	01964783          	lbu	a5,25(a2) # ffff0019 <SPIMEM0+0x9ffed019>
4004e0da:	4f4c                	lw	a1,28(a4)
4004e0dc:	079d                	addi	a5,a5,7 # 60002007 <SPIMEM1+0x7>
4004e0de:	03f7f793          	andi	a5,a5,63
4004e0e2:	fc05f613          	andi	a2,a1,-64
4004e0e6:	8fd1                	or	a5,a5,a2
4004e0e8:	cf5c                	sw	a5,28(a4)
4004e0ea:	bf1d                	j	4004e020 <esp_rom_spiflash_read+0x8c>
4004e0ec:	01171593          	slli	a1,a4,0x11
4004e0f0:	70000737          	lui	a4,0x70000
4004e0f4:	0005d563          	bgez	a1,4004e0fe <esp_rom_spiflash_read+0x16a>
4004e0f8:	03b70713          	addi	a4,a4,59 # 7000003b <SPIMEM0+0xfffd03b>
4004e0fc:	bf65                	j	4004e0b4 <esp_rom_spiflash_read+0x120>
4004e0fe:	072d                	addi	a4,a4,11
4004e100:	bf55                	j	4004e0b4 <esp_rom_spiflash_read+0x120>
4004e102:	4f98                	lw	a4,24(a5)
4004e104:	8df9                	and	a1,a1,a4
4004e106:	cf8c                	sw	a1,24(a5)
4004e108:	01964703          	lbu	a4,25(a2)
4004e10c:	eb1d                	bnez	a4,4004e142 <esp_rom_spiflash_read+0x1ae>
4004e10e:	4f98                	lw	a4,24(a5)
4004e110:	e0000637          	lui	a2,0xe0000
4004e114:	167d                	addi	a2,a2,-1 # dfffffff <SPIMEM0+0x7fffcfff>
4004e116:	8f71                	and	a4,a4,a2
4004e118:	cf98                	sw	a4,24(a5)
4004e11a:	600027b7          	lui	a5,0x60002
4004e11e:	4f98                	lw	a4,24(a5)
4004e120:	50000637          	lui	a2,0x50000
4004e124:	8f51                	or	a4,a4,a2
4004e126:	cf98                	sw	a4,24(a5)
4004e128:	4fd8                	lw	a4,28(a5)
4004e12a:	04000637          	lui	a2,0x4000
4004e12e:	167d                	addi	a2,a2,-1 # 3ffffff <RvExcFrameSize+0x3ffff6f>
4004e130:	8f71                	and	a4,a4,a2
4004e132:	5c000637          	lui	a2,0x5c000
4004e136:	8f51                	or	a4,a4,a2
4004e138:	cfd8                	sw	a4,28(a5)
4004e13a:	70000737          	lui	a4,0x70000
4004e13e:	070d                	addi	a4,a4,3 # 70000003 <SPIMEM0+0xfffd003>
4004e140:	b785                	j	4004e0a0 <esp_rom_spiflash_read+0x10c>
4004e142:	4f98                	lw	a4,24(a5)
4004e144:	200005b7          	lui	a1,0x20000
4004e148:	8f4d                	or	a4,a4,a1
4004e14a:	cf98                	sw	a4,24(a5)
4004e14c:	01964703          	lbu	a4,25(a2) # 5c000019 <_bss_end+0x1bfa6a89>
4004e150:	4fcc                	lw	a1,28(a5)
4004e152:	177d                	addi	a4,a4,-1
4004e154:	03f77713          	andi	a4,a4,63
4004e158:	fc05f613          	andi	a2,a1,-64
4004e15c:	8f51                	or	a4,a4,a2
4004e15e:	cfd8                	sw	a4,28(a5)
4004e160:	bf6d                	j	4004e11a <esp_rom_spiflash_read+0x186>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40394ec8 <read_bond>:
40394ec8:	00251693          	slli	a3,a0,0x2
40394ecc:	83818713          	addi	a4,gp,-1992 # 3fcbc038 <latest>
40394ed0:	715d                	addi	sp,sp,-80
40394ed2:	9736                	add	a4,a4,a3
40394ed4:	c2a6                	sw	s1,68(sp)
40394ed6:	84aa                	mv	s1,a0
40394ed8:	4308                	lw	a0,0(a4)
40394eda:	c4a2                	sw	s0,72(sp)
40394edc:	c686                	sw	ra,76(sp)
40394ede:	c0ca                	sw	s2,64(sp)
40394ee0:	10500413          	li	s0,261
40394ee4:	06054163          	bltz	a0,40394f46 <read_bond+0x7e>
40394ee8:	892e                	mv	s2,a1
40394eea:	858a                	mv	a1,sp
40394eec:	f3bff0ef          	jal	40394e26 <slot_read>
40394ef0:	842a                	mv	s0,a0
40394ef2:	e529                	bnez	a0,40394f3c <read_bond+0x74>
40394ef4:	850a                	mv	a0,sp
40394ef6:	f8bff0ef          	jal	40394e80 <valid_slot>
40394efa:	10300413          	li	s0,259
40394efe:	cd1d                	beqz	a0,40394f3c <read_bond+0x74>
40394f00:	3fcc95b7          	lui	a1,0x3fcc9
40394f04:	4619                	li	a2,6
40394f06:	a0c58593          	addi	a1,a1,-1524 # 3fcc8a0c <public_addr>
40394f0a:	00510513          	addi	a0,sp,5
40394f0e:	ad4fe0ef          	jal	403931e2 <memcmp>
40394f12:	e50d                	bnez	a0,40394f3c <read_bond+0x74>
40394f14:	409007b3          	neg	a5,s1
40394f18:	3fcc45b7          	lui	a1,0x3fcc4
40394f1c:	8b9d                	andi	a5,a5,7
40394f1e:	20458593          	addi	a1,a1,516 # 3fcc4204 <buds>
40394f22:	461d                	li	a2,7
40394f24:	95be                	add	a1,a1,a5
40394f26:	00b10513          	addi	a0,sp,11
40394f2a:	ab8fe0ef          	jal	403931e2 <memcmp>
40394f2e:	842a                	mv	s0,a0
40394f30:	e115                	bnez	a0,40394f54 <read_bond+0x8c>
40394f32:	4679                	li	a2,30
40394f34:	004c                	addi	a1,sp,4
40394f36:	854a                	mv	a0,s2
40394f38:	9d4fe0ef          	jal	4039310c <memcpy>
40394f3c:	04000593          	li	a1,64
40394f40:	850a                	mv	a0,sp
40394f42:	9a1ff0ef          	jal	403948e2 <zero_secret>
40394f46:	40b6                	lw	ra,76(sp)
40394f48:	8522                	mv	a0,s0
40394f4a:	4426                	lw	s0,72(sp)
40394f4c:	4496                	lw	s1,68(sp)
40394f4e:	4906                	lw	s2,64(sp)
40394f50:	6161                	addi	sp,sp,80
40394f52:	8082                	ret
40394f54:	10300413          	li	s0,259
40394f58:	b7d5                	j	40394f3c <read_bond+0x74>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40395904 <start_encryption>:
40395904:	7179                	addi	sp,sp,-48
40395906:	d422                	sw	s0,40(sp)
40395908:	4671                	li	a2,28
4039590a:	842a                	mv	s0,a0
4039590c:	4581                	li	a1,0
4039590e:	0048                	addi	a0,sp,4
40395910:	d606                	sw	ra,44(sp)
40395912:	d226                	sw	s1,36(sp)
40395914:	ffc6b097          	auipc	ra,0xffc6b
40395918:	a40080e7          	jalr	-1472(ra) # 40000354 <memset>
4039591c:	8541d783          	lhu	a5,-1964(gp) # 3fcbc054 <link>
40395920:	4641                	li	a2,16
40395922:	85a2                	mv	a1,s0
40395924:	00c10533          	add	a0,sp,a2
40395928:	00f11223          	sh	a5,4(sp)
4039592c:	fe0fd0ef          	jal	4039310c <memcpy>
40395930:	6509                	lui	a0,0x2
40395932:	3fcc97b7          	lui	a5,0x3fcc9
40395936:	4671                	li	a2,28
40395938:	004c                	addi	a1,sp,4
4039593a:	3fcc9437          	lui	s0,0x3fcc9
4039593e:	0565                	addi	a0,a0,25 # 2019 <CSR_UINTSTATUS+0x1368>
40395940:	9e07aa23          	sw	zero,-1548(a5) # 3fcc89f4 <enc_error>
40395944:	a0042223          	sw	zero,-1532(s0) # 3fcc8a04 <encrypted>
40395948:	dc7ff0ef          	jal	4039570e <command>
4039594c:	84aa                	mv	s1,a0
4039594e:	45f1                	li	a1,28
40395950:	0048                	addi	a0,sp,4
40395952:	f91fe0ef          	jal	403948e2 <zero_secret>
40395956:	fa400513          	li	a0,-92
4039595a:	ec8d                	bnez	s1,40395994 <start_encryption+0x90>
4039595c:	a0442783          	lw	a5,-1532(s0)
40395960:	c78d                	beqz	a5,4039598a <start_encryption+0x86>
40395962:	a0442703          	lw	a4,-1532(s0)
40395966:	4785                	li	a5,1
40395968:	fa300513          	li	a0,-93
4039596c:	02f71463          	bne	a4,a5,40395994 <start_encryption+0x90>
40395970:	3fcc97b7          	lui	a5,0x3fcc9
40395974:	a807a503          	lw	a0,-1408(a5) # 3fcc8a80 <ended>
40395978:	00153513          	seqz	a0,a0
4039597c:	40a00533          	neg	a0,a0
40395980:	05d57513          	andi	a0,a0,93
40395984:	fa350513          	addi	a0,a0,-93
40395988:	a031                	j	40395994 <start_encryption+0x90>
4039598a:	4581                	li	a1,0
4039598c:	4501                	li	a0,0
4039598e:	afdff0ef          	jal	4039548a <sm_wait>
40395992:	d961                	beqz	a0,40395962 <start_encryption+0x5e>
40395994:	50b2                	lw	ra,44(sp)
40395996:	5422                	lw	s0,40(sp)
40395998:	5492                	lw	s1,36(sp)
4039599a:	6145                	addi	sp,sp,48
4039599c:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40398d74 <radio_watch_begin>:
40398d74:	3fcc97b7          	lui	a5,0x3fcc9
40398d78:	ac07a023          	sw	zero,-1344(a5) # 3fcc8ac0 <watch_valid>
40398d7c:	3fcc97b7          	lui	a5,0x3fcc9
40398d80:	aa07ae23          	sw	zero,-1348(a5) # 3fcc8abc <watch_last>
40398d84:	3fcc97b7          	lui	a5,0x3fcc9
40398d88:	ac07a423          	sw	zero,-1336(a5) # 3fcc8ac8 <acl_seen>
40398d8c:	0330000f          	fence	rw,rw
40398d90:	3fcc97b7          	lui	a5,0x3fcc9
40398d94:	4705                	li	a4,1
40398d96:	ace7a223          	sw	a4,-1340(a5) # 3fcc8ac4 <watch_only>
40398d9a:	8581a683          	lw	a3,-1960(gp) # 3fcbc058 <owner>
40398d9e:	4715                	li	a4,5
40398da0:	02d76463          	bltu	a4,a3,40398dc8 <radio_watch_begin+0x54>
40398da4:	8581a783          	lw	a5,-1960(gp) # 3fcbc058 <owner>
40398da8:	05a00713          	li	a4,90
40398dac:	02e787b3          	mul	a5,a5,a4
40398db0:	3fcc9737          	lui	a4,0x3fcc9
40398db4:	af472703          	lw	a4,-1292(a4) # 3fcc8af4 <cs>
40398db8:	05078793          	addi	a5,a5,80
40398dbc:	97ba                	add	a5,a5,a4
40398dbe:	0007d503          	lhu	a0,0(a5)
40398dc2:	0542                	slli	a0,a0,0x10
40398dc4:	8141                	srli	a0,a0,0x10
40398dc6:	8082                	ret
40398dc8:	6541                	lui	a0,0x10
40398dca:	157d                	addi	a0,a0,-1 # ffff <CSR_UINTSTATUS+0xf34e>
40398dcc:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40398dce <radio_watch_end>:
40398dce:	1101                	addi	sp,sp,-32
40398dd0:	3fcc97b7          	lui	a5,0x3fcc9
40398dd4:	ce06                	sw	ra,28(sp)
40398dd6:	cc22                	sw	s0,24(sp)
40398dd8:	ca26                	sw	s1,20(sp)
40398dda:	ac07a223          	sw	zero,-1340(a5) # 3fcc8ac4 <watch_only>
40398dde:	85aa                	mv	a1,a0
40398de0:	0330000f          	fence	rw,rw
40398de4:	8581a683          	lw	a3,-1960(gp) # 3fcbc058 <owner>
40398de8:	4715                	li	a4,5
40398dea:	08d76563          	bltu	a4,a3,40398e74 <radio_watch_end+0xa6>
40398dee:	8581a783          	lw	a5,-1960(gp) # 3fcbc058 <owner>
40398df2:	05a00713          	li	a4,90
40398df6:	02e787b3          	mul	a5,a5,a4
40398dfa:	3fcc9737          	lui	a4,0x3fcc9
40398dfe:	af472703          	lw	a4,-1292(a4) # 3fcc8af4 <cs>
40398e02:	05078793          	addi	a5,a5,80
40398e06:	97ba                	add	a5,a5,a4
40398e08:	0007d603          	lhu	a2,0(a5)
40398e0c:	0642                	slli	a2,a2,0x10
40398e0e:	8241                	srli	a2,a2,0x10
40398e10:	3fcc9437          	lui	s0,0x3fcc9
40398e14:	abc42803          	lw	a6,-1348(s0) # 3fcc8abc <watch_last>
40398e18:	3fcc97b7          	lui	a5,0x3fcc9
40398e1c:	3fcc94b7          	lui	s1,0x3fcc9
40398e20:	ac87a683          	lw	a3,-1336(a5) # 3fcc8ac8 <acl_seen>
40398e24:	41060833          	sub	a6,a2,a6
40398e28:	ac04a703          	lw	a4,-1344(s1) # 3fcc8ac0 <watch_valid>
40398e2c:	abc42783          	lw	a5,-1348(s0)
40398e30:	0842                	slli	a6,a6,0x10
40398e32:	3fcc0537          	lui	a0,0x3fcc0
40398e36:	01085813          	srli	a6,a6,0x10
40398e3a:	4f450513          	addi	a0,a0,1268 # 3fcc04f4 <__c.2+0x3b0c>
40398e3e:	c642                	sw	a6,12(sp)
40398e40:	c42e                	sw	a1,8(sp)
40398e42:	6bc210ef          	jal	403ba4fe <printf>
40398e46:	4832                	lw	a6,12(sp)
40398e48:	ac04a783          	lw	a5,-1344(s1)
40398e4c:	00483813          	sltiu	a6,a6,4
40398e50:	02080563          	beqz	a6,40398e7a <radio_watch_end+0xac>
40398e54:	c39d                	beqz	a5,40398e7a <radio_watch_end+0xac>
40398e56:	abc42503          	lw	a0,-1348(s0)
40398e5a:	45a2                	lw	a1,8(sp)
40398e5c:	8d0d                	sub	a0,a0,a1
40398e5e:	0542                	slli	a0,a0,0x10
40398e60:	8141                	srli	a0,a0,0x10
40398e62:	03253513          	sltiu	a0,a0,50
40398e66:	00153513          	seqz	a0,a0
40398e6a:	40f2                	lw	ra,28(sp)
40398e6c:	4462                	lw	s0,24(sp)
40398e6e:	44d2                	lw	s1,20(sp)
40398e70:	6105                	addi	sp,sp,32
40398e72:	8082                	ret
40398e74:	6641                	lui	a2,0x10
40398e76:	167d                	addi	a2,a2,-1 # ffff <CSR_UINTSTATUS+0xf34e>
40398e78:	bf61                	j	40398e10 <radio_watch_end+0x42>
40398e7a:	4501                	li	a0,0
40398e7c:	b7fd                	j	40398e6a <radio_watch_end+0x9c>
403967a4:	9c4080e7          	jalr	-1596(ra) # 40000164 <esp_rom_spiflash_attach>
403967c4:	974080e7          	jalr	-1676(ra) # 40000134 <esp_rom_spiflash_config_param>
4039685c:	8d8080e7          	jalr	-1832(ra) # 40000130 <esp_rom_spiflash_read>
40396ab2:	c16fe0ef          	jal	40394ec8 <read_bond>
40397642:	887fd0ef          	jal	40394ec8 <read_bond>
4039764e:	ab6fe0ef          	jal	40395904 <start_encryption>
40397c26:	cdffd0ef          	jal	40395904 <start_encryption>
40397d2a:	406080e7          	jalr	1030(ra) # 4000012c <esp_rom_spiflash_write>
4039831e:	257000ef          	jal	40398d74 <radio_watch_begin>
40398396:	239000ef          	jal	40398dce <radio_watch_end>
4039848a:	6d1000ef          	jal	4039935a <radio_cis>
