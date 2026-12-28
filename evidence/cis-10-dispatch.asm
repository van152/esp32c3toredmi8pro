
build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40381088 <__wrap_r_llm_le_features_get_hack>:
40381088:	3fcc77b7          	lui	a5,0x3fcc7
4038108c:	f707a783          	lw	a5,-144(a5) # 3fcc6f70 <use_software_features>
40381090:	e399                	bnez	a5,40381096 <__wrap_r_llm_le_features_get_hack+0xe>
40381092:	5392d06f          	j	403aedca <r_llm_le_features_get_hack>
40381096:	3fcc7537          	lui	a0,0x3fcc7
4038109a:	f7450513          	addi	a0,a0,-140 # 3fcc6f74 <software_features>
4038109e:	8082                	ret

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403810a0 <__wrap_r_lld_con_rx_llcp_check>:
403810a0:	1101                	addi	sp,sp,-32
403810a2:	cc22                	sw	s0,24(sp)
403810a4:	ce06                	sw	ra,28(sp)
403810a6:	478d                	li	a5,3
403810a8:	842a                	mv	s0,a0
403810aa:	0af61d63          	bne	a2,a5,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
403810ae:	3fcc77b7          	lui	a5,0x3fcc7
403810b2:	f6c7a703          	lw	a4,-148(a5) # 3fcc6f6c <rx_desc>
403810b6:	c75d                	beqz	a4,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
403810b8:	3fce07b7          	lui	a5,0x3fce0
403810bc:	f9c7a503          	lw	a0,-100(a5) # 3fcdff9c <p_lld_env>
403810c0:	c155                	beqz	a0,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
403810c2:	f9c7a783          	lw	a5,-100(a5)
403810c6:	3fcc7837          	lui	a6,0x3fcc7
403810ca:	0d87c783          	lbu	a5,216(a5)
403810ce:	f6482503          	lw	a0,-156(a6) # 3fcc6f64 <lower_count>
403810d2:	0ff7f793          	zext.b	a5,a5
403810d6:	0505                	addi	a0,a0,1
403810d8:	f6a82223          	sw	a0,-156(a6)
403810dc:	3fcc7537          	lui	a0,0x3fcc7
403810e0:	f9052503          	lw	a0,-112(a0) # 3fcc6f90 <active>
403810e4:	cd01                	beqz	a0,403810fc <__wrap_r_lld_con_rx_llcp_check+0x5c>
403810e6:	8501a503          	lw	a0,-1968(gp) # 3fcbae50 <owner>
403810ea:	00851963          	bne	a0,s0,403810fc <__wrap_r_lld_con_rx_llcp_check+0x5c>
403810ee:	3fcc7837          	lui	a6,0x3fcc7
403810f2:	f6082503          	lw	a0,-160(a6) # 3fcc6f60 <lower_active>
403810f6:	0505                	addi	a0,a0,1
403810f8:	f6a82023          	sw	a0,-160(a6)
403810fc:	00a7b513          	sltiu	a0,a5,10
40381100:	c135                	beqz	a0,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
40381102:	c2ad                	beqz	a3,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
40381104:	4551                	li	a0,20
40381106:	02a787b3          	mul	a5,a5,a0
4038110a:	07c9                	addi	a5,a5,18
4038110c:	973e                	add	a4,a4,a5
4038110e:	00075783          	lhu	a5,0(a4)
40381112:	6735                	lui	a4,0xd
40381114:	bfe70713          	addi	a4,a4,-1026 # cbfe <CSR_UINTSTATUS+0xbf4d>
40381118:	01079513          	slli	a0,a5,0x10
4038111c:	17fd                	addi	a5,a5,-1
4038111e:	8141                	srli	a0,a0,0x10
40381120:	04f76263          	bltu	a4,a5,40381164 <__wrap_r_lld_con_rx_llcp_check+0xc4>
40381124:	c632                	sw	a2,12(sp)
40381126:	c436                	sw	a3,8(sp)
40381128:	c22e                	sw	a1,4(sp)
4038112a:	ffc80097          	auipc	ra,0xffc80
4038112e:	ba2080e7          	jalr	-1118(ra) # 40000ccc <r_emi_get_mem_addr_by_offset>
40381132:	00054783          	lbu	a5,0(a0)
40381136:	46a2                	lw	a3,8(sp)
40381138:	4592                	lw	a1,4(sp)
4038113a:	0ff7f793          	zext.b	a5,a5
4038113e:	3fcc7737          	lui	a4,0x3fcc7
40381142:	f4f72e23          	sw	a5,-164(a4) # 3fcc6f5c <lower_op>
40381146:	3fcc77b7          	lui	a5,0x3fcc7
4038114a:	f4d7aa23          	sw	a3,-172(a5) # 3fcc6f54 <lower_len>
4038114e:	07c5c703          	lbu	a4,124(a1)
40381152:	07d5c783          	lbu	a5,125(a1)
40381156:	4632                	lw	a2,12(sp)
40381158:	07a2                	slli	a5,a5,0x8
4038115a:	97ba                	add	a5,a5,a4
4038115c:	3fcc7737          	lui	a4,0x3fcc7
40381160:	f4f72c23          	sw	a5,-168(a4) # 3fcc6f58 <lower_event>
40381164:	8522                	mv	a0,s0
40381166:	4462                	lw	s0,24(sp)
40381168:	40f2                	lw	ra,28(sp)
4038116a:	6105                	addi	sp,sp,32
4038116c:	ffc80317          	auipc	t1,0xffc80
40381170:	fa430067          	jr	-92(t1) # 40001110 <r_lld_con_rx_llcp_check>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403813f8 <__wrap_r_lld_llcp_rx_ind_handler_hack>:
403813f8:	7179                	addi	sp,sp,-48
403813fa:	ca56                	sw	s5,20(sp)
403813fc:	3fcc7ab7          	lui	s5,0x3fcc7
40381400:	d422                	sw	s0,40(sp)
40381402:	d04a                	sw	s2,32(sp)
40381404:	842e                	mv	s0,a1
40381406:	892a                	mv	s2,a0
40381408:	f50a8793          	addi	a5,s5,-176 # 3fcc6f50 <written>
4038140c:	d606                	sw	ra,44(sp)
4038140e:	d226                	sw	s1,36(sp)
40381410:	ce4e                	sw	s3,28(sp)
40381412:	cc52                	sw	s4,24(sp)
40381414:	0007a983          	lw	s3,0(a5)
40381418:	3fcc77b7          	lui	a5,0x3fcc7
4038141c:	f4c78793          	addi	a5,a5,-180 # 3fcc6f4c <read_pos>
40381420:	439c                	lw	a5,0(a5)
40381422:	0230000f          	fence	r,rw
40381426:	477d                	li	a4,31
40381428:	40f987b3          	sub	a5,s3,a5
4038142c:	3fcc7a37          	lui	s4,0x3fcc7
40381430:	0cf77963          	bgeu	a4,a5,40381502 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x10a>
40381434:	3fcc7737          	lui	a4,0x3fcc7
40381438:	f4872783          	lw	a5,-184(a4) # 3fcc6f48 <lost>
4038143c:	0785                	addi	a5,a5,1
4038143e:	f4f72423          	sw	a5,-184(a4)
40381442:	f90a2783          	lw	a5,-112(s4) # 3fcc6f90 <active>
40381446:	df590713          	addi	a4,s2,-523
4038144a:	16071c63          	bnez	a4,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
4038144e:	16078a63          	beqz	a5,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
40381452:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
40381456:	00865713          	srli	a4,a2,0x8
4038145a:	16f71463          	bne	a4,a5,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
4038145e:	16040263          	beqz	s0,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
40381462:	00244483          	lbu	s1,2(s0)
40381466:	14048e63          	beqz	s1,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
4038146a:	440c                	lw	a1,8(s0)
4038146c:	0005c783          	lbu	a5,0(a1)
40381470:	fe078713          	addi	a4,a5,-32
40381474:	e701                	bnez	a4,4038147c <__wrap_r_lld_llcp_rx_ind_handler_hack+0x84>
40381476:	ff748713          	addi	a4,s1,-9
4038147a:	c715                	beqz	a4,403814a6 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
4038147c:	fde78713          	addi	a4,a5,-34
40381480:	e701                	bnez	a4,40381488 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x90>
40381482:	ffc48713          	addi	a4,s1,-4
40381486:	c305                	beqz	a4,403814a6 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
40381488:	ff978513          	addi	a0,a5,-7
4038148c:	ffe48713          	addi	a4,s1,-2
40381490:	10051e63          	bnez	a0,403815ac <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1b4>
40381494:	10071c63          	bnez	a4,403815ac <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1b4>
40381498:	0015c783          	lbu	a5,1(a1)
4038149c:	1785                	addi	a5,a5,-31
4038149e:	0fd7f793          	andi	a5,a5,253
403814a2:	12079063          	bnez	a5,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403814a6:	3fcc7537          	lui	a0,0x3fcc7
403814aa:	8626                	mv	a2,s1
403814ac:	8ec50513          	addi	a0,a0,-1812 # 3fcc68ec <reply+0x8>
403814b0:	c42e                	sw	a1,8(sp)
403814b2:	0d5110ef          	jal	40392d86 <memcpy>
403814b6:	00044703          	lbu	a4,0(s0)
403814ba:	00144783          	lbu	a5,1(s0)
403814be:	07a2                	slli	a5,a5,0x8
403814c0:	97ba                	add	a5,a5,a4
403814c2:	3fcc7737          	lui	a4,0x3fcc7
403814c6:	8e470713          	addi	a4,a4,-1820 # 3fcc68e4 <reply>
403814ca:	c35c                	sw	a5,4(a4)
403814cc:	0330000f          	fence	rw,rw
403814d0:	3fce07b7          	lui	a5,0x3fce0
403814d4:	c304                	sw	s1,0(a4)
403814d6:	f8c7a703          	lw	a4,-116(a5) # 3fcdff8c <r_ip_funcs_p>
403814da:	00444503          	lbu	a0,4(s0)
403814de:	00544783          	lbu	a5,5(s0)
403814e2:	45a2                	lw	a1,8(sp)
403814e4:	10472703          	lw	a4,260(a4)
403814e8:	07a2                	slli	a5,a5,0x8
403814ea:	953e                	add	a0,a0,a5
403814ec:	9702                	jalr	a4
403814ee:	50b2                	lw	ra,44(sp)
403814f0:	5422                	lw	s0,40(sp)
403814f2:	5492                	lw	s1,36(sp)
403814f4:	5902                	lw	s2,32(sp)
403814f6:	49f2                	lw	s3,28(sp)
403814f8:	4a62                	lw	s4,24(sp)
403814fa:	4ad2                	lw	s5,20(sp)
403814fc:	4501                	li	a0,0
403814fe:	6145                	addi	sp,sp,48
40381500:	8082                	ret
40381502:	c636                	sw	a3,12(sp)
40381504:	c432                	sw	a2,8(sp)
40381506:	e19fe0ef          	jal	4038031e <esp_timer_get_time>
4038150a:	4622                	lw	a2,8(sp)
4038150c:	46b2                	lw	a3,12(sp)
4038150e:	01f9f493          	andi	s1,s3,31
40381512:	3fcc67b7          	lui	a5,0x3fcc6
40381516:	4d878793          	addi	a5,a5,1240 # 3fcc64d8 <records>
4038151a:	00549713          	slli	a4,s1,0x5
4038151e:	00e785b3          	add	a1,a5,a4
40381522:	c188                	sw	a0,0(a1)
40381524:	01259223          	sh	s2,4(a1)
40381528:	00c59323          	sh	a2,6(a1)
4038152c:	00d59423          	sh	a3,8(a1)
40381530:	4581                	li	a1,0
40381532:	c419                	beqz	s0,40381540 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x148>
40381534:	00044503          	lbu	a0,0(s0)
40381538:	00144583          	lbu	a1,1(s0)
4038153c:	05a2                	slli	a1,a1,0x8
4038153e:	95aa                	add	a1,a1,a0
40381540:	00e78533          	add	a0,a5,a4
40381544:	00b51523          	sh	a1,10(a0)
40381548:	8501a583          	lw	a1,-1968(gp) # 3fcbae50 <owner>
4038154c:	00b50723          	sb	a1,14(a0)
40381550:	f90a2583          	lw	a1,-112(s4)
40381554:	00b506a3          	sb	a1,13(a0)
40381558:	cc15                	beqz	s0,40381594 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x19c>
4038155a:	00244583          	lbu	a1,2(s0)
4038155e:	4501                	li	a0,0
40381560:	c981                	beqz	a1,40381570 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x178>
40381562:	4408                	lw	a0,8(s0)
40381564:	00a03833          	snez	a6,a0
40381568:	41000833          	neg	a6,a6
4038156c:	0105f5b3          	and	a1,a1,a6
40381570:	97ba                	add	a5,a5,a4
40381572:	00b78623          	sb	a1,12(a5)
40381576:	4701                	li	a4,0
40381578:	ff070813          	addi	a6,a4,-16
4038157c:	00080463          	beqz	a6,40381584 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x18c>
40381580:	00b76d63          	bltu	a4,a1,4038159a <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1a2>
40381584:	0985                	addi	s3,s3,1
40381586:	f50a8793          	addi	a5,s5,-176
4038158a:	0310000f          	fence	rw,w
4038158e:	0137a023          	sw	s3,0(a5)
40381592:	bd45                	j	40381442 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x4a>
40381594:	4501                	li	a0,0
40381596:	4581                	li	a1,0
40381598:	bfe1                	j	40381570 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x178>
4038159a:	00e50833          	add	a6,a0,a4
4038159e:	00084803          	lbu	a6,0(a6)
403815a2:	0785                	addi	a5,a5,1
403815a4:	0705                	addi	a4,a4,1
403815a6:	01078723          	sb	a6,14(a5)
403815aa:	b7f9                	j	40381578 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x180>
403815ac:	fef78513          	addi	a0,a5,-17
403815b0:	e509                	bnez	a0,403815ba <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1c2>
403815b2:	ffd48513          	addi	a0,s1,-3
403815b6:	ee0501e3          	beqz	a0,40381498 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xa0>
403815ba:	17cd                	addi	a5,a5,-13
403815bc:	e399                	bnez	a5,403815c2 <__wrap_r_lld_llcp_rx_ind_handler_hack+0x1ca>
403815be:	ee0704e3          	beqz	a4,403814a6 <__wrap_r_lld_llcp_rx_ind_handler_hack+0xae>
403815c2:	85a2                	mv	a1,s0
403815c4:	5422                	lw	s0,40(sp)
403815c6:	50b2                	lw	ra,44(sp)
403815c8:	5492                	lw	s1,36(sp)
403815ca:	49f2                	lw	s3,28(sp)
403815cc:	4a62                	lw	s4,24(sp)
403815ce:	4ad2                	lw	s5,20(sp)
403815d0:	854a                	mv	a0,s2
403815d2:	5902                	lw	s2,32(sp)
403815d4:	6145                	addi	sp,sp,48
403815d6:	6402a06f          	j	403abc16 <r_lld_llcp_rx_ind_handler_hack>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40381174 <__wrap_r_lld_con_tx_prog_new_packet_hack>:
40381174:	1101                	addi	sp,sp,-32
40381176:	cc22                	sw	s0,24(sp)
40381178:	c64e                	sw	s3,12(sp)
4038117a:	ce06                	sw	ra,28(sp)
4038117c:	ca26                	sw	s1,20(sp)
4038117e:	c84a                	sw	s2,16(sp)
40381180:	c452                	sw	s4,8(sp)
40381182:	4795                	li	a5,5
40381184:	842a                	mv	s0,a0
40381186:	89ae                	mv	s3,a1
40381188:	14a7e663          	bltu	a5,a0,403812d4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x160>
4038118c:	3fce07b7          	lui	a5,0x3fce0
40381190:	00251713          	slli	a4,a0,0x2
40381194:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40381198:	97ba                	add	a5,a5,a4
4038119a:	0007a903          	lw	s2,0(a5)
4038119e:	0ff00a13          	li	s4,255
403811a2:	00090663          	beqz	s2,403811ae <__wrap_r_lld_con_tx_prog_new_packet_hack+0x3a>
403811a6:	09194a03          	lbu	s4,145(s2)
403811aa:	0ffa7a13          	zext.b	s4,s4
403811ae:	85ce                	mv	a1,s3
403811b0:	8522                	mv	a0,s0
403811b2:	168040ef          	jal	4038531a <r_lld_con_tx_prog_new_packet_hack>
403811b6:	10090763          	beqz	s2,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
403811ba:	002a3793          	sltiu	a5,s4,2
403811be:	10078363          	beqz	a5,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
403811c2:	3fcc77b7          	lui	a5,0x3fcc7
403811c6:	f9c7a483          	lw	s1,-100(a5) # 3fcc6f9c <desc>
403811ca:	0e048d63          	beqz	s1,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
403811ce:	08494783          	lbu	a5,132(s2)
403811d2:	08594703          	lbu	a4,133(s2)
403811d6:	0607f793          	andi	a5,a5,96
403811da:	06000713          	li	a4,96
403811de:	00e79463          	bne	a5,a4,403811e6 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x72>
403811e2:	8481a823          	sw	s0,-1968(gp) # 3fcbae50 <owner>
403811e6:	47a5                	li	a5,9
403811e8:	02f407b3          	mul	a5,s0,a5
403811ec:	4739                	li	a4,14
403811ee:	97d2                	add	a5,a5,s4
403811f0:	02e787b3          	mul	a5,a5,a4
403811f4:	94be                	add	s1,s1,a5
403811f6:	ff898793          	addi	a5,s3,-8
403811fa:	0027b793          	sltiu	a5,a5,2
403811fe:	e781                	bnez	a5,40381206 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x92>
40381200:	ff298793          	addi	a5,s3,-14
40381204:	eba9                	bnez	a5,40381256 <__wrap_r_lld_con_tx_prog_new_packet_hack+0xe2>
40381206:	0024d783          	lhu	a5,2(s1)
4038120a:	470d                	li	a4,3
4038120c:	8b8d                	andi	a5,a5,3
4038120e:	04e79463          	bne	a5,a4,40381256 <__wrap_r_lld_con_tx_prog_new_packet_hack+0xe2>
40381212:	0024d783          	lhu	a5,2(s1)
40381216:	4721                	li	a4,8
40381218:	83a1                	srli	a5,a5,0x8
4038121a:	02f77e63          	bgeu	a4,a5,40381256 <__wrap_r_lld_con_tx_prog_new_packet_hack+0xe2>
4038121e:	0044d783          	lhu	a5,4(s1)
40381222:	cb95                	beqz	a5,40381256 <__wrap_r_lld_con_tx_prog_new_packet_hack+0xe2>
40381224:	0044d503          	lhu	a0,4(s1)
40381228:	ffc80097          	auipc	ra,0xffc80
4038122c:	aa4080e7          	jalr	-1372(ra) # 40000ccc <r_emi_get_mem_addr_by_offset>
40381230:	00054783          	lbu	a5,0(a0)
40381234:	85aa                	mv	a1,a0
40381236:	03379063          	bne	a5,s3,40381256 <__wrap_r_lld_con_tx_prog_new_packet_hack+0xe2>
4038123a:	3fcc7537          	lui	a0,0x3fcc7
4038123e:	4625                	li	a2,9
40381240:	8d850513          	addi	a0,a0,-1832 # 3fcc68d8 <feature_tx>
40381244:	343110ef          	jal	40392d86 <memcpy>
40381248:	0330000f          	fence	rw,rw
4038124c:	3fcc77b7          	lui	a5,0x3fcc7
40381250:	4705                	li	a4,1
40381252:	f6e7a423          	sw	a4,-152(a5) # 3fcc6f68 <feature_pending>
40381256:	3fcc77b7          	lui	a5,0x3fcc7
4038125a:	f907a783          	lw	a5,-112(a5) # 3fcc6f90 <active>
4038125e:	c3bd                	beqz	a5,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
40381260:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
40381264:	06879063          	bne	a5,s0,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
40381268:	3fcc77b7          	lui	a5,0x3fcc7
4038126c:	9307c783          	lbu	a5,-1744(a5) # 3fcc6930 <txbuf>
40381270:	05379a63          	bne	a5,s3,403812c4 <__wrap_r_lld_con_tx_prog_new_packet_hack+0x150>
40381274:	3fcc77b7          	lui	a5,0x3fcc7
40381278:	90878793          	addi	a5,a5,-1784 # 3fcc6908 <trace>
4038127c:	0137a023          	sw	s3,0(a5)
40381280:	0147a223          	sw	s4,4(a5)
40381284:	0024d703          	lhu	a4,2(s1)
40381288:	0742                	slli	a4,a4,0x10
4038128a:	8341                	srli	a4,a4,0x10
4038128c:	c798                	sw	a4,8(a5)
4038128e:	0044d703          	lhu	a4,4(s1)
40381292:	0742                	slli	a4,a4,0x10
40381294:	8341                	srli	a4,a4,0x10
40381296:	c7d8                	sw	a4,12(a5)
40381298:	05a00713          	li	a4,90
4038129c:	02e40433          	mul	s0,s0,a4
403812a0:	3fcc7737          	lui	a4,0x3fcc7
403812a4:	f9472703          	lw	a4,-108(a4) # 3fcc6f94 <cs>
403812a8:	0409                	addi	s0,s0,2
403812aa:	9722                	add	a4,a4,s0
403812ac:	00075703          	lhu	a4,0(a4)
403812b0:	0742                	slli	a4,a4,0x10
403812b2:	8341                	srli	a4,a4,0x10
403812b4:	cb98                	sw	a4,16(a5)
403812b6:	08494683          	lbu	a3,132(s2)
403812ba:	08594703          	lbu	a4,133(s2)
403812be:	0722                	slli	a4,a4,0x8
403812c0:	9736                	add	a4,a4,a3
403812c2:	d3d8                	sw	a4,36(a5)
403812c4:	40f2                	lw	ra,28(sp)
403812c6:	4462                	lw	s0,24(sp)
403812c8:	44d2                	lw	s1,20(sp)
403812ca:	4942                	lw	s2,16(sp)
403812cc:	49b2                	lw	s3,12(sp)
403812ce:	4a22                	lw	s4,8(sp)
403812d0:	6105                	addi	sp,sp,32
403812d2:	8082                	ret
403812d4:	4901                	li	s2,0
403812d6:	0ff00a13          	li	s4,255
403812da:	bdd1                	j	403811ae <__wrap_r_lld_con_tx_prog_new_packet_hack+0x3a>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

40385b68 <r_lld_con_rx_hack>:
40385b68:	3fce07b7          	lui	a5,0x3fce0
40385b6c:	f887a783          	lw	a5,-120(a5) # 3fcdff88 <r_modules_funcs_p>
40385b70:	711d                	addi	sp,sp,-96
40385b72:	cca2                	sw	s0,88(sp)
40385b74:	2c47a783          	lw	a5,708(a5)
40385b78:	c4d2                	sw	s4,72(sp)
40385b7a:	c2d6                	sw	s5,68(sp)
40385b7c:	de5e                	sw	s7,60(sp)
40385b7e:	da66                	sw	s9,52(sp)
40385b80:	d66e                	sw	s11,44(sp)
40385b82:	ce86                	sw	ra,92(sp)
40385b84:	caa6                	sw	s1,84(sp)
40385b86:	c8ca                	sw	s2,80(sp)
40385b88:	c6ce                	sw	s3,76(sp)
40385b8a:	c0da                	sw	s6,64(sp)
40385b8c:	dc62                	sw	s8,56(sp)
40385b8e:	d86a                	sw	s10,48(sp)
40385b90:	8aaa                	mv	s5,a0
40385b92:	9782                	jalr	a5
40385b94:	3fce07b7          	lui	a5,0x3fce0
40385b98:	002a9693          	slli	a3,s5,0x2
40385b9c:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
40385ba0:	97b6                	add	a5,a5,a3
40385ba2:	0007ac83          	lw	s9,0(a5)
40385ba6:	3fcc7437          	lui	s0,0x3fcc7
40385baa:	1c440413          	addi	s0,s0,452 # 3fcc71c4 <lld_con_fake_rx>
40385bae:	084cd703          	lhu	a4,132(s9)
40385bb2:	c02a                	sw	a0,0(sp)
40385bb4:	cc2a                	sw	a0,24(sp)
40385bb6:	9b6d                	andi	a4,a4,-5
40385bb8:	08ec9223          	sh	a4,132(s9)
40385bbc:	05a00713          	li	a4,90
40385bc0:	02ea8733          	mul	a4,s5,a4
40385bc4:	ce2e                	sw	a1,28(sp)
40385bc6:	3fce0bb7          	lui	s7,0x3fce0
40385bca:	3fce0db7          	lui	s11,0x3fce0
40385bce:	3fce0a37          	lui	s4,0x3fce0
40385bd2:	9436                	add	s0,s0,a3
40385bd4:	05070793          	addi	a5,a4,80
40385bd8:	3fce0737          	lui	a4,0x3fce0
40385bdc:	c23e                	sw	a5,4(sp)
40385bde:	96c70793          	addi	a5,a4,-1684 # 3fcdf96c <sdk_cfg_priv_opts>
40385be2:	c43e                	sw	a5,8(sp)
40385be4:	f8cba703          	lw	a4,-116(s7) # 3fcdff8c <r_ip_funcs_p>
40385be8:	8556                	mv	a0,s5
40385bea:	2a472703          	lw	a4,676(a4)
40385bee:	9702                	jalr	a4
40385bf0:	8b2a                	mv	s6,a0
40385bf2:	e105                	bnez	a0,40385c12 <r_lld_con_rx_hack+0xaa>
40385bf4:	40f6                	lw	ra,92(sp)
40385bf6:	4466                	lw	s0,88(sp)
40385bf8:	44d6                	lw	s1,84(sp)
40385bfa:	4946                	lw	s2,80(sp)
40385bfc:	49b6                	lw	s3,76(sp)
40385bfe:	4a26                	lw	s4,72(sp)
40385c00:	4a96                	lw	s5,68(sp)
40385c02:	4b06                	lw	s6,64(sp)
40385c04:	5bf2                	lw	s7,60(sp)
40385c06:	5c62                	lw	s8,56(sp)
40385c08:	5cd2                	lw	s9,52(sp)
40385c0a:	5d42                	lw	s10,48(sp)
40385c0c:	5db2                	lw	s11,44(sp)
40385c0e:	6125                	addi	sp,sp,96
40385c10:	8082                	ret
40385c12:	f9cda703          	lw	a4,-100(s11) # 3fcdff9c <p_lld_env>
40385c16:	6505                	lui	a0,0x1
40385c18:	0d874903          	lbu	s2,216(a4)
40385c1c:	f80a2703          	lw	a4,-128(s4) # 3fcdff80 <r_plf_funcs_p>
40385c20:	0bc72703          	lw	a4,188(a4)
40385c24:	9702                	jalr	a4
40385c26:	4751                	li	a4,20
40385c28:	02e90933          	mul	s2,s2,a4
40385c2c:	f80a2683          	lw	a3,-128(s4)
40385c30:	0bc6a683          	lw	a3,188(a3)
40385c34:	00290713          	addi	a4,s2,2
40385c38:	972a                	add	a4,a4,a0
40385c3a:	00075703          	lhu	a4,0(a4)
40385c3e:	6505                	lui	a0,0x1
40385c40:	01071d13          	slli	s10,a4,0x10
40385c44:	9682                	jalr	a3
40385c46:	00490693          	addi	a3,s2,4
40385c4a:	96aa                	add	a3,a3,a0
40385c4c:	0006d483          	lhu	s1,0(a3)
40385c50:	f80a2683          	lw	a3,-128(s4)
40385c54:	6505                	lui	a0,0x1
40385c56:	010d5d13          	srli	s10,s10,0x10
40385c5a:	0bc6a683          	lw	a3,188(a3)
40385c5e:	04c2                	slli	s1,s1,0x10
40385c60:	80c1                	srli	s1,s1,0x10
40385c62:	9682                	jalr	a3
40385c64:	00690693          	addi	a3,s2,6
40385c68:	96aa                	add	a3,a3,a0
40385c6a:	0006dc03          	lhu	s8,0(a3)
40385c6e:	001d7793          	andi	a5,s10,1
40385c72:	4605                	li	a2,1
40385c74:	00ec5c13          	srli	s8,s8,0xe
40385c78:	ffec0693          	addi	a3,s8,-2
40385c7c:	0ff6f693          	zext.b	a3,a3
40385c80:	c63e                	sw	a5,12(sp)
40385c82:	18d66b63          	bltu	a2,a3,40385e18 <r_lld_con_rx_hack+0x2b0>
40385c86:	02fd7693          	andi	a3,s10,47
40385c8a:	0084d613          	srli	a2,s1,0x8
40385c8e:	8ed1                	or	a3,a3,a2
40385c90:	10069063          	bnez	a3,40385d90 <r_lld_con_rx_hack+0x228>
40385c94:	f80a2683          	lw	a3,-128(s4)
40385c98:	6505                	lui	a0,0x1
40385c9a:	0bc6a683          	lw	a3,188(a3)
40385c9e:	9682                	jalr	a3
40385ca0:	00a90693          	addi	a3,s2,10
40385ca4:	96aa                	add	a3,a3,a0
40385ca6:	0006d683          	lhu	a3,0(a3)
40385caa:	767d                	lui	a2,0xfffff
40385cac:	01069993          	slli	s3,a3,0x10
40385cb0:	8ef1                	and	a3,a3,a2
40385cb2:	0109d993          	srli	s3,s3,0x10
40385cb6:	ce81                	beqz	a3,40385cce <r_lld_con_rx_hack+0x166>
40385cb8:	f80a2683          	lw	a3,-128(s4)
40385cbc:	3fcc25b7          	lui	a1,0x3fcc2
40385cc0:	3e800613          	li	a2,1000
40385cc4:	4694                	lw	a3,8(a3)
40385cc6:	c5c58593          	addi	a1,a1,-932 # 3fcc1c5c <__c.2+0x647c>
40385cca:	4501                	li	a0,0
40385ccc:	9682                	jalr	a3
40385cce:	f80a2683          	lw	a3,-128(s4)
40385cd2:	6505                	lui	a0,0x1
40385cd4:	09c2                	slli	s3,s3,0x10
40385cd6:	0bc6a683          	lw	a3,188(a3)
40385cda:	9682                	jalr	a3
40385cdc:	00890693          	addi	a3,s2,8
40385ce0:	96aa                	add	a3,a3,a0
40385ce2:	0006d683          	lhu	a3,0(a3)
40385ce6:	6505                	lui	a0,0x1
40385ce8:	00d9e9b3          	or	s3,s3,a3
40385cec:	f80a2683          	lw	a3,-128(s4)
40385cf0:	0bc6a683          	lw	a3,188(a3)
40385cf4:	9682                	jalr	a3
40385cf6:	00c90693          	addi	a3,s2,12
40385cfa:	96aa                	add	a3,a3,a0
40385cfc:	0006d683          	lhu	a3,0(a3)
40385d00:	4782                	lw	a5,0(sp)
40385d02:	27000593          	li	a1,624
40385d06:	3ff6f693          	andi	a3,a3,1023
40385d0a:	10000637          	lui	a2,0x10000
40385d0e:	8d95                	sub	a1,a1,a3
40385d10:	167d                	addi	a2,a2,-1 # fffffff <CSR_UINTSTATUS+0xffff34e>
40385d12:	413786b3          	sub	a3,a5,s3
40385d16:	8ef1                	and	a3,a3,a2
40385d18:	08000537          	lui	a0,0x8000
40385d1c:	04d57463          	bgeu	a0,a3,40385d64 <r_lld_con_rx_hack+0x1fc>
40385d20:	40f989b3          	sub	s3,s3,a5
40385d24:	00c9f6b3          	and	a3,s3,a2
40385d28:	d8f00993          	li	s3,-625
40385d2c:	033689b3          	mul	s3,a3,s3
40385d30:	47a2                	lw	a5,8(sp)
40385d32:	4672                	lw	a2,28(sp)
40385d34:	03e7d683          	lhu	a3,62(a5)
40385d38:	8e0d                	sub	a2,a2,a1
40385d3a:	964e                	add	a2,a2,s3
40385d3c:	0686                	slli	a3,a3,0x1
40385d3e:	4589                	li	a1,2
40385d40:	9636                	add	a2,a2,a3
40385d42:	084cd683          	lhu	a3,132(s9)
40385d46:	02bc1463          	bne	s8,a1,40385d6e <r_lld_con_rx_hack+0x206>
40385d4a:	2ff00593          	li	a1,767
40385d4e:	02c5c363          	blt	a1,a2,40385d74 <r_lld_con_rx_hack+0x20c>
40385d52:	7661                	lui	a2,0xffff8
40385d54:	8ed1                	or	a3,a3,a2
40385d56:	08dc9223          	sh	a3,132(s9)
40385d5a:	01a40123          	sb	s10,2(s0)
40385d5e:	00941023          	sh	s1,0(s0)
40385d62:	a03d                	j	40385d90 <r_lld_con_rx_hack+0x228>
40385d64:	27100613          	li	a2,625
40385d68:	02c689b3          	mul	s3,a3,a2
40385d6c:	b7d1                	j	40385d30 <r_lld_con_rx_hack+0x1c8>
40385d6e:	0fb00593          	li	a1,251
40385d72:	bff1                	j	40385d4e <r_lld_con_rx_hack+0x1e6>
40385d74:	00244603          	lbu	a2,2(s0)
40385d78:	02e67613          	andi	a2,a2,46
40385d7c:	ea11                	bnez	a2,40385d90 <r_lld_con_rx_hack+0x228>
40385d7e:	00045603          	lhu	a2,0(s0)
40385d82:	009645b3          	xor	a1,a2,s1
40385d86:	0ff5f593          	zext.b	a1,a1
40385d8a:	e199                	bnez	a1,40385d90 <r_lld_con_rx_hack+0x228>
40385d8c:	8221                	srli	a2,a2,0x8
40385d8e:	f271                	bnez	a2,40385d52 <r_lld_con_rx_hack+0x1ea>
40385d90:	084cd683          	lhu	a3,132(s9)
40385d94:	01069613          	slli	a2,a3,0x10
40385d98:	8641                	srai	a2,a2,0x10
40385d9a:	00064863          	bltz	a2,40385daa <r_lld_con_rx_hack+0x242>
40385d9e:	767d                	lui	a2,0xfffff
40385da0:	7ff60613          	addi	a2,a2,2047 # fffff7ff <SYSTEM+0x9ff3f7ff>
40385da4:	8ef1                	and	a3,a3,a2
40385da6:	08dc9223          	sh	a3,132(s9)
40385daa:	001d7793          	andi	a5,s10,1
40385dae:	cf99                	beqz	a5,40385dcc <r_lld_con_rx_hack+0x264>
40385db0:	4b01                	li	s6,0
40385db2:	f8cba703          	lw	a4,-116(s7)
40385db6:	85da                	mv	a1,s6
40385db8:	8566                	mv	a0,s9
40385dba:	39072703          	lw	a4,912(a4)
40385dbe:	9702                	jalr	a4
40385dc0:	f8cba703          	lw	a4,-116(s7)
40385dc4:	2a872703          	lw	a4,680(a4)
40385dc8:	9702                	jalr	a4
40385dca:	bd29                	j	40385be4 <r_lld_con_rx_hack+0x7c>
40385dcc:	084c9683          	lh	a3,132(s9)
40385dd0:	0006c663          	bltz	a3,40385ddc <r_lld_con_rx_hack+0x274>
40385dd4:	01a40123          	sb	s10,2(s0)
40385dd8:	00941023          	sh	s1,0(s0)
40385ddc:	f8cba683          	lw	a3,-116(s7)
40385de0:	85e6                	mv	a1,s9
40385de2:	8556                	mv	a0,s5
40385de4:	39c6a683          	lw	a3,924(a3)
40385de8:	9682                	jalr	a3
40385dea:	008d7693          	andi	a3,s10,8
40385dee:	f2e9                	bnez	a3,40385db0 <r_lld_con_rx_hack+0x248>
40385df0:	050ca683          	lw	a3,80(s9)
40385df4:	04dcac23          	sw	a3,88(s9)
40385df8:	066d7693          	andi	a3,s10,102
40385dfc:	fadd                	bnez	a3,40385db2 <r_lld_con_rx_hack+0x24a>
40385dfe:	010d7713          	andi	a4,s10,16
40385e02:	084cd683          	lhu	a3,132(s9)
40385e06:	cf09                	beqz	a4,40385e20 <r_lld_con_rx_hack+0x2b8>
40385e08:	0806e693          	ori	a3,a3,128
40385e0c:	4709                	li	a4,2
40385e0e:	08dc9223          	sh	a3,132(s9)
40385e12:	08ec87a3          	sb	a4,143(s9)
40385e16:	bf71                	j	40385db2 <r_lld_con_rx_hack+0x24a>
40385e18:	001d7793          	andi	a5,s10,1
40385e1c:	fbd1                	bnez	a5,40385db0 <r_lld_con_rx_hack+0x248>
40385e1e:	bf7d                	j	40385ddc <r_lld_con_rx_hack+0x274>
40385e20:	6711                	lui	a4,0x4
40385e22:	8ed9                	or	a3,a3,a4
40385e24:	f80a2703          	lw	a4,-128(s4)
40385e28:	08dc9223          	sh	a3,132(s9)
40385e2c:	40000513          	li	a0,1024
40385e30:	0bc72703          	lw	a4,188(a4) # 40bc <CSR_UINTSTATUS+0x340b>
40385e34:	9702                	jalr	a4
40385e36:	4792                	lw	a5,4(sp)
40385e38:	0084d693          	srli	a3,s1,0x8
40385e3c:	953e                	add	a0,a0,a5
40385e3e:	00055703          	lhu	a4,0(a0) # 8000000 <CSR_UINTSTATUS+0x7fff34f>
40385e42:	08ec9c23          	sh	a4,152(s9)
40385e46:	d6b5                	beqz	a3,40385db2 <r_lld_con_rx_hack+0x24a>
40385e48:	0034f613          	andi	a2,s1,3
40385e4c:	d23d                	beqz	a2,40385db2 <r_lld_con_rx_hack+0x24a>
40385e4e:	4711                	li	a4,4
40385e50:	00d77a63          	bgeu	a4,a3,40385e64 <r_lld_con_rx_hack+0x2fc>
40385e54:	084cd703          	lhu	a4,132(s9)
40385e58:	02077713          	andi	a4,a4,32
40385e5c:	c701                	beqz	a4,40385e64 <r_lld_con_rx_hack+0x2fc>
40385e5e:	16f1                	addi	a3,a3,-4
40385e60:	06c2                	slli	a3,a3,0x10
40385e62:	82c1                	srli	a3,a3,0x10
40385e64:	f8cba703          	lw	a4,-116(s7)
40385e68:	85e6                	mv	a1,s9
40385e6a:	8556                	mv	a0,s5
40385e6c:	39472703          	lw	a4,916(a4)
40385e70:	9702                	jalr	a4
40385e72:	f121                	bnez	a0,40385db2 <r_lld_con_rx_hack+0x24a>
40385e74:	f80a2703          	lw	a4,-128(s4)
40385e78:	6505                	lui	a0,0x1
40385e7a:	0949                	addi	s2,s2,18
40385e7c:	0bc72703          	lw	a4,188(a4)
40385e80:	9702                	jalr	a4
40385e82:	992a                	add	s2,s2,a0
40385e84:	00091023          	sh	zero,0(s2)
40385e88:	b72d                	j	40385db2 <r_lld_con_rx_hack+0x24a>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403aedca <r_llm_le_features_get_hack>:
403aedca:	3fce07b7          	lui	a5,0x3fce0
403aedce:	f807a783          	lw	a5,-128(a5) # 3fcdff80 <r_plf_funcs_p>
403aedd2:	1141                	addi	sp,sp,-16
403aedd4:	c606                	sw	ra,12(sp)
403aedd6:	0f07a783          	lw	a5,240(a5)
403aedda:	9782                	jalr	a5
403aeddc:	01854783          	lbu	a5,24(a0)
403aede0:	eb81                	bnez	a5,403aedf0 <r_llm_le_features_get_hack+0x26>
403aede2:	3fcc5537          	lui	a0,0x3fcc5
403aede6:	93050513          	addi	a0,a0,-1744 # 3fcc4930 <llm_local_le_feats_42>
403aedea:	40b2                	lw	ra,12(sp)
403aedec:	0141                	addi	sp,sp,16
403aedee:	8082                	ret
403aedf0:	3ff1f537          	lui	a0,0x3ff1f
403aedf4:	f1c50513          	addi	a0,a0,-228 # 3ff1ef1c <llm_local_le_feats>
403aedf8:	bfcd                	j	403aedea <r_llm_le_features_get_hack+0x20>

build/C3Air.elf:     file format elf32-littleriscv


Disassembly of section .iram0.text:

403982f6 <radio_cis>:
403982f6:	7159                	addi	sp,sp,-112
403982f8:	d0ca                	sw	s2,96(sp)
403982fa:	8501a703          	lw	a4,-1968(gp) # 3fcbae50 <owner>
403982fe:	d686                	sw	ra,108(sp)
40398300:	d4a2                	sw	s0,104(sp)
40398302:	d2a6                	sw	s1,100(sp)
40398304:	cece                	sw	s3,92(sp)
40398306:	ccd2                	sw	s4,88(sp)
40398308:	cad6                	sw	s5,84(sp)
4039830a:	c8da                	sw	s6,80(sp)
4039830c:	c6de                	sw	s7,76(sp)
4039830e:	c4e2                	sw	s8,72(sp)
40398310:	c2e6                	sw	s9,68(sp)
40398312:	c0ea                	sw	s10,64(sp)
40398314:	4795                	li	a5,5
40398316:	3ee7e763          	bltu	a5,a4,40398704 <radio_cis+0x40e>
4039831a:	47e1                	li	a5,24
4039831c:	85aa                	mv	a1,a0
4039831e:	02f50863          	beq	a0,a5,4039834e <radio_cis+0x58>
40398322:	3fcbf537          	lui	a0,0x3fcbf
40398326:	0b450513          	addi	a0,a0,180 # 3fcbf0b4 <__c.2+0x38d4>
4039832a:	12e210ef          	jal	403b9458 <printf>
4039832e:	f7800513          	li	a0,-136
40398332:	50b6                	lw	ra,108(sp)
40398334:	5426                	lw	s0,104(sp)
40398336:	5496                	lw	s1,100(sp)
40398338:	5906                	lw	s2,96(sp)
4039833a:	49f6                	lw	s3,92(sp)
4039833c:	4a66                	lw	s4,88(sp)
4039833e:	4ad6                	lw	s5,84(sp)
40398340:	4b46                	lw	s6,80(sp)
40398342:	4bb6                	lw	s7,76(sp)
40398344:	4c26                	lw	s8,72(sp)
40398346:	4c96                	lw	s9,68(sp)
40398348:	4d06                	lw	s10,64(sp)
4039834a:	6165                	addi	sp,sp,112
4039834c:	8082                	ret
4039834e:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
40398352:	05a00713          	li	a4,90
40398356:	3fcc79b7          	lui	s3,0x3fcc7
4039835a:	02e787b3          	mul	a5,a5,a4
4039835e:	f949a703          	lw	a4,-108(s3) # 3fcc6f94 <cs>
40398362:	4671                	li	a2,28
40398364:	4581                	li	a1,0
40398366:	1048                	addi	a0,sp,36
40398368:	3fcc7437          	lui	s0,0x3fcc7
4039836c:	8e440413          	addi	s0,s0,-1820 # 3fcc68e4 <reply>
40398370:	05078793          	addi	a5,a5,80
40398374:	97ba                	add	a5,a5,a4
40398376:	0007d483          	lhu	s1,0(a5)
4039837a:	020007b7          	lui	a5,0x2000
4039837e:	07fd                	addi	a5,a5,31 # 200001f <CSR_UINTSTATUS+0x1fff36e>
40398380:	ce3e                	sw	a5,28(sp)
40398382:	4789                	li	a5,2
40398384:	d03e                	sw	a5,32(sp)
40398386:	ffc68097          	auipc	ra,0xffc68
4039838a:	fce080e7          	jalr	-50(ra) # 40000354 <memset>
4039838e:	6789                	lui	a5,0x2
40398390:	71078793          	addi	a5,a5,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40398394:	02f112a3          	sh	a5,37(sp)
40398398:	02f11423          	sh	a5,40(sp)
4039839c:	478d                	li	a5,3
4039839e:	02f107a3          	sb	a5,47(sp)
403983a2:	4e200793          	li	a5,1250
403983a6:	02f11823          	sh	a5,48(sp)
403983aa:	080107b7          	lui	a5,0x8010
403983ae:	10178793          	addi	a5,a5,257 # 8010101 <CSR_UINTSTATUS+0x800f450>
403983b2:	02f129a3          	sw	a5,51(sp)
403983b6:	6785                	lui	a5,0x1
403983b8:	dac78793          	addi	a5,a5,-596 # dac <CSR_UINTSTATUS+0xfb>
403983bc:	02f11c23          	sh	a5,56(sp)
403983c0:	04c2                	slli	s1,s1,0x10
403983c2:	6785                	lui	a5,0x1
403983c4:	80c1                	srli	s1,s1,0x10
403983c6:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
403983ca:	02800713          	li	a4,40
403983ce:	02f11da3          	sh	a5,59(sp)
403983d2:	00c48793          	addi	a5,s1,12
403983d6:	02f11f23          	sh	a5,62(sp)
403983da:	00042023          	sw	zero,0(s0)
403983de:	02e100a3          	sb	a4,33(sp)
403983e2:	02e105a3          	sb	a4,43(sp)
403983e6:	3fcc77b7          	lui	a5,0x3fcc7
403983ea:	4705                	li	a4,1
403983ec:	f8e7a823          	sw	a4,-112(a5) # 3fcc6f90 <active>
403983f0:	03e14603          	lbu	a2,62(sp)
403983f4:	03f14783          	lbu	a5,63(sp)
403983f8:	3fcbf537          	lui	a0,0x3fcbf
403983fc:	85a6                	mv	a1,s1
403983fe:	07a2                	slli	a5,a5,0x8
40398400:	963e                	add	a2,a2,a5
40398402:	0e450513          	addi	a0,a0,228 # 3fcbf0e4 <__c.2+0x3904>
40398406:	052210ef          	jal	403b9458 <printf>
4039840a:	f15e70ef          	jal	4038031e <esp_timer_get_time>
4039840e:	84aa                	mv	s1,a0
40398410:	8aae                	mv	s5,a1
40398412:	0868                	addi	a0,sp,28
40398414:	02400593          	li	a1,36
40398418:	97bff0ef          	jal	40397d92 <transmit>
4039841c:	f919                	bnez	a0,40398332 <radio_cis+0x3c>
4039841e:	02626a37          	lui	s4,0x2626
40398422:	a00a0a13          	addi	s4,s4,-1536 # 2625a00 <CSR_UINTSTATUS+0x2624d4f>
40398426:	9a26                	add	s4,s4,s1
40398428:	009a34b3          	sltu	s1,s4,s1
4039842c:	ef3e70ef          	jal	4038031e <esp_timer_get_time>
40398430:	3fce0b37          	lui	s6,0x3fce0
40398434:	94d6                	add	s1,s1,s5
40398436:	c9cb0b13          	addi	s6,s6,-868 # 3fcdfc9c <lld_con_env>
4039843a:	8aaa                	mv	s5,a0
4039843c:	401c                	lw	a5,0(s0)
4039843e:	26078d63          	beqz	a5,403986b8 <radio_cis+0x3c2>
40398442:	affff0ef          	jal	40397f40 <radio_drain>
40398446:	ed9e70ef          	jal	4038031e <esp_timer_get_time>
4039844a:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
4039844e:	05a00a13          	li	s4,90
40398452:	f949a703          	lw	a4,-108(s3)
40398456:	034787b3          	mul	a5,a5,s4
4039845a:	3fcc76b7          	lui	a3,0x3fcc7
4039845e:	f506a683          	lw	a3,-176(a3) # 3fcc6f50 <written>
40398462:	415505b3          	sub	a1,a0,s5
40398466:	3fcbf537          	lui	a0,0x3fcbf
4039846a:	10050513          	addi	a0,a0,256 # 3fcbf100 <__c.2+0x3920>
4039846e:	05078793          	addi	a5,a5,80
40398472:	97ba                	add	a5,a5,a4
40398474:	3fcc7737          	lui	a4,0x3fcc7
40398478:	0007d603          	lhu	a2,0(a5)
4039847c:	f4872703          	lw	a4,-184(a4) # 3fcc6f48 <lost>
40398480:	401c                	lw	a5,0(s0)
40398482:	7d7200ef          	jal	403b9458 <printf>
40398486:	401c                	lw	a5,0(s0)
40398488:	24078d63          	beqz	a5,403986e2 <radio_cis+0x3ec>
4039848c:	0330000f          	fence	rw,rw
40398490:	4010                	lw	a2,0(s0)
40398492:	3fcc75b7          	lui	a1,0x3fcc7
40398496:	3fcbf537          	lui	a0,0x3fcbf
4039849a:	13c50513          	addi	a0,a0,316 # 3fcbf13c <__c.2+0x395c>
4039849e:	8ec58593          	addi	a1,a1,-1812 # 3fcc68ec <reply+0x8>
403984a2:	e5cff0ef          	jal	40397afe <printp>
403984a6:	00844703          	lbu	a4,8(s0)
403984aa:	02000793          	li	a5,32
403984ae:	f7d00513          	li	a0,-131
403984b2:	e8f710e3          	bne	a4,a5,40398332 <radio_cis+0x3c>
403984b6:	4018                	lw	a4,0(s0)
403984b8:	47a5                	li	a5,9
403984ba:	e6f71ce3          	bne	a4,a5,40398332 <radio_cis+0x3c>
403984be:	00944703          	lbu	a4,9(s0)
403984c2:	00a44a83          	lbu	s5,10(s0)
403984c6:	00b44783          	lbu	a5,11(s0)
403984ca:	3fcbf537          	lui	a0,0x3fcbf
403984ce:	0aa2                	slli	s5,s5,0x8
403984d0:	07c2                	slli	a5,a5,0x10
403984d2:	9abe                	add	s5,s5,a5
403984d4:	9aba                	add	s5,s5,a4
403984d6:	00c44703          	lbu	a4,12(s0)
403984da:	00d44603          	lbu	a2,13(s0)
403984de:	00e44783          	lbu	a5,14(s0)
403984e2:	85d6                	mv	a1,s5
403984e4:	0622                	slli	a2,a2,0x8
403984e6:	07c2                	slli	a5,a5,0x10
403984e8:	963e                	add	a2,a2,a5
403984ea:	00f44783          	lbu	a5,15(s0)
403984ee:	01044483          	lbu	s1,16(s0)
403984f2:	00e60b33          	add	s6,a2,a4
403984f6:	4058                	lw	a4,4(s0)
403984f8:	04a2                	slli	s1,s1,0x8
403984fa:	94be                	add	s1,s1,a5
403984fc:	86a6                	mv	a3,s1
403984fe:	865a                	mv	a2,s6
40398500:	14050513          	addi	a0,a0,320 # 3fcbf140 <__c.2+0x3960>
40398504:	755200ef          	jal	403b9458 <printf>
40398508:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
4039850c:	f949a703          	lw	a4,-108(s3)
40398510:	015b3533          	sltu	a0,s6,s5
40398514:	034787b3          	mul	a5,a5,s4
40398518:	05078793          	addi	a5,a5,80
4039851c:	97ba                	add	a5,a5,a4
4039851e:	1f4ab713          	sltiu	a4,s5,500
40398522:	0007d583          	lhu	a1,0(a5)
40398526:	8d59                	or	a0,a0,a4
40398528:	6719                	lui	a4,0x6
4039852a:	03e14683          	lbu	a3,62(sp)
4039852e:	5f370713          	addi	a4,a4,1523 # 65f3 <CSR_UINTSTATUS+0x5942>
40398532:	01673733          	sltu	a4,a4,s6
40398536:	03f14783          	lbu	a5,63(sp)
4039853a:	05c2                	slli	a1,a1,0x10
4039853c:	8f49                	or	a4,a4,a0
4039853e:	81c1                	srli	a1,a1,0x10
40398540:	0ff6f693          	zext.b	a3,a3
40398544:	1c071363          	bnez	a4,4039870a <radio_cis+0x414>
40398548:	07a2                	slli	a5,a5,0x8
4039854a:	97b6                	add	a5,a5,a3
4039854c:	40f487b3          	sub	a5,s1,a5
40398550:	07c2                	slli	a5,a5,0x10
40398552:	6711                	lui	a4,0x4
40398554:	177d                	addi	a4,a4,-1 # 3fff <CSR_UINTSTATUS+0x334e>
40398556:	87c1                	srai	a5,a5,0x10
40398558:	97ba                	add	a5,a5,a4
4039855a:	6721                	lui	a4,0x8
4039855c:	1779                	addi	a4,a4,-2 # 7ffe <CSR_UINTSTATUS+0x734d>
4039855e:	1af76663          	bltu	a4,a5,4039870a <radio_cis+0x414>
40398562:	6a09                	lui	s4,0x2
40398564:	710a0a13          	addi	s4,s4,1808 # 2710 <CSR_UINTSTATUS+0x1a5f>
40398568:	034afa33          	remu	s4,s5,s4
4039856c:	6785                	lui	a5,0x1
4039856e:	9c478793          	addi	a5,a5,-1596 # 9c4 <ALIGN_VECTOR_TABLE+0x8c4>
40398572:	f7c00513          	li	a0,-132
40398576:	800a0713          	addi	a4,s4,-2048
4039857a:	a5470713          	addi	a4,a4,-1452
4039857e:	dae7eae3          	bltu	a5,a4,40398332 <radio_cis+0x3c>
40398582:	6785                	lui	a5,0x1
40398584:	77078793          	addi	a5,a5,1904 # 1770 <CSR_UINTSTATUS+0xabf>
40398588:	415b0633          	sub	a2,s6,s5
4039858c:	414787b3          	sub	a5,a5,s4
40398590:	dac7e1e3          	bltu	a5,a2,40398332 <radio_cis+0x3c>
40398594:	40b487b3          	sub	a5,s1,a1
40398598:	07c2                	slli	a5,a5,0x10
4039859a:	83c1                	srli	a5,a5,0x10
4039859c:	6711                	lui	a4,0x4
4039859e:	17e1                	addi	a5,a5,-8
403985a0:	175d                	addi	a4,a4,-9 # 3ff7 <CSR_UINTSTATUS+0x3346>
403985a2:	00f77663          	bgeu	a4,a5,403985ae <radio_cis+0x2b8>
403985a6:	00a58493          	addi	s1,a1,10
403985aa:	04c2                	slli	s1,s1,0x10
403985ac:	80c1                	srli	s1,s1,0x10
403985ae:	3fcbf537          	lui	a0,0x3fcbf
403985b2:	86d2                	mv	a3,s4
403985b4:	8626                	mv	a2,s1
403985b6:	16c50513          	addi	a0,a0,364 # 3fcbf16c <__c.2+0x398c>
403985ba:	69f200ef          	jal	403b9458 <printf>
403985be:	02100793          	li	a5,33
403985c2:	c63e                	sw	a5,12(sp)
403985c4:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
403985c8:	05a00693          	li	a3,90
403985cc:	f949a703          	lw	a4,-108(s3)
403985d0:	02d787b3          	mul	a5,a5,a3
403985d4:	c802                	sw	zero,16(sp)
403985d6:	ca02                	sw	zero,20(sp)
403985d8:	cc02                	sw	zero,24(sp)
403985da:	8e89cb37          	lui	s6,0x8e89c
403985de:	80000bb7          	lui	s7,0x80000
403985e2:	ed6b0b13          	addi	s6,s6,-298 # 8e89bed6 <SYSTEM+0x2e7dbed6>
403985e6:	1bfd                	addi	s7,s7,-1 # 7fffffff <SYSTEM+0x1ff3ffff>
403985e8:	4ce1                	li	s9,24
403985ea:	4c69                	li	s8,26
403985ec:	00c78693          	addi	a3,a5,12
403985f0:	07b9                	addi	a5,a5,14
403985f2:	96ba                	add	a3,a3,a4
403985f4:	973e                	add	a4,a4,a5
403985f6:	0006d683          	lhu	a3,0(a3)
403985fa:	00075a83          	lhu	s5,0(a4)
403985fe:	0ac2                	slli	s5,s5,0x10
40398600:	00daeab3          	or	s5,s5,a3
40398604:	fdce90ef          	jal	40381de0 <esp_random>
40398608:	01654733          	xor	a4,a0,s6
4039860c:	fff70793          	addi	a5,a4,-1
40398610:	8ff9                	and	a5,a5,a4
40398612:	8d2a                	mv	s10,a0
40398614:	dbe5                	beqz	a5,40398604 <radio_cis+0x30e>
40398616:	00aac733          	xor	a4,s5,a0
4039861a:	fff70793          	addi	a5,a4,-1
4039861e:	8ff9                	and	a5,a5,a4
40398620:	d3f5                	beqz	a5,40398604 <radio_cis+0x30e>
40398622:	01051793          	slli	a5,a0,0x10
40398626:	83c1                	srli	a5,a5,0x10
40398628:	01055713          	srli	a4,a0,0x10
4039862c:	00e79a63          	bne	a5,a4,40398640 <radio_cis+0x34a>
40398630:	00855793          	srli	a5,a0,0x8
40398634:	0ff57713          	zext.b	a4,a0
40398638:	0ff7f793          	zext.b	a5,a5
4039863c:	fcf704e3          	beq	a4,a5,40398604 <radio_cis+0x30e>
40398640:	001d5993          	srli	s3,s10,0x1
40398644:	01a9c9b3          	xor	s3,s3,s10
40398648:	0179f9b3          	and	s3,s3,s7
4039864c:	854e                	mv	a0,s3
4039864e:	ffc68097          	auipc	ra,0xffc68
40398652:	23a080e7          	jalr	570(ra) # 40000888 <__popcountsi2>
40398656:	faacc7e3          	blt	s9,a0,40398604 <radio_cis+0x30e>
4039865a:	01a9d713          	srli	a4,s3,0x1a
4039865e:	fff70793          	addi	a5,a4,-1
40398662:	8ff9                	and	a5,a5,a4
40398664:	d3c5                	beqz	a5,40398604 <radio_cis+0x30e>
40398666:	4781                	li	a5,0
40398668:	00f9d733          	srl	a4,s3,a5
4039866c:	03f77713          	andi	a4,a4,63
40398670:	db51                	beqz	a4,40398604 <radio_cis+0x30e>
40398672:	0785                	addi	a5,a5,1
40398674:	ff879ae3          	bne	a5,s8,40398668 <radio_cis+0x372>
40398678:	a60017b7          	lui	a5,0xa6001
4039867c:	ea678793          	addi	a5,a5,-346 # a6000ea6 <SYSTEM+0x45f40ea6>
40398680:	ca3e                	sw	a5,20(sp)
40398682:	45c1                	li	a1,16
40398684:	47b9                	li	a5,14
40398686:	0068                	addi	a0,sp,12
40398688:	01a126a3          	sw	s10,13(sp)
4039868c:	014118a3          	sh	s4,17(sp)
40398690:	000109a3          	sb	zero,19(sp)
40398694:	00f11c23          	sh	a5,24(sp)
40398698:	00911d23          	sh	s1,26(sp)
4039869c:	00042023          	sw	zero,0(s0)
403986a0:	ef2ff0ef          	jal	40397d92 <transmit>
403986a4:	c80517e3          	bnez	a0,40398332 <radio_cis+0x3c>
403986a8:	8501a503          	lw	a0,-1968(gp) # 3fcbae50 <owner>
403986ac:	00d10693          	addi	a3,sp,13
403986b0:	8652                	mv	a2,s4
403986b2:	85a6                	mv	a1,s1
403986b4:	2879                	jal	40398752 <iso_start>
403986b6:	b9b5                	j	40398332 <radio_cis+0x3c>
403986b8:	c67e70ef          	jal	4038031e <esp_timer_get_time>
403986bc:	0095c663          	blt	a1,s1,403986c8 <radio_cis+0x3d2>
403986c0:	d8b491e3          	bne	s1,a1,40398442 <radio_cis+0x14c>
403986c4:	d7457fe3          	bgeu	a0,s4,40398442 <radio_cis+0x14c>
403986c8:	8501a783          	lw	a5,-1968(gp) # 3fcbae50 <owner>
403986cc:	078a                	slli	a5,a5,0x2
403986ce:	97da                	add	a5,a5,s6
403986d0:	439c                	lw	a5,0(a5)
403986d2:	d60788e3          	beqz	a5,40398442 <radio_cis+0x14c>
403986d6:	86bff0ef          	jal	40397f40 <radio_drain>
403986da:	4505                	li	a0,1
403986dc:	c5df80ef          	jal	40391338 <vTaskDelay>
403986e0:	bbb1                	j	4039843c <radio_cis+0x146>
403986e2:	8501a703          	lw	a4,-1968(gp) # 3fcbae50 <owner>
403986e6:	3fce07b7          	lui	a5,0x3fce0
403986ea:	c9c78793          	addi	a5,a5,-868 # 3fcdfc9c <lld_con_env>
403986ee:	070a                	slli	a4,a4,0x2
403986f0:	97ba                	add	a5,a5,a4
403986f2:	4388                	lw	a0,0(a5)
403986f4:	00153513          	seqz	a0,a0
403986f8:	40a00533          	neg	a0,a0
403986fc:	9971                	andi	a0,a0,-4
403986fe:	f7e50513          	addi	a0,a0,-130
40398702:	b905                	j	40398332 <radio_cis+0x3c>
40398704:	f7f00513          	li	a0,-129
40398708:	b12d                	j	40398332 <radio_cis+0x3c>
4039870a:	f7c00513          	li	a0,-132
4039870e:	b115                	j	40398332 <radio_cis+0x3c>
