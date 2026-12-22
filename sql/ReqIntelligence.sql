CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    budget DECIMAL(12,2) CHECK (budget >= 0),
    start_date DATE,
    end_date DATE
);

CREATE TABLE requirements (
    requirement_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    requirement_name VARCHAR(200) NOT NULL,
    module VARCHAR(100),
    criticality INT NOT NULL
        CHECK (criticality BETWEEN 1 AND 5),
    status VARCHAR(30) NOT NULL
        CHECK (status IN (
            'Open', 'In Progress', 'Completed'
        )),
    created_date DATE,
    planned_date DATE NOT NULL,
    actual_date DATE,
    FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
);

CREATE TABLE test_cases (
    test_id INT PRIMARY KEY,
    requirement_id INT NOT NULL,
    test_name VARCHAR(200),
    test_status VARCHAR(30) NOT NULL
        CHECK (test_status IN (
            'Passed', 'Failed', 'Not Executed'
        )),
    FOREIGN KEY (requirement_id)
        REFERENCES requirements(requirement_id)
);

CREATE TABLE change_requests (
    change_id INT PRIMARY KEY,
    requirement_id INT NOT NULL,
    change_date DATE NOT NULL,
    change_reason VARCHAR(200),
    rework_hours DECIMAL(8,2) NOT NULL
        CHECK (rework_hours >= 0),
    hourly_cost DECIMAL(8,2) NOT NULL
        CHECK (hourly_cost >= 0),
    FOREIGN KEY (requirement_id)
        REFERENCES requirements(requirement_id)
);

CREATE TABLE defects (
    defect_id INT PRIMARY KEY,
    requirement_id INT NOT NULL,
    severity VARCHAR(20) NOT NULL
        CHECK (severity IN (
            'Critical', 'High', 'Medium', 'Low'
        )),
    defect_status VARCHAR(20) NOT NULL
        CHECK (defect_status IN (
            'Open', 'Resolved'
        )),
    FOREIGN KEY (requirement_id)
        REFERENCES requirements(requirement_id)
);

CREATE TABLE effort_tracking (
    effort_id INT PRIMARY KEY,
    requirement_id INT NOT NULL UNIQUE,
    estimated_hours DECIMAL(8,2) NOT NULL
        CHECK (estimated_hours >= 0),
    actual_hours DECIMAL(8,2) NOT NULL
        CHECK (actual_hours >= 0),
    FOREIGN KEY (requirement_id)
        REFERENCES requirements(requirement_id)
);

INSERT INTO projects VALUES
(1, 'Digital Banking Platform',
 'Financial Technology', 150000,
 '2026-01-01', '2026-06-30'),

(2, 'Retail Management System',
 'Retail Technology', 100000,
 '2026-01-01', '2026-06-30'),

(3, 'Healthcare Portal',
 'Healthcare Technology', 200000,
 '2026-01-01', '2026-06-30');

 INSERT INTO requirements VALUES

(101, 1, 'User authentication',
 'Security', 5, 'Completed',
 '2026-01-01', '2026-02-01', '2026-02-05'),

(102, 1, 'Transaction validation',
 'Payment', 5, 'In Progress',
 '2026-01-05', '2026-02-15', NULL),

(103, 1, 'Account dashboard',
 'Reporting', 3, 'Completed',
 '2026-01-10', '2026-02-20', '2026-02-18'),

(104, 1, 'Data encryption',
 'Security', 5, 'In Progress',
 '2026-01-12', '2026-03-01', NULL),

(105, 1, 'Transaction notifications',
 'Interface', 3, 'Completed',
 '2026-01-15', '2026-03-05', '2026-03-08'),

(106, 2, 'Inventory tracking',
 'Inventory', 4, 'In Progress',
 '2026-01-01', '2026-02-10', NULL),

(107, 2, 'Sales reporting',
 'Reporting', 3, 'Completed',
 '2026-01-05', '2026-02-15', '2026-02-14'),

(108, 2, 'Supplier integration',
 'Interface', 4, 'Open',
 '2026-01-10', '2026-03-10', NULL),

(109, 2, 'Customer management',
 'User Management', 2, 'Completed',
 '2026-01-12', '2026-03-01', '2026-02-25'),

(110, 2, 'Payment processing',
 'Payment', 5, 'In Progress',
 '2026-01-15', '2026-03-15', NULL),

(111, 3, 'Patient authentication',
 'Security', 5, 'Completed',
 '2026-01-01', '2026-02-01', '2026-02-08'),

(112, 3, 'Appointment scheduling',
 'User Management', 3, 'Completed',
 '2026-01-05', '2026-02-20', '2026-02-19'),

(113, 3, 'Medical record integration',
 'Interface', 5, 'In Progress',
 '2026-01-10', '2026-03-01', NULL),

(114, 3, 'Patient analytics',
 'Reporting', 3, 'Open',
 '2026-01-12', '2026-04-15', NULL),

(115, 3, 'Access permissions',
 'Security', 5, 'In Progress',
 '2026-01-15', '2026-03-20', NULL);

 INSERT INTO test_cases VALUES
(1, 101, 'Valid login', 'Passed'),
(2, 101, 'Invalid login', 'Passed'),
(3, 102, 'Valid transaction', 'Failed'),
(4, 102, 'Invalid transaction', 'Not Executed'),
(5, 103, 'Dashboard loading', 'Passed'),
(6, 104, 'Encryption validation', 'Failed'),
(7, 105, 'Notification delivery', 'Passed'),
(8, 106, 'Inventory update', 'Failed'),
(9, 107, 'Sales report generation', 'Passed'),
(10, 109, 'Customer registration', 'Passed'),
(11, 110, 'Payment validation', 'Failed'),
(12, 110, 'Payment rejection', 'Not Executed'),
(13, 111, 'Patient login', 'Passed'),
(14, 111, 'Invalid credentials', 'Passed'),
(15, 112, 'Appointment booking', 'Passed'),
(16, 113, 'Record synchronization', 'Failed'),
(17, 113, 'Record retrieval', 'Not Executed'),
(18, 115, 'Role validation', 'Failed'),
(19, 115, 'Unauthorized access', 'Not Executed');

INSERT INTO change_requests VALUES
(1, 101, '2026-01-15', 'Security enhancement', 8, 60),
(2, 102, '2026-01-20', 'Business rule change', 20, 60),
(3, 102, '2026-02-05', 'Validation update', 15, 60),
(4, 104, '2026-02-10', 'Encryption redesign', 30, 70),
(5, 105, '2026-02-15', 'Notification update', 5, 50),
(6, 106, '2026-02-18', 'Inventory logic change', 25, 55),
(7, 108, '2026-03-01', 'Supplier API change', 18, 60),
(8, 110, '2026-03-05', 'Payment rule change', 24, 65),
(9, 111, '2026-02-01', 'Authentication update', 10, 70),
(10, 113, '2026-03-10', 'Interface redesign', 35, 75),
(11, 113, '2026-03-15', 'Data format change', 20, 75),
(12, 115, '2026-03-18', 'Permission update', 16, 70);

INSERT INTO defects VALUES
(1, 101, 'Medium', 'Resolved'),
(2, 102, 'Critical', 'Open'),
(3, 102, 'High', 'Open'),
(4, 104, 'Critical', 'Open'),
(5, 105, 'Low', 'Resolved'),
(6, 106, 'High', 'Open'),
(7, 108, 'Medium', 'Open'),
(8, 110, 'Critical', 'Open'),
(9, 110, 'High', 'Open'),
(10, 111, 'Medium', 'Resolved'),
(11, 113, 'Critical', 'Open'),
(12, 113, 'High', 'Open'),
(13, 115, 'High', 'Open');

INSERT INTO effort_tracking VALUES
(1, 101, 40, 48),
(2, 102, 60, 95),
(3, 103, 30, 28),
(4, 104, 50, 80),
(5, 105, 25, 30),
(6, 106, 45, 70),
(7, 107, 30, 28),
(8, 108, 50, 18),
(9, 109, 25, 22),
(10, 110, 60, 84),
(11, 111, 40, 50),
(12, 112, 30, 28),
(13, 113, 70, 125),
(14, 114, 40, 0),
(15, 115, 50, 66);


SELECT 'Projects' AS table_name, COUNT(*) AS records FROM projects

UNION ALL SELECT 'Requirements', COUNT(*)FROM requirements

UNION ALL SELECT 'Test Cases', COUNT(*)FROM test_cases

UNION ALL SELECT 'Change Requests', COUNT(*)FROM change_requests

UNION ALL SELECT 'Defects', COUNT(*)FROM defects

UNION ALL SELECT 'Effort Tracking', COUNT(*)FROM effort_tracking;

SELECT
    status,
    COUNT(*) AS requirement_count
FROM requirements
GROUP BY status
ORDER BY requirement_count DESC;

SELECT
    r.requirement_id,
    r.requirement_name,
    r.module,
    r.criticality
FROM requirements r
LEFT JOIN test_cases t
    ON r.requirement_id = t.requirement_id
WHERE t.test_id IS NULL;

SELECT
    COUNT(DISTINCT r.requirement_id)
        AS total_requirements,

    COUNT(DISTINCT t.requirement_id)
        AS covered_requirements,

    ROUND(
        COUNT(DISTINCT t.requirement_id) * 100.0
        / NULLIF(
            COUNT(DISTINCT r.requirement_id), 0
        ), 2
    ) AS coverage_percentage

FROM requirements r
LEFT JOIN test_cases t
    ON r.requirement_id = t.requirement_id;

	SELECT
    r.requirement_id,
    r.requirement_name,
    SUM(c.rework_hours) AS total_rework_hours,
    SUM(c.rework_hours * c.hourly_cost)
        AS rework_cost
FROM requirements r
JOIN change_requests c
    ON r.requirement_id = c.requirement_id
GROUP BY
    r.requirement_id,
    r.requirement_name
ORDER BY rework_cost DESC;

SELECT
    requirement_id,
    requirement_name,
    module,
    planned_date,
    status,
    DATE '2026-03-31' - planned_date
        AS overdue_days
FROM requirements
WHERE status <> 'Completed'
  AND planned_date < DATE '2026-03-31'
ORDER BY overdue_days DESC;

SELECT
    r.requirement_name,
    e.estimated_hours,
    e.actual_hours,

    e.actual_hours - e.estimated_hours
        AS effort_variance,

    ROUND(
        (e.actual_hours - e.estimated_hours)
        * 100.0 /
        NULLIF(e.estimated_hours, 0), 2
    ) AS variance_percentage

FROM effort_tracking e
JOIN requirements r
    ON e.requirement_id = r.requirement_id
ORDER BY effort_variance DESC;

CREATE OR REPLACE VIEW requirement_intelligence AS

WITH test_summary AS (

    SELECT
        requirement_id,
        COUNT(*) AS total_tests,

        COUNT(*) FILTER (
            WHERE test_status = 'Passed'
        ) AS passed_tests,

        COUNT(*) FILTER (
            WHERE test_status = 'Failed'
        ) AS failed_tests

    FROM test_cases
    GROUP BY requirement_id

),

change_summary AS (

    SELECT
        requirement_id,
        COUNT(*) AS total_changes,
        SUM(rework_hours) AS rework_hours,

        SUM(rework_hours * hourly_cost)
            AS rework_cost

    FROM change_requests
    GROUP BY requirement_id

),

defect_summary AS (

    SELECT
        requirement_id,
        COUNT(*) AS total_defects,

        COUNT(*) FILTER (
            WHERE defect_status = 'Open'
        ) AS open_defects,

        COUNT(*) FILTER (
            WHERE defect_status = 'Open'
              AND severity = 'Critical'
        ) AS critical_defects

    FROM defects
    GROUP BY requirement_id

),

base_data AS (

    SELECT
        r.requirement_id,
        p.project_name,
        p.department,
        r.requirement_name,
        r.module,
        r.criticality,
        r.status,
        r.created_date,
        r.planned_date,
        r.actual_date,

        COALESCE(t.total_tests, 0)
            AS total_tests,

        COALESCE(t.passed_tests, 0)
            AS passed_tests,

        COALESCE(t.failed_tests, 0)
            AS failed_tests,

        CASE
            WHEN COALESCE(t.total_tests, 0) > 0
            THEN 1
            ELSE 0
        END AS has_test_coverage,

        COALESCE(
            ROUND(
                t.passed_tests * 100.0 /
                NULLIF(t.total_tests, 0), 2
            ), 0
        ) AS test_pass_percentage,

        COALESCE(c.total_changes, 0)
            AS total_changes,

        COALESCE(c.rework_hours, 0)
            AS rework_hours,

        COALESCE(c.rework_cost, 0)
            AS rework_cost,

        COALESCE(d.total_defects, 0)
            AS total_defects,

        COALESCE(d.open_defects, 0)
            AS open_defects,

        COALESCE(d.critical_defects, 0)
            AS critical_defects,

        e.estimated_hours,
        e.actual_hours,

        e.actual_hours - e.estimated_hours
            AS effort_variance,

        GREATEST(
            COALESCE(
                r.actual_date,
                DATE '2026-03-31'
            ) - r.planned_date,
            0
        ) AS delay_days

    FROM requirements r

    JOIN projects p
        ON r.project_id = p.project_id

    LEFT JOIN test_summary t
        ON r.requirement_id = t.requirement_id

    LEFT JOIN change_summary c
        ON r.requirement_id = c.requirement_id

    LEFT JOIN defect_summary d
        ON r.requirement_id = d.requirement_id

    LEFT JOIN effort_tracking e
        ON r.requirement_id = e.requirement_id

),

scored_data AS (

    SELECT
        *,

        ROUND(

            (criticality / 5.0) * 35

            + ((100 - test_pass_percentage)
                / 100.0) * 30

            + LEAST(
                total_changes / 10.0, 1
              ) * 20

            + LEAST(
                delay_days / 20.0, 1
              ) * 15,

            2

        ) AS business_impact_score

    FROM base_data

)

SELECT
    *,

    CASE
        WHEN business_impact_score >= 70
            THEN 'High'
        WHEN business_impact_score >= 40
            THEN 'Medium'
        ELSE 'Low'
    END AS risk_level,

    CASE
        WHEN status = 'Completed'
            THEN 'Review historical performance'

        WHEN critical_defects > 0
            THEN 'Resolve critical defects'

        WHEN has_test_coverage = 0
            THEN 'Create test cases'

        WHEN failed_tests > 0
            THEN 'Resolve failed tests'

        WHEN delay_days > 0
            THEN 'Review delivery schedule'

        ELSE 'Continue monitoring'

    END AS recommended_action

FROM scored_data;

SELECT *
FROM requirement_intelligence
ORDER BY business_impact_score DESC;

SELECT
    requirement_id,
    requirement_name,
    project_name,
    business_impact_score,
    risk_level,
    rework_cost,
    recommended_action
FROM requirement_intelligence
ORDER BY business_impact_score DESC;

SELECT
    requirement_id,
    COUNT(*) AS records
FROM requirement_intelligence
GROUP BY requirement_id
HAVING COUNT(*) > 1;

SELECT *
FROM requirement_intelligence
WHERE business_impact_score < 0
   OR business_impact_score > 100;

SELECT
    (
        SELECT SUM(rework_hours * hourly_cost)
        FROM change_requests
    ) AS original_cost,

    (
        SELECT SUM(rework_cost)
        FROM requirement_intelligence
    ) AS analytics_cost;

SELECT
    COUNT(*) AS total_requirements,

    COUNT(*) FILTER (
        WHERE status = 'Completed'
    ) AS completed_requirements,

    COUNT(*) FILTER (
        WHERE risk_level = 'High'
          AND status <> 'Completed'
    ) AS active_high_risk_requirements,

    ROUND(
        AVG(has_test_coverage) * 100, 2
    ) AS test_coverage_percentage,

    ROUND(
        SUM(passed_tests) * 100.0 /
        NULLIF(SUM(total_tests), 0), 2
    ) AS test_pass_rate,

    SUM(total_changes) AS total_changes,

    SUM(rework_cost) AS total_rework_cost,

    SUM(open_defects) AS open_defects,

    SUM(critical_defects) AS critical_defects,

    ROUND(
        AVG(business_impact_score), 2
    ) AS average_risk_score

FROM requirement_intelligence;

CREATE OR REPLACE VIEW monthly_rework_cost AS

SELECT
    c.change_id,
    c.change_date,

    DATE_TRUNC(
        'month', c.change_date
    )::DATE AS month,

    p.project_name,
    r.requirement_id,
    r.requirement_name,
    r.module,
    c.change_reason,
    c.rework_hours,
    c.hourly_cost,

    c.rework_hours * c.hourly_cost
        AS rework_cost

FROM change_requests c

JOIN requirements r
    ON c.requirement_id = r.requirement_id

JOIN projects p
    ON r.project_id = p.project_id;

SELECT
    month,
    SUM(rework_cost) AS monthly_cost
FROM monthly_rework_cost
GROUP BY month
ORDER BY month;

SELECT
    requirement_id,
    requirement_name,
    project_name,
    module,
    business_impact_score,
    risk_level,
    rework_cost,
    critical_defects,
    recommended_action,

    DENSE_RANK() OVER (
        ORDER BY business_impact_score DESC
    ) AS action_priority

FROM requirement_intelligence

WHERE status <> 'Completed'

ORDER BY action_priority, requirement_id;
