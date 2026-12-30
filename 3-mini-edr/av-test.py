import hashlib
import platform
import time
from pathlib import Path

# Continue only on Windows
system = platform.system()

if system != "Windows":
    print(f"{system} detected. This script is intended for Windows.")
    raise SystemExit(1)

print("Windows detected. The script will continue.")

# EICAR antivirus test string. It is intended to be detected by antivirus software.
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Calculate the SHA-256 hash and display a VirusTotal link for it
sha256_hash = hashlib.sha256(eicar_str.encode("ascii")).hexdigest()
print(f"[*] EICAR SHA-256: {sha256_hash}")
print(f"[*] VirusTotal: https://www.virustotal.com/gui/file/{sha256_hash}")

# Create the file in the same directory as this script
filename = Path(__file__).resolve().parent / "AV-TEST-NOT-DANGEROUS.txt"

try:
    filename.write_text(eicar_str, encoding="ascii")
    print(f"[*] Test file written to: {filename}")
except OSError as e:
    print(f"[!] Could not create the test file: {e}")
    raise SystemExit(1)

# Give the antivirus software a short time to respond
time.sleep(3)

# Check whether the file still exists and can be read
try:
    if not filename.exists():
        print("[!] The test file is no longer present. Antivirus software may have removed or quarantined it.")
    else:
        file_contents = filename.read_text(encoding="ascii")

        if file_contents == eicar_str:
            print("[*] The file is still present and its contents match the EICAR test string.")
            print("[*] This alone does not mean antivirus protection is absent; check the logs as well.")
        else:
            print("[!] The file is still present, but its contents do not match the test string.")

except OSError as e:
    print(f"[!] Could not read the file: {e}")
    print("[!] Antivirus software may have removed or quarantined it.")

