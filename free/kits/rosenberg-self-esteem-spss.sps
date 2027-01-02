* Rosenberg Self-Esteem Scale scoring syntax for SPSS. Free from psychologyinsight.org.
* Name your item variables rses1 to rses10, in order, next to each other in the data file.
* Enter raw answers (0 to 3). Run the whole file once (Run > All).
* Cite: Rosenberg, M. (1965). Society and the adolescent self-image. Princeton University Press.

* 1. Answers outside the scale are set to missing.
RECODE rses1 TO rses10 (0 THRU 3=COPY) (ELSE=SYSMIS).
EXECUTE.

* 2. Reverse-score the negatively worded items into new variables ending in r.
COMPUTE rses2r = 3 - rses2.
COMPUTE rses5r = 3 - rses5.
COMPUTE rses6r = 3 - rses6.
COMPUTE rses8r = 3 - rses8.
COMPUTE rses9r = 3 - rses9.
EXECUTE.

* 3. Scale totals. A total is given only when every item is answered.
COMPUTE rses_esteem = SUM.10(rses1, rses2r, rses3, rses4, rses5r, rses6r, rses7, rses8r, rses9r, rses10).
VARIABLE LABELS
  rses_esteem 'Self-esteem'.
EXECUTE.

* 4. Levels.
RECODE rses_esteem (0 THRU 14=1) (15 THRU 25=2) (26 THRU HIGHEST=3) INTO rses_esteem_level.
VALUE LABELS rses_esteem_level 1 'Low' 2 'Normal range' 3 'High'.
EXECUTE.

* 5. Reliability (Cronbach's alpha) for each scale.
RELIABILITY /VARIABLES=rses1 rses2r rses3 rses4 rses5r rses6r rses7 rses8r rses9r rses10
  /SCALE('Self-esteem') ALL /MODEL=ALPHA /SUMMARY=TOTAL.

* 6. Descriptive statistics.
DESCRIPTIVES VARIABLES=rses_esteem /STATISTICS=MEAN STDDEV MIN MAX SKEWNESS KURTOSIS.
FREQUENCIES VARIABLES=rses_esteem_level.
