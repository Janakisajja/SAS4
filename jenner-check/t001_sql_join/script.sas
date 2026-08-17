/* Adapted from merge1.sas (student_contact.sas7bdat + student_grades.sas7bdat joined via
   a local libname in the original). Same PROC SQL inner/left join logic, same student roster
   and city/state values pulled from the source .sas7bdat files, run here against a small
   inline data step standing in for the original LIBNAME so it's fully self-contained.
   Note: the original script selects sg.gpa, but the source student_grades table only has
   test1/test2 columns (no gpa) -- this bundle selects the columns that actually exist. */

data student_contact;
	length student_ID 8 student_name $8 city $16 state $2;
	input student_ID student_name $ city $ state $;
	datalines;
1 Joe Arlington VA
2 Sally Richmond VA
3 Carmine VirginiaBeach VA
4 Brian Raleigh NC
5 Ryan NewYork NY
6 Carl NewOrleans LA
7 Tammy Boston MA
;
run;

data student_grades;
	length student_ID 8 test1 8 test2 8;
	input student_ID test1 test2;
	datalines;
1 88 91
2 79 85
3 93 90
4 71 76
5 84 88
6 90 82
;
run;

* PROC SQL - INNER JOIN
Only rows of data where the student ID was found in both tables;
proc sql;
	select sc.*, sg.test1, sg.test2
		from student_contact as sc
			inner join
	 		student_grades as sg
	on sc.student_ID = sg.student_ID
;
quit;

* PROC SQL - LEFT JOIN
Include Tammy's information because she is in student_contact;
proc sql;
	select sc.*, sg.test1, sg.test2
		from student_contact as sc
			left join
	 		student_grades as sg
	on sc.student_ID = sg.student_ID
;
quit;
