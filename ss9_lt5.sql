create table ss9_lt5.sales (
    sale_id serial primary key ,
    customer_id int,
    amount numeric,
    sale_date date
);

--1
create or replace procedure ss9_lt5.calculate_total_sales (
    start_date date,
    end_date date,
    out total numeric
) language plpgsql
as $$
begin
    select sum(amount) into total from ss9_lt5.sales where sale_date between start_date and end_date;
end;
$$;

--2
CALL ss9_lt5.calculate_total_sales('2025-01-01', '2025-12-31', NULL);