      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. KSCMPL.
       AUTHOR. PIERRE.

      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT REPORT-A       ASSIGN TO TESTA.
           SELECT REPORT-B       ASSIGN TO TESTB.

      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
      *
       FD REPORT-A RECORDING MODE F.
       01  RECORD-A                   PIC X(80).

       FD REPORT-B RECORDING MODE F.
       01  RECORD-B                   PIC X(80).



       WORKING-STORAGE SECTION.
      *
       01  A-TXT.
           05 A-ID                    PIC X(4).
           05 A-VAL                   PIC X(4).

       01  B-TXT.
           05 B-ID                    PIC X(4).
           05 B-VAL                   PIC X(4).
      *
       01  TABLE-A.
           05 FORMATTED-ENTRY OCCURS 20 TIMES.
               10 A-ID-FRMT           PIC 9(4).
               10 A-VAL-FRMT          PIC 9(4).
      *
       01  TABLE-B.
           05 FORMATTED-ENTRY OCCURS 20 TIMES.
               10 B-ID-FRMT           PIC 9(4).
               10 B-VAL-FRMT          PIC 9(4).
      *
       01  ENTRY-COUNT-A              PIC 9(3) VALUE 0.
       01  ENTRY-COUNT-B              PIC 9(3) VALUE 0.
       01  ENTRY-INDEX                PIC 9(3).
       01  LAST-RECORD                PIC X VALUE SPACE.
       01  TEMP-TXT                   PIC X(4).
      *
      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *
      *                                                  Open the files.
      *
       OPEN-FILE.
           OPEN INPUT REPORT-A.
           OPEN INPUT REPORT-B.
       OPEN-FILE-END.
      *
      *                                       Read A and store the data.
      *
       READ-NEXT-A.
           MOVE 0 TO ENTRY-COUNT-A
           MOVE SPACE TO LAST-RECORD.
           PERFORM READ-A.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-A-TXT
              PERFORM FORMAT-A-TABLE
              PERFORM READ-A
           END-PERFORM.
       READ-NEXT-A-END.
      *
      *                                       Read B and store the data.
      *
       READ-NEXT-B.
           MOVE 0 TO ENTRY-COUNT-B
           MOVE SPACE TO LAST-RECORD.
           PERFORM READ-B.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-B-TXT
              PERFORM FORMAT-B-TABLE
              PERFORM READ-B
           END-PERFORM.
       READ-NEXT-B-END.
      *
      *                                         Display as test for now.
      *
           PERFORM WRITE-RECORD.
      *
      *                                Close the files and stop the run.
      *
       CLOSE-STOP.
           CLOSE REPORT-A
           CLOSE REPORT-B
           STOP RUN.
      *
      *                                                 Read the A file.
      *
       READ-A.
           READ REPORT-A
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-A-END.
      *
      *                                                 Read the B file.
      *
       READ-B.
           READ REPORT-B
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-B-END.
      *
      *                         Unstring A and store the fields as text.
      *
       POPULATE-A-TXT.
           MOVE SPACES TO A-TXT
           UNSTRING RECORD-A DELIMITED BY ','
           INTO
           A-ID
           A-VAL
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-A.
       POPULATE-A-TXT-END.
      *
      *                         Unstring B and store the fields as text.
      *
       POPULATE-B-TXT.
           MOVE SPACES TO B-TXT
           UNSTRING RECORD-B DELIMITED BY ','
           INTO
           B-ID
           B-VAL
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-B.
       POPULATE-B-TXT-END.
      *
      *                            Format and store the A current entry.
      *
       FORMAT-A-TABLE.
           MOVE A-ID TO TEMP-TXT
           COMPUTE A-ID-FRMT(ENTRY-COUNT-A)
           = FUNCTION NUMVAL(TEMP-TXT)
           MOVE A-VAL TO TEMP-TXT
           COMPUTE A-VAL-FRMT(ENTRY-COUNT-A)
           = FUNCTION NUMVAL(TEMP-TXT).
       FORMAT-A-TABLE-END.
      *
      *                            Format and store the A current entry.
      *
       FORMAT-B-TABLE.
           MOVE B-ID TO TEMP-TXT
           COMPUTE B-ID-FRMT(ENTRY-COUNT-B)
           = FUNCTION NUMVAL(TEMP-TXT)
           MOVE B-VAL TO TEMP-TXT
           COMPUTE B-VAL-FRMT(ENTRY-COUNT-B)
           = FUNCTION NUMVAL(TEMP-TXT).
       FORMAT-B-TABLE-END.
      *
      *                                    Display the formated content.
      *
       WRITE-RECORD.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-A
           DISPLAY "************"
           DISPLAY
           "ID: "
           A-ID-FRMT(ENTRY-INDEX)
           " VALUE: "
           A-VAL-FRMT(ENTRY-INDEX)
           END-PERFORM
           DISPLAY "-------------------------------".

           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-B
           DISPLAY "************"
           DISPLAY
           "ID: "
           B-ID-FRMT(ENTRY-INDEX)
           " VALUE: "
           B-VAL-FRMT(ENTRY-INDEX)
           END-PERFORM
           DISPLAY "-------------------------------".
       WRITE-RECORD-END.
