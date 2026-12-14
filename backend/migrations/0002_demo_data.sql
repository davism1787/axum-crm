-- Demo data for local development.
-- Foreign keys are resolved by email lookups so this works regardless of BIGSERIAL ids.
-- NOTE: password hashes below are placeholders, not valid hashes. Replace them with
-- real hashes from your hashing library (e.g. argon2) if you need working logins.

INSERT INTO users (name, email, password_hash, role, created_at) VALUES
    ('Alice Admin',    'alice@example.com', '$argon2id$v=19$m=19456,t=2,p=1$REPLACE_ME$REPLACE_ME', 'admin',  NOW() - INTERVAL '90 days'),
    ('Bob Builder',    'bob@example.com',   '$argon2id$v=19$m=19456,t=2,p=1$REPLACE_ME$REPLACE_ME', 'member', NOW() - INTERVAL '60 days'),
    ('Carol Chen',     'carol@example.com', '$argon2id$v=19$m=19456,t=2,p=1$REPLACE_ME$REPLACE_ME', 'member', NOW() - INTERVAL '45 days'),
    ('David Diaz',     'david@example.com', '$argon2id$v=19$m=19456,t=2,p=1$REPLACE_ME$REPLACE_ME', 'member', NOW() - INTERVAL '30 days'),
    ('Eve Evans',      'eve@example.com',   '$argon2id$v=19$m=19456,t=2,p=1$REPLACE_ME$REPLACE_ME', 'admin',  NOW() - INTERVAL '10 days');

INSERT INTO leads (name, company, email, phone, source, stage, status, created_at) VALUES
    ('Frank Miller',   'Miller Plumbing',     'frank@millerplumbing.com', '555-0101', 'Website',   'New',       'Active',   NOW() - INTERVAL '20 days'),
    ('Grace Hopper',   'Compile Co',          'grace@compileco.io',       '555-0102', 'Referral',  'Contacted', 'Active',   NOW() - INTERVAL '15 days'),
    ('Henry Ford',     'Assembly Line LLC',   'henry@assemblyline.com',   '555-0103', 'LinkedIn',  'Contacted', 'Inactive', NOW() - INTERVAL '12 days'),
    ('Isla Fisher',    'Blue Water Studio',   'isla@bluewater.studio',    '555-0104', 'Instagram', 'New',       'Active',   NOW() - INTERVAL '5 days'),
    ('Jack Turner',    'Turner Logistics',    'jack@turnerlogistics.com', '555-0105', 'Social',    'New',       'Active',   NOW() - INTERVAL '2 days');

INSERT INTO customers (name, company, email, phone, notes, created_at) VALUES
    ('Karen Lee',      'Lee Dental Group',    'karen@leedental.com',      '555-0201', 'Prefers email contact.',             NOW() - INTERVAL '80 days'),
    ('Liam Patel',     'Patel Engineering',   'liam@pateleng.com',        '555-0202', 'Renewal due next quarter.',          NOW() - INTERVAL '70 days'),
    ('Maria Garcia',   'Garcia Bakery',       'maria@garciabakery.com',   '555-0203', NULL,                                 NOW() - INTERVAL '50 days'),
    ('Noah Kim',       'Kim & Partners Law',  'noah@kimpartners.law',     '555-0204', 'Referred by Liam Patel.',            NOW() - INTERVAL '25 days'),
    ('Olivia Brown',   'Brown Fitness',       'olivia@brownfitness.com',  '555-0205', 'Interested in annual plan discount.', NOW() - INTERVAL '7 days');

INSERT INTO deals (name, customer_id, amount, stage, expected_close, created_at) VALUES
    ('Lee Dental - Annual Subscription', (SELECT id FROM customers WHERE email = 'karen@leedental.com'),     12000.00, 'Closed Won',    CURRENT_DATE - 30, NOW() - INTERVAL '75 days'),
    ('Patel Eng - Renewal',              (SELECT id FROM customers WHERE email = 'liam@pateleng.com'),       8500.00, 'Negotiation',   CURRENT_DATE + 14, NOW() - INTERVAL '40 days'),
    ('Garcia Bakery - POS Integration',  (SELECT id FROM customers WHERE email = 'maria@garciabakery.com'),  3200.00, 'Proposal',      CURRENT_DATE + 30, NOW() - INTERVAL '20 days'),
    ('Kim & Partners - Onboarding',      (SELECT id FROM customers WHERE email = 'noah@kimpartners.law'),    5000.00, 'Qualification', CURRENT_DATE + 45, NOW() - INTERVAL '10 days'),
    ('Brown Fitness - Starter Plan',     (SELECT id FROM customers WHERE email = 'olivia@brownfitness.com'), 1500.00, 'New',           CURRENT_DATE + 60, NOW() - INTERVAL '3 days');

INSERT INTO activities (title, related_to, activity_type, due_at, status, notes, created_by, created_at) VALUES
    ('Intro call with Frank',        'Frank Miller (lead)',          'Call',    NOW() + INTERVAL '1 day',  'Pending',  'Discuss website needs.',          (SELECT id FROM users WHERE email = 'bob@example.com'),   NOW() - INTERVAL '2 days'),
    ('Renewal negotiation meeting',  'Patel Eng - Renewal (deal)',   'Meeting', NOW() + INTERVAL '3 days', 'Pending',  'Bring updated pricing sheet.',    (SELECT id FROM users WHERE email = 'alice@example.com'), NOW() - INTERVAL '5 days'),
    ('Send proposal to Maria',       'Garcia Bakery (customer)',     'Email',   NOW() - INTERVAL '1 day',  'Complete', 'Proposal PDF sent.',              (SELECT id FROM users WHERE email = 'carol@example.com'), NOW() - INTERVAL '6 days'),
    ('Prepare onboarding checklist', 'Kim & Partners - Onboarding',  'Task',    NOW() + INTERVAL '7 days', 'Pending',  '',                                (SELECT id FROM users WHERE email = 'david@example.com'), NOW() - INTERVAL '1 day'),
    ('Follow up with Grace',         'Grace Hopper (lead)',          'Call',    NOW() - INTERVAL '3 days', 'Complete', 'Interested; schedule a demo.',    (SELECT id FROM users WHERE email = 'eve@example.com'),   NOW() - INTERVAL '8 days');

INSERT INTO reports (title, date_from, date_to, format, created_by, created_at) VALUES
    ('Q3 Sales Summary',         DATE '2026-07-01', DATE '2026-09-30', 'PDF', (SELECT id FROM users WHERE email = 'alice@example.com'), NOW() - INTERVAL '60 days'),
    ('October Lead Sources',     DATE '2026-10-01', DATE '2026-10-31', 'CSV', (SELECT id FROM users WHERE email = 'bob@example.com'),   NOW() - INTERVAL '40 days'),
    ('November Pipeline',        DATE '2026-11-01', DATE '2026-11-30', 'PDF', (SELECT id FROM users WHERE email = 'carol@example.com'), NOW() - INTERVAL '12 days'),
    ('Activity Log - Last 30d',  CURRENT_DATE - 30, CURRENT_DATE,      'CSV', (SELECT id FROM users WHERE email = 'david@example.com'), NOW() - INTERVAL '1 day'),
    ('YTD Closed Won',           DATE '2026-01-01', CURRENT_DATE,      'PDF', (SELECT id FROM users WHERE email = 'eve@example.com'),   NOW());
