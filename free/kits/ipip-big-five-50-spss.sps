* IPIP Big Five (50 items) scoring syntax for SPSS. Free from psychologyinsight.org.
* Name your item variables ipip1 to ipip50, in order, next to each other in the data file.
* Enter raw answers (1 to 5). Run the whole file once (Run > All).
* Cite: Goldberg, L. R. (1992). The development of markers for the Big-Five factor structure. Psychological Assessment, 4(1), 26-42. Items: International Personality Item Pool, https://ipip.ori.org.

* 1. Answers outside the scale are set to missing.
RECODE ipip1 TO ipip50 (1 THRU 5=COPY) (ELSE=SYSMIS).
EXECUTE.

* 2. Reverse-score the negatively worded items into new variables ending in r.
COMPUTE ipip2r = 6 - ipip2.
COMPUTE ipip4r = 6 - ipip4.
COMPUTE ipip6r = 6 - ipip6.
COMPUTE ipip8r = 6 - ipip8.
COMPUTE ipip10r = 6 - ipip10.
COMPUTE ipip12r = 6 - ipip12.
COMPUTE ipip14r = 6 - ipip14.
COMPUTE ipip16r = 6 - ipip16.
COMPUTE ipip18r = 6 - ipip18.
COMPUTE ipip20r = 6 - ipip20.
COMPUTE ipip22r = 6 - ipip22.
COMPUTE ipip24r = 6 - ipip24.
COMPUTE ipip26r = 6 - ipip26.
COMPUTE ipip28r = 6 - ipip28.
COMPUTE ipip29r = 6 - ipip29.
COMPUTE ipip30r = 6 - ipip30.
COMPUTE ipip32r = 6 - ipip32.
COMPUTE ipip34r = 6 - ipip34.
COMPUTE ipip36r = 6 - ipip36.
COMPUTE ipip38r = 6 - ipip38.
COMPUTE ipip39r = 6 - ipip39.
COMPUTE ipip44r = 6 - ipip44.
COMPUTE ipip46r = 6 - ipip46.
COMPUTE ipip49r = 6 - ipip49.
EXECUTE.

* 3. Scale totals. A total is given only when every item is answered.
COMPUTE ipip_extra = SUM.10(ipip1, ipip6r, ipip11, ipip16r, ipip21, ipip26r, ipip31, ipip36r, ipip41, ipip46r).
COMPUTE ipip_agree = SUM.10(ipip2r, ipip7, ipip12r, ipip17, ipip22r, ipip27, ipip32r, ipip37, ipip42, ipip47).
COMPUTE ipip_consc = SUM.10(ipip3, ipip8r, ipip13, ipip18r, ipip23, ipip28r, ipip33, ipip38r, ipip43, ipip48).
COMPUTE ipip_stable = SUM.10(ipip4r, ipip9, ipip14r, ipip19, ipip24r, ipip29r, ipip34r, ipip39r, ipip44r, ipip49r).
COMPUTE ipip_intel = SUM.10(ipip5, ipip10r, ipip15, ipip20r, ipip25, ipip30r, ipip35, ipip40, ipip45, ipip50).
VARIABLE LABELS
  ipip_extra 'Extraversion'
  ipip_agree 'Agreeableness'
  ipip_consc 'Conscientiousness'
  ipip_stable 'Emotional stability'
  ipip_intel 'Intellect / imagination'.
EXECUTE.

* 5. Reliability (Cronbach's alpha) for each scale.
RELIABILITY /VARIABLES=ipip1 ipip6r ipip11 ipip16r ipip21 ipip26r ipip31 ipip36r ipip41 ipip46r
  /SCALE('Extraversion') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=ipip2r ipip7 ipip12r ipip17 ipip22r ipip27 ipip32r ipip37 ipip42 ipip47
  /SCALE('Agreeableness') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=ipip3 ipip8r ipip13 ipip18r ipip23 ipip28r ipip33 ipip38r ipip43 ipip48
  /SCALE('Conscientiousness') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=ipip4r ipip9 ipip14r ipip19 ipip24r ipip29r ipip34r ipip39r ipip44r ipip49r
  /SCALE('Emotional stability') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=ipip5 ipip10r ipip15 ipip20r ipip25 ipip30r ipip35 ipip40 ipip45 ipip50
  /SCALE('Intellect / imagination') ALL /MODEL=ALPHA /SUMMARY=TOTAL.

* 6. Descriptive statistics.
DESCRIPTIVES VARIABLES=ipip_extra ipip_agree ipip_consc ipip_stable ipip_intel /STATISTICS=MEAN STDDEV MIN MAX SKEWNESS KURTOSIS.
