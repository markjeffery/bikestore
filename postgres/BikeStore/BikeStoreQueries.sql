SELECT
    product_name, 
    brand_name, 
    list_price
FROM
    products p
INNER JOIN brands b 
        ON b.brand_id = p.brand_id;
        
       
SELECT
    p.product_name,
    p.list_price,
    c.category_name 
FROM
    products p
INNER JOIN categories c
		ON c.category_id = p.category_id 
ORDER BY
    product_name DESC;     
       
       
