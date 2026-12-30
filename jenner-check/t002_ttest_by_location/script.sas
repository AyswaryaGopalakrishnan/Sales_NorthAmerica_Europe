data sales;
 infile datalines;
 input Location :$12. Season :$8. SalesUnit Price AdvertisingSpending Design Quality Promotion :$11. SalesforceExperience :$7.;
 datalines;
Europe 1Winter 8383 42.7 221 1 1 Promotion Average
NorthAmerica 2Spring 7370 57.5 393 1 1 NoPromotion Average
Europe 3Summer 9943 24.1 506 2 1 NoPromotion High
NorthAmerica 4Fall 8364 24.9 173 2 1 Promotion Low
Europe 1Winter 8489 49.7 761 1 2 NoPromotion Average
NorthAmerica 2Spring 7078 63.9 858 1 2 NoPromotion Average
Europe 3Summer 8365 60.4 417 2 2 Promotion Low
NorthAmerica 4Fall 6988 80.1 332 2 2 NoPromotion Average
Europe 1Winter 8627 30.1 194 1 1 NoPromotion High
NorthAmerica 2Spring 9029 32.7 565 1 1 Promotion Low
Europe 3Summer 7995 64.7 398 2 1 NoPromotion Average
NorthAmerica 4Fall 8460 24.2 265 2 1 NoPromotion High
Europe 1Winter 7893 67.6 442 1 2 Promotion Low
NorthAmerica 2Spring 8086 51.7 340 1 2 NoPromotion Average
Europe 3Summer 7897 75.6 659 2 2 NoPromotion High
NorthAmerica 4Fall 7722 56.8 800 2 2 Promotion Average
Europe 1Winter 8134 71.1 330 1 1 NoPromotion Average
NorthAmerica 2Spring 7576 49.3 706 1 1 NoPromotion High
Europe 3Summer 9821 30.6 491 2 1 Promotion Low
NorthAmerica 4Fall 7342 73.5 558 2 1 NoPromotion Average
Europe 1Winter 7635 81.3 351 1 2 NoPromotion Average
NorthAmerica 2Spring 6955 60.6 465 1 2 Promotion Low
Europe 3Summer 6845 78.8 856 2 2 NoPromotion Average
NorthAmerica 4Fall 8716 24.2 661 2 2 NoPromotion High
Europe 1Winter 7683 65.3 894 1 1 Promotion Low
NorthAmerica 2Spring 7475 47.0 635 1 1 NoPromotion Average
Europe 3Summer 9738 21.6 469 2 1 NoPromotion High
NorthAmerica 4Fall 8717 24.1 715 2 1 Promotion Low
Europe 1Winter 8518 29.1 298 1 2 NoPromotion Average
NorthAmerica 2Spring 9167 25.6 459 1 2 NoPromotion High
Europe 3Summer 8277 58.5 807 2 2 Promotion Average
NorthAmerica 4Fall 7355 39.5 432 2 2 NoPromotion Average
Europe 1Winter 8548 45.1 807 1 1 NoPromotion High
NorthAmerica 2Spring 8132 32.3 286 1 1 Promotion Low
Europe 3Summer 8752 36.3 488 2 1 NoPromotion Average
NorthAmerica 4Fall 8723 20.3 435 2 1 NoPromotion Average
Europe 1Winter 9256 45.8 553 1 2 Promotion Low
NorthAmerica 2Spring 7365 56.1 594 1 2 NoPromotion Average
Europe 3Summer 8173 67.3 143 2 2 NoPromotion High
NorthAmerica 4Fall 6469 81.2 738 2 2 Promotion Low
Europe 1Winter 9052 47.5 419 1 1 NoPromotion Average
NorthAmerica 2Spring 8579 24.4 154 1 1 NoPromotion High
Europe 3Summer 8721 34.6 230 2 1 Promotion Low
NorthAmerica 4Fall 8720 20.0 221 2 1 NoPromotion Average
Europe 1Winter 10151 27.1 391 1 2 NoPromotion High
NorthAmerica 2Spring 7225 63.0 219 1 2 Promotion Average
Europe 3Summer 8770 37.7 378 2 2 NoPromotion Average
NorthAmerica 4Fall 6661 79.4 894 2 2 NoPromotion High
;
run;

data Sales;
 set Sales;
 price_2 = Price**2;
 ad_2= AdvertisingSpending**2;
run;

data sales;
 set sales;
 if Design= 1 AND Quality= 1 then Product_Type=1;
 if Design= 1 AND Quality= 2 then Product_Type=2;
 if Design= 2 AND Quality= 1 then Product_Type=3;
 if Design= 2 AND Quality= 2 then Product_Type=4;
run;


/*T-test Hypothesis*
	Ho: There is no difference in the avarage of sales unit btw N.A & Europe
	H1: Average of sales unit in N.A is different from Average of sales unit in europe */ 

proc ttest data=Sales; 
class Location; 
 var SalesUnit; 
 title 'T-Test Sales Unit by location'; 
run;

/*T-test Hypothesis*
	Ho: There is no difference in the avarage of price between N.A & Europe 
	H1: Average of price in N.a is different from average of price in Europe */ 
/* Note - strange result for variance hypothesis testing*/ 

proc ttest data=Sales; 
class Location; 
 var Price; 
 title 'T-Test Price by Location'; 
run; 

/*T-test Hypothesis*
	Ho: There is no difference in the advertising spending btw N.A & Europe
	H1: Advertising spending in N.A is different from ad spending in Europe*/ 

proc ttest data=Sales; 
class Location; 
 var AdvertisingSpending; 
 title 'T-Test Price by Ads Spend'; 
run; 

/* Correlation */ 
