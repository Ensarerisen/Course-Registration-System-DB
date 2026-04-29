# 🎓 Course Registration System - Relational Database Design



This project represents a complete, robust database engine designed for university course registrations. It actively manages complex business rules such as capacity limits, prerequisite chains, and automated waitlist queues.



## 🚀 Core Business Rules Managed by the DB

* **Capacity & Waitlists:** Sections are strictly bound by physical room capacity. Overflow automatically routes students to a sequential `WAITLIST`.

* **Prerequisite Enforcement:** The `COURSE_PREREQUISITE` self-referencing table ensures students meet hierarchical course requirements before enrollment.

* **Conflict Prevention:** Enrollments are verified against `SECTION_MEETING` schedules to prevent overlapping time slots.

* **Cross-Listing:** N:M relationships allow courses to be offered across multiple departments seamlessly.



## 📐 Database Architecture & Normalization

The database consists of **15 interconnected entities** and is strictly normalized to **Boyce-Codd Normal Form (BCNF  3.5NF)**.



### Entity Highlights:

* **Academic Entities:** `DEPARTMENT`, `COURSE`, `INSTRUCTOR`, `TERM`

* **Physical Entities:** `BUILDING`, `ROOM`, `TIME_SLOT`

* **Transactional Entities:** `SECTION`, `ENROLLMENT`, `WAITLIST`



*Why BCNF?*

All non-key attributes are fully functionally dependent on the primary key, eliminating transitive dependencies and update anomalies. For example, the many-to-many relationship in `COURSE_DEPARTMENT` utilizes a composite key `(COURSE_ID, DEPARTMENT_ID)` as the sole determinant.



## 📂 Repository Structure

* `SQL_Scripts/01_Schema_Setup.sql` : Contains complete DDL scripts, constraints, and non-clustered performance indexes.

* `SQL_Scripts/02_Data_Seeds.sql` : DML scripts for populating realistic test data.

* `SQL_Scripts/03_Views_and_Analytics.sql` : Pre-compiled views for institutional reporting (e.g., Student Credit Loads, Instructor Workloads).

