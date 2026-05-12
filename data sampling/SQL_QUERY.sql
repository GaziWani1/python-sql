use Ecommerce

SELECT * FROM Sales

CREATE TABLE Dim_Product (
    Product_ID INT PRIMARY KEY,
    Product_Category VARCHAR(100),
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2)
);

DROP TABLE Dim_Product;

CREATE TABLE Dim_Date (
    Date_ID INT PRIMARY KEY IDENTITY(1,1),
    Sale_Date DATE,
    Year INT,
    Month INT,
    Day INT,
    Quarter INT
);

CREATE TABLE Dim_Sales_Rep (
    SalesRep_ID INT PRIMARY KEY IDENTITY(1,1),
    Sales_Rep VARCHAR(100),
    Region VARCHAR(100)
);

CREATE TABLE Dim_Customer (
    Customer_ID INT PRIMARY KEY IDENTITY(1,1),
    Customer_Type VARCHAR(100)
);

CREATE TABLE Dim_Channel (
    Channel_ID INT PRIMARY KEY IDENTITY(1,1),
    Sales_Channel VARCHAR(100)
);

CREATE TABLE Dim_Payment (
    Payment_ID INT PRIMARY KEY IDENTITY(1,1),
    Payment_Method VARCHAR(100)
);

CREATE TABLE Fact_Sales (
    Sales_ID INT PRIMARY KEY IDENTITY(1,1),

    Product_ID VARCHAR(50),
    Date_ID INT,
    SalesRep_ID INT,
    Customer_ID INT,
    Payment_ID INT,
    Channel_ID INT,

    Sales_Amount DECIMAL(10,2),
    Quantity_Sold INT,
    Discount DECIMAL(10,2),

    FOREIGN KEY (Product_ID)
        REFERENCES Dim_Product(Product_ID),

    FOREIGN KEY (Date_ID)
        REFERENCES Dim_Date(Date_ID),

    FOREIGN KEY (SalesRep_ID)
        REFERENCES Dim_Sales_Rep(SalesRep_ID),

    FOREIGN KEY (Customer_ID)
        REFERENCES Dim_Customer(Customer_ID),

    FOREIGN KEY (Payment_ID)
        REFERENCES Dim_Payment(Payment_ID),

    FOREIGN KEY (Channel_ID)
        REFERENCES Dim_Channel(Channel_ID)
);
i have created tables and other thing what next 
