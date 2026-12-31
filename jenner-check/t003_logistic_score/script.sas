/* generated rows standing in for train_std and valid_std; the model, score and %f_i steps are sas_code.sas step10 */
data train_std valid_std;
   length CHANNEL_PRE $1 F_WEB $1 GENDER $1;
   do k=1 to 90;
      AUM_6=round(4+3*ranuni(12345),0.001);
      AGE=round(1.4+0.4*ranuni(12345),0.001);
      DOB=round(3+0.6*ranuni(12345),0.001);
      GAP_FIANCE_6=round(10*ranuni(12345),0.01);
      CHANNEL_PRE=put(floor(3*ranuni(12345)),1.);
      F_WEB=put(floor(2*ranuni(12345)),1.);
      GENDER=put(floor(2*ranuni(12345)),1.);
      p=1/(1+exp(-(-3+0.5*(AUM_6-5.5)+1.5*(AGE-1.6)+0.8*(F_WEB='1')+0.6*(CHANNEL_PRE='1'))));
      TARGET=(ranuni(12345)<p+0.1);
      if k<=60 then output train_std; else output valid_std;
   end;
   drop k p;
run;

%let var2=AUM_6  CHANNEL_PRE  AGE  GAP_FIANCE_6  F_WEB  DOB  GENDER;

proc logistic data=train_std outmodel=fin_model;
	 class CHANNEL_PRE F_WEB GENDER;
	 model target(event='1')=&var2
		/pprob=0.33 ctable;
	 score out=train_score;
run;

proc logistic inmodel=fin_model;
    score data=valid_std out=valid_score
	 priorevent=0.33;
run;

%macro f_i(data);
proc freq data=&data;
   table f_target*i_target;
run;
%mend;
%f_i(train_score);
%f_i(valid_score);
