/* mock stand-in for practice.airbnb_mod */
data airbnb_mod;
	input zipcode review_scores_accuracy review_scores_cleanliness review_scores_checkin review_scores_communication review_scores_location review_scores_value review_scores_rating;
	datalines;
2000 10 9 10 10 9 9 95
2050 8 8 9 9 10 8 80
2100 10 10 10 10 10 10 100
2150 9 9 9 9 9 9 90
2010 . . . . . . 70
2020 7 8 9 10 9 8 85
;
run;

libname practice (work);

data work.airbnb_city;
    set practice.airbnb_mod;
    where zipcode >= 2000 and zipcode <= 2100;
    Review_scores2 = (review_scores_accuracy + review_scores_cleanliness + review_scores_checkin + review_scores_communication + review_scores_location + review_scores_value)/60*100;
    Review_diff = abs(Review_scores2 - review_scores_rating);
    format Review_diff Review_scores2 COMMA8.2;
run;

proc univariate data=work.airbnb_city;
	var Review_diff;
run;

data work.Review_diff;
	set work.airbnb_city;
	where Review_diff is not null;
run;

proc univariate data=work.airbnb_city;
	var Review_diff;
run;
