
import threading
import itertools
import sys
import time
import subprocess
import json
from dotenv import load_dotenv
import os
from datetime import datetime
import matplotlib.pyplot as plt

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

    #Check that the job could complete.
    if job_id != 12:
        print(f'completed job {job_id}')
        spoolfile = check_spoolfile(job_id)
        #Check that we get something out of the job (i.e. the json file contained in dd REPOUT)
        if spoolfile != None:
            record = get_json(job_id, spoolfile)
            textual_output(record)
            pie_charts(record, record_id)
        else:
            print(f'report not present for {record_id}')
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

    #populating different dictionaries using the data from the report.

    age = {}
    for key, value in r["age"].items():
        age[key] = int(value)
    age_total = sum(age.values())

    ethnicity = {}
    for key, value in r["ethnicity"].items():
        ethnicity[key] = int(value)
    ethnicity_total = sum(ethnicity.values())

    industry = {}
    for key, value in r["industry"].items():
        industry[key] = int(value)
    industry_total = sum(industry.values())

    race = {}
    for key, value in r["race"].items():
        race[key] = int(value)
    race_total = sum(race.values())
    
    gender = {}
    for key, value in r["gender"].items():
        gender[key] = int(value)
    gender_total = sum(gender.values())

    #outputing the results

    print(f'report for id {id}')
    print(f'date: {date}')
    print("--------------------------------------------------")
    print("AGE")
    for key, label in LABELS["age"].items():
        print(f'{label}: {age[key]}')
    print(f'total: {age_total}')
    print("--------------------------------------------------")
    print("ETHNICITY")
    for key, label in LABELS["ethnicity"].items():
        print(f'{label}: {ethnicity[key]}')
    print(f'total: {ethnicity_total}')
    print("--------------------------------------------------")
    print("INDUSTRY")
    for key, label in LABELS["industry"].items():
        print(f'{label}: {industry[key]}')
    print(f'total: {industry_total}')
    print("--------------------------------------------------")
    print("RACE")
    for key, label in LABELS["race"].items():
        print(f'{label}: {race[key]}')
    print(f'total: {race_total}')
    print("--------------------------------------------------")
    print("GENDER")
    for key, label in LABELS["gender"].items():
        print(f'{label}: {gender[key]}')
    print(f'total: {gender_total}')    
#---------Textual output end-----------------------------------------------------------------------

#---------pie charts-------------------------------------------------------------------------------
def pie_charts(r, i):
    directory = f'9_CLAIMS/charts/{i}'
    subprocess.run(["mkdir", directory])
    for section, labels in LABELS.items():
        values = [int(r[section][key]) for key in labels]
        total = sum(values)
        if total == 0:
            continue

        legend = [f"{name}: {v / total:.1%}" for name, v in zip(labels.values(), values)]

        fig, ax = plt.subplots(figsize=(11, 7))
        wedges, _ = ax.pie(values, colors=plt.cm.tab20.colors, startangle=90)
        ax.legend(wedges, legend, loc="center left", bbox_to_anchor=(1, 0.5))
        ax.set_title(section.title())
        fig.tight_layout()
        fig.savefig(f'{directory}/{section}.png', dpi=150, bbox_inches="tight")
        plt.close(fig)
#---------pie charts end---------------------------------------------------------------------------
main()
