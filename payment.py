from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys
from datetime import date


if len(sys.argv) > 1:

    if sys.argv[1] == "admin":
        role = "admin"
        user_id = None
    else:
        role = "user"
        user_id = int(sys.argv[1])

else:
    role = "user"
    user_id = 1

root = Tk()

root.title("Payment")
root.geometry("1000x600")
root.configure(bg="white")

payment_method = StringVar()

# ---------------- Functions ----------------

def fetch_orders():

    con = connect_db()
    cur = con.cursor()

    if role == "admin":

        cur.execute("""
                    SELECT order_id,
                           user_id,
                           total_price,
                           payment_method,
                           order_status
                    FROM Orders
                    """)

    else:

        cur.execute("""
                    SELECT order_id,
                           total_price,
                           order_status
                    FROM Orders
                    WHERE user_id = %s
                    """, (user_id,))

    rows = cur.fetchall()

    payment_table.delete(*payment_table.get_children())

    for row in rows:
        payment_table.insert("", END, values=row)

    con.close()


def back_dashboard():

    root.destroy()

    if role == "admin":

        subprocess.Popen([
            sys.executable,
            "admin.py"
        ])

    else:

        subprocess.Popen([
            sys.executable,
            "user.py",
            str(user_id)
        ])

def make_payment():

    row = payment_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select an Order")
        return

    values = payment_table.item(row)["values"]
    order_id = values[0]

    con = connect_db()
    cur = con.cursor()

    # Get user_id and amount from Orders table
    cur.execute("""
        SELECT user_id, total_price
        FROM Orders
        WHERE order_id=%s
    """, (order_id,))

    order = cur.fetchone()

    if order is None:
        messagebox.showerror("Error", "Order not found")
        con.close()
        return

    user_id = order[0]
    amount = order[1]

    # Insert into Payment
    cur.execute("""
        INSERT INTO Payment
        (order_id,user_id,amount,payment_method,payment_status,payment_date)
        VALUES(%s,%s,%s,%s,'Paid',%s)
    """, (
        order_id,
        user_id,
        amount,
        payment_method.get(),
        date.today()
    ))

    # Update Orders
    cur.execute("""
        UPDATE Orders
        SET payment_method=%s,
            order_status='Paid'
        WHERE order_id=%s
    """, (
        payment_method.get(),
        order_id
    ))

    con.commit()
    con.close()

    fetch_orders()

    messagebox.showinfo("Success", "Payment Successful")
# ---------------- Heading ----------------

Label(
    root,
    text="PAYMENT MANAGEMENT",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X,pady=5)

# ---------------- Payment Method ----------------

if role == "user":

    frame1 = Frame(root, bg="white")
    frame1.pack(pady=10)

    Label(
        frame1,
        text="Payment Method",
        font=("Arial", 12)
    ).grid(row=0, column=0, padx=10)

    method = ttk.Combobox(
        frame1,
        textvariable=payment_method,
        values=[
            "UPI",
            "Credit Card",
            "Debit Card",
            "Cash On Delivery"
        ],
        width=20,
        state="readonly"
    )

    method.grid(row=0, column=1)
    method.current(0)


# ---------------- Buttons ----------------

btn = Frame(root, bg="white")
btn.pack(pady=10)

Button(
    btn,
    text="Refresh",
    bg="green",
    fg="white",
    width=15,
    command=fetch_orders
).grid(row=0, column=0, padx=10)

if role == "user":

    Button(
        btn,
        text="Pay Now",
        bg="purple",
        fg="white",
        width=15,
        command=make_payment
    ).grid(row=0, column=1, padx=10)


Button(
    btn,
    text="Back",
    bg="blue",
    fg="white",
    width=15,
    command=back_dashboard
).grid(row=0, column=2, padx=10)


# ---------------- Table ----------------

frame2 = Frame(root)
frame2.pack(fill=BOTH, expand=True, pady=20)

scroll = Scrollbar(frame2)

if role == "admin":

    payment_table = ttk.Treeview(
        frame2,
        columns=("id", "user", "amount", "method", "status"),
        yscrollcommand=scroll.set
    )

else:

    payment_table = ttk.Treeview(
        frame2,
        columns=("id", "amount", "status"),
        yscrollcommand=scroll.set
    )

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=payment_table.yview)

payment_table.heading("id", text="Order ID")

if role == "admin":
    payment_table.heading("user", text="User ID")

payment_table.heading("amount", text="Amount")

if role == "admin":
    payment_table.heading("method", text="Payment Method")

payment_table.heading("status", text="Status")

payment_table["show"] = "headings"

payment_table["show"] = "headings"

payment_table.column("id", width=100)

if role == "admin":
    payment_table.column("user", width=100)

payment_table.column("amount", width=150)

if role == "admin":
    payment_table.column("method", width=150)

payment_table.column("status", width=150)

payment_table.pack(fill=BOTH, expand=True)



fetch_orders()

root.mainloop()