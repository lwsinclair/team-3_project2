*******************************************************************************;
* Derived from STAT660-01_f18-team-3_project2_data_preparation.sas            ;
* PROC SORT to rank countries by descending happiness_rank_yoy, into a new    ;
* output table (RQ1 setup in analysis_by_AN). Self-contained sample of the    ;
* analytic file replaces the over-the-wire prep chain.                         ;
*******************************************************************************;
data cotw_2016_analytic_file;
    length country $24.;
    input country $ happiness_rank_yoy population_mm;
    datalines;
Norway 0 5.2
Togo 3 6.8
Algeria 36 39.7
Latvia 28 2.0
Cameroon 15 22.3
Egypt 12 91.5
Romania 9 19.6
;
run;

proc sort
    data=cotw_2016_analytic_file
    out=cotw_2016_analytic_file_sort_hr
    ;
    by descending
        happiness_rank_yoy
    ;
run;

proc print
        data=cotw_2016_analytic_file_sort_hr(obs=5)
    ;
    id
        country
    ;
    var
        happiness_rank_yoy
    ;
run;
