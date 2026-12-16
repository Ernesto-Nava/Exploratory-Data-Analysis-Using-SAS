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

/*Historgrams and Normality*/
proc sgplot data= scsl_fld_cncl_prjcts_yrs;
 histogram usd_pledged_real / binstart = 0 binwidth = 200000 ; 
 density usd_pledged_real / type = kernel; 
 density usd_pledged_real; 
 title 'USD Pledged Real';
run;

proc sgplot data= scsl_fld_cncl_prjcts_yrs;
 histogram usd_goal_real / binstart = 0 binwidth = 1000000 ; 
 density usd_goal_real / type = kernel; 
 density usd_goal_real; 
 title 'USD Goal Real';
run;

data usd_project_success;
set scsl_fld_cncl_prjcts_yrs;
Pledged_Goal_Real_Diff = usd_pledged_real - usd_goal_real;
run; 

proc sgplot data= usd_project_success;
 histogram Pledged_Goal_Real_Diff ; 
 density Pledged_Goal_Real_Diff / type = kernel; 
 density Pledged_Goal_Real_Diff; 
 title 'USD Goal Real';
run;

/*Tests for Normality*/
proc univariate normal plot data= usd_project_success alpha=0.05; 
 var usd_pledged_real;
 title 'USD Pledged Real Normality Test';
run;

proc univariate normal plot data= usd_project_success alpha=0.05; 
 var usd_goal_real;
 title 'USD Pledged Real Normality Test';
run;

proc univariate normal plot data= usd_project_success alpha=0.05; 
 var Pledged_Goal_Real_Diff;
 title 'USD Pledged Real Normality Test';
run;

