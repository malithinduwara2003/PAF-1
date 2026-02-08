
CREATE TABLE client (
    clno CHAR(3),              
    name VARCHAR(12),          
    address VARCHAR(30),       
    PRIMARY KEY(clno)          
);


INSERT INTO client (clno, name, address)
VALUES 
    ('c01', 'John Smith', '3 East Av, Bentley, WA 6102'),
    ('c02', 'Jill Brody', '42 Bent St, Perth, WA 6001');


CREATE TABLE stock (
    company CHAR(7),           
    price NUMERIC(6,2),        
    dividend NUMERIC(4,2),    
    eps NUMERIC(4,2),          
    PRIMARY KEY(company)     
);


INSERT INTO stock (company, price, dividend, eps)
VALUES 
    ('BHP', 10.50, 1.50, 3.20),
    ('IBM', 70.00, 4.25, 10.00),
    ('INTEL', 76.50, 5.00, 12.40),
    ('FORD', 40.00, 2.00, 8.50);


CREATE TABLE trading (
    company CHAR(7),           
    exchange VARCHAR(12),     
    PRIMARY KEY(company, exchange)  
);


INSERT INTO trading (company, exchange)
VALUES 
    ('BHP', 'Sydney'),
    ('BHP', 'New York'),
    ('IBM', 'New York'),
    ('IBM', 'London'),
    ('IBM', 'Tokyo'),
    ('INTEL', 'New York'),
    ('INTEL', 'London'),
    ('FORD', 'New York');


CREATE TABLE purchase (
    clno CHAR(3),              
    company CHAR(7),           
    pdate DATE,                
    qty NUMERIC(6),            
    price NUMERIC(6,2),        
    PRIMARY KEY(clno, company, pdate),  
    FOREIGN KEY(clno) REFERENCES client(clno),  
    FOREIGN KEY(company) REFERENCES stock(company)  
);


INSERT INTO purchase (clno, company, pdate, qty, price)
VALUES 
    ('c01', 'BHP', '2001-10-02', 1000, 12.00),
    ('c01', 'BHP', '2002-06-08', 2000, 10.50),
    ('c01', 'IBM', '2000-02-12', 500, 58.00),
    ('c01', 'IBM', '2001-04-10', 1200, 65.00),
    ('c01', 'INFOSYS', '2001-08-11', 1000, 64.00),
    ('c02', 'INTEL', '2001-01-30', 1000, 35.00),
    ('c02', 'INTEL', '2001-06-08', 400, 54.00),
    ('c02', 'INTEL', '2001-10-02', 300, 60.00),
    ('c02', 'FORD', '1999-05-10', 300, 40.00),
    ('c02', 'GM', '2000-12-12', 500, 55.50);


SELECT * FROM client;
SELECT * FROM purchase;
SELECT * FROM stock;
SELECT * FROM trading;


-- Question 3 A Answer 
SELECT 
    c.name AS client_name,
    s.company AS stock_name,
    s.price AS current_price,
    s.dividend AS last_dividend,
    s.eps AS earnings_per_share
FROM 
    client c
JOIN 
    purchase p ON c.clno = p.clno
JOIN 
    stock s ON p.company = s.company
ORDER BY c.name,s.company;

-- Question 3 B Answer
SELECT 
    c.name AS client_name,
    p.company AS stock_name,
    SUM(p.qty) AS total_shares_held,
    SUM(p.qty * p.price) / SUM(p.qty) AS average_purchase_price
FROM 
    client c
JOIN 
    purchase p ON c.clno = p.clno
GROUP BY 
    c.name, p.company;

-- Question 3 C Answer
SELECT 
    s.company AS stock_name,
    c.name AS client_name,
    SUM(p.qty) AS shares_held,
    SUM(p.qty * s.price) AS current_value
FROM 
    trading t
JOIN 
    stock s ON t.company = s.company
JOIN 
    purchase p ON p.company = s.company
JOIN 
    client c ON p.clno = c.clno
WHERE 
    t.exchange = 'New York'
GROUP BY 
    s.company, c.name;
   
   
-- Question 3 D Answer    
SELECT 
    c.name AS client_name,
    SUM(p.qty * p.price) AS total_purchase_value
FROM 
    client c
JOIN 
    purchase p ON c.clno = p.clno
GROUP BY 
    c.name;
    
-- Question 3 E Answer      
SELECT 
    c.name AS client_name,
    SUM(p.qty * s.price) - SUM(p.qty * p.price) AS book_profit_or_loss
FROM 
    client c
JOIN 
    purchase p ON c.clno = p.clno
JOIN 
    stock s ON p.company = s.company
GROUP BY 
    c.name;

    

