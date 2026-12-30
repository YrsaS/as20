## AV/EDR Malware-Test Demonstration

### Files

- `av-test.py` — Checks the operating system, calculates a SHA-256 hash, creates an antivirus test file, and checks whether the file is still present.
- `get-telemetry.ps1` — Retrieves Windows Defender events 1116 and 1117 from the Defender log.
- `dump.png` — Screenshot of the script output and relevant Windows Defender log events.

> Use only the standard, harmless antivirus test file. Do not publish real malware samples or sensitive log data.

## How to Run

python .\av-test.py

.\get-telemetry.ps1


## Result

[screenshot] (dump.png)

