import pandas as pd
# AML Project - Data Loading & Basic Cleaning

# Load dataset sample from compressed AML file
df = pd.read_csv(
    r"C:\Users\joooj\Downloads\trans_3000p2_list.txt.bz2",
    compression='bz2',
    nrows=100000
)

# -----------------------------------------------------
# Basic Exploration


print("\n First 5 Rows")
print(df.head())

print("\n Dataset Shape")
print(df.shape)

print("\n Dataset Info")
print(df.info())

print("\n Missing Values")
print(df.isnull().sum())

print("\n Statistical Summary")
print(df.describe())

# -----------------------------------------------------
# Basic Cleaning


# column names
df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_")
)

# time
df["timestamp"] = pd.to_datetime(df["timestamp"])

# Remove duplicate 
df.drop_duplicates(inplace=True)


df.to_csv(r"C:\Users\joooj\OneDrive\سطح المكتب\DA\aml_cleaned_dataset.csv", index=False)

print("\n AML cleaned dataset exported successfully!")
print(df.shape)