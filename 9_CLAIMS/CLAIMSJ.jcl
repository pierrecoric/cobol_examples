//CLAIMS JOB 1,NOTIFY=&SYSUID
//***************************************************/
//*      Compile the main program.
//*
//COBRUN    EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(CLAIMS),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(CLAIMS),DISP=SHR
//***************************************************/
//*
//***************************************************/
// IF COBRUN.LKED.RC = 0 THEN
//***************************************************/
//RUN       EXEC PGM=CLAIMS
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//ALLUC     DD DSN=&SYSUID..ALLUC,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//REPOUT   DD SYSOUT=*
//SYSIN     DD *
05012022
/*
//***************************************************/
// ELSE
// ENDIF
