create table order_detail(
	id serial primary key,
	order_id int,
	product_name varchar(100),
	quantity int,
	unit_price numeric
);
--1
create or replace Procedure calculate_order_total(
	in order_id_input int,--mã đơn hàng cần tính
	out total numeric--tổng giá trị đơn hàng
)
	language plpgsql
AS
$$
BEGIN

END;
$$;
--2
create or replace Procedure calculate_order_total(
	in order_id_input int,
	out total numeric
)
	language plpgsql
AS
$$
BEGIN
	select sum(quantity * unit_price)
	into total
	from order_detail
	where order_id=order_id_input;
END;
$$;
--3
call calculate_order_total(1,Null);