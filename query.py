import mysql.connector
from mysql.connector import Error

def excute_query(connection, query):
    cursor = connection.cursor()
    try:
        cursor.execute(query)
        connection.commit()
        print("Query was successful")
    except:
        print(f"Error: '{err}'")