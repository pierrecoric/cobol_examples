      *----------------------------------------------------------------- 
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. HKRNWS
       AUTHOR "PIERRE".
      
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
      
      *-----------------------------------------------------------------
       DATA DIVISION.
       
       WORKING-STORAGE SECTION. 
       01  LINE-TXT                   PIC X(300).
       01  SRCH-M                     PIC X(9) VALUE "mainframe".
       01  SRCH-C                     PIC X(5) VALUE "cobol".
       01  LAST-RECORD                PIC X VALUE SPACE.
       01  RESULT-COUNT               PIC 9(3) VALUE 0.
       01  RESULT-IDX                 PIC 9(3).


       01  RESULT-IN.
           05 RESULT-IN-ENTRY OCCURS 0 TO 300 TIMES
           DEPENDING ON RESULT-COUNT
           INDEXED BY RESULT-IDX.
              10 RESULT-IN-ID         PIC X(8).
              10 RESULT-IN-TITLE      PIC X(258).
              10 RESULT-IN-COMMENTS   PIC X(4).
              10 RESULT-IN-AUTHOR     PIC X(25).
              10 RESULT-IN-TIME       PIC X(5).
       
       01  RESULT-OUT.
           05 RESULT-IN-ENTRY OCCURS 0 TO 300 TIMES
           DEPENDING ON RESULT-COUNT 
           INDEXED BY RESULT-IDX.
              10 RESULT-OUT-ID        PIC X(8).
              10 RESULT-OUT-TITLE     PIC X(258).
              10 RESULT-OUT-POINTS    PIC 9(4).
              10 RESULT-OUT-COMMENTS  PIC 9(4).
              10 RESULT-OUT-AUTHOR    PIC X(25).
              10 RESULT-OUT-TIME      PIC X(5).
              10 RESULT-OUT-SCORE     PIC 9(10).
              
      *-----------------------------------------------------------------

      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------

      
      *Get a line
      *Unstring
      *Check the title
      *If title ok put into a table the things we need: title / votes / hour
      *unstring hour and save it as hour and minute before storing it

      *sort the table

      *The file is at ZOS.PUBLIC.HACKER.NEWS