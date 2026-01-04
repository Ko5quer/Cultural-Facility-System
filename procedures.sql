CREATE OR REPLACE PROCEDURE Province_Capacity_Utilization_procedure
AS
BEGIN
        FOR rec IN (
                SELECT
                PROVINCES.ProvinceName,
                COUNT(FACILITIES.facilityID) AS total_facilities,
                NVL(SUM(FACILITIES.Capacity), 0) AS total_capacity,
                NVL(COUNT(ACTIVITIES.actRef), 0) AS total_activities,
                (NVL(COUNT(ACTIVITIES.actRef), 0) / NVL(SUM(FACILITIES.Capacity), 1)) * 100
        AS utilization_pct
                FROM PROVINCES
                LEFT JOIN MUNICIPALITIES
                        ON MUNICIPALITIES.ProvinceCode = PROVINCES.ProvinceCode
                LEFT JOIN FACILITIES
                        ON FACILITIES.munCode = MUNICIPALITIES.munCode
                LEFT JOIN ACTIVITIES
                        ON ACTIVITIES.ProvinceCode = PROVINCES.ProvinceCode
                GROUP BY PROVINCES.ProvinceName
                ORDER BY utilization_pct DESC
)
LOOP
        DBMS_OUTPUT.PUT_LINE(
                'Province: ' || rec.ProvinceName ||
                ' | Facilities: ' || rec.total_facilities ||
                ' | Capacity: ' || rec.total_capacity ||
                ' | Activities: ' || rec.total_activities ||
                ' | Utilization: ' || TO_CHAR(rec.utilization_pct, 'FM9990.00') || '%'
);
        END LOOP;
END;
/
SET SERVEROUTPUT ON;
EXEC Province_Capacity_Utilization_procedure;

