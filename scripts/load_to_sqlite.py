import pandas as pd
import sqlite3

files = {
    "category_translation": "data/category_translation.csv",
    "customers": "data/customers.csv",
    "geolocation": "data/geolocation.csv",
    "order_itmes": "data/order_items.csv",
    "orders": "data/orders.csv",
    "payments": "data/payments.csv",
    "products": "data/products.csv",
    "reviews": "data/reviews.csv",
    "sellers": "data/sellers.csv"
}

conn = sqlite3.connect("database/ecommerce.db")


for file_name, file_path in files.items():
    
    df = pd.read_csv(file_path)

    df.to_sql(file_name,conn,if_exists="replace",index=False)

    print(f"{file_name} loaded successfully")

conn.close()

print("Database created successfully!")
