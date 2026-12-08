# Simple Password Checker
# Checks length, character types, common passwords, and HIBP breach list
# If weak, suggests a strong random password

import re
import hashlib
import urllib.request
import random
import string

with open("small_list.txt") as f:
    common_passwords = set(f.read().splitlines())

password = input("Enter a password to check: ")

weak_reasons = []

if len(password) < 7:
    weak_reasons.append("password is too short, should be 7+ characters")

if re.search("[A-Z]", password) == None:
    weak_reasons.append("no uppercase letter found")

if re.search("[a-z]", password) == None:
    weak_reasons.append("no lowercase letter found")

if re.search("[0-9]", password) == None:
    weak_reasons.append("no number found")

if re.search("[^A-Za-z0-9]", password) == None:
    weak_reasons.append("no symbol found")

if password in common_passwords:
    weak_reasons.append("this is a very common password (found in wordlist)")

sha1pwd = hashlib.sha1(password.encode('utf-8')).hexdigest().upper()
first5 = sha1pwd[0:5]
rest = sha1pwd[5:]

url = "https://api.pwnedpasswords.com/range/" + first5
result = urllib.request.urlopen(url)
data = result.read().decode('utf-8')

if rest in data:
    weak_reasons.append("this password was found in a real data breach (HIBP)")

def generate_strong_password(length=16):
    characters = string.ascii_letters + string.digits + string.punctuation
    new_password = ""
    for i in range(length):
        new_password = new_password + random.choice(characters)
    return new_password

print("")
if len(weak_reasons) == 0:
    print("Result: STRONG password, no issues found")
else:
    print("Result: WEAK password")
    for reason in weak_reasons:
        print("-", reason)

    print("")
    print("Suggested strong password:", generate_strong_password())
