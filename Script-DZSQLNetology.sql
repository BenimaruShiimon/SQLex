create schema test;

create table test.customers
(
    id           serial primary key,
    name         varchar(255) not null,
    surname      varchar(255) not null,
    age          integer      not null,
    phone_number bigint       not null
);

create table test.orders
(
    id           serial primary key,
    date         date         not null,
    customer_id  serial       not null,
    product_name varchar(255) not null,
    amount       bigint       not null,

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
            REFERENCES test.CUSTOMERS (id)
            ON DELETE CASCADE
);

insert into test.customers(name, surname, age, phone_number)
VALUES ('alexey', 'novikov', 30, 89881234567),
       ('vlad', 'anohin', 25, 89991234546),
       ('sveta', 'frolova', 28, 89972526321);

insert into test.orders(customer_id, date, product_name, amount)
VALUES (3, '2025-12-23', 'Netology DevOps course', 118000);

SELECT DISTINCT o.product_name
FROM test.ORDERS o
         INNER JOIN test.CUSTOMERS c
                    ON o.customer_id = c.id
WHERE LOWER(c.name) = 'alexey';
