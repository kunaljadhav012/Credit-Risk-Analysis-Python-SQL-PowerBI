create database credit_risk_analysis;
use credit_risk_analysis;

select * from credits;

# 1 Avarage loan amount by loan Grade. 
select  count(*) as total_loans, round(avg(loan_amnt),2) as avg_loan, loan_grade
from credits 
group by loan_grade
order by loan_grade asc;
-- Business Insight:- Higest Avarage amount of loan is by grade 'G' followed by 'F' and 'E' showings more money is borrowed by riskiest grade


# 2 List of debtors where age is less than 25.
select round(avg(loan_amnt),2) as avg_loan_amnt , loan_intent
from credits
where person_age < 25 and loan_status = 1
group by loan_intent
order by avg_loan_amnt desc;
-- Business Insight:- Among under-25 defaults, Venture loans have the highest average exposure ($11,151.56),while Home Improvement has the lowest ($8,256.63).


# 3 List of age group with most amount of loans defaults.
select round(avg(loan_amnt),2) as avg_loan_amnt,
case when person_age between 20 and 25 then 'Young_Adults'
     when person_age between 26 and 55 then 'Adults'
     when person_age > 55 then 'Senior'
end as age_group
from credits 
where loan_status = 1
group by age_group 
order by avg_loan_amnt desc;
-- Business Insight:- Among defaulted loans (loan_status = 1), Seniors (> 55) carry the highest average loan exposure at $14,839.06,
-- compared to $11,353.62 for Adults (26–55) and $10,324.79 for Young Adults (20–25).     


# 4 Top 3 loan intent with the higest avg loan interest rate 
select loan_intent, round(avg(loan_int_rate),2) as avg_loan_int
from credits 
group by loan_intent
order by avg_loan_int desc 
limit 3;
-- Business Insight:- Home Improvement loans carry the highest average interest rate (11.22%), followed closely by Medical (11.05%) and Debt Consolidation (11.02%).



# 5 loan default history based on average income and average age
SELECT 
    CASE WHEN cb_person_default_on_file = 'Y' THEN 'defaulting_history'
         WHEN cb_person_default_on_file = 'N' THEN 'no_defaulting_history'
    END AS loan_history,
    COUNT(*) AS borrower_count,
    ROUND(AVG(person_income), 2) AS avg_income,
    ROUND(AVG(person_age), 2) AS avg_age
FROM credits     
GROUP BY loan_history;
-- Business Insight: Borrowers with a prior default ($65,607.55 avg income) and without ($65,960.32 avg income) earn nearly the same—showing
-- that past default behavior is not driven by lower income.


# 6 Count of Most loan taken by debtors as per the loan grade 
SELECT loan_grade, COUNT(*) AS total_loans,
RANK() OVER (ORDER BY COUNT(*) DESC) AS loan_count_rank
FROM credits
GROUP BY loan_grade;
-- Business Insight: Grade A leads loan volume (10,703), while the riskiest Grade G has the fewest (64), showing a focus on lower-risk borrowers.



# 7  High risk loans where debt-income ration is higher than grade average 
with grade_avg as (
select loan_grade, round(avg(loan_percent_income),2) as avg_per_income
from credits 
group by loan_grade
)
select c.loan_id, c.loan_grade, c.loan_percent_income, g.avg_per_income
from credits c 
join grade_avg g on c.loan_grade = g.loan_grade 
where c.loan_percent_income > g.avg_per_income;
-- Business Insight: Identifies 13,351 high-risk loans (41.19% of the portfolio) whose debt-to-income ratio exceeds their grade's average.



# 8 Loan default rate percentage by home ownwership status
select person_home_ownership, count(*) as total_loans, sum(loan_status) as defaults,
round(avg(loan_status) * 100,2) as default_rate
from credits 
group by person_home_ownership
order by default_rate desc;
 -- Business Insight: Renters (31.62% default rate; 5,177 defaults) and "Other" (31.13%) default over 4x more often than homeowners (7.49%),
 -- making home ownership a strong indicator of lower credit risk.
 
 
 
 # 9 Forecasting of loan default based on previous loan default history
select count(*) as total_loans, round(avg(loan_status) * 100 ,2) as default_rate,
case when cb_person_default_on_file = 'Y' then 'defaulting_history'
     when cb_person_default_on_file = 'N' then 'No_defaulting_history'
     end as loan_history
from credits 
group by loan_history
order by default_rate desc;     
-- Business Insight: Borrowers with a prior default are more than twice as likely to default again (37.87% vs. 18.44%).




# 10 Ranking the loan defaults by the intent of loans 
with loan_defaults as(
select loan_intent, sum(loan_amnt) as total_amnt, 
rank() over (order by sum(loan_amnt) desc) as loan_intent_defaults 
from credits
where loan_status = 1
group by loan_intent
)
select *
from loan_defaults
order by total_amnt desc;
-- Business Insight: Medical loans carry the highest total default exposure ($18.12M), while Home Improvement has the lowest ($9.29M).