
--Business Question:
--Which ticket categories create the highest backlog and are repeatedly opened?

--Our Dataset: DA_Practice / Table name: Support_Tickets

--First running the count of the tickets using COUNT(*) to measure the sample we're working on:

SELECT COUNT(*) FROM `DA_Practice.Support_Tickets`; --(total tickets are 200,000)

--We'll count each category number of tickets to understand which category we face most issues with:

SELECT category, COUNT(category) AS category_ticket_count
FROM `data-analytics-practice-61.DA_Practice.Support_Tickets` 
GROUP BY category
ORDER BY category_ticket_count DESC;

--(We have 10 issue categories, ranking each categories most opened tickets having Feature request, Subscription Cancellation, Performance Issues as most opened cases, and Account suspension with the least opened cases)

--Identifying the ticket status types:

SELECT DISTINCT status FROM `DA_Practice.Support_Tickets`; --(We get Open/In-Progress/Pending Customer/Resolved/Closed)

--Counting backlog cases:

SELECT COUNT(CASE WHEN status NOT IN ('Resolved','Closed') THEN 1 END) AS backlog_count FROM `DA_Practice.Support_Tickets`; --(Total unresolved tickets)

--We'll also count the re-opened cases using:

SELECT 
    COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) AS reopened_tickets,
    COUNT(*) AS total_tickets,
    ROUND(COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) * 100.0 / COUNT(*),2) AS repeat_ticket_rate
FROM `DA_Practice.Support_Tickets`;    --(Counting 190479 reopened tickets with a rate of 95.24%)

--after inspecting the data, many of those customers would call for example regarding a billing issue, and a year later calling regarding a whole another issue,
--We segment repeat-ticket behavior by category to identify categories with the highest volume of repeat customer interactions, 
--so we'll enhance the data structure of this measure by running a command that filters categories from logged tickets.

--to filter reopened tickets and backlog along their ratio with categories we'll run:

SELECT 
    COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) AS repeat_tickets,
    ROUND(COUNT( CASE WHEN previous_tickets > 0 THEN 1 END) * 100 / COUNT(*), 2) AS reopened_ticket_rate,
    COUNT(CASE WHEN status NOT IN('Resolved','Closed') THEN 1 END) AS backlog_tickets,
    ROUND(COUNT(CASE WHEN status NOT IN ('Resolved','Closed') THEN 1 END) * 100 / COUNT(*), 2) AS backlog_rate,
    category
FROM `data-analytics-practice-61.DA_Practice.Support_Tickets`
GROUP BY category
ORDER BY repeat_tickets DESC, backlog_rate DESC;


--Discovery:
--during exploratory data analysis (EDA), I profiled the previous_tickets distribution and found an unnatural uniform distribution where exactly ~95% of users had prior tickets.

--Conclusion:
--EDA revealed an unusually uniform distribution in previous_tickets,
--with approximately 95% of records indicating prior customer interactions.
--This pattern suggests the dataset is synthetic or simulated rather than
--representative of a live production environment.
--The project should therefore be viewed as a demonstration of SQL analysis
--and investigative thinking rather than operational business findings.

