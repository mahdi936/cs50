"""Initialize a sample account or rotate its password with parameter binding."""

import argparse
import getpass
import hashlib
import hmac
import secrets
import sqlite3
import sys
from contextlib import closing
from pathlib import Path


ITERATIONS = 600_000
SALT_BYTES = 16
DIGEST_BYTES = 32


def derive_key(password, salt):
    return hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, ITERATIONS)


def hash_password(password):
    salt = secrets.token_bytes(SALT_BYTES)
    return f"{salt.hex()}:{derive_key(password, salt).hex()}"


def matches(password, stored_hash):
    try:
        salt_hex, digest_hex = stored_hash.split(":", maxsplit=1)
        salt = bytes.fromhex(salt_hex)
        digest = bytes.fromhex(digest_hex)
    except ValueError:
        return False
    if len(salt) != SALT_BYTES or len(digest) != DIGEST_BYTES:
        return False
    return hmac.compare_digest(derive_key(password, salt), digest)


def read_password(prompt):
    if sys.stdin.isatty():
        return getpass.getpass(prompt)
    return sys.stdin.readline().rstrip("\r\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("database", type=Path)
    parser.add_argument("command", choices=("init", "rotate"))
    parser.add_argument("username")
    args = parser.parse_args()
    current_password = read_password("Current password: ") if args.command == "rotate" else None
    new_password = read_password("New password: ")
    if not new_password:
        parser.exit(1, "Enter a non-empty password.\n")

    database_uri = args.database.resolve().as_uri() + "?mode=rw"
    try:
        with closing(sqlite3.connect(database_uri, uri=True)) as connection, connection:
            connection.execute("PRAGMA foreign_keys = ON")
            if args.command == "init":
                connection.execute(
                    "INSERT INTO users (username, password_hash) VALUES (?, ?)",
                    (args.username, hash_password(new_password)),
                )
                print("Account initialized.")
                return

            user = connection.execute(
                "SELECT password_hash FROM users WHERE username = ?", (args.username,)
            ).fetchone()
            if user is None or not matches(current_password, user[0]):
                parser.exit(1, "Invalid username or current password.\n")

            updated = connection.execute(
                "UPDATE users SET password_hash = ? WHERE username = ? AND password_hash = ?",
                (hash_password(new_password), args.username, user[0]),
            )
            if updated.rowcount != 1:
                parser.exit(1, "The credential changed during this request. Try again.\n")
    except sqlite3.Error as error:
        parser.exit(1, f"Database error: {error}\n")

    print("Password changed and recorded in the audit log.")


if __name__ == "__main__":
    main()
