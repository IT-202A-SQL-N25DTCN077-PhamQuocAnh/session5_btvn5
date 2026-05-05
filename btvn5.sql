create database customer_managementdb;

use customer_managementdb;

create table customers(
	id int auto_increment primary key,
    user_name varchar(255) not null,
    trust_score tinyint check (trust_score between 0 and 100) default 0,
    total_order int check (total_order >= 0) default 0
);

insert into customers(user_name,trust_score,total_order) values
('Nguyễn Văn An',5, 1120),  
('Trần Thị Bình',88, 485),  
('Lê Hoàng Cường',75, 250),    
('Phạm Ngọc Dung',60, 235),  
('Hoàng Văn Em', 45, 102),  
('Vũ Thị Phương',30, 5),    
('Đặng Quốc Huy',100, 2200),  
('Bùi Thanh Hà',82, 617),    
('Ngô Minh Khang',15, 33),     
('Đỗ Thị Lan',55, null);  

 -- drop table customers;
select user_name, total_order,
	case 
		when total_order is null then 'NEW'
		when total_order > 500 then 'DIAMOND'
        when total_order between 100 and 500 then 'GOLD'
        when total_order < 100 then 'SILVER'
	else 'UNRANKED'
    end as 'rank'
from customers;
-- sử dụng case when then else end để chủ động rẽ nhánh logic ra nếu total_order > 500 thì sẽ in ra diamond, trong khoảng 100 - 500 thì sẽ in ra gold và bé hơn 100 thì sẽ in ra silver, các giá trị không nằm  trong logic (invalid value)
-- thì sẽ được gán laf unrank sau đó dùng alias 'rank' để đặt tên cột tạm thời cho bảng này
-- sử lí dữ liệu có giá trị null: sẽ có 1 logic sử lí giá trị null đặt đầu tiên nếu là null thì sẽ in ra là NEW để tránh nhầm lẫn báo cáo, giá trị unrank chỉ sử dụng cho các giá trị không phù hợp, đặc biệt