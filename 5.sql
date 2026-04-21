create database m;
use m;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);
INSERT INTO Rooms VALUES 
(101, 'Phòng View Biển'), 
(102, 'Phòng Suite VIP'), 
(103, 'Phòng Tiêu Chuẩn'),
(104, 'Phòng Tầng Hầm'), 
(105, 'Phòng Không Cửa Sổ');
INSERT INTO Bookings VALUES 
(1, 101), (2, 102), (3, 103), (4, 101), (5, 102);
select r.room_id,room_name from Rooms as r
left join Bookings as b 
on b.room_id = r.room_id
where b.booking_id is null;