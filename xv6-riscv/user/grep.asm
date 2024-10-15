
user/_grep:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <matchstar>:
  return 0;
}

// matchstar: search for c*re at beginning of text
int matchstar(int c, char *re, char *text)
{
   0:	7179                	add	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	e052                	sd	s4,0(sp)
   e:	1800                	add	s0,sp,48
  10:	892a                	mv	s2,a0
  12:	89ae                	mv	s3,a1
  14:	84b2                	mv	s1,a2
  do{  // a * matches zero or more instances
    if(matchhere(re, text))
      return 1;
  }while(*text!='\0' && (*text++==c || c=='.'));
  16:	02e00a13          	li	s4,46
    if(matchhere(re, text))
  1a:	85a6                	mv	a1,s1
  1c:	854e                	mv	a0,s3
  1e:	02c000ef          	jal	4a <matchhere>
  22:	e919                	bnez	a0,38 <matchstar+0x38>
  }while(*text!='\0' && (*text++==c || c=='.'));
  24:	0004c783          	lbu	a5,0(s1)
  28:	cb89                	beqz	a5,3a <matchstar+0x3a>
  2a:	0485                	add	s1,s1,1
  2c:	2781                	sext.w	a5,a5
  2e:	ff2786e3          	beq	a5,s2,1a <matchstar+0x1a>
  32:	ff4904e3          	beq	s2,s4,1a <matchstar+0x1a>
  36:	a011                	j	3a <matchstar+0x3a>
      return 1;
  38:	4505                	li	a0,1
  return 0;
}
  3a:	70a2                	ld	ra,40(sp)
  3c:	7402                	ld	s0,32(sp)
  3e:	64e2                	ld	s1,24(sp)
  40:	6942                	ld	s2,16(sp)
  42:	69a2                	ld	s3,8(sp)
  44:	6a02                	ld	s4,0(sp)
  46:	6145                	add	sp,sp,48
  48:	8082                	ret

000000000000004a <matchhere>:
  if(re[0] == '\0')
  4a:	00054703          	lbu	a4,0(a0)
  4e:	c73d                	beqz	a4,bc <matchhere+0x72>
{
  50:	1141                	add	sp,sp,-16
  52:	e406                	sd	ra,8(sp)
  54:	e022                	sd	s0,0(sp)
  56:	0800                	add	s0,sp,16
  58:	87aa                	mv	a5,a0
  if(re[1] == '*')
  5a:	00154683          	lbu	a3,1(a0)
  5e:	02a00613          	li	a2,42
  62:	02c68563          	beq	a3,a2,8c <matchhere+0x42>
  if(re[0] == '$' && re[1] == '\0')
  66:	02400613          	li	a2,36
  6a:	02c70863          	beq	a4,a2,9a <matchhere+0x50>
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  6e:	0005c683          	lbu	a3,0(a1)
  return 0;
  72:	4501                	li	a0,0
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  74:	ca81                	beqz	a3,84 <matchhere+0x3a>
  76:	02e00613          	li	a2,46
  7a:	02c70b63          	beq	a4,a2,b0 <matchhere+0x66>
  return 0;
  7e:	4501                	li	a0,0
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  80:	02d70863          	beq	a4,a3,b0 <matchhere+0x66>
}
  84:	60a2                	ld	ra,8(sp)
  86:	6402                	ld	s0,0(sp)
  88:	0141                	add	sp,sp,16
  8a:	8082                	ret
    return matchstar(re[0], re+2, text);
  8c:	862e                	mv	a2,a1
  8e:	00250593          	add	a1,a0,2
  92:	853a                	mv	a0,a4
  94:	f6dff0ef          	jal	0 <matchstar>
  98:	b7f5                	j	84 <matchhere+0x3a>
  if(re[0] == '$' && re[1] == '\0')
  9a:	c691                	beqz	a3,a6 <matchhere+0x5c>
  if(*text!='\0' && (re[0]=='.' || re[0]==*text))
  9c:	0005c683          	lbu	a3,0(a1)
  a0:	fef9                	bnez	a3,7e <matchhere+0x34>
  return 0;
  a2:	4501                	li	a0,0
  a4:	b7c5                	j	84 <matchhere+0x3a>
    return *text == '\0';
  a6:	0005c503          	lbu	a0,0(a1)
  aa:	00153513          	seqz	a0,a0
  ae:	bfd9                	j	84 <matchhere+0x3a>
    return matchhere(re+1, text+1);
  b0:	0585                	add	a1,a1,1
  b2:	00178513          	add	a0,a5,1
  b6:	f95ff0ef          	jal	4a <matchhere>
  ba:	b7e9                	j	84 <matchhere+0x3a>
    return 1;
  bc:	4505                	li	a0,1
}
  be:	8082                	ret

00000000000000c0 <match>:
{
  c0:	1101                	add	sp,sp,-32
  c2:	ec06                	sd	ra,24(sp)
  c4:	e822                	sd	s0,16(sp)
  c6:	e426                	sd	s1,8(sp)
  c8:	e04a                	sd	s2,0(sp)
  ca:	1000                	add	s0,sp,32
  cc:	892a                	mv	s2,a0
  ce:	84ae                	mv	s1,a1
  if(re[0] == '^')
  d0:	00054703          	lbu	a4,0(a0)
  d4:	05e00793          	li	a5,94
  d8:	00f70c63          	beq	a4,a5,f0 <match+0x30>
    if(matchhere(re, text))
  dc:	85a6                	mv	a1,s1
  de:	854a                	mv	a0,s2
  e0:	f6bff0ef          	jal	4a <matchhere>
  e4:	e911                	bnez	a0,f8 <match+0x38>
  }while(*text++ != '\0');
  e6:	0485                	add	s1,s1,1
  e8:	fff4c783          	lbu	a5,-1(s1)
  ec:	fbe5                	bnez	a5,dc <match+0x1c>
  ee:	a031                	j	fa <match+0x3a>
    return matchhere(re+1, text);
  f0:	0505                	add	a0,a0,1
  f2:	f59ff0ef          	jal	4a <matchhere>
  f6:	a011                	j	fa <match+0x3a>
      return 1;
  f8:	4505                	li	a0,1
}
  fa:	60e2                	ld	ra,24(sp)
  fc:	6442                	ld	s0,16(sp)
  fe:	64a2                	ld	s1,8(sp)
 100:	6902                	ld	s2,0(sp)
 102:	6105                	add	sp,sp,32
 104:	8082                	ret

0000000000000106 <grep>:
{
 106:	715d                	add	sp,sp,-80
 108:	e486                	sd	ra,72(sp)
 10a:	e0a2                	sd	s0,64(sp)
 10c:	fc26                	sd	s1,56(sp)
 10e:	f84a                	sd	s2,48(sp)
 110:	f44e                	sd	s3,40(sp)
 112:	f052                	sd	s4,32(sp)
 114:	ec56                	sd	s5,24(sp)
 116:	e85a                	sd	s6,16(sp)
 118:	e45e                	sd	s7,8(sp)
 11a:	e062                	sd	s8,0(sp)
 11c:	0880                	add	s0,sp,80
 11e:	89aa                	mv	s3,a0
 120:	8b2e                	mv	s6,a1
  m = 0;
 122:	4a01                	li	s4,0
  while((n = read(fd, buf+m, sizeof(buf)-m-1)) > 0){
 124:	3ff00b93          	li	s7,1023
 128:	00001a97          	auipc	s5,0x1
 12c:	ee8a8a93          	add	s5,s5,-280 # 1010 <buf>
 130:	a835                	j	16c <grep+0x66>
      p = q+1;
 132:	00148913          	add	s2,s1,1
    while((q = strchr(p, '\n')) != 0){
 136:	45a9                	li	a1,10
 138:	854a                	mv	a0,s2
 13a:	1c6000ef          	jal	300 <strchr>
 13e:	84aa                	mv	s1,a0
 140:	c505                	beqz	a0,168 <grep+0x62>
      *q = 0;
 142:	00048023          	sb	zero,0(s1)
      if(match(pattern, p)){
 146:	85ca                	mv	a1,s2
 148:	854e                	mv	a0,s3
 14a:	f77ff0ef          	jal	c0 <match>
 14e:	d175                	beqz	a0,132 <grep+0x2c>
        *q = '\n';
 150:	47a9                	li	a5,10
 152:	00f48023          	sb	a5,0(s1)
        write(1, p, q+1 - p);
 156:	00148613          	add	a2,s1,1
 15a:	4126063b          	subw	a2,a2,s2
 15e:	85ca                	mv	a1,s2
 160:	4505                	li	a0,1
 162:	432000ef          	jal	594 <write>
 166:	b7f1                	j	132 <grep+0x2c>
    if(m > 0){
 168:	03404563          	bgtz	s4,192 <grep+0x8c>
  while((n = read(fd, buf+m, sizeof(buf)-m-1)) > 0){
 16c:	414b863b          	subw	a2,s7,s4
 170:	014a85b3          	add	a1,s5,s4
 174:	855a                	mv	a0,s6
 176:	416000ef          	jal	58c <read>
 17a:	02a05963          	blez	a0,1ac <grep+0xa6>
    m += n;
 17e:	00aa0c3b          	addw	s8,s4,a0
 182:	000c0a1b          	sext.w	s4,s8
    buf[m] = '\0';
 186:	014a87b3          	add	a5,s5,s4
 18a:	00078023          	sb	zero,0(a5)
    p = buf;
 18e:	8956                	mv	s2,s5
    while((q = strchr(p, '\n')) != 0){
 190:	b75d                	j	136 <grep+0x30>
      m -= p - buf;
 192:	00001517          	auipc	a0,0x1
 196:	e7e50513          	add	a0,a0,-386 # 1010 <buf>
 19a:	40a90a33          	sub	s4,s2,a0
 19e:	414c0a3b          	subw	s4,s8,s4
      memmove(buf, p, m);
 1a2:	8652                	mv	a2,s4
 1a4:	85ca                	mv	a1,s2
 1a6:	320000ef          	jal	4c6 <memmove>
 1aa:	b7c9                	j	16c <grep+0x66>
}
 1ac:	60a6                	ld	ra,72(sp)
 1ae:	6406                	ld	s0,64(sp)
 1b0:	74e2                	ld	s1,56(sp)
 1b2:	7942                	ld	s2,48(sp)
 1b4:	79a2                	ld	s3,40(sp)
 1b6:	7a02                	ld	s4,32(sp)
 1b8:	6ae2                	ld	s5,24(sp)
 1ba:	6b42                	ld	s6,16(sp)
 1bc:	6ba2                	ld	s7,8(sp)
 1be:	6c02                	ld	s8,0(sp)
 1c0:	6161                	add	sp,sp,80
 1c2:	8082                	ret

00000000000001c4 <main>:
{
 1c4:	7179                	add	sp,sp,-48
 1c6:	f406                	sd	ra,40(sp)
 1c8:	f022                	sd	s0,32(sp)
 1ca:	ec26                	sd	s1,24(sp)
 1cc:	e84a                	sd	s2,16(sp)
 1ce:	e44e                	sd	s3,8(sp)
 1d0:	e052                	sd	s4,0(sp)
 1d2:	1800                	add	s0,sp,48
  if(argc <= 1){
 1d4:	4785                	li	a5,1
 1d6:	04a7d663          	bge	a5,a0,222 <main+0x5e>
  pattern = argv[1];
 1da:	0085ba03          	ld	s4,8(a1)
  if(argc <= 2){
 1de:	4789                	li	a5,2
 1e0:	04a7db63          	bge	a5,a0,236 <main+0x72>
 1e4:	01058913          	add	s2,a1,16
 1e8:	ffd5099b          	addw	s3,a0,-3
 1ec:	02099793          	sll	a5,s3,0x20
 1f0:	01d7d993          	srl	s3,a5,0x1d
 1f4:	05e1                	add	a1,a1,24
 1f6:	99ae                	add	s3,s3,a1
    if((fd = open(argv[i], O_RDONLY)) < 0){
 1f8:	4581                	li	a1,0
 1fa:	00093503          	ld	a0,0(s2)
 1fe:	3b6000ef          	jal	5b4 <open>
 202:	84aa                	mv	s1,a0
 204:	04054063          	bltz	a0,244 <main+0x80>
    grep(pattern, fd);
 208:	85aa                	mv	a1,a0
 20a:	8552                	mv	a0,s4
 20c:	efbff0ef          	jal	106 <grep>
    close(fd);
 210:	8526                	mv	a0,s1
 212:	38a000ef          	jal	59c <close>
  for(i = 2; i < argc; i++){
 216:	0921                	add	s2,s2,8
 218:	ff3910e3          	bne	s2,s3,1f8 <main+0x34>
  exit(0);
 21c:	4501                	li	a0,0
 21e:	356000ef          	jal	574 <exit>
    fprintf(2, "usage: grep pattern [file ...]\n");
 222:	00001597          	auipc	a1,0x1
 226:	8fe58593          	add	a1,a1,-1794 # b20 <malloc+0xde>
 22a:	4509                	li	a0,2
 22c:	738000ef          	jal	964 <fprintf>
    exit(1);
 230:	4505                	li	a0,1
 232:	342000ef          	jal	574 <exit>
    grep(pattern, 0);
 236:	4581                	li	a1,0
 238:	8552                	mv	a0,s4
 23a:	ecdff0ef          	jal	106 <grep>
    exit(0);
 23e:	4501                	li	a0,0
 240:	334000ef          	jal	574 <exit>
      printf("grep: cannot open %s\n", argv[i]);
 244:	00093583          	ld	a1,0(s2)
 248:	00001517          	auipc	a0,0x1
 24c:	8f850513          	add	a0,a0,-1800 # b40 <malloc+0xfe>
 250:	73e000ef          	jal	98e <printf>
      exit(1);
 254:	4505                	li	a0,1
 256:	31e000ef          	jal	574 <exit>

000000000000025a <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
 25a:	1141                	add	sp,sp,-16
 25c:	e406                	sd	ra,8(sp)
 25e:	e022                	sd	s0,0(sp)
 260:	0800                	add	s0,sp,16
  extern int main();
  main();
 262:	f63ff0ef          	jal	1c4 <main>
  exit(0);
 266:	4501                	li	a0,0
 268:	30c000ef          	jal	574 <exit>

000000000000026c <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 26c:	1141                	add	sp,sp,-16
 26e:	e422                	sd	s0,8(sp)
 270:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 272:	87aa                	mv	a5,a0
 274:	0585                	add	a1,a1,1
 276:	0785                	add	a5,a5,1
 278:	fff5c703          	lbu	a4,-1(a1)
 27c:	fee78fa3          	sb	a4,-1(a5)
 280:	fb75                	bnez	a4,274 <strcpy+0x8>
    ;
  return os;
}
 282:	6422                	ld	s0,8(sp)
 284:	0141                	add	sp,sp,16
 286:	8082                	ret

0000000000000288 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 288:	1141                	add	sp,sp,-16
 28a:	e422                	sd	s0,8(sp)
 28c:	0800                	add	s0,sp,16
  while(*p && *p == *q)
 28e:	00054783          	lbu	a5,0(a0)
 292:	cb91                	beqz	a5,2a6 <strcmp+0x1e>
 294:	0005c703          	lbu	a4,0(a1)
 298:	00f71763          	bne	a4,a5,2a6 <strcmp+0x1e>
    p++, q++;
 29c:	0505                	add	a0,a0,1
 29e:	0585                	add	a1,a1,1
  while(*p && *p == *q)
 2a0:	00054783          	lbu	a5,0(a0)
 2a4:	fbe5                	bnez	a5,294 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 2a6:	0005c503          	lbu	a0,0(a1)
}
 2aa:	40a7853b          	subw	a0,a5,a0
 2ae:	6422                	ld	s0,8(sp)
 2b0:	0141                	add	sp,sp,16
 2b2:	8082                	ret

00000000000002b4 <strlen>:

uint
strlen(const char *s)
{
 2b4:	1141                	add	sp,sp,-16
 2b6:	e422                	sd	s0,8(sp)
 2b8:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 2ba:	00054783          	lbu	a5,0(a0)
 2be:	cf91                	beqz	a5,2da <strlen+0x26>
 2c0:	0505                	add	a0,a0,1
 2c2:	87aa                	mv	a5,a0
 2c4:	86be                	mv	a3,a5
 2c6:	0785                	add	a5,a5,1
 2c8:	fff7c703          	lbu	a4,-1(a5)
 2cc:	ff65                	bnez	a4,2c4 <strlen+0x10>
 2ce:	40a6853b          	subw	a0,a3,a0
 2d2:	2505                	addw	a0,a0,1
    ;
  return n;
}
 2d4:	6422                	ld	s0,8(sp)
 2d6:	0141                	add	sp,sp,16
 2d8:	8082                	ret
  for(n = 0; s[n]; n++)
 2da:	4501                	li	a0,0
 2dc:	bfe5                	j	2d4 <strlen+0x20>

00000000000002de <memset>:

void*
memset(void *dst, int c, uint n)
{
 2de:	1141                	add	sp,sp,-16
 2e0:	e422                	sd	s0,8(sp)
 2e2:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2e4:	ca19                	beqz	a2,2fa <memset+0x1c>
 2e6:	87aa                	mv	a5,a0
 2e8:	1602                	sll	a2,a2,0x20
 2ea:	9201                	srl	a2,a2,0x20
 2ec:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2f0:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2f4:	0785                	add	a5,a5,1
 2f6:	fee79de3          	bne	a5,a4,2f0 <memset+0x12>
  }
  return dst;
}
 2fa:	6422                	ld	s0,8(sp)
 2fc:	0141                	add	sp,sp,16
 2fe:	8082                	ret

0000000000000300 <strchr>:

char*
strchr(const char *s, char c)
{
 300:	1141                	add	sp,sp,-16
 302:	e422                	sd	s0,8(sp)
 304:	0800                	add	s0,sp,16
  for(; *s; s++)
 306:	00054783          	lbu	a5,0(a0)
 30a:	cb99                	beqz	a5,320 <strchr+0x20>
    if(*s == c)
 30c:	00f58763          	beq	a1,a5,31a <strchr+0x1a>
  for(; *s; s++)
 310:	0505                	add	a0,a0,1
 312:	00054783          	lbu	a5,0(a0)
 316:	fbfd                	bnez	a5,30c <strchr+0xc>
      return (char*)s;
  return 0;
 318:	4501                	li	a0,0
}
 31a:	6422                	ld	s0,8(sp)
 31c:	0141                	add	sp,sp,16
 31e:	8082                	ret
  return 0;
 320:	4501                	li	a0,0
 322:	bfe5                	j	31a <strchr+0x1a>

0000000000000324 <gets>:

char*
gets(char *buf, int max)
{
 324:	711d                	add	sp,sp,-96
 326:	ec86                	sd	ra,88(sp)
 328:	e8a2                	sd	s0,80(sp)
 32a:	e4a6                	sd	s1,72(sp)
 32c:	e0ca                	sd	s2,64(sp)
 32e:	fc4e                	sd	s3,56(sp)
 330:	f852                	sd	s4,48(sp)
 332:	f456                	sd	s5,40(sp)
 334:	f05a                	sd	s6,32(sp)
 336:	ec5e                	sd	s7,24(sp)
 338:	1080                	add	s0,sp,96
 33a:	8baa                	mv	s7,a0
 33c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 33e:	892a                	mv	s2,a0
 340:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 342:	4aa9                	li	s5,10
 344:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
 346:	89a6                	mv	s3,s1
 348:	2485                	addw	s1,s1,1
 34a:	0344d663          	bge	s1,s4,376 <gets+0x52>
    cc = read(0, &c, 1);
 34e:	4605                	li	a2,1
 350:	faf40593          	add	a1,s0,-81
 354:	4501                	li	a0,0
 356:	236000ef          	jal	58c <read>
    if(cc < 1)
 35a:	00a05e63          	blez	a0,376 <gets+0x52>
    buf[i++] = c;
 35e:	faf44783          	lbu	a5,-81(s0)
 362:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 366:	01578763          	beq	a5,s5,374 <gets+0x50>
 36a:	0905                	add	s2,s2,1
 36c:	fd679de3          	bne	a5,s6,346 <gets+0x22>
  for(i=0; i+1 < max; ){
 370:	89a6                	mv	s3,s1
 372:	a011                	j	376 <gets+0x52>
 374:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 376:	99de                	add	s3,s3,s7
 378:	00098023          	sb	zero,0(s3)
  return buf;
}
 37c:	855e                	mv	a0,s7
 37e:	60e6                	ld	ra,88(sp)
 380:	6446                	ld	s0,80(sp)
 382:	64a6                	ld	s1,72(sp)
 384:	6906                	ld	s2,64(sp)
 386:	79e2                	ld	s3,56(sp)
 388:	7a42                	ld	s4,48(sp)
 38a:	7aa2                	ld	s5,40(sp)
 38c:	7b02                	ld	s6,32(sp)
 38e:	6be2                	ld	s7,24(sp)
 390:	6125                	add	sp,sp,96
 392:	8082                	ret

0000000000000394 <stat>:

int
stat(const char *n, struct stat *st)
{
 394:	1101                	add	sp,sp,-32
 396:	ec06                	sd	ra,24(sp)
 398:	e822                	sd	s0,16(sp)
 39a:	e426                	sd	s1,8(sp)
 39c:	e04a                	sd	s2,0(sp)
 39e:	1000                	add	s0,sp,32
 3a0:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 3a2:	4581                	li	a1,0
 3a4:	210000ef          	jal	5b4 <open>
  if(fd < 0)
 3a8:	02054163          	bltz	a0,3ca <stat+0x36>
 3ac:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 3ae:	85ca                	mv	a1,s2
 3b0:	21c000ef          	jal	5cc <fstat>
 3b4:	892a                	mv	s2,a0
  close(fd);
 3b6:	8526                	mv	a0,s1
 3b8:	1e4000ef          	jal	59c <close>
  return r;
}
 3bc:	854a                	mv	a0,s2
 3be:	60e2                	ld	ra,24(sp)
 3c0:	6442                	ld	s0,16(sp)
 3c2:	64a2                	ld	s1,8(sp)
 3c4:	6902                	ld	s2,0(sp)
 3c6:	6105                	add	sp,sp,32
 3c8:	8082                	ret
    return -1;
 3ca:	597d                	li	s2,-1
 3cc:	bfc5                	j	3bc <stat+0x28>

00000000000003ce <atoi>:

int
atoi(const char *s)
{
 3ce:	1141                	add	sp,sp,-16
 3d0:	e422                	sd	s0,8(sp)
 3d2:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 3d4:	00054683          	lbu	a3,0(a0)
 3d8:	fd06879b          	addw	a5,a3,-48
 3dc:	0ff7f793          	zext.b	a5,a5
 3e0:	4625                	li	a2,9
 3e2:	02f66863          	bltu	a2,a5,412 <atoi+0x44>
 3e6:	872a                	mv	a4,a0
  n = 0;
 3e8:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 3ea:	0705                	add	a4,a4,1
 3ec:	0025179b          	sllw	a5,a0,0x2
 3f0:	9fa9                	addw	a5,a5,a0
 3f2:	0017979b          	sllw	a5,a5,0x1
 3f6:	9fb5                	addw	a5,a5,a3
 3f8:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 3fc:	00074683          	lbu	a3,0(a4)
 400:	fd06879b          	addw	a5,a3,-48
 404:	0ff7f793          	zext.b	a5,a5
 408:	fef671e3          	bgeu	a2,a5,3ea <atoi+0x1c>
  return n;
}
 40c:	6422                	ld	s0,8(sp)
 40e:	0141                	add	sp,sp,16
 410:	8082                	ret
  n = 0;
 412:	4501                	li	a0,0
 414:	bfe5                	j	40c <atoi+0x3e>

0000000000000416 <itoa>:

char * itoa(int num) {
 416:	1141                	add	sp,sp,-16
 418:	e422                	sd	s0,8(sp)
 41a:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
 41c:	cd35                	beqz	a0,498 <itoa+0x82>
 41e:	00001617          	auipc	a2,0x1
 422:	ff260613          	add	a2,a2,-14 # 1410 <str.0>
 426:	85b2                	mv	a1,a2
 428:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
 42a:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
 42c:	4829                	li	a6,10
 42e:	88be                	mv	a7,a5
 430:	2785                	addw	a5,a5,1
 432:	030766bb          	remw	a3,a4,a6
 436:	0306869b          	addw	a3,a3,48
 43a:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
 43e:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
 442:	0585                	add	a1,a1,1
 444:	f76d                	bnez	a4,42e <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
 446:	06054463          	bltz	a0,4ae <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
 44a:	00001717          	auipc	a4,0x1
 44e:	fc670713          	add	a4,a4,-58 # 1410 <str.0>
 452:	973e                	add	a4,a4,a5
 454:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
 458:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
 45c:	02b05763          	blez	a1,48a <itoa+0x74>
 460:	86ba                	mv	a3,a4
 462:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
 466:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
 46a:	fff6c503          	lbu	a0,-1(a3)
 46e:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
 472:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
 476:	fff5879b          	addw	a5,a1,-1
 47a:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
 47e:	0605                	add	a2,a2,1
 480:	16fd                	add	a3,a3,-1
 482:	40f707bb          	subw	a5,a4,a5
 486:	feb7c0e3          	blt	a5,a1,466 <itoa+0x50>
	}
	return str;
}
 48a:	00001517          	auipc	a0,0x1
 48e:	f8650513          	add	a0,a0,-122 # 1410 <str.0>
 492:	6422                	ld	s0,8(sp)
 494:	0141                	add	sp,sp,16
 496:	8082                	ret
		str[i++] = '0'; // set string to "0"
 498:	00001797          	auipc	a5,0x1
 49c:	f7878793          	add	a5,a5,-136 # 1410 <str.0>
 4a0:	03000713          	li	a4,48
 4a4:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
 4a8:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
 4ac:	bff9                	j	48a <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
 4ae:	00001717          	auipc	a4,0x1
 4b2:	f6270713          	add	a4,a4,-158 # 1410 <str.0>
 4b6:	97ba                	add	a5,a5,a4
 4b8:	02d00713          	li	a4,45
 4bc:	00e78023          	sb	a4,0(a5)
 4c0:	0028879b          	addw	a5,a7,2
 4c4:	b759                	j	44a <itoa+0x34>

00000000000004c6 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 4c6:	1141                	add	sp,sp,-16
 4c8:	e422                	sd	s0,8(sp)
 4ca:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 4cc:	02b57463          	bgeu	a0,a1,4f4 <memmove+0x2e>
    while(n-- > 0)
 4d0:	00c05f63          	blez	a2,4ee <memmove+0x28>
 4d4:	1602                	sll	a2,a2,0x20
 4d6:	9201                	srl	a2,a2,0x20
 4d8:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 4dc:	872a                	mv	a4,a0
      *dst++ = *src++;
 4de:	0585                	add	a1,a1,1
 4e0:	0705                	add	a4,a4,1
 4e2:	fff5c683          	lbu	a3,-1(a1)
 4e6:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 4ea:	fee79ae3          	bne	a5,a4,4de <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 4ee:	6422                	ld	s0,8(sp)
 4f0:	0141                	add	sp,sp,16
 4f2:	8082                	ret
    dst += n;
 4f4:	00c50733          	add	a4,a0,a2
    src += n;
 4f8:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 4fa:	fec05ae3          	blez	a2,4ee <memmove+0x28>
 4fe:	fff6079b          	addw	a5,a2,-1
 502:	1782                	sll	a5,a5,0x20
 504:	9381                	srl	a5,a5,0x20
 506:	fff7c793          	not	a5,a5
 50a:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 50c:	15fd                	add	a1,a1,-1
 50e:	177d                	add	a4,a4,-1
 510:	0005c683          	lbu	a3,0(a1)
 514:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 518:	fee79ae3          	bne	a5,a4,50c <memmove+0x46>
 51c:	bfc9                	j	4ee <memmove+0x28>

000000000000051e <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 51e:	1141                	add	sp,sp,-16
 520:	e422                	sd	s0,8(sp)
 522:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 524:	ca05                	beqz	a2,554 <memcmp+0x36>
 526:	fff6069b          	addw	a3,a2,-1
 52a:	1682                	sll	a3,a3,0x20
 52c:	9281                	srl	a3,a3,0x20
 52e:	0685                	add	a3,a3,1
 530:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 532:	00054783          	lbu	a5,0(a0)
 536:	0005c703          	lbu	a4,0(a1)
 53a:	00e79863          	bne	a5,a4,54a <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 53e:	0505                	add	a0,a0,1
    p2++;
 540:	0585                	add	a1,a1,1
  while (n-- > 0) {
 542:	fed518e3          	bne	a0,a3,532 <memcmp+0x14>
  }
  return 0;
 546:	4501                	li	a0,0
 548:	a019                	j	54e <memcmp+0x30>
      return *p1 - *p2;
 54a:	40e7853b          	subw	a0,a5,a4
}
 54e:	6422                	ld	s0,8(sp)
 550:	0141                	add	sp,sp,16
 552:	8082                	ret
  return 0;
 554:	4501                	li	a0,0
 556:	bfe5                	j	54e <memcmp+0x30>

0000000000000558 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 558:	1141                	add	sp,sp,-16
 55a:	e406                	sd	ra,8(sp)
 55c:	e022                	sd	s0,0(sp)
 55e:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
 560:	f67ff0ef          	jal	4c6 <memmove>
}
 564:	60a2                	ld	ra,8(sp)
 566:	6402                	ld	s0,0(sp)
 568:	0141                	add	sp,sp,16
 56a:	8082                	ret

000000000000056c <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 56c:	4885                	li	a7,1
 ecall
 56e:	00000073          	ecall
 ret
 572:	8082                	ret

0000000000000574 <exit>:
.global exit
exit:
 li a7, SYS_exit
 574:	4889                	li	a7,2
 ecall
 576:	00000073          	ecall
 ret
 57a:	8082                	ret

000000000000057c <wait>:
.global wait
wait:
 li a7, SYS_wait
 57c:	488d                	li	a7,3
 ecall
 57e:	00000073          	ecall
 ret
 582:	8082                	ret

0000000000000584 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 584:	4891                	li	a7,4
 ecall
 586:	00000073          	ecall
 ret
 58a:	8082                	ret

000000000000058c <read>:
.global read
read:
 li a7, SYS_read
 58c:	4895                	li	a7,5
 ecall
 58e:	00000073          	ecall
 ret
 592:	8082                	ret

0000000000000594 <write>:
.global write
write:
 li a7, SYS_write
 594:	48c1                	li	a7,16
 ecall
 596:	00000073          	ecall
 ret
 59a:	8082                	ret

000000000000059c <close>:
.global close
close:
 li a7, SYS_close
 59c:	48d5                	li	a7,21
 ecall
 59e:	00000073          	ecall
 ret
 5a2:	8082                	ret

00000000000005a4 <kill>:
.global kill
kill:
 li a7, SYS_kill
 5a4:	4899                	li	a7,6
 ecall
 5a6:	00000073          	ecall
 ret
 5aa:	8082                	ret

00000000000005ac <exec>:
.global exec
exec:
 li a7, SYS_exec
 5ac:	489d                	li	a7,7
 ecall
 5ae:	00000073          	ecall
 ret
 5b2:	8082                	ret

00000000000005b4 <open>:
.global open
open:
 li a7, SYS_open
 5b4:	48bd                	li	a7,15
 ecall
 5b6:	00000073          	ecall
 ret
 5ba:	8082                	ret

00000000000005bc <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 5bc:	48c5                	li	a7,17
 ecall
 5be:	00000073          	ecall
 ret
 5c2:	8082                	ret

00000000000005c4 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 5c4:	48c9                	li	a7,18
 ecall
 5c6:	00000073          	ecall
 ret
 5ca:	8082                	ret

00000000000005cc <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 5cc:	48a1                	li	a7,8
 ecall
 5ce:	00000073          	ecall
 ret
 5d2:	8082                	ret

00000000000005d4 <link>:
.global link
link:
 li a7, SYS_link
 5d4:	48cd                	li	a7,19
 ecall
 5d6:	00000073          	ecall
 ret
 5da:	8082                	ret

00000000000005dc <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 5dc:	48d1                	li	a7,20
 ecall
 5de:	00000073          	ecall
 ret
 5e2:	8082                	ret

00000000000005e4 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 5e4:	48a5                	li	a7,9
 ecall
 5e6:	00000073          	ecall
 ret
 5ea:	8082                	ret

00000000000005ec <dup>:
.global dup
dup:
 li a7, SYS_dup
 5ec:	48a9                	li	a7,10
 ecall
 5ee:	00000073          	ecall
 ret
 5f2:	8082                	ret

00000000000005f4 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 5f4:	48ad                	li	a7,11
 ecall
 5f6:	00000073          	ecall
 ret
 5fa:	8082                	ret

00000000000005fc <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 5fc:	48b1                	li	a7,12
 ecall
 5fe:	00000073          	ecall
 ret
 602:	8082                	ret

0000000000000604 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 604:	48b5                	li	a7,13
 ecall
 606:	00000073          	ecall
 ret
 60a:	8082                	ret

000000000000060c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 60c:	48b9                	li	a7,14
 ecall
 60e:	00000073          	ecall
 ret
 612:	8082                	ret

0000000000000614 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 614:	1101                	add	sp,sp,-32
 616:	ec06                	sd	ra,24(sp)
 618:	e822                	sd	s0,16(sp)
 61a:	1000                	add	s0,sp,32
 61c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 620:	4605                	li	a2,1
 622:	fef40593          	add	a1,s0,-17
 626:	f6fff0ef          	jal	594 <write>
}
 62a:	60e2                	ld	ra,24(sp)
 62c:	6442                	ld	s0,16(sp)
 62e:	6105                	add	sp,sp,32
 630:	8082                	ret

0000000000000632 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 632:	7139                	add	sp,sp,-64
 634:	fc06                	sd	ra,56(sp)
 636:	f822                	sd	s0,48(sp)
 638:	f426                	sd	s1,40(sp)
 63a:	f04a                	sd	s2,32(sp)
 63c:	ec4e                	sd	s3,24(sp)
 63e:	0080                	add	s0,sp,64
 640:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 642:	c299                	beqz	a3,648 <printint+0x16>
 644:	0805c763          	bltz	a1,6d2 <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 648:	2581                	sext.w	a1,a1
  neg = 0;
 64a:	4881                	li	a7,0
 64c:	fc040693          	add	a3,s0,-64
  }

  i = 0;
 650:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 652:	2601                	sext.w	a2,a2
 654:	00000517          	auipc	a0,0x0
 658:	50c50513          	add	a0,a0,1292 # b60 <digits>
 65c:	883a                	mv	a6,a4
 65e:	2705                	addw	a4,a4,1
 660:	02c5f7bb          	remuw	a5,a1,a2
 664:	1782                	sll	a5,a5,0x20
 666:	9381                	srl	a5,a5,0x20
 668:	97aa                	add	a5,a5,a0
 66a:	0007c783          	lbu	a5,0(a5)
 66e:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 672:	0005879b          	sext.w	a5,a1
 676:	02c5d5bb          	divuw	a1,a1,a2
 67a:	0685                	add	a3,a3,1
 67c:	fec7f0e3          	bgeu	a5,a2,65c <printint+0x2a>
  if(neg)
 680:	00088c63          	beqz	a7,698 <printint+0x66>
    buf[i++] = '-';
 684:	fd070793          	add	a5,a4,-48
 688:	00878733          	add	a4,a5,s0
 68c:	02d00793          	li	a5,45
 690:	fef70823          	sb	a5,-16(a4)
 694:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
 698:	02e05663          	blez	a4,6c4 <printint+0x92>
 69c:	fc040793          	add	a5,s0,-64
 6a0:	00e78933          	add	s2,a5,a4
 6a4:	fff78993          	add	s3,a5,-1
 6a8:	99ba                	add	s3,s3,a4
 6aa:	377d                	addw	a4,a4,-1
 6ac:	1702                	sll	a4,a4,0x20
 6ae:	9301                	srl	a4,a4,0x20
 6b0:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 6b4:	fff94583          	lbu	a1,-1(s2)
 6b8:	8526                	mv	a0,s1
 6ba:	f5bff0ef          	jal	614 <putc>
  while(--i >= 0)
 6be:	197d                	add	s2,s2,-1
 6c0:	ff391ae3          	bne	s2,s3,6b4 <printint+0x82>
}
 6c4:	70e2                	ld	ra,56(sp)
 6c6:	7442                	ld	s0,48(sp)
 6c8:	74a2                	ld	s1,40(sp)
 6ca:	7902                	ld	s2,32(sp)
 6cc:	69e2                	ld	s3,24(sp)
 6ce:	6121                	add	sp,sp,64
 6d0:	8082                	ret
    x = -xx;
 6d2:	40b005bb          	negw	a1,a1
    neg = 1;
 6d6:	4885                	li	a7,1
    x = -xx;
 6d8:	bf95                	j	64c <printint+0x1a>

00000000000006da <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 6da:	711d                	add	sp,sp,-96
 6dc:	ec86                	sd	ra,88(sp)
 6de:	e8a2                	sd	s0,80(sp)
 6e0:	e4a6                	sd	s1,72(sp)
 6e2:	e0ca                	sd	s2,64(sp)
 6e4:	fc4e                	sd	s3,56(sp)
 6e6:	f852                	sd	s4,48(sp)
 6e8:	f456                	sd	s5,40(sp)
 6ea:	f05a                	sd	s6,32(sp)
 6ec:	ec5e                	sd	s7,24(sp)
 6ee:	e862                	sd	s8,16(sp)
 6f0:	e466                	sd	s9,8(sp)
 6f2:	e06a                	sd	s10,0(sp)
 6f4:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 6f6:	0005c903          	lbu	s2,0(a1)
 6fa:	24090763          	beqz	s2,948 <vprintf+0x26e>
 6fe:	8b2a                	mv	s6,a0
 700:	8a2e                	mv	s4,a1
 702:	8bb2                	mv	s7,a2
  state = 0;
 704:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 706:	4481                	li	s1,0
 708:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 70a:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 70e:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 712:	06c00c93          	li	s9,108
 716:	a005                	j	736 <vprintf+0x5c>
        putc(fd, c0);
 718:	85ca                	mv	a1,s2
 71a:	855a                	mv	a0,s6
 71c:	ef9ff0ef          	jal	614 <putc>
 720:	a019                	j	726 <vprintf+0x4c>
    } else if(state == '%'){
 722:	03598263          	beq	s3,s5,746 <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
 726:	2485                	addw	s1,s1,1
 728:	8726                	mv	a4,s1
 72a:	009a07b3          	add	a5,s4,s1
 72e:	0007c903          	lbu	s2,0(a5)
 732:	20090b63          	beqz	s2,948 <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
 736:	0009079b          	sext.w	a5,s2
    if(state == 0){
 73a:	fe0994e3          	bnez	s3,722 <vprintf+0x48>
      if(c0 == '%'){
 73e:	fd579de3          	bne	a5,s5,718 <vprintf+0x3e>
        state = '%';
 742:	89be                	mv	s3,a5
 744:	b7cd                	j	726 <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
 746:	c7c9                	beqz	a5,7d0 <vprintf+0xf6>
 748:	00ea06b3          	add	a3,s4,a4
 74c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 750:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
 752:	c681                	beqz	a3,75a <vprintf+0x80>
 754:	9752                	add	a4,a4,s4
 756:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
 75a:	03878f63          	beq	a5,s8,798 <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
 75e:	05978963          	beq	a5,s9,7b0 <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
 762:	07500713          	li	a4,117
 766:	0ee78363          	beq	a5,a4,84c <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
 76a:	07800713          	li	a4,120
 76e:	12e78563          	beq	a5,a4,898 <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
 772:	07000713          	li	a4,112
 776:	14e78a63          	beq	a5,a4,8ca <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
 77a:	07300713          	li	a4,115
 77e:	18e78863          	beq	a5,a4,90e <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
 782:	02500713          	li	a4,37
 786:	04e79563          	bne	a5,a4,7d0 <vprintf+0xf6>
        putc(fd, '%');
 78a:	02500593          	li	a1,37
 78e:	855a                	mv	a0,s6
 790:	e85ff0ef          	jal	614 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
 794:	4981                	li	s3,0
 796:	bf41                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
 798:	008b8913          	add	s2,s7,8
 79c:	4685                	li	a3,1
 79e:	4629                	li	a2,10
 7a0:	000ba583          	lw	a1,0(s7)
 7a4:	855a                	mv	a0,s6
 7a6:	e8dff0ef          	jal	632 <printint>
 7aa:	8bca                	mv	s7,s2
      state = 0;
 7ac:	4981                	li	s3,0
 7ae:	bfa5                	j	726 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
 7b0:	06400793          	li	a5,100
 7b4:	02f68963          	beq	a3,a5,7e6 <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 7b8:	06c00793          	li	a5,108
 7bc:	04f68263          	beq	a3,a5,800 <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
 7c0:	07500793          	li	a5,117
 7c4:	0af68063          	beq	a3,a5,864 <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
 7c8:	07800793          	li	a5,120
 7cc:	0ef68263          	beq	a3,a5,8b0 <vprintf+0x1d6>
        putc(fd, '%');
 7d0:	02500593          	li	a1,37
 7d4:	855a                	mv	a0,s6
 7d6:	e3fff0ef          	jal	614 <putc>
        putc(fd, c0);
 7da:	85ca                	mv	a1,s2
 7dc:	855a                	mv	a0,s6
 7de:	e37ff0ef          	jal	614 <putc>
      state = 0;
 7e2:	4981                	li	s3,0
 7e4:	b789                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 7e6:	008b8913          	add	s2,s7,8
 7ea:	4685                	li	a3,1
 7ec:	4629                	li	a2,10
 7ee:	000ba583          	lw	a1,0(s7)
 7f2:	855a                	mv	a0,s6
 7f4:	e3fff0ef          	jal	632 <printint>
        i += 1;
 7f8:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 7fa:	8bca                	mv	s7,s2
      state = 0;
 7fc:	4981                	li	s3,0
        i += 1;
 7fe:	b725                	j	726 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 800:	06400793          	li	a5,100
 804:	02f60763          	beq	a2,a5,832 <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 808:	07500793          	li	a5,117
 80c:	06f60963          	beq	a2,a5,87e <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 810:	07800793          	li	a5,120
 814:	faf61ee3          	bne	a2,a5,7d0 <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
 818:	008b8913          	add	s2,s7,8
 81c:	4681                	li	a3,0
 81e:	4641                	li	a2,16
 820:	000ba583          	lw	a1,0(s7)
 824:	855a                	mv	a0,s6
 826:	e0dff0ef          	jal	632 <printint>
        i += 2;
 82a:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 82c:	8bca                	mv	s7,s2
      state = 0;
 82e:	4981                	li	s3,0
        i += 2;
 830:	bddd                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 832:	008b8913          	add	s2,s7,8
 836:	4685                	li	a3,1
 838:	4629                	li	a2,10
 83a:	000ba583          	lw	a1,0(s7)
 83e:	855a                	mv	a0,s6
 840:	df3ff0ef          	jal	632 <printint>
        i += 2;
 844:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 846:	8bca                	mv	s7,s2
      state = 0;
 848:	4981                	li	s3,0
        i += 2;
 84a:	bdf1                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
 84c:	008b8913          	add	s2,s7,8
 850:	4681                	li	a3,0
 852:	4629                	li	a2,10
 854:	000ba583          	lw	a1,0(s7)
 858:	855a                	mv	a0,s6
 85a:	dd9ff0ef          	jal	632 <printint>
 85e:	8bca                	mv	s7,s2
      state = 0;
 860:	4981                	li	s3,0
 862:	b5d1                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 864:	008b8913          	add	s2,s7,8
 868:	4681                	li	a3,0
 86a:	4629                	li	a2,10
 86c:	000ba583          	lw	a1,0(s7)
 870:	855a                	mv	a0,s6
 872:	dc1ff0ef          	jal	632 <printint>
        i += 1;
 876:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 878:	8bca                	mv	s7,s2
      state = 0;
 87a:	4981                	li	s3,0
        i += 1;
 87c:	b56d                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 87e:	008b8913          	add	s2,s7,8
 882:	4681                	li	a3,0
 884:	4629                	li	a2,10
 886:	000ba583          	lw	a1,0(s7)
 88a:	855a                	mv	a0,s6
 88c:	da7ff0ef          	jal	632 <printint>
        i += 2;
 890:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 892:	8bca                	mv	s7,s2
      state = 0;
 894:	4981                	li	s3,0
        i += 2;
 896:	bd41                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
 898:	008b8913          	add	s2,s7,8
 89c:	4681                	li	a3,0
 89e:	4641                	li	a2,16
 8a0:	000ba583          	lw	a1,0(s7)
 8a4:	855a                	mv	a0,s6
 8a6:	d8dff0ef          	jal	632 <printint>
 8aa:	8bca                	mv	s7,s2
      state = 0;
 8ac:	4981                	li	s3,0
 8ae:	bda5                	j	726 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
 8b0:	008b8913          	add	s2,s7,8
 8b4:	4681                	li	a3,0
 8b6:	4641                	li	a2,16
 8b8:	000ba583          	lw	a1,0(s7)
 8bc:	855a                	mv	a0,s6
 8be:	d75ff0ef          	jal	632 <printint>
        i += 1;
 8c2:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 8c4:	8bca                	mv	s7,s2
      state = 0;
 8c6:	4981                	li	s3,0
        i += 1;
 8c8:	bdb9                	j	726 <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
 8ca:	008b8d13          	add	s10,s7,8
 8ce:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 8d2:	03000593          	li	a1,48
 8d6:	855a                	mv	a0,s6
 8d8:	d3dff0ef          	jal	614 <putc>
  putc(fd, 'x');
 8dc:	07800593          	li	a1,120
 8e0:	855a                	mv	a0,s6
 8e2:	d33ff0ef          	jal	614 <putc>
 8e6:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 8e8:	00000b97          	auipc	s7,0x0
 8ec:	278b8b93          	add	s7,s7,632 # b60 <digits>
 8f0:	03c9d793          	srl	a5,s3,0x3c
 8f4:	97de                	add	a5,a5,s7
 8f6:	0007c583          	lbu	a1,0(a5)
 8fa:	855a                	mv	a0,s6
 8fc:	d19ff0ef          	jal	614 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 900:	0992                	sll	s3,s3,0x4
 902:	397d                	addw	s2,s2,-1
 904:	fe0916e3          	bnez	s2,8f0 <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
 908:	8bea                	mv	s7,s10
      state = 0;
 90a:	4981                	li	s3,0
 90c:	bd29                	j	726 <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
 90e:	008b8993          	add	s3,s7,8
 912:	000bb903          	ld	s2,0(s7)
 916:	00090f63          	beqz	s2,934 <vprintf+0x25a>
        for(; *s; s++)
 91a:	00094583          	lbu	a1,0(s2)
 91e:	c195                	beqz	a1,942 <vprintf+0x268>
          putc(fd, *s);
 920:	855a                	mv	a0,s6
 922:	cf3ff0ef          	jal	614 <putc>
        for(; *s; s++)
 926:	0905                	add	s2,s2,1
 928:	00094583          	lbu	a1,0(s2)
 92c:	f9f5                	bnez	a1,920 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 92e:	8bce                	mv	s7,s3
      state = 0;
 930:	4981                	li	s3,0
 932:	bbd5                	j	726 <vprintf+0x4c>
          s = "(null)";
 934:	00000917          	auipc	s2,0x0
 938:	22490913          	add	s2,s2,548 # b58 <malloc+0x116>
        for(; *s; s++)
 93c:	02800593          	li	a1,40
 940:	b7c5                	j	920 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 942:	8bce                	mv	s7,s3
      state = 0;
 944:	4981                	li	s3,0
 946:	b3c5                	j	726 <vprintf+0x4c>
    }
  }
}
 948:	60e6                	ld	ra,88(sp)
 94a:	6446                	ld	s0,80(sp)
 94c:	64a6                	ld	s1,72(sp)
 94e:	6906                	ld	s2,64(sp)
 950:	79e2                	ld	s3,56(sp)
 952:	7a42                	ld	s4,48(sp)
 954:	7aa2                	ld	s5,40(sp)
 956:	7b02                	ld	s6,32(sp)
 958:	6be2                	ld	s7,24(sp)
 95a:	6c42                	ld	s8,16(sp)
 95c:	6ca2                	ld	s9,8(sp)
 95e:	6d02                	ld	s10,0(sp)
 960:	6125                	add	sp,sp,96
 962:	8082                	ret

0000000000000964 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 964:	715d                	add	sp,sp,-80
 966:	ec06                	sd	ra,24(sp)
 968:	e822                	sd	s0,16(sp)
 96a:	1000                	add	s0,sp,32
 96c:	e010                	sd	a2,0(s0)
 96e:	e414                	sd	a3,8(s0)
 970:	e818                	sd	a4,16(s0)
 972:	ec1c                	sd	a5,24(s0)
 974:	03043023          	sd	a6,32(s0)
 978:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 97c:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 980:	8622                	mv	a2,s0
 982:	d59ff0ef          	jal	6da <vprintf>
}
 986:	60e2                	ld	ra,24(sp)
 988:	6442                	ld	s0,16(sp)
 98a:	6161                	add	sp,sp,80
 98c:	8082                	ret

000000000000098e <printf>:

void
printf(const char *fmt, ...)
{
 98e:	711d                	add	sp,sp,-96
 990:	ec06                	sd	ra,24(sp)
 992:	e822                	sd	s0,16(sp)
 994:	1000                	add	s0,sp,32
 996:	e40c                	sd	a1,8(s0)
 998:	e810                	sd	a2,16(s0)
 99a:	ec14                	sd	a3,24(s0)
 99c:	f018                	sd	a4,32(s0)
 99e:	f41c                	sd	a5,40(s0)
 9a0:	03043823          	sd	a6,48(s0)
 9a4:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 9a8:	00840613          	add	a2,s0,8
 9ac:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 9b0:	85aa                	mv	a1,a0
 9b2:	4505                	li	a0,1
 9b4:	d27ff0ef          	jal	6da <vprintf>
}
 9b8:	60e2                	ld	ra,24(sp)
 9ba:	6442                	ld	s0,16(sp)
 9bc:	6125                	add	sp,sp,96
 9be:	8082                	ret

00000000000009c0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 9c0:	1141                	add	sp,sp,-16
 9c2:	e422                	sd	s0,8(sp)
 9c4:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 9c6:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9ca:	00000797          	auipc	a5,0x0
 9ce:	6367b783          	ld	a5,1590(a5) # 1000 <freep>
 9d2:	a02d                	j	9fc <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 9d4:	4618                	lw	a4,8(a2)
 9d6:	9f2d                	addw	a4,a4,a1
 9d8:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 9dc:	6398                	ld	a4,0(a5)
 9de:	6310                	ld	a2,0(a4)
 9e0:	a83d                	j	a1e <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 9e2:	ff852703          	lw	a4,-8(a0)
 9e6:	9f31                	addw	a4,a4,a2
 9e8:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 9ea:	ff053683          	ld	a3,-16(a0)
 9ee:	a091                	j	a32 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9f0:	6398                	ld	a4,0(a5)
 9f2:	00e7e463          	bltu	a5,a4,9fa <free+0x3a>
 9f6:	00e6ea63          	bltu	a3,a4,a0a <free+0x4a>
{
 9fa:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9fc:	fed7fae3          	bgeu	a5,a3,9f0 <free+0x30>
 a00:	6398                	ld	a4,0(a5)
 a02:	00e6e463          	bltu	a3,a4,a0a <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 a06:	fee7eae3          	bltu	a5,a4,9fa <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 a0a:	ff852583          	lw	a1,-8(a0)
 a0e:	6390                	ld	a2,0(a5)
 a10:	02059813          	sll	a6,a1,0x20
 a14:	01c85713          	srl	a4,a6,0x1c
 a18:	9736                	add	a4,a4,a3
 a1a:	fae60de3          	beq	a2,a4,9d4 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 a1e:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 a22:	4790                	lw	a2,8(a5)
 a24:	02061593          	sll	a1,a2,0x20
 a28:	01c5d713          	srl	a4,a1,0x1c
 a2c:	973e                	add	a4,a4,a5
 a2e:	fae68ae3          	beq	a3,a4,9e2 <free+0x22>
    p->s.ptr = bp->s.ptr;
 a32:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 a34:	00000717          	auipc	a4,0x0
 a38:	5cf73623          	sd	a5,1484(a4) # 1000 <freep>
}
 a3c:	6422                	ld	s0,8(sp)
 a3e:	0141                	add	sp,sp,16
 a40:	8082                	ret

0000000000000a42 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 a42:	7139                	add	sp,sp,-64
 a44:	fc06                	sd	ra,56(sp)
 a46:	f822                	sd	s0,48(sp)
 a48:	f426                	sd	s1,40(sp)
 a4a:	f04a                	sd	s2,32(sp)
 a4c:	ec4e                	sd	s3,24(sp)
 a4e:	e852                	sd	s4,16(sp)
 a50:	e456                	sd	s5,8(sp)
 a52:	e05a                	sd	s6,0(sp)
 a54:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a56:	02051493          	sll	s1,a0,0x20
 a5a:	9081                	srl	s1,s1,0x20
 a5c:	04bd                	add	s1,s1,15
 a5e:	8091                	srl	s1,s1,0x4
 a60:	0014899b          	addw	s3,s1,1
 a64:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
 a66:	00000517          	auipc	a0,0x0
 a6a:	59a53503          	ld	a0,1434(a0) # 1000 <freep>
 a6e:	c515                	beqz	a0,a9a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a70:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a72:	4798                	lw	a4,8(a5)
 a74:	02977f63          	bgeu	a4,s1,ab2 <malloc+0x70>
  if(nu < 4096)
 a78:	8a4e                	mv	s4,s3
 a7a:	0009871b          	sext.w	a4,s3
 a7e:	6685                	lui	a3,0x1
 a80:	00d77363          	bgeu	a4,a3,a86 <malloc+0x44>
 a84:	6a05                	lui	s4,0x1
 a86:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a8a:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a8e:	00000917          	auipc	s2,0x0
 a92:	57290913          	add	s2,s2,1394 # 1000 <freep>
  if(p == (char*)-1)
 a96:	5afd                	li	s5,-1
 a98:	a885                	j	b08 <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
 a9a:	00001797          	auipc	a5,0x1
 a9e:	98e78793          	add	a5,a5,-1650 # 1428 <base>
 aa2:	00000717          	auipc	a4,0x0
 aa6:	54f73f23          	sd	a5,1374(a4) # 1000 <freep>
 aaa:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 aac:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 ab0:	b7e1                	j	a78 <malloc+0x36>
      if(p->s.size == nunits)
 ab2:	02e48c63          	beq	s1,a4,aea <malloc+0xa8>
        p->s.size -= nunits;
 ab6:	4137073b          	subw	a4,a4,s3
 aba:	c798                	sw	a4,8(a5)
        p += p->s.size;
 abc:	02071693          	sll	a3,a4,0x20
 ac0:	01c6d713          	srl	a4,a3,0x1c
 ac4:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 ac6:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 aca:	00000717          	auipc	a4,0x0
 ace:	52a73b23          	sd	a0,1334(a4) # 1000 <freep>
      return (void*)(p + 1);
 ad2:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 ad6:	70e2                	ld	ra,56(sp)
 ad8:	7442                	ld	s0,48(sp)
 ada:	74a2                	ld	s1,40(sp)
 adc:	7902                	ld	s2,32(sp)
 ade:	69e2                	ld	s3,24(sp)
 ae0:	6a42                	ld	s4,16(sp)
 ae2:	6aa2                	ld	s5,8(sp)
 ae4:	6b02                	ld	s6,0(sp)
 ae6:	6121                	add	sp,sp,64
 ae8:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 aea:	6398                	ld	a4,0(a5)
 aec:	e118                	sd	a4,0(a0)
 aee:	bff1                	j	aca <malloc+0x88>
  hp->s.size = nu;
 af0:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 af4:	0541                	add	a0,a0,16
 af6:	ecbff0ef          	jal	9c0 <free>
  return freep;
 afa:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 afe:	dd61                	beqz	a0,ad6 <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 b00:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 b02:	4798                	lw	a4,8(a5)
 b04:	fa9777e3          	bgeu	a4,s1,ab2 <malloc+0x70>
    if(p == freep)
 b08:	00093703          	ld	a4,0(s2)
 b0c:	853e                	mv	a0,a5
 b0e:	fef719e3          	bne	a4,a5,b00 <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
 b12:	8552                	mv	a0,s4
 b14:	ae9ff0ef          	jal	5fc <sbrk>
  if(p == (char*)-1)
 b18:	fd551ce3          	bne	a0,s5,af0 <malloc+0xae>
        return 0;
 b1c:	4501                	li	a0,0
 b1e:	bf65                	j	ad6 <malloc+0x94>
