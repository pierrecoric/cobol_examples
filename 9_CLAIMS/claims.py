
import threading
import itertools
import sys
import time
import subprocess
import json
from dotenv import load_dotenv
import os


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




#Fetch the data

#Display the data:
#As text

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
                return
            else:
                return report["id"]
        else:
            print(f'error while cheking the output: {response["stderr"]}')

#---------Check that repout is among the output end------------------------------------------------

main()
