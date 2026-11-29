from .op import *
from .val import *

def op(x):
    num1 = ask_number("input first number: ")
    num2 = ask_number("input second number: ")

    if x == 1 and x in [1, 2, 3, 4]:
        value = add(num1, num2)
        print(value)

    elif x == 2 and x in [1, 2, 3, 4]:
        value = red(num1, num2)
        print(value)

    elif x == 3 and x in [1, 2, 3, 4]:
        value = mul(num1, num2)
        print(value)

    elif x == 4 and x in [1, 2, 3, 4]:
        value = div(num1, num2)
        print(value)

    else:
        print("Option does not exist or is unavailable")