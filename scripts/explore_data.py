import pandas as pd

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

for table_name, file_path in files.items():

    print("\n" + "=" * 60)
    print(f"TABLE: {table_name}")

    df = pd.read_csv(file_path)

    print(f"Rows: {df.shape[0]}")
    print(f"Columns: {df.shape[1]}")

    print(f"\nColumns:")
    print(df.columns.tolist())

    print("\nMissing values:")
    print(df.isnull().sum())