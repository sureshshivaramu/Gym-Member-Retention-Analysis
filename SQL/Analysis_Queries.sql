SELECT TOP 10 *
FROM Gym_Member_Retention_Dataset;

SELECT COUNT(*)
FROM Gym_Member_Retention_Dataset;

-- Membership Distribution

SELECT Membership_Type,
COUNT(*) AS Total_Members
FROM Gym_Member_Retention_Dataset
GROUP BY Membership_Type;

-- Renewal Rate

SELECT Renewed_Membership,
COUNT(*) AS Total_Members
FROM Gym_Member_Retention_Dataset
GROUP BY Renewed_Membership;

-- Risk Distribution

SELECT Risk_Level,
COUNT(*) AS Members
FROM Gym_Member_Retention_Dataset
GROUP BY Risk_Level;

-- Monthly Members At Risk

SELECT COUNT(*) AS At_Risk_Monthly_Members
FROM Gym_Member_Retention_Dataset
WHERE Membership_Type='Monthly'
AND Risk_Level IN ('High','Critical');

-- Revenue At Risk

SELECT SUM(Monthly_Fee) AS Revenue_At_Risk
FROM Gym_Member_Retention_Dataset
WHERE Membership_Type='Monthly'
AND Risk_Level IN ('High','Critical');

---Attendance vs Renewal

SELECT
    CASE
        WHEN Attendance_Percentage <= 20 THEN '0-20%'
        WHEN Attendance_Percentage <= 40 THEN '21-40%'
        WHEN Attendance_Percentage <= 60 THEN '41-60%'
        WHEN Attendance_Percentage <= 80 THEN '61-80%'
        ELSE '81-100%'
    END AS Attendance_Group,
    Renewed_Membership,
    COUNT(*) AS Members
FROM Gym_Member_Retention_Dataset
GROUP BY
    CASE
        WHEN Attendance_Percentage <= 20 THEN '0-20%'
        WHEN Attendance_Percentage <= 40 THEN '21-40%'
        WHEN Attendance_Percentage <= 60 THEN '41-60%'
        WHEN Attendance_Percentage <= 80 THEN '61-80%'
        ELSE '81-100%'
    END,
    Renewed_Membership
ORDER BY Attendance_Group;

---Trainer Impact
SELECT
    Trainer_Assigned,
    Renewed_Membership,
    COUNT(*) AS Members
FROM Gym_Member_Retention_Dataset
GROUP BY
    Trainer_Assigned,
    Renewed_Membership;

--Goal vs Renewal

SELECT
    Goal,
    Renewed_Membership,
    COUNT(*) AS Members
FROM Gym_Member_Retention_Dataset
GROUP BY
    Goal,
    Renewed_Membership
ORDER BY Goal;

-- Top Monthly Members Requiring Intervention
SELECT TOP 20
    Member_ID,
    Membership_Type,
    Attendance_Percentage,
    Consecutive_Missed_Days,
    Monthly_Fee,
    Risk_Level
FROM Gym_Member_Retention_Dataset
WHERE Membership_Type='Monthly'
AND Risk_Level IN ('High','Critical')
ORDER BY Attendance_Percentage ASC;

--Revenue at Risk by Membership Type

SELECT
    Membership_Type,
    SUM(Monthly_Fee) AS Revenue_At_Risk
FROM Gym_Member_Retention_Dataset
WHERE Risk_Level IN ('High','Critical')
GROUP BY Membership_Type;

-- Overall Renewal Percentage
SELECT
    CAST(
        100.0 * SUM(CASE WHEN Renewed_Membership = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Renewal_Percentage
FROM Gym_Member_Retention_Dataset;