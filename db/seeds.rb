# db/seeds.rb
Product.create([
  { name: "Laptop", product_id: "P001", available_stocks: 50, price_per_unit: 1000.0, tax_percentage: 12.0 },
  { name: "Mouse", product_id: "P002", available_stocks: 200, price_per_unit: 20.0, tax_percentage: 5.0 },
  { name: "Keyboard", product_id: "P003", available_stocks: 100, price_per_unit: 45.0, tax_percentage: 5.0 }
])