/*Successful projects*/ 
proc sql;
create table successful_projects as
select *
from work.kickstarter
where state= 'successful';

proc sql;
create table successful_projects_count as
select COUNT(*)
from work.kickstarter
where state= 'successful';

proc means data= successful_projects n mean median stddev min max p25 p75 maxdec= 2;
 var USD_pledged_real USD_goal_real;
 title 'Summary Statistics of Successful Projects';
run;

/*Failed projects*/
proc sql;
create table failed_projects as
select *
from work.kickstarter
where state= 'failed';

proc sql;
create table failed_projects_count as
select COUNT(*)
from work.kickstarter
where state= 'failed';

proc means data= failed_projects n mean median stddev min max p25 p75 maxdec= 2;
 var USD_pledged_real USD_goal_real;
 title 'Summary Statistics of Failed Projects';
run;


/*Canceled projects*/
proc sql;
create table canceled_projects as
select *
from work.kickstarter
where state= 'canceled';

proc sql;
create table canceled_projects_count as
select COUNT(*)
from work.kickstarter
where state= 'canceled';

proc means data= canceled_projects n mean median stddev min max p25 p75 maxdec= 2;
 var USD_pledged_real USD_goal_real;
 title 'Summary Statistics of Canceled Projects';
run;

