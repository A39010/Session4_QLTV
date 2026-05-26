create table Books(
    book_id serial primary key ,
    title text,
    author varchar(50) not null ,
    category varchar(50) not null ,
    publish_year int,
    price numeric(10,3) check ( price >0 ),
    stock int

);

INSERT INTO Books (title, author, category, publish_year, price, stock)
VALUES
    ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
    ('Học SQL qua ví dụ', 'Trần Thị Hạnh', 'CSDL', 2020, 125000, 12),
    ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
    ('Phân tích dữ liệu với Python', 'Lê Quốc Bảo', 'CNTT', 2022, 180000, NULL),
    ('Quản trị cơ sở dữ liệu', 'Nguyễn Thị Minh', 'CSDL', 2021, 150000, 5),
    ('Học máy cho người mới bắt đầu', 'Nguyễn Văn Nam', 'AI', 2023, 220000, 8),
    ('Khoa học dữ liệu cơ bản', 'Nguyễn Văn Nam', 'AI', 2023, 220000, NULL);

--1. Tăng giá 10% cho những sách xuất bản từ năm 2021 trở đi và có price < 200000
update Books
set price =price*1.1
where  publish_year >= 2021 and price < 200000;

--2. Với những sách có stock IS NULL, cập nhật stock = 0
update Books
set stock =0
where stock is null;

--Liệt kê danh sách sách thuộc chủ đề CNTT hoặc AI có giá trong khoảng 100000 - 250000
--Sắp xếp giảm dần theo price, rồi tăng dần theo title
SELECT *
FROM Books
WHERE category IN('CNTT','AI')
  OR price BETWEEN 100000 AND 250000
ORDER BY price DESC, title ASC;


--4. Tìm các sách có tiêu đề chứa từ “học” (không phân biệt hoa thường)
select *from Books
where title ilike ('%học%');

--5. Liệt kê các thể loại duy nhất (DISTINCT) có ít nhất một cuốn sách xuất bản sau năm 2020
SELECT DISTINCT category
FROM Books
WHERE publish_year > 2020;

--6. Chỉ hiển thị 2 kết quả đầu tiên, bỏ qua 1 kết quả đầu tiên (dùng LIMIT + OFFSET)
select *
from Books
limit 2 offset 1;







