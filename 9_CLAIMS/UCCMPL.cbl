      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. UCCMPL.
       AUTHOR. PIERRE.

      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT REPORT-BY-AGE       ASSIGN TO UCAGE.
      *     SELECT REPORT-BY-ETHNICITY ASSIGN TO UCETH.
      *     SELECT REPORT-BY-INDUSTRY  ASSIGN TO UCIND.
      *     SELECT REPORT-BY-RACE      ASSIGN TO UCRAC.
      *     SELECT REPORT-BY-GENDER    ASSIGN TO UCSEX.

           SELECT UNEMPLOYMENT-CLAIMS ASSIGN TO ALLUC
           ORGANIZATION IS INDEXED
           ACCESS MODE IS RANDOM
           RECORD KEY IS RID
           FILE STATUS IS WS-FS-UC.

      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
       FD UNEMPLOYMENT-CLAIMS.
       01  UC-RECORD.
           05 RID                     PIC 9(8).
           05 DAT                     PIC 9(8).
      *
       FD REPORT-BY-AGE RECORDING MODE F.
       01  RECORD-BY-AGE              PIC X(150).

      * FD REPORT-BY-ETHNICITY RECORDING MODE F.
      * 01  RECORD-BY-ETHNICITY        PIC X(150).

      * FD REPORT-BY-INDUSTRY RECORDING MODE F.
      * 01  RECORD-BY-INDUSTRY         PIC X(195).

      * FD REPORT-BY-RACE RECORDING MODE F.
      * 01  RECORD-BY-RACE             PIC X(150).

      * FD REPORT-BY-GENDER RECORDING MODE F.
      * 01  RECORD-BY-GENDER           PIC X(150).

       WORKING-STORAGE SECTION.
       01  WS-FS-UC                   PIC XX.
      *
      *                               Fields to get the raw data by age.
      *                                                      Categories:
      *                                             AGE-RID -> Record ID
      *                                                  AGE-DAT -> Date
      *                             AGE-INA -> Information not available
      *                                             AGE-CAT-A ->     <22
      *                                             AGE-CAT-B -> 22 - 24
      *                                             AGE-CAT-C -> 25 - 34
      *                                             AGE-CAT-D -> 35 - 44
      *                                             AGE-CAT-E -> 45 - 54
      *                                             AGE-CAT-F -> 55 - 59
      *                                             AGE-CAT-G -> 60 - 64
      *                                             AGE-CAT-H ->   >= 65
      *
       01  BY-AGE-TXT.
           05 AGE-RID                 PIC X(10).
           05 AGE-DAT                 PIC X(11).
           05 AGE-INA                 PIC X(8).
           05 AGE-CAT-A               PIC X(8).
           05 AGE-CAT-B               PIC X(8).
           05 AGE-CAT-C               PIC X(8).
           05 AGE-CAT-D               PIC X(8).
           05 AGE-CAT-E               PIC X(8).
           05 AGE-CAT-F               PIC X(8).
           05 AGE-CAT-G               PIC X(8).
           05 AGE-CAT-H               PIC X(8).
      *
      *                               I want to store dates as YYYYMMDD.
      *
       01  BY-AGE-TABLE.
           05 FORMATTED-ENTRY OCCURS 200 TIMES.
               10 AGE-RID-FRMT        PIC 9(8).
               10 AGE-DAT-FRMT        PIC 9(8).
               10 AGE-INA-FRMT        PIC 9(8).
               10 AGE-CAT-A-FRMT      PIC 9(8).
               10 AGE-CAT-B-FRMT      PIC 9(8).
               10 AGE-CAT-C-FRMT      PIC 9(8).
               10 AGE-CAT-D-FRMT      PIC 9(8).
               10 AGE-CAT-E-FRMT      PIC 9(8).
               10 AGE-CAT-F-FRMT      PIC 9(8).
               10 AGE-CAT-G-FRMT      PIC 9(8).
               10 AGE-CAT-H-FRMT      PIC 9(8).
      *
       01  ENTRY-COUNT                PIC 9(3) VALUE 0.
       01  ENTRY-INDEX                PIC 9(3).
       01  LAST-RECORD                PIC X VALUE SPACE.
       01  TEMP-TXT                   PIC X(15).
      *
      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *
      *                                                  Open the files.
      *
       OPEN-FILE.
           OPEN INPUT REPORT-BY-AGE.
           OPEN I-O UNEMPLOYMENT-CLAIMS.
       OPEN-FILE-END.
      *
      *                                       Read the claims by age and
      *                                        store the data in memory.
      *
       READ-NEXT-AGE-RECORD.
           PERFORM RESET-FLAGS-AND-COUNTERS.
           PERFORM READ-AGE-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-AGE-TXT
              PERFORM FORMAT-BY-AGE-TABLE
              PERFORM READ-AGE-RECORD
           END-PERFORM.
       READ-NEXT-AGE-RECORD-END.
      *
      *                                         Display as test for now.
      *
           PERFORM WRITE-RECORD.
      *
      *                                Close the files and stop the run.
      *
       CLOSE-STOP.
           CLOSE UNEMPLOYMENT-CLAIMS
           CLOSE REPORT-BY-AGE.
           STOP RUN.

       READ-AGE-RECORD.
           READ REPORT-BY-AGE
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-AGE-RECORD-END.

       POPULATE-BY-AGE-TXT.
           MOVE SPACES TO BY-AGE-TXT
           UNSTRING RECORD-BY-AGE DELIMITED BY '",'
           INTO
           AGE-RID
           AGE-DAT
           AGE-INA
           AGE-CAT-A
           AGE-CAT-B
           AGE-CAT-C
           AGE-CAT-D
           AGE-CAT-E
           AGE-CAT-F
           AGE-CAT-G
           AGE-CAT-H
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT.
       POPULATE-BY-AGE-TXT-END.

       FORMAT-BY-AGE-TABLE.
      *
      *                                            Format the record ID.
           MOVE AGE-RID TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-RID-FRMT(ENTRY-COUNT)

           MOVE AGE-DAT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-DAT-FRMT(ENTRY-COUNT)
      *
      *                                                        VSAM test
      *
           MOVE AGE-RID-FRMT(ENTRY-COUNT) TO RID
           MOVE AGE-DAT-FRMT(ENTRY-COUNT) TO DAT
           WRITE UC-RECORD
           END-WRITE

           MOVE AGE-INA TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-INA-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-A TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-A-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-B TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-B-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-C TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-C-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-D TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-D-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-E TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-E-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-F TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-F-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-G TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-G-FRMT(ENTRY-COUNT)

           MOVE AGE-CAT-H TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-H-FRMT(ENTRY-COUNT).
       FORMAT-BY-AGE-TABLE-END.

       WRITE-RECORD.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX EQUAL ENTRY-COUNT
           DISPLAY "************"
           DISPLAY
           "RECORD ID: "
           AGE-RID-FRMT(ENTRY-INDEX)
           " DATE: "
           AGE-DAT-FRMT(ENTRY-INDEX)
           DISPLAY
           "INA: "
           AGE-INA-FRMT(ENTRY-INDEX)
           " <22: "
           AGE-CAT-A-FRMT(ENTRY-INDEX)
           " 22 - 24: "
           AGE-CAT-B-FRMT(ENTRY-INDEX)
           " 25 - 34: "
           AGE-CAT-C-FRMT(ENTRY-INDEX)
           " 35 - 44: "
           AGE-CAT-D-FRMT(ENTRY-INDEX)
           " 45 - 54: "
           AGE-CAT-E-FRMT(ENTRY-INDEX)
           " 55 - 59: "
           AGE-CAT-F-FRMT(ENTRY-INDEX)
           " 60 - 64: "
           AGE-CAT-G-FRMT(ENTRY-INDEX)
           " >= 65: "
           AGE-CAT-H-FRMT(ENTRY-INDEX)
           END-PERFORM
           DISPLAY "-------------------------------".
       WRITE-RECORD-END.

       RESET-FLAGS-AND-COUNTERS.
           MOVE 0 TO ENTRY-COUNT
           MOVE SPACE TO LAST-RECORD.
       RESET-FLAGS-AND-COUNTERS-END.
