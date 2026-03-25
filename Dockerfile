FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\n\
def isHappy(n):\n\
    check = []\n\
    while n != 1:\n\
        if n in check:\n\
            return False\n\
        check.append(n)\n\
        total = 0\n\
        for digit in str(n):\n\
            num = int(digit)\n\
            total += num * num\n\
        n = total\n\
    return True\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]