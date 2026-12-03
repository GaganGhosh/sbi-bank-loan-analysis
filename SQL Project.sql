CREATE TABLE SBI(
	loan_id VARCHAR(50) PRIMARY KEY,
	address_state VARCHAR(50),
	application_type VARCHAR(20),
	emp_length VARCHAR(10),
	emp_title VARCHAR(85),
	grade VARCHAR(5),
	home_ownership VARCHAR(20),
	issue_date DATE,
	last_credit_pull_date DATE,
	last_payment_date DATE,
	loan_status VARCHAR(20),
	next_payment_date DATE,
	member_id INT,
	purpose	VARCHAR(50),
	sub_grade VARCHAR(5),
	term VARCHAR(20),
	verification_status VARCHAR(50),
	annual_income INT,
	dti FLOAT,
	installment FLOAT,	
	int_rate FLOAT,
	loan_amount INT,
	total_acc INT,
	total_payment INT,
	loan_product VARCHAR(50),
	cibil_score INT
);

SELECT * FROM SBI;

-- 1. Total Loan Applications

	SELECT COUNT(*) AS TOTAL_APPLICATIONS
	FROM SBI;

-- 2. MTD Loan Applications

	SELECT
	    COUNT(loan_id) AS mtd_total_applications
	FROM SBI
	WHERE EXTRACT(MONTH FROM issue_date) = 12 AND EXTRACT(YEAR FROM issue_date) = 2026;

-- 3. PMTD Loan Applications

	SELECT 
		COUNT(loan_id) AS Total_Applications 
	FROM SBI
	WHERE EXTRACT(MONTH FROM issue_date) = 11

-- 4. Total Funded Amount

	SELECT SUM(loan_amount) AS Total_Funded_Amount 
	FROM SBI

-- 5. MTD Total Funded Amount

		SELECT SUM(loan_amount) AS Total_Funded_Amount 
		FROM SBI
	WHERE MONTH(issue_date) = 12

-- 6. PMTD Total Funded Amount

	SELECT SUM(loan_amount) AS Total_Funded_Amount
	FROM SBI
	WHERE EXTRACT (MONTH FROM issue_date) = 11

-- 7. Total Amount Recived

	SELECT SUM(total_payment) AS Total_Amount_Collected 
	FROM SBI

-- 8. MTD Total Amount Received

	SELECT SUM(total_payment) AS Total_Amount_Collected 
	FROM SBI
	WHERE EXTRACT (MONTH FROM issue_date) = 12

-- 9. PMTD Total Amount Received

	SELECT SUM(total_payment) AS Total_Amount_Collected 
	FROM SBI
	WHERE EXTRACT (MONTH FROM issue_date) = 11

-- 10. Average Interest Rate

	SELECT AVG(int_rate)*100 AS Avg_Int_Rate 
	FROM SBI

-- 11. MTD Average Interest

	SELECT AVG(int_rate)*100 AS MTD_Avg_Int_Rate 
	FROM SBI
	WHERE EXTRACT(MONTH FROM issue_date) = 12

-- 12. PMTD Average Interest

	SELECT AVG(int_rate)*100 AS PMTD_Avg_Int_Rate 
	FROM SBI
	WHERE EXTRACT (MONTH FROM issue_date) = 11

-- 13. Avg DTI

	SELECT AVG(dti)*100 AS Avg_DTI 
	FROM SBI

-- 14. MTD Avg DTI

	SELECT AVG(dti)*100 AS MTD_Avg_DTI 
	FROM SBI
	WHERE EXTRACT(MONTH FROM issue_date) = 12

														--GOOD LOAN ISSUED--

-- 15. Good Loan Percentage

	SELECT
	    (COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN loan_id END) * 100.0) / 
		COUNT(loan_id) AS Good_Loan_Percentage
	FROM SBI

-- 16. Good Loan Applications

	SELECT COUNT(loan_id) AS Good_Loan_Applications 
	FROM SBI
	WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

-- 17. Good Loan Funded Amount

	SELECT SUM(loan_amount) AS Good_Loan_Funded_amount 
	FROM SBI
	WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

-- 18. Good Loan Amount Received

	SELECT SUM(total_payment) AS Good_Loan_amount_received 
	FROM SBI
	WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

															-- BAD LOAN ISSUED --

-- 19. Bad Loan Percentage

	SELECT
	    (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / 
		COUNT(id) AS Bad_Loan_Percentage
	FROM SBI

-- 20. Bad Loan Applications

	SELECT COUNT(loan_id) AS Bad_Loan_Applications 
	FROM SBI
	WHERE loan_status = 'Charged Off'

-- 21. Bad Loan Funded Amount

	SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount 
	FROM SBI
	WHERE loan_status = 'Charged Off'

-- 22. Bad Loan Amount Received

	SELECT SUM(total_payment) AS Bad_Loan_amount_received 
	FROM SBI
	WHERE loan_status = 'Charged Off'

-- 23. LOAN STATUS

	SELECT
        loan_status,
        COUNT(loan_id) AS LoanCount,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
    FROM
        SBI
    GROUP BY
        loan_status

-- 24. MTD Loan Status

	SELECT 
		loan_status, 
		SUM(total_payment) AS MTD_Total_Amount_Received, 
		SUM(loan_amount) AS MTD_Total_Funded_Amount 
	FROM SBI
	WHERE EXTRACT (MONTH FROM issue_date) = 12 
	GROUP BY loan_status

																	-- BANK LOAN REPORT --
-- 25. MONTHLY OVERVIEW

		SELECT
	    EXTRACT(MONTH FROM issue_date) AS month_number,
	    TO_CHAR(issue_date, 'Month') AS month_name,
	    COUNT(loan_id) AS total_loan_applications,
	    SUM(loan_amount) AS total_funded_amount,
	    SUM(total_payment) AS total_amount_recovered
	FROM SBI
	GROUP BY
	    EXTRACT(MONTH FROM issue_date),
	    TO_CHAR(issue_date, 'Month')
	ORDER BY
	    EXTRACT(MONTH FROM issue_date);

-- 26. STATE OVERVIEW

	SELECT 
		address_state AS State, 
		COUNT(loan_id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
		SUM(total_payment) AS Total_Amount_Received
	FROM SBI
	GROUP BY address_state
	ORDER BY Total_Loan_Applications DESC

-- 27. TERM

	SELECT 
		term AS Term, 
		COUNT(loan_id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
		SUM(total_payment) AS Total_Amount_Received
	FROM SBI
	GROUP BY term
	ORDER BY Total_Loan_Applications DESC

-- 28. EMPLOYEE LENGTH

	SELECT 
		emp_length AS Employee_Length, 
		COUNT(loan_id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
		SUM(total_payment) AS Total_Amount_Received
	FROM SBI
	GROUP BY emp_length
	ORDER BY emp_length ASC

-- 29. PURPOSE

	SELECT 
		purpose AS PURPOSE, 
		COUNT(loan_id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
		SUM(total_payment) AS Total_Amount_Received
	FROM SBI
	GROUP BY purpose
	ORDER BY Total_Funded_Amount DESC

-- 30. HOME OWNERSHIP

	SELECT 
		home_ownership AS Home_Ownership, 
		COUNT(loan_id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
		SUM(total_payment) AS Total_Amount_Received
	FROM SBI
	GROUP BY home_ownership
	ORDER BY home_ownership




