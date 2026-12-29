"""Clean the raw sales file so Hive can split it on commas.

Reproduces the cleaning originally done by hand in Excel and OpenRefine.
"""
import csv
from pathlib import Path

DATA = Path(__file__).resolve().parent.parent / "data"
SOURCE = DATA / "sales_records_1_ADTA5240.csv"
TARGET = DATA / "sales_records_cleaned.csv"


def main():
    # The raw file is Windows-1252; the cleaned file is written as UTF-8 for Hive
    with SOURCE.open(encoding="cp1252", newline="") as src, \
         TARGET.open("w", encoding="utf-8", newline="") as dst:
        reader = csv.DictReader(src)
        fields = ["Zipcode" if f == "Postal Code" else f for f in reader.fieldnames]
        writer = csv.writer(dst)
        writer.writerow(fields)
        for row in reader:
            row["Product Name"] = row["Product Name"].replace(",", "-").rstrip(" ")
            row["Postal Code"] = row["Postal Code"].zfill(5)  # restore leading zeros
            writer.writerow(row[f] for f in reader.fieldnames)
    print(f"Wrote {TARGET}")


if __name__ == "__main__":
    main()
