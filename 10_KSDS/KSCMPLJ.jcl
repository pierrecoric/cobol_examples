//KSCMPLJ JOB 1,NOTIFY=&SYSUID
//***************************************************/
//COBRUN    EXEC IGYWCL
//COBOL.SYSIN  DD DSN=&SYSUID..CBL(KSCMPL),DISP=SHR
//LKED.SYSLMOD DD DSN=&SYSUID..LOAD(KSCMPL),DISP=SHR
//LKED.USERLIB DD DSN=&SYSUID..LOAD,DISP=SHR
//LKED.SYSIN   DD *
/*
//***************************************************/
//DELDS EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *,SYMBOLS=JCLONLY
  DELETE &SYSUID..KSTEST CLUSTER PURGE
  SET MAXCC = 0
/*
//DFDS EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *,SYMBOLS=JCLONLY
  DEFINE    CLUSTER  (NAME(&SYSUID..KSTEST)              -
                    INDEXED                              -
                    KEYS(4 0)                            -
                    RECSZ(80 80)                         -
                    TRACKS(1 1)                          -
                    CISZ(4096)                           -
                    FREESPACE(3 3))
/*
//***************************************************/
// IF COBRUN.LKED.RC = 0 THEN
//***************************************************/
//RUN       EXEC PGM=KSCMPL
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//TESTA     DD DSN=&SYSUID..TESTA.CSV,DISP=SHR
//TESTB     DD DSN=&SYSUID..TESTB.CSV,DISP=SHR
//KSTEST    DD DSN=&SYSUID..KSTEST,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//***************************************************/
// ENDIF
