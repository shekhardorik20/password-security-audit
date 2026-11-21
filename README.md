
# Password Strength and Cracking Audit

A hands-on security project testing password strength using real tools: strength scoring, offline cracking simulation, and breach database checks — all performed safely on isolated test accounts in a Kali Linux VM.

## Test Accounts

| User | Password | Type |
|---|---|---|
| testuser1 | `123456` | Known common password |
| testuser2 | `Rahul@123` | "Looks complex" pattern |
| testuser4 | `IpNSS8eCOu8KEwm4` | Randomly generated (16 chars) |

## Step 1: Strength Scoring (cracklib-check / pwscore)

| Password | cracklib-check | pwscore |
|---|---|---|
| `summer2024` | Failed — dictionary word | 0 |
| `Rahul@123` | Failed — dictionary word | 0 |
| `IpNSS8eCOu8KEwm4` | OK | 100 |

**Finding:** Adding numbers/symbols to a common word (like `Rahul@123`) does not make it strong — both scoring tools immediately flagged it.

## Step 2: Cracking with John the Ripper

Ran against a 100,000-word common password list (from rockyou.txt).

| Password | Cracked? | Time |
|---|---|---|
| `123456` | Yes | ~18 minutes |
| `Rahul@123` | No (survived this wordlist) | - |
| `IpNSS8eCOu8KEwm4` | No | - |

**Finding:** Even the weakest password took real time to crack because Kali uses yescrypt hashing, which is deliberately slow - showing why strong hashing algorithms matter, separate from password strength itself.

## Step 3: Have I Been Pwned Check

Checked using k-anonymity range queries (only the first 5 characters of the password's hash are ever sent - the real password/hash never leaves the local machine).

| Password | Found in Breach Data? |
|---|---|
| `IpNSS8eCOu8KEwm4` | Not found |

## Recommended Password Policy (NIST 800-63B based)

See policy.md for full recommendations.

## Conclusion

This audit shows that password "complexity" (capital letters, symbols, numbers) does not guarantee strength - length and randomness matter more. Common patterns, even when modified, are caught instantly by scoring tools and cracking software. Truly random, sufficiently long passwords remain both uncracked and absent from breach databases.
