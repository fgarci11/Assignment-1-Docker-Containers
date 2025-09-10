CREATE TABLE trips (
    id SERIAL PRIMARY KEY,
    city TEXT NOT NULL,
    minutes INT NOT NULL,
    fare NUMERIC(6,2) NOT NULL
);
INSERT INTO trips (city, minutes, fare) VALUES
('Charlotte', 12, 12.50),
('Charlotte', 21, 20.00),
('New York', 9, 10.90),
('New York', 26, 27.10),
('San Francisco', 11, 11.20),
('San Francisco', 28, 29.30),
('Atlanta', 12, 9.50),
('Atlanta', 29, 27.80),
('Chicago', 8, 7.75),
('Chicago', 40, 35.90),
('Boston', 22, 20.10),
('Boston', 60, 58.25);