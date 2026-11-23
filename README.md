
## check_password.sh

A Bash script that automates the manual password-checking steps from this audit into one command.

### What it does

Runs three checks on a password you provide:
1. **cracklib-check** - checks if the password is based on a dictionary word or common pattern
2. **pwscore** - gives the password a numeric strength score (0-100)
3. **Have I Been Pwned check** - hashes the password with SHA-1, sends only the first 5 characters (k-anonymity), and checks if the password has appeared in a known data breach

### Requirements

```bash
sudo apt install libpwquality-tools cracklib-runtime
```

### Usage

```bash
chmod +x check_password.sh
./check_password.sh <your_password>
```

Example:
```bash
./check_password.sh 123456
```

### Example Output

```
Checking password: 123456

---- cracklib-check ----
123456: it is too simplistic/systematic

---- pwscore ----
Password quality check failed

---- Have I Been Pwned ----
FOUND in a breach: 1E4C9B93F3F0682250B6CF8331B7EE68FD8:23981298
```

### Why this script exists

Earlier in this project, these three checks were run manually, one command at a time (`echo | cracklib-check`, `echo | pwscore`, then manually hashing and curling HIBP). This script combines all three into a single reusable command, so any password can be checked with one line instead of six.
