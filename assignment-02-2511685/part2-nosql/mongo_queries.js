// OP1: insertMany()  insert all 3 documents
db.products.insertMany([
  {
    "product_id": "E001",
    "name": "Smartphone",
    "category": "Electronics",
    "price": 25000,
    "brand": "Samsung",
    "specifications": {
      "warranty_years": 2,
      "voltage": "220V",
      "battery": "5000mAh"
    },
    "features": ["5G", "AMOLED Display", "Fast Charging"]
  },
  {
    "product_id": "C001",
    "name": "T-Shirt",
    "category": "Clothing",
    "price": 799,
    "brand": "Nike",
    "size_options": ["S", "M", "L", "XL"],
    "material": "Cotton",
    "color": "Black",
    "care_instructions": {
      "wash": "Machine wash",
      "dry": "Do not tumble dry"
    }
  },
  {
    "product_id": "G001",
    "name": "Milk",
    "category": "Groceries",
    "price": 60,
    "brand": "Amul",
    "expiry_date": "2026-04-01",
    "weight": "1L",
    "nutrition": {
      "calories": 150,
      "protein": "8g",
      "fat": "7g"
    },
    "storage_instructions": ["Keep refrigerated", "Do not freeze"]
  }
]);

// OP2: find()  retrieve all Electronics products with price > 20000
db.products.find(
  { 
    category: "Electronics",
    price: { $gt: 20000 }
  }
);

// OP3: find()  retrieve all Groceries expiring before 2025-01-01
db.products.find(
  { 
    category: "Groceries",
    expiry_date: { $lt: "2025-01-01" }
  }
);

// OP4: updateOne()  add a "discount_percent" field to a specific product
db.products.updateOne(
  { product_id: "E001" },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex()  create an index on category field
db.products.createIndex({ category: 1 });
