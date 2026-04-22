--What is a materialized view ?
--It is a database object that is created over an SQL query.
--It stores the SQL query and the data returned from the SQL query.

CREATE TABLE random_tab (id int, val decimal);

INSERT INTO random_tab
SELECT 1, random() FROM generate_series(1, 10000000);

INSERT INTO random_tab
SELECT 2, random() FROM generate_series(1, 10000000);

SELECT COUNT(1) FROM random_tab;

CREATE MATERIALIZED VIEW mv_random_tab
AS
SELECT id,AVG(val),COUNT(*)
FROM random_tab
GROUP BY id;

SELECT * FROM mv_random_tab;

SELECT * FROM vw_random_tab;

DELETE FROM random_tab WHERE id = 1;

REFRESH MATERIALIZED VIEW mv_random_tab;


CREATE MATERIALIZED VIEW vw_random_tab
AS
SELECT id,AVG(val),COUNT(*)
FROM random_tab
GROUP BY id;
