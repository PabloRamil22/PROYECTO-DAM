-- Esquema inicial del Analizador de empresas cotizadas
-- Dinero: DECIMAL. Texto: utf8mb4.

CREATE TABLE users (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    email         VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE companies (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    ticker      VARCHAR(16)  NOT NULL UNIQUE,
    name        VARCHAR(255) NOT NULL,
    sector      VARCHAR(100),
    industry    VARCHAR(150),
    exchange    VARCHAR(50),
    currency    CHAR(3),
    updated_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE price_history (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    company_id  BIGINT NOT NULL,
    price_date  DATE NOT NULL,
    open_price  DECIMAL(18,4),
    high_price  DECIMAL(18,4),
    low_price   DECIMAL(18,4),
    close_price DECIMAL(18,4) NOT NULL,
    volume      BIGINT,
    CONSTRAINT fk_price_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
    UNIQUE KEY uq_price_company_date (company_id, price_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE financial_snapshots (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    company_id       BIGINT NOT NULL,
    fetched_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    market_cap       DECIMAL(24,2),
    pe_ratio         DECIMAL(12,4),
    eps              DECIMAL(12,4),
    revenue          DECIMAL(24,2),
    net_income       DECIMAL(24,2),
    total_debt       DECIMAL(24,2),
    free_cash_flow   DECIMAL(24,2),
    dividend_yield   DECIMAL(8,4),
    raw_json         JSON,
    CONSTRAINT fk_snapshot_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
    INDEX idx_snapshot_company_date (company_id, fetched_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE reports (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    company_id      BIGINT NOT NULL,
    snapshot_id     BIGINT,
    score           TINYINT UNSIGNED NOT NULL,
    summary         TEXT,
    strengths       JSON,
    watch_points    JSON,
    generator       VARCHAR(30) NOT NULL DEFAULT 'template',
    generated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_report_company  FOREIGN KEY (company_id)  REFERENCES companies(id) ON DELETE CASCADE,
    CONSTRAINT fk_report_snapshot FOREIGN KEY (snapshot_id) REFERENCES financial_snapshots(id) ON DELETE SET NULL,
    CONSTRAINT chk_score CHECK (score BETWEEN 0 AND 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE watchlist_items (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT NOT NULL,
    company_id  BIGINT NOT NULL,
    added_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_watch_user    FOREIGN KEY (user_id)    REFERENCES users(id)     ON DELETE CASCADE,
    CONSTRAINT fk_watch_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
    UNIQUE KEY uq_watch_user_company (user_id, company_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE saved_reports (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT NOT NULL,
    report_id   BIGINT NOT NULL,
    saved_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_saved_user   FOREIGN KEY (user_id)   REFERENCES users(id)   ON DELETE CASCADE,
    CONSTRAINT fk_saved_report FOREIGN KEY (report_id) REFERENCES reports(id) ON DELETE CASCADE,
    UNIQUE KEY uq_saved_user_report (user_id, report_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
