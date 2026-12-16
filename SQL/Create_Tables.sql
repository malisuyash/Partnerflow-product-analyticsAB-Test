-- 1. Who saw which version
CREATE TABLE experiment_assignments (
    anonymous_id   VARCHAR(40) PRIMARY KEY,
    variant        CHAR(1) NOT NULL CHECK (variant IN ('A','B')),
    assigned_ts    TIMESTAMP NOT NULL
);

-- 2. Raw event log (deliberately messy)
CREATE TABLE partner_events (
    event_id       BIGINT,                -- not unique: duplicates are injected
    anonymous_id   VARCHAR(40) NOT NULL,
    partner_id     INT,                   -- NULL until the account is created
    event_name     VARCHAR(40) NOT NULL,
    event_ts       TIMESTAMP NOT NULL,
    country        VARCHAR(5),
    device_type    VARCHAR(10),
    partner_type   VARCHAR(15)            -- Independent / Chain / Grocery
);

-- 3. Account records (exist only after sign-up)
CREATE TABLE partners (
    partner_id         INT PRIMARY KEY,
    account_created_ts TIMESTAMP NOT NULL,
    business_name      VARCHAR(80),       -- ~2% are 'TEST ...' accounts
    category           VARCHAR(30)
);

-- 4. Document submissions
CREATE TABLE documents (
    document_id      BIGINT PRIMARY KEY,
    partner_id       INT NOT NULL REFERENCES partners(partner_id),
    doc_type         VARCHAR(30) NOT NULL,
    submitted_ts     TIMESTAMP NOT NULL,
    status           VARCHAR(10) NOT NULL CHECK (status IN ('approved','rejected')),
    rejection_reason VARCHAR(40),
    reviewed_ts      TIMESTAMP
);

-- 5. Support requests
CREATE TABLE support_tickets (
    ticket_id   BIGINT PRIMARY KEY,
    partner_id  INT NOT NULL REFERENCES partners(partner_id),
    created_ts  TIMESTAMP NOT NULL,
    reason      VARCHAR(40)
);

-- 6. Orders received after going live
CREATE TABLE orders (
    order_id    BIGINT PRIMARY KEY,
    partner_id  INT NOT NULL REFERENCES partners(partner_id),
    order_ts    TIMESTAMP NOT NULL
);

-- 7. Answer key (simulation truth, never used in the analysis, only to check it)
CREATE TABLE simulation_truth (
    anonymous_id    VARCHAR(40) PRIMARY KEY,
    partner_id      INT,
    variant         CHAR(1),
    true_activated  BOOLEAN,
    true_golive_ts  TIMESTAMP
);