# Step 1: Core Database & Key Concepts

## 1. Visual Analogy (HTML Form -> Database)
Think of a relational database like an organized digital filing cabinet for your College Event Registration website:

* **Database (`techfest.db`):** The entire filing cabinet holding all event data.
* **Table (`registrations`, `events`):** A single folder or spreadsheet inside the cabinet.
* **Column (Field):** Vertical categories matching your HTML form inputs (`full_name`, `email`, `college`).
* **Row (Record):** One horizontal entry representing a single student who submitted the form.

## 2. Common SQLite Data Types
| HTML Form Input | SQL Data Type | Example |
| :--- | :--- | :--- |
| `<input type="number">` | `INTEGER` | `101`, `500` |
| `<input type="text">` / `<input type="email">` | `TEXT` | `'Aarav Patel'` |
| Price / Percentage | `REAL` | `99.50` |

## 3. Key Concepts
* **Primary Key (PK):** A unique ID column (`reg_id`) that identifies every single row. No two rows can have the same Primary Key, and it can never be empty (`NULL`).
* **Foreign Key (FK):** A column in one table (`registrations.event_id`) that points to the Primary Key of another table (`events.event_id`) to link them together without repeating text.
