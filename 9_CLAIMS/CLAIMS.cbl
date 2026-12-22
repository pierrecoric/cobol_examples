      *-----------------------------------------------------------------
       IDENTIFICATION DIVISION.
      *-----------------------------------------------------------------
       PROGRAM-ID. CLAIMS.
       AUTHOR. PIERRE.
      *
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
      *-----------------------------------------------------------------
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
      *
      *                          The data set containing all the claims.
      *
           SELECT UNEMPLOYMENT-CLAIMS ASSIGN TO ALLUC
           ORGANIZATION IS INDEXED
           ACCESS MODE IS RANDOM
           RECORD KEY IS R-ID
           FILE STATUS IS WS-FS-UC.
      *
      *                                            The output JSON file.
      *
           SELECT REPORT-OUT ASSIGN TO REPOUT
           FILE STATUS IS WS-FS-OUT.
      *
      *-----------------------------------------------------------------
       DATA DIVISION.
      *-----------------------------------------------------------------
       FILE SECTION.
      *
      *                                  The structure of the KSDS data.
      *                             Copy pasted from the UCCMPL program.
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
       FD REPORT-OUT RECORDING MODE V
           RECORD IS VARYING IN SIZE FROM 1 TO 4000
           DEPENDING ON WS-LEN.
       01 REPORT-OUT-LINE         PIC X(4000).

       WORKING-STORAGE SECTION.
      *                                             file status variable
       01  WS-FS-UC                   PIC XX.
       01  WS-FS-OUT                  PIC XX.
       01  WS-LEN                     PIC 9(5).
      *
      *                                           Using national to hold
      *                                        the JSON data in UNICODE.
      *
       01  WS-REPORT-OUT              PIC N(4000) USAGE NATIONAL.
       01  Q-ID                       PIC X(8).
      *-----------------------------------------------------------------
       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *
      *                                                   Open the file.
      *
       OPEN-FILE.
           OPEN INPUT UNEMPLOYMENT-CLAIMS.
      *
      *                    Check that the opening of the file went well.
      *
           IF WS-FS-UC NOT EQUAL "00"
              DISPLAY "Open failed with return code " WS-FS-UC
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF.
       OPEN-FILE-END.
      *
      *
      *
           MOVE SPACES TO Q-ID.
           ACCEPT Q-ID
           DISPLAY "REQUESTED ID: -----" Q-ID "-----"

           MOVE Q-ID TO R-ID
           READ UNEMPLOYMENT-CLAIMS
           EVALUATE WS-FS-UC
              WHEN "00"
                 PERFORM RETURN-DATA
                 PERFORM WRITE-REPORT
              WHEN OTHER
                 DISPLAY "NOTHING FOUND FOR RECORD ID " R-ID
           END-EVALUATE.
      *
      *                                Close the files and stop the run.
      *
       CLOSE-STOP.
           CLOSE UNEMPLOYMENT-CLAIMS
           STOP RUN.
      *
       RETURN-DATA.
           DISPLAY "DATA FOUND FOR RECORD ID " R-ID " ---------"
           DISPLAY "-------------------------------------------"
           DISPLAY "ID: " R-ID
           DISPLAY "DATE: " R-DATE
           DISPLAY "-------------------------------------------"
           DISPLAY "Claims by age ----- "
           DISPLAY "INA: " R-AGE-INA
           DISPLAY "  <= 22: "   R-AGE-CAT-A
           DISPLAY "22 - 24: " R-AGE-CAT-B
           DISPLAY "25 - 34: " R-AGE-CAT-C
           DISPLAY "35 - 44: " R-AGE-CAT-D
           DISPLAY "45 - 54: " R-AGE-CAT-E
           DISPLAY "55 - 59: " R-AGE-CAT-F
           DISPLAY "60 - 64: " R-AGE-CAT-G
           DISPLAY "  >= 65: " R-AGE-CAT-H
           DISPLAY "-------------------------------------------"
           DISPLAY "Claims by ethnicity -----"
           DISPLAY "INA: " R-ETH-INA
           DISPLAY "Hispanic or Latino: " R-ETH-CAT-A
           DISPLAY "not Hispanic or Latino: " R-ETH-CAT-B
           DISPLAY "-------------------------------------------"
           DISPLAY "Claims by industry -----"
           DISPLAY "                                            INA: "
                   R-IND-INA
           DISPLAY "                                Wholesale Trade: "
                   R-IND-CAT-A
           DISPLAY "                     Transportation & Warehouse: "
                   R-IND-CAT-B
           DISPLAY "                                   Construction: "
                   R-IND-CAT-C
           DISPLAY "                            Finance & Insurance: "
                   R-IND-CAT-D
           DISPLAY "                                  Manufacturing: "
                   R-IND-CAT-E
           DISPLAY "           Agriculture/Forestry/Fishing/Hunting: "
                   R-IND-CAT-F
           DISPLAY "                          Public Administration: "
                   R-IND-CAT-G
           DISPLAY "                                      Utilities: "
                   R-IND-CAT-H
           DISPLAY "                   Accomodation & Food Services: "
                   R-IND-CAT-I
           DISPLAY "                                    Information: "
                   R-IND-CAT-J
           DISPLAY "       Professional / Scientific / Tech Service: "
                   R-IND-CAT-K
           DISPLAY "                 Real Estate & Rental & Leasing: "
                   R-IND-CAT-L
           DISPLAY "  Other Services (except Public Administration): "
                   R-IND-CAT-M
           DISPLAY "          Management of Companies & Enterprises: "
                   R-IND-CAT-N
           DISPLAY "                           Educational Services: "
                   R-IND-CAT-O
           DISPLAY "                                         Mining: "
                   R-IND-CAT-P
           DISPLAY "                Health Care & Social Assistance: "
                   R-IND-CAT-Q
           DISPLAY "               Arts, Entertainment & Recreation: "
                   R-IND-CAT-R
           DISPLAY "Admin. & Support / Waste Mgmt. / Remedia. Serv.: "
                   R-IND-CAT-S
           DISPLAY "                                   Retail Trade: "
                   R-IND-CAT-T
           DISPLAY "-------------------------------------------"
           DISPLAY "Claims by race -----"
           DISPLAY "  INA: " R-RAC-INA
           DISPLAY "White: " R-RAC-CAT-A
           DISPLAY "Asian: " R-RAC-CAT-B
           DISPLAY "Black or African American: " R-RAC-CAT-C
           DISPLAY "        American Indian or Alaskan Native: "
                   R-RAC-CAT-D
           DISPLAY "Native Hawaiian or Other Pacific Islander: "
                   R-RAC-CAT-E
           DISPLAY "-------------------------------------------"
           DISPLAY "Claims by gender -----"
           DISPLAY "INA: " R-GEN-INA
           DISPLAY "  F: " R-GEN-F
           DISPLAY "  M: " R-GEN-M.
       RETURN-DATA-END.

       WRITE-REPORT.
           JSON GENERATE WS-REPORT-OUT FROM UC-RECORD
           COUNT IN WS-LEN
      *
      *                                          Defining the JSON file.
      *
           NAME OF UC-RECORD    IS "record"
                   
                   ALL-REC      IS "general-info"
                   R-ID         IS "id"
                   R-DATE       IS "date"

                   AGE-REC      IS "age"
                   R-AGE-INA    IS "ina"
                   R-AGE-CAT-A  IS "cat-a"
                   R-AGE-CAT-B  IS "cat-b"
                   R-AGE-CAT-C  IS "cat-c"
                   R-AGE-CAT-D  IS "cat-d"
                   R-AGE-CAT-E  IS "cat-e"
                   R-AGE-CAT-F  IS "cat-f"
                   R-AGE-CAT-G  IS "cat-g"
                   R-AGE-CAT-H  IS "cat-h"

                   ETH-REC      IS "ethnicity"
                   R-ETH-INA    IS "ina"
                   R-ETH-CAT-A  IS "cat-a"
                   R-ETH-CAT-B  IS "cat-b"

                   IND-REC      IS "industry"
                   R-IND-INA    IS "ina"
                   R-IND-CAT-A  IS "cat-a"
                   R-IND-CAT-B  IS "cat-b"
                   R-IND-CAT-C  IS "cat-c"
                   R-IND-CAT-D  IS "cat-d"
                   R-IND-CAT-E  IS "cat-e"
                   R-IND-CAT-F  IS "cat-f"
                   R-IND-CAT-G  IS "cat-g"
                   R-IND-CAT-H  IS "cat-h"
                   R-IND-CAT-I  IS "cat-i"
                   R-IND-CAT-J  IS "cat-j"
                   R-IND-CAT-K  IS "cat-k"
                   R-IND-CAT-L  IS "cat-l"
                   R-IND-CAT-M  IS "cat-m"
                   R-IND-CAT-N  IS "cat-n"
                   R-IND-CAT-O  IS "cat-o"
                   R-IND-CAT-P  IS "cat-p"
                   R-IND-CAT-Q  IS "cat-q"
                   R-IND-CAT-R  IS "cat-r"
                   R-IND-CAT-S  IS "cat-s"
                   R-IND-CAT-T  IS "cat-t"

                   RAC-REC      IS "race"
                   R-RAC-INA    IS "ina"
                   R-RAC-CAT-A  IS "cat-a"
                   R-RAC-CAT-B  IS "cat-b"
                   R-RAC-CAT-C  IS "cat-c"
                   R-RAC-CAT-D  IS "cat-d"
                   R-RAC-CAT-E  IS "cat-e"

                   GEN-REC      IS "gender"
                   R-GEN-INA    IS "ina"
                   R-GEN-F      IS "female"
                   R-GEN-M      IS "male"
                   
           ON EXCEPTION
              DISPLAY "Error: " JSON-CODE
              MOVE 12 TO RETURN-CODE
              STOP RUN
           NOT ON EXCEPTION
              OPEN OUTPUT REPORT-OUT
      *
      *                                         1047 is the code page to
      *                                 convert UNICODE back into EBCDIC
      *
              MOVE FUNCTION DISPLAY-OF(WS-REPORT-OUT(1:WS-LEN), 1047)
              TO REPORT-OUT-LINE
              WRITE REPORT-OUT-LINE
              CLOSE REPORT-OUT
           END-JSON.
       WRITE-REPORT-END.
