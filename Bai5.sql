CREATE DATABASE vidientu;
USE vidientu;

CREATE TABLE WALLET (
	wallet_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL UNIQUE,
    balance DECIMAL(10 , 2) CHECK(balance >= 0) DEFAULT 0
);

CREATE TABLE TRANSACTION (
	trans_id INT PRIMARY KEY AUTO_INCREMENT,
    wallet_id INT,
    trans_type VARCHAR(80) NOT NULL,
    amount DECIMAL(10 , 2) CHECK(amount > 0),
    status VARCHAR(20) DEFAULT 'PENDING' NOT NULL,
    date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (wallet_id) REFERENCES WALLET (wallet_id)
);

