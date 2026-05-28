
--------------------------------------------==============================================================
/*========================================================
 AML & Liquidity Risk Analysis Project
 Author: Jana
 Description:
 SQL investigation queries used to detect suspicious
 financial behaviors and liquidity risk patterns.
========================================================*/

/*
1. Rapid Transfers Between Multiple Banks
كشف الحسابات التي تقوم بتحويل الأموال بسرعة بين عدة بنوك.
*/
with RapidTransfers as (
    select 
        account,
        from_bank,
        to_bank,
        timestamp,
        amount_paid,
        lag(timestamp) over(partition by account order by timestamp) as Prev_Transaction_Time,
        lag(to_bank) over(partition by account order by timestamp) as Prev_Bank
    from aml_cleaned_dataset
)
select 
    account,
    count(*) as Rapid_Transfers_Count,
    sum(amount_paid) as Total_Transferred,
    count(distinct to_bank) as Banks_Involved
from RapidTransfers
where datediff(minute, Prev_Transaction_Time, timestamp) <= 15
  and Prev_Bank <> to_bank
group by account
having count(*) >= 3
order by Total_Transferred desc;

/*
2. Behavioral Risk Analysis
مقارنة متوسط نشاط الحساب بمتوسط نشاط البنك الكامل.
*/
with BankAverages as (
    select
        from_bank,
        avg(amount_paid) as Avg_Bank_Amount
    from aml_cleaned_dataset
    group by from_bank
)
select 
    a.account,
    a.from_bank,
    count(*) as Total_Transactions,
    avg(a.amount_paid) as Avg_Account_Amount,
    b.Avg_Bank_Amount,
    avg(a.amount_paid) / nullif(b.Avg_Bank_Amount, 0) as Risk_Ratio
from aml_cleaned_dataset a 
join BankAverages b on a.from_bank = b.from_bank 
group by a.account, a.from_bank, b.Avg_Bank_Amount
having avg(a.amount_paid) > (b.Avg_Bank_Amount * 5)
order by Risk_Ratio desc;

/*
3. Liquidity Risk Analysis
تحليل التدفقات الخارجة والداخلة للبنوك (صافي التدفق).
*/
with BankFlows as (
   select 
       from_bank as Bank,
       sum(amount_paid) as Total_Outflow,
       0 as Total_Inflow
   from aml_cleaned_dataset
   group by from_bank
   union all
   select 
       to_bank as Bank,
       0 as Total_Outflow,
       sum(amount_received) as Total_Inflow
   from aml_cleaned_dataset
   group by to_bank
)
select 
    Bank,
    sum(Total_Outflow) as Total_Outflow,
    sum(Total_Inflow) as Total_Inflow,
    sum(Total_Inflow) - sum(Total_Outflow) as Net_Flow,
    case 
        when sum(Total_Inflow) >= sum(Total_Outflow) then 'Stable'
        else 'Liquidity Risk'
    end as Liquidity_Status
from BankFlows 
group by Bank
order by Net_Flow;

/*
4. Dormant Account Reactivation Detection
كشف الحسابات الخاملة التي عادت للنشاط بشكل مفاجئ.
*/
with AccountActivity as (
    select
        account,
        timestamp,
        lag(timestamp) over(partition by account order by timestamp) as Prev_Transaction
    from aml_cleaned_dataset
)
select 
    account,
    count(*) as Suspicious_Reactivations
from AccountActivity
where datediff(day, Prev_Transaction, timestamp) > 30
group by account
having count(*) >= 2
order by Suspicious_Reactivations desc;

/*
5. Circular Money Movement Detection
كشف الأموال التي تعود لنفس المصدر خلال فترة قصيرة.
*/
select 
    t1.account as Original_Account,
    t1.amount_paid as Amount_Sent,
    t2.amount_received as Amount_Returned,
    t1.timestamp as Time_Sent,
    t2.timestamp as Time_Returned
from aml_cleaned_dataset t1
join aml_cleaned_dataset t2 on t1.account = t2.account_1 and t1.account_1 = t2.account
where t2.timestamp > t1.timestamp 
  and datediff(day, t1.timestamp, t2.timestamp) <= 3;

/*
6. Structuring / Smurfing Detection
كشف تقسيم المبالغ الكبيرة لعمليات صغيرة (تحت 10 آلاف).
*/
with DailyAggregates as (
    select 
        account,
        cast(timestamp as date) as Trans_Date,
        amount_paid,
        sum(amount_paid) over(partition by account, cast(timestamp as date) order by timestamp) as Cumulative_Daily_Amount,
        count(*) over(partition by account, cast(timestamp as date) order by timestamp) as Transaction_Count
    from aml_cleaned_dataset
)
select 
    account,
    Trans_Date,
    max(Cumulative_Daily_Amount) as Total_Daily_Deposited,
    max(Transaction_Count) as Total_Transactions_Today
from DailyAggregates
where amount_paid < 10000
group by account, Trans_Date
having max(Cumulative_Daily_Amount) > 50000
   and max(Transaction_Count) >= 3
order by Total_Daily_Deposited desc;