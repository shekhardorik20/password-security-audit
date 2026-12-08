# Simple Password Checker
# Checks length, character types, common passwords, and HIBP breach list
# If weak, suggests a strong 8-character password

import re
import hashlib
import urllib.request
import random
import string

# load common weak passwords from our wordlist file (from the audit project)
with open("small_list.txt") as f:
    common_passwords = set(f.read().splitlines())

password = input("Enter a password to check: ")

weak_reasons = []

# check length
if len(password) < 7:
    weak_reasons.append("password is too short, should be 7+ characters")

# check for uppercase
if re.search("[A-Z]", password) == None:
    weak_reasons.append("no uppercase letter found")

# check for lowercase
if re.search("[a-z]", password) == None:
    weak_reasons.append("no lowercase letter found")

# check for number
if re.search("[0-9]", password) == None:
    weak_reasons.append("no number found")

# check for symbol
if re.search("[^A-Za-z0-9]", password) == None:
    weak_reasons.append("no symbol found")

# check against common password list (100,000 real leaked passwords)
if password in common_passwords:
    weak_reasons.append("this is a very common password (found in wordlist)")

# check Have I Been Pwned using their API
sha1pwd = hashlib.sha1(password.encode('utf-8')).hexdigest().upper()
first5 = sha1pwd[0:5]
rest = sha1pwd[5:]

url = "https://api.pwnedpasswords.com/range/" + first5
result = urllib.request.urlopen(url)
data = result.read().decode('utf-8')

if rest in data:
    weak_reasons.append("this password was found in a real data breach (HIBP)")

# function to generate a strong 8-character password
def generate_strong_password():
    uppercase_letters = string.ascii_uppercase   # A to Z
    lowercase_letters = string.ascii_lowercase   # a to z
    numbers = string.digits                      # 0 to 9
    symbols = "@&$"

    new_password = ""
    new_password = new_password + random.choice(uppercase_letters)
    new_password = new_password + random.choice(lowercase_letters)
    new_password = new_password + random.choice(numbers)
    new_password = new_password + random.choice(symbols)

    all_characters = uppercase_letters + lowercase_letters + numbers + symbols
    for i in range(4):
        new_password = new_password + random.choice(all_characters)

    return new_password

# print final result
print("")
if len(weak_reasons) == 0:
    print("Result: STRONG password, no issues found")
else:
    print("Result: WEAK password")
    for reason in weak_reasons:
        print("-", reason)

    print("")
    print("Suggested strong password:", generate_strong_password())
