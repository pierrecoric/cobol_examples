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
           SELECT REPORT-BY-ETHNICITY ASSIGN TO UCETH.
           SELECT REPORT-BY-INDUSTRY  ASSIGN TO UCIND.
           SELECT REPORT-BY-RACE      ASSIGN TO UCRAC.
           SELECT REPORT-BY-GENDER    ASSIGN TO UCGEN.

           SELECT UNEMPLOYMENT-CLAIMS ASSIGN TO ALLUC
           ORGANIZATION IS INDEXED
           ACCESS MODE IS RANDOM
           RECORD KEY IS R-ID
           FILE STATUS IS WS-FS-UC.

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
              10 R-AGE-INA            PIC X(6).
              10 R-AGE-CAT-A          PIC X(6).
              10 R-AGE-CAT-B          PIC X(6).
              10 R-AGE-CAT-C          PIC X(6).
              10 R-AGE-CAT-D          PIC X(6).
              10 R-AGE-CAT-E          PIC X(6).
              10 R-AGE-CAT-F          PIC X(6).
              10 R-AGE-CAT-G          PIC X(6).
              10 R-AGE-CAT-H          PIC X(6).
           05 ETH-REC.
              10 R-ETH-INA            PIC X(6).
              10 R-ETH-CAT-A          PIC X(6).
              10 R-ETH-CAT-B          PIC X(6).
           05 IND-REC.
              10 R-IND-INA            PIC X(6).
              10 R-IND-CAT-A          PIC X(6).
              10 R-IND-CAT-B          PIC X(6).
              10 R-IND-CAT-C          PIC X(6).
              10 R-IND-CAT-D          PIC X(6).
              10 R-IND-CAT-E          PIC X(6).
              10 R-IND-CAT-F          PIC X(6).
              10 R-IND-CAT-G          PIC X(6).
              10 R-IND-CAT-H          PIC X(6).
              10 R-IND-CAT-I          PIC X(6).
              10 R-IND-CAT-J          PIC X(6).
              10 R-IND-CAT-K          PIC X(6).
              10 R-IND-CAT-L          PIC X(6).
              10 R-IND-CAT-M          PIC X(6).
              10 R-IND-CAT-N          PIC X(6).
              10 R-IND-CAT-O          PIC X(6).
              10 R-IND-CAT-P          PIC X(6).
              10 R-IND-CAT-Q          PIC X(6).
              10 R-IND-CAT-R          PIC X(6).
              10 R-IND-CAT-S          PIC X(6).
              10 R-IND-CAT-T          PIC X(6).
              10 R-IND-CAT-U          PIC X(6).
              10 R-IND-CAT-V          PIC X(6).
           05 RAC-REC.
              10 R-RAC-INA            PIC X(6).
              10 R-RAC-CAT-A          PIC X(6).
              10 R-RAC-CAT-B          PIC X(6).
              10 R-RAC-CAT-C          PIC X(6).
              10 R-RAC-CAT-D          PIC X(6).
              10 R-RAC-CAT-E          PIC X(6).
           05 GEN-REC.
              10 R-GEN-INA            PIC X(6).
              10 R-GEN-M              PIC X(6).
              10 R-GEN-F              PIC X(6).
      *
      *                                         File definitions for the
      *                                            different CSV inputs.
      *
       FD REPORT-BY-AGE RECORDING MODE F.
       01  RECORD-BY-AGE              PIC X(150).

       FD REPORT-BY-ETHNICITY RECORDING MODE F.
       01  RECORD-BY-ETHNICITY        PIC X(150).

       FD REPORT-BY-INDUSTRY RECORDING MODE F.
       01  RECORD-BY-INDUSTRY         PIC X(195).

       FD REPORT-BY-RACE RECORDING MODE F.
       01  RECORD-BY-RACE             PIC X(150).

       FD REPORT-BY-GENDER RECORDING MODE F.
       01  RECORD-BY-GENDER           PIC X(150).

       WORKING-STORAGE SECTION.
      *                                             file status variable
       01  WS-FS-UC                   PIC XX.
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
           05 IND-INA-CAT-A          PIC X(8).
           05 IND-INA-CAT-B          PIC X(8).
           05 IND-INA-CAT-C          PIC X(8).
           05 IND-INA-CAT-D          PIC X(8).
           05 IND-INA-CAT-E          PIC X(8).
           05 IND-INA-CAT-F          PIC X(8).
           05 IND-INA-CAT-G          PIC X(8).
           05 IND-INA-CAT-H          PIC X(8).
           05 IND-INA-CAT-I          PIC X(8).
           05 IND-INA-CAT-J          PIC X(8).
           05 IND-INA-CAT-K          PIC X(8).
           05 IND-INA-CAT-L          PIC X(8).
           05 IND-INA-CAT-M          PIC X(8).
           05 IND-INA-CAT-N          PIC X(8).
           05 IND-INA-CAT-O          PIC X(8).
           05 IND-INA-CAT-P          PIC X(8).
           05 IND-INA-CAT-Q          PIC X(8).
           05 IND-INA-CAT-R          PIC X(8).
           05 IND-INA-CAT-S          PIC X(8).
           05 IND-INA-CAT-T          PIC X(8).
           05 IND-INA-CAT-U          PIC X(8).
           05 IND-INA-CAT-V          PIC X(8).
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
           05 GEN-M-TXT              PIC X(8).
           05 GEN-F-TXT              PIC X(8).
      *
      *                         Fields to get the formatted data by age.
      *
       01  BY-AGE-TABLE.
           05 AGE-FORMATTED-ENTRY OCCURS 200 TIMES.
               10 AGE-RID-FRMT        PIC 9(8).
               10 AGE-DAT-FRMT        PIC 9(8).
               10 AGE-INA-FRMT        PIC 9(6).
               10 AGE-CAT-A-FRMT      PIC 9(6).
               10 AGE-CAT-B-FRMT      PIC 9(6).
               10 AGE-CAT-C-FRMT      PIC 9(6).
               10 AGE-CAT-D-FRMT      PIC 9(6).
               10 AGE-CAT-E-FRMT      PIC 9(6).
               10 AGE-CAT-F-FRMT      PIC 9(6).
               10 AGE-CAT-G-FRMT      PIC 9(6).
               10 AGE-CAT-H-FRMT      PIC 9(6).
      *
      *                   Fields to get the formatted data by ethnicity.
      *
       01 BY-ETH-TABLE.
           05 ETH-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 ETH-RID-FRMT         PIC 9(8).
              10 ETH-DAT-FRMT         PIC 9(8).
              10 ETH-INA-FRMT         PIC 9(8).
              10 ETH-CAT-A-FRMT       PIC 9(6).
              10 ETH-CAT-B-FRMT       PIC 9(6).
      *
      *                    Fields to get the formatted data by industry.
      *
       01  BY-IND-TABLE.
           05 IND-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 IND-RID-FRMT         PIC 9(8).
              10 IND-DAT-FRMT         PIC 9(8).
              10 IND-INA-FRMT         PIC 9(6).
              10 IND-CAT-A-FRMT       PIC 9(6).
              10 IND-CAT-B-FRMT       PIC 9(6).
              10 IND-CAT-C-FRMT       PIC 9(6).
              10 IND-CAT-D-FRMT       PIC 9(6).
              10 IND-CAT-E-FRMT       PIC 9(6).
              10 IND-CAT-F-FRMT       PIC 9(6).
              10 IND-CAT-G-FRMT       PIC 9(6).
              10 IND-CAT-H-FRMT       PIC 9(6).
              10 IND-CAT-I-FRMT       PIC 9(6).
              10 IND-CAT-J-FRMT       PIC 9(6).
              10 IND-CAT-K-FRMT       PIC 9(6).
              10 IND-CAT-L-FRMT       PIC 9(6).
              10 IND-CAT-M-FRMT       PIC 9(6).
              10 IND-CAT-N-FRMT       PIC 9(6).
              10 IND-CAT-O-FRMT       PIC 9(6).
              10 IND-CAT-P-FRMT       PIC 9(6).
              10 IND-CAT-Q-FRMT       PIC 9(6).
              10 IND-CAT-R-FRMT       PIC 9(6).
              10 IND-CAT-S-FRMT       PIC 9(6).
              10 IND-CAT-T-FRMT       PIC 9(6).
              10 IND-CAT-U-FRMT       PIC 9(6).
              10 IND-CAT-V-FRMT       PIC 9(6).
      *
      *                        Fields to get the formatted data by race.
      *
       01  BY-RAC-TABLE.
           05 RAC-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 RAC-RID-FRMT         PIC 9(8).
              10 RAC-DAT-FRMT         PIC 9(8).
              10 RAC-INA-FRMT         PIC 9(6).
              10 RAC-CAT-A            PIC 9(6).
              10 RAC-CAT-B            PIC 9(6).
              10 RAC-CAT-C            PIC 9(6).
              10 RAC-CAT-D            PIC 9(6).
              10 RAC-CAT-E            PIC 9(6).
      *
      *                      Fields to get the formatted data by gender.
      *
       01  BY-GEN-TABLE.
           05 GEN-FORMATTED-ENTRY OCCURS 200 TIMES.
              10 GEN-RID-FRMT         PIC 9(8).
              10 GEN-DAT-FRMT         PIC 9(8).
              10 GEN-INA-FRMT         PIC 9(6).
              10 GEN-M-FRMT           PIC 9(6).
              10 GEN-F-FRMT           PIC 9(6).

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
       OPEN-FILE-END.
      *
      *                                       Read the claims by age and
      *                                        store the data in memory.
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

       READ-NEXT-ETH-RECORD.
           MOVE 0 TO ENTRY-COUNT-ETH
           MOVE SPACE TO LAST-RECORD
           PERFORM READ-ETH-RECORD.
           PERFORM UNTIL LAST-RECORD EQUAL 'Y'
              PERFORM POPULATE-BY-ETH-TXT
              PERFORM FORMAT-BY-ETH-TABLE
              PERFORM READ-ETH-RECORD
           END-PERFORM.
       READ-NEXT-AGE-RECORD-END.
      *
      *                                         Display as test for now.
      *
           PERFORM DISPLAY-WORKING-STORAGE.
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

       READ-AGE-RECORD.
           READ REPORT-BY-AGE
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-AGE-RECORD-END.

       READ-ETH-RECORD.
           READ REPORT-BY-ETHNICITY
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-ETH-RECORD-END.

       READ-IND-RECORD.
           READ REPORT-BY-INDUSTRY
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-IND-RECORD-END.

       READ-RAC-RECORD.
           READ REPORT-BY-RACE
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-RAC-RECORD-END.

       READ-GEN-RECORD.
           READ REPORT-BY-GENDER
           AT END MOVE 'Y' TO LAST-RECORD
           END-READ.
       READ-GEN-RECORD-END.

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
      *                            Paragraph to format the by-age table.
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
      *                                    Paragraph to show the content
      *                                          of the working storage.
      *
       DISPLAY-WORKING-STORAGE.
           DISPLAY "---- WS Content age -----"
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
           DISPLAY "-------------------------------"

           DISPLAY "---- WS Content ethnicity -----"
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
       DISPLAY-WORKING-STORAGE-END.
