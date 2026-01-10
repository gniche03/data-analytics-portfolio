-- Grammy.com Audience Engagement Analysis
-- Author: Gbolahan Labelu

-- Average engagement metrics by site
SELECT
    site_name,
    AVG(pages_per_session) AS avg_pages_per_session,
    AVG(bounce_rate) AS avg_bounce_rate,
    AVG(avg_session_duration_seconds) AS avg_session_duration
FROM grammy_web_analytics
GROUP BY site_name;
GO

-- Mobile vs Desktop traffic comparison
SELECT
    device_type,
    COUNT(session_id) AS total_sessions,
    ROUND(COUNT(session_id) * 100.0 / SUM(COUNT(session_id)) OVER (), 2) AS session_percentage
FROM grammy_web_analytics
GROUP BY device_type;
GO

-- CTA performance comparison (A/B Test)
SELECT
    site_name,
    AVG(cta_click_rate) AS avg_cta_click_rate
FROM grammy_web_analytics
GROUP BY site_name;
GO

-- High-traffic event analysis (e.g., Grammy Show Night)
SELECT
    event_date,
    COUNT(session_id) AS sessions
FROM grammy_web_analytics
GROUP BY event_date
ORDER BY sessions DESC;
GO