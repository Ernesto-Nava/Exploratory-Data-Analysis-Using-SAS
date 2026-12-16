proc sql;
create table scsl_fld_cncl_prjcts as
select * 
from work.kickstarter
where state = 'successful' OR state = 'failed' OR state = 'canceled';

/*Year Variable and 2014-2018 Data Sets*/
data prjct_yrs;
set scsl_fld_cncl_prjcts;
Deadline_Year = year(deadline);
run;

proc sql;
create table scsl_fld_cncl_prjcts_yrs as
select * 
from prjct_yrs
where Deadline_Year = 2014 OR Deadline_Year = 2015 OR Deadline_Year = 2016 OR Deadline_Year = 2017 OR Deadline_Year = 2018;

data usd_project_success;
set scsl_fld_cncl_prjcts_yrs;
Pledged_Goal_Real_Diff = usd_pledged_real - usd_goal_real;
run; 

/*Correlation and Causation*/
data new_launch;
   set usd_project_success;  
   launch_date = datepart(launched);
   format launch_date mmddyy10.; 
run;

data l_d_duration;
   set new_launch;
   date1=launch_date;
   date2=deadline;
   days=intck('day', date1, date2);
   put days=;
run;

proc corr data=l_d_duration spearman;
 var usd_goal_real usd_pledged_real backers days;
 title 'Study Spearman Correlation Test';
run;

/*Duration averages*/
proc sql;
create table prjcts_duration as
select State, COUNT(ID) as Number_of_Projects, SUM(days) as Total_Days_Btwn_Launch_Deadline, AVG(days) as Average_Duration
from l_d_duration
group by State;

/*Failed and Successful Comparison and T-test*/
proc sort data= l_d_duration; 
 by Deadline_Year state;
run;

proc sql;
create table fail_success_pjcts as
select *
from l_d_duration
where state = 'failed' OR state = 'successful';

proc means data= fail_success_pjcts mean maxdec= 2 noprint;
 by Deadline_Year state;
 var usd_pledged_real usd_goal_real;
 output out=means2 
  mean= AvgPledgedReal AvgGoalReal;
run;

proc sgpanel  data= means2;
 panelby state;
 series x=Deadline_Year y=AvgPledgedReal;
 series x=Deadline_Year y=AvgGoalReal;
 title 'Average USD Goal Real and USD Pledged Real for Failed and Successful Projects Over Time';
run;

proc ttest data=means2 sides=L alpha=0.05;
 class state;
 var AvgGoalReal;
run;

