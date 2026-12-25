# cobol_examples
Short COBOL programs to illustrate the [Open Mainframe Project Cobol Programming Course](https://openmainframeproject.org/projects/cobol-programming-course/)


## 1. HELLO
[HELLO](https://github.com/pierrecoric/cobol_examples/tree/main/1_HELLO)
Based on chapter 2 of the OMPCPC.
Illustrates the notions of Areas A and B, the four divisions.
COBOL reserved words introduced: DISPLAY and GOBACK.

## 2. DATA1
[DATA1](https://github.com/pierrecoric/cobol_examples/tree/main/2_DATA1)
Based on chapter 3.
Covers the WORKING-STORAGE SECTION, the picture clause, the MOVE and COMPUTE statements.

## 3. TABLE1
[TABLE1](https://github.com/pierrecoric/cobol_examples/tree/main/3_TABLE1)
Based on chapter 4.
Goes over the declaration of a simple table. COBOL reserved words introduced: FILLER, REDEFINES, OCCURS, TIMES, PERFORM (more on perform later).

## 4. FILE1
[FILES1](https://github.com/pierrecoric/cobol_examples/tree/main/4_FILE1)
Shows how to open an external file and load its data in an internal file.
JCL example of how to link the external file with the program.

## 5. PERF1
[PERF1](https://github.com/pierrecoric/cobol_examples/tree/main/5_PERF1)
Several examples of the use of PERFORM, examples of control flow and paragraphs.

## 6. SUB1
[SUB1](https://github.com/pierrecoric/cobol_examples/tree/main/6_SUB1)
Example to call a subprogram with and without passing data. Example of JCL to link these programs together.

## 7. COND1
[COND1](https://github.com/pierrecoric/cobol_examples/tree/main/7_COND1)
Examples of different conditional expressions. Relative to chapter 8 of the course.

## 8. COVID
[COVID](https://github.com/pierrecoric/cobol_examples/tree/main/8_COVID)
My answer to the covid report challenge. 
There is also a script to run the job and export the output to a text file. (npm run covid)

## 9. CLAIMS
[CLAIMS](https://github.com/pierrecoric/cobol_examples/tree/main/9_CLAIMS)
My proposal for the unemployment claims challenge.
Different scripts to run the fetch the data, compile the main program, run it with different ID's, create a python environment, run a python script to call the program and output visualisation of the data.

## 10. KSDS
[KSDS](https://github.com/pierrecoric/cobol_examples/tree/main/10_KSDS)
A test to understand how to create, populate and querry VSAM memory.