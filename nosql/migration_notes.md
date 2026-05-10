# Database Migration Notes: SQL to NoSQL

This document outlines the strategic decisions made during the transition from the relational model (PostgreSQL) to the document-oriented model (MongoDB).

## 1. Architectural Strategy: Hybrid Approach
We utilized a **Hybrid Approach**, combining **Embedding** for performance and **Referencing** for data consistency and scalability.

### Embedding (In-Document)
To minimize expensive JOIN operations and take advantage of MongoDB's document structure, we embedded entities that are logically part of a parent object:

- **Cinema ➔ Halls ➔ Seats:** A hierarchical structure where halls and their physical seating layouts are stored within the Cinema document. This allows the system to retrieve the entire cinema configuration in a single read.
- **Movie ➔ Rating & Genres:** Static metadata like age ratings and genre arrays are embedded directly in the Movie document, eliminating the need for junction tables (like `movie_genre`).
- **Booking ➔ Payment & Tickets:** Transactional data is aggregated. A single Booking document contains the nested `payment` status and an array of `tickets`, ensuring that all data for a customer's receipt is stored together.

### Referencing (Cross-Collection)
We used **Manual References** (via `ObjectId`) for dynamic or high-cardinality relationships:

- **Showtime ➔ Movie:** Uses `movie_id` to link to the central movie catalog. This prevents data duplication when a movie has hundreds of sessions.
- **Booking ➔ Customer & Showtime:** Bookings reference the customer and the specific session. This keeps the Customer document small and prevents it from exceeding the 16MB BSON limit as the user makes more purchases.
- **Staff ➔ Cinema:** Employees reference their cinema branch via `cinema_id`, allowing for easy personnel management across different locations.

## 2. Key Data Transformations
- **Junction Table Elimination:** The Many-to-Many relationship between Movies and Genres was replaced by a simple string array `["Sci-Fi", "Action"]` within the Movie document.
- **1:1 Relationship Consolidation:** The SQL `booking` and `payment` tables were merged into a single document where payment is a sub-object.
- **Standardized Formats:** All timestamps (e.g., `start_time`, `date`) are stored in **ISO 8601 UTC** format to ensure time zone consistency.

## 3. Performance Gains
- **Read Latency:** Most application views (e.g., "View Cinema Details" or "My Tickets") now require **1 query** instead of multiple SQL JOINs.
- **Write Integrity:** Atomic updates within a single document (like updating a booking status and payment simultaneously) ensure consistency without complex multi-table transactions.