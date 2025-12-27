# PostgreSQL Queries Explanation

## Overview

This project contains a `queries.sql` file utilizing core SQL concepts of Postgres.
Each query solves a specific task using relational database clauses such as JOIN,
EXISTS, WHERE, GROUP BY, and HAVING.

---

## Query 1: JOIN

**Purpose:** Retrieve complete booking information along with customer and vehicle details by combining multiple related tables.

**Query:**

```postgresql
select b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.status
from bookings b
inner join users u on b.user_id = u.user_id
inner join vehicles v on b.vehicle_id = v.vehicle_id;
```

**Explanation:** This query uses the `INNER JOIN` clause to combine data from the bookings, users, and vehicles tables.

-   The bookings table stores booking details.
-   The users table contains customer information.
-   The vehicles table contains vehicle information.

INNER JOIN ensures that only records with matching values in all three tables are returned.
This produces a complete booking report with customer and vehicle information included.

---

## Query 2: EXISTS

**Purpose:** Find vehicles that have never been booked.

**Query:**

```postgresql
select *
from vehicles
where not exists (
    select booking_id
    from bookings
    where bookings.vehicle_id = vehicles.vehicle_id
)
order by vehicle_id;
```

**Explanation:** This query uses the `NOT EXISTS` clause to check whether a vehicle has any related booking.

-   The subquery searches for a booking linked to each vehicle.
-   If no booking exists, the vehicle is included in the result.

This approach is commonly used to detect missing relationships between tables and is
efficient for such checks.

---

## Query 3: WHERE

**Purpose:** Retrieve all available cars from the vehicles table.

**Query:**

```postgresql
select *
from vehicles
where type = 'car'
    and status = 'available';
```

**Explanation:** The `WHERE clause` filters rows based on specific conditions.

-   It selects vehicles where the type is car.
-   It ensures the vehicle status is available.

WHERE works at the row level and is used to retrieve only relevant records that satisfy
the given conditions.

---

## Query 4: GROUP BY and HAVING

**Purpose:** Identify vehicles that have been booked more than two times.

**Query:**

```postgresql
select name as vehicle_name,
    count(b.booking_id) as total_bookings
from vehicles v
join bookings b on v.vehicle_id = b.vehicle_id
group by name
having count(b.booking_id) > 2;
```

**Explanation:** This query performs aggregation to analyze booking frequency per vehicle.

-   `GROUP BY` groups rows based on vehicle name.
-   `COUNT` calculates the total number of bookings for each vehicle.
-   `HAVING` filters the grouped results to include only vehicles with more than two bookings.

HAVING is required because aggregate functions cannot be used inside the WHERE clause.

---
