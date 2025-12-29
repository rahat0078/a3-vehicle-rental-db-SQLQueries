-- Query 1: Retrieve booking information along with: customer name and vehicle name.
select bookings.booking_id, users.name as customer_name, vehicles.name as vehicle_name,
  bookings.start_date, bookings.end_date, bookings.status from bookings 
inner join users using(user_id) 
inner join vehicles using(vehicle_id)

-- Query 2: Find all vehicles that have never been booked.
select * from vehicles
where not exists (
  select * from bookings
  where bookings.vehicle_id = vehicles.vehicle_id
  )
-- Query 3: Retrieve all available vehicles of a specific type (e.g. cars).
select * from vehicles
  where vehicles.status = 'available' and vehicles.type = 'car'

-- Query 4: Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
select v.name as vehicle_name, count(b.booking_id) as total_bookings
from vehicles as v
join bookings as b on v.vehicle_id = b.vehicle_id
group by v.name
having count(b.booking_id) > 2;
