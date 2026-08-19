/* Adapted from SAS_code.sas (sreeja-yalamaddi/Customer-Market-Segmentation-for-GAP).
   The original builds these 8 attitude scores (1-5, "disagree a lot" .. "agree a lot")
   from a proprietary survey extract via `data myvars;` recoding. That raw extract
   isn't in the repo, so this bundle substitutes a small inline sample already
   shaped like myvars' attitude columns. The PROC FACTOR call -- principal-components
   extraction, mineigen=1, varimax rotation, 2 factors, scored output -- is the
   author's code unmodified. */

data myvars;
    input myid
        often_buy_clothes fashion_mags experiment_new_styles
        buy_celebrity_products designer_label_image functionality_important
        make_clothes_last comfort_important;
    datalines;
2000001 3 3 2 3 3 4 4 4
2000002 2 4 4 4 2 2 3 3
2000003 4 3 3 4 3 4 3 4
2000004 2 2 3 3 2 2 2 3
2000005 2 1 2 3 1 3 3 3
2000006 3 4 4 4 4 3 3 2
2000007 3 3 3 3 4 1 2 3
2000008 3 3 5 4 4 4 4 4
2000009 4 4 4 4 2 4 4 4
2000010 2 1 1 2 1 3 3 2
2000011 3 4 3 3 4 4 3 4
2000012 4 4 4 4 5 2 3 2
2000013 3 3 2 2 2 4 4 4
2000014 4 4 5 4 3 3 3 4
2000015 4 1 2 3 3 4 3 4
2000016 5 3 3 3 3 2 1 2
2000017 4 5 5 5 3 2 2 2
2000018 5 3 5 3 4 1 1 1
2000019 4 5 4 4 5 2 4 3
2000020 3 4 2 2 4 3 3 3
2000021 5 4 4 4 5 5 3 5
2000022 3 5 4 4 4 3 4 2
2000023 5 4 4 5 4 5 5 4
2000024 1 1 1 1 1 3 3 3
2000025 4 4 3 3 2 3 3 5
2000026 2 2 1 2 3 3 3 4
2000027 2 3 2 2 3 2 2 2
2000028 2 3 4 3 3 1 1 2
2000029 1 2 1 1 2 3 2 3
2000030 4 4 4 3 4 3 3 1
2000031 4 4 5 3 4 5 4 5
2000032 5 5 4 5 5 3 3 3
2000033 3 2 1 1 4 3 3 1
2000034 5 4 4 4 2 4 4 3
2000035 3 4 5 4 4 4 5 5
2000036 3 2 3 2 1 2 1 1
2000037 3 3 3 3 3 4 3 4
2000038 3 3 3 3 3 2 2 1
2000039 4 3 4 3 2 4 3 4
2000040 1 3 2 1 1 1 1 1
2000041 4 5 5 5 5 3 4 4
2000042 3 3 3 4 3 4 4 5
2000043 3 3 2 3 3 5 4 4
2000044 4 4 4 4 3 3 4 3
2000045 2 3 3 3 2 1 2 1
2000046 4 3 5 5 3 2 2 1
2000047 1 1 1 1 2 2 3 3
2000048 1 1 2 2 2 2 2 2
2000049 3 2 3 3 3 2 3 1
2000050 1 2 2 1 2 3 3 3
2000051 3 3 3 3 3 1 2 2
2000052 2 2 2 2 3 3 4 3
2000053 4 4 4 5 4 1 1 1
2000054 4 3 4 3 4 4 3 3
2000055 4 4 5 5 4 4 4 3
2000056 4 3 4 3 3 3 3 3
2000057 2 3 3 3 2 5 4 4
2000058 1 3 3 2 1 2 4 3
2000059 3 2 3 2 3 3 3 3
2000060 2 3 3 2 2 3 3 3
;
run;

proc factor data=myvars
    maxiter=100
    method=principal
    mineigen=1
    rotate=varimax
	nFactors=2
    msa
    scree
    score
    print
    out=myscores;
    var
        often_buy_clothes
        fashion_mags
        experiment_new_styles
        buy_celebrity_products
        designer_label_image
        functionality_important
        make_clothes_last
        comfort_important;
run;
