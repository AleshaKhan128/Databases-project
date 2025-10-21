/*
Student name: Alesha Khan              
            
*/

/* SECTION 1 - CREATE TABLE STATEMENTS */

CREATE TABLE Style_room (
    Style_room_ID varchar(10) PRIMARY KEY,
    Style_name varchar(20)
);

CREATE TABLE Customer (
    Customer_ID varchar(10) PRIMARY KEY,
    First_name varchar(20),
    Last_name varchar(20),
    DOB integer(8),
    Delivery_charge integer(10) NULL,
    Gallery_member varchar(10) NULL
);

CREATE TABLE Artist (
    Artist_ID varchar(10) PRIMARY KEY,
    First_name varchar(20),
    Last_name varchar(20),
    YOB integer(4),
    YOD integer(4) NULL,
    Mentor_ID varchar(10) NULL,
    FOREIGN KEY (Mentor_ID) REFERENCES Artist (Artist_ID)
);

CREATE TABLE Artwork (
    Artwork_ID varchar(10) PRIMARY KEY,
    Name varchar(50),
    YOC integer(4),
    Style_room_ID varchar(10),
    Artist_ID varchar(10),
    FOREIGN KEY (Style_room_ID) REFERENCES Style_room (Style_room_ID),
    FOREIGN KEY (Artist_ID) REFERENCES Artist (Artist_ID)
);

CREATE TABLE Sale (
    Sale_ID varchar(10) PRIMARY KEY,
    DOP integer(8),
    Price integer(10),
    Artist_ID varchar(10),
    Artwork_ID varchar(10),
    Customer_ID varchar(10),
    FOREIGN KEY (Artist_ID) REFERENCES Artist (Artist_ID),
    FOREIGN KEY (Artwork_ID) REFERENCES Artwork (Artwork_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer (Customer_ID)
);


/* SECTION 2 - INSERT STATEMENTS */

INSERT INTO Style_room VALUES
("STIM001", "Impressionism"),
("STCU002", "Cubism"),
("STRE003", "Realism"),
("STEX004", "Expressionism"),
("STAB005", "Abstract"),
("STSU006", "Surrealism"),
("STPO007", "Pop art"),
("STRO008", "Romanticism"),
("STBA009", "Baroque"),
("STNE010", "Neoclassicism"),
("STFU011", "Futurism"),
("STDA012", "Dadaism"),
("STGO013", "Gothic Art"),
("STCO014", "Conceptual Art"),
("STMI015", "Minimalism"),
("STNA016", "Naturalism"),
("STSY017", "Symbolism");

INSERT INTO Customer VALUES
("CU001", "Oscar", "Piastri", 06042001, NULL, "GM001"),
("CU002", "Lily", "James", 12121999, 150, NULL),
("CU003", "Lewis", "Hamilton", 17011985, NULL, "GM002"),
("CU004", "George", "Russell", 15021998, NULL, "GM003"),
("CU005", "Rebecca", "Smith", 23061994, 175, NULL),
("CU006", "Charles", "Leclerc", 19101997, NULL, "GM004"),
("CU007", "Charlotte", "Kennedy", 08122005, 100, NULL),
("CU008", "Carlos", "Fisher", 01091994, 1600, NULL),
("CU009", "Amelia", "Wright", 22031993, NULL, "GM005"),
("CU010", "Mason", "Harris", 11121988, 250, NULL),
("CU011", "Sophia", "Clark", 30012000, 300, "GM006"),
("CU012", "Liam", "Hill", 09091995, NULL, NULL),
("CU013", "Emma", "Walker", 14071987, 200, "GM007"),
("CU014", "James", "Young", 20061998, NULL, "GM008"),
("CU015", "Ella", "Taylor", 15011992, 180, NULL),
("CU016", "Benjamin", "White", 22101984, 500, "GM009"),
("CU017", "Isabella", "Adams", 11032003, NULL, NULL),
("CU018", "Henry", "Mitchell", 27021991, 400, "GM010"),
("CU019", "Lucas", "Martinez", 18081986, NULL, NULL),
("CU020", "Mia", "Davis", 23111999, 320, "GM011");


INSERT INTO Artist VALUES
("AR001", "Claude", "Monet", 1840, 1926, NULL),
("AR002", "Pablo", "Picasso", 1881, 1973, NULL),
("AR003", "Gustave", "Courbet", 1819, 1877, NULL),
("AR004", "Edouard", "Manet", 1832, 1883, NULL),
("AR005", "Jackson", "Pollock", 1912, 1956, NULL),
("AR006", "Salvador", "Dali", 1904, 1989, NULL),
("AR007", "Andy", "Warhol", 1928, 1987, NULL),
("AR008", "Henri", "Matisse", 1869, 1954, NULL),
("AR009", "Vincent", "van Gogh", 1853, 1890, NULL),
("AR010", "Leonardo", "da Vinci", 1452, 1519, NULL),
("AR011", "Lila", "Smith", 1989, NULL, "AR007"),
("AR012", "Theo", "Reynolds", 1992, NULL, "AR005"),
("AR013", "Amelia", "Johnson", 1975, NULL, "AR006"),
("AR014", "Mark", "Trent", 2000, NULL, "AR002"),
("AR015", "Sophia", "Green", 1998, NULL, "AR004"),
("AR016", "Lucas", "Taylor", 2003, NULL, "AR003"),
("AR017", "Isla", "Harper", 1995, NULL, "AR001"),
("AR018", "Ethan", "Bell", 1990, NULL, "AR008"),
("AR019", "Mia", "Parker", 1985, NULL, "AR009"),
("AR020", "Olivia", "Carter", 2002, NULL, "AR010");

INSERT INTO Artwork VALUES
("AW001", "Water Lilies", 1919, "STIM001", "AR001"), 
("AW002", "The Persistence of Memory", 1931, "STSU006", "AR006"),
("AW003", "Campbell's Soup Cans", 1962, "STPO007", "AR007"),
("AW004", "Les Demoiselles d'Avignon", 1907, "STCU002", "AR002"),
("AW005", "Starry Night", 1888, "STIM001", "AR009"),
("AW006", "The Scream", 1893, "STEX004", "AR013"),
("AW007", "The Old Guitarist", 1903, "STCU002", "AR002"),
("AW008", "Impression, Sunrise", 1872, "STIM001", "AR001"),
("AW009", "The Burial of Ornans", 1850, "STRE003", "AR003"),
("AW010", "Lavender Mist", 1950, "STAB005", "AR005"),
("AW011", "Guernica", 1937, "STCU002", "AR002"),
("AW012", "The Last Supper", 1498, "STRE003", "AR010"),
("AW013", "Liberty Leading the People", 1830, "STRO008", "AR004"),
("AW014", "The Calling of St. Matthew", 1600, "STBA009", "AR003"),
("AW015", "Oath of the Horatii", 1784, "STNE010", "AR010"),
("AW016", "Unique Forms of Continuity in Space", 1913, "STFU011", "AR014"),
("AW017", "Fountain", 1917, "STDA012", "AR007"),
("AW018", "Notre Dame de Paris", 1250, "STGO013", "AR018"),
("AW019", "Untitled", 1975, "STCO014", "AR011"),
("AW020", "Black Square", 1915, "STMI015", "AR002");

INSERT INTO Sale VALUES
("SA001", 15122022, 500000, "AR001", "AW001", "CU003"),
("SA002", 10012023, 1200000, "AR006", "AW002", "CU007"),
("SA003", 20112022, 750000, "AR007", "AW003", "CU008"),
("SA004", 05102023, 2000000, "AR002", "AW011", "CU012"),
("SA005", 01122023, 300000, "AR009", "AW005", "CU005"),
("SA006", 25112022, 1500000, "AR010", "AW012", "CU020"),
("SA007", 06112023, 800000, "AR004", "AW013", "CU006"),
("SA008", 03122022, 2500000, "AR003", "AW009", "CU015"),
("SA009", 16092023, 500000, "AR005", "AW010", "CU014"),
("SA010", 20032024, 2200000, "AR001", "AW008", "CU020"),
("SA011", 27042023, 700000, "AR007", "AW017", "CU019"),
("SA012", 15052023, 1800000, "AR008", "AW019", "CU017");
                     
/* SECTION 3 - UPDATE STATEMENTS - The queries must be explained in natural (English) language first, and then followed up by respective statements */

/*
1) Update the delivery charge for Amelia Wright to £350 as she is no longer a gallery member

*/
UPDATE Customer
SET Delivery_charge = 350, Gallery_member = NULL
WHERE Customer_ID = 'CU009';
/*
2) Update the price for The Persistence of Memory that has been sold to £1250000

*/
UPDATE Sale
SET Price = 1250000
WHERE Sale_ID = "S002";

/* SECTION 4 - SELECT STATEMENTS - The queries must be explained in natural (English) language first, and then followed up by respective SELECTs*/


/* 
1) Retrieve the names and prices of all the artworks that have been sold for more than £100000 in descending order 

*/
select '1)' AS '';

SELECT Artwork.Name, Sale.Price
FROM Sale
JOIN Artwork ON Sale.Artwork_ID = Artwork.Artwork_ID
WHERE Sale.Price > 1000000
ORDER BY Sale.Price DESC;

/* 
2) Count the number of sales made for each artists  

*/
select '2)' AS '';

SELECT Artist.Artist_ID, CONCAT(Artist.First_name, ' ', Artist.Last_name) AS Artist_Name, Total_Sales
FROM (
    SELECT Artist_ID, COUNT(Sale_ID) AS Total_Sales
    FROM Sale
    GROUP BY Artist_ID
) AS Artist_Sales
JOIN Artist ON Artist_Sales.Artist_ID = Artist.Artist_ID;


/* 
3) Find the names of custonmers who are not gallery members 

*/
select '3)' AS '';

SELECT First_name, Last_name
FROM Customer
WHERE Gallery_member IS NULL;

/* 
4) Find the names and birthdays of all customers who have purchase artwork by Claude Monet 

*/
select '4)' AS '';

SELECT Customer.First_name, Customer.Last_name, Customer.DOB
FROM Customer 
JOIN Sale ON Customer.Customer_ID = Sale.Customer_ID
JOIN Artwork ON Sale.Artwork_ID = Artwork.Artwork_ID
JOIN Artist ON Artwork.Artist_ID = Artist.Artist_ID
WHERE Artist.First_name = 'Claude' AND Artist.Last_name = 'Monet';


/* 
5) List all the styles and the average price between the proce range of £500000 and £1000000 in ascending order 

*/
select '5)' AS '';

SELECT Style_room.Style_name, AVG(Sale.Price)
FROM Style_room
JOIN Artwork ON Style_room.Style_room_ID = Artwork.Style_room_ID
JOIN Sale ON Artwork.Artwork_ID = Sale.Artwork_ID
GROUP BY Style_room.Style_name
HAVING AVG(Sale.Price)>500000 AND AVG(Sale.Price)<1000000
ORDER BY AVG(Sale.Price) ASC;


/* 
6) Find the names of all customers who have purchase artwork by artists born before 1900 

*/
select '6)' AS '';

SELECT DISTINCT Customer.First_name, Customer.Last_name
FROM Customer
JOIN Sale ON Customer.Customer_ID = Sale.Customer_ID
JOIN Artwork ON Sale.Artwork_ID = Artwork.Artwork_ID
JOIN Artist ON Artwork.Artist_ID = Artist.Artist_ID
WHERE Artist.YOB < 1900;


/* 
7) List the names of mentors and their mentored artists 

*/
select '7)' AS '';

SELECT a1.First_name as "M First name", a1.Last_name as "M Last name", a2.First_name "First name", a2.Last_name "Last name"
FROM Artist a1
JOIN Artist a2 ON a1.Artist_ID = a2.Mentor_ID;


/* 
8) Get a list of artworks sold in the impressionism style and sort them by price in ascending order 

*/
select '8)' AS '';

SELECT Artwork.Name, Sale.Price
FROM Sale
JOIN Artwork ON Sale.Artwork_ID = Artwork.Artwork_ID
JOIN Style_room ON Artwork.Style_room_ID = Style_room.Style_room_ID
WHERE Style_room.Style_name = "Impressionism"
ORDER BY Sale.Price ASC;


/* SECTION 5 - DELETE ROWS - The queries must be explained in natural (English) language first, and then followed up by respective statements */

/*
1) Henry Mitchell is no longer a customer

*/
DELETE FROM Customer WHERE Customer_ID = 'CU018';
/*
2) Delete the style rooms that have no artworks

*/
DELETE FROM Style_room
WHERE Style_room_ID NOT IN (
  SELECT Style_room_ID
  FROM Artwork
);

/* SECTION 6 - DROP TABLES */

DROP TABLE Sale, Artwork, Artist, Customer, Style_room;

SHOW TABLES;