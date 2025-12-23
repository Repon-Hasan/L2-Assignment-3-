Query 1: JOIN
Requirement: Retrieve booking information along with Customer name and Vehicle name.
  
select 
    b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.status
from bookings b
inner join users u on b.user_id = u.user_id
inner join vehicles v on b.vehicle_id = v.vehicle_id
order by b.booking_id;




Query 2: EXISTS
Requirement: Find all vehicles that have never been booked.
select
    v.vehicle_id,
    v.name,
    v.type,
    v.model,
    v.registration_number,
    v.rental_price,
    v.status
from vehicles v
where not exists (
    select *
    from bookings b
    where b.vehicle_id = v.vehicle_id
)
order by v.vehicle_id asc;


Query 3: WHERE
Requirement: Retrieve all available vehicles of a specific type (e.g. cars).
select
    vehicle_id,
    name,
    type,
    model,
    registration_number,
    rental_price,
    status
from vehicles
where status = 'available'
  and type = 'car';


Query 4: GROUP BY and HAVING
Requirement: Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
select
    v.name as vehicle_name,
    count(b.booking_id) as total_bookings
from vehicles v
join bookings b
    on v.vehicle_id = b.vehicle_id
group by v.vehicle_id, v.name
having count(b.booking_id) > 2;
