
user/_usertests:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <copyinstr1>:
}

// what if you pass ridiculous string pointers to system calls?
void
copyinstr1(char *s)
{
       0:	711d                	add	sp,sp,-96
       2:	ec86                	sd	ra,88(sp)
       4:	e8a2                	sd	s0,80(sp)
       6:	e4a6                	sd	s1,72(sp)
       8:	e0ca                	sd	s2,64(sp)
       a:	fc4e                	sd	s3,56(sp)
       c:	1080                	add	s0,sp,96
  uint64 addrs[] = { 0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
       e:	00007797          	auipc	a5,0x7
      12:	3f278793          	add	a5,a5,1010 # 7400 <malloc+0x2478>
      16:	638c                	ld	a1,0(a5)
      18:	6790                	ld	a2,8(a5)
      1a:	6b94                	ld	a3,16(a5)
      1c:	6f98                	ld	a4,24(a5)
      1e:	739c                	ld	a5,32(a5)
      20:	fab43423          	sd	a1,-88(s0)
      24:	fac43823          	sd	a2,-80(s0)
      28:	fad43c23          	sd	a3,-72(s0)
      2c:	fce43023          	sd	a4,-64(s0)
      30:	fcf43423          	sd	a5,-56(s0)
                     0xffffffffffffffff };

  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
      34:	fa840493          	add	s1,s0,-88
      38:	fd040993          	add	s3,s0,-48
    uint64 addr = addrs[ai];

    int fd = open((char *)addr, O_CREATE|O_WRONLY);
      3c:	0004b903          	ld	s2,0(s1)
      40:	20100593          	li	a1,513
      44:	854a                	mv	a0,s2
      46:	2b5040ef          	jal	4afa <open>
    if(fd >= 0){
      4a:	00055c63          	bgez	a0,62 <copyinstr1+0x62>
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
      4e:	04a1                	add	s1,s1,8
      50:	ff3496e3          	bne	s1,s3,3c <copyinstr1+0x3c>
      printf("open(%p) returned %d, not -1\n", (void*)addr, fd);
      exit(1);
    }
  }
}
      54:	60e6                	ld	ra,88(sp)
      56:	6446                	ld	s0,80(sp)
      58:	64a6                	ld	s1,72(sp)
      5a:	6906                	ld	s2,64(sp)
      5c:	79e2                	ld	s3,56(sp)
      5e:	6125                	add	sp,sp,96
      60:	8082                	ret
      printf("open(%p) returned %d, not -1\n", (void*)addr, fd);
      62:	862a                	mv	a2,a0
      64:	85ca                	mv	a1,s2
      66:	00005517          	auipc	a0,0x5
      6a:	00a50513          	add	a0,a0,10 # 5070 <malloc+0xe8>
      6e:	667040ef          	jal	4ed4 <printf>
      exit(1);
      72:	4505                	li	a0,1
      74:	247040ef          	jal	4aba <exit>

0000000000000078 <bsstest>:
void
bsstest(char *s)
{
  int i;

  for(i = 0; i < sizeof(uninit); i++){
      78:	00009797          	auipc	a5,0x9
      7c:	4f078793          	add	a5,a5,1264 # 9568 <uninit>
      80:	0000c697          	auipc	a3,0xc
      84:	bf868693          	add	a3,a3,-1032 # bc78 <buf>
    if(uninit[i] != '\0'){
      88:	0007c703          	lbu	a4,0(a5)
      8c:	e709                	bnez	a4,96 <bsstest+0x1e>
  for(i = 0; i < sizeof(uninit); i++){
      8e:	0785                	add	a5,a5,1
      90:	fed79ce3          	bne	a5,a3,88 <bsstest+0x10>
      94:	8082                	ret
{
      96:	1141                	add	sp,sp,-16
      98:	e406                	sd	ra,8(sp)
      9a:	e022                	sd	s0,0(sp)
      9c:	0800                	add	s0,sp,16
      printf("%s: bss test failed\n", s);
      9e:	85aa                	mv	a1,a0
      a0:	00005517          	auipc	a0,0x5
      a4:	ff050513          	add	a0,a0,-16 # 5090 <malloc+0x108>
      a8:	62d040ef          	jal	4ed4 <printf>
      exit(1);
      ac:	4505                	li	a0,1
      ae:	20d040ef          	jal	4aba <exit>

00000000000000b2 <opentest>:
{
      b2:	1101                	add	sp,sp,-32
      b4:	ec06                	sd	ra,24(sp)
      b6:	e822                	sd	s0,16(sp)
      b8:	e426                	sd	s1,8(sp)
      ba:	1000                	add	s0,sp,32
      bc:	84aa                	mv	s1,a0
  fd = open("echo", 0);
      be:	4581                	li	a1,0
      c0:	00005517          	auipc	a0,0x5
      c4:	fe850513          	add	a0,a0,-24 # 50a8 <malloc+0x120>
      c8:	233040ef          	jal	4afa <open>
  if(fd < 0){
      cc:	02054263          	bltz	a0,f0 <opentest+0x3e>
  close(fd);
      d0:	213040ef          	jal	4ae2 <close>
  fd = open("doesnotexist", 0);
      d4:	4581                	li	a1,0
      d6:	00005517          	auipc	a0,0x5
      da:	ff250513          	add	a0,a0,-14 # 50c8 <malloc+0x140>
      de:	21d040ef          	jal	4afa <open>
  if(fd >= 0){
      e2:	02055163          	bgez	a0,104 <opentest+0x52>
}
      e6:	60e2                	ld	ra,24(sp)
      e8:	6442                	ld	s0,16(sp)
      ea:	64a2                	ld	s1,8(sp)
      ec:	6105                	add	sp,sp,32
      ee:	8082                	ret
    printf("%s: open echo failed!\n", s);
      f0:	85a6                	mv	a1,s1
      f2:	00005517          	auipc	a0,0x5
      f6:	fbe50513          	add	a0,a0,-66 # 50b0 <malloc+0x128>
      fa:	5db040ef          	jal	4ed4 <printf>
    exit(1);
      fe:	4505                	li	a0,1
     100:	1bb040ef          	jal	4aba <exit>
    printf("%s: open doesnotexist succeeded!\n", s);
     104:	85a6                	mv	a1,s1
     106:	00005517          	auipc	a0,0x5
     10a:	fd250513          	add	a0,a0,-46 # 50d8 <malloc+0x150>
     10e:	5c7040ef          	jal	4ed4 <printf>
    exit(1);
     112:	4505                	li	a0,1
     114:	1a7040ef          	jal	4aba <exit>

0000000000000118 <truncate2>:
{
     118:	7179                	add	sp,sp,-48
     11a:	f406                	sd	ra,40(sp)
     11c:	f022                	sd	s0,32(sp)
     11e:	ec26                	sd	s1,24(sp)
     120:	e84a                	sd	s2,16(sp)
     122:	e44e                	sd	s3,8(sp)
     124:	1800                	add	s0,sp,48
     126:	89aa                	mv	s3,a0
  unlink("truncfile");
     128:	00005517          	auipc	a0,0x5
     12c:	fd850513          	add	a0,a0,-40 # 5100 <malloc+0x178>
     130:	1db040ef          	jal	4b0a <unlink>
  int fd1 = open("truncfile", O_CREATE|O_TRUNC|O_WRONLY);
     134:	60100593          	li	a1,1537
     138:	00005517          	auipc	a0,0x5
     13c:	fc850513          	add	a0,a0,-56 # 5100 <malloc+0x178>
     140:	1bb040ef          	jal	4afa <open>
     144:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     146:	4611                	li	a2,4
     148:	00005597          	auipc	a1,0x5
     14c:	fc858593          	add	a1,a1,-56 # 5110 <malloc+0x188>
     150:	18b040ef          	jal	4ada <write>
  int fd2 = open("truncfile", O_TRUNC|O_WRONLY);
     154:	40100593          	li	a1,1025
     158:	00005517          	auipc	a0,0x5
     15c:	fa850513          	add	a0,a0,-88 # 5100 <malloc+0x178>
     160:	19b040ef          	jal	4afa <open>
     164:	892a                	mv	s2,a0
  int n = write(fd1, "x", 1);
     166:	4605                	li	a2,1
     168:	00005597          	auipc	a1,0x5
     16c:	fb058593          	add	a1,a1,-80 # 5118 <malloc+0x190>
     170:	8526                	mv	a0,s1
     172:	169040ef          	jal	4ada <write>
  if(n != -1){
     176:	57fd                	li	a5,-1
     178:	02f51563          	bne	a0,a5,1a2 <truncate2+0x8a>
  unlink("truncfile");
     17c:	00005517          	auipc	a0,0x5
     180:	f8450513          	add	a0,a0,-124 # 5100 <malloc+0x178>
     184:	187040ef          	jal	4b0a <unlink>
  close(fd1);
     188:	8526                	mv	a0,s1
     18a:	159040ef          	jal	4ae2 <close>
  close(fd2);
     18e:	854a                	mv	a0,s2
     190:	153040ef          	jal	4ae2 <close>
}
     194:	70a2                	ld	ra,40(sp)
     196:	7402                	ld	s0,32(sp)
     198:	64e2                	ld	s1,24(sp)
     19a:	6942                	ld	s2,16(sp)
     19c:	69a2                	ld	s3,8(sp)
     19e:	6145                	add	sp,sp,48
     1a0:	8082                	ret
    printf("%s: write returned %d, expected -1\n", s, n);
     1a2:	862a                	mv	a2,a0
     1a4:	85ce                	mv	a1,s3
     1a6:	00005517          	auipc	a0,0x5
     1aa:	f7a50513          	add	a0,a0,-134 # 5120 <malloc+0x198>
     1ae:	527040ef          	jal	4ed4 <printf>
    exit(1);
     1b2:	4505                	li	a0,1
     1b4:	107040ef          	jal	4aba <exit>

00000000000001b8 <createtest>:
{
     1b8:	7179                	add	sp,sp,-48
     1ba:	f406                	sd	ra,40(sp)
     1bc:	f022                	sd	s0,32(sp)
     1be:	ec26                	sd	s1,24(sp)
     1c0:	e84a                	sd	s2,16(sp)
     1c2:	1800                	add	s0,sp,48
  name[0] = 'a';
     1c4:	06100793          	li	a5,97
     1c8:	fcf40c23          	sb	a5,-40(s0)
  name[2] = '\0';
     1cc:	fc040d23          	sb	zero,-38(s0)
     1d0:	03000493          	li	s1,48
  for(i = 0; i < N; i++){
     1d4:	06400913          	li	s2,100
    name[1] = '0' + i;
     1d8:	fc940ca3          	sb	s1,-39(s0)
    fd = open(name, O_CREATE|O_RDWR);
     1dc:	20200593          	li	a1,514
     1e0:	fd840513          	add	a0,s0,-40
     1e4:	117040ef          	jal	4afa <open>
    close(fd);
     1e8:	0fb040ef          	jal	4ae2 <close>
  for(i = 0; i < N; i++){
     1ec:	2485                	addw	s1,s1,1
     1ee:	0ff4f493          	zext.b	s1,s1
     1f2:	ff2493e3          	bne	s1,s2,1d8 <createtest+0x20>
  name[0] = 'a';
     1f6:	06100793          	li	a5,97
     1fa:	fcf40c23          	sb	a5,-40(s0)
  name[2] = '\0';
     1fe:	fc040d23          	sb	zero,-38(s0)
     202:	03000493          	li	s1,48
  for(i = 0; i < N; i++){
     206:	06400913          	li	s2,100
    name[1] = '0' + i;
     20a:	fc940ca3          	sb	s1,-39(s0)
    unlink(name);
     20e:	fd840513          	add	a0,s0,-40
     212:	0f9040ef          	jal	4b0a <unlink>
  for(i = 0; i < N; i++){
     216:	2485                	addw	s1,s1,1
     218:	0ff4f493          	zext.b	s1,s1
     21c:	ff2497e3          	bne	s1,s2,20a <createtest+0x52>
}
     220:	70a2                	ld	ra,40(sp)
     222:	7402                	ld	s0,32(sp)
     224:	64e2                	ld	s1,24(sp)
     226:	6942                	ld	s2,16(sp)
     228:	6145                	add	sp,sp,48
     22a:	8082                	ret

000000000000022c <bigwrite>:
{
     22c:	715d                	add	sp,sp,-80
     22e:	e486                	sd	ra,72(sp)
     230:	e0a2                	sd	s0,64(sp)
     232:	fc26                	sd	s1,56(sp)
     234:	f84a                	sd	s2,48(sp)
     236:	f44e                	sd	s3,40(sp)
     238:	f052                	sd	s4,32(sp)
     23a:	ec56                	sd	s5,24(sp)
     23c:	e85a                	sd	s6,16(sp)
     23e:	e45e                	sd	s7,8(sp)
     240:	0880                	add	s0,sp,80
     242:	8baa                	mv	s7,a0
  unlink("bigwrite");
     244:	00005517          	auipc	a0,0x5
     248:	f0450513          	add	a0,a0,-252 # 5148 <malloc+0x1c0>
     24c:	0bf040ef          	jal	4b0a <unlink>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     250:	1f300493          	li	s1,499
    fd = open("bigwrite", O_CREATE | O_RDWR);
     254:	00005a97          	auipc	s5,0x5
     258:	ef4a8a93          	add	s5,s5,-268 # 5148 <malloc+0x1c0>
      int cc = write(fd, buf, sz);
     25c:	0000ca17          	auipc	s4,0xc
     260:	a1ca0a13          	add	s4,s4,-1508 # bc78 <buf>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     264:	6b0d                	lui	s6,0x3
     266:	1c9b0b13          	add	s6,s6,457 # 31c9 <rmdot+0x53>
    fd = open("bigwrite", O_CREATE | O_RDWR);
     26a:	20200593          	li	a1,514
     26e:	8556                	mv	a0,s5
     270:	08b040ef          	jal	4afa <open>
     274:	892a                	mv	s2,a0
    if(fd < 0){
     276:	04054563          	bltz	a0,2c0 <bigwrite+0x94>
      int cc = write(fd, buf, sz);
     27a:	8626                	mv	a2,s1
     27c:	85d2                	mv	a1,s4
     27e:	05d040ef          	jal	4ada <write>
     282:	89aa                	mv	s3,a0
      if(cc != sz){
     284:	04a49863          	bne	s1,a0,2d4 <bigwrite+0xa8>
      int cc = write(fd, buf, sz);
     288:	8626                	mv	a2,s1
     28a:	85d2                	mv	a1,s4
     28c:	854a                	mv	a0,s2
     28e:	04d040ef          	jal	4ada <write>
      if(cc != sz){
     292:	04951263          	bne	a0,s1,2d6 <bigwrite+0xaa>
    close(fd);
     296:	854a                	mv	a0,s2
     298:	04b040ef          	jal	4ae2 <close>
    unlink("bigwrite");
     29c:	8556                	mv	a0,s5
     29e:	06d040ef          	jal	4b0a <unlink>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     2a2:	1d74849b          	addw	s1,s1,471
     2a6:	fd6492e3          	bne	s1,s6,26a <bigwrite+0x3e>
}
     2aa:	60a6                	ld	ra,72(sp)
     2ac:	6406                	ld	s0,64(sp)
     2ae:	74e2                	ld	s1,56(sp)
     2b0:	7942                	ld	s2,48(sp)
     2b2:	79a2                	ld	s3,40(sp)
     2b4:	7a02                	ld	s4,32(sp)
     2b6:	6ae2                	ld	s5,24(sp)
     2b8:	6b42                	ld	s6,16(sp)
     2ba:	6ba2                	ld	s7,8(sp)
     2bc:	6161                	add	sp,sp,80
     2be:	8082                	ret
      printf("%s: cannot create bigwrite\n", s);
     2c0:	85de                	mv	a1,s7
     2c2:	00005517          	auipc	a0,0x5
     2c6:	e9650513          	add	a0,a0,-362 # 5158 <malloc+0x1d0>
     2ca:	40b040ef          	jal	4ed4 <printf>
      exit(1);
     2ce:	4505                	li	a0,1
     2d0:	7ea040ef          	jal	4aba <exit>
      if(cc != sz){
     2d4:	89a6                	mv	s3,s1
        printf("%s: write(%d) ret %d\n", s, sz, cc);
     2d6:	86aa                	mv	a3,a0
     2d8:	864e                	mv	a2,s3
     2da:	85de                	mv	a1,s7
     2dc:	00005517          	auipc	a0,0x5
     2e0:	e9c50513          	add	a0,a0,-356 # 5178 <malloc+0x1f0>
     2e4:	3f1040ef          	jal	4ed4 <printf>
        exit(1);
     2e8:	4505                	li	a0,1
     2ea:	7d0040ef          	jal	4aba <exit>

00000000000002ee <badwrite>:
// file is deleted? if the kernel has this bug, it will panic: balloc:
// out of blocks. assumed_free may need to be raised to be more than
// the number of free blocks. this test takes a long time.
void
badwrite(char *s)
{
     2ee:	7179                	add	sp,sp,-48
     2f0:	f406                	sd	ra,40(sp)
     2f2:	f022                	sd	s0,32(sp)
     2f4:	ec26                	sd	s1,24(sp)
     2f6:	e84a                	sd	s2,16(sp)
     2f8:	e44e                	sd	s3,8(sp)
     2fa:	e052                	sd	s4,0(sp)
     2fc:	1800                	add	s0,sp,48
  int assumed_free = 600;
  
  unlink("junk");
     2fe:	00005517          	auipc	a0,0x5
     302:	e9250513          	add	a0,a0,-366 # 5190 <malloc+0x208>
     306:	005040ef          	jal	4b0a <unlink>
     30a:	25800913          	li	s2,600
  for(int i = 0; i < assumed_free; i++){
    int fd = open("junk", O_CREATE|O_WRONLY);
     30e:	00005997          	auipc	s3,0x5
     312:	e8298993          	add	s3,s3,-382 # 5190 <malloc+0x208>
    if(fd < 0){
      printf("open junk failed\n");
      exit(1);
    }
    write(fd, (char*)0xffffffffffL, 1);
     316:	5a7d                	li	s4,-1
     318:	018a5a13          	srl	s4,s4,0x18
    int fd = open("junk", O_CREATE|O_WRONLY);
     31c:	20100593          	li	a1,513
     320:	854e                	mv	a0,s3
     322:	7d8040ef          	jal	4afa <open>
     326:	84aa                	mv	s1,a0
    if(fd < 0){
     328:	04054d63          	bltz	a0,382 <badwrite+0x94>
    write(fd, (char*)0xffffffffffL, 1);
     32c:	4605                	li	a2,1
     32e:	85d2                	mv	a1,s4
     330:	7aa040ef          	jal	4ada <write>
    close(fd);
     334:	8526                	mv	a0,s1
     336:	7ac040ef          	jal	4ae2 <close>
    unlink("junk");
     33a:	854e                	mv	a0,s3
     33c:	7ce040ef          	jal	4b0a <unlink>
  for(int i = 0; i < assumed_free; i++){
     340:	397d                	addw	s2,s2,-1
     342:	fc091de3          	bnez	s2,31c <badwrite+0x2e>
  }

  int fd = open("junk", O_CREATE|O_WRONLY);
     346:	20100593          	li	a1,513
     34a:	00005517          	auipc	a0,0x5
     34e:	e4650513          	add	a0,a0,-442 # 5190 <malloc+0x208>
     352:	7a8040ef          	jal	4afa <open>
     356:	84aa                	mv	s1,a0
  if(fd < 0){
     358:	02054e63          	bltz	a0,394 <badwrite+0xa6>
    printf("open junk failed\n");
    exit(1);
  }
  if(write(fd, "x", 1) != 1){
     35c:	4605                	li	a2,1
     35e:	00005597          	auipc	a1,0x5
     362:	dba58593          	add	a1,a1,-582 # 5118 <malloc+0x190>
     366:	774040ef          	jal	4ada <write>
     36a:	4785                	li	a5,1
     36c:	02f50d63          	beq	a0,a5,3a6 <badwrite+0xb8>
    printf("write failed\n");
     370:	00005517          	auipc	a0,0x5
     374:	e4050513          	add	a0,a0,-448 # 51b0 <malloc+0x228>
     378:	35d040ef          	jal	4ed4 <printf>
    exit(1);
     37c:	4505                	li	a0,1
     37e:	73c040ef          	jal	4aba <exit>
      printf("open junk failed\n");
     382:	00005517          	auipc	a0,0x5
     386:	e1650513          	add	a0,a0,-490 # 5198 <malloc+0x210>
     38a:	34b040ef          	jal	4ed4 <printf>
      exit(1);
     38e:	4505                	li	a0,1
     390:	72a040ef          	jal	4aba <exit>
    printf("open junk failed\n");
     394:	00005517          	auipc	a0,0x5
     398:	e0450513          	add	a0,a0,-508 # 5198 <malloc+0x210>
     39c:	339040ef          	jal	4ed4 <printf>
    exit(1);
     3a0:	4505                	li	a0,1
     3a2:	718040ef          	jal	4aba <exit>
  }
  close(fd);
     3a6:	8526                	mv	a0,s1
     3a8:	73a040ef          	jal	4ae2 <close>
  unlink("junk");
     3ac:	00005517          	auipc	a0,0x5
     3b0:	de450513          	add	a0,a0,-540 # 5190 <malloc+0x208>
     3b4:	756040ef          	jal	4b0a <unlink>

  exit(0);
     3b8:	4501                	li	a0,0
     3ba:	700040ef          	jal	4aba <exit>

00000000000003be <outofinodes>:
  }
}

void
outofinodes(char *s)
{
     3be:	715d                	add	sp,sp,-80
     3c0:	e486                	sd	ra,72(sp)
     3c2:	e0a2                	sd	s0,64(sp)
     3c4:	fc26                	sd	s1,56(sp)
     3c6:	f84a                	sd	s2,48(sp)
     3c8:	f44e                	sd	s3,40(sp)
     3ca:	0880                	add	s0,sp,80
  int nzz = 32*32;
  for(int i = 0; i < nzz; i++){
     3cc:	4481                	li	s1,0
    char name[32];
    name[0] = 'z';
     3ce:	07a00913          	li	s2,122
  for(int i = 0; i < nzz; i++){
     3d2:	40000993          	li	s3,1024
    name[0] = 'z';
     3d6:	fb240823          	sb	s2,-80(s0)
    name[1] = 'z';
     3da:	fb2408a3          	sb	s2,-79(s0)
    name[2] = '0' + (i / 32);
     3de:	41f4d71b          	sraw	a4,s1,0x1f
     3e2:	01b7571b          	srlw	a4,a4,0x1b
     3e6:	009707bb          	addw	a5,a4,s1
     3ea:	4057d69b          	sraw	a3,a5,0x5
     3ee:	0306869b          	addw	a3,a3,48
     3f2:	fad40923          	sb	a3,-78(s0)
    name[3] = '0' + (i % 32);
     3f6:	8bfd                	and	a5,a5,31
     3f8:	9f99                	subw	a5,a5,a4
     3fa:	0307879b          	addw	a5,a5,48
     3fe:	faf409a3          	sb	a5,-77(s0)
    name[4] = '\0';
     402:	fa040a23          	sb	zero,-76(s0)
    unlink(name);
     406:	fb040513          	add	a0,s0,-80
     40a:	700040ef          	jal	4b0a <unlink>
    int fd = open(name, O_CREATE|O_RDWR|O_TRUNC);
     40e:	60200593          	li	a1,1538
     412:	fb040513          	add	a0,s0,-80
     416:	6e4040ef          	jal	4afa <open>
    if(fd < 0){
     41a:	00054763          	bltz	a0,428 <outofinodes+0x6a>
      // failure is eventually expected.
      break;
    }
    close(fd);
     41e:	6c4040ef          	jal	4ae2 <close>
  for(int i = 0; i < nzz; i++){
     422:	2485                	addw	s1,s1,1
     424:	fb3499e3          	bne	s1,s3,3d6 <outofinodes+0x18>
     428:	4481                	li	s1,0
  }

  for(int i = 0; i < nzz; i++){
    char name[32];
    name[0] = 'z';
     42a:	07a00913          	li	s2,122
  for(int i = 0; i < nzz; i++){
     42e:	40000993          	li	s3,1024
    name[0] = 'z';
     432:	fb240823          	sb	s2,-80(s0)
    name[1] = 'z';
     436:	fb2408a3          	sb	s2,-79(s0)
    name[2] = '0' + (i / 32);
     43a:	41f4d71b          	sraw	a4,s1,0x1f
     43e:	01b7571b          	srlw	a4,a4,0x1b
     442:	009707bb          	addw	a5,a4,s1
     446:	4057d69b          	sraw	a3,a5,0x5
     44a:	0306869b          	addw	a3,a3,48
     44e:	fad40923          	sb	a3,-78(s0)
    name[3] = '0' + (i % 32);
     452:	8bfd                	and	a5,a5,31
     454:	9f99                	subw	a5,a5,a4
     456:	0307879b          	addw	a5,a5,48
     45a:	faf409a3          	sb	a5,-77(s0)
    name[4] = '\0';
     45e:	fa040a23          	sb	zero,-76(s0)
    unlink(name);
     462:	fb040513          	add	a0,s0,-80
     466:	6a4040ef          	jal	4b0a <unlink>
  for(int i = 0; i < nzz; i++){
     46a:	2485                	addw	s1,s1,1
     46c:	fd3493e3          	bne	s1,s3,432 <outofinodes+0x74>
  }
}
     470:	60a6                	ld	ra,72(sp)
     472:	6406                	ld	s0,64(sp)
     474:	74e2                	ld	s1,56(sp)
     476:	7942                	ld	s2,48(sp)
     478:	79a2                	ld	s3,40(sp)
     47a:	6161                	add	sp,sp,80
     47c:	8082                	ret

000000000000047e <copyin>:
{
     47e:	7159                	add	sp,sp,-112
     480:	f486                	sd	ra,104(sp)
     482:	f0a2                	sd	s0,96(sp)
     484:	eca6                	sd	s1,88(sp)
     486:	e8ca                	sd	s2,80(sp)
     488:	e4ce                	sd	s3,72(sp)
     48a:	e0d2                	sd	s4,64(sp)
     48c:	fc56                	sd	s5,56(sp)
     48e:	1880                	add	s0,sp,112
  uint64 addrs[] = { 0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
     490:	00007797          	auipc	a5,0x7
     494:	f7078793          	add	a5,a5,-144 # 7400 <malloc+0x2478>
     498:	638c                	ld	a1,0(a5)
     49a:	6790                	ld	a2,8(a5)
     49c:	6b94                	ld	a3,16(a5)
     49e:	6f98                	ld	a4,24(a5)
     4a0:	739c                	ld	a5,32(a5)
     4a2:	f8b43c23          	sd	a1,-104(s0)
     4a6:	fac43023          	sd	a2,-96(s0)
     4aa:	fad43423          	sd	a3,-88(s0)
     4ae:	fae43823          	sd	a4,-80(s0)
     4b2:	faf43c23          	sd	a5,-72(s0)
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
     4b6:	f9840913          	add	s2,s0,-104
     4ba:	fc040a93          	add	s5,s0,-64
    int fd = open("copyin1", O_CREATE|O_WRONLY);
     4be:	00005a17          	auipc	s4,0x5
     4c2:	d02a0a13          	add	s4,s4,-766 # 51c0 <malloc+0x238>
    uint64 addr = addrs[ai];
     4c6:	00093983          	ld	s3,0(s2)
    int fd = open("copyin1", O_CREATE|O_WRONLY);
     4ca:	20100593          	li	a1,513
     4ce:	8552                	mv	a0,s4
     4d0:	62a040ef          	jal	4afa <open>
     4d4:	84aa                	mv	s1,a0
    if(fd < 0){
     4d6:	06054763          	bltz	a0,544 <copyin+0xc6>
    int n = write(fd, (void*)addr, 8192);
     4da:	6609                	lui	a2,0x2
     4dc:	85ce                	mv	a1,s3
     4de:	5fc040ef          	jal	4ada <write>
    if(n >= 0){
     4e2:	06055a63          	bgez	a0,556 <copyin+0xd8>
    close(fd);
     4e6:	8526                	mv	a0,s1
     4e8:	5fa040ef          	jal	4ae2 <close>
    unlink("copyin1");
     4ec:	8552                	mv	a0,s4
     4ee:	61c040ef          	jal	4b0a <unlink>
    n = write(1, (char*)addr, 8192);
     4f2:	6609                	lui	a2,0x2
     4f4:	85ce                	mv	a1,s3
     4f6:	4505                	li	a0,1
     4f8:	5e2040ef          	jal	4ada <write>
    if(n > 0){
     4fc:	06a04863          	bgtz	a0,56c <copyin+0xee>
    if(pipe(fds) < 0){
     500:	f9040513          	add	a0,s0,-112
     504:	5c6040ef          	jal	4aca <pipe>
     508:	06054d63          	bltz	a0,582 <copyin+0x104>
    n = write(fds[1], (char*)addr, 8192);
     50c:	6609                	lui	a2,0x2
     50e:	85ce                	mv	a1,s3
     510:	f9442503          	lw	a0,-108(s0)
     514:	5c6040ef          	jal	4ada <write>
    if(n > 0){
     518:	06a04e63          	bgtz	a0,594 <copyin+0x116>
    close(fds[0]);
     51c:	f9042503          	lw	a0,-112(s0)
     520:	5c2040ef          	jal	4ae2 <close>
    close(fds[1]);
     524:	f9442503          	lw	a0,-108(s0)
     528:	5ba040ef          	jal	4ae2 <close>
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
     52c:	0921                	add	s2,s2,8
     52e:	f9591ce3          	bne	s2,s5,4c6 <copyin+0x48>
}
     532:	70a6                	ld	ra,104(sp)
     534:	7406                	ld	s0,96(sp)
     536:	64e6                	ld	s1,88(sp)
     538:	6946                	ld	s2,80(sp)
     53a:	69a6                	ld	s3,72(sp)
     53c:	6a06                	ld	s4,64(sp)
     53e:	7ae2                	ld	s5,56(sp)
     540:	6165                	add	sp,sp,112
     542:	8082                	ret
      printf("open(copyin1) failed\n");
     544:	00005517          	auipc	a0,0x5
     548:	c8450513          	add	a0,a0,-892 # 51c8 <malloc+0x240>
     54c:	189040ef          	jal	4ed4 <printf>
      exit(1);
     550:	4505                	li	a0,1
     552:	568040ef          	jal	4aba <exit>
      printf("write(fd, %p, 8192) returned %d, not -1\n", (void*)addr, n);
     556:	862a                	mv	a2,a0
     558:	85ce                	mv	a1,s3
     55a:	00005517          	auipc	a0,0x5
     55e:	c8650513          	add	a0,a0,-890 # 51e0 <malloc+0x258>
     562:	173040ef          	jal	4ed4 <printf>
      exit(1);
     566:	4505                	li	a0,1
     568:	552040ef          	jal	4aba <exit>
      printf("write(1, %p, 8192) returned %d, not -1 or 0\n", (void*)addr, n);
     56c:	862a                	mv	a2,a0
     56e:	85ce                	mv	a1,s3
     570:	00005517          	auipc	a0,0x5
     574:	ca050513          	add	a0,a0,-864 # 5210 <malloc+0x288>
     578:	15d040ef          	jal	4ed4 <printf>
      exit(1);
     57c:	4505                	li	a0,1
     57e:	53c040ef          	jal	4aba <exit>
      printf("pipe() failed\n");
     582:	00005517          	auipc	a0,0x5
     586:	cbe50513          	add	a0,a0,-834 # 5240 <malloc+0x2b8>
     58a:	14b040ef          	jal	4ed4 <printf>
      exit(1);
     58e:	4505                	li	a0,1
     590:	52a040ef          	jal	4aba <exit>
      printf("write(pipe, %p, 8192) returned %d, not -1 or 0\n", (void*)addr, n);
     594:	862a                	mv	a2,a0
     596:	85ce                	mv	a1,s3
     598:	00005517          	auipc	a0,0x5
     59c:	cb850513          	add	a0,a0,-840 # 5250 <malloc+0x2c8>
     5a0:	135040ef          	jal	4ed4 <printf>
      exit(1);
     5a4:	4505                	li	a0,1
     5a6:	514040ef          	jal	4aba <exit>

00000000000005aa <copyout>:
{
     5aa:	7119                	add	sp,sp,-128
     5ac:	fc86                	sd	ra,120(sp)
     5ae:	f8a2                	sd	s0,112(sp)
     5b0:	f4a6                	sd	s1,104(sp)
     5b2:	f0ca                	sd	s2,96(sp)
     5b4:	ecce                	sd	s3,88(sp)
     5b6:	e8d2                	sd	s4,80(sp)
     5b8:	e4d6                	sd	s5,72(sp)
     5ba:	e0da                	sd	s6,64(sp)
     5bc:	0100                	add	s0,sp,128
  uint64 addrs[] = { 0LL, 0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
     5be:	00007797          	auipc	a5,0x7
     5c2:	e4278793          	add	a5,a5,-446 # 7400 <malloc+0x2478>
     5c6:	7788                	ld	a0,40(a5)
     5c8:	7b8c                	ld	a1,48(a5)
     5ca:	7f90                	ld	a2,56(a5)
     5cc:	63b4                	ld	a3,64(a5)
     5ce:	67b8                	ld	a4,72(a5)
     5d0:	6bbc                	ld	a5,80(a5)
     5d2:	f8a43823          	sd	a0,-112(s0)
     5d6:	f8b43c23          	sd	a1,-104(s0)
     5da:	fac43023          	sd	a2,-96(s0)
     5de:	fad43423          	sd	a3,-88(s0)
     5e2:	fae43823          	sd	a4,-80(s0)
     5e6:	faf43c23          	sd	a5,-72(s0)
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
     5ea:	f9040913          	add	s2,s0,-112
     5ee:	fc040b13          	add	s6,s0,-64
    int fd = open("README", 0);
     5f2:	00005a17          	auipc	s4,0x5
     5f6:	c8ea0a13          	add	s4,s4,-882 # 5280 <malloc+0x2f8>
    n = write(fds[1], "x", 1);
     5fa:	00005a97          	auipc	s5,0x5
     5fe:	b1ea8a93          	add	s5,s5,-1250 # 5118 <malloc+0x190>
    uint64 addr = addrs[ai];
     602:	00093983          	ld	s3,0(s2)
    int fd = open("README", 0);
     606:	4581                	li	a1,0
     608:	8552                	mv	a0,s4
     60a:	4f0040ef          	jal	4afa <open>
     60e:	84aa                	mv	s1,a0
    if(fd < 0){
     610:	06054763          	bltz	a0,67e <copyout+0xd4>
    int n = read(fd, (void*)addr, 8192);
     614:	6609                	lui	a2,0x2
     616:	85ce                	mv	a1,s3
     618:	4ba040ef          	jal	4ad2 <read>
    if(n > 0){
     61c:	06a04a63          	bgtz	a0,690 <copyout+0xe6>
    close(fd);
     620:	8526                	mv	a0,s1
     622:	4c0040ef          	jal	4ae2 <close>
    if(pipe(fds) < 0){
     626:	f8840513          	add	a0,s0,-120
     62a:	4a0040ef          	jal	4aca <pipe>
     62e:	06054c63          	bltz	a0,6a6 <copyout+0xfc>
    n = write(fds[1], "x", 1);
     632:	4605                	li	a2,1
     634:	85d6                	mv	a1,s5
     636:	f8c42503          	lw	a0,-116(s0)
     63a:	4a0040ef          	jal	4ada <write>
    if(n != 1){
     63e:	4785                	li	a5,1
     640:	06f51c63          	bne	a0,a5,6b8 <copyout+0x10e>
    n = read(fds[0], (void*)addr, 8192);
     644:	6609                	lui	a2,0x2
     646:	85ce                	mv	a1,s3
     648:	f8842503          	lw	a0,-120(s0)
     64c:	486040ef          	jal	4ad2 <read>
    if(n > 0){
     650:	06a04d63          	bgtz	a0,6ca <copyout+0x120>
    close(fds[0]);
     654:	f8842503          	lw	a0,-120(s0)
     658:	48a040ef          	jal	4ae2 <close>
    close(fds[1]);
     65c:	f8c42503          	lw	a0,-116(s0)
     660:	482040ef          	jal	4ae2 <close>
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
     664:	0921                	add	s2,s2,8
     666:	f9691ee3          	bne	s2,s6,602 <copyout+0x58>
}
     66a:	70e6                	ld	ra,120(sp)
     66c:	7446                	ld	s0,112(sp)
     66e:	74a6                	ld	s1,104(sp)
     670:	7906                	ld	s2,96(sp)
     672:	69e6                	ld	s3,88(sp)
     674:	6a46                	ld	s4,80(sp)
     676:	6aa6                	ld	s5,72(sp)
     678:	6b06                	ld	s6,64(sp)
     67a:	6109                	add	sp,sp,128
     67c:	8082                	ret
      printf("open(README) failed\n");
     67e:	00005517          	auipc	a0,0x5
     682:	c0a50513          	add	a0,a0,-1014 # 5288 <malloc+0x300>
     686:	04f040ef          	jal	4ed4 <printf>
      exit(1);
     68a:	4505                	li	a0,1
     68c:	42e040ef          	jal	4aba <exit>
      printf("read(fd, %p, 8192) returned %d, not -1 or 0\n", (void*)addr, n);
     690:	862a                	mv	a2,a0
     692:	85ce                	mv	a1,s3
     694:	00005517          	auipc	a0,0x5
     698:	c0c50513          	add	a0,a0,-1012 # 52a0 <malloc+0x318>
     69c:	039040ef          	jal	4ed4 <printf>
      exit(1);
     6a0:	4505                	li	a0,1
     6a2:	418040ef          	jal	4aba <exit>
      printf("pipe() failed\n");
     6a6:	00005517          	auipc	a0,0x5
     6aa:	b9a50513          	add	a0,a0,-1126 # 5240 <malloc+0x2b8>
     6ae:	027040ef          	jal	4ed4 <printf>
      exit(1);
     6b2:	4505                	li	a0,1
     6b4:	406040ef          	jal	4aba <exit>
      printf("pipe write failed\n");
     6b8:	00005517          	auipc	a0,0x5
     6bc:	c1850513          	add	a0,a0,-1000 # 52d0 <malloc+0x348>
     6c0:	015040ef          	jal	4ed4 <printf>
      exit(1);
     6c4:	4505                	li	a0,1
     6c6:	3f4040ef          	jal	4aba <exit>
      printf("read(pipe, %p, 8192) returned %d, not -1 or 0\n", (void*)addr, n);
     6ca:	862a                	mv	a2,a0
     6cc:	85ce                	mv	a1,s3
     6ce:	00005517          	auipc	a0,0x5
     6d2:	c1a50513          	add	a0,a0,-998 # 52e8 <malloc+0x360>
     6d6:	7fe040ef          	jal	4ed4 <printf>
      exit(1);
     6da:	4505                	li	a0,1
     6dc:	3de040ef          	jal	4aba <exit>

00000000000006e0 <truncate1>:
{
     6e0:	711d                	add	sp,sp,-96
     6e2:	ec86                	sd	ra,88(sp)
     6e4:	e8a2                	sd	s0,80(sp)
     6e6:	e4a6                	sd	s1,72(sp)
     6e8:	e0ca                	sd	s2,64(sp)
     6ea:	fc4e                	sd	s3,56(sp)
     6ec:	f852                	sd	s4,48(sp)
     6ee:	f456                	sd	s5,40(sp)
     6f0:	1080                	add	s0,sp,96
     6f2:	8aaa                	mv	s5,a0
  unlink("truncfile");
     6f4:	00005517          	auipc	a0,0x5
     6f8:	a0c50513          	add	a0,a0,-1524 # 5100 <malloc+0x178>
     6fc:	40e040ef          	jal	4b0a <unlink>
  int fd1 = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
     700:	60100593          	li	a1,1537
     704:	00005517          	auipc	a0,0x5
     708:	9fc50513          	add	a0,a0,-1540 # 5100 <malloc+0x178>
     70c:	3ee040ef          	jal	4afa <open>
     710:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     712:	4611                	li	a2,4
     714:	00005597          	auipc	a1,0x5
     718:	9fc58593          	add	a1,a1,-1540 # 5110 <malloc+0x188>
     71c:	3be040ef          	jal	4ada <write>
  close(fd1);
     720:	8526                	mv	a0,s1
     722:	3c0040ef          	jal	4ae2 <close>
  int fd2 = open("truncfile", O_RDONLY);
     726:	4581                	li	a1,0
     728:	00005517          	auipc	a0,0x5
     72c:	9d850513          	add	a0,a0,-1576 # 5100 <malloc+0x178>
     730:	3ca040ef          	jal	4afa <open>
     734:	84aa                	mv	s1,a0
  int n = read(fd2, buf, sizeof(buf));
     736:	02000613          	li	a2,32
     73a:	fa040593          	add	a1,s0,-96
     73e:	394040ef          	jal	4ad2 <read>
  if(n != 4){
     742:	4791                	li	a5,4
     744:	0af51863          	bne	a0,a5,7f4 <truncate1+0x114>
  fd1 = open("truncfile", O_WRONLY|O_TRUNC);
     748:	40100593          	li	a1,1025
     74c:	00005517          	auipc	a0,0x5
     750:	9b450513          	add	a0,a0,-1612 # 5100 <malloc+0x178>
     754:	3a6040ef          	jal	4afa <open>
     758:	89aa                	mv	s3,a0
  int fd3 = open("truncfile", O_RDONLY);
     75a:	4581                	li	a1,0
     75c:	00005517          	auipc	a0,0x5
     760:	9a450513          	add	a0,a0,-1628 # 5100 <malloc+0x178>
     764:	396040ef          	jal	4afa <open>
     768:	892a                	mv	s2,a0
  n = read(fd3, buf, sizeof(buf));
     76a:	02000613          	li	a2,32
     76e:	fa040593          	add	a1,s0,-96
     772:	360040ef          	jal	4ad2 <read>
     776:	8a2a                	mv	s4,a0
  if(n != 0){
     778:	e949                	bnez	a0,80a <truncate1+0x12a>
  n = read(fd2, buf, sizeof(buf));
     77a:	02000613          	li	a2,32
     77e:	fa040593          	add	a1,s0,-96
     782:	8526                	mv	a0,s1
     784:	34e040ef          	jal	4ad2 <read>
     788:	8a2a                	mv	s4,a0
  if(n != 0){
     78a:	e155                	bnez	a0,82e <truncate1+0x14e>
  write(fd1, "abcdef", 6);
     78c:	4619                	li	a2,6
     78e:	00005597          	auipc	a1,0x5
     792:	bea58593          	add	a1,a1,-1046 # 5378 <malloc+0x3f0>
     796:	854e                	mv	a0,s3
     798:	342040ef          	jal	4ada <write>
  n = read(fd3, buf, sizeof(buf));
     79c:	02000613          	li	a2,32
     7a0:	fa040593          	add	a1,s0,-96
     7a4:	854a                	mv	a0,s2
     7a6:	32c040ef          	jal	4ad2 <read>
  if(n != 6){
     7aa:	4799                	li	a5,6
     7ac:	0af51363          	bne	a0,a5,852 <truncate1+0x172>
  n = read(fd2, buf, sizeof(buf));
     7b0:	02000613          	li	a2,32
     7b4:	fa040593          	add	a1,s0,-96
     7b8:	8526                	mv	a0,s1
     7ba:	318040ef          	jal	4ad2 <read>
  if(n != 2){
     7be:	4789                	li	a5,2
     7c0:	0af51463          	bne	a0,a5,868 <truncate1+0x188>
  unlink("truncfile");
     7c4:	00005517          	auipc	a0,0x5
     7c8:	93c50513          	add	a0,a0,-1732 # 5100 <malloc+0x178>
     7cc:	33e040ef          	jal	4b0a <unlink>
  close(fd1);
     7d0:	854e                	mv	a0,s3
     7d2:	310040ef          	jal	4ae2 <close>
  close(fd2);
     7d6:	8526                	mv	a0,s1
     7d8:	30a040ef          	jal	4ae2 <close>
  close(fd3);
     7dc:	854a                	mv	a0,s2
     7de:	304040ef          	jal	4ae2 <close>
}
     7e2:	60e6                	ld	ra,88(sp)
     7e4:	6446                	ld	s0,80(sp)
     7e6:	64a6                	ld	s1,72(sp)
     7e8:	6906                	ld	s2,64(sp)
     7ea:	79e2                	ld	s3,56(sp)
     7ec:	7a42                	ld	s4,48(sp)
     7ee:	7aa2                	ld	s5,40(sp)
     7f0:	6125                	add	sp,sp,96
     7f2:	8082                	ret
    printf("%s: read %d bytes, wanted 4\n", s, n);
     7f4:	862a                	mv	a2,a0
     7f6:	85d6                	mv	a1,s5
     7f8:	00005517          	auipc	a0,0x5
     7fc:	b2050513          	add	a0,a0,-1248 # 5318 <malloc+0x390>
     800:	6d4040ef          	jal	4ed4 <printf>
    exit(1);
     804:	4505                	li	a0,1
     806:	2b4040ef          	jal	4aba <exit>
    printf("aaa fd3=%d\n", fd3);
     80a:	85ca                	mv	a1,s2
     80c:	00005517          	auipc	a0,0x5
     810:	b2c50513          	add	a0,a0,-1236 # 5338 <malloc+0x3b0>
     814:	6c0040ef          	jal	4ed4 <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     818:	8652                	mv	a2,s4
     81a:	85d6                	mv	a1,s5
     81c:	00005517          	auipc	a0,0x5
     820:	b2c50513          	add	a0,a0,-1236 # 5348 <malloc+0x3c0>
     824:	6b0040ef          	jal	4ed4 <printf>
    exit(1);
     828:	4505                	li	a0,1
     82a:	290040ef          	jal	4aba <exit>
    printf("bbb fd2=%d\n", fd2);
     82e:	85a6                	mv	a1,s1
     830:	00005517          	auipc	a0,0x5
     834:	b3850513          	add	a0,a0,-1224 # 5368 <malloc+0x3e0>
     838:	69c040ef          	jal	4ed4 <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     83c:	8652                	mv	a2,s4
     83e:	85d6                	mv	a1,s5
     840:	00005517          	auipc	a0,0x5
     844:	b0850513          	add	a0,a0,-1272 # 5348 <malloc+0x3c0>
     848:	68c040ef          	jal	4ed4 <printf>
    exit(1);
     84c:	4505                	li	a0,1
     84e:	26c040ef          	jal	4aba <exit>
    printf("%s: read %d bytes, wanted 6\n", s, n);
     852:	862a                	mv	a2,a0
     854:	85d6                	mv	a1,s5
     856:	00005517          	auipc	a0,0x5
     85a:	b2a50513          	add	a0,a0,-1238 # 5380 <malloc+0x3f8>
     85e:	676040ef          	jal	4ed4 <printf>
    exit(1);
     862:	4505                	li	a0,1
     864:	256040ef          	jal	4aba <exit>
    printf("%s: read %d bytes, wanted 2\n", s, n);
     868:	862a                	mv	a2,a0
     86a:	85d6                	mv	a1,s5
     86c:	00005517          	auipc	a0,0x5
     870:	b3450513          	add	a0,a0,-1228 # 53a0 <malloc+0x418>
     874:	660040ef          	jal	4ed4 <printf>
    exit(1);
     878:	4505                	li	a0,1
     87a:	240040ef          	jal	4aba <exit>

000000000000087e <writetest>:
{
     87e:	7139                	add	sp,sp,-64
     880:	fc06                	sd	ra,56(sp)
     882:	f822                	sd	s0,48(sp)
     884:	f426                	sd	s1,40(sp)
     886:	f04a                	sd	s2,32(sp)
     888:	ec4e                	sd	s3,24(sp)
     88a:	e852                	sd	s4,16(sp)
     88c:	e456                	sd	s5,8(sp)
     88e:	e05a                	sd	s6,0(sp)
     890:	0080                	add	s0,sp,64
     892:	8b2a                	mv	s6,a0
  fd = open("small", O_CREATE|O_RDWR);
     894:	20200593          	li	a1,514
     898:	00005517          	auipc	a0,0x5
     89c:	b2850513          	add	a0,a0,-1240 # 53c0 <malloc+0x438>
     8a0:	25a040ef          	jal	4afa <open>
  if(fd < 0){
     8a4:	08054f63          	bltz	a0,942 <writetest+0xc4>
     8a8:	892a                	mv	s2,a0
     8aa:	4481                	li	s1,0
    if(write(fd, "aaaaaaaaaa", SZ) != SZ){
     8ac:	00005997          	auipc	s3,0x5
     8b0:	b3c98993          	add	s3,s3,-1220 # 53e8 <malloc+0x460>
    if(write(fd, "bbbbbbbbbb", SZ) != SZ){
     8b4:	00005a97          	auipc	s5,0x5
     8b8:	b6ca8a93          	add	s5,s5,-1172 # 5420 <malloc+0x498>
  for(i = 0; i < N; i++){
     8bc:	06400a13          	li	s4,100
    if(write(fd, "aaaaaaaaaa", SZ) != SZ){
     8c0:	4629                	li	a2,10
     8c2:	85ce                	mv	a1,s3
     8c4:	854a                	mv	a0,s2
     8c6:	214040ef          	jal	4ada <write>
     8ca:	47a9                	li	a5,10
     8cc:	08f51563          	bne	a0,a5,956 <writetest+0xd8>
    if(write(fd, "bbbbbbbbbb", SZ) != SZ){
     8d0:	4629                	li	a2,10
     8d2:	85d6                	mv	a1,s5
     8d4:	854a                	mv	a0,s2
     8d6:	204040ef          	jal	4ada <write>
     8da:	47a9                	li	a5,10
     8dc:	08f51863          	bne	a0,a5,96c <writetest+0xee>
  for(i = 0; i < N; i++){
     8e0:	2485                	addw	s1,s1,1
     8e2:	fd449fe3          	bne	s1,s4,8c0 <writetest+0x42>
  close(fd);
     8e6:	854a                	mv	a0,s2
     8e8:	1fa040ef          	jal	4ae2 <close>
  fd = open("small", O_RDONLY);
     8ec:	4581                	li	a1,0
     8ee:	00005517          	auipc	a0,0x5
     8f2:	ad250513          	add	a0,a0,-1326 # 53c0 <malloc+0x438>
     8f6:	204040ef          	jal	4afa <open>
     8fa:	84aa                	mv	s1,a0
  if(fd < 0){
     8fc:	08054363          	bltz	a0,982 <writetest+0x104>
  i = read(fd, buf, N*SZ*2);
     900:	7d000613          	li	a2,2000
     904:	0000b597          	auipc	a1,0xb
     908:	37458593          	add	a1,a1,884 # bc78 <buf>
     90c:	1c6040ef          	jal	4ad2 <read>
  if(i != N*SZ*2){
     910:	7d000793          	li	a5,2000
     914:	08f51163          	bne	a0,a5,996 <writetest+0x118>
  close(fd);
     918:	8526                	mv	a0,s1
     91a:	1c8040ef          	jal	4ae2 <close>
  if(unlink("small") < 0){
     91e:	00005517          	auipc	a0,0x5
     922:	aa250513          	add	a0,a0,-1374 # 53c0 <malloc+0x438>
     926:	1e4040ef          	jal	4b0a <unlink>
     92a:	08054063          	bltz	a0,9aa <writetest+0x12c>
}
     92e:	70e2                	ld	ra,56(sp)
     930:	7442                	ld	s0,48(sp)
     932:	74a2                	ld	s1,40(sp)
     934:	7902                	ld	s2,32(sp)
     936:	69e2                	ld	s3,24(sp)
     938:	6a42                	ld	s4,16(sp)
     93a:	6aa2                	ld	s5,8(sp)
     93c:	6b02                	ld	s6,0(sp)
     93e:	6121                	add	sp,sp,64
     940:	8082                	ret
    printf("%s: error: creat small failed!\n", s);
     942:	85da                	mv	a1,s6
     944:	00005517          	auipc	a0,0x5
     948:	a8450513          	add	a0,a0,-1404 # 53c8 <malloc+0x440>
     94c:	588040ef          	jal	4ed4 <printf>
    exit(1);
     950:	4505                	li	a0,1
     952:	168040ef          	jal	4aba <exit>
      printf("%s: error: write aa %d new file failed\n", s, i);
     956:	8626                	mv	a2,s1
     958:	85da                	mv	a1,s6
     95a:	00005517          	auipc	a0,0x5
     95e:	a9e50513          	add	a0,a0,-1378 # 53f8 <malloc+0x470>
     962:	572040ef          	jal	4ed4 <printf>
      exit(1);
     966:	4505                	li	a0,1
     968:	152040ef          	jal	4aba <exit>
      printf("%s: error: write bb %d new file failed\n", s, i);
     96c:	8626                	mv	a2,s1
     96e:	85da                	mv	a1,s6
     970:	00005517          	auipc	a0,0x5
     974:	ac050513          	add	a0,a0,-1344 # 5430 <malloc+0x4a8>
     978:	55c040ef          	jal	4ed4 <printf>
      exit(1);
     97c:	4505                	li	a0,1
     97e:	13c040ef          	jal	4aba <exit>
    printf("%s: error: open small failed!\n", s);
     982:	85da                	mv	a1,s6
     984:	00005517          	auipc	a0,0x5
     988:	ad450513          	add	a0,a0,-1324 # 5458 <malloc+0x4d0>
     98c:	548040ef          	jal	4ed4 <printf>
    exit(1);
     990:	4505                	li	a0,1
     992:	128040ef          	jal	4aba <exit>
    printf("%s: read failed\n", s);
     996:	85da                	mv	a1,s6
     998:	00005517          	auipc	a0,0x5
     99c:	ae050513          	add	a0,a0,-1312 # 5478 <malloc+0x4f0>
     9a0:	534040ef          	jal	4ed4 <printf>
    exit(1);
     9a4:	4505                	li	a0,1
     9a6:	114040ef          	jal	4aba <exit>
    printf("%s: unlink small failed\n", s);
     9aa:	85da                	mv	a1,s6
     9ac:	00005517          	auipc	a0,0x5
     9b0:	ae450513          	add	a0,a0,-1308 # 5490 <malloc+0x508>
     9b4:	520040ef          	jal	4ed4 <printf>
    exit(1);
     9b8:	4505                	li	a0,1
     9ba:	100040ef          	jal	4aba <exit>

00000000000009be <writebig>:
{
     9be:	7139                	add	sp,sp,-64
     9c0:	fc06                	sd	ra,56(sp)
     9c2:	f822                	sd	s0,48(sp)
     9c4:	f426                	sd	s1,40(sp)
     9c6:	f04a                	sd	s2,32(sp)
     9c8:	ec4e                	sd	s3,24(sp)
     9ca:	e852                	sd	s4,16(sp)
     9cc:	e456                	sd	s5,8(sp)
     9ce:	0080                	add	s0,sp,64
     9d0:	8aaa                	mv	s5,a0
  fd = open("big", O_CREATE|O_RDWR);
     9d2:	20200593          	li	a1,514
     9d6:	00005517          	auipc	a0,0x5
     9da:	ada50513          	add	a0,a0,-1318 # 54b0 <malloc+0x528>
     9de:	11c040ef          	jal	4afa <open>
     9e2:	89aa                	mv	s3,a0
  for(i = 0; i < MAXFILE; i++){
     9e4:	4481                	li	s1,0
    ((int*)buf)[0] = i;
     9e6:	0000b917          	auipc	s2,0xb
     9ea:	29290913          	add	s2,s2,658 # bc78 <buf>
  for(i = 0; i < MAXFILE; i++){
     9ee:	10c00a13          	li	s4,268
  if(fd < 0){
     9f2:	06054463          	bltz	a0,a5a <writebig+0x9c>
    ((int*)buf)[0] = i;
     9f6:	00992023          	sw	s1,0(s2)
    if(write(fd, buf, BSIZE) != BSIZE){
     9fa:	40000613          	li	a2,1024
     9fe:	85ca                	mv	a1,s2
     a00:	854e                	mv	a0,s3
     a02:	0d8040ef          	jal	4ada <write>
     a06:	40000793          	li	a5,1024
     a0a:	06f51263          	bne	a0,a5,a6e <writebig+0xb0>
  for(i = 0; i < MAXFILE; i++){
     a0e:	2485                	addw	s1,s1,1
     a10:	ff4493e3          	bne	s1,s4,9f6 <writebig+0x38>
  close(fd);
     a14:	854e                	mv	a0,s3
     a16:	0cc040ef          	jal	4ae2 <close>
  fd = open("big", O_RDONLY);
     a1a:	4581                	li	a1,0
     a1c:	00005517          	auipc	a0,0x5
     a20:	a9450513          	add	a0,a0,-1388 # 54b0 <malloc+0x528>
     a24:	0d6040ef          	jal	4afa <open>
     a28:	89aa                	mv	s3,a0
  n = 0;
     a2a:	4481                	li	s1,0
    i = read(fd, buf, BSIZE);
     a2c:	0000b917          	auipc	s2,0xb
     a30:	24c90913          	add	s2,s2,588 # bc78 <buf>
  if(fd < 0){
     a34:	04054863          	bltz	a0,a84 <writebig+0xc6>
    i = read(fd, buf, BSIZE);
     a38:	40000613          	li	a2,1024
     a3c:	85ca                	mv	a1,s2
     a3e:	854e                	mv	a0,s3
     a40:	092040ef          	jal	4ad2 <read>
    if(i == 0){
     a44:	c931                	beqz	a0,a98 <writebig+0xda>
    } else if(i != BSIZE){
     a46:	40000793          	li	a5,1024
     a4a:	08f51a63          	bne	a0,a5,ade <writebig+0x120>
    if(((int*)buf)[0] != n){
     a4e:	00092683          	lw	a3,0(s2)
     a52:	0a969163          	bne	a3,s1,af4 <writebig+0x136>
    n++;
     a56:	2485                	addw	s1,s1,1
    i = read(fd, buf, BSIZE);
     a58:	b7c5                	j	a38 <writebig+0x7a>
    printf("%s: error: creat big failed!\n", s);
     a5a:	85d6                	mv	a1,s5
     a5c:	00005517          	auipc	a0,0x5
     a60:	a5c50513          	add	a0,a0,-1444 # 54b8 <malloc+0x530>
     a64:	470040ef          	jal	4ed4 <printf>
    exit(1);
     a68:	4505                	li	a0,1
     a6a:	050040ef          	jal	4aba <exit>
      printf("%s: error: write big file failed i=%d\n", s, i);
     a6e:	8626                	mv	a2,s1
     a70:	85d6                	mv	a1,s5
     a72:	00005517          	auipc	a0,0x5
     a76:	a6650513          	add	a0,a0,-1434 # 54d8 <malloc+0x550>
     a7a:	45a040ef          	jal	4ed4 <printf>
      exit(1);
     a7e:	4505                	li	a0,1
     a80:	03a040ef          	jal	4aba <exit>
    printf("%s: error: open big failed!\n", s);
     a84:	85d6                	mv	a1,s5
     a86:	00005517          	auipc	a0,0x5
     a8a:	a7a50513          	add	a0,a0,-1414 # 5500 <malloc+0x578>
     a8e:	446040ef          	jal	4ed4 <printf>
    exit(1);
     a92:	4505                	li	a0,1
     a94:	026040ef          	jal	4aba <exit>
      if(n != MAXFILE){
     a98:	10c00793          	li	a5,268
     a9c:	02f49663          	bne	s1,a5,ac8 <writebig+0x10a>
  close(fd);
     aa0:	854e                	mv	a0,s3
     aa2:	040040ef          	jal	4ae2 <close>
  if(unlink("big") < 0){
     aa6:	00005517          	auipc	a0,0x5
     aaa:	a0a50513          	add	a0,a0,-1526 # 54b0 <malloc+0x528>
     aae:	05c040ef          	jal	4b0a <unlink>
     ab2:	04054c63          	bltz	a0,b0a <writebig+0x14c>
}
     ab6:	70e2                	ld	ra,56(sp)
     ab8:	7442                	ld	s0,48(sp)
     aba:	74a2                	ld	s1,40(sp)
     abc:	7902                	ld	s2,32(sp)
     abe:	69e2                	ld	s3,24(sp)
     ac0:	6a42                	ld	s4,16(sp)
     ac2:	6aa2                	ld	s5,8(sp)
     ac4:	6121                	add	sp,sp,64
     ac6:	8082                	ret
        printf("%s: read only %d blocks from big", s, n);
     ac8:	8626                	mv	a2,s1
     aca:	85d6                	mv	a1,s5
     acc:	00005517          	auipc	a0,0x5
     ad0:	a5450513          	add	a0,a0,-1452 # 5520 <malloc+0x598>
     ad4:	400040ef          	jal	4ed4 <printf>
        exit(1);
     ad8:	4505                	li	a0,1
     ada:	7e1030ef          	jal	4aba <exit>
      printf("%s: read failed %d\n", s, i);
     ade:	862a                	mv	a2,a0
     ae0:	85d6                	mv	a1,s5
     ae2:	00005517          	auipc	a0,0x5
     ae6:	a6650513          	add	a0,a0,-1434 # 5548 <malloc+0x5c0>
     aea:	3ea040ef          	jal	4ed4 <printf>
      exit(1);
     aee:	4505                	li	a0,1
     af0:	7cb030ef          	jal	4aba <exit>
      printf("%s: read content of block %d is %d\n", s,
     af4:	8626                	mv	a2,s1
     af6:	85d6                	mv	a1,s5
     af8:	00005517          	auipc	a0,0x5
     afc:	a6850513          	add	a0,a0,-1432 # 5560 <malloc+0x5d8>
     b00:	3d4040ef          	jal	4ed4 <printf>
      exit(1);
     b04:	4505                	li	a0,1
     b06:	7b5030ef          	jal	4aba <exit>
    printf("%s: unlink big failed\n", s);
     b0a:	85d6                	mv	a1,s5
     b0c:	00005517          	auipc	a0,0x5
     b10:	a7c50513          	add	a0,a0,-1412 # 5588 <malloc+0x600>
     b14:	3c0040ef          	jal	4ed4 <printf>
    exit(1);
     b18:	4505                	li	a0,1
     b1a:	7a1030ef          	jal	4aba <exit>

0000000000000b1e <unlinkread>:
{
     b1e:	7179                	add	sp,sp,-48
     b20:	f406                	sd	ra,40(sp)
     b22:	f022                	sd	s0,32(sp)
     b24:	ec26                	sd	s1,24(sp)
     b26:	e84a                	sd	s2,16(sp)
     b28:	e44e                	sd	s3,8(sp)
     b2a:	1800                	add	s0,sp,48
     b2c:	89aa                	mv	s3,a0
  fd = open("unlinkread", O_CREATE | O_RDWR);
     b2e:	20200593          	li	a1,514
     b32:	00005517          	auipc	a0,0x5
     b36:	a6e50513          	add	a0,a0,-1426 # 55a0 <malloc+0x618>
     b3a:	7c1030ef          	jal	4afa <open>
  if(fd < 0){
     b3e:	0a054f63          	bltz	a0,bfc <unlinkread+0xde>
     b42:	84aa                	mv	s1,a0
  write(fd, "hello", SZ);
     b44:	4615                	li	a2,5
     b46:	00005597          	auipc	a1,0x5
     b4a:	a8a58593          	add	a1,a1,-1398 # 55d0 <malloc+0x648>
     b4e:	78d030ef          	jal	4ada <write>
  close(fd);
     b52:	8526                	mv	a0,s1
     b54:	78f030ef          	jal	4ae2 <close>
  fd = open("unlinkread", O_RDWR);
     b58:	4589                	li	a1,2
     b5a:	00005517          	auipc	a0,0x5
     b5e:	a4650513          	add	a0,a0,-1466 # 55a0 <malloc+0x618>
     b62:	799030ef          	jal	4afa <open>
     b66:	84aa                	mv	s1,a0
  if(fd < 0){
     b68:	0a054463          	bltz	a0,c10 <unlinkread+0xf2>
  if(unlink("unlinkread") != 0){
     b6c:	00005517          	auipc	a0,0x5
     b70:	a3450513          	add	a0,a0,-1484 # 55a0 <malloc+0x618>
     b74:	797030ef          	jal	4b0a <unlink>
     b78:	e555                	bnez	a0,c24 <unlinkread+0x106>
  fd1 = open("unlinkread", O_CREATE | O_RDWR);
     b7a:	20200593          	li	a1,514
     b7e:	00005517          	auipc	a0,0x5
     b82:	a2250513          	add	a0,a0,-1502 # 55a0 <malloc+0x618>
     b86:	775030ef          	jal	4afa <open>
     b8a:	892a                	mv	s2,a0
  write(fd1, "yyy", 3);
     b8c:	460d                	li	a2,3
     b8e:	00005597          	auipc	a1,0x5
     b92:	a8a58593          	add	a1,a1,-1398 # 5618 <malloc+0x690>
     b96:	745030ef          	jal	4ada <write>
  close(fd1);
     b9a:	854a                	mv	a0,s2
     b9c:	747030ef          	jal	4ae2 <close>
  if(read(fd, buf, sizeof(buf)) != SZ){
     ba0:	660d                	lui	a2,0x3
     ba2:	0000b597          	auipc	a1,0xb
     ba6:	0d658593          	add	a1,a1,214 # bc78 <buf>
     baa:	8526                	mv	a0,s1
     bac:	727030ef          	jal	4ad2 <read>
     bb0:	4795                	li	a5,5
     bb2:	08f51363          	bne	a0,a5,c38 <unlinkread+0x11a>
  if(buf[0] != 'h'){
     bb6:	0000b717          	auipc	a4,0xb
     bba:	0c274703          	lbu	a4,194(a4) # bc78 <buf>
     bbe:	06800793          	li	a5,104
     bc2:	08f71563          	bne	a4,a5,c4c <unlinkread+0x12e>
  if(write(fd, buf, 10) != 10){
     bc6:	4629                	li	a2,10
     bc8:	0000b597          	auipc	a1,0xb
     bcc:	0b058593          	add	a1,a1,176 # bc78 <buf>
     bd0:	8526                	mv	a0,s1
     bd2:	709030ef          	jal	4ada <write>
     bd6:	47a9                	li	a5,10
     bd8:	08f51463          	bne	a0,a5,c60 <unlinkread+0x142>
  close(fd);
     bdc:	8526                	mv	a0,s1
     bde:	705030ef          	jal	4ae2 <close>
  unlink("unlinkread");
     be2:	00005517          	auipc	a0,0x5
     be6:	9be50513          	add	a0,a0,-1602 # 55a0 <malloc+0x618>
     bea:	721030ef          	jal	4b0a <unlink>
}
     bee:	70a2                	ld	ra,40(sp)
     bf0:	7402                	ld	s0,32(sp)
     bf2:	64e2                	ld	s1,24(sp)
     bf4:	6942                	ld	s2,16(sp)
     bf6:	69a2                	ld	s3,8(sp)
     bf8:	6145                	add	sp,sp,48
     bfa:	8082                	ret
    printf("%s: create unlinkread failed\n", s);
     bfc:	85ce                	mv	a1,s3
     bfe:	00005517          	auipc	a0,0x5
     c02:	9b250513          	add	a0,a0,-1614 # 55b0 <malloc+0x628>
     c06:	2ce040ef          	jal	4ed4 <printf>
    exit(1);
     c0a:	4505                	li	a0,1
     c0c:	6af030ef          	jal	4aba <exit>
    printf("%s: open unlinkread failed\n", s);
     c10:	85ce                	mv	a1,s3
     c12:	00005517          	auipc	a0,0x5
     c16:	9c650513          	add	a0,a0,-1594 # 55d8 <malloc+0x650>
     c1a:	2ba040ef          	jal	4ed4 <printf>
    exit(1);
     c1e:	4505                	li	a0,1
     c20:	69b030ef          	jal	4aba <exit>
    printf("%s: unlink unlinkread failed\n", s);
     c24:	85ce                	mv	a1,s3
     c26:	00005517          	auipc	a0,0x5
     c2a:	9d250513          	add	a0,a0,-1582 # 55f8 <malloc+0x670>
     c2e:	2a6040ef          	jal	4ed4 <printf>
    exit(1);
     c32:	4505                	li	a0,1
     c34:	687030ef          	jal	4aba <exit>
    printf("%s: unlinkread read failed", s);
     c38:	85ce                	mv	a1,s3
     c3a:	00005517          	auipc	a0,0x5
     c3e:	9e650513          	add	a0,a0,-1562 # 5620 <malloc+0x698>
     c42:	292040ef          	jal	4ed4 <printf>
    exit(1);
     c46:	4505                	li	a0,1
     c48:	673030ef          	jal	4aba <exit>
    printf("%s: unlinkread wrong data\n", s);
     c4c:	85ce                	mv	a1,s3
     c4e:	00005517          	auipc	a0,0x5
     c52:	9f250513          	add	a0,a0,-1550 # 5640 <malloc+0x6b8>
     c56:	27e040ef          	jal	4ed4 <printf>
    exit(1);
     c5a:	4505                	li	a0,1
     c5c:	65f030ef          	jal	4aba <exit>
    printf("%s: unlinkread write failed\n", s);
     c60:	85ce                	mv	a1,s3
     c62:	00005517          	auipc	a0,0x5
     c66:	9fe50513          	add	a0,a0,-1538 # 5660 <malloc+0x6d8>
     c6a:	26a040ef          	jal	4ed4 <printf>
    exit(1);
     c6e:	4505                	li	a0,1
     c70:	64b030ef          	jal	4aba <exit>

0000000000000c74 <linktest>:
{
     c74:	1101                	add	sp,sp,-32
     c76:	ec06                	sd	ra,24(sp)
     c78:	e822                	sd	s0,16(sp)
     c7a:	e426                	sd	s1,8(sp)
     c7c:	e04a                	sd	s2,0(sp)
     c7e:	1000                	add	s0,sp,32
     c80:	892a                	mv	s2,a0
  unlink("lf1");
     c82:	00005517          	auipc	a0,0x5
     c86:	9fe50513          	add	a0,a0,-1538 # 5680 <malloc+0x6f8>
     c8a:	681030ef          	jal	4b0a <unlink>
  unlink("lf2");
     c8e:	00005517          	auipc	a0,0x5
     c92:	9fa50513          	add	a0,a0,-1542 # 5688 <malloc+0x700>
     c96:	675030ef          	jal	4b0a <unlink>
  fd = open("lf1", O_CREATE|O_RDWR);
     c9a:	20200593          	li	a1,514
     c9e:	00005517          	auipc	a0,0x5
     ca2:	9e250513          	add	a0,a0,-1566 # 5680 <malloc+0x6f8>
     ca6:	655030ef          	jal	4afa <open>
  if(fd < 0){
     caa:	0c054f63          	bltz	a0,d88 <linktest+0x114>
     cae:	84aa                	mv	s1,a0
  if(write(fd, "hello", SZ) != SZ){
     cb0:	4615                	li	a2,5
     cb2:	00005597          	auipc	a1,0x5
     cb6:	91e58593          	add	a1,a1,-1762 # 55d0 <malloc+0x648>
     cba:	621030ef          	jal	4ada <write>
     cbe:	4795                	li	a5,5
     cc0:	0cf51e63          	bne	a0,a5,d9c <linktest+0x128>
  close(fd);
     cc4:	8526                	mv	a0,s1
     cc6:	61d030ef          	jal	4ae2 <close>
  if(link("lf1", "lf2") < 0){
     cca:	00005597          	auipc	a1,0x5
     cce:	9be58593          	add	a1,a1,-1602 # 5688 <malloc+0x700>
     cd2:	00005517          	auipc	a0,0x5
     cd6:	9ae50513          	add	a0,a0,-1618 # 5680 <malloc+0x6f8>
     cda:	641030ef          	jal	4b1a <link>
     cde:	0c054963          	bltz	a0,db0 <linktest+0x13c>
  unlink("lf1");
     ce2:	00005517          	auipc	a0,0x5
     ce6:	99e50513          	add	a0,a0,-1634 # 5680 <malloc+0x6f8>
     cea:	621030ef          	jal	4b0a <unlink>
  if(open("lf1", 0) >= 0){
     cee:	4581                	li	a1,0
     cf0:	00005517          	auipc	a0,0x5
     cf4:	99050513          	add	a0,a0,-1648 # 5680 <malloc+0x6f8>
     cf8:	603030ef          	jal	4afa <open>
     cfc:	0c055463          	bgez	a0,dc4 <linktest+0x150>
  fd = open("lf2", 0);
     d00:	4581                	li	a1,0
     d02:	00005517          	auipc	a0,0x5
     d06:	98650513          	add	a0,a0,-1658 # 5688 <malloc+0x700>
     d0a:	5f1030ef          	jal	4afa <open>
     d0e:	84aa                	mv	s1,a0
  if(fd < 0){
     d10:	0c054463          	bltz	a0,dd8 <linktest+0x164>
  if(read(fd, buf, sizeof(buf)) != SZ){
     d14:	660d                	lui	a2,0x3
     d16:	0000b597          	auipc	a1,0xb
     d1a:	f6258593          	add	a1,a1,-158 # bc78 <buf>
     d1e:	5b5030ef          	jal	4ad2 <read>
     d22:	4795                	li	a5,5
     d24:	0cf51463          	bne	a0,a5,dec <linktest+0x178>
  close(fd);
     d28:	8526                	mv	a0,s1
     d2a:	5b9030ef          	jal	4ae2 <close>
  if(link("lf2", "lf2") >= 0){
     d2e:	00005597          	auipc	a1,0x5
     d32:	95a58593          	add	a1,a1,-1702 # 5688 <malloc+0x700>
     d36:	852e                	mv	a0,a1
     d38:	5e3030ef          	jal	4b1a <link>
     d3c:	0c055263          	bgez	a0,e00 <linktest+0x18c>
  unlink("lf2");
     d40:	00005517          	auipc	a0,0x5
     d44:	94850513          	add	a0,a0,-1720 # 5688 <malloc+0x700>
     d48:	5c3030ef          	jal	4b0a <unlink>
  if(link("lf2", "lf1") >= 0){
     d4c:	00005597          	auipc	a1,0x5
     d50:	93458593          	add	a1,a1,-1740 # 5680 <malloc+0x6f8>
     d54:	00005517          	auipc	a0,0x5
     d58:	93450513          	add	a0,a0,-1740 # 5688 <malloc+0x700>
     d5c:	5bf030ef          	jal	4b1a <link>
     d60:	0a055a63          	bgez	a0,e14 <linktest+0x1a0>
  if(link(".", "lf1") >= 0){
     d64:	00005597          	auipc	a1,0x5
     d68:	91c58593          	add	a1,a1,-1764 # 5680 <malloc+0x6f8>
     d6c:	00005517          	auipc	a0,0x5
     d70:	a2450513          	add	a0,a0,-1500 # 5790 <malloc+0x808>
     d74:	5a7030ef          	jal	4b1a <link>
     d78:	0a055863          	bgez	a0,e28 <linktest+0x1b4>
}
     d7c:	60e2                	ld	ra,24(sp)
     d7e:	6442                	ld	s0,16(sp)
     d80:	64a2                	ld	s1,8(sp)
     d82:	6902                	ld	s2,0(sp)
     d84:	6105                	add	sp,sp,32
     d86:	8082                	ret
    printf("%s: create lf1 failed\n", s);
     d88:	85ca                	mv	a1,s2
     d8a:	00005517          	auipc	a0,0x5
     d8e:	90650513          	add	a0,a0,-1786 # 5690 <malloc+0x708>
     d92:	142040ef          	jal	4ed4 <printf>
    exit(1);
     d96:	4505                	li	a0,1
     d98:	523030ef          	jal	4aba <exit>
    printf("%s: write lf1 failed\n", s);
     d9c:	85ca                	mv	a1,s2
     d9e:	00005517          	auipc	a0,0x5
     da2:	90a50513          	add	a0,a0,-1782 # 56a8 <malloc+0x720>
     da6:	12e040ef          	jal	4ed4 <printf>
    exit(1);
     daa:	4505                	li	a0,1
     dac:	50f030ef          	jal	4aba <exit>
    printf("%s: link lf1 lf2 failed\n", s);
     db0:	85ca                	mv	a1,s2
     db2:	00005517          	auipc	a0,0x5
     db6:	90e50513          	add	a0,a0,-1778 # 56c0 <malloc+0x738>
     dba:	11a040ef          	jal	4ed4 <printf>
    exit(1);
     dbe:	4505                	li	a0,1
     dc0:	4fb030ef          	jal	4aba <exit>
    printf("%s: unlinked lf1 but it is still there!\n", s);
     dc4:	85ca                	mv	a1,s2
     dc6:	00005517          	auipc	a0,0x5
     dca:	91a50513          	add	a0,a0,-1766 # 56e0 <malloc+0x758>
     dce:	106040ef          	jal	4ed4 <printf>
    exit(1);
     dd2:	4505                	li	a0,1
     dd4:	4e7030ef          	jal	4aba <exit>
    printf("%s: open lf2 failed\n", s);
     dd8:	85ca                	mv	a1,s2
     dda:	00005517          	auipc	a0,0x5
     dde:	93650513          	add	a0,a0,-1738 # 5710 <malloc+0x788>
     de2:	0f2040ef          	jal	4ed4 <printf>
    exit(1);
     de6:	4505                	li	a0,1
     de8:	4d3030ef          	jal	4aba <exit>
    printf("%s: read lf2 failed\n", s);
     dec:	85ca                	mv	a1,s2
     dee:	00005517          	auipc	a0,0x5
     df2:	93a50513          	add	a0,a0,-1734 # 5728 <malloc+0x7a0>
     df6:	0de040ef          	jal	4ed4 <printf>
    exit(1);
     dfa:	4505                	li	a0,1
     dfc:	4bf030ef          	jal	4aba <exit>
    printf("%s: link lf2 lf2 succeeded! oops\n", s);
     e00:	85ca                	mv	a1,s2
     e02:	00005517          	auipc	a0,0x5
     e06:	93e50513          	add	a0,a0,-1730 # 5740 <malloc+0x7b8>
     e0a:	0ca040ef          	jal	4ed4 <printf>
    exit(1);
     e0e:	4505                	li	a0,1
     e10:	4ab030ef          	jal	4aba <exit>
    printf("%s: link non-existent succeeded! oops\n", s);
     e14:	85ca                	mv	a1,s2
     e16:	00005517          	auipc	a0,0x5
     e1a:	95250513          	add	a0,a0,-1710 # 5768 <malloc+0x7e0>
     e1e:	0b6040ef          	jal	4ed4 <printf>
    exit(1);
     e22:	4505                	li	a0,1
     e24:	497030ef          	jal	4aba <exit>
    printf("%s: link . lf1 succeeded! oops\n", s);
     e28:	85ca                	mv	a1,s2
     e2a:	00005517          	auipc	a0,0x5
     e2e:	96e50513          	add	a0,a0,-1682 # 5798 <malloc+0x810>
     e32:	0a2040ef          	jal	4ed4 <printf>
    exit(1);
     e36:	4505                	li	a0,1
     e38:	483030ef          	jal	4aba <exit>

0000000000000e3c <validatetest>:
{
     e3c:	7139                	add	sp,sp,-64
     e3e:	fc06                	sd	ra,56(sp)
     e40:	f822                	sd	s0,48(sp)
     e42:	f426                	sd	s1,40(sp)
     e44:	f04a                	sd	s2,32(sp)
     e46:	ec4e                	sd	s3,24(sp)
     e48:	e852                	sd	s4,16(sp)
     e4a:	e456                	sd	s5,8(sp)
     e4c:	e05a                	sd	s6,0(sp)
     e4e:	0080                	add	s0,sp,64
     e50:	8b2a                	mv	s6,a0
  for(p = 0; p <= (uint)hi; p += PGSIZE){
     e52:	4481                	li	s1,0
    if(link("nosuchfile", (char*)p) != -1){
     e54:	00005997          	auipc	s3,0x5
     e58:	96498993          	add	s3,s3,-1692 # 57b8 <malloc+0x830>
     e5c:	597d                	li	s2,-1
  for(p = 0; p <= (uint)hi; p += PGSIZE){
     e5e:	6a85                	lui	s5,0x1
     e60:	00114a37          	lui	s4,0x114
    if(link("nosuchfile", (char*)p) != -1){
     e64:	85a6                	mv	a1,s1
     e66:	854e                	mv	a0,s3
     e68:	4b3030ef          	jal	4b1a <link>
     e6c:	01251f63          	bne	a0,s2,e8a <validatetest+0x4e>
  for(p = 0; p <= (uint)hi; p += PGSIZE){
     e70:	94d6                	add	s1,s1,s5
     e72:	ff4499e3          	bne	s1,s4,e64 <validatetest+0x28>
}
     e76:	70e2                	ld	ra,56(sp)
     e78:	7442                	ld	s0,48(sp)
     e7a:	74a2                	ld	s1,40(sp)
     e7c:	7902                	ld	s2,32(sp)
     e7e:	69e2                	ld	s3,24(sp)
     e80:	6a42                	ld	s4,16(sp)
     e82:	6aa2                	ld	s5,8(sp)
     e84:	6b02                	ld	s6,0(sp)
     e86:	6121                	add	sp,sp,64
     e88:	8082                	ret
      printf("%s: link should not succeed\n", s);
     e8a:	85da                	mv	a1,s6
     e8c:	00005517          	auipc	a0,0x5
     e90:	93c50513          	add	a0,a0,-1732 # 57c8 <malloc+0x840>
     e94:	040040ef          	jal	4ed4 <printf>
      exit(1);
     e98:	4505                	li	a0,1
     e9a:	421030ef          	jal	4aba <exit>

0000000000000e9e <bigdir>:
{
     e9e:	715d                	add	sp,sp,-80
     ea0:	e486                	sd	ra,72(sp)
     ea2:	e0a2                	sd	s0,64(sp)
     ea4:	fc26                	sd	s1,56(sp)
     ea6:	f84a                	sd	s2,48(sp)
     ea8:	f44e                	sd	s3,40(sp)
     eaa:	f052                	sd	s4,32(sp)
     eac:	ec56                	sd	s5,24(sp)
     eae:	e85a                	sd	s6,16(sp)
     eb0:	0880                	add	s0,sp,80
     eb2:	89aa                	mv	s3,a0
  unlink("bd");
     eb4:	00005517          	auipc	a0,0x5
     eb8:	93450513          	add	a0,a0,-1740 # 57e8 <malloc+0x860>
     ebc:	44f030ef          	jal	4b0a <unlink>
  fd = open("bd", O_CREATE);
     ec0:	20000593          	li	a1,512
     ec4:	00005517          	auipc	a0,0x5
     ec8:	92450513          	add	a0,a0,-1756 # 57e8 <malloc+0x860>
     ecc:	42f030ef          	jal	4afa <open>
  if(fd < 0){
     ed0:	0c054163          	bltz	a0,f92 <bigdir+0xf4>
  close(fd);
     ed4:	40f030ef          	jal	4ae2 <close>
  for(i = 0; i < N; i++){
     ed8:	4901                	li	s2,0
    name[0] = 'x';
     eda:	07800a93          	li	s5,120
    if(link("bd", name) != 0){
     ede:	00005a17          	auipc	s4,0x5
     ee2:	90aa0a13          	add	s4,s4,-1782 # 57e8 <malloc+0x860>
  for(i = 0; i < N; i++){
     ee6:	1f400b13          	li	s6,500
    name[0] = 'x';
     eea:	fb540823          	sb	s5,-80(s0)
    name[1] = '0' + (i / 64);
     eee:	41f9571b          	sraw	a4,s2,0x1f
     ef2:	01a7571b          	srlw	a4,a4,0x1a
     ef6:	012707bb          	addw	a5,a4,s2
     efa:	4067d69b          	sraw	a3,a5,0x6
     efe:	0306869b          	addw	a3,a3,48
     f02:	fad408a3          	sb	a3,-79(s0)
    name[2] = '0' + (i % 64);
     f06:	03f7f793          	and	a5,a5,63
     f0a:	9f99                	subw	a5,a5,a4
     f0c:	0307879b          	addw	a5,a5,48
     f10:	faf40923          	sb	a5,-78(s0)
    name[3] = '\0';
     f14:	fa0409a3          	sb	zero,-77(s0)
    if(link("bd", name) != 0){
     f18:	fb040593          	add	a1,s0,-80
     f1c:	8552                	mv	a0,s4
     f1e:	3fd030ef          	jal	4b1a <link>
     f22:	84aa                	mv	s1,a0
     f24:	e149                	bnez	a0,fa6 <bigdir+0x108>
  for(i = 0; i < N; i++){
     f26:	2905                	addw	s2,s2,1
     f28:	fd6911e3          	bne	s2,s6,eea <bigdir+0x4c>
  unlink("bd");
     f2c:	00005517          	auipc	a0,0x5
     f30:	8bc50513          	add	a0,a0,-1860 # 57e8 <malloc+0x860>
     f34:	3d7030ef          	jal	4b0a <unlink>
    name[0] = 'x';
     f38:	07800913          	li	s2,120
  for(i = 0; i < N; i++){
     f3c:	1f400a13          	li	s4,500
    name[0] = 'x';
     f40:	fb240823          	sb	s2,-80(s0)
    name[1] = '0' + (i / 64);
     f44:	41f4d71b          	sraw	a4,s1,0x1f
     f48:	01a7571b          	srlw	a4,a4,0x1a
     f4c:	009707bb          	addw	a5,a4,s1
     f50:	4067d69b          	sraw	a3,a5,0x6
     f54:	0306869b          	addw	a3,a3,48
     f58:	fad408a3          	sb	a3,-79(s0)
    name[2] = '0' + (i % 64);
     f5c:	03f7f793          	and	a5,a5,63
     f60:	9f99                	subw	a5,a5,a4
     f62:	0307879b          	addw	a5,a5,48
     f66:	faf40923          	sb	a5,-78(s0)
    name[3] = '\0';
     f6a:	fa0409a3          	sb	zero,-77(s0)
    if(unlink(name) != 0){
     f6e:	fb040513          	add	a0,s0,-80
     f72:	399030ef          	jal	4b0a <unlink>
     f76:	e529                	bnez	a0,fc0 <bigdir+0x122>
  for(i = 0; i < N; i++){
     f78:	2485                	addw	s1,s1,1
     f7a:	fd4493e3          	bne	s1,s4,f40 <bigdir+0xa2>
}
     f7e:	60a6                	ld	ra,72(sp)
     f80:	6406                	ld	s0,64(sp)
     f82:	74e2                	ld	s1,56(sp)
     f84:	7942                	ld	s2,48(sp)
     f86:	79a2                	ld	s3,40(sp)
     f88:	7a02                	ld	s4,32(sp)
     f8a:	6ae2                	ld	s5,24(sp)
     f8c:	6b42                	ld	s6,16(sp)
     f8e:	6161                	add	sp,sp,80
     f90:	8082                	ret
    printf("%s: bigdir create failed\n", s);
     f92:	85ce                	mv	a1,s3
     f94:	00005517          	auipc	a0,0x5
     f98:	85c50513          	add	a0,a0,-1956 # 57f0 <malloc+0x868>
     f9c:	739030ef          	jal	4ed4 <printf>
    exit(1);
     fa0:	4505                	li	a0,1
     fa2:	319030ef          	jal	4aba <exit>
      printf("%s: bigdir i=%d link(bd, %s) failed\n", s, i, name);
     fa6:	fb040693          	add	a3,s0,-80
     faa:	864a                	mv	a2,s2
     fac:	85ce                	mv	a1,s3
     fae:	00005517          	auipc	a0,0x5
     fb2:	86250513          	add	a0,a0,-1950 # 5810 <malloc+0x888>
     fb6:	71f030ef          	jal	4ed4 <printf>
      exit(1);
     fba:	4505                	li	a0,1
     fbc:	2ff030ef          	jal	4aba <exit>
      printf("%s: bigdir unlink failed", s);
     fc0:	85ce                	mv	a1,s3
     fc2:	00005517          	auipc	a0,0x5
     fc6:	87650513          	add	a0,a0,-1930 # 5838 <malloc+0x8b0>
     fca:	70b030ef          	jal	4ed4 <printf>
      exit(1);
     fce:	4505                	li	a0,1
     fd0:	2eb030ef          	jal	4aba <exit>

0000000000000fd4 <pgbug>:
{
     fd4:	7179                	add	sp,sp,-48
     fd6:	f406                	sd	ra,40(sp)
     fd8:	f022                	sd	s0,32(sp)
     fda:	ec26                	sd	s1,24(sp)
     fdc:	1800                	add	s0,sp,48
  argv[0] = 0;
     fde:	fc043c23          	sd	zero,-40(s0)
  exec(big, argv);
     fe2:	00007497          	auipc	s1,0x7
     fe6:	01e48493          	add	s1,s1,30 # 8000 <big>
     fea:	fd840593          	add	a1,s0,-40
     fee:	6088                	ld	a0,0(s1)
     ff0:	303030ef          	jal	4af2 <exec>
  pipe(big);
     ff4:	6088                	ld	a0,0(s1)
     ff6:	2d5030ef          	jal	4aca <pipe>
  exit(0);
     ffa:	4501                	li	a0,0
     ffc:	2bf030ef          	jal	4aba <exit>

0000000000001000 <badarg>:
{
    1000:	7139                	add	sp,sp,-64
    1002:	fc06                	sd	ra,56(sp)
    1004:	f822                	sd	s0,48(sp)
    1006:	f426                	sd	s1,40(sp)
    1008:	f04a                	sd	s2,32(sp)
    100a:	ec4e                	sd	s3,24(sp)
    100c:	0080                	add	s0,sp,64
    100e:	64b1                	lui	s1,0xc
    1010:	35048493          	add	s1,s1,848 # c350 <buf+0x6d8>
    argv[0] = (char*)0xffffffff;
    1014:	597d                	li	s2,-1
    1016:	02095913          	srl	s2,s2,0x20
    exec("echo", argv);
    101a:	00004997          	auipc	s3,0x4
    101e:	08e98993          	add	s3,s3,142 # 50a8 <malloc+0x120>
    argv[0] = (char*)0xffffffff;
    1022:	fd243023          	sd	s2,-64(s0)
    argv[1] = 0;
    1026:	fc043423          	sd	zero,-56(s0)
    exec("echo", argv);
    102a:	fc040593          	add	a1,s0,-64
    102e:	854e                	mv	a0,s3
    1030:	2c3030ef          	jal	4af2 <exec>
  for(int i = 0; i < 50000; i++){
    1034:	34fd                	addw	s1,s1,-1
    1036:	f4f5                	bnez	s1,1022 <badarg+0x22>
  exit(0);
    1038:	4501                	li	a0,0
    103a:	281030ef          	jal	4aba <exit>

000000000000103e <copyinstr2>:
{
    103e:	7155                	add	sp,sp,-208
    1040:	e586                	sd	ra,200(sp)
    1042:	e1a2                	sd	s0,192(sp)
    1044:	0980                	add	s0,sp,208
  for(int i = 0; i < MAXPATH; i++)
    1046:	f6840793          	add	a5,s0,-152
    104a:	fe840693          	add	a3,s0,-24
    b[i] = 'x';
    104e:	07800713          	li	a4,120
    1052:	00e78023          	sb	a4,0(a5)
  for(int i = 0; i < MAXPATH; i++)
    1056:	0785                	add	a5,a5,1
    1058:	fed79de3          	bne	a5,a3,1052 <copyinstr2+0x14>
  b[MAXPATH] = '\0';
    105c:	fe040423          	sb	zero,-24(s0)
  int ret = unlink(b);
    1060:	f6840513          	add	a0,s0,-152
    1064:	2a7030ef          	jal	4b0a <unlink>
  if(ret != -1){
    1068:	57fd                	li	a5,-1
    106a:	0cf51263          	bne	a0,a5,112e <copyinstr2+0xf0>
  int fd = open(b, O_CREATE | O_WRONLY);
    106e:	20100593          	li	a1,513
    1072:	f6840513          	add	a0,s0,-152
    1076:	285030ef          	jal	4afa <open>
  if(fd != -1){
    107a:	57fd                	li	a5,-1
    107c:	0cf51563          	bne	a0,a5,1146 <copyinstr2+0x108>
  ret = link(b, b);
    1080:	f6840593          	add	a1,s0,-152
    1084:	852e                	mv	a0,a1
    1086:	295030ef          	jal	4b1a <link>
  if(ret != -1){
    108a:	57fd                	li	a5,-1
    108c:	0cf51963          	bne	a0,a5,115e <copyinstr2+0x120>
  char *args[] = { "xx", 0 };
    1090:	00006797          	auipc	a5,0x6
    1094:	8f878793          	add	a5,a5,-1800 # 6988 <malloc+0x1a00>
    1098:	f4f43c23          	sd	a5,-168(s0)
    109c:	f6043023          	sd	zero,-160(s0)
  ret = exec(b, args);
    10a0:	f5840593          	add	a1,s0,-168
    10a4:	f6840513          	add	a0,s0,-152
    10a8:	24b030ef          	jal	4af2 <exec>
  if(ret != -1){
    10ac:	57fd                	li	a5,-1
    10ae:	0cf51563          	bne	a0,a5,1178 <copyinstr2+0x13a>
  int pid = fork();
    10b2:	201030ef          	jal	4ab2 <fork>
  if(pid < 0){
    10b6:	0c054d63          	bltz	a0,1190 <copyinstr2+0x152>
  if(pid == 0){
    10ba:	0e051863          	bnez	a0,11aa <copyinstr2+0x16c>
    10be:	00007797          	auipc	a5,0x7
    10c2:	4a278793          	add	a5,a5,1186 # 8560 <big.0>
    10c6:	00008697          	auipc	a3,0x8
    10ca:	49a68693          	add	a3,a3,1178 # 9560 <big.0+0x1000>
      big[i] = 'x';
    10ce:	07800713          	li	a4,120
    10d2:	00e78023          	sb	a4,0(a5)
    for(int i = 0; i < PGSIZE; i++)
    10d6:	0785                	add	a5,a5,1
    10d8:	fed79de3          	bne	a5,a3,10d2 <copyinstr2+0x94>
    big[PGSIZE] = '\0';
    10dc:	00008797          	auipc	a5,0x8
    10e0:	48078223          	sb	zero,1156(a5) # 9560 <big.0+0x1000>
    char *args2[] = { big, big, big, 0 };
    10e4:	00006797          	auipc	a5,0x6
    10e8:	31c78793          	add	a5,a5,796 # 7400 <malloc+0x2478>
    10ec:	6fb0                	ld	a2,88(a5)
    10ee:	73b4                	ld	a3,96(a5)
    10f0:	77b8                	ld	a4,104(a5)
    10f2:	7bbc                	ld	a5,112(a5)
    10f4:	f2c43823          	sd	a2,-208(s0)
    10f8:	f2d43c23          	sd	a3,-200(s0)
    10fc:	f4e43023          	sd	a4,-192(s0)
    1100:	f4f43423          	sd	a5,-184(s0)
    ret = exec("echo", args2);
    1104:	f3040593          	add	a1,s0,-208
    1108:	00004517          	auipc	a0,0x4
    110c:	fa050513          	add	a0,a0,-96 # 50a8 <malloc+0x120>
    1110:	1e3030ef          	jal	4af2 <exec>
    if(ret != -1){
    1114:	57fd                	li	a5,-1
    1116:	08f50663          	beq	a0,a5,11a2 <copyinstr2+0x164>
      printf("exec(echo, BIG) returned %d, not -1\n", fd);
    111a:	55fd                	li	a1,-1
    111c:	00004517          	auipc	a0,0x4
    1120:	7c450513          	add	a0,a0,1988 # 58e0 <malloc+0x958>
    1124:	5b1030ef          	jal	4ed4 <printf>
      exit(1);
    1128:	4505                	li	a0,1
    112a:	191030ef          	jal	4aba <exit>
    printf("unlink(%s) returned %d, not -1\n", b, ret);
    112e:	862a                	mv	a2,a0
    1130:	f6840593          	add	a1,s0,-152
    1134:	00004517          	auipc	a0,0x4
    1138:	72450513          	add	a0,a0,1828 # 5858 <malloc+0x8d0>
    113c:	599030ef          	jal	4ed4 <printf>
    exit(1);
    1140:	4505                	li	a0,1
    1142:	179030ef          	jal	4aba <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    1146:	862a                	mv	a2,a0
    1148:	f6840593          	add	a1,s0,-152
    114c:	00004517          	auipc	a0,0x4
    1150:	72c50513          	add	a0,a0,1836 # 5878 <malloc+0x8f0>
    1154:	581030ef          	jal	4ed4 <printf>
    exit(1);
    1158:	4505                	li	a0,1
    115a:	161030ef          	jal	4aba <exit>
    printf("link(%s, %s) returned %d, not -1\n", b, b, ret);
    115e:	86aa                	mv	a3,a0
    1160:	f6840613          	add	a2,s0,-152
    1164:	85b2                	mv	a1,a2
    1166:	00004517          	auipc	a0,0x4
    116a:	73250513          	add	a0,a0,1842 # 5898 <malloc+0x910>
    116e:	567030ef          	jal	4ed4 <printf>
    exit(1);
    1172:	4505                	li	a0,1
    1174:	147030ef          	jal	4aba <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    1178:	567d                	li	a2,-1
    117a:	f6840593          	add	a1,s0,-152
    117e:	00004517          	auipc	a0,0x4
    1182:	74250513          	add	a0,a0,1858 # 58c0 <malloc+0x938>
    1186:	54f030ef          	jal	4ed4 <printf>
    exit(1);
    118a:	4505                	li	a0,1
    118c:	12f030ef          	jal	4aba <exit>
    printf("fork failed\n");
    1190:	00006517          	auipc	a0,0x6
    1194:	d1850513          	add	a0,a0,-744 # 6ea8 <malloc+0x1f20>
    1198:	53d030ef          	jal	4ed4 <printf>
    exit(1);
    119c:	4505                	li	a0,1
    119e:	11d030ef          	jal	4aba <exit>
    exit(747); // OK
    11a2:	2eb00513          	li	a0,747
    11a6:	115030ef          	jal	4aba <exit>
  int st = 0;
    11aa:	f4042a23          	sw	zero,-172(s0)
  wait(&st);
    11ae:	f5440513          	add	a0,s0,-172
    11b2:	111030ef          	jal	4ac2 <wait>
  if(st != 747){
    11b6:	f5442703          	lw	a4,-172(s0)
    11ba:	2eb00793          	li	a5,747
    11be:	00f71663          	bne	a4,a5,11ca <copyinstr2+0x18c>
}
    11c2:	60ae                	ld	ra,200(sp)
    11c4:	640e                	ld	s0,192(sp)
    11c6:	6169                	add	sp,sp,208
    11c8:	8082                	ret
    printf("exec(echo, BIG) succeeded, should have failed\n");
    11ca:	00004517          	auipc	a0,0x4
    11ce:	73e50513          	add	a0,a0,1854 # 5908 <malloc+0x980>
    11d2:	503030ef          	jal	4ed4 <printf>
    exit(1);
    11d6:	4505                	li	a0,1
    11d8:	0e3030ef          	jal	4aba <exit>

00000000000011dc <truncate3>:
{
    11dc:	7159                	add	sp,sp,-112
    11de:	f486                	sd	ra,104(sp)
    11e0:	f0a2                	sd	s0,96(sp)
    11e2:	eca6                	sd	s1,88(sp)
    11e4:	e8ca                	sd	s2,80(sp)
    11e6:	e4ce                	sd	s3,72(sp)
    11e8:	e0d2                	sd	s4,64(sp)
    11ea:	fc56                	sd	s5,56(sp)
    11ec:	1880                	add	s0,sp,112
    11ee:	892a                	mv	s2,a0
  close(open("truncfile", O_CREATE|O_TRUNC|O_WRONLY));
    11f0:	60100593          	li	a1,1537
    11f4:	00004517          	auipc	a0,0x4
    11f8:	f0c50513          	add	a0,a0,-244 # 5100 <malloc+0x178>
    11fc:	0ff030ef          	jal	4afa <open>
    1200:	0e3030ef          	jal	4ae2 <close>
  pid = fork();
    1204:	0af030ef          	jal	4ab2 <fork>
  if(pid < 0){
    1208:	06054263          	bltz	a0,126c <truncate3+0x90>
  if(pid == 0){
    120c:	ed59                	bnez	a0,12aa <truncate3+0xce>
    120e:	06400993          	li	s3,100
      int fd = open("truncfile", O_WRONLY);
    1212:	00004a17          	auipc	s4,0x4
    1216:	eeea0a13          	add	s4,s4,-274 # 5100 <malloc+0x178>
      int n = write(fd, "1234567890", 10);
    121a:	00004a97          	auipc	s5,0x4
    121e:	74ea8a93          	add	s5,s5,1870 # 5968 <malloc+0x9e0>
      int fd = open("truncfile", O_WRONLY);
    1222:	4585                	li	a1,1
    1224:	8552                	mv	a0,s4
    1226:	0d5030ef          	jal	4afa <open>
    122a:	84aa                	mv	s1,a0
      if(fd < 0){
    122c:	04054a63          	bltz	a0,1280 <truncate3+0xa4>
      int n = write(fd, "1234567890", 10);
    1230:	4629                	li	a2,10
    1232:	85d6                	mv	a1,s5
    1234:	0a7030ef          	jal	4ada <write>
      if(n != 10){
    1238:	47a9                	li	a5,10
    123a:	04f51d63          	bne	a0,a5,1294 <truncate3+0xb8>
      close(fd);
    123e:	8526                	mv	a0,s1
    1240:	0a3030ef          	jal	4ae2 <close>
      fd = open("truncfile", O_RDONLY);
    1244:	4581                	li	a1,0
    1246:	8552                	mv	a0,s4
    1248:	0b3030ef          	jal	4afa <open>
    124c:	84aa                	mv	s1,a0
      read(fd, buf, sizeof(buf));
    124e:	02000613          	li	a2,32
    1252:	f9840593          	add	a1,s0,-104
    1256:	07d030ef          	jal	4ad2 <read>
      close(fd);
    125a:	8526                	mv	a0,s1
    125c:	087030ef          	jal	4ae2 <close>
    for(int i = 0; i < 100; i++){
    1260:	39fd                	addw	s3,s3,-1
    1262:	fc0990e3          	bnez	s3,1222 <truncate3+0x46>
    exit(0);
    1266:	4501                	li	a0,0
    1268:	053030ef          	jal	4aba <exit>
    printf("%s: fork failed\n", s);
    126c:	85ca                	mv	a1,s2
    126e:	00004517          	auipc	a0,0x4
    1272:	6ca50513          	add	a0,a0,1738 # 5938 <malloc+0x9b0>
    1276:	45f030ef          	jal	4ed4 <printf>
    exit(1);
    127a:	4505                	li	a0,1
    127c:	03f030ef          	jal	4aba <exit>
        printf("%s: open failed\n", s);
    1280:	85ca                	mv	a1,s2
    1282:	00004517          	auipc	a0,0x4
    1286:	6ce50513          	add	a0,a0,1742 # 5950 <malloc+0x9c8>
    128a:	44b030ef          	jal	4ed4 <printf>
        exit(1);
    128e:	4505                	li	a0,1
    1290:	02b030ef          	jal	4aba <exit>
        printf("%s: write got %d, expected 10\n", s, n);
    1294:	862a                	mv	a2,a0
    1296:	85ca                	mv	a1,s2
    1298:	00004517          	auipc	a0,0x4
    129c:	6e050513          	add	a0,a0,1760 # 5978 <malloc+0x9f0>
    12a0:	435030ef          	jal	4ed4 <printf>
        exit(1);
    12a4:	4505                	li	a0,1
    12a6:	015030ef          	jal	4aba <exit>
    12aa:	09600993          	li	s3,150
    int fd = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
    12ae:	00004a17          	auipc	s4,0x4
    12b2:	e52a0a13          	add	s4,s4,-430 # 5100 <malloc+0x178>
    int n = write(fd, "xxx", 3);
    12b6:	00004a97          	auipc	s5,0x4
    12ba:	6e2a8a93          	add	s5,s5,1762 # 5998 <malloc+0xa10>
    int fd = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
    12be:	60100593          	li	a1,1537
    12c2:	8552                	mv	a0,s4
    12c4:	037030ef          	jal	4afa <open>
    12c8:	84aa                	mv	s1,a0
    if(fd < 0){
    12ca:	02054d63          	bltz	a0,1304 <truncate3+0x128>
    int n = write(fd, "xxx", 3);
    12ce:	460d                	li	a2,3
    12d0:	85d6                	mv	a1,s5
    12d2:	009030ef          	jal	4ada <write>
    if(n != 3){
    12d6:	478d                	li	a5,3
    12d8:	04f51063          	bne	a0,a5,1318 <truncate3+0x13c>
    close(fd);
    12dc:	8526                	mv	a0,s1
    12de:	005030ef          	jal	4ae2 <close>
  for(int i = 0; i < 150; i++){
    12e2:	39fd                	addw	s3,s3,-1
    12e4:	fc099de3          	bnez	s3,12be <truncate3+0xe2>
  wait(&xstatus);
    12e8:	fbc40513          	add	a0,s0,-68
    12ec:	7d6030ef          	jal	4ac2 <wait>
  unlink("truncfile");
    12f0:	00004517          	auipc	a0,0x4
    12f4:	e1050513          	add	a0,a0,-496 # 5100 <malloc+0x178>
    12f8:	013030ef          	jal	4b0a <unlink>
  exit(xstatus);
    12fc:	fbc42503          	lw	a0,-68(s0)
    1300:	7ba030ef          	jal	4aba <exit>
      printf("%s: open failed\n", s);
    1304:	85ca                	mv	a1,s2
    1306:	00004517          	auipc	a0,0x4
    130a:	64a50513          	add	a0,a0,1610 # 5950 <malloc+0x9c8>
    130e:	3c7030ef          	jal	4ed4 <printf>
      exit(1);
    1312:	4505                	li	a0,1
    1314:	7a6030ef          	jal	4aba <exit>
      printf("%s: write got %d, expected 3\n", s, n);
    1318:	862a                	mv	a2,a0
    131a:	85ca                	mv	a1,s2
    131c:	00004517          	auipc	a0,0x4
    1320:	68450513          	add	a0,a0,1668 # 59a0 <malloc+0xa18>
    1324:	3b1030ef          	jal	4ed4 <printf>
      exit(1);
    1328:	4505                	li	a0,1
    132a:	790030ef          	jal	4aba <exit>

000000000000132e <exectest>:
{
    132e:	715d                	add	sp,sp,-80
    1330:	e486                	sd	ra,72(sp)
    1332:	e0a2                	sd	s0,64(sp)
    1334:	fc26                	sd	s1,56(sp)
    1336:	f84a                	sd	s2,48(sp)
    1338:	0880                	add	s0,sp,80
    133a:	892a                	mv	s2,a0
  char *echoargv[] = { "echo", "OK", 0 };
    133c:	00004797          	auipc	a5,0x4
    1340:	d6c78793          	add	a5,a5,-660 # 50a8 <malloc+0x120>
    1344:	fcf43023          	sd	a5,-64(s0)
    1348:	00004797          	auipc	a5,0x4
    134c:	67878793          	add	a5,a5,1656 # 59c0 <malloc+0xa38>
    1350:	fcf43423          	sd	a5,-56(s0)
    1354:	fc043823          	sd	zero,-48(s0)
  unlink("echo-ok");
    1358:	00004517          	auipc	a0,0x4
    135c:	67050513          	add	a0,a0,1648 # 59c8 <malloc+0xa40>
    1360:	7aa030ef          	jal	4b0a <unlink>
  pid = fork();
    1364:	74e030ef          	jal	4ab2 <fork>
  if(pid < 0) {
    1368:	02054e63          	bltz	a0,13a4 <exectest+0x76>
    136c:	84aa                	mv	s1,a0
  if(pid == 0) {
    136e:	e92d                	bnez	a0,13e0 <exectest+0xb2>
    close(1);
    1370:	4505                	li	a0,1
    1372:	770030ef          	jal	4ae2 <close>
    fd = open("echo-ok", O_CREATE|O_WRONLY);
    1376:	20100593          	li	a1,513
    137a:	00004517          	auipc	a0,0x4
    137e:	64e50513          	add	a0,a0,1614 # 59c8 <malloc+0xa40>
    1382:	778030ef          	jal	4afa <open>
    if(fd < 0) {
    1386:	02054963          	bltz	a0,13b8 <exectest+0x8a>
    if(fd != 1) {
    138a:	4785                	li	a5,1
    138c:	04f50063          	beq	a0,a5,13cc <exectest+0x9e>
      printf("%s: wrong fd\n", s);
    1390:	85ca                	mv	a1,s2
    1392:	00004517          	auipc	a0,0x4
    1396:	65650513          	add	a0,a0,1622 # 59e8 <malloc+0xa60>
    139a:	33b030ef          	jal	4ed4 <printf>
      exit(1);
    139e:	4505                	li	a0,1
    13a0:	71a030ef          	jal	4aba <exit>
     printf("%s: fork failed\n", s);
    13a4:	85ca                	mv	a1,s2
    13a6:	00004517          	auipc	a0,0x4
    13aa:	59250513          	add	a0,a0,1426 # 5938 <malloc+0x9b0>
    13ae:	327030ef          	jal	4ed4 <printf>
     exit(1);
    13b2:	4505                	li	a0,1
    13b4:	706030ef          	jal	4aba <exit>
      printf("%s: create failed\n", s);
    13b8:	85ca                	mv	a1,s2
    13ba:	00004517          	auipc	a0,0x4
    13be:	61650513          	add	a0,a0,1558 # 59d0 <malloc+0xa48>
    13c2:	313030ef          	jal	4ed4 <printf>
      exit(1);
    13c6:	4505                	li	a0,1
    13c8:	6f2030ef          	jal	4aba <exit>
    if(exec("echo", echoargv) < 0){
    13cc:	fc040593          	add	a1,s0,-64
    13d0:	00004517          	auipc	a0,0x4
    13d4:	cd850513          	add	a0,a0,-808 # 50a8 <malloc+0x120>
    13d8:	71a030ef          	jal	4af2 <exec>
    13dc:	00054d63          	bltz	a0,13f6 <exectest+0xc8>
  if (wait(&xstatus) != pid) {
    13e0:	fdc40513          	add	a0,s0,-36
    13e4:	6de030ef          	jal	4ac2 <wait>
    13e8:	02951163          	bne	a0,s1,140a <exectest+0xdc>
  if(xstatus != 0)
    13ec:	fdc42503          	lw	a0,-36(s0)
    13f0:	c50d                	beqz	a0,141a <exectest+0xec>
    exit(xstatus);
    13f2:	6c8030ef          	jal	4aba <exit>
      printf("%s: exec echo failed\n", s);
    13f6:	85ca                	mv	a1,s2
    13f8:	00004517          	auipc	a0,0x4
    13fc:	60050513          	add	a0,a0,1536 # 59f8 <malloc+0xa70>
    1400:	2d5030ef          	jal	4ed4 <printf>
      exit(1);
    1404:	4505                	li	a0,1
    1406:	6b4030ef          	jal	4aba <exit>
    printf("%s: wait failed!\n", s);
    140a:	85ca                	mv	a1,s2
    140c:	00004517          	auipc	a0,0x4
    1410:	60450513          	add	a0,a0,1540 # 5a10 <malloc+0xa88>
    1414:	2c1030ef          	jal	4ed4 <printf>
    1418:	bfd1                	j	13ec <exectest+0xbe>
  fd = open("echo-ok", O_RDONLY);
    141a:	4581                	li	a1,0
    141c:	00004517          	auipc	a0,0x4
    1420:	5ac50513          	add	a0,a0,1452 # 59c8 <malloc+0xa40>
    1424:	6d6030ef          	jal	4afa <open>
  if(fd < 0) {
    1428:	02054463          	bltz	a0,1450 <exectest+0x122>
  if (read(fd, buf, 2) != 2) {
    142c:	4609                	li	a2,2
    142e:	fb840593          	add	a1,s0,-72
    1432:	6a0030ef          	jal	4ad2 <read>
    1436:	4789                	li	a5,2
    1438:	02f50663          	beq	a0,a5,1464 <exectest+0x136>
    printf("%s: read failed\n", s);
    143c:	85ca                	mv	a1,s2
    143e:	00004517          	auipc	a0,0x4
    1442:	03a50513          	add	a0,a0,58 # 5478 <malloc+0x4f0>
    1446:	28f030ef          	jal	4ed4 <printf>
    exit(1);
    144a:	4505                	li	a0,1
    144c:	66e030ef          	jal	4aba <exit>
    printf("%s: open failed\n", s);
    1450:	85ca                	mv	a1,s2
    1452:	00004517          	auipc	a0,0x4
    1456:	4fe50513          	add	a0,a0,1278 # 5950 <malloc+0x9c8>
    145a:	27b030ef          	jal	4ed4 <printf>
    exit(1);
    145e:	4505                	li	a0,1
    1460:	65a030ef          	jal	4aba <exit>
  unlink("echo-ok");
    1464:	00004517          	auipc	a0,0x4
    1468:	56450513          	add	a0,a0,1380 # 59c8 <malloc+0xa40>
    146c:	69e030ef          	jal	4b0a <unlink>
  if(buf[0] == 'O' && buf[1] == 'K')
    1470:	fb844703          	lbu	a4,-72(s0)
    1474:	04f00793          	li	a5,79
    1478:	00f71863          	bne	a4,a5,1488 <exectest+0x15a>
    147c:	fb944703          	lbu	a4,-71(s0)
    1480:	04b00793          	li	a5,75
    1484:	00f70c63          	beq	a4,a5,149c <exectest+0x16e>
    printf("%s: wrong output\n", s);
    1488:	85ca                	mv	a1,s2
    148a:	00004517          	auipc	a0,0x4
    148e:	59e50513          	add	a0,a0,1438 # 5a28 <malloc+0xaa0>
    1492:	243030ef          	jal	4ed4 <printf>
    exit(1);
    1496:	4505                	li	a0,1
    1498:	622030ef          	jal	4aba <exit>
    exit(0);
    149c:	4501                	li	a0,0
    149e:	61c030ef          	jal	4aba <exit>

00000000000014a2 <pipe1>:
{
    14a2:	711d                	add	sp,sp,-96
    14a4:	ec86                	sd	ra,88(sp)
    14a6:	e8a2                	sd	s0,80(sp)
    14a8:	e4a6                	sd	s1,72(sp)
    14aa:	e0ca                	sd	s2,64(sp)
    14ac:	fc4e                	sd	s3,56(sp)
    14ae:	f852                	sd	s4,48(sp)
    14b0:	f456                	sd	s5,40(sp)
    14b2:	f05a                	sd	s6,32(sp)
    14b4:	ec5e                	sd	s7,24(sp)
    14b6:	1080                	add	s0,sp,96
    14b8:	892a                	mv	s2,a0
  if(pipe(fds) != 0){
    14ba:	fa840513          	add	a0,s0,-88
    14be:	60c030ef          	jal	4aca <pipe>
    14c2:	e52d                	bnez	a0,152c <pipe1+0x8a>
    14c4:	84aa                	mv	s1,a0
  pid = fork();
    14c6:	5ec030ef          	jal	4ab2 <fork>
    14ca:	8a2a                	mv	s4,a0
  if(pid == 0){
    14cc:	c935                	beqz	a0,1540 <pipe1+0x9e>
  } else if(pid > 0){
    14ce:	14a05063          	blez	a0,160e <pipe1+0x16c>
    close(fds[1]);
    14d2:	fac42503          	lw	a0,-84(s0)
    14d6:	60c030ef          	jal	4ae2 <close>
    total = 0;
    14da:	8a26                	mv	s4,s1
    cc = 1;
    14dc:	4985                	li	s3,1
    while((n = read(fds[0], buf, cc)) > 0){
    14de:	0000aa97          	auipc	s5,0xa
    14e2:	79aa8a93          	add	s5,s5,1946 # bc78 <buf>
    14e6:	864e                	mv	a2,s3
    14e8:	85d6                	mv	a1,s5
    14ea:	fa842503          	lw	a0,-88(s0)
    14ee:	5e4030ef          	jal	4ad2 <read>
    14f2:	0ea05263          	blez	a0,15d6 <pipe1+0x134>
      for(i = 0; i < n; i++){
    14f6:	0000a717          	auipc	a4,0xa
    14fa:	78270713          	add	a4,a4,1922 # bc78 <buf>
    14fe:	00a4863b          	addw	a2,s1,a0
        if((buf[i] & 0xff) != (seq++ & 0xff)){
    1502:	00074683          	lbu	a3,0(a4)
    1506:	0ff4f793          	zext.b	a5,s1
    150a:	2485                	addw	s1,s1,1
    150c:	0af69363          	bne	a3,a5,15b2 <pipe1+0x110>
      for(i = 0; i < n; i++){
    1510:	0705                	add	a4,a4,1
    1512:	fec498e3          	bne	s1,a2,1502 <pipe1+0x60>
      total += n;
    1516:	00aa0a3b          	addw	s4,s4,a0
      cc = cc * 2;
    151a:	0019979b          	sllw	a5,s3,0x1
    151e:	0007899b          	sext.w	s3,a5
      if(cc > sizeof(buf))
    1522:	670d                	lui	a4,0x3
    1524:	fd3771e3          	bgeu	a4,s3,14e6 <pipe1+0x44>
        cc = sizeof(buf);
    1528:	698d                	lui	s3,0x3
    152a:	bf75                	j	14e6 <pipe1+0x44>
    printf("%s: pipe() failed\n", s);
    152c:	85ca                	mv	a1,s2
    152e:	00004517          	auipc	a0,0x4
    1532:	51250513          	add	a0,a0,1298 # 5a40 <malloc+0xab8>
    1536:	19f030ef          	jal	4ed4 <printf>
    exit(1);
    153a:	4505                	li	a0,1
    153c:	57e030ef          	jal	4aba <exit>
    close(fds[0]);
    1540:	fa842503          	lw	a0,-88(s0)
    1544:	59e030ef          	jal	4ae2 <close>
    for(n = 0; n < N; n++){
    1548:	0000ab17          	auipc	s6,0xa
    154c:	730b0b13          	add	s6,s6,1840 # bc78 <buf>
    1550:	416004bb          	negw	s1,s6
    1554:	0ff4f493          	zext.b	s1,s1
    1558:	409b0993          	add	s3,s6,1033
      if(write(fds[1], buf, SZ) != SZ){
    155c:	8bda                	mv	s7,s6
    for(n = 0; n < N; n++){
    155e:	6a85                	lui	s5,0x1
    1560:	42da8a93          	add	s5,s5,1069 # 142d <exectest+0xff>
{
    1564:	87da                	mv	a5,s6
        buf[i] = seq++;
    1566:	0097873b          	addw	a4,a5,s1
    156a:	00e78023          	sb	a4,0(a5)
      for(i = 0; i < SZ; i++)
    156e:	0785                	add	a5,a5,1
    1570:	fef99be3          	bne	s3,a5,1566 <pipe1+0xc4>
        buf[i] = seq++;
    1574:	409a0a1b          	addw	s4,s4,1033
      if(write(fds[1], buf, SZ) != SZ){
    1578:	40900613          	li	a2,1033
    157c:	85de                	mv	a1,s7
    157e:	fac42503          	lw	a0,-84(s0)
    1582:	558030ef          	jal	4ada <write>
    1586:	40900793          	li	a5,1033
    158a:	00f51a63          	bne	a0,a5,159e <pipe1+0xfc>
    for(n = 0; n < N; n++){
    158e:	24a5                	addw	s1,s1,9
    1590:	0ff4f493          	zext.b	s1,s1
    1594:	fd5a18e3          	bne	s4,s5,1564 <pipe1+0xc2>
    exit(0);
    1598:	4501                	li	a0,0
    159a:	520030ef          	jal	4aba <exit>
        printf("%s: pipe1 oops 1\n", s);
    159e:	85ca                	mv	a1,s2
    15a0:	00004517          	auipc	a0,0x4
    15a4:	4b850513          	add	a0,a0,1208 # 5a58 <malloc+0xad0>
    15a8:	12d030ef          	jal	4ed4 <printf>
        exit(1);
    15ac:	4505                	li	a0,1
    15ae:	50c030ef          	jal	4aba <exit>
          printf("%s: pipe1 oops 2\n", s);
    15b2:	85ca                	mv	a1,s2
    15b4:	00004517          	auipc	a0,0x4
    15b8:	4bc50513          	add	a0,a0,1212 # 5a70 <malloc+0xae8>
    15bc:	119030ef          	jal	4ed4 <printf>
}
    15c0:	60e6                	ld	ra,88(sp)
    15c2:	6446                	ld	s0,80(sp)
    15c4:	64a6                	ld	s1,72(sp)
    15c6:	6906                	ld	s2,64(sp)
    15c8:	79e2                	ld	s3,56(sp)
    15ca:	7a42                	ld	s4,48(sp)
    15cc:	7aa2                	ld	s5,40(sp)
    15ce:	7b02                	ld	s6,32(sp)
    15d0:	6be2                	ld	s7,24(sp)
    15d2:	6125                	add	sp,sp,96
    15d4:	8082                	ret
    if(total != N * SZ){
    15d6:	6785                	lui	a5,0x1
    15d8:	42d78793          	add	a5,a5,1069 # 142d <exectest+0xff>
    15dc:	00fa0d63          	beq	s4,a5,15f6 <pipe1+0x154>
      printf("%s: pipe1 oops 3 total %d\n", s, total);
    15e0:	8652                	mv	a2,s4
    15e2:	85ca                	mv	a1,s2
    15e4:	00004517          	auipc	a0,0x4
    15e8:	4a450513          	add	a0,a0,1188 # 5a88 <malloc+0xb00>
    15ec:	0e9030ef          	jal	4ed4 <printf>
      exit(1);
    15f0:	4505                	li	a0,1
    15f2:	4c8030ef          	jal	4aba <exit>
    close(fds[0]);
    15f6:	fa842503          	lw	a0,-88(s0)
    15fa:	4e8030ef          	jal	4ae2 <close>
    wait(&xstatus);
    15fe:	fa440513          	add	a0,s0,-92
    1602:	4c0030ef          	jal	4ac2 <wait>
    exit(xstatus);
    1606:	fa442503          	lw	a0,-92(s0)
    160a:	4b0030ef          	jal	4aba <exit>
    printf("%s: fork() failed\n", s);
    160e:	85ca                	mv	a1,s2
    1610:	00004517          	auipc	a0,0x4
    1614:	49850513          	add	a0,a0,1176 # 5aa8 <malloc+0xb20>
    1618:	0bd030ef          	jal	4ed4 <printf>
    exit(1);
    161c:	4505                	li	a0,1
    161e:	49c030ef          	jal	4aba <exit>

0000000000001622 <exitwait>:
{
    1622:	7139                	add	sp,sp,-64
    1624:	fc06                	sd	ra,56(sp)
    1626:	f822                	sd	s0,48(sp)
    1628:	f426                	sd	s1,40(sp)
    162a:	f04a                	sd	s2,32(sp)
    162c:	ec4e                	sd	s3,24(sp)
    162e:	e852                	sd	s4,16(sp)
    1630:	0080                	add	s0,sp,64
    1632:	8a2a                	mv	s4,a0
  for(i = 0; i < 100; i++){
    1634:	4901                	li	s2,0
    1636:	06400993          	li	s3,100
    pid = fork();
    163a:	478030ef          	jal	4ab2 <fork>
    163e:	84aa                	mv	s1,a0
    if(pid < 0){
    1640:	02054863          	bltz	a0,1670 <exitwait+0x4e>
    if(pid){
    1644:	c525                	beqz	a0,16ac <exitwait+0x8a>
      if(wait(&xstate) != pid){
    1646:	fcc40513          	add	a0,s0,-52
    164a:	478030ef          	jal	4ac2 <wait>
    164e:	02951b63          	bne	a0,s1,1684 <exitwait+0x62>
      if(i != xstate) {
    1652:	fcc42783          	lw	a5,-52(s0)
    1656:	05279163          	bne	a5,s2,1698 <exitwait+0x76>
  for(i = 0; i < 100; i++){
    165a:	2905                	addw	s2,s2,1
    165c:	fd391fe3          	bne	s2,s3,163a <exitwait+0x18>
}
    1660:	70e2                	ld	ra,56(sp)
    1662:	7442                	ld	s0,48(sp)
    1664:	74a2                	ld	s1,40(sp)
    1666:	7902                	ld	s2,32(sp)
    1668:	69e2                	ld	s3,24(sp)
    166a:	6a42                	ld	s4,16(sp)
    166c:	6121                	add	sp,sp,64
    166e:	8082                	ret
      printf("%s: fork failed\n", s);
    1670:	85d2                	mv	a1,s4
    1672:	00004517          	auipc	a0,0x4
    1676:	2c650513          	add	a0,a0,710 # 5938 <malloc+0x9b0>
    167a:	05b030ef          	jal	4ed4 <printf>
      exit(1);
    167e:	4505                	li	a0,1
    1680:	43a030ef          	jal	4aba <exit>
        printf("%s: wait wrong pid\n", s);
    1684:	85d2                	mv	a1,s4
    1686:	00004517          	auipc	a0,0x4
    168a:	43a50513          	add	a0,a0,1082 # 5ac0 <malloc+0xb38>
    168e:	047030ef          	jal	4ed4 <printf>
        exit(1);
    1692:	4505                	li	a0,1
    1694:	426030ef          	jal	4aba <exit>
        printf("%s: wait wrong exit status\n", s);
    1698:	85d2                	mv	a1,s4
    169a:	00004517          	auipc	a0,0x4
    169e:	43e50513          	add	a0,a0,1086 # 5ad8 <malloc+0xb50>
    16a2:	033030ef          	jal	4ed4 <printf>
        exit(1);
    16a6:	4505                	li	a0,1
    16a8:	412030ef          	jal	4aba <exit>
      exit(i);
    16ac:	854a                	mv	a0,s2
    16ae:	40c030ef          	jal	4aba <exit>

00000000000016b2 <twochildren>:
{
    16b2:	1101                	add	sp,sp,-32
    16b4:	ec06                	sd	ra,24(sp)
    16b6:	e822                	sd	s0,16(sp)
    16b8:	e426                	sd	s1,8(sp)
    16ba:	e04a                	sd	s2,0(sp)
    16bc:	1000                	add	s0,sp,32
    16be:	892a                	mv	s2,a0
    16c0:	3e800493          	li	s1,1000
    int pid1 = fork();
    16c4:	3ee030ef          	jal	4ab2 <fork>
    if(pid1 < 0){
    16c8:	02054663          	bltz	a0,16f4 <twochildren+0x42>
    if(pid1 == 0){
    16cc:	cd15                	beqz	a0,1708 <twochildren+0x56>
      int pid2 = fork();
    16ce:	3e4030ef          	jal	4ab2 <fork>
      if(pid2 < 0){
    16d2:	02054d63          	bltz	a0,170c <twochildren+0x5a>
      if(pid2 == 0){
    16d6:	c529                	beqz	a0,1720 <twochildren+0x6e>
        wait(0);
    16d8:	4501                	li	a0,0
    16da:	3e8030ef          	jal	4ac2 <wait>
        wait(0);
    16de:	4501                	li	a0,0
    16e0:	3e2030ef          	jal	4ac2 <wait>
  for(int i = 0; i < 1000; i++){
    16e4:	34fd                	addw	s1,s1,-1
    16e6:	fcf9                	bnez	s1,16c4 <twochildren+0x12>
}
    16e8:	60e2                	ld	ra,24(sp)
    16ea:	6442                	ld	s0,16(sp)
    16ec:	64a2                	ld	s1,8(sp)
    16ee:	6902                	ld	s2,0(sp)
    16f0:	6105                	add	sp,sp,32
    16f2:	8082                	ret
      printf("%s: fork failed\n", s);
    16f4:	85ca                	mv	a1,s2
    16f6:	00004517          	auipc	a0,0x4
    16fa:	24250513          	add	a0,a0,578 # 5938 <malloc+0x9b0>
    16fe:	7d6030ef          	jal	4ed4 <printf>
      exit(1);
    1702:	4505                	li	a0,1
    1704:	3b6030ef          	jal	4aba <exit>
      exit(0);
    1708:	3b2030ef          	jal	4aba <exit>
        printf("%s: fork failed\n", s);
    170c:	85ca                	mv	a1,s2
    170e:	00004517          	auipc	a0,0x4
    1712:	22a50513          	add	a0,a0,554 # 5938 <malloc+0x9b0>
    1716:	7be030ef          	jal	4ed4 <printf>
        exit(1);
    171a:	4505                	li	a0,1
    171c:	39e030ef          	jal	4aba <exit>
        exit(0);
    1720:	39a030ef          	jal	4aba <exit>

0000000000001724 <forkfork>:
{
    1724:	7179                	add	sp,sp,-48
    1726:	f406                	sd	ra,40(sp)
    1728:	f022                	sd	s0,32(sp)
    172a:	ec26                	sd	s1,24(sp)
    172c:	1800                	add	s0,sp,48
    172e:	84aa                	mv	s1,a0
    int pid = fork();
    1730:	382030ef          	jal	4ab2 <fork>
    if(pid < 0){
    1734:	02054b63          	bltz	a0,176a <forkfork+0x46>
    if(pid == 0){
    1738:	c139                	beqz	a0,177e <forkfork+0x5a>
    int pid = fork();
    173a:	378030ef          	jal	4ab2 <fork>
    if(pid < 0){
    173e:	02054663          	bltz	a0,176a <forkfork+0x46>
    if(pid == 0){
    1742:	cd15                	beqz	a0,177e <forkfork+0x5a>
    wait(&xstatus);
    1744:	fdc40513          	add	a0,s0,-36
    1748:	37a030ef          	jal	4ac2 <wait>
    if(xstatus != 0) {
    174c:	fdc42783          	lw	a5,-36(s0)
    1750:	ebb9                	bnez	a5,17a6 <forkfork+0x82>
    wait(&xstatus);
    1752:	fdc40513          	add	a0,s0,-36
    1756:	36c030ef          	jal	4ac2 <wait>
    if(xstatus != 0) {
    175a:	fdc42783          	lw	a5,-36(s0)
    175e:	e7a1                	bnez	a5,17a6 <forkfork+0x82>
}
    1760:	70a2                	ld	ra,40(sp)
    1762:	7402                	ld	s0,32(sp)
    1764:	64e2                	ld	s1,24(sp)
    1766:	6145                	add	sp,sp,48
    1768:	8082                	ret
      printf("%s: fork failed", s);
    176a:	85a6                	mv	a1,s1
    176c:	00004517          	auipc	a0,0x4
    1770:	38c50513          	add	a0,a0,908 # 5af8 <malloc+0xb70>
    1774:	760030ef          	jal	4ed4 <printf>
      exit(1);
    1778:	4505                	li	a0,1
    177a:	340030ef          	jal	4aba <exit>
{
    177e:	0c800493          	li	s1,200
        int pid1 = fork();
    1782:	330030ef          	jal	4ab2 <fork>
        if(pid1 < 0){
    1786:	00054b63          	bltz	a0,179c <forkfork+0x78>
        if(pid1 == 0){
    178a:	cd01                	beqz	a0,17a2 <forkfork+0x7e>
        wait(0);
    178c:	4501                	li	a0,0
    178e:	334030ef          	jal	4ac2 <wait>
      for(int j = 0; j < 200; j++){
    1792:	34fd                	addw	s1,s1,-1
    1794:	f4fd                	bnez	s1,1782 <forkfork+0x5e>
      exit(0);
    1796:	4501                	li	a0,0
    1798:	322030ef          	jal	4aba <exit>
          exit(1);
    179c:	4505                	li	a0,1
    179e:	31c030ef          	jal	4aba <exit>
          exit(0);
    17a2:	318030ef          	jal	4aba <exit>
      printf("%s: fork in child failed", s);
    17a6:	85a6                	mv	a1,s1
    17a8:	00004517          	auipc	a0,0x4
    17ac:	36050513          	add	a0,a0,864 # 5b08 <malloc+0xb80>
    17b0:	724030ef          	jal	4ed4 <printf>
      exit(1);
    17b4:	4505                	li	a0,1
    17b6:	304030ef          	jal	4aba <exit>

00000000000017ba <reparent2>:
{
    17ba:	1101                	add	sp,sp,-32
    17bc:	ec06                	sd	ra,24(sp)
    17be:	e822                	sd	s0,16(sp)
    17c0:	e426                	sd	s1,8(sp)
    17c2:	1000                	add	s0,sp,32
    17c4:	32000493          	li	s1,800
    int pid1 = fork();
    17c8:	2ea030ef          	jal	4ab2 <fork>
    if(pid1 < 0){
    17cc:	00054b63          	bltz	a0,17e2 <reparent2+0x28>
    if(pid1 == 0){
    17d0:	c115                	beqz	a0,17f4 <reparent2+0x3a>
    wait(0);
    17d2:	4501                	li	a0,0
    17d4:	2ee030ef          	jal	4ac2 <wait>
  for(int i = 0; i < 800; i++){
    17d8:	34fd                	addw	s1,s1,-1
    17da:	f4fd                	bnez	s1,17c8 <reparent2+0xe>
  exit(0);
    17dc:	4501                	li	a0,0
    17de:	2dc030ef          	jal	4aba <exit>
      printf("fork failed\n");
    17e2:	00005517          	auipc	a0,0x5
    17e6:	6c650513          	add	a0,a0,1734 # 6ea8 <malloc+0x1f20>
    17ea:	6ea030ef          	jal	4ed4 <printf>
      exit(1);
    17ee:	4505                	li	a0,1
    17f0:	2ca030ef          	jal	4aba <exit>
      fork();
    17f4:	2be030ef          	jal	4ab2 <fork>
      fork();
    17f8:	2ba030ef          	jal	4ab2 <fork>
      exit(0);
    17fc:	4501                	li	a0,0
    17fe:	2bc030ef          	jal	4aba <exit>

0000000000001802 <createdelete>:
{
    1802:	7175                	add	sp,sp,-144
    1804:	e506                	sd	ra,136(sp)
    1806:	e122                	sd	s0,128(sp)
    1808:	fca6                	sd	s1,120(sp)
    180a:	f8ca                	sd	s2,112(sp)
    180c:	f4ce                	sd	s3,104(sp)
    180e:	f0d2                	sd	s4,96(sp)
    1810:	ecd6                	sd	s5,88(sp)
    1812:	e8da                	sd	s6,80(sp)
    1814:	e4de                	sd	s7,72(sp)
    1816:	e0e2                	sd	s8,64(sp)
    1818:	fc66                	sd	s9,56(sp)
    181a:	0900                	add	s0,sp,144
    181c:	8caa                	mv	s9,a0
  for(pi = 0; pi < NCHILD; pi++){
    181e:	4901                	li	s2,0
    1820:	4991                	li	s3,4
    pid = fork();
    1822:	290030ef          	jal	4ab2 <fork>
    1826:	84aa                	mv	s1,a0
    if(pid < 0){
    1828:	02054d63          	bltz	a0,1862 <createdelete+0x60>
    if(pid == 0){
    182c:	c529                	beqz	a0,1876 <createdelete+0x74>
  for(pi = 0; pi < NCHILD; pi++){
    182e:	2905                	addw	s2,s2,1
    1830:	ff3919e3          	bne	s2,s3,1822 <createdelete+0x20>
    1834:	4491                	li	s1,4
    wait(&xstatus);
    1836:	f7c40513          	add	a0,s0,-132
    183a:	288030ef          	jal	4ac2 <wait>
    if(xstatus != 0)
    183e:	f7c42903          	lw	s2,-132(s0)
    1842:	0a091e63          	bnez	s2,18fe <createdelete+0xfc>
  for(pi = 0; pi < NCHILD; pi++){
    1846:	34fd                	addw	s1,s1,-1
    1848:	f4fd                	bnez	s1,1836 <createdelete+0x34>
  name[0] = name[1] = name[2] = 0;
    184a:	f8040123          	sb	zero,-126(s0)
    184e:	03000993          	li	s3,48
    1852:	5a7d                	li	s4,-1
    1854:	07000c13          	li	s8,112
      } else if((i >= 1 && i < N/2) && fd >= 0){
    1858:	4b21                	li	s6,8
      if((i == 0 || i >= N/2) && fd < 0){
    185a:	4ba5                	li	s7,9
    for(pi = 0; pi < NCHILD; pi++){
    185c:	07400a93          	li	s5,116
    1860:	a20d                	j	1982 <createdelete+0x180>
      printf("%s: fork failed\n", s);
    1862:	85e6                	mv	a1,s9
    1864:	00004517          	auipc	a0,0x4
    1868:	0d450513          	add	a0,a0,212 # 5938 <malloc+0x9b0>
    186c:	668030ef          	jal	4ed4 <printf>
      exit(1);
    1870:	4505                	li	a0,1
    1872:	248030ef          	jal	4aba <exit>
      name[0] = 'p' + pi;
    1876:	0709091b          	addw	s2,s2,112
    187a:	f9240023          	sb	s2,-128(s0)
      name[2] = '\0';
    187e:	f8040123          	sb	zero,-126(s0)
      for(i = 0; i < N; i++){
    1882:	4951                	li	s2,20
    1884:	a831                	j	18a0 <createdelete+0x9e>
          printf("%s: create failed\n", s);
    1886:	85e6                	mv	a1,s9
    1888:	00004517          	auipc	a0,0x4
    188c:	14850513          	add	a0,a0,328 # 59d0 <malloc+0xa48>
    1890:	644030ef          	jal	4ed4 <printf>
          exit(1);
    1894:	4505                	li	a0,1
    1896:	224030ef          	jal	4aba <exit>
      for(i = 0; i < N; i++){
    189a:	2485                	addw	s1,s1,1
    189c:	05248e63          	beq	s1,s2,18f8 <createdelete+0xf6>
        name[1] = '0' + i;
    18a0:	0304879b          	addw	a5,s1,48
    18a4:	f8f400a3          	sb	a5,-127(s0)
        fd = open(name, O_CREATE | O_RDWR);
    18a8:	20200593          	li	a1,514
    18ac:	f8040513          	add	a0,s0,-128
    18b0:	24a030ef          	jal	4afa <open>
        if(fd < 0){
    18b4:	fc0549e3          	bltz	a0,1886 <createdelete+0x84>
        close(fd);
    18b8:	22a030ef          	jal	4ae2 <close>
        if(i > 0 && (i % 2 ) == 0){
    18bc:	fc905fe3          	blez	s1,189a <createdelete+0x98>
    18c0:	0014f793          	and	a5,s1,1
    18c4:	fbf9                	bnez	a5,189a <createdelete+0x98>
          name[1] = '0' + (i / 2);
    18c6:	01f4d79b          	srlw	a5,s1,0x1f
    18ca:	9fa5                	addw	a5,a5,s1
    18cc:	4017d79b          	sraw	a5,a5,0x1
    18d0:	0307879b          	addw	a5,a5,48
    18d4:	f8f400a3          	sb	a5,-127(s0)
          if(unlink(name) < 0){
    18d8:	f8040513          	add	a0,s0,-128
    18dc:	22e030ef          	jal	4b0a <unlink>
    18e0:	fa055de3          	bgez	a0,189a <createdelete+0x98>
            printf("%s: unlink failed\n", s);
    18e4:	85e6                	mv	a1,s9
    18e6:	00004517          	auipc	a0,0x4
    18ea:	24250513          	add	a0,a0,578 # 5b28 <malloc+0xba0>
    18ee:	5e6030ef          	jal	4ed4 <printf>
            exit(1);
    18f2:	4505                	li	a0,1
    18f4:	1c6030ef          	jal	4aba <exit>
      exit(0);
    18f8:	4501                	li	a0,0
    18fa:	1c0030ef          	jal	4aba <exit>
      exit(1);
    18fe:	4505                	li	a0,1
    1900:	1ba030ef          	jal	4aba <exit>
        printf("%s: oops createdelete %s didn't exist\n", s, name);
    1904:	f8040613          	add	a2,s0,-128
    1908:	85e6                	mv	a1,s9
    190a:	00004517          	auipc	a0,0x4
    190e:	23650513          	add	a0,a0,566 # 5b40 <malloc+0xbb8>
    1912:	5c2030ef          	jal	4ed4 <printf>
        exit(1);
    1916:	4505                	li	a0,1
    1918:	1a2030ef          	jal	4aba <exit>
      } else if((i >= 1 && i < N/2) && fd >= 0){
    191c:	034b7d63          	bgeu	s6,s4,1956 <createdelete+0x154>
      if(fd >= 0)
    1920:	02055863          	bgez	a0,1950 <createdelete+0x14e>
    for(pi = 0; pi < NCHILD; pi++){
    1924:	2485                	addw	s1,s1,1
    1926:	0ff4f493          	zext.b	s1,s1
    192a:	05548463          	beq	s1,s5,1972 <createdelete+0x170>
      name[0] = 'p' + pi;
    192e:	f8940023          	sb	s1,-128(s0)
      name[1] = '0' + i;
    1932:	f93400a3          	sb	s3,-127(s0)
      fd = open(name, 0);
    1936:	4581                	li	a1,0
    1938:	f8040513          	add	a0,s0,-128
    193c:	1be030ef          	jal	4afa <open>
      if((i == 0 || i >= N/2) && fd < 0){
    1940:	00090463          	beqz	s2,1948 <createdelete+0x146>
    1944:	fd2bdce3          	bge	s7,s2,191c <createdelete+0x11a>
    1948:	fa054ee3          	bltz	a0,1904 <createdelete+0x102>
      } else if((i >= 1 && i < N/2) && fd >= 0){
    194c:	014b7763          	bgeu	s6,s4,195a <createdelete+0x158>
        close(fd);
    1950:	192030ef          	jal	4ae2 <close>
    1954:	bfc1                	j	1924 <createdelete+0x122>
      } else if((i >= 1 && i < N/2) && fd >= 0){
    1956:	fc0547e3          	bltz	a0,1924 <createdelete+0x122>
        printf("%s: oops createdelete %s did exist\n", s, name);
    195a:	f8040613          	add	a2,s0,-128
    195e:	85e6                	mv	a1,s9
    1960:	00004517          	auipc	a0,0x4
    1964:	20850513          	add	a0,a0,520 # 5b68 <malloc+0xbe0>
    1968:	56c030ef          	jal	4ed4 <printf>
        exit(1);
    196c:	4505                	li	a0,1
    196e:	14c030ef          	jal	4aba <exit>
  for(i = 0; i < N; i++){
    1972:	2905                	addw	s2,s2,1
    1974:	2a05                	addw	s4,s4,1
    1976:	2985                	addw	s3,s3,1 # 3001 <subdir+0x479>
    1978:	0ff9f993          	zext.b	s3,s3
    197c:	47d1                	li	a5,20
    197e:	02f90863          	beq	s2,a5,19ae <createdelete+0x1ac>
    for(pi = 0; pi < NCHILD; pi++){
    1982:	84e2                	mv	s1,s8
    1984:	b76d                	j	192e <createdelete+0x12c>
  for(i = 0; i < N; i++){
    1986:	2905                	addw	s2,s2,1
    1988:	0ff97913          	zext.b	s2,s2
    198c:	03490a63          	beq	s2,s4,19c0 <createdelete+0x1be>
  name[0] = name[1] = name[2] = 0;
    1990:	84d6                	mv	s1,s5
      name[0] = 'p' + pi;
    1992:	f8940023          	sb	s1,-128(s0)
      name[1] = '0' + i;
    1996:	f92400a3          	sb	s2,-127(s0)
      unlink(name);
    199a:	f8040513          	add	a0,s0,-128
    199e:	16c030ef          	jal	4b0a <unlink>
    for(pi = 0; pi < NCHILD; pi++){
    19a2:	2485                	addw	s1,s1,1
    19a4:	0ff4f493          	zext.b	s1,s1
    19a8:	ff3495e3          	bne	s1,s3,1992 <createdelete+0x190>
    19ac:	bfe9                	j	1986 <createdelete+0x184>
    19ae:	03000913          	li	s2,48
  name[0] = name[1] = name[2] = 0;
    19b2:	07000a93          	li	s5,112
    for(pi = 0; pi < NCHILD; pi++){
    19b6:	07400993          	li	s3,116
  for(i = 0; i < N; i++){
    19ba:	04400a13          	li	s4,68
    19be:	bfc9                	j	1990 <createdelete+0x18e>
}
    19c0:	60aa                	ld	ra,136(sp)
    19c2:	640a                	ld	s0,128(sp)
    19c4:	74e6                	ld	s1,120(sp)
    19c6:	7946                	ld	s2,112(sp)
    19c8:	79a6                	ld	s3,104(sp)
    19ca:	7a06                	ld	s4,96(sp)
    19cc:	6ae6                	ld	s5,88(sp)
    19ce:	6b46                	ld	s6,80(sp)
    19d0:	6ba6                	ld	s7,72(sp)
    19d2:	6c06                	ld	s8,64(sp)
    19d4:	7ce2                	ld	s9,56(sp)
    19d6:	6149                	add	sp,sp,144
    19d8:	8082                	ret

00000000000019da <linkunlink>:
{
    19da:	711d                	add	sp,sp,-96
    19dc:	ec86                	sd	ra,88(sp)
    19de:	e8a2                	sd	s0,80(sp)
    19e0:	e4a6                	sd	s1,72(sp)
    19e2:	e0ca                	sd	s2,64(sp)
    19e4:	fc4e                	sd	s3,56(sp)
    19e6:	f852                	sd	s4,48(sp)
    19e8:	f456                	sd	s5,40(sp)
    19ea:	f05a                	sd	s6,32(sp)
    19ec:	ec5e                	sd	s7,24(sp)
    19ee:	e862                	sd	s8,16(sp)
    19f0:	e466                	sd	s9,8(sp)
    19f2:	1080                	add	s0,sp,96
    19f4:	84aa                	mv	s1,a0
  unlink("x");
    19f6:	00003517          	auipc	a0,0x3
    19fa:	72250513          	add	a0,a0,1826 # 5118 <malloc+0x190>
    19fe:	10c030ef          	jal	4b0a <unlink>
  pid = fork();
    1a02:	0b0030ef          	jal	4ab2 <fork>
  if(pid < 0){
    1a06:	02054b63          	bltz	a0,1a3c <linkunlink+0x62>
    1a0a:	8c2a                	mv	s8,a0
  unsigned int x = (pid ? 1 : 97);
    1a0c:	06100c93          	li	s9,97
    1a10:	c111                	beqz	a0,1a14 <linkunlink+0x3a>
    1a12:	4c85                	li	s9,1
    1a14:	06400493          	li	s1,100
    x = x * 1103515245 + 12345;
    1a18:	41c659b7          	lui	s3,0x41c65
    1a1c:	e6d9899b          	addw	s3,s3,-403 # 41c64e6d <base+0x41c561dd>
    1a20:	690d                	lui	s2,0x3
    1a22:	0399091b          	addw	s2,s2,57 # 3039 <subdir+0x4b1>
    if((x % 3) == 0){
    1a26:	4a0d                	li	s4,3
    } else if((x % 3) == 1){
    1a28:	4b05                	li	s6,1
      unlink("x");
    1a2a:	00003a97          	auipc	s5,0x3
    1a2e:	6eea8a93          	add	s5,s5,1774 # 5118 <malloc+0x190>
      link("cat", "x");
    1a32:	00004b97          	auipc	s7,0x4
    1a36:	15eb8b93          	add	s7,s7,350 # 5b90 <malloc+0xc08>
    1a3a:	a025                	j	1a62 <linkunlink+0x88>
    printf("%s: fork failed\n", s);
    1a3c:	85a6                	mv	a1,s1
    1a3e:	00004517          	auipc	a0,0x4
    1a42:	efa50513          	add	a0,a0,-262 # 5938 <malloc+0x9b0>
    1a46:	48e030ef          	jal	4ed4 <printf>
    exit(1);
    1a4a:	4505                	li	a0,1
    1a4c:	06e030ef          	jal	4aba <exit>
      close(open("x", O_RDWR | O_CREATE));
    1a50:	20200593          	li	a1,514
    1a54:	8556                	mv	a0,s5
    1a56:	0a4030ef          	jal	4afa <open>
    1a5a:	088030ef          	jal	4ae2 <close>
  for(i = 0; i < 100; i++){
    1a5e:	34fd                	addw	s1,s1,-1
    1a60:	c48d                	beqz	s1,1a8a <linkunlink+0xb0>
    x = x * 1103515245 + 12345;
    1a62:	033c87bb          	mulw	a5,s9,s3
    1a66:	012787bb          	addw	a5,a5,s2
    1a6a:	00078c9b          	sext.w	s9,a5
    if((x % 3) == 0){
    1a6e:	0347f7bb          	remuw	a5,a5,s4
    1a72:	dff9                	beqz	a5,1a50 <linkunlink+0x76>
    } else if((x % 3) == 1){
    1a74:	01678663          	beq	a5,s6,1a80 <linkunlink+0xa6>
      unlink("x");
    1a78:	8556                	mv	a0,s5
    1a7a:	090030ef          	jal	4b0a <unlink>
    1a7e:	b7c5                	j	1a5e <linkunlink+0x84>
      link("cat", "x");
    1a80:	85d6                	mv	a1,s5
    1a82:	855e                	mv	a0,s7
    1a84:	096030ef          	jal	4b1a <link>
    1a88:	bfd9                	j	1a5e <linkunlink+0x84>
  if(pid)
    1a8a:	020c0263          	beqz	s8,1aae <linkunlink+0xd4>
    wait(0);
    1a8e:	4501                	li	a0,0
    1a90:	032030ef          	jal	4ac2 <wait>
}
    1a94:	60e6                	ld	ra,88(sp)
    1a96:	6446                	ld	s0,80(sp)
    1a98:	64a6                	ld	s1,72(sp)
    1a9a:	6906                	ld	s2,64(sp)
    1a9c:	79e2                	ld	s3,56(sp)
    1a9e:	7a42                	ld	s4,48(sp)
    1aa0:	7aa2                	ld	s5,40(sp)
    1aa2:	7b02                	ld	s6,32(sp)
    1aa4:	6be2                	ld	s7,24(sp)
    1aa6:	6c42                	ld	s8,16(sp)
    1aa8:	6ca2                	ld	s9,8(sp)
    1aaa:	6125                	add	sp,sp,96
    1aac:	8082                	ret
    exit(0);
    1aae:	4501                	li	a0,0
    1ab0:	00a030ef          	jal	4aba <exit>

0000000000001ab4 <forktest>:
{
    1ab4:	7179                	add	sp,sp,-48
    1ab6:	f406                	sd	ra,40(sp)
    1ab8:	f022                	sd	s0,32(sp)
    1aba:	ec26                	sd	s1,24(sp)
    1abc:	e84a                	sd	s2,16(sp)
    1abe:	e44e                	sd	s3,8(sp)
    1ac0:	1800                	add	s0,sp,48
    1ac2:	89aa                	mv	s3,a0
  for(n=0; n<N; n++){
    1ac4:	4481                	li	s1,0
    1ac6:	3e800913          	li	s2,1000
    pid = fork();
    1aca:	7e9020ef          	jal	4ab2 <fork>
    if(pid < 0)
    1ace:	02054263          	bltz	a0,1af2 <forktest+0x3e>
    if(pid == 0)
    1ad2:	cd11                	beqz	a0,1aee <forktest+0x3a>
  for(n=0; n<N; n++){
    1ad4:	2485                	addw	s1,s1,1
    1ad6:	ff249ae3          	bne	s1,s2,1aca <forktest+0x16>
    printf("%s: fork claimed to work 1000 times!\n", s);
    1ada:	85ce                	mv	a1,s3
    1adc:	00004517          	auipc	a0,0x4
    1ae0:	0d450513          	add	a0,a0,212 # 5bb0 <malloc+0xc28>
    1ae4:	3f0030ef          	jal	4ed4 <printf>
    exit(1);
    1ae8:	4505                	li	a0,1
    1aea:	7d1020ef          	jal	4aba <exit>
      exit(0);
    1aee:	7cd020ef          	jal	4aba <exit>
  if (n == 0) {
    1af2:	c89d                	beqz	s1,1b28 <forktest+0x74>
  if(n == N){
    1af4:	3e800793          	li	a5,1000
    1af8:	fef481e3          	beq	s1,a5,1ada <forktest+0x26>
  for(; n > 0; n--){
    1afc:	00905963          	blez	s1,1b0e <forktest+0x5a>
    if(wait(0) < 0){
    1b00:	4501                	li	a0,0
    1b02:	7c1020ef          	jal	4ac2 <wait>
    1b06:	02054b63          	bltz	a0,1b3c <forktest+0x88>
  for(; n > 0; n--){
    1b0a:	34fd                	addw	s1,s1,-1
    1b0c:	f8f5                	bnez	s1,1b00 <forktest+0x4c>
  if(wait(0) != -1){
    1b0e:	4501                	li	a0,0
    1b10:	7b3020ef          	jal	4ac2 <wait>
    1b14:	57fd                	li	a5,-1
    1b16:	02f51d63          	bne	a0,a5,1b50 <forktest+0x9c>
}
    1b1a:	70a2                	ld	ra,40(sp)
    1b1c:	7402                	ld	s0,32(sp)
    1b1e:	64e2                	ld	s1,24(sp)
    1b20:	6942                	ld	s2,16(sp)
    1b22:	69a2                	ld	s3,8(sp)
    1b24:	6145                	add	sp,sp,48
    1b26:	8082                	ret
    printf("%s: no fork at all!\n", s);
    1b28:	85ce                	mv	a1,s3
    1b2a:	00004517          	auipc	a0,0x4
    1b2e:	06e50513          	add	a0,a0,110 # 5b98 <malloc+0xc10>
    1b32:	3a2030ef          	jal	4ed4 <printf>
    exit(1);
    1b36:	4505                	li	a0,1
    1b38:	783020ef          	jal	4aba <exit>
      printf("%s: wait stopped early\n", s);
    1b3c:	85ce                	mv	a1,s3
    1b3e:	00004517          	auipc	a0,0x4
    1b42:	09a50513          	add	a0,a0,154 # 5bd8 <malloc+0xc50>
    1b46:	38e030ef          	jal	4ed4 <printf>
      exit(1);
    1b4a:	4505                	li	a0,1
    1b4c:	76f020ef          	jal	4aba <exit>
    printf("%s: wait got too many\n", s);
    1b50:	85ce                	mv	a1,s3
    1b52:	00004517          	auipc	a0,0x4
    1b56:	09e50513          	add	a0,a0,158 # 5bf0 <malloc+0xc68>
    1b5a:	37a030ef          	jal	4ed4 <printf>
    exit(1);
    1b5e:	4505                	li	a0,1
    1b60:	75b020ef          	jal	4aba <exit>

0000000000001b64 <kernmem>:
{
    1b64:	715d                	add	sp,sp,-80
    1b66:	e486                	sd	ra,72(sp)
    1b68:	e0a2                	sd	s0,64(sp)
    1b6a:	fc26                	sd	s1,56(sp)
    1b6c:	f84a                	sd	s2,48(sp)
    1b6e:	f44e                	sd	s3,40(sp)
    1b70:	f052                	sd	s4,32(sp)
    1b72:	ec56                	sd	s5,24(sp)
    1b74:	0880                	add	s0,sp,80
    1b76:	8a2a                	mv	s4,a0
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1b78:	4485                	li	s1,1
    1b7a:	04fe                	sll	s1,s1,0x1f
    if(xstatus != -1)  // did kernel kill child?
    1b7c:	5afd                	li	s5,-1
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1b7e:	69b1                	lui	s3,0xc
    1b80:	35098993          	add	s3,s3,848 # c350 <buf+0x6d8>
    1b84:	1003d937          	lui	s2,0x1003d
    1b88:	090e                	sll	s2,s2,0x3
    1b8a:	48090913          	add	s2,s2,1152 # 1003d480 <base+0x1002e7f0>
    pid = fork();
    1b8e:	725020ef          	jal	4ab2 <fork>
    if(pid < 0){
    1b92:	02054763          	bltz	a0,1bc0 <kernmem+0x5c>
    if(pid == 0){
    1b96:	cd1d                	beqz	a0,1bd4 <kernmem+0x70>
    wait(&xstatus);
    1b98:	fbc40513          	add	a0,s0,-68
    1b9c:	727020ef          	jal	4ac2 <wait>
    if(xstatus != -1)  // did kernel kill child?
    1ba0:	fbc42783          	lw	a5,-68(s0)
    1ba4:	05579563          	bne	a5,s5,1bee <kernmem+0x8a>
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1ba8:	94ce                	add	s1,s1,s3
    1baa:	ff2492e3          	bne	s1,s2,1b8e <kernmem+0x2a>
}
    1bae:	60a6                	ld	ra,72(sp)
    1bb0:	6406                	ld	s0,64(sp)
    1bb2:	74e2                	ld	s1,56(sp)
    1bb4:	7942                	ld	s2,48(sp)
    1bb6:	79a2                	ld	s3,40(sp)
    1bb8:	7a02                	ld	s4,32(sp)
    1bba:	6ae2                	ld	s5,24(sp)
    1bbc:	6161                	add	sp,sp,80
    1bbe:	8082                	ret
      printf("%s: fork failed\n", s);
    1bc0:	85d2                	mv	a1,s4
    1bc2:	00004517          	auipc	a0,0x4
    1bc6:	d7650513          	add	a0,a0,-650 # 5938 <malloc+0x9b0>
    1bca:	30a030ef          	jal	4ed4 <printf>
      exit(1);
    1bce:	4505                	li	a0,1
    1bd0:	6eb020ef          	jal	4aba <exit>
      printf("%s: oops could read %p = %x\n", s, a, *a);
    1bd4:	0004c683          	lbu	a3,0(s1)
    1bd8:	8626                	mv	a2,s1
    1bda:	85d2                	mv	a1,s4
    1bdc:	00004517          	auipc	a0,0x4
    1be0:	02c50513          	add	a0,a0,44 # 5c08 <malloc+0xc80>
    1be4:	2f0030ef          	jal	4ed4 <printf>
      exit(1);
    1be8:	4505                	li	a0,1
    1bea:	6d1020ef          	jal	4aba <exit>
      exit(1);
    1bee:	4505                	li	a0,1
    1bf0:	6cb020ef          	jal	4aba <exit>

0000000000001bf4 <MAXVAplus>:
{
    1bf4:	7179                	add	sp,sp,-48
    1bf6:	f406                	sd	ra,40(sp)
    1bf8:	f022                	sd	s0,32(sp)
    1bfa:	ec26                	sd	s1,24(sp)
    1bfc:	e84a                	sd	s2,16(sp)
    1bfe:	1800                	add	s0,sp,48
  volatile uint64 a = MAXVA;
    1c00:	4785                	li	a5,1
    1c02:	179a                	sll	a5,a5,0x26
    1c04:	fcf43c23          	sd	a5,-40(s0)
  for( ; a != 0; a <<= 1){
    1c08:	fd843783          	ld	a5,-40(s0)
    1c0c:	cb85                	beqz	a5,1c3c <MAXVAplus+0x48>
    1c0e:	892a                	mv	s2,a0
    if(xstatus != -1)  // did kernel kill child?
    1c10:	54fd                	li	s1,-1
    pid = fork();
    1c12:	6a1020ef          	jal	4ab2 <fork>
    if(pid < 0){
    1c16:	02054963          	bltz	a0,1c48 <MAXVAplus+0x54>
    if(pid == 0){
    1c1a:	c129                	beqz	a0,1c5c <MAXVAplus+0x68>
    wait(&xstatus);
    1c1c:	fd440513          	add	a0,s0,-44
    1c20:	6a3020ef          	jal	4ac2 <wait>
    if(xstatus != -1)  // did kernel kill child?
    1c24:	fd442783          	lw	a5,-44(s0)
    1c28:	04979c63          	bne	a5,s1,1c80 <MAXVAplus+0x8c>
  for( ; a != 0; a <<= 1){
    1c2c:	fd843783          	ld	a5,-40(s0)
    1c30:	0786                	sll	a5,a5,0x1
    1c32:	fcf43c23          	sd	a5,-40(s0)
    1c36:	fd843783          	ld	a5,-40(s0)
    1c3a:	ffe1                	bnez	a5,1c12 <MAXVAplus+0x1e>
}
    1c3c:	70a2                	ld	ra,40(sp)
    1c3e:	7402                	ld	s0,32(sp)
    1c40:	64e2                	ld	s1,24(sp)
    1c42:	6942                	ld	s2,16(sp)
    1c44:	6145                	add	sp,sp,48
    1c46:	8082                	ret
      printf("%s: fork failed\n", s);
    1c48:	85ca                	mv	a1,s2
    1c4a:	00004517          	auipc	a0,0x4
    1c4e:	cee50513          	add	a0,a0,-786 # 5938 <malloc+0x9b0>
    1c52:	282030ef          	jal	4ed4 <printf>
      exit(1);
    1c56:	4505                	li	a0,1
    1c58:	663020ef          	jal	4aba <exit>
      *(char*)a = 99;
    1c5c:	fd843783          	ld	a5,-40(s0)
    1c60:	06300713          	li	a4,99
    1c64:	00e78023          	sb	a4,0(a5)
      printf("%s: oops wrote %p\n", s, (void*)a);
    1c68:	fd843603          	ld	a2,-40(s0)
    1c6c:	85ca                	mv	a1,s2
    1c6e:	00004517          	auipc	a0,0x4
    1c72:	fba50513          	add	a0,a0,-70 # 5c28 <malloc+0xca0>
    1c76:	25e030ef          	jal	4ed4 <printf>
      exit(1);
    1c7a:	4505                	li	a0,1
    1c7c:	63f020ef          	jal	4aba <exit>
      exit(1);
    1c80:	4505                	li	a0,1
    1c82:	639020ef          	jal	4aba <exit>

0000000000001c86 <stacktest>:
{
    1c86:	7179                	add	sp,sp,-48
    1c88:	f406                	sd	ra,40(sp)
    1c8a:	f022                	sd	s0,32(sp)
    1c8c:	ec26                	sd	s1,24(sp)
    1c8e:	1800                	add	s0,sp,48
    1c90:	84aa                	mv	s1,a0
  pid = fork();
    1c92:	621020ef          	jal	4ab2 <fork>
  if(pid == 0) {
    1c96:	cd11                	beqz	a0,1cb2 <stacktest+0x2c>
  } else if(pid < 0){
    1c98:	02054c63          	bltz	a0,1cd0 <stacktest+0x4a>
  wait(&xstatus);
    1c9c:	fdc40513          	add	a0,s0,-36
    1ca0:	623020ef          	jal	4ac2 <wait>
  if(xstatus == -1)  // kernel killed child?
    1ca4:	fdc42503          	lw	a0,-36(s0)
    1ca8:	57fd                	li	a5,-1
    1caa:	02f50d63          	beq	a0,a5,1ce4 <stacktest+0x5e>
    exit(xstatus);
    1cae:	60d020ef          	jal	4aba <exit>

static inline uint64
r_sp()
{
  uint64 x;
  asm volatile("mv %0, sp" : "=r" (x) );
    1cb2:	870a                	mv	a4,sp
    printf("%s: stacktest: read below stack %d\n", s, *sp);
    1cb4:	77fd                	lui	a5,0xfffff
    1cb6:	97ba                	add	a5,a5,a4
    1cb8:	0007c603          	lbu	a2,0(a5) # fffffffffffff000 <base+0xffffffffffff0370>
    1cbc:	85a6                	mv	a1,s1
    1cbe:	00004517          	auipc	a0,0x4
    1cc2:	f8250513          	add	a0,a0,-126 # 5c40 <malloc+0xcb8>
    1cc6:	20e030ef          	jal	4ed4 <printf>
    exit(1);
    1cca:	4505                	li	a0,1
    1ccc:	5ef020ef          	jal	4aba <exit>
    printf("%s: fork failed\n", s);
    1cd0:	85a6                	mv	a1,s1
    1cd2:	00004517          	auipc	a0,0x4
    1cd6:	c6650513          	add	a0,a0,-922 # 5938 <malloc+0x9b0>
    1cda:	1fa030ef          	jal	4ed4 <printf>
    exit(1);
    1cde:	4505                	li	a0,1
    1ce0:	5db020ef          	jal	4aba <exit>
    exit(0);
    1ce4:	4501                	li	a0,0
    1ce6:	5d5020ef          	jal	4aba <exit>

0000000000001cea <nowrite>:
{
    1cea:	7159                	add	sp,sp,-112
    1cec:	f486                	sd	ra,104(sp)
    1cee:	f0a2                	sd	s0,96(sp)
    1cf0:	eca6                	sd	s1,88(sp)
    1cf2:	e8ca                	sd	s2,80(sp)
    1cf4:	e4ce                	sd	s3,72(sp)
    1cf6:	1880                	add	s0,sp,112
    1cf8:	89aa                	mv	s3,a0
  uint64 addrs[] = { 0, 0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
    1cfa:	00005797          	auipc	a5,0x5
    1cfe:	70678793          	add	a5,a5,1798 # 7400 <malloc+0x2478>
    1d02:	7788                	ld	a0,40(a5)
    1d04:	7b8c                	ld	a1,48(a5)
    1d06:	7f90                	ld	a2,56(a5)
    1d08:	63b4                	ld	a3,64(a5)
    1d0a:	67b8                	ld	a4,72(a5)
    1d0c:	6bbc                	ld	a5,80(a5)
    1d0e:	f8a43c23          	sd	a0,-104(s0)
    1d12:	fab43023          	sd	a1,-96(s0)
    1d16:	fac43423          	sd	a2,-88(s0)
    1d1a:	fad43823          	sd	a3,-80(s0)
    1d1e:	fae43c23          	sd	a4,-72(s0)
    1d22:	fcf43023          	sd	a5,-64(s0)
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
    1d26:	4481                	li	s1,0
    1d28:	4919                	li	s2,6
    pid = fork();
    1d2a:	589020ef          	jal	4ab2 <fork>
    if(pid == 0) {
    1d2e:	c105                	beqz	a0,1d4e <nowrite+0x64>
    } else if(pid < 0){
    1d30:	04054263          	bltz	a0,1d74 <nowrite+0x8a>
    wait(&xstatus);
    1d34:	fcc40513          	add	a0,s0,-52
    1d38:	58b020ef          	jal	4ac2 <wait>
    if(xstatus == 0){
    1d3c:	fcc42783          	lw	a5,-52(s0)
    1d40:	c7a1                	beqz	a5,1d88 <nowrite+0x9e>
  for(int ai = 0; ai < sizeof(addrs)/sizeof(addrs[0]); ai++){
    1d42:	2485                	addw	s1,s1,1
    1d44:	ff2493e3          	bne	s1,s2,1d2a <nowrite+0x40>
  exit(0);
    1d48:	4501                	li	a0,0
    1d4a:	571020ef          	jal	4aba <exit>
      volatile int *addr = (int *) addrs[ai];
    1d4e:	048e                	sll	s1,s1,0x3
    1d50:	fd048793          	add	a5,s1,-48
    1d54:	008784b3          	add	s1,a5,s0
    1d58:	fc84b603          	ld	a2,-56(s1)
      *addr = 10;
    1d5c:	47a9                	li	a5,10
    1d5e:	c21c                	sw	a5,0(a2)
      printf("%s: write to %p did not fail!\n", s, addr);
    1d60:	85ce                	mv	a1,s3
    1d62:	00004517          	auipc	a0,0x4
    1d66:	f0650513          	add	a0,a0,-250 # 5c68 <malloc+0xce0>
    1d6a:	16a030ef          	jal	4ed4 <printf>
      exit(0);
    1d6e:	4501                	li	a0,0
    1d70:	54b020ef          	jal	4aba <exit>
      printf("%s: fork failed\n", s);
    1d74:	85ce                	mv	a1,s3
    1d76:	00004517          	auipc	a0,0x4
    1d7a:	bc250513          	add	a0,a0,-1086 # 5938 <malloc+0x9b0>
    1d7e:	156030ef          	jal	4ed4 <printf>
      exit(1);
    1d82:	4505                	li	a0,1
    1d84:	537020ef          	jal	4aba <exit>
      exit(1);
    1d88:	4505                	li	a0,1
    1d8a:	531020ef          	jal	4aba <exit>

0000000000001d8e <manywrites>:
{
    1d8e:	711d                	add	sp,sp,-96
    1d90:	ec86                	sd	ra,88(sp)
    1d92:	e8a2                	sd	s0,80(sp)
    1d94:	e4a6                	sd	s1,72(sp)
    1d96:	e0ca                	sd	s2,64(sp)
    1d98:	fc4e                	sd	s3,56(sp)
    1d9a:	f852                	sd	s4,48(sp)
    1d9c:	f456                	sd	s5,40(sp)
    1d9e:	f05a                	sd	s6,32(sp)
    1da0:	ec5e                	sd	s7,24(sp)
    1da2:	1080                	add	s0,sp,96
    1da4:	8aaa                	mv	s5,a0
  for(int ci = 0; ci < nchildren; ci++){
    1da6:	4981                	li	s3,0
    1da8:	4911                	li	s2,4
    int pid = fork();
    1daa:	509020ef          	jal	4ab2 <fork>
    1dae:	84aa                	mv	s1,a0
    if(pid < 0){
    1db0:	02054563          	bltz	a0,1dda <manywrites+0x4c>
    if(pid == 0){
    1db4:	cd05                	beqz	a0,1dec <manywrites+0x5e>
  for(int ci = 0; ci < nchildren; ci++){
    1db6:	2985                	addw	s3,s3,1
    1db8:	ff2999e3          	bne	s3,s2,1daa <manywrites+0x1c>
    1dbc:	4491                	li	s1,4
    int st = 0;
    1dbe:	fa042423          	sw	zero,-88(s0)
    wait(&st);
    1dc2:	fa840513          	add	a0,s0,-88
    1dc6:	4fd020ef          	jal	4ac2 <wait>
    if(st != 0)
    1dca:	fa842503          	lw	a0,-88(s0)
    1dce:	e169                	bnez	a0,1e90 <manywrites+0x102>
  for(int ci = 0; ci < nchildren; ci++){
    1dd0:	34fd                	addw	s1,s1,-1
    1dd2:	f4f5                	bnez	s1,1dbe <manywrites+0x30>
  exit(0);
    1dd4:	4501                	li	a0,0
    1dd6:	4e5020ef          	jal	4aba <exit>
      printf("fork failed\n");
    1dda:	00005517          	auipc	a0,0x5
    1dde:	0ce50513          	add	a0,a0,206 # 6ea8 <malloc+0x1f20>
    1de2:	0f2030ef          	jal	4ed4 <printf>
      exit(1);
    1de6:	4505                	li	a0,1
    1de8:	4d3020ef          	jal	4aba <exit>
      name[0] = 'b';
    1dec:	06200793          	li	a5,98
    1df0:	faf40423          	sb	a5,-88(s0)
      name[1] = 'a' + ci;
    1df4:	0619879b          	addw	a5,s3,97
    1df8:	faf404a3          	sb	a5,-87(s0)
      name[2] = '\0';
    1dfc:	fa040523          	sb	zero,-86(s0)
      unlink(name);
    1e00:	fa840513          	add	a0,s0,-88
    1e04:	507020ef          	jal	4b0a <unlink>
    1e08:	4bf9                	li	s7,30
          int cc = write(fd, buf, sz);
    1e0a:	0000ab17          	auipc	s6,0xa
    1e0e:	e6eb0b13          	add	s6,s6,-402 # bc78 <buf>
        for(int i = 0; i < ci+1; i++){
    1e12:	8a26                	mv	s4,s1
    1e14:	0209c863          	bltz	s3,1e44 <manywrites+0xb6>
          int fd = open(name, O_CREATE | O_RDWR);
    1e18:	20200593          	li	a1,514
    1e1c:	fa840513          	add	a0,s0,-88
    1e20:	4db020ef          	jal	4afa <open>
    1e24:	892a                	mv	s2,a0
          if(fd < 0){
    1e26:	02054d63          	bltz	a0,1e60 <manywrites+0xd2>
          int cc = write(fd, buf, sz);
    1e2a:	660d                	lui	a2,0x3
    1e2c:	85da                	mv	a1,s6
    1e2e:	4ad020ef          	jal	4ada <write>
          if(cc != sz){
    1e32:	678d                	lui	a5,0x3
    1e34:	04f51263          	bne	a0,a5,1e78 <manywrites+0xea>
          close(fd);
    1e38:	854a                	mv	a0,s2
    1e3a:	4a9020ef          	jal	4ae2 <close>
        for(int i = 0; i < ci+1; i++){
    1e3e:	2a05                	addw	s4,s4,1
    1e40:	fd49dce3          	bge	s3,s4,1e18 <manywrites+0x8a>
        unlink(name);
    1e44:	fa840513          	add	a0,s0,-88
    1e48:	4c3020ef          	jal	4b0a <unlink>
      for(int iters = 0; iters < howmany; iters++){
    1e4c:	3bfd                	addw	s7,s7,-1
    1e4e:	fc0b92e3          	bnez	s7,1e12 <manywrites+0x84>
      unlink(name);
    1e52:	fa840513          	add	a0,s0,-88
    1e56:	4b5020ef          	jal	4b0a <unlink>
      exit(0);
    1e5a:	4501                	li	a0,0
    1e5c:	45f020ef          	jal	4aba <exit>
            printf("%s: cannot create %s\n", s, name);
    1e60:	fa840613          	add	a2,s0,-88
    1e64:	85d6                	mv	a1,s5
    1e66:	00004517          	auipc	a0,0x4
    1e6a:	e2250513          	add	a0,a0,-478 # 5c88 <malloc+0xd00>
    1e6e:	066030ef          	jal	4ed4 <printf>
            exit(1);
    1e72:	4505                	li	a0,1
    1e74:	447020ef          	jal	4aba <exit>
            printf("%s: write(%d) ret %d\n", s, sz, cc);
    1e78:	86aa                	mv	a3,a0
    1e7a:	660d                	lui	a2,0x3
    1e7c:	85d6                	mv	a1,s5
    1e7e:	00003517          	auipc	a0,0x3
    1e82:	2fa50513          	add	a0,a0,762 # 5178 <malloc+0x1f0>
    1e86:	04e030ef          	jal	4ed4 <printf>
            exit(1);
    1e8a:	4505                	li	a0,1
    1e8c:	42f020ef          	jal	4aba <exit>
      exit(st);
    1e90:	42b020ef          	jal	4aba <exit>

0000000000001e94 <copyinstr3>:
{
    1e94:	7179                	add	sp,sp,-48
    1e96:	f406                	sd	ra,40(sp)
    1e98:	f022                	sd	s0,32(sp)
    1e9a:	ec26                	sd	s1,24(sp)
    1e9c:	1800                	add	s0,sp,48
  sbrk(8192);
    1e9e:	6509                	lui	a0,0x2
    1ea0:	4a3020ef          	jal	4b42 <sbrk>
  uint64 top = (uint64) sbrk(0);
    1ea4:	4501                	li	a0,0
    1ea6:	49d020ef          	jal	4b42 <sbrk>
  if((top % PGSIZE) != 0){
    1eaa:	03451793          	sll	a5,a0,0x34
    1eae:	e7bd                	bnez	a5,1f1c <copyinstr3+0x88>
  top = (uint64) sbrk(0);
    1eb0:	4501                	li	a0,0
    1eb2:	491020ef          	jal	4b42 <sbrk>
  if(top % PGSIZE){
    1eb6:	03451793          	sll	a5,a0,0x34
    1eba:	ebad                	bnez	a5,1f2c <copyinstr3+0x98>
  char *b = (char *) (top - 1);
    1ebc:	fff50493          	add	s1,a0,-1 # 1fff <rwsbrk+0x67>
  *b = 'x';
    1ec0:	07800793          	li	a5,120
    1ec4:	fef50fa3          	sb	a5,-1(a0)
  int ret = unlink(b);
    1ec8:	8526                	mv	a0,s1
    1eca:	441020ef          	jal	4b0a <unlink>
  if(ret != -1){
    1ece:	57fd                	li	a5,-1
    1ed0:	06f51763          	bne	a0,a5,1f3e <copyinstr3+0xaa>
  int fd = open(b, O_CREATE | O_WRONLY);
    1ed4:	20100593          	li	a1,513
    1ed8:	8526                	mv	a0,s1
    1eda:	421020ef          	jal	4afa <open>
  if(fd != -1){
    1ede:	57fd                	li	a5,-1
    1ee0:	06f51a63          	bne	a0,a5,1f54 <copyinstr3+0xc0>
  ret = link(b, b);
    1ee4:	85a6                	mv	a1,s1
    1ee6:	8526                	mv	a0,s1
    1ee8:	433020ef          	jal	4b1a <link>
  if(ret != -1){
    1eec:	57fd                	li	a5,-1
    1eee:	06f51e63          	bne	a0,a5,1f6a <copyinstr3+0xd6>
  char *args[] = { "xx", 0 };
    1ef2:	00005797          	auipc	a5,0x5
    1ef6:	a9678793          	add	a5,a5,-1386 # 6988 <malloc+0x1a00>
    1efa:	fcf43823          	sd	a5,-48(s0)
    1efe:	fc043c23          	sd	zero,-40(s0)
  ret = exec(b, args);
    1f02:	fd040593          	add	a1,s0,-48
    1f06:	8526                	mv	a0,s1
    1f08:	3eb020ef          	jal	4af2 <exec>
  if(ret != -1){
    1f0c:	57fd                	li	a5,-1
    1f0e:	06f51a63          	bne	a0,a5,1f82 <copyinstr3+0xee>
}
    1f12:	70a2                	ld	ra,40(sp)
    1f14:	7402                	ld	s0,32(sp)
    1f16:	64e2                	ld	s1,24(sp)
    1f18:	6145                	add	sp,sp,48
    1f1a:	8082                	ret
    sbrk(PGSIZE - (top % PGSIZE));
    1f1c:	0347d513          	srl	a0,a5,0x34
    1f20:	6785                	lui	a5,0x1
    1f22:	40a7853b          	subw	a0,a5,a0
    1f26:	41d020ef          	jal	4b42 <sbrk>
    1f2a:	b759                	j	1eb0 <copyinstr3+0x1c>
    printf("oops\n");
    1f2c:	00004517          	auipc	a0,0x4
    1f30:	d7450513          	add	a0,a0,-652 # 5ca0 <malloc+0xd18>
    1f34:	7a1020ef          	jal	4ed4 <printf>
    exit(1);
    1f38:	4505                	li	a0,1
    1f3a:	381020ef          	jal	4aba <exit>
    printf("unlink(%s) returned %d, not -1\n", b, ret);
    1f3e:	862a                	mv	a2,a0
    1f40:	85a6                	mv	a1,s1
    1f42:	00004517          	auipc	a0,0x4
    1f46:	91650513          	add	a0,a0,-1770 # 5858 <malloc+0x8d0>
    1f4a:	78b020ef          	jal	4ed4 <printf>
    exit(1);
    1f4e:	4505                	li	a0,1
    1f50:	36b020ef          	jal	4aba <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    1f54:	862a                	mv	a2,a0
    1f56:	85a6                	mv	a1,s1
    1f58:	00004517          	auipc	a0,0x4
    1f5c:	92050513          	add	a0,a0,-1760 # 5878 <malloc+0x8f0>
    1f60:	775020ef          	jal	4ed4 <printf>
    exit(1);
    1f64:	4505                	li	a0,1
    1f66:	355020ef          	jal	4aba <exit>
    printf("link(%s, %s) returned %d, not -1\n", b, b, ret);
    1f6a:	86aa                	mv	a3,a0
    1f6c:	8626                	mv	a2,s1
    1f6e:	85a6                	mv	a1,s1
    1f70:	00004517          	auipc	a0,0x4
    1f74:	92850513          	add	a0,a0,-1752 # 5898 <malloc+0x910>
    1f78:	75d020ef          	jal	4ed4 <printf>
    exit(1);
    1f7c:	4505                	li	a0,1
    1f7e:	33d020ef          	jal	4aba <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    1f82:	567d                	li	a2,-1
    1f84:	85a6                	mv	a1,s1
    1f86:	00004517          	auipc	a0,0x4
    1f8a:	93a50513          	add	a0,a0,-1734 # 58c0 <malloc+0x938>
    1f8e:	747020ef          	jal	4ed4 <printf>
    exit(1);
    1f92:	4505                	li	a0,1
    1f94:	327020ef          	jal	4aba <exit>

0000000000001f98 <rwsbrk>:
{
    1f98:	1101                	add	sp,sp,-32
    1f9a:	ec06                	sd	ra,24(sp)
    1f9c:	e822                	sd	s0,16(sp)
    1f9e:	e426                	sd	s1,8(sp)
    1fa0:	e04a                	sd	s2,0(sp)
    1fa2:	1000                	add	s0,sp,32
  uint64 a = (uint64) sbrk(8192);
    1fa4:	6509                	lui	a0,0x2
    1fa6:	39d020ef          	jal	4b42 <sbrk>
  if(a == 0xffffffffffffffffLL) {
    1faa:	57fd                	li	a5,-1
    1fac:	04f50863          	beq	a0,a5,1ffc <rwsbrk+0x64>
    1fb0:	84aa                	mv	s1,a0
  if ((uint64) sbrk(-8192) ==  0xffffffffffffffffLL) {
    1fb2:	7579                	lui	a0,0xffffe
    1fb4:	38f020ef          	jal	4b42 <sbrk>
    1fb8:	57fd                	li	a5,-1
    1fba:	04f50a63          	beq	a0,a5,200e <rwsbrk+0x76>
  fd = open("rwsbrk", O_CREATE|O_WRONLY);
    1fbe:	20100593          	li	a1,513
    1fc2:	00004517          	auipc	a0,0x4
    1fc6:	d1e50513          	add	a0,a0,-738 # 5ce0 <malloc+0xd58>
    1fca:	331020ef          	jal	4afa <open>
    1fce:	892a                	mv	s2,a0
  if(fd < 0){
    1fd0:	04054863          	bltz	a0,2020 <rwsbrk+0x88>
  n = write(fd, (void*)(a+4096), 1024);
    1fd4:	6785                	lui	a5,0x1
    1fd6:	94be                	add	s1,s1,a5
    1fd8:	40000613          	li	a2,1024
    1fdc:	85a6                	mv	a1,s1
    1fde:	2fd020ef          	jal	4ada <write>
    1fe2:	862a                	mv	a2,a0
  if(n >= 0){
    1fe4:	04054763          	bltz	a0,2032 <rwsbrk+0x9a>
    printf("write(fd, %p, 1024) returned %d, not -1\n", (void*)a+4096, n);
    1fe8:	85a6                	mv	a1,s1
    1fea:	00004517          	auipc	a0,0x4
    1fee:	d1650513          	add	a0,a0,-746 # 5d00 <malloc+0xd78>
    1ff2:	6e3020ef          	jal	4ed4 <printf>
    exit(1);
    1ff6:	4505                	li	a0,1
    1ff8:	2c3020ef          	jal	4aba <exit>
    printf("sbrk(rwsbrk) failed\n");
    1ffc:	00004517          	auipc	a0,0x4
    2000:	cac50513          	add	a0,a0,-852 # 5ca8 <malloc+0xd20>
    2004:	6d1020ef          	jal	4ed4 <printf>
    exit(1);
    2008:	4505                	li	a0,1
    200a:	2b1020ef          	jal	4aba <exit>
    printf("sbrk(rwsbrk) shrink failed\n");
    200e:	00004517          	auipc	a0,0x4
    2012:	cb250513          	add	a0,a0,-846 # 5cc0 <malloc+0xd38>
    2016:	6bf020ef          	jal	4ed4 <printf>
    exit(1);
    201a:	4505                	li	a0,1
    201c:	29f020ef          	jal	4aba <exit>
    printf("open(rwsbrk) failed\n");
    2020:	00004517          	auipc	a0,0x4
    2024:	cc850513          	add	a0,a0,-824 # 5ce8 <malloc+0xd60>
    2028:	6ad020ef          	jal	4ed4 <printf>
    exit(1);
    202c:	4505                	li	a0,1
    202e:	28d020ef          	jal	4aba <exit>
  close(fd);
    2032:	854a                	mv	a0,s2
    2034:	2af020ef          	jal	4ae2 <close>
  unlink("rwsbrk");
    2038:	00004517          	auipc	a0,0x4
    203c:	ca850513          	add	a0,a0,-856 # 5ce0 <malloc+0xd58>
    2040:	2cb020ef          	jal	4b0a <unlink>
  fd = open("README", O_RDONLY);
    2044:	4581                	li	a1,0
    2046:	00003517          	auipc	a0,0x3
    204a:	23a50513          	add	a0,a0,570 # 5280 <malloc+0x2f8>
    204e:	2ad020ef          	jal	4afa <open>
    2052:	892a                	mv	s2,a0
  if(fd < 0){
    2054:	02054363          	bltz	a0,207a <rwsbrk+0xe2>
  n = read(fd, (void*)(a+4096), 10);
    2058:	4629                	li	a2,10
    205a:	85a6                	mv	a1,s1
    205c:	277020ef          	jal	4ad2 <read>
    2060:	862a                	mv	a2,a0
  if(n >= 0){
    2062:	02054563          	bltz	a0,208c <rwsbrk+0xf4>
    printf("read(fd, %p, 10) returned %d, not -1\n", (void*)a+4096, n);
    2066:	85a6                	mv	a1,s1
    2068:	00004517          	auipc	a0,0x4
    206c:	cc850513          	add	a0,a0,-824 # 5d30 <malloc+0xda8>
    2070:	665020ef          	jal	4ed4 <printf>
    exit(1);
    2074:	4505                	li	a0,1
    2076:	245020ef          	jal	4aba <exit>
    printf("open(rwsbrk) failed\n");
    207a:	00004517          	auipc	a0,0x4
    207e:	c6e50513          	add	a0,a0,-914 # 5ce8 <malloc+0xd60>
    2082:	653020ef          	jal	4ed4 <printf>
    exit(1);
    2086:	4505                	li	a0,1
    2088:	233020ef          	jal	4aba <exit>
  close(fd);
    208c:	854a                	mv	a0,s2
    208e:	255020ef          	jal	4ae2 <close>
  exit(0);
    2092:	4501                	li	a0,0
    2094:	227020ef          	jal	4aba <exit>

0000000000002098 <sbrkbasic>:
{
    2098:	7139                	add	sp,sp,-64
    209a:	fc06                	sd	ra,56(sp)
    209c:	f822                	sd	s0,48(sp)
    209e:	f426                	sd	s1,40(sp)
    20a0:	f04a                	sd	s2,32(sp)
    20a2:	ec4e                	sd	s3,24(sp)
    20a4:	e852                	sd	s4,16(sp)
    20a6:	0080                	add	s0,sp,64
    20a8:	8a2a                	mv	s4,a0
  pid = fork();
    20aa:	209020ef          	jal	4ab2 <fork>
  if(pid < 0){
    20ae:	02054863          	bltz	a0,20de <sbrkbasic+0x46>
  if(pid == 0){
    20b2:	e131                	bnez	a0,20f6 <sbrkbasic+0x5e>
    a = sbrk(TOOMUCH);
    20b4:	40000537          	lui	a0,0x40000
    20b8:	28b020ef          	jal	4b42 <sbrk>
    if(a == (char*)0xffffffffffffffffL){
    20bc:	57fd                	li	a5,-1
    20be:	02f50963          	beq	a0,a5,20f0 <sbrkbasic+0x58>
    for(b = a; b < a+TOOMUCH; b += 4096){
    20c2:	400007b7          	lui	a5,0x40000
    20c6:	97aa                	add	a5,a5,a0
      *b = 99;
    20c8:	06300693          	li	a3,99
    for(b = a; b < a+TOOMUCH; b += 4096){
    20cc:	6705                	lui	a4,0x1
      *b = 99;
    20ce:	00d50023          	sb	a3,0(a0) # 40000000 <base+0x3fff1370>
    for(b = a; b < a+TOOMUCH; b += 4096){
    20d2:	953a                	add	a0,a0,a4
    20d4:	fef51de3          	bne	a0,a5,20ce <sbrkbasic+0x36>
    exit(1);
    20d8:	4505                	li	a0,1
    20da:	1e1020ef          	jal	4aba <exit>
    printf("fork failed in sbrkbasic\n");
    20de:	00004517          	auipc	a0,0x4
    20e2:	c7a50513          	add	a0,a0,-902 # 5d58 <malloc+0xdd0>
    20e6:	5ef020ef          	jal	4ed4 <printf>
    exit(1);
    20ea:	4505                	li	a0,1
    20ec:	1cf020ef          	jal	4aba <exit>
      exit(0);
    20f0:	4501                	li	a0,0
    20f2:	1c9020ef          	jal	4aba <exit>
  wait(&xstatus);
    20f6:	fcc40513          	add	a0,s0,-52
    20fa:	1c9020ef          	jal	4ac2 <wait>
  if(xstatus == 1){
    20fe:	fcc42703          	lw	a4,-52(s0)
    2102:	4785                	li	a5,1
    2104:	00f70b63          	beq	a4,a5,211a <sbrkbasic+0x82>
  a = sbrk(0);
    2108:	4501                	li	a0,0
    210a:	239020ef          	jal	4b42 <sbrk>
    210e:	84aa                	mv	s1,a0
  for(i = 0; i < 5000; i++){
    2110:	4901                	li	s2,0
    2112:	6985                	lui	s3,0x1
    2114:	38898993          	add	s3,s3,904 # 1388 <exectest+0x5a>
    2118:	a821                	j	2130 <sbrkbasic+0x98>
    printf("%s: too much memory allocated!\n", s);
    211a:	85d2                	mv	a1,s4
    211c:	00004517          	auipc	a0,0x4
    2120:	c5c50513          	add	a0,a0,-932 # 5d78 <malloc+0xdf0>
    2124:	5b1020ef          	jal	4ed4 <printf>
    exit(1);
    2128:	4505                	li	a0,1
    212a:	191020ef          	jal	4aba <exit>
    a = b + 1;
    212e:	84be                	mv	s1,a5
    b = sbrk(1);
    2130:	4505                	li	a0,1
    2132:	211020ef          	jal	4b42 <sbrk>
    if(b != a){
    2136:	04951263          	bne	a0,s1,217a <sbrkbasic+0xe2>
    *b = 1;
    213a:	4785                	li	a5,1
    213c:	00f48023          	sb	a5,0(s1)
    a = b + 1;
    2140:	00148793          	add	a5,s1,1
  for(i = 0; i < 5000; i++){
    2144:	2905                	addw	s2,s2,1
    2146:	ff3914e3          	bne	s2,s3,212e <sbrkbasic+0x96>
  pid = fork();
    214a:	169020ef          	jal	4ab2 <fork>
    214e:	892a                	mv	s2,a0
  if(pid < 0){
    2150:	04054263          	bltz	a0,2194 <sbrkbasic+0xfc>
  c = sbrk(1);
    2154:	4505                	li	a0,1
    2156:	1ed020ef          	jal	4b42 <sbrk>
  c = sbrk(1);
    215a:	4505                	li	a0,1
    215c:	1e7020ef          	jal	4b42 <sbrk>
  if(c != a + 1){
    2160:	0489                	add	s1,s1,2
    2162:	04a48363          	beq	s1,a0,21a8 <sbrkbasic+0x110>
    printf("%s: sbrk test failed post-fork\n", s);
    2166:	85d2                	mv	a1,s4
    2168:	00004517          	auipc	a0,0x4
    216c:	c7050513          	add	a0,a0,-912 # 5dd8 <malloc+0xe50>
    2170:	565020ef          	jal	4ed4 <printf>
    exit(1);
    2174:	4505                	li	a0,1
    2176:	145020ef          	jal	4aba <exit>
      printf("%s: sbrk test failed %d %p %p\n", s, i, a, b);
    217a:	872a                	mv	a4,a0
    217c:	86a6                	mv	a3,s1
    217e:	864a                	mv	a2,s2
    2180:	85d2                	mv	a1,s4
    2182:	00004517          	auipc	a0,0x4
    2186:	c1650513          	add	a0,a0,-1002 # 5d98 <malloc+0xe10>
    218a:	54b020ef          	jal	4ed4 <printf>
      exit(1);
    218e:	4505                	li	a0,1
    2190:	12b020ef          	jal	4aba <exit>
    printf("%s: sbrk test fork failed\n", s);
    2194:	85d2                	mv	a1,s4
    2196:	00004517          	auipc	a0,0x4
    219a:	c2250513          	add	a0,a0,-990 # 5db8 <malloc+0xe30>
    219e:	537020ef          	jal	4ed4 <printf>
    exit(1);
    21a2:	4505                	li	a0,1
    21a4:	117020ef          	jal	4aba <exit>
  if(pid == 0)
    21a8:	00091563          	bnez	s2,21b2 <sbrkbasic+0x11a>
    exit(0);
    21ac:	4501                	li	a0,0
    21ae:	10d020ef          	jal	4aba <exit>
  wait(&xstatus);
    21b2:	fcc40513          	add	a0,s0,-52
    21b6:	10d020ef          	jal	4ac2 <wait>
  exit(xstatus);
    21ba:	fcc42503          	lw	a0,-52(s0)
    21be:	0fd020ef          	jal	4aba <exit>

00000000000021c2 <sbrkmuch>:
{
    21c2:	7179                	add	sp,sp,-48
    21c4:	f406                	sd	ra,40(sp)
    21c6:	f022                	sd	s0,32(sp)
    21c8:	ec26                	sd	s1,24(sp)
    21ca:	e84a                	sd	s2,16(sp)
    21cc:	e44e                	sd	s3,8(sp)
    21ce:	e052                	sd	s4,0(sp)
    21d0:	1800                	add	s0,sp,48
    21d2:	89aa                	mv	s3,a0
  oldbrk = sbrk(0);
    21d4:	4501                	li	a0,0
    21d6:	16d020ef          	jal	4b42 <sbrk>
    21da:	892a                	mv	s2,a0
  a = sbrk(0);
    21dc:	4501                	li	a0,0
    21de:	165020ef          	jal	4b42 <sbrk>
    21e2:	84aa                	mv	s1,a0
  p = sbrk(amt);
    21e4:	06400537          	lui	a0,0x6400
    21e8:	9d05                	subw	a0,a0,s1
    21ea:	159020ef          	jal	4b42 <sbrk>
  if (p != a) {
    21ee:	0aa49463          	bne	s1,a0,2296 <sbrkmuch+0xd4>
  char *eee = sbrk(0);
    21f2:	4501                	li	a0,0
    21f4:	14f020ef          	jal	4b42 <sbrk>
    21f8:	87aa                	mv	a5,a0
  for(char *pp = a; pp < eee; pp += 4096)
    21fa:	00a4f963          	bgeu	s1,a0,220c <sbrkmuch+0x4a>
    *pp = 1;
    21fe:	4685                	li	a3,1
  for(char *pp = a; pp < eee; pp += 4096)
    2200:	6705                	lui	a4,0x1
    *pp = 1;
    2202:	00d48023          	sb	a3,0(s1)
  for(char *pp = a; pp < eee; pp += 4096)
    2206:	94ba                	add	s1,s1,a4
    2208:	fef4ede3          	bltu	s1,a5,2202 <sbrkmuch+0x40>
  *lastaddr = 99;
    220c:	064007b7          	lui	a5,0x6400
    2210:	06300713          	li	a4,99
    2214:	fee78fa3          	sb	a4,-1(a5) # 63fffff <base+0x63f136f>
  a = sbrk(0);
    2218:	4501                	li	a0,0
    221a:	129020ef          	jal	4b42 <sbrk>
    221e:	84aa                	mv	s1,a0
  c = sbrk(-PGSIZE);
    2220:	757d                	lui	a0,0xfffff
    2222:	121020ef          	jal	4b42 <sbrk>
  if(c == (char*)0xffffffffffffffffL){
    2226:	57fd                	li	a5,-1
    2228:	08f50163          	beq	a0,a5,22aa <sbrkmuch+0xe8>
  c = sbrk(0);
    222c:	4501                	li	a0,0
    222e:	115020ef          	jal	4b42 <sbrk>
  if(c != a - PGSIZE){
    2232:	77fd                	lui	a5,0xfffff
    2234:	97a6                	add	a5,a5,s1
    2236:	08f51463          	bne	a0,a5,22be <sbrkmuch+0xfc>
  a = sbrk(0);
    223a:	4501                	li	a0,0
    223c:	107020ef          	jal	4b42 <sbrk>
    2240:	84aa                	mv	s1,a0
  c = sbrk(PGSIZE);
    2242:	6505                	lui	a0,0x1
    2244:	0ff020ef          	jal	4b42 <sbrk>
    2248:	8a2a                	mv	s4,a0
  if(c != a || sbrk(0) != a + PGSIZE){
    224a:	08a49663          	bne	s1,a0,22d6 <sbrkmuch+0x114>
    224e:	4501                	li	a0,0
    2250:	0f3020ef          	jal	4b42 <sbrk>
    2254:	6785                	lui	a5,0x1
    2256:	97a6                	add	a5,a5,s1
    2258:	06f51f63          	bne	a0,a5,22d6 <sbrkmuch+0x114>
  if(*lastaddr == 99){
    225c:	064007b7          	lui	a5,0x6400
    2260:	fff7c703          	lbu	a4,-1(a5) # 63fffff <base+0x63f136f>
    2264:	06300793          	li	a5,99
    2268:	08f70363          	beq	a4,a5,22ee <sbrkmuch+0x12c>
  a = sbrk(0);
    226c:	4501                	li	a0,0
    226e:	0d5020ef          	jal	4b42 <sbrk>
    2272:	84aa                	mv	s1,a0
  c = sbrk(-(sbrk(0) - oldbrk));
    2274:	4501                	li	a0,0
    2276:	0cd020ef          	jal	4b42 <sbrk>
    227a:	40a9053b          	subw	a0,s2,a0
    227e:	0c5020ef          	jal	4b42 <sbrk>
  if(c != a){
    2282:	08a49063          	bne	s1,a0,2302 <sbrkmuch+0x140>
}
    2286:	70a2                	ld	ra,40(sp)
    2288:	7402                	ld	s0,32(sp)
    228a:	64e2                	ld	s1,24(sp)
    228c:	6942                	ld	s2,16(sp)
    228e:	69a2                	ld	s3,8(sp)
    2290:	6a02                	ld	s4,0(sp)
    2292:	6145                	add	sp,sp,48
    2294:	8082                	ret
    printf("%s: sbrk test failed to grow big address space; enough phys mem?\n", s);
    2296:	85ce                	mv	a1,s3
    2298:	00004517          	auipc	a0,0x4
    229c:	b6050513          	add	a0,a0,-1184 # 5df8 <malloc+0xe70>
    22a0:	435020ef          	jal	4ed4 <printf>
    exit(1);
    22a4:	4505                	li	a0,1
    22a6:	015020ef          	jal	4aba <exit>
    printf("%s: sbrk could not deallocate\n", s);
    22aa:	85ce                	mv	a1,s3
    22ac:	00004517          	auipc	a0,0x4
    22b0:	b9450513          	add	a0,a0,-1132 # 5e40 <malloc+0xeb8>
    22b4:	421020ef          	jal	4ed4 <printf>
    exit(1);
    22b8:	4505                	li	a0,1
    22ba:	001020ef          	jal	4aba <exit>
    printf("%s: sbrk deallocation produced wrong address, a %p c %p\n", s, a, c);
    22be:	86aa                	mv	a3,a0
    22c0:	8626                	mv	a2,s1
    22c2:	85ce                	mv	a1,s3
    22c4:	00004517          	auipc	a0,0x4
    22c8:	b9c50513          	add	a0,a0,-1124 # 5e60 <malloc+0xed8>
    22cc:	409020ef          	jal	4ed4 <printf>
    exit(1);
    22d0:	4505                	li	a0,1
    22d2:	7e8020ef          	jal	4aba <exit>
    printf("%s: sbrk re-allocation failed, a %p c %p\n", s, a, c);
    22d6:	86d2                	mv	a3,s4
    22d8:	8626                	mv	a2,s1
    22da:	85ce                	mv	a1,s3
    22dc:	00004517          	auipc	a0,0x4
    22e0:	bc450513          	add	a0,a0,-1084 # 5ea0 <malloc+0xf18>
    22e4:	3f1020ef          	jal	4ed4 <printf>
    exit(1);
    22e8:	4505                	li	a0,1
    22ea:	7d0020ef          	jal	4aba <exit>
    printf("%s: sbrk de-allocation didn't really deallocate\n", s);
    22ee:	85ce                	mv	a1,s3
    22f0:	00004517          	auipc	a0,0x4
    22f4:	be050513          	add	a0,a0,-1056 # 5ed0 <malloc+0xf48>
    22f8:	3dd020ef          	jal	4ed4 <printf>
    exit(1);
    22fc:	4505                	li	a0,1
    22fe:	7bc020ef          	jal	4aba <exit>
    printf("%s: sbrk downsize failed, a %p c %p\n", s, a, c);
    2302:	86aa                	mv	a3,a0
    2304:	8626                	mv	a2,s1
    2306:	85ce                	mv	a1,s3
    2308:	00004517          	auipc	a0,0x4
    230c:	c0050513          	add	a0,a0,-1024 # 5f08 <malloc+0xf80>
    2310:	3c5020ef          	jal	4ed4 <printf>
    exit(1);
    2314:	4505                	li	a0,1
    2316:	7a4020ef          	jal	4aba <exit>

000000000000231a <sbrkarg>:
{
    231a:	7179                	add	sp,sp,-48
    231c:	f406                	sd	ra,40(sp)
    231e:	f022                	sd	s0,32(sp)
    2320:	ec26                	sd	s1,24(sp)
    2322:	e84a                	sd	s2,16(sp)
    2324:	e44e                	sd	s3,8(sp)
    2326:	1800                	add	s0,sp,48
    2328:	89aa                	mv	s3,a0
  a = sbrk(PGSIZE);
    232a:	6505                	lui	a0,0x1
    232c:	017020ef          	jal	4b42 <sbrk>
    2330:	892a                	mv	s2,a0
  fd = open("sbrk", O_CREATE|O_WRONLY);
    2332:	20100593          	li	a1,513
    2336:	00004517          	auipc	a0,0x4
    233a:	bfa50513          	add	a0,a0,-1030 # 5f30 <malloc+0xfa8>
    233e:	7bc020ef          	jal	4afa <open>
    2342:	84aa                	mv	s1,a0
  unlink("sbrk");
    2344:	00004517          	auipc	a0,0x4
    2348:	bec50513          	add	a0,a0,-1044 # 5f30 <malloc+0xfa8>
    234c:	7be020ef          	jal	4b0a <unlink>
  if(fd < 0)  {
    2350:	0204c963          	bltz	s1,2382 <sbrkarg+0x68>
  if ((n = write(fd, a, PGSIZE)) < 0) {
    2354:	6605                	lui	a2,0x1
    2356:	85ca                	mv	a1,s2
    2358:	8526                	mv	a0,s1
    235a:	780020ef          	jal	4ada <write>
    235e:	02054c63          	bltz	a0,2396 <sbrkarg+0x7c>
  close(fd);
    2362:	8526                	mv	a0,s1
    2364:	77e020ef          	jal	4ae2 <close>
  a = sbrk(PGSIZE);
    2368:	6505                	lui	a0,0x1
    236a:	7d8020ef          	jal	4b42 <sbrk>
  if(pipe((int *) a) != 0){
    236e:	75c020ef          	jal	4aca <pipe>
    2372:	ed05                	bnez	a0,23aa <sbrkarg+0x90>
}
    2374:	70a2                	ld	ra,40(sp)
    2376:	7402                	ld	s0,32(sp)
    2378:	64e2                	ld	s1,24(sp)
    237a:	6942                	ld	s2,16(sp)
    237c:	69a2                	ld	s3,8(sp)
    237e:	6145                	add	sp,sp,48
    2380:	8082                	ret
    printf("%s: open sbrk failed\n", s);
    2382:	85ce                	mv	a1,s3
    2384:	00004517          	auipc	a0,0x4
    2388:	bb450513          	add	a0,a0,-1100 # 5f38 <malloc+0xfb0>
    238c:	349020ef          	jal	4ed4 <printf>
    exit(1);
    2390:	4505                	li	a0,1
    2392:	728020ef          	jal	4aba <exit>
    printf("%s: write sbrk failed\n", s);
    2396:	85ce                	mv	a1,s3
    2398:	00004517          	auipc	a0,0x4
    239c:	bb850513          	add	a0,a0,-1096 # 5f50 <malloc+0xfc8>
    23a0:	335020ef          	jal	4ed4 <printf>
    exit(1);
    23a4:	4505                	li	a0,1
    23a6:	714020ef          	jal	4aba <exit>
    printf("%s: pipe() failed\n", s);
    23aa:	85ce                	mv	a1,s3
    23ac:	00003517          	auipc	a0,0x3
    23b0:	69450513          	add	a0,a0,1684 # 5a40 <malloc+0xab8>
    23b4:	321020ef          	jal	4ed4 <printf>
    exit(1);
    23b8:	4505                	li	a0,1
    23ba:	700020ef          	jal	4aba <exit>

00000000000023be <argptest>:
{
    23be:	1101                	add	sp,sp,-32
    23c0:	ec06                	sd	ra,24(sp)
    23c2:	e822                	sd	s0,16(sp)
    23c4:	e426                	sd	s1,8(sp)
    23c6:	e04a                	sd	s2,0(sp)
    23c8:	1000                	add	s0,sp,32
    23ca:	892a                	mv	s2,a0
  fd = open("init", O_RDONLY);
    23cc:	4581                	li	a1,0
    23ce:	00004517          	auipc	a0,0x4
    23d2:	b9a50513          	add	a0,a0,-1126 # 5f68 <malloc+0xfe0>
    23d6:	724020ef          	jal	4afa <open>
  if (fd < 0) {
    23da:	02054563          	bltz	a0,2404 <argptest+0x46>
    23de:	84aa                	mv	s1,a0
  read(fd, sbrk(0) - 1, -1);
    23e0:	4501                	li	a0,0
    23e2:	760020ef          	jal	4b42 <sbrk>
    23e6:	567d                	li	a2,-1
    23e8:	fff50593          	add	a1,a0,-1
    23ec:	8526                	mv	a0,s1
    23ee:	6e4020ef          	jal	4ad2 <read>
  close(fd);
    23f2:	8526                	mv	a0,s1
    23f4:	6ee020ef          	jal	4ae2 <close>
}
    23f8:	60e2                	ld	ra,24(sp)
    23fa:	6442                	ld	s0,16(sp)
    23fc:	64a2                	ld	s1,8(sp)
    23fe:	6902                	ld	s2,0(sp)
    2400:	6105                	add	sp,sp,32
    2402:	8082                	ret
    printf("%s: open failed\n", s);
    2404:	85ca                	mv	a1,s2
    2406:	00003517          	auipc	a0,0x3
    240a:	54a50513          	add	a0,a0,1354 # 5950 <malloc+0x9c8>
    240e:	2c7020ef          	jal	4ed4 <printf>
    exit(1);
    2412:	4505                	li	a0,1
    2414:	6a6020ef          	jal	4aba <exit>

0000000000002418 <sbrkbugs>:
{
    2418:	1141                	add	sp,sp,-16
    241a:	e406                	sd	ra,8(sp)
    241c:	e022                	sd	s0,0(sp)
    241e:	0800                	add	s0,sp,16
  int pid = fork();
    2420:	692020ef          	jal	4ab2 <fork>
  if(pid < 0){
    2424:	00054c63          	bltz	a0,243c <sbrkbugs+0x24>
  if(pid == 0){
    2428:	e11d                	bnez	a0,244e <sbrkbugs+0x36>
    int sz = (uint64) sbrk(0);
    242a:	718020ef          	jal	4b42 <sbrk>
    sbrk(-sz);
    242e:	40a0053b          	negw	a0,a0
    2432:	710020ef          	jal	4b42 <sbrk>
    exit(0);
    2436:	4501                	li	a0,0
    2438:	682020ef          	jal	4aba <exit>
    printf("fork failed\n");
    243c:	00005517          	auipc	a0,0x5
    2440:	a6c50513          	add	a0,a0,-1428 # 6ea8 <malloc+0x1f20>
    2444:	291020ef          	jal	4ed4 <printf>
    exit(1);
    2448:	4505                	li	a0,1
    244a:	670020ef          	jal	4aba <exit>
  wait(0);
    244e:	4501                	li	a0,0
    2450:	672020ef          	jal	4ac2 <wait>
  pid = fork();
    2454:	65e020ef          	jal	4ab2 <fork>
  if(pid < 0){
    2458:	00054f63          	bltz	a0,2476 <sbrkbugs+0x5e>
  if(pid == 0){
    245c:	e515                	bnez	a0,2488 <sbrkbugs+0x70>
    int sz = (uint64) sbrk(0);
    245e:	6e4020ef          	jal	4b42 <sbrk>
    sbrk(-(sz - 3500));
    2462:	6785                	lui	a5,0x1
    2464:	dac7879b          	addw	a5,a5,-596 # dac <linktest+0x138>
    2468:	40a7853b          	subw	a0,a5,a0
    246c:	6d6020ef          	jal	4b42 <sbrk>
    exit(0);
    2470:	4501                	li	a0,0
    2472:	648020ef          	jal	4aba <exit>
    printf("fork failed\n");
    2476:	00005517          	auipc	a0,0x5
    247a:	a3250513          	add	a0,a0,-1486 # 6ea8 <malloc+0x1f20>
    247e:	257020ef          	jal	4ed4 <printf>
    exit(1);
    2482:	4505                	li	a0,1
    2484:	636020ef          	jal	4aba <exit>
  wait(0);
    2488:	4501                	li	a0,0
    248a:	638020ef          	jal	4ac2 <wait>
  pid = fork();
    248e:	624020ef          	jal	4ab2 <fork>
  if(pid < 0){
    2492:	02054263          	bltz	a0,24b6 <sbrkbugs+0x9e>
  if(pid == 0){
    2496:	e90d                	bnez	a0,24c8 <sbrkbugs+0xb0>
    sbrk((10*4096 + 2048) - (uint64)sbrk(0));
    2498:	6aa020ef          	jal	4b42 <sbrk>
    249c:	67ad                	lui	a5,0xb
    249e:	8007879b          	addw	a5,a5,-2048 # a800 <uninit+0x1298>
    24a2:	40a7853b          	subw	a0,a5,a0
    24a6:	69c020ef          	jal	4b42 <sbrk>
    sbrk(-10);
    24aa:	5559                	li	a0,-10
    24ac:	696020ef          	jal	4b42 <sbrk>
    exit(0);
    24b0:	4501                	li	a0,0
    24b2:	608020ef          	jal	4aba <exit>
    printf("fork failed\n");
    24b6:	00005517          	auipc	a0,0x5
    24ba:	9f250513          	add	a0,a0,-1550 # 6ea8 <malloc+0x1f20>
    24be:	217020ef          	jal	4ed4 <printf>
    exit(1);
    24c2:	4505                	li	a0,1
    24c4:	5f6020ef          	jal	4aba <exit>
  wait(0);
    24c8:	4501                	li	a0,0
    24ca:	5f8020ef          	jal	4ac2 <wait>
  exit(0);
    24ce:	4501                	li	a0,0
    24d0:	5ea020ef          	jal	4aba <exit>

00000000000024d4 <sbrklast>:
{
    24d4:	7179                	add	sp,sp,-48
    24d6:	f406                	sd	ra,40(sp)
    24d8:	f022                	sd	s0,32(sp)
    24da:	ec26                	sd	s1,24(sp)
    24dc:	e84a                	sd	s2,16(sp)
    24de:	e44e                	sd	s3,8(sp)
    24e0:	e052                	sd	s4,0(sp)
    24e2:	1800                	add	s0,sp,48
  uint64 top = (uint64) sbrk(0);
    24e4:	4501                	li	a0,0
    24e6:	65c020ef          	jal	4b42 <sbrk>
  if((top % 4096) != 0)
    24ea:	03451793          	sll	a5,a0,0x34
    24ee:	ebad                	bnez	a5,2560 <sbrklast+0x8c>
  sbrk(4096);
    24f0:	6505                	lui	a0,0x1
    24f2:	650020ef          	jal	4b42 <sbrk>
  sbrk(10);
    24f6:	4529                	li	a0,10
    24f8:	64a020ef          	jal	4b42 <sbrk>
  sbrk(-20);
    24fc:	5531                	li	a0,-20
    24fe:	644020ef          	jal	4b42 <sbrk>
  top = (uint64) sbrk(0);
    2502:	4501                	li	a0,0
    2504:	63e020ef          	jal	4b42 <sbrk>
    2508:	84aa                	mv	s1,a0
  char *p = (char *) (top - 64);
    250a:	fc050913          	add	s2,a0,-64 # fc0 <bigdir+0x122>
  p[0] = 'x';
    250e:	07800a13          	li	s4,120
    2512:	fd450023          	sb	s4,-64(a0)
  p[1] = '\0';
    2516:	fc0500a3          	sb	zero,-63(a0)
  int fd = open(p, O_RDWR|O_CREATE);
    251a:	20200593          	li	a1,514
    251e:	854a                	mv	a0,s2
    2520:	5da020ef          	jal	4afa <open>
    2524:	89aa                	mv	s3,a0
  write(fd, p, 1);
    2526:	4605                	li	a2,1
    2528:	85ca                	mv	a1,s2
    252a:	5b0020ef          	jal	4ada <write>
  close(fd);
    252e:	854e                	mv	a0,s3
    2530:	5b2020ef          	jal	4ae2 <close>
  fd = open(p, O_RDWR);
    2534:	4589                	li	a1,2
    2536:	854a                	mv	a0,s2
    2538:	5c2020ef          	jal	4afa <open>
  p[0] = '\0';
    253c:	fc048023          	sb	zero,-64(s1)
  read(fd, p, 1);
    2540:	4605                	li	a2,1
    2542:	85ca                	mv	a1,s2
    2544:	58e020ef          	jal	4ad2 <read>
  if(p[0] != 'x')
    2548:	fc04c783          	lbu	a5,-64(s1)
    254c:	03479263          	bne	a5,s4,2570 <sbrklast+0x9c>
}
    2550:	70a2                	ld	ra,40(sp)
    2552:	7402                	ld	s0,32(sp)
    2554:	64e2                	ld	s1,24(sp)
    2556:	6942                	ld	s2,16(sp)
    2558:	69a2                	ld	s3,8(sp)
    255a:	6a02                	ld	s4,0(sp)
    255c:	6145                	add	sp,sp,48
    255e:	8082                	ret
    sbrk(4096 - (top % 4096));
    2560:	0347d513          	srl	a0,a5,0x34
    2564:	6785                	lui	a5,0x1
    2566:	40a7853b          	subw	a0,a5,a0
    256a:	5d8020ef          	jal	4b42 <sbrk>
    256e:	b749                	j	24f0 <sbrklast+0x1c>
    exit(1);
    2570:	4505                	li	a0,1
    2572:	548020ef          	jal	4aba <exit>

0000000000002576 <sbrk8000>:
{
    2576:	1141                	add	sp,sp,-16
    2578:	e406                	sd	ra,8(sp)
    257a:	e022                	sd	s0,0(sp)
    257c:	0800                	add	s0,sp,16
  sbrk(0x80000004);
    257e:	80000537          	lui	a0,0x80000
    2582:	0511                	add	a0,a0,4 # ffffffff80000004 <base+0xffffffff7fff1374>
    2584:	5be020ef          	jal	4b42 <sbrk>
  volatile char *top = sbrk(0);
    2588:	4501                	li	a0,0
    258a:	5b8020ef          	jal	4b42 <sbrk>
  *(top-1) = *(top-1) + 1;
    258e:	fff54783          	lbu	a5,-1(a0)
    2592:	2785                	addw	a5,a5,1 # 1001 <badarg+0x1>
    2594:	0ff7f793          	zext.b	a5,a5
    2598:	fef50fa3          	sb	a5,-1(a0)
}
    259c:	60a2                	ld	ra,8(sp)
    259e:	6402                	ld	s0,0(sp)
    25a0:	0141                	add	sp,sp,16
    25a2:	8082                	ret

00000000000025a4 <execout>:
{
    25a4:	715d                	add	sp,sp,-80
    25a6:	e486                	sd	ra,72(sp)
    25a8:	e0a2                	sd	s0,64(sp)
    25aa:	fc26                	sd	s1,56(sp)
    25ac:	f84a                	sd	s2,48(sp)
    25ae:	f44e                	sd	s3,40(sp)
    25b0:	f052                	sd	s4,32(sp)
    25b2:	0880                	add	s0,sp,80
  for(int avail = 0; avail < 15; avail++){
    25b4:	4901                	li	s2,0
    25b6:	49bd                	li	s3,15
    int pid = fork();
    25b8:	4fa020ef          	jal	4ab2 <fork>
    25bc:	84aa                	mv	s1,a0
    if(pid < 0){
    25be:	00054c63          	bltz	a0,25d6 <execout+0x32>
    } else if(pid == 0){
    25c2:	c11d                	beqz	a0,25e8 <execout+0x44>
      wait((int*)0);
    25c4:	4501                	li	a0,0
    25c6:	4fc020ef          	jal	4ac2 <wait>
  for(int avail = 0; avail < 15; avail++){
    25ca:	2905                	addw	s2,s2,1
    25cc:	ff3916e3          	bne	s2,s3,25b8 <execout+0x14>
  exit(0);
    25d0:	4501                	li	a0,0
    25d2:	4e8020ef          	jal	4aba <exit>
      printf("fork failed\n");
    25d6:	00005517          	auipc	a0,0x5
    25da:	8d250513          	add	a0,a0,-1838 # 6ea8 <malloc+0x1f20>
    25de:	0f7020ef          	jal	4ed4 <printf>
      exit(1);
    25e2:	4505                	li	a0,1
    25e4:	4d6020ef          	jal	4aba <exit>
        if(a == 0xffffffffffffffffLL)
    25e8:	59fd                	li	s3,-1
        *(char*)(a + 4096 - 1) = 1;
    25ea:	4a05                	li	s4,1
        uint64 a = (uint64) sbrk(4096);
    25ec:	6505                	lui	a0,0x1
    25ee:	554020ef          	jal	4b42 <sbrk>
        if(a == 0xffffffffffffffffLL)
    25f2:	01350763          	beq	a0,s3,2600 <execout+0x5c>
        *(char*)(a + 4096 - 1) = 1;
    25f6:	6785                	lui	a5,0x1
    25f8:	97aa                	add	a5,a5,a0
    25fa:	ff478fa3          	sb	s4,-1(a5) # fff <pgbug+0x2b>
      while(1){
    25fe:	b7fd                	j	25ec <execout+0x48>
      for(int i = 0; i < avail; i++)
    2600:	01205863          	blez	s2,2610 <execout+0x6c>
        sbrk(-4096);
    2604:	757d                	lui	a0,0xfffff
    2606:	53c020ef          	jal	4b42 <sbrk>
      for(int i = 0; i < avail; i++)
    260a:	2485                	addw	s1,s1,1
    260c:	ff249ce3          	bne	s1,s2,2604 <execout+0x60>
      close(1);
    2610:	4505                	li	a0,1
    2612:	4d0020ef          	jal	4ae2 <close>
      char *args[] = { "echo", "x", 0 };
    2616:	00003517          	auipc	a0,0x3
    261a:	a9250513          	add	a0,a0,-1390 # 50a8 <malloc+0x120>
    261e:	faa43c23          	sd	a0,-72(s0)
    2622:	00003797          	auipc	a5,0x3
    2626:	af678793          	add	a5,a5,-1290 # 5118 <malloc+0x190>
    262a:	fcf43023          	sd	a5,-64(s0)
    262e:	fc043423          	sd	zero,-56(s0)
      exec("echo", args);
    2632:	fb840593          	add	a1,s0,-72
    2636:	4bc020ef          	jal	4af2 <exec>
      exit(0);
    263a:	4501                	li	a0,0
    263c:	47e020ef          	jal	4aba <exit>

0000000000002640 <fourteen>:
{
    2640:	1101                	add	sp,sp,-32
    2642:	ec06                	sd	ra,24(sp)
    2644:	e822                	sd	s0,16(sp)
    2646:	e426                	sd	s1,8(sp)
    2648:	1000                	add	s0,sp,32
    264a:	84aa                	mv	s1,a0
  if(mkdir("12345678901234") != 0){
    264c:	00004517          	auipc	a0,0x4
    2650:	af450513          	add	a0,a0,-1292 # 6140 <malloc+0x11b8>
    2654:	4ce020ef          	jal	4b22 <mkdir>
    2658:	e555                	bnez	a0,2704 <fourteen+0xc4>
  if(mkdir("12345678901234/123456789012345") != 0){
    265a:	00004517          	auipc	a0,0x4
    265e:	93e50513          	add	a0,a0,-1730 # 5f98 <malloc+0x1010>
    2662:	4c0020ef          	jal	4b22 <mkdir>
    2666:	e94d                	bnez	a0,2718 <fourteen+0xd8>
  fd = open("123456789012345/123456789012345/123456789012345", O_CREATE);
    2668:	20000593          	li	a1,512
    266c:	00004517          	auipc	a0,0x4
    2670:	98450513          	add	a0,a0,-1660 # 5ff0 <malloc+0x1068>
    2674:	486020ef          	jal	4afa <open>
  if(fd < 0){
    2678:	0a054a63          	bltz	a0,272c <fourteen+0xec>
  close(fd);
    267c:	466020ef          	jal	4ae2 <close>
  fd = open("12345678901234/12345678901234/12345678901234", 0);
    2680:	4581                	li	a1,0
    2682:	00004517          	auipc	a0,0x4
    2686:	9e650513          	add	a0,a0,-1562 # 6068 <malloc+0x10e0>
    268a:	470020ef          	jal	4afa <open>
  if(fd < 0){
    268e:	0a054963          	bltz	a0,2740 <fourteen+0x100>
  close(fd);
    2692:	450020ef          	jal	4ae2 <close>
  if(mkdir("12345678901234/12345678901234") == 0){
    2696:	00004517          	auipc	a0,0x4
    269a:	a4250513          	add	a0,a0,-1470 # 60d8 <malloc+0x1150>
    269e:	484020ef          	jal	4b22 <mkdir>
    26a2:	c94d                	beqz	a0,2754 <fourteen+0x114>
  if(mkdir("123456789012345/12345678901234") == 0){
    26a4:	00004517          	auipc	a0,0x4
    26a8:	a8c50513          	add	a0,a0,-1396 # 6130 <malloc+0x11a8>
    26ac:	476020ef          	jal	4b22 <mkdir>
    26b0:	cd45                	beqz	a0,2768 <fourteen+0x128>
  unlink("123456789012345/12345678901234");
    26b2:	00004517          	auipc	a0,0x4
    26b6:	a7e50513          	add	a0,a0,-1410 # 6130 <malloc+0x11a8>
    26ba:	450020ef          	jal	4b0a <unlink>
  unlink("12345678901234/12345678901234");
    26be:	00004517          	auipc	a0,0x4
    26c2:	a1a50513          	add	a0,a0,-1510 # 60d8 <malloc+0x1150>
    26c6:	444020ef          	jal	4b0a <unlink>
  unlink("12345678901234/12345678901234/12345678901234");
    26ca:	00004517          	auipc	a0,0x4
    26ce:	99e50513          	add	a0,a0,-1634 # 6068 <malloc+0x10e0>
    26d2:	438020ef          	jal	4b0a <unlink>
  unlink("123456789012345/123456789012345/123456789012345");
    26d6:	00004517          	auipc	a0,0x4
    26da:	91a50513          	add	a0,a0,-1766 # 5ff0 <malloc+0x1068>
    26de:	42c020ef          	jal	4b0a <unlink>
  unlink("12345678901234/123456789012345");
    26e2:	00004517          	auipc	a0,0x4
    26e6:	8b650513          	add	a0,a0,-1866 # 5f98 <malloc+0x1010>
    26ea:	420020ef          	jal	4b0a <unlink>
  unlink("12345678901234");
    26ee:	00004517          	auipc	a0,0x4
    26f2:	a5250513          	add	a0,a0,-1454 # 6140 <malloc+0x11b8>
    26f6:	414020ef          	jal	4b0a <unlink>
}
    26fa:	60e2                	ld	ra,24(sp)
    26fc:	6442                	ld	s0,16(sp)
    26fe:	64a2                	ld	s1,8(sp)
    2700:	6105                	add	sp,sp,32
    2702:	8082                	ret
    printf("%s: mkdir 12345678901234 failed\n", s);
    2704:	85a6                	mv	a1,s1
    2706:	00004517          	auipc	a0,0x4
    270a:	86a50513          	add	a0,a0,-1942 # 5f70 <malloc+0xfe8>
    270e:	7c6020ef          	jal	4ed4 <printf>
    exit(1);
    2712:	4505                	li	a0,1
    2714:	3a6020ef          	jal	4aba <exit>
    printf("%s: mkdir 12345678901234/123456789012345 failed\n", s);
    2718:	85a6                	mv	a1,s1
    271a:	00004517          	auipc	a0,0x4
    271e:	89e50513          	add	a0,a0,-1890 # 5fb8 <malloc+0x1030>
    2722:	7b2020ef          	jal	4ed4 <printf>
    exit(1);
    2726:	4505                	li	a0,1
    2728:	392020ef          	jal	4aba <exit>
    printf("%s: create 123456789012345/123456789012345/123456789012345 failed\n", s);
    272c:	85a6                	mv	a1,s1
    272e:	00004517          	auipc	a0,0x4
    2732:	8f250513          	add	a0,a0,-1806 # 6020 <malloc+0x1098>
    2736:	79e020ef          	jal	4ed4 <printf>
    exit(1);
    273a:	4505                	li	a0,1
    273c:	37e020ef          	jal	4aba <exit>
    printf("%s: open 12345678901234/12345678901234/12345678901234 failed\n", s);
    2740:	85a6                	mv	a1,s1
    2742:	00004517          	auipc	a0,0x4
    2746:	95650513          	add	a0,a0,-1706 # 6098 <malloc+0x1110>
    274a:	78a020ef          	jal	4ed4 <printf>
    exit(1);
    274e:	4505                	li	a0,1
    2750:	36a020ef          	jal	4aba <exit>
    printf("%s: mkdir 12345678901234/12345678901234 succeeded!\n", s);
    2754:	85a6                	mv	a1,s1
    2756:	00004517          	auipc	a0,0x4
    275a:	9a250513          	add	a0,a0,-1630 # 60f8 <malloc+0x1170>
    275e:	776020ef          	jal	4ed4 <printf>
    exit(1);
    2762:	4505                	li	a0,1
    2764:	356020ef          	jal	4aba <exit>
    printf("%s: mkdir 12345678901234/123456789012345 succeeded!\n", s);
    2768:	85a6                	mv	a1,s1
    276a:	00004517          	auipc	a0,0x4
    276e:	9e650513          	add	a0,a0,-1562 # 6150 <malloc+0x11c8>
    2772:	762020ef          	jal	4ed4 <printf>
    exit(1);
    2776:	4505                	li	a0,1
    2778:	342020ef          	jal	4aba <exit>

000000000000277c <diskfull>:
{
    277c:	b8010113          	add	sp,sp,-1152
    2780:	46113c23          	sd	ra,1144(sp)
    2784:	46813823          	sd	s0,1136(sp)
    2788:	46913423          	sd	s1,1128(sp)
    278c:	47213023          	sd	s2,1120(sp)
    2790:	45313c23          	sd	s3,1112(sp)
    2794:	45413823          	sd	s4,1104(sp)
    2798:	45513423          	sd	s5,1096(sp)
    279c:	45613023          	sd	s6,1088(sp)
    27a0:	43713c23          	sd	s7,1080(sp)
    27a4:	43813823          	sd	s8,1072(sp)
    27a8:	43913423          	sd	s9,1064(sp)
    27ac:	48010413          	add	s0,sp,1152
    27b0:	8caa                	mv	s9,a0
  unlink("diskfulldir");
    27b2:	00004517          	auipc	a0,0x4
    27b6:	9d650513          	add	a0,a0,-1578 # 6188 <malloc+0x1200>
    27ba:	350020ef          	jal	4b0a <unlink>
    27be:	03000993          	li	s3,48
    name[0] = 'b';
    27c2:	06200b13          	li	s6,98
    name[1] = 'i';
    27c6:	06900a93          	li	s5,105
    name[2] = 'g';
    27ca:	06700a13          	li	s4,103
    27ce:	10c00b93          	li	s7,268
  for(fi = 0; done == 0 && '0' + fi < 0177; fi++){
    27d2:	07f00c13          	li	s8,127
    27d6:	aab9                	j	2934 <diskfull+0x1b8>
      printf("%s: could not create file %s\n", s, name);
    27d8:	b8040613          	add	a2,s0,-1152
    27dc:	85e6                	mv	a1,s9
    27de:	00004517          	auipc	a0,0x4
    27e2:	9ba50513          	add	a0,a0,-1606 # 6198 <malloc+0x1210>
    27e6:	6ee020ef          	jal	4ed4 <printf>
      break;
    27ea:	a039                	j	27f8 <diskfull+0x7c>
        close(fd);
    27ec:	854a                	mv	a0,s2
    27ee:	2f4020ef          	jal	4ae2 <close>
    close(fd);
    27f2:	854a                	mv	a0,s2
    27f4:	2ee020ef          	jal	4ae2 <close>
  for(int i = 0; i < nzz; i++){
    27f8:	4481                	li	s1,0
    name[0] = 'z';
    27fa:	07a00913          	li	s2,122
  for(int i = 0; i < nzz; i++){
    27fe:	08000993          	li	s3,128
    name[0] = 'z';
    2802:	bb240023          	sb	s2,-1120(s0)
    name[1] = 'z';
    2806:	bb2400a3          	sb	s2,-1119(s0)
    name[2] = '0' + (i / 32);
    280a:	41f4d71b          	sraw	a4,s1,0x1f
    280e:	01b7571b          	srlw	a4,a4,0x1b
    2812:	009707bb          	addw	a5,a4,s1
    2816:	4057d69b          	sraw	a3,a5,0x5
    281a:	0306869b          	addw	a3,a3,48
    281e:	bad40123          	sb	a3,-1118(s0)
    name[3] = '0' + (i % 32);
    2822:	8bfd                	and	a5,a5,31
    2824:	9f99                	subw	a5,a5,a4
    2826:	0307879b          	addw	a5,a5,48
    282a:	baf401a3          	sb	a5,-1117(s0)
    name[4] = '\0';
    282e:	ba040223          	sb	zero,-1116(s0)
    unlink(name);
    2832:	ba040513          	add	a0,s0,-1120
    2836:	2d4020ef          	jal	4b0a <unlink>
    int fd = open(name, O_CREATE|O_RDWR|O_TRUNC);
    283a:	60200593          	li	a1,1538
    283e:	ba040513          	add	a0,s0,-1120
    2842:	2b8020ef          	jal	4afa <open>
    if(fd < 0)
    2846:	00054763          	bltz	a0,2854 <diskfull+0xd8>
    close(fd);
    284a:	298020ef          	jal	4ae2 <close>
  for(int i = 0; i < nzz; i++){
    284e:	2485                	addw	s1,s1,1
    2850:	fb3499e3          	bne	s1,s3,2802 <diskfull+0x86>
  if(mkdir("diskfulldir") == 0)
    2854:	00004517          	auipc	a0,0x4
    2858:	93450513          	add	a0,a0,-1740 # 6188 <malloc+0x1200>
    285c:	2c6020ef          	jal	4b22 <mkdir>
    2860:	12050063          	beqz	a0,2980 <diskfull+0x204>
  unlink("diskfulldir");
    2864:	00004517          	auipc	a0,0x4
    2868:	92450513          	add	a0,a0,-1756 # 6188 <malloc+0x1200>
    286c:	29e020ef          	jal	4b0a <unlink>
  for(int i = 0; i < nzz; i++){
    2870:	4481                	li	s1,0
    name[0] = 'z';
    2872:	07a00913          	li	s2,122
  for(int i = 0; i < nzz; i++){
    2876:	08000993          	li	s3,128
    name[0] = 'z';
    287a:	bb240023          	sb	s2,-1120(s0)
    name[1] = 'z';
    287e:	bb2400a3          	sb	s2,-1119(s0)
    name[2] = '0' + (i / 32);
    2882:	41f4d71b          	sraw	a4,s1,0x1f
    2886:	01b7571b          	srlw	a4,a4,0x1b
    288a:	009707bb          	addw	a5,a4,s1
    288e:	4057d69b          	sraw	a3,a5,0x5
    2892:	0306869b          	addw	a3,a3,48
    2896:	bad40123          	sb	a3,-1118(s0)
    name[3] = '0' + (i % 32);
    289a:	8bfd                	and	a5,a5,31
    289c:	9f99                	subw	a5,a5,a4
    289e:	0307879b          	addw	a5,a5,48
    28a2:	baf401a3          	sb	a5,-1117(s0)
    name[4] = '\0';
    28a6:	ba040223          	sb	zero,-1116(s0)
    unlink(name);
    28aa:	ba040513          	add	a0,s0,-1120
    28ae:	25c020ef          	jal	4b0a <unlink>
  for(int i = 0; i < nzz; i++){
    28b2:	2485                	addw	s1,s1,1
    28b4:	fd3493e3          	bne	s1,s3,287a <diskfull+0xfe>
    28b8:	03000493          	li	s1,48
    name[0] = 'b';
    28bc:	06200a93          	li	s5,98
    name[1] = 'i';
    28c0:	06900a13          	li	s4,105
    name[2] = 'g';
    28c4:	06700993          	li	s3,103
  for(int i = 0; '0' + i < 0177; i++){
    28c8:	07f00913          	li	s2,127
    name[0] = 'b';
    28cc:	bb540023          	sb	s5,-1120(s0)
    name[1] = 'i';
    28d0:	bb4400a3          	sb	s4,-1119(s0)
    name[2] = 'g';
    28d4:	bb340123          	sb	s3,-1118(s0)
    name[3] = '0' + i;
    28d8:	ba9401a3          	sb	s1,-1117(s0)
    name[4] = '\0';
    28dc:	ba040223          	sb	zero,-1116(s0)
    unlink(name);
    28e0:	ba040513          	add	a0,s0,-1120
    28e4:	226020ef          	jal	4b0a <unlink>
  for(int i = 0; '0' + i < 0177; i++){
    28e8:	2485                	addw	s1,s1,1
    28ea:	0ff4f493          	zext.b	s1,s1
    28ee:	fd249fe3          	bne	s1,s2,28cc <diskfull+0x150>
}
    28f2:	47813083          	ld	ra,1144(sp)
    28f6:	47013403          	ld	s0,1136(sp)
    28fa:	46813483          	ld	s1,1128(sp)
    28fe:	46013903          	ld	s2,1120(sp)
    2902:	45813983          	ld	s3,1112(sp)
    2906:	45013a03          	ld	s4,1104(sp)
    290a:	44813a83          	ld	s5,1096(sp)
    290e:	44013b03          	ld	s6,1088(sp)
    2912:	43813b83          	ld	s7,1080(sp)
    2916:	43013c03          	ld	s8,1072(sp)
    291a:	42813c83          	ld	s9,1064(sp)
    291e:	48010113          	add	sp,sp,1152
    2922:	8082                	ret
    close(fd);
    2924:	854a                	mv	a0,s2
    2926:	1bc020ef          	jal	4ae2 <close>
  for(fi = 0; done == 0 && '0' + fi < 0177; fi++){
    292a:	2985                	addw	s3,s3,1
    292c:	0ff9f993          	zext.b	s3,s3
    2930:	ed8984e3          	beq	s3,s8,27f8 <diskfull+0x7c>
    name[0] = 'b';
    2934:	b9640023          	sb	s6,-1152(s0)
    name[1] = 'i';
    2938:	b95400a3          	sb	s5,-1151(s0)
    name[2] = 'g';
    293c:	b9440123          	sb	s4,-1150(s0)
    name[3] = '0' + fi;
    2940:	b93401a3          	sb	s3,-1149(s0)
    name[4] = '\0';
    2944:	b8040223          	sb	zero,-1148(s0)
    unlink(name);
    2948:	b8040513          	add	a0,s0,-1152
    294c:	1be020ef          	jal	4b0a <unlink>
    int fd = open(name, O_CREATE|O_RDWR|O_TRUNC);
    2950:	60200593          	li	a1,1538
    2954:	b8040513          	add	a0,s0,-1152
    2958:	1a2020ef          	jal	4afa <open>
    295c:	892a                	mv	s2,a0
    if(fd < 0){
    295e:	e6054de3          	bltz	a0,27d8 <diskfull+0x5c>
    2962:	84de                	mv	s1,s7
      if(write(fd, buf, BSIZE) != BSIZE){
    2964:	40000613          	li	a2,1024
    2968:	ba040593          	add	a1,s0,-1120
    296c:	854a                	mv	a0,s2
    296e:	16c020ef          	jal	4ada <write>
    2972:	40000793          	li	a5,1024
    2976:	e6f51be3          	bne	a0,a5,27ec <diskfull+0x70>
    for(int i = 0; i < MAXFILE; i++){
    297a:	34fd                	addw	s1,s1,-1
    297c:	f4e5                	bnez	s1,2964 <diskfull+0x1e8>
    297e:	b75d                	j	2924 <diskfull+0x1a8>
    printf("%s: mkdir(diskfulldir) unexpectedly succeeded!\n", s);
    2980:	85e6                	mv	a1,s9
    2982:	00004517          	auipc	a0,0x4
    2986:	83650513          	add	a0,a0,-1994 # 61b8 <malloc+0x1230>
    298a:	54a020ef          	jal	4ed4 <printf>
    298e:	bdd9                	j	2864 <diskfull+0xe8>

0000000000002990 <iputtest>:
{
    2990:	1101                	add	sp,sp,-32
    2992:	ec06                	sd	ra,24(sp)
    2994:	e822                	sd	s0,16(sp)
    2996:	e426                	sd	s1,8(sp)
    2998:	1000                	add	s0,sp,32
    299a:	84aa                	mv	s1,a0
  if(mkdir("iputdir") < 0){
    299c:	00004517          	auipc	a0,0x4
    29a0:	84c50513          	add	a0,a0,-1972 # 61e8 <malloc+0x1260>
    29a4:	17e020ef          	jal	4b22 <mkdir>
    29a8:	02054f63          	bltz	a0,29e6 <iputtest+0x56>
  if(chdir("iputdir") < 0){
    29ac:	00004517          	auipc	a0,0x4
    29b0:	83c50513          	add	a0,a0,-1988 # 61e8 <malloc+0x1260>
    29b4:	176020ef          	jal	4b2a <chdir>
    29b8:	04054163          	bltz	a0,29fa <iputtest+0x6a>
  if(unlink("../iputdir") < 0){
    29bc:	00004517          	auipc	a0,0x4
    29c0:	86c50513          	add	a0,a0,-1940 # 6228 <malloc+0x12a0>
    29c4:	146020ef          	jal	4b0a <unlink>
    29c8:	04054363          	bltz	a0,2a0e <iputtest+0x7e>
  if(chdir("/") < 0){
    29cc:	00004517          	auipc	a0,0x4
    29d0:	88c50513          	add	a0,a0,-1908 # 6258 <malloc+0x12d0>
    29d4:	156020ef          	jal	4b2a <chdir>
    29d8:	04054563          	bltz	a0,2a22 <iputtest+0x92>
}
    29dc:	60e2                	ld	ra,24(sp)
    29de:	6442                	ld	s0,16(sp)
    29e0:	64a2                	ld	s1,8(sp)
    29e2:	6105                	add	sp,sp,32
    29e4:	8082                	ret
    printf("%s: mkdir failed\n", s);
    29e6:	85a6                	mv	a1,s1
    29e8:	00004517          	auipc	a0,0x4
    29ec:	80850513          	add	a0,a0,-2040 # 61f0 <malloc+0x1268>
    29f0:	4e4020ef          	jal	4ed4 <printf>
    exit(1);
    29f4:	4505                	li	a0,1
    29f6:	0c4020ef          	jal	4aba <exit>
    printf("%s: chdir iputdir failed\n", s);
    29fa:	85a6                	mv	a1,s1
    29fc:	00004517          	auipc	a0,0x4
    2a00:	80c50513          	add	a0,a0,-2036 # 6208 <malloc+0x1280>
    2a04:	4d0020ef          	jal	4ed4 <printf>
    exit(1);
    2a08:	4505                	li	a0,1
    2a0a:	0b0020ef          	jal	4aba <exit>
    printf("%s: unlink ../iputdir failed\n", s);
    2a0e:	85a6                	mv	a1,s1
    2a10:	00004517          	auipc	a0,0x4
    2a14:	82850513          	add	a0,a0,-2008 # 6238 <malloc+0x12b0>
    2a18:	4bc020ef          	jal	4ed4 <printf>
    exit(1);
    2a1c:	4505                	li	a0,1
    2a1e:	09c020ef          	jal	4aba <exit>
    printf("%s: chdir / failed\n", s);
    2a22:	85a6                	mv	a1,s1
    2a24:	00004517          	auipc	a0,0x4
    2a28:	83c50513          	add	a0,a0,-1988 # 6260 <malloc+0x12d8>
    2a2c:	4a8020ef          	jal	4ed4 <printf>
    exit(1);
    2a30:	4505                	li	a0,1
    2a32:	088020ef          	jal	4aba <exit>

0000000000002a36 <exitiputtest>:
{
    2a36:	7179                	add	sp,sp,-48
    2a38:	f406                	sd	ra,40(sp)
    2a3a:	f022                	sd	s0,32(sp)
    2a3c:	ec26                	sd	s1,24(sp)
    2a3e:	1800                	add	s0,sp,48
    2a40:	84aa                	mv	s1,a0
  pid = fork();
    2a42:	070020ef          	jal	4ab2 <fork>
  if(pid < 0){
    2a46:	02054e63          	bltz	a0,2a82 <exitiputtest+0x4c>
  if(pid == 0){
    2a4a:	e541                	bnez	a0,2ad2 <exitiputtest+0x9c>
    if(mkdir("iputdir") < 0){
    2a4c:	00003517          	auipc	a0,0x3
    2a50:	79c50513          	add	a0,a0,1948 # 61e8 <malloc+0x1260>
    2a54:	0ce020ef          	jal	4b22 <mkdir>
    2a58:	02054f63          	bltz	a0,2a96 <exitiputtest+0x60>
    if(chdir("iputdir") < 0){
    2a5c:	00003517          	auipc	a0,0x3
    2a60:	78c50513          	add	a0,a0,1932 # 61e8 <malloc+0x1260>
    2a64:	0c6020ef          	jal	4b2a <chdir>
    2a68:	04054163          	bltz	a0,2aaa <exitiputtest+0x74>
    if(unlink("../iputdir") < 0){
    2a6c:	00003517          	auipc	a0,0x3
    2a70:	7bc50513          	add	a0,a0,1980 # 6228 <malloc+0x12a0>
    2a74:	096020ef          	jal	4b0a <unlink>
    2a78:	04054363          	bltz	a0,2abe <exitiputtest+0x88>
    exit(0);
    2a7c:	4501                	li	a0,0
    2a7e:	03c020ef          	jal	4aba <exit>
    printf("%s: fork failed\n", s);
    2a82:	85a6                	mv	a1,s1
    2a84:	00003517          	auipc	a0,0x3
    2a88:	eb450513          	add	a0,a0,-332 # 5938 <malloc+0x9b0>
    2a8c:	448020ef          	jal	4ed4 <printf>
    exit(1);
    2a90:	4505                	li	a0,1
    2a92:	028020ef          	jal	4aba <exit>
      printf("%s: mkdir failed\n", s);
    2a96:	85a6                	mv	a1,s1
    2a98:	00003517          	auipc	a0,0x3
    2a9c:	75850513          	add	a0,a0,1880 # 61f0 <malloc+0x1268>
    2aa0:	434020ef          	jal	4ed4 <printf>
      exit(1);
    2aa4:	4505                	li	a0,1
    2aa6:	014020ef          	jal	4aba <exit>
      printf("%s: child chdir failed\n", s);
    2aaa:	85a6                	mv	a1,s1
    2aac:	00003517          	auipc	a0,0x3
    2ab0:	7cc50513          	add	a0,a0,1996 # 6278 <malloc+0x12f0>
    2ab4:	420020ef          	jal	4ed4 <printf>
      exit(1);
    2ab8:	4505                	li	a0,1
    2aba:	000020ef          	jal	4aba <exit>
      printf("%s: unlink ../iputdir failed\n", s);
    2abe:	85a6                	mv	a1,s1
    2ac0:	00003517          	auipc	a0,0x3
    2ac4:	77850513          	add	a0,a0,1912 # 6238 <malloc+0x12b0>
    2ac8:	40c020ef          	jal	4ed4 <printf>
      exit(1);
    2acc:	4505                	li	a0,1
    2ace:	7ed010ef          	jal	4aba <exit>
  wait(&xstatus);
    2ad2:	fdc40513          	add	a0,s0,-36
    2ad6:	7ed010ef          	jal	4ac2 <wait>
  exit(xstatus);
    2ada:	fdc42503          	lw	a0,-36(s0)
    2ade:	7dd010ef          	jal	4aba <exit>

0000000000002ae2 <dirtest>:
{
    2ae2:	1101                	add	sp,sp,-32
    2ae4:	ec06                	sd	ra,24(sp)
    2ae6:	e822                	sd	s0,16(sp)
    2ae8:	e426                	sd	s1,8(sp)
    2aea:	1000                	add	s0,sp,32
    2aec:	84aa                	mv	s1,a0
  if(mkdir("dir0") < 0){
    2aee:	00003517          	auipc	a0,0x3
    2af2:	7a250513          	add	a0,a0,1954 # 6290 <malloc+0x1308>
    2af6:	02c020ef          	jal	4b22 <mkdir>
    2afa:	02054f63          	bltz	a0,2b38 <dirtest+0x56>
  if(chdir("dir0") < 0){
    2afe:	00003517          	auipc	a0,0x3
    2b02:	79250513          	add	a0,a0,1938 # 6290 <malloc+0x1308>
    2b06:	024020ef          	jal	4b2a <chdir>
    2b0a:	04054163          	bltz	a0,2b4c <dirtest+0x6a>
  if(chdir("..") < 0){
    2b0e:	00003517          	auipc	a0,0x3
    2b12:	7a250513          	add	a0,a0,1954 # 62b0 <malloc+0x1328>
    2b16:	014020ef          	jal	4b2a <chdir>
    2b1a:	04054363          	bltz	a0,2b60 <dirtest+0x7e>
  if(unlink("dir0") < 0){
    2b1e:	00003517          	auipc	a0,0x3
    2b22:	77250513          	add	a0,a0,1906 # 6290 <malloc+0x1308>
    2b26:	7e5010ef          	jal	4b0a <unlink>
    2b2a:	04054563          	bltz	a0,2b74 <dirtest+0x92>
}
    2b2e:	60e2                	ld	ra,24(sp)
    2b30:	6442                	ld	s0,16(sp)
    2b32:	64a2                	ld	s1,8(sp)
    2b34:	6105                	add	sp,sp,32
    2b36:	8082                	ret
    printf("%s: mkdir failed\n", s);
    2b38:	85a6                	mv	a1,s1
    2b3a:	00003517          	auipc	a0,0x3
    2b3e:	6b650513          	add	a0,a0,1718 # 61f0 <malloc+0x1268>
    2b42:	392020ef          	jal	4ed4 <printf>
    exit(1);
    2b46:	4505                	li	a0,1
    2b48:	773010ef          	jal	4aba <exit>
    printf("%s: chdir dir0 failed\n", s);
    2b4c:	85a6                	mv	a1,s1
    2b4e:	00003517          	auipc	a0,0x3
    2b52:	74a50513          	add	a0,a0,1866 # 6298 <malloc+0x1310>
    2b56:	37e020ef          	jal	4ed4 <printf>
    exit(1);
    2b5a:	4505                	li	a0,1
    2b5c:	75f010ef          	jal	4aba <exit>
    printf("%s: chdir .. failed\n", s);
    2b60:	85a6                	mv	a1,s1
    2b62:	00003517          	auipc	a0,0x3
    2b66:	75650513          	add	a0,a0,1878 # 62b8 <malloc+0x1330>
    2b6a:	36a020ef          	jal	4ed4 <printf>
    exit(1);
    2b6e:	4505                	li	a0,1
    2b70:	74b010ef          	jal	4aba <exit>
    printf("%s: unlink dir0 failed\n", s);
    2b74:	85a6                	mv	a1,s1
    2b76:	00003517          	auipc	a0,0x3
    2b7a:	75a50513          	add	a0,a0,1882 # 62d0 <malloc+0x1348>
    2b7e:	356020ef          	jal	4ed4 <printf>
    exit(1);
    2b82:	4505                	li	a0,1
    2b84:	737010ef          	jal	4aba <exit>

0000000000002b88 <subdir>:
{
    2b88:	1101                	add	sp,sp,-32
    2b8a:	ec06                	sd	ra,24(sp)
    2b8c:	e822                	sd	s0,16(sp)
    2b8e:	e426                	sd	s1,8(sp)
    2b90:	e04a                	sd	s2,0(sp)
    2b92:	1000                	add	s0,sp,32
    2b94:	892a                	mv	s2,a0
  unlink("ff");
    2b96:	00004517          	auipc	a0,0x4
    2b9a:	88250513          	add	a0,a0,-1918 # 6418 <malloc+0x1490>
    2b9e:	76d010ef          	jal	4b0a <unlink>
  if(mkdir("dd") != 0){
    2ba2:	00003517          	auipc	a0,0x3
    2ba6:	74650513          	add	a0,a0,1862 # 62e8 <malloc+0x1360>
    2baa:	779010ef          	jal	4b22 <mkdir>
    2bae:	2e051263          	bnez	a0,2e92 <subdir+0x30a>
  fd = open("dd/ff", O_CREATE | O_RDWR);
    2bb2:	20200593          	li	a1,514
    2bb6:	00003517          	auipc	a0,0x3
    2bba:	75250513          	add	a0,a0,1874 # 6308 <malloc+0x1380>
    2bbe:	73d010ef          	jal	4afa <open>
    2bc2:	84aa                	mv	s1,a0
  if(fd < 0){
    2bc4:	2e054163          	bltz	a0,2ea6 <subdir+0x31e>
  write(fd, "ff", 2);
    2bc8:	4609                	li	a2,2
    2bca:	00004597          	auipc	a1,0x4
    2bce:	84e58593          	add	a1,a1,-1970 # 6418 <malloc+0x1490>
    2bd2:	709010ef          	jal	4ada <write>
  close(fd);
    2bd6:	8526                	mv	a0,s1
    2bd8:	70b010ef          	jal	4ae2 <close>
  if(unlink("dd") >= 0){
    2bdc:	00003517          	auipc	a0,0x3
    2be0:	70c50513          	add	a0,a0,1804 # 62e8 <malloc+0x1360>
    2be4:	727010ef          	jal	4b0a <unlink>
    2be8:	2c055963          	bgez	a0,2eba <subdir+0x332>
  if(mkdir("/dd/dd") != 0){
    2bec:	00003517          	auipc	a0,0x3
    2bf0:	77450513          	add	a0,a0,1908 # 6360 <malloc+0x13d8>
    2bf4:	72f010ef          	jal	4b22 <mkdir>
    2bf8:	2c051b63          	bnez	a0,2ece <subdir+0x346>
  fd = open("dd/dd/ff", O_CREATE | O_RDWR);
    2bfc:	20200593          	li	a1,514
    2c00:	00003517          	auipc	a0,0x3
    2c04:	78850513          	add	a0,a0,1928 # 6388 <malloc+0x1400>
    2c08:	6f3010ef          	jal	4afa <open>
    2c0c:	84aa                	mv	s1,a0
  if(fd < 0){
    2c0e:	2c054a63          	bltz	a0,2ee2 <subdir+0x35a>
  write(fd, "FF", 2);
    2c12:	4609                	li	a2,2
    2c14:	00003597          	auipc	a1,0x3
    2c18:	7a458593          	add	a1,a1,1956 # 63b8 <malloc+0x1430>
    2c1c:	6bf010ef          	jal	4ada <write>
  close(fd);
    2c20:	8526                	mv	a0,s1
    2c22:	6c1010ef          	jal	4ae2 <close>
  fd = open("dd/dd/../ff", 0);
    2c26:	4581                	li	a1,0
    2c28:	00003517          	auipc	a0,0x3
    2c2c:	79850513          	add	a0,a0,1944 # 63c0 <malloc+0x1438>
    2c30:	6cb010ef          	jal	4afa <open>
    2c34:	84aa                	mv	s1,a0
  if(fd < 0){
    2c36:	2c054063          	bltz	a0,2ef6 <subdir+0x36e>
  cc = read(fd, buf, sizeof(buf));
    2c3a:	660d                	lui	a2,0x3
    2c3c:	00009597          	auipc	a1,0x9
    2c40:	03c58593          	add	a1,a1,60 # bc78 <buf>
    2c44:	68f010ef          	jal	4ad2 <read>
  if(cc != 2 || buf[0] != 'f'){
    2c48:	4789                	li	a5,2
    2c4a:	2cf51063          	bne	a0,a5,2f0a <subdir+0x382>
    2c4e:	00009717          	auipc	a4,0x9
    2c52:	02a74703          	lbu	a4,42(a4) # bc78 <buf>
    2c56:	06600793          	li	a5,102
    2c5a:	2af71863          	bne	a4,a5,2f0a <subdir+0x382>
  close(fd);
    2c5e:	8526                	mv	a0,s1
    2c60:	683010ef          	jal	4ae2 <close>
  if(link("dd/dd/ff", "dd/dd/ffff") != 0){
    2c64:	00003597          	auipc	a1,0x3
    2c68:	7ac58593          	add	a1,a1,1964 # 6410 <malloc+0x1488>
    2c6c:	00003517          	auipc	a0,0x3
    2c70:	71c50513          	add	a0,a0,1820 # 6388 <malloc+0x1400>
    2c74:	6a7010ef          	jal	4b1a <link>
    2c78:	2a051363          	bnez	a0,2f1e <subdir+0x396>
  if(unlink("dd/dd/ff") != 0){
    2c7c:	00003517          	auipc	a0,0x3
    2c80:	70c50513          	add	a0,a0,1804 # 6388 <malloc+0x1400>
    2c84:	687010ef          	jal	4b0a <unlink>
    2c88:	2a051563          	bnez	a0,2f32 <subdir+0x3aa>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    2c8c:	4581                	li	a1,0
    2c8e:	00003517          	auipc	a0,0x3
    2c92:	6fa50513          	add	a0,a0,1786 # 6388 <malloc+0x1400>
    2c96:	665010ef          	jal	4afa <open>
    2c9a:	2a055663          	bgez	a0,2f46 <subdir+0x3be>
  if(chdir("dd") != 0){
    2c9e:	00003517          	auipc	a0,0x3
    2ca2:	64a50513          	add	a0,a0,1610 # 62e8 <malloc+0x1360>
    2ca6:	685010ef          	jal	4b2a <chdir>
    2caa:	2a051863          	bnez	a0,2f5a <subdir+0x3d2>
  if(chdir("dd/../../dd") != 0){
    2cae:	00003517          	auipc	a0,0x3
    2cb2:	7fa50513          	add	a0,a0,2042 # 64a8 <malloc+0x1520>
    2cb6:	675010ef          	jal	4b2a <chdir>
    2cba:	2a051a63          	bnez	a0,2f6e <subdir+0x3e6>
  if(chdir("dd/../../../dd") != 0){
    2cbe:	00004517          	auipc	a0,0x4
    2cc2:	81a50513          	add	a0,a0,-2022 # 64d8 <malloc+0x1550>
    2cc6:	665010ef          	jal	4b2a <chdir>
    2cca:	2a051c63          	bnez	a0,2f82 <subdir+0x3fa>
  if(chdir("./..") != 0){
    2cce:	00004517          	auipc	a0,0x4
    2cd2:	84250513          	add	a0,a0,-1982 # 6510 <malloc+0x1588>
    2cd6:	655010ef          	jal	4b2a <chdir>
    2cda:	2a051e63          	bnez	a0,2f96 <subdir+0x40e>
  fd = open("dd/dd/ffff", 0);
    2cde:	4581                	li	a1,0
    2ce0:	00003517          	auipc	a0,0x3
    2ce4:	73050513          	add	a0,a0,1840 # 6410 <malloc+0x1488>
    2ce8:	613010ef          	jal	4afa <open>
    2cec:	84aa                	mv	s1,a0
  if(fd < 0){
    2cee:	2a054e63          	bltz	a0,2faa <subdir+0x422>
  if(read(fd, buf, sizeof(buf)) != 2){
    2cf2:	660d                	lui	a2,0x3
    2cf4:	00009597          	auipc	a1,0x9
    2cf8:	f8458593          	add	a1,a1,-124 # bc78 <buf>
    2cfc:	5d7010ef          	jal	4ad2 <read>
    2d00:	4789                	li	a5,2
    2d02:	2af51e63          	bne	a0,a5,2fbe <subdir+0x436>
  close(fd);
    2d06:	8526                	mv	a0,s1
    2d08:	5db010ef          	jal	4ae2 <close>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    2d0c:	4581                	li	a1,0
    2d0e:	00003517          	auipc	a0,0x3
    2d12:	67a50513          	add	a0,a0,1658 # 6388 <malloc+0x1400>
    2d16:	5e5010ef          	jal	4afa <open>
    2d1a:	2a055c63          	bgez	a0,2fd2 <subdir+0x44a>
  if(open("dd/ff/ff", O_CREATE|O_RDWR) >= 0){
    2d1e:	20200593          	li	a1,514
    2d22:	00004517          	auipc	a0,0x4
    2d26:	87e50513          	add	a0,a0,-1922 # 65a0 <malloc+0x1618>
    2d2a:	5d1010ef          	jal	4afa <open>
    2d2e:	2a055c63          	bgez	a0,2fe6 <subdir+0x45e>
  if(open("dd/xx/ff", O_CREATE|O_RDWR) >= 0){
    2d32:	20200593          	li	a1,514
    2d36:	00004517          	auipc	a0,0x4
    2d3a:	89a50513          	add	a0,a0,-1894 # 65d0 <malloc+0x1648>
    2d3e:	5bd010ef          	jal	4afa <open>
    2d42:	2a055c63          	bgez	a0,2ffa <subdir+0x472>
  if(open("dd", O_CREATE) >= 0){
    2d46:	20000593          	li	a1,512
    2d4a:	00003517          	auipc	a0,0x3
    2d4e:	59e50513          	add	a0,a0,1438 # 62e8 <malloc+0x1360>
    2d52:	5a9010ef          	jal	4afa <open>
    2d56:	2a055c63          	bgez	a0,300e <subdir+0x486>
  if(open("dd", O_RDWR) >= 0){
    2d5a:	4589                	li	a1,2
    2d5c:	00003517          	auipc	a0,0x3
    2d60:	58c50513          	add	a0,a0,1420 # 62e8 <malloc+0x1360>
    2d64:	597010ef          	jal	4afa <open>
    2d68:	2a055d63          	bgez	a0,3022 <subdir+0x49a>
  if(open("dd", O_WRONLY) >= 0){
    2d6c:	4585                	li	a1,1
    2d6e:	00003517          	auipc	a0,0x3
    2d72:	57a50513          	add	a0,a0,1402 # 62e8 <malloc+0x1360>
    2d76:	585010ef          	jal	4afa <open>
    2d7a:	2a055e63          	bgez	a0,3036 <subdir+0x4ae>
  if(link("dd/ff/ff", "dd/dd/xx") == 0){
    2d7e:	00004597          	auipc	a1,0x4
    2d82:	8e258593          	add	a1,a1,-1822 # 6660 <malloc+0x16d8>
    2d86:	00004517          	auipc	a0,0x4
    2d8a:	81a50513          	add	a0,a0,-2022 # 65a0 <malloc+0x1618>
    2d8e:	58d010ef          	jal	4b1a <link>
    2d92:	2a050c63          	beqz	a0,304a <subdir+0x4c2>
  if(link("dd/xx/ff", "dd/dd/xx") == 0){
    2d96:	00004597          	auipc	a1,0x4
    2d9a:	8ca58593          	add	a1,a1,-1846 # 6660 <malloc+0x16d8>
    2d9e:	00004517          	auipc	a0,0x4
    2da2:	83250513          	add	a0,a0,-1998 # 65d0 <malloc+0x1648>
    2da6:	575010ef          	jal	4b1a <link>
    2daa:	2a050a63          	beqz	a0,305e <subdir+0x4d6>
  if(link("dd/ff", "dd/dd/ffff") == 0){
    2dae:	00003597          	auipc	a1,0x3
    2db2:	66258593          	add	a1,a1,1634 # 6410 <malloc+0x1488>
    2db6:	00003517          	auipc	a0,0x3
    2dba:	55250513          	add	a0,a0,1362 # 6308 <malloc+0x1380>
    2dbe:	55d010ef          	jal	4b1a <link>
    2dc2:	2a050863          	beqz	a0,3072 <subdir+0x4ea>
  if(mkdir("dd/ff/ff") == 0){
    2dc6:	00003517          	auipc	a0,0x3
    2dca:	7da50513          	add	a0,a0,2010 # 65a0 <malloc+0x1618>
    2dce:	555010ef          	jal	4b22 <mkdir>
    2dd2:	2a050a63          	beqz	a0,3086 <subdir+0x4fe>
  if(mkdir("dd/xx/ff") == 0){
    2dd6:	00003517          	auipc	a0,0x3
    2dda:	7fa50513          	add	a0,a0,2042 # 65d0 <malloc+0x1648>
    2dde:	545010ef          	jal	4b22 <mkdir>
    2de2:	2a050c63          	beqz	a0,309a <subdir+0x512>
  if(mkdir("dd/dd/ffff") == 0){
    2de6:	00003517          	auipc	a0,0x3
    2dea:	62a50513          	add	a0,a0,1578 # 6410 <malloc+0x1488>
    2dee:	535010ef          	jal	4b22 <mkdir>
    2df2:	2a050e63          	beqz	a0,30ae <subdir+0x526>
  if(unlink("dd/xx/ff") == 0){
    2df6:	00003517          	auipc	a0,0x3
    2dfa:	7da50513          	add	a0,a0,2010 # 65d0 <malloc+0x1648>
    2dfe:	50d010ef          	jal	4b0a <unlink>
    2e02:	2c050063          	beqz	a0,30c2 <subdir+0x53a>
  if(unlink("dd/ff/ff") == 0){
    2e06:	00003517          	auipc	a0,0x3
    2e0a:	79a50513          	add	a0,a0,1946 # 65a0 <malloc+0x1618>
    2e0e:	4fd010ef          	jal	4b0a <unlink>
    2e12:	2c050263          	beqz	a0,30d6 <subdir+0x54e>
  if(chdir("dd/ff") == 0){
    2e16:	00003517          	auipc	a0,0x3
    2e1a:	4f250513          	add	a0,a0,1266 # 6308 <malloc+0x1380>
    2e1e:	50d010ef          	jal	4b2a <chdir>
    2e22:	2c050463          	beqz	a0,30ea <subdir+0x562>
  if(chdir("dd/xx") == 0){
    2e26:	00004517          	auipc	a0,0x4
    2e2a:	98a50513          	add	a0,a0,-1654 # 67b0 <malloc+0x1828>
    2e2e:	4fd010ef          	jal	4b2a <chdir>
    2e32:	2c050663          	beqz	a0,30fe <subdir+0x576>
  if(unlink("dd/dd/ffff") != 0){
    2e36:	00003517          	auipc	a0,0x3
    2e3a:	5da50513          	add	a0,a0,1498 # 6410 <malloc+0x1488>
    2e3e:	4cd010ef          	jal	4b0a <unlink>
    2e42:	2c051863          	bnez	a0,3112 <subdir+0x58a>
  if(unlink("dd/ff") != 0){
    2e46:	00003517          	auipc	a0,0x3
    2e4a:	4c250513          	add	a0,a0,1218 # 6308 <malloc+0x1380>
    2e4e:	4bd010ef          	jal	4b0a <unlink>
    2e52:	2c051a63          	bnez	a0,3126 <subdir+0x59e>
  if(unlink("dd") == 0){
    2e56:	00003517          	auipc	a0,0x3
    2e5a:	49250513          	add	a0,a0,1170 # 62e8 <malloc+0x1360>
    2e5e:	4ad010ef          	jal	4b0a <unlink>
    2e62:	2c050c63          	beqz	a0,313a <subdir+0x5b2>
  if(unlink("dd/dd") < 0){
    2e66:	00004517          	auipc	a0,0x4
    2e6a:	9ba50513          	add	a0,a0,-1606 # 6820 <malloc+0x1898>
    2e6e:	49d010ef          	jal	4b0a <unlink>
    2e72:	2c054e63          	bltz	a0,314e <subdir+0x5c6>
  if(unlink("dd") < 0){
    2e76:	00003517          	auipc	a0,0x3
    2e7a:	47250513          	add	a0,a0,1138 # 62e8 <malloc+0x1360>
    2e7e:	48d010ef          	jal	4b0a <unlink>
    2e82:	2e054063          	bltz	a0,3162 <subdir+0x5da>
}
    2e86:	60e2                	ld	ra,24(sp)
    2e88:	6442                	ld	s0,16(sp)
    2e8a:	64a2                	ld	s1,8(sp)
    2e8c:	6902                	ld	s2,0(sp)
    2e8e:	6105                	add	sp,sp,32
    2e90:	8082                	ret
    printf("%s: mkdir dd failed\n", s);
    2e92:	85ca                	mv	a1,s2
    2e94:	00003517          	auipc	a0,0x3
    2e98:	45c50513          	add	a0,a0,1116 # 62f0 <malloc+0x1368>
    2e9c:	038020ef          	jal	4ed4 <printf>
    exit(1);
    2ea0:	4505                	li	a0,1
    2ea2:	419010ef          	jal	4aba <exit>
    printf("%s: create dd/ff failed\n", s);
    2ea6:	85ca                	mv	a1,s2
    2ea8:	00003517          	auipc	a0,0x3
    2eac:	46850513          	add	a0,a0,1128 # 6310 <malloc+0x1388>
    2eb0:	024020ef          	jal	4ed4 <printf>
    exit(1);
    2eb4:	4505                	li	a0,1
    2eb6:	405010ef          	jal	4aba <exit>
    printf("%s: unlink dd (non-empty dir) succeeded!\n", s);
    2eba:	85ca                	mv	a1,s2
    2ebc:	00003517          	auipc	a0,0x3
    2ec0:	47450513          	add	a0,a0,1140 # 6330 <malloc+0x13a8>
    2ec4:	010020ef          	jal	4ed4 <printf>
    exit(1);
    2ec8:	4505                	li	a0,1
    2eca:	3f1010ef          	jal	4aba <exit>
    printf("%s: subdir mkdir dd/dd failed\n", s);
    2ece:	85ca                	mv	a1,s2
    2ed0:	00003517          	auipc	a0,0x3
    2ed4:	49850513          	add	a0,a0,1176 # 6368 <malloc+0x13e0>
    2ed8:	7fd010ef          	jal	4ed4 <printf>
    exit(1);
    2edc:	4505                	li	a0,1
    2ede:	3dd010ef          	jal	4aba <exit>
    printf("%s: create dd/dd/ff failed\n", s);
    2ee2:	85ca                	mv	a1,s2
    2ee4:	00003517          	auipc	a0,0x3
    2ee8:	4b450513          	add	a0,a0,1204 # 6398 <malloc+0x1410>
    2eec:	7e9010ef          	jal	4ed4 <printf>
    exit(1);
    2ef0:	4505                	li	a0,1
    2ef2:	3c9010ef          	jal	4aba <exit>
    printf("%s: open dd/dd/../ff failed\n", s);
    2ef6:	85ca                	mv	a1,s2
    2ef8:	00003517          	auipc	a0,0x3
    2efc:	4d850513          	add	a0,a0,1240 # 63d0 <malloc+0x1448>
    2f00:	7d5010ef          	jal	4ed4 <printf>
    exit(1);
    2f04:	4505                	li	a0,1
    2f06:	3b5010ef          	jal	4aba <exit>
    printf("%s: dd/dd/../ff wrong content\n", s);
    2f0a:	85ca                	mv	a1,s2
    2f0c:	00003517          	auipc	a0,0x3
    2f10:	4e450513          	add	a0,a0,1252 # 63f0 <malloc+0x1468>
    2f14:	7c1010ef          	jal	4ed4 <printf>
    exit(1);
    2f18:	4505                	li	a0,1
    2f1a:	3a1010ef          	jal	4aba <exit>
    printf("%s: link dd/dd/ff dd/dd/ffff failed\n", s);
    2f1e:	85ca                	mv	a1,s2
    2f20:	00003517          	auipc	a0,0x3
    2f24:	50050513          	add	a0,a0,1280 # 6420 <malloc+0x1498>
    2f28:	7ad010ef          	jal	4ed4 <printf>
    exit(1);
    2f2c:	4505                	li	a0,1
    2f2e:	38d010ef          	jal	4aba <exit>
    printf("%s: unlink dd/dd/ff failed\n", s);
    2f32:	85ca                	mv	a1,s2
    2f34:	00003517          	auipc	a0,0x3
    2f38:	51450513          	add	a0,a0,1300 # 6448 <malloc+0x14c0>
    2f3c:	799010ef          	jal	4ed4 <printf>
    exit(1);
    2f40:	4505                	li	a0,1
    2f42:	379010ef          	jal	4aba <exit>
    printf("%s: open (unlinked) dd/dd/ff succeeded\n", s);
    2f46:	85ca                	mv	a1,s2
    2f48:	00003517          	auipc	a0,0x3
    2f4c:	52050513          	add	a0,a0,1312 # 6468 <malloc+0x14e0>
    2f50:	785010ef          	jal	4ed4 <printf>
    exit(1);
    2f54:	4505                	li	a0,1
    2f56:	365010ef          	jal	4aba <exit>
    printf("%s: chdir dd failed\n", s);
    2f5a:	85ca                	mv	a1,s2
    2f5c:	00003517          	auipc	a0,0x3
    2f60:	53450513          	add	a0,a0,1332 # 6490 <malloc+0x1508>
    2f64:	771010ef          	jal	4ed4 <printf>
    exit(1);
    2f68:	4505                	li	a0,1
    2f6a:	351010ef          	jal	4aba <exit>
    printf("%s: chdir dd/../../dd failed\n", s);
    2f6e:	85ca                	mv	a1,s2
    2f70:	00003517          	auipc	a0,0x3
    2f74:	54850513          	add	a0,a0,1352 # 64b8 <malloc+0x1530>
    2f78:	75d010ef          	jal	4ed4 <printf>
    exit(1);
    2f7c:	4505                	li	a0,1
    2f7e:	33d010ef          	jal	4aba <exit>
    printf("%s: chdir dd/../../../dd failed\n", s);
    2f82:	85ca                	mv	a1,s2
    2f84:	00003517          	auipc	a0,0x3
    2f88:	56450513          	add	a0,a0,1380 # 64e8 <malloc+0x1560>
    2f8c:	749010ef          	jal	4ed4 <printf>
    exit(1);
    2f90:	4505                	li	a0,1
    2f92:	329010ef          	jal	4aba <exit>
    printf("%s: chdir ./.. failed\n", s);
    2f96:	85ca                	mv	a1,s2
    2f98:	00003517          	auipc	a0,0x3
    2f9c:	58050513          	add	a0,a0,1408 # 6518 <malloc+0x1590>
    2fa0:	735010ef          	jal	4ed4 <printf>
    exit(1);
    2fa4:	4505                	li	a0,1
    2fa6:	315010ef          	jal	4aba <exit>
    printf("%s: open dd/dd/ffff failed\n", s);
    2faa:	85ca                	mv	a1,s2
    2fac:	00003517          	auipc	a0,0x3
    2fb0:	58450513          	add	a0,a0,1412 # 6530 <malloc+0x15a8>
    2fb4:	721010ef          	jal	4ed4 <printf>
    exit(1);
    2fb8:	4505                	li	a0,1
    2fba:	301010ef          	jal	4aba <exit>
    printf("%s: read dd/dd/ffff wrong len\n", s);
    2fbe:	85ca                	mv	a1,s2
    2fc0:	00003517          	auipc	a0,0x3
    2fc4:	59050513          	add	a0,a0,1424 # 6550 <malloc+0x15c8>
    2fc8:	70d010ef          	jal	4ed4 <printf>
    exit(1);
    2fcc:	4505                	li	a0,1
    2fce:	2ed010ef          	jal	4aba <exit>
    printf("%s: open (unlinked) dd/dd/ff succeeded!\n", s);
    2fd2:	85ca                	mv	a1,s2
    2fd4:	00003517          	auipc	a0,0x3
    2fd8:	59c50513          	add	a0,a0,1436 # 6570 <malloc+0x15e8>
    2fdc:	6f9010ef          	jal	4ed4 <printf>
    exit(1);
    2fe0:	4505                	li	a0,1
    2fe2:	2d9010ef          	jal	4aba <exit>
    printf("%s: create dd/ff/ff succeeded!\n", s);
    2fe6:	85ca                	mv	a1,s2
    2fe8:	00003517          	auipc	a0,0x3
    2fec:	5c850513          	add	a0,a0,1480 # 65b0 <malloc+0x1628>
    2ff0:	6e5010ef          	jal	4ed4 <printf>
    exit(1);
    2ff4:	4505                	li	a0,1
    2ff6:	2c5010ef          	jal	4aba <exit>
    printf("%s: create dd/xx/ff succeeded!\n", s);
    2ffa:	85ca                	mv	a1,s2
    2ffc:	00003517          	auipc	a0,0x3
    3000:	5e450513          	add	a0,a0,1508 # 65e0 <malloc+0x1658>
    3004:	6d1010ef          	jal	4ed4 <printf>
    exit(1);
    3008:	4505                	li	a0,1
    300a:	2b1010ef          	jal	4aba <exit>
    printf("%s: create dd succeeded!\n", s);
    300e:	85ca                	mv	a1,s2
    3010:	00003517          	auipc	a0,0x3
    3014:	5f050513          	add	a0,a0,1520 # 6600 <malloc+0x1678>
    3018:	6bd010ef          	jal	4ed4 <printf>
    exit(1);
    301c:	4505                	li	a0,1
    301e:	29d010ef          	jal	4aba <exit>
    printf("%s: open dd rdwr succeeded!\n", s);
    3022:	85ca                	mv	a1,s2
    3024:	00003517          	auipc	a0,0x3
    3028:	5fc50513          	add	a0,a0,1532 # 6620 <malloc+0x1698>
    302c:	6a9010ef          	jal	4ed4 <printf>
    exit(1);
    3030:	4505                	li	a0,1
    3032:	289010ef          	jal	4aba <exit>
    printf("%s: open dd wronly succeeded!\n", s);
    3036:	85ca                	mv	a1,s2
    3038:	00003517          	auipc	a0,0x3
    303c:	60850513          	add	a0,a0,1544 # 6640 <malloc+0x16b8>
    3040:	695010ef          	jal	4ed4 <printf>
    exit(1);
    3044:	4505                	li	a0,1
    3046:	275010ef          	jal	4aba <exit>
    printf("%s: link dd/ff/ff dd/dd/xx succeeded!\n", s);
    304a:	85ca                	mv	a1,s2
    304c:	00003517          	auipc	a0,0x3
    3050:	62450513          	add	a0,a0,1572 # 6670 <malloc+0x16e8>
    3054:	681010ef          	jal	4ed4 <printf>
    exit(1);
    3058:	4505                	li	a0,1
    305a:	261010ef          	jal	4aba <exit>
    printf("%s: link dd/xx/ff dd/dd/xx succeeded!\n", s);
    305e:	85ca                	mv	a1,s2
    3060:	00003517          	auipc	a0,0x3
    3064:	63850513          	add	a0,a0,1592 # 6698 <malloc+0x1710>
    3068:	66d010ef          	jal	4ed4 <printf>
    exit(1);
    306c:	4505                	li	a0,1
    306e:	24d010ef          	jal	4aba <exit>
    printf("%s: link dd/ff dd/dd/ffff succeeded!\n", s);
    3072:	85ca                	mv	a1,s2
    3074:	00003517          	auipc	a0,0x3
    3078:	64c50513          	add	a0,a0,1612 # 66c0 <malloc+0x1738>
    307c:	659010ef          	jal	4ed4 <printf>
    exit(1);
    3080:	4505                	li	a0,1
    3082:	239010ef          	jal	4aba <exit>
    printf("%s: mkdir dd/ff/ff succeeded!\n", s);
    3086:	85ca                	mv	a1,s2
    3088:	00003517          	auipc	a0,0x3
    308c:	66050513          	add	a0,a0,1632 # 66e8 <malloc+0x1760>
    3090:	645010ef          	jal	4ed4 <printf>
    exit(1);
    3094:	4505                	li	a0,1
    3096:	225010ef          	jal	4aba <exit>
    printf("%s: mkdir dd/xx/ff succeeded!\n", s);
    309a:	85ca                	mv	a1,s2
    309c:	00003517          	auipc	a0,0x3
    30a0:	66c50513          	add	a0,a0,1644 # 6708 <malloc+0x1780>
    30a4:	631010ef          	jal	4ed4 <printf>
    exit(1);
    30a8:	4505                	li	a0,1
    30aa:	211010ef          	jal	4aba <exit>
    printf("%s: mkdir dd/dd/ffff succeeded!\n", s);
    30ae:	85ca                	mv	a1,s2
    30b0:	00003517          	auipc	a0,0x3
    30b4:	67850513          	add	a0,a0,1656 # 6728 <malloc+0x17a0>
    30b8:	61d010ef          	jal	4ed4 <printf>
    exit(1);
    30bc:	4505                	li	a0,1
    30be:	1fd010ef          	jal	4aba <exit>
    printf("%s: unlink dd/xx/ff succeeded!\n", s);
    30c2:	85ca                	mv	a1,s2
    30c4:	00003517          	auipc	a0,0x3
    30c8:	68c50513          	add	a0,a0,1676 # 6750 <malloc+0x17c8>
    30cc:	609010ef          	jal	4ed4 <printf>
    exit(1);
    30d0:	4505                	li	a0,1
    30d2:	1e9010ef          	jal	4aba <exit>
    printf("%s: unlink dd/ff/ff succeeded!\n", s);
    30d6:	85ca                	mv	a1,s2
    30d8:	00003517          	auipc	a0,0x3
    30dc:	69850513          	add	a0,a0,1688 # 6770 <malloc+0x17e8>
    30e0:	5f5010ef          	jal	4ed4 <printf>
    exit(1);
    30e4:	4505                	li	a0,1
    30e6:	1d5010ef          	jal	4aba <exit>
    printf("%s: chdir dd/ff succeeded!\n", s);
    30ea:	85ca                	mv	a1,s2
    30ec:	00003517          	auipc	a0,0x3
    30f0:	6a450513          	add	a0,a0,1700 # 6790 <malloc+0x1808>
    30f4:	5e1010ef          	jal	4ed4 <printf>
    exit(1);
    30f8:	4505                	li	a0,1
    30fa:	1c1010ef          	jal	4aba <exit>
    printf("%s: chdir dd/xx succeeded!\n", s);
    30fe:	85ca                	mv	a1,s2
    3100:	00003517          	auipc	a0,0x3
    3104:	6b850513          	add	a0,a0,1720 # 67b8 <malloc+0x1830>
    3108:	5cd010ef          	jal	4ed4 <printf>
    exit(1);
    310c:	4505                	li	a0,1
    310e:	1ad010ef          	jal	4aba <exit>
    printf("%s: unlink dd/dd/ff failed\n", s);
    3112:	85ca                	mv	a1,s2
    3114:	00003517          	auipc	a0,0x3
    3118:	33450513          	add	a0,a0,820 # 6448 <malloc+0x14c0>
    311c:	5b9010ef          	jal	4ed4 <printf>
    exit(1);
    3120:	4505                	li	a0,1
    3122:	199010ef          	jal	4aba <exit>
    printf("%s: unlink dd/ff failed\n", s);
    3126:	85ca                	mv	a1,s2
    3128:	00003517          	auipc	a0,0x3
    312c:	6b050513          	add	a0,a0,1712 # 67d8 <malloc+0x1850>
    3130:	5a5010ef          	jal	4ed4 <printf>
    exit(1);
    3134:	4505                	li	a0,1
    3136:	185010ef          	jal	4aba <exit>
    printf("%s: unlink non-empty dd succeeded!\n", s);
    313a:	85ca                	mv	a1,s2
    313c:	00003517          	auipc	a0,0x3
    3140:	6bc50513          	add	a0,a0,1724 # 67f8 <malloc+0x1870>
    3144:	591010ef          	jal	4ed4 <printf>
    exit(1);
    3148:	4505                	li	a0,1
    314a:	171010ef          	jal	4aba <exit>
    printf("%s: unlink dd/dd failed\n", s);
    314e:	85ca                	mv	a1,s2
    3150:	00003517          	auipc	a0,0x3
    3154:	6d850513          	add	a0,a0,1752 # 6828 <malloc+0x18a0>
    3158:	57d010ef          	jal	4ed4 <printf>
    exit(1);
    315c:	4505                	li	a0,1
    315e:	15d010ef          	jal	4aba <exit>
    printf("%s: unlink dd failed\n", s);
    3162:	85ca                	mv	a1,s2
    3164:	00003517          	auipc	a0,0x3
    3168:	6e450513          	add	a0,a0,1764 # 6848 <malloc+0x18c0>
    316c:	569010ef          	jal	4ed4 <printf>
    exit(1);
    3170:	4505                	li	a0,1
    3172:	149010ef          	jal	4aba <exit>

0000000000003176 <rmdot>:
{
    3176:	1101                	add	sp,sp,-32
    3178:	ec06                	sd	ra,24(sp)
    317a:	e822                	sd	s0,16(sp)
    317c:	e426                	sd	s1,8(sp)
    317e:	1000                	add	s0,sp,32
    3180:	84aa                	mv	s1,a0
  if(mkdir("dots") != 0){
    3182:	00003517          	auipc	a0,0x3
    3186:	6de50513          	add	a0,a0,1758 # 6860 <malloc+0x18d8>
    318a:	199010ef          	jal	4b22 <mkdir>
    318e:	e53d                	bnez	a0,31fc <rmdot+0x86>
  if(chdir("dots") != 0){
    3190:	00003517          	auipc	a0,0x3
    3194:	6d050513          	add	a0,a0,1744 # 6860 <malloc+0x18d8>
    3198:	193010ef          	jal	4b2a <chdir>
    319c:	e935                	bnez	a0,3210 <rmdot+0x9a>
  if(unlink(".") == 0){
    319e:	00002517          	auipc	a0,0x2
    31a2:	5f250513          	add	a0,a0,1522 # 5790 <malloc+0x808>
    31a6:	165010ef          	jal	4b0a <unlink>
    31aa:	cd2d                	beqz	a0,3224 <rmdot+0xae>
  if(unlink("..") == 0){
    31ac:	00003517          	auipc	a0,0x3
    31b0:	10450513          	add	a0,a0,260 # 62b0 <malloc+0x1328>
    31b4:	157010ef          	jal	4b0a <unlink>
    31b8:	c141                	beqz	a0,3238 <rmdot+0xc2>
  if(chdir("/") != 0){
    31ba:	00003517          	auipc	a0,0x3
    31be:	09e50513          	add	a0,a0,158 # 6258 <malloc+0x12d0>
    31c2:	169010ef          	jal	4b2a <chdir>
    31c6:	e159                	bnez	a0,324c <rmdot+0xd6>
  if(unlink("dots/.") == 0){
    31c8:	00003517          	auipc	a0,0x3
    31cc:	70050513          	add	a0,a0,1792 # 68c8 <malloc+0x1940>
    31d0:	13b010ef          	jal	4b0a <unlink>
    31d4:	c551                	beqz	a0,3260 <rmdot+0xea>
  if(unlink("dots/..") == 0){
    31d6:	00003517          	auipc	a0,0x3
    31da:	71a50513          	add	a0,a0,1818 # 68f0 <malloc+0x1968>
    31de:	12d010ef          	jal	4b0a <unlink>
    31e2:	c949                	beqz	a0,3274 <rmdot+0xfe>
  if(unlink("dots") != 0){
    31e4:	00003517          	auipc	a0,0x3
    31e8:	67c50513          	add	a0,a0,1660 # 6860 <malloc+0x18d8>
    31ec:	11f010ef          	jal	4b0a <unlink>
    31f0:	ed41                	bnez	a0,3288 <rmdot+0x112>
}
    31f2:	60e2                	ld	ra,24(sp)
    31f4:	6442                	ld	s0,16(sp)
    31f6:	64a2                	ld	s1,8(sp)
    31f8:	6105                	add	sp,sp,32
    31fa:	8082                	ret
    printf("%s: mkdir dots failed\n", s);
    31fc:	85a6                	mv	a1,s1
    31fe:	00003517          	auipc	a0,0x3
    3202:	66a50513          	add	a0,a0,1642 # 6868 <malloc+0x18e0>
    3206:	4cf010ef          	jal	4ed4 <printf>
    exit(1);
    320a:	4505                	li	a0,1
    320c:	0af010ef          	jal	4aba <exit>
    printf("%s: chdir dots failed\n", s);
    3210:	85a6                	mv	a1,s1
    3212:	00003517          	auipc	a0,0x3
    3216:	66e50513          	add	a0,a0,1646 # 6880 <malloc+0x18f8>
    321a:	4bb010ef          	jal	4ed4 <printf>
    exit(1);
    321e:	4505                	li	a0,1
    3220:	09b010ef          	jal	4aba <exit>
    printf("%s: rm . worked!\n", s);
    3224:	85a6                	mv	a1,s1
    3226:	00003517          	auipc	a0,0x3
    322a:	67250513          	add	a0,a0,1650 # 6898 <malloc+0x1910>
    322e:	4a7010ef          	jal	4ed4 <printf>
    exit(1);
    3232:	4505                	li	a0,1
    3234:	087010ef          	jal	4aba <exit>
    printf("%s: rm .. worked!\n", s);
    3238:	85a6                	mv	a1,s1
    323a:	00003517          	auipc	a0,0x3
    323e:	67650513          	add	a0,a0,1654 # 68b0 <malloc+0x1928>
    3242:	493010ef          	jal	4ed4 <printf>
    exit(1);
    3246:	4505                	li	a0,1
    3248:	073010ef          	jal	4aba <exit>
    printf("%s: chdir / failed\n", s);
    324c:	85a6                	mv	a1,s1
    324e:	00003517          	auipc	a0,0x3
    3252:	01250513          	add	a0,a0,18 # 6260 <malloc+0x12d8>
    3256:	47f010ef          	jal	4ed4 <printf>
    exit(1);
    325a:	4505                	li	a0,1
    325c:	05f010ef          	jal	4aba <exit>
    printf("%s: unlink dots/. worked!\n", s);
    3260:	85a6                	mv	a1,s1
    3262:	00003517          	auipc	a0,0x3
    3266:	66e50513          	add	a0,a0,1646 # 68d0 <malloc+0x1948>
    326a:	46b010ef          	jal	4ed4 <printf>
    exit(1);
    326e:	4505                	li	a0,1
    3270:	04b010ef          	jal	4aba <exit>
    printf("%s: unlink dots/.. worked!\n", s);
    3274:	85a6                	mv	a1,s1
    3276:	00003517          	auipc	a0,0x3
    327a:	68250513          	add	a0,a0,1666 # 68f8 <malloc+0x1970>
    327e:	457010ef          	jal	4ed4 <printf>
    exit(1);
    3282:	4505                	li	a0,1
    3284:	037010ef          	jal	4aba <exit>
    printf("%s: unlink dots failed!\n", s);
    3288:	85a6                	mv	a1,s1
    328a:	00003517          	auipc	a0,0x3
    328e:	68e50513          	add	a0,a0,1678 # 6918 <malloc+0x1990>
    3292:	443010ef          	jal	4ed4 <printf>
    exit(1);
    3296:	4505                	li	a0,1
    3298:	023010ef          	jal	4aba <exit>

000000000000329c <dirfile>:
{
    329c:	1101                	add	sp,sp,-32
    329e:	ec06                	sd	ra,24(sp)
    32a0:	e822                	sd	s0,16(sp)
    32a2:	e426                	sd	s1,8(sp)
    32a4:	e04a                	sd	s2,0(sp)
    32a6:	1000                	add	s0,sp,32
    32a8:	892a                	mv	s2,a0
  fd = open("dirfile", O_CREATE);
    32aa:	20000593          	li	a1,512
    32ae:	00003517          	auipc	a0,0x3
    32b2:	68a50513          	add	a0,a0,1674 # 6938 <malloc+0x19b0>
    32b6:	045010ef          	jal	4afa <open>
  if(fd < 0){
    32ba:	0c054563          	bltz	a0,3384 <dirfile+0xe8>
  close(fd);
    32be:	025010ef          	jal	4ae2 <close>
  if(chdir("dirfile") == 0){
    32c2:	00003517          	auipc	a0,0x3
    32c6:	67650513          	add	a0,a0,1654 # 6938 <malloc+0x19b0>
    32ca:	061010ef          	jal	4b2a <chdir>
    32ce:	c569                	beqz	a0,3398 <dirfile+0xfc>
  fd = open("dirfile/xx", 0);
    32d0:	4581                	li	a1,0
    32d2:	00003517          	auipc	a0,0x3
    32d6:	6ae50513          	add	a0,a0,1710 # 6980 <malloc+0x19f8>
    32da:	021010ef          	jal	4afa <open>
  if(fd >= 0){
    32de:	0c055763          	bgez	a0,33ac <dirfile+0x110>
  fd = open("dirfile/xx", O_CREATE);
    32e2:	20000593          	li	a1,512
    32e6:	00003517          	auipc	a0,0x3
    32ea:	69a50513          	add	a0,a0,1690 # 6980 <malloc+0x19f8>
    32ee:	00d010ef          	jal	4afa <open>
  if(fd >= 0){
    32f2:	0c055763          	bgez	a0,33c0 <dirfile+0x124>
  if(mkdir("dirfile/xx") == 0){
    32f6:	00003517          	auipc	a0,0x3
    32fa:	68a50513          	add	a0,a0,1674 # 6980 <malloc+0x19f8>
    32fe:	025010ef          	jal	4b22 <mkdir>
    3302:	0c050963          	beqz	a0,33d4 <dirfile+0x138>
  if(unlink("dirfile/xx") == 0){
    3306:	00003517          	auipc	a0,0x3
    330a:	67a50513          	add	a0,a0,1658 # 6980 <malloc+0x19f8>
    330e:	7fc010ef          	jal	4b0a <unlink>
    3312:	0c050b63          	beqz	a0,33e8 <dirfile+0x14c>
  if(link("README", "dirfile/xx") == 0){
    3316:	00003597          	auipc	a1,0x3
    331a:	66a58593          	add	a1,a1,1642 # 6980 <malloc+0x19f8>
    331e:	00002517          	auipc	a0,0x2
    3322:	f6250513          	add	a0,a0,-158 # 5280 <malloc+0x2f8>
    3326:	7f4010ef          	jal	4b1a <link>
    332a:	0c050963          	beqz	a0,33fc <dirfile+0x160>
  if(unlink("dirfile") != 0){
    332e:	00003517          	auipc	a0,0x3
    3332:	60a50513          	add	a0,a0,1546 # 6938 <malloc+0x19b0>
    3336:	7d4010ef          	jal	4b0a <unlink>
    333a:	0c051b63          	bnez	a0,3410 <dirfile+0x174>
  fd = open(".", O_RDWR);
    333e:	4589                	li	a1,2
    3340:	00002517          	auipc	a0,0x2
    3344:	45050513          	add	a0,a0,1104 # 5790 <malloc+0x808>
    3348:	7b2010ef          	jal	4afa <open>
  if(fd >= 0){
    334c:	0c055c63          	bgez	a0,3424 <dirfile+0x188>
  fd = open(".", 0);
    3350:	4581                	li	a1,0
    3352:	00002517          	auipc	a0,0x2
    3356:	43e50513          	add	a0,a0,1086 # 5790 <malloc+0x808>
    335a:	7a0010ef          	jal	4afa <open>
    335e:	84aa                	mv	s1,a0
  if(write(fd, "x", 1) > 0){
    3360:	4605                	li	a2,1
    3362:	00002597          	auipc	a1,0x2
    3366:	db658593          	add	a1,a1,-586 # 5118 <malloc+0x190>
    336a:	770010ef          	jal	4ada <write>
    336e:	0ca04563          	bgtz	a0,3438 <dirfile+0x19c>
  close(fd);
    3372:	8526                	mv	a0,s1
    3374:	76e010ef          	jal	4ae2 <close>
}
    3378:	60e2                	ld	ra,24(sp)
    337a:	6442                	ld	s0,16(sp)
    337c:	64a2                	ld	s1,8(sp)
    337e:	6902                	ld	s2,0(sp)
    3380:	6105                	add	sp,sp,32
    3382:	8082                	ret
    printf("%s: create dirfile failed\n", s);
    3384:	85ca                	mv	a1,s2
    3386:	00003517          	auipc	a0,0x3
    338a:	5ba50513          	add	a0,a0,1466 # 6940 <malloc+0x19b8>
    338e:	347010ef          	jal	4ed4 <printf>
    exit(1);
    3392:	4505                	li	a0,1
    3394:	726010ef          	jal	4aba <exit>
    printf("%s: chdir dirfile succeeded!\n", s);
    3398:	85ca                	mv	a1,s2
    339a:	00003517          	auipc	a0,0x3
    339e:	5c650513          	add	a0,a0,1478 # 6960 <malloc+0x19d8>
    33a2:	333010ef          	jal	4ed4 <printf>
    exit(1);
    33a6:	4505                	li	a0,1
    33a8:	712010ef          	jal	4aba <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    33ac:	85ca                	mv	a1,s2
    33ae:	00003517          	auipc	a0,0x3
    33b2:	5e250513          	add	a0,a0,1506 # 6990 <malloc+0x1a08>
    33b6:	31f010ef          	jal	4ed4 <printf>
    exit(1);
    33ba:	4505                	li	a0,1
    33bc:	6fe010ef          	jal	4aba <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    33c0:	85ca                	mv	a1,s2
    33c2:	00003517          	auipc	a0,0x3
    33c6:	5ce50513          	add	a0,a0,1486 # 6990 <malloc+0x1a08>
    33ca:	30b010ef          	jal	4ed4 <printf>
    exit(1);
    33ce:	4505                	li	a0,1
    33d0:	6ea010ef          	jal	4aba <exit>
    printf("%s: mkdir dirfile/xx succeeded!\n", s);
    33d4:	85ca                	mv	a1,s2
    33d6:	00003517          	auipc	a0,0x3
    33da:	5e250513          	add	a0,a0,1506 # 69b8 <malloc+0x1a30>
    33de:	2f7010ef          	jal	4ed4 <printf>
    exit(1);
    33e2:	4505                	li	a0,1
    33e4:	6d6010ef          	jal	4aba <exit>
    printf("%s: unlink dirfile/xx succeeded!\n", s);
    33e8:	85ca                	mv	a1,s2
    33ea:	00003517          	auipc	a0,0x3
    33ee:	5f650513          	add	a0,a0,1526 # 69e0 <malloc+0x1a58>
    33f2:	2e3010ef          	jal	4ed4 <printf>
    exit(1);
    33f6:	4505                	li	a0,1
    33f8:	6c2010ef          	jal	4aba <exit>
    printf("%s: link to dirfile/xx succeeded!\n", s);
    33fc:	85ca                	mv	a1,s2
    33fe:	00003517          	auipc	a0,0x3
    3402:	60a50513          	add	a0,a0,1546 # 6a08 <malloc+0x1a80>
    3406:	2cf010ef          	jal	4ed4 <printf>
    exit(1);
    340a:	4505                	li	a0,1
    340c:	6ae010ef          	jal	4aba <exit>
    printf("%s: unlink dirfile failed!\n", s);
    3410:	85ca                	mv	a1,s2
    3412:	00003517          	auipc	a0,0x3
    3416:	61e50513          	add	a0,a0,1566 # 6a30 <malloc+0x1aa8>
    341a:	2bb010ef          	jal	4ed4 <printf>
    exit(1);
    341e:	4505                	li	a0,1
    3420:	69a010ef          	jal	4aba <exit>
    printf("%s: open . for writing succeeded!\n", s);
    3424:	85ca                	mv	a1,s2
    3426:	00003517          	auipc	a0,0x3
    342a:	62a50513          	add	a0,a0,1578 # 6a50 <malloc+0x1ac8>
    342e:	2a7010ef          	jal	4ed4 <printf>
    exit(1);
    3432:	4505                	li	a0,1
    3434:	686010ef          	jal	4aba <exit>
    printf("%s: write . succeeded!\n", s);
    3438:	85ca                	mv	a1,s2
    343a:	00003517          	auipc	a0,0x3
    343e:	63e50513          	add	a0,a0,1598 # 6a78 <malloc+0x1af0>
    3442:	293010ef          	jal	4ed4 <printf>
    exit(1);
    3446:	4505                	li	a0,1
    3448:	672010ef          	jal	4aba <exit>

000000000000344c <iref>:
{
    344c:	7139                	add	sp,sp,-64
    344e:	fc06                	sd	ra,56(sp)
    3450:	f822                	sd	s0,48(sp)
    3452:	f426                	sd	s1,40(sp)
    3454:	f04a                	sd	s2,32(sp)
    3456:	ec4e                	sd	s3,24(sp)
    3458:	e852                	sd	s4,16(sp)
    345a:	e456                	sd	s5,8(sp)
    345c:	e05a                	sd	s6,0(sp)
    345e:	0080                	add	s0,sp,64
    3460:	8b2a                	mv	s6,a0
    3462:	03300913          	li	s2,51
    if(mkdir("irefd") != 0){
    3466:	00003a17          	auipc	s4,0x3
    346a:	62aa0a13          	add	s4,s4,1578 # 6a90 <malloc+0x1b08>
    mkdir("");
    346e:	00003497          	auipc	s1,0x3
    3472:	12a48493          	add	s1,s1,298 # 6598 <malloc+0x1610>
    link("README", "");
    3476:	00002a97          	auipc	s5,0x2
    347a:	e0aa8a93          	add	s5,s5,-502 # 5280 <malloc+0x2f8>
    fd = open("xx", O_CREATE);
    347e:	00003997          	auipc	s3,0x3
    3482:	50a98993          	add	s3,s3,1290 # 6988 <malloc+0x1a00>
    3486:	a835                	j	34c2 <iref+0x76>
      printf("%s: mkdir irefd failed\n", s);
    3488:	85da                	mv	a1,s6
    348a:	00003517          	auipc	a0,0x3
    348e:	60e50513          	add	a0,a0,1550 # 6a98 <malloc+0x1b10>
    3492:	243010ef          	jal	4ed4 <printf>
      exit(1);
    3496:	4505                	li	a0,1
    3498:	622010ef          	jal	4aba <exit>
      printf("%s: chdir irefd failed\n", s);
    349c:	85da                	mv	a1,s6
    349e:	00003517          	auipc	a0,0x3
    34a2:	61250513          	add	a0,a0,1554 # 6ab0 <malloc+0x1b28>
    34a6:	22f010ef          	jal	4ed4 <printf>
      exit(1);
    34aa:	4505                	li	a0,1
    34ac:	60e010ef          	jal	4aba <exit>
      close(fd);
    34b0:	632010ef          	jal	4ae2 <close>
    34b4:	a82d                	j	34ee <iref+0xa2>
    unlink("xx");
    34b6:	854e                	mv	a0,s3
    34b8:	652010ef          	jal	4b0a <unlink>
  for(i = 0; i < NINODE + 1; i++){
    34bc:	397d                	addw	s2,s2,-1
    34be:	04090263          	beqz	s2,3502 <iref+0xb6>
    if(mkdir("irefd") != 0){
    34c2:	8552                	mv	a0,s4
    34c4:	65e010ef          	jal	4b22 <mkdir>
    34c8:	f161                	bnez	a0,3488 <iref+0x3c>
    if(chdir("irefd") != 0){
    34ca:	8552                	mv	a0,s4
    34cc:	65e010ef          	jal	4b2a <chdir>
    34d0:	f571                	bnez	a0,349c <iref+0x50>
    mkdir("");
    34d2:	8526                	mv	a0,s1
    34d4:	64e010ef          	jal	4b22 <mkdir>
    link("README", "");
    34d8:	85a6                	mv	a1,s1
    34da:	8556                	mv	a0,s5
    34dc:	63e010ef          	jal	4b1a <link>
    fd = open("", O_CREATE);
    34e0:	20000593          	li	a1,512
    34e4:	8526                	mv	a0,s1
    34e6:	614010ef          	jal	4afa <open>
    if(fd >= 0)
    34ea:	fc0553e3          	bgez	a0,34b0 <iref+0x64>
    fd = open("xx", O_CREATE);
    34ee:	20000593          	li	a1,512
    34f2:	854e                	mv	a0,s3
    34f4:	606010ef          	jal	4afa <open>
    if(fd >= 0)
    34f8:	fa054fe3          	bltz	a0,34b6 <iref+0x6a>
      close(fd);
    34fc:	5e6010ef          	jal	4ae2 <close>
    3500:	bf5d                	j	34b6 <iref+0x6a>
    3502:	03300493          	li	s1,51
    chdir("..");
    3506:	00003997          	auipc	s3,0x3
    350a:	daa98993          	add	s3,s3,-598 # 62b0 <malloc+0x1328>
    unlink("irefd");
    350e:	00003917          	auipc	s2,0x3
    3512:	58290913          	add	s2,s2,1410 # 6a90 <malloc+0x1b08>
    chdir("..");
    3516:	854e                	mv	a0,s3
    3518:	612010ef          	jal	4b2a <chdir>
    unlink("irefd");
    351c:	854a                	mv	a0,s2
    351e:	5ec010ef          	jal	4b0a <unlink>
  for(i = 0; i < NINODE + 1; i++){
    3522:	34fd                	addw	s1,s1,-1
    3524:	f8ed                	bnez	s1,3516 <iref+0xca>
  chdir("/");
    3526:	00003517          	auipc	a0,0x3
    352a:	d3250513          	add	a0,a0,-718 # 6258 <malloc+0x12d0>
    352e:	5fc010ef          	jal	4b2a <chdir>
}
    3532:	70e2                	ld	ra,56(sp)
    3534:	7442                	ld	s0,48(sp)
    3536:	74a2                	ld	s1,40(sp)
    3538:	7902                	ld	s2,32(sp)
    353a:	69e2                	ld	s3,24(sp)
    353c:	6a42                	ld	s4,16(sp)
    353e:	6aa2                	ld	s5,8(sp)
    3540:	6b02                	ld	s6,0(sp)
    3542:	6121                	add	sp,sp,64
    3544:	8082                	ret

0000000000003546 <openiputtest>:
{
    3546:	7179                	add	sp,sp,-48
    3548:	f406                	sd	ra,40(sp)
    354a:	f022                	sd	s0,32(sp)
    354c:	ec26                	sd	s1,24(sp)
    354e:	1800                	add	s0,sp,48
    3550:	84aa                	mv	s1,a0
  if(mkdir("oidir") < 0){
    3552:	00003517          	auipc	a0,0x3
    3556:	57650513          	add	a0,a0,1398 # 6ac8 <malloc+0x1b40>
    355a:	5c8010ef          	jal	4b22 <mkdir>
    355e:	02054a63          	bltz	a0,3592 <openiputtest+0x4c>
  pid = fork();
    3562:	550010ef          	jal	4ab2 <fork>
  if(pid < 0){
    3566:	04054063          	bltz	a0,35a6 <openiputtest+0x60>
  if(pid == 0){
    356a:	e939                	bnez	a0,35c0 <openiputtest+0x7a>
    int fd = open("oidir", O_RDWR);
    356c:	4589                	li	a1,2
    356e:	00003517          	auipc	a0,0x3
    3572:	55a50513          	add	a0,a0,1370 # 6ac8 <malloc+0x1b40>
    3576:	584010ef          	jal	4afa <open>
    if(fd >= 0){
    357a:	04054063          	bltz	a0,35ba <openiputtest+0x74>
      printf("%s: open directory for write succeeded\n", s);
    357e:	85a6                	mv	a1,s1
    3580:	00003517          	auipc	a0,0x3
    3584:	56850513          	add	a0,a0,1384 # 6ae8 <malloc+0x1b60>
    3588:	14d010ef          	jal	4ed4 <printf>
      exit(1);
    358c:	4505                	li	a0,1
    358e:	52c010ef          	jal	4aba <exit>
    printf("%s: mkdir oidir failed\n", s);
    3592:	85a6                	mv	a1,s1
    3594:	00003517          	auipc	a0,0x3
    3598:	53c50513          	add	a0,a0,1340 # 6ad0 <malloc+0x1b48>
    359c:	139010ef          	jal	4ed4 <printf>
    exit(1);
    35a0:	4505                	li	a0,1
    35a2:	518010ef          	jal	4aba <exit>
    printf("%s: fork failed\n", s);
    35a6:	85a6                	mv	a1,s1
    35a8:	00002517          	auipc	a0,0x2
    35ac:	39050513          	add	a0,a0,912 # 5938 <malloc+0x9b0>
    35b0:	125010ef          	jal	4ed4 <printf>
    exit(1);
    35b4:	4505                	li	a0,1
    35b6:	504010ef          	jal	4aba <exit>
    exit(0);
    35ba:	4501                	li	a0,0
    35bc:	4fe010ef          	jal	4aba <exit>
  sleep(1);
    35c0:	4505                	li	a0,1
    35c2:	588010ef          	jal	4b4a <sleep>
  if(unlink("oidir") != 0){
    35c6:	00003517          	auipc	a0,0x3
    35ca:	50250513          	add	a0,a0,1282 # 6ac8 <malloc+0x1b40>
    35ce:	53c010ef          	jal	4b0a <unlink>
    35d2:	c919                	beqz	a0,35e8 <openiputtest+0xa2>
    printf("%s: unlink failed\n", s);
    35d4:	85a6                	mv	a1,s1
    35d6:	00002517          	auipc	a0,0x2
    35da:	55250513          	add	a0,a0,1362 # 5b28 <malloc+0xba0>
    35de:	0f7010ef          	jal	4ed4 <printf>
    exit(1);
    35e2:	4505                	li	a0,1
    35e4:	4d6010ef          	jal	4aba <exit>
  wait(&xstatus);
    35e8:	fdc40513          	add	a0,s0,-36
    35ec:	4d6010ef          	jal	4ac2 <wait>
  exit(xstatus);
    35f0:	fdc42503          	lw	a0,-36(s0)
    35f4:	4c6010ef          	jal	4aba <exit>

00000000000035f8 <forkforkfork>:
{
    35f8:	1101                	add	sp,sp,-32
    35fa:	ec06                	sd	ra,24(sp)
    35fc:	e822                	sd	s0,16(sp)
    35fe:	e426                	sd	s1,8(sp)
    3600:	1000                	add	s0,sp,32
    3602:	84aa                	mv	s1,a0
  unlink("stopforking");
    3604:	00003517          	auipc	a0,0x3
    3608:	50c50513          	add	a0,a0,1292 # 6b10 <malloc+0x1b88>
    360c:	4fe010ef          	jal	4b0a <unlink>
  int pid = fork();
    3610:	4a2010ef          	jal	4ab2 <fork>
  if(pid < 0){
    3614:	02054b63          	bltz	a0,364a <forkforkfork+0x52>
  if(pid == 0){
    3618:	c139                	beqz	a0,365e <forkforkfork+0x66>
  sleep(20); // two seconds
    361a:	4551                	li	a0,20
    361c:	52e010ef          	jal	4b4a <sleep>
  close(open("stopforking", O_CREATE|O_RDWR));
    3620:	20200593          	li	a1,514
    3624:	00003517          	auipc	a0,0x3
    3628:	4ec50513          	add	a0,a0,1260 # 6b10 <malloc+0x1b88>
    362c:	4ce010ef          	jal	4afa <open>
    3630:	4b2010ef          	jal	4ae2 <close>
  wait(0);
    3634:	4501                	li	a0,0
    3636:	48c010ef          	jal	4ac2 <wait>
  sleep(10); // one second
    363a:	4529                	li	a0,10
    363c:	50e010ef          	jal	4b4a <sleep>
}
    3640:	60e2                	ld	ra,24(sp)
    3642:	6442                	ld	s0,16(sp)
    3644:	64a2                	ld	s1,8(sp)
    3646:	6105                	add	sp,sp,32
    3648:	8082                	ret
    printf("%s: fork failed", s);
    364a:	85a6                	mv	a1,s1
    364c:	00002517          	auipc	a0,0x2
    3650:	4ac50513          	add	a0,a0,1196 # 5af8 <malloc+0xb70>
    3654:	081010ef          	jal	4ed4 <printf>
    exit(1);
    3658:	4505                	li	a0,1
    365a:	460010ef          	jal	4aba <exit>
      int fd = open("stopforking", 0);
    365e:	00003497          	auipc	s1,0x3
    3662:	4b248493          	add	s1,s1,1202 # 6b10 <malloc+0x1b88>
    3666:	4581                	li	a1,0
    3668:	8526                	mv	a0,s1
    366a:	490010ef          	jal	4afa <open>
      if(fd >= 0){
    366e:	02055163          	bgez	a0,3690 <forkforkfork+0x98>
      if(fork() < 0){
    3672:	440010ef          	jal	4ab2 <fork>
    3676:	fe0558e3          	bgez	a0,3666 <forkforkfork+0x6e>
        close(open("stopforking", O_CREATE|O_RDWR));
    367a:	20200593          	li	a1,514
    367e:	00003517          	auipc	a0,0x3
    3682:	49250513          	add	a0,a0,1170 # 6b10 <malloc+0x1b88>
    3686:	474010ef          	jal	4afa <open>
    368a:	458010ef          	jal	4ae2 <close>
    368e:	bfe1                	j	3666 <forkforkfork+0x6e>
        exit(0);
    3690:	4501                	li	a0,0
    3692:	428010ef          	jal	4aba <exit>

0000000000003696 <killstatus>:
{
    3696:	7139                	add	sp,sp,-64
    3698:	fc06                	sd	ra,56(sp)
    369a:	f822                	sd	s0,48(sp)
    369c:	f426                	sd	s1,40(sp)
    369e:	f04a                	sd	s2,32(sp)
    36a0:	ec4e                	sd	s3,24(sp)
    36a2:	e852                	sd	s4,16(sp)
    36a4:	0080                	add	s0,sp,64
    36a6:	8a2a                	mv	s4,a0
    36a8:	06400913          	li	s2,100
    if(xst != -1) {
    36ac:	59fd                	li	s3,-1
    int pid1 = fork();
    36ae:	404010ef          	jal	4ab2 <fork>
    36b2:	84aa                	mv	s1,a0
    if(pid1 < 0){
    36b4:	02054763          	bltz	a0,36e2 <killstatus+0x4c>
    if(pid1 == 0){
    36b8:	cd1d                	beqz	a0,36f6 <killstatus+0x60>
    sleep(1);
    36ba:	4505                	li	a0,1
    36bc:	48e010ef          	jal	4b4a <sleep>
    kill(pid1);
    36c0:	8526                	mv	a0,s1
    36c2:	428010ef          	jal	4aea <kill>
    wait(&xst);
    36c6:	fcc40513          	add	a0,s0,-52
    36ca:	3f8010ef          	jal	4ac2 <wait>
    if(xst != -1) {
    36ce:	fcc42783          	lw	a5,-52(s0)
    36d2:	03379563          	bne	a5,s3,36fc <killstatus+0x66>
  for(int i = 0; i < 100; i++){
    36d6:	397d                	addw	s2,s2,-1
    36d8:	fc091be3          	bnez	s2,36ae <killstatus+0x18>
  exit(0);
    36dc:	4501                	li	a0,0
    36de:	3dc010ef          	jal	4aba <exit>
      printf("%s: fork failed\n", s);
    36e2:	85d2                	mv	a1,s4
    36e4:	00002517          	auipc	a0,0x2
    36e8:	25450513          	add	a0,a0,596 # 5938 <malloc+0x9b0>
    36ec:	7e8010ef          	jal	4ed4 <printf>
      exit(1);
    36f0:	4505                	li	a0,1
    36f2:	3c8010ef          	jal	4aba <exit>
        getpid();
    36f6:	444010ef          	jal	4b3a <getpid>
      while(1) {
    36fa:	bff5                	j	36f6 <killstatus+0x60>
       printf("%s: status should be -1\n", s);
    36fc:	85d2                	mv	a1,s4
    36fe:	00003517          	auipc	a0,0x3
    3702:	42250513          	add	a0,a0,1058 # 6b20 <malloc+0x1b98>
    3706:	7ce010ef          	jal	4ed4 <printf>
       exit(1);
    370a:	4505                	li	a0,1
    370c:	3ae010ef          	jal	4aba <exit>

0000000000003710 <preempt>:
{
    3710:	7139                	add	sp,sp,-64
    3712:	fc06                	sd	ra,56(sp)
    3714:	f822                	sd	s0,48(sp)
    3716:	f426                	sd	s1,40(sp)
    3718:	f04a                	sd	s2,32(sp)
    371a:	ec4e                	sd	s3,24(sp)
    371c:	e852                	sd	s4,16(sp)
    371e:	0080                	add	s0,sp,64
    3720:	892a                	mv	s2,a0
  pid1 = fork();
    3722:	390010ef          	jal	4ab2 <fork>
  if(pid1 < 0) {
    3726:	00054563          	bltz	a0,3730 <preempt+0x20>
    372a:	84aa                	mv	s1,a0
  if(pid1 == 0)
    372c:	ed01                	bnez	a0,3744 <preempt+0x34>
    for(;;)
    372e:	a001                	j	372e <preempt+0x1e>
    printf("%s: fork failed", s);
    3730:	85ca                	mv	a1,s2
    3732:	00002517          	auipc	a0,0x2
    3736:	3c650513          	add	a0,a0,966 # 5af8 <malloc+0xb70>
    373a:	79a010ef          	jal	4ed4 <printf>
    exit(1);
    373e:	4505                	li	a0,1
    3740:	37a010ef          	jal	4aba <exit>
  pid2 = fork();
    3744:	36e010ef          	jal	4ab2 <fork>
    3748:	89aa                	mv	s3,a0
  if(pid2 < 0) {
    374a:	00054463          	bltz	a0,3752 <preempt+0x42>
  if(pid2 == 0)
    374e:	ed01                	bnez	a0,3766 <preempt+0x56>
    for(;;)
    3750:	a001                	j	3750 <preempt+0x40>
    printf("%s: fork failed\n", s);
    3752:	85ca                	mv	a1,s2
    3754:	00002517          	auipc	a0,0x2
    3758:	1e450513          	add	a0,a0,484 # 5938 <malloc+0x9b0>
    375c:	778010ef          	jal	4ed4 <printf>
    exit(1);
    3760:	4505                	li	a0,1
    3762:	358010ef          	jal	4aba <exit>
  pipe(pfds);
    3766:	fc840513          	add	a0,s0,-56
    376a:	360010ef          	jal	4aca <pipe>
  pid3 = fork();
    376e:	344010ef          	jal	4ab2 <fork>
    3772:	8a2a                	mv	s4,a0
  if(pid3 < 0) {
    3774:	02054863          	bltz	a0,37a4 <preempt+0x94>
  if(pid3 == 0){
    3778:	e921                	bnez	a0,37c8 <preempt+0xb8>
    close(pfds[0]);
    377a:	fc842503          	lw	a0,-56(s0)
    377e:	364010ef          	jal	4ae2 <close>
    if(write(pfds[1], "x", 1) != 1)
    3782:	4605                	li	a2,1
    3784:	00002597          	auipc	a1,0x2
    3788:	99458593          	add	a1,a1,-1644 # 5118 <malloc+0x190>
    378c:	fcc42503          	lw	a0,-52(s0)
    3790:	34a010ef          	jal	4ada <write>
    3794:	4785                	li	a5,1
    3796:	02f51163          	bne	a0,a5,37b8 <preempt+0xa8>
    close(pfds[1]);
    379a:	fcc42503          	lw	a0,-52(s0)
    379e:	344010ef          	jal	4ae2 <close>
    for(;;)
    37a2:	a001                	j	37a2 <preempt+0x92>
     printf("%s: fork failed\n", s);
    37a4:	85ca                	mv	a1,s2
    37a6:	00002517          	auipc	a0,0x2
    37aa:	19250513          	add	a0,a0,402 # 5938 <malloc+0x9b0>
    37ae:	726010ef          	jal	4ed4 <printf>
     exit(1);
    37b2:	4505                	li	a0,1
    37b4:	306010ef          	jal	4aba <exit>
      printf("%s: preempt write error", s);
    37b8:	85ca                	mv	a1,s2
    37ba:	00003517          	auipc	a0,0x3
    37be:	38650513          	add	a0,a0,902 # 6b40 <malloc+0x1bb8>
    37c2:	712010ef          	jal	4ed4 <printf>
    37c6:	bfd1                	j	379a <preempt+0x8a>
  close(pfds[1]);
    37c8:	fcc42503          	lw	a0,-52(s0)
    37cc:	316010ef          	jal	4ae2 <close>
  if(read(pfds[0], buf, sizeof(buf)) != 1){
    37d0:	660d                	lui	a2,0x3
    37d2:	00008597          	auipc	a1,0x8
    37d6:	4a658593          	add	a1,a1,1190 # bc78 <buf>
    37da:	fc842503          	lw	a0,-56(s0)
    37de:	2f4010ef          	jal	4ad2 <read>
    37e2:	4785                	li	a5,1
    37e4:	02f50163          	beq	a0,a5,3806 <preempt+0xf6>
    printf("%s: preempt read error", s);
    37e8:	85ca                	mv	a1,s2
    37ea:	00003517          	auipc	a0,0x3
    37ee:	36e50513          	add	a0,a0,878 # 6b58 <malloc+0x1bd0>
    37f2:	6e2010ef          	jal	4ed4 <printf>
}
    37f6:	70e2                	ld	ra,56(sp)
    37f8:	7442                	ld	s0,48(sp)
    37fa:	74a2                	ld	s1,40(sp)
    37fc:	7902                	ld	s2,32(sp)
    37fe:	69e2                	ld	s3,24(sp)
    3800:	6a42                	ld	s4,16(sp)
    3802:	6121                	add	sp,sp,64
    3804:	8082                	ret
  close(pfds[0]);
    3806:	fc842503          	lw	a0,-56(s0)
    380a:	2d8010ef          	jal	4ae2 <close>
  printf("kill... ");
    380e:	00003517          	auipc	a0,0x3
    3812:	36250513          	add	a0,a0,866 # 6b70 <malloc+0x1be8>
    3816:	6be010ef          	jal	4ed4 <printf>
  kill(pid1);
    381a:	8526                	mv	a0,s1
    381c:	2ce010ef          	jal	4aea <kill>
  kill(pid2);
    3820:	854e                	mv	a0,s3
    3822:	2c8010ef          	jal	4aea <kill>
  kill(pid3);
    3826:	8552                	mv	a0,s4
    3828:	2c2010ef          	jal	4aea <kill>
  printf("wait... ");
    382c:	00003517          	auipc	a0,0x3
    3830:	35450513          	add	a0,a0,852 # 6b80 <malloc+0x1bf8>
    3834:	6a0010ef          	jal	4ed4 <printf>
  wait(0);
    3838:	4501                	li	a0,0
    383a:	288010ef          	jal	4ac2 <wait>
  wait(0);
    383e:	4501                	li	a0,0
    3840:	282010ef          	jal	4ac2 <wait>
  wait(0);
    3844:	4501                	li	a0,0
    3846:	27c010ef          	jal	4ac2 <wait>
    384a:	b775                	j	37f6 <preempt+0xe6>

000000000000384c <reparent>:
{
    384c:	7179                	add	sp,sp,-48
    384e:	f406                	sd	ra,40(sp)
    3850:	f022                	sd	s0,32(sp)
    3852:	ec26                	sd	s1,24(sp)
    3854:	e84a                	sd	s2,16(sp)
    3856:	e44e                	sd	s3,8(sp)
    3858:	e052                	sd	s4,0(sp)
    385a:	1800                	add	s0,sp,48
    385c:	89aa                	mv	s3,a0
  int master_pid = getpid();
    385e:	2dc010ef          	jal	4b3a <getpid>
    3862:	8a2a                	mv	s4,a0
    3864:	0c800913          	li	s2,200
    int pid = fork();
    3868:	24a010ef          	jal	4ab2 <fork>
    386c:	84aa                	mv	s1,a0
    if(pid < 0){
    386e:	00054e63          	bltz	a0,388a <reparent+0x3e>
    if(pid){
    3872:	c121                	beqz	a0,38b2 <reparent+0x66>
      if(wait(0) != pid){
    3874:	4501                	li	a0,0
    3876:	24c010ef          	jal	4ac2 <wait>
    387a:	02951263          	bne	a0,s1,389e <reparent+0x52>
  for(int i = 0; i < 200; i++){
    387e:	397d                	addw	s2,s2,-1
    3880:	fe0914e3          	bnez	s2,3868 <reparent+0x1c>
  exit(0);
    3884:	4501                	li	a0,0
    3886:	234010ef          	jal	4aba <exit>
      printf("%s: fork failed\n", s);
    388a:	85ce                	mv	a1,s3
    388c:	00002517          	auipc	a0,0x2
    3890:	0ac50513          	add	a0,a0,172 # 5938 <malloc+0x9b0>
    3894:	640010ef          	jal	4ed4 <printf>
      exit(1);
    3898:	4505                	li	a0,1
    389a:	220010ef          	jal	4aba <exit>
        printf("%s: wait wrong pid\n", s);
    389e:	85ce                	mv	a1,s3
    38a0:	00002517          	auipc	a0,0x2
    38a4:	22050513          	add	a0,a0,544 # 5ac0 <malloc+0xb38>
    38a8:	62c010ef          	jal	4ed4 <printf>
        exit(1);
    38ac:	4505                	li	a0,1
    38ae:	20c010ef          	jal	4aba <exit>
      int pid2 = fork();
    38b2:	200010ef          	jal	4ab2 <fork>
      if(pid2 < 0){
    38b6:	00054563          	bltz	a0,38c0 <reparent+0x74>
      exit(0);
    38ba:	4501                	li	a0,0
    38bc:	1fe010ef          	jal	4aba <exit>
        kill(master_pid);
    38c0:	8552                	mv	a0,s4
    38c2:	228010ef          	jal	4aea <kill>
        exit(1);
    38c6:	4505                	li	a0,1
    38c8:	1f2010ef          	jal	4aba <exit>

00000000000038cc <sbrkfail>:
{
    38cc:	7119                	add	sp,sp,-128
    38ce:	fc86                	sd	ra,120(sp)
    38d0:	f8a2                	sd	s0,112(sp)
    38d2:	f4a6                	sd	s1,104(sp)
    38d4:	f0ca                	sd	s2,96(sp)
    38d6:	ecce                	sd	s3,88(sp)
    38d8:	e8d2                	sd	s4,80(sp)
    38da:	e4d6                	sd	s5,72(sp)
    38dc:	0100                	add	s0,sp,128
    38de:	8aaa                	mv	s5,a0
  if(pipe(fds) != 0){
    38e0:	fb040513          	add	a0,s0,-80
    38e4:	1e6010ef          	jal	4aca <pipe>
    38e8:	e901                	bnez	a0,38f8 <sbrkfail+0x2c>
    38ea:	f8040493          	add	s1,s0,-128
    38ee:	fa840993          	add	s3,s0,-88
    38f2:	8926                	mv	s2,s1
    if(pids[i] != -1)
    38f4:	5a7d                	li	s4,-1
    38f6:	a0a1                	j	393e <sbrkfail+0x72>
    printf("%s: pipe() failed\n", s);
    38f8:	85d6                	mv	a1,s5
    38fa:	00002517          	auipc	a0,0x2
    38fe:	14650513          	add	a0,a0,326 # 5a40 <malloc+0xab8>
    3902:	5d2010ef          	jal	4ed4 <printf>
    exit(1);
    3906:	4505                	li	a0,1
    3908:	1b2010ef          	jal	4aba <exit>
      sbrk(BIG - (uint64)sbrk(0));
    390c:	236010ef          	jal	4b42 <sbrk>
    3910:	064007b7          	lui	a5,0x6400
    3914:	40a7853b          	subw	a0,a5,a0
    3918:	22a010ef          	jal	4b42 <sbrk>
      write(fds[1], "x", 1);
    391c:	4605                	li	a2,1
    391e:	00001597          	auipc	a1,0x1
    3922:	7fa58593          	add	a1,a1,2042 # 5118 <malloc+0x190>
    3926:	fb442503          	lw	a0,-76(s0)
    392a:	1b0010ef          	jal	4ada <write>
      for(;;) sleep(1000);
    392e:	3e800513          	li	a0,1000
    3932:	218010ef          	jal	4b4a <sleep>
    3936:	bfe5                	j	392e <sbrkfail+0x62>
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    3938:	0911                	add	s2,s2,4
    393a:	03390163          	beq	s2,s3,395c <sbrkfail+0x90>
    if((pids[i] = fork()) == 0){
    393e:	174010ef          	jal	4ab2 <fork>
    3942:	00a92023          	sw	a0,0(s2)
    3946:	d179                	beqz	a0,390c <sbrkfail+0x40>
    if(pids[i] != -1)
    3948:	ff4508e3          	beq	a0,s4,3938 <sbrkfail+0x6c>
      read(fds[0], &scratch, 1);
    394c:	4605                	li	a2,1
    394e:	faf40593          	add	a1,s0,-81
    3952:	fb042503          	lw	a0,-80(s0)
    3956:	17c010ef          	jal	4ad2 <read>
    395a:	bff9                	j	3938 <sbrkfail+0x6c>
  c = sbrk(PGSIZE);
    395c:	6505                	lui	a0,0x1
    395e:	1e4010ef          	jal	4b42 <sbrk>
    3962:	8a2a                	mv	s4,a0
    if(pids[i] == -1)
    3964:	597d                	li	s2,-1
    3966:	a021                	j	396e <sbrkfail+0xa2>
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    3968:	0491                	add	s1,s1,4
    396a:	01348b63          	beq	s1,s3,3980 <sbrkfail+0xb4>
    if(pids[i] == -1)
    396e:	4088                	lw	a0,0(s1)
    3970:	ff250ce3          	beq	a0,s2,3968 <sbrkfail+0x9c>
    kill(pids[i]);
    3974:	176010ef          	jal	4aea <kill>
    wait(0);
    3978:	4501                	li	a0,0
    397a:	148010ef          	jal	4ac2 <wait>
    397e:	b7ed                	j	3968 <sbrkfail+0x9c>
  if(c == (char*)0xffffffffffffffffL){
    3980:	57fd                	li	a5,-1
    3982:	02fa0d63          	beq	s4,a5,39bc <sbrkfail+0xf0>
  pid = fork();
    3986:	12c010ef          	jal	4ab2 <fork>
    398a:	84aa                	mv	s1,a0
  if(pid < 0){
    398c:	04054263          	bltz	a0,39d0 <sbrkfail+0x104>
  if(pid == 0){
    3990:	c931                	beqz	a0,39e4 <sbrkfail+0x118>
  wait(&xstatus);
    3992:	fbc40513          	add	a0,s0,-68
    3996:	12c010ef          	jal	4ac2 <wait>
  if(xstatus != -1 && xstatus != 2)
    399a:	fbc42783          	lw	a5,-68(s0)
    399e:	577d                	li	a4,-1
    39a0:	00e78563          	beq	a5,a4,39aa <sbrkfail+0xde>
    39a4:	4709                	li	a4,2
    39a6:	06e79d63          	bne	a5,a4,3a20 <sbrkfail+0x154>
}
    39aa:	70e6                	ld	ra,120(sp)
    39ac:	7446                	ld	s0,112(sp)
    39ae:	74a6                	ld	s1,104(sp)
    39b0:	7906                	ld	s2,96(sp)
    39b2:	69e6                	ld	s3,88(sp)
    39b4:	6a46                	ld	s4,80(sp)
    39b6:	6aa6                	ld	s5,72(sp)
    39b8:	6109                	add	sp,sp,128
    39ba:	8082                	ret
    printf("%s: failed sbrk leaked memory\n", s);
    39bc:	85d6                	mv	a1,s5
    39be:	00003517          	auipc	a0,0x3
    39c2:	1d250513          	add	a0,a0,466 # 6b90 <malloc+0x1c08>
    39c6:	50e010ef          	jal	4ed4 <printf>
    exit(1);
    39ca:	4505                	li	a0,1
    39cc:	0ee010ef          	jal	4aba <exit>
    printf("%s: fork failed\n", s);
    39d0:	85d6                	mv	a1,s5
    39d2:	00002517          	auipc	a0,0x2
    39d6:	f6650513          	add	a0,a0,-154 # 5938 <malloc+0x9b0>
    39da:	4fa010ef          	jal	4ed4 <printf>
    exit(1);
    39de:	4505                	li	a0,1
    39e0:	0da010ef          	jal	4aba <exit>
    a = sbrk(0);
    39e4:	4501                	li	a0,0
    39e6:	15c010ef          	jal	4b42 <sbrk>
    39ea:	892a                	mv	s2,a0
    sbrk(10*BIG);
    39ec:	3e800537          	lui	a0,0x3e800
    39f0:	152010ef          	jal	4b42 <sbrk>
    for (i = 0; i < 10*BIG; i += PGSIZE) {
    39f4:	87ca                	mv	a5,s2
    39f6:	3e800737          	lui	a4,0x3e800
    39fa:	993a                	add	s2,s2,a4
    39fc:	6705                	lui	a4,0x1
      n += *(a+i);
    39fe:	0007c683          	lbu	a3,0(a5) # 6400000 <base+0x63f1370>
    3a02:	9cb5                	addw	s1,s1,a3
    for (i = 0; i < 10*BIG; i += PGSIZE) {
    3a04:	97ba                	add	a5,a5,a4
    3a06:	ff279ce3          	bne	a5,s2,39fe <sbrkfail+0x132>
    printf("%s: allocate a lot of memory succeeded %d\n", s, n);
    3a0a:	8626                	mv	a2,s1
    3a0c:	85d6                	mv	a1,s5
    3a0e:	00003517          	auipc	a0,0x3
    3a12:	1a250513          	add	a0,a0,418 # 6bb0 <malloc+0x1c28>
    3a16:	4be010ef          	jal	4ed4 <printf>
    exit(1);
    3a1a:	4505                	li	a0,1
    3a1c:	09e010ef          	jal	4aba <exit>
    exit(1);
    3a20:	4505                	li	a0,1
    3a22:	098010ef          	jal	4aba <exit>

0000000000003a26 <mem>:
{
    3a26:	7139                	add	sp,sp,-64
    3a28:	fc06                	sd	ra,56(sp)
    3a2a:	f822                	sd	s0,48(sp)
    3a2c:	f426                	sd	s1,40(sp)
    3a2e:	f04a                	sd	s2,32(sp)
    3a30:	ec4e                	sd	s3,24(sp)
    3a32:	0080                	add	s0,sp,64
    3a34:	89aa                	mv	s3,a0
  if((pid = fork()) == 0){
    3a36:	07c010ef          	jal	4ab2 <fork>
    m1 = 0;
    3a3a:	4481                	li	s1,0
    while((m2 = malloc(10001)) != 0){
    3a3c:	6909                	lui	s2,0x2
    3a3e:	71190913          	add	s2,s2,1809 # 2711 <fourteen+0xd1>
  if((pid = fork()) == 0){
    3a42:	cd11                	beqz	a0,3a5e <mem+0x38>
    wait(&xstatus);
    3a44:	fcc40513          	add	a0,s0,-52
    3a48:	07a010ef          	jal	4ac2 <wait>
    if(xstatus == -1){
    3a4c:	fcc42503          	lw	a0,-52(s0)
    3a50:	57fd                	li	a5,-1
    3a52:	04f50363          	beq	a0,a5,3a98 <mem+0x72>
    exit(xstatus);
    3a56:	064010ef          	jal	4aba <exit>
      *(char**)m2 = m1;
    3a5a:	e104                	sd	s1,0(a0)
      m1 = m2;
    3a5c:	84aa                	mv	s1,a0
    while((m2 = malloc(10001)) != 0){
    3a5e:	854a                	mv	a0,s2
    3a60:	528010ef          	jal	4f88 <malloc>
    3a64:	f97d                	bnez	a0,3a5a <mem+0x34>
    while(m1){
    3a66:	c491                	beqz	s1,3a72 <mem+0x4c>
      m2 = *(char**)m1;
    3a68:	8526                	mv	a0,s1
    3a6a:	6084                	ld	s1,0(s1)
      free(m1);
    3a6c:	49a010ef          	jal	4f06 <free>
    while(m1){
    3a70:	fce5                	bnez	s1,3a68 <mem+0x42>
    m1 = malloc(1024*20);
    3a72:	6515                	lui	a0,0x5
    3a74:	514010ef          	jal	4f88 <malloc>
    if(m1 == 0){
    3a78:	c511                	beqz	a0,3a84 <mem+0x5e>
    free(m1);
    3a7a:	48c010ef          	jal	4f06 <free>
    exit(0);
    3a7e:	4501                	li	a0,0
    3a80:	03a010ef          	jal	4aba <exit>
      printf("%s: couldn't allocate mem?!!\n", s);
    3a84:	85ce                	mv	a1,s3
    3a86:	00003517          	auipc	a0,0x3
    3a8a:	15a50513          	add	a0,a0,346 # 6be0 <malloc+0x1c58>
    3a8e:	446010ef          	jal	4ed4 <printf>
      exit(1);
    3a92:	4505                	li	a0,1
    3a94:	026010ef          	jal	4aba <exit>
      exit(0);
    3a98:	4501                	li	a0,0
    3a9a:	020010ef          	jal	4aba <exit>

0000000000003a9e <sharedfd>:
{
    3a9e:	7159                	add	sp,sp,-112
    3aa0:	f486                	sd	ra,104(sp)
    3aa2:	f0a2                	sd	s0,96(sp)
    3aa4:	eca6                	sd	s1,88(sp)
    3aa6:	e8ca                	sd	s2,80(sp)
    3aa8:	e4ce                	sd	s3,72(sp)
    3aaa:	e0d2                	sd	s4,64(sp)
    3aac:	fc56                	sd	s5,56(sp)
    3aae:	f85a                	sd	s6,48(sp)
    3ab0:	f45e                	sd	s7,40(sp)
    3ab2:	1880                	add	s0,sp,112
    3ab4:	8a2a                	mv	s4,a0
  unlink("sharedfd");
    3ab6:	00003517          	auipc	a0,0x3
    3aba:	14a50513          	add	a0,a0,330 # 6c00 <malloc+0x1c78>
    3abe:	04c010ef          	jal	4b0a <unlink>
  fd = open("sharedfd", O_CREATE|O_RDWR);
    3ac2:	20200593          	li	a1,514
    3ac6:	00003517          	auipc	a0,0x3
    3aca:	13a50513          	add	a0,a0,314 # 6c00 <malloc+0x1c78>
    3ace:	02c010ef          	jal	4afa <open>
  if(fd < 0){
    3ad2:	04054263          	bltz	a0,3b16 <sharedfd+0x78>
    3ad6:	892a                	mv	s2,a0
  pid = fork();
    3ad8:	7db000ef          	jal	4ab2 <fork>
    3adc:	89aa                	mv	s3,a0
  memset(buf, pid==0?'c':'p', sizeof(buf));
    3ade:	07000593          	li	a1,112
    3ae2:	e119                	bnez	a0,3ae8 <sharedfd+0x4a>
    3ae4:	06300593          	li	a1,99
    3ae8:	4629                	li	a2,10
    3aea:	fa040513          	add	a0,s0,-96
    3aee:	537000ef          	jal	4824 <memset>
    3af2:	3e800493          	li	s1,1000
    if(write(fd, buf, sizeof(buf)) != sizeof(buf)){
    3af6:	4629                	li	a2,10
    3af8:	fa040593          	add	a1,s0,-96
    3afc:	854a                	mv	a0,s2
    3afe:	7dd000ef          	jal	4ada <write>
    3b02:	47a9                	li	a5,10
    3b04:	02f51363          	bne	a0,a5,3b2a <sharedfd+0x8c>
  for(i = 0; i < N; i++){
    3b08:	34fd                	addw	s1,s1,-1
    3b0a:	f4f5                	bnez	s1,3af6 <sharedfd+0x58>
  if(pid == 0) {
    3b0c:	02099963          	bnez	s3,3b3e <sharedfd+0xa0>
    exit(0);
    3b10:	4501                	li	a0,0
    3b12:	7a9000ef          	jal	4aba <exit>
    printf("%s: cannot open sharedfd for writing", s);
    3b16:	85d2                	mv	a1,s4
    3b18:	00003517          	auipc	a0,0x3
    3b1c:	0f850513          	add	a0,a0,248 # 6c10 <malloc+0x1c88>
    3b20:	3b4010ef          	jal	4ed4 <printf>
    exit(1);
    3b24:	4505                	li	a0,1
    3b26:	795000ef          	jal	4aba <exit>
      printf("%s: write sharedfd failed\n", s);
    3b2a:	85d2                	mv	a1,s4
    3b2c:	00003517          	auipc	a0,0x3
    3b30:	10c50513          	add	a0,a0,268 # 6c38 <malloc+0x1cb0>
    3b34:	3a0010ef          	jal	4ed4 <printf>
      exit(1);
    3b38:	4505                	li	a0,1
    3b3a:	781000ef          	jal	4aba <exit>
    wait(&xstatus);
    3b3e:	f9c40513          	add	a0,s0,-100
    3b42:	781000ef          	jal	4ac2 <wait>
    if(xstatus != 0)
    3b46:	f9c42983          	lw	s3,-100(s0)
    3b4a:	00098563          	beqz	s3,3b54 <sharedfd+0xb6>
      exit(xstatus);
    3b4e:	854e                	mv	a0,s3
    3b50:	76b000ef          	jal	4aba <exit>
  close(fd);
    3b54:	854a                	mv	a0,s2
    3b56:	78d000ef          	jal	4ae2 <close>
  fd = open("sharedfd", 0);
    3b5a:	4581                	li	a1,0
    3b5c:	00003517          	auipc	a0,0x3
    3b60:	0a450513          	add	a0,a0,164 # 6c00 <malloc+0x1c78>
    3b64:	797000ef          	jal	4afa <open>
    3b68:	8baa                	mv	s7,a0
  nc = np = 0;
    3b6a:	8ace                	mv	s5,s3
  if(fd < 0){
    3b6c:	02054363          	bltz	a0,3b92 <sharedfd+0xf4>
    3b70:	faa40913          	add	s2,s0,-86
      if(buf[i] == 'c')
    3b74:	06300493          	li	s1,99
      if(buf[i] == 'p')
    3b78:	07000b13          	li	s6,112
  while((n = read(fd, buf, sizeof(buf))) > 0){
    3b7c:	4629                	li	a2,10
    3b7e:	fa040593          	add	a1,s0,-96
    3b82:	855e                	mv	a0,s7
    3b84:	74f000ef          	jal	4ad2 <read>
    3b88:	02a05b63          	blez	a0,3bbe <sharedfd+0x120>
    3b8c:	fa040793          	add	a5,s0,-96
    3b90:	a839                	j	3bae <sharedfd+0x110>
    printf("%s: cannot open sharedfd for reading\n", s);
    3b92:	85d2                	mv	a1,s4
    3b94:	00003517          	auipc	a0,0x3
    3b98:	0c450513          	add	a0,a0,196 # 6c58 <malloc+0x1cd0>
    3b9c:	338010ef          	jal	4ed4 <printf>
    exit(1);
    3ba0:	4505                	li	a0,1
    3ba2:	719000ef          	jal	4aba <exit>
        nc++;
    3ba6:	2985                	addw	s3,s3,1
    for(i = 0; i < sizeof(buf); i++){
    3ba8:	0785                	add	a5,a5,1
    3baa:	fd2789e3          	beq	a5,s2,3b7c <sharedfd+0xde>
      if(buf[i] == 'c')
    3bae:	0007c703          	lbu	a4,0(a5)
    3bb2:	fe970ae3          	beq	a4,s1,3ba6 <sharedfd+0x108>
      if(buf[i] == 'p')
    3bb6:	ff6719e3          	bne	a4,s6,3ba8 <sharedfd+0x10a>
        np++;
    3bba:	2a85                	addw	s5,s5,1
    3bbc:	b7f5                	j	3ba8 <sharedfd+0x10a>
  close(fd);
    3bbe:	855e                	mv	a0,s7
    3bc0:	723000ef          	jal	4ae2 <close>
  unlink("sharedfd");
    3bc4:	00003517          	auipc	a0,0x3
    3bc8:	03c50513          	add	a0,a0,60 # 6c00 <malloc+0x1c78>
    3bcc:	73f000ef          	jal	4b0a <unlink>
  if(nc == N*SZ && np == N*SZ){
    3bd0:	6789                	lui	a5,0x2
    3bd2:	71078793          	add	a5,a5,1808 # 2710 <fourteen+0xd0>
    3bd6:	00f99763          	bne	s3,a5,3be4 <sharedfd+0x146>
    3bda:	6789                	lui	a5,0x2
    3bdc:	71078793          	add	a5,a5,1808 # 2710 <fourteen+0xd0>
    3be0:	00fa8c63          	beq	s5,a5,3bf8 <sharedfd+0x15a>
    printf("%s: nc/np test fails\n", s);
    3be4:	85d2                	mv	a1,s4
    3be6:	00003517          	auipc	a0,0x3
    3bea:	09a50513          	add	a0,a0,154 # 6c80 <malloc+0x1cf8>
    3bee:	2e6010ef          	jal	4ed4 <printf>
    exit(1);
    3bf2:	4505                	li	a0,1
    3bf4:	6c7000ef          	jal	4aba <exit>
    exit(0);
    3bf8:	4501                	li	a0,0
    3bfa:	6c1000ef          	jal	4aba <exit>

0000000000003bfe <fourfiles>:
{
    3bfe:	7135                	add	sp,sp,-160
    3c00:	ed06                	sd	ra,152(sp)
    3c02:	e922                	sd	s0,144(sp)
    3c04:	e526                	sd	s1,136(sp)
    3c06:	e14a                	sd	s2,128(sp)
    3c08:	fcce                	sd	s3,120(sp)
    3c0a:	f8d2                	sd	s4,112(sp)
    3c0c:	f4d6                	sd	s5,104(sp)
    3c0e:	f0da                	sd	s6,96(sp)
    3c10:	ecde                	sd	s7,88(sp)
    3c12:	e8e2                	sd	s8,80(sp)
    3c14:	e4e6                	sd	s9,72(sp)
    3c16:	e0ea                	sd	s10,64(sp)
    3c18:	fc6e                	sd	s11,56(sp)
    3c1a:	1100                	add	s0,sp,160
    3c1c:	8caa                	mv	s9,a0
  char *names[] = { "f0", "f1", "f2", "f3" };
    3c1e:	00003797          	auipc	a5,0x3
    3c22:	07a78793          	add	a5,a5,122 # 6c98 <malloc+0x1d10>
    3c26:	f6f43823          	sd	a5,-144(s0)
    3c2a:	00003797          	auipc	a5,0x3
    3c2e:	07678793          	add	a5,a5,118 # 6ca0 <malloc+0x1d18>
    3c32:	f6f43c23          	sd	a5,-136(s0)
    3c36:	00003797          	auipc	a5,0x3
    3c3a:	07278793          	add	a5,a5,114 # 6ca8 <malloc+0x1d20>
    3c3e:	f8f43023          	sd	a5,-128(s0)
    3c42:	00003797          	auipc	a5,0x3
    3c46:	06e78793          	add	a5,a5,110 # 6cb0 <malloc+0x1d28>
    3c4a:	f8f43423          	sd	a5,-120(s0)
  for(pi = 0; pi < NCHILD; pi++){
    3c4e:	f7040b93          	add	s7,s0,-144
  char *names[] = { "f0", "f1", "f2", "f3" };
    3c52:	895e                	mv	s2,s7
  for(pi = 0; pi < NCHILD; pi++){
    3c54:	4481                	li	s1,0
    3c56:	4a11                	li	s4,4
    fname = names[pi];
    3c58:	00093983          	ld	s3,0(s2)
    unlink(fname);
    3c5c:	854e                	mv	a0,s3
    3c5e:	6ad000ef          	jal	4b0a <unlink>
    pid = fork();
    3c62:	651000ef          	jal	4ab2 <fork>
    if(pid < 0){
    3c66:	02054e63          	bltz	a0,3ca2 <fourfiles+0xa4>
    if(pid == 0){
    3c6a:	c531                	beqz	a0,3cb6 <fourfiles+0xb8>
  for(pi = 0; pi < NCHILD; pi++){
    3c6c:	2485                	addw	s1,s1,1
    3c6e:	0921                	add	s2,s2,8
    3c70:	ff4494e3          	bne	s1,s4,3c58 <fourfiles+0x5a>
    3c74:	4491                	li	s1,4
    wait(&xstatus);
    3c76:	f6c40513          	add	a0,s0,-148
    3c7a:	649000ef          	jal	4ac2 <wait>
    if(xstatus != 0)
    3c7e:	f6c42a83          	lw	s5,-148(s0)
    3c82:	0a0a9463          	bnez	s5,3d2a <fourfiles+0x12c>
  for(pi = 0; pi < NCHILD; pi++){
    3c86:	34fd                	addw	s1,s1,-1
    3c88:	f4fd                	bnez	s1,3c76 <fourfiles+0x78>
    3c8a:	03000b13          	li	s6,48
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3c8e:	00008a17          	auipc	s4,0x8
    3c92:	feaa0a13          	add	s4,s4,-22 # bc78 <buf>
    if(total != N*SZ){
    3c96:	6d05                	lui	s10,0x1
    3c98:	770d0d13          	add	s10,s10,1904 # 1770 <forkfork+0x4c>
  for(i = 0; i < NCHILD; i++){
    3c9c:	03400d93          	li	s11,52
    3ca0:	a0ed                	j	3d8a <fourfiles+0x18c>
      printf("%s: fork failed\n", s);
    3ca2:	85e6                	mv	a1,s9
    3ca4:	00002517          	auipc	a0,0x2
    3ca8:	c9450513          	add	a0,a0,-876 # 5938 <malloc+0x9b0>
    3cac:	228010ef          	jal	4ed4 <printf>
      exit(1);
    3cb0:	4505                	li	a0,1
    3cb2:	609000ef          	jal	4aba <exit>
      fd = open(fname, O_CREATE | O_RDWR);
    3cb6:	20200593          	li	a1,514
    3cba:	854e                	mv	a0,s3
    3cbc:	63f000ef          	jal	4afa <open>
    3cc0:	892a                	mv	s2,a0
      if(fd < 0){
    3cc2:	04054163          	bltz	a0,3d04 <fourfiles+0x106>
      memset(buf, '0'+pi, SZ);
    3cc6:	1f400613          	li	a2,500
    3cca:	0304859b          	addw	a1,s1,48
    3cce:	00008517          	auipc	a0,0x8
    3cd2:	faa50513          	add	a0,a0,-86 # bc78 <buf>
    3cd6:	34f000ef          	jal	4824 <memset>
    3cda:	44b1                	li	s1,12
        if((n = write(fd, buf, SZ)) != SZ){
    3cdc:	00008997          	auipc	s3,0x8
    3ce0:	f9c98993          	add	s3,s3,-100 # bc78 <buf>
    3ce4:	1f400613          	li	a2,500
    3ce8:	85ce                	mv	a1,s3
    3cea:	854a                	mv	a0,s2
    3cec:	5ef000ef          	jal	4ada <write>
    3cf0:	85aa                	mv	a1,a0
    3cf2:	1f400793          	li	a5,500
    3cf6:	02f51163          	bne	a0,a5,3d18 <fourfiles+0x11a>
      for(i = 0; i < N; i++){
    3cfa:	34fd                	addw	s1,s1,-1
    3cfc:	f4e5                	bnez	s1,3ce4 <fourfiles+0xe6>
      exit(0);
    3cfe:	4501                	li	a0,0
    3d00:	5bb000ef          	jal	4aba <exit>
        printf("%s: create failed\n", s);
    3d04:	85e6                	mv	a1,s9
    3d06:	00002517          	auipc	a0,0x2
    3d0a:	cca50513          	add	a0,a0,-822 # 59d0 <malloc+0xa48>
    3d0e:	1c6010ef          	jal	4ed4 <printf>
        exit(1);
    3d12:	4505                	li	a0,1
    3d14:	5a7000ef          	jal	4aba <exit>
          printf("write failed %d\n", n);
    3d18:	00003517          	auipc	a0,0x3
    3d1c:	fa050513          	add	a0,a0,-96 # 6cb8 <malloc+0x1d30>
    3d20:	1b4010ef          	jal	4ed4 <printf>
          exit(1);
    3d24:	4505                	li	a0,1
    3d26:	595000ef          	jal	4aba <exit>
      exit(xstatus);
    3d2a:	8556                	mv	a0,s5
    3d2c:	58f000ef          	jal	4aba <exit>
          printf("%s: wrong char\n", s);
    3d30:	85e6                	mv	a1,s9
    3d32:	00003517          	auipc	a0,0x3
    3d36:	f9e50513          	add	a0,a0,-98 # 6cd0 <malloc+0x1d48>
    3d3a:	19a010ef          	jal	4ed4 <printf>
          exit(1);
    3d3e:	4505                	li	a0,1
    3d40:	57b000ef          	jal	4aba <exit>
      total += n;
    3d44:	00a9093b          	addw	s2,s2,a0
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3d48:	660d                	lui	a2,0x3
    3d4a:	85d2                	mv	a1,s4
    3d4c:	854e                	mv	a0,s3
    3d4e:	585000ef          	jal	4ad2 <read>
    3d52:	02a05063          	blez	a0,3d72 <fourfiles+0x174>
    3d56:	00008797          	auipc	a5,0x8
    3d5a:	f2278793          	add	a5,a5,-222 # bc78 <buf>
    3d5e:	00f506b3          	add	a3,a0,a5
        if(buf[j] != '0'+i){
    3d62:	0007c703          	lbu	a4,0(a5)
    3d66:	fc9715e3          	bne	a4,s1,3d30 <fourfiles+0x132>
      for(j = 0; j < n; j++){
    3d6a:	0785                	add	a5,a5,1
    3d6c:	fed79be3          	bne	a5,a3,3d62 <fourfiles+0x164>
    3d70:	bfd1                	j	3d44 <fourfiles+0x146>
    close(fd);
    3d72:	854e                	mv	a0,s3
    3d74:	56f000ef          	jal	4ae2 <close>
    if(total != N*SZ){
    3d78:	03a91463          	bne	s2,s10,3da0 <fourfiles+0x1a2>
    unlink(fname);
    3d7c:	8562                	mv	a0,s8
    3d7e:	58d000ef          	jal	4b0a <unlink>
  for(i = 0; i < NCHILD; i++){
    3d82:	0ba1                	add	s7,s7,8
    3d84:	2b05                	addw	s6,s6,1
    3d86:	03bb0763          	beq	s6,s11,3db4 <fourfiles+0x1b6>
    fname = names[i];
    3d8a:	000bbc03          	ld	s8,0(s7)
    fd = open(fname, 0);
    3d8e:	4581                	li	a1,0
    3d90:	8562                	mv	a0,s8
    3d92:	569000ef          	jal	4afa <open>
    3d96:	89aa                	mv	s3,a0
    total = 0;
    3d98:	8956                	mv	s2,s5
        if(buf[j] != '0'+i){
    3d9a:	000b049b          	sext.w	s1,s6
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3d9e:	b76d                	j	3d48 <fourfiles+0x14a>
      printf("wrong length %d\n", total);
    3da0:	85ca                	mv	a1,s2
    3da2:	00003517          	auipc	a0,0x3
    3da6:	f3e50513          	add	a0,a0,-194 # 6ce0 <malloc+0x1d58>
    3daa:	12a010ef          	jal	4ed4 <printf>
      exit(1);
    3dae:	4505                	li	a0,1
    3db0:	50b000ef          	jal	4aba <exit>
}
    3db4:	60ea                	ld	ra,152(sp)
    3db6:	644a                	ld	s0,144(sp)
    3db8:	64aa                	ld	s1,136(sp)
    3dba:	690a                	ld	s2,128(sp)
    3dbc:	79e6                	ld	s3,120(sp)
    3dbe:	7a46                	ld	s4,112(sp)
    3dc0:	7aa6                	ld	s5,104(sp)
    3dc2:	7b06                	ld	s6,96(sp)
    3dc4:	6be6                	ld	s7,88(sp)
    3dc6:	6c46                	ld	s8,80(sp)
    3dc8:	6ca6                	ld	s9,72(sp)
    3dca:	6d06                	ld	s10,64(sp)
    3dcc:	7de2                	ld	s11,56(sp)
    3dce:	610d                	add	sp,sp,160
    3dd0:	8082                	ret

0000000000003dd2 <concreate>:
{
    3dd2:	7135                	add	sp,sp,-160
    3dd4:	ed06                	sd	ra,152(sp)
    3dd6:	e922                	sd	s0,144(sp)
    3dd8:	e526                	sd	s1,136(sp)
    3dda:	e14a                	sd	s2,128(sp)
    3ddc:	fcce                	sd	s3,120(sp)
    3dde:	f8d2                	sd	s4,112(sp)
    3de0:	f4d6                	sd	s5,104(sp)
    3de2:	f0da                	sd	s6,96(sp)
    3de4:	ecde                	sd	s7,88(sp)
    3de6:	1100                	add	s0,sp,160
    3de8:	89aa                	mv	s3,a0
  file[0] = 'C';
    3dea:	04300793          	li	a5,67
    3dee:	faf40423          	sb	a5,-88(s0)
  file[2] = '\0';
    3df2:	fa040523          	sb	zero,-86(s0)
  for(i = 0; i < N; i++){
    3df6:	4901                	li	s2,0
    if(pid && (i % 3) == 1){
    3df8:	4b0d                	li	s6,3
    3dfa:	4a85                	li	s5,1
      link("C0", file);
    3dfc:	00003b97          	auipc	s7,0x3
    3e00:	efcb8b93          	add	s7,s7,-260 # 6cf8 <malloc+0x1d70>
  for(i = 0; i < N; i++){
    3e04:	02800a13          	li	s4,40
    3e08:	a41d                	j	402e <concreate+0x25c>
      link("C0", file);
    3e0a:	fa840593          	add	a1,s0,-88
    3e0e:	855e                	mv	a0,s7
    3e10:	50b000ef          	jal	4b1a <link>
    if(pid == 0) {
    3e14:	a411                	j	4018 <concreate+0x246>
    } else if(pid == 0 && (i % 5) == 1){
    3e16:	4795                	li	a5,5
    3e18:	02f9693b          	remw	s2,s2,a5
    3e1c:	4785                	li	a5,1
    3e1e:	02f90563          	beq	s2,a5,3e48 <concreate+0x76>
      fd = open(file, O_CREATE | O_RDWR);
    3e22:	20200593          	li	a1,514
    3e26:	fa840513          	add	a0,s0,-88
    3e2a:	4d1000ef          	jal	4afa <open>
      if(fd < 0){
    3e2e:	1e055063          	bgez	a0,400e <concreate+0x23c>
        printf("concreate create %s failed\n", file);
    3e32:	fa840593          	add	a1,s0,-88
    3e36:	00003517          	auipc	a0,0x3
    3e3a:	eca50513          	add	a0,a0,-310 # 6d00 <malloc+0x1d78>
    3e3e:	096010ef          	jal	4ed4 <printf>
        exit(1);
    3e42:	4505                	li	a0,1
    3e44:	477000ef          	jal	4aba <exit>
      link("C0", file);
    3e48:	fa840593          	add	a1,s0,-88
    3e4c:	00003517          	auipc	a0,0x3
    3e50:	eac50513          	add	a0,a0,-340 # 6cf8 <malloc+0x1d70>
    3e54:	4c7000ef          	jal	4b1a <link>
      exit(0);
    3e58:	4501                	li	a0,0
    3e5a:	461000ef          	jal	4aba <exit>
        exit(1);
    3e5e:	4505                	li	a0,1
    3e60:	45b000ef          	jal	4aba <exit>
  memset(fa, 0, sizeof(fa));
    3e64:	02800613          	li	a2,40
    3e68:	4581                	li	a1,0
    3e6a:	f8040513          	add	a0,s0,-128
    3e6e:	1b7000ef          	jal	4824 <memset>
  fd = open(".", 0);
    3e72:	4581                	li	a1,0
    3e74:	00002517          	auipc	a0,0x2
    3e78:	91c50513          	add	a0,a0,-1764 # 5790 <malloc+0x808>
    3e7c:	47f000ef          	jal	4afa <open>
    3e80:	892a                	mv	s2,a0
  n = 0;
    3e82:	8aa6                	mv	s5,s1
    if(de.name[0] == 'C' && de.name[2] == '\0'){
    3e84:	04300a13          	li	s4,67
      if(i < 0 || i >= sizeof(fa)){
    3e88:	02700b13          	li	s6,39
      fa[i] = 1;
    3e8c:	4b85                	li	s7,1
  while(read(fd, &de, sizeof(de)) > 0){
    3e8e:	4641                	li	a2,16
    3e90:	f7040593          	add	a1,s0,-144
    3e94:	854a                	mv	a0,s2
    3e96:	43d000ef          	jal	4ad2 <read>
    3e9a:	06a05a63          	blez	a0,3f0e <concreate+0x13c>
    if(de.inum == 0)
    3e9e:	f7045783          	lhu	a5,-144(s0)
    3ea2:	d7f5                	beqz	a5,3e8e <concreate+0xbc>
    if(de.name[0] == 'C' && de.name[2] == '\0'){
    3ea4:	f7244783          	lbu	a5,-142(s0)
    3ea8:	ff4793e3          	bne	a5,s4,3e8e <concreate+0xbc>
    3eac:	f7444783          	lbu	a5,-140(s0)
    3eb0:	fff9                	bnez	a5,3e8e <concreate+0xbc>
      i = de.name[1] - '0';
    3eb2:	f7344783          	lbu	a5,-141(s0)
    3eb6:	fd07879b          	addw	a5,a5,-48
    3eba:	0007871b          	sext.w	a4,a5
      if(i < 0 || i >= sizeof(fa)){
    3ebe:	02eb6063          	bltu	s6,a4,3ede <concreate+0x10c>
      if(fa[i]){
    3ec2:	fb070793          	add	a5,a4,-80 # fb0 <bigdir+0x112>
    3ec6:	97a2                	add	a5,a5,s0
    3ec8:	fd07c783          	lbu	a5,-48(a5)
    3ecc:	e78d                	bnez	a5,3ef6 <concreate+0x124>
      fa[i] = 1;
    3ece:	fb070793          	add	a5,a4,-80
    3ed2:	00878733          	add	a4,a5,s0
    3ed6:	fd770823          	sb	s7,-48(a4)
      n++;
    3eda:	2a85                	addw	s5,s5,1
    3edc:	bf4d                	j	3e8e <concreate+0xbc>
        printf("%s: concreate weird file %s\n", s, de.name);
    3ede:	f7240613          	add	a2,s0,-142
    3ee2:	85ce                	mv	a1,s3
    3ee4:	00003517          	auipc	a0,0x3
    3ee8:	e3c50513          	add	a0,a0,-452 # 6d20 <malloc+0x1d98>
    3eec:	7e9000ef          	jal	4ed4 <printf>
        exit(1);
    3ef0:	4505                	li	a0,1
    3ef2:	3c9000ef          	jal	4aba <exit>
        printf("%s: concreate duplicate file %s\n", s, de.name);
    3ef6:	f7240613          	add	a2,s0,-142
    3efa:	85ce                	mv	a1,s3
    3efc:	00003517          	auipc	a0,0x3
    3f00:	e4450513          	add	a0,a0,-444 # 6d40 <malloc+0x1db8>
    3f04:	7d1000ef          	jal	4ed4 <printf>
        exit(1);
    3f08:	4505                	li	a0,1
    3f0a:	3b1000ef          	jal	4aba <exit>
  close(fd);
    3f0e:	854a                	mv	a0,s2
    3f10:	3d3000ef          	jal	4ae2 <close>
  if(n != N){
    3f14:	02800793          	li	a5,40
    3f18:	00fa9763          	bne	s5,a5,3f26 <concreate+0x154>
    if(((i % 3) == 0 && pid == 0) ||
    3f1c:	4a8d                	li	s5,3
    3f1e:	4b05                	li	s6,1
  for(i = 0; i < N; i++){
    3f20:	02800a13          	li	s4,40
    3f24:	a079                	j	3fb2 <concreate+0x1e0>
    printf("%s: concreate not enough files in directory listing\n", s);
    3f26:	85ce                	mv	a1,s3
    3f28:	00003517          	auipc	a0,0x3
    3f2c:	e4050513          	add	a0,a0,-448 # 6d68 <malloc+0x1de0>
    3f30:	7a5000ef          	jal	4ed4 <printf>
    exit(1);
    3f34:	4505                	li	a0,1
    3f36:	385000ef          	jal	4aba <exit>
      printf("%s: fork failed\n", s);
    3f3a:	85ce                	mv	a1,s3
    3f3c:	00002517          	auipc	a0,0x2
    3f40:	9fc50513          	add	a0,a0,-1540 # 5938 <malloc+0x9b0>
    3f44:	791000ef          	jal	4ed4 <printf>
      exit(1);
    3f48:	4505                	li	a0,1
    3f4a:	371000ef          	jal	4aba <exit>
      close(open(file, 0));
    3f4e:	4581                	li	a1,0
    3f50:	fa840513          	add	a0,s0,-88
    3f54:	3a7000ef          	jal	4afa <open>
    3f58:	38b000ef          	jal	4ae2 <close>
      close(open(file, 0));
    3f5c:	4581                	li	a1,0
    3f5e:	fa840513          	add	a0,s0,-88
    3f62:	399000ef          	jal	4afa <open>
    3f66:	37d000ef          	jal	4ae2 <close>
      close(open(file, 0));
    3f6a:	4581                	li	a1,0
    3f6c:	fa840513          	add	a0,s0,-88
    3f70:	38b000ef          	jal	4afa <open>
    3f74:	36f000ef          	jal	4ae2 <close>
      close(open(file, 0));
    3f78:	4581                	li	a1,0
    3f7a:	fa840513          	add	a0,s0,-88
    3f7e:	37d000ef          	jal	4afa <open>
    3f82:	361000ef          	jal	4ae2 <close>
      close(open(file, 0));
    3f86:	4581                	li	a1,0
    3f88:	fa840513          	add	a0,s0,-88
    3f8c:	36f000ef          	jal	4afa <open>
    3f90:	353000ef          	jal	4ae2 <close>
      close(open(file, 0));
    3f94:	4581                	li	a1,0
    3f96:	fa840513          	add	a0,s0,-88
    3f9a:	361000ef          	jal	4afa <open>
    3f9e:	345000ef          	jal	4ae2 <close>
    if(pid == 0)
    3fa2:	06090363          	beqz	s2,4008 <concreate+0x236>
      wait(0);
    3fa6:	4501                	li	a0,0
    3fa8:	31b000ef          	jal	4ac2 <wait>
  for(i = 0; i < N; i++){
    3fac:	2485                	addw	s1,s1,1
    3fae:	0b448963          	beq	s1,s4,4060 <concreate+0x28e>
    file[1] = '0' + i;
    3fb2:	0304879b          	addw	a5,s1,48
    3fb6:	faf404a3          	sb	a5,-87(s0)
    pid = fork();
    3fba:	2f9000ef          	jal	4ab2 <fork>
    3fbe:	892a                	mv	s2,a0
    if(pid < 0){
    3fc0:	f6054de3          	bltz	a0,3f3a <concreate+0x168>
    if(((i % 3) == 0 && pid == 0) ||
    3fc4:	0354e73b          	remw	a4,s1,s5
    3fc8:	00a767b3          	or	a5,a4,a0
    3fcc:	2781                	sext.w	a5,a5
    3fce:	d3c1                	beqz	a5,3f4e <concreate+0x17c>
    3fd0:	01671363          	bne	a4,s6,3fd6 <concreate+0x204>
       ((i % 3) == 1 && pid != 0)){
    3fd4:	fd2d                	bnez	a0,3f4e <concreate+0x17c>
      unlink(file);
    3fd6:	fa840513          	add	a0,s0,-88
    3fda:	331000ef          	jal	4b0a <unlink>
      unlink(file);
    3fde:	fa840513          	add	a0,s0,-88
    3fe2:	329000ef          	jal	4b0a <unlink>
      unlink(file);
    3fe6:	fa840513          	add	a0,s0,-88
    3fea:	321000ef          	jal	4b0a <unlink>
      unlink(file);
    3fee:	fa840513          	add	a0,s0,-88
    3ff2:	319000ef          	jal	4b0a <unlink>
      unlink(file);
    3ff6:	fa840513          	add	a0,s0,-88
    3ffa:	311000ef          	jal	4b0a <unlink>
      unlink(file);
    3ffe:	fa840513          	add	a0,s0,-88
    4002:	309000ef          	jal	4b0a <unlink>
    4006:	bf71                	j	3fa2 <concreate+0x1d0>
      exit(0);
    4008:	4501                	li	a0,0
    400a:	2b1000ef          	jal	4aba <exit>
      close(fd);
    400e:	2d5000ef          	jal	4ae2 <close>
    if(pid == 0) {
    4012:	b599                	j	3e58 <concreate+0x86>
      close(fd);
    4014:	2cf000ef          	jal	4ae2 <close>
      wait(&xstatus);
    4018:	f6c40513          	add	a0,s0,-148
    401c:	2a7000ef          	jal	4ac2 <wait>
      if(xstatus != 0)
    4020:	f6c42483          	lw	s1,-148(s0)
    4024:	e2049de3          	bnez	s1,3e5e <concreate+0x8c>
  for(i = 0; i < N; i++){
    4028:	2905                	addw	s2,s2,1
    402a:	e3490de3          	beq	s2,s4,3e64 <concreate+0x92>
    file[1] = '0' + i;
    402e:	0309079b          	addw	a5,s2,48
    4032:	faf404a3          	sb	a5,-87(s0)
    unlink(file);
    4036:	fa840513          	add	a0,s0,-88
    403a:	2d1000ef          	jal	4b0a <unlink>
    pid = fork();
    403e:	275000ef          	jal	4ab2 <fork>
    if(pid && (i % 3) == 1){
    4042:	dc050ae3          	beqz	a0,3e16 <concreate+0x44>
    4046:	036967bb          	remw	a5,s2,s6
    404a:	dd5780e3          	beq	a5,s5,3e0a <concreate+0x38>
      fd = open(file, O_CREATE | O_RDWR);
    404e:	20200593          	li	a1,514
    4052:	fa840513          	add	a0,s0,-88
    4056:	2a5000ef          	jal	4afa <open>
      if(fd < 0){
    405a:	fa055de3          	bgez	a0,4014 <concreate+0x242>
    405e:	bbd1                	j	3e32 <concreate+0x60>
}
    4060:	60ea                	ld	ra,152(sp)
    4062:	644a                	ld	s0,144(sp)
    4064:	64aa                	ld	s1,136(sp)
    4066:	690a                	ld	s2,128(sp)
    4068:	79e6                	ld	s3,120(sp)
    406a:	7a46                	ld	s4,112(sp)
    406c:	7aa6                	ld	s5,104(sp)
    406e:	7b06                	ld	s6,96(sp)
    4070:	6be6                	ld	s7,88(sp)
    4072:	610d                	add	sp,sp,160
    4074:	8082                	ret

0000000000004076 <bigfile>:
{
    4076:	7139                	add	sp,sp,-64
    4078:	fc06                	sd	ra,56(sp)
    407a:	f822                	sd	s0,48(sp)
    407c:	f426                	sd	s1,40(sp)
    407e:	f04a                	sd	s2,32(sp)
    4080:	ec4e                	sd	s3,24(sp)
    4082:	e852                	sd	s4,16(sp)
    4084:	e456                	sd	s5,8(sp)
    4086:	0080                	add	s0,sp,64
    4088:	8aaa                	mv	s5,a0
  unlink("bigfile.dat");
    408a:	00003517          	auipc	a0,0x3
    408e:	d1650513          	add	a0,a0,-746 # 6da0 <malloc+0x1e18>
    4092:	279000ef          	jal	4b0a <unlink>
  fd = open("bigfile.dat", O_CREATE | O_RDWR);
    4096:	20200593          	li	a1,514
    409a:	00003517          	auipc	a0,0x3
    409e:	d0650513          	add	a0,a0,-762 # 6da0 <malloc+0x1e18>
    40a2:	259000ef          	jal	4afa <open>
    40a6:	89aa                	mv	s3,a0
  for(i = 0; i < N; i++){
    40a8:	4481                	li	s1,0
    memset(buf, i, SZ);
    40aa:	00008917          	auipc	s2,0x8
    40ae:	bce90913          	add	s2,s2,-1074 # bc78 <buf>
  for(i = 0; i < N; i++){
    40b2:	4a51                	li	s4,20
  if(fd < 0){
    40b4:	08054663          	bltz	a0,4140 <bigfile+0xca>
    memset(buf, i, SZ);
    40b8:	25800613          	li	a2,600
    40bc:	85a6                	mv	a1,s1
    40be:	854a                	mv	a0,s2
    40c0:	764000ef          	jal	4824 <memset>
    if(write(fd, buf, SZ) != SZ){
    40c4:	25800613          	li	a2,600
    40c8:	85ca                	mv	a1,s2
    40ca:	854e                	mv	a0,s3
    40cc:	20f000ef          	jal	4ada <write>
    40d0:	25800793          	li	a5,600
    40d4:	08f51063          	bne	a0,a5,4154 <bigfile+0xde>
  for(i = 0; i < N; i++){
    40d8:	2485                	addw	s1,s1,1
    40da:	fd449fe3          	bne	s1,s4,40b8 <bigfile+0x42>
  close(fd);
    40de:	854e                	mv	a0,s3
    40e0:	203000ef          	jal	4ae2 <close>
  fd = open("bigfile.dat", 0);
    40e4:	4581                	li	a1,0
    40e6:	00003517          	auipc	a0,0x3
    40ea:	cba50513          	add	a0,a0,-838 # 6da0 <malloc+0x1e18>
    40ee:	20d000ef          	jal	4afa <open>
    40f2:	8a2a                	mv	s4,a0
  total = 0;
    40f4:	4981                	li	s3,0
  for(i = 0; ; i++){
    40f6:	4481                	li	s1,0
    cc = read(fd, buf, SZ/2);
    40f8:	00008917          	auipc	s2,0x8
    40fc:	b8090913          	add	s2,s2,-1152 # bc78 <buf>
  if(fd < 0){
    4100:	06054463          	bltz	a0,4168 <bigfile+0xf2>
    cc = read(fd, buf, SZ/2);
    4104:	12c00613          	li	a2,300
    4108:	85ca                	mv	a1,s2
    410a:	8552                	mv	a0,s4
    410c:	1c7000ef          	jal	4ad2 <read>
    if(cc < 0){
    4110:	06054663          	bltz	a0,417c <bigfile+0x106>
    if(cc == 0)
    4114:	c155                	beqz	a0,41b8 <bigfile+0x142>
    if(cc != SZ/2){
    4116:	12c00793          	li	a5,300
    411a:	06f51b63          	bne	a0,a5,4190 <bigfile+0x11a>
    if(buf[0] != i/2 || buf[SZ/2-1] != i/2){
    411e:	01f4d79b          	srlw	a5,s1,0x1f
    4122:	9fa5                	addw	a5,a5,s1
    4124:	4017d79b          	sraw	a5,a5,0x1
    4128:	00094703          	lbu	a4,0(s2)
    412c:	06f71c63          	bne	a4,a5,41a4 <bigfile+0x12e>
    4130:	12b94703          	lbu	a4,299(s2)
    4134:	06f71863          	bne	a4,a5,41a4 <bigfile+0x12e>
    total += cc;
    4138:	12c9899b          	addw	s3,s3,300
  for(i = 0; ; i++){
    413c:	2485                	addw	s1,s1,1
    cc = read(fd, buf, SZ/2);
    413e:	b7d9                	j	4104 <bigfile+0x8e>
    printf("%s: cannot create bigfile", s);
    4140:	85d6                	mv	a1,s5
    4142:	00003517          	auipc	a0,0x3
    4146:	c6e50513          	add	a0,a0,-914 # 6db0 <malloc+0x1e28>
    414a:	58b000ef          	jal	4ed4 <printf>
    exit(1);
    414e:	4505                	li	a0,1
    4150:	16b000ef          	jal	4aba <exit>
      printf("%s: write bigfile failed\n", s);
    4154:	85d6                	mv	a1,s5
    4156:	00003517          	auipc	a0,0x3
    415a:	c7a50513          	add	a0,a0,-902 # 6dd0 <malloc+0x1e48>
    415e:	577000ef          	jal	4ed4 <printf>
      exit(1);
    4162:	4505                	li	a0,1
    4164:	157000ef          	jal	4aba <exit>
    printf("%s: cannot open bigfile\n", s);
    4168:	85d6                	mv	a1,s5
    416a:	00003517          	auipc	a0,0x3
    416e:	c8650513          	add	a0,a0,-890 # 6df0 <malloc+0x1e68>
    4172:	563000ef          	jal	4ed4 <printf>
    exit(1);
    4176:	4505                	li	a0,1
    4178:	143000ef          	jal	4aba <exit>
      printf("%s: read bigfile failed\n", s);
    417c:	85d6                	mv	a1,s5
    417e:	00003517          	auipc	a0,0x3
    4182:	c9250513          	add	a0,a0,-878 # 6e10 <malloc+0x1e88>
    4186:	54f000ef          	jal	4ed4 <printf>
      exit(1);
    418a:	4505                	li	a0,1
    418c:	12f000ef          	jal	4aba <exit>
      printf("%s: short read bigfile\n", s);
    4190:	85d6                	mv	a1,s5
    4192:	00003517          	auipc	a0,0x3
    4196:	c9e50513          	add	a0,a0,-866 # 6e30 <malloc+0x1ea8>
    419a:	53b000ef          	jal	4ed4 <printf>
      exit(1);
    419e:	4505                	li	a0,1
    41a0:	11b000ef          	jal	4aba <exit>
      printf("%s: read bigfile wrong data\n", s);
    41a4:	85d6                	mv	a1,s5
    41a6:	00003517          	auipc	a0,0x3
    41aa:	ca250513          	add	a0,a0,-862 # 6e48 <malloc+0x1ec0>
    41ae:	527000ef          	jal	4ed4 <printf>
      exit(1);
    41b2:	4505                	li	a0,1
    41b4:	107000ef          	jal	4aba <exit>
  close(fd);
    41b8:	8552                	mv	a0,s4
    41ba:	129000ef          	jal	4ae2 <close>
  if(total != N*SZ){
    41be:	678d                	lui	a5,0x3
    41c0:	ee078793          	add	a5,a5,-288 # 2ee0 <subdir+0x358>
    41c4:	02f99163          	bne	s3,a5,41e6 <bigfile+0x170>
  unlink("bigfile.dat");
    41c8:	00003517          	auipc	a0,0x3
    41cc:	bd850513          	add	a0,a0,-1064 # 6da0 <malloc+0x1e18>
    41d0:	13b000ef          	jal	4b0a <unlink>
}
    41d4:	70e2                	ld	ra,56(sp)
    41d6:	7442                	ld	s0,48(sp)
    41d8:	74a2                	ld	s1,40(sp)
    41da:	7902                	ld	s2,32(sp)
    41dc:	69e2                	ld	s3,24(sp)
    41de:	6a42                	ld	s4,16(sp)
    41e0:	6aa2                	ld	s5,8(sp)
    41e2:	6121                	add	sp,sp,64
    41e4:	8082                	ret
    printf("%s: read bigfile wrong total\n", s);
    41e6:	85d6                	mv	a1,s5
    41e8:	00003517          	auipc	a0,0x3
    41ec:	c8050513          	add	a0,a0,-896 # 6e68 <malloc+0x1ee0>
    41f0:	4e5000ef          	jal	4ed4 <printf>
    exit(1);
    41f4:	4505                	li	a0,1
    41f6:	0c5000ef          	jal	4aba <exit>

00000000000041fa <bigargtest>:
{
    41fa:	7121                	add	sp,sp,-448
    41fc:	ff06                	sd	ra,440(sp)
    41fe:	fb22                	sd	s0,432(sp)
    4200:	f726                	sd	s1,424(sp)
    4202:	0380                	add	s0,sp,448
    4204:	84aa                	mv	s1,a0
  unlink("bigarg-ok");
    4206:	00003517          	auipc	a0,0x3
    420a:	c8250513          	add	a0,a0,-894 # 6e88 <malloc+0x1f00>
    420e:	0fd000ef          	jal	4b0a <unlink>
  pid = fork();
    4212:	0a1000ef          	jal	4ab2 <fork>
  if(pid == 0){
    4216:	c915                	beqz	a0,424a <bigargtest+0x50>
  } else if(pid < 0){
    4218:	08054a63          	bltz	a0,42ac <bigargtest+0xb2>
  wait(&xstatus);
    421c:	fdc40513          	add	a0,s0,-36
    4220:	0a3000ef          	jal	4ac2 <wait>
  if(xstatus != 0)
    4224:	fdc42503          	lw	a0,-36(s0)
    4228:	ed41                	bnez	a0,42c0 <bigargtest+0xc6>
  fd = open("bigarg-ok", 0);
    422a:	4581                	li	a1,0
    422c:	00003517          	auipc	a0,0x3
    4230:	c5c50513          	add	a0,a0,-932 # 6e88 <malloc+0x1f00>
    4234:	0c7000ef          	jal	4afa <open>
  if(fd < 0){
    4238:	08054663          	bltz	a0,42c4 <bigargtest+0xca>
  close(fd);
    423c:	0a7000ef          	jal	4ae2 <close>
}
    4240:	70fa                	ld	ra,440(sp)
    4242:	745a                	ld	s0,432(sp)
    4244:	74ba                	ld	s1,424(sp)
    4246:	6139                	add	sp,sp,448
    4248:	8082                	ret
    memset(big, ' ', sizeof(big));
    424a:	19000613          	li	a2,400
    424e:	02000593          	li	a1,32
    4252:	e4840513          	add	a0,s0,-440
    4256:	5ce000ef          	jal	4824 <memset>
    big[sizeof(big)-1] = '\0';
    425a:	fc040ba3          	sb	zero,-41(s0)
    for(i = 0; i < MAXARG-1; i++)
    425e:	00004797          	auipc	a5,0x4
    4262:	20278793          	add	a5,a5,514 # 8460 <args.1>
    4266:	00004697          	auipc	a3,0x4
    426a:	2f268693          	add	a3,a3,754 # 8558 <args.1+0xf8>
      args[i] = big;
    426e:	e4840713          	add	a4,s0,-440
    4272:	e398                	sd	a4,0(a5)
    for(i = 0; i < MAXARG-1; i++)
    4274:	07a1                	add	a5,a5,8
    4276:	fed79ee3          	bne	a5,a3,4272 <bigargtest+0x78>
    args[MAXARG-1] = 0;
    427a:	00004597          	auipc	a1,0x4
    427e:	1e658593          	add	a1,a1,486 # 8460 <args.1>
    4282:	0e05bc23          	sd	zero,248(a1)
    exec("echo", args);
    4286:	00001517          	auipc	a0,0x1
    428a:	e2250513          	add	a0,a0,-478 # 50a8 <malloc+0x120>
    428e:	065000ef          	jal	4af2 <exec>
    fd = open("bigarg-ok", O_CREATE);
    4292:	20000593          	li	a1,512
    4296:	00003517          	auipc	a0,0x3
    429a:	bf250513          	add	a0,a0,-1038 # 6e88 <malloc+0x1f00>
    429e:	05d000ef          	jal	4afa <open>
    close(fd);
    42a2:	041000ef          	jal	4ae2 <close>
    exit(0);
    42a6:	4501                	li	a0,0
    42a8:	013000ef          	jal	4aba <exit>
    printf("%s: bigargtest: fork failed\n", s);
    42ac:	85a6                	mv	a1,s1
    42ae:	00003517          	auipc	a0,0x3
    42b2:	bea50513          	add	a0,a0,-1046 # 6e98 <malloc+0x1f10>
    42b6:	41f000ef          	jal	4ed4 <printf>
    exit(1);
    42ba:	4505                	li	a0,1
    42bc:	7fe000ef          	jal	4aba <exit>
    exit(xstatus);
    42c0:	7fa000ef          	jal	4aba <exit>
    printf("%s: bigarg test failed!\n", s);
    42c4:	85a6                	mv	a1,s1
    42c6:	00003517          	auipc	a0,0x3
    42ca:	bf250513          	add	a0,a0,-1038 # 6eb8 <malloc+0x1f30>
    42ce:	407000ef          	jal	4ed4 <printf>
    exit(1);
    42d2:	4505                	li	a0,1
    42d4:	7e6000ef          	jal	4aba <exit>

00000000000042d8 <fsfull>:
{
    42d8:	7135                	add	sp,sp,-160
    42da:	ed06                	sd	ra,152(sp)
    42dc:	e922                	sd	s0,144(sp)
    42de:	e526                	sd	s1,136(sp)
    42e0:	e14a                	sd	s2,128(sp)
    42e2:	fcce                	sd	s3,120(sp)
    42e4:	f8d2                	sd	s4,112(sp)
    42e6:	f4d6                	sd	s5,104(sp)
    42e8:	f0da                	sd	s6,96(sp)
    42ea:	ecde                	sd	s7,88(sp)
    42ec:	e8e2                	sd	s8,80(sp)
    42ee:	e4e6                	sd	s9,72(sp)
    42f0:	e0ea                	sd	s10,64(sp)
    42f2:	1100                	add	s0,sp,160
  printf("fsfull test\n");
    42f4:	00003517          	auipc	a0,0x3
    42f8:	be450513          	add	a0,a0,-1052 # 6ed8 <malloc+0x1f50>
    42fc:	3d9000ef          	jal	4ed4 <printf>
  for(nfiles = 0; ; nfiles++){
    4300:	4481                	li	s1,0
    name[0] = 'f';
    4302:	06600d13          	li	s10,102
    name[1] = '0' + nfiles / 1000;
    4306:	3e800c13          	li	s8,1000
    name[2] = '0' + (nfiles % 1000) / 100;
    430a:	06400b93          	li	s7,100
    name[3] = '0' + (nfiles % 100) / 10;
    430e:	4b29                	li	s6,10
    printf("writing %s\n", name);
    4310:	00003c97          	auipc	s9,0x3
    4314:	bd8c8c93          	add	s9,s9,-1064 # 6ee8 <malloc+0x1f60>
    name[0] = 'f';
    4318:	f7a40023          	sb	s10,-160(s0)
    name[1] = '0' + nfiles / 1000;
    431c:	0384c7bb          	divw	a5,s1,s8
    4320:	0307879b          	addw	a5,a5,48
    4324:	f6f400a3          	sb	a5,-159(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    4328:	0384e7bb          	remw	a5,s1,s8
    432c:	0377c7bb          	divw	a5,a5,s7
    4330:	0307879b          	addw	a5,a5,48
    4334:	f6f40123          	sb	a5,-158(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    4338:	0374e7bb          	remw	a5,s1,s7
    433c:	0367c7bb          	divw	a5,a5,s6
    4340:	0307879b          	addw	a5,a5,48
    4344:	f6f401a3          	sb	a5,-157(s0)
    name[4] = '0' + (nfiles % 10);
    4348:	0364e7bb          	remw	a5,s1,s6
    434c:	0307879b          	addw	a5,a5,48
    4350:	f6f40223          	sb	a5,-156(s0)
    name[5] = '\0';
    4354:	f60402a3          	sb	zero,-155(s0)
    printf("writing %s\n", name);
    4358:	f6040593          	add	a1,s0,-160
    435c:	8566                	mv	a0,s9
    435e:	377000ef          	jal	4ed4 <printf>
    int fd = open(name, O_CREATE|O_RDWR);
    4362:	20200593          	li	a1,514
    4366:	f6040513          	add	a0,s0,-160
    436a:	790000ef          	jal	4afa <open>
    436e:	892a                	mv	s2,a0
    if(fd < 0){
    4370:	08055f63          	bgez	a0,440e <fsfull+0x136>
      printf("open %s failed\n", name);
    4374:	f6040593          	add	a1,s0,-160
    4378:	00003517          	auipc	a0,0x3
    437c:	b8050513          	add	a0,a0,-1152 # 6ef8 <malloc+0x1f70>
    4380:	355000ef          	jal	4ed4 <printf>
  while(nfiles >= 0){
    4384:	0604c163          	bltz	s1,43e6 <fsfull+0x10e>
    name[0] = 'f';
    4388:	06600b13          	li	s6,102
    name[1] = '0' + nfiles / 1000;
    438c:	3e800a13          	li	s4,1000
    name[2] = '0' + (nfiles % 1000) / 100;
    4390:	06400993          	li	s3,100
    name[3] = '0' + (nfiles % 100) / 10;
    4394:	4929                	li	s2,10
  while(nfiles >= 0){
    4396:	5afd                	li	s5,-1
    name[0] = 'f';
    4398:	f7640023          	sb	s6,-160(s0)
    name[1] = '0' + nfiles / 1000;
    439c:	0344c7bb          	divw	a5,s1,s4
    43a0:	0307879b          	addw	a5,a5,48
    43a4:	f6f400a3          	sb	a5,-159(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    43a8:	0344e7bb          	remw	a5,s1,s4
    43ac:	0337c7bb          	divw	a5,a5,s3
    43b0:	0307879b          	addw	a5,a5,48
    43b4:	f6f40123          	sb	a5,-158(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    43b8:	0334e7bb          	remw	a5,s1,s3
    43bc:	0327c7bb          	divw	a5,a5,s2
    43c0:	0307879b          	addw	a5,a5,48
    43c4:	f6f401a3          	sb	a5,-157(s0)
    name[4] = '0' + (nfiles % 10);
    43c8:	0324e7bb          	remw	a5,s1,s2
    43cc:	0307879b          	addw	a5,a5,48
    43d0:	f6f40223          	sb	a5,-156(s0)
    name[5] = '\0';
    43d4:	f60402a3          	sb	zero,-155(s0)
    unlink(name);
    43d8:	f6040513          	add	a0,s0,-160
    43dc:	72e000ef          	jal	4b0a <unlink>
    nfiles--;
    43e0:	34fd                	addw	s1,s1,-1
  while(nfiles >= 0){
    43e2:	fb549be3          	bne	s1,s5,4398 <fsfull+0xc0>
  printf("fsfull test finished\n");
    43e6:	00003517          	auipc	a0,0x3
    43ea:	b3250513          	add	a0,a0,-1230 # 6f18 <malloc+0x1f90>
    43ee:	2e7000ef          	jal	4ed4 <printf>
}
    43f2:	60ea                	ld	ra,152(sp)
    43f4:	644a                	ld	s0,144(sp)
    43f6:	64aa                	ld	s1,136(sp)
    43f8:	690a                	ld	s2,128(sp)
    43fa:	79e6                	ld	s3,120(sp)
    43fc:	7a46                	ld	s4,112(sp)
    43fe:	7aa6                	ld	s5,104(sp)
    4400:	7b06                	ld	s6,96(sp)
    4402:	6be6                	ld	s7,88(sp)
    4404:	6c46                	ld	s8,80(sp)
    4406:	6ca6                	ld	s9,72(sp)
    4408:	6d06                	ld	s10,64(sp)
    440a:	610d                	add	sp,sp,160
    440c:	8082                	ret
    int total = 0;
    440e:	4981                	li	s3,0
      int cc = write(fd, buf, BSIZE);
    4410:	00008a97          	auipc	s5,0x8
    4414:	868a8a93          	add	s5,s5,-1944 # bc78 <buf>
      if(cc < BSIZE)
    4418:	3ff00a13          	li	s4,1023
      int cc = write(fd, buf, BSIZE);
    441c:	40000613          	li	a2,1024
    4420:	85d6                	mv	a1,s5
    4422:	854a                	mv	a0,s2
    4424:	6b6000ef          	jal	4ada <write>
      if(cc < BSIZE)
    4428:	00aa5563          	bge	s4,a0,4432 <fsfull+0x15a>
      total += cc;
    442c:	00a989bb          	addw	s3,s3,a0
    while(1){
    4430:	b7f5                	j	441c <fsfull+0x144>
    printf("wrote %d bytes\n", total);
    4432:	85ce                	mv	a1,s3
    4434:	00003517          	auipc	a0,0x3
    4438:	ad450513          	add	a0,a0,-1324 # 6f08 <malloc+0x1f80>
    443c:	299000ef          	jal	4ed4 <printf>
    close(fd);
    4440:	854a                	mv	a0,s2
    4442:	6a0000ef          	jal	4ae2 <close>
    if(total == 0)
    4446:	f2098fe3          	beqz	s3,4384 <fsfull+0xac>
  for(nfiles = 0; ; nfiles++){
    444a:	2485                	addw	s1,s1,1
    444c:	b5f1                	j	4318 <fsfull+0x40>

000000000000444e <run>:
//

// run each test in its own process. run returns 1 if child's exit()
// indicates success.
int
run(void f(char *), char *s) {
    444e:	7179                	add	sp,sp,-48
    4450:	f406                	sd	ra,40(sp)
    4452:	f022                	sd	s0,32(sp)
    4454:	ec26                	sd	s1,24(sp)
    4456:	e84a                	sd	s2,16(sp)
    4458:	1800                	add	s0,sp,48
    445a:	84aa                	mv	s1,a0
    445c:	892e                	mv	s2,a1
  int pid;
  int xstatus;

  printf("test %s: ", s);
    445e:	00003517          	auipc	a0,0x3
    4462:	ad250513          	add	a0,a0,-1326 # 6f30 <malloc+0x1fa8>
    4466:	26f000ef          	jal	4ed4 <printf>
  if((pid = fork()) < 0) {
    446a:	648000ef          	jal	4ab2 <fork>
    446e:	02054a63          	bltz	a0,44a2 <run+0x54>
    printf("runtest: fork error\n");
    exit(1);
  }
  if(pid == 0) {
    4472:	c129                	beqz	a0,44b4 <run+0x66>
    f(s);
    exit(0);
  } else {
    wait(&xstatus);
    4474:	fdc40513          	add	a0,s0,-36
    4478:	64a000ef          	jal	4ac2 <wait>
    if(xstatus != 0) 
    447c:	fdc42783          	lw	a5,-36(s0)
    4480:	cf9d                	beqz	a5,44be <run+0x70>
      printf("FAILED\n");
    4482:	00003517          	auipc	a0,0x3
    4486:	ad650513          	add	a0,a0,-1322 # 6f58 <malloc+0x1fd0>
    448a:	24b000ef          	jal	4ed4 <printf>
    else
      printf("OK\n");
    return xstatus == 0;
    448e:	fdc42503          	lw	a0,-36(s0)
  }
}
    4492:	00153513          	seqz	a0,a0
    4496:	70a2                	ld	ra,40(sp)
    4498:	7402                	ld	s0,32(sp)
    449a:	64e2                	ld	s1,24(sp)
    449c:	6942                	ld	s2,16(sp)
    449e:	6145                	add	sp,sp,48
    44a0:	8082                	ret
    printf("runtest: fork error\n");
    44a2:	00003517          	auipc	a0,0x3
    44a6:	a9e50513          	add	a0,a0,-1378 # 6f40 <malloc+0x1fb8>
    44aa:	22b000ef          	jal	4ed4 <printf>
    exit(1);
    44ae:	4505                	li	a0,1
    44b0:	60a000ef          	jal	4aba <exit>
    f(s);
    44b4:	854a                	mv	a0,s2
    44b6:	9482                	jalr	s1
    exit(0);
    44b8:	4501                	li	a0,0
    44ba:	600000ef          	jal	4aba <exit>
      printf("OK\n");
    44be:	00003517          	auipc	a0,0x3
    44c2:	aa250513          	add	a0,a0,-1374 # 6f60 <malloc+0x1fd8>
    44c6:	20f000ef          	jal	4ed4 <printf>
    44ca:	b7d1                	j	448e <run+0x40>

00000000000044cc <runtests>:

int
runtests(struct test *tests, char *justone, int continuous) {
    44cc:	7139                	add	sp,sp,-64
    44ce:	fc06                	sd	ra,56(sp)
    44d0:	f822                	sd	s0,48(sp)
    44d2:	f426                	sd	s1,40(sp)
    44d4:	f04a                	sd	s2,32(sp)
    44d6:	ec4e                	sd	s3,24(sp)
    44d8:	e852                	sd	s4,16(sp)
    44da:	e456                	sd	s5,8(sp)
    44dc:	0080                	add	s0,sp,64
  for (struct test *t = tests; t->s != 0; t++) {
    44de:	00853903          	ld	s2,8(a0)
    44e2:	04090c63          	beqz	s2,453a <runtests+0x6e>
    44e6:	84aa                	mv	s1,a0
    44e8:	89ae                	mv	s3,a1
    44ea:	8a32                	mv	s4,a2
    if((justone == 0) || strcmp(t->s, justone) == 0) {
      if(!run(t->f, t->s)){
        if(continuous != 2){
    44ec:	4a89                	li	s5,2
    44ee:	a031                	j	44fa <runtests+0x2e>
  for (struct test *t = tests; t->s != 0; t++) {
    44f0:	04c1                	add	s1,s1,16
    44f2:	0084b903          	ld	s2,8(s1)
    44f6:	02090863          	beqz	s2,4526 <runtests+0x5a>
    if((justone == 0) || strcmp(t->s, justone) == 0) {
    44fa:	00098763          	beqz	s3,4508 <runtests+0x3c>
    44fe:	85ce                	mv	a1,s3
    4500:	854a                	mv	a0,s2
    4502:	2cc000ef          	jal	47ce <strcmp>
    4506:	f56d                	bnez	a0,44f0 <runtests+0x24>
      if(!run(t->f, t->s)){
    4508:	85ca                	mv	a1,s2
    450a:	6088                	ld	a0,0(s1)
    450c:	f43ff0ef          	jal	444e <run>
    4510:	f165                	bnez	a0,44f0 <runtests+0x24>
        if(continuous != 2){
    4512:	fd5a0fe3          	beq	s4,s5,44f0 <runtests+0x24>
          printf("SOME TESTS FAILED\n");
    4516:	00003517          	auipc	a0,0x3
    451a:	a5250513          	add	a0,a0,-1454 # 6f68 <malloc+0x1fe0>
    451e:	1b7000ef          	jal	4ed4 <printf>
          return 1;
    4522:	4505                	li	a0,1
    4524:	a011                	j	4528 <runtests+0x5c>
        }
      }
    }
  }
  return 0;
    4526:	4501                	li	a0,0
}
    4528:	70e2                	ld	ra,56(sp)
    452a:	7442                	ld	s0,48(sp)
    452c:	74a2                	ld	s1,40(sp)
    452e:	7902                	ld	s2,32(sp)
    4530:	69e2                	ld	s3,24(sp)
    4532:	6a42                	ld	s4,16(sp)
    4534:	6aa2                	ld	s5,8(sp)
    4536:	6121                	add	sp,sp,64
    4538:	8082                	ret
  return 0;
    453a:	4501                	li	a0,0
    453c:	b7f5                	j	4528 <runtests+0x5c>

000000000000453e <countfree>:
// because out of memory with lazy allocation results in the process
// taking a fault and being killed, fork and report back.
//
int
countfree()
{
    453e:	7139                	add	sp,sp,-64
    4540:	fc06                	sd	ra,56(sp)
    4542:	f822                	sd	s0,48(sp)
    4544:	f426                	sd	s1,40(sp)
    4546:	f04a                	sd	s2,32(sp)
    4548:	ec4e                	sd	s3,24(sp)
    454a:	0080                	add	s0,sp,64
  int fds[2];

  if(pipe(fds) < 0){
    454c:	fc840513          	add	a0,s0,-56
    4550:	57a000ef          	jal	4aca <pipe>
    4554:	04054b63          	bltz	a0,45aa <countfree+0x6c>
    printf("pipe() failed in countfree()\n");
    exit(1);
  }
  
  int pid = fork();
    4558:	55a000ef          	jal	4ab2 <fork>

  if(pid < 0){
    455c:	06054063          	bltz	a0,45bc <countfree+0x7e>
    printf("fork failed in countfree()\n");
    exit(1);
  }

  if(pid == 0){
    4560:	e935                	bnez	a0,45d4 <countfree+0x96>
    close(fds[0]);
    4562:	fc842503          	lw	a0,-56(s0)
    4566:	57c000ef          	jal	4ae2 <close>
    
    while(1){
      uint64 a = (uint64) sbrk(4096);
      if(a == 0xffffffffffffffff){
    456a:	597d                	li	s2,-1
        break;
      }

      // modify the memory to make sure it's really allocated.
      *(char *)(a + 4096 - 1) = 1;
    456c:	4485                	li	s1,1

      // report back one more page.
      if(write(fds[1], "x", 1) != 1){
    456e:	00001997          	auipc	s3,0x1
    4572:	baa98993          	add	s3,s3,-1110 # 5118 <malloc+0x190>
      uint64 a = (uint64) sbrk(4096);
    4576:	6505                	lui	a0,0x1
    4578:	5ca000ef          	jal	4b42 <sbrk>
      if(a == 0xffffffffffffffff){
    457c:	05250963          	beq	a0,s2,45ce <countfree+0x90>
      *(char *)(a + 4096 - 1) = 1;
    4580:	6785                	lui	a5,0x1
    4582:	97aa                	add	a5,a5,a0
    4584:	fe978fa3          	sb	s1,-1(a5) # fff <pgbug+0x2b>
      if(write(fds[1], "x", 1) != 1){
    4588:	8626                	mv	a2,s1
    458a:	85ce                	mv	a1,s3
    458c:	fcc42503          	lw	a0,-52(s0)
    4590:	54a000ef          	jal	4ada <write>
    4594:	fe9501e3          	beq	a0,s1,4576 <countfree+0x38>
        printf("write() failed in countfree()\n");
    4598:	00003517          	auipc	a0,0x3
    459c:	a2850513          	add	a0,a0,-1496 # 6fc0 <malloc+0x2038>
    45a0:	135000ef          	jal	4ed4 <printf>
        exit(1);
    45a4:	4505                	li	a0,1
    45a6:	514000ef          	jal	4aba <exit>
    printf("pipe() failed in countfree()\n");
    45aa:	00003517          	auipc	a0,0x3
    45ae:	9d650513          	add	a0,a0,-1578 # 6f80 <malloc+0x1ff8>
    45b2:	123000ef          	jal	4ed4 <printf>
    exit(1);
    45b6:	4505                	li	a0,1
    45b8:	502000ef          	jal	4aba <exit>
    printf("fork failed in countfree()\n");
    45bc:	00003517          	auipc	a0,0x3
    45c0:	9e450513          	add	a0,a0,-1564 # 6fa0 <malloc+0x2018>
    45c4:	111000ef          	jal	4ed4 <printf>
    exit(1);
    45c8:	4505                	li	a0,1
    45ca:	4f0000ef          	jal	4aba <exit>
      }
    }

    exit(0);
    45ce:	4501                	li	a0,0
    45d0:	4ea000ef          	jal	4aba <exit>
  }

  close(fds[1]);
    45d4:	fcc42503          	lw	a0,-52(s0)
    45d8:	50a000ef          	jal	4ae2 <close>

  int n = 0;
    45dc:	4481                	li	s1,0
  while(1){
    char c;
    int cc = read(fds[0], &c, 1);
    45de:	4605                	li	a2,1
    45e0:	fc740593          	add	a1,s0,-57
    45e4:	fc842503          	lw	a0,-56(s0)
    45e8:	4ea000ef          	jal	4ad2 <read>
    if(cc < 0){
    45ec:	00054563          	bltz	a0,45f6 <countfree+0xb8>
      printf("read() failed in countfree()\n");
      exit(1);
    }
    if(cc == 0)
    45f0:	cd01                	beqz	a0,4608 <countfree+0xca>
      break;
    n += 1;
    45f2:	2485                	addw	s1,s1,1
  while(1){
    45f4:	b7ed                	j	45de <countfree+0xa0>
      printf("read() failed in countfree()\n");
    45f6:	00003517          	auipc	a0,0x3
    45fa:	9ea50513          	add	a0,a0,-1558 # 6fe0 <malloc+0x2058>
    45fe:	0d7000ef          	jal	4ed4 <printf>
      exit(1);
    4602:	4505                	li	a0,1
    4604:	4b6000ef          	jal	4aba <exit>
  }

  close(fds[0]);
    4608:	fc842503          	lw	a0,-56(s0)
    460c:	4d6000ef          	jal	4ae2 <close>
  wait((int*)0);
    4610:	4501                	li	a0,0
    4612:	4b0000ef          	jal	4ac2 <wait>
  
  return n;
}
    4616:	8526                	mv	a0,s1
    4618:	70e2                	ld	ra,56(sp)
    461a:	7442                	ld	s0,48(sp)
    461c:	74a2                	ld	s1,40(sp)
    461e:	7902                	ld	s2,32(sp)
    4620:	69e2                	ld	s3,24(sp)
    4622:	6121                	add	sp,sp,64
    4624:	8082                	ret

0000000000004626 <drivetests>:

int
drivetests(int quick, int continuous, char *justone) {
    4626:	711d                	add	sp,sp,-96
    4628:	ec86                	sd	ra,88(sp)
    462a:	e8a2                	sd	s0,80(sp)
    462c:	e4a6                	sd	s1,72(sp)
    462e:	e0ca                	sd	s2,64(sp)
    4630:	fc4e                	sd	s3,56(sp)
    4632:	f852                	sd	s4,48(sp)
    4634:	f456                	sd	s5,40(sp)
    4636:	f05a                	sd	s6,32(sp)
    4638:	ec5e                	sd	s7,24(sp)
    463a:	e862                	sd	s8,16(sp)
    463c:	e466                	sd	s9,8(sp)
    463e:	e06a                	sd	s10,0(sp)
    4640:	1080                	add	s0,sp,96
    4642:	8aaa                	mv	s5,a0
    4644:	892e                	mv	s2,a1
    4646:	89b2                	mv	s3,a2
  do {
    printf("usertests starting\n");
    4648:	00003b97          	auipc	s7,0x3
    464c:	9b8b8b93          	add	s7,s7,-1608 # 7000 <malloc+0x2078>
    int free0 = countfree();
    int free1 = 0;
    if (runtests(quicktests, justone, continuous)) {
    4650:	00004b17          	auipc	s6,0x4
    4654:	9c0b0b13          	add	s6,s6,-1600 # 8010 <quicktests>
      if(continuous != 2) {
    4658:	4a09                	li	s4,2
      }
    }
    if(!quick) {
      if (justone == 0)
        printf("usertests slow tests starting\n");
      if (runtests(slowtests, justone, continuous)) {
    465a:	00004c17          	auipc	s8,0x4
    465e:	d86c0c13          	add	s8,s8,-634 # 83e0 <slowtests>
        printf("usertests slow tests starting\n");
    4662:	00003d17          	auipc	s10,0x3
    4666:	9b6d0d13          	add	s10,s10,-1610 # 7018 <malloc+0x2090>
          return 1;
        }
      }
    }
    if((free1 = countfree()) < free0) {
      printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
    466a:	00003c97          	auipc	s9,0x3
    466e:	9cec8c93          	add	s9,s9,-1586 # 7038 <malloc+0x20b0>
    4672:	a819                	j	4688 <drivetests+0x62>
        printf("usertests slow tests starting\n");
    4674:	856a                	mv	a0,s10
    4676:	05f000ef          	jal	4ed4 <printf>
    467a:	a80d                	j	46ac <drivetests+0x86>
    if((free1 = countfree()) < free0) {
    467c:	ec3ff0ef          	jal	453e <countfree>
    4680:	04954063          	blt	a0,s1,46c0 <drivetests+0x9a>
      if(continuous != 2) {
        return 1;
      }
    }
  } while(continuous);
    4684:	04090963          	beqz	s2,46d6 <drivetests+0xb0>
    printf("usertests starting\n");
    4688:	855e                	mv	a0,s7
    468a:	04b000ef          	jal	4ed4 <printf>
    int free0 = countfree();
    468e:	eb1ff0ef          	jal	453e <countfree>
    4692:	84aa                	mv	s1,a0
    if (runtests(quicktests, justone, continuous)) {
    4694:	864a                	mv	a2,s2
    4696:	85ce                	mv	a1,s3
    4698:	855a                	mv	a0,s6
    469a:	e33ff0ef          	jal	44cc <runtests>
    469e:	c119                	beqz	a0,46a4 <drivetests+0x7e>
      if(continuous != 2) {
    46a0:	03491963          	bne	s2,s4,46d2 <drivetests+0xac>
    if(!quick) {
    46a4:	fc0a9ce3          	bnez	s5,467c <drivetests+0x56>
      if (justone == 0)
    46a8:	fc0986e3          	beqz	s3,4674 <drivetests+0x4e>
      if (runtests(slowtests, justone, continuous)) {
    46ac:	864a                	mv	a2,s2
    46ae:	85ce                	mv	a1,s3
    46b0:	8562                	mv	a0,s8
    46b2:	e1bff0ef          	jal	44cc <runtests>
    46b6:	d179                	beqz	a0,467c <drivetests+0x56>
        if(continuous != 2) {
    46b8:	fd4902e3          	beq	s2,s4,467c <drivetests+0x56>
          return 1;
    46bc:	4505                	li	a0,1
    46be:	a829                	j	46d8 <drivetests+0xb2>
      printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
    46c0:	8626                	mv	a2,s1
    46c2:	85aa                	mv	a1,a0
    46c4:	8566                	mv	a0,s9
    46c6:	00f000ef          	jal	4ed4 <printf>
      if(continuous != 2) {
    46ca:	fb490fe3          	beq	s2,s4,4688 <drivetests+0x62>
        return 1;
    46ce:	4505                	li	a0,1
    46d0:	a021                	j	46d8 <drivetests+0xb2>
        return 1;
    46d2:	4505                	li	a0,1
    46d4:	a011                	j	46d8 <drivetests+0xb2>
  return 0;
    46d6:	854a                	mv	a0,s2
}
    46d8:	60e6                	ld	ra,88(sp)
    46da:	6446                	ld	s0,80(sp)
    46dc:	64a6                	ld	s1,72(sp)
    46de:	6906                	ld	s2,64(sp)
    46e0:	79e2                	ld	s3,56(sp)
    46e2:	7a42                	ld	s4,48(sp)
    46e4:	7aa2                	ld	s5,40(sp)
    46e6:	7b02                	ld	s6,32(sp)
    46e8:	6be2                	ld	s7,24(sp)
    46ea:	6c42                	ld	s8,16(sp)
    46ec:	6ca2                	ld	s9,8(sp)
    46ee:	6d02                	ld	s10,0(sp)
    46f0:	6125                	add	sp,sp,96
    46f2:	8082                	ret

00000000000046f4 <main>:

int
main(int argc, char *argv[])
{
    46f4:	1101                	add	sp,sp,-32
    46f6:	ec06                	sd	ra,24(sp)
    46f8:	e822                	sd	s0,16(sp)
    46fa:	e426                	sd	s1,8(sp)
    46fc:	e04a                	sd	s2,0(sp)
    46fe:	1000                	add	s0,sp,32
    4700:	84aa                	mv	s1,a0
  int continuous = 0;
  int quick = 0;
  char *justone = 0;

  if(argc == 2 && strcmp(argv[1], "-q") == 0){
    4702:	4789                	li	a5,2
    4704:	00f50f63          	beq	a0,a5,4722 <main+0x2e>
    continuous = 1;
  } else if(argc == 2 && strcmp(argv[1], "-C") == 0){
    continuous = 2;
  } else if(argc == 2 && argv[1][0] != '-'){
    justone = argv[1];
  } else if(argc > 1){
    4708:	4785                	li	a5,1
    470a:	06a7c063          	blt	a5,a0,476a <main+0x76>
  char *justone = 0;
    470e:	4901                	li	s2,0
  int quick = 0;
    4710:	4501                	li	a0,0
  int continuous = 0;
    4712:	4581                	li	a1,0
    printf("Usage: usertests [-c] [-C] [-q] [testname]\n");
    exit(1);
  }
  if (drivetests(quick, continuous, justone)) {
    4714:	864a                	mv	a2,s2
    4716:	f11ff0ef          	jal	4626 <drivetests>
    471a:	c935                	beqz	a0,478e <main+0x9a>
    exit(1);
    471c:	4505                	li	a0,1
    471e:	39c000ef          	jal	4aba <exit>
  if(argc == 2 && strcmp(argv[1], "-q") == 0){
    4722:	0085b903          	ld	s2,8(a1)
    4726:	00003597          	auipc	a1,0x3
    472a:	94258593          	add	a1,a1,-1726 # 7068 <malloc+0x20e0>
    472e:	854a                	mv	a0,s2
    4730:	09e000ef          	jal	47ce <strcmp>
    4734:	85aa                	mv	a1,a0
    4736:	c139                	beqz	a0,477c <main+0x88>
  } else if(argc == 2 && strcmp(argv[1], "-c") == 0){
    4738:	00003597          	auipc	a1,0x3
    473c:	93858593          	add	a1,a1,-1736 # 7070 <malloc+0x20e8>
    4740:	854a                	mv	a0,s2
    4742:	08c000ef          	jal	47ce <strcmp>
    4746:	cd15                	beqz	a0,4782 <main+0x8e>
  } else if(argc == 2 && strcmp(argv[1], "-C") == 0){
    4748:	00003597          	auipc	a1,0x3
    474c:	93058593          	add	a1,a1,-1744 # 7078 <malloc+0x20f0>
    4750:	854a                	mv	a0,s2
    4752:	07c000ef          	jal	47ce <strcmp>
    4756:	c90d                	beqz	a0,4788 <main+0x94>
  } else if(argc == 2 && argv[1][0] != '-'){
    4758:	00094703          	lbu	a4,0(s2)
    475c:	02d00793          	li	a5,45
    4760:	00f70563          	beq	a4,a5,476a <main+0x76>
  int quick = 0;
    4764:	4501                	li	a0,0
  int continuous = 0;
    4766:	4581                	li	a1,0
    4768:	b775                	j	4714 <main+0x20>
    printf("Usage: usertests [-c] [-C] [-q] [testname]\n");
    476a:	00003517          	auipc	a0,0x3
    476e:	91650513          	add	a0,a0,-1770 # 7080 <malloc+0x20f8>
    4772:	762000ef          	jal	4ed4 <printf>
    exit(1);
    4776:	4505                	li	a0,1
    4778:	342000ef          	jal	4aba <exit>
  char *justone = 0;
    477c:	4901                	li	s2,0
    quick = 1;
    477e:	4505                	li	a0,1
    4780:	bf51                	j	4714 <main+0x20>
  char *justone = 0;
    4782:	4901                	li	s2,0
    continuous = 1;
    4784:	4585                	li	a1,1
    4786:	b779                	j	4714 <main+0x20>
    continuous = 2;
    4788:	85a6                	mv	a1,s1
  char *justone = 0;
    478a:	4901                	li	s2,0
    478c:	b761                	j	4714 <main+0x20>
  }
  printf("ALL TESTS PASSED\n");
    478e:	00003517          	auipc	a0,0x3
    4792:	92250513          	add	a0,a0,-1758 # 70b0 <malloc+0x2128>
    4796:	73e000ef          	jal	4ed4 <printf>
  exit(0);
    479a:	4501                	li	a0,0
    479c:	31e000ef          	jal	4aba <exit>

00000000000047a0 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
    47a0:	1141                	add	sp,sp,-16
    47a2:	e406                	sd	ra,8(sp)
    47a4:	e022                	sd	s0,0(sp)
    47a6:	0800                	add	s0,sp,16
  extern int main();
  main();
    47a8:	f4dff0ef          	jal	46f4 <main>
  exit(0);
    47ac:	4501                	li	a0,0
    47ae:	30c000ef          	jal	4aba <exit>

00000000000047b2 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
    47b2:	1141                	add	sp,sp,-16
    47b4:	e422                	sd	s0,8(sp)
    47b6:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
    47b8:	87aa                	mv	a5,a0
    47ba:	0585                	add	a1,a1,1
    47bc:	0785                	add	a5,a5,1
    47be:	fff5c703          	lbu	a4,-1(a1)
    47c2:	fee78fa3          	sb	a4,-1(a5)
    47c6:	fb75                	bnez	a4,47ba <strcpy+0x8>
    ;
  return os;
}
    47c8:	6422                	ld	s0,8(sp)
    47ca:	0141                	add	sp,sp,16
    47cc:	8082                	ret

00000000000047ce <strcmp>:

int
strcmp(const char *p, const char *q)
{
    47ce:	1141                	add	sp,sp,-16
    47d0:	e422                	sd	s0,8(sp)
    47d2:	0800                	add	s0,sp,16
  while(*p && *p == *q)
    47d4:	00054783          	lbu	a5,0(a0)
    47d8:	cb91                	beqz	a5,47ec <strcmp+0x1e>
    47da:	0005c703          	lbu	a4,0(a1)
    47de:	00f71763          	bne	a4,a5,47ec <strcmp+0x1e>
    p++, q++;
    47e2:	0505                	add	a0,a0,1
    47e4:	0585                	add	a1,a1,1
  while(*p && *p == *q)
    47e6:	00054783          	lbu	a5,0(a0)
    47ea:	fbe5                	bnez	a5,47da <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
    47ec:	0005c503          	lbu	a0,0(a1)
}
    47f0:	40a7853b          	subw	a0,a5,a0
    47f4:	6422                	ld	s0,8(sp)
    47f6:	0141                	add	sp,sp,16
    47f8:	8082                	ret

00000000000047fa <strlen>:

uint
strlen(const char *s)
{
    47fa:	1141                	add	sp,sp,-16
    47fc:	e422                	sd	s0,8(sp)
    47fe:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    4800:	00054783          	lbu	a5,0(a0)
    4804:	cf91                	beqz	a5,4820 <strlen+0x26>
    4806:	0505                	add	a0,a0,1
    4808:	87aa                	mv	a5,a0
    480a:	86be                	mv	a3,a5
    480c:	0785                	add	a5,a5,1
    480e:	fff7c703          	lbu	a4,-1(a5)
    4812:	ff65                	bnez	a4,480a <strlen+0x10>
    4814:	40a6853b          	subw	a0,a3,a0
    4818:	2505                	addw	a0,a0,1
    ;
  return n;
}
    481a:	6422                	ld	s0,8(sp)
    481c:	0141                	add	sp,sp,16
    481e:	8082                	ret
  for(n = 0; s[n]; n++)
    4820:	4501                	li	a0,0
    4822:	bfe5                	j	481a <strlen+0x20>

0000000000004824 <memset>:

void*
memset(void *dst, int c, uint n)
{
    4824:	1141                	add	sp,sp,-16
    4826:	e422                	sd	s0,8(sp)
    4828:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    482a:	ca19                	beqz	a2,4840 <memset+0x1c>
    482c:	87aa                	mv	a5,a0
    482e:	1602                	sll	a2,a2,0x20
    4830:	9201                	srl	a2,a2,0x20
    4832:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    4836:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    483a:	0785                	add	a5,a5,1
    483c:	fee79de3          	bne	a5,a4,4836 <memset+0x12>
  }
  return dst;
}
    4840:	6422                	ld	s0,8(sp)
    4842:	0141                	add	sp,sp,16
    4844:	8082                	ret

0000000000004846 <strchr>:

char*
strchr(const char *s, char c)
{
    4846:	1141                	add	sp,sp,-16
    4848:	e422                	sd	s0,8(sp)
    484a:	0800                	add	s0,sp,16
  for(; *s; s++)
    484c:	00054783          	lbu	a5,0(a0)
    4850:	cb99                	beqz	a5,4866 <strchr+0x20>
    if(*s == c)
    4852:	00f58763          	beq	a1,a5,4860 <strchr+0x1a>
  for(; *s; s++)
    4856:	0505                	add	a0,a0,1
    4858:	00054783          	lbu	a5,0(a0)
    485c:	fbfd                	bnez	a5,4852 <strchr+0xc>
      return (char*)s;
  return 0;
    485e:	4501                	li	a0,0
}
    4860:	6422                	ld	s0,8(sp)
    4862:	0141                	add	sp,sp,16
    4864:	8082                	ret
  return 0;
    4866:	4501                	li	a0,0
    4868:	bfe5                	j	4860 <strchr+0x1a>

000000000000486a <gets>:

char*
gets(char *buf, int max)
{
    486a:	711d                	add	sp,sp,-96
    486c:	ec86                	sd	ra,88(sp)
    486e:	e8a2                	sd	s0,80(sp)
    4870:	e4a6                	sd	s1,72(sp)
    4872:	e0ca                	sd	s2,64(sp)
    4874:	fc4e                	sd	s3,56(sp)
    4876:	f852                	sd	s4,48(sp)
    4878:	f456                	sd	s5,40(sp)
    487a:	f05a                	sd	s6,32(sp)
    487c:	ec5e                	sd	s7,24(sp)
    487e:	1080                	add	s0,sp,96
    4880:	8baa                	mv	s7,a0
    4882:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    4884:	892a                	mv	s2,a0
    4886:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
    4888:	4aa9                	li	s5,10
    488a:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
    488c:	89a6                	mv	s3,s1
    488e:	2485                	addw	s1,s1,1
    4890:	0344d663          	bge	s1,s4,48bc <gets+0x52>
    cc = read(0, &c, 1);
    4894:	4605                	li	a2,1
    4896:	faf40593          	add	a1,s0,-81
    489a:	4501                	li	a0,0
    489c:	236000ef          	jal	4ad2 <read>
    if(cc < 1)
    48a0:	00a05e63          	blez	a0,48bc <gets+0x52>
    buf[i++] = c;
    48a4:	faf44783          	lbu	a5,-81(s0)
    48a8:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
    48ac:	01578763          	beq	a5,s5,48ba <gets+0x50>
    48b0:	0905                	add	s2,s2,1
    48b2:	fd679de3          	bne	a5,s6,488c <gets+0x22>
  for(i=0; i+1 < max; ){
    48b6:	89a6                	mv	s3,s1
    48b8:	a011                	j	48bc <gets+0x52>
    48ba:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
    48bc:	99de                	add	s3,s3,s7
    48be:	00098023          	sb	zero,0(s3)
  return buf;
}
    48c2:	855e                	mv	a0,s7
    48c4:	60e6                	ld	ra,88(sp)
    48c6:	6446                	ld	s0,80(sp)
    48c8:	64a6                	ld	s1,72(sp)
    48ca:	6906                	ld	s2,64(sp)
    48cc:	79e2                	ld	s3,56(sp)
    48ce:	7a42                	ld	s4,48(sp)
    48d0:	7aa2                	ld	s5,40(sp)
    48d2:	7b02                	ld	s6,32(sp)
    48d4:	6be2                	ld	s7,24(sp)
    48d6:	6125                	add	sp,sp,96
    48d8:	8082                	ret

00000000000048da <stat>:

int
stat(const char *n, struct stat *st)
{
    48da:	1101                	add	sp,sp,-32
    48dc:	ec06                	sd	ra,24(sp)
    48de:	e822                	sd	s0,16(sp)
    48e0:	e426                	sd	s1,8(sp)
    48e2:	e04a                	sd	s2,0(sp)
    48e4:	1000                	add	s0,sp,32
    48e6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
    48e8:	4581                	li	a1,0
    48ea:	210000ef          	jal	4afa <open>
  if(fd < 0)
    48ee:	02054163          	bltz	a0,4910 <stat+0x36>
    48f2:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
    48f4:	85ca                	mv	a1,s2
    48f6:	21c000ef          	jal	4b12 <fstat>
    48fa:	892a                	mv	s2,a0
  close(fd);
    48fc:	8526                	mv	a0,s1
    48fe:	1e4000ef          	jal	4ae2 <close>
  return r;
}
    4902:	854a                	mv	a0,s2
    4904:	60e2                	ld	ra,24(sp)
    4906:	6442                	ld	s0,16(sp)
    4908:	64a2                	ld	s1,8(sp)
    490a:	6902                	ld	s2,0(sp)
    490c:	6105                	add	sp,sp,32
    490e:	8082                	ret
    return -1;
    4910:	597d                	li	s2,-1
    4912:	bfc5                	j	4902 <stat+0x28>

0000000000004914 <atoi>:

int
atoi(const char *s)
{
    4914:	1141                	add	sp,sp,-16
    4916:	e422                	sd	s0,8(sp)
    4918:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
    491a:	00054683          	lbu	a3,0(a0)
    491e:	fd06879b          	addw	a5,a3,-48
    4922:	0ff7f793          	zext.b	a5,a5
    4926:	4625                	li	a2,9
    4928:	02f66863          	bltu	a2,a5,4958 <atoi+0x44>
    492c:	872a                	mv	a4,a0
  n = 0;
    492e:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
    4930:	0705                	add	a4,a4,1
    4932:	0025179b          	sllw	a5,a0,0x2
    4936:	9fa9                	addw	a5,a5,a0
    4938:	0017979b          	sllw	a5,a5,0x1
    493c:	9fb5                	addw	a5,a5,a3
    493e:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
    4942:	00074683          	lbu	a3,0(a4)
    4946:	fd06879b          	addw	a5,a3,-48
    494a:	0ff7f793          	zext.b	a5,a5
    494e:	fef671e3          	bgeu	a2,a5,4930 <atoi+0x1c>
  return n;
}
    4952:	6422                	ld	s0,8(sp)
    4954:	0141                	add	sp,sp,16
    4956:	8082                	ret
  n = 0;
    4958:	4501                	li	a0,0
    495a:	bfe5                	j	4952 <atoi+0x3e>

000000000000495c <itoa>:

char * itoa(int num) {
    495c:	1141                	add	sp,sp,-16
    495e:	e422                	sd	s0,8(sp)
    4960:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
    4962:	cd35                	beqz	a0,49de <itoa+0x82>
    4964:	0000a617          	auipc	a2,0xa
    4968:	31460613          	add	a2,a2,788 # ec78 <str.0>
    496c:	85b2                	mv	a1,a2
    496e:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
    4970:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
    4972:	4829                	li	a6,10
    4974:	88be                	mv	a7,a5
    4976:	2785                	addw	a5,a5,1
    4978:	030766bb          	remw	a3,a4,a6
    497c:	0306869b          	addw	a3,a3,48
    4980:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
    4984:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
    4988:	0585                	add	a1,a1,1
    498a:	f76d                	bnez	a4,4974 <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
    498c:	06054463          	bltz	a0,49f4 <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
    4990:	0000a717          	auipc	a4,0xa
    4994:	2e870713          	add	a4,a4,744 # ec78 <str.0>
    4998:	973e                	add	a4,a4,a5
    499a:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
    499e:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
    49a2:	02b05763          	blez	a1,49d0 <itoa+0x74>
    49a6:	86ba                	mv	a3,a4
    49a8:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
    49ac:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
    49b0:	fff6c503          	lbu	a0,-1(a3)
    49b4:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
    49b8:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
    49bc:	fff5879b          	addw	a5,a1,-1
    49c0:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
    49c4:	0605                	add	a2,a2,1
    49c6:	16fd                	add	a3,a3,-1
    49c8:	40f707bb          	subw	a5,a4,a5
    49cc:	feb7c0e3          	blt	a5,a1,49ac <itoa+0x50>
	}
	return str;
}
    49d0:	0000a517          	auipc	a0,0xa
    49d4:	2a850513          	add	a0,a0,680 # ec78 <str.0>
    49d8:	6422                	ld	s0,8(sp)
    49da:	0141                	add	sp,sp,16
    49dc:	8082                	ret
		str[i++] = '0'; // set string to "0"
    49de:	0000a797          	auipc	a5,0xa
    49e2:	29a78793          	add	a5,a5,666 # ec78 <str.0>
    49e6:	03000713          	li	a4,48
    49ea:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
    49ee:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
    49f2:	bff9                	j	49d0 <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
    49f4:	0000a717          	auipc	a4,0xa
    49f8:	28470713          	add	a4,a4,644 # ec78 <str.0>
    49fc:	97ba                	add	a5,a5,a4
    49fe:	02d00713          	li	a4,45
    4a02:	00e78023          	sb	a4,0(a5)
    4a06:	0028879b          	addw	a5,a7,2
    4a0a:	b759                	j	4990 <itoa+0x34>

0000000000004a0c <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
    4a0c:	1141                	add	sp,sp,-16
    4a0e:	e422                	sd	s0,8(sp)
    4a10:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
    4a12:	02b57463          	bgeu	a0,a1,4a3a <memmove+0x2e>
    while(n-- > 0)
    4a16:	00c05f63          	blez	a2,4a34 <memmove+0x28>
    4a1a:	1602                	sll	a2,a2,0x20
    4a1c:	9201                	srl	a2,a2,0x20
    4a1e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
    4a22:	872a                	mv	a4,a0
      *dst++ = *src++;
    4a24:	0585                	add	a1,a1,1
    4a26:	0705                	add	a4,a4,1
    4a28:	fff5c683          	lbu	a3,-1(a1)
    4a2c:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
    4a30:	fee79ae3          	bne	a5,a4,4a24 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
    4a34:	6422                	ld	s0,8(sp)
    4a36:	0141                	add	sp,sp,16
    4a38:	8082                	ret
    dst += n;
    4a3a:	00c50733          	add	a4,a0,a2
    src += n;
    4a3e:	95b2                	add	a1,a1,a2
    while(n-- > 0)
    4a40:	fec05ae3          	blez	a2,4a34 <memmove+0x28>
    4a44:	fff6079b          	addw	a5,a2,-1
    4a48:	1782                	sll	a5,a5,0x20
    4a4a:	9381                	srl	a5,a5,0x20
    4a4c:	fff7c793          	not	a5,a5
    4a50:	97ba                	add	a5,a5,a4
      *--dst = *--src;
    4a52:	15fd                	add	a1,a1,-1
    4a54:	177d                	add	a4,a4,-1
    4a56:	0005c683          	lbu	a3,0(a1)
    4a5a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
    4a5e:	fee79ae3          	bne	a5,a4,4a52 <memmove+0x46>
    4a62:	bfc9                	j	4a34 <memmove+0x28>

0000000000004a64 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
    4a64:	1141                	add	sp,sp,-16
    4a66:	e422                	sd	s0,8(sp)
    4a68:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
    4a6a:	ca05                	beqz	a2,4a9a <memcmp+0x36>
    4a6c:	fff6069b          	addw	a3,a2,-1
    4a70:	1682                	sll	a3,a3,0x20
    4a72:	9281                	srl	a3,a3,0x20
    4a74:	0685                	add	a3,a3,1
    4a76:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
    4a78:	00054783          	lbu	a5,0(a0)
    4a7c:	0005c703          	lbu	a4,0(a1)
    4a80:	00e79863          	bne	a5,a4,4a90 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
    4a84:	0505                	add	a0,a0,1
    p2++;
    4a86:	0585                	add	a1,a1,1
  while (n-- > 0) {
    4a88:	fed518e3          	bne	a0,a3,4a78 <memcmp+0x14>
  }
  return 0;
    4a8c:	4501                	li	a0,0
    4a8e:	a019                	j	4a94 <memcmp+0x30>
      return *p1 - *p2;
    4a90:	40e7853b          	subw	a0,a5,a4
}
    4a94:	6422                	ld	s0,8(sp)
    4a96:	0141                	add	sp,sp,16
    4a98:	8082                	ret
  return 0;
    4a9a:	4501                	li	a0,0
    4a9c:	bfe5                	j	4a94 <memcmp+0x30>

0000000000004a9e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
    4a9e:	1141                	add	sp,sp,-16
    4aa0:	e406                	sd	ra,8(sp)
    4aa2:	e022                	sd	s0,0(sp)
    4aa4:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
    4aa6:	f67ff0ef          	jal	4a0c <memmove>
}
    4aaa:	60a2                	ld	ra,8(sp)
    4aac:	6402                	ld	s0,0(sp)
    4aae:	0141                	add	sp,sp,16
    4ab0:	8082                	ret

0000000000004ab2 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
    4ab2:	4885                	li	a7,1
 ecall
    4ab4:	00000073          	ecall
 ret
    4ab8:	8082                	ret

0000000000004aba <exit>:
.global exit
exit:
 li a7, SYS_exit
    4aba:	4889                	li	a7,2
 ecall
    4abc:	00000073          	ecall
 ret
    4ac0:	8082                	ret

0000000000004ac2 <wait>:
.global wait
wait:
 li a7, SYS_wait
    4ac2:	488d                	li	a7,3
 ecall
    4ac4:	00000073          	ecall
 ret
    4ac8:	8082                	ret

0000000000004aca <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
    4aca:	4891                	li	a7,4
 ecall
    4acc:	00000073          	ecall
 ret
    4ad0:	8082                	ret

0000000000004ad2 <read>:
.global read
read:
 li a7, SYS_read
    4ad2:	4895                	li	a7,5
 ecall
    4ad4:	00000073          	ecall
 ret
    4ad8:	8082                	ret

0000000000004ada <write>:
.global write
write:
 li a7, SYS_write
    4ada:	48c1                	li	a7,16
 ecall
    4adc:	00000073          	ecall
 ret
    4ae0:	8082                	ret

0000000000004ae2 <close>:
.global close
close:
 li a7, SYS_close
    4ae2:	48d5                	li	a7,21
 ecall
    4ae4:	00000073          	ecall
 ret
    4ae8:	8082                	ret

0000000000004aea <kill>:
.global kill
kill:
 li a7, SYS_kill
    4aea:	4899                	li	a7,6
 ecall
    4aec:	00000073          	ecall
 ret
    4af0:	8082                	ret

0000000000004af2 <exec>:
.global exec
exec:
 li a7, SYS_exec
    4af2:	489d                	li	a7,7
 ecall
    4af4:	00000073          	ecall
 ret
    4af8:	8082                	ret

0000000000004afa <open>:
.global open
open:
 li a7, SYS_open
    4afa:	48bd                	li	a7,15
 ecall
    4afc:	00000073          	ecall
 ret
    4b00:	8082                	ret

0000000000004b02 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
    4b02:	48c5                	li	a7,17
 ecall
    4b04:	00000073          	ecall
 ret
    4b08:	8082                	ret

0000000000004b0a <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
    4b0a:	48c9                	li	a7,18
 ecall
    4b0c:	00000073          	ecall
 ret
    4b10:	8082                	ret

0000000000004b12 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
    4b12:	48a1                	li	a7,8
 ecall
    4b14:	00000073          	ecall
 ret
    4b18:	8082                	ret

0000000000004b1a <link>:
.global link
link:
 li a7, SYS_link
    4b1a:	48cd                	li	a7,19
 ecall
    4b1c:	00000073          	ecall
 ret
    4b20:	8082                	ret

0000000000004b22 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
    4b22:	48d1                	li	a7,20
 ecall
    4b24:	00000073          	ecall
 ret
    4b28:	8082                	ret

0000000000004b2a <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
    4b2a:	48a5                	li	a7,9
 ecall
    4b2c:	00000073          	ecall
 ret
    4b30:	8082                	ret

0000000000004b32 <dup>:
.global dup
dup:
 li a7, SYS_dup
    4b32:	48a9                	li	a7,10
 ecall
    4b34:	00000073          	ecall
 ret
    4b38:	8082                	ret

0000000000004b3a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
    4b3a:	48ad                	li	a7,11
 ecall
    4b3c:	00000073          	ecall
 ret
    4b40:	8082                	ret

0000000000004b42 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
    4b42:	48b1                	li	a7,12
 ecall
    4b44:	00000073          	ecall
 ret
    4b48:	8082                	ret

0000000000004b4a <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
    4b4a:	48b5                	li	a7,13
 ecall
    4b4c:	00000073          	ecall
 ret
    4b50:	8082                	ret

0000000000004b52 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
    4b52:	48b9                	li	a7,14
 ecall
    4b54:	00000073          	ecall
 ret
    4b58:	8082                	ret

0000000000004b5a <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
    4b5a:	1101                	add	sp,sp,-32
    4b5c:	ec06                	sd	ra,24(sp)
    4b5e:	e822                	sd	s0,16(sp)
    4b60:	1000                	add	s0,sp,32
    4b62:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
    4b66:	4605                	li	a2,1
    4b68:	fef40593          	add	a1,s0,-17
    4b6c:	f6fff0ef          	jal	4ada <write>
}
    4b70:	60e2                	ld	ra,24(sp)
    4b72:	6442                	ld	s0,16(sp)
    4b74:	6105                	add	sp,sp,32
    4b76:	8082                	ret

0000000000004b78 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
    4b78:	7139                	add	sp,sp,-64
    4b7a:	fc06                	sd	ra,56(sp)
    4b7c:	f822                	sd	s0,48(sp)
    4b7e:	f426                	sd	s1,40(sp)
    4b80:	f04a                	sd	s2,32(sp)
    4b82:	ec4e                	sd	s3,24(sp)
    4b84:	0080                	add	s0,sp,64
    4b86:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    4b88:	c299                	beqz	a3,4b8e <printint+0x16>
    4b8a:	0805c763          	bltz	a1,4c18 <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
    4b8e:	2581                	sext.w	a1,a1
  neg = 0;
    4b90:	4881                	li	a7,0
    4b92:	fc040693          	add	a3,s0,-64
  }

  i = 0;
    4b96:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
    4b98:	2601                	sext.w	a2,a2
    4b9a:	00003517          	auipc	a0,0x3
    4b9e:	8e650513          	add	a0,a0,-1818 # 7480 <digits>
    4ba2:	883a                	mv	a6,a4
    4ba4:	2705                	addw	a4,a4,1
    4ba6:	02c5f7bb          	remuw	a5,a1,a2
    4baa:	1782                	sll	a5,a5,0x20
    4bac:	9381                	srl	a5,a5,0x20
    4bae:	97aa                	add	a5,a5,a0
    4bb0:	0007c783          	lbu	a5,0(a5)
    4bb4:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
    4bb8:	0005879b          	sext.w	a5,a1
    4bbc:	02c5d5bb          	divuw	a1,a1,a2
    4bc0:	0685                	add	a3,a3,1
    4bc2:	fec7f0e3          	bgeu	a5,a2,4ba2 <printint+0x2a>
  if(neg)
    4bc6:	00088c63          	beqz	a7,4bde <printint+0x66>
    buf[i++] = '-';
    4bca:	fd070793          	add	a5,a4,-48
    4bce:	00878733          	add	a4,a5,s0
    4bd2:	02d00793          	li	a5,45
    4bd6:	fef70823          	sb	a5,-16(a4)
    4bda:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
    4bde:	02e05663          	blez	a4,4c0a <printint+0x92>
    4be2:	fc040793          	add	a5,s0,-64
    4be6:	00e78933          	add	s2,a5,a4
    4bea:	fff78993          	add	s3,a5,-1
    4bee:	99ba                	add	s3,s3,a4
    4bf0:	377d                	addw	a4,a4,-1
    4bf2:	1702                	sll	a4,a4,0x20
    4bf4:	9301                	srl	a4,a4,0x20
    4bf6:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
    4bfa:	fff94583          	lbu	a1,-1(s2)
    4bfe:	8526                	mv	a0,s1
    4c00:	f5bff0ef          	jal	4b5a <putc>
  while(--i >= 0)
    4c04:	197d                	add	s2,s2,-1
    4c06:	ff391ae3          	bne	s2,s3,4bfa <printint+0x82>
}
    4c0a:	70e2                	ld	ra,56(sp)
    4c0c:	7442                	ld	s0,48(sp)
    4c0e:	74a2                	ld	s1,40(sp)
    4c10:	7902                	ld	s2,32(sp)
    4c12:	69e2                	ld	s3,24(sp)
    4c14:	6121                	add	sp,sp,64
    4c16:	8082                	ret
    x = -xx;
    4c18:	40b005bb          	negw	a1,a1
    neg = 1;
    4c1c:	4885                	li	a7,1
    x = -xx;
    4c1e:	bf95                	j	4b92 <printint+0x1a>

0000000000004c20 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    4c20:	711d                	add	sp,sp,-96
    4c22:	ec86                	sd	ra,88(sp)
    4c24:	e8a2                	sd	s0,80(sp)
    4c26:	e4a6                	sd	s1,72(sp)
    4c28:	e0ca                	sd	s2,64(sp)
    4c2a:	fc4e                	sd	s3,56(sp)
    4c2c:	f852                	sd	s4,48(sp)
    4c2e:	f456                	sd	s5,40(sp)
    4c30:	f05a                	sd	s6,32(sp)
    4c32:	ec5e                	sd	s7,24(sp)
    4c34:	e862                	sd	s8,16(sp)
    4c36:	e466                	sd	s9,8(sp)
    4c38:	e06a                	sd	s10,0(sp)
    4c3a:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
    4c3c:	0005c903          	lbu	s2,0(a1)
    4c40:	24090763          	beqz	s2,4e8e <vprintf+0x26e>
    4c44:	8b2a                	mv	s6,a0
    4c46:	8a2e                	mv	s4,a1
    4c48:	8bb2                	mv	s7,a2
  state = 0;
    4c4a:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
    4c4c:	4481                	li	s1,0
    4c4e:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
    4c50:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
    4c54:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
    4c58:	06c00c93          	li	s9,108
    4c5c:	a005                	j	4c7c <vprintf+0x5c>
        putc(fd, c0);
    4c5e:	85ca                	mv	a1,s2
    4c60:	855a                	mv	a0,s6
    4c62:	ef9ff0ef          	jal	4b5a <putc>
    4c66:	a019                	j	4c6c <vprintf+0x4c>
    } else if(state == '%'){
    4c68:	03598263          	beq	s3,s5,4c8c <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
    4c6c:	2485                	addw	s1,s1,1
    4c6e:	8726                	mv	a4,s1
    4c70:	009a07b3          	add	a5,s4,s1
    4c74:	0007c903          	lbu	s2,0(a5)
    4c78:	20090b63          	beqz	s2,4e8e <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
    4c7c:	0009079b          	sext.w	a5,s2
    if(state == 0){
    4c80:	fe0994e3          	bnez	s3,4c68 <vprintf+0x48>
      if(c0 == '%'){
    4c84:	fd579de3          	bne	a5,s5,4c5e <vprintf+0x3e>
        state = '%';
    4c88:	89be                	mv	s3,a5
    4c8a:	b7cd                	j	4c6c <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
    4c8c:	c7c9                	beqz	a5,4d16 <vprintf+0xf6>
    4c8e:	00ea06b3          	add	a3,s4,a4
    4c92:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
    4c96:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
    4c98:	c681                	beqz	a3,4ca0 <vprintf+0x80>
    4c9a:	9752                	add	a4,a4,s4
    4c9c:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
    4ca0:	03878f63          	beq	a5,s8,4cde <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
    4ca4:	05978963          	beq	a5,s9,4cf6 <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
    4ca8:	07500713          	li	a4,117
    4cac:	0ee78363          	beq	a5,a4,4d92 <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
    4cb0:	07800713          	li	a4,120
    4cb4:	12e78563          	beq	a5,a4,4dde <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
    4cb8:	07000713          	li	a4,112
    4cbc:	14e78a63          	beq	a5,a4,4e10 <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
    4cc0:	07300713          	li	a4,115
    4cc4:	18e78863          	beq	a5,a4,4e54 <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
    4cc8:	02500713          	li	a4,37
    4ccc:	04e79563          	bne	a5,a4,4d16 <vprintf+0xf6>
        putc(fd, '%');
    4cd0:	02500593          	li	a1,37
    4cd4:	855a                	mv	a0,s6
    4cd6:	e85ff0ef          	jal	4b5a <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
    4cda:	4981                	li	s3,0
    4cdc:	bf41                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
    4cde:	008b8913          	add	s2,s7,8
    4ce2:	4685                	li	a3,1
    4ce4:	4629                	li	a2,10
    4ce6:	000ba583          	lw	a1,0(s7)
    4cea:	855a                	mv	a0,s6
    4cec:	e8dff0ef          	jal	4b78 <printint>
    4cf0:	8bca                	mv	s7,s2
      state = 0;
    4cf2:	4981                	li	s3,0
    4cf4:	bfa5                	j	4c6c <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
    4cf6:	06400793          	li	a5,100
    4cfa:	02f68963          	beq	a3,a5,4d2c <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    4cfe:	06c00793          	li	a5,108
    4d02:	04f68263          	beq	a3,a5,4d46 <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
    4d06:	07500793          	li	a5,117
    4d0a:	0af68063          	beq	a3,a5,4daa <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
    4d0e:	07800793          	li	a5,120
    4d12:	0ef68263          	beq	a3,a5,4df6 <vprintf+0x1d6>
        putc(fd, '%');
    4d16:	02500593          	li	a1,37
    4d1a:	855a                	mv	a0,s6
    4d1c:	e3fff0ef          	jal	4b5a <putc>
        putc(fd, c0);
    4d20:	85ca                	mv	a1,s2
    4d22:	855a                	mv	a0,s6
    4d24:	e37ff0ef          	jal	4b5a <putc>
      state = 0;
    4d28:	4981                	li	s3,0
    4d2a:	b789                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
    4d2c:	008b8913          	add	s2,s7,8
    4d30:	4685                	li	a3,1
    4d32:	4629                	li	a2,10
    4d34:	000ba583          	lw	a1,0(s7)
    4d38:	855a                	mv	a0,s6
    4d3a:	e3fff0ef          	jal	4b78 <printint>
        i += 1;
    4d3e:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
    4d40:	8bca                	mv	s7,s2
      state = 0;
    4d42:	4981                	li	s3,0
        i += 1;
    4d44:	b725                	j	4c6c <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    4d46:	06400793          	li	a5,100
    4d4a:	02f60763          	beq	a2,a5,4d78 <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
    4d4e:	07500793          	li	a5,117
    4d52:	06f60963          	beq	a2,a5,4dc4 <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
    4d56:	07800793          	li	a5,120
    4d5a:	faf61ee3          	bne	a2,a5,4d16 <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
    4d5e:	008b8913          	add	s2,s7,8
    4d62:	4681                	li	a3,0
    4d64:	4641                	li	a2,16
    4d66:	000ba583          	lw	a1,0(s7)
    4d6a:	855a                	mv	a0,s6
    4d6c:	e0dff0ef          	jal	4b78 <printint>
        i += 2;
    4d70:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
    4d72:	8bca                	mv	s7,s2
      state = 0;
    4d74:	4981                	li	s3,0
        i += 2;
    4d76:	bddd                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
    4d78:	008b8913          	add	s2,s7,8
    4d7c:	4685                	li	a3,1
    4d7e:	4629                	li	a2,10
    4d80:	000ba583          	lw	a1,0(s7)
    4d84:	855a                	mv	a0,s6
    4d86:	df3ff0ef          	jal	4b78 <printint>
        i += 2;
    4d8a:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
    4d8c:	8bca                	mv	s7,s2
      state = 0;
    4d8e:	4981                	li	s3,0
        i += 2;
    4d90:	bdf1                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
    4d92:	008b8913          	add	s2,s7,8
    4d96:	4681                	li	a3,0
    4d98:	4629                	li	a2,10
    4d9a:	000ba583          	lw	a1,0(s7)
    4d9e:	855a                	mv	a0,s6
    4da0:	dd9ff0ef          	jal	4b78 <printint>
    4da4:	8bca                	mv	s7,s2
      state = 0;
    4da6:	4981                	li	s3,0
    4da8:	b5d1                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
    4daa:	008b8913          	add	s2,s7,8
    4dae:	4681                	li	a3,0
    4db0:	4629                	li	a2,10
    4db2:	000ba583          	lw	a1,0(s7)
    4db6:	855a                	mv	a0,s6
    4db8:	dc1ff0ef          	jal	4b78 <printint>
        i += 1;
    4dbc:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
    4dbe:	8bca                	mv	s7,s2
      state = 0;
    4dc0:	4981                	li	s3,0
        i += 1;
    4dc2:	b56d                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
    4dc4:	008b8913          	add	s2,s7,8
    4dc8:	4681                	li	a3,0
    4dca:	4629                	li	a2,10
    4dcc:	000ba583          	lw	a1,0(s7)
    4dd0:	855a                	mv	a0,s6
    4dd2:	da7ff0ef          	jal	4b78 <printint>
        i += 2;
    4dd6:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
    4dd8:	8bca                	mv	s7,s2
      state = 0;
    4dda:	4981                	li	s3,0
        i += 2;
    4ddc:	bd41                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
    4dde:	008b8913          	add	s2,s7,8
    4de2:	4681                	li	a3,0
    4de4:	4641                	li	a2,16
    4de6:	000ba583          	lw	a1,0(s7)
    4dea:	855a                	mv	a0,s6
    4dec:	d8dff0ef          	jal	4b78 <printint>
    4df0:	8bca                	mv	s7,s2
      state = 0;
    4df2:	4981                	li	s3,0
    4df4:	bda5                	j	4c6c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
    4df6:	008b8913          	add	s2,s7,8
    4dfa:	4681                	li	a3,0
    4dfc:	4641                	li	a2,16
    4dfe:	000ba583          	lw	a1,0(s7)
    4e02:	855a                	mv	a0,s6
    4e04:	d75ff0ef          	jal	4b78 <printint>
        i += 1;
    4e08:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
    4e0a:	8bca                	mv	s7,s2
      state = 0;
    4e0c:	4981                	li	s3,0
        i += 1;
    4e0e:	bdb9                	j	4c6c <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
    4e10:	008b8d13          	add	s10,s7,8
    4e14:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    4e18:	03000593          	li	a1,48
    4e1c:	855a                	mv	a0,s6
    4e1e:	d3dff0ef          	jal	4b5a <putc>
  putc(fd, 'x');
    4e22:	07800593          	li	a1,120
    4e26:	855a                	mv	a0,s6
    4e28:	d33ff0ef          	jal	4b5a <putc>
    4e2c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    4e2e:	00002b97          	auipc	s7,0x2
    4e32:	652b8b93          	add	s7,s7,1618 # 7480 <digits>
    4e36:	03c9d793          	srl	a5,s3,0x3c
    4e3a:	97de                	add	a5,a5,s7
    4e3c:	0007c583          	lbu	a1,0(a5)
    4e40:	855a                	mv	a0,s6
    4e42:	d19ff0ef          	jal	4b5a <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    4e46:	0992                	sll	s3,s3,0x4
    4e48:	397d                	addw	s2,s2,-1
    4e4a:	fe0916e3          	bnez	s2,4e36 <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
    4e4e:	8bea                	mv	s7,s10
      state = 0;
    4e50:	4981                	li	s3,0
    4e52:	bd29                	j	4c6c <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
    4e54:	008b8993          	add	s3,s7,8
    4e58:	000bb903          	ld	s2,0(s7)
    4e5c:	00090f63          	beqz	s2,4e7a <vprintf+0x25a>
        for(; *s; s++)
    4e60:	00094583          	lbu	a1,0(s2)
    4e64:	c195                	beqz	a1,4e88 <vprintf+0x268>
          putc(fd, *s);
    4e66:	855a                	mv	a0,s6
    4e68:	cf3ff0ef          	jal	4b5a <putc>
        for(; *s; s++)
    4e6c:	0905                	add	s2,s2,1
    4e6e:	00094583          	lbu	a1,0(s2)
    4e72:	f9f5                	bnez	a1,4e66 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
    4e74:	8bce                	mv	s7,s3
      state = 0;
    4e76:	4981                	li	s3,0
    4e78:	bbd5                	j	4c6c <vprintf+0x4c>
          s = "(null)";
    4e7a:	00002917          	auipc	s2,0x2
    4e7e:	5fe90913          	add	s2,s2,1534 # 7478 <malloc+0x24f0>
        for(; *s; s++)
    4e82:	02800593          	li	a1,40
    4e86:	b7c5                	j	4e66 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
    4e88:	8bce                	mv	s7,s3
      state = 0;
    4e8a:	4981                	li	s3,0
    4e8c:	b3c5                	j	4c6c <vprintf+0x4c>
    }
  }
}
    4e8e:	60e6                	ld	ra,88(sp)
    4e90:	6446                	ld	s0,80(sp)
    4e92:	64a6                	ld	s1,72(sp)
    4e94:	6906                	ld	s2,64(sp)
    4e96:	79e2                	ld	s3,56(sp)
    4e98:	7a42                	ld	s4,48(sp)
    4e9a:	7aa2                	ld	s5,40(sp)
    4e9c:	7b02                	ld	s6,32(sp)
    4e9e:	6be2                	ld	s7,24(sp)
    4ea0:	6c42                	ld	s8,16(sp)
    4ea2:	6ca2                	ld	s9,8(sp)
    4ea4:	6d02                	ld	s10,0(sp)
    4ea6:	6125                	add	sp,sp,96
    4ea8:	8082                	ret

0000000000004eaa <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    4eaa:	715d                	add	sp,sp,-80
    4eac:	ec06                	sd	ra,24(sp)
    4eae:	e822                	sd	s0,16(sp)
    4eb0:	1000                	add	s0,sp,32
    4eb2:	e010                	sd	a2,0(s0)
    4eb4:	e414                	sd	a3,8(s0)
    4eb6:	e818                	sd	a4,16(s0)
    4eb8:	ec1c                	sd	a5,24(s0)
    4eba:	03043023          	sd	a6,32(s0)
    4ebe:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    4ec2:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    4ec6:	8622                	mv	a2,s0
    4ec8:	d59ff0ef          	jal	4c20 <vprintf>
}
    4ecc:	60e2                	ld	ra,24(sp)
    4ece:	6442                	ld	s0,16(sp)
    4ed0:	6161                	add	sp,sp,80
    4ed2:	8082                	ret

0000000000004ed4 <printf>:

void
printf(const char *fmt, ...)
{
    4ed4:	711d                	add	sp,sp,-96
    4ed6:	ec06                	sd	ra,24(sp)
    4ed8:	e822                	sd	s0,16(sp)
    4eda:	1000                	add	s0,sp,32
    4edc:	e40c                	sd	a1,8(s0)
    4ede:	e810                	sd	a2,16(s0)
    4ee0:	ec14                	sd	a3,24(s0)
    4ee2:	f018                	sd	a4,32(s0)
    4ee4:	f41c                	sd	a5,40(s0)
    4ee6:	03043823          	sd	a6,48(s0)
    4eea:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    4eee:	00840613          	add	a2,s0,8
    4ef2:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    4ef6:	85aa                	mv	a1,a0
    4ef8:	4505                	li	a0,1
    4efa:	d27ff0ef          	jal	4c20 <vprintf>
}
    4efe:	60e2                	ld	ra,24(sp)
    4f00:	6442                	ld	s0,16(sp)
    4f02:	6125                	add	sp,sp,96
    4f04:	8082                	ret

0000000000004f06 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    4f06:	1141                	add	sp,sp,-16
    4f08:	e422                	sd	s0,8(sp)
    4f0a:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
    4f0c:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    4f10:	00003797          	auipc	a5,0x3
    4f14:	5407b783          	ld	a5,1344(a5) # 8450 <freep>
    4f18:	a02d                	j	4f42 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
    4f1a:	4618                	lw	a4,8(a2)
    4f1c:	9f2d                	addw	a4,a4,a1
    4f1e:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    4f22:	6398                	ld	a4,0(a5)
    4f24:	6310                	ld	a2,0(a4)
    4f26:	a83d                	j	4f64 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
    4f28:	ff852703          	lw	a4,-8(a0)
    4f2c:	9f31                	addw	a4,a4,a2
    4f2e:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    4f30:	ff053683          	ld	a3,-16(a0)
    4f34:	a091                	j	4f78 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    4f36:	6398                	ld	a4,0(a5)
    4f38:	00e7e463          	bltu	a5,a4,4f40 <free+0x3a>
    4f3c:	00e6ea63          	bltu	a3,a4,4f50 <free+0x4a>
{
    4f40:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    4f42:	fed7fae3          	bgeu	a5,a3,4f36 <free+0x30>
    4f46:	6398                	ld	a4,0(a5)
    4f48:	00e6e463          	bltu	a3,a4,4f50 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    4f4c:	fee7eae3          	bltu	a5,a4,4f40 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
    4f50:	ff852583          	lw	a1,-8(a0)
    4f54:	6390                	ld	a2,0(a5)
    4f56:	02059813          	sll	a6,a1,0x20
    4f5a:	01c85713          	srl	a4,a6,0x1c
    4f5e:	9736                	add	a4,a4,a3
    4f60:	fae60de3          	beq	a2,a4,4f1a <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    4f64:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
    4f68:	4790                	lw	a2,8(a5)
    4f6a:	02061593          	sll	a1,a2,0x20
    4f6e:	01c5d713          	srl	a4,a1,0x1c
    4f72:	973e                	add	a4,a4,a5
    4f74:	fae68ae3          	beq	a3,a4,4f28 <free+0x22>
    p->s.ptr = bp->s.ptr;
    4f78:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    4f7a:	00003717          	auipc	a4,0x3
    4f7e:	4cf73b23          	sd	a5,1238(a4) # 8450 <freep>
}
    4f82:	6422                	ld	s0,8(sp)
    4f84:	0141                	add	sp,sp,16
    4f86:	8082                	ret

0000000000004f88 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    4f88:	7139                	add	sp,sp,-64
    4f8a:	fc06                	sd	ra,56(sp)
    4f8c:	f822                	sd	s0,48(sp)
    4f8e:	f426                	sd	s1,40(sp)
    4f90:	f04a                	sd	s2,32(sp)
    4f92:	ec4e                	sd	s3,24(sp)
    4f94:	e852                	sd	s4,16(sp)
    4f96:	e456                	sd	s5,8(sp)
    4f98:	e05a                	sd	s6,0(sp)
    4f9a:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    4f9c:	02051493          	sll	s1,a0,0x20
    4fa0:	9081                	srl	s1,s1,0x20
    4fa2:	04bd                	add	s1,s1,15
    4fa4:	8091                	srl	s1,s1,0x4
    4fa6:	0014899b          	addw	s3,s1,1
    4faa:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
    4fac:	00003517          	auipc	a0,0x3
    4fb0:	4a453503          	ld	a0,1188(a0) # 8450 <freep>
    4fb4:	c515                	beqz	a0,4fe0 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    4fb6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    4fb8:	4798                	lw	a4,8(a5)
    4fba:	02977f63          	bgeu	a4,s1,4ff8 <malloc+0x70>
  if(nu < 4096)
    4fbe:	8a4e                	mv	s4,s3
    4fc0:	0009871b          	sext.w	a4,s3
    4fc4:	6685                	lui	a3,0x1
    4fc6:	00d77363          	bgeu	a4,a3,4fcc <malloc+0x44>
    4fca:	6a05                	lui	s4,0x1
    4fcc:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    4fd0:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    4fd4:	00003917          	auipc	s2,0x3
    4fd8:	47c90913          	add	s2,s2,1148 # 8450 <freep>
  if(p == (char*)-1)
    4fdc:	5afd                	li	s5,-1
    4fde:	a885                	j	504e <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
    4fe0:	0000a797          	auipc	a5,0xa
    4fe4:	cb078793          	add	a5,a5,-848 # ec90 <base>
    4fe8:	00003717          	auipc	a4,0x3
    4fec:	46f73423          	sd	a5,1128(a4) # 8450 <freep>
    4ff0:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    4ff2:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
    4ff6:	b7e1                	j	4fbe <malloc+0x36>
      if(p->s.size == nunits)
    4ff8:	02e48c63          	beq	s1,a4,5030 <malloc+0xa8>
        p->s.size -= nunits;
    4ffc:	4137073b          	subw	a4,a4,s3
    5000:	c798                	sw	a4,8(a5)
        p += p->s.size;
    5002:	02071693          	sll	a3,a4,0x20
    5006:	01c6d713          	srl	a4,a3,0x1c
    500a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    500c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    5010:	00003717          	auipc	a4,0x3
    5014:	44a73023          	sd	a0,1088(a4) # 8450 <freep>
      return (void*)(p + 1);
    5018:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
    501c:	70e2                	ld	ra,56(sp)
    501e:	7442                	ld	s0,48(sp)
    5020:	74a2                	ld	s1,40(sp)
    5022:	7902                	ld	s2,32(sp)
    5024:	69e2                	ld	s3,24(sp)
    5026:	6a42                	ld	s4,16(sp)
    5028:	6aa2                	ld	s5,8(sp)
    502a:	6b02                	ld	s6,0(sp)
    502c:	6121                	add	sp,sp,64
    502e:	8082                	ret
        prevp->s.ptr = p->s.ptr;
    5030:	6398                	ld	a4,0(a5)
    5032:	e118                	sd	a4,0(a0)
    5034:	bff1                	j	5010 <malloc+0x88>
  hp->s.size = nu;
    5036:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    503a:	0541                	add	a0,a0,16
    503c:	ecbff0ef          	jal	4f06 <free>
  return freep;
    5040:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
    5044:	dd61                	beqz	a0,501c <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    5046:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    5048:	4798                	lw	a4,8(a5)
    504a:	fa9777e3          	bgeu	a4,s1,4ff8 <malloc+0x70>
    if(p == freep)
    504e:	00093703          	ld	a4,0(s2)
    5052:	853e                	mv	a0,a5
    5054:	fef719e3          	bne	a4,a5,5046 <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
    5058:	8552                	mv	a0,s4
    505a:	ae9ff0ef          	jal	4b42 <sbrk>
  if(p == (char*)-1)
    505e:	fd551ce3          	bne	a0,s5,5036 <malloc+0xae>
        return 0;
    5062:	4501                	li	a0,0
    5064:	bf65                	j	501c <malloc+0x94>
