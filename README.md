<a name="readme-top"></a>

# Homework - A test program for the Xv6 scheduler

THIS IS AN Xv6 ASSIGNMENT
Testing the Xv6 scheduler
Purpose:

To create a program that demonstrates the Round Robin scheduler used in the Xv6 operating system.  This program will form the basis of the test program that will be developed to test a modified, Priority Queue scheduler.
The current scheduler:

The current scheduler in Xv6 holds all process information in an array called a process table.  Each array element is a copy of the "proc" structure from the proc.h file.  Process entries in the table will have various states defined in the proc.h file.  These states are:

UNUSED, EMBRYO, SLEEPING, RUNNABLE, RUNNING, ZOMBIE

The initial process state value in the table is zero (UNUSED).  When a new process is started, it's state is changed to one (EMBRYO) before initializing the other process information (get kernel memory, copy register values, allocate stack space, etc.).  Once initialized the state is set to 3 (RUNNABLE). If you look at the current scheduler, it starts at the beginning of the process table, looking for processes that are RUNNABLE.  It then starts that first process on whichever CPU is looking for a process to run, changing its state to RUNNING.  From that point, the process can transition in a couple of different ways.  First, if the time slice has expired, the process saves it's register values and changes its state to RUNNABLE.  A second possibility is that the process terminates (calls exit()), in which case the process releases all resources and changes the state of all its children to ZOMBIE. A process also can go to sleep (we will be doing that in this assignment).  The sleep command changes a process state to SLEEPING and changes it back to RUNNABLE once the sleep timer expires.  This description is not 100% complete, but it covers some of the most common state changes for processes. 

By repeatedly looping though the process table, each process executes once per loop.  While this is not a queue, it does provide a Round Robin behavior when executing processes. 

Testing is a part of program development.  As a result, we will test this by running a driver program that starts two child processes which will run and interleave their output.  We will force this behavior by executing a "sleep" system call, which causes the executing process to give up the CPU it is running on.
What we are doing:

In this homework you will implement a test program to demonstrate the round robin nature of the current scheduler. The two programs you create will form the foundation of two separate programs that will test the priority queue scheduler you will write in the next programming assignment.

You should use the programs below as written, you may need to add the user library function itoa if you used the github repository to obtain your xv6-riscv files.  This function is included in the Xv6.zip file in Virtual Machine, C, and XV6 Resources and help.  If you used the Git repository for your Xv6, it will not contain this code.  Instructions for adding it are at Adding an itoa (Integer to ASCII) function to the user library.

    Create a test program that uses fork and exec to test the current scheduler
    You create TWO programs, a driver and child program, by copying the code below
    You will test these programs with the current scheduler (no priority)

Child program:

For the child program, create a blank C program named forkchi.c and copy the code below.  It takes one or two integer command line arguments.  The first argument will  be a number to count up to. Each number will be printed on a line with a label that allows multiple copies of the program to be distinguished from each other.  The second, optional command line argument will be a child number used to uniquely identify the process printing any given output.  (In your next programming assignment, this can be used to assign a process priority.)  The provided code shows how to make an argument optional and uses the child number, if it is provided, or the process id.

Your child program is:

//child process for testing the round robin scheduler
#include "kernel/types.h"
#include "user/user.h"

int main(int argc, char* argv[]) {
	// NOTE:  argc is the number of separate strings on the command line
	// argv is an array of the strings from the command line
	int count = 0;    //The variable we use to count
	int i;            //Loop control varible
	int childid = 0;  // Used to store the child number OR the process id
	
	if(argc < 2){  // There is no number to count to, print an error 
		printf("Usage: forkchi num_to_count_to [child_number]\n");
		return -1;    // return non-zero for error
	}else if(argc > 2){ // the optional child number is provided
		childid = atoi(argv[2]); // convert the string to int	
	} else {
		childid = getpid();  // getptid() if no child number provided
	}
	count = atoi(argv[1]);   // get the number to count to as an integer
	
	for (i = 1; i <= count; i++){
		printf("Child: %d\tCount: %d\n", childid, i);
		sleep(2);  // used to pause this process for printing
	}
	return 0;  // return value on success
}

Driver program, rrtest.c:

For the driver program we will use a for loop to fork  a new process and send the command line parameters to the forkchi executable.  Your code is:

 

// rrtest
//Calls child forkchi with number and (optional) child number
// It requires the number to count to and an optional number of children 
// as arguments
#include "kernel/types.h"
#include "user/user.h"

int main(int argc, char* argv[]){
	int i;             // Loop control variable
	int numchild = 2;  // Number of children to create
	char *args[5];
	int pid;           // Process id returned from fork
	char childnum[10]; // String used as an arg for exec
	
	if (argc < 2){
		printf("Usage: rrtest number_to_count_to [number_of_children]\n");
		return 0; // return zero if printing usage
	} else {
		args[1] = argv[1];  // just pass the number to count to as arg
		if (argc >= 3) { // if there are going to be more than two children
			numchild = atoi(argv[2]);
			}
	}
	args[0] = "forkchi";  // first arg is the name of the program
	args[2] = childnum;   // this is an optional child number argument
                          // if you don't want to use it, make this the same 
                          // as args[3], it contains a pointer to a string
	args[3] = (char *) 0; // says this is the end of the command line
	//Now we create the child procs and exec them
	for (i=0; i<numchild; i++){
		pid = fork();
		if (pid == 0){    // a pid of zero indicates you are in the child
			strcpy(childnum, itoa(i)); // get the child num
			exec("forkchi", args);
		}
	}
	// After we fork all the children, wait for them so they don't become
	//  ZOMBIES!!!
	for (i=0; i<numchild; i++) {
		wait(0);
	}
	return 0;
}

Sample output:

$ rrtest
Usage: rrtest number_to_count_to [number_of_children]
$ rrtest 10 3
Child: 0	Count: 1
Child: 1	Count: 1
Child: 2	Count: 1
Child: 0	Count: 2
Child: 1	Count: 2
Child: 2	Count: 2
Child: 0	Count: 3
Child: 1	Count: 3
Child: 2	Count: 3
Child: 0	Count: 4
CChild: 2hild	: 1	CCouount: 4
nt: 4
Child: 0	Count: 5
Child: 1	Count: 5
Child: 2	Count: 5
Child: 0	Count: 6
ChilCdh:i ld: 1	Coun2	t: 6
Count: 6
Child: 0	Count: 7
Child: 1	ChiCount: 7ld
: 2	Count: 7
Child: 0	Count: 8
Child: 1	Count: 8
Child: 2	Count: 8
Child: 0	Count: 9
Child: 1	Count: 9
Child: 2	Count: 9
Child: 0	Count: 10
Child: 1	Count: 10
Child: 2	Count: 10
$ 

Your results will vary.

Since the current scheduler is a round robin scheduler each process (theoretically) is given the same amount of time on a CPU, but you may also have more than one CPU.

To really see interleaving output you will need to change the number of virtual CPUs used by Qemu.  To change the value, edit the Makefile in Xv6.  Search for the string CPUS and when you see the line
     CPUS := 3
change the number '3' to the number '1'.  This should be close to line 222 in the Makefile

 
Turn-in:

Capture the output of your terminal window when you run this program.  Place the output into a text file and upload that text file.

--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
