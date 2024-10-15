
user/_ls:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <fmtname>:
#include "kernel/fs.h"
#include "kernel/fcntl.h"

char*
fmtname(char *path)
{
   0:	7179                	add	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	1800                	add	s0,sp,48
   e:	84aa                	mv	s1,a0
  static char buf[DIRSIZ+1];
  char *p;

  // Find first character after last slash.
  for(p=path+strlen(path); p >= path && *p != '/'; p--)
  10:	2a8000ef          	jal	2b8 <strlen>
  14:	02051793          	sll	a5,a0,0x20
  18:	9381                	srl	a5,a5,0x20
  1a:	97a6                	add	a5,a5,s1
  1c:	02f00693          	li	a3,47
  20:	0097e963          	bltu	a5,s1,32 <fmtname+0x32>
  24:	0007c703          	lbu	a4,0(a5)
  28:	00d70563          	beq	a4,a3,32 <fmtname+0x32>
  2c:	17fd                	add	a5,a5,-1
  2e:	fe97fbe3          	bgeu	a5,s1,24 <fmtname+0x24>
    ;
  p++;
  32:	00178493          	add	s1,a5,1

  // Return blank-padded name.
  if(strlen(p) >= DIRSIZ)
  36:	8526                	mv	a0,s1
  38:	280000ef          	jal	2b8 <strlen>
  3c:	2501                	sext.w	a0,a0
  3e:	47b5                	li	a5,13
  40:	00a7fa63          	bgeu	a5,a0,54 <fmtname+0x54>
    return p;
  memmove(buf, p, strlen(p));
  memset(buf+strlen(p), ' ', DIRSIZ-strlen(p));
  return buf;
}
  44:	8526                	mv	a0,s1
  46:	70a2                	ld	ra,40(sp)
  48:	7402                	ld	s0,32(sp)
  4a:	64e2                	ld	s1,24(sp)
  4c:	6942                	ld	s2,16(sp)
  4e:	69a2                	ld	s3,8(sp)
  50:	6145                	add	sp,sp,48
  52:	8082                	ret
  memmove(buf, p, strlen(p));
  54:	8526                	mv	a0,s1
  56:	262000ef          	jal	2b8 <strlen>
  5a:	00001997          	auipc	s3,0x1
  5e:	fb698993          	add	s3,s3,-74 # 1010 <buf.0>
  62:	0005061b          	sext.w	a2,a0
  66:	85a6                	mv	a1,s1
  68:	854e                	mv	a0,s3
  6a:	460000ef          	jal	4ca <memmove>
  memset(buf+strlen(p), ' ', DIRSIZ-strlen(p));
  6e:	8526                	mv	a0,s1
  70:	248000ef          	jal	2b8 <strlen>
  74:	0005091b          	sext.w	s2,a0
  78:	8526                	mv	a0,s1
  7a:	23e000ef          	jal	2b8 <strlen>
  7e:	1902                	sll	s2,s2,0x20
  80:	02095913          	srl	s2,s2,0x20
  84:	4639                	li	a2,14
  86:	9e09                	subw	a2,a2,a0
  88:	02000593          	li	a1,32
  8c:	01298533          	add	a0,s3,s2
  90:	252000ef          	jal	2e2 <memset>
  return buf;
  94:	84ce                	mv	s1,s3
  96:	b77d                	j	44 <fmtname+0x44>

0000000000000098 <ls>:

void
ls(char *path)
{
  98:	d9010113          	add	sp,sp,-624
  9c:	26113423          	sd	ra,616(sp)
  a0:	26813023          	sd	s0,608(sp)
  a4:	24913c23          	sd	s1,600(sp)
  a8:	25213823          	sd	s2,592(sp)
  ac:	25313423          	sd	s3,584(sp)
  b0:	25413023          	sd	s4,576(sp)
  b4:	23513c23          	sd	s5,568(sp)
  b8:	1c80                	add	s0,sp,624
  ba:	892a                	mv	s2,a0
  char buf[512], *p;
  int fd;
  struct dirent de;
  struct stat st;

  if((fd = open(path, O_RDONLY)) < 0){
  bc:	4581                	li	a1,0
  be:	4fa000ef          	jal	5b8 <open>
  c2:	06054763          	bltz	a0,130 <ls+0x98>
  c6:	84aa                	mv	s1,a0
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if(fstat(fd, &st) < 0){
  c8:	d9840593          	add	a1,s0,-616
  cc:	504000ef          	jal	5d0 <fstat>
  d0:	06054963          	bltz	a0,142 <ls+0xaa>
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  switch(st.type){
  d4:	da041783          	lh	a5,-608(s0)
  d8:	4705                	li	a4,1
  da:	08e78063          	beq	a5,a4,15a <ls+0xc2>
  de:	37f9                	addw	a5,a5,-2
  e0:	17c2                	sll	a5,a5,0x30
  e2:	93c1                	srl	a5,a5,0x30
  e4:	02f76263          	bltu	a4,a5,108 <ls+0x70>
  case T_DEVICE:
  case T_FILE:
    printf("%s %d %d %d\n", fmtname(path), st.type, st.ino, (int) st.size);
  e8:	854a                	mv	a0,s2
  ea:	f17ff0ef          	jal	0 <fmtname>
  ee:	85aa                	mv	a1,a0
  f0:	da842703          	lw	a4,-600(s0)
  f4:	d9c42683          	lw	a3,-612(s0)
  f8:	da041603          	lh	a2,-608(s0)
  fc:	00001517          	auipc	a0,0x1
 100:	a6450513          	add	a0,a0,-1436 # b60 <malloc+0x11a>
 104:	08f000ef          	jal	992 <printf>
      }
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int) st.size);
    }
    break;
  }
  close(fd);
 108:	8526                	mv	a0,s1
 10a:	496000ef          	jal	5a0 <close>
}
 10e:	26813083          	ld	ra,616(sp)
 112:	26013403          	ld	s0,608(sp)
 116:	25813483          	ld	s1,600(sp)
 11a:	25013903          	ld	s2,592(sp)
 11e:	24813983          	ld	s3,584(sp)
 122:	24013a03          	ld	s4,576(sp)
 126:	23813a83          	ld	s5,568(sp)
 12a:	27010113          	add	sp,sp,624
 12e:	8082                	ret
    fprintf(2, "ls: cannot open %s\n", path);
 130:	864a                	mv	a2,s2
 132:	00001597          	auipc	a1,0x1
 136:	9fe58593          	add	a1,a1,-1538 # b30 <malloc+0xea>
 13a:	4509                	li	a0,2
 13c:	02d000ef          	jal	968 <fprintf>
    return;
 140:	b7f9                	j	10e <ls+0x76>
    fprintf(2, "ls: cannot stat %s\n", path);
 142:	864a                	mv	a2,s2
 144:	00001597          	auipc	a1,0x1
 148:	a0458593          	add	a1,a1,-1532 # b48 <malloc+0x102>
 14c:	4509                	li	a0,2
 14e:	01b000ef          	jal	968 <fprintf>
    close(fd);
 152:	8526                	mv	a0,s1
 154:	44c000ef          	jal	5a0 <close>
    return;
 158:	bf5d                	j	10e <ls+0x76>
    if(strlen(path) + 1 + DIRSIZ + 1 > sizeof buf){
 15a:	854a                	mv	a0,s2
 15c:	15c000ef          	jal	2b8 <strlen>
 160:	2541                	addw	a0,a0,16
 162:	20000793          	li	a5,512
 166:	00a7f963          	bgeu	a5,a0,178 <ls+0xe0>
      printf("ls: path too long\n");
 16a:	00001517          	auipc	a0,0x1
 16e:	a0650513          	add	a0,a0,-1530 # b70 <malloc+0x12a>
 172:	021000ef          	jal	992 <printf>
      break;
 176:	bf49                	j	108 <ls+0x70>
    strcpy(buf, path);
 178:	85ca                	mv	a1,s2
 17a:	dc040513          	add	a0,s0,-576
 17e:	0f2000ef          	jal	270 <strcpy>
    p = buf+strlen(buf);
 182:	dc040513          	add	a0,s0,-576
 186:	132000ef          	jal	2b8 <strlen>
 18a:	1502                	sll	a0,a0,0x20
 18c:	9101                	srl	a0,a0,0x20
 18e:	dc040793          	add	a5,s0,-576
 192:	00a78933          	add	s2,a5,a0
    *p++ = '/';
 196:	00190993          	add	s3,s2,1
 19a:	02f00793          	li	a5,47
 19e:	00f90023          	sb	a5,0(s2)
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int) st.size);
 1a2:	00001a17          	auipc	s4,0x1
 1a6:	9bea0a13          	add	s4,s4,-1602 # b60 <malloc+0x11a>
        printf("ls: cannot stat %s\n", buf);
 1aa:	00001a97          	auipc	s5,0x1
 1ae:	99ea8a93          	add	s5,s5,-1634 # b48 <malloc+0x102>
    while(read(fd, &de, sizeof(de)) == sizeof(de)){
 1b2:	a031                	j	1be <ls+0x126>
        printf("ls: cannot stat %s\n", buf);
 1b4:	dc040593          	add	a1,s0,-576
 1b8:	8556                	mv	a0,s5
 1ba:	7d8000ef          	jal	992 <printf>
    while(read(fd, &de, sizeof(de)) == sizeof(de)){
 1be:	4641                	li	a2,16
 1c0:	db040593          	add	a1,s0,-592
 1c4:	8526                	mv	a0,s1
 1c6:	3ca000ef          	jal	590 <read>
 1ca:	47c1                	li	a5,16
 1cc:	f2f51ee3          	bne	a0,a5,108 <ls+0x70>
      if(de.inum == 0)
 1d0:	db045783          	lhu	a5,-592(s0)
 1d4:	d7ed                	beqz	a5,1be <ls+0x126>
      memmove(p, de.name, DIRSIZ);
 1d6:	4639                	li	a2,14
 1d8:	db240593          	add	a1,s0,-590
 1dc:	854e                	mv	a0,s3
 1de:	2ec000ef          	jal	4ca <memmove>
      p[DIRSIZ] = 0;
 1e2:	000907a3          	sb	zero,15(s2)
      if(stat(buf, &st) < 0){
 1e6:	d9840593          	add	a1,s0,-616
 1ea:	dc040513          	add	a0,s0,-576
 1ee:	1aa000ef          	jal	398 <stat>
 1f2:	fc0541e3          	bltz	a0,1b4 <ls+0x11c>
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int) st.size);
 1f6:	dc040513          	add	a0,s0,-576
 1fa:	e07ff0ef          	jal	0 <fmtname>
 1fe:	85aa                	mv	a1,a0
 200:	da842703          	lw	a4,-600(s0)
 204:	d9c42683          	lw	a3,-612(s0)
 208:	da041603          	lh	a2,-608(s0)
 20c:	8552                	mv	a0,s4
 20e:	784000ef          	jal	992 <printf>
 212:	b775                	j	1be <ls+0x126>

0000000000000214 <main>:

int
main(int argc, char *argv[])
{
 214:	1101                	add	sp,sp,-32
 216:	ec06                	sd	ra,24(sp)
 218:	e822                	sd	s0,16(sp)
 21a:	e426                	sd	s1,8(sp)
 21c:	e04a                	sd	s2,0(sp)
 21e:	1000                	add	s0,sp,32
  int i;

  if(argc < 2){
 220:	4785                	li	a5,1
 222:	02a7d563          	bge	a5,a0,24c <main+0x38>
 226:	00858493          	add	s1,a1,8
 22a:	ffe5091b          	addw	s2,a0,-2
 22e:	02091793          	sll	a5,s2,0x20
 232:	01d7d913          	srl	s2,a5,0x1d
 236:	05c1                	add	a1,a1,16
 238:	992e                	add	s2,s2,a1
    ls(".");
    exit(0);
  }
  for(i=1; i<argc; i++)
    ls(argv[i]);
 23a:	6088                	ld	a0,0(s1)
 23c:	e5dff0ef          	jal	98 <ls>
  for(i=1; i<argc; i++)
 240:	04a1                	add	s1,s1,8
 242:	ff249ce3          	bne	s1,s2,23a <main+0x26>
  exit(0);
 246:	4501                	li	a0,0
 248:	330000ef          	jal	578 <exit>
    ls(".");
 24c:	00001517          	auipc	a0,0x1
 250:	93c50513          	add	a0,a0,-1732 # b88 <malloc+0x142>
 254:	e45ff0ef          	jal	98 <ls>
    exit(0);
 258:	4501                	li	a0,0
 25a:	31e000ef          	jal	578 <exit>

000000000000025e <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
 25e:	1141                	add	sp,sp,-16
 260:	e406                	sd	ra,8(sp)
 262:	e022                	sd	s0,0(sp)
 264:	0800                	add	s0,sp,16
  extern int main();
  main();
 266:	fafff0ef          	jal	214 <main>
  exit(0);
 26a:	4501                	li	a0,0
 26c:	30c000ef          	jal	578 <exit>

0000000000000270 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 270:	1141                	add	sp,sp,-16
 272:	e422                	sd	s0,8(sp)
 274:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 276:	87aa                	mv	a5,a0
 278:	0585                	add	a1,a1,1
 27a:	0785                	add	a5,a5,1
 27c:	fff5c703          	lbu	a4,-1(a1)
 280:	fee78fa3          	sb	a4,-1(a5)
 284:	fb75                	bnez	a4,278 <strcpy+0x8>
    ;
  return os;
}
 286:	6422                	ld	s0,8(sp)
 288:	0141                	add	sp,sp,16
 28a:	8082                	ret

000000000000028c <strcmp>:

int
strcmp(const char *p, const char *q)
{
 28c:	1141                	add	sp,sp,-16
 28e:	e422                	sd	s0,8(sp)
 290:	0800                	add	s0,sp,16
  while(*p && *p == *q)
 292:	00054783          	lbu	a5,0(a0)
 296:	cb91                	beqz	a5,2aa <strcmp+0x1e>
 298:	0005c703          	lbu	a4,0(a1)
 29c:	00f71763          	bne	a4,a5,2aa <strcmp+0x1e>
    p++, q++;
 2a0:	0505                	add	a0,a0,1
 2a2:	0585                	add	a1,a1,1
  while(*p && *p == *q)
 2a4:	00054783          	lbu	a5,0(a0)
 2a8:	fbe5                	bnez	a5,298 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 2aa:	0005c503          	lbu	a0,0(a1)
}
 2ae:	40a7853b          	subw	a0,a5,a0
 2b2:	6422                	ld	s0,8(sp)
 2b4:	0141                	add	sp,sp,16
 2b6:	8082                	ret

00000000000002b8 <strlen>:

uint
strlen(const char *s)
{
 2b8:	1141                	add	sp,sp,-16
 2ba:	e422                	sd	s0,8(sp)
 2bc:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 2be:	00054783          	lbu	a5,0(a0)
 2c2:	cf91                	beqz	a5,2de <strlen+0x26>
 2c4:	0505                	add	a0,a0,1
 2c6:	87aa                	mv	a5,a0
 2c8:	86be                	mv	a3,a5
 2ca:	0785                	add	a5,a5,1
 2cc:	fff7c703          	lbu	a4,-1(a5)
 2d0:	ff65                	bnez	a4,2c8 <strlen+0x10>
 2d2:	40a6853b          	subw	a0,a3,a0
 2d6:	2505                	addw	a0,a0,1
    ;
  return n;
}
 2d8:	6422                	ld	s0,8(sp)
 2da:	0141                	add	sp,sp,16
 2dc:	8082                	ret
  for(n = 0; s[n]; n++)
 2de:	4501                	li	a0,0
 2e0:	bfe5                	j	2d8 <strlen+0x20>

00000000000002e2 <memset>:

void*
memset(void *dst, int c, uint n)
{
 2e2:	1141                	add	sp,sp,-16
 2e4:	e422                	sd	s0,8(sp)
 2e6:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2e8:	ca19                	beqz	a2,2fe <memset+0x1c>
 2ea:	87aa                	mv	a5,a0
 2ec:	1602                	sll	a2,a2,0x20
 2ee:	9201                	srl	a2,a2,0x20
 2f0:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2f4:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2f8:	0785                	add	a5,a5,1
 2fa:	fee79de3          	bne	a5,a4,2f4 <memset+0x12>
  }
  return dst;
}
 2fe:	6422                	ld	s0,8(sp)
 300:	0141                	add	sp,sp,16
 302:	8082                	ret

0000000000000304 <strchr>:

char*
strchr(const char *s, char c)
{
 304:	1141                	add	sp,sp,-16
 306:	e422                	sd	s0,8(sp)
 308:	0800                	add	s0,sp,16
  for(; *s; s++)
 30a:	00054783          	lbu	a5,0(a0)
 30e:	cb99                	beqz	a5,324 <strchr+0x20>
    if(*s == c)
 310:	00f58763          	beq	a1,a5,31e <strchr+0x1a>
  for(; *s; s++)
 314:	0505                	add	a0,a0,1
 316:	00054783          	lbu	a5,0(a0)
 31a:	fbfd                	bnez	a5,310 <strchr+0xc>
      return (char*)s;
  return 0;
 31c:	4501                	li	a0,0
}
 31e:	6422                	ld	s0,8(sp)
 320:	0141                	add	sp,sp,16
 322:	8082                	ret
  return 0;
 324:	4501                	li	a0,0
 326:	bfe5                	j	31e <strchr+0x1a>

0000000000000328 <gets>:

char*
gets(char *buf, int max)
{
 328:	711d                	add	sp,sp,-96
 32a:	ec86                	sd	ra,88(sp)
 32c:	e8a2                	sd	s0,80(sp)
 32e:	e4a6                	sd	s1,72(sp)
 330:	e0ca                	sd	s2,64(sp)
 332:	fc4e                	sd	s3,56(sp)
 334:	f852                	sd	s4,48(sp)
 336:	f456                	sd	s5,40(sp)
 338:	f05a                	sd	s6,32(sp)
 33a:	ec5e                	sd	s7,24(sp)
 33c:	1080                	add	s0,sp,96
 33e:	8baa                	mv	s7,a0
 340:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 342:	892a                	mv	s2,a0
 344:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 346:	4aa9                	li	s5,10
 348:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
 34a:	89a6                	mv	s3,s1
 34c:	2485                	addw	s1,s1,1
 34e:	0344d663          	bge	s1,s4,37a <gets+0x52>
    cc = read(0, &c, 1);
 352:	4605                	li	a2,1
 354:	faf40593          	add	a1,s0,-81
 358:	4501                	li	a0,0
 35a:	236000ef          	jal	590 <read>
    if(cc < 1)
 35e:	00a05e63          	blez	a0,37a <gets+0x52>
    buf[i++] = c;
 362:	faf44783          	lbu	a5,-81(s0)
 366:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 36a:	01578763          	beq	a5,s5,378 <gets+0x50>
 36e:	0905                	add	s2,s2,1
 370:	fd679de3          	bne	a5,s6,34a <gets+0x22>
  for(i=0; i+1 < max; ){
 374:	89a6                	mv	s3,s1
 376:	a011                	j	37a <gets+0x52>
 378:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 37a:	99de                	add	s3,s3,s7
 37c:	00098023          	sb	zero,0(s3)
  return buf;
}
 380:	855e                	mv	a0,s7
 382:	60e6                	ld	ra,88(sp)
 384:	6446                	ld	s0,80(sp)
 386:	64a6                	ld	s1,72(sp)
 388:	6906                	ld	s2,64(sp)
 38a:	79e2                	ld	s3,56(sp)
 38c:	7a42                	ld	s4,48(sp)
 38e:	7aa2                	ld	s5,40(sp)
 390:	7b02                	ld	s6,32(sp)
 392:	6be2                	ld	s7,24(sp)
 394:	6125                	add	sp,sp,96
 396:	8082                	ret

0000000000000398 <stat>:

int
stat(const char *n, struct stat *st)
{
 398:	1101                	add	sp,sp,-32
 39a:	ec06                	sd	ra,24(sp)
 39c:	e822                	sd	s0,16(sp)
 39e:	e426                	sd	s1,8(sp)
 3a0:	e04a                	sd	s2,0(sp)
 3a2:	1000                	add	s0,sp,32
 3a4:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 3a6:	4581                	li	a1,0
 3a8:	210000ef          	jal	5b8 <open>
  if(fd < 0)
 3ac:	02054163          	bltz	a0,3ce <stat+0x36>
 3b0:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 3b2:	85ca                	mv	a1,s2
 3b4:	21c000ef          	jal	5d0 <fstat>
 3b8:	892a                	mv	s2,a0
  close(fd);
 3ba:	8526                	mv	a0,s1
 3bc:	1e4000ef          	jal	5a0 <close>
  return r;
}
 3c0:	854a                	mv	a0,s2
 3c2:	60e2                	ld	ra,24(sp)
 3c4:	6442                	ld	s0,16(sp)
 3c6:	64a2                	ld	s1,8(sp)
 3c8:	6902                	ld	s2,0(sp)
 3ca:	6105                	add	sp,sp,32
 3cc:	8082                	ret
    return -1;
 3ce:	597d                	li	s2,-1
 3d0:	bfc5                	j	3c0 <stat+0x28>

00000000000003d2 <atoi>:

int
atoi(const char *s)
{
 3d2:	1141                	add	sp,sp,-16
 3d4:	e422                	sd	s0,8(sp)
 3d6:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 3d8:	00054683          	lbu	a3,0(a0)
 3dc:	fd06879b          	addw	a5,a3,-48
 3e0:	0ff7f793          	zext.b	a5,a5
 3e4:	4625                	li	a2,9
 3e6:	02f66863          	bltu	a2,a5,416 <atoi+0x44>
 3ea:	872a                	mv	a4,a0
  n = 0;
 3ec:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 3ee:	0705                	add	a4,a4,1
 3f0:	0025179b          	sllw	a5,a0,0x2
 3f4:	9fa9                	addw	a5,a5,a0
 3f6:	0017979b          	sllw	a5,a5,0x1
 3fa:	9fb5                	addw	a5,a5,a3
 3fc:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 400:	00074683          	lbu	a3,0(a4)
 404:	fd06879b          	addw	a5,a3,-48
 408:	0ff7f793          	zext.b	a5,a5
 40c:	fef671e3          	bgeu	a2,a5,3ee <atoi+0x1c>
  return n;
}
 410:	6422                	ld	s0,8(sp)
 412:	0141                	add	sp,sp,16
 414:	8082                	ret
  n = 0;
 416:	4501                	li	a0,0
 418:	bfe5                	j	410 <atoi+0x3e>

000000000000041a <itoa>:

char * itoa(int num) {
 41a:	1141                	add	sp,sp,-16
 41c:	e422                	sd	s0,8(sp)
 41e:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
 420:	cd35                	beqz	a0,49c <itoa+0x82>
 422:	00001617          	auipc	a2,0x1
 426:	bfe60613          	add	a2,a2,-1026 # 1020 <str.0>
 42a:	85b2                	mv	a1,a2
 42c:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
 42e:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
 430:	4829                	li	a6,10
 432:	88be                	mv	a7,a5
 434:	2785                	addw	a5,a5,1
 436:	030766bb          	remw	a3,a4,a6
 43a:	0306869b          	addw	a3,a3,48
 43e:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
 442:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
 446:	0585                	add	a1,a1,1
 448:	f76d                	bnez	a4,432 <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
 44a:	06054463          	bltz	a0,4b2 <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
 44e:	00001717          	auipc	a4,0x1
 452:	bd270713          	add	a4,a4,-1070 # 1020 <str.0>
 456:	973e                	add	a4,a4,a5
 458:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
 45c:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
 460:	02b05763          	blez	a1,48e <itoa+0x74>
 464:	86ba                	mv	a3,a4
 466:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
 46a:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
 46e:	fff6c503          	lbu	a0,-1(a3)
 472:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
 476:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
 47a:	fff5879b          	addw	a5,a1,-1
 47e:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
 482:	0605                	add	a2,a2,1
 484:	16fd                	add	a3,a3,-1
 486:	40f707bb          	subw	a5,a4,a5
 48a:	feb7c0e3          	blt	a5,a1,46a <itoa+0x50>
	}
	return str;
}
 48e:	00001517          	auipc	a0,0x1
 492:	b9250513          	add	a0,a0,-1134 # 1020 <str.0>
 496:	6422                	ld	s0,8(sp)
 498:	0141                	add	sp,sp,16
 49a:	8082                	ret
		str[i++] = '0'; // set string to "0"
 49c:	00001797          	auipc	a5,0x1
 4a0:	b8478793          	add	a5,a5,-1148 # 1020 <str.0>
 4a4:	03000713          	li	a4,48
 4a8:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
 4ac:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
 4b0:	bff9                	j	48e <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
 4b2:	00001717          	auipc	a4,0x1
 4b6:	b6e70713          	add	a4,a4,-1170 # 1020 <str.0>
 4ba:	97ba                	add	a5,a5,a4
 4bc:	02d00713          	li	a4,45
 4c0:	00e78023          	sb	a4,0(a5)
 4c4:	0028879b          	addw	a5,a7,2
 4c8:	b759                	j	44e <itoa+0x34>

00000000000004ca <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 4ca:	1141                	add	sp,sp,-16
 4cc:	e422                	sd	s0,8(sp)
 4ce:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 4d0:	02b57463          	bgeu	a0,a1,4f8 <memmove+0x2e>
    while(n-- > 0)
 4d4:	00c05f63          	blez	a2,4f2 <memmove+0x28>
 4d8:	1602                	sll	a2,a2,0x20
 4da:	9201                	srl	a2,a2,0x20
 4dc:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 4e0:	872a                	mv	a4,a0
      *dst++ = *src++;
 4e2:	0585                	add	a1,a1,1
 4e4:	0705                	add	a4,a4,1
 4e6:	fff5c683          	lbu	a3,-1(a1)
 4ea:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 4ee:	fee79ae3          	bne	a5,a4,4e2 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 4f2:	6422                	ld	s0,8(sp)
 4f4:	0141                	add	sp,sp,16
 4f6:	8082                	ret
    dst += n;
 4f8:	00c50733          	add	a4,a0,a2
    src += n;
 4fc:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 4fe:	fec05ae3          	blez	a2,4f2 <memmove+0x28>
 502:	fff6079b          	addw	a5,a2,-1
 506:	1782                	sll	a5,a5,0x20
 508:	9381                	srl	a5,a5,0x20
 50a:	fff7c793          	not	a5,a5
 50e:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 510:	15fd                	add	a1,a1,-1
 512:	177d                	add	a4,a4,-1
 514:	0005c683          	lbu	a3,0(a1)
 518:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 51c:	fee79ae3          	bne	a5,a4,510 <memmove+0x46>
 520:	bfc9                	j	4f2 <memmove+0x28>

0000000000000522 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 522:	1141                	add	sp,sp,-16
 524:	e422                	sd	s0,8(sp)
 526:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 528:	ca05                	beqz	a2,558 <memcmp+0x36>
 52a:	fff6069b          	addw	a3,a2,-1
 52e:	1682                	sll	a3,a3,0x20
 530:	9281                	srl	a3,a3,0x20
 532:	0685                	add	a3,a3,1
 534:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 536:	00054783          	lbu	a5,0(a0)
 53a:	0005c703          	lbu	a4,0(a1)
 53e:	00e79863          	bne	a5,a4,54e <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 542:	0505                	add	a0,a0,1
    p2++;
 544:	0585                	add	a1,a1,1
  while (n-- > 0) {
 546:	fed518e3          	bne	a0,a3,536 <memcmp+0x14>
  }
  return 0;
 54a:	4501                	li	a0,0
 54c:	a019                	j	552 <memcmp+0x30>
      return *p1 - *p2;
 54e:	40e7853b          	subw	a0,a5,a4
}
 552:	6422                	ld	s0,8(sp)
 554:	0141                	add	sp,sp,16
 556:	8082                	ret
  return 0;
 558:	4501                	li	a0,0
 55a:	bfe5                	j	552 <memcmp+0x30>

000000000000055c <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 55c:	1141                	add	sp,sp,-16
 55e:	e406                	sd	ra,8(sp)
 560:	e022                	sd	s0,0(sp)
 562:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
 564:	f67ff0ef          	jal	4ca <memmove>
}
 568:	60a2                	ld	ra,8(sp)
 56a:	6402                	ld	s0,0(sp)
 56c:	0141                	add	sp,sp,16
 56e:	8082                	ret

0000000000000570 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 570:	4885                	li	a7,1
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <exit>:
.global exit
exit:
 li a7, SYS_exit
 578:	4889                	li	a7,2
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <wait>:
.global wait
wait:
 li a7, SYS_wait
 580:	488d                	li	a7,3
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 588:	4891                	li	a7,4
 ecall
 58a:	00000073          	ecall
 ret
 58e:	8082                	ret

0000000000000590 <read>:
.global read
read:
 li a7, SYS_read
 590:	4895                	li	a7,5
 ecall
 592:	00000073          	ecall
 ret
 596:	8082                	ret

0000000000000598 <write>:
.global write
write:
 li a7, SYS_write
 598:	48c1                	li	a7,16
 ecall
 59a:	00000073          	ecall
 ret
 59e:	8082                	ret

00000000000005a0 <close>:
.global close
close:
 li a7, SYS_close
 5a0:	48d5                	li	a7,21
 ecall
 5a2:	00000073          	ecall
 ret
 5a6:	8082                	ret

00000000000005a8 <kill>:
.global kill
kill:
 li a7, SYS_kill
 5a8:	4899                	li	a7,6
 ecall
 5aa:	00000073          	ecall
 ret
 5ae:	8082                	ret

00000000000005b0 <exec>:
.global exec
exec:
 li a7, SYS_exec
 5b0:	489d                	li	a7,7
 ecall
 5b2:	00000073          	ecall
 ret
 5b6:	8082                	ret

00000000000005b8 <open>:
.global open
open:
 li a7, SYS_open
 5b8:	48bd                	li	a7,15
 ecall
 5ba:	00000073          	ecall
 ret
 5be:	8082                	ret

00000000000005c0 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 5c0:	48c5                	li	a7,17
 ecall
 5c2:	00000073          	ecall
 ret
 5c6:	8082                	ret

00000000000005c8 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 5c8:	48c9                	li	a7,18
 ecall
 5ca:	00000073          	ecall
 ret
 5ce:	8082                	ret

00000000000005d0 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 5d0:	48a1                	li	a7,8
 ecall
 5d2:	00000073          	ecall
 ret
 5d6:	8082                	ret

00000000000005d8 <link>:
.global link
link:
 li a7, SYS_link
 5d8:	48cd                	li	a7,19
 ecall
 5da:	00000073          	ecall
 ret
 5de:	8082                	ret

00000000000005e0 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 5e0:	48d1                	li	a7,20
 ecall
 5e2:	00000073          	ecall
 ret
 5e6:	8082                	ret

00000000000005e8 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 5e8:	48a5                	li	a7,9
 ecall
 5ea:	00000073          	ecall
 ret
 5ee:	8082                	ret

00000000000005f0 <dup>:
.global dup
dup:
 li a7, SYS_dup
 5f0:	48a9                	li	a7,10
 ecall
 5f2:	00000073          	ecall
 ret
 5f6:	8082                	ret

00000000000005f8 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 5f8:	48ad                	li	a7,11
 ecall
 5fa:	00000073          	ecall
 ret
 5fe:	8082                	ret

0000000000000600 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 600:	48b1                	li	a7,12
 ecall
 602:	00000073          	ecall
 ret
 606:	8082                	ret

0000000000000608 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 608:	48b5                	li	a7,13
 ecall
 60a:	00000073          	ecall
 ret
 60e:	8082                	ret

0000000000000610 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 610:	48b9                	li	a7,14
 ecall
 612:	00000073          	ecall
 ret
 616:	8082                	ret

0000000000000618 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 618:	1101                	add	sp,sp,-32
 61a:	ec06                	sd	ra,24(sp)
 61c:	e822                	sd	s0,16(sp)
 61e:	1000                	add	s0,sp,32
 620:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 624:	4605                	li	a2,1
 626:	fef40593          	add	a1,s0,-17
 62a:	f6fff0ef          	jal	598 <write>
}
 62e:	60e2                	ld	ra,24(sp)
 630:	6442                	ld	s0,16(sp)
 632:	6105                	add	sp,sp,32
 634:	8082                	ret

0000000000000636 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 636:	7139                	add	sp,sp,-64
 638:	fc06                	sd	ra,56(sp)
 63a:	f822                	sd	s0,48(sp)
 63c:	f426                	sd	s1,40(sp)
 63e:	f04a                	sd	s2,32(sp)
 640:	ec4e                	sd	s3,24(sp)
 642:	0080                	add	s0,sp,64
 644:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 646:	c299                	beqz	a3,64c <printint+0x16>
 648:	0805c763          	bltz	a1,6d6 <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 64c:	2581                	sext.w	a1,a1
  neg = 0;
 64e:	4881                	li	a7,0
 650:	fc040693          	add	a3,s0,-64
  }

  i = 0;
 654:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 656:	2601                	sext.w	a2,a2
 658:	00000517          	auipc	a0,0x0
 65c:	54050513          	add	a0,a0,1344 # b98 <digits>
 660:	883a                	mv	a6,a4
 662:	2705                	addw	a4,a4,1
 664:	02c5f7bb          	remuw	a5,a1,a2
 668:	1782                	sll	a5,a5,0x20
 66a:	9381                	srl	a5,a5,0x20
 66c:	97aa                	add	a5,a5,a0
 66e:	0007c783          	lbu	a5,0(a5)
 672:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 676:	0005879b          	sext.w	a5,a1
 67a:	02c5d5bb          	divuw	a1,a1,a2
 67e:	0685                	add	a3,a3,1
 680:	fec7f0e3          	bgeu	a5,a2,660 <printint+0x2a>
  if(neg)
 684:	00088c63          	beqz	a7,69c <printint+0x66>
    buf[i++] = '-';
 688:	fd070793          	add	a5,a4,-48
 68c:	00878733          	add	a4,a5,s0
 690:	02d00793          	li	a5,45
 694:	fef70823          	sb	a5,-16(a4)
 698:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
 69c:	02e05663          	blez	a4,6c8 <printint+0x92>
 6a0:	fc040793          	add	a5,s0,-64
 6a4:	00e78933          	add	s2,a5,a4
 6a8:	fff78993          	add	s3,a5,-1
 6ac:	99ba                	add	s3,s3,a4
 6ae:	377d                	addw	a4,a4,-1
 6b0:	1702                	sll	a4,a4,0x20
 6b2:	9301                	srl	a4,a4,0x20
 6b4:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 6b8:	fff94583          	lbu	a1,-1(s2)
 6bc:	8526                	mv	a0,s1
 6be:	f5bff0ef          	jal	618 <putc>
  while(--i >= 0)
 6c2:	197d                	add	s2,s2,-1
 6c4:	ff391ae3          	bne	s2,s3,6b8 <printint+0x82>
}
 6c8:	70e2                	ld	ra,56(sp)
 6ca:	7442                	ld	s0,48(sp)
 6cc:	74a2                	ld	s1,40(sp)
 6ce:	7902                	ld	s2,32(sp)
 6d0:	69e2                	ld	s3,24(sp)
 6d2:	6121                	add	sp,sp,64
 6d4:	8082                	ret
    x = -xx;
 6d6:	40b005bb          	negw	a1,a1
    neg = 1;
 6da:	4885                	li	a7,1
    x = -xx;
 6dc:	bf95                	j	650 <printint+0x1a>

00000000000006de <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 6de:	711d                	add	sp,sp,-96
 6e0:	ec86                	sd	ra,88(sp)
 6e2:	e8a2                	sd	s0,80(sp)
 6e4:	e4a6                	sd	s1,72(sp)
 6e6:	e0ca                	sd	s2,64(sp)
 6e8:	fc4e                	sd	s3,56(sp)
 6ea:	f852                	sd	s4,48(sp)
 6ec:	f456                	sd	s5,40(sp)
 6ee:	f05a                	sd	s6,32(sp)
 6f0:	ec5e                	sd	s7,24(sp)
 6f2:	e862                	sd	s8,16(sp)
 6f4:	e466                	sd	s9,8(sp)
 6f6:	e06a                	sd	s10,0(sp)
 6f8:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 6fa:	0005c903          	lbu	s2,0(a1)
 6fe:	24090763          	beqz	s2,94c <vprintf+0x26e>
 702:	8b2a                	mv	s6,a0
 704:	8a2e                	mv	s4,a1
 706:	8bb2                	mv	s7,a2
  state = 0;
 708:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 70a:	4481                	li	s1,0
 70c:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 70e:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 712:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 716:	06c00c93          	li	s9,108
 71a:	a005                	j	73a <vprintf+0x5c>
        putc(fd, c0);
 71c:	85ca                	mv	a1,s2
 71e:	855a                	mv	a0,s6
 720:	ef9ff0ef          	jal	618 <putc>
 724:	a019                	j	72a <vprintf+0x4c>
    } else if(state == '%'){
 726:	03598263          	beq	s3,s5,74a <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
 72a:	2485                	addw	s1,s1,1
 72c:	8726                	mv	a4,s1
 72e:	009a07b3          	add	a5,s4,s1
 732:	0007c903          	lbu	s2,0(a5)
 736:	20090b63          	beqz	s2,94c <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
 73a:	0009079b          	sext.w	a5,s2
    if(state == 0){
 73e:	fe0994e3          	bnez	s3,726 <vprintf+0x48>
      if(c0 == '%'){
 742:	fd579de3          	bne	a5,s5,71c <vprintf+0x3e>
        state = '%';
 746:	89be                	mv	s3,a5
 748:	b7cd                	j	72a <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
 74a:	c7c9                	beqz	a5,7d4 <vprintf+0xf6>
 74c:	00ea06b3          	add	a3,s4,a4
 750:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 754:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
 756:	c681                	beqz	a3,75e <vprintf+0x80>
 758:	9752                	add	a4,a4,s4
 75a:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
 75e:	03878f63          	beq	a5,s8,79c <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
 762:	05978963          	beq	a5,s9,7b4 <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
 766:	07500713          	li	a4,117
 76a:	0ee78363          	beq	a5,a4,850 <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
 76e:	07800713          	li	a4,120
 772:	12e78563          	beq	a5,a4,89c <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
 776:	07000713          	li	a4,112
 77a:	14e78a63          	beq	a5,a4,8ce <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
 77e:	07300713          	li	a4,115
 782:	18e78863          	beq	a5,a4,912 <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
 786:	02500713          	li	a4,37
 78a:	04e79563          	bne	a5,a4,7d4 <vprintf+0xf6>
        putc(fd, '%');
 78e:	02500593          	li	a1,37
 792:	855a                	mv	a0,s6
 794:	e85ff0ef          	jal	618 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
 798:	4981                	li	s3,0
 79a:	bf41                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
 79c:	008b8913          	add	s2,s7,8
 7a0:	4685                	li	a3,1
 7a2:	4629                	li	a2,10
 7a4:	000ba583          	lw	a1,0(s7)
 7a8:	855a                	mv	a0,s6
 7aa:	e8dff0ef          	jal	636 <printint>
 7ae:	8bca                	mv	s7,s2
      state = 0;
 7b0:	4981                	li	s3,0
 7b2:	bfa5                	j	72a <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
 7b4:	06400793          	li	a5,100
 7b8:	02f68963          	beq	a3,a5,7ea <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 7bc:	06c00793          	li	a5,108
 7c0:	04f68263          	beq	a3,a5,804 <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
 7c4:	07500793          	li	a5,117
 7c8:	0af68063          	beq	a3,a5,868 <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
 7cc:	07800793          	li	a5,120
 7d0:	0ef68263          	beq	a3,a5,8b4 <vprintf+0x1d6>
        putc(fd, '%');
 7d4:	02500593          	li	a1,37
 7d8:	855a                	mv	a0,s6
 7da:	e3fff0ef          	jal	618 <putc>
        putc(fd, c0);
 7de:	85ca                	mv	a1,s2
 7e0:	855a                	mv	a0,s6
 7e2:	e37ff0ef          	jal	618 <putc>
      state = 0;
 7e6:	4981                	li	s3,0
 7e8:	b789                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 7ea:	008b8913          	add	s2,s7,8
 7ee:	4685                	li	a3,1
 7f0:	4629                	li	a2,10
 7f2:	000ba583          	lw	a1,0(s7)
 7f6:	855a                	mv	a0,s6
 7f8:	e3fff0ef          	jal	636 <printint>
        i += 1;
 7fc:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 7fe:	8bca                	mv	s7,s2
      state = 0;
 800:	4981                	li	s3,0
        i += 1;
 802:	b725                	j	72a <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 804:	06400793          	li	a5,100
 808:	02f60763          	beq	a2,a5,836 <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 80c:	07500793          	li	a5,117
 810:	06f60963          	beq	a2,a5,882 <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 814:	07800793          	li	a5,120
 818:	faf61ee3          	bne	a2,a5,7d4 <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
 81c:	008b8913          	add	s2,s7,8
 820:	4681                	li	a3,0
 822:	4641                	li	a2,16
 824:	000ba583          	lw	a1,0(s7)
 828:	855a                	mv	a0,s6
 82a:	e0dff0ef          	jal	636 <printint>
        i += 2;
 82e:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 830:	8bca                	mv	s7,s2
      state = 0;
 832:	4981                	li	s3,0
        i += 2;
 834:	bddd                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 836:	008b8913          	add	s2,s7,8
 83a:	4685                	li	a3,1
 83c:	4629                	li	a2,10
 83e:	000ba583          	lw	a1,0(s7)
 842:	855a                	mv	a0,s6
 844:	df3ff0ef          	jal	636 <printint>
        i += 2;
 848:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 84a:	8bca                	mv	s7,s2
      state = 0;
 84c:	4981                	li	s3,0
        i += 2;
 84e:	bdf1                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
 850:	008b8913          	add	s2,s7,8
 854:	4681                	li	a3,0
 856:	4629                	li	a2,10
 858:	000ba583          	lw	a1,0(s7)
 85c:	855a                	mv	a0,s6
 85e:	dd9ff0ef          	jal	636 <printint>
 862:	8bca                	mv	s7,s2
      state = 0;
 864:	4981                	li	s3,0
 866:	b5d1                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 868:	008b8913          	add	s2,s7,8
 86c:	4681                	li	a3,0
 86e:	4629                	li	a2,10
 870:	000ba583          	lw	a1,0(s7)
 874:	855a                	mv	a0,s6
 876:	dc1ff0ef          	jal	636 <printint>
        i += 1;
 87a:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 87c:	8bca                	mv	s7,s2
      state = 0;
 87e:	4981                	li	s3,0
        i += 1;
 880:	b56d                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 882:	008b8913          	add	s2,s7,8
 886:	4681                	li	a3,0
 888:	4629                	li	a2,10
 88a:	000ba583          	lw	a1,0(s7)
 88e:	855a                	mv	a0,s6
 890:	da7ff0ef          	jal	636 <printint>
        i += 2;
 894:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 896:	8bca                	mv	s7,s2
      state = 0;
 898:	4981                	li	s3,0
        i += 2;
 89a:	bd41                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
 89c:	008b8913          	add	s2,s7,8
 8a0:	4681                	li	a3,0
 8a2:	4641                	li	a2,16
 8a4:	000ba583          	lw	a1,0(s7)
 8a8:	855a                	mv	a0,s6
 8aa:	d8dff0ef          	jal	636 <printint>
 8ae:	8bca                	mv	s7,s2
      state = 0;
 8b0:	4981                	li	s3,0
 8b2:	bda5                	j	72a <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
 8b4:	008b8913          	add	s2,s7,8
 8b8:	4681                	li	a3,0
 8ba:	4641                	li	a2,16
 8bc:	000ba583          	lw	a1,0(s7)
 8c0:	855a                	mv	a0,s6
 8c2:	d75ff0ef          	jal	636 <printint>
        i += 1;
 8c6:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 8c8:	8bca                	mv	s7,s2
      state = 0;
 8ca:	4981                	li	s3,0
        i += 1;
 8cc:	bdb9                	j	72a <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
 8ce:	008b8d13          	add	s10,s7,8
 8d2:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 8d6:	03000593          	li	a1,48
 8da:	855a                	mv	a0,s6
 8dc:	d3dff0ef          	jal	618 <putc>
  putc(fd, 'x');
 8e0:	07800593          	li	a1,120
 8e4:	855a                	mv	a0,s6
 8e6:	d33ff0ef          	jal	618 <putc>
 8ea:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 8ec:	00000b97          	auipc	s7,0x0
 8f0:	2acb8b93          	add	s7,s7,684 # b98 <digits>
 8f4:	03c9d793          	srl	a5,s3,0x3c
 8f8:	97de                	add	a5,a5,s7
 8fa:	0007c583          	lbu	a1,0(a5)
 8fe:	855a                	mv	a0,s6
 900:	d19ff0ef          	jal	618 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 904:	0992                	sll	s3,s3,0x4
 906:	397d                	addw	s2,s2,-1
 908:	fe0916e3          	bnez	s2,8f4 <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
 90c:	8bea                	mv	s7,s10
      state = 0;
 90e:	4981                	li	s3,0
 910:	bd29                	j	72a <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
 912:	008b8993          	add	s3,s7,8
 916:	000bb903          	ld	s2,0(s7)
 91a:	00090f63          	beqz	s2,938 <vprintf+0x25a>
        for(; *s; s++)
 91e:	00094583          	lbu	a1,0(s2)
 922:	c195                	beqz	a1,946 <vprintf+0x268>
          putc(fd, *s);
 924:	855a                	mv	a0,s6
 926:	cf3ff0ef          	jal	618 <putc>
        for(; *s; s++)
 92a:	0905                	add	s2,s2,1
 92c:	00094583          	lbu	a1,0(s2)
 930:	f9f5                	bnez	a1,924 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 932:	8bce                	mv	s7,s3
      state = 0;
 934:	4981                	li	s3,0
 936:	bbd5                	j	72a <vprintf+0x4c>
          s = "(null)";
 938:	00000917          	auipc	s2,0x0
 93c:	25890913          	add	s2,s2,600 # b90 <malloc+0x14a>
        for(; *s; s++)
 940:	02800593          	li	a1,40
 944:	b7c5                	j	924 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 946:	8bce                	mv	s7,s3
      state = 0;
 948:	4981                	li	s3,0
 94a:	b3c5                	j	72a <vprintf+0x4c>
    }
  }
}
 94c:	60e6                	ld	ra,88(sp)
 94e:	6446                	ld	s0,80(sp)
 950:	64a6                	ld	s1,72(sp)
 952:	6906                	ld	s2,64(sp)
 954:	79e2                	ld	s3,56(sp)
 956:	7a42                	ld	s4,48(sp)
 958:	7aa2                	ld	s5,40(sp)
 95a:	7b02                	ld	s6,32(sp)
 95c:	6be2                	ld	s7,24(sp)
 95e:	6c42                	ld	s8,16(sp)
 960:	6ca2                	ld	s9,8(sp)
 962:	6d02                	ld	s10,0(sp)
 964:	6125                	add	sp,sp,96
 966:	8082                	ret

0000000000000968 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 968:	715d                	add	sp,sp,-80
 96a:	ec06                	sd	ra,24(sp)
 96c:	e822                	sd	s0,16(sp)
 96e:	1000                	add	s0,sp,32
 970:	e010                	sd	a2,0(s0)
 972:	e414                	sd	a3,8(s0)
 974:	e818                	sd	a4,16(s0)
 976:	ec1c                	sd	a5,24(s0)
 978:	03043023          	sd	a6,32(s0)
 97c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 980:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 984:	8622                	mv	a2,s0
 986:	d59ff0ef          	jal	6de <vprintf>
}
 98a:	60e2                	ld	ra,24(sp)
 98c:	6442                	ld	s0,16(sp)
 98e:	6161                	add	sp,sp,80
 990:	8082                	ret

0000000000000992 <printf>:

void
printf(const char *fmt, ...)
{
 992:	711d                	add	sp,sp,-96
 994:	ec06                	sd	ra,24(sp)
 996:	e822                	sd	s0,16(sp)
 998:	1000                	add	s0,sp,32
 99a:	e40c                	sd	a1,8(s0)
 99c:	e810                	sd	a2,16(s0)
 99e:	ec14                	sd	a3,24(s0)
 9a0:	f018                	sd	a4,32(s0)
 9a2:	f41c                	sd	a5,40(s0)
 9a4:	03043823          	sd	a6,48(s0)
 9a8:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 9ac:	00840613          	add	a2,s0,8
 9b0:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 9b4:	85aa                	mv	a1,a0
 9b6:	4505                	li	a0,1
 9b8:	d27ff0ef          	jal	6de <vprintf>
}
 9bc:	60e2                	ld	ra,24(sp)
 9be:	6442                	ld	s0,16(sp)
 9c0:	6125                	add	sp,sp,96
 9c2:	8082                	ret

00000000000009c4 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 9c4:	1141                	add	sp,sp,-16
 9c6:	e422                	sd	s0,8(sp)
 9c8:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 9ca:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9ce:	00000797          	auipc	a5,0x0
 9d2:	6327b783          	ld	a5,1586(a5) # 1000 <freep>
 9d6:	a02d                	j	a00 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 9d8:	4618                	lw	a4,8(a2)
 9da:	9f2d                	addw	a4,a4,a1
 9dc:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 9e0:	6398                	ld	a4,0(a5)
 9e2:	6310                	ld	a2,0(a4)
 9e4:	a83d                	j	a22 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 9e6:	ff852703          	lw	a4,-8(a0)
 9ea:	9f31                	addw	a4,a4,a2
 9ec:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 9ee:	ff053683          	ld	a3,-16(a0)
 9f2:	a091                	j	a36 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9f4:	6398                	ld	a4,0(a5)
 9f6:	00e7e463          	bltu	a5,a4,9fe <free+0x3a>
 9fa:	00e6ea63          	bltu	a3,a4,a0e <free+0x4a>
{
 9fe:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 a00:	fed7fae3          	bgeu	a5,a3,9f4 <free+0x30>
 a04:	6398                	ld	a4,0(a5)
 a06:	00e6e463          	bltu	a3,a4,a0e <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 a0a:	fee7eae3          	bltu	a5,a4,9fe <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 a0e:	ff852583          	lw	a1,-8(a0)
 a12:	6390                	ld	a2,0(a5)
 a14:	02059813          	sll	a6,a1,0x20
 a18:	01c85713          	srl	a4,a6,0x1c
 a1c:	9736                	add	a4,a4,a3
 a1e:	fae60de3          	beq	a2,a4,9d8 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 a22:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 a26:	4790                	lw	a2,8(a5)
 a28:	02061593          	sll	a1,a2,0x20
 a2c:	01c5d713          	srl	a4,a1,0x1c
 a30:	973e                	add	a4,a4,a5
 a32:	fae68ae3          	beq	a3,a4,9e6 <free+0x22>
    p->s.ptr = bp->s.ptr;
 a36:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 a38:	00000717          	auipc	a4,0x0
 a3c:	5cf73423          	sd	a5,1480(a4) # 1000 <freep>
}
 a40:	6422                	ld	s0,8(sp)
 a42:	0141                	add	sp,sp,16
 a44:	8082                	ret

0000000000000a46 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 a46:	7139                	add	sp,sp,-64
 a48:	fc06                	sd	ra,56(sp)
 a4a:	f822                	sd	s0,48(sp)
 a4c:	f426                	sd	s1,40(sp)
 a4e:	f04a                	sd	s2,32(sp)
 a50:	ec4e                	sd	s3,24(sp)
 a52:	e852                	sd	s4,16(sp)
 a54:	e456                	sd	s5,8(sp)
 a56:	e05a                	sd	s6,0(sp)
 a58:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a5a:	02051493          	sll	s1,a0,0x20
 a5e:	9081                	srl	s1,s1,0x20
 a60:	04bd                	add	s1,s1,15
 a62:	8091                	srl	s1,s1,0x4
 a64:	0014899b          	addw	s3,s1,1
 a68:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
 a6a:	00000517          	auipc	a0,0x0
 a6e:	59653503          	ld	a0,1430(a0) # 1000 <freep>
 a72:	c515                	beqz	a0,a9e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a74:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a76:	4798                	lw	a4,8(a5)
 a78:	02977f63          	bgeu	a4,s1,ab6 <malloc+0x70>
  if(nu < 4096)
 a7c:	8a4e                	mv	s4,s3
 a7e:	0009871b          	sext.w	a4,s3
 a82:	6685                	lui	a3,0x1
 a84:	00d77363          	bgeu	a4,a3,a8a <malloc+0x44>
 a88:	6a05                	lui	s4,0x1
 a8a:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a8e:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a92:	00000917          	auipc	s2,0x0
 a96:	56e90913          	add	s2,s2,1390 # 1000 <freep>
  if(p == (char*)-1)
 a9a:	5afd                	li	s5,-1
 a9c:	a885                	j	b0c <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
 a9e:	00000797          	auipc	a5,0x0
 aa2:	59a78793          	add	a5,a5,1434 # 1038 <base>
 aa6:	00000717          	auipc	a4,0x0
 aaa:	54f73d23          	sd	a5,1370(a4) # 1000 <freep>
 aae:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 ab0:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 ab4:	b7e1                	j	a7c <malloc+0x36>
      if(p->s.size == nunits)
 ab6:	02e48c63          	beq	s1,a4,aee <malloc+0xa8>
        p->s.size -= nunits;
 aba:	4137073b          	subw	a4,a4,s3
 abe:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ac0:	02071693          	sll	a3,a4,0x20
 ac4:	01c6d713          	srl	a4,a3,0x1c
 ac8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 aca:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 ace:	00000717          	auipc	a4,0x0
 ad2:	52a73923          	sd	a0,1330(a4) # 1000 <freep>
      return (void*)(p + 1);
 ad6:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 ada:	70e2                	ld	ra,56(sp)
 adc:	7442                	ld	s0,48(sp)
 ade:	74a2                	ld	s1,40(sp)
 ae0:	7902                	ld	s2,32(sp)
 ae2:	69e2                	ld	s3,24(sp)
 ae4:	6a42                	ld	s4,16(sp)
 ae6:	6aa2                	ld	s5,8(sp)
 ae8:	6b02                	ld	s6,0(sp)
 aea:	6121                	add	sp,sp,64
 aec:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 aee:	6398                	ld	a4,0(a5)
 af0:	e118                	sd	a4,0(a0)
 af2:	bff1                	j	ace <malloc+0x88>
  hp->s.size = nu;
 af4:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 af8:	0541                	add	a0,a0,16
 afa:	ecbff0ef          	jal	9c4 <free>
  return freep;
 afe:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 b02:	dd61                	beqz	a0,ada <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 b04:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 b06:	4798                	lw	a4,8(a5)
 b08:	fa9777e3          	bgeu	a4,s1,ab6 <malloc+0x70>
    if(p == freep)
 b0c:	00093703          	ld	a4,0(s2)
 b10:	853e                	mv	a0,a5
 b12:	fef719e3          	bne	a4,a5,b04 <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
 b16:	8552                	mv	a0,s4
 b18:	ae9ff0ef          	jal	600 <sbrk>
  if(p == (char*)-1)
 b1c:	fd551ce3          	bne	a0,s5,af4 <malloc+0xae>
        return 0;
 b20:	4501                	li	a0,0
 b22:	bf65                	j	ada <malloc+0x94>
