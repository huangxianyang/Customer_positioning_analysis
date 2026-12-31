/* sample rows with the column names of bank_data.csv; the exploration steps are sas_code.sas */
data finance;
   length CUST_ID 8 GENDER $12 CHANNEL_PRE $12 F_VIP $3 F_WEB $3 AGE 8 AUM_3 8 AUM_6 8 TARGET 8;
   infile datalines dsd truncover;
   input CUST_ID GENDER $ CHANNEL_PRE $ F_VIP $ F_WEB $ AGE AUM_3 AUM_6 TARGET;
datalines;
3000000004,女性,柜面,YES,YES,40,355297.3971,234126.6762,0
3000000029,男性,网银,NO,YES,44,72197.1146,48418.428,0
3000000031,男性,手机银行,NO,NO,52,1520.5,.,1
3000000040,女性,柜面,YES,NO,31,88000.12,91000.7,0
3000000052,未知,网银,NO,YES,67,.,15000.9,1
3000000063,男性,柜面,NO,NO,29,4200.2,3900.8,0
3000000071,女性,手机银行,YES,YES,58,610000.4,598000.1,1
3000000088,男性,网银,NO,YES,36,25000,27150.35,0
3000000095,女性,柜面,NO,NO,45,.,8800.6,0
3000000102,男性,手机银行,YES,YES,61,212000.9,190500.2,1
;
run;

%let var=AGE AUM_3 AUM_6 TARGET;
%let char=CHANNEL_PRE F_VIP F_WEB GENDER;

proc contents data=finance;run;
/*数值型--描述统计*/
proc means data=finance n nmiss mean median min max;
     var &var;
run;
/*字符型--描述统计*/
proc freq data=finance;
   table &char
	/plots(only)=freqplot;
run;
