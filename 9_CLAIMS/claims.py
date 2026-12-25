
import threading
import itertools
import sys
import time
import subprocess
import json
from dotenv import load_dotenv
import os
from datetime import datetime

LABELS = {
    "age": {
        "ina": "INA", "cat-a": "Under 22", "cat-b": "22-24", "cat-c": "25-34",
        "cat-d": "35-44", "cat-e": "45-54", "cat-f": "55-59",
        "cat-g": "60-64", "cat-h": "65+",
    },
    "ethnicity": {
        "ina": "INA", "cat-a": "Hispanic or Latino",
        "cat-b": "Not Hispanic or Latino",
    },
    "industry": {
        "ina": "INA", "cat-a": "Wholesale Trade",
        "cat-b": "Transportation & Warehouse", "cat-c": "Construction",
        "cat-d": "Finance & Insurance", "cat-e": "Manufacturing",
        "cat-f": "Agriculture, Forestry, Fishing, Hunting",
        "cat-g": "Public Administration", "cat-h": "Utilities",
        "cat-i": "Accommodation & Food Services", "cat-j": "Information",
        "cat-k": "Professional, Scientific, Tech Services",
        "cat-l": "Real Estate, Rental, Leasing",
        "cat-m": "Other Services", "cat-n": "Management of Companies",
        "cat-o": "Educational Services", "cat-p": "Mining",
        "cat-q": "Health Care & Social Assistance",
        "cat-r": "Arts, Entertainment, Recreation",
        "cat-s": "Admin, Support, Waste Management",
        "cat-t": "Retail Trade",
    },
    "race": {
        "ina": "INA", "cat-a": "White", "cat-b": "Asian",
        "cat-c": "Black or African American",
        "cat-d": "American Indian or Alaska Native",
        "cat-e": "Native Hawaiian or Pacific Islander",
    },
    "gender": {"ina": "INA", "female": "Female", "male": "Male"},
}

#---------The Spinner------------------------------------------------------------------------------
class Spinner:
    def __init__(self, message="Working"):
        self.message = message
        self._stop = threading.Event()
        self._thread = threading.Thread(target=self._spin, daemon=True)

    def _spin(self):
        for frame in itertools.cycle(".*oO080Oo*."):
            if self._stop.is_set():
                break
            sys.stdout.write(f"\r{frame} {self.message}")
            sys.stdout.flush()
            time.sleep(0.1)
        # Erase the spinner line
        sys.stdout.write("\r" + " " * (len(self.message) + 3) + "\r")
        sys.stdout.flush()

    def __enter__(self):
        self._thread.start()
        return self

    def __exit__(self, *args):
        self._stop.set()
        self._thread.join()
#---------The Spinner end--------------------------------------------------------------------------

#Show pie charts per categories

load_dotenv()
user = os.getenv("ZOWE_USER")
json_source = "output.json"

#---------Main function----------------------------------------------------------------------------
def main():
    #Prompt user for ID
    print("Unemployment claims database")
    print("Enter your record ID:")
    record_id = input()
    #This step runs the job and return the job id.
    job_id = run_and_get_jobid(record_id)
    if job_id != 12:
        print(f'completed job {job_id}')
        spoolfile = check_spoolfile(job_id)
        if spoolfile != None:
            print(spoolfile)
            record = get_json(job_id, spoolfile)
            textual_output(record)
        else:
            print(f'report not present for {record_id}')
        #Check the spoofiles. 104 is the one that contains the json.
    else:
        print("job could not complete")
        return
#---------Main function end------------------------------------------------------------------------

#---------Run the job and get the jobid------------------------------------------------------------
def run_and_get_jobid(i):
    with Spinner(f'Fetching data for {i} '):
        result = subprocess.run(["zowe", "zos-jobs", "submit", "data-set", f'{user}.JCL(CLAIMSQ)', "--js", f'RECID={i}', "--wfo", "--rfj"], capture_output=True)
        response = json.loads(result.stdout)
        if response["success"]:
            job = response["data"]
            jobid = job["jobid"]
            return jobid            
        else:
            print(f'error while running the program: {response["stderr"]}')
            return 12
#---------Run the job and get the jobid end--------------------------------------------------------

#---------Check that repout is among the output----------------------------------------------------
def check_spoolfile(j):
    with Spinner(f'Checking output of job {j} '):
        result = subprocess.run(["zowe", "zos-jobs", "list", "spool-files-by-jobid", j, "--rfj"], capture_output=True)
        response = json.loads(result.stdout)
        if response["success"]:
            spool_files = response["data"]
            report = None
            for f in spool_files:
                if f["ddname"] == "REPOUT":
                    report = f
                    break
            if report == None:
                return None
            else:
                return report["id"]
        else:
            print(f'error while cheking the output: {response["stderr"]}')
#---------Check that repout is among the output end------------------------------------------------

#---------Get the json output----------------------------------------------------------------------
def get_json(j, s):
    with Spinner(f'Getting the data of job {j}, spool file {s}'):
        result = subprocess.run(["zowe", "zos-jobs", "view", "spool-file-by-id", j, str(s)], capture_output=True)
        response = json.loads(result.stdout)
        return response["record"]
#---------Get the json output end------------------------------------------------------------------

#---------Textual output---------------------------------------------------------------------------
def textual_output(r):
    id = r["general-info"]["id"]
    date = datetime.strptime(r["general-info"]["date"], "%d%m%Y").date()

    age_ina = int(r["age"]["ina"])
    age_cat_a = int(r["age"]["cat-a"])
    age_cat_b = int(r["age"]["cat-b"])
    age_cat_c = int(r["age"]["cat-c"])
    age_cat_d = int(r["age"]["cat-d"])
    age_cat_e = int(r["age"]["cat-e"])
    age_cat_f = int(r["age"]["cat-f"])
    age_cat_g = int(r["age"]["cat-g"])
    age_cat_h = int(r["age"]["cat-h"])
    age_total = age_ina + age_cat_a + age_cat_b + age_cat_c + age_cat_d + age_cat_e + age_cat_f + age_cat_g + age_cat_h

    ethnicity_ina = int(r["ethnicity"]["ina"])
    ethnicity_cat_a = int(r["ethnicity"]["cat-a"])
    ethnicity_cat_b = int(r["ethnicity"]["cat-b"])
    ethnicity_total = ethnicity_ina + ethnicity_cat_a + ethnicity_cat_b

    industry_ina = int(r["industry"]["ina"])
    industry_cat_a = int(r["industry"]["cat-a"])
    industry_cat_b = int(r["industry"]["cat-b"])
    industry_cat_c = int(r["industry"]["cat-c"])
    industry_cat_d = int(r["industry"]["cat-d"])
    industry_cat_e = int(r["industry"]["cat-e"])
    industry_cat_f = int(r["industry"]["cat-f"])
    industry_cat_g = int(r["industry"]["cat-g"])
    industry_cat_h = int(r["industry"]["cat-h"])
    industry_cat_i = int(r["industry"]["cat-i"])
    industry_cat_j = int(r["industry"]["cat-j"])
    industry_cat_k = int(r["industry"]["cat-k"])
    industry_cat_l = int(r["industry"]["cat-l"])
    industry_cat_m = int(r["industry"]["cat-m"])
    industry_cat_n = int(r["industry"]["cat-n"])
    industry_cat_o = int(r["industry"]["cat-o"])
    industry_cat_p = int(r["industry"]["cat-p"])
    industry_cat_q = int(r["industry"]["cat-q"])
    industry_cat_r = int(r["industry"]["cat-r"])
    industry_cat_s = int(r["industry"]["cat-s"])
    industry_cat_t = int(r["industry"]["cat-t"])
    industry_total = industry_ina + industry_cat_a + industry_cat_b + industry_cat_c + industry_cat_d + industry_cat_e + industry_cat_f + industry_cat_g + industry_cat_h + industry_cat_i + industry_cat_j + industry_cat_k + industry_cat_l + industry_cat_m + industry_cat_n + industry_cat_o + industry_cat_p + industry_cat_q + industry_cat_r + industry_cat_s + industry_cat_t

    race_ina = int(r["race"]["ina"])
    race_cat_a = int(r["race"]["cat-a"])
    race_cat_b = int(r["race"]["cat-b"])
    race_cat_c = int(r["race"]["cat-c"])
    race_cat_d = int(r["race"]["cat-d"])
    race_cat_e = int(r["race"]["cat-e"])
    race_total = race_ina + race_cat_a + race_cat_b + race_cat_c + race_cat_d + race_cat_e

    gender_ina = int(r["gender"]["ina"])
    gender_f = int(r["gender"]["female"])
    gender_m = int(r["gender"]["male"])
    gender_total = gender_ina + gender_f + gender_m 

    print(r)

    print(f'report for id {id}')
    print(f'date: {date}')
    print("--------------------------------------------------")
    print("AGE")
    print(f'INA: {age_ina}')
    print(f'less then 22: {age_cat_a}')
    print(f'22 - 24: {age_cat_b}')
    print(f'25 - 34: {age_cat_c}')
    print(f'35 - 44: {age_cat_d}')
    print(f'45 - 54: {age_cat_e}')
    print(f'55 - 59: {age_cat_f}')
    print(f'60 - 64: {age_cat_g}')
    print(f'greater than 65: {age_cat_h}')
    print(f'total: {age_total}')
    print("--------------------------------------------------")
    print("ETHNICITY")
    print(f'INA: {ethnicity_ina}')
    print(f'Hispanic or Latino: {ethnicity_cat_a}')
    print(f'not Hispanic or Latino: {ethnicity_cat_b}')
    print(f'total: {ethnicity_total}')
    print("--------------------------------------------------")
    print("INDUSTRY")
    print(f'INA: {industry_ina}')
    print(f'Wholesale Trade: {industry_cat_a}')
    print(f'Transportation & Warehouse: {industry_cat_b}')
    print(f'Construction: {industry_cat_c}')
    print(f'Finance & Insurance: {industry_cat_d}')
    print(f'Manufacturing: {industry_cat_e}')
    print(f'Agriculture / Forestry / Fishing / Hunting: {industry_cat_f}')
    print(f'Public Administration: {industry_cat_g}')
    print(f'Utilities: {industry_cat_h}')
    print(f'Accomodation & Food Services: {industry_cat_i}')
    print(f'Information: {industry_cat_j}')
    print(f'Professional / Scientific / Tech Service: {industry_cat_k}')
    print(f'Real Estate & Rental & Leasing: {industry_cat_l}')
    print(f'Other Services (except Public Administration): {industry_cat_m}')
    print(f'Management of Companies & Enterprises: {industry_cat_n}')
    print(f'Educational Services: {industry_cat_o}')
    print(f'Mining: {industry_cat_p}')
    print(f'Health Care & Social Assistance: {industry_cat_q}')
    print(f'Arts, Entertainment & Recreation: {industry_cat_r}')
    print(f'Admin. & Support / Waste Mgmt. / Remedia. Serv.: {industry_cat_s}')
    print(f'Retail Trade: {industry_cat_t}')
    print(f'total: {industry_total}')
    print("--------------------------------------------------")
    print("RACE")
    print(f'INA: {race_ina}')
    print(f'White: {race_cat_a}')
    print(f'Asian: {race_cat_b}')
    print(f'Black or African American: {race_cat_c}')
    print(f'American Indian or Alaskan Native: {race_cat_d}')
    print(f'Native Hawaiian or Other Pacific Islander: {race_cat_e}')
    print(f'total: {race_total}')
    print("--------------------------------------------------")
    print("GENDER")
    print(f'INA: {gender_ina}')
    print(f'female: {gender_f}')
    print(f'male: {gender_m}')
    print(f'total: {gender_total}')    
#---------Textual output end-----------------------------------------------------------------------
main()
