SELECT 
    title,
    price,
    price - (
        SELECT AVG(price) 
        FROM Courses
    ) AS Price_Difference
FROM Courses;

/*
	Nếu dùng GROUP BY hoặc AVG thông thường như này 
    SELECT title, AVG(price)
	FROM Courses;
    ==> SQL sẽ báo lỗi vì title không nằm trong GROUP BY 
    
    Còn nếu dùng Scalar Subquery (truy vấn trả về 1 giá trị duy nhất) 
    nó giúp không bị phá vỡ cấu trúc cuar GROUP By mà vẫn dùng đucow các hàm tổng hợp
*/