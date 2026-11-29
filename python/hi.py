# calc
from mod.mod_mat.val import *

print("Hi, What's up")
name = input("Enter your name: ")
print(f"Hello {name}")



num1 = ask_number("give me a first: ")
num2 = ask_number("give me a second: ")

def su(x, y):
    add = x + y
    return add

val = su(num1, num2)
print(val)