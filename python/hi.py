# calc whit mod
from mod.mod_mat.est import *
from mod.mod_mat.val import *
from os import system

system("clear")
system("echo 'bitch'\n")

print("Hi, What's up")
name = input("Enter your name: ")
print(f"Hello {name}\n")

print("Option's")
print("1) add\n2) red\n3) mul\n4) div")
cho = ask_number("Give a option: ")


op(cho)
