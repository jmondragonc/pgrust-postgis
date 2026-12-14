-- pgrust-only: extension statistics slots (stakind 100/101) written by a
-- compute_stats callback and read back by an estimator registered by prosrc.
CREATE EXTENSION test_custom_types;
CREATE TABLE ce (v int_custom);
-- 900 rows at 1, 100 rows at 1000: min 1, max 1000, midpoint 500.
INSERT INTO ce SELECT (CASE WHEN i <= 900 THEN 1 ELSE 1000 END)::text::int_custom
  FROM generate_series(1, 1000) i;
ALTER TYPE int_custom SET (ANALYZE = int_custom_typanalyze_stakind);
SET enable_hashjoin = off;
SET enable_mergejoin = off;

CREATE FUNCTION rows_est(q text) RETURNS text LANGUAGE plpgsql AS $$
DECLARE r text;
BEGIN
  FOR r IN EXECUTE 'EXPLAIN ' || q LOOP
    RETURN substring(r from 'rows=\d+');
  END LOOP;
END $$;

-- before ANALYZE the estimator has no statistics: default selectivity (5 rows)
SELECT rows_est($$SELECT * FROM ce WHERE v <% '500'::int_custom$$);
SELECT count(*) FROM pg_statistic WHERE starelid = 'ce'::regclass;
ANALYZE ce;
SELECT stakind1, stakind2, stakind3, stanumbers1, stavalues2::text
  FROM pg_statistic WHERE starelid = 'ce'::regclass;

-- 0.9 of 1000 rows
SELECT rows_est($$SELECT * FROM ce WHERE v <% '500'::int_custom$$);
-- at or below the observed minimum: 0 (clamped to 1 row)
SELECT rows_est($$SELECT * FROM ce WHERE v <% '1'::int_custom$$);
-- above the observed maximum: all rows
SELECT rows_est($$SELECT * FROM ce WHERE v <% '2000'::int_custom$$);
-- join estimator: 1000 * 1000 * 0.9 * 0.9
SELECT rows_est($$SELECT * FROM ce a JOIN ce b ON a.v <% b.v$$);
DROP FUNCTION rows_est(text);
DROP TABLE ce;
DROP EXTENSION test_custom_types CASCADE;
