-- PostgreSQL schema for the Employer & Worker Management System.
-- Review against the DAO SQL before applying to an existing production database.
-- This schema follows the legacy table/column names used in the original README.

CREATE TABLE IF NOT EXISTS admin (
    id SMALLSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS employer (
    employer_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    surname VARCHAR(20) NOT NULL,
    business VARCHAR(150),
    phonenumber VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS worker (
    worker_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    surname VARCHAR(20) NOT NULL,
    phone_number VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS worker_record (
    worker_record_id SERIAL PRIMARY KEY,
    worker_id INTEGER NOT NULL REFERENCES worker(worker_id),
    employer_id INTEGER NOT NULL REFERENCES employer(employer_id),
    date VARCHAR(10) NOT NULL,
    wage SMALLINT NOT NULL CHECK (wage >= 0)
);

CREATE TABLE IF NOT EXISTS employer_record (
    employer_record_id SERIAL PRIMARY KEY,
    employer_id INTEGER NOT NULL REFERENCES employer(employer_id),
    date VARCHAR(10) NOT NULL,
    note VARCHAR(255),
    number_worker SMALLINT NOT NULL CHECK (number_worker >= 0),
    wage SMALLINT NOT NULL CHECK (wage >= 0)
);

CREATE TABLE IF NOT EXISTS worker_payment (
    worker_payment_id SERIAL PRIMARY KEY,
    worker_id INTEGER NOT NULL REFERENCES worker(worker_id),
    employer_id INTEGER NOT NULL REFERENCES employer(employer_id),
    date VARCHAR(10) NOT NULL,
    paid INTEGER NOT NULL CHECK (paid >= 0)
);

CREATE TABLE IF NOT EXISTS employer_payment (
    employer_payment_id SERIAL PRIMARY KEY,
    employer_id INTEGER NOT NULL REFERENCES employer(employer_id),
    date VARCHAR(10) NOT NULL,
    paid INTEGER NOT NULL CHECK (paid >= 0)
);
