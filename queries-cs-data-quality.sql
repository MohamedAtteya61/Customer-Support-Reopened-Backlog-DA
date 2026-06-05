

--Our Dataset: DA_Practice / Table name: Support_Tickets

--First running the count of the tickets using COUNT(*) to measure the sample we're working on:

SELECT COUNT(*) FROM `DA_Practice.Support_Tickets`; (total tickets are 200,000)

--We'll count each category number of tickets to understand which category we face most issues with:

SELECT category, COUNT(category) AS category_ticket_count
FROM `data-analytics-practice-61.DA_Practice.Support_Tickets` 
GROUP BY category
ORDER BY ticket_category_count DESC;

--to get:
--1	Feature Request	          20169
--2	Subscription Cancellation 20096
--3	Performance Issue	  20074
--4	Security Concern	  20040
--5	Login Issue	          20002
--6	Payment Problem	          19997
--7	Bug Report	          19981
--8	Refund Request	          19900
--9	Data Sync Issue	          19877
--10	Account Suspension        19864

--(We have 10 issue categories, ranking each categories most opened tickets having Feature request, Subscription Cancellation, Performance Issues as most opened cases, and Account suspension with the least opened cases)

--Identifying the ticket status types:

SELECT DISTINCT status FROM `DA_Practice.Support_Tickets`; (We get Open/In-Progress/Pending Customer/Resolved/Closed)

-Counting backlog cases:

SELECT COUNT(CASE WHEN status NOT IN ('Resolved','Closed') THEN 1 END) AS backlog_count FROM `DA_Practice.Support_Tickets`; (Total unresolved tickets)

--We'll also count the re-opened cases using:

SELECT 
    COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) AS reopened_tickets,
    COUNT(*) AS total_tickets,
    ROUND(COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) * 100.0 / COUNT(*),2) AS repeat_ticket_rate
FROM `DA_Practice.Support_Tickets`;    (Counting 190479 reopened tickets with a rate of 95.24%)

--**after inspecting the data, many of those customers would call for example regarding a billing issue, and a year later calling regarding a whole another issue, we want to measure the re-opened tickets for the same category of issue, so we'll enhance the data structure of this measure by running a command that filters categories from logged tickets**




--to filter reopened tickets and backlog along their ratio with categories we'll run:

SELECT 
    COUNT(CASE WHEN previous_tickets > 0 THEN 1 END) AS repeat_tickets,
    ROUND(COUNT( CASE WHEN previous_tickets > 0 THEN 1 END) * 100 / COUNT(*), 2) AS reopened_ticket_rate,
    COUNT(CASE WHEN status NOT IN('Resolved','Closed') THEN 1 END) AS backlog_tickets,
    ROUND(COUNT(CASE WHEN status NOT IN ('Resolved','Closed') THEN 1 END) * 100 / COUNT(*), 2) AS backlog_rate,
    category
FROM `data-analytics-practice-61.DA_Practice.Support_Tickets`
GROUP BY category
ORDER BY repeat_tickets DESC, repeat_tickets DESC;

--we get:
--Row	repeat_tickets	reopened_ticket_rate	backlog_tickets	backlog_rate	category
--1	19200	95.2	12088	59.93	Feature Request
--2	19158	95.33	12062	60.02	Subscription Cancellation
--3	19127	95.28	12179	60.67	Performance Issue
--4	19093	95.27	12152	60.64	Security Concern
--5	19072	95.35	11946	59.72	Login Issue
--6	19066	95.34	11897	59.49	Payment Problem
--7	19025	95.22	11992	60.02	Bug Report
--8	18978	95.37	11814	59.37	Refund Request
--9	18903	95.16	11925	60.03	Account Suspension
--10	18857	94.87	11946	60.1	Data Sync Issue

--Discovery:
during exploratory data analysis (EDA), I profiled the previous_tickets distribution and found an unnatural uniform distribution where exactly ~95% of users had prior tickets.

--Conclusion: I've Identified that the dataset is synthetic or simulated, which limits its ability to serve as a 1-to-1 operational reflection of a live company but a showcase of my SQL skills.
