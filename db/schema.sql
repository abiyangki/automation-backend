-- Africa Automation Engine Schema
CREATE TABLE IF NOT EXISTS workflows (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS leads (
  id SERIAL PRIMARY KEY,
  company_name VARCHAR(255),
  status VARCHAR(50) DEFAULT 'new',
  value DECIMAL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS logs (
  id SERIAL PRIMARY KEY,
  message TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS mpesa_callbacks (
  id SERIAL PRIMARY KEY,
  merchant_request_id VARCHAR(255),
  checkout_request_id VARCHAR(255),
  result_code INTEGER,
  result_desc TEXT,
  amount NUMERIC,
  mpesa_receipt_number VARCHAR(255),
  transaction_date VARCHAR(50),
  phone_number VARCHAR(50),
  raw_body JSONB,
  received_at TIMESTAMP DEFAULT NOW()
);
