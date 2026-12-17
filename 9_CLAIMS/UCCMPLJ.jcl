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
//*
//***************************************************/
//DELDS EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *,SYMBOLS=JCLONLY
  DELETE &SYSUID..ALLUC CLUSTER PURGE
  SET MAXCC = 0
/*
//DFDS EXEC PGM=IDCAMS
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *,SYMBOLS=JCLONLY
  DEFINE    CLUSTER  (NAME(&SYSUID..ALLUC)              -
                    INDEXED                              -
                    KEYS(8 0)                            -
                    RECSZ(352 352)                         -
                    TRACKS(1 1)                          -
                    CISZ(4096)                           -
                    FREESPACE(3 3))
/*
//***************************************************/
//*
//***************************************************/
// IF TONUM.LKED.RC = 0 AND COBRUN.LKED.RC = 0 THEN
//***************************************************/
//RUN       EXEC PGM=UCCMPL
//STEPLIB   DD DSN=&SYSUID..LOAD,DISP=SHR
//ALLUC     DD DSN=&SYSUID..ALLUC,DISP=SHR
//UCAGE     DD DSN=&SYSUID..UCAGE.CSV,DISP=SHR
//UCETH     DD DSN=&SYSUID..UCETH.CSV,DISP=SHR
//UCIND     DD DSN=&SYSUID..UCIND.CSV,DISP=SHR
//UCRAC     DD DSN=&SYSUID..UCRAC.CSV,DISP=SHR
//UCGEN     DD DSN=&SYSUID..UCSEX.CSV,DISP=SHR
//PRTLINE   DD SYSOUT=*,OUTLIM=15000
//SYSOUT    DD SYSOUT=*,OUTLIM=15000
//CEEDUMP   DD DUMMY
//SYSUDUMP  DD DUMMY
//***************************************************/
// ELSE
// ENDIF
