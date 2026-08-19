/* Adapted from STAT6250-01_w17-team-8_project1_data_analysis_by_PT.sas.
   The original starts with an OS-dependent %setup macro that %includes
   the sibling data-preparation file to build SST091113_analytic_file;
   that dataset is instead built in this bundle autoexec.sas (a direct
   copy of the same retain/keep DATA step, fed by the same public "Senior
   Swim Times" excerpt used in jenner-check/t001_data_preparation). Every
   title/footnote/PROC step below is unmodified from the original file,
   with multi-line quoted strings joined onto one line each. */

title1 "Research: question: what is the Frequency age of the competitor for all three years?";
title2 "Rationale: I used above coding to calculating the weight of each age to calculationing the average age.";
footnote "This step  can show the frequency of each year, this may help me to see the distribution of ages, result shows that it has kind of normal distribution";
footnote2 "However from this analysis I am calculating three years average I may need to calculate it for each year also to see if the average increased?";
footnote3 "Future analysis can be compareing average of age for each year to see if the average increased?";
*
Methodology:Use proc freq to calculation the frequency of each year and from
that I can calculate the average age
;
proc freq data=SST091113_analytic_file;
   tables Age;
run;
title;
footnote;



title1 "Research question:compare the gender ratio of swimmers in 2009 to overall three years?";
title2 "Rationale: I wan to analysis the bias of this report on one gender.";
footnote1 "This step showing the ratio of gender in 2009 and compare it in total three years, we can see the ratio has not a major changes";
footnote2 "If one gander has a significat differant so the result has bias and we can not valiate it for miniority gender";
footnote3 "Future analysis can be calculating the gender ratio for each three years and see if gender ratio changes by changing the average age?";
*
Methodology:Use proc freq. to have a percentage for all three years and
also for 2009 I used the option firstobs to separate 2009
;
proc freq data=SST091113_analytic_file;
    tables Gender;
run;

proc freq data=SST091113_analytic_file (firstobs=2 obs=200);
    table Gender;
run;
title;
footnote;



title1 "Research question:Is there any difference between Splits in their Min and Max?";
title2 "Rational: I wanted to see if the time changing from first slipt to the last one(get tired or if they speed up to win the game?)";
footnote1 "Min. and Max. of each split can show if it is increasing by time or if they kept they energy for last split";
footnote2 "This will clarify the hardest split for competitors, I can see the best Min. id for Split 1 and 10 but Max. increases";
footnote3 "Future analysis can be comparing the shortest Split time of three years to see if has same incresing/decraesing of age average";
*
Methodology: Use proc mean to calculating the min and max. time for
each split and compare them together
;
proc means data=SST091113_analytic_file min max maxdec=0;
	var
	    Split_1
	    Split_2
	    Split_3
	    Split_4
	    Split_5
	    Split_6
	    Split_7
	    Split_8
	    Split_9
	    Split_10
;
run;
title;
footnote;
