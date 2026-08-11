from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys
from datetime import date


root = Tk()

root.title("Product Recommendation")
root.geometry("1100x650")
root.configure(bg="white")


user_id = StringVar()
product_name = StringVar()
recommended_product = StringVar()
min_budget = StringVar()
max_budget = StringVar()
recommendation_reason = StringVar()
recommendation_type = StringVar()




def fetch_recommendation():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
                SELECT pr.recommendation_id,
                       u.username,
                       p1.product_name,
                       p2.product_name,
                       pr.min_budget,
                       pr.max_budget,
                       pr.recommendation_reason,
                       pr.recommendation_type,
                       pr.created_at
                FROM Product_Recommendation pr
                         JOIN User_Registration u
                              ON pr.user_id = u.user_id
                         JOIN Product_List p1
                              ON pr.product_id = p1.product_id
                         JOIN Product_List p2
                              ON pr.recommended_product_id = p2.product_id
                """)

    rows = cur.fetchall()

    recommendation_table.delete(*recommendation_table.get_children())

    for row in rows:
        recommendation_table.insert("", END, values=row)

    con.close()

def save_recommendation():

    if user_id.get() == "" or product_name.get() == "":
        messagebox.showerror(
            "Error",
            "Enter User ID and Select Product"
        )
        return

    con = connect_db()
    cur = con.cursor()

    # Check User ID
    cur.execute(
        "SELECT user_id FROM User_Registration WHERE user_id=%s",
        (user_id.get(),)
    )

    if cur.fetchone() is None:
        messagebox.showerror(
            "Error",
            "Invalid User ID"
        )
        con.close()
        return

    # Get Product ID
    cur.execute(
        "SELECT product_id FROM Product_List WHERE product_name=%s",
        (product_name.get(),)
    )

    row = cur.fetchone()

    if row is None:
        messagebox.showerror(
            "Error",
            "Product not found"
        )
        con.close()
        return

    product_id = row[0]

    # Get Recommended Product ID
    cur.execute(
        "SELECT product_id FROM Product_List WHERE product_name=%s",
        (recommended_product.get(),)
    )

    row = cur.fetchone()

    if row is None:
        messagebox.showerror(
            "Error",
            "Recommended Product not found"
        )
        con.close()
        return

    recommended_product_id = row[0]

    # Same Product Check
    if product_id == recommended_product_id:
        messagebox.showerror(
            "Error",
            "Product and Recommended Product cannot be the same"
        )
        con.close()
        return

    # Save Recommendation
    cur.execute("""
        INSERT INTO Product_Recommendation
        (
            user_id,
            product_id,
            recommended_product_id,
            min_budget,
            max_budget,
            recommendation_reason,
            recommendation_type,
            created_at
        )
        VALUES (%s,%s,%s,%s,%s,%s,%s,%s)
    """, (
        user_id.get(),
        product_id,
        recommended_product_id,
        min_budget.get(),
        max_budget.get(),
        recommendation_reason.get(),
        recommendation_type.get(),
        date.today()
    ))

    con.commit()
    con.close()

    fetch_recommendation()

    messagebox.showinfo(
        "Success",
        "Recommendation Saved Successfully"
    )



def delete_recommendation():

    row = recommendation_table.focus()

    if row == "":
        messagebox.showerror("Error", "Select Recommendation")
        return

    values = recommendation_table.item(row)["values"]

    recommendation_id = values[0]

    con = connect_db()
    cur = con.cursor()

    cur.execute(
        "DELETE FROM Product_Recommendation WHERE recommendation_id=%s",
        (recommendation_id,)
    )

    con.commit()
    con.close()

    fetch_recommendation()

    messagebox.showinfo("Success", "Recommendation Deleted")


def back_dashboard():

    root.destroy()
    subprocess.Popen([sys.executable, "admin.py"])

def load_products():

    con = connect_db()
    cur = con.cursor()

    cur.execute("SELECT product_name FROM Product_List")

    products = [row[0] for row in cur.fetchall()]

    product_box["values"] = products
    recommended_box["values"] = products

    if products:
        product_box.current(0)
        recommended_box.current(0)

    con.close()






Label(
    root,
    text="PRODUCT RECOMMENDATION",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X)





frame1 = Frame(root, bg="white")
frame1.pack(pady=10)

Label(frame1, text="User ID").grid(row=0, column=0, padx=10)
Entry(frame1, textvariable=user_id, width=15).grid(row=0, column=1)

Label(frame1, text="Product").grid(row=0, column=2, padx=10)

product_box = ttk.Combobox(
    frame1,
    textvariable=product_name,
    state="readonly",
    width=25
)
product_box.grid(row=0, column=3)

Label(frame1, text="Recommended Product").grid(row=1, column=0, padx=10, pady=10)

recommended_box = ttk.Combobox(
    frame1,
    textvariable=recommended_product,
    state="readonly",
    width=25
)
recommended_box.grid(row=1, column=1)


Label(frame1, text="Min Budget").grid(row=1, column=2, padx=10)
Entry(frame1, textvariable=min_budget, width=15).grid(row=1, column=3)

Label(frame1, text="Max Budget").grid(row=2, column=0, padx=10)
Entry(frame1, textvariable=max_budget, width=15).grid(row=2, column=1)

Label(frame1, text="Reason").grid(row=2, column=2, padx=10)
Entry(frame1, textvariable=recommendation_reason, width=20).grid(row=2, column=3)

Label(frame1, text="Type").grid(row=3, column=0, padx=10)

type_box = ttk.Combobox(
    frame1,
    textvariable=recommendation_type,
    values=[
        "Product Based",
        "Budget Based",
        "Product + Budget"
    ],
    state="readonly",
    width=18
)

type_box.grid(row=3, column=1)
type_box.current(0)



btn = Frame(root, bg="white")
btn.pack(pady=10)

Button(
    btn,
    text="Save",
    bg="green",
    fg="white",
    width=15,
    command=save_recommendation
).grid(row=0, column=0, padx=10)

Button(
    btn,
    text="Refresh",
    bg="orange",
    fg="white",
    width=15,
    command=fetch_recommendation
).grid(row=0, column=2, padx=10)

Button(
    btn,
    text="Back",
    bg="blue",
    fg="white",
    width=15,
    command=back_dashboard
).grid(row=0, column=3, padx=10)

Button(
    btn,
    text="Delete",
    bg="red",
    fg="white",
    width=15,
    command=delete_recommendation
).grid(row=0, column=1, padx=10)



frame2 = Frame(root)
frame2.pack(fill=BOTH, expand=True, pady=20)

scroll = Scrollbar(frame2)

recommendation_table = ttk.Treeview(
    frame2,
    columns=(
        "id",
        "user",
        "product",
        "recommended",
        "min",
        "max",
        "reason",
        "type",
        "date"
    ),
    yscrollcommand=scroll.set
)

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=recommendation_table.yview)

recommendation_table.heading("id", text="ID")
recommendation_table.heading("user", text="Username")
recommendation_table.heading("product", text="Product")
recommendation_table.heading("recommended", text="Recommended Product")
recommendation_table.heading("min", text="Min Budget")
recommendation_table.heading("max", text="Max Budget")
recommendation_table.heading("reason", text="Reason")
recommendation_table.heading("type", text="Type")
recommendation_table.heading("date", text="Created At")

recommendation_table["show"] = "headings"

recommendation_table.column("id", width=70)
recommendation_table.column("user", width=80)
recommendation_table.column("product", width=180)
recommendation_table.column("recommended", width=180)
recommendation_table.column("min", width=90)
recommendation_table.column("max", width=90)
recommendation_table.column("reason", width=220)
recommendation_table.column("type", width=100)
recommendation_table.column("date", width=120)


recommendation_table.pack(fill=BOTH, expand=True)



load_products()
fetch_recommendation()


root.mainloop()