-- JOIN
select b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.status
from bookings b
    inner join users u on b.user_id = u.user_id
    inner join vehicles v on b.vehicle_id = v.vehicle_id;
-- EXISTS
select *
from vehicles
where not exists (
        select booking_id
        from bookings
        where bookings.vehicle_id = vehicles.vehicle_id
    )
order by vehicle_id;
-- WHERE
select *
from vehicles
where type = 'car'
    and status = 'available';
-- GROUP BY and HAVING
select name as vehicle_name,
    count(b.booking_id) as total_bookings
from vehicles v
    join bookings b on v.vehicle_id = b.vehicle_id
group by name
having count(b.booking_id) > 2;