
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE ,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL DEFAULT 'member' CHECK(role in ('admin', 'member')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
    );

CREATE TABLE leads (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL UNIQUE,
    phone TEXT NOT NULL DEFAULT '',
    source TEXT NOT NULL DEFAULT 'Website' CHECK(source in ('Website', 'Referral', 'Social', 'Instagram', 'LinkedIn', 'Other')),
    stage TEXT NOT NULL DEFAULT 'New' CHECK(stage in ('New', 'Contacted')),
    status TEXT NOT NULL DEFAULT 'Active' CHECK(status in ('Active', 'Inactive')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL UNIQUE,
    phone TEXT NOT NULL DEFAULT '',
    notes TEXT ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE deals (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    customer_id BIGINT REFERENCES customers(id) ON DELETE SET NULL,
    amount NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK( amount >= 0),
    stage TEXT NOT NULL DEFAULT 'New' CHECK(stage in ('New', 'Qualification', 'Proposal', 'Negotiation', 'Closed Won')),
    expected_close DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE activities (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    related_to TEXT NOT NULL DEFAULT '',
    activity_type TEXT NOT NULL DEFAULT 'Call' CHECK (activity_type IN ('Call', 'Meeting', 'Email', 'Task')),
    due_at TIMESTAMPTZ,
    status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending', 'Complete')),
    notes TEXT NOT NULL DEFAULT '',
    created_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP NOW()
);

CREATE TABLE reports (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    date_from DATE NOT NULL,
    date_to DATE NOT NULL,
    format TEXT NOT NULL DEFAULT 'PDF' CHECK(format IN ('PDF', 'CSV')),
    created_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP NOW(),
    CHECK (date_from <= date_to)
);

CREATE INDEX idx_leads_created_at ON leads (created_at);

CREATE INDEX idx_deals_stage on deals (stage);

CREATE INDEX idx_activities_due_at on activities (due_at);
