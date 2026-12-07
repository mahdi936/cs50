"""Move 30 units between two accounts in the lecture's sample database."""

import argparse
import sqlite3
from contextlib import closing
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("database", type=Path, help="A copy of the lecture's bank.db")
    args = parser.parse_args()
    database_uri = args.database.resolve().as_uri() + "?mode=rw"

    with closing(sqlite3.connect(database_uri, uri=True, timeout=5)) as connection, connection:
        connection.execute("BEGIN IMMEDIATE")
        debit = connection.execute(
            "UPDATE accounts SET balance = balance - 30 WHERE id = 3 AND balance >= 30"
        )
        if debit.rowcount != 1:
            parser.exit(1, "The source account has insufficient funds or does not exist.\n")

        credit = connection.execute("UPDATE accounts SET balance = balance + 30 WHERE id = 1")
        if credit.rowcount != 1:
            parser.exit(1, "The destination account does not exist.\n")

    print("Transfer committed.")


if __name__ == "__main__":
    main()
