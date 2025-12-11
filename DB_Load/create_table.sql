-- Create Company Table
CREATE TABLE company (
    company_id      INTEGER PRIMARY KEY,
    company_name    VARCHAR(255),
    company_type    VARCHAR(255),
    company_location VARCHAR(255),
    zip_code        INTEGER
);


-- Create Employee Table
CREATE TABLE employee (
    employee_id     INTEGER PRIMARY KEY,
    employee_name   VARCHAR(255),
    employee_role   VARCHAR(255),
    daily_rate      INTEGER,
    is_boarding     BOOLEAN
);


-- Create Product Table
CREATE TABLE product (
    product_id      INTEGER PRIMARY KEY,
    company_id      INTEGER,
    thickness       VARCHAR(50),
    diameter        VARCHAR(50),
    includes_paper  BOOLEAN,
    includes_metal  BOOLEAN,
    FOREIGN KEY (company_id) REFERENCES company(company_id)
);


-- Create Transaction Table
CREATE TABLE transaction (
    transaction_id  INTEGER PRIMARY KEY,
    transaction_date DATE,
    transaction_type VARCHAR(100),
    net_product_cost INTEGER,
    is_in_terms      BOOLEAN,
    payment_method   VARCHAR(100),
    load_weight      INTEGER,
    expenditures     INTEGER
);


-- Create employee_connect_transaction Table
CREATE TABLE employee_connect_transaction (
    transaction_id  INTEGER,
    employee_id     INTEGER,
    PRIMARY KEY (transaction_id, employee_id),
    FOREIGN KEY (transaction_id) REFERENCES transaction(transaction_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);


-- Create product_connect_transaction Table
CREATE TABLE product_connect_transaction (
    transaction_id  INTEGER,
    product_id      INTEGER,
    PRIMARY KEY (transaction_id, product_id),
    FOREIGN KEY (transaction_id) REFERENCES transaction(transaction_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);
