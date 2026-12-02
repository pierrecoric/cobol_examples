//UCCMPLJ JOB 1,NOTIFY=&SYSUID
//***************************************************/
//*
//*             Compile and link the subprogram TONUM.
//*
//TONUM     EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(TONUM),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(TONUM),DISP=SHR
//*
//*      Compile the main program and link TONUM into it.
//*
//COBRUN    EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(UCCMPL),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(UCCMPL),DISP=SHR
//LKED.USERLIB DD DSN=&SYSUID..LOAD,DISP=SHR
//LKED.SYSIN   DD *
  INCLUDE USERLIB(TONUM)
/*
//***************************************************/
// IF TONUM.LKED.RC = 0 AND COBRUN.LKED.RC = 0 THEN
//***************************************************/
//RUN       EXEC PGM=UCCMPL
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//ALLUC     DD DSN=&SYSUID..ALLUC,DISP=SHR
//UCAGE     DD DSN=&SYSUID..UCAGE.CSV,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//***************************************************/
// ELSE
// ENDIF
