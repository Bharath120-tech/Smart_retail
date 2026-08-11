from tkinter import *
from tkinter import ttk, messagebox
from db import connect_db
import subprocess
import sys


# ---------------- User ID ----------------

if len(sys.argv) > 1:
    user_id = int(sys.argv[1])
else:
    user_id = 1


# ---------------- Main Window ----------------

root = Tk()
root.title("Customer Address")
root.geometry("700x600")
root.configure(bg="white")


# ---------------- Variables ----------------

full_name = StringVar()
phone_number = StringVar()
address_line = StringVar()
city = StringVar()
state = StringVar()
pincode = StringVar()
country = StringVar(value="India")
address_type = StringVar(value="Home")


# ---------------- Save Address ----------------

def save_address():

    if (
        full_name.get() == "" or
        phone_number.get() == "" or
        address_line.get() == "" or
        city.get() == "" or
        state.get() == "" or
        pincode.get() == ""
    ):
        messagebox.showerror(
            "Error",
            "Please fill all required fields"
        )
        return

    con = connect_db()
    cur = con.cursor()

    cur.execute("""
        INSERT INTO Customer_Address
        (
            user_id,
            full_name,
            phone_number,
            address_line,
            city,
            state,
            pincode,
            country,
            address_type
        )
        VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)
    """, (
        user_id,
        full_name.get(),
        phone_number.get(),
        address_line.get(),
        city.get(),
        state.get(),
        pincode.get(),
        country.get(),
        address_type.get()
    ))

    con.commit()
    con.close()

    messagebox.showinfo(
        "Success",
        "Address Saved Successfully"
    )

    root.destroy()

    subprocess.Popen([
        sys.executable,
        "login.py"
    ])


# ---------------- Heading ----------------

Label(
    root,
    text="CUSTOMER ADDRESS",
    font=("Arial", 22, "bold"),
    bg="navy",
    fg="white",
    pady=15
).pack(fill=X)


# ---------------- Form ----------------

frame = Frame(root, bg="white")
frame.pack(pady=30)


Label(
    frame,
    text="Full Name",
    font=("Arial", 12)
).grid(row=0, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=full_name,
    width=35
).grid(row=0, column=1, padx=15, pady=10)


Label(
    frame,
    text="Phone Number",
    font=("Arial", 12)
).grid(row=1, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=phone_number,
    width=35
).grid(row=1, column=1, padx=15, pady=10)


Label(
    frame,
    text="Address",
    font=("Arial", 12)
).grid(row=2, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=address_line,
    width=35
).grid(row=2, column=1, padx=15, pady=10)


Label(
    frame,
    text="City",
    font=("Arial", 12)
).grid(row=3, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=city,
    width=35
).grid(row=3, column=1, padx=15, pady=10)


Label(
    frame,
    text="State",
    font=("Arial", 12)
).grid(row=4, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=state,
    width=35
).grid(row=4, column=1, padx=15, pady=10)


Label(
    frame,
    text="Pincode",
    font=("Arial", 12)
).grid(row=5, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=pincode,
    width=35
).grid(row=5, column=1, padx=15, pady=10)


Label(
    frame,
    text="Country",
    font=("Arial", 12)
).grid(row=6, column=0, padx=15, pady=10, sticky=W)

Entry(
    frame,
    textvariable=country,
    width=35
).grid(row=6, column=1, padx=15, pady=10)


Label(
    frame,
    text="Address Type",
    font=("Arial", 12)
).grid(row=7, column=0, padx=15, pady=10, sticky=W)

address_box = ttk.Combobox(
    frame,
    textvariable=address_type,
    values=["Home", "Work", "Other"],
    state="readonly",
    width=32
)

address_box.grid(row=7, column=1, padx=15, pady=10)


# ---------------- Save Button ----------------

Button(
    root,
    text="Save Address",
    bg="green",
    fg="white",
    width=20,
    height=2,
    command=save_address
).pack(pady=20)


root.mainloop()