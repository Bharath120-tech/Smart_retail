from tkinter import *
from tkinter import messagebox
from tkinter import ttk
from db import connect_db
import subprocess
import sys


def register():

    username = txt_username.get()
    fullname = txt_fullname.get()
    email = txt_email.get()
    phone = txt_phone.get()
    password = txt_password.get()
    gender = gender_var.get()
    dob = txt_dob.get()

    if (
        username == "" or
        fullname == "" or
        email == "" or
        phone == "" or
        password == "" or
        dob == ""
    ):
        messagebox.showerror(
            "Error",
            "All Fields are Required"
        )
        return

    try:

        con = connect_db()
        cur = con.cursor()

        # Check username already exists
        cur.execute(
            "SELECT * FROM User_Login WHERE username=%s",
            (username,)
        )

        if cur.fetchone():
            messagebox.showerror(
                "Error",
                "Username Already Exists"
            )
            con.close()
            return

        # Insert into User_Registration
        cur.execute("""
            INSERT INTO User_Registration
            (
                username,
                full_name,
                email,
                phone_number,
                password,
                gender,
                date_of_birth
            )
            VALUES(%s,%s,%s,%s,%s,%s,%s)
        """, (
            username,
            fullname,
            email,
            phone,
            password,
            gender,
            dob
        ))

        user_id = cur.lastrowid

        # Insert into User_Login
        cur.execute("""
            INSERT INTO User_Login
            (
                user_id,
                username,
                password
            )
            VALUES(%s,%s,%s)
        """, (
            user_id,
            username,
            password
        ))

        con.commit()
        con.close()

        messagebox.showinfo(
            "Success",
            "Registration Successful. Please enter your address."
        )

        # Close Registration
        root.destroy()

        # Open Address Page and pass user_id
        subprocess.Popen([
            sys.executable,
            "address.py",
            str(user_id)
        ])

    except Exception as e:

        messagebox.showerror(
            "Error",
            str(e)
        )


def back_login():

    root.destroy()

    subprocess.Popen([
        sys.executable,
        "login.py"
    ])


# ---------------- Main Window ----------------

root = Tk()

root.title("User Registration")
root.geometry("500x600")
root.resizable(False, False)


Label(
    root,
    text="USER REGISTRATION",
    font=("Arial", 18, "bold")
).pack(pady=15)


Label(
    root,
    text="Username"
).pack()

txt_username = Entry(
    root,
    width=35
)
txt_username.pack()


Label(
    root,
    text="Full Name"
).pack()

txt_fullname = Entry(
    root,
    width=35
)
txt_fullname.pack()


Label(
    root,
    text="Email"
).pack()

txt_email = Entry(
    root,
    width=35
)
txt_email.pack()


Label(
    root,
    text="Phone Number"
).pack()

txt_phone = Entry(
    root,
    width=35
)
txt_phone.pack()


Label(
    root,
    text="Password"
).pack()

txt_password = Entry(
    root,
    width=35,
    show="*"
)
txt_password.pack()


Label(
    root,
    text="Gender"
).pack()

gender_var = StringVar()

gender_box = ttk.Combobox(
    root,
    textvariable=gender_var,
    values=["Male", "Female"],
    state="readonly",
    width=32
)

gender_box.pack()
gender_box.current(0)


Label(
    root,
    text="Date of Birth (YYYY-MM-DD)"
).pack()

txt_dob = Entry(
    root,
    width=35
)
txt_dob.pack()


Button(
    root,
    text="Register",
    bg="green",
    fg="white",
    width=20,
    command=register
).pack(pady=15)


Button(
    root,
    text="Back to Login",
    bg="blue",
    fg="white",
    width=20,
    command=back_login
).pack()


root.mainloop()