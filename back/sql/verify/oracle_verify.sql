-- Oracle 이관 검증 SQL (원본 DB 에서 실행)
-- 결과 형식: table_name | check_type | column_name | result_value  (양쪽 동일한 순서·값이면 일치)
-- 비교 방법: 양쪽 결과를 CSV 로 내보내 diff 하거나, 아래 결과 행 수/값을 눈으로 대조한다.
-- 컬럼 이름은 MySQL 기준 snake_case 로 맞춰 출력한다 (Oracle sectorCode → sector_code 등).

SELECT table_name, check_type, column_name, result_value
FROM (
    SELECT 1 AS seq, 'company' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 2 AS seq, 'company' AS table_name, 'SUM' AS check_type, 'market_cap' AS column_name, COALESCE(TO_CHAR(SUM(marketCap), 'TM9'), 'NULL') AS result_value FROM company
    UNION ALL
    SELECT 3 AS seq, 'company' AS table_name, 'MIN' AS check_type, 'market_cap' AS column_name, COALESCE(TO_CHAR(MIN(marketCap), 'TM9'), 'NULL') AS result_value FROM company
    UNION ALL
    SELECT 4 AS seq, 'company' AS table_name, 'MAX' AS check_type, 'market_cap' AS column_name, COALESCE(TO_CHAR(MAX(marketCap), 'TM9'), 'NULL') AS result_value FROM company
    UNION ALL
    SELECT 5 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'code' AS column_name, TO_CHAR(COUNT(*) - COUNT(code), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 6 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'name' AS column_name, TO_CHAR(COUNT(*) - COUNT(name), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 7 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'sector_code' AS column_name, TO_CHAR(COUNT(*) - COUNT(sectorCode), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 8 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'sector_name' AS column_name, TO_CHAR(COUNT(*) - COUNT(sectorName), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 9 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'market' AS column_name, TO_CHAR(COUNT(*) - COUNT(market), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 10 AS seq, 'company' AS table_name, 'NULL_COUNT' AS check_type, 'market_cap' AS column_name, TO_CHAR(COUNT(*) - COUNT(marketCap), 'TM9') AS result_value FROM company
    UNION ALL
    SELECT 11 AS seq, 'member' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 12 AS seq, 'member' AS table_name, 'SUM' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(SUM(member_id), 'TM9'), 'NULL') AS result_value FROM member
    UNION ALL
    SELECT 13 AS seq, 'member' AS table_name, 'MIN' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MIN(member_id), 'TM9'), 'NULL') AS result_value FROM member
    UNION ALL
    SELECT 14 AS seq, 'member' AS table_name, 'MAX' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MAX(member_id), 'TM9'), 'NULL') AS result_value FROM member
    UNION ALL
    SELECT 15 AS seq, 'member' AS table_name, 'NULL_COUNT' AS check_type, 'member_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(member_id), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 16 AS seq, 'member' AS table_name, 'NULL_COUNT' AS check_type, 'login_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(login_id), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 17 AS seq, 'member' AS table_name, 'NULL_COUNT' AS check_type, 'password' AS column_name, TO_CHAR(COUNT(*) - COUNT(password), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 18 AS seq, 'member' AS table_name, 'NULL_COUNT' AS check_type, 'nickname' AS column_name, TO_CHAR(COUNT(*) - COUNT(nickname), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 19 AS seq, 'member' AS table_name, 'NULL_COUNT' AS check_type, 'created_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(created_at), 'TM9') AS result_value FROM member
    UNION ALL
    SELECT 20 AS seq, 'refresh_token' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 21 AS seq, 'refresh_token' AS table_name, 'SUM' AS check_type, 'token_id' AS column_name, COALESCE(TO_CHAR(SUM(token_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 22 AS seq, 'refresh_token' AS table_name, 'MIN' AS check_type, 'token_id' AS column_name, COALESCE(TO_CHAR(MIN(token_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 23 AS seq, 'refresh_token' AS table_name, 'MAX' AS check_type, 'token_id' AS column_name, COALESCE(TO_CHAR(MAX(token_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 24 AS seq, 'refresh_token' AS table_name, 'SUM' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(SUM(member_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 25 AS seq, 'refresh_token' AS table_name, 'MIN' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MIN(member_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 26 AS seq, 'refresh_token' AS table_name, 'MAX' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MAX(member_id), 'TM9'), 'NULL') AS result_value FROM refresh_token
    UNION ALL
    SELECT 27 AS seq, 'refresh_token' AS table_name, 'NULL_COUNT' AS check_type, 'token_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(token_id), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 28 AS seq, 'refresh_token' AS table_name, 'NULL_COUNT' AS check_type, 'member_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(member_id), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 29 AS seq, 'refresh_token' AS table_name, 'NULL_COUNT' AS check_type, 'token' AS column_name, TO_CHAR(COUNT(*) - COUNT(token), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 30 AS seq, 'refresh_token' AS table_name, 'NULL_COUNT' AS check_type, 'expires_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(expires_at), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 31 AS seq, 'refresh_token' AS table_name, 'NULL_COUNT' AS check_type, 'created_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(created_at), 'TM9') AS result_value FROM refresh_token
    UNION ALL
    SELECT 32 AS seq, 'post' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 33 AS seq, 'post' AS table_name, 'SUM' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(SUM(post_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 34 AS seq, 'post' AS table_name, 'MIN' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MIN(post_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 35 AS seq, 'post' AS table_name, 'MAX' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MAX(post_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 36 AS seq, 'post' AS table_name, 'SUM' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(SUM(member_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 37 AS seq, 'post' AS table_name, 'MIN' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MIN(member_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 38 AS seq, 'post' AS table_name, 'MAX' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MAX(member_id), 'TM9'), 'NULL') AS result_value FROM post
    UNION ALL
    SELECT 39 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'post_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(post_id), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 40 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'company_code' AS column_name, TO_CHAR(COUNT(*) - COUNT(company_code), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 41 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'member_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(member_id), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 42 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'title' AS column_name, TO_CHAR(COUNT(*) - COUNT(title), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 43 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'content' AS column_name, TO_CHAR(COUNT(*) - COUNT(content), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 44 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'created_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(created_at), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 45 AS seq, 'post' AS table_name, 'NULL_COUNT' AS check_type, 'updated_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(updated_at), 'TM9') AS result_value FROM post
    UNION ALL
    SELECT 46 AS seq, 'post_file' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 47 AS seq, 'post_file' AS table_name, 'SUM' AS check_type, 'file_id' AS column_name, COALESCE(TO_CHAR(SUM(file_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 48 AS seq, 'post_file' AS table_name, 'MIN' AS check_type, 'file_id' AS column_name, COALESCE(TO_CHAR(MIN(file_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 49 AS seq, 'post_file' AS table_name, 'MAX' AS check_type, 'file_id' AS column_name, COALESCE(TO_CHAR(MAX(file_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 50 AS seq, 'post_file' AS table_name, 'SUM' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(SUM(post_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 51 AS seq, 'post_file' AS table_name, 'MIN' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MIN(post_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 52 AS seq, 'post_file' AS table_name, 'MAX' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MAX(post_id), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 53 AS seq, 'post_file' AS table_name, 'SUM' AS check_type, 'file_size' AS column_name, COALESCE(TO_CHAR(SUM(file_size), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 54 AS seq, 'post_file' AS table_name, 'MIN' AS check_type, 'file_size' AS column_name, COALESCE(TO_CHAR(MIN(file_size), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 55 AS seq, 'post_file' AS table_name, 'MAX' AS check_type, 'file_size' AS column_name, COALESCE(TO_CHAR(MAX(file_size), 'TM9'), 'NULL') AS result_value FROM post_file
    UNION ALL
    SELECT 56 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'file_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(file_id), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 57 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'post_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(post_id), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 58 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'original_name' AS column_name, TO_CHAR(COUNT(*) - COUNT(original_name), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 59 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'stored_name' AS column_name, TO_CHAR(COUNT(*) - COUNT(stored_name), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 60 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'content_type' AS column_name, TO_CHAR(COUNT(*) - COUNT(content_type), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 61 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'file_size' AS column_name, TO_CHAR(COUNT(*) - COUNT(file_size), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 62 AS seq, 'post_file' AS table_name, 'NULL_COUNT' AS check_type, 'created_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(created_at), 'TM9') AS result_value FROM post_file
    UNION ALL
    SELECT 63 AS seq, 'comments' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 64 AS seq, 'comments' AS table_name, 'SUM' AS check_type, 'comment_id' AS column_name, COALESCE(TO_CHAR(SUM(comment_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 65 AS seq, 'comments' AS table_name, 'MIN' AS check_type, 'comment_id' AS column_name, COALESCE(TO_CHAR(MIN(comment_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 66 AS seq, 'comments' AS table_name, 'MAX' AS check_type, 'comment_id' AS column_name, COALESCE(TO_CHAR(MAX(comment_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 67 AS seq, 'comments' AS table_name, 'SUM' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(SUM(post_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 68 AS seq, 'comments' AS table_name, 'MIN' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MIN(post_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 69 AS seq, 'comments' AS table_name, 'MAX' AS check_type, 'post_id' AS column_name, COALESCE(TO_CHAR(MAX(post_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 70 AS seq, 'comments' AS table_name, 'SUM' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(SUM(member_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 71 AS seq, 'comments' AS table_name, 'MIN' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MIN(member_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 72 AS seq, 'comments' AS table_name, 'MAX' AS check_type, 'member_id' AS column_name, COALESCE(TO_CHAR(MAX(member_id), 'TM9'), 'NULL') AS result_value FROM comments
    UNION ALL
    SELECT 73 AS seq, 'comments' AS table_name, 'NULL_COUNT' AS check_type, 'comment_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(comment_id), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 74 AS seq, 'comments' AS table_name, 'NULL_COUNT' AS check_type, 'post_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(post_id), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 75 AS seq, 'comments' AS table_name, 'NULL_COUNT' AS check_type, 'member_id' AS column_name, TO_CHAR(COUNT(*) - COUNT(member_id), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 76 AS seq, 'comments' AS table_name, 'NULL_COUNT' AS check_type, 'content' AS column_name, TO_CHAR(COUNT(*) - COUNT(content), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 77 AS seq, 'comments' AS table_name, 'NULL_COUNT' AS check_type, 'created_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(created_at), 'TM9') AS result_value FROM comments
    UNION ALL
    SELECT 78 AS seq, 'daily_price' AS table_name, 'COUNT' AS check_type, '*' AS column_name, TO_CHAR(COUNT(*), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 79 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'id' AS column_name, COALESCE(TO_CHAR(SUM(id), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 80 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'id' AS column_name, COALESCE(TO_CHAR(MIN(id), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 81 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'id' AS column_name, COALESCE(TO_CHAR(MAX(id), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 82 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'open' AS column_name, COALESCE(TO_CHAR(SUM(open), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 83 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'open' AS column_name, COALESCE(TO_CHAR(MIN(open), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 84 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'open' AS column_name, COALESCE(TO_CHAR(MAX(open), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 85 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'high' AS column_name, COALESCE(TO_CHAR(SUM(high), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 86 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'high' AS column_name, COALESCE(TO_CHAR(MIN(high), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 87 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'high' AS column_name, COALESCE(TO_CHAR(MAX(high), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 88 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'low' AS column_name, COALESCE(TO_CHAR(SUM(low), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 89 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'low' AS column_name, COALESCE(TO_CHAR(MIN(low), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 90 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'low' AS column_name, COALESCE(TO_CHAR(MAX(low), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 91 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'close' AS column_name, COALESCE(TO_CHAR(SUM(close), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 92 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'close' AS column_name, COALESCE(TO_CHAR(MIN(close), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 93 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'close' AS column_name, COALESCE(TO_CHAR(MAX(close), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 94 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'volume' AS column_name, COALESCE(TO_CHAR(SUM(volume), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 95 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'volume' AS column_name, COALESCE(TO_CHAR(MIN(volume), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 96 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'volume' AS column_name, COALESCE(TO_CHAR(MAX(volume), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 97 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'change' AS column_name, COALESCE(TO_CHAR(SUM("change"), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 98 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'change' AS column_name, COALESCE(TO_CHAR(MIN("change"), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 99 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'change' AS column_name, COALESCE(TO_CHAR(MAX("change"), 'TM9'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 100 AS seq, 'daily_price' AS table_name, 'SUM' AS check_type, 'change_rate' AS column_name, COALESCE(TO_CHAR(SUM("changeRate"), 'FM999999999999999990.00'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 101 AS seq, 'daily_price' AS table_name, 'MIN' AS check_type, 'change_rate' AS column_name, COALESCE(TO_CHAR(MIN("changeRate"), 'FM999999999999999990.00'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 102 AS seq, 'daily_price' AS table_name, 'MAX' AS check_type, 'change_rate' AS column_name, COALESCE(TO_CHAR(MAX("changeRate"), 'FM999999999999999990.00'), 'NULL') AS result_value FROM daily_price
    UNION ALL
    SELECT 103 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'id' AS column_name, TO_CHAR(COUNT(*) - COUNT(id), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 104 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'code' AS column_name, TO_CHAR(COUNT(*) - COUNT(code), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 105 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'date' AS column_name, TO_CHAR(COUNT(*) - COUNT("date"), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 106 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'open' AS column_name, TO_CHAR(COUNT(*) - COUNT(open), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 107 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'high' AS column_name, TO_CHAR(COUNT(*) - COUNT(high), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 108 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'low' AS column_name, TO_CHAR(COUNT(*) - COUNT(low), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 109 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'close' AS column_name, TO_CHAR(COUNT(*) - COUNT(close), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 110 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'volume' AS column_name, TO_CHAR(COUNT(*) - COUNT(volume), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 111 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'change' AS column_name, TO_CHAR(COUNT(*) - COUNT("change"), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 112 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'change_rate' AS column_name, TO_CHAR(COUNT(*) - COUNT("changeRate"), 'TM9') AS result_value FROM daily_price
    UNION ALL
    SELECT 113 AS seq, 'daily_price' AS table_name, 'NULL_COUNT' AS check_type, 'updated_at' AS column_name, TO_CHAR(COUNT(*) - COUNT(updated_at), 'TM9') AS result_value FROM daily_price
) v
ORDER BY seq;
