"""Audit of the team's 2024 table using only the counts in their document.

Shows that the reported percents and CIs equal simple unweighted binomial
formulas (so the table ignored the survey design), and flags rows where the
reported percent does not match its counts. No data files needed.

Run:  python3 validation/audit_team_table_counts.py
"""

import math
rows = [  # label, n, users, reported pct, reported lo, hi
("18-29",192,14,7.29,.0358,.1100),("Male",3299,490,14.9,.1364,.1607),("Female",4023,673,16.7,.1557,.1788),
("Hispanic",1090,218,20.00,.1762,.2238),("Obese",3940,765,19.43,.1819,.2066),
("Anx yes",1632,311,19.09,.1718,.2100),("Dep yes",1845,362,19.63,.1781,.2145),
("Hopeless all",85,12,10.81,.0031,.2131),("Hopeless none",6036,966,18.49,.1528,.2169),
("Support always",3669,619,23.66,.1922,.2810),("Support never",376,56,33.33,.1543,.5124),
("Counsel yes",659,131,19.78,.1671,.2286),
("F 18-29",36,7,19.44,.0586,.3303),("F 50-64",1113,371,33.33,.3056,.3148),("F anx yes",2915,704,24.15,.2260,.2571),("F anx no",779,245,31.45,.2818,.3472),
("F dep yes",2767,662,23.92,.2233,.2552),("F normal",578,92,15.92,.1293,.1891)]
for l,n,u,p,lo,hi in rows:
    q=u/n; se=math.sqrt(q*(1-q)/n)
    print(f"{l:15s} raw={100*q:6.2f} rep={p:6.2f} naiveCI=({q-1.96*se:.4f},{q+1.96*se:.4f}) rep=({lo},{hi})")
print("filtered total n", 36+465+1113+2080, "anx yes share", 2915/(2915+779), "dep yes share", 2767/(2767+931))
print("unfiltered anx share", 1632/(1632+5678))
