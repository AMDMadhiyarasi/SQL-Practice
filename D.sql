CREATE TABLE new_schema.driver (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(50),
    is_available VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);
CREATE TABLE new_schema.Stops (
    stop_id INT PRIMARY KEY,
    stop_name VARCHAR(50),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

CREATE TABLE new_schema.Assignments (
    assignment_id INT PRIMARY KEY,
    stop_id INT,
    driver_id INT,
    FOREIGN KEY (stop_id) REFERENCES Stops(stop_id),
    FOREIGN KEY (driver_id) REFERENCES driver(driver_id) 
);
sELECT latitude AS stop_latitude, longitude AS stop_longitude
INTO @stop_latitude, @stop_longitude
FROM Stops
WHERE stop_id = @your_stop_id;

UPDATE Assignments
SET driver_id = (
    SELECT driver_id
    FROM (
        SELECT driver_id, 
               ( 6371 * acos( cos( radians(@stop_latitude) ) * cos( radians(latitude) ) 
               * cos( radians(longitude) - radians(@stop_longitude) ) 
               + sin( radians(@stop_latitude) ) * sin( radians(latitude) ) ) ) AS distance
        FROM Driver
        WHERE is_available = 1
        ORDER BY distance ASC
        LIMIT 1
    ) AS nearest_driver
)
WHERE stop_id = @your_stop_id;


insert into new_schema.driver values(1234,'Babu Murugan','yes',28.31,12.48);
insert into new_schema.driver values(1904,'Raja Gaanesh','yes',28.11,12.67);
insert into new_schema.driver values(1000,'John Britto','yes',20.1,12.90);

insert into new_schema.stops values(1904,'Dwarka station',28.112,11.67);
insert into new_schema.stops values(1000,'Gate',18.1,12.90);
insert into new_schema.stops values(002,'Zudd',19.1,23.45);

insert into new_schema.assignments values(01,1904,1234);
insert into new_schema.assignments values(02,1000,1000);
insert into new_schema.assignments values(03,002,1234);
