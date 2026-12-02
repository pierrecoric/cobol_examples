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
       01  CLEAN-TXT                  PIC X(15).
       01  INDEX-CLEAN-TXT            PIC 9(3).
       01  OUT-POS                    PIC 9(3).
       01  STR-LEN                    PIC 9(3).
       01  TEEEST                     PIC 9(8).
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
      *
      *     COMPUTE STR-LEN = FUNCTION
      *    LENGTH(FUNCTION TRIM(RID TRAILING))
      *    MOVE RID(2:STR-LEN - 1)
      *    TO TEMP-TXT
      *    COMPUTE RID-FRMT(ENTRY-COUNT)
      *    = FUNCTION NUMVAL(TEMP-TXT)
           
           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
           CALL "TONUM" USING RID TEEEST
           DISPLAY TEEEST


      *
      *                                                 Format the date.
      *
           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(DAT TRAILING))
           MOVE DAT(2:STR-LEN - 1)
           TO TEMP-TXT


      *
      *                                      Clean the text of the date.
      *
           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL "/"
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE DAT-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)
      *
      *                                           Format the categories.
      *
           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(INA TRAILING))
           MOVE INA(2:STR-LEN - 1)
           TO TEMP-TXT



           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE INA-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-A TRAILING))
           MOVE CAT-A(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-A-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-B TRAILING))
           MOVE CAT-B(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-B-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-C TRAILING))
           MOVE CAT-C(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-C-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-D TRAILING))
           MOVE CAT-D(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-D-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-E TRAILING))
           MOVE CAT-E(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-E-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-F TRAILING))
           MOVE CAT-F(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-F-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-G TRAILING))
           MOVE CAT-G(2:STR-LEN - 1)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-G-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT)

           COMPUTE STR-LEN = FUNCTION
           LENGTH(FUNCTION TRIM(CAT-H TRAILING))
           MOVE CAT-H(2:STR-LEN - 2)
           TO TEMP-TXT

           MOVE SPACES TO CLEAN-TXT
           MOVE 0 TO OUT-POS
               PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
               UNTIL INDEX-CLEAN-TXT > LENGTH OF TEMP-TXT
                   IF TEMP-TXT(INDEX-CLEAN-TXT:1) NOT EQUAL ","
                       ADD 1 TO OUT-POS
                       MOVE TEMP-TXT(INDEX-CLEAN-TXT:1)
                       TO CLEAN-TXT(OUT-POS:1)
                   END-IF
               END-PERFORM

           COMPUTE CAT-H-FRMT(ENTRY-COUNT)
           = FUNCTION NUMVAL(CLEAN-TXT).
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
           " 22 - 24: "
           CAT-C-FRMT(ENTRY-INDEX)
           " 25 - 34: "
           CAT-D-FRMT(ENTRY-INDEX)
           " 35 - 44: "
           CAT-E-FRMT(ENTRY-INDEX)
           " 45 - 54: "
           CAT-F-FRMT(ENTRY-INDEX)
           " 55 - 64: "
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

