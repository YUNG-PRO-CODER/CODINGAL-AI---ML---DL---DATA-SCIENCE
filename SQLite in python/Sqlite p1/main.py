import sqlite3
import pandas as pd

database = 'prog.sqlite'
conn = sqlite3.connect(database)
print("Sucessfully connected")

table = pd.read_sql("""SELECT * FROM sqlite_master WHERE type='table' """, conn)
table

