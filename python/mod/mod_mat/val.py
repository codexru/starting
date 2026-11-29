def ask_number(eval):
    while True:
        try:
            num = int(input(eval))
        except ValueError:
            print("give a number")
        else:
            break
    return num