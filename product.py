from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys

if len(sys.argv) > 2:
    role = sys.argv[1]
    user_id = int(sys.argv[2])

elif len(sys.argv) > 1:
    role = sys.argv[1]
    user_id = None

else:
    role = "user"
    user_id = None



root = Tk()
root.title("Product Management")
root.geometry("1000x600")
root.configure(bg="white")

# ---------------- Variables ----------------
product_name = StringVar()
category = StringVar()
brand = StringVar()
price = StringVar()
stock = StringVar()
rating = StringVar()
search = StringVar()

# ---------------- Functions ----------------

def clear():
    product_name.set("")
    category.set("")
    brand.set("")
    price.set("")
    stock.set("")
    rating.set("")


def fetch_data():
    con = connect_db()
    cur = con.cursor()
    cur.execute("SELECT * FROM Product_List")
    rows = cur.fetchall()

    product_table.delete(*product_table.get_children())

    for row in rows:
        product_table.insert("", END, values=row)

    con.close()


def add_product():

    if product_name.get() == "":
        messagebox.showerror("Error", "Enter Product Name")
        return

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
    INSERT INTO Product_List
    (product_name,category,brand,price,stock_quantity,rating)
    VALUES(%s,%s,%s,%s,%s,%s)
    """,
    (
        product_name.get(),
        category.get(),
        brand.get(),
        price.get(),
        stock.get(),
        rating.get()
    ))

    con.commit()
    con.close()

    fetch_data()
    clear()

    messagebox.showinfo("Success","Product Added Successfully")

def update_product():

    row = product_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    data = product_table.item(row)
    values = data["values"]

    product_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        UPDATE Product_List
        SET product_name=%s,
            category=%s,
            brand=%s,
            price=%s,
            stock_quantity=%s,
            rating=%s
        WHERE product_id=%s
    """, (
        product_name.get(),
        category.get(),
        brand.get(),
        price.get(),
        stock.get(),
        rating.get(),
        product_id
    ))

    con.commit()
    con.close()

    fetch_data()
    clear()

    messagebox.showinfo("Success", "Product Updated Successfully")


def delete_product():

    row = product_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    data = product_table.item(row)
    values = data["values"]

    product_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute(
        "DELETE FROM Product_List WHERE product_id=%s",
        (product_id,)
    )

    con.commit()
    con.close()

    fetch_data()
    clear()

    messagebox.showinfo("Success", "Product Deleted Successfully")


def search_product():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        SELECT * FROM Product_List
        WHERE product_name LIKE %s
    """, ('%' + search.get() + '%',))

    rows = cur.fetchall()

    product_table.delete(*product_table.get_children())

    for row in rows:
        product_table.insert("", END, values=row)

    con.close()


def back_dashboard():

    root.destroy()

    if role == "admin":
        subprocess.Popen([sys.executable, "admin.py"])
    else:
        subprocess.Popen([
            sys.executable,
            "user.py",
            str(user_id)
        ])

def add_to_cart():

    row = product_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    data = product_table.item(row)
    values = data["values"]

    product_id = values[0]


    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        INSERT INTO Shopping_Cart
        (user_id, product_id, quantity, added_date)
        VALUES(%s, %s, %s, CURDATE())
    """, (user_id, product_id, 1))

    con.commit()
    con.close()

    messagebox.showinfo("Success", "Product Added to Cart")

def add_to_wishlist():

    row = product_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select a Product")
        return

    data = product_table.item(row)
    values = data["values"]

    product_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        INSERT INTO Wishlist
        (user_id, product_id, added_date)
        VALUES(%s, %s, CURDATE())
    """, (
        user_id,
        product_id
    ))

    con.commit()
    con.close()

    messagebox.showinfo("Success", "Product Added to Wishlist")



def get_cursor(event):

    row = product_table.focus()
    data = product_table.item(row)
    values = data["values"]

    if values:
        product_name.set(values[1])
        category.set(values[2])
        brand.set(values[3])
        price.set(values[4])
        stock.set(values[5])
        rating.set(values[6])


# ---------------- UI ----------------

Label(root,
      text="PRODUCT MANAGEMENT",
      font=("Arial",20,"bold"),
      bg="navy",
      fg="white").pack(fill=X)

left = Frame(root,bg="white")
left.place(x=10,y=60,width=300,height=520)

Label(left,text="Product Name").pack()
Entry(left,textvariable=product_name,width=30).pack()

Label(left,text="Category").pack()
Entry(left,textvariable=category,width=30).pack()

Label(left,text="Brand").pack()
Entry(left,textvariable=brand,width=30).pack()

Label(left,text="Price").pack()
Entry(left,textvariable=price,width=30).pack()

Label(left,text="Stock").pack()
Entry(left,textvariable=stock,width=30).pack()

Label(left,text="Rating").pack()
Entry(left,textvariable=rating,width=30).pack()

# ---------------- Role Based Buttons ----------------

if role == "admin":

    Button(
        left,
        text="Add Product",
        bg="green",
        fg="white",
        command=add_product
    ).pack(pady=10)

    Button(
        left,
        text="Update Product",
        bg="orange",
        fg="white",
        command=update_product
    ).pack(pady=5)

    Button(
        left,
        text="Delete Product",
        bg="red",
        fg="white",
        command=delete_product
    ).pack(pady=5)

else:

    Button(
        left,
        text="Add to Cart",
        bg="purple",
        fg="white",
        command=add_to_cart
    ).pack(pady=10)
    Button(
        left,
        text="Add to Wishlist",
        bg="deeppink",
        fg="white",
        command=add_to_wishlist
    ).pack(pady=5)

    
Button(
    left,
    text="Clear",
    command=clear
).pack(pady=5)

Button(
    left,
    text="Back",
    bg="blue",
    fg="white",
    command=back_dashboard
).pack(pady=5)






# ---------------- Table ----------------

Label(root, text="Search Product").place(x=350, y=30)

Entry(
    root,
    textvariable=search,
    width=25
).place(x=460, y=30)

Button(
    root,
    text="Search",
    bg="green",
    fg="white",
    command=search_product
).place(x=650, y=27)

Button(
    root,
    text="Show All",
    bg="blue",
    fg="white",
    command=fetch_data
).place(x=730, y=27)

right = Frame(root)
right.place(x=330,y=60,width=650,height=520)

scroll_x = Scrollbar(right,orient=HORIZONTAL)
scroll_y = Scrollbar(right,orient=VERTICAL)

product_table = ttk.Treeview(
    right,
    columns=("id","name","category","brand","price","stock","rating"),
    xscrollcommand=scroll_x.set,
    yscrollcommand=scroll_y.set
)

scroll_x.pack(side=BOTTOM,fill=X)
scroll_y.pack(side=RIGHT,fill=Y)

scroll_x.config(command=product_table.xview)
scroll_y.config(command=product_table.yview)

product_table.heading("id",text="ID")
product_table.heading("name",text="Product")
product_table.heading("category",text="Category")
product_table.heading("brand",text="Brand")
product_table.heading("price",text="Price")
product_table.heading("stock",text="Stock")
product_table.heading("rating",text="Rating")

product_table["show"]="headings"

product_table.column("id",width=50)
product_table.column("name",width=150)
product_table.column("category",width=120)
product_table.column("brand",width=120)
product_table.column("price",width=80)
product_table.column("stock",width=80)
product_table.column("rating",width=80)

product_table.pack(fill=BOTH,expand=1)

product_table.bind("<ButtonRelease-1>",get_cursor)

fetch_data()

root.mainloop()