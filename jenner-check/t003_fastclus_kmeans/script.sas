/* Adapted from SAS_code.sas (sreeja-yalamaddi/Customer-Market-Segmentation-for-GAP).
   The original's `clusready` dataset is the renamed output of an upstream
   PROC FACTOR step run on a proprietary survey extract. That extract isn't in
   the repo, so this bundle substitutes a small inline sample already shaped
   like clusready (2 factor scores + 4 Likert attitude scores + demographics).
   The PROC FASTCLUS call (k=4, 100 iterations) and the PROC SORT / PROC MEANS
   by-cluster profiling that follows are the author's code unmodified. */

data clusready;
    input resp_id fashion_orient practical_orient
        classic_styles latest_fashion_trends loyal_to_brands prefer_high_quality
        age_group income_level gender_resp gap wrangler levi calvin_klein
        read_cosmopolitan watch_shark_tank
        tv_reliance_scale eco_friendly_companies_scale special_offers_scale;
    datalines;
3000040 1.898 2.519 4 3 4 3 2 4 0 0 1 0 1 1 0 1 1 2
3000021 -2.465 1.245 3 3 4 3 1 2 0 0 0 0 0 0 1 5 2 2
3000001 1.725 -1.31 2 2 2 4 1 3 1 1 1 0 1 1 0 4 5 5
3000033 1.928 1.16 3 4 3 3 4 1 1 0 0 0 0 0 0 2 3 2
3000037 2.869 2.024 4 3 4 3 2 1 1 0 0 1 0 1 1 1 2 3
3000007 1.526 -0.718 3 3 2 3 2 1 1 1 0 1 0 1 0 3 1 3
3000020 -3.529 1.267 4 4 3 2 1 4 0 1 0 0 0 0 1 1 3 2
3000059 -1.632 -1.697 1 1 1 1 3 2 1 0 1 0 0 0 1 2 5 4
3000022 -2.059 0.927 3 5 3 2 2 4 0 0 1 1 0 0 0 2 5 2
3000010 1.546 -2.188 2 3 2 5 1 1 0 0 1 1 1 0 1 2 3 4
3000056 -1.239 -1.846 1 1 1 1 3 2 1 0 0 0 0 1 0 5 1 5
3000023 -2.201 1.018 3 4 3 2 3 4 0 0 1 0 0 1 0 3 2 1
3000046 -1.237 -1.286 1 2 1 1 2 1 0 0 1 0 0 0 0 4 2 3
3000042 1.636 2.465 2 3 3 3 2 5 1 0 0 0 0 1 0 1 3 5
3000036 2.477 1.888 3 3 4 5 1 1 1 1 1 1 0 0 1 1 5 3
3000026 -2.213 1.82 3 3 4 1 4 1 1 0 0 1 1 1 1 3 1 3
3000004 2.236 -1.305 3 1 3 3 2 3 0 0 0 0 1 1 0 1 2 4
3000044 2.442 3.001 3 3 4 3 2 5 0 0 0 1 0 1 1 2 3 3
3000053 -1.821 -1.119 1 1 1 2 3 1 0 0 0 1 1 1 1 3 3 4
3000039 2.523 1.662 2 3 4 4 4 5 0 0 0 1 1 1 0 3 1 4
3000050 -0.699 -2.146 1 1 1 1 2 2 1 0 0 0 0 0 0 2 2 5
3000025 -1.89 1.459 4 4 2 3 1 3 1 0 0 0 0 0 0 2 2 2
3000060 -1.885 -1.62 1 1 1 1 2 2 0 1 1 1 1 0 1 1 3 5
3000054 -1.334 -0.986 1 1 1 2 1 1 0 0 0 1 0 0 0 1 2 5
3000032 1.98 1.464 3 3 5 4 2 2 1 1 0 0 1 1 0 2 5 4
3000043 2.076 1.245 3 4 4 4 3 4 0 0 1 1 1 1 1 4 1 5
3000015 2.041 -1.18 3 2 2 4 3 1 0 1 0 1 1 0 0 2 2 2
3000045 1.811 1.746 4 4 4 5 3 2 1 1 0 0 1 1 0 4 2 5
3000047 -1.647 -1.715 1 1 2 2 2 3 1 0 1 0 0 1 1 3 3 2
3000019 -2.393 0.615 4 3 4 2 2 5 0 1 1 0 0 1 1 5 2 2
3000024 -2.166 1.227 4 3 3 2 3 1 0 0 0 0 1 1 1 2 4 1
3000018 -2.561 1.147 3 4 3 2 1 3 1 0 0 1 0 0 0 3 2 5
3000030 -1.852 2.227 3 3 4 2 2 2 1 0 1 1 0 1 0 4 4 1
3000029 -2.341 1.281 5 4 2 1 1 5 0 1 0 1 0 1 0 1 1 3
3000002 2.224 -0.446 2 3 2 4 4 2 1 0 1 0 0 1 1 1 3 5
3000035 1.539 1.565 3 2 4 4 2 5 1 1 0 0 1 1 0 5 5 3
3000034 2.41 2.334 3 3 4 3 1 3 0 0 0 1 0 0 1 3 4 5
3000058 -2.587 -1.892 1 2 1 1 1 2 0 0 0 1 0 0 0 2 1 2
3000016 -2.124 1.464 5 4 3 2 2 3 0 0 1 1 0 1 0 1 2 4
3000006 1.042 -0.891 2 3 2 4 1 3 0 1 0 1 0 0 1 2 4 4
3000017 -2.378 1.025 3 4 4 1 2 5 1 1 1 0 0 0 1 3 3 3
3000038 2.058 2.092 2 2 4 5 3 5 0 1 0 1 0 1 0 2 2 3
3000005 1.976 -0.992 2 2 3 3 2 5 0 1 0 0 0 0 0 3 2 2
3000028 -2.008 1.299 5 3 2 2 4 4 1 0 1 0 1 0 1 4 2 1
3000041 1.614 0.655 4 3 5 5 1 2 0 1 0 0 1 1 0 2 5 4
3000055 -1.805 -1.157 1 1 1 1 2 4 1 0 1 0 0 0 0 2 1 3
3000009 1.624 -1.326 2 2 3 5 2 4 1 0 0 0 1 1 1 2 2 3
3000013 2.82 -2.154 3 2 1 4 4 5 0 0 0 1 0 1 0 5 5 3
3000012 2.096 -1.88 2 2 2 5 4 4 0 0 0 0 0 1 1 2 4 5
3000049 -3.088 -1.669 2 1 1 1 4 1 1 0 0 0 1 0 0 1 5 4
3000051 -1.454 -1.813 1 1 2 1 4 3 1 0 0 0 0 0 1 1 2 5
3000057 -1.481 -1.164 1 1 2 2 3 2 0 0 0 1 0 1 0 4 2 3
3000052 -0.908 -2.059 1 2 1 1 3 2 1 0 1 1 1 1 1 1 4 1
3000031 2.876 2.371 3 3 4 4 1 1 0 0 0 1 0 1 1 2 5 3
3000011 1.397 -1.377 2 2 1 3 3 1 0 0 0 1 0 1 0 1 4 4
3000003 2.337 -1.484 1 3 2 5 1 3 0 0 1 0 1 1 0 5 2 1
3000008 2.178 -0.607 2 3 2 5 1 4 1 0 0 1 1 1 1 5 2 3
3000014 1.558 -1.992 3 2 2 4 1 4 0 0 0 0 1 1 0 4 1 4
3000048 -1.999 -1.994 1 1 2 2 4 2 1 1 1 1 1 1 1 5 4 1
3000027 -2.179 1.464 3 4 3 2 1 3 1 1 1 0 0 1 1 5 1 5
;
run;

/* k means clustering using bracketed k=4 clusters */
proc fastclus data=clusready out=myclust  maxiter=100 maxclusters=4;
var
fashion_orient
practical_orient
classic_styles latest_fashion_trends loyal_to_brands prefer_high_quality ;
run;

Proc sort data= myclust out=mysort;
By cluster;
Run;
Proc means data=mysort;
By cluster;
Var age_group income_level gender_resp gap wrangler levi calvin_klein read_cosmopolitan  watch_shark_tank
tv_reliance_scale eco_friendly_companies_scale special_offers_scale;
Run;
