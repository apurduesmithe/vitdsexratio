/* mock stand-in for eager.t1 (column shape only) */
libname eager ".";
data eager.t1;
 do i=1 to 60;
  vitDngmL = 12 + mod(i*7,35) + i/10;
  vd30 = (vitDngmL>=30);
  age = 22 + mod(i*5,16);
  bmi = 19 + mod(i*3,14) + 0.5;
  waist_hip_ratio = 0.70 + mod(i*11,25)/100;
  white = (mod(i,7)>0);
  education = 1+mod(i,3);
  rd_season = 1+mod(i,4);
  take_vitamins = 1+mod(i*2,3);
  smoke = (mod(i,9)=0);
  income = 1+mod(i,5);
  employed = (mod(i,4)>0);
  eligibility_cr = 1+mod(i,2);
  time_last_loss1 = 1+mod(i,3);
  preg_no_loss = (mod(i,5)=0);
  loss_num = mod(i,3);
  count_live_NIH = mod(i,3);
  alcohol_intensity = 1+mod(i,3);
  exercise = 1+mod(i,3);
  is_treatment = mod(i,2);
  site = 1+mod(i,4);
  output;
 end;
 drop i;
run;

title 'TABLE 1: EAGER BASELINE CHARACTERISTICS ACCORDING TO BASELINE 25(OH)D DEFICIENCY/SUFFICIENCY';
proc sort data=eager.t1; by vd30; run;
proc univariate data=eager.t1;
var vitDngmL;
run;

proc means data=eager.t1 n min max;
var vitDngmL;
by vd30;
run;
proc freq data=eager.t1;
tables (white education rd_season take_vitamins smoke income employed eligibility_cr
time_last_loss1 preg_no_loss loss_num count_live_NIH alcohol_intensity exercise is_treatment site)*vd30/chisq;
run;

proc means data=eager.t1;
var age bmi waist_hip_ratio;
by vd30;
run;

proc means data=eager.t1;
var age bmi waist_hip_ratio;
run;

proc glm data=eager.t1; class vd30; model age=vd30; run; quit;
proc glm data=eager.t1; class vd30; model bmi=vd30; run; quit;
proc glm data=eager.t1; class vd30; model waist_hip_ratio=vd30; run; quit;
