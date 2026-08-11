from tkinter import *
from tkinter import messagebox
import subprocess
import sys


def open_product():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "product.py",
        "admin"
    ])


def open_inventory():
    root.destroy()
    subprocess.Popen([sys.executable, "inventory.py"])


def open_orders():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "orders.py",
        "admin"
    ])


def open_payment():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "payment.py",
        "admin"
    ])


def open_delivery():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "delivery.py",
        "admin"
    ])


def open_ratings():
    root.destroy()
    subprocess.Popen([sys.executable, "ratings.py"])


def open_recommendation():
    root.destroy()
    subprocess.Popen([sys.executable, "Product_Recommendation.py"])


def logout():
    if messagebox.askyesno("Logout", "Are you sure you want to logout?"):
        root.destroy()
        subprocess.Popen([sys.executable, "login.py"])


root = Tk()

root.title("Admin Dashboard")
root.geometry("1000x650")
root.configure(bg="white")

Label(
    root,
    text="SMART RETAIL - ADMIN DASHBOARD",
    font=("Arial", 22, "bold"),
    bg="navy",
    fg="white",
    pady=15
).pack(fill=X)

frame = Frame(root, bg="white")
frame.pack(pady=35)

Button(
    frame,
    text="Product Management",
    width=20,
    height=2,
    command=open_product
).grid(row=0, column=0, padx=15, pady=15)

Button(
    frame,
    text="Inventory",
    width=20,
    height=2,
    command=open_inventory
).grid(row=0, column=1, padx=15, pady=15)


Button(
    frame,
    text="Orders",
    width=20,
    height=2,
    command=open_orders
).grid(row=1, column=0, padx=15, pady=15)

Button(
    frame,
    text="Payment",
    width=20,
    height=2,
    command=open_payment
).grid(row=1, column=1, padx=15, pady=15)

Button(
    frame,
    text="Delivery",
    width=20,
    height=2,
    command=open_delivery
).grid(row=2, column=0, padx=15, pady=15)

Button(
    frame,
    text="Ratings",
    width=20,
    height=2,
    command=open_ratings
).grid(row=2, column=1, padx=15, pady=15)

Button(
    frame,
    text="Recommendation",
    width=20,
    height=2,
    command=open_recommendation
).grid(row=3, column=0, columnspan=2, pady=15)


Button(
    root,
    text="Logout",
    width=15,
    bg="red",
    fg="white",
    command=logout
).pack(pady=20)

root.mainloop()