from tkinter import *
from tkinter import messagebox
import subprocess
import sys

if len(sys.argv) > 1:
    user_id = int(sys.argv[1])
else:
    user_id = 1


def open_product():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "product.py",
        "user",
        str(user_id)
    ])


def open_cart():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "cart.py",
        str(user_id)
    ])


def open_wishlist():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "wishlist.py",
        str(user_id)
    ])


def open_orders():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "orders.py",
        str(user_id)
    ])


def open_payment():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "payment.py",
        str(user_id)
    ])


def open_delivery():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "delivery.py",
        str(user_id)
    ])


def open_ratings():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "ratings.py",
        str(user_id)
    ])

def open_recommendation():
    root.destroy()
    subprocess.Popen([
        sys.executable,
        "user_recommendation.py",
        str(user_id)
    ])


def logout():
    if messagebox.askyesno("Logout", "Are you sure you want to logout?"):
        root.destroy()
        subprocess.Popen([sys.executable, "login.py"])


root = Tk()

root.title("User Dashboard")
root.geometry("900x600")
root.configure(bg="white")

Label(
    root,
    text="SMART RETAIL - USER DASHBOARD",
    font=("Arial", 22, "bold"),
    bg="navy",
    fg="white",
    pady=15
).pack(fill=X)

frame = Frame(root, bg="white")
frame.pack(pady=40)

Button(
    frame,
    text="Product List",
    width=20,
    height=2,
    command=open_product
).grid(row=0, column=0, padx=20, pady=20)

Button(
    frame,
    text="Shopping Cart",
    width=20,
    height=2,
    command=open_cart
).grid(row=0, column=1, padx=20, pady=20)

Button(
    frame,
    text="Wishlist",
    width=20,
    height=2,
    command=open_wishlist
).grid(row=0, column=2, padx=20, pady=20)

Button(
    frame,
    text="Orders",
    width=20,
    height=2,
    command=open_orders
).grid(row=1, column=0, padx=20, pady=20)

Button(
    frame,
    text="Payment",
    width=20,
    height=2,
    command=open_payment
).grid(row=1, column=1, padx=20, pady=20)

Button(
    frame,
    text="Delivery",
    width=20,
    height=2,
    command=open_delivery
).grid(row=1, column=2, padx=20, pady=20)

Button(
    frame,
    text="Ratings",
    width=20,
    height=2,
    command=open_ratings
).grid(row=2, column=0, padx=20, pady=20)

Button(
    frame,
    text="Recommendation",
    width=20,
    height=2,
    command=open_recommendation
).grid(row=2, column=1, padx=20, pady=20)

Button(
    root,
    text="Logout",
    width=15,
    bg="red",
    fg="white",
    command=logout
).pack(pady=20)

root.mainloop()