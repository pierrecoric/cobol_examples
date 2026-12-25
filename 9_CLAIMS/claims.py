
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
print(user)
json_source = "output.json"

def main():
    #Prompt user for ID
    print("Unemployment claims database")
    print("Enter your record ID:")
    id = input()

    print(f"Fetching data for {id}")
    with Spinner("fetching data"):
        result = subprocess.run(["zowe", "zos-jobs", "submit", "data-set", f'{user}.JCL(CLAIMSQ)', "--js", f'RECID={id}', "--wfo", "--rfj"], capture_output=True)
        print(result)
    


main()
