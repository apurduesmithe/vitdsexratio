/* mock stand-in for the imputed analysis file vitd_imp (column shape only) */
data vitd_imp;
 do study_id=1 to 80;
  vitdngml = 12 + mod(study_id*7,35) + study_id/10;
  age = 22 + mod(study_id*5,16);
  bmi = 19 + mod(study_id*3,14) + 0.5;
  loss_num2 = (mod(study_id,5)=0);
  count_live_NIH = mod(study_id,3);
  is_treatment = mod(study_id,2);
  married = (mod(study_id,7)>1);
  season_base = 1+mod(study_id,4);
  rd_seasonfall = (season_base=4);
  rd_seasonspring = (season_base=2);
  rd_seasonsummer = (season_base=3);
  lost = (mod(study_id*study_id+3*study_id,11) > 2);
  output;
 end;
run;

*GENERATE IP WEIGHTS FOR WITHDRAWAL;
*DENOMINATOR;
proc logistic data=vitd_imp descending;
ods exclude ClassLevelInfo Type3 Association FitStatistics GlobalTests;
class is_treatment count_live_NIH;
model lost = vitdngml age bmi loss_num2 count_live_NIH is_treatment married rd_seasonfall rd_seasonspring rd_seasonsummer; 
output out=est_prob_dl (keep=study_id p_conf_preg_1l) p=p_CONF_PREG_1l;
run;

*NUMERATOR;
proc logistic data=vitd_imp descending;
ods exclude ClassLevelInfo Type3 Association FitStatistics GlobalTests Oddsratios;
model lost = ;
output out=est_prob_nl (keep= study_id pn_conf_pregl) p=pn_conf_pregl;
run;
 
*RATIO OF NUMERATOR AND DENOMINATOR;
proc sort data=est_prob_dl; by study_id; run;
proc sort data=est_prob_nl; by study_id; run;
proc sort data=vitd_imp;by study_id;run;
data vitd_imp;
merge est_prob_dl est_prob_nl vitd_imp;
by study_id;
if lost=1 then sw_z= pn_conf_pregl/p_CONF_PREG_1l;
else if lost=0 then sw_z= (1-pn_conf_pregl)/(1-p_CONF_PREG_1l);
run;



proc univariate data=vitd_imp;
var sw_z;
run;
