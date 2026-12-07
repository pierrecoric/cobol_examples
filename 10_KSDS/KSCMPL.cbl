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

           SELECT VSAM-REPORT    ASSIGN TO KSTEST
           ORGANIZATION IS INDEXED
           ACCESS MODE IS DYNAMIC
           RECORD KEY IS RECORD-ID
           FILE STATUS IS WS-REPORT-FS.

      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
      *
       FD VSAM-REPORT.
       01  VSAM-RECORD.
           05 RECORD-ID               PIC X(4).
           05 RECORD-VAL-A            PIC X(4).
           05 RECORD-VAL-B            PIC X(4).
           05 FILLER                  PIC X(68) VALUE SPACES.
      *
       FD REPORT-A RECORDING MODE F.
       01  RECORD-A                   PIC X(80).
      *
       FD REPORT-B RECORDING MODE F.
       01  RECORD-B                   PIC X(80).
      *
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
       01  WS-REPORT-FS               PIC XX.
      *
      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *
      *                                                  Open the files.
      *
       OPEN-FILE.
           OPEN INPUT REPORT-A
           OPEN INPUT REPORT-B
      *
      *                             Open the newly created DS as output.
      *
           OPEN OUTPUT VSAM-REPORT
      *
      *                                            Check that it worked.
      *
           IF WS-REPORT-FS NOT EQUAL "00"
              DISPLAY "Open failed with file status " WS-REPORT-FS
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF.
      *
      *              Write something in it in output mode then close it.
      *
           MOVE "1111" TO RECORD-ID.
           MOVE SPACES TO RECORD-VAL-A.
           MOVE SPACES TO RECORD-VAL-B.
           WRITE VSAM-RECORD.
           CLOSE VSAM-REPORT.
      *
      *                          Re-open it as I-O so we can merge data.
      *
           OPEN I-O VSAM-REPORT
      *
      *                                            Check that it worked.
      *
           IF WS-REPORT-FS NOT EQUAL "00"
              DISPLAY "Open failed with file status " WS-REPORT-FS
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF.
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
      *                                                         Outcome.
      *
           DISPLAY "----- Write the content of A -----".
           PERFORM WRITE-A.
           DISPLAY "----- Merge the content of B -----".
           PERFORM MERGE-B.
           DISPLAY "----- Display the working storage -----".
           PERFORM DISPLAY-WS-RECORDS.
           DISPLAY "-----------------------".
           DISPLAY "----- The content -----".
           PERFORM SHOW-MERGED.
           DISPLAY "------------------------------".
           DISPLAY "----- Content at key 003 -----".
           PERFORM SHOW-SPECIFIC.
           DISPLAY "--------".
           DISPLAY "Goodbye!".
      *
      *                                Close the files and stop the run.
      *
       CLOSE-STOP.
           CLOSE REPORT-A
           CLOSE REPORT-B
           CLOSE VSAM-REPORT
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
       DISPLAY-WS-RECORDS.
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
      *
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
       DISPLAY-WS-RECORDS-END.
      *
      *                                Paragraph to write the data in A.
      *
       WRITE-A.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
              UNTIL ENTRY-INDEX > ENTRY-COUNT-A
              MOVE A-ID-FRMT(ENTRY-INDEX) TO RECORD-ID
              MOVE A-VAL-FRMT(ENTRY-INDEX) TO RECORD-VAL-A
              MOVE SPACES TO RECORD-VAL-B
              WRITE VSAM-RECORD
              EVALUATE WS-REPORT-FS
                 WHEN "00"
                    DISPLAY RECORD-ID " written successfully."
                 WHEN "22"
                    DISPLAY "Record with ID "
                             RECORD-ID " already exists."
                 WHEN OTHER
                    DISPLAY "Write has failed for " RECORD-ID
                            " File status is: " WS-REPORT-FS
                    MOVE 12 TO RETURN-CODE
              END-EVALUATE
           END-PERFORM.
       WRITE-A-END.
      *
      *             Paragraph to merge the data in B with the data in A.
      *
       MERGE-B.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-B
              MOVE B-ID-FRMT(ENTRY-INDEX) TO RECORD-ID
              READ VSAM-REPORT
              EVALUATE WS-REPORT-FS
                 WHEN "00"
                    MOVE B-VAL-FRMT(ENTRY-INDEX) TO RECORD-VAL-B
                    REWRITE VSAM-RECORD
                    DISPLAY RECORD-ID " rewritten successfully."
      *
      *                                            23: record not found.
      *
                 WHEN "23"
                    MOVE SPACES TO VSAM-RECORD
                    MOVE B-ID-FRMT(ENTRY-INDEX)  TO RECORD-ID
                    MOVE B-VAL-FRMT(ENTRY-INDEX) TO RECORD-VAL-B
                    WRITE VSAM-RECORD
                    DISPLAY RECORD-ID " written successfully."
                 WHEN OTHER
                    DISPLAY "Read failed for " RECORD-ID
                            " File status is: " WS-REPORT-FS
                    MOVE 12 TO RETURN-CODE
              END-EVALUATE
              IF WS-REPORT-FS NOT = "00"
              AND WS-REPORT-FS NOT = "23"
                 DISPLAY "Update failed for " RECORD-ID
                         " File status is: " WS-REPORT-FS
              END-IF
           END-PERFORM.
       MERGE-B-END.
      *
      *           Paragraph that displays the whole content of the KSDS.
      *
       SHOW-MERGED.
           MOVE LOW-VALUES TO RECORD-ID
           START VSAM-REPORT KEY IS NOT LESS THAN RECORD-ID
              INVALID KEY
                 DISPLAY "No records in the file."
                 MOVE 'Y' TO LAST-RECORD
              NOT INVALID KEY
                 MOVE SPACE TO LAST-RECORD
           END-START
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              READ VSAM-REPORT NEXT RECORD
                 AT END
                    MOVE 'Y' TO LAST-RECORD
                 NOT AT END
                    DISPLAY "ID: " RECORD-ID
                            " Value A: " RECORD-VAL-A
                            " Value B: " RECORD-VAL-B
              END-READ
           END-PERFORM.
       SHOW-MERGED-END.
      *
      *.      Paragraph that displays the values for a given key (0003).
      *
       SHOW-SPECIFIC.
           MOVE "0003" TO RECORD-ID
           READ VSAM-REPORT
           DISPLAY "ID: " RECORD-ID
                   " Value A: " RECORD-VAL-A
                   " Value B: " RECORD-VAL-B.
       SHOW-SPECIFIC-END.
