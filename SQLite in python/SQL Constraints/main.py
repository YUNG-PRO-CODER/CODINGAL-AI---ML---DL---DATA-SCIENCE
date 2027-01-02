import sqlite3
import pandas as pd

conn = sqlite3.connect('cities.db')

conn.execute("DROP TABLE IF EXISTS City;")

conn.execute("""

CREATE TABLE City (
City_Id INTEGER PRIMARY KEY,
City_Name TEXT NOT NULL UNIQUE,
Country TEXT NOT NULL,
Population INTEGER,
Is_Capital TEXT DEFAULT 'No'
);

""")

conn.commit()
print("Table created successfully!")

#conn.execute("INSERT INTO City VALUES (1, 'Tokyo', 'Japan', 13960000, 'Yes');")
#conn.execute("INSERT INTO City VALUES (2, 'Nairobi', 'Kenya', 4397000, 'Yes');")
#conn.execute("INSERT INTO City VALUES (3, 'Mumbai', 'India', 20667656, 'No');")
#conn.execute("INSERT INTO City VALUES (4, 'Sao Paulo', 'Brazil', 12325232, 'No');")
#conn.execute("INSERT INTO City VALUES (5, 'London', 'UK', 9541000, 'Yes');")
#conn.execute("INSERT INTO City (City_Id, City_Name, Country) VALUES (6, 'Sydney', 'Australia');")

conn.execute("""INSERT INTO City (City_Id, City_Name, Country, Population, Is_Capital) VALUES
                                  (1, 'Tokyo', 'Japan', 13960000, 'Yes'),
                                  (2, 'Nairobi', 'Kenya', 4397000, 'Yes'),
                                  (3, 'Mumbai', 'India', 20667656, 'No'),
                                  (4, 'Sao Paulo', 'Brazil', 12325232, 'No'),
                                  (5, 'London', 'UK', 9541000, 'Yes');""")

conn.execute("""INSERT INTO City (City_Id, City_Name, Country) VALUES
                                 (6, 'Sydney', 'Australia');""")

conn.commit()

print("Rows inserted successfully!")
cities = pd.read_sql("SELECT * FROM City;", conn)

print(f"{cities} \n \t")


try:
    
    print("Primary Key")
    print("===========")
    
    conn.execute("""INSERT INTO City VALUES
                    (3, 'Mumbai', 'India', 20667656, 'No')""")
    
    conn.commit()
        
except Exception as e:
    conn.rollback()
    print("Rejected Key:", e)
    print("We cannot duplicate \n \t ")
    
try:
    
    conn.execute("""INSERT INTO City VALUES
                    (4, 'Sao Paulo', '', 12325232, 'No') \n \t""")
    
    conn.execute()
    
except Exception as e:
    conn.rollback()
    print("Rejected key", e)
    print("We cannot leave the row empty/null \n \t")
    
try:
    conn.execute("""INSERT INTO City VALUES
                    (1, 'Tokyo', 'Japan', 13960000, 'Yes')""")
    conn.commit()
except Exception as e:
    conn.rollback()
    print("Rejected Key", e)      
    print("We cannot add beacuse it's already occqupied \n \t")
    
sydney = pd.read_sql("""SELECT City_Name, Is_Capital
    FROM City WHERE City_Name == 'Sydney';""", conn)
print(f"{sydney} \n \t")

missing = pd.read_sql("""SELECT City_Name FROM City
    WHERE Population IS NULL;""", conn)
print(f"{missing} \n \t")

has_data = pd.read_sql("""SELECT City_Name, Population FROM City
    WHERE Population IS NOT NULL;""", conn)
print(f"{has_data} \n \t")