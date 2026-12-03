/* cap input rows for the captured run */
options obs=100;

/* stand-in for the monthly LFS extract: a small CSV with the same 60 columns, written next to the script */
filename lfscsv "lfs_combined_mock.csv";
data _null_;
  file lfscsv;
  length line $1000;
  if _n_=1 then put "REC_NUM,SURVYEAR,SURVMNTH,LFSSTAT,PROV,CMA,AGE_12,AGE_6,SEX,MARSTAT,EDUC,MJH,EVERWORK,FTPTLAST,COWMAIN,IMMIG,NAICS_21,NOC_10,NOC_40,YABSENT,WKSAWAY,PAYAWAY,UHRSMAIN,AHRSMAIN,FTPTMAIN,UTOTHRS,ATOTHRS,HRSAWAY,YAWAY,PAIDOT,UNPAIDOT,XTRAHRS,WHYPT,TENURE,PREVTEN,HRLYEARN,UNION,PERMTEMP,ESTSIZE,FIRMSIZE,DURUNEMP,FLOWUNEM,UNEMFTPT,WHYLEFTO,WHYLEFTN,DURJLESS,AVAILABL,LKPUBAG,LKEMPLOY,LKRELS,LKATADS,LKANSADS,LKOTHERN,PRIORACT,YNOLOOK,TLOLOOK,SCHOOLN,EFAMTYPE,AGYOWNK,FINALWT";
  array prov{3} $25 _temporary_ ("British Columbia","Ontario","Alberta");
  array naics{4} $49 _temporary_ ("Health care and social assistance","Retail trade","Construction","Educational services");
  array yabs{3} $20 _temporary_ ("Own illness or disab","Vacation","Not absent");
  array yaw{3} $35 _temporary_ ("Own illness or disability","Vacation","Not away");
  array sx{2} $6 _temporary_ ("Female","Male");
  do i=1 to 60;
    p=prov{1+mod(i,3)}; n=naics{1+mod(i,4)}; a=yabs{1+mod(i,3)}; w=yaw{1+mod(i*2,3)}; s=sx{1+mod(i,2)};
    line=catx(",",i,2018+mod(i,2),"January","Employed",p,"Vancouver","25 to 29 years","25 to 34 years",s,"Married","Bachelors degree","Single job holder","Worked",
      "x","Employee","Non-immigrant",n,"Sales and service","Retail sales",a,"0","x",
      "37.5","37.5","Full-time","37.5","37.5","0",w,"0","0","0","x","60","x","25.5","Non-union","Permanent","20 to 99","20 to 99","x","x","x","x","x","0","x","x","x","x","x","x","x","x","x","x","Two-parent family","x",put(100+i,best12.));
    put line;
  end;
run;
