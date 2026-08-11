from tkinter import *
from tkinter import ttk
from db import connect_db
import subprocess
import sys

if len(sys.argv) > 1:
    user_id = int(sys.argv[1])
else:
    user_id = 1

root = Tk()
root.title("User Recommendations")
root.geometry("900x600")
root.configure(bg="white")



def fetch_recommendation():

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        SELECT
            p1.product_name,
            p2.product_name,
            pr.recommendation_reason,
            pr.recommendation_type
        FROM Product_Recommendation pr
        JOIN Product_List p1
            ON pr.product_id = p1.product_id
        JOIN Product_List p2
            ON pr.recommended_product_id = p2.product_id
        WHERE pr.user_id = %s
    """, (user_id,))

    rows = cur.fetchall()

    recommendation_table.delete(*recommendation_table.get_children())

    for row in rows:
        recommendation_table.insert("", END, values=row)

    con.close()

def back_dashboard():

    root.destroy()

    subprocess.Popen([
        sys.executable,
        "user.py",
        str(user_id)
    ])
    fg="white"


Label(
    root,
    text="MY PRODUCT RECOMMENDATIONS",
    font=("Arial", 20, "bold"),
    bg="navy",).pack(fill=X)




btn = Frame(root, bg="white")
btn.pack(pady=10)

Button(
    btn,
    text="Refresh",
    bg="green",
    fg="white",
    width=15,
    command=fetch_recommendation
).grid(row=0, column=0, padx=10)

Button(
    btn,
    text="Back",
    bg="blue",
    fg="white",
    width=15,
    command=back_dashboard
).grid(row=0, column=1, padx=10)


frame = Frame(root)
frame.pack(fill=BOTH, expand=True, pady=20)

scroll = Scrollbar(frame)

recommendation_table = ttk.Treeview(
    frame,
    columns=(
        "product",
        "recommended",
        "reason",
        "type"
    ),
    yscrollcommand=scroll.set
)

scroll.pack(side=RIGHT, fill=Y)
scroll.config(command=recommendation_table.yview)

recommendation_table.heading("product", text="Purchased Product")
recommendation_table.heading("recommended", text="Recommended Product")
recommendation_table.heading("reason", text="Reason")
recommendation_table.heading("type", text="Recommendation Type")

recommendation_table["show"] = "headings"

recommendation_table.column("product", width=220)
recommendation_table.column("recommended", width=220)
recommendation_table.column("reason", width=220)
recommendation_table.column("type", width=180)

recommendation_table.pack(fill=BOTH, expand=True)



fetch_recommendation()

root.mainloop()