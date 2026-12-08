import json
import os 
from pathlib import Path as path
os.chdir(path(__file__).resolve().parent)
json = input("Enter json name in this directory to prettify: ")
json_ex = path()