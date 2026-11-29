-- Export the result with column headers as UTF-8 CSV named housing_price.csv.
-- Keep area-suspect rows so the notebook can count and filter them.
SELECT
    housing.property_id,
    location.city,
    location.district,
    housing.area_sqm,
    housing.price_per_sqm_million,
    housing.direction_id,
    CASE housing.area_suspect
        WHEN TRUE THEN 'true'
        WHEN FALSE THEN 'false'
    END AS area_suspect
FROM public.fact_housing AS housing
LEFT JOIN public.dim_location AS location
    ON housing.location_id = location.location_id
ORDER BY housing.property_id;
