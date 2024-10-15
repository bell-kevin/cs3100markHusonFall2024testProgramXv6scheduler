
user/_rrtest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
// rrtest.c - Driver program to test the round robin scheduler

#include "kernel/types.h"
#include "user/user.h"

int main(int argc, char* argv[]) {
   0:	7159                	add	sp,sp,-112
   2:	f486                	sd	ra,104(sp)
   4:	f0a2                	sd	s0,96(sp)
   6:	eca6                	sd	s1,88(sp)
   8:	e8ca                	sd	s2,80(sp)
   a:	e4ce                	sd	s3,72(sp)
   c:	1880                	add	s0,sp,112
    int numchild = 2;  // Number of children to create
    char *args[5];
    int pid;           // Process id returned from fork
    char childnum[10]; // String used as an arg for exec

    if (argc < 2) {
   e:	4785                	li	a5,1
  10:	02a7db63          	bge	a5,a0,46 <main+0x46>
        printf("Usage: rrtest number_to_count_to [number_of_children]\n");
        return 0; // return zero if printing usage
    } else {
        args[1] = argv[1];  // just pass the number to count to as arg
  14:	659c                	ld	a5,8(a1)
  16:	faf43823          	sd	a5,-80(s0)
        if (argc >= 3) { // if there are going to be more than two children
  1a:	4789                	li	a5,2
  1c:	02a7cc63          	blt	a5,a0,54 <main+0x54>
            numchild = atoi(argv[2]);
        }
    }

    args[0] = "forkchi";  // first arg is the name of the program
  20:	00001797          	auipc	a5,0x1
  24:	9a878793          	add	a5,a5,-1624 # 9c8 <malloc+0x11a>
  28:	faf43423          	sd	a5,-88(s0)
    args[2] = childnum;   // this is an optional child number argument
  2c:	f9840793          	add	a5,s0,-104
  30:	faf43c23          	sd	a5,-72(s0)
    args[3] = (char *) 0; // says this is the end of the command line
  34:	fc043023          	sd	zero,-64(s0)
    int numchild = 2;  // Number of children to create
  38:	4909                	li	s2,2
  3a:	4481                	li	s1,0
    // Now we create the child procs and exec them
    for (i = 0; i < numchild; i++) {
        pid = fork();
        if (pid == 0) {    // a pid of zero indicates you are in the child
            strcpy(childnum, itoa(i)); // get the child num
            exec("forkchi", args);
  3c:	00001997          	auipc	s3,0x1
  40:	98c98993          	add	s3,s3,-1652 # 9c8 <malloc+0x11a>
  44:	a081                	j	84 <main+0x84>
        printf("Usage: rrtest number_to_count_to [number_of_children]\n");
  46:	00001517          	auipc	a0,0x1
  4a:	94a50513          	add	a0,a0,-1718 # 990 <malloc+0xe2>
  4e:	7ac000ef          	jal	7fa <printf>
        return 0; // return zero if printing usage
  52:	a095                	j	b6 <main+0xb6>
            numchild = atoi(argv[2]);
  54:	6988                	ld	a0,16(a1)
  56:	1e4000ef          	jal	23a <atoi>
  5a:	892a                	mv	s2,a0
    args[0] = "forkchi";  // first arg is the name of the program
  5c:	00001797          	auipc	a5,0x1
  60:	96c78793          	add	a5,a5,-1684 # 9c8 <malloc+0x11a>
  64:	faf43423          	sd	a5,-88(s0)
    args[2] = childnum;   // this is an optional child number argument
  68:	f9840793          	add	a5,s0,-104
  6c:	faf43c23          	sd	a5,-72(s0)
    args[3] = (char *) 0; // says this is the end of the command line
  70:	fc043023          	sd	zero,-64(s0)
    for (i = 0; i < numchild; i++) {
  74:	fca043e3          	bgtz	a0,3a <main+0x3a>
  78:	a83d                	j	b6 <main+0xb6>
  7a:	0014879b          	addw	a5,s1,1
  7e:	03278463          	beq	a5,s2,a6 <main+0xa6>
  82:	84be                	mv	s1,a5
        pid = fork();
  84:	354000ef          	jal	3d8 <fork>
        if (pid == 0) {    // a pid of zero indicates you are in the child
  88:	f96d                	bnez	a0,7a <main+0x7a>
            strcpy(childnum, itoa(i)); // get the child num
  8a:	8526                	mv	a0,s1
  8c:	1f6000ef          	jal	282 <itoa>
  90:	85aa                	mv	a1,a0
  92:	f9840513          	add	a0,s0,-104
  96:	042000ef          	jal	d8 <strcpy>
            exec("forkchi", args);
  9a:	fa840593          	add	a1,s0,-88
  9e:	854e                	mv	a0,s3
  a0:	378000ef          	jal	418 <exec>
  a4:	bfd9                	j	7a <main+0x7a>
        }
    }

    // After we fork all the children, wait for them so they don't become ZOMBIES!!!
    for (i = 0; i < numchild; i++) {
  a6:	4901                	li	s2,0
        wait(0);
  a8:	4501                	li	a0,0
  aa:	33e000ef          	jal	3e8 <wait>
    for (i = 0; i < numchild; i++) {
  ae:	87ca                	mv	a5,s2
  b0:	2905                	addw	s2,s2,1
  b2:	fef49be3          	bne	s1,a5,a8 <main+0xa8>
    }

    return 0;
}
  b6:	4501                	li	a0,0
  b8:	70a6                	ld	ra,104(sp)
  ba:	7406                	ld	s0,96(sp)
  bc:	64e6                	ld	s1,88(sp)
  be:	6946                	ld	s2,80(sp)
  c0:	69a6                	ld	s3,72(sp)
  c2:	6165                	add	sp,sp,112
  c4:	8082                	ret

00000000000000c6 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
  c6:	1141                	add	sp,sp,-16
  c8:	e406                	sd	ra,8(sp)
  ca:	e022                	sd	s0,0(sp)
  cc:	0800                	add	s0,sp,16
  extern int main();
  main();
  ce:	f33ff0ef          	jal	0 <main>
  exit(0);
  d2:	4501                	li	a0,0
  d4:	30c000ef          	jal	3e0 <exit>

00000000000000d8 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
  d8:	1141                	add	sp,sp,-16
  da:	e422                	sd	s0,8(sp)
  dc:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
  de:	87aa                	mv	a5,a0
  e0:	0585                	add	a1,a1,1
  e2:	0785                	add	a5,a5,1
  e4:	fff5c703          	lbu	a4,-1(a1)
  e8:	fee78fa3          	sb	a4,-1(a5)
  ec:	fb75                	bnez	a4,e0 <strcpy+0x8>
    ;
  return os;
}
  ee:	6422                	ld	s0,8(sp)
  f0:	0141                	add	sp,sp,16
  f2:	8082                	ret

00000000000000f4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  f4:	1141                	add	sp,sp,-16
  f6:	e422                	sd	s0,8(sp)
  f8:	0800                	add	s0,sp,16
  while(*p && *p == *q)
  fa:	00054783          	lbu	a5,0(a0)
  fe:	cb91                	beqz	a5,112 <strcmp+0x1e>
 100:	0005c703          	lbu	a4,0(a1)
 104:	00f71763          	bne	a4,a5,112 <strcmp+0x1e>
    p++, q++;
 108:	0505                	add	a0,a0,1
 10a:	0585                	add	a1,a1,1
  while(*p && *p == *q)
 10c:	00054783          	lbu	a5,0(a0)
 110:	fbe5                	bnez	a5,100 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 112:	0005c503          	lbu	a0,0(a1)
}
 116:	40a7853b          	subw	a0,a5,a0
 11a:	6422                	ld	s0,8(sp)
 11c:	0141                	add	sp,sp,16
 11e:	8082                	ret

0000000000000120 <strlen>:

uint
strlen(const char *s)
{
 120:	1141                	add	sp,sp,-16
 122:	e422                	sd	s0,8(sp)
 124:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 126:	00054783          	lbu	a5,0(a0)
 12a:	cf91                	beqz	a5,146 <strlen+0x26>
 12c:	0505                	add	a0,a0,1
 12e:	87aa                	mv	a5,a0
 130:	86be                	mv	a3,a5
 132:	0785                	add	a5,a5,1
 134:	fff7c703          	lbu	a4,-1(a5)
 138:	ff65                	bnez	a4,130 <strlen+0x10>
 13a:	40a6853b          	subw	a0,a3,a0
 13e:	2505                	addw	a0,a0,1
    ;
  return n;
}
 140:	6422                	ld	s0,8(sp)
 142:	0141                	add	sp,sp,16
 144:	8082                	ret
  for(n = 0; s[n]; n++)
 146:	4501                	li	a0,0
 148:	bfe5                	j	140 <strlen+0x20>

000000000000014a <memset>:

void*
memset(void *dst, int c, uint n)
{
 14a:	1141                	add	sp,sp,-16
 14c:	e422                	sd	s0,8(sp)
 14e:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 150:	ca19                	beqz	a2,166 <memset+0x1c>
 152:	87aa                	mv	a5,a0
 154:	1602                	sll	a2,a2,0x20
 156:	9201                	srl	a2,a2,0x20
 158:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 15c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 160:	0785                	add	a5,a5,1
 162:	fee79de3          	bne	a5,a4,15c <memset+0x12>
  }
  return dst;
}
 166:	6422                	ld	s0,8(sp)
 168:	0141                	add	sp,sp,16
 16a:	8082                	ret

000000000000016c <strchr>:

char*
strchr(const char *s, char c)
{
 16c:	1141                	add	sp,sp,-16
 16e:	e422                	sd	s0,8(sp)
 170:	0800                	add	s0,sp,16
  for(; *s; s++)
 172:	00054783          	lbu	a5,0(a0)
 176:	cb99                	beqz	a5,18c <strchr+0x20>
    if(*s == c)
 178:	00f58763          	beq	a1,a5,186 <strchr+0x1a>
  for(; *s; s++)
 17c:	0505                	add	a0,a0,1
 17e:	00054783          	lbu	a5,0(a0)
 182:	fbfd                	bnez	a5,178 <strchr+0xc>
      return (char*)s;
  return 0;
 184:	4501                	li	a0,0
}
 186:	6422                	ld	s0,8(sp)
 188:	0141                	add	sp,sp,16
 18a:	8082                	ret
  return 0;
 18c:	4501                	li	a0,0
 18e:	bfe5                	j	186 <strchr+0x1a>

0000000000000190 <gets>:

char*
gets(char *buf, int max)
{
 190:	711d                	add	sp,sp,-96
 192:	ec86                	sd	ra,88(sp)
 194:	e8a2                	sd	s0,80(sp)
 196:	e4a6                	sd	s1,72(sp)
 198:	e0ca                	sd	s2,64(sp)
 19a:	fc4e                	sd	s3,56(sp)
 19c:	f852                	sd	s4,48(sp)
 19e:	f456                	sd	s5,40(sp)
 1a0:	f05a                	sd	s6,32(sp)
 1a2:	ec5e                	sd	s7,24(sp)
 1a4:	1080                	add	s0,sp,96
 1a6:	8baa                	mv	s7,a0
 1a8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 1aa:	892a                	mv	s2,a0
 1ac:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 1ae:	4aa9                	li	s5,10
 1b0:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
 1b2:	89a6                	mv	s3,s1
 1b4:	2485                	addw	s1,s1,1
 1b6:	0344d663          	bge	s1,s4,1e2 <gets+0x52>
    cc = read(0, &c, 1);
 1ba:	4605                	li	a2,1
 1bc:	faf40593          	add	a1,s0,-81
 1c0:	4501                	li	a0,0
 1c2:	236000ef          	jal	3f8 <read>
    if(cc < 1)
 1c6:	00a05e63          	blez	a0,1e2 <gets+0x52>
    buf[i++] = c;
 1ca:	faf44783          	lbu	a5,-81(s0)
 1ce:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 1d2:	01578763          	beq	a5,s5,1e0 <gets+0x50>
 1d6:	0905                	add	s2,s2,1
 1d8:	fd679de3          	bne	a5,s6,1b2 <gets+0x22>
  for(i=0; i+1 < max; ){
 1dc:	89a6                	mv	s3,s1
 1de:	a011                	j	1e2 <gets+0x52>
 1e0:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 1e2:	99de                	add	s3,s3,s7
 1e4:	00098023          	sb	zero,0(s3)
  return buf;
}
 1e8:	855e                	mv	a0,s7
 1ea:	60e6                	ld	ra,88(sp)
 1ec:	6446                	ld	s0,80(sp)
 1ee:	64a6                	ld	s1,72(sp)
 1f0:	6906                	ld	s2,64(sp)
 1f2:	79e2                	ld	s3,56(sp)
 1f4:	7a42                	ld	s4,48(sp)
 1f6:	7aa2                	ld	s5,40(sp)
 1f8:	7b02                	ld	s6,32(sp)
 1fa:	6be2                	ld	s7,24(sp)
 1fc:	6125                	add	sp,sp,96
 1fe:	8082                	ret

0000000000000200 <stat>:

int
stat(const char *n, struct stat *st)
{
 200:	1101                	add	sp,sp,-32
 202:	ec06                	sd	ra,24(sp)
 204:	e822                	sd	s0,16(sp)
 206:	e426                	sd	s1,8(sp)
 208:	e04a                	sd	s2,0(sp)
 20a:	1000                	add	s0,sp,32
 20c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 20e:	4581                	li	a1,0
 210:	210000ef          	jal	420 <open>
  if(fd < 0)
 214:	02054163          	bltz	a0,236 <stat+0x36>
 218:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 21a:	85ca                	mv	a1,s2
 21c:	21c000ef          	jal	438 <fstat>
 220:	892a                	mv	s2,a0
  close(fd);
 222:	8526                	mv	a0,s1
 224:	1e4000ef          	jal	408 <close>
  return r;
}
 228:	854a                	mv	a0,s2
 22a:	60e2                	ld	ra,24(sp)
 22c:	6442                	ld	s0,16(sp)
 22e:	64a2                	ld	s1,8(sp)
 230:	6902                	ld	s2,0(sp)
 232:	6105                	add	sp,sp,32
 234:	8082                	ret
    return -1;
 236:	597d                	li	s2,-1
 238:	bfc5                	j	228 <stat+0x28>

000000000000023a <atoi>:

int
atoi(const char *s)
{
 23a:	1141                	add	sp,sp,-16
 23c:	e422                	sd	s0,8(sp)
 23e:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 240:	00054683          	lbu	a3,0(a0)
 244:	fd06879b          	addw	a5,a3,-48
 248:	0ff7f793          	zext.b	a5,a5
 24c:	4625                	li	a2,9
 24e:	02f66863          	bltu	a2,a5,27e <atoi+0x44>
 252:	872a                	mv	a4,a0
  n = 0;
 254:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 256:	0705                	add	a4,a4,1
 258:	0025179b          	sllw	a5,a0,0x2
 25c:	9fa9                	addw	a5,a5,a0
 25e:	0017979b          	sllw	a5,a5,0x1
 262:	9fb5                	addw	a5,a5,a3
 264:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 268:	00074683          	lbu	a3,0(a4)
 26c:	fd06879b          	addw	a5,a3,-48
 270:	0ff7f793          	zext.b	a5,a5
 274:	fef671e3          	bgeu	a2,a5,256 <atoi+0x1c>
  return n;
}
 278:	6422                	ld	s0,8(sp)
 27a:	0141                	add	sp,sp,16
 27c:	8082                	ret
  n = 0;
 27e:	4501                	li	a0,0
 280:	bfe5                	j	278 <atoi+0x3e>

0000000000000282 <itoa>:

char * itoa(int num) {
 282:	1141                	add	sp,sp,-16
 284:	e422                	sd	s0,8(sp)
 286:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
 288:	cd35                	beqz	a0,304 <itoa+0x82>
 28a:	00001617          	auipc	a2,0x1
 28e:	d8660613          	add	a2,a2,-634 # 1010 <str.0>
 292:	85b2                	mv	a1,a2
 294:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
 296:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
 298:	4829                	li	a6,10
 29a:	88be                	mv	a7,a5
 29c:	2785                	addw	a5,a5,1
 29e:	030766bb          	remw	a3,a4,a6
 2a2:	0306869b          	addw	a3,a3,48
 2a6:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
 2aa:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
 2ae:	0585                	add	a1,a1,1
 2b0:	f76d                	bnez	a4,29a <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
 2b2:	06054463          	bltz	a0,31a <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
 2b6:	00001717          	auipc	a4,0x1
 2ba:	d5a70713          	add	a4,a4,-678 # 1010 <str.0>
 2be:	973e                	add	a4,a4,a5
 2c0:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
 2c4:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
 2c8:	02b05763          	blez	a1,2f6 <itoa+0x74>
 2cc:	86ba                	mv	a3,a4
 2ce:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
 2d2:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
 2d6:	fff6c503          	lbu	a0,-1(a3)
 2da:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
 2de:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
 2e2:	fff5879b          	addw	a5,a1,-1
 2e6:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
 2ea:	0605                	add	a2,a2,1
 2ec:	16fd                	add	a3,a3,-1
 2ee:	40f707bb          	subw	a5,a4,a5
 2f2:	feb7c0e3          	blt	a5,a1,2d2 <itoa+0x50>
	}
	return str;
}
 2f6:	00001517          	auipc	a0,0x1
 2fa:	d1a50513          	add	a0,a0,-742 # 1010 <str.0>
 2fe:	6422                	ld	s0,8(sp)
 300:	0141                	add	sp,sp,16
 302:	8082                	ret
		str[i++] = '0'; // set string to "0"
 304:	00001797          	auipc	a5,0x1
 308:	d0c78793          	add	a5,a5,-756 # 1010 <str.0>
 30c:	03000713          	li	a4,48
 310:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
 314:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
 318:	bff9                	j	2f6 <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
 31a:	00001717          	auipc	a4,0x1
 31e:	cf670713          	add	a4,a4,-778 # 1010 <str.0>
 322:	97ba                	add	a5,a5,a4
 324:	02d00713          	li	a4,45
 328:	00e78023          	sb	a4,0(a5)
 32c:	0028879b          	addw	a5,a7,2
 330:	b759                	j	2b6 <itoa+0x34>

0000000000000332 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 332:	1141                	add	sp,sp,-16
 334:	e422                	sd	s0,8(sp)
 336:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 338:	02b57463          	bgeu	a0,a1,360 <memmove+0x2e>
    while(n-- > 0)
 33c:	00c05f63          	blez	a2,35a <memmove+0x28>
 340:	1602                	sll	a2,a2,0x20
 342:	9201                	srl	a2,a2,0x20
 344:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 348:	872a                	mv	a4,a0
      *dst++ = *src++;
 34a:	0585                	add	a1,a1,1
 34c:	0705                	add	a4,a4,1
 34e:	fff5c683          	lbu	a3,-1(a1)
 352:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 356:	fee79ae3          	bne	a5,a4,34a <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 35a:	6422                	ld	s0,8(sp)
 35c:	0141                	add	sp,sp,16
 35e:	8082                	ret
    dst += n;
 360:	00c50733          	add	a4,a0,a2
    src += n;
 364:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 366:	fec05ae3          	blez	a2,35a <memmove+0x28>
 36a:	fff6079b          	addw	a5,a2,-1
 36e:	1782                	sll	a5,a5,0x20
 370:	9381                	srl	a5,a5,0x20
 372:	fff7c793          	not	a5,a5
 376:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 378:	15fd                	add	a1,a1,-1
 37a:	177d                	add	a4,a4,-1
 37c:	0005c683          	lbu	a3,0(a1)
 380:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 384:	fee79ae3          	bne	a5,a4,378 <memmove+0x46>
 388:	bfc9                	j	35a <memmove+0x28>

000000000000038a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 38a:	1141                	add	sp,sp,-16
 38c:	e422                	sd	s0,8(sp)
 38e:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 390:	ca05                	beqz	a2,3c0 <memcmp+0x36>
 392:	fff6069b          	addw	a3,a2,-1
 396:	1682                	sll	a3,a3,0x20
 398:	9281                	srl	a3,a3,0x20
 39a:	0685                	add	a3,a3,1
 39c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 39e:	00054783          	lbu	a5,0(a0)
 3a2:	0005c703          	lbu	a4,0(a1)
 3a6:	00e79863          	bne	a5,a4,3b6 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 3aa:	0505                	add	a0,a0,1
    p2++;
 3ac:	0585                	add	a1,a1,1
  while (n-- > 0) {
 3ae:	fed518e3          	bne	a0,a3,39e <memcmp+0x14>
  }
  return 0;
 3b2:	4501                	li	a0,0
 3b4:	a019                	j	3ba <memcmp+0x30>
      return *p1 - *p2;
 3b6:	40e7853b          	subw	a0,a5,a4
}
 3ba:	6422                	ld	s0,8(sp)
 3bc:	0141                	add	sp,sp,16
 3be:	8082                	ret
  return 0;
 3c0:	4501                	li	a0,0
 3c2:	bfe5                	j	3ba <memcmp+0x30>

00000000000003c4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3c4:	1141                	add	sp,sp,-16
 3c6:	e406                	sd	ra,8(sp)
 3c8:	e022                	sd	s0,0(sp)
 3ca:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
 3cc:	f67ff0ef          	jal	332 <memmove>
}
 3d0:	60a2                	ld	ra,8(sp)
 3d2:	6402                	ld	s0,0(sp)
 3d4:	0141                	add	sp,sp,16
 3d6:	8082                	ret

00000000000003d8 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 3d8:	4885                	li	a7,1
 ecall
 3da:	00000073          	ecall
 ret
 3de:	8082                	ret

00000000000003e0 <exit>:
.global exit
exit:
 li a7, SYS_exit
 3e0:	4889                	li	a7,2
 ecall
 3e2:	00000073          	ecall
 ret
 3e6:	8082                	ret

00000000000003e8 <wait>:
.global wait
wait:
 li a7, SYS_wait
 3e8:	488d                	li	a7,3
 ecall
 3ea:	00000073          	ecall
 ret
 3ee:	8082                	ret

00000000000003f0 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3f0:	4891                	li	a7,4
 ecall
 3f2:	00000073          	ecall
 ret
 3f6:	8082                	ret

00000000000003f8 <read>:
.global read
read:
 li a7, SYS_read
 3f8:	4895                	li	a7,5
 ecall
 3fa:	00000073          	ecall
 ret
 3fe:	8082                	ret

0000000000000400 <write>:
.global write
write:
 li a7, SYS_write
 400:	48c1                	li	a7,16
 ecall
 402:	00000073          	ecall
 ret
 406:	8082                	ret

0000000000000408 <close>:
.global close
close:
 li a7, SYS_close
 408:	48d5                	li	a7,21
 ecall
 40a:	00000073          	ecall
 ret
 40e:	8082                	ret

0000000000000410 <kill>:
.global kill
kill:
 li a7, SYS_kill
 410:	4899                	li	a7,6
 ecall
 412:	00000073          	ecall
 ret
 416:	8082                	ret

0000000000000418 <exec>:
.global exec
exec:
 li a7, SYS_exec
 418:	489d                	li	a7,7
 ecall
 41a:	00000073          	ecall
 ret
 41e:	8082                	ret

0000000000000420 <open>:
.global open
open:
 li a7, SYS_open
 420:	48bd                	li	a7,15
 ecall
 422:	00000073          	ecall
 ret
 426:	8082                	ret

0000000000000428 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 428:	48c5                	li	a7,17
 ecall
 42a:	00000073          	ecall
 ret
 42e:	8082                	ret

0000000000000430 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 430:	48c9                	li	a7,18
 ecall
 432:	00000073          	ecall
 ret
 436:	8082                	ret

0000000000000438 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 438:	48a1                	li	a7,8
 ecall
 43a:	00000073          	ecall
 ret
 43e:	8082                	ret

0000000000000440 <link>:
.global link
link:
 li a7, SYS_link
 440:	48cd                	li	a7,19
 ecall
 442:	00000073          	ecall
 ret
 446:	8082                	ret

0000000000000448 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 448:	48d1                	li	a7,20
 ecall
 44a:	00000073          	ecall
 ret
 44e:	8082                	ret

0000000000000450 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 450:	48a5                	li	a7,9
 ecall
 452:	00000073          	ecall
 ret
 456:	8082                	ret

0000000000000458 <dup>:
.global dup
dup:
 li a7, SYS_dup
 458:	48a9                	li	a7,10
 ecall
 45a:	00000073          	ecall
 ret
 45e:	8082                	ret

0000000000000460 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 460:	48ad                	li	a7,11
 ecall
 462:	00000073          	ecall
 ret
 466:	8082                	ret

0000000000000468 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
 468:	48b1                	li	a7,12
 ecall
 46a:	00000073          	ecall
 ret
 46e:	8082                	ret

0000000000000470 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
 470:	48b5                	li	a7,13
 ecall
 472:	00000073          	ecall
 ret
 476:	8082                	ret

0000000000000478 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 478:	48b9                	li	a7,14
 ecall
 47a:	00000073          	ecall
 ret
 47e:	8082                	ret

0000000000000480 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 480:	1101                	add	sp,sp,-32
 482:	ec06                	sd	ra,24(sp)
 484:	e822                	sd	s0,16(sp)
 486:	1000                	add	s0,sp,32
 488:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 48c:	4605                	li	a2,1
 48e:	fef40593          	add	a1,s0,-17
 492:	f6fff0ef          	jal	400 <write>
}
 496:	60e2                	ld	ra,24(sp)
 498:	6442                	ld	s0,16(sp)
 49a:	6105                	add	sp,sp,32
 49c:	8082                	ret

000000000000049e <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
 49e:	7139                	add	sp,sp,-64
 4a0:	fc06                	sd	ra,56(sp)
 4a2:	f822                	sd	s0,48(sp)
 4a4:	f426                	sd	s1,40(sp)
 4a6:	f04a                	sd	s2,32(sp)
 4a8:	ec4e                	sd	s3,24(sp)
 4aa:	0080                	add	s0,sp,64
 4ac:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 4ae:	c299                	beqz	a3,4b4 <printint+0x16>
 4b0:	0805c763          	bltz	a1,53e <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
 4b4:	2581                	sext.w	a1,a1
  neg = 0;
 4b6:	4881                	li	a7,0
 4b8:	fc040693          	add	a3,s0,-64
  }

  i = 0;
 4bc:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 4be:	2601                	sext.w	a2,a2
 4c0:	00000517          	auipc	a0,0x0
 4c4:	51850513          	add	a0,a0,1304 # 9d8 <digits>
 4c8:	883a                	mv	a6,a4
 4ca:	2705                	addw	a4,a4,1
 4cc:	02c5f7bb          	remuw	a5,a1,a2
 4d0:	1782                	sll	a5,a5,0x20
 4d2:	9381                	srl	a5,a5,0x20
 4d4:	97aa                	add	a5,a5,a0
 4d6:	0007c783          	lbu	a5,0(a5)
 4da:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 4de:	0005879b          	sext.w	a5,a1
 4e2:	02c5d5bb          	divuw	a1,a1,a2
 4e6:	0685                	add	a3,a3,1
 4e8:	fec7f0e3          	bgeu	a5,a2,4c8 <printint+0x2a>
  if(neg)
 4ec:	00088c63          	beqz	a7,504 <printint+0x66>
    buf[i++] = '-';
 4f0:	fd070793          	add	a5,a4,-48
 4f4:	00878733          	add	a4,a5,s0
 4f8:	02d00793          	li	a5,45
 4fc:	fef70823          	sb	a5,-16(a4)
 500:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
 504:	02e05663          	blez	a4,530 <printint+0x92>
 508:	fc040793          	add	a5,s0,-64
 50c:	00e78933          	add	s2,a5,a4
 510:	fff78993          	add	s3,a5,-1
 514:	99ba                	add	s3,s3,a4
 516:	377d                	addw	a4,a4,-1
 518:	1702                	sll	a4,a4,0x20
 51a:	9301                	srl	a4,a4,0x20
 51c:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 520:	fff94583          	lbu	a1,-1(s2)
 524:	8526                	mv	a0,s1
 526:	f5bff0ef          	jal	480 <putc>
  while(--i >= 0)
 52a:	197d                	add	s2,s2,-1
 52c:	ff391ae3          	bne	s2,s3,520 <printint+0x82>
}
 530:	70e2                	ld	ra,56(sp)
 532:	7442                	ld	s0,48(sp)
 534:	74a2                	ld	s1,40(sp)
 536:	7902                	ld	s2,32(sp)
 538:	69e2                	ld	s3,24(sp)
 53a:	6121                	add	sp,sp,64
 53c:	8082                	ret
    x = -xx;
 53e:	40b005bb          	negw	a1,a1
    neg = 1;
 542:	4885                	li	a7,1
    x = -xx;
 544:	bf95                	j	4b8 <printint+0x1a>

0000000000000546 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 546:	711d                	add	sp,sp,-96
 548:	ec86                	sd	ra,88(sp)
 54a:	e8a2                	sd	s0,80(sp)
 54c:	e4a6                	sd	s1,72(sp)
 54e:	e0ca                	sd	s2,64(sp)
 550:	fc4e                	sd	s3,56(sp)
 552:	f852                	sd	s4,48(sp)
 554:	f456                	sd	s5,40(sp)
 556:	f05a                	sd	s6,32(sp)
 558:	ec5e                	sd	s7,24(sp)
 55a:	e862                	sd	s8,16(sp)
 55c:	e466                	sd	s9,8(sp)
 55e:	e06a                	sd	s10,0(sp)
 560:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 562:	0005c903          	lbu	s2,0(a1)
 566:	24090763          	beqz	s2,7b4 <vprintf+0x26e>
 56a:	8b2a                	mv	s6,a0
 56c:	8a2e                	mv	s4,a1
 56e:	8bb2                	mv	s7,a2
  state = 0;
 570:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 572:	4481                	li	s1,0
 574:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 576:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 57a:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 57e:	06c00c93          	li	s9,108
 582:	a005                	j	5a2 <vprintf+0x5c>
        putc(fd, c0);
 584:	85ca                	mv	a1,s2
 586:	855a                	mv	a0,s6
 588:	ef9ff0ef          	jal	480 <putc>
 58c:	a019                	j	592 <vprintf+0x4c>
    } else if(state == '%'){
 58e:	03598263          	beq	s3,s5,5b2 <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
 592:	2485                	addw	s1,s1,1
 594:	8726                	mv	a4,s1
 596:	009a07b3          	add	a5,s4,s1
 59a:	0007c903          	lbu	s2,0(a5)
 59e:	20090b63          	beqz	s2,7b4 <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
 5a2:	0009079b          	sext.w	a5,s2
    if(state == 0){
 5a6:	fe0994e3          	bnez	s3,58e <vprintf+0x48>
      if(c0 == '%'){
 5aa:	fd579de3          	bne	a5,s5,584 <vprintf+0x3e>
        state = '%';
 5ae:	89be                	mv	s3,a5
 5b0:	b7cd                	j	592 <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
 5b2:	c7c9                	beqz	a5,63c <vprintf+0xf6>
 5b4:	00ea06b3          	add	a3,s4,a4
 5b8:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 5bc:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
 5be:	c681                	beqz	a3,5c6 <vprintf+0x80>
 5c0:	9752                	add	a4,a4,s4
 5c2:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
 5c6:	03878f63          	beq	a5,s8,604 <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
 5ca:	05978963          	beq	a5,s9,61c <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
 5ce:	07500713          	li	a4,117
 5d2:	0ee78363          	beq	a5,a4,6b8 <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
 5d6:	07800713          	li	a4,120
 5da:	12e78563          	beq	a5,a4,704 <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
 5de:	07000713          	li	a4,112
 5e2:	14e78a63          	beq	a5,a4,736 <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
 5e6:	07300713          	li	a4,115
 5ea:	18e78863          	beq	a5,a4,77a <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
 5ee:	02500713          	li	a4,37
 5f2:	04e79563          	bne	a5,a4,63c <vprintf+0xf6>
        putc(fd, '%');
 5f6:	02500593          	li	a1,37
 5fa:	855a                	mv	a0,s6
 5fc:	e85ff0ef          	jal	480 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
 600:	4981                	li	s3,0
 602:	bf41                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
 604:	008b8913          	add	s2,s7,8
 608:	4685                	li	a3,1
 60a:	4629                	li	a2,10
 60c:	000ba583          	lw	a1,0(s7)
 610:	855a                	mv	a0,s6
 612:	e8dff0ef          	jal	49e <printint>
 616:	8bca                	mv	s7,s2
      state = 0;
 618:	4981                	li	s3,0
 61a:	bfa5                	j	592 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
 61c:	06400793          	li	a5,100
 620:	02f68963          	beq	a3,a5,652 <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 624:	06c00793          	li	a5,108
 628:	04f68263          	beq	a3,a5,66c <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
 62c:	07500793          	li	a5,117
 630:	0af68063          	beq	a3,a5,6d0 <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
 634:	07800793          	li	a5,120
 638:	0ef68263          	beq	a3,a5,71c <vprintf+0x1d6>
        putc(fd, '%');
 63c:	02500593          	li	a1,37
 640:	855a                	mv	a0,s6
 642:	e3fff0ef          	jal	480 <putc>
        putc(fd, c0);
 646:	85ca                	mv	a1,s2
 648:	855a                	mv	a0,s6
 64a:	e37ff0ef          	jal	480 <putc>
      state = 0;
 64e:	4981                	li	s3,0
 650:	b789                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 652:	008b8913          	add	s2,s7,8
 656:	4685                	li	a3,1
 658:	4629                	li	a2,10
 65a:	000ba583          	lw	a1,0(s7)
 65e:	855a                	mv	a0,s6
 660:	e3fff0ef          	jal	49e <printint>
        i += 1;
 664:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 666:	8bca                	mv	s7,s2
      state = 0;
 668:	4981                	li	s3,0
        i += 1;
 66a:	b725                	j	592 <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 66c:	06400793          	li	a5,100
 670:	02f60763          	beq	a2,a5,69e <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 674:	07500793          	li	a5,117
 678:	06f60963          	beq	a2,a5,6ea <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 67c:	07800793          	li	a5,120
 680:	faf61ee3          	bne	a2,a5,63c <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
 684:	008b8913          	add	s2,s7,8
 688:	4681                	li	a3,0
 68a:	4641                	li	a2,16
 68c:	000ba583          	lw	a1,0(s7)
 690:	855a                	mv	a0,s6
 692:	e0dff0ef          	jal	49e <printint>
        i += 2;
 696:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 698:	8bca                	mv	s7,s2
      state = 0;
 69a:	4981                	li	s3,0
        i += 2;
 69c:	bddd                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
 69e:	008b8913          	add	s2,s7,8
 6a2:	4685                	li	a3,1
 6a4:	4629                	li	a2,10
 6a6:	000ba583          	lw	a1,0(s7)
 6aa:	855a                	mv	a0,s6
 6ac:	df3ff0ef          	jal	49e <printint>
        i += 2;
 6b0:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 6b2:	8bca                	mv	s7,s2
      state = 0;
 6b4:	4981                	li	s3,0
        i += 2;
 6b6:	bdf1                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
 6b8:	008b8913          	add	s2,s7,8
 6bc:	4681                	li	a3,0
 6be:	4629                	li	a2,10
 6c0:	000ba583          	lw	a1,0(s7)
 6c4:	855a                	mv	a0,s6
 6c6:	dd9ff0ef          	jal	49e <printint>
 6ca:	8bca                	mv	s7,s2
      state = 0;
 6cc:	4981                	li	s3,0
 6ce:	b5d1                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6d0:	008b8913          	add	s2,s7,8
 6d4:	4681                	li	a3,0
 6d6:	4629                	li	a2,10
 6d8:	000ba583          	lw	a1,0(s7)
 6dc:	855a                	mv	a0,s6
 6de:	dc1ff0ef          	jal	49e <printint>
        i += 1;
 6e2:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 6e4:	8bca                	mv	s7,s2
      state = 0;
 6e6:	4981                	li	s3,0
        i += 1;
 6e8:	b56d                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6ea:	008b8913          	add	s2,s7,8
 6ee:	4681                	li	a3,0
 6f0:	4629                	li	a2,10
 6f2:	000ba583          	lw	a1,0(s7)
 6f6:	855a                	mv	a0,s6
 6f8:	da7ff0ef          	jal	49e <printint>
        i += 2;
 6fc:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 6fe:	8bca                	mv	s7,s2
      state = 0;
 700:	4981                	li	s3,0
        i += 2;
 702:	bd41                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
 704:	008b8913          	add	s2,s7,8
 708:	4681                	li	a3,0
 70a:	4641                	li	a2,16
 70c:	000ba583          	lw	a1,0(s7)
 710:	855a                	mv	a0,s6
 712:	d8dff0ef          	jal	49e <printint>
 716:	8bca                	mv	s7,s2
      state = 0;
 718:	4981                	li	s3,0
 71a:	bda5                	j	592 <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
 71c:	008b8913          	add	s2,s7,8
 720:	4681                	li	a3,0
 722:	4641                	li	a2,16
 724:	000ba583          	lw	a1,0(s7)
 728:	855a                	mv	a0,s6
 72a:	d75ff0ef          	jal	49e <printint>
        i += 1;
 72e:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 730:	8bca                	mv	s7,s2
      state = 0;
 732:	4981                	li	s3,0
        i += 1;
 734:	bdb9                	j	592 <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
 736:	008b8d13          	add	s10,s7,8
 73a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 73e:	03000593          	li	a1,48
 742:	855a                	mv	a0,s6
 744:	d3dff0ef          	jal	480 <putc>
  putc(fd, 'x');
 748:	07800593          	li	a1,120
 74c:	855a                	mv	a0,s6
 74e:	d33ff0ef          	jal	480 <putc>
 752:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 754:	00000b97          	auipc	s7,0x0
 758:	284b8b93          	add	s7,s7,644 # 9d8 <digits>
 75c:	03c9d793          	srl	a5,s3,0x3c
 760:	97de                	add	a5,a5,s7
 762:	0007c583          	lbu	a1,0(a5)
 766:	855a                	mv	a0,s6
 768:	d19ff0ef          	jal	480 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 76c:	0992                	sll	s3,s3,0x4
 76e:	397d                	addw	s2,s2,-1
 770:	fe0916e3          	bnez	s2,75c <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
 774:	8bea                	mv	s7,s10
      state = 0;
 776:	4981                	li	s3,0
 778:	bd29                	j	592 <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
 77a:	008b8993          	add	s3,s7,8
 77e:	000bb903          	ld	s2,0(s7)
 782:	00090f63          	beqz	s2,7a0 <vprintf+0x25a>
        for(; *s; s++)
 786:	00094583          	lbu	a1,0(s2)
 78a:	c195                	beqz	a1,7ae <vprintf+0x268>
          putc(fd, *s);
 78c:	855a                	mv	a0,s6
 78e:	cf3ff0ef          	jal	480 <putc>
        for(; *s; s++)
 792:	0905                	add	s2,s2,1
 794:	00094583          	lbu	a1,0(s2)
 798:	f9f5                	bnez	a1,78c <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 79a:	8bce                	mv	s7,s3
      state = 0;
 79c:	4981                	li	s3,0
 79e:	bbd5                	j	592 <vprintf+0x4c>
          s = "(null)";
 7a0:	00000917          	auipc	s2,0x0
 7a4:	23090913          	add	s2,s2,560 # 9d0 <malloc+0x122>
        for(; *s; s++)
 7a8:	02800593          	li	a1,40
 7ac:	b7c5                	j	78c <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
 7ae:	8bce                	mv	s7,s3
      state = 0;
 7b0:	4981                	li	s3,0
 7b2:	b3c5                	j	592 <vprintf+0x4c>
    }
  }
}
 7b4:	60e6                	ld	ra,88(sp)
 7b6:	6446                	ld	s0,80(sp)
 7b8:	64a6                	ld	s1,72(sp)
 7ba:	6906                	ld	s2,64(sp)
 7bc:	79e2                	ld	s3,56(sp)
 7be:	7a42                	ld	s4,48(sp)
 7c0:	7aa2                	ld	s5,40(sp)
 7c2:	7b02                	ld	s6,32(sp)
 7c4:	6be2                	ld	s7,24(sp)
 7c6:	6c42                	ld	s8,16(sp)
 7c8:	6ca2                	ld	s9,8(sp)
 7ca:	6d02                	ld	s10,0(sp)
 7cc:	6125                	add	sp,sp,96
 7ce:	8082                	ret

00000000000007d0 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7d0:	715d                	add	sp,sp,-80
 7d2:	ec06                	sd	ra,24(sp)
 7d4:	e822                	sd	s0,16(sp)
 7d6:	1000                	add	s0,sp,32
 7d8:	e010                	sd	a2,0(s0)
 7da:	e414                	sd	a3,8(s0)
 7dc:	e818                	sd	a4,16(s0)
 7de:	ec1c                	sd	a5,24(s0)
 7e0:	03043023          	sd	a6,32(s0)
 7e4:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 7e8:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 7ec:	8622                	mv	a2,s0
 7ee:	d59ff0ef          	jal	546 <vprintf>
}
 7f2:	60e2                	ld	ra,24(sp)
 7f4:	6442                	ld	s0,16(sp)
 7f6:	6161                	add	sp,sp,80
 7f8:	8082                	ret

00000000000007fa <printf>:

void
printf(const char *fmt, ...)
{
 7fa:	711d                	add	sp,sp,-96
 7fc:	ec06                	sd	ra,24(sp)
 7fe:	e822                	sd	s0,16(sp)
 800:	1000                	add	s0,sp,32
 802:	e40c                	sd	a1,8(s0)
 804:	e810                	sd	a2,16(s0)
 806:	ec14                	sd	a3,24(s0)
 808:	f018                	sd	a4,32(s0)
 80a:	f41c                	sd	a5,40(s0)
 80c:	03043823          	sd	a6,48(s0)
 810:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 814:	00840613          	add	a2,s0,8
 818:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 81c:	85aa                	mv	a1,a0
 81e:	4505                	li	a0,1
 820:	d27ff0ef          	jal	546 <vprintf>
}
 824:	60e2                	ld	ra,24(sp)
 826:	6442                	ld	s0,16(sp)
 828:	6125                	add	sp,sp,96
 82a:	8082                	ret

000000000000082c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 82c:	1141                	add	sp,sp,-16
 82e:	e422                	sd	s0,8(sp)
 830:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 832:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 836:	00000797          	auipc	a5,0x0
 83a:	7ca7b783          	ld	a5,1994(a5) # 1000 <freep>
 83e:	a02d                	j	868 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 840:	4618                	lw	a4,8(a2)
 842:	9f2d                	addw	a4,a4,a1
 844:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 848:	6398                	ld	a4,0(a5)
 84a:	6310                	ld	a2,0(a4)
 84c:	a83d                	j	88a <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 84e:	ff852703          	lw	a4,-8(a0)
 852:	9f31                	addw	a4,a4,a2
 854:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 856:	ff053683          	ld	a3,-16(a0)
 85a:	a091                	j	89e <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 85c:	6398                	ld	a4,0(a5)
 85e:	00e7e463          	bltu	a5,a4,866 <free+0x3a>
 862:	00e6ea63          	bltu	a3,a4,876 <free+0x4a>
{
 866:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 868:	fed7fae3          	bgeu	a5,a3,85c <free+0x30>
 86c:	6398                	ld	a4,0(a5)
 86e:	00e6e463          	bltu	a3,a4,876 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 872:	fee7eae3          	bltu	a5,a4,866 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 876:	ff852583          	lw	a1,-8(a0)
 87a:	6390                	ld	a2,0(a5)
 87c:	02059813          	sll	a6,a1,0x20
 880:	01c85713          	srl	a4,a6,0x1c
 884:	9736                	add	a4,a4,a3
 886:	fae60de3          	beq	a2,a4,840 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 88a:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 88e:	4790                	lw	a2,8(a5)
 890:	02061593          	sll	a1,a2,0x20
 894:	01c5d713          	srl	a4,a1,0x1c
 898:	973e                	add	a4,a4,a5
 89a:	fae68ae3          	beq	a3,a4,84e <free+0x22>
    p->s.ptr = bp->s.ptr;
 89e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 8a0:	00000717          	auipc	a4,0x0
 8a4:	76f73023          	sd	a5,1888(a4) # 1000 <freep>
}
 8a8:	6422                	ld	s0,8(sp)
 8aa:	0141                	add	sp,sp,16
 8ac:	8082                	ret

00000000000008ae <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 8ae:	7139                	add	sp,sp,-64
 8b0:	fc06                	sd	ra,56(sp)
 8b2:	f822                	sd	s0,48(sp)
 8b4:	f426                	sd	s1,40(sp)
 8b6:	f04a                	sd	s2,32(sp)
 8b8:	ec4e                	sd	s3,24(sp)
 8ba:	e852                	sd	s4,16(sp)
 8bc:	e456                	sd	s5,8(sp)
 8be:	e05a                	sd	s6,0(sp)
 8c0:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8c2:	02051493          	sll	s1,a0,0x20
 8c6:	9081                	srl	s1,s1,0x20
 8c8:	04bd                	add	s1,s1,15
 8ca:	8091                	srl	s1,s1,0x4
 8cc:	0014899b          	addw	s3,s1,1
 8d0:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
 8d2:	00000517          	auipc	a0,0x0
 8d6:	72e53503          	ld	a0,1838(a0) # 1000 <freep>
 8da:	c515                	beqz	a0,906 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8dc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 8de:	4798                	lw	a4,8(a5)
 8e0:	02977f63          	bgeu	a4,s1,91e <malloc+0x70>
  if(nu < 4096)
 8e4:	8a4e                	mv	s4,s3
 8e6:	0009871b          	sext.w	a4,s3
 8ea:	6685                	lui	a3,0x1
 8ec:	00d77363          	bgeu	a4,a3,8f2 <malloc+0x44>
 8f0:	6a05                	lui	s4,0x1
 8f2:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 8f6:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 8fa:	00000917          	auipc	s2,0x0
 8fe:	70690913          	add	s2,s2,1798 # 1000 <freep>
  if(p == (char*)-1)
 902:	5afd                	li	s5,-1
 904:	a885                	j	974 <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
 906:	00000797          	auipc	a5,0x0
 90a:	72278793          	add	a5,a5,1826 # 1028 <base>
 90e:	00000717          	auipc	a4,0x0
 912:	6ef73923          	sd	a5,1778(a4) # 1000 <freep>
 916:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 918:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 91c:	b7e1                	j	8e4 <malloc+0x36>
      if(p->s.size == nunits)
 91e:	02e48c63          	beq	s1,a4,956 <malloc+0xa8>
        p->s.size -= nunits;
 922:	4137073b          	subw	a4,a4,s3
 926:	c798                	sw	a4,8(a5)
        p += p->s.size;
 928:	02071693          	sll	a3,a4,0x20
 92c:	01c6d713          	srl	a4,a3,0x1c
 930:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 932:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 936:	00000717          	auipc	a4,0x0
 93a:	6ca73523          	sd	a0,1738(a4) # 1000 <freep>
      return (void*)(p + 1);
 93e:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
 942:	70e2                	ld	ra,56(sp)
 944:	7442                	ld	s0,48(sp)
 946:	74a2                	ld	s1,40(sp)
 948:	7902                	ld	s2,32(sp)
 94a:	69e2                	ld	s3,24(sp)
 94c:	6a42                	ld	s4,16(sp)
 94e:	6aa2                	ld	s5,8(sp)
 950:	6b02                	ld	s6,0(sp)
 952:	6121                	add	sp,sp,64
 954:	8082                	ret
        prevp->s.ptr = p->s.ptr;
 956:	6398                	ld	a4,0(a5)
 958:	e118                	sd	a4,0(a0)
 95a:	bff1                	j	936 <malloc+0x88>
  hp->s.size = nu;
 95c:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 960:	0541                	add	a0,a0,16
 962:	ecbff0ef          	jal	82c <free>
  return freep;
 966:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 96a:	dd61                	beqz	a0,942 <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 96c:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 96e:	4798                	lw	a4,8(a5)
 970:	fa9777e3          	bgeu	a4,s1,91e <malloc+0x70>
    if(p == freep)
 974:	00093703          	ld	a4,0(s2)
 978:	853e                	mv	a0,a5
 97a:	fef719e3          	bne	a4,a5,96c <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
 97e:	8552                	mv	a0,s4
 980:	ae9ff0ef          	jal	468 <sbrk>
  if(p == (char*)-1)
 984:	fd551ce3          	bne	a0,s5,95c <malloc+0xae>
        return 0;
 988:	4501                	li	a0,0
 98a:	bf65                	j	942 <malloc+0x94>
