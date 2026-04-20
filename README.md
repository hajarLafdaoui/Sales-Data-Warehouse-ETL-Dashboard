## 🗄️ Database Setup (SQL Server)

### Schema Design
- Star schema with 3 dimensions and 1 fact table
- DimDate, DimCustomer, DimProduct, FactSales
- Foreign key constraints for data integrity

### Load Process
- Cleaned CSV → SQL Server via Import Wizard
- 4 INSERT statements to populate dimension and fact tables
- Verified row counts and relationships

### Sample Queries
See `queries.sql` for:
- Yearly sales trends
- Top products by revenue
- Customer segment performance
- Monthly sales analysis