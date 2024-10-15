
user/_wc:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <wc>:

char buf[512];

void
wc(int fd, char *name)
{
   0:	7119                	add	sp,sp,-128
   2:	fc86                	sd	ra,120(sp)
   4:	f8a2                	sd	s0,112(sp)
   6:	f4a6                	sd	s1,104(sp)
   8:	f0ca                	sd	s2,96(sp)
   a:	ecce                	sd	s3,88(sp)
   c:	e8d2                	sd	s4,80(sp)
   e:	e4d6                	sd	s5,72(sp)
  10:	e0da                	sd	s6,64(sp)
  12:	fc5e                	sd	s7,56(sp)
  14:	f862                	sd	s8,48(sp)
  16:	f466                	sd	s9,40(sp)
  18:	f06a                	sd	s10,32(sp)
  1a:	ec6e                	sd	s11,24(sp)
  1c:	0100                	add	s0,sp,128
  1e:	f8a43423          	sd	a0,-120(s0)
  22:	f8b43023          	sd	a1,-128(s0)
  int i, n;
  int l, w, c, inword;

  l = w = c = 0;
  inword = 0;
  26:	4901                	li	s2,0
  l = w = c = 0;
  28:	4d01                	li	s10,0
  2a:	4c81                	li	s9,0
  2c:	4c01                	li	s8,0
  while((n = read(fd, buf, sizeof(buf))) > 0){
  2e:	00001d97          	auipc	s11,0x1
  32:	fe2d8d93          	add	s11,s11,-30 # 1010 <buf>
    for(i=0; i<n; i++){
      c++;
      if(buf[i] == '\n')
  36:	4aa9                	li	s5,10
        l++;
      if(strchr(" \r\t\n\v", buf[i]))
  38:	00001a17          	auipc	s4,0x1
  3c:	9e8a0a13          	add	s4,s4,-1560 # a20 <malloc+0xe2>
        inword = 0;
  40:	4b81                	li	s7,0
  while((n = read(fd, buf, sizeof(buf))) > 0){
  42:	a035                	j	6e <wc+0x6e>
      if(strchr(" \r\t\n\v", buf[i]))
  44:	8552                	mv	a0,s4
  46:	1b6000ef          	jal	1fc <strchr>
  4a:	c919                	beqz	a0,60 <wc+0x60>
        inword = 0;
  4c:	895e                	mv	s2,s7
    for(i=0; i<n; i++){
  4e:	0485                	add	s1,s1,1
  50:	00998d63          	beq	s3,s1,6a <wc+0x6a>
      if(buf[i] == '\n')
  54:	0004c583          	lbu	a1,0(s1)
  58:	ff5596e3          	bne	a1,s5,44 <wc+0x44>
        l++;
  5c:	2c05                	addw	s8,s8,1
  5e:	b7dd                	j	44 <wc+0x44>
      else if(!inword){
  60:	fe0917e3          	bnez	s2,4e <wc+0x4e>
        w++;
  64:	2c85                	addw	s9,s9,1
        inword = 1;
  66:	4905                	li	s2,1
  68:	b7dd                	j	4e <wc+0x4e>
      c++;
  6a:	01ab0d3b          	addw	s10,s6,s10
  while((n = read(fd, buf, sizeof(buf))) > 0){
  6e:	20000613          	li	a2,512
  72:	85ee                	mv	a1,s11
  74:	f8843503          	ld	a0,-120(s0)
  78:	410000ef          	jal	488 <read>
  7c:	8b2a                	mv	s6,a0
  7e:	00a05963          	blez	a0,90 <wc+0x90>
    for(i=0; i<n; i++){
  82:	00001497          	auipc	s1,0x1
  86:	f8e48493          	add	s1,s1,-114 # 1010 <buf>
  8a:	009509b3          	add	s3,a0,s1
  8e:	b7d9                	j	54 <wc+0x54>
      }
    }
  }
  if(n < 0){
  90:	02054c63          	bltz	a0,c8 <wc+0xc8>
    printf("wc: read error\n");
    exit(1);
  }
  printf("%d %d %d %s\n", l, w, c, name);
  94:	f8043703          	ld	a4,-128(s0)
  98:	86ea                	mv	a3,s10
  9a:	8666                	mv	a2,s9
  9c:	85e2                	mv	a1,s8
  9e:	00001517          	auipc	a0,0x1
  a2:	99a50513          	add	a0,a0,-1638 # a38 <malloc+0xfa>
  a6:	7e4000ef          	jal	88a <printf>
}
  aa:	70e6                	ld	ra,120(sp)
  ac:	7446                	ld	s0,112(sp)
  ae:	74a6                	ld	s1,104(sp)
  b0:	7906                	ld	s2,96(sp)
  b2:	69e6                	ld	s3,88(sp)
  b4:	6a46                	ld	s4,80(sp)
  b6:	6aa6                	ld	s5,72(sp)
  b8:	6b06                	ld	s6,64(sp)
  ba:	7be2                	ld	s7,56(sp)
  bc:	7c42                	ld	s8,48(sp)
  be:	7ca2                	ld	s9,40(sp)
  c0:	7d02                	ld	s10,32(sp)
  c2:	6de2                	ld	s11,24(sp)
  c4:	6109                	add	sp,sp,128
  c6:	8082                	ret
    printf("wc: read error\n");
  c8:	00001517          	auipc	a0,0x1
  cc:	96050513          	add	a0,a0,-1696 # a28 <malloc+0xea>
  d0:	7ba000ef          	jal	88a <printf>
    exit(1);
  d4:	4505                	li	a0,1
  d6:	39a000ef          	jal	470 <exit>

00000000000000da <main>:

int
main(int argc, char *argv[])
{
  da:	7179                	add	sp,sp,-48
  dc:	f406                	sd	ra,40(sp)
  de:	f022                	sd	s0,32(sp)
  e0:	ec26                	sd	s1,24(sp)
  e2:	e84a                	sd	s2,16(sp)
  e4:	e44e                	sd	s3,8(sp)
  e6:	1800                	add	s0,sp,48
  int fd, i;

  if(argc <= 1){
  e8:	4785                	li	a5,1
  ea:	04a7d163          	bge	a5,a0,12c <main+0x52>
  ee:	00858913          	add	s2,a1,8
  f2:	ffe5099b          	addw	s3,a0,-2
  f6:	02099793          	sll	a5,s3,0x20
  fa:	01d7d993          	srl	s3,a5,0x1d
  fe:	05c1                	add	a1,a1,16
 100:	99ae                	add	s3,s3,a1
    wc(0, "");
    exit(0);
  }

  for(i = 1; i < argc; i++){
    if((fd = open(argv[i], O_RDONLY)) < 0){
 102:	4581                	li	a1,0
 104:	00093503          	ld	a0,0(s2)
 108:	3a8000ef          	jal	4b0 <open>
 10c:	84aa                	mv	s1,a0
 10e:	02054963          	bltz	a0,140 <main+0x66>
      printf("wc: cannot open %s\n", argv[i]);
      exit(1);
    }
    wc(fd, argv[i]);
 112:	00093583          	ld	a1,0(s2)
 116:	eebff0ef          	jal	0 <wc>
    close(fd);
 11a:	8526                	mv	a0,s1
 11c:	37c000ef          	jal	498 <close>
  for(i = 1; i < argc; i++){
 120:	0921                	add	s2,s2,8
 122:	ff3910e3          	bne	s2,s3,102 <main+0x28>
  }
  exit(0);
 126:	4501                	li	a0,0
 128:	348000ef          	jal	470 <exit>
    wc(0, "");
 12c:	00001597          	auipc	a1,0x1
 130:	91c58593          	add	a1,a1,-1764 # a48 <malloc+0x10a>
 134:	4501                	li	a0,0
 136:	ecbff0ef          	jal	0 <wc>
    exit(0);
 13a:	4501                	li	a0,0
 13c:	334000ef          	jal	470 <exit>
      printf("wc: cannot open %s\n", argv[i]);
 140:	00093583          	ld	a1,0(s2)
 144:	00001517          	auipc	a0,0x1
 148:	90c50513          	add	a0,a0,-1780 # a50 <malloc+0x112>
 14c:	73e000ef          	jal	88a <printf>
      exit(1);
 150:	4505                	li	a0,1
 152:	31e000ef          	jal	470 <exit>

0000000000000156 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
 156:	1141                	add	sp,sp,-16
 158:	e406                	sd	ra,8(sp)
 15a:	e022                	sd	s0,0(sp)
 15c:	0800                	add	s0,sp,16
  extern int main();
  main();
 15e:	f7dff0ef          	jal	da <main>
  exit(0);
 162:	4501                	li	a0,0
 164:	30c000ef          	jal	470 <exit>

0000000000000168 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 168:	1141                	add	sp,sp,-16
 16a:	e422                	sd	s0,8(sp)
 16c:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 16e:	87aa                	mv	a5,a0
 170:	0585                	add	a1,a1,1
 172:	0785                	add	a5,a5,1
 174:	fff5c703          	lbu	a4,-1(a1)
 178:	fee78fa3          	sb	a4,-1(a5)
 17c:	fb75                	bnez	a4,170 <strcpy+0x8>
    ;
  return os;
}
 17e:	6422                	ld	s0,8(sp)
 180:	0141                	add	sp,sp,16
 182:	8082                	ret

0000000000000184 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 184:	1141                	add	sp,sp,-16
 186:	e422                	sd	s0,8(sp)
 188:	0800                	add	s0,sp,16
  while(*p && *p == *q)
 18a:	00054783          	lbu	a5,0(a0)
 18e:	cb91                	beqz	a5,1a2 <strcmp+0x1e>
 190:	0005c703          	lbu	a4,0(a1)
 194:	00f71763          	bne	a4,a5,1a2 <strcmp+0x1e>
    p++, q++;
 198:	0505                	add	a0,a0,1
 19a:	0585                	add	a1,a1,1
  while(*p && *p == *q)
 19c:	00054783          	lbu	a5,0(a0)
 1a0:	fbe5                	bnez	a5,190 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 1a2:	0005c503          	lbu	a0,0(a1)
}
 1a6:	40a7853b          	subw	a0,a5,a0
 1aa:	6422                	ld	s0,8(sp)
 1ac:	0141                	add	sp,sp,16
 1ae:	8082                	ret

00000000000001b0 <strlen>:

uint
strlen(const char *s)
{
 1b0:	1141                	add	sp,sp,-16
 1b2:	e422                	sd	s0,8(sp)
 1b4:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1b6:	00054783          	lbu	a5,0(a0)
 1ba:	cf91                	beqz	a5,1d6 <strlen+0x26>
 1bc:	0505                	add	a0,a0,1
 1be:	87aa                	mv	a5,a0
 1c0:	86be                	mv	a3,a5
 1c2:	0785                	add	a5,a5,1
 1c4:	fff7c703          	lbu	a4,-1(a5)
 1c8:	ff65                	bnez	a4,1c0 <strlen+0x10>
 1ca:	40a6853b          	subw	a0,a3,a0
 1ce:	2505                	addw	a0,a0,1
    ;
  return n;
}
 1d0:	6422                	ld	s0,8(sp)
 1d2:	0141                	add	sp,sp,16
 1d4:	8082                	ret
  for(n = 0; s[n]; n++)
 1d6:	4501                	li	a0,0
 1d8:	bfe5                	j	1d0 <strlen+0x20>

00000000000001da <memset>:

void*
memset(void *dst, int c, uint n)
{
 1da:	1141                	add	sp,sp,-16
 1dc:	e422                	sd	s0,8(sp)
 1de:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 1e0:	ca19                	beqz	a2,1f6 <memset+0x1c>
 1e2:	87aa                	mv	a5,a0
 1e4:	1602                	sll	a2,a2,0x20
 1e6:	9201                	srl	a2,a2,0x20
 1e8:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 1ec:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 1f0:	0785                	add	a5,a5,1
 1f2:	fee79de3          	bne	a5,a4,1ec <memset+0x12>
  }
  return dst;
}
 1f6:	6422                	ld	s0,8(sp)
 1f8:	0141                	add	sp,sp,16
 1fa:	8082                	ret

00000000000001fc <strchr>:

char*
strchr(const char *s, char c)
{
 1fc:	1141                	add	sp,sp,-16
 1fe:	e422                	sd	s0,8(sp)
 200:	0800                	add	s0,sp,16
  for(; *s; s++)
 202:	00054783          	lbu	a5,0(a0)
 206:	cb99                	beqz	a5,21c <strchr+0x20>
    if(*s == c)
 208:	00f58763          	beq	a1,a5,216 <strchr+0x1a>
  for(; *s; s++)
 20c:	0505                	add	a0,a0,1
 20e:	00054783          	lbu	a5,0(a0)
 212:	fbfd                	bnez	a5,208 <strchr+0xc>
      return (char*)s;
  return 0;
 214:	4501                	li	a0,0
}
 216:	6422                	ld	s0,8(sp)
 218:	0141                	add	sp,sp,16
 21a:	8082                	ret
  return 0;
 21c:	4501                	li	a0,0
 21e:	bfe5                	j	216 <strchr+0x1a>

0000000000000220 <gets>:

char*
gets(char *buf, int max)
{
 220:	711d                	add	sp,sp,-96
 222:	ec86                	sd	ra,88(sp)
 224:	e8a2                	sd	s0,80(sp)
 226:	e4a6                	sd	s1,72(sp)
 228:	e0ca                	sd	s2,64(sp)
 22a:	fc4e                	sd	s3,56(sp)
 22c:	f852                	sd	s4,48(sp)
 22e:	f456                	sd	s5,40(sp)
 230:	f05a                	sd	s6,32(sp)
 232:	ec5e                	sd	s7,24(sp)
 234:	1080                	add	s0,sp,96
 236:	8baa                	mv	s7,a0
 238:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 23a:	892a                	mv	s2,a0
 23c:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 23e:	4aa9                	li	s5,10
 240:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
 242:	89a6                	mv	s3,s1
 244:	2485                	addw	s1,s1,1
 246:	0344d663          	bge	s1,s4,272 <gets+0x52>
    cc = read(0, &c, 1);
 24a:	4605                	li	a2,1
 24c:	faf40593          	add	a1,s0,-81
 250:	4501                	li	a0,0
 252:	236000ef          	jal	488 <read>
    if(cc < 1)
 256:	00a05e63          	blez	a0,272 <gets+0x52>
    buf[i++] = c;
 25a:	faf44783          	lbu	a5,-81(s0)
 25e:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 262:	01578763          	beq	a5,s5,270 <gets+0x50>
 266:	0905                	add	s2,s2,1
 268:	fd679de3          	bne	a5,s6,242 <gets+0x22>
  for(i=0; i+1 < max; ){
 26c:	89a6                	mv	s3,s1
 26e:	a011                	j	272 <gets+0x52>
 270:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 272:	99de                	add	s3,s3,s7
 274:	00098023          	sb	zero,0(s3)
  return buf;
}
 278:	855e                	mv	a0,s7
 27a:	60e6                	ld	ra,88(sp)
 27c:	6446                	ld	s0,80(sp)
 27e:	64a6                	ld	s1,72(sp)
 280:	6906                	ld	s2,64(sp)
 282:	79e2                	ld	s3,56(sp)
 284:	7a42                	ld	s4,48(sp)
 286:	7aa2                	ld	s5,40(sp)
 288:	7b02                	ld	s6,32(sp)
 28a:	6be2                	ld	s7,24(sp)
 28c:	6125                	add	sp,sp,96
 28e:	8082                	ret

0000000000000290 <stat>:

int
stat(const char *n, struct stat *st)
{
 290:	1101                	add	sp,sp,-32
 292:	ec06                	sd	ra,24(sp)
 294:	e822                	sd	s0,16(sp)
 296:	e426                	sd	s1,8(sp)
 298:	e04a                	sd	s2,0(sp)
 29a:	1000                	add	s0,sp,32
 29c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 29e:	4581                	li	a1,0
 2a0:	210000ef          	jal	4b0 <open>
  if(fd < 0)
 2a4:	02054163          	bltz	a0,2c6 <stat+0x36>
 2a8:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2aa:	85ca                	mv	a1,s2
 2ac:	21c000ef          	jal	4c8 <fstat>
 2b0:	892a                	mv	s2,a0
  close(fd);
 2b2:	8526                	mv	a0,s1
 2b4:	1e4000ef          	jal	498 <close>
  return r;
}
 2b8:	854a                	mv	a0,s2
 2ba:	60e2                	ld	ra,24(sp)
 2bc:	6442                	ld	s0,16(sp)
 2be:	64a2                	ld	s1,8(sp)
 2c0:	6902                	ld	s2,0(sp)
 2c2:	6105                	add	sp,sp,32
 2c4:	8082                	ret
    return -1;
 2c6:	597d                	li	s2,-1
 2c8:	bfc5                	j	2b8 <stat+0x28>

00000000000002ca <atoi>:

int
atoi(const char *s)
{
 2ca:	1141                	add	sp,sp,-16
 2cc:	e422                	sd	s0,8(sp)
 2ce:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 2d0:	00054683          	lbu	a3,0(a0)
 2d4:	fd06879b          	addw	a5,a3,-48
 2d8:	0ff7f793          	zext.b	a5,a5
 2dc:	4625                	li	a2,9
 2de:	02f66863          	bltu	a2,a5,30e <atoi+0x44>
 2e2:	872a                	mv	a4,a0
  n = 0;
 2e4:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 2e6:	0705                	add	a4,a4,1
 2e8:	0025179b          	sllw	a5,a0,0x2
 2ec:	9fa9                	addw	a5,a5,a0
 2ee:	0017979b          	sllw	a5,a5,0x1
 2f2:	9fb5                	addw	a5,a5,a3
 2f4:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 2f8:	00074683          	lbu	a3,0(a4)
 2fc:	fd06879b          	addw	a5,a3,-48
 300:	0ff7f793          	zext.b	a5,a5
 304:	fef671e3          	bgeu	a2,a5,2e6 <atoi+0x1c>
  return n;
}
 308:	6422                	ld	s0,8(sp)
 30a:	0141                	add	sp,sp,16
 30c:	8082                	ret
  n = 0;
 30e:	4501                	li	a0,0
 310:	bfe5                	j	308 <atoi+0x3e>

0000000000000312 <itoa>:

char * itoa(int num) {
 312:	1141                	add	sp,sp,-16
 314:	e422                	sd	s0,8(sp)
 316:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
 318:	cd35                	beqz	a0,394 <itoa+0x82>
 31a:	00001617          	auipc	a2,0x1
 31e:	ef660613          	add	a2,a2,-266 # 1210 <str.0>
 322:	85b2                	mv	a1,a2
 324:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
 326:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
 328:	4829                	li	a6,10
 32a:	88be                	mv	a7,a5
 32c:	2785                	addw	a5,a5,1
 32e:	030766bb          	remw	a3,a4,a6
 332:	0306869b          	addw	a3,a3,48
 336:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
 33a:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
 33e:	0585                	add	a1,a1,1
 340:	f76d                	bnez	a4,32a <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
 342:	06054463          	bltz	a0,3aa <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
 346:	00001717          	auipc	a4,0x1
 34a:	eca70713          	add	a4,a4,-310 # 1210 <str.0>
 34e:	973e                	add	a4,a4,a5
 350:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
 354:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
 358:	02b05763          	blez	a1,386 <itoa+0x74>
 35c:	86ba                	mv	a3,a4
 35e:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
 362:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
 366:	fff6c503          	lbu	a0,-1(a3)
 36a:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
 36e:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
 372:	fff5879b          	addw	a5,a1,-1
 376:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
 37a:	0605                	add	a2,a2,1
 37c:	16fd                	add	a3,a3,-1
 37e:	40f707bb          	subw	a5,a4,a5
 382:	feb7c0e3          	blt	a5,a1,362 <itoa+0x50>
	}
	return str;
}
 386:	00001517          	auipc	a0,0x1
 38a:	e8a50513          	add	a0,a0,-374 # 1210 <str.0>
 38e:	6422                	ld	s0,8(sp)
 390:	0141                	add	sp,sp,16
 392:	8082                	ret
		str[i++] = '0'; // set string to "0"
 394:	00001797          	auipc	a5,0x1
 398:	e7c78793          	add	a5,a5,-388 # 1210 <str.0>
 39c:	03000713          	li	a4,48
 3a0:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
 3a4:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
 3a8:	bff9                	j	386 <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
 3aa:	00001717          	auipc	a4,0x1
 3ae:	e6670713          	add	a4,a4,-410 # 1210 <str.0>
 3b2:	97ba                	add	a5,a5,a4
 3b4:	02d00713          	li	a4,45
 3b8:	00e78023          	sb	a4,0(a5)
 3bc:	0028879b          	addw	a5,a7,2
 3c0:	b759                	j	346 <itoa+0x34>

00000000000003c2 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3c2:	1141                	add	sp,sp,-16
 3c4:	e422                	sd	s0,8(sp)
 3c6:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 3c8:	02b57463          	bgeu	a0,a1,3f0 <memmove+0x2e>
    while(n-- > 0)
 3cc:	00c05f63          	blez	a2,3ea <memmove+0x28>
 3d0:	1602                	sll	a2,a2,0x20
 3d2:	9201                	srl	a2,a2,0x20
 3d4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 3d8:	872a                	mv	a4,a0
      *dst++ = *src++;
 3da:	0585                	add	a1,a1,1
 3dc:	0705                	add	a4,a4,1
 3de:	fff5c683          	lbu	a3,-1(a1)
 3e2:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 3e6:	fee79ae3          	bne	a5,a4,3da <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 3ea:	6422                	ld	s0,8(sp)
 3ec:	0141                	add	sp,sp,16
 3ee:	8082                	ret
    dst += n;
 3f0:	00c50733          	add	a4,a0,a2
    src += n;
 3f4:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 3f6:	fec05ae3          	blez	a2,3ea <memmove+0x28>
 3fa:	fff6079b          	addw	a5,a2,-1
 3fe:	1782                	sll	a5,a5,0x20
 400:	9381                	srl	a5,a5,0x20
 402:	fff7c793          	not	a5,a5
 406:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 408:	15fd                	add	a1,a1,-1
 40a:	177d                	add	a4,a4,-1
 40c:	0005c683          	lbu	a3,0(a1)
 410:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 414:	fee79ae3          	bne	a5,a4,408 <memmove+0x46>
 418:	bfc9                	j	3ea <memmove+0x28>

000000000000041a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 41a:	1141                	add	sp,sp,-16
 41c:	e422                	sd	s0,8(sp)
 41e:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 420:	ca05                	beqz	a2,450 <memcmp+0x36>
 422:	fff6069b          	addw	a3,a2,-1
 426:	1682                	sll	a3,a3,0x20
 428:	9281                	srl	a3,a3,0x20
 42a:	0685                	add	a3,a3,1
 42c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 42e:	00054783          	lbu	a5,0(a0)
 432:	0005c703          	lbu	a4,0(a1)
 436:	00e79863          	bne	a5,a4,446 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 43a:	0505                	add	a0,a0,1
    p2++;
 43c:	0585                	add	a1,a1,1
  while (n-- > 0) {
 43e:	fed518e3          	bne	a0,a3,42e <memcmp+0x14>
  }
  return 0;
 442:	4501                	li	a0,0
 444:	a019                	j	44a <memcmp+0x30>
      return *p1 - *p2;
 446:	40e7853b          	subw	a0,a5,a4
}
 44a:	6422                	ld	s0,8(sp)
 44c:	0141                	add	sp,sp,16
 44e:	8082                	ret
  return 0;
 450:	4501                	li	a0,0
 452:	bfe5                	j	44a <memcmp+0x30>

0000000000000454 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 454:	1141                	add	sp,sp,-16
 456:	e406                	sd	ra,8(sp)
 458:	e022                	sd	s0,0(sp)
 45a:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
 45c:	f67ff0ef          	jal	3c2 <memmove>
}
 460:	60a2                	ld	ra,8(sp)
 462:	6402                	ld	s0,0(sp)
 464:	0141                	add	sp,sp,16
 466:	8082                	ret

0000000000000468 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 468:	4885                	li	a7,1
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <exit>:
.global exit
exit:
 li a7, SYS_exit
 470:	4889                	li	a7,2
 ecall
 472:	00000073          	ecall
 ret
 476:	8082                	ret

0000000000000478 <wait>:
.global wait
wait:
 li a7, SYS_wait
 478:	488d                	li	a7,3
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 480:	4891                	li	a7,4
 ecall
 482:	00000073          	ecall
 ret
 486:	8082                	ret

0000000000000488 <read>:
.global read
read:
 li a7, SYS_read
 488:	4895                	li	a7,5
 ecall
 48a:	00000073          	ecall
 ret
 48e:	8082                	ret

0000000000000490 <write>:
.global write
write:
 li a7, SYS_write
 490:	48c1                	li	a7,16
 ecall
 492:	00000073          	ecall
 ret
 496:	8082                	ret

0000000000000498 <close>:
.global close
close:
 li a7, SYS_close
 498:	48d5                	li	a7,21
 ecall
 49a:	00000073          	ecall
 ret
 49e:	8082                	ret

00000000000004a0 <kill>:
.global kill
kill:
 li a7, SYS_kill
 4a0:	4899                	li	a7,6
 ecall
 4a2:	00000073          	ecall
 ret
 4a6:	8082                	ret

00000000000004a8 <exec>:
.global exec
exec:
 li a7, SYS_exec
 4a8:	489d                	li	a7,7
 ecall
 4aa:	00000073          	ecall
 ret
 4ae:	8082                	ret

00000000000004b0 <open>:
.global open
open:
 li a7, SYS_open
 4b0:	48bd                	li	a7,15
 ecall
 4b2:	00000073          	ecall
 ret
 4b6:	8082                	ret

00000000000004b8 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 4b8:	48c5                	li	a7,17
 ecall
 4ba:	00000073          	ecall
 ret
 4be:	8082                	ret

00000000000004c0 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 4c0:	48c9                	li	a7,18
 ecall
 4c2:	00000073          	ecall
 ret
 4c6:	8082                	ret

00000000000004c8 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4c8:	48a1                	li	a7,8
 ecall
 4ca:	00000073          	ecall
 ret
 4ce:	8082                	ret

00000000000004d0 <link>:
.global link
link:
 li a7, SYS_link
 4d0:	48cd                	li	a7,19
 ecall
 4d2:	00000073          	ecall
 ret
 4d6:	8082                	ret

00000000000004d8 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4d8:	48d1                	li	a7,20
 ecall
 4da:	00000073          	ecall
 ret
 4de:	8082                	ret

00000000000004e0 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4e0:	48a5                	li	a7,9
 ecall
 4e2:	00000073          	ecall
 ret
 4e6:	8082                	ret

00000000000004e8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 4e8:	48a9                	li	a7,10
 ecall
 4ea:	00000073          	ecall
 ret
 4ee:	8082                	ret

00000000000004f0 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4f0:	48ad                	li	a7,11
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 4f8:	48b1                	li	a7,12
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 500:	48b5                	li	a7,13
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 508:	48b9                	li	a7,14
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 510:	1101                	add	sp,sp,-32
 512:	ec06                	sd	ra,24(sp)
 514:	e822                	sd	s0,16(sp)
 516:	1000                	add	s0,sp,32
 518:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 51c:	4605                	li	a2,1
 51e:	fef40593          	add	a1,s0,-17
 522:	f6fff0ef          	jal	490 <write>
}
 526:	60e2                	ld	ra,24(sp)
 528:	6442                	ld	s0,16(sp)
 52a:	6105                	add	sp,sp,32
 52c:	8082                	ret

000000000000052e <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 52e:	7139                	add	sp,sp,-64
 530:	fc06                	sd	ra,56(sp)
 532:	f822                	sd	s0,48(sp)
 534:	f426                	sd	s1,40(sp)
 536:	f04a                	sd	s2,32(sp)
 538:	ec4e                	sd	s3,24(sp)
 53a:	0080                	add	s0,sp,64
 53c:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 53e:	c299                	beqz	a3,544 <printint+0x16>
 540:	0805c763          	bltz	a1,5ce <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 544:	2581                	sext.w	a1,a1
  neg = 0;
 546:	4881                	li	a7,0
 548:	fc040693          	add	a3,s0,-64
  }

  i = 0;
 54c:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 54e:	2601                	sext.w	a2,a2
 550:	00000517          	auipc	a0,0x0
 554:	52050513          	add	a0,a0,1312 # a70 <digits>
 558:	883a                	mv	a6,a4
 55a:	2705                	addw	a4,a4,1
 55c:	02c5f7bb          	remuw	a5,a1,a2
 560:	1782                	sll	a5,a5,0x20
 562:	9381                	srl	a5,a5,0x20
 564:	97aa                	add	a5,a5,a0
 566:	0007c783          	lbu	a5,0(a5)
 56a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 56e:	0005879b          	sext.w	a5,a1
 572:	02c5d5bb          	divuw	a1,a1,a2
 576:	0685                	add	a3,a3,1
 578:	fec7f0e3          	bgeu	a5,a2,558 <printint+0x2a>
  if(neg)
 57c:	00088c63          	beqz	a7,594 <printint+0x66>
    buf[i++] = '-';
 580:	fd070793          	add	a5,a4,-48
 584:	00878733          	add	a4,a5,s0
 588:	02d00793          	li	a5,45
 58c:	fef70823          	sb	a5,-16(a4)
 590:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
 594:	02e05663          	blez	a4,5c0 <printint+0x92>
 598:	fc040793          	add	a5,s0,-64
 59c:	00e78933          	add	s2,a5,a4
 5a0:	fff78993          	add	s3,a5,-1
 5a4:	99ba                	add	s3,s3,a4
 5a6:	377d                	addw	a4,a4,-1
 5a8:	1702                	sll	a4,a4,0x20
 5aa:	9301                	srl	a4,a4,0x20
 5ac:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5b0:	fff94583          	lbu	a1,-1(s2)
 5b4:	8526                	mv	a0,s1
 5b6:	f5bff0ef          	jal	510 <putc>
  while(--i >= 0)
 5ba:	197d                	add	s2,s2,-1
 5bc:	ff391ae3          	bne	s2,s3,5b0 <printint+0x82>
}
 5c0:	70e2                	ld	ra,56(sp)
 5c2:	7442                	ld	s0,48(sp)
 5c4:	74a2                	ld	s1,40(sp)
 5c6:	7902                	ld	s2,32(sp)
 5c8:	69e2                	ld	s3,24(sp)
 5ca:	6121                	add	sp,sp,64
 5cc:	8082                	ret
    x = -xx;
 5ce:	40b005bb          	negw	a1,a1
    neg = 1;
 5d2:	4885                	li	a7,1
    x = -xx;
 5d4:	bf95                	j	548 <printint+0x1a>

00000000000005d6 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 5d6:	711d                	add	sp,sp,-96
 5d8:	ec86                	sd	ra,88(sp)
 5da:	e8a2                	sd	s0,80(sp)
 5dc:	e4a6                	sd	s1,72(sp)
 5de:	e0ca                	sd	s2,64(sp)
 5e0:	fc4e                	sd	s3,56(sp)
 5e2:	f852                	sd	s4,48(sp)
 5e4:	f456                	sd	s5,40(sp)
 5e6:	f05a                	sd	s6,32(sp)
 5e8:	ec5e                	sd	s7,24(sp)
 5ea:	e862                	sd	s8,16(sp)
 5ec:	e466                	sd	s9,8(sp)
 5ee:	e06a                	sd	s10,0(sp)
 5f0:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 5f2:	0005c903          	lbu	s2,0(a1)
 5f6:	24090763          	beqz	s2,844 <vprintf+0x26e>
 5fa:	8b2a                	mv	s6,a0
 5fc:	8a2e                	mv	s4,a1
 5fe:	8bb2                	mv	s7,a2
  state = 0;
 600:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 602:	4481                	li	s1,0
 604:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 606:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 60a:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 60e:	06c00c93          	li	s9,108
 612:	a005                	j	632 <vprintf+0x5c>
        putc(fd, c0);
 614:	85ca                	mv	a1,s2
 616:	855a                	mv	a0,s6
 618:	ef9ff0ef          	jal	510 <putc>
 61c:	a019                	j	622 <vprintf+0x4c>
    } else if(state == '%'){
 61e:	03598263          	beq	s3,s5,642 <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
 622:	2485                	addw	s1,s1,1
 624:	8726                	mv	a4,s1
 626:	009a07b3          	add	a5,s4,s1
 62a:	0007c903          	lbu	s2,0(a5)
 62e:	20090b63          	beqz	s2,844 <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
 632:	0009079b          	sext.w	a5,s2
    if(state == 0){
 636:	fe0994e3          	bnez	s3,61e <vprintf+0x48>
      if(c0 == '%'){
 63a:	fd579de3          	bne	a5,s5,614 <vprintf+0x3e>
        state = '%';
 63e:	89be                	mv	s3,a5
 640:	b7cd                	j	622 <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
 642:	c7c9                	beqz	a5,6cc <vprintf+0xf6>
 644:	00ea06b3          	add	a3,s4,a4
 648:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 64c:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
 64e:	c681                	beqz	a3,656 <vprintf+0x80>
 650:	9752                	add	a4,a4,s4
 652:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
 656:	03878f63          	beq	a5,s8,694 <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
 65a:	05978963          	beq	a5,s9,6ac <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
 65e:	07500713          	li	a4,117
 662:	0ee78363          	beq	a5,a4,748 <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
 666:	07800713          	li	a4,120
 66a:	12e78563          	beq	a5,a4,794 <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
 66e:	07000713          	li	a4,112
 672:	14e78a63          	beq	a5,a4,7c6 <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
 676:	07300713          	li	a4,115
 67a:	18e78863          	beq	a5,a4,80a <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
 67e:	02500713          	li	a4,37
 682:	04e79563          	bne	a5,a4,6cc <vprintf+0xf6>
        putc(fd, '%');
 686:	02500593          	li	a1,37
 68a:	855a                	mv	a0,s6
 68c:	e85ff0ef          	jal	510 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
 690:	4981                	li	s3,0
 692:	bf41                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
 694:	008b8913          	add	s2,s7,8
 698:	4685                	li	a3,1
 69a:	4629                	li	a2,10
 69c:	000ba583          	lw	a1,0(s7)
 6a0:	855a                	mv	a0,s6
 6a2:	e8dff0ef          	jal	52e <printint>
 6a6:	8bca                	mv	s7,s2
      state = 0;
 6a8:	4981                	li	s3,0
 6aa:	bfa5                	j	622 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
 6ac:	06400793          	li	a5,100
 6b0:	02f68963          	beq	a3,a5,6e2 <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 6b4:	06c00793          	li	a5,108
 6b8:	04f68263          	beq	a3,a5,6fc <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
 6bc:	07500793          	li	a5,117
 6c0:	0af68063          	beq	a3,a5,760 <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
 6c4:	07800793          	li	a5,120
 6c8:	0ef68263          	beq	a3,a5,7ac <vprintf+0x1d6>
        putc(fd, '%');
 6cc:	02500593          	li	a1,37
 6d0:	855a                	mv	a0,s6
 6d2:	e3fff0ef          	jal	510 <putc>
        putc(fd, c0);
 6d6:	85ca                	mv	a1,s2
 6d8:	855a                	mv	a0,s6
 6da:	e37ff0ef          	jal	510 <putc>
      state = 0;
 6de:	4981                	li	s3,0
 6e0:	b789                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 6e2:	008b8913          	add	s2,s7,8
 6e6:	4685                	li	a3,1
 6e8:	4629                	li	a2,10
 6ea:	000ba583          	lw	a1,0(s7)
 6ee:	855a                	mv	a0,s6
 6f0:	e3fff0ef          	jal	52e <printint>
        i += 1;
 6f4:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 6f6:	8bca                	mv	s7,s2
      state = 0;
 6f8:	4981                	li	s3,0
        i += 1;
 6fa:	b725                	j	622 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 6fc:	06400793          	li	a5,100
 700:	02f60763          	beq	a2,a5,72e <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 704:	07500793          	li	a5,117
 708:	06f60963          	beq	a2,a5,77a <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 70c:	07800793          	li	a5,120
 710:	faf61ee3          	bne	a2,a5,6cc <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
 714:	008b8913          	add	s2,s7,8
 718:	4681                	li	a3,0
 71a:	4641                	li	a2,16
 71c:	000ba583          	lw	a1,0(s7)
 720:	855a                	mv	a0,s6
 722:	e0dff0ef          	jal	52e <printint>
        i += 2;
 726:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 728:	8bca                	mv	s7,s2
      state = 0;
 72a:	4981                	li	s3,0
        i += 2;
 72c:	bddd                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 72e:	008b8913          	add	s2,s7,8
 732:	4685                	li	a3,1
 734:	4629                	li	a2,10
 736:	000ba583          	lw	a1,0(s7)
 73a:	855a                	mv	a0,s6
 73c:	df3ff0ef          	jal	52e <printint>
        i += 2;
 740:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 742:	8bca                	mv	s7,s2
      state = 0;
 744:	4981                	li	s3,0
        i += 2;
 746:	bdf1                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
 748:	008b8913          	add	s2,s7,8
 74c:	4681                	li	a3,0
 74e:	4629                	li	a2,10
 750:	000ba583          	lw	a1,0(s7)
 754:	855a                	mv	a0,s6
 756:	dd9ff0ef          	jal	52e <printint>
 75a:	8bca                	mv	s7,s2
      state = 0;
 75c:	4981                	li	s3,0
 75e:	b5d1                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 760:	008b8913          	add	s2,s7,8
 764:	4681                	li	a3,0
 766:	4629                	li	a2,10
 768:	000ba583          	lw	a1,0(s7)
 76c:	855a                	mv	a0,s6
 76e:	dc1ff0ef          	jal	52e <printint>
        i += 1;
 772:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 774:	8bca                	mv	s7,s2
      state = 0;
 776:	4981                	li	s3,0
        i += 1;
 778:	b56d                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 77a:	008b8913          	add	s2,s7,8
 77e:	4681                	li	a3,0
 780:	4629                	li	a2,10
 782:	000ba583          	lw	a1,0(s7)
 786:	855a                	mv	a0,s6
 788:	da7ff0ef          	jal	52e <printint>
        i += 2;
 78c:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 78e:	8bca                	mv	s7,s2
      state = 0;
 790:	4981                	li	s3,0
        i += 2;
 792:	bd41                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
 794:	008b8913          	add	s2,s7,8
 798:	4681                	li	a3,0
 79a:	4641                	li	a2,16
 79c:	000ba583          	lw	a1,0(s7)
 7a0:	855a                	mv	a0,s6
 7a2:	d8dff0ef          	jal	52e <printint>
 7a6:	8bca                	mv	s7,s2
      state = 0;
 7a8:	4981                	li	s3,0
 7aa:	bda5                	j	622 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
 7ac:	008b8913          	add	s2,s7,8
 7b0:	4681                	li	a3,0
 7b2:	4641                	li	a2,16
 7b4:	000ba583          	lw	a1,0(s7)
 7b8:	855a                	mv	a0,s6
 7ba:	d75ff0ef          	jal	52e <printint>
        i += 1;
 7be:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 7c0:	8bca                	mv	s7,s2
      state = 0;
 7c2:	4981                	li	s3,0
        i += 1;
 7c4:	bdb9                	j	622 <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
 7c6:	008b8d13          	add	s10,s7,8
 7ca:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 7ce:	03000593          	li	a1,48
 7d2:	855a                	mv	a0,s6
 7d4:	d3dff0ef          	jal	510 <putc>
  putc(fd, 'x');
 7d8:	07800593          	li	a1,120
 7dc:	855a                	mv	a0,s6
 7de:	d33ff0ef          	jal	510 <putc>
 7e2:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 7e4:	00000b97          	auipc	s7,0x0
 7e8:	28cb8b93          	add	s7,s7,652 # a70 <digits>
 7ec:	03c9d793          	srl	a5,s3,0x3c
 7f0:	97de                	add	a5,a5,s7
 7f2:	0007c583          	lbu	a1,0(a5)
 7f6:	855a                	mv	a0,s6
 7f8:	d19ff0ef          	jal	510 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7fc:	0992                	sll	s3,s3,0x4
 7fe:	397d                	addw	s2,s2,-1
 800:	fe0916e3          	bnez	s2,7ec <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
 804:	8bea                	mv	s7,s10
      state = 0;
 806:	4981                	li	s3,0
 808:	bd29                	j	622 <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
 80a:	008b8993          	add	s3,s7,8
 80e:	000bb903          	ld	s2,0(s7)
 812:	00090f63          	beqz	s2,830 <vprintf+0x25a>
        for(; *s; s++)
 816:	00094583          	lbu	a1,0(s2)
 81a:	c195                	beqz	a1,83e <vprintf+0x268>
          putc(fd, *s);
 81c:	855a                	mv	a0,s6
 81e:	cf3ff0ef          	jal	510 <putc>
        for(; *s; s++)
 822:	0905                	add	s2,s2,1
 824:	00094583          	lbu	a1,0(s2)
 828:	f9f5                	bnez	a1,81c <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 82a:	8bce                	mv	s7,s3
      state = 0;
 82c:	4981                	li	s3,0
 82e:	bbd5                	j	622 <vprintf+0x4c>
          s = "(null)";
 830:	00000917          	auipc	s2,0x0
 834:	23890913          	add	s2,s2,568 # a68 <malloc+0x12a>
        for(; *s; s++)
 838:	02800593          	li	a1,40
 83c:	b7c5                	j	81c <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 83e:	8bce                	mv	s7,s3
      state = 0;
 840:	4981                	li	s3,0
 842:	b3c5                	j	622 <vprintf+0x4c>
    }
  }
}
 844:	60e6                	ld	ra,88(sp)
 846:	6446                	ld	s0,80(sp)
 848:	64a6                	ld	s1,72(sp)
 84a:	6906                	ld	s2,64(sp)
 84c:	79e2                	ld	s3,56(sp)
 84e:	7a42                	ld	s4,48(sp)
 850:	7aa2                	ld	s5,40(sp)
 852:	7b02                	ld	s6,32(sp)
 854:	6be2                	ld	s7,24(sp)
 856:	6c42                	ld	s8,16(sp)
 858:	6ca2                	ld	s9,8(sp)
 85a:	6d02                	ld	s10,0(sp)
 85c:	6125                	add	sp,sp,96
 85e:	8082                	ret

0000000000000860 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 860:	715d                	add	sp,sp,-80
 862:	ec06                	sd	ra,24(sp)
 864:	e822                	sd	s0,16(sp)
 866:	1000                	add	s0,sp,32
 868:	e010                	sd	a2,0(s0)
 86a:	e414                	sd	a3,8(s0)
 86c:	e818                	sd	a4,16(s0)
 86e:	ec1c                	sd	a5,24(s0)
 870:	03043023          	sd	a6,32(s0)
 874:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 878:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 87c:	8622                	mv	a2,s0
 87e:	d59ff0ef          	jal	5d6 <vprintf>
}
 882:	60e2                	ld	ra,24(sp)
 884:	6442                	ld	s0,16(sp)
 886:	6161                	add	sp,sp,80
 888:	8082                	ret

000000000000088a <printf>:

void
printf(const char *fmt, ...)
{
 88a:	711d                	add	sp,sp,-96
 88c:	ec06                	sd	ra,24(sp)
 88e:	e822                	sd	s0,16(sp)
 890:	1000                	add	s0,sp,32
 892:	e40c                	sd	a1,8(s0)
 894:	e810                	sd	a2,16(s0)
 896:	ec14                	sd	a3,24(s0)
 898:	f018                	sd	a4,32(s0)
 89a:	f41c                	sd	a5,40(s0)
 89c:	03043823          	sd	a6,48(s0)
 8a0:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8a4:	00840613          	add	a2,s0,8
 8a8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8ac:	85aa                	mv	a1,a0
 8ae:	4505                	li	a0,1
 8b0:	d27ff0ef          	jal	5d6 <vprintf>
}
 8b4:	60e2                	ld	ra,24(sp)
 8b6:	6442                	ld	s0,16(sp)
 8b8:	6125                	add	sp,sp,96
 8ba:	8082                	ret

00000000000008bc <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8bc:	1141                	add	sp,sp,-16
 8be:	e422                	sd	s0,8(sp)
 8c0:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8c2:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8c6:	00000797          	auipc	a5,0x0
 8ca:	73a7b783          	ld	a5,1850(a5) # 1000 <freep>
 8ce:	a02d                	j	8f8 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 8d0:	4618                	lw	a4,8(a2)
 8d2:	9f2d                	addw	a4,a4,a1
 8d4:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8d8:	6398                	ld	a4,0(a5)
 8da:	6310                	ld	a2,0(a4)
 8dc:	a83d                	j	91a <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 8de:	ff852703          	lw	a4,-8(a0)
 8e2:	9f31                	addw	a4,a4,a2
 8e4:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8e6:	ff053683          	ld	a3,-16(a0)
 8ea:	a091                	j	92e <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8ec:	6398                	ld	a4,0(a5)
 8ee:	00e7e463          	bltu	a5,a4,8f6 <free+0x3a>
 8f2:	00e6ea63          	bltu	a3,a4,906 <free+0x4a>
{
 8f6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8f8:	fed7fae3          	bgeu	a5,a3,8ec <free+0x30>
 8fc:	6398                	ld	a4,0(a5)
 8fe:	00e6e463          	bltu	a3,a4,906 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 902:	fee7eae3          	bltu	a5,a4,8f6 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 906:	ff852583          	lw	a1,-8(a0)
 90a:	6390                	ld	a2,0(a5)
 90c:	02059813          	sll	a6,a1,0x20
 910:	01c85713          	srl	a4,a6,0x1c
 914:	9736                	add	a4,a4,a3
 916:	fae60de3          	beq	a2,a4,8d0 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 91a:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 91e:	4790                	lw	a2,8(a5)
 920:	02061593          	sll	a1,a2,0x20
 924:	01c5d713          	srl	a4,a1,0x1c
 928:	973e                	add	a4,a4,a5
 92a:	fae68ae3          	beq	a3,a4,8de <free+0x22>
    p->s.ptr = bp->s.ptr;
 92e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 930:	00000717          	auipc	a4,0x0
 934:	6cf73823          	sd	a5,1744(a4) # 1000 <freep>
}
 938:	6422                	ld	s0,8(sp)
 93a:	0141                	add	sp,sp,16
 93c:	8082                	ret

000000000000093e <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 93e:	7139                	add	sp,sp,-64
 940:	fc06                	sd	ra,56(sp)
 942:	f822                	sd	s0,48(sp)
 944:	f426                	sd	s1,40(sp)
 946:	f04a                	sd	s2,32(sp)
 948:	ec4e                	sd	s3,24(sp)
 94a:	e852                	sd	s4,16(sp)
 94c:	e456                	sd	s5,8(sp)
 94e:	e05a                	sd	s6,0(sp)
 950:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 952:	02051493          	sll	s1,a0,0x20
 956:	9081                	srl	s1,s1,0x20
 958:	04bd                	add	s1,s1,15
 95a:	8091                	srl	s1,s1,0x4
 95c:	0014899b          	addw	s3,s1,1
 960:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
 962:	00000517          	auipc	a0,0x0
 966:	69e53503          	ld	a0,1694(a0) # 1000 <freep>
 96a:	c515                	beqz	a0,996 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 96c:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 96e:	4798                	lw	a4,8(a5)
 970:	02977f63          	bgeu	a4,s1,9ae <malloc+0x70>
  if(nu < 4096)
 974:	8a4e                	mv	s4,s3
 976:	0009871b          	sext.w	a4,s3
 97a:	6685                	lui	a3,0x1
 97c:	00d77363          	bgeu	a4,a3,982 <malloc+0x44>
 980:	6a05                	lui	s4,0x1
 982:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 986:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 98a:	00000917          	auipc	s2,0x0
 98e:	67690913          	add	s2,s2,1654 # 1000 <freep>
  if(p == (char*)-1)
 992:	5afd                	li	s5,-1
 994:	a885                	j	a04 <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
 996:	00001797          	auipc	a5,0x1
 99a:	89278793          	add	a5,a5,-1902 # 1228 <base>
 99e:	00000717          	auipc	a4,0x0
 9a2:	66f73123          	sd	a5,1634(a4) # 1000 <freep>
 9a6:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 9a8:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 9ac:	b7e1                	j	974 <malloc+0x36>
      if(p->s.size == nunits)
 9ae:	02e48c63          	beq	s1,a4,9e6 <malloc+0xa8>
        p->s.size -= nunits;
 9b2:	4137073b          	subw	a4,a4,s3
 9b6:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9b8:	02071693          	sll	a3,a4,0x20
 9bc:	01c6d713          	srl	a4,a3,0x1c
 9c0:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9c2:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9c6:	00000717          	auipc	a4,0x0
 9ca:	62a73d23          	sd	a0,1594(a4) # 1000 <freep>
      return (void*)(p + 1);
 9ce:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 9d2:	70e2                	ld	ra,56(sp)
 9d4:	7442                	ld	s0,48(sp)
 9d6:	74a2                	ld	s1,40(sp)
 9d8:	7902                	ld	s2,32(sp)
 9da:	69e2                	ld	s3,24(sp)
 9dc:	6a42                	ld	s4,16(sp)
 9de:	6aa2                	ld	s5,8(sp)
 9e0:	6b02                	ld	s6,0(sp)
 9e2:	6121                	add	sp,sp,64
 9e4:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 9e6:	6398                	ld	a4,0(a5)
 9e8:	e118                	sd	a4,0(a0)
 9ea:	bff1                	j	9c6 <malloc+0x88>
  hp->s.size = nu;
 9ec:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9f0:	0541                	add	a0,a0,16
 9f2:	ecbff0ef          	jal	8bc <free>
  return freep;
 9f6:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 9fa:	dd61                	beqz	a0,9d2 <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9fc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9fe:	4798                	lw	a4,8(a5)
 a00:	fa9777e3          	bgeu	a4,s1,9ae <malloc+0x70>
    if(p == freep)
 a04:	00093703          	ld	a4,0(s2)
 a08:	853e                	mv	a0,a5
 a0a:	fef719e3          	bne	a4,a5,9fc <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
 a0e:	8552                	mv	a0,s4
 a10:	ae9ff0ef          	jal	4f8 <sbrk>
  if(p == (char*)-1)
 a14:	fd551ce3          	bne	a0,s5,9ec <malloc+0xae>
        return 0;
 a18:	4501                	li	a0,0
 a1a:	bf65                	j	9d2 <malloc+0x94>
