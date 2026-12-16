proc sql;
create table scsl_fld_cncl_prjcts as
select * 
from work.kickstarter
where state = 'successful' OR state = 'failed' OR state = 'canceled';

proc means data= scsl_fld_cncl_prjcts n mean median stddev min max p25 p75 maxdec= 2;
 var USD_pledged_real USD_goal_real;
 title 'Summary Statistics';
run;

proc tabulate data= scsl_fld_cncl_prjcts;
 class Main_Category State; 
 var USD_pledged_real USD_goal_real; 
 table Main_Category,State*(USD_pledged_real USD_goal_real)*(N Mean Median StdDev Min Max p25 p75); 
 title 'Summary Statistics';
run;

