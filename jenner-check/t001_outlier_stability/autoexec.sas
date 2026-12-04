options obs=100; /* cap input rows for the captured run */

/* sample stand-in for project.abt_sam_beh_train / _valid: 36 and 30 rows, periods 2004, 2011, 2018 */
libname project "." ;
data project.abt_sam_beh_train;
  length period $6;
  do i = 1 to 36;
    period = scan("200401 201106 201812", 1 + mod(i,3), " ");
    app_income = 3000 + 150*i + ifn(i=7, 9000, 0);
    app_spendings = 1200 + 20*i + ifn(mod(i,9)=0, 2500, 0);
    act_cus_utl = mod(i*7, 11)/10;
    act_age = 20 + mod(i*3, 40);
    output;
  end;
  drop i;
run;
data project.abt_sam_beh_valid;
  length period $6;
  do i = 1 to 30;
    period = scan("200401 201106 201812", 1 + mod(i,3), " ");
    app_income = 3100 + 140*i + ifn(i=11, 8000, 0);
    app_spendings = 1250 + 18*i + ifn(mod(i,10)=0, 2200, 0);
    act_cus_utl = mod(i*5, 13)/10;
    act_age = 21 + mod(i*4, 38);
    output;
  end;
  drop i;
run;
