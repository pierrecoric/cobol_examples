//KSCMPLJ JOB 1,NOTIFY=&SYSUID
//***************************************************/
//COBRUN    EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(KSCMPL),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(KSCMPL),DISP=SHR
//LKED.USERLIB DD DSN=&SYSUID..LOAD,DISP=SHR
//LKED.SYSIN   DD *
/*
//***************************************************/
// IF COBRUN.LKED.RC = 0 THEN
//***************************************************/
//RUN       EXEC PGM=KSCMPL
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//TESTA     DD DSN=&SYSUID..TESTA.CSV,DISP=SHR
//TESTB     DD DSN=&SYSUID..TESTB.CSV,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//***************************************************/
// ELSE
// ENDIF
