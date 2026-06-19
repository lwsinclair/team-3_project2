*******************************************************************************;
* Derived from STAT660-01_f18-team-3_project2_data_preparation.sas: the        ;
* year-over-year change computation using BY-group FIRST./LAST. processing on   ;
* a vertically-combined happy_2015/happy_2016 table. Self-contained two-year    ;
* sample replaces the over-the-wire PROC HTTP/IMPORT prep.                      ;
*******************************************************************************;
data happy_raw;
    length country $24.;
    input country $ year happiness_rank happiness_score;
    datalines;
Afghanistan 2015 153 3.575
Afghanistan 2016 154 3.360
Denmark 2015 3 7.527
Denmark 2016 1 7.526
Norway 2015 4 7.522
Norway 2016 4 7.498
Togo 2015 158 2.839
Togo 2016 155 3.303
;
run;

proc sort data=happy_raw; by country year; run;

data happy_raw_with_yoy_change;
    retain
        country
        year
        happiness_rank
        happiness_rank_yoy
        happiness_score
        happiness_score_yoy
        hr
        hs
    ;
    set happy_raw;
    by
        country
        year
    ;
    if
        first.country
    then
        do;
            hr = happiness_rank;
            hs = happiness_score;
        end;
    else
        do;
            happiness_rank_yoy =  hr - happiness_rank;
            happiness_score_yoy= (happiness_score /hs)-1;
            hr = happiness_rank;
            hs = happiness_score;
            if
                year = 2016
            then
                do;
                    output;
                end;
        end;
run;

proc print data=happy_raw_with_yoy_change;
    id country;
    var happiness_rank_yoy happiness_score_yoy;
run;
