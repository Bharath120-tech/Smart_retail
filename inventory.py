from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys
from datetime import date



root = Tk()

root.title("Inventory Management")
root.geometry("1000x600")
root.configure(bg="white")




product_id = StringVar()
stock_in = StringVar()
stock_out = StringVar()
available_stock = StringVar()




def fetch_inventory():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        SELECT
            inventory_id,
            product_id,
            stock_in,
            stock_out,
            available_stock,
            last_updated
        FROM Inventory
    """)

    rows = cur.fetchall()

    inventory_table.delete(*inventory_table.get_children())

    for row in rows:
        inventory_table.insert("", END, values=row)

    con.close()

def add_inventory():

    if product_id.get() == "":
        messagebox.showerror("Error", "Enter Product ID")
        return

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        INSERT INTO Inventory
        (product_id, stock_in, stock_out, available_stock, last_updated)
        VALUES(%s,%s,%s,%s,%s)
    """, (
        product_id.get(),
        stock_in.get(),
        stock_out.get(),
        available_stock.get(),
        date.today()
    ))

    con.commit()
    con.close()

    fetch_inventory()

    messagebox.showinfo("Success", "Inventory Added Successfully")

def update_inventory():

    row = inventory_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select Inventory")
        return

    values = inventory_table.item(row)["values"]

    inventory_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        UPDATE Inventory
        SET
            stock_in=%s,
            stock_out=%s,
            available_stock=%s,
            last_updated=%s
        WHERE inventory_id=%s
    """, (
        stock_in.get(),
        stock_out.get(),
        available_stock.get(),
        date.today(),
        inventory_id
    ))

    con.commit()
    con.close()

    fetch_inventory()

    messagebox.showinfo("Success", "Inventory Updated Successfully")

def get_cursor(event):

    row = inventory_table.focus()

    if row == "":
        return

    values = inventory_table.item(row)["values"]

    product_id.set(values[1])
    stock_in.set(values[2])
    stock_out.set(values[3])
    available_stock.set(values[4])

def low_stock():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        SELECT product_id, available_stock
        FROM Inventory
        WHERE available_stock < 10
    """)

    rows = cur.fetchall()

    if rows:

        msg = ""

        for row in rows:
            msg += f"Product ID : {row[0]}  |  Stock : {row[1]}\n"

        messagebox.showwarning("Low Stock Alert", msg)

    else:
        messagebox.showinfo("Inventory", "All Products have sufficient stock.")

    con.close()



def back_dashboard():

    root.destroy()
    subprocess.Popen([sys.executable, "admin.py"])






Label(
    root,
    text="INVENTORY MANAGEMENT",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X)




frame1 = Frame(root, bg="white")
frame1.pack(pady=10)

Label(frame1, text="Product ID").grid(row=0, column=0, padx=10)
Entry(frame1, textvariable=product_id, width=15).grid(row=0, column=1)

Label(frame1, text="Stock In").grid(row=0, column=2, padx=10)
Entry(frame1, textvariable=stock_in, width=15).grid(row=0, column=3)

Label(frame1, text="Stock Out").grid(row=1, column=0, padx=10, pady=10)
Entry(frame1, textvariable=stock_out, width=15).grid(row=1, column=1)

Label(frame1, text="Available Stock").grid(row=1, column=2, padx=10)
Entry(frame1, textvariable=available_stock, width=15).grid(row=1, column=3)




btn = Frame(root, bg="white")
btn.pack(pady=10)

Button(
    btn,
    text="Add",
    bg="green",
    fg="white",
    width=15,
    command=add_inventory
).grid(row=0, column=0, padx=10)

Button(
    btn,
    text="Update",
    bg="orange",
    fg="white",
    width=15,
    command=update_inventory
).grid(row=0, column=1, padx=10)

Button(
    btn,
    text="Low Stock",
    bg="red",
    fg="white",
    width=15,
    command=low_stock
).grid(row=0, column=2, padx=10)

Button(
    btn,
    text="Refresh",
    bg="blue",
    fg="white",
    width=15,
    command=fetch_inventory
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

inventory_table = ttk.Treeview(
    frame2,
    columns=("id","product","stockin","stockout","available","date"),
    yscrollcommand=scroll.set
)

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=inventory_table.yview)

inventory_table.heading("id", text="Inventory ID")
inventory_table.heading("product", text="Product ID")
inventory_table.heading("stockin", text="Stock In")
inventory_table.heading("stockout", text="Stock Out")
inventory_table.heading("available", text="Available Stock")
inventory_table.heading("date", text="Last Updated")

inventory_table["show"] = "headings"

inventory_table.column("id", width=100)
inventory_table.column("product", width=100)
inventory_table.column("stockin", width=100)
inventory_table.column("stockout", width=100)
inventory_table.column("available", width=120)
inventory_table.column("date", width=150)

inventory_table.pack(fill=BOTH, expand=True)
inventory_table.bind("<ButtonRelease-1>", get_cursor)

fetch_inventory()

root.mainloop()