-- BITAND truncates NUMBER operands and applies a signed 128-bit AND.
SELECT ARRAY[
    sys.bitand(1.9, 2.1)::text,
    sys.bitand(-1.9, 3.9)::text,
    sys.bitand(18446744073709551617, 18446744073709551615)::text,
    sys.bitand(-18446744073709551616, 18446744073709551615)::text,
    sys.bitand(-170141183460469231731687303715884105728, -1)::text,
    sys.bitand(170141183460469231731687303715884105727, -1)::text
] AS bitand_results;

SELECT sys.bitand(NULL::sys.number, 1) IS NULL AS null_result;

-- NaN propagates; infinities and integers outside the documented range fail.
SELECT sys.bitand('NaN'::sys.number, 1)::text AS nan_result;
SELECT sys.bitand('Infinity'::sys.number, 1);
SELECT sys.bitand(170141183460469231731687303715884105728, 1);
SELECT sys.bitand(-170141183460469231731687303715884105729, 1);
