from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys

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
root.title("Orders")
root.geometry("1000x600")
root.configure(bg="white")

# ---------------- Functions ----------------

def fetch_orders():

    con = connect_db()
    cur = con.cursor()

    if role == "admin":

        cur.execute("""
                    SELECT o.order_id,
                           u.username,
                           p.product_name,
                           o.quantity,
                           o.order_date,
                           o.order_status
                    FROM Orders o
                             JOIN Product_List p
                                  ON o.product_id = p.product_id
                             JOIN User_Registration u
                                  ON o.user_id = u.user_id
                    """)

    else:

        cur.execute("""
                    SELECT o.order_id,
                           p.product_name,
                           o.quantity,
                           o.order_date,
                           o.order_status
                    FROM Orders o
                             JOIN Product_List p
                                  ON o.product_id = p.product_id
                    WHERE o.user_id = %s
                    """, (user_id,))

    rows = cur.fetchall()

    order_table.delete(*order_table.get_children())

    for row in rows:
        order_table.insert("", END, values=row)

    con.close()


def cancel_order():

    row = order_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select Order")
        return

    data = order_table.item(row)
    values = data["values"]

    order_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                SELECT order_status
                FROM Orders
                WHERE order_id = %s
                """, (order_id,))

    status = cur.fetchone()[0]

    if status == "Delivered":
        messagebox.showerror(
            "Error",
            "Delivered order cannot be cancelled"
        )
        con.close()
        return

    cur.execute("""
        UPDATE Orders
        SET order_status='Cancelled'
        WHERE order_id=%s
    """, (order_id,))

    con.commit()
    con.close()

    fetch_orders()

    messagebox.showinfo("Success", "Order Cancelled")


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


# ---------------- Heading ----------------

Label(
    root,
    text="ORDER MANAGEMENT",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X)

# ---------------- Buttons ----------------

btn = Frame(root)
btn.pack(pady=10)

Button(
    btn,
    text="Refresh",
    bg="green",
    fg="white",
    command=fetch_orders
).grid(row=0,column=0,padx=10)

Button(
    btn,
    text="Cancel Order",
    bg="red",
    fg="white",
    command=cancel_order
).grid(row=0,column=1,padx=10)

Button(
    btn,
    text="Back",
    bg="blue",
    fg="white",
    command=back_dashboard
).grid(row=0,column=2,padx=10)

# ---------------- Table ----------------

frame = Frame(root)
frame.pack(fill=BOTH, expand=True)

scroll = Scrollbar(frame)

if role == "admin":

    order_table = ttk.Treeview(
        frame,
        columns=("id","user","product","qty","date","status"),
        yscrollcommand=scroll.set
    )

else:

    order_table = ttk.Treeview(
        frame,
        columns=("id","product","qty","date","status"),
        yscrollcommand=scroll.set
    )



scroll.pack(side=RIGHT,fill=Y)
scroll.config(command=order_table.yview)

order_table.heading("id", text="Order ID")

if role == "admin":
    order_table.heading("user", text="Username")

order_table.heading("product", text="Product")
order_table.heading("qty", text="Quantity")
order_table.heading("date", text="Order Date")
order_table.heading("status", text="Status")


order_table["show"]="headings"

order_table.column("id", width=80)

if role == "admin":
    order_table.column("user", width=150)

order_table.column("product", width=220)
order_table.column("qty", width=100)
order_table.column("date", width=150)
order_table.column("status", width=120)


order_table.pack(fill=BOTH,expand=True)

fetch_orders()

root.mainloop()