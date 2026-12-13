cat > README.md << 'EOF'
# Password Strength and Cracking Audit

A hands-on security project testing password strength using real tools: strength scoring, offline cracking simulation, breach database checks, and two automation scripts - all performed safely on isolated test accounts in a Kali Linux VM.

## Test Accounts

| User | Password | Type |
|---|---|---|
| testuser1 | 123456 | Known common password |
| testuser2 | Rahul@123 | Looks complex pattern |
| testuser4 | IpNSS8eCOu8KEwm4 | Randomly generated 16 chars |

## Step 1: Strength Scoring

Password summer2024 failed cracklib-check and pwscore (dictionary word).
Password Rahul@123 failed cracklib-check and pwscore (dictionary word).
Password IpNSS8eCOu8KEwm4 passed cracklib-check and scored 100 on pwscore.

Finding: Adding numbers or symbols to a common word does not make it strong.

## Step 2: Cracking with John the Ripper

Password 123456 was cracked in about 18 minutes.
Password Rahul@123 was not cracked.
Password IpNSS8eCOu8KEwm4 was not cracked.

Finding: Even the weakest password took real time to crack because Kali uses yescrypt hashing, which is deliberately slow.

## Step 3: Have I Been Pwned Check

Password IpNSS8eCOu8KEwm4 was not found in any known breach.

## check_password.sh

A Bash script that automates cracklib-check, pwscore, and HIBP checking into one command.

Requirements: sudo apt install libpwquality-tools cracklib-runtime

Usage: chmod +x check_password.sh then ./check_password.sh yourpassword

## check_password.py

A Python script that checks length, character variety, a common password list, and Have I Been Pwned, then prints a weak or strong verdict.

Usage: python3 check_password.py

## Password Policy

See policy.md for full NIST 800-63B based recommendations.

## Conclusion

This audit shows that password complexity alone does not guarantee strength. Length and randomness matter more. The accompanying scripts automate these findings into reusable tools.

## Screenshots

![Test users created](screenshots/1%20image.png)
Test user accounts created on the system (testuser1-4)

![Strength scoring results](screenshots/2%20image.png)
cracklib-check and pwscore comparison - weak passwords failed, strong password scored 100

![John the Ripper crack result](screenshots/3%20image.png)
123456 cracked by John the Ripper in ~18 minutes

![HIBP check](screenshots/4%20image.png)
Have I Been Pwned check - no match found for strong password

![Python script running](screenshots/5%20image.png)
check_password.py script running and producing a verdict

![Test users created](screenshots/1%20image.png)
Test user accounts created on the system
