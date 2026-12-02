      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. TONUM.
       AUTHOR. "Pierre".
      *
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
      *
      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       WORKING-STORAGE SECTION.
       01  CLEAN-TXT                  PIC X(15).
       01  INDEX-CLEAN-TXT            PIC 9(2).
       01  OUT-POS                    PIC 9(2).
      *
       LINKAGE SECTION.
       01  LK-TXT                     PIC X(15).
       01  LK-RESULT                  PIC 9(8).
      *
      *-----------------------------------------------------------------
       PROCEDURE DIVISION USING LK-TXT LK-RESULT.
      *-----------------------------------------------------------------
      *
      *                                      Iterate over the text input
      *                                      and only save the numerical
      *                                         characters to CLEAN-TXT.
      *
           MOVE SPACES TO CLEAN-TXT.
           MOVE 0 TO OUT-POS.
           PERFORM VARYING INDEX-CLEAN-TXT FROM 1 BY 1
           UNTIL INDEX-CLEAN-TXT > LENGTH OF LK-TXT
              IF LK-TXT(INDEX-CLEAN-TXT:1) IS NUMERIC
                 ADD 1 TO OUT-POS
                 MOVE LK-TXT(INDEX-CLEAN-TXT:1)
                 TO CLEAN-TXT(OUT-POS:1)
              END-IF
           END-PERFORM

           COMPUTE LK-RESULT = FUNCTION NUMVAL(CLEAN-TXT)
           GOBACK.
