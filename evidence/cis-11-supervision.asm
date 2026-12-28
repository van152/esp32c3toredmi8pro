
/workspace/esp_dev/env/opt/espressif/tools/esp-rom-elfs/20260528//esp32c3_rev3_rom.elf:     file format elf32-littleriscv


Disassembly of section .fixed.text:

Disassembly of section .init.text:

Disassembly of section .bt_text:

4001997a <r_lld_con_sched>:
4001997a:	3fce07b7          	lui	a5,0x3fce0
4001997e:	00251713          	slli	a4,a0,0x2
40019982:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40019986:	715d                	addi	sp,sp,-80
40019988:	97ba                	add	a5,a5,a4
4001998a:	c4a2                	sw	s0,72(sp)
4001998c:	4380                	lw	s0,0(a5)
4001998e:	c0ca                	sw	s2,64(sp)
40019990:	3fce0937          	lui	s2,0x3fce0
40019994:	c2a6                	sw	s1,68(sp)
40019996:	dc52                	sw	s4,56(sp)
40019998:	c686                	sw	ra,76(sp)
4001999a:	de4e                	sw	s3,60(sp)
4001999c:	da56                	sw	s5,52(sp)
4001999e:	d85a                	sw	s6,48(sp)
400199a0:	d65e                	sw	s7,44(sp)
400199a2:	d462                	sw	s8,40(sp)
400199a4:	d266                	sw	s9,36(sp)
400199a6:	d06a                	sw	s10,32(sp)
400199a8:	ce6e                	sw	s11,28(sp)
400199aa:	96c90793          	addi	a5,s2,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
400199ae:	01a7cc03          	lbu	s8,26(a5)
400199b2:	08445783          	lhu	a5,132(s0)
400199b6:	96c90813          	addi	a6,s2,-1684
400199ba:	470d                	li	a4,3
400199bc:	0037f693          	andi	a3,a5,3
400199c0:	c642                	sw	a6,12(sp)
400199c2:	8a2a                	mv	s4,a0
400199c4:	0c06                	slli	s8,s8,0x1
400199c6:	4424                	lw	s1,72(s0)
400199c8:	04644503          	lbu	a0,70(s0)
400199cc:	04e69263          	bne	a3,a4,40019a10 <r_lld_con_sched+0x96>
400199d0:	08040b23          	sb	zero,150(s0)
400199d4:	ce15                	beqz	a2,40019a10 <r_lld_con_sched+0x96>
400199d6:	07245703          	lhu	a4,114(s0)
400199da:	cb1d                	beqz	a4,40019a10 <r_lld_con_sched+0x96>
400199dc:	4047f693          	andi	a3,a5,1028
400199e0:	40000613          	li	a2,1024
400199e4:	02c69663          	bne	a3,a2,40019a10 <r_lld_con_sched+0x96>
400199e8:	0087f693          	andi	a3,a5,8
400199ec:	e295                	bnez	a3,40019a10 <r_lld_con_sched+0x96>
400199ee:	e10d                	bnez	a0,40019a10 <r_lld_con_sched+0x96>
400199f0:	5074                	lw	a3,100(s0)
400199f2:	02d706b3          	mul	a3,a4,a3
400199f6:	94b6                	add	s1,s1,a3
400199f8:	100006b7          	lui	a3,0x10000
400199fc:	16fd                	addi	a3,a3,-1 # fffffff <RvExcFrameSize+0xfffff6f>
400199fe:	8cf5                	and	s1,s1,a3
40019a00:	07e45683          	lhu	a3,126(s0)
40019a04:	9736                	add	a4,a4,a3
40019a06:	06e41f23          	sh	a4,126(s0)
40019a0a:	4705                	li	a4,1
40019a0c:	08e40b23          	sb	a4,150(s0)
40019a10:	10000637          	lui	a2,0x10000
40019a14:	08000737          	lui	a4,0x8000
40019a18:	167d                	addi	a2,a2,-1 # fffffff <RvExcFrameSize+0xfffff6f>
40019a1a:	1779                	addi	a4,a4,-2 # 7fffffe <RvExcFrameSize+0x7ffff6e>
40019a1c:	409586b3          	sub	a3,a1,s1
40019a20:	8ef1                	and	a3,a3,a2
40019a22:	26d77b63          	bgeu	a4,a3,40019c98 <r_lld_con_sched+0x31e>
40019a26:	4685                	li	a3,1
40019a28:	05842903          	lw	s2,88(s0)
40019a2c:	08d51663          	bne	a0,a3,40019ab8 <r_lld_con_sched+0x13e>
40019a30:	04344683          	lbu	a3,67(s0)
40019a34:	e2d1                	bnez	a3,40019ab8 <r_lld_con_sched+0x13e>
40019a36:	07e45583          	lhu	a1,126(s0)
40019a3a:	07c45683          	lhu	a3,124(s0)
40019a3e:	96ae                	add	a3,a3,a1
40019a40:	04445583          	lhu	a1,68(s0)
40019a44:	8e8d                	sub	a3,a3,a1
40019a46:	06c2                	slli	a3,a3,0x10
40019a48:	65a1                	lui	a1,0x8
40019a4a:	82c1                	srli	a3,a3,0x10
40019a4c:	15f9                	addi	a1,a1,-2 # 7ffe <RvExcFrameSize+0x7f6e>
40019a4e:	06d5e563          	bltu	a1,a3,40019ab8 <r_lld_con_sched+0x13e>
40019a52:	04244703          	lbu	a4,66(s0)
40019a56:	ef05                	bnez	a4,40019a8e <r_lld_con_sched+0x114>
40019a58:	03c45703          	lhu	a4,60(s0)
40019a5c:	8b85                	andi	a5,a5,1
40019a5e:	94ba                	add	s1,s1,a4
40019a60:	8cf1                	and	s1,s1,a2
40019a62:	c791                	beqz	a5,40019a6e <r_lld_con_sched+0xf4>
40019a64:	04045703          	lhu	a4,64(s0)
40019a68:	8305                	srli	a4,a4,0x1
40019a6a:	94ba                	add	s1,s1,a4
40019a6c:	8cf1                	and	s1,s1,a2
40019a6e:	5858                	lw	a4,52(s0)
40019a70:	d078                	sw	a4,100(s0)
40019a72:	03e45703          	lhu	a4,62(s0)
40019a76:	06e41923          	sh	a4,114(s0)
40019a7a:	5c18                	lw	a4,56(s0)
40019a7c:	d438                	sw	a4,104(s0)
40019a7e:	4705                	li	a4,1
40019a80:	04e40123          	sb	a4,66(s0)
40019a84:	22079363          	bnez	a5,40019caa <r_lld_con_sched+0x330>
40019a88:	4785                	li	a5,1
40019a8a:	04f401a3          	sb	a5,67(s0)
40019a8e:	07e45703          	lhu	a4,126(s0)
40019a92:	07c45783          	lhu	a5,124(s0)
40019a96:	66c1                	lui	a3,0x10
40019a98:	10000637          	lui	a2,0x10000
40019a9c:	97ba                	add	a5,a5,a4
40019a9e:	04445703          	lhu	a4,68(s0)
40019aa2:	8926                	mv	s2,s1
40019aa4:	16fd                	addi	a3,a3,-1 # ffff <RvExcFrameSize+0xff6f>
40019aa6:	8f99                	sub	a5,a5,a4
40019aa8:	07c2                	slli	a5,a5,0x10
40019aaa:	83c1                	srli	a5,a5,0x10
40019aac:	167d                	addi	a2,a2,-1 # fffffff <RvExcFrameSize+0xfffff6f>
40019aae:	17fd                	addi	a5,a5,-1
40019ab0:	07c2                	slli	a5,a5,0x10
40019ab2:	83c1                	srli	a5,a5,0x10
40019ab4:	20d79a63          	bne	a5,a3,40019cc8 <r_lld_con_sched+0x34e>
40019ab8:	08445783          	lhu	a5,132(s0)
40019abc:	8b89                	andi	a5,a5,2
40019abe:	20078b63          	beqz	a5,40019cd4 <r_lld_con_sched+0x35a>
40019ac2:	06842d03          	lw	s10,104(s0)
40019ac6:	10000cb7          	lui	s9,0x10000
40019aca:	3ff1f9b7          	lui	s3,0x3ff1f
40019ace:	4b81                	li	s7,0
40019ad0:	1cfd                	addi	s9,s9,-1 # fffffff <RvExcFrameSize+0xfffff6f>
40019ad2:	3fce0db7          	lui	s11,0x3fce0
40019ad6:	3fce0ab7          	lui	s5,0x3fce0
40019ada:	3fce0b37          	lui	s6,0x3fce0
40019ade:	e9498993          	addi	s3,s3,-364 # 3ff1ee94 <rwip_priority>
40019ae2:	412487b3          	sub	a5,s1,s2
40019ae6:	0197f7b3          	and	a5,a5,s9
40019aea:	08445683          	lhu	a3,132(s0)
40019aee:	20fd6463          	bltu	s10,a5,40019cf6 <r_lld_con_sched+0x37c>
40019af2:	8a85                	andi	a3,a3,1
40019af4:	22068d63          	beqz	a3,40019d2e <r_lld_con_sched+0x3b4>
40019af8:	483c                	lw	a5,80(s0)
40019afa:	06e41b83          	lh	s7,110(s0)
40019afe:	40f487b3          	sub	a5,s1,a5
40019b02:	0197fc33          	and	s8,a5,s9
40019b06:	f88aa783          	lw	a5,-120(s5) # 3fcdff88 <r_modules_funcs_p>
40019b0a:	28c7a783          	lw	a5,652(a5)
40019b0e:	9782                	jalr	a5
40019b10:	46d1                	li	a3,20
40019b12:	e509                	bnez	a0,40019b1c <r_lld_con_sched+0x1a2>
40019b14:	f9cb2783          	lw	a5,-100(s6) # 3fcdff9c <p_lld_env>
40019b18:	0d47d683          	lhu	a3,212(a5)
40019b1c:	07a45783          	lhu	a5,122(s0)
40019b20:	4601                	li	a2,0
40019b22:	97b6                	add	a5,a5,a3
40019b24:	038787b3          	mul	a5,a5,s8
40019b28:	64000693          	li	a3,1600
40019b2c:	02d7d7b3          	divu	a5,a5,a3
40019b30:	08445683          	lhu	a3,132(s0)
40019b34:	8a89                	andi	a3,a3,2
40019b36:	04078793          	addi	a5,a5,64
40019b3a:	00179c13          	slli	s8,a5,0x1
40019b3e:	ea89                	bnez	a3,40019b50 <r_lld_con_sched+0x1d6>
40019b40:	07045683          	lhu	a3,112(s0)
40019b44:	27100613          	li	a2,625
40019b48:	02c686b3          	mul	a3,a3,a2
40019b4c:	4605                	li	a2,1
40019b4e:	9c36                	add	s8,s8,a3
40019b50:	04644583          	lbu	a1,70(s0)
40019b54:	4685                	li	a3,1
40019b56:	18d59463          	bne	a1,a3,40019cde <r_lld_con_sched+0x364>
40019b5a:	04244683          	lbu	a3,66(s0)
40019b5e:	18068063          	beqz	a3,40019cde <r_lld_con_sched+0x364>
40019b62:	04344683          	lbu	a3,67(s0)
40019b66:	16069c63          	bnez	a3,40019cde <r_lld_con_sched+0x364>
40019b6a:	04045783          	lhu	a5,64(s0)
40019b6e:	27100693          	li	a3,625
40019b72:	02d787b3          	mul	a5,a5,a3
40019b76:	9c3e                	add	s8,s8,a5
40019b78:	001c5593          	srli	a1,s8,0x1
40019b7c:	27100613          	li	a2,625
40019b80:	02c5d6b3          	divu	a3,a1,a2
40019b84:	40bb8bb3          	sub	s7,s7,a1
40019b88:	40d487b3          	sub	a5,s1,a3
40019b8c:	02c686b3          	mul	a3,a3,a2
40019b90:	0197f7b3          	and	a5,a5,s9
40019b94:	9bb6                	add	s7,s7,a3
40019b96:	000bd763          	bgez	s7,40019ba4 <r_lld_con_sched+0x22a>
40019b9a:	17fd                	addi	a5,a5,-1
40019b9c:	0197f7b3          	and	a5,a5,s9
40019ba0:	271b8b93          	addi	s7,s7,625
40019ba4:	4c74                	lw	a3,92(s0)
40019ba6:	01742423          	sw	s7,8(s0)
40019baa:	96e2                	add	a3,a3,s8
40019bac:	c814                	sw	a3,16(s0)
40019bae:	c05c                	sw	a5,4(s0)
40019bb0:	f8cda783          	lw	a5,-116(s11) # 3fcdff8c <r_ip_funcs_p>
40019bb4:	8522                	mv	a0,s0
40019bb6:	6b07a783          	lw	a5,1712(a5)
40019bba:	9782                	jalr	a5
40019bbc:	16050b63          	beqz	a0,40019d32 <r_lld_con_sched+0x3b8>
40019bc0:	01644783          	lbu	a5,22(s0)
40019bc4:	0099c683          	lbu	a3,9(s3)
40019bc8:	04644603          	lbu	a2,70(s0)
40019bcc:	97b6                	add	a5,a5,a3
40019bce:	00f40b23          	sb	a5,22(s0)
40019bd2:	507c                	lw	a5,100(s0)
40019bd4:	4685                	li	a3,1
40019bd6:	94be                	add	s1,s1,a5
40019bd8:	07e45783          	lhu	a5,126(s0)
40019bdc:	0194f4b3          	and	s1,s1,s9
40019be0:	0785                	addi	a5,a5,1
40019be2:	07c2                	slli	a5,a5,0x10
40019be4:	83c1                	srli	a5,a5,0x10
40019be6:	06f41f23          	sh	a5,126(s0)
40019bea:	eed61ce3          	bne	a2,a3,40019ae2 <r_lld_con_sched+0x168>
40019bee:	04344683          	lbu	a3,67(s0)
40019bf2:	ee0698e3          	bnez	a3,40019ae2 <r_lld_con_sched+0x168>
40019bf6:	04445683          	lhu	a3,68(s0)
40019bfa:	8f95                	sub	a5,a5,a3
40019bfc:	07c45683          	lhu	a3,124(s0)
40019c00:	97b6                	add	a5,a5,a3
40019c02:	07c2                	slli	a5,a5,0x10
40019c04:	66a1                	lui	a3,0x8
40019c06:	83c1                	srli	a5,a5,0x10
40019c08:	16f9                	addi	a3,a3,-2 # 7ffe <RvExcFrameSize+0x7f6e>
40019c0a:	ecf6ece3          	bltu	a3,a5,40019ae2 <r_lld_con_sched+0x168>
40019c0e:	04244783          	lbu	a5,66(s0)
40019c12:	ebb9                	bnez	a5,40019c68 <r_lld_con_sched+0x2ee>
40019c14:	03c45783          	lhu	a5,60(s0)
40019c18:	08445703          	lhu	a4,132(s0)
40019c1c:	94be                	add	s1,s1,a5
40019c1e:	8b05                	andi	a4,a4,1
40019c20:	0194f4b3          	and	s1,s1,s9
40019c24:	c719                	beqz	a4,40019c32 <r_lld_con_sched+0x2b8>
40019c26:	04045783          	lhu	a5,64(s0)
40019c2a:	8385                	srli	a5,a5,0x1
40019c2c:	94be                	add	s1,s1,a5
40019c2e:	0194f4b3          	and	s1,s1,s9
40019c32:	585c                	lw	a5,52(s0)
40019c34:	d07c                	sw	a5,100(s0)
40019c36:	03e45783          	lhu	a5,62(s0)
40019c3a:	06f41923          	sh	a5,114(s0)
40019c3e:	5c1c                	lw	a5,56(s0)
40019c40:	d43c                	sw	a5,104(s0)
40019c42:	cb01                	beqz	a4,40019c52 <r_lld_con_sched+0x2d8>
40019c44:	f8cda783          	lw	a5,-116(s11)
40019c48:	08e44503          	lbu	a0,142(s0)
40019c4c:	36c7a783          	lw	a5,876(a5)
40019c50:	9782                	jalr	a5
40019c52:	08445783          	lhu	a5,132(s0)
40019c56:	4705                	li	a4,1
40019c58:	04e40123          	sb	a4,66(s0)
40019c5c:	8b85                	andi	a5,a5,1
40019c5e:	06842d03          	lw	s10,104(s0)
40019c62:	e399                	bnez	a5,40019c68 <r_lld_con_sched+0x2ee>
40019c64:	04e401a3          	sb	a4,67(s0)
40019c68:	07e45703          	lhu	a4,126(s0)
40019c6c:	07c45783          	lhu	a5,124(s0)
40019c70:	66c1                	lui	a3,0x10
40019c72:	8926                	mv	s2,s1
40019c74:	97ba                	add	a5,a5,a4
40019c76:	04445703          	lhu	a4,68(s0)
40019c7a:	16fd                	addi	a3,a3,-1 # ffff <RvExcFrameSize+0xff6f>
40019c7c:	8f99                	sub	a5,a5,a4
40019c7e:	07c2                	slli	a5,a5,0x10
40019c80:	83c1                	srli	a5,a5,0x10
40019c82:	17fd                	addi	a5,a5,-1
40019c84:	07c2                	slli	a5,a5,0x10
40019c86:	83c1                	srli	a5,a5,0x10
40019c88:	e4d78de3          	beq	a5,a3,40019ae2 <r_lld_con_sched+0x168>
40019c8c:	5070                	lw	a2,100(s0)
40019c8e:	40c90733          	sub	a4,s2,a2
40019c92:	01977933          	and	s2,a4,s9
40019c96:	b7f5                	j	40019c82 <r_lld_con_sched+0x308>
40019c98:	5074                	lw	a3,100(s0)
40019c9a:	94b6                	add	s1,s1,a3
40019c9c:	07e45683          	lhu	a3,126(s0)
40019ca0:	8cf1                	and	s1,s1,a2
40019ca2:	0685                	addi	a3,a3,1
40019ca4:	06d41f23          	sh	a3,126(s0)
40019ca8:	bb95                	j	40019a1c <r_lld_con_sched+0xa2>
40019caa:	3fce07b7          	lui	a5,0x3fce0
40019cae:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40019cb2:	08e44503          	lbu	a0,142(s0)
40019cb6:	36c7a783          	lw	a5,876(a5)
40019cba:	9782                	jalr	a5
40019cbc:	08445783          	lhu	a5,132(s0)
40019cc0:	8b85                	andi	a5,a5,1
40019cc2:	dc0796e3          	bnez	a5,40019a8e <r_lld_con_sched+0x114>
40019cc6:	b3c9                	j	40019a88 <r_lld_con_sched+0x10e>
40019cc8:	506c                	lw	a1,100(s0)
40019cca:	40b90733          	sub	a4,s2,a1
40019cce:	00c77933          	and	s2,a4,a2
40019cd2:	bbf1                	j	40019aae <r_lld_con_sched+0x134>
40019cd4:	507c                	lw	a5,100(s0)
40019cd6:	4d19                	li	s10,6
40019cd8:	02fd0d33          	mul	s10,s10,a5
40019cdc:	b3ed                	j	40019ac6 <r_lld_con_sched+0x14c>
40019cde:	e8061de3          	bnez	a2,40019b78 <r_lld_con_sched+0x1fe>
40019ce2:	5070                	lw	a2,100(s0)
40019ce4:	27100693          	li	a3,625
40019ce8:	02c686b3          	mul	a3,a3,a2
40019cec:	8285                	srli	a3,a3,0x1
40019cee:	ed468693          	addi	a3,a3,-300
40019cf2:	e8d7e3e3          	bltu	a5,a3,40019b78 <r_lld_con_sched+0x1fe>
40019cf6:	f8cda783          	lw	a5,-116(s11)
40019cfa:	4621                	li	a2,8
40019cfc:	3207a303          	lw	t1,800(a5)
40019d00:	08445783          	lhu	a5,132(s0)
40019d04:	8b89                	andi	a5,a5,2
40019d06:	e399                	bnez	a5,40019d0c <r_lld_con_sched+0x392>
40019d08:	03e00613          	li	a2,62
40019d0c:	4426                	lw	s0,72(sp)
40019d0e:	40b6                	lw	ra,76(sp)
40019d10:	4496                	lw	s1,68(sp)
40019d12:	4906                	lw	s2,64(sp)
40019d14:	59f2                	lw	s3,60(sp)
40019d16:	5ad2                	lw	s5,52(sp)
40019d18:	5b42                	lw	s6,48(sp)
40019d1a:	5bb2                	lw	s7,44(sp)
40019d1c:	5c22                	lw	s8,40(sp)
40019d1e:	5c92                	lw	s9,36(sp)
40019d20:	5d02                	lw	s10,32(sp)
40019d22:	4df2                	lw	s11,28(sp)
40019d24:	8552                	mv	a0,s4
40019d26:	5a62                	lw	s4,56(sp)
40019d28:	4585                	li	a1,1
40019d2a:	6161                	addi	sp,sp,80
40019d2c:	8302                	jr	t1
40019d2e:	87a6                	mv	a5,s1
40019d30:	bdbd                	j	40019bae <r_lld_con_sched+0x234>
40019d32:	08445783          	lhu	a5,132(s0)
40019d36:	080407a3          	sb	zero,143(s0)
40019d3a:	c424                	sw	s1,72(s0)
40019d3c:	8b85                	andi	a5,a5,1
40019d3e:	cb91                	beqz	a5,40019d52 <r_lld_con_sched+0x3d8>
40019d40:	47b2                	lw	a5,12(sp)
40019d42:	07741623          	sh	s7,108(s0)
40019d46:	01a7c783          	lbu	a5,26(a5)
40019d4a:	0786                	slli	a5,a5,0x1
40019d4c:	9c3e                	add	s8,s8,a5
40019d4e:	05842623          	sw	s8,76(s0)
40019d52:	40b6                	lw	ra,76(sp)
40019d54:	4426                	lw	s0,72(sp)
40019d56:	4496                	lw	s1,68(sp)
40019d58:	4906                	lw	s2,64(sp)
40019d5a:	59f2                	lw	s3,60(sp)
40019d5c:	5a62                	lw	s4,56(sp)
40019d5e:	5ad2                	lw	s5,52(sp)
40019d60:	5b42                	lw	s6,48(sp)
40019d62:	5bb2                	lw	s7,44(sp)
40019d64:	5c22                	lw	s8,40(sp)
40019d66:	5c92                	lw	s9,36(sp)
40019d68:	5d02                	lw	s10,32(sp)
40019d6a:	4df2                	lw	s11,28(sp)
40019d6c:	6161                	addi	sp,sp,80
40019d6e:	8082                	ret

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

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

4038500a <r_lld_con_sched_hack>:
4038500a:	3fce07b7          	lui	a5,0x3fce0
4038500e:	00251713          	slli	a4,a0,0x2
40385012:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385016:	715d                	addi	sp,sp,-80
40385018:	97ba                	add	a5,a5,a4
4038501a:	c4a2                	sw	s0,72(sp)
4038501c:	4380                	lw	s0,0(a5)
4038501e:	d85a                	sw	s6,48(sp)
40385020:	3fce0b37          	lui	s6,0x3fce0
40385024:	c0ca                	sw	s2,64(sp)
40385026:	de4e                	sw	s3,60(sp)
40385028:	da56                	sw	s5,52(sp)
4038502a:	96cb0793          	addi	a5,s6,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
4038502e:	c686                	sw	ra,76(sp)
40385030:	c2a6                	sw	s1,68(sp)
40385032:	dc52                	sw	s4,56(sp)
40385034:	d65e                	sw	s7,44(sp)
40385036:	d462                	sw	s8,40(sp)
40385038:	d266                	sw	s9,36(sp)
4038503a:	d06a                	sw	s10,32(sp)
4038503c:	ce6e                	sw	s11,28(sp)
4038503e:	01a7c483          	lbu	s1,26(a5)
40385042:	08445783          	lhu	a5,132(s0)
40385046:	96cb0693          	addi	a3,s6,-1684
4038504a:	c436                	sw	a3,8(sp)
4038504c:	0027f713          	andi	a4,a5,2
40385050:	04842903          	lw	s2,72(s0)
40385054:	89aa                	mv	s3,a0
40385056:	8ab2                	mv	s5,a2
40385058:	0486                	slli	s1,s1,0x1
4038505a:	e701                	bnez	a4,40385062 <r_lld_con_sched_hack+0x58>
4038505c:	477d                	li	a4,31
4038505e:	00e40b23          	sb	a4,22(s0)
40385062:	0037f713          	andi	a4,a5,3
40385066:	468d                	li	a3,3
40385068:	04644503          	lbu	a0,70(s0)
4038506c:	04d71563          	bne	a4,a3,403850b6 <r_lld_con_sched_hack+0xac>
40385070:	08040b23          	sb	zero,150(s0)
40385074:	040a8163          	beqz	s5,403850b6 <r_lld_con_sched_hack+0xac>
40385078:	6711                	lui	a4,0x4
4038507a:	8f7d                	and	a4,a4,a5
4038507c:	cf0d                	beqz	a4,403850b6 <r_lld_con_sched_hack+0xac>
4038507e:	07245683          	lhu	a3,114(s0)
40385082:	ca95                	beqz	a3,403850b6 <r_lld_con_sched_hack+0xac>
40385084:	4047f713          	andi	a4,a5,1028
40385088:	40000613          	li	a2,1024
4038508c:	02c71563          	bne	a4,a2,403850b6 <r_lld_con_sched_hack+0xac>
40385090:	0087f713          	andi	a4,a5,8
40385094:	e30d                	bnez	a4,403850b6 <r_lld_con_sched_hack+0xac>
40385096:	e105                	bnez	a0,403850b6 <r_lld_con_sched_hack+0xac>
40385098:	5078                	lw	a4,100(s0)
4038509a:	02e68733          	mul	a4,a3,a4
4038509e:	974a                	add	a4,a4,s2
403850a0:	0712                	slli	a4,a4,0x4
403850a2:	00475913          	srli	s2,a4,0x4
403850a6:	07e45703          	lhu	a4,126(s0)
403850aa:	96ba                	add	a3,a3,a4
403850ac:	4705                	li	a4,1
403850ae:	06d41f23          	sh	a3,126(s0)
403850b2:	08e40b23          	sb	a4,150(s0)
403850b6:	10000637          	lui	a2,0x10000
403850ba:	08000737          	lui	a4,0x8000
403850be:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
403850c0:	1779                	addi	a4,a4,-2 # 7fffffe <CSR_UINTSTATUS+0x7fff34d>
403850c2:	412586b3          	sub	a3,a1,s2
403850c6:	8ef1                	and	a3,a3,a2
403850c8:	10d77163          	bgeu	a4,a3,403851ca <r_lld_con_sched_hack+0x1c0>
403850cc:	4705                	li	a4,1
403850ce:	05842c83          	lw	s9,88(s0)
403850d2:	08e51763          	bne	a0,a4,40385160 <r_lld_con_sched_hack+0x156>
403850d6:	04344703          	lbu	a4,67(s0)
403850da:	e359                	bnez	a4,40385160 <r_lld_con_sched_hack+0x156>
403850dc:	07e45583          	lhu	a1,126(s0)
403850e0:	07c45703          	lhu	a4,124(s0)
403850e4:	972e                	add	a4,a4,a1
403850e6:	04445583          	lhu	a1,68(s0)
403850ea:	8f0d                	sub	a4,a4,a1
403850ec:	0742                	slli	a4,a4,0x10
403850ee:	65a1                	lui	a1,0x8
403850f0:	8341                	srli	a4,a4,0x10
403850f2:	15f9                	addi	a1,a1,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
403850f4:	06e5e663          	bltu	a1,a4,40385160 <r_lld_con_sched_hack+0x156>
403850f8:	04244703          	lbu	a4,66(s0)
403850fc:	ef0d                	bnez	a4,40385136 <r_lld_con_sched_hack+0x12c>
403850fe:	03c45703          	lhu	a4,60(s0)
40385102:	8b85                	andi	a5,a5,1
40385104:	974a                	add	a4,a4,s2
40385106:	00c77933          	and	s2,a4,a2
4038510a:	c799                	beqz	a5,40385118 <r_lld_con_sched_hack+0x10e>
4038510c:	04045703          	lhu	a4,64(s0)
40385110:	8305                	srli	a4,a4,0x1
40385112:	974a                	add	a4,a4,s2
40385114:	00c77933          	and	s2,a4,a2
40385118:	5858                	lw	a4,52(s0)
4038511a:	d078                	sw	a4,100(s0)
4038511c:	03e45703          	lhu	a4,62(s0)
40385120:	06e41923          	sh	a4,114(s0)
40385124:	5c18                	lw	a4,56(s0)
40385126:	d438                	sw	a4,104(s0)
40385128:	4705                	li	a4,1
4038512a:	04e40123          	sb	a4,66(s0)
4038512e:	ebc5                	bnez	a5,403851de <r_lld_con_sched_hack+0x1d4>
40385130:	4785                	li	a5,1
40385132:	04f401a3          	sb	a5,67(s0)
40385136:	07e45703          	lhu	a4,126(s0)
4038513a:	07c45783          	lhu	a5,124(s0)
4038513e:	10000637          	lui	a2,0x10000
40385142:	8cca                	mv	s9,s2
40385144:	97ba                	add	a5,a5,a4
40385146:	04445703          	lhu	a4,68(s0)
4038514a:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
4038514c:	8f99                	sub	a5,a5,a4
4038514e:	07c2                	slli	a5,a5,0x10
40385150:	6741                	lui	a4,0x10
40385152:	83c1                	srli	a5,a5,0x10
40385154:	177d                	addi	a4,a4,-1 # ffff <CSR_UINTSTATUS+0xf34e>
40385156:	17fd                	addi	a5,a5,-1
40385158:	07c2                	slli	a5,a5,0x10
4038515a:	83c1                	srli	a5,a5,0x10
4038515c:	08e79f63          	bne	a5,a4,403851fa <r_lld_con_sched_hack+0x1f0>
40385160:	08445783          	lhu	a5,132(s0)
40385164:	8b89                	andi	a5,a5,2
40385166:	c3c5                	beqz	a5,40385206 <r_lld_con_sched_hack+0x1fc>
40385168:	06842a03          	lw	s4,104(s0)
4038516c:	10000db7          	lui	s11,0x10000
40385170:	01098b93          	addi	s7,s3,16
40385174:	3ff1fc37          	lui	s8,0x3ff1f
40385178:	4d01                	li	s10,0
4038517a:	1dfd                	addi	s11,s11,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
4038517c:	3fce0b37          	lui	s6,0x3fce0
40385180:	0b86                	slli	s7,s7,0x1
40385182:	e94c0c13          	addi	s8,s8,-364 # 3ff1ee94 <rwip_priority>
40385186:	41990633          	sub	a2,s2,s9
4038518a:	01b67633          	and	a2,a2,s11
4038518e:	08445783          	lhu	a5,132(s0)
40385192:	06ca7f63          	bgeu	s4,a2,40385210 <r_lld_con_sched_hack+0x206>
40385196:	f8cb2703          	lw	a4,-116(s6) # 3fcdff8c <r_ip_funcs_p>
4038519a:	8b89                	andi	a5,a5,2
4038519c:	4621                	li	a2,8
4038519e:	32072703          	lw	a4,800(a4)
403851a2:	e399                	bnez	a5,403851a8 <r_lld_con_sched_hack+0x19e>
403851a4:	03e00613          	li	a2,62
403851a8:	4426                	lw	s0,72(sp)
403851aa:	40b6                	lw	ra,76(sp)
403851ac:	4496                	lw	s1,68(sp)
403851ae:	4906                	lw	s2,64(sp)
403851b0:	5a62                	lw	s4,56(sp)
403851b2:	5ad2                	lw	s5,52(sp)
403851b4:	5b42                	lw	s6,48(sp)
403851b6:	5bb2                	lw	s7,44(sp)
403851b8:	5c22                	lw	s8,40(sp)
403851ba:	5c92                	lw	s9,36(sp)
403851bc:	5d02                	lw	s10,32(sp)
403851be:	4df2                	lw	s11,28(sp)
403851c0:	854e                	mv	a0,s3
403851c2:	59f2                	lw	s3,60(sp)
403851c4:	4585                	li	a1,1
403851c6:	6161                	addi	sp,sp,80
403851c8:	8702                	jr	a4
403851ca:	5074                	lw	a3,100(s0)
403851cc:	96ca                	add	a3,a3,s2
403851ce:	00c6f933          	and	s2,a3,a2
403851d2:	07e45683          	lhu	a3,126(s0)
403851d6:	0685                	addi	a3,a3,1
403851d8:	06d41f23          	sh	a3,126(s0)
403851dc:	b5dd                	j	403850c2 <r_lld_con_sched_hack+0xb8>
403851de:	3fce07b7          	lui	a5,0x3fce0
403851e2:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
403851e6:	08e44503          	lbu	a0,142(s0)
403851ea:	36c7a783          	lw	a5,876(a5)
403851ee:	9782                	jalr	a5
403851f0:	08445783          	lhu	a5,132(s0)
403851f4:	8b85                	andi	a5,a5,1
403851f6:	f3a1                	bnez	a5,40385136 <r_lld_con_sched_hack+0x12c>
403851f8:	bf25                	j	40385130 <r_lld_con_sched_hack+0x126>
403851fa:	506c                	lw	a1,100(s0)
403851fc:	40bc86b3          	sub	a3,s9,a1
40385200:	00c6fcb3          	and	s9,a3,a2
40385204:	bf89                	j	40385156 <r_lld_con_sched_hack+0x14c>
40385206:	507c                	lw	a5,100(s0)
40385208:	4a19                	li	s4,6
4038520a:	02fa0a33          	mul	s4,s4,a5
4038520e:	bfb9                	j	4038516c <r_lld_con_sched_hack+0x162>
40385210:	0017f613          	andi	a2,a5,1
40385214:	87ca                	mv	a5,s2
40385216:	ca79                	beqz	a2,403852ec <r_lld_con_sched_hack+0x2e2>
40385218:	483c                	lw	a5,80(s0)
4038521a:	06e41d03          	lh	s10,110(s0)
4038521e:	40f907b3          	sub	a5,s2,a5
40385222:	01b7f7b3          	and	a5,a5,s11
40385226:	c63e                	sw	a5,12(sp)
40385228:	3fce07b7          	lui	a5,0x3fce0
4038522c:	f887a603          	lw	a2,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385230:	28c62603          	lw	a2,652(a2)
40385234:	9602                	jalr	a2
40385236:	47b2                	lw	a5,12(sp)
40385238:	4651                	li	a2,20
4038523a:	e519                	bnez	a0,40385248 <r_lld_con_sched_hack+0x23e>
4038523c:	3fce0637          	lui	a2,0x3fce0
40385240:	f9c62603          	lw	a2,-100(a2) # 3fcdff9c <p_lld_env>
40385244:	0d465603          	lhu	a2,212(a2)
40385248:	07a45483          	lhu	s1,122(s0)
4038524c:	94b2                	add	s1,s1,a2
4038524e:	02f484b3          	mul	s1,s1,a5
40385252:	64000793          	li	a5,1600
40385256:	6605                	lui	a2,0x1
40385258:	02f4d4b3          	divu	s1,s1,a5
4038525c:	f8cb2783          	lw	a5,-116(s6)
40385260:	97b2                	add	a5,a5,a2
40385262:	91c7a783          	lw	a5,-1764(a5)
40385266:	9782                	jalr	a5
40385268:	04048493          	addi	s1,s1,64
4038526c:	0486                	slli	s1,s1,0x1
4038526e:	000a8663          	beqz	s5,4038527a <r_lld_con_sched_hack+0x270>
40385272:	017507b3          	add	a5,a0,s7
40385276:	00079423          	sh	zero,8(a5)
4038527a:	08445783          	lhu	a5,132(s0)
4038527e:	8b89                	andi	a5,a5,2
40385280:	14079b63          	bnez	a5,403853d6 <r_lld_con_sched_hack+0x3cc>
40385284:	07045783          	lhu	a5,112(s0)
40385288:	27100613          	li	a2,625
4038528c:	02c787b3          	mul	a5,a5,a2
40385290:	94be                	add	s1,s1,a5
40385292:	04644603          	lbu	a2,70(s0)
40385296:	4785                	li	a5,1
40385298:	00f61f63          	bne	a2,a5,403852b6 <r_lld_con_sched_hack+0x2ac>
4038529c:	04244783          	lbu	a5,66(s0)
403852a0:	cb99                	beqz	a5,403852b6 <r_lld_con_sched_hack+0x2ac>
403852a2:	04344783          	lbu	a5,67(s0)
403852a6:	eb81                	bnez	a5,403852b6 <r_lld_con_sched_hack+0x2ac>
403852a8:	04045783          	lhu	a5,64(s0)
403852ac:	27100613          	li	a2,625
403852b0:	02c787b3          	mul	a5,a5,a2
403852b4:	94be                	add	s1,s1,a5
403852b6:	0014d593          	srli	a1,s1,0x1
403852ba:	27100513          	li	a0,625
403852be:	02a5d633          	divu	a2,a1,a0
403852c2:	40bd0d33          	sub	s10,s10,a1
403852c6:	40c907b3          	sub	a5,s2,a2
403852ca:	02a60633          	mul	a2,a2,a0
403852ce:	01b7f7b3          	and	a5,a5,s11
403852d2:	9d32                	add	s10,s10,a2
403852d4:	000d5763          	bgez	s10,403852e2 <r_lld_con_sched_hack+0x2d8>
403852d8:	17fd                	addi	a5,a5,-1
403852da:	01b7f7b3          	and	a5,a5,s11
403852de:	271d0d13          	addi	s10,s10,625
403852e2:	4c70                	lw	a2,92(s0)
403852e4:	01a42423          	sw	s10,8(s0)
403852e8:	9626                	add	a2,a2,s1
403852ea:	c810                	sw	a2,16(s0)
403852ec:	c05c                	sw	a5,4(s0)
403852ee:	f8cb2783          	lw	a5,-116(s6)
403852f2:	8522                	mv	a0,s0
403852f4:	6b07a783          	lw	a5,1712(a5)
403852f8:	9782                	jalr	a5
403852fa:	12050a63          	beqz	a0,4038542e <r_lld_con_sched_hack+0x424>
403852fe:	01644783          	lbu	a5,22(s0)
40385302:	009c4603          	lbu	a2,9(s8)
40385306:	04644583          	lbu	a1,70(s0)
4038530a:	97b2                	add	a5,a5,a2
4038530c:	00f40b23          	sb	a5,22(s0)
40385310:	507c                	lw	a5,100(s0)
40385312:	4605                	li	a2,1
40385314:	97ca                	add	a5,a5,s2
40385316:	01b7f933          	and	s2,a5,s11
4038531a:	07e45783          	lhu	a5,126(s0)
4038531e:	0785                	addi	a5,a5,1
40385320:	07c2                	slli	a5,a5,0x10
40385322:	83c1                	srli	a5,a5,0x10
40385324:	06f41f23          	sh	a5,126(s0)
40385328:	e4c59fe3          	bne	a1,a2,40385186 <r_lld_con_sched_hack+0x17c>
4038532c:	04344603          	lbu	a2,67(s0)
40385330:	e4061be3          	bnez	a2,40385186 <r_lld_con_sched_hack+0x17c>
40385334:	04445603          	lhu	a2,68(s0)
40385338:	8f91                	sub	a5,a5,a2
4038533a:	07c45603          	lhu	a2,124(s0)
4038533e:	97b2                	add	a5,a5,a2
40385340:	07c2                	slli	a5,a5,0x10
40385342:	6621                	lui	a2,0x8
40385344:	83c1                	srli	a5,a5,0x10
40385346:	1679                	addi	a2,a2,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
40385348:	e2f66fe3          	bltu	a2,a5,40385186 <r_lld_con_sched_hack+0x17c>
4038534c:	04244783          	lbu	a5,66(s0)
40385350:	ebb9                	bnez	a5,403853a6 <r_lld_con_sched_hack+0x39c>
40385352:	03c45783          	lhu	a5,60(s0)
40385356:	08445683          	lhu	a3,132(s0)
4038535a:	97ca                	add	a5,a5,s2
4038535c:	8a85                	andi	a3,a3,1
4038535e:	01b7f933          	and	s2,a5,s11
40385362:	c699                	beqz	a3,40385370 <r_lld_con_sched_hack+0x366>
40385364:	04045783          	lhu	a5,64(s0)
40385368:	8385                	srli	a5,a5,0x1
4038536a:	97ca                	add	a5,a5,s2
4038536c:	01b7f933          	and	s2,a5,s11
40385370:	585c                	lw	a5,52(s0)
40385372:	d07c                	sw	a5,100(s0)
40385374:	03e45783          	lhu	a5,62(s0)
40385378:	06f41923          	sh	a5,114(s0)
4038537c:	5c1c                	lw	a5,56(s0)
4038537e:	d43c                	sw	a5,104(s0)
40385380:	ca81                	beqz	a3,40385390 <r_lld_con_sched_hack+0x386>
40385382:	f8cb2783          	lw	a5,-116(s6)
40385386:	08e44503          	lbu	a0,142(s0)
4038538a:	36c7a783          	lw	a5,876(a5)
4038538e:	9782                	jalr	a5
40385390:	08445783          	lhu	a5,132(s0)
40385394:	4685                	li	a3,1
40385396:	04d40123          	sb	a3,66(s0)
4038539a:	8b85                	andi	a5,a5,1
4038539c:	06842a03          	lw	s4,104(s0)
403853a0:	e399                	bnez	a5,403853a6 <r_lld_con_sched_hack+0x39c>
403853a2:	04d401a3          	sb	a3,67(s0)
403853a6:	07e45683          	lhu	a3,126(s0)
403853aa:	07c45783          	lhu	a5,124(s0)
403853ae:	6641                	lui	a2,0x10
403853b0:	8cca                	mv	s9,s2
403853b2:	97b6                	add	a5,a5,a3
403853b4:	04445683          	lhu	a3,68(s0)
403853b8:	167d                	addi	a2,a2,-1 # ffff <CSR_UINTSTATUS+0xf34e>
403853ba:	8f95                	sub	a5,a5,a3
403853bc:	07c2                	slli	a5,a5,0x10
403853be:	83c1                	srli	a5,a5,0x10
403853c0:	17fd                	addi	a5,a5,-1
403853c2:	07c2                	slli	a5,a5,0x10
403853c4:	83c1                	srli	a5,a5,0x10
403853c6:	dcc780e3          	beq	a5,a2,40385186 <r_lld_con_sched_hack+0x17c>
403853ca:	506c                	lw	a1,100(s0)
403853cc:	40bc86b3          	sub	a3,s9,a1
403853d0:	01b6fcb3          	and	s9,a3,s11
403853d4:	b7f5                	j	403853c0 <r_lld_con_sched_hack+0x3b6>
403853d6:	07c45783          	lhu	a5,124(s0)
403853da:	4619                	li	a2,6
403853dc:	eaf66be3          	bltu	a2,a5,40385292 <r_lld_con_sched_hack+0x288>
403853e0:	000a8a63          	beqz	s5,403853f4 <r_lld_con_sched_hack+0x3ea>
403853e4:	ea0797e3          	bnez	a5,40385292 <r_lld_con_sched_hack+0x288>
403853e8:	09845603          	lhu	a2,152(s0)
403853ec:	67c1                	lui	a5,0x10
403853ee:	17fd                	addi	a5,a5,-1 # ffff <CSR_UINTSTATUS+0xf34e>
403853f0:	eaf611e3          	bne	a2,a5,40385292 <r_lld_con_sched_hack+0x288>
403853f4:	00199793          	slli	a5,s3,0x1
403853f8:	953e                	add	a0,a0,a5
403853fa:	07045803          	lhu	a6,112(s0)
403853fe:	02855583          	lhu	a1,40(a0)
40385402:	27100613          	li	a2,625
40385406:	030587b3          	mul	a5,a1,a6
4038540a:	02c787b3          	mul	a5,a5,a2
4038540e:	02c80833          	mul	a6,a6,a2
40385412:	8785                	srai	a5,a5,0x1
40385414:	97c2                	add	a5,a5,a6
40385416:	06442803          	lw	a6,100(s0)
4038541a:	94be                	add	s1,s1,a5
4038541c:	03060633          	mul	a2,a2,a6
40385420:	00967363          	bgeu	a2,s1,40385426 <r_lld_con_sched_hack+0x41c>
40385424:	84b2                	mv	s1,a2
40385426:	0585                	addi	a1,a1,1
40385428:	02b51423          	sh	a1,40(a0)
4038542c:	b59d                	j	40385292 <r_lld_con_sched_hack+0x288>
4038542e:	08445783          	lhu	a5,132(s0)
40385432:	080407a3          	sb	zero,143(s0)
40385436:	05242423          	sw	s2,72(s0)
4038543a:	8b85                	andi	a5,a5,1
4038543c:	cb89                	beqz	a5,4038544e <r_lld_con_sched_hack+0x444>
4038543e:	47a2                	lw	a5,8(sp)
40385440:	07a41623          	sh	s10,108(s0)
40385444:	01a7c783          	lbu	a5,26(a5)
40385448:	0786                	slli	a5,a5,0x1
4038544a:	97a6                	add	a5,a5,s1
4038544c:	c47c                	sw	a5,76(s0)
4038544e:	40b6                	lw	ra,76(sp)
40385450:	4426                	lw	s0,72(sp)
40385452:	4496                	lw	s1,68(sp)
40385454:	4906                	lw	s2,64(sp)
40385456:	59f2                	lw	s3,60(sp)
40385458:	5a62                	lw	s4,56(sp)
4038545a:	5ad2                	lw	s5,52(sp)
4038545c:	5b42                	lw	s6,48(sp)
4038545e:	5bb2                	lw	s7,44(sp)
40385460:	5c22                	lw	s8,40(sp)
40385462:	5c92                	lw	s9,36(sp)
40385464:	5d02                	lw	s10,32(sp)
40385466:	4df2                	lw	s11,28(sp)
40385468:	6161                	addi	sp,sp,80
4038546a:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

4038680a <r_lld_con_frm_isr_eco>:
4038680a:	3fce07b7          	lui	a5,0x3fce0
4038680e:	00251713          	slli	a4,a0,0x2
40386812:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40386816:	97ba                	add	a5,a5,a4
40386818:	439c                	lw	a5,0(a5)
4038681a:	1101                	addi	sp,sp,-32
4038681c:	c64e                	sw	s3,12(sp)
4038681e:	3fce09b7          	lui	s3,0x3fce0
40386822:	ca26                	sw	s1,20(sp)
40386824:	84ae                	mv	s1,a1
40386826:	0847d583          	lhu	a1,132(a5)
4038682a:	f8c9a783          	lw	a5,-116(s3) # 3fcdff8c <r_ip_funcs_p>
4038682e:	cc22                	sw	s0,24(sp)
40386830:	85a1                	srai	a1,a1,0x8
40386832:	7dc7a783          	lw	a5,2012(a5)
40386836:	c84a                	sw	s2,16(sp)
40386838:	ce06                	sw	ra,28(sp)
4038683a:	8985                	andi	a1,a1,1
4038683c:	842a                	mv	s0,a0
4038683e:	8932                	mv	s2,a2
40386840:	9782                	jalr	a5
40386842:	e529                	bnez	a0,4038688c <r_lld_con_frm_isr_eco+0x82>
40386844:	3fce07b7          	lui	a5,0x3fce0
40386848:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
4038684c:	0f07a783          	lw	a5,240(a5)
40386850:	9782                	jalr	a5
40386852:	01954703          	lbu	a4,25(a0)
40386856:	4789                	li	a5,2
40386858:	00f71963          	bne	a4,a5,4038686a <r_lld_con_frm_isr_eco+0x60>
4038685c:	f8c9a783          	lw	a5,-116(s3)
40386860:	6705                	lui	a4,0x1
40386862:	97ba                	add	a5,a5,a4
40386864:	9d87a783          	lw	a5,-1576(a5)
40386868:	9782                	jalr	a5
4038686a:	85a6                	mv	a1,s1
4038686c:	8522                	mv	a0,s0
4038686e:	864a                	mv	a2,s2
40386870:	ffc7b097          	auipc	ra,0xffc7b
40386874:	860080e7          	jalr	-1952(ra) # 400010d0 <r_lld_con_frm_isr>
40386878:	8522                	mv	a0,s0
4038687a:	4462                	lw	s0,24(sp)
4038687c:	40f2                	lw	ra,28(sp)
4038687e:	44d2                	lw	s1,20(sp)
40386880:	4942                	lw	s2,16(sp)
40386882:	49b2                	lw	s3,12(sp)
40386884:	4581                	li	a1,0
40386886:	6105                	addi	sp,sp,32
40386888:	eb0fe06f          	j	40384f38 <ble_con_evt_status_update>
4038688c:	40f2                	lw	ra,28(sp)
4038688e:	4462                	lw	s0,24(sp)
40386890:	44d2                	lw	s1,20(sp)
40386892:	4942                	lw	s2,16(sp)
40386894:	49b2                	lw	s3,12(sp)
40386896:	6105                	addi	sp,sp,32
40386898:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403861a8 <r_lld_con_evt_start_cbk_eco>:
403861a8:	7139                	addi	sp,sp,-64
403861aa:	dc22                	sw	s0,56(sp)
403861ac:	da26                	sw	s1,52(sp)
403861ae:	de06                	sw	ra,60(sp)
403861b0:	d84a                	sw	s2,48(sp)
403861b2:	d64e                	sw	s3,44(sp)
403861b4:	d452                	sw	s4,40(sp)
403861b6:	d256                	sw	s5,36(sp)
403861b8:	d05a                	sw	s6,32(sp)
403861ba:	ce5e                	sw	s7,28(sp)
403861bc:	842a                	mv	s0,a0
403861be:	3fce04b7          	lui	s1,0x3fce0
403861c2:	38050663          	beqz	a0,4038654e <r_lld_con_evt_start_cbk_eco+0x3a6>
403861c6:	08451783          	lh	a5,132(a0)
403861ca:	1a07d663          	bgez	a5,40386376 <r_lld_con_evt_start_cbk_eco+0x1ce>
403861ce:	08e54983          	lbu	s3,142(a0)
403861d2:	3fcc8a37          	lui	s4,0x3fcc8
403861d6:	ae4a0793          	addi	a5,s4,-1308 # 3fcc7ae4 <lld_con_fake_rx>
403861da:	00299a93          	slli	s5,s3,0x2
403861de:	97d6                	add	a5,a5,s5
403861e0:	00278783          	lb	a5,2(a5)
403861e4:	ae4a0a13          	addi	s4,s4,-1308
403861e8:	0a07ca63          	bltz	a5,4038629c <r_lld_con_evt_start_cbk_eco+0xf4>
403861ec:	05a00b13          	li	s6,90
403861f0:	03698b33          	mul	s6,s3,s6
403861f4:	f804a783          	lw	a5,-128(s1) # 3fcdff80 <r_plf_funcs_p>
403861f8:	40000513          	li	a0,1024
403861fc:	0bc7a783          	lw	a5,188(a5)
40386200:	9782                	jalr	a5
40386202:	f804a783          	lw	a5,-128(s1)
40386206:	018b0b93          	addi	s7,s6,24
4038620a:	955e                	add	a0,a0,s7
4038620c:	00055903          	lhu	s2,0(a0)
40386210:	0bc7a783          	lw	a5,188(a5)
40386214:	40000513          	li	a0,1024
40386218:	0942                	slli	s2,s2,0x10
4038621a:	9782                	jalr	a5
4038621c:	955e                	add	a0,a0,s7
4038621e:	01095913          	srli	s2,s2,0x10
40386222:	00055783          	lhu	a5,0(a0)
40386226:	40d95913          	srai	s2,s2,0xd
4038622a:	fff94913          	not	s2,s2
4038622e:	7779                	lui	a4,0xffffe
40386230:	177d                	addi	a4,a4,-1 # ffffdfff <SYSTEM+0x9ff3dfff>
40386232:	00197913          	andi	s2,s2,1
40386236:	8ff9                	and	a5,a5,a4
40386238:	0936                	slli	s2,s2,0xd
4038623a:	00f96933          	or	s2,s2,a5
4038623e:	f804a783          	lw	a5,-128(s1)
40386242:	0942                	slli	s2,s2,0x10
40386244:	41095913          	srai	s2,s2,0x10
40386248:	0bc7a783          	lw	a5,188(a5)
4038624c:	40000513          	li	a0,1024
40386250:	0942                	slli	s2,s2,0x10
40386252:	9782                	jalr	a5
40386254:	955e                	add	a0,a0,s7
40386256:	01095913          	srli	s2,s2,0x10
4038625a:	01251023          	sh	s2,0(a0)
4038625e:	08e44903          	lbu	s2,142(s0)
40386262:	47a5                	li	a5,9
40386264:	40000513          	li	a0,1024
40386268:	02f90933          	mul	s2,s2,a5
4038626c:	09044783          	lbu	a5,144(s0)
40386270:	0b71                	addi	s6,s6,28
40386272:	993e                	add	s2,s2,a5
40386274:	0ff97913          	zext.b	s2,s2
40386278:	47b9                	li	a5,14
4038627a:	02f90933          	mul	s2,s2,a5
4038627e:	6785                	lui	a5,0x1
40386280:	40078793          	addi	a5,a5,1024 # 1400 <CSR_UINTSTATUS+0x74f>
40386284:	993e                	add	s2,s2,a5
40386286:	f804a783          	lw	a5,-128(s1)
4038628a:	0942                	slli	s2,s2,0x10
4038628c:	01095913          	srli	s2,s2,0x10
40386290:	0bc7a783          	lw	a5,188(a5)
40386294:	9782                	jalr	a5
40386296:	9b2a                	add	s6,s6,a0
40386298:	012b1023          	sh	s2,0(s6)
4038629c:	015a07b3          	add	a5,s4,s5
403862a0:	0027c783          	lbu	a5,2(a5)
403862a4:	0407f793          	andi	a5,a5,64
403862a8:	ebad                	bnez	a5,4038631a <r_lld_con_evt_start_cbk_eco+0x172>
403862aa:	05a00b13          	li	s6,90
403862ae:	03698b33          	mul	s6,s3,s6
403862b2:	f804a783          	lw	a5,-128(s1)
403862b6:	40000513          	li	a0,1024
403862ba:	0bc7a783          	lw	a5,188(a5)
403862be:	9782                	jalr	a5
403862c0:	f804a783          	lw	a5,-128(s1)
403862c4:	0b61                	addi	s6,s6,24
403862c6:	955a                	add	a0,a0,s6
403862c8:	00055903          	lhu	s2,0(a0)
403862cc:	0bc7a783          	lw	a5,188(a5)
403862d0:	40000513          	li	a0,1024
403862d4:	0942                	slli	s2,s2,0x10
403862d6:	9782                	jalr	a5
403862d8:	955a                	add	a0,a0,s6
403862da:	01095913          	srli	s2,s2,0x10
403862de:	00055783          	lhu	a5,0(a0)
403862e2:	40c95913          	srai	s2,s2,0xc
403862e6:	fff94913          	not	s2,s2
403862ea:	777d                	lui	a4,0xfffff
403862ec:	177d                	addi	a4,a4,-1 # ffffefff <SYSTEM+0x9ff3efff>
403862ee:	00197913          	andi	s2,s2,1
403862f2:	8ff9                	and	a5,a5,a4
403862f4:	0932                	slli	s2,s2,0xc
403862f6:	00f96933          	or	s2,s2,a5
403862fa:	f804a783          	lw	a5,-128(s1)
403862fe:	0942                	slli	s2,s2,0x10
40386300:	41095913          	srai	s2,s2,0x10
40386304:	0bc7a783          	lw	a5,188(a5)
40386308:	40000513          	li	a0,1024
4038630c:	0942                	slli	s2,s2,0x10
4038630e:	9782                	jalr	a5
40386310:	955a                	add	a0,a0,s6
40386312:	01095913          	srli	s2,s2,0x10
40386316:	01251023          	sh	s2,0(a0)
4038631a:	08445783          	lhu	a5,132(s0)
4038631e:	83ad                	srli	a5,a5,0xb
40386320:	8b85                	andi	a5,a5,1
40386322:	26078e63          	beqz	a5,4038659e <r_lld_con_evt_start_cbk_eco+0x3f6>
40386326:	05a00913          	li	s2,90
4038632a:	03298933          	mul	s2,s3,s2
4038632e:	f804a783          	lw	a5,-128(s1)
40386332:	40000513          	li	a0,1024
40386336:	0bc7a783          	lw	a5,188(a5)
4038633a:	9782                	jalr	a5
4038633c:	f804a783          	lw	a5,-128(s1)
40386340:	0961                	addi	s2,s2,24
40386342:	0bc7a783          	lw	a5,188(a5)
40386346:	954a                	add	a0,a0,s2
40386348:	00055983          	lhu	s3,0(a0)
4038634c:	40000513          	li	a0,1024
40386350:	9782                	jalr	a5
40386352:	09c2                	slli	s3,s3,0x10
40386354:	77f1                	lui	a5,0xffffc
40386356:	0109d993          	srli	s3,s3,0x10
4038635a:	17fd                	addi	a5,a5,-1 # ffffbfff <SYSTEM+0x9ff3bfff>
4038635c:	954a                	add	a0,a0,s2
4038635e:	00f9f9b3          	and	s3,s3,a5
40386362:	01351023          	sh	s3,0(a0)
40386366:	08445783          	lhu	a5,132(s0)
4038636a:	671d                	lui	a4,0x7
4038636c:	7ff70713          	addi	a4,a4,2047 # 77ff <CSR_UINTSTATUS+0x6b4e>
40386370:	8ff9                	and	a5,a5,a4
40386372:	08f41223          	sh	a5,132(s0)
40386376:	3fce0a37          	lui	s4,0x3fce0
4038637a:	f8ca2783          	lw	a5,-116(s4) # 3fcdff8c <r_ip_funcs_p>
4038637e:	6b05                	lui	s6,0x1
40386380:	97da                	add	a5,a5,s6
40386382:	91c7a783          	lw	a5,-1764(a5)
40386386:	9782                	jalr	a5
40386388:	08e44783          	lbu	a5,142(s0)
4038638c:	0786                	slli	a5,a5,0x1
4038638e:	00f50bb3          	add	s7,a0,a5
40386392:	03dbc783          	lbu	a5,61(s7)
40386396:	10078b63          	beqz	a5,403864ac <r_lld_con_evt_start_cbk_eco+0x304>
4038639a:	04644703          	lbu	a4,70(s0)
4038639e:	10f71763          	bne	a4,a5,403864ac <r_lld_con_evt_start_cbk_eco+0x304>
403863a2:	07e45783          	lhu	a5,126(s0)
403863a6:	07c45a83          	lhu	s5,124(s0)
403863aa:	6721                	lui	a4,0x8
403863ac:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
403863ae:	9abe                	add	s5,s5,a5
403863b0:	04445783          	lhu	a5,68(s0)
403863b4:	0ac2                	slli	s5,s5,0x10
403863b6:	010ada93          	srli	s5,s5,0x10
403863ba:	40fa87b3          	sub	a5,s5,a5
403863be:	0785                	addi	a5,a5,1
403863c0:	07c2                	slli	a5,a5,0x10
403863c2:	83c1                	srli	a5,a5,0x10
403863c4:	03cbc903          	lbu	s2,60(s7)
403863c8:	0ef76263          	bltu	a4,a5,403864ac <r_lld_con_evt_start_cbk_eco+0x304>
403863cc:	f804a783          	lw	a5,-128(s1)
403863d0:	400b0513          	addi	a0,s6,1024 # 1400 <CSR_UINTSTATUS+0x74f>
403863d4:	0bc7a783          	lw	a5,188(a5)
403863d8:	9782                	jalr	a5
403863da:	47b9                	li	a5,14
403863dc:	02f90933          	mul	s2,s2,a5
403863e0:	954a                	add	a0,a0,s2
403863e2:	00055783          	lhu	a5,0(a0)
403863e6:	83bd                	srli	a5,a5,0xf
403863e8:	e3f1                	bnez	a5,403864ac <r_lld_con_evt_start_cbk_eco+0x304>
403863ea:	f804a783          	lw	a5,-128(s1)
403863ee:	400b0513          	addi	a0,s6,1024
403863f2:	0bc7a783          	lw	a5,188(a5)
403863f6:	9782                	jalr	a5
403863f8:	00490793          	addi	a5,s2,4
403863fc:	97aa                	add	a5,a5,a0
403863fe:	0007d983          	lhu	s3,0(a5)
40386402:	f804a783          	lw	a5,-128(s1)
40386406:	400b0513          	addi	a0,s6,1024
4038640a:	0909                	addi	s2,s2,2
4038640c:	0bc7a783          	lw	a5,188(a5)
40386410:	09c2                	slli	s3,s3,0x10
40386412:	0109d993          	srli	s3,s3,0x10
40386416:	9782                	jalr	a5
40386418:	992a                	add	s2,s2,a0
4038641a:	00095b03          	lhu	s6,0(s2)
4038641e:	03dbc903          	lbu	s2,61(s7)
40386422:	4785                	li	a5,1
40386424:	0b42                	slli	s6,s6,0x10
40386426:	010b5b13          	srli	s6,s6,0x10
4038642a:	1cf90363          	beq	s2,a5,403865f0 <r_lld_con_evt_start_cbk_eco+0x448>
4038642e:	4789                	li	a5,2
40386430:	1cf90263          	beq	s2,a5,403865f4 <r_lld_con_evt_start_cbk_eco+0x44c>
40386434:	478d                	li	a5,3
40386436:	4be1                	li	s7,24
40386438:	02f90163          	beq	s2,a5,4038645a <r_lld_con_evt_start_cbk_eco+0x2b2>
4038643c:	f804a783          	lw	a5,-128(s1)
40386440:	08e44503          	lbu	a0,142(s0)
40386444:	3fcc2637          	lui	a2,0x3fcc2
40386448:	47dc                	lw	a5,12(a5)
4038644a:	64600693          	li	a3,1606
4038644e:	3e060613          	addi	a2,a2,992 # 3fcc23e0 <__c.2+0x6600>
40386452:	4581                	li	a1,0
40386454:	9782                	jalr	a5
40386456:	4901                	li	s2,0
40386458:	4b81                	li	s7,0
4038645a:	1a098063          	beqz	s3,403865fa <r_lld_con_evt_start_cbk_eco+0x452>
4038645e:	003b7b13          	andi	s6,s6,3
40386462:	478d                	li	a5,3
40386464:	18fb1b63          	bne	s6,a5,403865fa <r_lld_con_evt_start_cbk_eco+0x452>
40386468:	f804a783          	lw	a5,-128(s1)
4038646c:	854e                	mv	a0,s3
4038646e:	0bc7a783          	lw	a5,188(a5)
40386472:	9782                	jalr	a5
40386474:	00054783          	lbu	a5,0(a0)
40386478:	19779163          	bne	a5,s7,403865fa <r_lld_con_evt_start_cbk_eco+0x452>
4038647c:	07245a03          	lhu	s4,114(s0)
40386480:	f804a783          	lw	a5,-128(s1)
40386484:	01298533          	add	a0,s3,s2
40386488:	0a25                	addi	s4,s4,9
4038648a:	0bc7a783          	lw	a5,188(a5)
4038648e:	9a56                	add	s4,s4,s5
40386490:	0542                	slli	a0,a0,0x10
40386492:	0a42                	slli	s4,s4,0x10
40386494:	8141                	srli	a0,a0,0x10
40386496:	9782                	jalr	a5
40386498:	010a5a13          	srli	s4,s4,0x10
4038649c:	008a5793          	srli	a5,s4,0x8
403864a0:	01450023          	sb	s4,0(a0)
403864a4:	00f500a3          	sb	a5,1(a0)
403864a8:	05441223          	sh	s4,68(s0)
403864ac:	04644683          	lbu	a3,70(s0)
403864b0:	ced9                	beqz	a3,4038654e <r_lld_con_evt_start_cbk_eco+0x3a6>
403864b2:	04445703          	lhu	a4,68(s0)
403864b6:	07c45783          	lhu	a5,124(s0)
403864ba:	8f99                	sub	a5,a5,a4
403864bc:	07c2                	slli	a5,a5,0x10
403864be:	6721                	lui	a4,0x8
403864c0:	83c1                	srli	a5,a5,0x10
403864c2:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
403864c4:	08f76563          	bltu	a4,a5,4038654e <r_lld_con_evt_start_cbk_eco+0x3a6>
403864c8:	478d                	li	a5,3
403864ca:	08f69263          	bne	a3,a5,4038654e <r_lld_con_evt_start_cbk_eco+0x3a6>
403864ce:	03544783          	lbu	a5,53(s0)
403864d2:	4705                	li	a4,1
403864d4:	08e44983          	lbu	s3,142(s0)
403864d8:	17f9                	addi	a5,a5,-2
403864da:	0ff7f793          	zext.b	a5,a5
403864de:	18f76063          	bltu	a4,a5,4038665e <r_lld_con_evt_start_cbk_eco+0x4b6>
403864e2:	47ad                	li	a5,11
403864e4:	0137fe63          	bgeu	a5,s3,40386500 <r_lld_con_evt_start_cbk_eco+0x358>
403864e8:	f804a783          	lw	a5,-128(s1)
403864ec:	660d                	lui	a2,0x3
403864ee:	3fcc25b7          	lui	a1,0x3fcc2
403864f2:	479c                	lw	a5,8(a5)
403864f4:	9bb60613          	addi	a2,a2,-1605 # 29bb <CSR_UINTSTATUS+0x1d0a>
403864f8:	3e058593          	addi	a1,a1,992 # 3fcc23e0 <__c.2+0x6600>
403864fc:	4501                	li	a0,0
403864fe:	9782                	jalr	a5
40386500:	1800c937          	lui	s2,0x1800c
40386504:	4cb90913          	addi	s2,s2,1227 # 1800c4cb <CSR_UINTSTATUS+0x1800b81a>
40386508:	994e                	add	s2,s2,s3
4038650a:	090a                	slli	s2,s2,0x2
4038650c:	00092783          	lw	a5,0(s2)
40386510:	9bc1                	andi	a5,a5,-16
40386512:	00e7e793          	ori	a5,a5,14
40386516:	00f92023          	sw	a5,0(s2)
4038651a:	47ad                	li	a5,11
4038651c:	0137fe63          	bgeu	a5,s3,40386538 <r_lld_con_evt_start_cbk_eco+0x390>
40386520:	f804a783          	lw	a5,-128(s1)
40386524:	660d                	lui	a2,0x3
40386526:	3fcc25b7          	lui	a1,0x3fcc2
4038652a:	479c                	lw	a5,8(a5)
4038652c:	95a60613          	addi	a2,a2,-1702 # 295a <CSR_UINTSTATUS+0x1ca9>
40386530:	3e058593          	addi	a1,a1,992 # 3fcc23e0 <__c.2+0x6600>
40386534:	4501                	li	a0,0
40386536:	9782                	jalr	a5
40386538:	00092783          	lw	a5,0(s2)
4038653c:	e0000737          	lui	a4,0xe0000
40386540:	177d                	addi	a4,a4,-1 # dfffffff <SYSTEM+0x7ff3ffff>
40386542:	8ff9                	and	a5,a5,a4
40386544:	20000737          	lui	a4,0x20000
40386548:	8fd9                	or	a5,a5,a4
4038654a:	00f92023          	sw	a5,0(s2)
4038654e:	8522                	mv	a0,s0
40386550:	ffc7b097          	auipc	ra,0xffc7b
40386554:	b70080e7          	jalr	-1168(ra) # 400010c0 <r_lld_con_evt_start_cbk>
40386558:	f804a783          	lw	a5,-128(s1)
4038655c:	0f07a783          	lw	a5,240(a5)
40386560:	9782                	jalr	a5
40386562:	01954703          	lbu	a4,25(a0)
40386566:	4789                	li	a5,2
40386568:	00f71c63          	bne	a4,a5,40386580 <r_lld_con_evt_start_cbk_eco+0x3d8>
4038656c:	3fce07b7          	lui	a5,0x3fce0
40386570:	f8c7a783          	lw	a5,-116(a5) # 3fcdff8c <r_ip_funcs_p>
40386574:	6705                	lui	a4,0x1
40386576:	8522                	mv	a0,s0
40386578:	97ba                	add	a5,a5,a4
4038657a:	9dc7a783          	lw	a5,-1572(a5)
4038657e:	9782                	jalr	a5
40386580:	08e44503          	lbu	a0,142(s0)
40386584:	5462                	lw	s0,56(sp)
40386586:	50f2                	lw	ra,60(sp)
40386588:	54d2                	lw	s1,52(sp)
4038658a:	5942                	lw	s2,48(sp)
4038658c:	59b2                	lw	s3,44(sp)
4038658e:	5a22                	lw	s4,40(sp)
40386590:	5a92                	lw	s5,36(sp)
40386592:	5b02                	lw	s6,32(sp)
40386594:	4bf2                	lw	s7,28(sp)
40386596:	4585                	li	a1,1
40386598:	6121                	addi	sp,sp,64
4038659a:	99ffe06f          	j	40384f38 <ble_con_evt_status_update>
4038659e:	9a56                	add	s4,s4,s5
403865a0:	002a0783          	lb	a5,2(s4)
403865a4:	dc07c1e3          	bltz	a5,40386366 <r_lld_con_evt_start_cbk_eco+0x1be>
403865a8:	f804a783          	lw	a5,-128(s1)
403865ac:	40000513          	li	a0,1024
403865b0:	0bc7a783          	lw	a5,188(a5)
403865b4:	9782                	jalr	a5
403865b6:	05a00793          	li	a5,90
403865ba:	02f989b3          	mul	s3,s3,a5
403865be:	f804a783          	lw	a5,-128(s1)
403865c2:	0bc7a783          	lw	a5,188(a5)
403865c6:	09e1                	addi	s3,s3,24
403865c8:	954e                	add	a0,a0,s3
403865ca:	00055903          	lhu	s2,0(a0)
403865ce:	40000513          	li	a0,1024
403865d2:	9782                	jalr	a5
403865d4:	0942                	slli	s2,s2,0x10
403865d6:	77f1                	lui	a5,0xffffc
403865d8:	17fd                	addi	a5,a5,-1 # ffffbfff <SYSTEM+0x9ff3bfff>
403865da:	01095913          	srli	s2,s2,0x10
403865de:	00f97933          	and	s2,s2,a5
403865e2:	6791                	lui	a5,0x4
403865e4:	954e                	add	a0,a0,s3
403865e6:	00f96933          	or	s2,s2,a5
403865ea:	01251023          	sh	s2,0(a0)
403865ee:	bba5                	j	40386366 <r_lld_con_evt_start_cbk_eco+0x1be>
403865f0:	4929                	li	s2,10
403865f2:	b59d                	j	40386458 <r_lld_con_evt_start_cbk_eco+0x2b0>
403865f4:	4919                	li	s2,6
403865f6:	4b85                	li	s7,1
403865f8:	b58d                	j	4038645a <r_lld_con_evt_start_cbk_eco+0x2b2>
403865fa:	3fce07b7          	lui	a5,0x3fce0
403865fe:	9f47a783          	lw	a5,-1548(a5) # 3fcdf9f4 <g_bt_plf_log_level>
40386602:	04f05663          	blez	a5,4038664e <r_lld_con_evt_start_cbk_eco+0x4a6>
40386606:	f804a783          	lw	a5,-128(s1)
4038660a:	854e                	mv	a0,s3
4038660c:	0bc7a783          	lw	a5,188(a5)
40386610:	9782                	jalr	a5
40386612:	f804a783          	lw	a5,-128(s1)
40386616:	00054603          	lbu	a2,0(a0)
4038661a:	01298533          	add	a0,s3,s2
4038661e:	0bc7a783          	lw	a5,188(a5)
40386622:	0542                	slli	a0,a0,0x10
40386624:	8141                	srli	a0,a0,0x10
40386626:	c632                	sw	a2,12(sp)
40386628:	9782                	jalr	a5
4038662a:	00154683          	lbu	a3,1(a0)
4038662e:	00054583          	lbu	a1,0(a0)
40386632:	04445783          	lhu	a5,68(s0)
40386636:	04644703          	lbu	a4,70(s0)
4038663a:	4632                	lw	a2,12(sp)
4038663c:	06a2                	slli	a3,a3,0x8
4038663e:	8ecd                	or	a3,a3,a1
40386640:	0e418513          	addi	a0,gp,228 # 3fcbbce4 <__c.0>
40386644:	85d6                	mv	a1,s5
40386646:	ffc7a097          	auipc	ra,0xffc7a
4038664a:	9fa080e7          	jalr	-1542(ra) # 40000040 <esp_rom_printf>
4038664e:	f8ca2783          	lw	a5,-116(s4)
40386652:	08e44503          	lbu	a0,142(s0)
40386656:	7d47a783          	lw	a5,2004(a5)
4038665a:	9782                	jalr	a5
4038665c:	bd81                	j	403864ac <r_lld_con_evt_start_cbk_eco+0x304>
4038665e:	47ad                	li	a5,11
40386660:	0137fe63          	bgeu	a5,s3,4038667c <r_lld_con_evt_start_cbk_eco+0x4d4>
40386664:	f804a783          	lw	a5,-128(s1)
40386668:	660d                	lui	a2,0x3
4038666a:	3fcc25b7          	lui	a1,0x3fcc2
4038666e:	479c                	lw	a5,8(a5)
40386670:	9bb60613          	addi	a2,a2,-1605 # 29bb <CSR_UINTSTATUS+0x1d0a>
40386674:	3e058593          	addi	a1,a1,992 # 3fcc23e0 <__c.2+0x6600>
40386678:	4501                	li	a0,0
4038667a:	9782                	jalr	a5
4038667c:	1800c937          	lui	s2,0x1800c
40386680:	4cb90913          	addi	s2,s2,1227 # 1800c4cb <CSR_UINTSTATUS+0x1800b81a>
40386684:	994e                	add	s2,s2,s3
40386686:	090a                	slli	s2,s2,0x2
40386688:	00092783          	lw	a5,0(s2)
4038668c:	9bc1                	andi	a5,a5,-16
4038668e:	00f92023          	sw	a5,0(s2)
40386692:	47ad                	li	a5,11
40386694:	0137fe63          	bgeu	a5,s3,403866b0 <r_lld_con_evt_start_cbk_eco+0x508>
40386698:	f804a783          	lw	a5,-128(s1)
4038669c:	660d                	lui	a2,0x3
4038669e:	3fcc25b7          	lui	a1,0x3fcc2
403866a2:	479c                	lw	a5,8(a5)
403866a4:	95a60613          	addi	a2,a2,-1702 # 295a <CSR_UINTSTATUS+0x1ca9>
403866a8:	3e058593          	addi	a1,a1,992 # 3fcc23e0 <__c.2+0x6600>
403866ac:	4501                	li	a0,0
403866ae:	9782                	jalr	a5
403866b0:	00092783          	lw	a5,0(s2)
403866b4:	e0000737          	lui	a4,0xe0000
403866b8:	177d                	addi	a4,a4,-1 # dfffffff <SYSTEM+0x7ff3ffff>
403866ba:	8ff9                	and	a5,a5,a4
403866bc:	b579                	j	4038654a <r_lld_con_evt_start_cbk_eco+0x3a2>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40397d1c <release_capture>:
40397d1c:	3fcc77b7          	lui	a5,0x3fcc7
40397d20:	07478793          	addi	a5,a5,116 # 3fcc7074 <capture>
40397d24:	47d8                	lw	a4,12(a5)
40397d26:	cf11                	beqz	a4,40397d42 <release_capture+0x26>
40397d28:	4b98                	lw	a4,16(a5)
40397d2a:	cf01                	beqz	a4,40397d42 <release_capture+0x26>
40397d2c:	0007a623          	sw	zero,12(a5)
40397d30:	3fce0737          	lui	a4,0x3fce0
40397d34:	f8c72703          	lw	a4,-116(a4) # 3fcdff8c <r_ip_funcs_p>
40397d38:	0047d503          	lhu	a0,4(a5)
40397d3c:	0cc72703          	lw	a4,204(a4)
40397d40:	8702                	jr	a4
40397d42:	8082                	ret
