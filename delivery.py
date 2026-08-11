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

root.title("Delivery")
root.geometry("1100x650")
root.configure(bg="white")



delivery_status = StringVar()
delivery_partner = StringVar()
tracking_id = StringVar()
delivery_address = StringVar()


def fetch_orders():

    con = connect_db()
    cur = con.cursor()

    if role == "admin":

        cur.execute("""
            SELECT
                order_id,
                user_id,
                total_price,
                order_status
            FROM Orders
            WHERE order_status='Paid'
        """)

    else:

        cur.execute("""
            SELECT
                d.order_id,
                d.delivery_partner,
                d.tracking_id,
                d.delivery_status
            FROM Delivery d
            WHERE d.user_id=%s
        """, (user_id,))

    rows = cur.fetchall()

    delivery_table.delete(*delivery_table.get_children())

    for row in rows:
        delivery_table.insert("", END, values=row)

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


def deliver_order():

    row = delivery_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select an Order")
        return

    data = delivery_table.item(row)
    values = data["values"]

    order_id = values[0]
    user_id = values[1]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        INSERT INTO Delivery
        (order_id, user_id, delivery_address,
         delivery_date, delivery_status,
         delivery_partner, tracking_id)
        VALUES(%s,%s,%s,%s,%s,%s,%s)
    """, (
        order_id,
        user_id,
        delivery_address.get(),
        date.today(),
        delivery_status.get(),
        delivery_partner.get(),
        tracking_id.get()
    ))

    cur.execute("""
        UPDATE Orders
        SET order_status=%s
        WHERE order_id=%s
    """, (
        delivery_status.get(),
        order_id
    ))

    con.commit()
    con.close()

    fetch_orders()

    messagebox.showinfo("Success", "Delivery Updated Successfully")


# ---------------- Heading ----------------

Label(
    root,
    text="DELIVERY MANAGEMENT",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X, pady=5)


# ---------------- Delivery Details ----------------

if role == "admin":

    frame1 = Frame(root, bg="white")
    frame1.pack(pady=10)

    Label(frame1, text="Delivery Status").grid(row=0, column=0, padx=10)

    status = ttk.Combobox(
        frame1,
        textvariable=delivery_status,
        values=["Packed", "Shipped", "Out for Delivery", "Delivered"],
        state="readonly",
        width=18
    )
    status.grid(row=0, column=1)
    status.current(0)

    Label(frame1, text="Delivery Partner").grid(row=0, column=2, padx=10)

    partner = ttk.Combobox(
        frame1,
        textvariable=delivery_partner,
        values=["Delivery", "DTDC", "Blue Dart", "India Post"],
        state="readonly",
        width=18
    )
    partner.grid(row=0, column=3)
    partner.current(0)

    Label(frame1, text="Tracking ID").grid(row=1, column=0, padx=10, pady=10)
    Entry(frame1, textvariable=tracking_id, width=22).grid(row=1, column=1)

    Label(frame1, text="Address").grid(row=1, column=2, padx=10)
    Entry(frame1, textvariable=delivery_address, width=30).grid(row=1, column=3)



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


if role == "admin":

    Button(
        btn,
        text="Deliver",
        bg="orange",
        fg="white",
        width=15,
        command=deliver_order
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

    delivery_table = ttk.Treeview(
        frame2,
        columns=("id","user","amount","status"),
        yscrollcommand=scroll.set
    )

else:

    delivery_table = ttk.Treeview(
        frame2,
        columns=("id","partner","tracking","status"),
        yscrollcommand=scroll.set
    )

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=delivery_table.yview)

delivery_table.heading("id", text="Order ID")

if role == "admin":

    delivery_table.heading("user", text="User ID")
    delivery_table.heading("amount", text="Amount")

else:

    delivery_table.heading("partner", text="Delivery Partner")
    delivery_table.heading("tracking", text="Tracking ID")

delivery_table.heading("status", text="Delivery Status")

delivery_table["show"] = "headings"

delivery_table.column("id", width=100)

if role == "admin":

    delivery_table.column("user", width=100)
    delivery_table.column("amount", width=150)

else:

    delivery_table.column("partner", width=180)
    delivery_table.column("tracking", width=180)

delivery_table.column("status", width=180)

delivery_table.pack(fill=BOTH, expand=True)


fetch_orders()

root.mainloop()