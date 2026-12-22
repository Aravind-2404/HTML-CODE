SQL> select * from emp;

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM      
---------- ---------- --------- ---------- --------- ---------- ----------      
    DEPTNO                                                                      
----------                                                                      
      7369 SMITH      CLERK           7902 17-DEC-80        800                 
        20                                                                      
                                                                                
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300      
        30                                                                      
                                                                                
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500      
        30                                                                      
                                                                                

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM      
---------- ---------- --------- ---------- --------- ---------- ----------      
    DEPTNO                                                                      
----------                                                                      
      7566 JONES      MANAGER         7839 02-APR-81       2975                 
        20                                                                      
                                                                                
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400      
        30                                                                      
                                                                                
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                 
        30                                                                      
                                                                                

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM      
---------- ---------- --------- ---------- --------- ---------- ----------      
    DEPTNO                                                                      
----------                                                                      
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                 
        10                                                                      
                                                                                
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                 
        20                                                                      
                                                                                
      7839 KING       PRESIDENT            17-NOV-81       5000                 
        10                                                                      
                                                                                

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM      
---------- ---------- --------- ---------- --------- ---------- ----------      
    DEPTNO                                                                      
----------                                                                      
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0      
        30                                                                      
                                                                                
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                 
        20                                                                      
                                                                                
      7900 JAMES      CLERK           7698 03-DEC-81        950                 
        30                                                                      
                                                                                

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM      
---------- ---------- --------- ---------- --------- ---------- ----------      
    DEPTNO                                                                      
----------                                                                      
      7902 FORD       ANALYST         7566 03-DEC-81       3000                 
        20                                                                      
                                                                                
      7934 MILLER     CLERK           7782 23-JAN-82       1300                 
        10                                                                      
                                                                                

14 rows selected.

SQL> spool off
SQL> set lines 1000 pages 1000
SQL> select * from dept;

    DEPTNO DNAME          LOC                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
---------- -------------- -------------                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
        10 ACCOUNTING     NEW YORK                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
        20 RESEARCH       DALLAS                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
        30 SALES          CHICAGO                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
        40 OPERATIONS     BOSTON                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        

SQL> spool off



SQL> select*
  2  from emp;

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7369 SMITH      CLERK           7902 17-DEC-80        800                    20               
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30               
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30               
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20               
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30               
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30               
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30               
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20               
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               
      7934 MILLER     CLERK           7782 23-JAN-82       1300                    10               

14 rows selected.

SQL> select count(*)
  2  from emp
  3  where deptno in(select deptno
  4  from emp
  5  where ename like"%s');
ERROR:
ORA-01740: missing double quote in identifier 


SQL> ed
Wrote file afiedt.buf

  1  select count(*)
  2  from emp
  3  where deptno in(select deptno
  4  from emp
  5* where ename like'%s')
SQL> /

  COUNT(*)                                                                                          
----------                                                                                          
         0                                                                                          

SQL> ed
Wrote file afiedt.buf

  1  select count(*)
  2  from emp
  3  where deptno in(select ename
  4  from emp
  5* where ename like'%s')
SQL> /

  COUNT(*)                                                                                          
----------                                                                                          
         0                                                                                          

SQL> ed
Wrote file afiedt.buf

  1  select ename
  2  from emp
  3  where deptno in(select ename
  4  from emp
  5* where ename like'%s')
SQL> /

no rows selected

SQL> ed
Wrote file afiedt.buf

  1  select ename
  2  from emp
  3  where deptno in(select dname
  4  from emp
  5* where ename like'%s')
SQL> /
where deptno in(select dname
                       *
ERROR at line 3:
ORA-00904: "DNAME": invalid identifier 


SQL> cl scr
SQL> SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE ENAME LIKE'%S');

ENAME                                                                                               
----------                                                                                          
FORD                                                                                                
ADAMS                                                                                               
SCOTT                                                                                               
JONES                                                                                               
SMITH                                                                                               
JAMES                                                                                               
TURNER                                                                                              
BLAKE                                                                                               
MARTIN                                                                                              
WARD                                                                                                
ALLEN                                                                                               

11 rows selected.

SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5* WHERE ENAME LIKE'%S')
SQL> /

ENAME                                                                                               
----------                                                                                          
JONES                                                                                               
ADAMS                                                                                               
JAMES                                                                                               

SQL> SELECT ENAME
  2  FROM EMP
  3  WHERE MAX(SAL) IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE JOB='ACCOUNTING');
WHERE MAX(SAL) IN(SELECT DEPTNO
      *
ERROR at line 3:
ORA-00934: group function is not allowed here 


SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE SAL IN(SELECT DEPTNO
  4  FROM DEPT
  5* WHERE JOB='ACCOUNTING')
SQL> /

no rows selected

SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE SAL IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE DEPTNO IN(SELECT MAX(SAL)
  6  FROM DEPTNO
  7* WHERE JOB='ACCOUNTING'))
SQL> /
FROM DEPTNO
     *
ERROR at line 6:
ORA-00942: table or view does not exist 


SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE SAL IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE DEPTNO IN(SELECT MAX(SAL)
  6  FROM DEPT
  7* WHERE JOB='ACCOUNTING'))
SQL> /

no rows selected

SQL> CL SCR
SQL> SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5  WHERE DNAME LIKE '%S");
ERROR:
ORA-01756: quoted string not properly terminated 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5* WHERE DNAME LIKE '%S')
SQL> /
WHERE DEPTNO IN(SELECT DNAME
                       *
ERROR at line 3:
ORA-01722: invalid number 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPT IN(SELECT DNAME
  4  FROM DEPT
  5* WHERE DNAME LIKE '%S')
SQL> /
WHERE DEPT IN(SELECT DNAME
      *
ERROR at line 3:
ORA-00904: "DEPT": invalid identifier 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPT IN(SELECT DEPTNO
  4  FROM DEPT
  5* WHERE DNAME LIKE '%S')
SQL> /
WHERE DEPT IN(SELECT DEPTNO
      *
ERROR at line 3:
ORA-00904: "DEPT": invalid identifier 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5* WHERE DNAME LIKE '%S')
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30               
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30               
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30               
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30               
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30               
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30               

6 rows selected.

SQL> CL SCR
SQL> SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE DNAME LIKE '%S');

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30               
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30               
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30               
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30               
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30               
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30               

6 rows selected.

SQL> SELECT ENAME
  2  FROM EMP
  3  WHERE SAL IN(SELECT MAX(SAL)
  4  FROM EMP
  5  WHERE DEPTNO IN(SELECT DEPTNO
  6  FROM DEPT
  7  WHERE DNAME='ACCOUNTING'));

ENAME                                                                                               
----------                                                                                          
KING                                                                                                

SQL> SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE COMM IN(SELECT MAX(COMM)
  6  FROM EMP
  7  ));

DNAME                                                                                               
--------------                                                                                      
SALES                                                                                               

SQL> SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5  WHERE DNAME LIKE '%S%);
ERROR:
ORA-01756: quoted string not properly terminated 


SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5* WHERE DNAME LIKE '%S%')
SQL> /
WHERE DEPTNO IN(SELECT DNAME
                       *
ERROR at line 3:
ORA-01722: invalid number 


SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5* WHERE DNAME LIKE '%O%')
SQL> /
WHERE DEPTNO IN(SELECT DNAME
                       *
ERROR at line 3:
ORA-01722: invalid number 


SQL> ED
Wrote file afiedt.buf

  1  SELECT ENAME
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DNAME
  4  FROM DEPT
  5* WHERE DNAME LIKE '-O%')
SQL> /

no rows selected

SQL> SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE ENAME='SCOTT');

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               

SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5* WHERE ENAME='SCOTT')
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20               
      7369 SMITH      CLERK           7902 17-DEC-80        800                    20               

SQL> SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FRON DEPT
  5  WHERE DNAME IN('OPERATIONS','ACCOUNTING'));
FRON DEPT
     *
ERROR at line 4:
ORA-00923: FROM keyword not found where expected 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5* WHERE DNAME IN('OPERATIONS','ACCOUNTING'))
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               
      7934 MILLER     CLERK           7782 23-JAN-82       1300                    10               

SQL> SELECT *
  2  FROM EMP
  3  WHERE SAL>(SELECT SAL
  4  FROM EMP
  5  WHERE ENAME='MILLER');

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30               
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20               
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30               
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               

8 rows selected.

SQL> SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT ENAME
  4  FROM EMP
  5  WHERE JOB='SALESMAN');
WHERE DEPTNO IN(SELECT ENAME
                       *
ERROR at line 3:
ORA-01722: invalid number 


SQL> ED
Wrote file afiedt.buf

  1  SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5* WHERE JOB='SALESMAN')
SQL> /

DNAME                                                                                               
--------------                                                                                      
SALES                                                                                               

SQL> ED
Wrote file afiedt.buf

  1  SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE JOB='SALESMAN'
  6  GROUP BY DEPTNO
  7* HAVING COUNT(*)>=
SQL> /
HAVING COUNT(*)>=
                *
ERROR at line 7:
ORA-00936: missing expression 


SQL> ED
Wrote file afiedt.buf

  1  SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE JOB='SALESMAN'
  6  GROUP BY DEPTNO
  7* HAVING COUNT(*)>=);
SQL> /
HAVING COUNT(*)>=);
                 *
ERROR at line 7:
ORA-00936: missing expression 


SQL> ED
Wrote file afiedt.buf

  1  SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE JOB='SALESMAN'
  6  GROUP BY DEPTNO
  7* HAVING COUNT(*)>=3);
SQL> /
HAVING COUNT(*)>=3);
                   *
ERROR at line 7:
ORA-00911: invalid character 


SQL> ED
Wrote file afiedt.buf

  1  SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE JOB='SALESMAN'
  6  GROUP BY DEPTNO
  7* HAVING COUNT(*)>=3)
SQL> /

DNAME                                                                                               
--------------                                                                                      
SALES                                                                                               

SQL> SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE MGR IS NULL);

DNAME                                                                                               
--------------                                                                                      
ACCOUNTING                                                                                          

SQL> SELECT *
  2  FROM EMP
  3  WHERE MGR IN(SELECT EMPNO
  4  FROM EMP
  5  WHERE ENAME='JONES');

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               

SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE EMPNO IN(SELECT MGR
  4  FROM EMP
  5* WHERE ENAME='JONES')
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               

SQL> SPOOL OFF

SQL> SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE DNAME IN(RESEARCH,ACCOUNTING)
  6  GROUP BY DEPTNO
  7  HAVING COUNT(*)<=2);
WHERE DNAME IN(RESEARCH,ACCOUNTING)
                        *
ERROR at line 5:
ORA-00904: "ACCOUNTING": invalid identifier 


SQL> ED
Wrote file afiedt.buf

  1  SELECT *
  2  FROM EMP
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM DEPT
  5  WHERE DNAME IN('RESEARCH','ACCOUNTING')
  6  GROUP BY DEPTNO
  7* HAVING COUNT(*)<=2)
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20               
      7934 MILLER     CLERK           7782 23-JAN-82       1300                    10               
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20               
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               
      7369 SMITH      CLERK           7902 17-DEC-80        800                    20               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               

8 rows selected.

SQL> SELECT DNAME
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE ENAME NOT LIKE '%S' AND SAL BETWEEN 1500 AND 3000);

DNAME                                                                                               
--------------                                                                                      
ACCOUNTING                                                                                          
RESEARCH                                                                                            
SALES                                                                                               

SQL> SELECT LOC
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO,MIN(SAL)
  4  FROM EMP
  5  WHERE SAL>2000);
WHERE DEPTNO IN(SELECT DEPTNO,MIN(SAL)
                *
ERROR at line 3:
ORA-00913: too many values 


SQL> ED
Wrote file afiedt.buf

  1  SELECT LOC
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE SAL IN(SELECT MIN(SAL)
  6  FROM EMP
  7* WHERE SAL>2000)
SQL> /
WHERE SAL>2000)
              *
ERROR at line 7:
ORA-00907: missing right parenthesis 


SQL> ED
Wrote file afiedt.buf

  1  SELECT LOC
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE SAL IN(SELECT MIN(SAL)
  6  FROM EMP
  7* WHERE SAL>2000))
SQL> /

LOC                                                                                                 
-------------                                                                                       
NEW YORK                                                                                            

SQL> SELECT LOC
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  WHERE DNAME IN(SELECT DNAME
  6  FROM DEPT
  7  WHERE DNAME='ACCOUNTING'));

LOC                                                                                                 
-------------                                                                                       
NEW YORK                                                                                            

SQL> SELECT LOC
  2  FROM DEPT
  3  WHERE DEPTNO IN(SELECT DEPTNO
  4  FROM EMP
  5  GROUP BY DEPTNO
  6  HAVING COUNT(*)>=4);

LOC                                                                                                 
-------------                                                                                       
CHICAGO                                                                                             
DALLAS                                                                                              

SQL> SPOOL OFF
SQL> select * from emp;

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO               
---------- ---------- --------- ---------- --------- ---------- ---------- ----------               
      7369 SMITH      CLERK           7902 17-DEC-80        800                    20               
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30               
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30               
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20               
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30               
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30               
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10               
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20               
      7839 KING       PRESIDENT            17-NOV-81       5000                    10               
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30               
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20               
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30               
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20               
      7934 MILLER     CLERK           7782 23-JAN-82       1300                    10               

14 rows selected.

SQL> spool off
