# Database Design

## Overview

The app uses **Drift** (type-safe SQLite ORM) for local storage. All data is persisted in a single SQLite file at the device's documents directory.

---

## ER Diagram

```mermaid
erDiagram
    Products {
        int id PK
        text name
    }

    Boms {
        int id PK
        text name
        int productId FK
        datetime createdAt
    }

    BomComponents {
        int id PK
        int bomId FK
        text materialName
        real quantityPerUnit
    }

    ProductionBatches {
        int id PK
        text batchNumber
        int productId FK
        real expectedQuantity
        real actualQuantity
        text status
        datetime createdAt
    }

    Variances {
        int id PK
        int batchId FK
        real varianceQty
        text reason
        text remarks
        datetime createdAt
    }

    Products ||--o{ Boms : "has"
    Boms ||--o{ BomComponents : "contains"
    Products ||--o{ ProductionBatches : "used in"
    ProductionBatches ||--o| Variances : "may have"
```

---

## Table Descriptions

### Products
Stores the finished goods that can be manufactured.

| Column | Type | Constraints | Description |
|---|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique product ID |
| name | TEXT | NOT NULL, 1-200 chars | Product name |

---

### Boms
Bill of Materials — the recipe for producing a finished product.

| Column | Type | Constraints | Description |
|---|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique BOM ID |
| name | TEXT | NOT NULL, 1-200 chars | BOM name |
| productId | INTEGER | FOREIGN KEY → Products(id) | Associated product |
| createdAt | DATETIME | DEFAULT NOW | Creation timestamp |

---

### BomComponents
Individual raw material lines within a BOM.

| Column | Type | Constraints | Description |
|---|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique component ID |
| bomId | INTEGER | FOREIGN KEY → Boms(id) | Parent BOM |
| materialName | TEXT | NOT NULL, 1-200 chars | Raw material name |
| quantityPerUnit | REAL | NOT NULL | Qty needed per 1 finished unit |

**Business Rules:**
- No duplicate materialName within the same bomId
- quantityPerUnit must be > 0

---

### ProductionBatches
A manufacturing run targeting a specific finished product quantity.

| Column | Type | Constraints | Description |
|---|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique batch ID |
| batchNumber | TEXT | NOT NULL | Human-readable identifier |
| productId | INTEGER | FOREIGN KEY → Products(id) | Product being manufactured |
| expectedQuantity | REAL | NOT NULL, > 0 | Target units to produce |
| actualQuantity | REAL | NULLABLE | Actual units produced (set at completion) |
| status | TEXT | DEFAULT 'pending' | 'pending' or 'completed' |
| createdAt | DATETIME | DEFAULT NOW | Creation timestamp |

**Status Values:**
- `pending` — batch created, production not yet recorded
- `completed` — actual quantity has been entered

---

### Variances
Records the shortfall when actual production < expected production.

| Column | Type | Constraints | Description |
|---|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT | Unique variance ID |
| batchId | INTEGER | UNIQUE FK → ProductionBatches(id) | One variance per batch |
| varianceQty | REAL | NOT NULL | expectedQty - actualQty |
| reason | TEXT | NOT NULL | Reason from enum dropdown |
| remarks | TEXT | NULLABLE | Free-text additional notes |
| createdAt | DATETIME | DEFAULT NOW | Timestamp |

**Reason Enum Values:**
- Material Not Available
- Machine Breakdown
- Quality Issue
- Labour Issue
- Other

---

## Material Requirement Calculation

The material requirement for a batch is computed at runtime (not stored) using:

```
Required Qty for material = BomComponent.quantityPerUnit × ProductionBatch.expectedQuantity
```

**Example (Floor Cleaner 1L, qty = 100):**

| Material | Qty/Unit | Required |
|---|---|---|
| Chemical A | 0.8 | 80 |
| Fragrance | 0.05 | 5 |
| Bottle | 1.0 | 100 |
| Cap | 1.0 | 100 |

---

## Schema Creation (Drift generated)

```sql
CREATE TABLE products (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL CHECK(length(name) >= 1 AND length(name) <= 200)
);

CREATE TABLE boms (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  product_id INTEGER NOT NULL REFERENCES products(id),
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE bom_components (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  bom_id INTEGER NOT NULL REFERENCES boms(id),
  material_name TEXT NOT NULL,
  quantity_per_unit REAL NOT NULL
);

CREATE TABLE production_batches (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  batch_number TEXT NOT NULL,
  product_id INTEGER NOT NULL REFERENCES products(id),
  expected_quantity REAL NOT NULL,
  actual_quantity REAL,
  status TEXT NOT NULL DEFAULT 'pending',
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE variances (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  batch_id INTEGER NOT NULL UNIQUE REFERENCES production_batches(id),
  variance_qty REAL NOT NULL,
  reason TEXT NOT NULL,
  remarks TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
```
