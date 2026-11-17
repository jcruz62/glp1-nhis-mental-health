"""Reproduce the team's 2024 SPSS table and logistic regression (Tables R1-R3).

Exploratory script used to work out the team's coding: race (AIAN = codes 5-6),
age groups, and BMI computed from height and weight with NHIS special codes kept.
Then compares unweighted, NCHS-BMI, and weighted versions. Point estimates use
numpy logistic regression (unweighted Wald CIs where shown).

Run from the repo root:  python3 validation/reproduce_team_2024.py
Needs data/raw/adult24.csv.
"""
import os
DATA_DIR = os.path.join("data", "raw")

import pandas as pd, numpy as np
d=pd.read_csv(os.path.join(DATA_DIR, "adult24.csv"),usecols=["DIBEV_A","DIBGLP_A","HEIGHTTC_A","WEIGHTLBTC_A","AGEP_A","SEX_A","HISPALLP_A","EDUCP_A","URBRRL23","DEPEV_A","ANXEV_A"])
d=d[d.DIBGLP_A.isin([1,2])].copy()
d["glp"]=(d.DIBGLP_A==1).astype(int)
b=d.WEIGHTLBTC_A*703/d.HEIGHTTC_A**2
d["bmi"]=pd.cut(b,[-np.inf,18.5,25,30,np.inf],right=False,labels=["Under","Normal","Over","Obese"])
d["age"]=pd.cut(d.AGEP_A.where(d.AGEP_A<=85),[17,29,49,64,np.inf],labels=["18-29","30-49","50-64","65+"])
d["sex"]=d.SEX_A.map({1:"M",2:"F"})
d["race"]=d.HISPALLP_A.map({2:"White",1:"Hisp",3:"Black",4:"Asian",5:"AIAN",6:"AIAN",7:"Other"})
d["educ"]=np.select([d.EDUCP_A.between(0,4),d.EDUCP_A.between(5,7),d.EDUCP_A.between(8,11)],["HS","Some","Coll"],None)
d["urban"]=np.where(d.URBRRL23==4,"Non","Metro")
d["dep"]=d.DEPEV_A.map({1:1,2:0}); d["anx"]=d.ANXEV_A.map({1:1,2:0})
for nm,df in (("UNFILT",d),("FILT",d[d.DIBEV_A==1])):
    print("\n==",nm,"n",len(df),"users",df.glp.sum())
    for v in ["age","sex","race","educ","bmi","urban","anx","dep"]:
        t=df.groupby(v,observed=True).glp.agg(["size","sum"]); t["pct"]=(100*t["sum"]/t["size"]).round(2)
        print(v,t.to_dict("index"))
refs={"age":"18-29","sex":"M","race":"White","educ":"HS","bmi":"Normal","urban":"Metro"}
def logit(df,main):
    X=pd.DataFrame({main:df[main]})
    for v,r in refs.items():
        dm=pd.get_dummies(df[v].astype(object)); X=pd.concat([X,dm.drop(columns=r)],axis=1)
    m=X.notna().all(axis=1)&df.glp.notna(); X=X[m].astype(float); y=df.glp[m].values
    A=np.c_[np.ones(len(X)),X.values]; bt=np.zeros(A.shape[1])
    for _ in range(40):
        p=1/(1+np.exp(-A@bt)); W=p*(1-p); bt+=np.linalg.solve(A.T@(A*W[:,None]),A.T@(y-p))
    se=np.sqrt(np.diag(np.linalg.inv(A.T@(A*(p*(1-p))[:,None]))))
    return len(X), pd.DataFrame({"OR":np.exp(bt),"lo":np.exp(bt-1.96*se),"hi":np.exp(bt+1.96*se)},index=["int"]+list(X.columns)).round(3)
for nm,df in (("UNFILT",d),("FILT",d[d.DIBEV_A==1])):
    for main in ["dep","anx"]:
        n,t=logit(df,main); print("\n",nm,main,"n",n); print(t.T.to_string())

print("\n\n=== AGE VARIANTS (filtered dep; target dep 1.228, 30-49 1.691, 50-64 2.166, 65+ 1.271, F 1.214, Obese 1.986)")
f=d[d.DIBEV_A==1].copy()
variants={
 "97-99 to 65+": pd.cut(f.AGEP_A,[17,29,49,64,np.inf],labels=["18-29","30-49","50-64","65+"]),
 "cut 18-30": pd.cut(f.AGEP_A.where(f.AGEP_A<=85),[17,30,50,65,np.inf],right=False,labels=["18-29","30-49","50-64","65+"]),
 "cut 18-30 incl": pd.cut(f.AGEP_A.where(f.AGEP_A<=85),[17,30,49,64,np.inf],labels=["18-29","30-49","50-64","65+"]),
}
for k,v in variants.items():
    f["age"]=v
    n,t=logit(f,"dep"); print(k,"n",n, t.loc[["dep","30-49","50-64","65+","F","Obese"],"OR"].to_dict())
# BMI cleaned variant
f["age"]=pd.cut(f.AGEP_A.where(f.AGEP_A<=85),[17,29,49,64,np.inf],labels=["18-29","30-49","50-64","65+"])
for nm in ["Normal","Under"]:
    pass

print("\n=== PROPER NA HANDLING")
def logit2(df,main):
    cols=[main]+list(refs)
    df=df.dropna(subset=cols+["glp"])
    X=pd.DataFrame({main:df[main]})
    for v,r in refs.items():
        X=pd.concat([X,pd.get_dummies(df[v].astype(object)).drop(columns=r)],axis=1)
    X=X.astype(float); y=df.glp.values
    A=np.c_[np.ones(len(X)),X.values]; bt=np.zeros(A.shape[1])
    for _ in range(40):
        p=1/(1+np.exp(-A@bt)); bt+=np.linalg.solve(A.T@(A*(p*(1-p))[:,None]),A.T@(y-p))
    se=np.sqrt(np.diag(np.linalg.inv(A.T@(A*(p*(1-p))[:,None]))))
    o=pd.DataFrame({"OR":np.exp(bt),"lo":np.exp(bt-1.96*se),"hi":np.exp(bt+1.96*se)},index=["int"]+list(X.columns)).round(3)
    return len(X),o
for agemode in ["drop 97-99","97-99 as 65+"]:
  for nm,df in (("UNFILT",d.copy()),("FILT",d[d.DIBEV_A==1].copy())):
    a=df.AGEP_A if agemode=="97-99 as 65+" else df.AGEP_A.where(df.AGEP_A<=85)
    df["age"]=pd.cut(a,[17,29,49,64,np.inf],labels=["18-29","30-49","50-64","65+"])
    for main in ["dep","anx"]:
        n,t=logit2(df,main)
        print(agemode,nm,main,"n",n,t.loc[[main,"30-49","50-64","65+","F","Hisp","Asian","Coll","Obese"],"OR"].to_dict(), "CI",tuple(t.loc[main,["lo","hi"]]))
print("TARGET UNFILT dep 1.289 (1.116-1.488) 30-49 2.431 50-64 3.704 65+ 2.381 F 1.086 Hisp 1.390 Asian .608 Coll 1.200 Obese 2.211")
print("TARGET UNFILT anx 1.218 (1.047-1.418)")
print("TARGET FILT dep 1.228 (1.034-1.460) 30-49 1.691 50-64 2.166 65+ 1.271 F 1.214 Hisp 1.449 Asian .465 Coll 1.417 Obese 1.986")
print("TARGET FILT anx 1.238 (1.031-1.488)")

print("\n=== CORRECTION STEPS (diabetes pop)")
w24=pd.read_csv(os.path.join(DATA_DIR, "adult24.csv"),usecols=["DIBGLP_A","WTFA_A"]); d["wt"]=w24.loc[d.index,"WTFA_A"]
f=d[d.DIBEV_A==1].copy()
f["age"]=pd.cut(f.AGEP_A.where(f.AGEP_A<=85),[17,29,49,64,np.inf],labels=["18-29","30-49","50-64","65+"])
h=f.HEIGHTTC_A.where(f.HEIGHTTC_A<96); w=f.WEIGHTLBTC_A.where(f.WEIGHTLBTC_A<996)
f["bmi_fixed"]=pd.cut(w*703/h**2,[-np.inf,18.5,25,30,np.inf],right=False,labels=["Under","Normal","Over","Obese"])
print("BMI as team:",f.bmi.value_counts().sort_index().to_dict(),"fixed:",f.bmi_fixed.value_counts(dropna=False).sort_index().to_dict())
def wl(df,main,bmivar,wt=None):
    cols=[main,"age","sex","race","educ",bmivar,"urban"]
    df=df.dropna(subset=cols+["glp"])
    X=pd.DataFrame({main:df[main]})
    for v,r in [("age","18-29"),("sex","M"),("race","White"),("educ","HS"),(bmivar,"Normal"),("urban","Metro")]:
        X=pd.concat([X,pd.get_dummies(df[v].astype(object),prefix=v).drop(columns=f"{v}_{r}")],axis=1)
    A=np.c_[np.ones(len(X)),X.astype(float).values]; y=df.glp.values; ww=np.ones(len(y)) if wt is None else df[wt].values; bt=np.zeros(A.shape[1])
    for _ in range(40):
        p=1/(1+np.exp(-A@bt)); bt+=np.linalg.solve(A.T@(A*(ww*p*(1-p))[:,None]),A.T@(ww*(y-p)))
    o=pd.Series(np.exp(bt),index=["int"]+list(X.columns)).round(3)
    return len(df),o
for main in ["dep","anx"]:
    for lab,bv,wt in (("1 team coding, unweighted","bmi",None),("2 BMI fixed, unweighted","bmi_fixed",None),("3 BMI fixed, weighted","bmi_fixed","wt")):
        n,o=wl(f,main,bv,wt); print(main,lab,"n",n,"OR",o[main],"obese",o[f"{bv}_Obese"])

print("\n=== WITH NCHS BMICAT_A")
bc=pd.read_csv(os.path.join(DATA_DIR, "adult24.csv"),usecols=["BMICAT_A"])
f["bmi_nchs"]=bc.loc[f.index,"BMICAT_A"].map({1:"Under",2:"Normal",3:"Over",4:"Obese"})
print(pd.crosstab(f.bmi,f.bmi_nchs.fillna("Missing")))
for main in ["dep","anx"]:
    for lab,bv,wt in (("1 team coding, unweighted","bmi",None),("2 NCHS BMI, unweighted","bmi_nchs",None),("3 NCHS BMI, weighted","bmi_nchs","wt")):
        n,o=wl(f,main,bv,wt); print(main,lab,"n",n,"OR",o[main],"obese",o[f"{bv}_Obese"],"F",o["sex_F"],"Asian",o["race_Asian"])
