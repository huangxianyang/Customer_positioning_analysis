/* sample rows standing in for fin_train; the %recod macro is sas_code.sas step5 */
data fin_train;
   length GENDER $12 CHANNEL_PRE $12 F_WEB $3 F_VIP $3 AGE 8;
   input GENDER $ CHANNEL_PRE $ F_WEB $ F_VIP $ AGE;
datalines;
男性 柜面 YES NO 40
女性 网银 NO YES 44
未知 手机银行 YES YES 52
男性 网银 NO NO 31
女性 柜面 YES NO 67
;
run;

%macro recod(in_data,out_data);
data &out_data(drop=i);
 	set &in_data;
	array cha{*}_character_;
	do i=1 to dim(cha);
	   if cha{i}='YES' then cha{i}=1;
	      else if cha{i}='YE' then cha{i}=1;
	      else if cha{i}='NO' then cha{i}=0;
		  else if cha{i}='男性' then cha{i}=1;
		  else if cha{i}='女性' then cha{i}=0;
		  else if cha{i}='未知' then cha{i}='.';
		  else if cha{i}='柜面' then cha{i}=0;
		  else if cha{i}='网银' then cha{i}=1;
		  else if cha{i}='手机银行' then cha{i}=2;
		  else if cha{i}=' ' then cha{i}='.';
	end;
run;
%mend;

%recod(fin_train,finance_train_rec);

proc print data=finance_train_rec;
run;
