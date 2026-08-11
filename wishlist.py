from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys
from datetime import date


if len(sys.argv) > 1:
    user_id = int(sys.argv[1])
else:
    user_id = 1


root = Tk()

root.title("Wishlist")
root.geometry("1000x600")
root.configure(bg="white")



def fetch_wishlist():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                SELECT w.wishlist_id,
                       w.product_id,
                       p.product_name,
                       w.added_date
                FROM Wishlist w
                         JOIN Product_List p
                              ON w.product_id = p.product_id
                WHERE w.user_id = %s
                """, (user_id,))

    rows = cur.fetchall()

    wishlist_table.delete(*wishlist_table.get_children())

    for row in rows:
        wishlist_table.insert("", END, values=row)

    con.close()


def remove_wishlist():

    row = wishlist_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    values = wishlist_table.item(row)["values"]

    wishlist_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute(
        "DELETE FROM Wishlist WHERE wishlist_id=%s",
        (wishlist_id,)
    )

    con.commit()
    con.close()

    fetch_wishlist()

    messagebox.showinfo("Success", "Removed Successfully")


def move_to_cart():

    row = wishlist_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return
    values = wishlist_table.item(row)["values"]

    wishlist_id = values[0]
    product_id = values[1]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                INSERT INTO Shopping_Cart
                    (user_id, product_id, quantity)
                VALUES (%s, %s, %s)
                """, (
                    user_id,
                    product_id,
                    1
                ))

    cur.execute(
        "DELETE FROM Wishlist WHERE wishlist_id=%s",
        (wishlist_id,)
    )

    con.commit()
    con.close()

    fetch_wishlist()

    messagebox.showinfo("Success", "Moved to Cart")

def back_dashboard():

    root.destroy()
    subprocess.Popen([
        sys.executable,
        "user.py",
        str(user_id)
    ])



Label(
    root,
    text="WISHLIST MANAGEMENT",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X)



btn = Frame(root, bg="white")
btn.pack(pady=10)


Button(
    btn,
    text="Remove",
    bg="red",
    fg="white",
    width=15,
    command=remove_wishlist
).grid(row=0, column=1, padx=10)

Button(
    btn,
    text="Move to Cart",
    bg="orange",
    fg="white",
    width=15,
    command=move_to_cart
).grid(row=0, column=2, padx=10)

Button(
    btn,
    text="Refresh",
    bg="blue",
    fg="white",
    width=15,
    command=fetch_wishlist
).grid(row=0, column=3, padx=10)

Button(
    btn,
    text="Back",
    bg="black",
    fg="white",
    width=15,
    command=back_dashboard
).grid(row=0, column=4, padx=10)


# ---------------- Table ----------------

frame2 = Frame(root)
frame2.pack(fill=BOTH, expand=True, pady=20)

scroll = Scrollbar(frame2)

wishlist_table = ttk.Treeview(
    frame2,
    columns=("id", "productid", "product", "date"),
    yscrollcommand=scroll.set
)

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=wishlist_table.yview)

wishlist_table.heading("id", text="Wishlist ID")
wishlist_table.heading("productid", text="")
wishlist_table.heading("product", text="Product Name")
wishlist_table.heading("date", text="Added Date")

wishlist_table["show"] = "headings"

wishlist_table.column("id", width=100)
wishlist_table.column("productid", width=0, stretch=False)
wishlist_table.column("product", width=250)
wishlist_table.column("date", width=150)

wishlist_table.pack(fill=BOTH, expand=True)

fetch_wishlist()

root.mainloop()