BIT3360: Advanced Databases
Database Security - MySQL student-record prototype

SUBMISSION CONTENTS
- Database_Security_Enhanced.pptx: Part A research and prototype walkthrough slides.
- mysql_roles_setup.sql: creates the sample database, table, fictional records, demo accounts, and permissions.
- students_sample.csv: a separate copy of the fictional sample dataset; the setup SQL inserts the same rows.
- mysql_parameterized_search.py: Python search using a prepared cursor and a bound parameter.

SETUP
1. Use a local MySQL 8 server and MySQL Workbench. Open mysql_roles_setup.sql.
2. Replace all three password placeholders with new, unique demo passwords before running the script.
3. Connect as the local MySQL administrator and run the SQL script once.
4. Test each account in separate Workbench connections. The registrar can SELECT, INSERT, and UPDATE but cannot DELETE. The auditor can SELECT only. The admin has privileges within bit3360_security.
5. Install Connector/Python: python -m pip install mysql-connector-python
6. Run the application: python mysql_parameterized_search.py
7. Sign in as Nkole_registrar or Chilawa_Stacey_auditor. Search for Chanda, then run again and enter ' OR 1=1 --. It should be handled as search text.

SECURITY NOTE
The MySQL search program demonstrates parameterised queries as the additional security measure. It does not implement a MySQL audit log. The SQL-looking search input is a safe test string for the prepared query; do not use it against any other database. All student records are fictional.

If the demo accounts already exist, CREATE USER IF NOT EXISTS will not reset their passwords. Change their passwords as the MySQL administrator with ALTER USER before connecting. Submit once per group through the designated Group Leader. If you submit this ZIP, no public link is needed. If you instead use an external repository or slide link, configure its access for anyone with the link to view.
