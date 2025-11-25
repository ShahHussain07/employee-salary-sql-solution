import mysql.connector

def get_connection():
    # Update these values with your local MySQL credentials if needed
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="your_password",
        database="employee_salary_db"
    )

def print_all_employees(cursor):
    query = """
    SELECT e.emp_id,
           e.emp_name,
           e.designation,
           d.dept_name,
           e.base_salary,
           e.bonus
    FROM employees e
    JOIN departments d ON e.dept_id = d.dept_id;
    """
    cursor.execute(query)
    rows = cursor.fetchall()
    print("\nAll Employees:")
    for row in rows:
        print(row)

def print_avg_salary_by_department(cursor):
    query = """
    SELECT d.dept_name,
           AVG(e.base_salary + e.bonus) AS avg_total_salary
    FROM employees e
    JOIN departments d ON e.dept_id = d.dept_id
    GROUP BY d.dept_name;
    """
    cursor.execute(query)
    rows = cursor.fetchall()
    print("\nAverage Total Salary by Department:")
    for dept_name, avg_salary in rows:
        print(f"{dept_name}: {avg_salary:.2f}")

def print_highest_paid_employee(cursor):
    query = """
    SELECT emp_id,
           emp_name,
           (base_salary + bonus) AS total_salary
    FROM employees
    ORDER BY total_salary DESC
    LIMIT 1;
    """
    cursor.execute(query)
    row = cursor.fetchone()
    if row:
        emp_id, emp_name, total_salary = row
        print("\nHighest Paid Employee:")
        print(f"ID: {emp_id}, Name: {emp_name}, Total Salary: {total_salary:.2f}")

def main():
    conn = get_connection()
    cursor = conn.cursor()

    print_all_employees(cursor)
    print_avg_salary_by_department(cursor)
    print_highest_paid_employee(cursor)

    cursor.close()
    conn.close()

if __name__ == "__main__":
    main()
