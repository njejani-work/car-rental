insert into cities (name) values ('Mumbai'), ('Pune'), ('Delhi');

insert into branches (city_id, name) values
  (1, 'Andheri'), (1, 'Bandra'),
  (2, 'Baner'), (2, 'Viman Nagar'),
  (3, 'Dwarka'), (3, 'Saket');

insert into car_models (make, name, type) values
  ('Hyundai', 'Creta', 'suv'),
  ('Maruti Suzuki', 'Swift', 'hatchback');

insert into variants (model_id, transmission, fuel, seats, daily_rate_paise, deposit_paise) values
  (1, 'manual', 'petrol', 5, 240000, 500000),
  (1, 'automatic', 'petrol', 5, 280000, 500000),
  (1, 'automatic', 'diesel', 5, 310000, 500000),
  (2, 'manual', 'petrol', 5, 140000, 300000);

insert into cars (variant_id, branch_id, registration_number) values
  (1, 1, 'DEMO-0001'), (1, 1, 'DEMO-0002'), (2, 1, 'DEMO-0003'),
  (3, 3, 'DEMO-0004'), (4, 3, 'DEMO-0005'), (4, 5, 'DEMO-0006');

  insert into customers (full_name, email, phone, licence_number, licence_expires_on) values
  ('Asha Demo', 'asha@example.com', '+919000000001', 'DEMO-LICENCE-1', '2035-01-01'),
  ('Ravi Demo', 'ravi@example.com', '+919000000002', 'DEMO-LICENCE-2', '2035-01-01');

insert into extras (name, daily_rate_paise) values
  ('Child seat', 15000), ('Extra driver', 20000);

insert into bookings
  (customer_id, branch_id, variant_id, car_id, starts_at, ends_at, blocked_until, status, rental_paise, deposit_paise)
values
  (1, 1, 1, 1, '2027-01-08 10:00+05:30', '2027-01-10 10:00+05:30', '2027-01-10 12:00+05:30', 'confirmed', 480000, 500000);

insert into booking_extras (booking_id, extra_id, amount_paise) values (1, 1, 30000);