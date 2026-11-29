with date_spine as(
    {{dbt_utils.date_spine(
        datepart="day",
        start_date="cast('1992-01-01' as date)",
        end_date="cast('1998-12-31' as date)"
    )}}
)
select date_day,
year(date_day) as year_number,
month(date_day) as month_number,
monthname(date_day) as month_name,
quarter(date_day) as quarter_number,
day(date_day) as day_of_month,
dayofweekiso(date_day) as day_of_week,
case when dayofweekiso(date_day) in(6,7) then true
else false end as is_weekend
from date_spine