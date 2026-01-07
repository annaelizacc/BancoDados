use employee;

-- nomes que começam com M
select 
first_name,
last_name 
from employee
where first_name like 'M%';

-- todos os empregados que são gerentes deses departamentos
select 
emp_no,
dept_no
from dept_manager
where dept_no in ('d005', 'd009');
-- in = ou 

-- empregados contratados entre as datas
select*
from employee
where hire_date between '1990-01-01' and '1990-12-31'
-- se quiser incluir a ordem de primeiro ate ultimo
order by hire_date;

-- encontrar cargos que trabalho termina com 'Engineer'
select 
distinct title
from title
where title like '%Engineer';
-- se o % é antes da palavra é começa se é depois da palavra é termina

-- nomes de departamento que tenha a palavra 'Velopment'
select 
dept_name
from department
where dept_name like '%Velopment%';

-- encontrar pessoas que contenham 'a' como segundo caracter do nome
select 
first_name,
last_name
from employee
where first_name like '_a%';

-- empregados com os numeros de identificação (10001, 10005, 10010)
select *
from employee
where emp_no in (10001, 10005, 10010);

