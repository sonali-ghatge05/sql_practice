import mysql.connector
from mysql.connector import Error

def create_db_connect(host_name, user_name, user_password, db_name):
    connection = None
    try:
        connection = mysql.connector.connect(
            host=host_name,
            user=user_name,
            password=user_password,
            database=db_name
        )
        print("MySQL database connection successful")
    except Error as err:
        print(f"Error: '{err}'")
    return connection

# Connect to your database
pw = "sonali@05"
db = "college"
connection = create_db_connect("localhost", "root", pw, db)

# Create Orders table
cursor = connection.cursor()
create_orders_table = """
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    order_date DATE
);
"""
cursor.execute(create_orders_table)
print("Orders table created successfully!")

cursor.close()
connection.close()
