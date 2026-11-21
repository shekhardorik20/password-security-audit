# Recommended Password Policy (based on NIST 800-63B)

1. Minimum password length: 12 characters - length matters more than complexity.
2. Do not force mandatory mixes of uppercase, numbers, and symbols - these rules push users toward predictable patterns (e.g. Rahul@123).
3. Check new passwords against known breach databases (e.g. Have I Been Pwned) and block any matches.
4. Do not force periodic password resets - only require a reset if a breach is suspected or confirmed.
5. Allow long passphrases, spaces, and passwords up to at least 64 characters.
6. Store passwords using a slow, salted hashing algorithm (e.g. yescrypt, bcrypt, or Argon2) - never store passwords in plain text.

## Findings from this audit that support these recommendations
- summer2024 and Rahul@123 both failed cracklib/pwscore checks despite looking "complex."
- 123456 was cracked by John the Ripper in ~18 minutes using a small common-password wordlist.
- A randomly generated 16-character password scored 100/100 and was not found in any breach database.
