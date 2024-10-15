
user/_grind:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <do_rand>:
#include "kernel/riscv.h"

// from FreeBSD.
int
do_rand(unsigned long *ctx)
{
       0:	1141                	add	sp,sp,-16
       2:	e422                	sd	s0,8(sp)
       4:	0800                	add	s0,sp,16
 * October 1988, p. 1195.
 */
    long hi, lo, x;

    /* Transform to [1, 0x7ffffffe] range. */
    x = (*ctx % 0x7ffffffe) + 1;
       6:	611c                	ld	a5,0(a0)
       8:	80000737          	lui	a4,0x80000
       c:	ffe74713          	xor	a4,a4,-2
      10:	02e7f7b3          	remu	a5,a5,a4
      14:	0785                	add	a5,a5,1
    hi = x / 127773;
    lo = x % 127773;
      16:	66fd                	lui	a3,0x1f
      18:	31d68693          	add	a3,a3,797 # 1f31d <base+0x1cefd>
      1c:	02d7e733          	rem	a4,a5,a3
    x = 16807 * lo - 2836 * hi;
      20:	6611                	lui	a2,0x4
      22:	1a760613          	add	a2,a2,423 # 41a7 <base+0x1d87>
      26:	02c70733          	mul	a4,a4,a2
    hi = x / 127773;
      2a:	02d7c7b3          	div	a5,a5,a3
    x = 16807 * lo - 2836 * hi;
      2e:	76fd                	lui	a3,0xfffff
      30:	4ec68693          	add	a3,a3,1260 # fffffffffffff4ec <base+0xffffffffffffd0cc>
      34:	02d787b3          	mul	a5,a5,a3
      38:	97ba                	add	a5,a5,a4
    if (x < 0)
      3a:	0007c963          	bltz	a5,4c <do_rand+0x4c>
        x += 0x7fffffff;
    /* Transform to [0, 0x7ffffffd] range. */
    x--;
      3e:	17fd                	add	a5,a5,-1
    *ctx = x;
      40:	e11c                	sd	a5,0(a0)
    return (x);
}
      42:	0007851b          	sext.w	a0,a5
      46:	6422                	ld	s0,8(sp)
      48:	0141                	add	sp,sp,16
      4a:	8082                	ret
        x += 0x7fffffff;
      4c:	80000737          	lui	a4,0x80000
      50:	fff74713          	not	a4,a4
      54:	97ba                	add	a5,a5,a4
      56:	b7e5                	j	3e <do_rand+0x3e>

0000000000000058 <rand>:

unsigned long rand_next = 1;

int
rand(void)
{
      58:	1141                	add	sp,sp,-16
      5a:	e406                	sd	ra,8(sp)
      5c:	e022                	sd	s0,0(sp)
      5e:	0800                	add	s0,sp,16
    return (do_rand(&rand_next));
      60:	00002517          	auipc	a0,0x2
      64:	fa050513          	add	a0,a0,-96 # 2000 <rand_next>
      68:	f99ff0ef          	jal	0 <do_rand>
}
      6c:	60a2                	ld	ra,8(sp)
      6e:	6402                	ld	s0,0(sp)
      70:	0141                	add	sp,sp,16
      72:	8082                	ret

0000000000000074 <go>:

void
go(int which_child)
{
      74:	7119                	add	sp,sp,-128
      76:	fc86                	sd	ra,120(sp)
      78:	f8a2                	sd	s0,112(sp)
      7a:	f4a6                	sd	s1,104(sp)
      7c:	f0ca                	sd	s2,96(sp)
      7e:	ecce                	sd	s3,88(sp)
      80:	e8d2                	sd	s4,80(sp)
      82:	e4d6                	sd	s5,72(sp)
      84:	e0da                	sd	s6,64(sp)
      86:	fc5e                	sd	s7,56(sp)
      88:	0100                	add	s0,sp,128
      8a:	84aa                	mv	s1,a0
  int fd = -1;
  static char buf[999];
  char *break0 = sbrk(0);
      8c:	4501                	li	a0,0
      8e:	3e5000ef          	jal	c72 <sbrk>
      92:	8aaa                	mv	s5,a0
  uint64 iters = 0;

  mkdir("grindir");
      94:	00001517          	auipc	a0,0x1
      98:	10c50513          	add	a0,a0,268 # 11a0 <malloc+0xe8>
      9c:	3b7000ef          	jal	c52 <mkdir>
  if(chdir("grindir") != 0){
      a0:	00001517          	auipc	a0,0x1
      a4:	10050513          	add	a0,a0,256 # 11a0 <malloc+0xe8>
      a8:	3b3000ef          	jal	c5a <chdir>
      ac:	c911                	beqz	a0,c0 <go+0x4c>
    printf("grind: chdir grindir failed\n");
      ae:	00001517          	auipc	a0,0x1
      b2:	0fa50513          	add	a0,a0,250 # 11a8 <malloc+0xf0>
      b6:	74f000ef          	jal	1004 <printf>
    exit(1);
      ba:	4505                	li	a0,1
      bc:	32f000ef          	jal	bea <exit>
  }
  chdir("/");
      c0:	00001517          	auipc	a0,0x1
      c4:	10850513          	add	a0,a0,264 # 11c8 <malloc+0x110>
      c8:	393000ef          	jal	c5a <chdir>
      cc:	00001997          	auipc	s3,0x1
      d0:	10c98993          	add	s3,s3,268 # 11d8 <malloc+0x120>
      d4:	c489                	beqz	s1,de <go+0x6a>
      d6:	00001997          	auipc	s3,0x1
      da:	0fa98993          	add	s3,s3,250 # 11d0 <malloc+0x118>
  uint64 iters = 0;
      de:	4481                	li	s1,0
  int fd = -1;
      e0:	5a7d                	li	s4,-1
      e2:	00001917          	auipc	s2,0x1
      e6:	3a690913          	add	s2,s2,934 # 1488 <malloc+0x3d0>
      ea:	a819                	j	100 <go+0x8c>
    iters++;
    if((iters % 500) == 0)
      write(1, which_child?"B":"A", 1);
    int what = rand() % 23;
    if(what == 1){
      close(open("grindir/../a", O_CREATE|O_RDWR));
      ec:	20200593          	li	a1,514
      f0:	00001517          	auipc	a0,0x1
      f4:	0f050513          	add	a0,a0,240 # 11e0 <malloc+0x128>
      f8:	333000ef          	jal	c2a <open>
      fc:	317000ef          	jal	c12 <close>
    iters++;
     100:	0485                	add	s1,s1,1
    if((iters % 500) == 0)
     102:	1f400793          	li	a5,500
     106:	02f4f7b3          	remu	a5,s1,a5
     10a:	e791                	bnez	a5,116 <go+0xa2>
      write(1, which_child?"B":"A", 1);
     10c:	4605                	li	a2,1
     10e:	85ce                	mv	a1,s3
     110:	4505                	li	a0,1
     112:	2f9000ef          	jal	c0a <write>
    int what = rand() % 23;
     116:	f43ff0ef          	jal	58 <rand>
     11a:	47dd                	li	a5,23
     11c:	02f5653b          	remw	a0,a0,a5
    if(what == 1){
     120:	4785                	li	a5,1
     122:	fcf505e3          	beq	a0,a5,ec <go+0x78>
    } else if(what == 2){
     126:	47d9                	li	a5,22
     128:	fca7ece3          	bltu	a5,a0,100 <go+0x8c>
     12c:	050a                	sll	a0,a0,0x2
     12e:	954a                	add	a0,a0,s2
     130:	411c                	lw	a5,0(a0)
     132:	97ca                	add	a5,a5,s2
     134:	8782                	jr	a5
      close(open("grindir/../grindir/../b", O_CREATE|O_RDWR));
     136:	20200593          	li	a1,514
     13a:	00001517          	auipc	a0,0x1
     13e:	0b650513          	add	a0,a0,182 # 11f0 <malloc+0x138>
     142:	2e9000ef          	jal	c2a <open>
     146:	2cd000ef          	jal	c12 <close>
     14a:	bf5d                	j	100 <go+0x8c>
    } else if(what == 3){
      unlink("grindir/../a");
     14c:	00001517          	auipc	a0,0x1
     150:	09450513          	add	a0,a0,148 # 11e0 <malloc+0x128>
     154:	2e7000ef          	jal	c3a <unlink>
     158:	b765                	j	100 <go+0x8c>
    } else if(what == 4){
      if(chdir("grindir") != 0){
     15a:	00001517          	auipc	a0,0x1
     15e:	04650513          	add	a0,a0,70 # 11a0 <malloc+0xe8>
     162:	2f9000ef          	jal	c5a <chdir>
     166:	ed11                	bnez	a0,182 <go+0x10e>
        printf("grind: chdir grindir failed\n");
        exit(1);
      }
      unlink("../b");
     168:	00001517          	auipc	a0,0x1
     16c:	0a050513          	add	a0,a0,160 # 1208 <malloc+0x150>
     170:	2cb000ef          	jal	c3a <unlink>
      chdir("/");
     174:	00001517          	auipc	a0,0x1
     178:	05450513          	add	a0,a0,84 # 11c8 <malloc+0x110>
     17c:	2df000ef          	jal	c5a <chdir>
     180:	b741                	j	100 <go+0x8c>
        printf("grind: chdir grindir failed\n");
     182:	00001517          	auipc	a0,0x1
     186:	02650513          	add	a0,a0,38 # 11a8 <malloc+0xf0>
     18a:	67b000ef          	jal	1004 <printf>
        exit(1);
     18e:	4505                	li	a0,1
     190:	25b000ef          	jal	bea <exit>
    } else if(what == 5){
      close(fd);
     194:	8552                	mv	a0,s4
     196:	27d000ef          	jal	c12 <close>
      fd = open("/grindir/../a", O_CREATE|O_RDWR);
     19a:	20200593          	li	a1,514
     19e:	00001517          	auipc	a0,0x1
     1a2:	07250513          	add	a0,a0,114 # 1210 <malloc+0x158>
     1a6:	285000ef          	jal	c2a <open>
     1aa:	8a2a                	mv	s4,a0
     1ac:	bf91                	j	100 <go+0x8c>
    } else if(what == 6){
      close(fd);
     1ae:	8552                	mv	a0,s4
     1b0:	263000ef          	jal	c12 <close>
      fd = open("/./grindir/./../b", O_CREATE|O_RDWR);
     1b4:	20200593          	li	a1,514
     1b8:	00001517          	auipc	a0,0x1
     1bc:	06850513          	add	a0,a0,104 # 1220 <malloc+0x168>
     1c0:	26b000ef          	jal	c2a <open>
     1c4:	8a2a                	mv	s4,a0
     1c6:	bf2d                	j	100 <go+0x8c>
    } else if(what == 7){
      write(fd, buf, sizeof(buf));
     1c8:	3e700613          	li	a2,999
     1cc:	00002597          	auipc	a1,0x2
     1d0:	e5458593          	add	a1,a1,-428 # 2020 <buf.0>
     1d4:	8552                	mv	a0,s4
     1d6:	235000ef          	jal	c0a <write>
     1da:	b71d                	j	100 <go+0x8c>
    } else if(what == 8){
      read(fd, buf, sizeof(buf));
     1dc:	3e700613          	li	a2,999
     1e0:	00002597          	auipc	a1,0x2
     1e4:	e4058593          	add	a1,a1,-448 # 2020 <buf.0>
     1e8:	8552                	mv	a0,s4
     1ea:	219000ef          	jal	c02 <read>
     1ee:	bf09                	j	100 <go+0x8c>
    } else if(what == 9){
      mkdir("grindir/../a");
     1f0:	00001517          	auipc	a0,0x1
     1f4:	ff050513          	add	a0,a0,-16 # 11e0 <malloc+0x128>
     1f8:	25b000ef          	jal	c52 <mkdir>
      close(open("a/../a/./a", O_CREATE|O_RDWR));
     1fc:	20200593          	li	a1,514
     200:	00001517          	auipc	a0,0x1
     204:	03850513          	add	a0,a0,56 # 1238 <malloc+0x180>
     208:	223000ef          	jal	c2a <open>
     20c:	207000ef          	jal	c12 <close>
      unlink("a/a");
     210:	00001517          	auipc	a0,0x1
     214:	03850513          	add	a0,a0,56 # 1248 <malloc+0x190>
     218:	223000ef          	jal	c3a <unlink>
     21c:	b5d5                	j	100 <go+0x8c>
    } else if(what == 10){
      mkdir("/../b");
     21e:	00001517          	auipc	a0,0x1
     222:	03250513          	add	a0,a0,50 # 1250 <malloc+0x198>
     226:	22d000ef          	jal	c52 <mkdir>
      close(open("grindir/../b/b", O_CREATE|O_RDWR));
     22a:	20200593          	li	a1,514
     22e:	00001517          	auipc	a0,0x1
     232:	02a50513          	add	a0,a0,42 # 1258 <malloc+0x1a0>
     236:	1f5000ef          	jal	c2a <open>
     23a:	1d9000ef          	jal	c12 <close>
      unlink("b/b");
     23e:	00001517          	auipc	a0,0x1
     242:	02a50513          	add	a0,a0,42 # 1268 <malloc+0x1b0>
     246:	1f5000ef          	jal	c3a <unlink>
     24a:	bd5d                	j	100 <go+0x8c>
    } else if(what == 11){
      unlink("b");
     24c:	00001517          	auipc	a0,0x1
     250:	fe450513          	add	a0,a0,-28 # 1230 <malloc+0x178>
     254:	1e7000ef          	jal	c3a <unlink>
      link("../grindir/./../a", "../b");
     258:	00001597          	auipc	a1,0x1
     25c:	fb058593          	add	a1,a1,-80 # 1208 <malloc+0x150>
     260:	00001517          	auipc	a0,0x1
     264:	01050513          	add	a0,a0,16 # 1270 <malloc+0x1b8>
     268:	1e3000ef          	jal	c4a <link>
     26c:	bd51                	j	100 <go+0x8c>
    } else if(what == 12){
      unlink("../grindir/../a");
     26e:	00001517          	auipc	a0,0x1
     272:	01a50513          	add	a0,a0,26 # 1288 <malloc+0x1d0>
     276:	1c5000ef          	jal	c3a <unlink>
      link(".././b", "/grindir/../a");
     27a:	00001597          	auipc	a1,0x1
     27e:	f9658593          	add	a1,a1,-106 # 1210 <malloc+0x158>
     282:	00001517          	auipc	a0,0x1
     286:	01650513          	add	a0,a0,22 # 1298 <malloc+0x1e0>
     28a:	1c1000ef          	jal	c4a <link>
     28e:	bd8d                	j	100 <go+0x8c>
    } else if(what == 13){
      int pid = fork();
     290:	153000ef          	jal	be2 <fork>
      if(pid == 0){
     294:	c519                	beqz	a0,2a2 <go+0x22e>
        exit(0);
      } else if(pid < 0){
     296:	00054863          	bltz	a0,2a6 <go+0x232>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     29a:	4501                	li	a0,0
     29c:	157000ef          	jal	bf2 <wait>
     2a0:	b585                	j	100 <go+0x8c>
        exit(0);
     2a2:	149000ef          	jal	bea <exit>
        printf("grind: fork failed\n");
     2a6:	00001517          	auipc	a0,0x1
     2aa:	ffa50513          	add	a0,a0,-6 # 12a0 <malloc+0x1e8>
     2ae:	557000ef          	jal	1004 <printf>
        exit(1);
     2b2:	4505                	li	a0,1
     2b4:	137000ef          	jal	bea <exit>
    } else if(what == 14){
      int pid = fork();
     2b8:	12b000ef          	jal	be2 <fork>
      if(pid == 0){
     2bc:	c519                	beqz	a0,2ca <go+0x256>
        fork();
        fork();
        exit(0);
      } else if(pid < 0){
     2be:	00054d63          	bltz	a0,2d8 <go+0x264>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     2c2:	4501                	li	a0,0
     2c4:	12f000ef          	jal	bf2 <wait>
     2c8:	bd25                	j	100 <go+0x8c>
        fork();
     2ca:	119000ef          	jal	be2 <fork>
        fork();
     2ce:	115000ef          	jal	be2 <fork>
        exit(0);
     2d2:	4501                	li	a0,0
     2d4:	117000ef          	jal	bea <exit>
        printf("grind: fork failed\n");
     2d8:	00001517          	auipc	a0,0x1
     2dc:	fc850513          	add	a0,a0,-56 # 12a0 <malloc+0x1e8>
     2e0:	525000ef          	jal	1004 <printf>
        exit(1);
     2e4:	4505                	li	a0,1
     2e6:	105000ef          	jal	bea <exit>
    } else if(what == 15){
      sbrk(6011);
     2ea:	6505                	lui	a0,0x1
     2ec:	77b50513          	add	a0,a0,1915 # 177b <digits+0x28b>
     2f0:	183000ef          	jal	c72 <sbrk>
     2f4:	b531                	j	100 <go+0x8c>
    } else if(what == 16){
      if(sbrk(0) > break0)
     2f6:	4501                	li	a0,0
     2f8:	17b000ef          	jal	c72 <sbrk>
     2fc:	e0aaf2e3          	bgeu	s5,a0,100 <go+0x8c>
        sbrk(-(sbrk(0) - break0));
     300:	4501                	li	a0,0
     302:	171000ef          	jal	c72 <sbrk>
     306:	40aa853b          	subw	a0,s5,a0
     30a:	169000ef          	jal	c72 <sbrk>
     30e:	bbcd                	j	100 <go+0x8c>
    } else if(what == 17){
      int pid = fork();
     310:	0d3000ef          	jal	be2 <fork>
     314:	8b2a                	mv	s6,a0
      if(pid == 0){
     316:	c10d                	beqz	a0,338 <go+0x2c4>
        close(open("a", O_CREATE|O_RDWR));
        exit(0);
      } else if(pid < 0){
     318:	02054d63          	bltz	a0,352 <go+0x2de>
        printf("grind: fork failed\n");
        exit(1);
      }
      if(chdir("../grindir/..") != 0){
     31c:	00001517          	auipc	a0,0x1
     320:	f9c50513          	add	a0,a0,-100 # 12b8 <malloc+0x200>
     324:	137000ef          	jal	c5a <chdir>
     328:	ed15                	bnez	a0,364 <go+0x2f0>
        printf("grind: chdir failed\n");
        exit(1);
      }
      kill(pid);
     32a:	855a                	mv	a0,s6
     32c:	0ef000ef          	jal	c1a <kill>
      wait(0);
     330:	4501                	li	a0,0
     332:	0c1000ef          	jal	bf2 <wait>
     336:	b3e9                	j	100 <go+0x8c>
        close(open("a", O_CREATE|O_RDWR));
     338:	20200593          	li	a1,514
     33c:	00001517          	auipc	a0,0x1
     340:	f4450513          	add	a0,a0,-188 # 1280 <malloc+0x1c8>
     344:	0e7000ef          	jal	c2a <open>
     348:	0cb000ef          	jal	c12 <close>
        exit(0);
     34c:	4501                	li	a0,0
     34e:	09d000ef          	jal	bea <exit>
        printf("grind: fork failed\n");
     352:	00001517          	auipc	a0,0x1
     356:	f4e50513          	add	a0,a0,-178 # 12a0 <malloc+0x1e8>
     35a:	4ab000ef          	jal	1004 <printf>
        exit(1);
     35e:	4505                	li	a0,1
     360:	08b000ef          	jal	bea <exit>
        printf("grind: chdir failed\n");
     364:	00001517          	auipc	a0,0x1
     368:	f6450513          	add	a0,a0,-156 # 12c8 <malloc+0x210>
     36c:	499000ef          	jal	1004 <printf>
        exit(1);
     370:	4505                	li	a0,1
     372:	079000ef          	jal	bea <exit>
    } else if(what == 18){
      int pid = fork();
     376:	06d000ef          	jal	be2 <fork>
      if(pid == 0){
     37a:	c519                	beqz	a0,388 <go+0x314>
        kill(getpid());
        exit(0);
      } else if(pid < 0){
     37c:	00054d63          	bltz	a0,396 <go+0x322>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     380:	4501                	li	a0,0
     382:	071000ef          	jal	bf2 <wait>
     386:	bbad                	j	100 <go+0x8c>
        kill(getpid());
     388:	0e3000ef          	jal	c6a <getpid>
     38c:	08f000ef          	jal	c1a <kill>
        exit(0);
     390:	4501                	li	a0,0
     392:	059000ef          	jal	bea <exit>
        printf("grind: fork failed\n");
     396:	00001517          	auipc	a0,0x1
     39a:	f0a50513          	add	a0,a0,-246 # 12a0 <malloc+0x1e8>
     39e:	467000ef          	jal	1004 <printf>
        exit(1);
     3a2:	4505                	li	a0,1
     3a4:	047000ef          	jal	bea <exit>
    } else if(what == 19){
      int fds[2];
      if(pipe(fds) < 0){
     3a8:	f9840513          	add	a0,s0,-104
     3ac:	04f000ef          	jal	bfa <pipe>
     3b0:	02054363          	bltz	a0,3d6 <go+0x362>
        printf("grind: pipe failed\n");
        exit(1);
      }
      int pid = fork();
     3b4:	02f000ef          	jal	be2 <fork>
      if(pid == 0){
     3b8:	c905                	beqz	a0,3e8 <go+0x374>
          printf("grind: pipe write failed\n");
        char c;
        if(read(fds[0], &c, 1) != 1)
          printf("grind: pipe read failed\n");
        exit(0);
      } else if(pid < 0){
     3ba:	08054263          	bltz	a0,43e <go+0x3ca>
        printf("grind: fork failed\n");
        exit(1);
      }
      close(fds[0]);
     3be:	f9842503          	lw	a0,-104(s0)
     3c2:	051000ef          	jal	c12 <close>
      close(fds[1]);
     3c6:	f9c42503          	lw	a0,-100(s0)
     3ca:	049000ef          	jal	c12 <close>
      wait(0);
     3ce:	4501                	li	a0,0
     3d0:	023000ef          	jal	bf2 <wait>
     3d4:	b335                	j	100 <go+0x8c>
        printf("grind: pipe failed\n");
     3d6:	00001517          	auipc	a0,0x1
     3da:	f0a50513          	add	a0,a0,-246 # 12e0 <malloc+0x228>
     3de:	427000ef          	jal	1004 <printf>
        exit(1);
     3e2:	4505                	li	a0,1
     3e4:	007000ef          	jal	bea <exit>
        fork();
     3e8:	7fa000ef          	jal	be2 <fork>
        fork();
     3ec:	7f6000ef          	jal	be2 <fork>
        if(write(fds[1], "x", 1) != 1)
     3f0:	4605                	li	a2,1
     3f2:	00001597          	auipc	a1,0x1
     3f6:	f0658593          	add	a1,a1,-250 # 12f8 <malloc+0x240>
     3fa:	f9c42503          	lw	a0,-100(s0)
     3fe:	00d000ef          	jal	c0a <write>
     402:	4785                	li	a5,1
     404:	00f51f63          	bne	a0,a5,422 <go+0x3ae>
        if(read(fds[0], &c, 1) != 1)
     408:	4605                	li	a2,1
     40a:	f9040593          	add	a1,s0,-112
     40e:	f9842503          	lw	a0,-104(s0)
     412:	7f0000ef          	jal	c02 <read>
     416:	4785                	li	a5,1
     418:	00f51c63          	bne	a0,a5,430 <go+0x3bc>
        exit(0);
     41c:	4501                	li	a0,0
     41e:	7cc000ef          	jal	bea <exit>
          printf("grind: pipe write failed\n");
     422:	00001517          	auipc	a0,0x1
     426:	ede50513          	add	a0,a0,-290 # 1300 <malloc+0x248>
     42a:	3db000ef          	jal	1004 <printf>
     42e:	bfe9                	j	408 <go+0x394>
          printf("grind: pipe read failed\n");
     430:	00001517          	auipc	a0,0x1
     434:	ef050513          	add	a0,a0,-272 # 1320 <malloc+0x268>
     438:	3cd000ef          	jal	1004 <printf>
     43c:	b7c5                	j	41c <go+0x3a8>
        printf("grind: fork failed\n");
     43e:	00001517          	auipc	a0,0x1
     442:	e6250513          	add	a0,a0,-414 # 12a0 <malloc+0x1e8>
     446:	3bf000ef          	jal	1004 <printf>
        exit(1);
     44a:	4505                	li	a0,1
     44c:	79e000ef          	jal	bea <exit>
    } else if(what == 20){
      int pid = fork();
     450:	792000ef          	jal	be2 <fork>
      if(pid == 0){
     454:	c519                	beqz	a0,462 <go+0x3ee>
        chdir("a");
        unlink("../a");
        fd = open("x", O_CREATE|O_RDWR);
        unlink("x");
        exit(0);
      } else if(pid < 0){
     456:	04054f63          	bltz	a0,4b4 <go+0x440>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     45a:	4501                	li	a0,0
     45c:	796000ef          	jal	bf2 <wait>
     460:	b145                	j	100 <go+0x8c>
        unlink("a");
     462:	00001517          	auipc	a0,0x1
     466:	e1e50513          	add	a0,a0,-482 # 1280 <malloc+0x1c8>
     46a:	7d0000ef          	jal	c3a <unlink>
        mkdir("a");
     46e:	00001517          	auipc	a0,0x1
     472:	e1250513          	add	a0,a0,-494 # 1280 <malloc+0x1c8>
     476:	7dc000ef          	jal	c52 <mkdir>
        chdir("a");
     47a:	00001517          	auipc	a0,0x1
     47e:	e0650513          	add	a0,a0,-506 # 1280 <malloc+0x1c8>
     482:	7d8000ef          	jal	c5a <chdir>
        unlink("../a");
     486:	00001517          	auipc	a0,0x1
     48a:	d6250513          	add	a0,a0,-670 # 11e8 <malloc+0x130>
     48e:	7ac000ef          	jal	c3a <unlink>
        fd = open("x", O_CREATE|O_RDWR);
     492:	20200593          	li	a1,514
     496:	00001517          	auipc	a0,0x1
     49a:	e6250513          	add	a0,a0,-414 # 12f8 <malloc+0x240>
     49e:	78c000ef          	jal	c2a <open>
        unlink("x");
     4a2:	00001517          	auipc	a0,0x1
     4a6:	e5650513          	add	a0,a0,-426 # 12f8 <malloc+0x240>
     4aa:	790000ef          	jal	c3a <unlink>
        exit(0);
     4ae:	4501                	li	a0,0
     4b0:	73a000ef          	jal	bea <exit>
        printf("grind: fork failed\n");
     4b4:	00001517          	auipc	a0,0x1
     4b8:	dec50513          	add	a0,a0,-532 # 12a0 <malloc+0x1e8>
     4bc:	349000ef          	jal	1004 <printf>
        exit(1);
     4c0:	4505                	li	a0,1
     4c2:	728000ef          	jal	bea <exit>
    } else if(what == 21){
      unlink("c");
     4c6:	00001517          	auipc	a0,0x1
     4ca:	e7a50513          	add	a0,a0,-390 # 1340 <malloc+0x288>
     4ce:	76c000ef          	jal	c3a <unlink>
      // should always succeed. check that there are free i-nodes,
      // file descriptors, blocks.
      int fd1 = open("c", O_CREATE|O_RDWR);
     4d2:	20200593          	li	a1,514
     4d6:	00001517          	auipc	a0,0x1
     4da:	e6a50513          	add	a0,a0,-406 # 1340 <malloc+0x288>
     4de:	74c000ef          	jal	c2a <open>
     4e2:	8b2a                	mv	s6,a0
      if(fd1 < 0){
     4e4:	04054763          	bltz	a0,532 <go+0x4be>
        printf("grind: create c failed\n");
        exit(1);
      }
      if(write(fd1, "x", 1) != 1){
     4e8:	4605                	li	a2,1
     4ea:	00001597          	auipc	a1,0x1
     4ee:	e0e58593          	add	a1,a1,-498 # 12f8 <malloc+0x240>
     4f2:	718000ef          	jal	c0a <write>
     4f6:	4785                	li	a5,1
     4f8:	04f51663          	bne	a0,a5,544 <go+0x4d0>
        printf("grind: write c failed\n");
        exit(1);
      }
      struct stat st;
      if(fstat(fd1, &st) != 0){
     4fc:	f9840593          	add	a1,s0,-104
     500:	855a                	mv	a0,s6
     502:	740000ef          	jal	c42 <fstat>
     506:	e921                	bnez	a0,556 <go+0x4e2>
        printf("grind: fstat failed\n");
        exit(1);
      }
      if(st.size != 1){
     508:	fa843583          	ld	a1,-88(s0)
     50c:	4785                	li	a5,1
     50e:	04f59d63          	bne	a1,a5,568 <go+0x4f4>
        printf("grind: fstat reports wrong size %d\n", (int)st.size);
        exit(1);
      }
      if(st.ino > 200){
     512:	f9c42583          	lw	a1,-100(s0)
     516:	0c800793          	li	a5,200
     51a:	06b7e163          	bltu	a5,a1,57c <go+0x508>
        printf("grind: fstat reports crazy i-number %d\n", st.ino);
        exit(1);
      }
      close(fd1);
     51e:	855a                	mv	a0,s6
     520:	6f2000ef          	jal	c12 <close>
      unlink("c");
     524:	00001517          	auipc	a0,0x1
     528:	e1c50513          	add	a0,a0,-484 # 1340 <malloc+0x288>
     52c:	70e000ef          	jal	c3a <unlink>
     530:	bec1                	j	100 <go+0x8c>
        printf("grind: create c failed\n");
     532:	00001517          	auipc	a0,0x1
     536:	e1650513          	add	a0,a0,-490 # 1348 <malloc+0x290>
     53a:	2cb000ef          	jal	1004 <printf>
        exit(1);
     53e:	4505                	li	a0,1
     540:	6aa000ef          	jal	bea <exit>
        printf("grind: write c failed\n");
     544:	00001517          	auipc	a0,0x1
     548:	e1c50513          	add	a0,a0,-484 # 1360 <malloc+0x2a8>
     54c:	2b9000ef          	jal	1004 <printf>
        exit(1);
     550:	4505                	li	a0,1
     552:	698000ef          	jal	bea <exit>
        printf("grind: fstat failed\n");
     556:	00001517          	auipc	a0,0x1
     55a:	e2250513          	add	a0,a0,-478 # 1378 <malloc+0x2c0>
     55e:	2a7000ef          	jal	1004 <printf>
        exit(1);
     562:	4505                	li	a0,1
     564:	686000ef          	jal	bea <exit>
        printf("grind: fstat reports wrong size %d\n", (int)st.size);
     568:	2581                	sext.w	a1,a1
     56a:	00001517          	auipc	a0,0x1
     56e:	e2650513          	add	a0,a0,-474 # 1390 <malloc+0x2d8>
     572:	293000ef          	jal	1004 <printf>
        exit(1);
     576:	4505                	li	a0,1
     578:	672000ef          	jal	bea <exit>
        printf("grind: fstat reports crazy i-number %d\n", st.ino);
     57c:	00001517          	auipc	a0,0x1
     580:	e3c50513          	add	a0,a0,-452 # 13b8 <malloc+0x300>
     584:	281000ef          	jal	1004 <printf>
        exit(1);
     588:	4505                	li	a0,1
     58a:	660000ef          	jal	bea <exit>
    } else if(what == 22){
      // echo hi | cat
      int aa[2], bb[2];
      if(pipe(aa) < 0){
     58e:	f8840513          	add	a0,s0,-120
     592:	668000ef          	jal	bfa <pipe>
     596:	0a054563          	bltz	a0,640 <go+0x5cc>
        fprintf(2, "grind: pipe failed\n");
        exit(1);
      }
      if(pipe(bb) < 0){
     59a:	f9040513          	add	a0,s0,-112
     59e:	65c000ef          	jal	bfa <pipe>
     5a2:	0a054963          	bltz	a0,654 <go+0x5e0>
        fprintf(2, "grind: pipe failed\n");
        exit(1);
      }
      int pid1 = fork();
     5a6:	63c000ef          	jal	be2 <fork>
      if(pid1 == 0){
     5aa:	cd5d                	beqz	a0,668 <go+0x5f4>
        close(aa[1]);
        char *args[3] = { "echo", "hi", 0 };
        exec("grindir/../echo", args);
        fprintf(2, "grind: echo: not found\n");
        exit(2);
      } else if(pid1 < 0){
     5ac:	14054263          	bltz	a0,6f0 <go+0x67c>
        fprintf(2, "grind: fork failed\n");
        exit(3);
      }
      int pid2 = fork();
     5b0:	632000ef          	jal	be2 <fork>
      if(pid2 == 0){
     5b4:	14050863          	beqz	a0,704 <go+0x690>
        close(bb[1]);
        char *args[2] = { "cat", 0 };
        exec("/cat", args);
        fprintf(2, "grind: cat: not found\n");
        exit(6);
      } else if(pid2 < 0){
     5b8:	1e054663          	bltz	a0,7a4 <go+0x730>
        fprintf(2, "grind: fork failed\n");
        exit(7);
      }
      close(aa[0]);
     5bc:	f8842503          	lw	a0,-120(s0)
     5c0:	652000ef          	jal	c12 <close>
      close(aa[1]);
     5c4:	f8c42503          	lw	a0,-116(s0)
     5c8:	64a000ef          	jal	c12 <close>
      close(bb[1]);
     5cc:	f9442503          	lw	a0,-108(s0)
     5d0:	642000ef          	jal	c12 <close>
      char buf[4] = { 0, 0, 0, 0 };
     5d4:	f8042023          	sw	zero,-128(s0)
      read(bb[0], buf+0, 1);
     5d8:	4605                	li	a2,1
     5da:	f8040593          	add	a1,s0,-128
     5de:	f9042503          	lw	a0,-112(s0)
     5e2:	620000ef          	jal	c02 <read>
      read(bb[0], buf+1, 1);
     5e6:	4605                	li	a2,1
     5e8:	f8140593          	add	a1,s0,-127
     5ec:	f9042503          	lw	a0,-112(s0)
     5f0:	612000ef          	jal	c02 <read>
      read(bb[0], buf+2, 1);
     5f4:	4605                	li	a2,1
     5f6:	f8240593          	add	a1,s0,-126
     5fa:	f9042503          	lw	a0,-112(s0)
     5fe:	604000ef          	jal	c02 <read>
      close(bb[0]);
     602:	f9042503          	lw	a0,-112(s0)
     606:	60c000ef          	jal	c12 <close>
      int st1, st2;
      wait(&st1);
     60a:	f8440513          	add	a0,s0,-124
     60e:	5e4000ef          	jal	bf2 <wait>
      wait(&st2);
     612:	f9840513          	add	a0,s0,-104
     616:	5dc000ef          	jal	bf2 <wait>
      if(st1 != 0 || st2 != 0 || strcmp(buf, "hi\n") != 0){
     61a:	f8442783          	lw	a5,-124(s0)
     61e:	f9842b83          	lw	s7,-104(s0)
     622:	0177eb33          	or	s6,a5,s7
     626:	180b1963          	bnez	s6,7b8 <go+0x744>
     62a:	00001597          	auipc	a1,0x1
     62e:	e2e58593          	add	a1,a1,-466 # 1458 <malloc+0x3a0>
     632:	f8040513          	add	a0,s0,-128
     636:	2c8000ef          	jal	8fe <strcmp>
     63a:	ac0503e3          	beqz	a0,100 <go+0x8c>
     63e:	aab5                	j	7ba <go+0x746>
        fprintf(2, "grind: pipe failed\n");
     640:	00001597          	auipc	a1,0x1
     644:	ca058593          	add	a1,a1,-864 # 12e0 <malloc+0x228>
     648:	4509                	li	a0,2
     64a:	191000ef          	jal	fda <fprintf>
        exit(1);
     64e:	4505                	li	a0,1
     650:	59a000ef          	jal	bea <exit>
        fprintf(2, "grind: pipe failed\n");
     654:	00001597          	auipc	a1,0x1
     658:	c8c58593          	add	a1,a1,-884 # 12e0 <malloc+0x228>
     65c:	4509                	li	a0,2
     65e:	17d000ef          	jal	fda <fprintf>
        exit(1);
     662:	4505                	li	a0,1
     664:	586000ef          	jal	bea <exit>
        close(bb[0]);
     668:	f9042503          	lw	a0,-112(s0)
     66c:	5a6000ef          	jal	c12 <close>
        close(bb[1]);
     670:	f9442503          	lw	a0,-108(s0)
     674:	59e000ef          	jal	c12 <close>
        close(aa[0]);
     678:	f8842503          	lw	a0,-120(s0)
     67c:	596000ef          	jal	c12 <close>
        close(1);
     680:	4505                	li	a0,1
     682:	590000ef          	jal	c12 <close>
        if(dup(aa[1]) != 1){
     686:	f8c42503          	lw	a0,-116(s0)
     68a:	5d8000ef          	jal	c62 <dup>
     68e:	4785                	li	a5,1
     690:	00f50c63          	beq	a0,a5,6a8 <go+0x634>
          fprintf(2, "grind: dup failed\n");
     694:	00001597          	auipc	a1,0x1
     698:	d4c58593          	add	a1,a1,-692 # 13e0 <malloc+0x328>
     69c:	4509                	li	a0,2
     69e:	13d000ef          	jal	fda <fprintf>
          exit(1);
     6a2:	4505                	li	a0,1
     6a4:	546000ef          	jal	bea <exit>
        close(aa[1]);
     6a8:	f8c42503          	lw	a0,-116(s0)
     6ac:	566000ef          	jal	c12 <close>
        char *args[3] = { "echo", "hi", 0 };
     6b0:	00001797          	auipc	a5,0x1
     6b4:	d4878793          	add	a5,a5,-696 # 13f8 <malloc+0x340>
     6b8:	f8f43c23          	sd	a5,-104(s0)
     6bc:	00001797          	auipc	a5,0x1
     6c0:	d4478793          	add	a5,a5,-700 # 1400 <malloc+0x348>
     6c4:	faf43023          	sd	a5,-96(s0)
     6c8:	fa043423          	sd	zero,-88(s0)
        exec("grindir/../echo", args);
     6cc:	f9840593          	add	a1,s0,-104
     6d0:	00001517          	auipc	a0,0x1
     6d4:	d3850513          	add	a0,a0,-712 # 1408 <malloc+0x350>
     6d8:	54a000ef          	jal	c22 <exec>
        fprintf(2, "grind: echo: not found\n");
     6dc:	00001597          	auipc	a1,0x1
     6e0:	d3c58593          	add	a1,a1,-708 # 1418 <malloc+0x360>
     6e4:	4509                	li	a0,2
     6e6:	0f5000ef          	jal	fda <fprintf>
        exit(2);
     6ea:	4509                	li	a0,2
     6ec:	4fe000ef          	jal	bea <exit>
        fprintf(2, "grind: fork failed\n");
     6f0:	00001597          	auipc	a1,0x1
     6f4:	bb058593          	add	a1,a1,-1104 # 12a0 <malloc+0x1e8>
     6f8:	4509                	li	a0,2
     6fa:	0e1000ef          	jal	fda <fprintf>
        exit(3);
     6fe:	450d                	li	a0,3
     700:	4ea000ef          	jal	bea <exit>
        close(aa[1]);
     704:	f8c42503          	lw	a0,-116(s0)
     708:	50a000ef          	jal	c12 <close>
        close(bb[0]);
     70c:	f9042503          	lw	a0,-112(s0)
     710:	502000ef          	jal	c12 <close>
        close(0);
     714:	4501                	li	a0,0
     716:	4fc000ef          	jal	c12 <close>
        if(dup(aa[0]) != 0){
     71a:	f8842503          	lw	a0,-120(s0)
     71e:	544000ef          	jal	c62 <dup>
     722:	c919                	beqz	a0,738 <go+0x6c4>
          fprintf(2, "grind: dup failed\n");
     724:	00001597          	auipc	a1,0x1
     728:	cbc58593          	add	a1,a1,-836 # 13e0 <malloc+0x328>
     72c:	4509                	li	a0,2
     72e:	0ad000ef          	jal	fda <fprintf>
          exit(4);
     732:	4511                	li	a0,4
     734:	4b6000ef          	jal	bea <exit>
        close(aa[0]);
     738:	f8842503          	lw	a0,-120(s0)
     73c:	4d6000ef          	jal	c12 <close>
        close(1);
     740:	4505                	li	a0,1
     742:	4d0000ef          	jal	c12 <close>
        if(dup(bb[1]) != 1){
     746:	f9442503          	lw	a0,-108(s0)
     74a:	518000ef          	jal	c62 <dup>
     74e:	4785                	li	a5,1
     750:	00f50c63          	beq	a0,a5,768 <go+0x6f4>
          fprintf(2, "grind: dup failed\n");
     754:	00001597          	auipc	a1,0x1
     758:	c8c58593          	add	a1,a1,-884 # 13e0 <malloc+0x328>
     75c:	4509                	li	a0,2
     75e:	07d000ef          	jal	fda <fprintf>
          exit(5);
     762:	4515                	li	a0,5
     764:	486000ef          	jal	bea <exit>
        close(bb[1]);
     768:	f9442503          	lw	a0,-108(s0)
     76c:	4a6000ef          	jal	c12 <close>
        char *args[2] = { "cat", 0 };
     770:	00001797          	auipc	a5,0x1
     774:	cc078793          	add	a5,a5,-832 # 1430 <malloc+0x378>
     778:	f8f43c23          	sd	a5,-104(s0)
     77c:	fa043023          	sd	zero,-96(s0)
        exec("/cat", args);
     780:	f9840593          	add	a1,s0,-104
     784:	00001517          	auipc	a0,0x1
     788:	cb450513          	add	a0,a0,-844 # 1438 <malloc+0x380>
     78c:	496000ef          	jal	c22 <exec>
        fprintf(2, "grind: cat: not found\n");
     790:	00001597          	auipc	a1,0x1
     794:	cb058593          	add	a1,a1,-848 # 1440 <malloc+0x388>
     798:	4509                	li	a0,2
     79a:	041000ef          	jal	fda <fprintf>
        exit(6);
     79e:	4519                	li	a0,6
     7a0:	44a000ef          	jal	bea <exit>
        fprintf(2, "grind: fork failed\n");
     7a4:	00001597          	auipc	a1,0x1
     7a8:	afc58593          	add	a1,a1,-1284 # 12a0 <malloc+0x1e8>
     7ac:	4509                	li	a0,2
     7ae:	02d000ef          	jal	fda <fprintf>
        exit(7);
     7b2:	451d                	li	a0,7
     7b4:	436000ef          	jal	bea <exit>
      if(st1 != 0 || st2 != 0 || strcmp(buf, "hi\n") != 0){
     7b8:	8b3e                	mv	s6,a5
        printf("grind: exec pipeline failed %d %d \"%s\"\n", st1, st2, buf);
     7ba:	f8040693          	add	a3,s0,-128
     7be:	865e                	mv	a2,s7
     7c0:	85da                	mv	a1,s6
     7c2:	00001517          	auipc	a0,0x1
     7c6:	c9e50513          	add	a0,a0,-866 # 1460 <malloc+0x3a8>
     7ca:	03b000ef          	jal	1004 <printf>
        exit(1);
     7ce:	4505                	li	a0,1
     7d0:	41a000ef          	jal	bea <exit>

00000000000007d4 <iter>:
  }
}

void
iter()
{
     7d4:	7179                	add	sp,sp,-48
     7d6:	f406                	sd	ra,40(sp)
     7d8:	f022                	sd	s0,32(sp)
     7da:	ec26                	sd	s1,24(sp)
     7dc:	e84a                	sd	s2,16(sp)
     7de:	1800                	add	s0,sp,48
  unlink("a");
     7e0:	00001517          	auipc	a0,0x1
     7e4:	aa050513          	add	a0,a0,-1376 # 1280 <malloc+0x1c8>
     7e8:	452000ef          	jal	c3a <unlink>
  unlink("b");
     7ec:	00001517          	auipc	a0,0x1
     7f0:	a4450513          	add	a0,a0,-1468 # 1230 <malloc+0x178>
     7f4:	446000ef          	jal	c3a <unlink>
  
  int pid1 = fork();
     7f8:	3ea000ef          	jal	be2 <fork>
  if(pid1 < 0){
     7fc:	00054f63          	bltz	a0,81a <iter+0x46>
     800:	84aa                	mv	s1,a0
    printf("grind: fork failed\n");
    exit(1);
  }
  if(pid1 == 0){
     802:	e50d                	bnez	a0,82c <iter+0x58>
    rand_next ^= 31;
     804:	00001717          	auipc	a4,0x1
     808:	7fc70713          	add	a4,a4,2044 # 2000 <rand_next>
     80c:	631c                	ld	a5,0(a4)
     80e:	01f7c793          	xor	a5,a5,31
     812:	e31c                	sd	a5,0(a4)
    go(0);
     814:	4501                	li	a0,0
     816:	85fff0ef          	jal	74 <go>
    printf("grind: fork failed\n");
     81a:	00001517          	auipc	a0,0x1
     81e:	a8650513          	add	a0,a0,-1402 # 12a0 <malloc+0x1e8>
     822:	7e2000ef          	jal	1004 <printf>
    exit(1);
     826:	4505                	li	a0,1
     828:	3c2000ef          	jal	bea <exit>
    exit(0);
  }

  int pid2 = fork();
     82c:	3b6000ef          	jal	be2 <fork>
     830:	892a                	mv	s2,a0
  if(pid2 < 0){
     832:	02054063          	bltz	a0,852 <iter+0x7e>
    printf("grind: fork failed\n");
    exit(1);
  }
  if(pid2 == 0){
     836:	e51d                	bnez	a0,864 <iter+0x90>
    rand_next ^= 7177;
     838:	00001697          	auipc	a3,0x1
     83c:	7c868693          	add	a3,a3,1992 # 2000 <rand_next>
     840:	629c                	ld	a5,0(a3)
     842:	6709                	lui	a4,0x2
     844:	c0970713          	add	a4,a4,-1015 # 1c09 <digits+0x719>
     848:	8fb9                	xor	a5,a5,a4
     84a:	e29c                	sd	a5,0(a3)
    go(1);
     84c:	4505                	li	a0,1
     84e:	827ff0ef          	jal	74 <go>
    printf("grind: fork failed\n");
     852:	00001517          	auipc	a0,0x1
     856:	a4e50513          	add	a0,a0,-1458 # 12a0 <malloc+0x1e8>
     85a:	7aa000ef          	jal	1004 <printf>
    exit(1);
     85e:	4505                	li	a0,1
     860:	38a000ef          	jal	bea <exit>
    exit(0);
  }

  int st1 = -1;
     864:	57fd                	li	a5,-1
     866:	fcf42e23          	sw	a5,-36(s0)
  wait(&st1);
     86a:	fdc40513          	add	a0,s0,-36
     86e:	384000ef          	jal	bf2 <wait>
  if(st1 != 0){
     872:	fdc42783          	lw	a5,-36(s0)
     876:	eb99                	bnez	a5,88c <iter+0xb8>
    kill(pid1);
    kill(pid2);
  }
  int st2 = -1;
     878:	57fd                	li	a5,-1
     87a:	fcf42c23          	sw	a5,-40(s0)
  wait(&st2);
     87e:	fd840513          	add	a0,s0,-40
     882:	370000ef          	jal	bf2 <wait>

  exit(0);
     886:	4501                	li	a0,0
     888:	362000ef          	jal	bea <exit>
    kill(pid1);
     88c:	8526                	mv	a0,s1
     88e:	38c000ef          	jal	c1a <kill>
    kill(pid2);
     892:	854a                	mv	a0,s2
     894:	386000ef          	jal	c1a <kill>
     898:	b7c5                	j	878 <iter+0xa4>

000000000000089a <main>:
}

int
main()
{
     89a:	1101                	add	sp,sp,-32
     89c:	ec06                	sd	ra,24(sp)
     89e:	e822                	sd	s0,16(sp)
     8a0:	e426                	sd	s1,8(sp)
     8a2:	1000                	add	s0,sp,32
    }
    if(pid > 0){
      wait(0);
    }
    sleep(20);
    rand_next += 1;
     8a4:	00001497          	auipc	s1,0x1
     8a8:	75c48493          	add	s1,s1,1884 # 2000 <rand_next>
     8ac:	a809                	j	8be <main+0x24>
      iter();
     8ae:	f27ff0ef          	jal	7d4 <iter>
    sleep(20);
     8b2:	4551                	li	a0,20
     8b4:	3c6000ef          	jal	c7a <sleep>
    rand_next += 1;
     8b8:	609c                	ld	a5,0(s1)
     8ba:	0785                	add	a5,a5,1
     8bc:	e09c                	sd	a5,0(s1)
    int pid = fork();
     8be:	324000ef          	jal	be2 <fork>
    if(pid == 0){
     8c2:	d575                	beqz	a0,8ae <main+0x14>
    if(pid > 0){
     8c4:	fea057e3          	blez	a0,8b2 <main+0x18>
      wait(0);
     8c8:	4501                	li	a0,0
     8ca:	328000ef          	jal	bf2 <wait>
     8ce:	b7d5                	j	8b2 <main+0x18>

00000000000008d0 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
     8d0:	1141                	add	sp,sp,-16
     8d2:	e406                	sd	ra,8(sp)
     8d4:	e022                	sd	s0,0(sp)
     8d6:	0800                	add	s0,sp,16
  extern int main();
  main();
     8d8:	fc3ff0ef          	jal	89a <main>
  exit(0);
     8dc:	4501                	li	a0,0
     8de:	30c000ef          	jal	bea <exit>

00000000000008e2 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
     8e2:	1141                	add	sp,sp,-16
     8e4:	e422                	sd	s0,8(sp)
     8e6:	0800                	add	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
     8e8:	87aa                	mv	a5,a0
     8ea:	0585                	add	a1,a1,1
     8ec:	0785                	add	a5,a5,1
     8ee:	fff5c703          	lbu	a4,-1(a1)
     8f2:	fee78fa3          	sb	a4,-1(a5)
     8f6:	fb75                	bnez	a4,8ea <strcpy+0x8>
    ;
  return os;
}
     8f8:	6422                	ld	s0,8(sp)
     8fa:	0141                	add	sp,sp,16
     8fc:	8082                	ret

00000000000008fe <strcmp>:

int
strcmp(const char *p, const char *q)
{
     8fe:	1141                	add	sp,sp,-16
     900:	e422                	sd	s0,8(sp)
     902:	0800                	add	s0,sp,16
  while(*p && *p == *q)
     904:	00054783          	lbu	a5,0(a0)
     908:	cb91                	beqz	a5,91c <strcmp+0x1e>
     90a:	0005c703          	lbu	a4,0(a1)
     90e:	00f71763          	bne	a4,a5,91c <strcmp+0x1e>
    p++, q++;
     912:	0505                	add	a0,a0,1
     914:	0585                	add	a1,a1,1
  while(*p && *p == *q)
     916:	00054783          	lbu	a5,0(a0)
     91a:	fbe5                	bnez	a5,90a <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
     91c:	0005c503          	lbu	a0,0(a1)
}
     920:	40a7853b          	subw	a0,a5,a0
     924:	6422                	ld	s0,8(sp)
     926:	0141                	add	sp,sp,16
     928:	8082                	ret

000000000000092a <strlen>:

uint
strlen(const char *s)
{
     92a:	1141                	add	sp,sp,-16
     92c:	e422                	sd	s0,8(sp)
     92e:	0800                	add	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
     930:	00054783          	lbu	a5,0(a0)
     934:	cf91                	beqz	a5,950 <strlen+0x26>
     936:	0505                	add	a0,a0,1
     938:	87aa                	mv	a5,a0
     93a:	86be                	mv	a3,a5
     93c:	0785                	add	a5,a5,1
     93e:	fff7c703          	lbu	a4,-1(a5)
     942:	ff65                	bnez	a4,93a <strlen+0x10>
     944:	40a6853b          	subw	a0,a3,a0
     948:	2505                	addw	a0,a0,1
    ;
  return n;
}
     94a:	6422                	ld	s0,8(sp)
     94c:	0141                	add	sp,sp,16
     94e:	8082                	ret
  for(n = 0; s[n]; n++)
     950:	4501                	li	a0,0
     952:	bfe5                	j	94a <strlen+0x20>

0000000000000954 <memset>:

void*
memset(void *dst, int c, uint n)
{
     954:	1141                	add	sp,sp,-16
     956:	e422                	sd	s0,8(sp)
     958:	0800                	add	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
     95a:	ca19                	beqz	a2,970 <memset+0x1c>
     95c:	87aa                	mv	a5,a0
     95e:	1602                	sll	a2,a2,0x20
     960:	9201                	srl	a2,a2,0x20
     962:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     966:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
     96a:	0785                	add	a5,a5,1
     96c:	fee79de3          	bne	a5,a4,966 <memset+0x12>
  }
  return dst;
}
     970:	6422                	ld	s0,8(sp)
     972:	0141                	add	sp,sp,16
     974:	8082                	ret

0000000000000976 <strchr>:

char*
strchr(const char *s, char c)
{
     976:	1141                	add	sp,sp,-16
     978:	e422                	sd	s0,8(sp)
     97a:	0800                	add	s0,sp,16
  for(; *s; s++)
     97c:	00054783          	lbu	a5,0(a0)
     980:	cb99                	beqz	a5,996 <strchr+0x20>
    if(*s == c)
     982:	00f58763          	beq	a1,a5,990 <strchr+0x1a>
  for(; *s; s++)
     986:	0505                	add	a0,a0,1
     988:	00054783          	lbu	a5,0(a0)
     98c:	fbfd                	bnez	a5,982 <strchr+0xc>
      return (char*)s;
  return 0;
     98e:	4501                	li	a0,0
}
     990:	6422                	ld	s0,8(sp)
     992:	0141                	add	sp,sp,16
     994:	8082                	ret
  return 0;
     996:	4501                	li	a0,0
     998:	bfe5                	j	990 <strchr+0x1a>

000000000000099a <gets>:

char*
gets(char *buf, int max)
{
     99a:	711d                	add	sp,sp,-96
     99c:	ec86                	sd	ra,88(sp)
     99e:	e8a2                	sd	s0,80(sp)
     9a0:	e4a6                	sd	s1,72(sp)
     9a2:	e0ca                	sd	s2,64(sp)
     9a4:	fc4e                	sd	s3,56(sp)
     9a6:	f852                	sd	s4,48(sp)
     9a8:	f456                	sd	s5,40(sp)
     9aa:	f05a                	sd	s6,32(sp)
     9ac:	ec5e                	sd	s7,24(sp)
     9ae:	1080                	add	s0,sp,96
     9b0:	8baa                	mv	s7,a0
     9b2:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
     9b4:	892a                	mv	s2,a0
     9b6:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
     9b8:	4aa9                	li	s5,10
     9ba:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
     9bc:	89a6                	mv	s3,s1
     9be:	2485                	addw	s1,s1,1
     9c0:	0344d663          	bge	s1,s4,9ec <gets+0x52>
    cc = read(0, &c, 1);
     9c4:	4605                	li	a2,1
     9c6:	faf40593          	add	a1,s0,-81
     9ca:	4501                	li	a0,0
     9cc:	236000ef          	jal	c02 <read>
    if(cc < 1)
     9d0:	00a05e63          	blez	a0,9ec <gets+0x52>
    buf[i++] = c;
     9d4:	faf44783          	lbu	a5,-81(s0)
     9d8:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
     9dc:	01578763          	beq	a5,s5,9ea <gets+0x50>
     9e0:	0905                	add	s2,s2,1
     9e2:	fd679de3          	bne	a5,s6,9bc <gets+0x22>
  for(i=0; i+1 < max; ){
     9e6:	89a6                	mv	s3,s1
     9e8:	a011                	j	9ec <gets+0x52>
     9ea:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
     9ec:	99de                	add	s3,s3,s7
     9ee:	00098023          	sb	zero,0(s3)
  return buf;
}
     9f2:	855e                	mv	a0,s7
     9f4:	60e6                	ld	ra,88(sp)
     9f6:	6446                	ld	s0,80(sp)
     9f8:	64a6                	ld	s1,72(sp)
     9fa:	6906                	ld	s2,64(sp)
     9fc:	79e2                	ld	s3,56(sp)
     9fe:	7a42                	ld	s4,48(sp)
     a00:	7aa2                	ld	s5,40(sp)
     a02:	7b02                	ld	s6,32(sp)
     a04:	6be2                	ld	s7,24(sp)
     a06:	6125                	add	sp,sp,96
     a08:	8082                	ret

0000000000000a0a <stat>:

int
stat(const char *n, struct stat *st)
{
     a0a:	1101                	add	sp,sp,-32
     a0c:	ec06                	sd	ra,24(sp)
     a0e:	e822                	sd	s0,16(sp)
     a10:	e426                	sd	s1,8(sp)
     a12:	e04a                	sd	s2,0(sp)
     a14:	1000                	add	s0,sp,32
     a16:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     a18:	4581                	li	a1,0
     a1a:	210000ef          	jal	c2a <open>
  if(fd < 0)
     a1e:	02054163          	bltz	a0,a40 <stat+0x36>
     a22:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     a24:	85ca                	mv	a1,s2
     a26:	21c000ef          	jal	c42 <fstat>
     a2a:	892a                	mv	s2,a0
  close(fd);
     a2c:	8526                	mv	a0,s1
     a2e:	1e4000ef          	jal	c12 <close>
  return r;
}
     a32:	854a                	mv	a0,s2
     a34:	60e2                	ld	ra,24(sp)
     a36:	6442                	ld	s0,16(sp)
     a38:	64a2                	ld	s1,8(sp)
     a3a:	6902                	ld	s2,0(sp)
     a3c:	6105                	add	sp,sp,32
     a3e:	8082                	ret
    return -1;
     a40:	597d                	li	s2,-1
     a42:	bfc5                	j	a32 <stat+0x28>

0000000000000a44 <atoi>:

int
atoi(const char *s)
{
     a44:	1141                	add	sp,sp,-16
     a46:	e422                	sd	s0,8(sp)
     a48:	0800                	add	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
     a4a:	00054683          	lbu	a3,0(a0)
     a4e:	fd06879b          	addw	a5,a3,-48
     a52:	0ff7f793          	zext.b	a5,a5
     a56:	4625                	li	a2,9
     a58:	02f66863          	bltu	a2,a5,a88 <atoi+0x44>
     a5c:	872a                	mv	a4,a0
  n = 0;
     a5e:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
     a60:	0705                	add	a4,a4,1
     a62:	0025179b          	sllw	a5,a0,0x2
     a66:	9fa9                	addw	a5,a5,a0
     a68:	0017979b          	sllw	a5,a5,0x1
     a6c:	9fb5                	addw	a5,a5,a3
     a6e:	fd07851b          	addw	a0,a5,-48
  while('0' <= *s && *s <= '9')
     a72:	00074683          	lbu	a3,0(a4)
     a76:	fd06879b          	addw	a5,a3,-48
     a7a:	0ff7f793          	zext.b	a5,a5
     a7e:	fef671e3          	bgeu	a2,a5,a60 <atoi+0x1c>
  return n;
}
     a82:	6422                	ld	s0,8(sp)
     a84:	0141                	add	sp,sp,16
     a86:	8082                	ret
  n = 0;
     a88:	4501                	li	a0,0
     a8a:	bfe5                	j	a82 <atoi+0x3e>

0000000000000a8c <itoa>:

char * itoa(int num) {
     a8c:	1141                	add	sp,sp,-16
     a8e:	e422                	sd	s0,8(sp)
     a90:	0800                	add	s0,sp,16
	int i = 0;           // index for string when adding digits
	int start, end;      // used to reverse the digits;
	int isneg = (num < 0); // integer (boolean) indicating num is negative
	char tmpchar;        // temp variable used to swap characters

	if (num == 0) { // zero is a special case
     a92:	cd35                	beqz	a0,b0e <itoa+0x82>
     a94:	00002617          	auipc	a2,0x2
     a98:	97460613          	add	a2,a2,-1676 # 2408 <str.0>
     a9c:	85b2                	mv	a1,a2
     a9e:	872a                	mv	a4,a0
	int i = 0;           // index for string when adding digits
     aa0:	4781                	li	a5,0
		str[i] = '\0'; // NULL terminate string
		return str; // return with the string, "0"
	}     // None of the rest executes for zero

	while (num != 0) { // not zero, convert each digit
		str[i++] = (num % 10) + '0'; // add ASCII char in reverse order
     aa2:	4829                	li	a6,10
     aa4:	88be                	mv	a7,a5
     aa6:	2785                	addw	a5,a5,1
     aa8:	030766bb          	remw	a3,a4,a6
     aac:	0306869b          	addw	a3,a3,48
     ab0:	00d58023          	sb	a3,0(a1)
		num = num / 10; // go to next digit
     ab4:	0307473b          	divw	a4,a4,a6
	while (num != 0) { // not zero, convert each digit
     ab8:	0585                	add	a1,a1,1
     aba:	f76d                	bnez	a4,aa4 <itoa+0x18>
	}

	if (isneg) str[i++] = '-'; // if negative add the minus sign
     abc:	06054463          	bltz	a0,b24 <itoa+0x98>
	str[i] = '\0'; // NULL terminate the string
     ac0:	00002717          	auipc	a4,0x2
     ac4:	94870713          	add	a4,a4,-1720 # 2408 <str.0>
     ac8:	973e                	add	a4,a4,a5
     aca:	00070023          	sb	zero,0(a4)

	// now reverse the string
	start = 0; // initialize start and end to the first and last ASCII
	end = i - 1; // character positions (not the NULL)
     ace:	fff7859b          	addw	a1,a5,-1
	while (start < end) { // swap the char at end with the one at start
     ad2:	02b05763          	blez	a1,b00 <itoa+0x74>
     ad6:	86ba                	mv	a3,a4
     ad8:	fff7871b          	addw	a4,a5,-1
		tmpchar = str[start];
     adc:	00064783          	lbu	a5,0(a2)
		str[start] = str[end];
     ae0:	fff6c503          	lbu	a0,-1(a3)
     ae4:	00a60023          	sb	a0,0(a2)
		str[end] = tmpchar;
     ae8:	fef68fa3          	sb	a5,-1(a3)
		start++;
		end--;
     aec:	fff5879b          	addw	a5,a1,-1
     af0:	0007859b          	sext.w	a1,a5
	while (start < end) { // swap the char at end with the one at start
     af4:	0605                	add	a2,a2,1
     af6:	16fd                	add	a3,a3,-1
     af8:	40f707bb          	subw	a5,a4,a5
     afc:	feb7c0e3          	blt	a5,a1,adc <itoa+0x50>
	}
	return str;
}
     b00:	00002517          	auipc	a0,0x2
     b04:	90850513          	add	a0,a0,-1784 # 2408 <str.0>
     b08:	6422                	ld	s0,8(sp)
     b0a:	0141                	add	sp,sp,16
     b0c:	8082                	ret
		str[i++] = '0'; // set string to "0"
     b0e:	00002797          	auipc	a5,0x2
     b12:	8fa78793          	add	a5,a5,-1798 # 2408 <str.0>
     b16:	03000713          	li	a4,48
     b1a:	00e78023          	sb	a4,0(a5)
		str[i] = '\0'; // NULL terminate string
     b1e:	000780a3          	sb	zero,1(a5)
		return str; // return with the string, "0"
     b22:	bff9                	j	b00 <itoa+0x74>
	if (isneg) str[i++] = '-'; // if negative add the minus sign
     b24:	00002717          	auipc	a4,0x2
     b28:	8e470713          	add	a4,a4,-1820 # 2408 <str.0>
     b2c:	97ba                	add	a5,a5,a4
     b2e:	02d00713          	li	a4,45
     b32:	00e78023          	sb	a4,0(a5)
     b36:	0028879b          	addw	a5,a7,2
     b3a:	b759                	j	ac0 <itoa+0x34>

0000000000000b3c <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
     b3c:	1141                	add	sp,sp,-16
     b3e:	e422                	sd	s0,8(sp)
     b40:	0800                	add	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     b42:	02b57463          	bgeu	a0,a1,b6a <memmove+0x2e>
    while(n-- > 0)
     b46:	00c05f63          	blez	a2,b64 <memmove+0x28>
     b4a:	1602                	sll	a2,a2,0x20
     b4c:	9201                	srl	a2,a2,0x20
     b4e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     b52:	872a                	mv	a4,a0
      *dst++ = *src++;
     b54:	0585                	add	a1,a1,1
     b56:	0705                	add	a4,a4,1
     b58:	fff5c683          	lbu	a3,-1(a1)
     b5c:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
     b60:	fee79ae3          	bne	a5,a4,b54 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     b64:	6422                	ld	s0,8(sp)
     b66:	0141                	add	sp,sp,16
     b68:	8082                	ret
    dst += n;
     b6a:	00c50733          	add	a4,a0,a2
    src += n;
     b6e:	95b2                	add	a1,a1,a2
    while(n-- > 0)
     b70:	fec05ae3          	blez	a2,b64 <memmove+0x28>
     b74:	fff6079b          	addw	a5,a2,-1
     b78:	1782                	sll	a5,a5,0x20
     b7a:	9381                	srl	a5,a5,0x20
     b7c:	fff7c793          	not	a5,a5
     b80:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     b82:	15fd                	add	a1,a1,-1
     b84:	177d                	add	a4,a4,-1
     b86:	0005c683          	lbu	a3,0(a1)
     b8a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
     b8e:	fee79ae3          	bne	a5,a4,b82 <memmove+0x46>
     b92:	bfc9                	j	b64 <memmove+0x28>

0000000000000b94 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     b94:	1141                	add	sp,sp,-16
     b96:	e422                	sd	s0,8(sp)
     b98:	0800                	add	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     b9a:	ca05                	beqz	a2,bca <memcmp+0x36>
     b9c:	fff6069b          	addw	a3,a2,-1
     ba0:	1682                	sll	a3,a3,0x20
     ba2:	9281                	srl	a3,a3,0x20
     ba4:	0685                	add	a3,a3,1
     ba6:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
     ba8:	00054783          	lbu	a5,0(a0)
     bac:	0005c703          	lbu	a4,0(a1)
     bb0:	00e79863          	bne	a5,a4,bc0 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
     bb4:	0505                	add	a0,a0,1
    p2++;
     bb6:	0585                	add	a1,a1,1
  while (n-- > 0) {
     bb8:	fed518e3          	bne	a0,a3,ba8 <memcmp+0x14>
  }
  return 0;
     bbc:	4501                	li	a0,0
     bbe:	a019                	j	bc4 <memcmp+0x30>
      return *p1 - *p2;
     bc0:	40e7853b          	subw	a0,a5,a4
}
     bc4:	6422                	ld	s0,8(sp)
     bc6:	0141                	add	sp,sp,16
     bc8:	8082                	ret
  return 0;
     bca:	4501                	li	a0,0
     bcc:	bfe5                	j	bc4 <memcmp+0x30>

0000000000000bce <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     bce:	1141                	add	sp,sp,-16
     bd0:	e406                	sd	ra,8(sp)
     bd2:	e022                	sd	s0,0(sp)
     bd4:	0800                	add	s0,sp,16
  return memmove(dst, src, n);
     bd6:	f67ff0ef          	jal	b3c <memmove>
}
     bda:	60a2                	ld	ra,8(sp)
     bdc:	6402                	ld	s0,0(sp)
     bde:	0141                	add	sp,sp,16
     be0:	8082                	ret

0000000000000be2 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     be2:	4885                	li	a7,1
 ecall
     be4:	00000073          	ecall
 ret
     be8:	8082                	ret

0000000000000bea <exit>:
.global exit
exit:
 li a7, SYS_exit
     bea:	4889                	li	a7,2
 ecall
     bec:	00000073          	ecall
 ret
     bf0:	8082                	ret

0000000000000bf2 <wait>:
.global wait
wait:
 li a7, SYS_wait
     bf2:	488d                	li	a7,3
 ecall
     bf4:	00000073          	ecall
 ret
     bf8:	8082                	ret

0000000000000bfa <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     bfa:	4891                	li	a7,4
 ecall
     bfc:	00000073          	ecall
 ret
     c00:	8082                	ret

0000000000000c02 <read>:
.global read
read:
 li a7, SYS_read
     c02:	4895                	li	a7,5
 ecall
     c04:	00000073          	ecall
 ret
     c08:	8082                	ret

0000000000000c0a <write>:
.global write
write:
 li a7, SYS_write
     c0a:	48c1                	li	a7,16
 ecall
     c0c:	00000073          	ecall
 ret
     c10:	8082                	ret

0000000000000c12 <close>:
.global close
close:
 li a7, SYS_close
     c12:	48d5                	li	a7,21
 ecall
     c14:	00000073          	ecall
 ret
     c18:	8082                	ret

0000000000000c1a <kill>:
.global kill
kill:
 li a7, SYS_kill
     c1a:	4899                	li	a7,6
 ecall
     c1c:	00000073          	ecall
 ret
     c20:	8082                	ret

0000000000000c22 <exec>:
.global exec
exec:
 li a7, SYS_exec
     c22:	489d                	li	a7,7
 ecall
     c24:	00000073          	ecall
 ret
     c28:	8082                	ret

0000000000000c2a <open>:
.global open
open:
 li a7, SYS_open
     c2a:	48bd                	li	a7,15
 ecall
     c2c:	00000073          	ecall
 ret
     c30:	8082                	ret

0000000000000c32 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     c32:	48c5                	li	a7,17
 ecall
     c34:	00000073          	ecall
 ret
     c38:	8082                	ret

0000000000000c3a <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     c3a:	48c9                	li	a7,18
 ecall
     c3c:	00000073          	ecall
 ret
     c40:	8082                	ret

0000000000000c42 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     c42:	48a1                	li	a7,8
 ecall
     c44:	00000073          	ecall
 ret
     c48:	8082                	ret

0000000000000c4a <link>:
.global link
link:
 li a7, SYS_link
     c4a:	48cd                	li	a7,19
 ecall
     c4c:	00000073          	ecall
 ret
     c50:	8082                	ret

0000000000000c52 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
     c52:	48d1                	li	a7,20
 ecall
     c54:	00000073          	ecall
 ret
     c58:	8082                	ret

0000000000000c5a <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
     c5a:	48a5                	li	a7,9
 ecall
     c5c:	00000073          	ecall
 ret
     c60:	8082                	ret

0000000000000c62 <dup>:
.global dup
dup:
 li a7, SYS_dup
     c62:	48a9                	li	a7,10
 ecall
     c64:	00000073          	ecall
 ret
     c68:	8082                	ret

0000000000000c6a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
     c6a:	48ad                	li	a7,11
 ecall
     c6c:	00000073          	ecall
 ret
     c70:	8082                	ret

0000000000000c72 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
     c72:	48b1                	li	a7,12
 ecall
     c74:	00000073          	ecall
 ret
     c78:	8082                	ret

0000000000000c7a <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
     c7a:	48b5                	li	a7,13
 ecall
     c7c:	00000073          	ecall
 ret
     c80:	8082                	ret

0000000000000c82 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
     c82:	48b9                	li	a7,14
 ecall
     c84:	00000073          	ecall
 ret
     c88:	8082                	ret

0000000000000c8a <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
     c8a:	1101                	add	sp,sp,-32
     c8c:	ec06                	sd	ra,24(sp)
     c8e:	e822                	sd	s0,16(sp)
     c90:	1000                	add	s0,sp,32
     c92:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
     c96:	4605                	li	a2,1
     c98:	fef40593          	add	a1,s0,-17
     c9c:	f6fff0ef          	jal	c0a <write>
}
     ca0:	60e2                	ld	ra,24(sp)
     ca2:	6442                	ld	s0,16(sp)
     ca4:	6105                	add	sp,sp,32
     ca6:	8082                	ret

0000000000000ca8 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
     ca8:	7139                	add	sp,sp,-64
     caa:	fc06                	sd	ra,56(sp)
     cac:	f822                	sd	s0,48(sp)
     cae:	f426                	sd	s1,40(sp)
     cb0:	f04a                	sd	s2,32(sp)
     cb2:	ec4e                	sd	s3,24(sp)
     cb4:	0080                	add	s0,sp,64
     cb6:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
     cb8:	c299                	beqz	a3,cbe <printint+0x16>
     cba:	0805c763          	bltz	a1,d48 <printint+0xa0>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
     cbe:	2581                	sext.w	a1,a1
  neg = 0;
     cc0:	4881                	li	a7,0
     cc2:	fc040693          	add	a3,s0,-64
  }

  i = 0;
     cc6:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
     cc8:	2601                	sext.w	a2,a2
     cca:	00001517          	auipc	a0,0x1
     cce:	82650513          	add	a0,a0,-2010 # 14f0 <digits>
     cd2:	883a                	mv	a6,a4
     cd4:	2705                	addw	a4,a4,1
     cd6:	02c5f7bb          	remuw	a5,a1,a2
     cda:	1782                	sll	a5,a5,0x20
     cdc:	9381                	srl	a5,a5,0x20
     cde:	97aa                	add	a5,a5,a0
     ce0:	0007c783          	lbu	a5,0(a5)
     ce4:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
     ce8:	0005879b          	sext.w	a5,a1
     cec:	02c5d5bb          	divuw	a1,a1,a2
     cf0:	0685                	add	a3,a3,1
     cf2:	fec7f0e3          	bgeu	a5,a2,cd2 <printint+0x2a>
  if(neg)
     cf6:	00088c63          	beqz	a7,d0e <printint+0x66>
    buf[i++] = '-';
     cfa:	fd070793          	add	a5,a4,-48
     cfe:	00878733          	add	a4,a5,s0
     d02:	02d00793          	li	a5,45
     d06:	fef70823          	sb	a5,-16(a4)
     d0a:	0028071b          	addw	a4,a6,2

  while(--i >= 0)
     d0e:	02e05663          	blez	a4,d3a <printint+0x92>
     d12:	fc040793          	add	a5,s0,-64
     d16:	00e78933          	add	s2,a5,a4
     d1a:	fff78993          	add	s3,a5,-1
     d1e:	99ba                	add	s3,s3,a4
     d20:	377d                	addw	a4,a4,-1
     d22:	1702                	sll	a4,a4,0x20
     d24:	9301                	srl	a4,a4,0x20
     d26:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
     d2a:	fff94583          	lbu	a1,-1(s2)
     d2e:	8526                	mv	a0,s1
     d30:	f5bff0ef          	jal	c8a <putc>
  while(--i >= 0)
     d34:	197d                	add	s2,s2,-1
     d36:	ff391ae3          	bne	s2,s3,d2a <printint+0x82>
}
     d3a:	70e2                	ld	ra,56(sp)
     d3c:	7442                	ld	s0,48(sp)
     d3e:	74a2                	ld	s1,40(sp)
     d40:	7902                	ld	s2,32(sp)
     d42:	69e2                	ld	s3,24(sp)
     d44:	6121                	add	sp,sp,64
     d46:	8082                	ret
    x = -xx;
     d48:	40b005bb          	negw	a1,a1
    neg = 1;
     d4c:	4885                	li	a7,1
    x = -xx;
     d4e:	bf95                	j	cc2 <printint+0x1a>

0000000000000d50 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
     d50:	711d                	add	sp,sp,-96
     d52:	ec86                	sd	ra,88(sp)
     d54:	e8a2                	sd	s0,80(sp)
     d56:	e4a6                	sd	s1,72(sp)
     d58:	e0ca                	sd	s2,64(sp)
     d5a:	fc4e                	sd	s3,56(sp)
     d5c:	f852                	sd	s4,48(sp)
     d5e:	f456                	sd	s5,40(sp)
     d60:	f05a                	sd	s6,32(sp)
     d62:	ec5e                	sd	s7,24(sp)
     d64:	e862                	sd	s8,16(sp)
     d66:	e466                	sd	s9,8(sp)
     d68:	e06a                	sd	s10,0(sp)
     d6a:	1080                	add	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
     d6c:	0005c903          	lbu	s2,0(a1)
     d70:	24090763          	beqz	s2,fbe <vprintf+0x26e>
     d74:	8b2a                	mv	s6,a0
     d76:	8a2e                	mv	s4,a1
     d78:	8bb2                	mv	s7,a2
  state = 0;
     d7a:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
     d7c:	4481                	li	s1,0
     d7e:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
     d80:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
     d84:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
     d88:	06c00c93          	li	s9,108
     d8c:	a005                	j	dac <vprintf+0x5c>
        putc(fd, c0);
     d8e:	85ca                	mv	a1,s2
     d90:	855a                	mv	a0,s6
     d92:	ef9ff0ef          	jal	c8a <putc>
     d96:	a019                	j	d9c <vprintf+0x4c>
    } else if(state == '%'){
     d98:	03598263          	beq	s3,s5,dbc <vprintf+0x6c>
  for(i = 0; fmt[i]; i++){
     d9c:	2485                	addw	s1,s1,1
     d9e:	8726                	mv	a4,s1
     da0:	009a07b3          	add	a5,s4,s1
     da4:	0007c903          	lbu	s2,0(a5)
     da8:	20090b63          	beqz	s2,fbe <vprintf+0x26e>
    c0 = fmt[i] & 0xff;
     dac:	0009079b          	sext.w	a5,s2
    if(state == 0){
     db0:	fe0994e3          	bnez	s3,d98 <vprintf+0x48>
      if(c0 == '%'){
     db4:	fd579de3          	bne	a5,s5,d8e <vprintf+0x3e>
        state = '%';
     db8:	89be                	mv	s3,a5
     dba:	b7cd                	j	d9c <vprintf+0x4c>
      if(c0) c1 = fmt[i+1] & 0xff;
     dbc:	c7c9                	beqz	a5,e46 <vprintf+0xf6>
     dbe:	00ea06b3          	add	a3,s4,a4
     dc2:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
     dc6:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
     dc8:	c681                	beqz	a3,dd0 <vprintf+0x80>
     dca:	9752                	add	a4,a4,s4
     dcc:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
     dd0:	03878f63          	beq	a5,s8,e0e <vprintf+0xbe>
      } else if(c0 == 'l' && c1 == 'd'){
     dd4:	05978963          	beq	a5,s9,e26 <vprintf+0xd6>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
     dd8:	07500713          	li	a4,117
     ddc:	0ee78363          	beq	a5,a4,ec2 <vprintf+0x172>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
     de0:	07800713          	li	a4,120
     de4:	12e78563          	beq	a5,a4,f0e <vprintf+0x1be>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
     de8:	07000713          	li	a4,112
     dec:	14e78a63          	beq	a5,a4,f40 <vprintf+0x1f0>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 's'){
     df0:	07300713          	li	a4,115
     df4:	18e78863          	beq	a5,a4,f84 <vprintf+0x234>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
     df8:	02500713          	li	a4,37
     dfc:	04e79563          	bne	a5,a4,e46 <vprintf+0xf6>
        putc(fd, '%');
     e00:	02500593          	li	a1,37
     e04:	855a                	mv	a0,s6
     e06:	e85ff0ef          	jal	c8a <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
#endif
      state = 0;
     e0a:	4981                	li	s3,0
     e0c:	bf41                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 1);
     e0e:	008b8913          	add	s2,s7,8
     e12:	4685                	li	a3,1
     e14:	4629                	li	a2,10
     e16:	000ba583          	lw	a1,0(s7)
     e1a:	855a                	mv	a0,s6
     e1c:	e8dff0ef          	jal	ca8 <printint>
     e20:	8bca                	mv	s7,s2
      state = 0;
     e22:	4981                	li	s3,0
     e24:	bfa5                	j	d9c <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'd'){
     e26:	06400793          	li	a5,100
     e2a:	02f68963          	beq	a3,a5,e5c <vprintf+0x10c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     e2e:	06c00793          	li	a5,108
     e32:	04f68263          	beq	a3,a5,e76 <vprintf+0x126>
      } else if(c0 == 'l' && c1 == 'u'){
     e36:	07500793          	li	a5,117
     e3a:	0af68063          	beq	a3,a5,eda <vprintf+0x18a>
      } else if(c0 == 'l' && c1 == 'x'){
     e3e:	07800793          	li	a5,120
     e42:	0ef68263          	beq	a3,a5,f26 <vprintf+0x1d6>
        putc(fd, '%');
     e46:	02500593          	li	a1,37
     e4a:	855a                	mv	a0,s6
     e4c:	e3fff0ef          	jal	c8a <putc>
        putc(fd, c0);
     e50:	85ca                	mv	a1,s2
     e52:	855a                	mv	a0,s6
     e54:	e37ff0ef          	jal	c8a <putc>
      state = 0;
     e58:	4981                	li	s3,0
     e5a:	b789                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
     e5c:	008b8913          	add	s2,s7,8
     e60:	4685                	li	a3,1
     e62:	4629                	li	a2,10
     e64:	000ba583          	lw	a1,0(s7)
     e68:	855a                	mv	a0,s6
     e6a:	e3fff0ef          	jal	ca8 <printint>
        i += 1;
     e6e:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
     e70:	8bca                	mv	s7,s2
      state = 0;
     e72:	4981                	li	s3,0
        i += 1;
     e74:	b725                	j	d9c <vprintf+0x4c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     e76:	06400793          	li	a5,100
     e7a:	02f60763          	beq	a2,a5,ea8 <vprintf+0x158>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
     e7e:	07500793          	li	a5,117
     e82:	06f60963          	beq	a2,a5,ef4 <vprintf+0x1a4>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
     e86:	07800793          	li	a5,120
     e8a:	faf61ee3          	bne	a2,a5,e46 <vprintf+0xf6>
        printint(fd, va_arg(ap, uint64), 16, 0);
     e8e:	008b8913          	add	s2,s7,8
     e92:	4681                	li	a3,0
     e94:	4641                	li	a2,16
     e96:	000ba583          	lw	a1,0(s7)
     e9a:	855a                	mv	a0,s6
     e9c:	e0dff0ef          	jal	ca8 <printint>
        i += 2;
     ea0:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
     ea2:	8bca                	mv	s7,s2
      state = 0;
     ea4:	4981                	li	s3,0
        i += 2;
     ea6:	bddd                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 1);
     ea8:	008b8913          	add	s2,s7,8
     eac:	4685                	li	a3,1
     eae:	4629                	li	a2,10
     eb0:	000ba583          	lw	a1,0(s7)
     eb4:	855a                	mv	a0,s6
     eb6:	df3ff0ef          	jal	ca8 <printint>
        i += 2;
     eba:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
     ebc:	8bca                	mv	s7,s2
      state = 0;
     ebe:	4981                	li	s3,0
        i += 2;
     ec0:	bdf1                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 10, 0);
     ec2:	008b8913          	add	s2,s7,8
     ec6:	4681                	li	a3,0
     ec8:	4629                	li	a2,10
     eca:	000ba583          	lw	a1,0(s7)
     ece:	855a                	mv	a0,s6
     ed0:	dd9ff0ef          	jal	ca8 <printint>
     ed4:	8bca                	mv	s7,s2
      state = 0;
     ed6:	4981                	li	s3,0
     ed8:	b5d1                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
     eda:	008b8913          	add	s2,s7,8
     ede:	4681                	li	a3,0
     ee0:	4629                	li	a2,10
     ee2:	000ba583          	lw	a1,0(s7)
     ee6:	855a                	mv	a0,s6
     ee8:	dc1ff0ef          	jal	ca8 <printint>
        i += 1;
     eec:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
     eee:	8bca                	mv	s7,s2
      state = 0;
     ef0:	4981                	li	s3,0
        i += 1;
     ef2:	b56d                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 10, 0);
     ef4:	008b8913          	add	s2,s7,8
     ef8:	4681                	li	a3,0
     efa:	4629                	li	a2,10
     efc:	000ba583          	lw	a1,0(s7)
     f00:	855a                	mv	a0,s6
     f02:	da7ff0ef          	jal	ca8 <printint>
        i += 2;
     f06:	2489                	addw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
     f08:	8bca                	mv	s7,s2
      state = 0;
     f0a:	4981                	li	s3,0
        i += 2;
     f0c:	bd41                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, int), 16, 0);
     f0e:	008b8913          	add	s2,s7,8
     f12:	4681                	li	a3,0
     f14:	4641                	li	a2,16
     f16:	000ba583          	lw	a1,0(s7)
     f1a:	855a                	mv	a0,s6
     f1c:	d8dff0ef          	jal	ca8 <printint>
     f20:	8bca                	mv	s7,s2
      state = 0;
     f22:	4981                	li	s3,0
     f24:	bda5                	j	d9c <vprintf+0x4c>
        printint(fd, va_arg(ap, uint64), 16, 0);
     f26:	008b8913          	add	s2,s7,8
     f2a:	4681                	li	a3,0
     f2c:	4641                	li	a2,16
     f2e:	000ba583          	lw	a1,0(s7)
     f32:	855a                	mv	a0,s6
     f34:	d75ff0ef          	jal	ca8 <printint>
        i += 1;
     f38:	2485                	addw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
     f3a:	8bca                	mv	s7,s2
      state = 0;
     f3c:	4981                	li	s3,0
        i += 1;
     f3e:	bdb9                	j	d9c <vprintf+0x4c>
        printptr(fd, va_arg(ap, uint64));
     f40:	008b8d13          	add	s10,s7,8
     f44:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
     f48:	03000593          	li	a1,48
     f4c:	855a                	mv	a0,s6
     f4e:	d3dff0ef          	jal	c8a <putc>
  putc(fd, 'x');
     f52:	07800593          	li	a1,120
     f56:	855a                	mv	a0,s6
     f58:	d33ff0ef          	jal	c8a <putc>
     f5c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
     f5e:	00000b97          	auipc	s7,0x0
     f62:	592b8b93          	add	s7,s7,1426 # 14f0 <digits>
     f66:	03c9d793          	srl	a5,s3,0x3c
     f6a:	97de                	add	a5,a5,s7
     f6c:	0007c583          	lbu	a1,0(a5)
     f70:	855a                	mv	a0,s6
     f72:	d19ff0ef          	jal	c8a <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
     f76:	0992                	sll	s3,s3,0x4
     f78:	397d                	addw	s2,s2,-1
     f7a:	fe0916e3          	bnez	s2,f66 <vprintf+0x216>
        printptr(fd, va_arg(ap, uint64));
     f7e:	8bea                	mv	s7,s10
      state = 0;
     f80:	4981                	li	s3,0
     f82:	bd29                	j	d9c <vprintf+0x4c>
        if((s = va_arg(ap, char*)) == 0)
     f84:	008b8993          	add	s3,s7,8
     f88:	000bb903          	ld	s2,0(s7)
     f8c:	00090f63          	beqz	s2,faa <vprintf+0x25a>
        for(; *s; s++)
     f90:	00094583          	lbu	a1,0(s2)
     f94:	c195                	beqz	a1,fb8 <vprintf+0x268>
          putc(fd, *s);
     f96:	855a                	mv	a0,s6
     f98:	cf3ff0ef          	jal	c8a <putc>
        for(; *s; s++)
     f9c:	0905                	add	s2,s2,1
     f9e:	00094583          	lbu	a1,0(s2)
     fa2:	f9f5                	bnez	a1,f96 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
     fa4:	8bce                	mv	s7,s3
      state = 0;
     fa6:	4981                	li	s3,0
     fa8:	bbd5                	j	d9c <vprintf+0x4c>
          s = "(null)";
     faa:	00000917          	auipc	s2,0x0
     fae:	53e90913          	add	s2,s2,1342 # 14e8 <malloc+0x430>
        for(; *s; s++)
     fb2:	02800593          	li	a1,40
     fb6:	b7c5                	j	f96 <vprintf+0x246>
        if((s = va_arg(ap, char*)) == 0)
     fb8:	8bce                	mv	s7,s3
      state = 0;
     fba:	4981                	li	s3,0
     fbc:	b3c5                	j	d9c <vprintf+0x4c>
    }
  }
}
     fbe:	60e6                	ld	ra,88(sp)
     fc0:	6446                	ld	s0,80(sp)
     fc2:	64a6                	ld	s1,72(sp)
     fc4:	6906                	ld	s2,64(sp)
     fc6:	79e2                	ld	s3,56(sp)
     fc8:	7a42                	ld	s4,48(sp)
     fca:	7aa2                	ld	s5,40(sp)
     fcc:	7b02                	ld	s6,32(sp)
     fce:	6be2                	ld	s7,24(sp)
     fd0:	6c42                	ld	s8,16(sp)
     fd2:	6ca2                	ld	s9,8(sp)
     fd4:	6d02                	ld	s10,0(sp)
     fd6:	6125                	add	sp,sp,96
     fd8:	8082                	ret

0000000000000fda <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
     fda:	715d                	add	sp,sp,-80
     fdc:	ec06                	sd	ra,24(sp)
     fde:	e822                	sd	s0,16(sp)
     fe0:	1000                	add	s0,sp,32
     fe2:	e010                	sd	a2,0(s0)
     fe4:	e414                	sd	a3,8(s0)
     fe6:	e818                	sd	a4,16(s0)
     fe8:	ec1c                	sd	a5,24(s0)
     fea:	03043023          	sd	a6,32(s0)
     fee:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
     ff2:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
     ff6:	8622                	mv	a2,s0
     ff8:	d59ff0ef          	jal	d50 <vprintf>
}
     ffc:	60e2                	ld	ra,24(sp)
     ffe:	6442                	ld	s0,16(sp)
    1000:	6161                	add	sp,sp,80
    1002:	8082                	ret

0000000000001004 <printf>:

void
printf(const char *fmt, ...)
{
    1004:	711d                	add	sp,sp,-96
    1006:	ec06                	sd	ra,24(sp)
    1008:	e822                	sd	s0,16(sp)
    100a:	1000                	add	s0,sp,32
    100c:	e40c                	sd	a1,8(s0)
    100e:	e810                	sd	a2,16(s0)
    1010:	ec14                	sd	a3,24(s0)
    1012:	f018                	sd	a4,32(s0)
    1014:	f41c                	sd	a5,40(s0)
    1016:	03043823          	sd	a6,48(s0)
    101a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    101e:	00840613          	add	a2,s0,8
    1022:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    1026:	85aa                	mv	a1,a0
    1028:	4505                	li	a0,1
    102a:	d27ff0ef          	jal	d50 <vprintf>
}
    102e:	60e2                	ld	ra,24(sp)
    1030:	6442                	ld	s0,16(sp)
    1032:	6125                	add	sp,sp,96
    1034:	8082                	ret

0000000000001036 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    1036:	1141                	add	sp,sp,-16
    1038:	e422                	sd	s0,8(sp)
    103a:	0800                	add	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
    103c:	ff050693          	add	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1040:	00001797          	auipc	a5,0x1
    1044:	fd07b783          	ld	a5,-48(a5) # 2010 <freep>
    1048:	a02d                	j	1072 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
    104a:	4618                	lw	a4,8(a2)
    104c:	9f2d                	addw	a4,a4,a1
    104e:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    1052:	6398                	ld	a4,0(a5)
    1054:	6310                	ld	a2,0(a4)
    1056:	a83d                	j	1094 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
    1058:	ff852703          	lw	a4,-8(a0)
    105c:	9f31                	addw	a4,a4,a2
    105e:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    1060:	ff053683          	ld	a3,-16(a0)
    1064:	a091                	j	10a8 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    1066:	6398                	ld	a4,0(a5)
    1068:	00e7e463          	bltu	a5,a4,1070 <free+0x3a>
    106c:	00e6ea63          	bltu	a3,a4,1080 <free+0x4a>
{
    1070:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1072:	fed7fae3          	bgeu	a5,a3,1066 <free+0x30>
    1076:	6398                	ld	a4,0(a5)
    1078:	00e6e463          	bltu	a3,a4,1080 <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    107c:	fee7eae3          	bltu	a5,a4,1070 <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
    1080:	ff852583          	lw	a1,-8(a0)
    1084:	6390                	ld	a2,0(a5)
    1086:	02059813          	sll	a6,a1,0x20
    108a:	01c85713          	srl	a4,a6,0x1c
    108e:	9736                	add	a4,a4,a3
    1090:	fae60de3          	beq	a2,a4,104a <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    1094:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
    1098:	4790                	lw	a2,8(a5)
    109a:	02061593          	sll	a1,a2,0x20
    109e:	01c5d713          	srl	a4,a1,0x1c
    10a2:	973e                	add	a4,a4,a5
    10a4:	fae68ae3          	beq	a3,a4,1058 <free+0x22>
    p->s.ptr = bp->s.ptr;
    10a8:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    10aa:	00001717          	auipc	a4,0x1
    10ae:	f6f73323          	sd	a5,-154(a4) # 2010 <freep>
}
    10b2:	6422                	ld	s0,8(sp)
    10b4:	0141                	add	sp,sp,16
    10b6:	8082                	ret

00000000000010b8 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    10b8:	7139                	add	sp,sp,-64
    10ba:	fc06                	sd	ra,56(sp)
    10bc:	f822                	sd	s0,48(sp)
    10be:	f426                	sd	s1,40(sp)
    10c0:	f04a                	sd	s2,32(sp)
    10c2:	ec4e                	sd	s3,24(sp)
    10c4:	e852                	sd	s4,16(sp)
    10c6:	e456                	sd	s5,8(sp)
    10c8:	e05a                	sd	s6,0(sp)
    10ca:	0080                	add	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    10cc:	02051493          	sll	s1,a0,0x20
    10d0:	9081                	srl	s1,s1,0x20
    10d2:	04bd                	add	s1,s1,15
    10d4:	8091                	srl	s1,s1,0x4
    10d6:	0014899b          	addw	s3,s1,1
    10da:	0485                	add	s1,s1,1
  if((prevp = freep) == 0){
    10dc:	00001517          	auipc	a0,0x1
    10e0:	f3453503          	ld	a0,-204(a0) # 2010 <freep>
    10e4:	c515                	beqz	a0,1110 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    10e6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    10e8:	4798                	lw	a4,8(a5)
    10ea:	02977f63          	bgeu	a4,s1,1128 <malloc+0x70>
  if(nu < 4096)
    10ee:	8a4e                	mv	s4,s3
    10f0:	0009871b          	sext.w	a4,s3
    10f4:	6685                	lui	a3,0x1
    10f6:	00d77363          	bgeu	a4,a3,10fc <malloc+0x44>
    10fa:	6a05                	lui	s4,0x1
    10fc:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    1100:	004a1a1b          	sllw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    1104:	00001917          	auipc	s2,0x1
    1108:	f0c90913          	add	s2,s2,-244 # 2010 <freep>
  if(p == (char*)-1)
    110c:	5afd                	li	s5,-1
    110e:	a885                	j	117e <malloc+0xc6>
    base.s.ptr = freep = prevp = &base;
    1110:	00001797          	auipc	a5,0x1
    1114:	31078793          	add	a5,a5,784 # 2420 <base>
    1118:	00001717          	auipc	a4,0x1
    111c:	eef73c23          	sd	a5,-264(a4) # 2010 <freep>
    1120:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    1122:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
    1126:	b7e1                	j	10ee <malloc+0x36>
      if(p->s.size == nunits)
    1128:	02e48c63          	beq	s1,a4,1160 <malloc+0xa8>
        p->s.size -= nunits;
    112c:	4137073b          	subw	a4,a4,s3
    1130:	c798                	sw	a4,8(a5)
        p += p->s.size;
    1132:	02071693          	sll	a3,a4,0x20
    1136:	01c6d713          	srl	a4,a3,0x1c
    113a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    113c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    1140:	00001717          	auipc	a4,0x1
    1144:	eca73823          	sd	a0,-304(a4) # 2010 <freep>
      return (void*)(p + 1);
    1148:	01078513          	add	a0,a5,16
      if((p = morecore(nunits)) == 0)
        return 0;
  }
}
    114c:	70e2                	ld	ra,56(sp)
    114e:	7442                	ld	s0,48(sp)
    1150:	74a2                	ld	s1,40(sp)
    1152:	7902                	ld	s2,32(sp)
    1154:	69e2                	ld	s3,24(sp)
    1156:	6a42                	ld	s4,16(sp)
    1158:	6aa2                	ld	s5,8(sp)
    115a:	6b02                	ld	s6,0(sp)
    115c:	6121                	add	sp,sp,64
    115e:	8082                	ret
        prevp->s.ptr = p->s.ptr;
    1160:	6398                	ld	a4,0(a5)
    1162:	e118                	sd	a4,0(a0)
    1164:	bff1                	j	1140 <malloc+0x88>
  hp->s.size = nu;
    1166:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    116a:	0541                	add	a0,a0,16
    116c:	ecbff0ef          	jal	1036 <free>
  return freep;
    1170:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
    1174:	dd61                	beqz	a0,114c <malloc+0x94>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    1176:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    1178:	4798                	lw	a4,8(a5)
    117a:	fa9777e3          	bgeu	a4,s1,1128 <malloc+0x70>
    if(p == freep)
    117e:	00093703          	ld	a4,0(s2)
    1182:	853e                	mv	a0,a5
    1184:	fef719e3          	bne	a4,a5,1176 <malloc+0xbe>
  p = sbrk(nu * sizeof(Header));
    1188:	8552                	mv	a0,s4
    118a:	ae9ff0ef          	jal	c72 <sbrk>
  if(p == (char*)-1)
    118e:	fd551ce3          	bne	a0,s5,1166 <malloc+0xae>
        return 0;
    1192:	4501                	li	a0,0
    1194:	bf65                	j	114c <malloc+0x94>
