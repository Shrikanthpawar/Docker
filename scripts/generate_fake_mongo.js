db = db.getSiblingDB("scan_mongo");

db.customers.drop();
db.orders.drop();
db.payments.drop();

for (let i = 1; i <= 1000; i++) {
  db.customers.insertOne({
    customer_id: i,
    name: "User_" + i,
    email: "user" + i + "@example.com",
    phone: "9" + String(i).padStart(9, "0"),
    address: "Address " + i + ", India"
  });

  db.orders.insertOne({
    order_id: i,
    customer_id: i,
    order_date: new Date()
  });

  db.payments.insertOne({
    payment_id: i,
    order_id: i,
    card_number: "4111 1111 1111 " + String(i).padStart(4, "0"),
    amount: 5000
  });
}

print("Fake MongoDB data generated successfully");


//Run it using:

//docker exec -it mongo-scan mongosh /scripts/generate_fake_mongo.js
