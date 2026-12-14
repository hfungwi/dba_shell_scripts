#!/bin/bash
export ORACLE_SID=orcl
#!!! This code is not very secure and code should not be written this way
#!!! It was written for demonstration purposes only
#!!! It can be manipulated to do other unintented tasks

#Prompt fot target employee
read -p  "Enter employee_id: " V_EMP_ID

#Prompt for oracle application user password
read -s -p "Enter password: " PASSWORD
echo

#get query output into a variable
results=$(
sqlplus -s "HR/$PASSWORD" <<EOF
set feedback off
set verify off
set heading off
set pagesize 0
set trimspool on
set trimout on
set colsep '| '
col emp_name for a20
 SELECT
        concat(concat(first_name,' '), last_name) emp_name
       ,job_id
       ,salary
 FROM employees
 WHERE employee_id = $V_EMP_ID;
EXIT;
EOF
)

#seperate output into units
#IFS='|' read -r employee_name job salary <<< "$results"

#print details
echo "$results"
