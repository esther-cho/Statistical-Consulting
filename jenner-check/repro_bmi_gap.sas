/* Simulated HE_BMI values, 18.0 to 27.9 in steps of 0.1 (100 rows, one decimal like HN14). */
data sim;
  do i = 0 to 99;
    HE_BMI = round(18 + i/10, 0.1);
    output;
  end;
  keep HE_BMI;
run;

/* BMI grouping as written in "Statistical Consulting.sas" */
data before;
  set sim;
  if HE_BMI < 18.5 then BMI=1;
  else if HE_BMI <24.9 then BMI=2;
  else if HE_BMI >25.0 then BMI=3;
  if BMI NE .;
run;

/* BMI grouping with the boundary values 24.9 and 25.0 assigned */
data after;
  set sim;
  if HE_BMI < 18.5 then BMI=1;
  else if HE_BMI <25.0 then BMI=2;
  else if HE_BMI >=25.0 then BMI=3;
  if BMI NE .;
run;

title "Before: grouping as written";
proc freq data=before;
  tables BMI;
run;

title "After: 24.9 and 25.0 assigned";
proc freq data=after;
  tables BMI;
run;

proc sql;
  select HE_BMI as dropped_HE_BMI
  from sim
  where HE_BMI not in (select HE_BMI from before);
quit;
