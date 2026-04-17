CREATE DATABASE myDatabase;
USE myDatabase;

-- Câu 1 --
-- Tạo bảng categories
CREATE TABLE categories(
category_id int primary key auto_increment,
category_name varchar(100) unique,
category_description varchar(255),
category_status int check (status in (0, 1)) default 1
);

-- Tạo bảng posts
CREATE TABLE posts(
post_id int primary key auto_increment,
post_title varchar(150) not null,
post_content varchar(255) not null,
post_status int check (status in (0, 1)) default 1,
category_id int not null check (category_id > 0),
foreign key(category_id) references categories(category_id)
);

-- Thêm cột created_at vào bảng posts --
alter table posts
add created_at datetime;

-- Điều chỉnh lại kiểu dữ liệu của post_content --
alter table posts
modify post_content text not null;

-- Câu 2 --
-- Thêm dữ liệu --
insert into categories (category_id, category_name, category_description, category_status)
values
(1, 'Công nghệ', 'Các bài viết về công nghệ mới', 1),
(2, 'Giáo dục', 'Nội dung liên quan đến học tập', 1),
(3, 'Giải trí', 'Tin tức phim ảnh, âm nhạc', 0);

insert into posts (post_id, post_title, post_content, post_status, category_id)
values
(1, 'Xu hướng AI 2026', 'Bài viết phân tích các xu hướng trí tuệ nhân tạo trong năm 2026...', 1, 1),
(2, 'Học lập trình cho người mới', 'Hướng dẫn cơ bản để bắt đầu học lập trình từ con số 0...', 1, 2),
(3, 'Top phim hay 2025', 'Danh sách những bộ phim đáng xem nhất trong năm 2025...', 1, 3),
(4, 'Bảo mật thông tin cá nhân', 'Các cách giúp bạn bảo vệ dữ liệu cá nhân trên internet...', 1, 1),
(5, 'Phương pháp học hiệu quả', 'Những phương pháp giúp bạn học tập hiệu quả hơn mỗi ngày...', 0, 2);

-- Câu 3 --
-- 1.Lấy toàn bộ danh sách bài viết (không được dùng select *) --
select 
    post_id,
    post_title,
    post_content,
    post_status,
    category_id
from posts;

-- 2.Lấy các bài viết có trạng thái = 1 --
select 
    post_id,
    post_title,
    post_content,
    post_status,
    category_id
from posts
where post_status = 1;

-- 3.Lấy các bài viết theo category_id --
select 
    post_id,
    post_title,
    post_content,
    post_status,
    category_id
from posts
where category_id = 4;

-- 4.Lấy danh sách post_title --
select post_title
from posts;

-- Câu 4 --
-- 1.Cập nhật tiêu đề của một bài viết theo post_id --
update posts
set post_title = 'An toàn thông tin'
where post_id = 4;

-- 2.Cập nhật trạng thái tất cả bài viết thuộc một category_id --
update posts
set post_status = 0
where category_id = 3;

-- Câu 5 --
-- 1.Xóa các bài viết có post_status = 0 --

delete from posts
where post_status = 0;

-- 2.Xóa một category theo category_id --
delete from categories
where category_id = 3;
-- vì category_id là khóa ngoại của posts nên khi xóa categories sẽ gây ra lỗi
-- cách xử lí: xóa posts trước -> xóa categories sau




