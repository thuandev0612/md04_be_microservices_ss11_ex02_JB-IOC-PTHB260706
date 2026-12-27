CREATE SCHEMA IF NOT EXISTS baitap2;

CREATE TABLE IF NOT EXISTS medicines (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(12, 2) NOT NULL
);

INSERT INTO medicines (id, name, price) VALUES
    (1, 'Paracetamol', 10000),
    (2, 'Vitamin C', 15000)
ON CONFLICT (id) DO NOTHING;
