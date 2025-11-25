# Employee Salary SQL Solution

This project demonstrates my SQL skills using a simple **Employee Salary Management** database.

It includes:

- Database schema design in SQL  
- Sample data insertion  
- Queries to answer real business questions  
- A small Python script that connects to the database and runs SQL queries

---

## 🚀 Tech Stack

- SQL (MySQL syntax)  
- Python 3  
- `mysql-connector-python` driver  

---

## 📁 Files Included

| File Name        | Description |
|------------------|-------------|
| `schema.sql`     | Creates database tables (departments, employees) |
| `sample_data.sql`| Inserts sample department and employee records |
| `queries.sql`    | Contains SELECT, JOIN, GROUP BY, aggregate queries |
| `app.py`         | Python program that connects to MySQL and runs queries |
| `requirements.txt` | Python dependency list |

---

## 🛠️ How to Run

### **1. Create the database in MySQL**

```sql
CREATE DATABASE employee_salary_db;
USE employee_salary_db;
