# Real Estate Office Database System


![Database](https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Design](https://img.shields.io/badge/Model-ER_%26_Relational-FF6C37?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-2EA44F?style=for-the-badge)


A complete relational database design and MySQL implementation for a local residential real-estate office (modeled after the requirements of CSE 241 Project 3). This repository covers the full database lifecycle: conceptual Entity-Relationship (ER) modeling using Chen notation, logical relational schema mapping, database creation (DDL), realistic synthetic data population fulfilling specific edge cases (DML), and analytical business queries.

---

## Table of Contents

- [About the Database ](#about-the-database-what-it-does)
- [Repository Structure ](#repository-structure-what-is-where)
- [Database Schema Overview](#database-schema-overview)
- [Getting Started](#getting-started)
- [Analytical & Operational Queries](#analytical--operational-queries)
- [Credits & Acknowledgements](#credits--acknowledgements)

---

## About the Database 

This database is engineered to manage and track the core operations of a real estate firm, covering agents, client management, property inventory, and transactional sales:

* **Property & District Tracking:** Tracks detailed physical attributes of homes (`bedrooms`, `bathrooms`, `sq_ft`, `has_pool`, and `image` BLOB payloads) categorized by geographic `School_District`.
* **Client Management:** Separates clients into `Seller` and `Buyer` entities, tracking contact information as well as buyer-specific metrics like `preferred_city`, `max_budget`, and `min_bedrooms`.
* **Listing Lifecycle:** Manages the market status of properties through a dedicated `Listing` entity, capturing the `list_price`, `list_date`, and dynamic `status` (Available vs. Sold) linked to a specific listing agent and seller.
* **Agent Sales & Analytics:** Records finalized `Sale` transactions, capturing the final `sale_price` and `sale_date`. It supports complex agent dynamics by distinguishing between the mandatory `selling_agent` and the optional `buyer_agent`, enabling detailed performance tracking.

---

## Repository Structure 

* **`README.md`** — Repository documentation, architecture overview, setup instructions, and project credits.
* **`ER_diagram.pdf`** — The conceptual Entity-Relationship (ER) diagram illustrating entities, attributes, primary keys, and cardinality utilizing Chen notation.
* **`Relational_model.pdf`** — The logical relational schema diagram (in `dbdiagram.io` format) mapping all 7 tables, column data types, primary keys, and foreign key relationships.
* **`real_estate_schema_and_data.sql`** — The complete MySQL setup script containing `CREATE TABLE` (DDL) statements with referential integrity constraints and `INSERT` (DML) statements populated with synthetic testing data.
* **`test_queries.sql`** — The SQL script containing all analytical, property inventory, and transactional queries used to validate the database.
* **`query_outputs/`** — Directory containing screenshots of the MySQL execution results for every test query.

---

## Database Schema Overview

The logical model consists of **7 normalized tables**:

| Table Name | Entity Type | Primary Key | Foreign Keys | Description |
| :--- | :--- | :--- | :--- | :--- |
| **`School_District`** | Independent | `district_id` | *None* | Stores the `name` and `county` of local school districts. |
| **`Agent`** | Independent | `agent_id` | *None* | Stores authorized real estate agent details, `license_no`, and `hire_date`. |
| **`Seller`** | Independent | `seller_id` | *None* | Stores property owner contact information and `address`. |
| **`Buyer`** | Independent | `buyer_id` | *None* | Stores prospective buyer contact info, `max_budget`, and housing preferences. |
| **`Property`** | Dependent | `property_id` | `district_id` | Central physical property record tracking attributes, photos (BLOB), and location. |
| **`Listing`** | Dependent | `listing_id` | `property_id`, `seller_id`, `agent_id` | Tracks market availability, asking price, and the original listing date. |
| **`Sale`** | Dependent | `sale_id` | `listing_id`, `buyer_id`, `selling_agent_id`, `buyer_agent_id` | Records final transaction details, sale price, and the dual agent roles. |

---

## Getting Started

### Prerequisites
* **MySQL Server** (8.0+ recommended)
* **MySQL Workbench**, DBeaver, phpMyAdmin, or the MySQL CLI

### Installation & Execution

1. **Clone the repository:**
   ```bash
   git clone https://github.com/sunnywork124-ai/Real-Estate-Database.git
   cd Real-Estate-Database
   ```

2. **Initialize the database and sample data:**
   * Open your MySQL client and execute the `real_estate_schema_and_data.sql` script.
   * This will automatically create the `RealEstate_db` database, construct all 7 tables with foreign key constraints, and insert the synthetic dataset.

3. **Run the analytical queries:**
   * Open `test_queries.sql` in your MySQL editor and execute the queries individually to inspect the outputs.

---

## Analytical & Operational Queries

The `test_queries.sql` script provides solutions to the following assignment scenarios:

1. **Targeted City & Budget Search:** Finds addresses of homes currently for sale in "Bethlehem" costing between $200,000 and $250,000.
2. **Specific Amenities & District Search:** Finds addresses of homes in the "Parkland" school district with 4 or more bedrooms and no swimming pool.
3. **Top Agent by Sales Value:** Identifies the top-performing agent who sold the most property by total dollar value in the year 2004.
4. **Agent Performance Metrics:** Computes the average selling price and average days on the market (time from listing to sale) for each agent in 2004.
5. **BLOB Image Extraction:** Retrieves the binary image payload (`LONGBLOB`) for the most expensive house in the database.
6. **Transactional Sale Recording:** Uses a SQL `TRANSACTION` to securely record a new sale (inserting buyer, selling agent, buyer's agent, price, and date) while simultaneously updating the associated listing's status to 'Sold'.
7. **Agent Onboarding:** Standard operational `INSERT` query to add a newly hired real estate agent to the database.

---

## Credits & Acknowledgements

* **[dbdiagram.io](https://dbdiagram.io):** Used its web platform to build and visualize the logical Relational Model diagram.