      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. DISPDT.
       AUTHOR. "Pierre".

      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
       INPUT-OUTPUT SECTION.
       FILE-CONTROL. 
           SELECT UNEMPLOYMENT-CLAIMS ASSIGN TO ALLUC
           RECORD KEY IS RID.

      *-----------------------------------------------------------------
       DATA DIVISION. 
      *-----------------------------------------------------------------
       FILE SECTION.
       FD UNEMPLOYMENT-CLAIMS
       01  UC-REC.
           05 RID                     PIC 9(8).
           05 DAT                     PIC 9(8).
       
       WORKING-STORAGE SECTION.

       01  LAST-RECORD                    PIC X VALUE SPACE.
       01  COUNTER                    PIC 9(3) VALUE 0.


      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
           OPEN INPUT UNEMPLOYMENT-CLAIMS.

       READ-NEXT-RECORD.
           PERFORM READ-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              READ UNEMPLOYMENT-CLAIMS
              ADD 1 TO COUNTER
              PERFORM DISPLAY-RECORD 
              PERFORM READ-RECORD
           END-PERFORM.
       READ-NEXT-RECORD-END.

           CLOSE UNEMPLOYMENT-CLAIMS.
           STOP RUN.

       READ-RECORD.
           READ UNEMPLOYMENT-CLAIMS
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-RECORD-END.

       DISPLAY-RECORD.
           DISPLAY "ID = " RID
                   "DATE = " DAT.
       DISPLAY-RECORD-END.
           