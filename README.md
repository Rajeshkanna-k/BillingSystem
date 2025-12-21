# 🧾 Billing System

A **Ruby on Rails billing application** designed for small retail businesses to generate invoices, calculate taxes, and manage cash balance using denomination logic.

---

## ✨ Features

- **Customer Billing**
  - Enter customer email
  - Generate a clean, printable bill

- **Dynamic Item Addition**
  - Add multiple products dynamically
  - Select product ID and quantity
  - Automatically calculates purchase price

- **Tax Calculation**
  - Tax percentage applied per item
  - Displays:
    - Tax payable per item
    - Total tax amount
    - Net bill amount

- **Cash Denomination Management**
  - Enter cash provided by customer using denominations:
    - 500, 50, 20, 10, 5, 2, 1
  - Calculates total cash received automatically

- **Smart Balance Logic**
  - Calculates balance payable to the customer
  - Suggests exact denominations to return

- **Clean & Professional UI**
  - Simple and user-friendly layout
  - No currency symbols (universal usage)
  - Printable bill format

---


## 🚀 Getting Started

### Prerequisites

- Ruby **3.x**
- Rails **7.x**
- SQLite3 (default database)

---

## 🔧 Installation

### 1️⃣ Clone the repository
```bash
git clone https://github.com/Rajeshkanna-k/BillingSystem.git
cd BillingSystem
```

### 2️⃣ Install dependencies
```bash
bundle install
```

### 3️⃣ Setup the database
```bash
rails db:create
rails db:migrate
rails db:seed
```

### 4️⃣ Start the server
```bash
rails server
```

### 5️⃣ Open in browser
```
http://localhost:3000
```

---

## 🛠 Project Structure

```text
app/
├── controllers/
│   └── bills_controller.rb   # Tax calculation, totals, and balance logic
├── views/
│   └── bills/
│       ├── new.html.erb      # Billing input form
│       └── show.html.erb     # Final bill / receipt view
```

---

## 🧠 Core Logic Highlights

- Item-wise tax calculation
- Total tax aggregation
- Net payable amount rounding
- Cash denomination breakdown for balance return

---

## 📌 Future Enhancements

- PDF invoice download
- Product management (CRUD)
- Authentication (Admin / Cashier)
- GST split (CGST / SGST)
- Configurable denomination settings

---

## 👨‍💻 Author

**Rajeshkanna K**  
Ruby on Rails | Full-Stack Developer  

GitHub: https://github.com/Rajeshkanna-k
