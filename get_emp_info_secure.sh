#!/bin/bash
export ORACLE_SID=orcl

#Prompt fot target employee
read -p  "Enter employee_id: " V_EMP_ID
#Prompt for oracle application user password
read -s -p "Enter password: " PASSWORD
echo

#Verify input
if ! [[ "$V_EMP_ID" =~ ^[0-9]+$ ]]; then
  echo "Invalid employee_id. Must be numeric."
  exit 1
fi

#get query output into a variable
results=$(
sqlplus -s /nolog <<EOF
CONNECT "HR/$PASSWORD"
set feedback off
set verify off
set heading off
set pagesize 0
set trimspool on
set trimout on
set colsep '|'
var v_emp_id number
exec :v_emp_id := $V_EMP_ID
 SELECT
        concat(concat(first_name,' '), last_name)
       ,job_id
       ,salary
 FROM employees
 WHERE employee_id = :v_emp_id;
EXIT;
EOF
)

#seperate output into units
IFS='|' read -r employee_name job salary <<< "$results"

#print details
echo "Employee Details:
-----------------
Employee Name : "$employee_name"
Job title: "$job"
Salary: "$salary" "
