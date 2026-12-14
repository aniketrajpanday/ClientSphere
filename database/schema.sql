CREATE TABLE IF NOT EXISTS companies(id SERIAL PRIMARY KEY,name TEXT NOT NULL,industry TEXT,website TEXT);
CREATE TABLE IF NOT EXISTS contacts(id SERIAL PRIMARY KEY,first_name TEXT NOT NULL,last_name TEXT NOT NULL,email TEXT,phone TEXT,company_id INT REFERENCES companies(id));
CREATE TABLE IF NOT EXISTS leads(id SERIAL PRIMARY KEY,name TEXT NOT NULL,email TEXT,company TEXT,source TEXT DEFAULT 'Website',status TEXT DEFAULT 'New',score INT DEFAULT 50,owner TEXT DEFAULT 'Sales team',created_at TIMESTAMPTZ DEFAULT NOW());
CREATE TABLE IF NOT EXISTS opportunities(id SERIAL PRIMARY KEY,name TEXT NOT NULL,company TEXT NOT NULL,value NUMERIC(12,2) DEFAULT 0,stage TEXT DEFAULT 'Qualification',probability INT DEFAULT 20,owner TEXT DEFAULT 'Sales team');
CREATE TABLE IF NOT EXISTS tasks(id SERIAL PRIMARY KEY,title TEXT NOT NULL,due_date DATE,status TEXT DEFAULT 'Open',priority TEXT DEFAULT 'Medium');
CREATE TABLE IF NOT EXISTS activities(id SERIAL PRIMARY KEY,kind TEXT NOT NULL,subject TEXT NOT NULL,notes TEXT,created_at TIMESTAMPTZ DEFAULT NOW());
CREATE INDEX IF NOT EXISTS idx_leads_status ON leads(status);
CREATE INDEX IF NOT EXISTS idx_opportunities_stage ON opportunities(stage);
