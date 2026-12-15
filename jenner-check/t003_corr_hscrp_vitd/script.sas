/* mock stand-in for eager.ncomms (hscrp and vitdngml only) */
libname eager ".";
data eager.ncomms;
 do i=1 to 80;
  vitdngml = 12 + mod(i*7,35) + i/10;
  hscrp = 0.4 + mod(i*13,29)/3 - mod(i,5)/4;
  output;
 end;
 drop i;
run;

*CORRELATION COEFFICIENT BETWEEN HSCRP AND VITD - REVIEWER #1 REQUEST;
proc corr spearman fisher(biasadj=no) data=eager.ncomms;
var hscrp vitdngml;
run;
