*******************************************************************************;
* Derived from STAT660-01_f18-team-3_project2_data_analysis_by_MP.sas (RQ1).  ;
* Formatted top-5 listing of the analytic file with ID/VAR/FORMAT/LABEL.       ;
*******************************************************************************;
data cotw_2016_analytic_file;
    length country $24.;
    input country $ year population_mm happiness_rank happiness_rank_yoy
          happiness_score happiness_score_yoy life_expectancy gdp gpi hdi
          biocapacity_deficit_or_reserve;
    label
        country            = "Country"
        population_mm       = "Population (MM)"
        happiness_rank     = "Happiness Rank"
        happiness_score    = "Happiness Score"
        happiness_score_yoy= "Happiness Score YOY %"
        life_expectancy    = "Life Expectancy Rate"
        gdp                = "Gross Domestic Product (GDP)"
        gpi                = "Global Peace Index"
        hdi                = "Human Development Index"
        biocapacity_deficit_or_reserve = "Biocapacity Deficit/Reserve"
    ;
    datalines;
Norway 2016 5.2 1 3 7.49 0.012 0.795 1.616 1.36 0.95 5.70
Denmark 2016 5.7 2 -1 7.52 -0.004 0.793 1.443 1.25 0.93 -2.90
Iceland 2016 0.33 3 0 7.50 0.005 0.868 1.480 1.19 0.92 6.69
Switzerland 2016 8.3 4 -1 7.50 -0.003 0.858 1.564 1.37 0.94 -3.21
Finland 2016 5.5 5 0 7.41 0.008 0.811 1.405 1.43 0.92 5.88
Afghanistan 2016 29.8 154 -1 3.36 -0.060 0.173 0.382 3.54 0.46 -0.30
Syria 2016 21.9 156 2 3.07 -0.024 0.150 0.749 3.81 0.59 -0.97
Burundi 2016 9.8 157 -3 2.90 -0.080 0.219 0.064 2.90 0.40 0.30
Togo 2016 6.8 155 5 3.30 0.021 0.247 0.282 1.95 0.48 0.10
India 2016 1252 118 -1 4.40 -0.018 0.557 0.792 2.57 0.61 -0.40
;
run;

proc print
    noobs label
    data = cotw_2016_analytic_file (obs=5)
    ;
    id
        Country
    ;
    var
        population_mm
        happiness_score_yoy
        life_expectancy
        hdi
        gpi
    ;
    format
        population_mm comma12.0
        happiness_score_yoy percent15.1
        life_expectancy percent15.1
        hdi comma12.2
        gpi comma12.2
    ;
run;
