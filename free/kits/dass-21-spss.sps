* DASS-21 scoring syntax for SPSS. Free from psychologyinsight.org.
* Name your item variables dass1 to dass21, in order, next to each other in the data file.
* Enter raw answers (0 to 3). Run the whole file once (Run > All).
* Cite: Lovibond, S. H., & Lovibond, P. F. (1995). Manual for the Depression Anxiety Stress Scales (2nd ed.). Psychology Foundation of Australia.

* 1. Answers outside the scale are set to missing.
RECODE dass1 TO dass21 (0 THRU 3=COPY) (ELSE=SYSMIS).
EXECUTE.

* 3. Scale totals. A total is given only when every item is answered.
COMPUTE dass_dep = SUM.7(dass3, dass5, dass10, dass13, dass16, dass17, dass21) * 2.
COMPUTE dass_anx = SUM.7(dass2, dass4, dass7, dass9, dass15, dass19, dass20) * 2.
COMPUTE dass_stress = SUM.7(dass1, dass6, dass8, dass11, dass12, dass14, dass18) * 2.
VARIABLE LABELS
  dass_dep 'Depression'
  dass_anx 'Anxiety'
  dass_stress 'Stress'.
EXECUTE.

* 4. Levels.
RECODE dass_dep (0 THRU 9=1) (10 THRU 13=2) (14 THRU 20=3) (21 THRU 27=4) (28 THRU HIGHEST=5) INTO dass_dep_level.
VALUE LABELS dass_dep_level 1 'Normal' 2 'Mild' 3 'Moderate' 4 'Severe' 5 'Extremely severe'.
RECODE dass_anx (0 THRU 7=1) (8 THRU 9=2) (10 THRU 14=3) (15 THRU 19=4) (20 THRU HIGHEST=5) INTO dass_anx_level.
VALUE LABELS dass_anx_level 1 'Normal' 2 'Mild' 3 'Moderate' 4 'Severe' 5 'Extremely severe'.
RECODE dass_stress (0 THRU 14=1) (15 THRU 18=2) (19 THRU 25=3) (26 THRU 33=4) (34 THRU HIGHEST=5) INTO dass_stress_level.
VALUE LABELS dass_stress_level 1 'Normal' 2 'Mild' 3 'Moderate' 4 'Severe' 5 'Extremely severe'.
EXECUTE.

* 5. Reliability (Cronbach's alpha) for each scale.
RELIABILITY /VARIABLES=dass3 dass5 dass10 dass13 dass16 dass17 dass21
  /SCALE('Depression') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=dass2 dass4 dass7 dass9 dass15 dass19 dass20
  /SCALE('Anxiety') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=dass1 dass6 dass8 dass11 dass12 dass14 dass18
  /SCALE('Stress') ALL /MODEL=ALPHA /SUMMARY=TOTAL.

* 6. Descriptive statistics.
DESCRIPTIVES VARIABLES=dass_dep dass_anx dass_stress /STATISTICS=MEAN STDDEV MIN MAX SKEWNESS KURTOSIS.
FREQUENCIES VARIABLES=dass_dep_level dass_anx_level dass_stress_level.
