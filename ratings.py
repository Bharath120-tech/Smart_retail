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

root.title("Ratings & Reviews")
root.geometry("1000x600")
root.configure(bg="white")


product_name = StringVar()
rating = StringVar()
review = StringVar()



def fetch_reviews():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        SELECT
            r.review_id,
            r.user_id,
            p.product_name,
            r.rating,
            r.review,
            r.review_date
        FROM Ratings_Reviews r
        JOIN Product_List p
        ON r.product_id = p.product_id
    """)

    rows = cur.fetchall()

    review_table.delete(*review_table.get_children())

    for row in rows:
        review_table.insert("", END, values=row)

    con.close()



def submit_review():

    if user_id() == "" or product_name.get() == "":
        messagebox.showerror("Error", "Enter User ID and Product")
        return

    con = connect_db()
    cur = con.cursor()

    cur.execute(
        "SELECT product_id FROM Product_List WHERE product_name=%s",
        (product_name.get(),)
    )

    product_id = cur.fetchone()[0]

    # Duplicate review check

    cur.execute("""
        SELECT review_id
        FROM Ratings_Reviews
        WHERE user_id=%s AND product_id=%s
    """, (
        user_id,
        product_id
    ))

    if cur.fetchone():
        messagebox.showerror(
            "Error",
            "You have already reviewed this product."
        )
        con.close()
        return

    # Insert Review
    cur.execute("""
                INSERT INTO Ratings_Reviews
                    (user_id, product_id, rating, review, review_date)
                VALUES (%s, %s, %s, %s, %s)
                """, (
                    user_id,
                    product_id,
                    rating.get(),
                    review.get(),
                    date.today()
                ))

    con.commit()
    con.close()

    fetch_reviews()

    messagebox.showinfo("Success", "Review Submitted Successfully")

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


def load_products():

    con = connect_db()
    cur = con.cursor()

    cur.execute("SELECT product_name FROM Product_List")

    products = [row[0] for row in cur.fetchall()]

    product_box["values"] = products

    if products:
        product_box.current(0)

    con.close()



Label(
    root,
    text="RATINGS & REVIEWS",
    font=("Arial",20,"bold"),
    bg="navy",
    fg="white"
).pack(fill=X)




frame1 = Frame(root, bg="white")
frame1.pack(pady=10)

Label(frame1, text="Product").grid(row=0, column=0, padx=10)

product_box = ttk.Combobox(
    frame1,
    textvariable=product_name,
    state="readonly",
    width=25
)
product_box.grid(row=0, column=1)


Label(frame1, text="Rating").grid(row=1, column=0, padx=10, pady=10)

rating_box = ttk.Combobox(
    frame1,
    textvariable=rating,
    values=["1","2","3","4","5"],
    state="readonly",
    width=12
)
rating_box.grid(row=1, column=1)
rating_box.current(4)

Label(frame1, text="Review").grid(row=1, column=2, padx=10)
Entry(frame1, textvariable=review, width=30).grid(row=1, column=3)



btn = Frame(root, bg="white")
btn.pack(pady=10)

Button(
    btn,
    text="Submit Review",
    bg="green",
    fg="white",
    width=15,
    command=submit_review
).grid(row=0, column=0, padx=10)


Button(
    btn,
    text="Refresh",
    bg="orange",
    fg="white",
    width=15,
    command=fetch_reviews
).grid(row=0, column=1, padx=10)

Button(
    btn,
    text="Back",
    bg="blue",
    fg="white",
    width=15,
    command=back_dashboard
).grid(row=0, column=2, padx=10)




frame2 = Frame(root)
frame2.pack(fill=BOTH, expand=True)

scroll = Scrollbar(frame2)

review_table = ttk.Treeview(
    frame2,
    columns=("id","user","product","rating","review","date"),
    yscrollcommand=scroll.set
)

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=review_table.yview)

review_table.heading("id", text="Review ID")
review_table.heading("user", text="User ID")
review_table.heading("product", text="Product Name")
review_table.heading("rating", text="Rating")
review_table.heading("review", text="Review")
review_table.heading("date", text="Date")

review_table["show"] = "headings"

review_table.column("id", width=80)
review_table.column("user", width=80)
review_table.column("product", width=80)
review_table.column("rating", width=80)
review_table.column("review", width=300)
review_table.column("date", width=120)

review_table.pack(fill=BOTH, expand=True)


load_products()
fetch_reviews()


root.mainloop()



