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

      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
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
      *
      *                               Fields to get the raw data by age.
      *                                                      Categories:
      *                                                 RID -> Record ID
      *                                                      DAT -> Date
      *                                 INA -> Information not available
      *                                                 CAT-A ->     <22
      *                                                 CAT-B -> 22 - 24
      *                                                 CAT-C -> 25 - 34
      *                                                 CAT-D -> 35 - 44
      *                                                 CAT-E -> 45 - 54
      *                                                 CAT-F -> 55 - 59
      *                                                 CAT-G -> 60 - 64
      *                                                 CAT-H ->   >= 65
      *
       01  BY-AGE-TXT.
           05 RID                     PIC X(10).
           05 DAT                     PIC X(11).
           05 INA                     PIC X(8).
           05 CAT-A                   PIC X(8).
           05 CAT-B                   PIC X(8).
           05 CAT-C                   PIC X(8).
           05 CAT-D                   PIC X(8).
           05 CAT-E                   PIC X(8).
           05 CAT-F                   PIC X(8).
           05 CAT-G                   PIC X(8).
           05 CAT-H                   PIC X(8).
      *
      *                               I want to store dates as YYYYMMDD.
      *
       01  BY-AGE-TABLE.
           05 FORMATTED-ENTRY OCCURS 200 TIMES.
               10 RID-FRMT            PIC 9(8).
               10 DAT-FRMT            PIC 9(8).
               10 INA-FRMT            PIC 9(8).
               10 CAT-A-FRMT          PIC 9(8).
               10 CAT-B-FRMT          PIC 9(8).
               10 CAT-C-FRMT          PIC 9(8).
               10 CAT-D-FRMT          PIC 9(8).
               10 CAT-E-FRMT          PIC 9(8).
               10 CAT-F-FRMT          PIC 9(8).
               10 CAT-G-FRMT          PIC 9(8).
               10 CAT-H-FRMT          PIC 9(8).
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
           RID
           DAT
           INA
           CAT-A
           CAT-B
           CAT-C
           CAT-D
           CAT-E
           CAT-F
           CAT-G
           CAT-H
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT.
       POPULATE-BY-AGE-TXT-END.

       FORMAT-BY-AGE-TABLE.
      *
      *                                            Format the record ID.
           MOVE RID TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RID-FRMT(ENTRY-COUNT)
      *
      *                                                 Format the date.
      *
           MOVE DAT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT DAT-FRMT(ENTRY-COUNT)
      *
      *                                           Format the categories.
      *
           MOVE INA TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT INA-FRMT(ENTRY-COUNT)

           MOVE CAT-A TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-A-FRMT(ENTRY-COUNT)

           MOVE CAT-B TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-B-FRMT(ENTRY-COUNT)

           MOVE CAT-C TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-C-FRMT(ENTRY-COUNT)

           MOVE CAT-D TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-D-FRMT(ENTRY-COUNT)

           MOVE CAT-E TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-E-FRMT(ENTRY-COUNT)

           MOVE CAT-F TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-F-FRMT(ENTRY-COUNT)

           MOVE CAT-G TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-G-FRMT(ENTRY-COUNT)

           MOVE CAT-H TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT CAT-H-FRMT(ENTRY-COUNT).
       FORMAT-BY-AGE-TABLE-END.

       WRITE-RECORD.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX EQUAL ENTRY-COUNT
           DISPLAY "************"
           DISPLAY
           "RECORD ID: "
           RID-FRMT(ENTRY-INDEX)
           " DATE: "
           DAT-FRMT(ENTRY-INDEX)
           DISPLAY
           "INA: "
           INA-FRMT(ENTRY-INDEX)
           " <22: "
           CAT-A-FRMT(ENTRY-INDEX)
           " 22 - 24: "
           CAT-B-FRMT(ENTRY-INDEX)
           " 25 - 34: "
           CAT-C-FRMT(ENTRY-INDEX)
           " 35 - 44: "
           CAT-D-FRMT(ENTRY-INDEX)
           " 45 - 54: "
           CAT-E-FRMT(ENTRY-INDEX)
           " 55 - 59: "
           CAT-F-FRMT(ENTRY-INDEX)
           " 60 - 64: "
           CAT-G-FRMT(ENTRY-INDEX)
           " >= 65: "
           CAT-H-FRMT(ENTRY-INDEX)
           END-PERFORM
           DISPLAY "-------------------------------".
       WRITE-RECORD-END.

       RESET-FLAGS-AND-COUNTERS.
           MOVE 0 TO ENTRY-COUNT
           MOVE SPACE TO LAST-RECORD.
       RESET-FLAGS-AND-COUNTERS-END.
