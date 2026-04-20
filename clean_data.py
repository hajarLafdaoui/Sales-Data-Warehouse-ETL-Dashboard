import pandas as pd


df = pd.read_csv('superstore.csv')

print("Original data shape:", df.shape)
print("\nFirst 5 rows:")
print(df.head())

# Check for missing values
print("\nMissing values per column:")
print(df.isnull().sum())

# Remove rows with missing values in key columns
df = df.dropna(subset=['Row ID', 'Order ID', 'Sales'])

# Convert Order Date to proper date format
df['Order Date'] = pd.to_datetime(df['Order Date'], errors='coerce')

# Remove rows where date conversion failed
df = df.dropna(subset=['Order Date'])

# Remove duplicate rows
df = df.drop_duplicates()

# Create a clean date column (just the date part)
df['Order Date Clean'] = df['Order Date'].dt.date

# See the result
print("\nCleaned data shape:", df.shape)
print("\nFirst 5 rows (cleaned):")
print(df.head())

# Save the cleaned data to a new file
df.to_csv('superstore_cleaned.csv', index=False)

print("\n✅ DONE! Cleaned file saved as 'superstore_cleaned.csv'")