import json
import os 
from pathlib import Path as path
os.chdir(path(__file__).resolve().parent)
json = input("Enter json name in this directory to prettify: ")
json_ex = path(json)
if json_ex.is_file() and json_ex.exists():
    with open(json_ex,"w") as f:
        