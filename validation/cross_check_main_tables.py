"""Independent cross-check of the main tables (Tables 1-4, eTable 1 prevalence ratio).

Recomputes weighted percentages and weighted logistic regression point estimates
from the raw NHIS files with pandas/numpy, separately from the R code, so the
R output can be compared. Point estimates only (no design-based CIs).

Run from the repo root:  python3 validation/cross_check_main_tables.py
Needs data/raw/adult24.csv and data/raw/adult25.csv.
"""
import os
DATA_DIR = os.path.join("data", "raw")

import pandas as pd, numpy as np
cols=["WTFA_A","PSTRAT","PPSU","DIBEV_A","PREDIB_A","DIBGLP_A","DEPEV_A","ANXEV_A","PHQCAT_A","GADCAT_A","AGEP_A","SEX_A","HISPALLP_A","EDUCP_A","BMICAT_A","URBRRL23","COVER_A","COVER65_A","POVRATTC_A"]
fr=[]
for y in (2024,2025):
    d=pd.read_csv(os.path.join(DATA_DIR, f"adult{str(y)[2:]}.csv"),usecols=lambda c:c in cols)
    for c in cols:
        if c not in d: d[c]=np.nan
    d["year"]=y; fr.append(d)
n=pd.concat(fr,ignore_index=True)
yn=lambda x: x.map({1:"Yes",2:"No"})
n["glp1"]=n.DIBGLP_A.map({1:1,2:0})
n["dep"]=yn(n.DEPEV_A); n["anx"]=yn(n.ANXEV_A)
n["phq"]=np.select([n.PHQCAT_A.isin([3,4]),n.PHQCAT_A.isin([1,2])],["Yes","No"],None)
n["gad"]=np.select([n.GADCAT_A.isin([3,4]),n.GADCAT_A.isin([1,2])],["Yes","No"],None)
age=n.AGEP_A.where(n.AGEP_A<=85)
n["age3"]=pd.cut(age,[17,49,64,np.inf],labels=["18-49","50-64","65+"]).astype(object)
n["sex"]=n.SEX_A.map({1:"Male",2:"Female"})
n["race"]=n.HISPALLP_A.map({2:"White",1:"Hispanic",3:"Black",4:"Asian",5:"Other",6:"Other",7:"Other"})
n["educ"]=np.select([n.EDUCP_A.between(0,4),n.EDUCP_A.between(5,7),n.EDUCP_A.between(8,11)],["HS","Some","BA+"],None)
n["bmi3"]=np.select([n.BMICAT_A.isin([1,2]),n.BMICAT_A==3,n.BMICAT_A==4],["Healthy","Over","Obese"],None)
n["urban"]=np.where(n.URBRRL23==4,"Nonmetro","Metro")
n["ins"]=np.select([(n.COVER_A==1)|(n.COVER65_A==1),(n.COVER_A==2)|n.COVER65_A.isin([2,3,4]),(n.COVER_A==3)|(n.COVER65_A==5),(n.COVER_A==4)|(n.COVER65_A==6)],["Private","Public","Other","Uninsured"],None)
n["inc"]=pd.cut(n.POVRATTC_A,[-np.inf,1,2,4,np.inf],right=False,labels=["<100","100-199","200-399","400+"]).astype(object)
n["wp"]=n.WTFA_A/2
dm=n[(n.DIBEV_A==1)&n.glp1.notna()].copy()
print("n by year",dm.year.value_counts().to_dict(),"users",int(dm.glp1.sum()))
def wpct(s,w):
    m=s.notna(); return (w[m].groupby(s[m]).sum()/w[m].sum()*100).round(1)
print("\n== TABLE 1 (pooled column %, All / Users / Nonusers)")
for v in ["age3","sex","race","educ","bmi3","urban","ins","inc","dep","anx","phq","gad"]:
    a=wpct(dm[v],dm.wp); u=wpct(dm[v][dm.glp1==1],dm.wp[dm.glp1==1]); z=wpct(dm[v][dm.glp1==0],dm.wp[dm.glp1==0])
    print(v, {k:(a[k],u.get(k),z.get(k)) for k in a.index})
print("\n== TABLE 2 (weighted % GLP-1 use by group)")
for v in ["age3","sex","race","educ","bmi3","urban","ins","inc","dep","anx","phq","gad"]:
    out={}
    for y in (2024,2025):
        s=dm[dm.year==y]; m=s[v].notna()
        if m.sum()==0: continue
        out[y]=(s[m].WTFA_A*s[m].glp1).groupby(s[m][v]).sum()/s[m].WTFA_A.groupby(s[m][v]).sum()*100
    print(v, {y:out[y].round(1).to_dict() for y in out})
def wlogit(df,terms,w="wp",fam="logit"):
    X=pd.get_dummies(df[terms],drop_first=False)
    # drop reference levels
    keep=[]
    for t in terms:
        cs=[c for c in X.columns if c.startswith(t+"_")]
        keep+=cs[1:] if t in refs else cs
    X=X[keep].astype(float); X.insert(0,"int",1.0)
    yv=df.glp1.values; wv=df[w].values; b=np.zeros(X.shape[1]); A=X.values
    for _ in range(50):
        eta=A@b
        if fam=="logit": mu=1/(1+np.exp(-eta)); W=wv*mu*(1-mu); z=eta+(yv-mu)/(mu*(1-mu))
        else: mu=np.exp(eta); W=wv*mu; z=eta+(yv-mu)/mu
        b=np.linalg.solve(A.T@(A*W[:,None]),A.T@(W*z))
    return pd.Series(np.exp(b),index=X.columns).round(2)
cat_order={"age3":["18-49","50-64","65+"],"sex":["Male","Female"],"race":["White","Hispanic","Black","Asian","Other"],"educ":["HS","Some","BA+"],"bmi3":["Healthy","Over","Obese"],"urban":["Metro","Nonmetro"],"dep":["No","Yes"],"anx":["No","Yes"],"phq":["No","Yes"],"gad":["No","Yes"],"year":[2024,2025]}
refs=set(cat_order)
for k,v in cat_order.items(): dm[k]=pd.Categorical(dm[k],categories=v)
cov=["age3","sex","race","educ","bmi3","urban"]
print("\n== TABLE 3 point ORs (unadj, adj)")
for src,sub,w,extra in (("2024",dm[dm.year==2024],"WTFA_A",[]),("2025",dm[dm.year==2025],"WTFA_A",[]),("Pooled",dm,"wp",["year"])):
    for m in ["dep","anx","phq","gad"]:
        if src!="2025" and m in("phq","gad"): continue
        c=sub.dropna(subset=["glp1",m]+cov+extra)
        print(src,m,len(c),wlogit(c,[m],w)[f"{m}_Yes"],wlogit(c,[m]+cov+extra,w)[f"{m}_Yes"])
print("\n== TABLE 4 pooled Model 1 vs Model 2")
c=dm.dropna(subset=["glp1"]+cov+["year","dep","anx"])
m1=wlogit(c,cov+["year"]); m2=wlogit(c,cov+["year","dep","anx"])
print("n",len(c)); print(pd.DataFrame({"M1":m1,"M2":m2}))
print("\n== eTable PR (Poisson) pooled")
for m in ["dep","anx"]:
    c=dm.dropna(subset=["glp1",m]+cov+["year"])
    print(m, wlogit(c,[m]+cov+["year"],"wp","log")[f"{m}_Yes"])
