//UCCMPLJ JOB 1,NOTIFY=&SYSUID
//***************************************************/
//* 
//*             Compile and link the subprogram TONUM.
//* 
//TONUM     EXEC IGYWCL,SRC=TONUM
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(TONUM),DISP=SHR
//*
//*                  Compile and link the main program.
//* 
//COBRUN  EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(UCCMPL),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(UCCMPL),DISP=SHR
//***************************************************/
// IF RC = 0 THEN
//***************************************************/
//RUN     EXEC PGM=UCCMPL
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//UCAGE   DD DSN=&SYSUID..UCAGE.CSV,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//***************************************************/
// ELSE
// ENDIF
