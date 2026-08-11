from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys

if len(sys.argv) > 1:
    user_id = int(sys.argv[1])
else:
    user_id = 1

root = Tk()
root.title("Shopping Cart")
root.geometry("900x600")
root.configure(bg="white")


quantity = StringVar()


# ---------------- Functions ----------------

def fetch_cart():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                SELECT sc.cart_id,
                       p.product_name,
                       p.brand,
                       p.price,
                       sc.quantity,
                       (p.price * sc.quantity) AS total
                FROM Shopping_Cart sc
                         JOIN Product_List p
                              ON sc.product_id = p.product_id
                WHERE sc.user_id = %s
                """, (user_id,))

    rows = cur.fetchall()

    cart_table.delete(*cart_table.get_children())

    for row in rows:
        cart_table.insert("", END, values=row)

    con.close()

    calculate_total()


def get_cursor(event):

    row = cart_table.focus()

    if row == "":
        return

    data = cart_table.item(row)
    values = data["values"]

    if values:
        quantity.set(values[4])


def remove_from_cart():

    row = cart_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    data = cart_table.item(row)
    values = data["values"]

    cart_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute(
        "DELETE FROM Shopping_Cart WHERE cart_id=%s",
        (cart_id,)
    )

    con.commit()
    con.close()

    fetch_cart()

    messagebox.showinfo("Success", "Product Removed")


def back_dashboard():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "user.py",
        str(user_id)
    ])


def update_quantity():

    row = cart_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select Product")
        return

    data = cart_table.item(row)
    values = data["values"]

    cart_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        UPDATE Shopping_Cart
        SET quantity=%s
        WHERE cart_id=%s
    """, (
        quantity.get(),
        cart_id
    ))

    con.commit()
    con.close()

    fetch_cart()

    messagebox.showinfo("Success", "Quantity Updated")

def calculate_total():

    total = 0

    for child in cart_table.get_children():

        values = cart_table.item(child)["values"]

        total += float(values[5])

    total_label.config(text="Grand Total : ₹ {:.2f}".format(total))

def place_order():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                SELECT user_id, product_id, quantity
                FROM Shopping_Cart
                WHERE user_id = %s
                """, (user_id,))

    rows = cur.fetchall()

    if len(rows) == 0:
        messagebox.showerror("Error", "Shopping Cart is Empty")
        con.close()
        return

    for row in rows:
        db_user_id = row[0]
        product_id = row[1]
        qty = row[2]

        cur.execute("""
                    INSERT INTO Orders
                        (user_id, product_id, quantity, order_date, order_status)
                    VALUES (%s, %s, %s, CURDATE(), 'Pending')
                    """, (
                        db_user_id,
                        product_id,
                        qty
                    ))

    # Cart clear
    cur.execute(
        "DELETE FROM Shopping_Cart WHERE user_id=%s",
        (user_id,)
    )

    con.commit()
    con.close()

    fetch_cart()

    messagebox.showinfo("Success", "Order Placed Successfully")


# ---------------- Heading ----------------

Label(
    root,
    text="SHOPPING CART",
    font=("Arial", 20, "bold"),
    bg="navy",
    fg="white"
).pack(fill=X)

# ---------------- Buttons ----------------

btn_frame = Frame(root)
btn_frame.pack(pady=10)

Button(
    btn_frame,
    text="Remove Product",
    bg="red",
    fg="white",
    command=remove_from_cart
).grid(row=0, column=0, padx=10)


Button(
    btn_frame,
    text="Update Quantity",
    bg="orange",
    fg="white",
    command=update_quantity
).grid(row=0, column=3, padx=10)


Label(root, text="Quantity").pack(pady=(5,0))
Entry(
    root,
    textvariable=quantity,
    width=10
).pack(pady=(0,10))


Button(
    btn_frame,
    text="Refresh",
    bg="green",
    fg="white",
    command=fetch_cart
).grid(row=0, column=1, padx=10)

Button(
    btn_frame,
    text="Place Order",
    bg="purple",
    fg="white",
    command=place_order
).grid(row=0, column=4, padx=10)


Button(
    btn_frame,
    text="Back",
    bg="blue",
    fg="white",
    command=back_dashboard
).grid(row=0, column=2, padx=10)

# ---------------- Table ----------------

frame = Frame(root)
frame.pack(fill=BOTH, expand=True)

scroll_y = Scrollbar(frame, orient=VERTICAL)

cart_table = ttk.Treeview(
    frame,
    columns=("id", "product", "brand", "price", "qty", "total"),
    yscrollcommand=scroll_y.set
)

scroll_y.pack(side=RIGHT, fill=Y)
scroll_y.config(command=cart_table.yview)

cart_table.heading("id", text="Cart ID")
cart_table.heading("product", text="Product")
cart_table.heading("brand", text="Brand")
cart_table.heading("price", text="Price")
cart_table.heading("qty", text="Quantity")
cart_table.heading("total", text="Total")

cart_table["show"] = "headings"

cart_table.column("id", width=70)
cart_table.column("product", width=220)
cart_table.column("brand", width=120)
cart_table.column("price", width=100)
cart_table.column("qty", width=100)
cart_table.column("total", width=120)

cart_table.pack(fill=BOTH, expand=True)

cart_table.bind("<ButtonRelease-1>", get_cursor)

total_label = Label(
    root,
    text="Grand Total : ₹ 0.00",
    font=("Arial",14,"bold"),
    fg="blue"
)

total_label.pack(pady=10)

fetch_cart()

root.mainloop()

root.mainloop()