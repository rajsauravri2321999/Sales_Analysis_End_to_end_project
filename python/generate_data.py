"""Generates the synthetic sales dataset used in this project (seed=42).
Usage: python generate_data.py [output_dir]
"""
import sys, os, random
import numpy as np, pandas as pd
from datetime import datetime, timedelta

random.seed(42); np.random.seed(42)
out = sys.argv[1] if len(sys.argv) > 1 else "../data"
os.makedirs(out, exist_ok=True)

n_cust = 200
cities = {"Mumbai":"West","Delhi":"North","Bengaluru":"South","Chennai":"South","Kolkata":"East",
          "Pune":"West","Hyderabad":"South","Jaipur":"North","Ahmedabad":"West","Lucknow":"North"}
segments = ["Consumer","Corporate","Small Business"]
first = ["Aarav","Vivaan","Aditya","Diya","Ananya","Isha","Rohan","Kabir","Meera","Sanya",
         "Arjun","Neha","Rahul","Priya","Karan","Pooja","Vikram","Anjali","Rajat","Sneha"]
last = ["Sharma","Verma","Gupta","Iyer","Reddy","Patel","Singh","Das","Nair","Mehta"]

cust = []
for i in range(1, n_cust + 1):
    city = random.choice(list(cities))
    cust.append({"customer_id": i,
                 "customer_name": f"{random.choice(first)} {random.choice(last)}",
                 "segment": random.choices(segments, [0.55, 0.25, 0.20])[0],
                 "city": city, "region": cities[city],
                 "signup_date": (datetime(2022,1,1) + timedelta(days=random.randint(0,900))).date()})
customers = pd.DataFrame(cust)

prods = [("Laptop Pro 15","Electronics",65000,48000),("Laptop Air 13","Electronics",52000,39000),
("Smartphone X","Electronics",30000,22000),("Smartphone Lite","Electronics",15000,11000),
("Wireless Earbuds","Electronics",4000,2200),("Smartwatch","Electronics",9000,6000),
("Office Chair","Furniture",8500,5500),("Standing Desk","Furniture",18000,12000),
("Bookshelf","Furniture",6500,4200),("Sofa Set","Furniture",32000,22000),
("Notebook Pack","Stationery",350,180),("Pen Set","Stationery",250,110),
("Desk Organizer","Stationery",700,380),("Printer Paper Ream","Stationery",450,300),
("Whiteboard","Stationery",1800,1100),("Running Shoes","Apparel",3500,1800),
("Formal Shirt","Apparel",1800,900),("Jacket","Apparel",4500,2400),
("Backpack","Accessories",2200,1100),("Water Bottle","Accessories",600,250)]
products = pd.DataFrame([{"product_id": i+1, "product_name": p[0], "category": p[1],
                          "unit_price": p[2], "unit_cost": p[3]} for i, p in enumerate(prods)])

n_orders = 3000
start = datetime(2024, 1, 1)
orders = []
for oid in range(1, n_orders + 1):
    d = start + timedelta(days=int(np.random.beta(2, 1.6) * 680))
    if random.random() < 0.15 and d.month not in (10, 11):   # festive-season boost
        d = datetime(d.year, random.choice([10, 11]), random.randint(1, 28))
    orders.append({"order_id": oid, "customer_id": random.randint(1, n_cust), "order_date": d.date(),
                   "ship_mode": random.choices(["Standard","Express","Same Day"], [0.6,0.3,0.1])[0],
                   "payment_method": random.choices(["UPI","Credit Card","Debit Card","Net Banking","COD"],
                                                    [0.4,0.25,0.15,0.1,0.1])[0],
                   "order_status": random.choices(["Delivered","Returned","Cancelled"], [0.88,0.07,0.05])[0]})
orders = pd.DataFrame(orders)

items, iid = [], 1
for oid in orders.order_id:
    for _ in range(random.choices([1,2,3,4], [0.5,0.3,0.15,0.05])[0]):
        p = products.sample(1, weights=1/np.sqrt(products.unit_price)).iloc[0]
        items.append({"order_item_id": iid, "order_id": oid, "product_id": int(p.product_id),
                      "quantity": random.choices([1,2,3,4,5], [0.6,0.2,0.1,0.06,0.04])[0],
                      "discount_pct": random.choices([0,5,10,15,20], [0.5,0.2,0.15,0.1,0.05])[0]})
        iid += 1
order_items = pd.DataFrame(items)

for name, df in [("customers",customers),("products",products),("orders",orders),("order_items",order_items)]:
    df.to_csv(f"{out}/{name}.csv", index=False)
    print(name, df.shape)
