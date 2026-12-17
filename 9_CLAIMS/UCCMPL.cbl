      *                                      Program to compile the data
      *                                     from different csv files and
      *                                    to merge them into one single
      *                                                        database.
      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. UCCMPL.
       AUTHOR. PIERRE.
      *
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT REPORT-BY-AGE       ASSIGN TO UCAGE.
           SELECT REPORT-BY-ETHNICITY ASSIGN TO UCETH.
           SELECT REPORT-BY-INDUSTRY  ASSIGN TO UCIND.
           SELECT REPORT-BY-RACE      ASSIGN TO UCRAC.
           SELECT REPORT-BY-GENDER    ASSIGN TO UCGEN.

           SELECT UNEMPLOYMENT-CLAIMS ASSIGN TO ALLUC
           ORGANIZATION IS INDEXED
           ACCESS MODE IS DYNAMIC
           RECORD KEY IS R-ID
           FILE STATUS IS WS-FS-UC.
      *
      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
      *
      *                                           The structure to store
      *                                          the data into the VSAM.
      *
       FD UNEMPLOYMENT-CLAIMS.
       01  UC-RECORD.
           05 ALL-REC.
              10 R-ID                 PIC X(8).
              10 R-DATE               PIC X(8).
           05 AGE-REC.
              10 R-AGE-INA            PIC X(8).
              10 R-AGE-CAT-A          PIC X(8).
              10 R-AGE-CAT-B          PIC X(8).
              10 R-AGE-CAT-C          PIC X(8).
              10 R-AGE-CAT-D          PIC X(8).
              10 R-AGE-CAT-E          PIC X(8).
              10 R-AGE-CAT-F          PIC X(8).
              10 R-AGE-CAT-G          PIC X(8).
              10 R-AGE-CAT-H          PIC X(8).
           05 ETH-REC.
              10 R-ETH-INA            PIC X(8).
              10 R-ETH-CAT-A          PIC X(8).
              10 R-ETH-CAT-B          PIC X(8).
           05 IND-REC.
              10 R-IND-INA            PIC X(8).
              10 R-IND-CAT-A          PIC X(8).
              10 R-IND-CAT-B          PIC X(8).
              10 R-IND-CAT-C          PIC X(8).
              10 R-IND-CAT-D          PIC X(8).
              10 R-IND-CAT-E          PIC X(8).
              10 R-IND-CAT-F          PIC X(8).
              10 R-IND-CAT-G          PIC X(8).
              10 R-IND-CAT-H          PIC X(8).
              10 R-IND-CAT-I          PIC X(8).
              10 R-IND-CAT-J          PIC X(8).
              10 R-IND-CAT-K          PIC X(8).
              10 R-IND-CAT-L          PIC X(8).
              10 R-IND-CAT-M          PIC X(8).
              10 R-IND-CAT-N          PIC X(8).
              10 R-IND-CAT-O          PIC X(8).
              10 R-IND-CAT-P          PIC X(8).
              10 R-IND-CAT-Q          PIC X(8).
              10 R-IND-CAT-R          PIC X(8).
              10 R-IND-CAT-S          PIC X(8).
              10 R-IND-CAT-T          PIC X(8).
           05 RAC-REC.
              10 R-RAC-INA            PIC X(8).
              10 R-RAC-CAT-A          PIC X(8).
              10 R-RAC-CAT-B          PIC X(8).
              10 R-RAC-CAT-C          PIC X(8).
              10 R-RAC-CAT-D          PIC X(8).
              10 R-RAC-CAT-E          PIC X(8).
           05 GEN-REC.
              10 R-GEN-INA            PIC X(8).
              10 R-GEN-F              PIC X(8).
              10 R-GEN-M              PIC X(8).
      *
      *                                         File definitions for the
      *                                            different CSV inputs.
      *
       FD REPORT-BY-AGE RECORDING MODE F.
       01  RECORD-BY-AGE              PIC X(150).
      *
       FD REPORT-BY-ETHNICITY RECORDING MODE F.
       01  RECORD-BY-ETHNICITY        PIC X(150).
      *
       FD REPORT-BY-INDUSTRY RECORDING MODE F.
       01  RECORD-BY-INDUSTRY         PIC X(195).
      *
       FD REPORT-BY-RACE RECORDING MODE F.
       01  RECORD-BY-RACE             PIC X(150).
      *
       FD REPORT-BY-GENDER RECORDING MODE F.
       01  RECORD-BY-GENDER           PIC X(150).
      *
       WORKING-STORAGE SECTION.
      *                                             file status variable
       01  WS-FS-UC                   PIC XX.
      *
      *-----------------------------------------------------------------
      *----------FIELDS FOR DATA AS TEXT--------------------------------
      *-----------------------------------------------------------------
      *
      *
      *                               Fields to get the raw data by age.
      *
       01  BY-AGE-TXT.
           05 AGE-RID-TXT             PIC X(10).
           05 AGE-DAT-TXT             PIC X(11).
           05 AGE-INA-TXT             PIC X(8).
           05 AGE-CAT-A-TXT           PIC X(8).
           05 AGE-CAT-B-TXT           PIC X(8).
           05 AGE-CAT-C-TXT           PIC X(8).
           05 AGE-CAT-D-TXT           PIC X(8).
           05 AGE-CAT-E-TXT           PIC X(8).
           05 AGE-CAT-F-TXT           PIC X(8).
           05 AGE-CAT-G-TXT           PIC X(8).
           05 AGE-CAT-H-TXT           PIC X(8).
      *
      *                         Fields to get the raw data by ethnicity.
      *
       01  BY-ETH-TXT.
           05 ETH-RID-TXT             PIC X(10).
           05 ETH-DAT-TXT             PIC X(11).
           05 ETH-INA-TXT             PIC X(8).
           05 ETH-CAT-A-TXT           PIC X(8).
           05 ETH-CAT-B-TXT           PIC X(8).
      *
      *                          Fields to get the raw data by industry.
      *
       01  BY-IND-TXT.
           05 IND-RID-TXT            PIC X(10).
           05 IND-DAT-TXT            PIC X(11).
           05 IND-INA-TXT            PIC X(8).
           05 IND-CAT-A-TXT          PIC X(8).
           05 IND-CAT-B-TXT          PIC X(8).
           05 IND-CAT-C-TXT          PIC X(8).
           05 IND-CAT-D-TXT          PIC X(8).
           05 IND-CAT-E-TXT          PIC X(8).
           05 IND-CAT-F-TXT          PIC X(8).
           05 IND-CAT-G-TXT          PIC X(8).
           05 IND-CAT-H-TXT          PIC X(8).
           05 IND-CAT-I-TXT          PIC X(8).
           05 IND-CAT-J-TXT          PIC X(8).
           05 IND-CAT-K-TXT          PIC X(8).
           05 IND-CAT-L-TXT          PIC X(8).
           05 IND-CAT-M-TXT          PIC X(8).
           05 IND-CAT-N-TXT          PIC X(8).
           05 IND-CAT-O-TXT          PIC X(8).
           05 IND-CAT-P-TXT          PIC X(8).
           05 IND-CAT-Q-TXT          PIC X(8).
           05 IND-CAT-R-TXT          PIC X(8).
           05 IND-CAT-S-TXT          PIC X(8).
           05 IND-CAT-T-TXT          PIC X(8).
      *
      *                              Fields to get the raw data by race.
      *
       01  BY-RAC-TXT.
           05 RAC-RID-TXT            PIC X(10).
           05 RAC-DAT-TXT            PIC X(11).
           05 RAC-INA-TXT            PIC X(8).
           05 RAC-CAT-A-TXT          PIC X(8).
           05 RAC-CAT-B-TXT          PIC X(8).
           05 RAC-CAT-C-TXT          PIC X(8).
           05 RAC-CAT-D-TXT          PIC X(8).
           05 RAC-CAT-E-TXT          PIC X(8).
      *
      *                            Fields to get the raw data by gender.
      *
       01  BY-GEN-TXT.
           05 GEN-RID-TXT            PIC X(10).
           05 GEN-DAT-TXT            PIC X(11).
           05 GEN-INA-TXT            PIC X(8).
           05 GEN-F-TXT              PIC X(8).
           05 GEN-M-TXT              PIC X(8).
      *
      *-----------------------------------------------------------------
      *----------TABLES FOR DATA AS NUMBERS-----------------------------
      *-----------------------------------------------------------------
      *
      *                         Fields to get the formatted data by age.
      *
       01  BY-AGE-TABLE.
           05 AGE-FORMATTED-ENTRY OCCURS 200 TIMES.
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
      *                   Fields to get the formatted data by ethnicity.
      *
       01 BY-ETH-TABLE.
           05 ETH-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 ETH-RID-FRMT         PIC 9(8).
              10 ETH-DAT-FRMT         PIC 9(8).
              10 ETH-INA-FRMT         PIC 9(8).
              10 ETH-CAT-A-FRMT       PIC 9(8).
              10 ETH-CAT-B-FRMT       PIC 9(8).
      *
      *                    Fields to get the formatted data by industry.
      *
       01  BY-IND-TABLE.
           05 IND-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 IND-RID-FRMT         PIC 9(8).
              10 IND-DAT-FRMT         PIC 9(8).
              10 IND-INA-FRMT         PIC 9(8).
              10 IND-CAT-A-FRMT       PIC 9(8).
              10 IND-CAT-B-FRMT       PIC 9(8).
              10 IND-CAT-C-FRMT       PIC 9(8).
              10 IND-CAT-D-FRMT       PIC 9(8).
              10 IND-CAT-E-FRMT       PIC 9(8).
              10 IND-CAT-F-FRMT       PIC 9(8).
              10 IND-CAT-G-FRMT       PIC 9(8).
              10 IND-CAT-H-FRMT       PIC 9(8).
              10 IND-CAT-I-FRMT       PIC 9(8).
              10 IND-CAT-J-FRMT       PIC 9(8).
              10 IND-CAT-K-FRMT       PIC 9(8).
              10 IND-CAT-L-FRMT       PIC 9(8).
              10 IND-CAT-M-FRMT       PIC 9(8).
              10 IND-CAT-N-FRMT       PIC 9(8).
              10 IND-CAT-O-FRMT       PIC 9(8).
              10 IND-CAT-P-FRMT       PIC 9(8).
              10 IND-CAT-Q-FRMT       PIC 9(8).
              10 IND-CAT-R-FRMT       PIC 9(8).
              10 IND-CAT-S-FRMT       PIC 9(8).
              10 IND-CAT-T-FRMT       PIC 9(8).
      *
      *                        Fields to get the formatted data by race.
      *
       01  BY-RAC-TABLE.
           05 RAC-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 RAC-RID-FRMT         PIC 9(8).
              10 RAC-DAT-FRMT         PIC 9(8).
              10 RAC-INA-FRMT         PIC 9(8).
              10 RAC-CAT-A-FRMT       PIC 9(8).
              10 RAC-CAT-B-FRMT       PIC 9(8).
              10 RAC-CAT-C-FRMT       PIC 9(8).
              10 RAC-CAT-D-FRMT       PIC 9(8).
              10 RAC-CAT-E-FRMT       PIC 9(8).
      *
      *                      Fields to get the formatted data by gender.
      *
       01  BY-GEN-TABLE.
           05 GEN-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 GEN-RID-FRMT         PIC 9(8).
              10 GEN-DAT-FRMT         PIC 9(8).
              10 GEN-INA-FRMT         PIC 9(8).
              10 GEN-F-FRMT           PIC 9(8).
              10 GEN-M-FRMT           PIC 9(8).

      *
      *                                             Some working storage
      *                                             variables and flags.
      *
       01  ENTRY-COUNT-AGE            PIC 9(3) VALUE 0.
       01  ENTRY-COUNT-ETH            PIC 9(3) VALUE 0.
       01  ENTRY-COUNT-IND            PIC 9(3) VALUE 0.
       01  ENTRY-COUNT-RAC            PIC 9(3) VALUE 0.
       01  ENTRY-COUNT-GEN            PIC 9(3) VALUE 0.
       01  ENTRY-INDEX                PIC 9(3).
       01  LAST-RECORD                PIC X VALUE SPACE.
       01  TEMP-TXT                   PIC X(15).
       01  WRITTEN-ENTRIES            PIC 9(5) VALUE 0.
       01  REWRITTEN-ENTRIES          PIC 9(5) VALUE 0.
      *
      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *
      *                                                  Open the files.
      *
       OPEN-FILE.
           OPEN INPUT REPORT-BY-AGE
           OPEN INPUT REPORT-BY-ETHNICITY
           OPEN INPUT REPORT-BY-INDUSTRY
           OPEN INPUT REPORT-BY-RACE
           OPEN INPUT REPORT-BY-GENDER
           OPEN OUTPUT UNEMPLOYMENT-CLAIMS.
      *
      *                    Check that the opening of the file went well.
      *
           IF WS-FS-UC NOT EQUAL "00"
              DISPLAY "Open failed with return code " WS-FS-UC
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF.
      *
      *                       Write something to the file then close it.
      *
           MOVE SPACES TO UC-RECORD
           MOVE "99999999" TO R-ID
           WRITE UC-RECORD
           CLOSE UNEMPLOYMENT-CLAIMS
      *
      *               Re-open it as I-O since it now contains something.
      *
           OPEN I-O UNEMPLOYMENT-CLAIMS
           IF WS-FS-UC NOT EQUAL "00"
              DISPLAY "Open failed with return code " WS-FS-UC
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF.
       OPEN-FILE-END.
      *
      *-----------------------------------------------------------------
      *----------READ AND STORE IN WS THE DIFFERENT FILES---------------
      *-----------------------------------------------------------------
      *
      *                                                              Age
      *
       READ-NEXT-AGE-RECORD.
           MOVE 0 TO ENTRY-COUNT-AGE
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-AGE-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-AGE-TXT
              PERFORM FORMAT-BY-AGE-TABLE
              PERFORM READ-AGE-RECORD
           END-PERFORM.
       READ-NEXT-AGE-RECORD-END.
      *
      *                                                        Ethnicity
      *
       READ-NEXT-ETH-RECORD.
           MOVE 0 TO ENTRY-COUNT-ETH
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-ETH-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-ETH-TXT
              PERFORM FORMAT-BY-ETH-TABLE
              PERFORM READ-ETH-RECORD
           END-PERFORM.
       READ-NEXT-ETH-RECORD-END.
      *
      *                                                         Industry
      *
       READ-NEXT-IND-RECORD.
           MOVE 0 TO ENTRY-COUNT-IND
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-IND-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-IND-TXT
              PERFORM FORMAT-BY-IND-TABLE
              PERFORM READ-IND-RECORD
           END-PERFORM.
       READ-NEXT-IND-RECORD-END.
      *
      *                                                             Race
      *
       READ-NEXT-RAC-RECORD.
           MOVE 0 TO ENTRY-COUNT-RAC
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-RAC-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-RAC-TXT
              PERFORM FORMAT-BY-RAC-TABLE
              PERFORM READ-RAC-RECORD
           END-PERFORM.
       READ-NEXT-RAC-RECORD-END.
      *
      *                                                           Gender
      *
       READ-NEXT-GEN-RECORD.
           MOVE 0 TO ENTRY-COUNT-GEN
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-GEN-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-GEN-TXT
              PERFORM FORMAT-BY-GEN-TABLE
              PERFORM READ-GEN-RECORD
           END-PERFORM.
       READ-NEXT-GEN-RECORD-END.
      *
      *                              Display what is in working storage.
      *
      *    PERFORM DISPLAY-WS-AGE.
      *    PERFORM DISPLAY-WS-ETH.
      *    PERFORM DISPLAY-WS-IND.
      *    PERFORM DISPLAY-WS-RAC.
      *    PERFORM DISPLAY-WS-GEN.

           PERFORM WRITE-BY-AGE.
           PERFORM MERGE-BY-ETH.
           PERFORM MERGE-BY-IND.
           PERFORM MERGE-BY-RAC.
           PERFORM MERGE-BY-GEN.
           PERFORM DISPLAY-EVERYTHING.
      *
      *                                Close the files and stop the run.
      *
       CLOSE-STOP.
           CLOSE UNEMPLOYMENT-CLAIMS
           CLOSE REPORT-BY-AGE.
           CLOSE REPORT-BY-ETHNICITY.
           CLOSE REPORT-BY-INDUSTRY.
           CLOSE REPORT-BY-RACE.
           CLOSE REPORT-BY-GENDER.
           STOP RUN.
      *
      *-----------------------------------------------------------------
      *----------PARAGRAPH TO READ THE FILES----------------------------
      *-----------------------------------------------------------------
      *
      *                                                              Age
      *
       READ-AGE-RECORD.
           READ REPORT-BY-AGE
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-AGE-RECORD-END.
      *
      *                                                        Ethnicity
      *
       READ-ETH-RECORD.
           READ REPORT-BY-ETHNICITY
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-ETH-RECORD-END.
      *
      *                                                         Industry
      *
       READ-IND-RECORD.
           READ REPORT-BY-INDUSTRY
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-IND-RECORD-END.
      *
      *                                                             Race
      *
       READ-RAC-RECORD.
           READ REPORT-BY-RACE
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-RAC-RECORD-END.
      *
      *                                                           Gender
      *
       READ-GEN-RECORD.
           READ REPORT-BY-GENDER
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-GEN-RECORD-END.
      *
      *-----------------------------------------------------------------
      *----------PARAGRAPHS TO POPULATE THE TEXTUAL DATA----------------
      *-----------------------------------------------------------------
      *
      *                                                              Age
      *
       POPULATE-BY-AGE-TXT.
           MOVE SPACES TO BY-AGE-TXT
           UNSTRING RECORD-BY-AGE DELIMITED BY '",'
           INTO
              AGE-RID-TXT
              AGE-DAT-TXT
              AGE-INA-TXT
              AGE-CAT-A-TXT
              AGE-CAT-B-TXT
              AGE-CAT-C-TXT
              AGE-CAT-D-TXT
              AGE-CAT-E-TXT
              AGE-CAT-F-TXT
              AGE-CAT-G-TXT
              AGE-CAT-H-TXT
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-AGE.
       POPULATE-BY-AGE-TXT-END.
      *
      *                                                        Ethnicity
      *
       POPULATE-BY-ETH-TXT.
           MOVE SPACES TO BY-ETH-TXT
           UNSTRING RECORD-BY-ETHNICITY DELIMITED BY '",'
           INTO
              ETH-RID-TXT
              ETH-DAT-TXT
              ETH-INA-TXT
              ETH-CAT-A-TXT
              ETH-CAT-B-TXT
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-ETH.
       POPULATE-BY-ETH-TXT-END.
      *
      *                                                         Industry
      *
       POPULATE-BY-IND-TXT.
           MOVE SPACES TO BY-IND-TXT
           UNSTRING RECORD-BY-INDUSTRY DELIMITED BY '",'
           INTO
              IND-RID-TXT
              IND-DAT-TXT
              IND-INA-TXT
              IND-CAT-A-TXT
              IND-CAT-B-TXT
              IND-CAT-C-TXT
              IND-CAT-D-TXT
              IND-CAT-E-TXT
              IND-CAT-F-TXT
              IND-CAT-G-TXT
              IND-CAT-H-TXT
              IND-CAT-I-TXT
              IND-CAT-J-TXT
              IND-CAT-K-TXT
              IND-CAT-L-TXT
              IND-CAT-M-TXT
              IND-CAT-N-TXT
              IND-CAT-O-TXT
              IND-CAT-P-TXT
              IND-CAT-Q-TXT
              IND-CAT-R-TXT
              IND-CAT-S-TXT
              IND-CAT-T-TXT
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-IND.
       POPULATE-BY-IND-TXT-END.
      *
      *                                                             Race
      *
       POPULATE-BY-RAC-TXT.
           MOVE SPACES TO BY-RAC-TXT
           UNSTRING RECORD-BY-RACE DELIMITED BY '",'
           INTO
              RAC-RID-TXT
              RAC-DAT-TXT
              RAC-INA-TXT
              RAC-CAT-A-TXT
              RAC-CAT-B-TXT
              RAC-CAT-C-TXT
              RAC-CAT-D-TXT
              RAC-CAT-E-TXT
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-RAC.
       POPULATE-BY-RAC-TXT-END.
      *
      *                                                           Gender
      *
       POPULATE-BY-GEN-TXT.
           MOVE SPACES TO BY-GEN-TXT
           UNSTRING RECORD-BY-GENDER DELIMITED BY '",'
           INTO
              GEN-RID-TXT
              GEN-DAT-TXT
              GEN-INA-TXT
              GEN-F-TXT
              GEN-M-TXT
           END-UNSTRING
           ADD 1 TO ENTRY-COUNT-GEN.
       POPULATE-BY-GEN-TXT-END.
      *
      *-----------------------------------------------------------------
      *----------PARAGRAPHS TO FORMAT THE TABLES------------------------
      *-----------------------------------------------------------------
      *
      *                                                              Age
      *
       FORMAT-BY-AGE-TABLE.
           MOVE AGE-RID-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-RID-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-DAT-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-DAT-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-INA-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-INA-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-A-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-A-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-B-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-B-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-C-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-C-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-D-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-D-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-E-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-E-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-F-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-F-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-G-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-G-FRMT(ENTRY-COUNT-AGE)

           MOVE AGE-CAT-H-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT AGE-CAT-H-FRMT(ENTRY-COUNT-AGE).
       FORMAT-BY-AGE-TABLE-END.
      *
      *                                                        Ethnicity
      *
       FORMAT-BY-ETH-TABLE.
           MOVE ETH-RID-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT ETH-RID-FRMT(ENTRY-COUNT-ETH)

           MOVE ETH-DAT-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT ETH-DAT-FRMT(ENTRY-COUNT-ETH)

           MOVE ETH-INA-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT ETH-INA-FRMT(ENTRY-COUNT-ETH)

           MOVE ETH-CAT-A-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT ETH-CAT-A-FRMT(ENTRY-COUNT-ETH)

           MOVE ETH-CAT-B-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT ETH-CAT-B-FRMT(ENTRY-COUNT-ETH).
       FORMAT-BY-ETH-TABLE-END.
      *
      *                                                         Industry
      *
       FORMAT-BY-IND-TABLE.
           MOVE IND-RID-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-RID-FRMT(ENTRY-COUNT-IND)

           MOVE IND-DAT-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-DAT-FRMT(ENTRY-COUNT-IND)

           MOVE IND-INA-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-INA-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-A-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-A-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-B-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-B-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-C-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-C-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-D-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-D-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-E-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-E-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-F-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-F-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-G-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-G-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-H-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-H-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-I-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-I-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-J-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-J-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-K-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-K-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-L-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-L-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-M-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-M-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-N-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-N-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-O-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-O-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-P-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-P-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-Q-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-Q-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-R-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-R-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-S-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-S-FRMT(ENTRY-COUNT-IND)

           MOVE IND-CAT-T-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT IND-CAT-T-FRMT(ENTRY-COUNT-IND).
       FORMAT-BY-IND-TABLE-END.
      *
      *                                                             Race
      *
       FORMAT-BY-RAC-TABLE.
           MOVE RAC-RID-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-RID-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-DAT-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-DAT-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-INA-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-INA-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-CAT-A-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-CAT-A-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-CAT-B-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-CAT-B-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-CAT-C-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-CAT-C-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-CAT-D-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-CAT-D-FRMT(ENTRY-COUNT-RAC)

           MOVE RAC-CAT-E-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT RAC-CAT-E-FRMT(ENTRY-COUNT-RAC).
       FORMAT-BY-RAC-TABLE-END.
      *
      *                                                           Gender
      *
       FORMAT-BY-GEN-TABLE.
           MOVE GEN-RID-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT GEN-RID-FRMT(ENTRY-COUNT-GEN)

           MOVE GEN-DAT-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT GEN-DAT-FRMT(ENTRY-COUNT-GEN)

           MOVE GEN-INA-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT GEN-INA-FRMT(ENTRY-COUNT-GEN)

           MOVE GEN-F-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT GEN-F-FRMT(ENTRY-COUNT-GEN)

           MOVE GEN-M-TXT TO TEMP-TXT
           CALL "TONUM" USING TEMP-TXT GEN-M-FRMT(ENTRY-COUNT-GEN).
       FORMAT-BY-GEN-TABLE-END.

       WRITE-BY-AGE.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-AGE
              MOVE SPACES TO UC-RECORD
              MOVE AGE-RID-FRMT(ENTRY-INDEX) TO R-ID
              MOVE AGE-DAT-FRMT(ENTRY-INDEX) TO R-DATE
              MOVE AGE-INA-FRMT(ENTRY-INDEX) TO R-AGE-INA
              MOVE AGE-CAT-A-FRMT(ENTRY-INDEX) TO R-AGE-CAT-A
              MOVE AGE-CAT-B-FRMT(ENTRY-INDEX) TO R-AGE-CAT-B
              MOVE AGE-CAT-C-FRMT(ENTRY-INDEX) TO R-AGE-CAT-C
              MOVE AGE-CAT-D-FRMT(ENTRY-INDEX) TO R-AGE-CAT-D
              MOVE AGE-CAT-E-FRMT(ENTRY-INDEX) TO R-AGE-CAT-E
              MOVE AGE-CAT-F-FRMT(ENTRY-INDEX) TO R-AGE-CAT-F
              MOVE AGE-CAT-G-FRMT(ENTRY-INDEX) TO R-AGE-CAT-G
              MOVE AGE-CAT-H-FRMT(ENTRY-INDEX) TO R-AGE-CAT-H
              WRITE UC-RECORD
              EVALUATE WS-FS-UC
                 WHEN "00"
                    ADD 1 TO WRITTEN-ENTRIES
                 WHEN "22"
      *
      *                                Normally, this should not happen.
      *
                    DISPLAY "Rercord with ID " R-ID " already exists"
                 WHEN OTHER
                    DISPLAY "Write has failed for " R-ID
                            " with file status " WS-FS-UC
                    MOVE 12 TO RETURN-CODE
              END-EVALUATE
           END-PERFORM.
       WRITE-BY-AGE-END.

       MERGE-BY-ETH.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-ETH
              MOVE SPACES TO UC-RECORD
              MOVE ETH-RID-FRMT(ENTRY-INDEX) TO R-ID
              READ UNEMPLOYMENT-CLAIMS
              MOVE ETH-INA-FRMT(ENTRY-INDEX) TO R-ETH-INA
              MOVE ETH-CAT-A-FRMT(ENTRY-INDEX) TO R-ETH-CAT-A
              MOVE ETH-CAT-B-FRMT(ENTRY-INDEX) TO R-ETH-CAT-B
              EVALUATE WS-FS-UC
              WHEN "00"
                 REWRITE UC-RECORD
                 ADD 1 TO REWRITTEN-ENTRIES
              WHEN "23"
                 WRITE UC-RECORD
                 ADD 1 TO WRITTEN-ENTRIES
              WHEN OTHER
                 DISPLAY "Read failed for " R-ID
                         "With file status: " WS-FS-UC
                 MOVE 12 TO RETURN-CODE
                 STOP RUN
              END-EVALUATE
           END-PERFORM.
       MERGE-BY-ETH-END.

       MERGE-BY-IND.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-IND
              MOVE SPACES TO UC-RECORD
              MOVE IND-RID-FRMT(ENTRY-INDEX) TO R-ID
              READ UNEMPLOYMENT-CLAIMS
              MOVE IND-INA-FRMT(ENTRY-INDEX) TO R-IND-INA
              MOVE IND-CAT-A-FRMT(ENTRY-INDEX) TO R-IND-CAT-A
              MOVE IND-CAT-B-FRMT(ENTRY-INDEX) TO R-IND-CAT-B
              MOVE IND-CAT-C-FRMT(ENTRY-INDEX) TO R-IND-CAT-C
              MOVE IND-CAT-D-FRMT(ENTRY-INDEX) TO R-IND-CAT-D
              MOVE IND-CAT-E-FRMT(ENTRY-INDEX) TO R-IND-CAT-E
              MOVE IND-CAT-F-FRMT(ENTRY-INDEX) TO R-IND-CAT-F
              MOVE IND-CAT-G-FRMT(ENTRY-INDEX) TO R-IND-CAT-G
              MOVE IND-CAT-H-FRMT(ENTRY-INDEX) TO R-IND-CAT-H
              MOVE IND-CAT-I-FRMT(ENTRY-INDEX) TO R-IND-CAT-I
              MOVE IND-CAT-J-FRMT(ENTRY-INDEX) TO R-IND-CAT-J
              MOVE IND-CAT-K-FRMT(ENTRY-INDEX) TO R-IND-CAT-K
              MOVE IND-CAT-L-FRMT(ENTRY-INDEX) TO R-IND-CAT-L
              MOVE IND-CAT-M-FRMT(ENTRY-INDEX) TO R-IND-CAT-M
              MOVE IND-CAT-N-FRMT(ENTRY-INDEX) TO R-IND-CAT-N
              MOVE IND-CAT-O-FRMT(ENTRY-INDEX) TO R-IND-CAT-O
              MOVE IND-CAT-P-FRMT(ENTRY-INDEX) TO R-IND-CAT-P
              MOVE IND-CAT-Q-FRMT(ENTRY-INDEX) TO R-IND-CAT-Q
              MOVE IND-CAT-R-FRMT(ENTRY-INDEX) TO R-IND-CAT-R
              MOVE IND-CAT-S-FRMT(ENTRY-INDEX) TO R-IND-CAT-S
              MOVE IND-CAT-T-FRMT(ENTRY-INDEX) TO R-IND-CAT-T
              EVALUATE WS-FS-UC
                 WHEN "00"
                    REWRITE UC-RECORD
                    ADD 1 TO REWRITTEN-ENTRIES
                 WHEN "23"
                    WRITE UC-RECORD
                    ADD 1 TO WRITTEN-ENTRIES
                 WHEN OTHER
                    DISPLAY "Read failed for " R-ID
                         "With file status: " WS-FS-UC
                    MOVE 12 TO RETURN-CODE
                    STOP RUN
              END-EVALUATE
           END-PERFORM.
       MERGE-BY-IND-END.

       MERGE-BY-RAC.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-RAC
              MOVE SPACES TO UC-RECORD
              MOVE RAC-RID-FRMT(ENTRY-INDEX) TO R-ID
              READ UNEMPLOYMENT-CLAIMS
              MOVE RAC-INA-FRMT(ENTRY-INDEX) TO R-RAC-INA
              MOVE RAC-CAT-A-FRMT(ENTRY-INDEX) TO R-RAC-CAT-A
              MOVE RAC-CAT-B-FRMT(ENTRY-INDEX) TO R-RAC-CAT-B
              MOVE RAC-CAT-C-FRMT(ENTRY-INDEX) TO R-RAC-CAT-C
              MOVE RAC-CAT-D-FRMT(ENTRY-INDEX) TO R-RAC-CAT-D
              MOVE RAC-CAT-E-FRMT(ENTRY-INDEX) TO R-RAC-CAT-E
              EVALUATE WS-FS-UC
                 WHEN "00"
                    REWRITE UC-RECORD
                    ADD 1 TO REWRITTEN-ENTRIES
                 WHEN "23"
                    WRITE UC-RECORD
                    ADD 1 TO WRITTEN-ENTRIES
                 WHEN OTHER
                    DISPLAY "Read failed for " R-ID
                         "With file status: " WS-FS-UC
                    MOVE 12 TO RETURN-CODE
                    STOP RUN
              END-EVALUATE
           END-PERFORM.
       MERGE-BY-RAC-END.

       MERGE-BY-GEN.
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-GEN
              MOVE SPACES TO UC-RECORD
              MOVE GEN-RID-FRMT(ENTRY-INDEX) TO R-ID
              READ UNEMPLOYMENT-CLAIMS
              MOVE GEN-INA-FRMT(ENTRY-INDEX) TO R-GEN-INA
              MOVE GEN-F-FRMT(ENTRY-INDEX) TO R-GEN-F
              MOVE GEN-M-FRMT(ENTRY-INDEX) TO R-GEN-M
              EVALUATE WS-FS-UC
                 WHEN "00"
                    REWRITE UC-RECORD
                    ADD 1 TO REWRITTEN-ENTRIES
                 WHEN "23"
                    WRITE UC-RECORD
                    ADD 1 TO WRITTEN-ENTRIES
                 WHEN OTHER
                    DISPLAY "Read failed for " R-ID
                         "With file status: " WS-FS-UC
                    MOVE 12 TO RETURN-CODE
                    STOP RUN
              END-EVALUATE
           END-PERFORM.
       MERGE-BY-GEN-END.
      *
      *                                   Paragraphs to show the content
      *                                          of the working storage.
      *
       DISPLAY-WS-AGE.
           DISPLAY "---- WS Content Age -----"
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-AGE
              DISPLAY "----- " ENTRY-INDEX " / "
                      ENTRY-COUNT-AGE  " -----"
              DISPLAY "RECORD ID: " AGE-RID-FRMT(ENTRY-INDEX)
                      " DATE: " AGE-DAT-FRMT(ENTRY-INDEX)
              DISPLAY "INA: " AGE-INA-FRMT(ENTRY-INDEX)
              DISPLAY "<22: " AGE-CAT-A-FRMT(ENTRY-INDEX)
              DISPLAY "22 - 24: " AGE-CAT-B-FRMT(ENTRY-INDEX)
              DISPLAY "25 - 34: " AGE-CAT-C-FRMT(ENTRY-INDEX)
              DISPLAY "35 - 44: " AGE-CAT-D-FRMT(ENTRY-INDEX)
              DISPLAY "45 - 54: " AGE-CAT-E-FRMT(ENTRY-INDEX)
              DISPLAY "55 - 59: " AGE-CAT-F-FRMT(ENTRY-INDEX)
              DISPLAY "60 - 64: " AGE-CAT-G-FRMT(ENTRY-INDEX)
              DISPLAY ">= 65: " AGE-CAT-H-FRMT(ENTRY-INDEX)
              DISPLAY "------------------------------"
           END-PERFORM
           DISPLAY "-------------------------------".
       DISPLAY-WS-AGE-END.

       DISPLAY-WS-ETH.
           DISPLAY "---- WS Content Ethnicity -----"
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-ETH
              DISPLAY "----- " ENTRY-INDEX " / "
                      ENTRY-COUNT-ETH  " -----"
              DISPLAY "RECORD ID: " ETH-RID-FRMT(ENTRY-INDEX)
                      " DATE: " ETH-DAT-FRMT(ENTRY-INDEX)
              DISPLAY "INA: " ETH-INA-FRMT(ENTRY-INDEX)
              DISPLAY "Hispanic or Latino: " ETH-CAT-A-FRMT(ENTRY-INDEX)
              DISPLAY "Not Hispanic or Latino: "
                      ETH-CAT-B-FRMT(ENTRY-INDEX)
              DISPLAY "------------------------------"
           END-PERFORM
           DISPLAY "-------------------------------".
       DISPLAY-WS-END.

       DISPLAY-WS-IND.
           DISPLAY "----- WS Content Industry -----"
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-IND
              DISPLAY "----- " ENTRY-INDEX " / "
                      ENTRY-COUNT-IND " -----"
              DISPLAY "RECORD ID: " IND-RID-FRMT(ENTRY-INDEX)
                      "DATE: " IND-DAT-FRMT(ENTRY-INDEX)
              DISPLAY "INA: " IND-INA-FRMT(ENTRY-INDEX)
              DISPLAY "Wholesale Trade: "
                      IND-CAT-A-FRMT(ENTRY-INDEX)
              DISPLAY "Transportation & Warehouse: "
                      IND-CAT-B-FRMT(ENTRY-INDEX)
              DISPLAY "Construction: "
                      IND-CAT-C-FRMT(ENTRY-INDEX)
              DISPLAY "Finance & Insurance: "
                      IND-CAT-D-FRMT(ENTRY-INDEX)
              DISPLAY "Manufacturing: "
                      IND-CAT-E-FRMT(ENTRY-INDEX)
              DISPLAY "Agriculture / Forestry / Fishing / Hunting: "
                      IND-CAT-F-FRMT(ENTRY-INDEX)
              DISPLAY "Public Administration: "
                      IND-CAT-G-FRMT(ENTRY-INDEX)
              DISPLAY "Utilities: "
                      IND-CAT-H-FRMT(ENTRY-INDEX)
              DISPLAY "Accomodation & Food Services: "
                      IND-CAT-I-FRMT(ENTRY-INDEX)
              DISPLAY "Information: "
                      IND-CAT-J-FRMT(ENTRY-INDEX)
              DISPLAY "Professional / Scientific / Tech Services: "
                      IND-CAT-K-FRMT(ENTRY-INDEX)
              DISPLAY "Real Estate & Rental & Leasing: "
                      IND-CAT-L-FRMT(ENTRY-INDEX)
              DISPLAY "Other Services (except Public Administration): "
                      IND-CAT-M-FRMT(ENTRY-INDEX)
              DISPLAY "Management of Companies & Enterprises: "
                      IND-CAT-N-FRMT(ENTRY-INDEX)
              DISPLAY "Educational Services: "
                      IND-CAT-O-FRMT(ENTRY-INDEX)
              DISPLAY "Mining: "
                      IND-CAT-P-FRMT(ENTRY-INDEX)
              DISPLAY "Health Care & Social Assistance: "
                      IND-CAT-Q-FRMT(ENTRY-INDEX)
              DISPLAY "Arts, Entertainment & Recreation: "
                      IND-CAT-R-FRMT(ENTRY-INDEX)
              DISPLAY "Admin. & Support / Waste Mgmt. / Remedia. Serv: "
                      IND-CAT-S-FRMT(ENTRY-INDEX)
              DISPLAY "Retail Trade: "
                      IND-CAT-T-FRMT(ENTRY-INDEX)
              DISPLAY "------------------------------"
           END-PERFORM
           DISPLAY "-------------------------------".
       DISPLAY-WS-IND-END.

       DISPLAY-WS-RAC.
           DISPLAY "----- WS Content Race -----"
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-RAC
              DISPLAY "----- " ENTRY-INDEX " / "
                      ENTRY-COUNT-RAC  " -----"
              DISPLAY "RECORD ID: " RAC-RID-FRMT(ENTRY-INDEX)
                      " DATE: " RAC-DAT-FRMT(ENTRY-INDEX)
              DISPLAY "INA: " RAC-INA-FRMT(ENTRY-INDEX)
              DISPLAY "White: "
                      RAC-CAT-A-FRMT(ENTRY-INDEX)
              DISPLAY "Asian: "
                      RAC-CAT-B-FRMT(ENTRY-INDEX)
              DISPLAY "Black or African American: "
                      RAC-CAT-C-FRMT(ENTRY-INDEX)
              DISPLAY "American Indian or Alaskan Native: "
                      RAC-CAT-D-FRMT(ENTRY-INDEX)
              DISPLAY "Native Hawaiian or Other Pacific Islander: "
                      RAC-CAT-E-FRMT(ENTRY-INDEX)
              DISPLAY "-------------------------------"
           END-PERFORM
           DISPLAY "-------------------------------".
        DISPLAY-WS-RAC-END.

        DISPLAY-WS-GEN.
           DISPLAY "----- WS Content Gender -----"
           PERFORM VARYING ENTRY-INDEX FROM 1 BY 1
           UNTIL ENTRY-INDEX > ENTRY-COUNT-GEN
              DISPLAY "----- " ENTRY-INDEX " / "
                      ENTRY-COUNT-GEN  " -----"
              DISPLAY "RECORD ID: " GEN-RID-FRMT(ENTRY-INDEX)
                      " DATE: " GEN-DAT-FRMT(ENTRY-INDEX)
              DISPLAY "INA: " GEN-INA-FRMT(ENTRY-INDEX)
              DISPLAY "F: "
                      GEN-F-FRMT(ENTRY-INDEX)
              DISPLAY "M: "
                      GEN-M-FRMT(ENTRY-INDEX)
              DISPLAY "-------------------------------"
           END-PERFORM
           DISPLAY "-------------------------------".
       DISPLAY-WS-GEN-END.

       DISPLAY-EVERYTHING.
           MOVE LOW-VALUES TO R-ID.
           START UNEMPLOYMENT-CLAIMS KEY IS NOT LESS THAN R-ID
              INVALID KEY
                 DISPLAY "No record in the file."
                 MOVE 'Y' TO LAST-RECORD
              NOT INVALID KEY
                 MOVE SPACE TO LAST-RECORD
           END-START
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              READ UNEMPLOYMENT-CLAIMS NEXT RECORD
                 AT END
                    MOVE 'Y' TO LAST-RECORD
                 NOT AT END
                    DISPLAY "--------------------"
                    DISPLAY "Claims by age ----- "
                    DISPLAY "ID: " R-ID " |  "
                            "DATE: " R-DATE
                    DISPLAY "INA: " R-AGE-INA " |  "
                            "<= 22: "   R-AGE-CAT-A " |  "
                            "22 - 24: " R-AGE-CAT-B " |  "
                            "25 - 34: " R-AGE-CAT-C " |  "
                            "35 - 44: " R-AGE-CAT-D " |  "
                            "45 - 54: " R-AGE-CAT-E " |  "
                            "55 - 59: " R-AGE-CAT-F " |  "
                            "60 - 64: " R-AGE-CAT-G " |  "
                            ">= 65: " R-AGE-CAT-H
                    DISPLAY "--------------------"
                    DISPLAY "Claims by ethnicity -----"
                    DISPLAY "INA: " R-ETH-INA " |  "
                            "Hispanic or Latino: " R-ETH-CAT-A " |  "
                            "not Hispanic or Latino: "
                            R-ETH-CAT-B " |  "
                    DISPLAY "Claims by industry -----"
                    DISPLAY "INA: " R-IND-INA " |  "
                    DISPLAY "Claims by race -----"
                    DISPLAY "INA: " R-RAC-INA " |  "
                    DISPLAY "Claims by gender -----"
                    DISPLAY "INA: " R-GEN-INA " |  "
                            "F: " R-GEN-F " |  "
                            "M: " R-GEN-M
              END-READ
           END-PERFORM
           DISPLAY "Written: " WRITTEN-ENTRIES
           DISPLAY "Re-written: " REWRITTEN-ENTRIES.
       DISPLAY-EVERYTHING-END.
