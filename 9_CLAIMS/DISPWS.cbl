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
      
      *
      *                                             Paragraph to display
      *                                                 the merged data.
      *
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
      *
                    DISPLAY "Claims by ethnicity -----"
                    DISPLAY "INA: " R-ETH-INA " |  "
                            "Hispanic or Latino: " R-ETH-CAT-A " |  "
                            "not Hispanic or Latino: "
                            R-ETH-CAT-B " |  "
      *
                    DISPLAY "Claims by industry -----"
                    DISPLAY "INA: " R-IND-INA " |  "
                            "Wholesale Trade: " R-IND-CAT-A " |  "
                            "Transportation & Warehouse: " 
                            R-IND-CAT-B " |  "
                            "Construction: " R-IND-CAT-C " |  "
                            "Finance & Insurance: " R-IND-CAT-D " |  "
                            "Manufacturing: " R-IND-CAT-E " |  "
                            "Agriculture/Forestry/Fishing/Hunting: "
                            R-IND-CAT-F " |  "
                            "Public Administration: " R-IND-CAT-G " |  "
                            "Utilities: " R-IND-CAT-H " |  "
                            "Accomodation & Food Services: " 
                            R-IND-CAT-I " |  "
                            "Information: " R-IND-CAT-J " |  "
                            "Professional / Scientific / Tech Service: "
                            R-IND-CAT-K " |  "
                            "Real Estate & Rental & Leasing: " 
                            R-IND-CAT-L " |  "
                            "Other Services (except Public" 
                            " Administration): " R-IND-CAT-M " |  "
                            "Management of Companies & Enterprises: " 
                            R-IND-CAT-N " |  "
                            "Educational Services: " R-IND-CAT-O " |  "
                            "Mining: " R-IND-CAT-P " |  "
                            "Health Care & Social Assistance: " 
                            R-IND-CAT-Q " |  "
                            "Arts, Entertainment & Recreation: " 
                            R-IND-CAT-R " |  "
                            "Admin. & Support / Waste Mgmt. / " 
                            "Remedia. Serv.: " R-IND-CAT-S " |  "
                            "Retail Trade: " R-IND-CAT-T
      *              
                    DISPLAY "Claims by race -----"
                    DISPLAY "INA: " R-RAC-INA " |  "
                    DISPLAY "White: " R-RAC-CAT-A " |  "
                    DISPLAY "Asian: " R-RAC-CAT-B " |  "
                    DISPLAY "Black or African American: " 
                    R-RAC-CAT-C " |  "
                    DISPLAY "American Indian or Alaskan Native: " 
                    R-RAC-CAT-D " |  "
                    DISPLAY "Native Hawaiian or Other Pacific "
                    "Islander: " R-RAC-CAT-E " |  "
      *             
                    DISPLAY "Claims by gender -----"
                    DISPLAY "INA: " R-GEN-INA " |  "
                            "F: " R-GEN-F " |  "
                            "M: " R-GEN-M
              END-READ
           END-PERFORM
           DISPLAY "Written: " WRITTEN-ENTRIES
           DISPLAY "Re-written: " REWRITTEN-ENTRIES.
       DISPLAY-EVERYTHING-END.