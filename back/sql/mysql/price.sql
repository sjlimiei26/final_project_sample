-- 일별 시세 테이블 — MySQL 8.4
-- 테이블을 생성한 후 ml/scripts/load_prices.py 로 파일 데이터를 적재
-- `date`, `change` 는 MySQL 에서 키워드/예약어라 항상 백틱으로 감싸야 한다 (change 는 예약어)
CREATE TABLE daily_price (
    id           BIGINT        NOT NULL AUTO_INCREMENT PRIMARY KEY,
    code         VARCHAR(20)   COLLATE utf8mb4_bin NOT NULL,
    `date`       DATETIME      NOT NULL,
    open         BIGINT,
    high         BIGINT,
    low          BIGINT,
    close        BIGINT,
    volume       BIGINT,
    `change`     BIGINT,
    change_rate  DECIMAL(6, 2),
    -- 수집 시간이나 출처 등 따로 필요한 정보는 자유롭게 추가
    updated_at   DATETIME(6)   DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_code_date UNIQUE (code, `date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
