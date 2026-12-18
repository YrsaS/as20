#!/usr/bin/env python3
# -*- -*- -*-

import secrets
import hashlib

def generate_secret_number_string(length=11):

    return ''.join(secrets.choice("0123456789") for X in range(length))

def md5_hash(text):

    return hashlib.md5(text.encode()).hexdigest()

    
def main():
    for _ in range(10):
        password = generate_secret_number_string(11)
        print(md5_hash(password))

if __name__ == "__main__":
    main()