import mysql.connector
from mysql.connector import Error

def create_db_connect(gost_name, user_name, user_passward, db_name):
    connection = None
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="sonali@05",
            database = db_name)
        print("MySql database connection successfull")
    except Error as err:
        print(f"Error: '{err}'")
    return connection