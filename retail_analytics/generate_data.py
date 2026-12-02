
import pandas as pd
from faker import Faker
import random
from pathlib import Path

# Initialisation
fake = Faker("fr_FR")
random.seed(42)
Faker.seed(42)

# Dossier de destination
DATA_DIR = Path("data")
DATA_DIR.mkdir(exist_ok=True)

# 1. Table des clients
customers = []

for i in range(1, 501):
    customers.append({
        "customer_id": i,
        "customer_name": fake.name(),
        "city": fake.city(),
        "country": "France",
        "customer_segment": random.choice(["Particulier", "Professionnel"]),
        "registration_date": fake.date_between(
            start_date="-3y", end_date="today"
        )
    })

customers_df = pd.DataFrame(customers)

# 2. Table des produits
products = []

categories = ["Informatique", "Maison", "Mode", "Sport", "Beauté"]

for i in range(1, 51):
    products.append({
        "product_id": i,
        "product_name": fake.word().capitalize(),
        "category": random.choice(categories),
        "unit_price": round(random.uniform(10, 500), 2),
        "unit_cost": round(random.uniform(5, 250), 2)
    })

products_df = pd.DataFrame(products)

# 3. Table des commandes
orders = []

for i in range(1, 2001):
    orders.append({
        "order_id": i,
        "customer_id": random.randint(1, 500),
        "order_date": fake.date_between(
            start_date="-2y", end_date="today"
        ),
        "order_status": random.choice(
            ["Livrée", "En cours", "Annulée"]
        ),
        "payment_method": random.choice(
            ["Carte bancaire", "PayPal", "Virement"]
        )
    })

orders_df = pd.DataFrame(orders)

# 4. Table des lignes de commande
order_lines = []

for i in range(1, 4001):
    product = random.choice(products)
    quantity = random.randint(1, 5)

    order_lines.append({
        "order_line_id": i,
        "order_id": random.randint(1, 2000),
        "product_id": product["product_id"],
        "quantity": quantity,
        "unit_price": product["unit_price"],
        "total_amount": round(quantity * product["unit_price"], 2)
    })

order_lines_df = pd.DataFrame(order_lines)

# Export des fichiers CSV
customers_df.to_csv(DATA_DIR / "customers.csv", index=False)
products_df.to_csv(DATA_DIR / "products.csv", index=False)
orders_df.to_csv(DATA_DIR / "orders.csv", index=False)
order_lines_df.to_csv(DATA_DIR / "order_lines.csv", index=False)

print("Données générées avec succès !")
print(f"Clients : {len(customers_df)}")
print(f"Produits : {len(products_df)}")
print(f"Commandes : {len(orders_df)}")
print(f"Lignes de commande : {len(order_lines_df)}")
