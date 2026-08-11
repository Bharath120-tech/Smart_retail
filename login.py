from tkinter import *
from tkinter import messagebox
from db import connect_db
import subprocess
import sys


def login():

    username = txt_username.get().strip()
    password = txt_password.get().strip()

    if username == "" or password == "":
        messagebox.showerror("Error", "Enter Username and Password")
        return

    con = connect_db()
    cur = con.cursor()

    # ---------------- Check Admin ----------------

    cur.execute("""
                SELECT *
                FROM Admin
                WHERE username = %s
                  AND password = %s
                """, (username, password))

    admin = cur.fetchone()

    if admin:
        messagebox.showinfo("Success", "Admin Login Successful")

        con.close()
        root.destroy()

        subprocess.Popen([
            sys.executable,
            "admin.py"
        ])

        return

    # ---------------- Check User ----------------

    cur.execute("""
        SELECT *
        FROM User_Login
        WHERE username=%s AND password=%s
    """, (username, password))

    user = cur.fetchone()

    if user:

        user_id = user[1]  # User_Login table-ல user_id column

        messagebox.showinfo("Success", "User Login Successful")

        con.close()
        root.destroy()

        subprocess.Popen([
            sys.executable,
            "user.py",
            str(user_id)
        ])

    else:
        messagebox.showerror(
            "Failed",
            "Invalid Username or Password"
        )

        con.close()


def open_register():

    root.destroy()

    subprocess.Popen([
        sys.executable,
        "register.py"
    ])


# ---------------- Window ----------------

root = Tk()

root.title("Smart Retail Login")
root.geometry("500x400")
root.resizable(False, False)

Label(
    root,
    text="SMART RETAIL SYSTEM",
    font=("Arial", 18, "bold")
).pack(pady=20)

Label(
    root,
    text="Username"
).pack()

txt_username = Entry(
    root,
    width=30
)
txt_username.pack(pady=5)

Label(
    root,
    text="Password"
).pack()

txt_password = Entry(
    root,
    width=30,
    show="*"
)
txt_password.pack(pady=5)

Button(
    root,
    text="Login",
    width=20,
    bg="green",
    fg="white",
    command=login
).pack(pady=15)

Label(
    root,
    text="Don't have an account?"
).pack()

Button(
    root,
    text="Register",
    width=20,
    bg="blue",
    fg="white",
    command=open_register
).pack(pady=10)

root.mainloop()