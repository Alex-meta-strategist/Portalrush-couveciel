"""La maquette du portail : la petite jungle, les deux palmiers géants, leurs œufs, la palme-pont et un ptérodactyle. Écrit assets/couveciel/maquette.json."""
import math
from base import *
cu={}
def met(x,y,z,c,force=True):
    p=(round(x),round(y),round(z))
    if force or p not in cu: cu[p]=c
def boule(x,y,z,rx,ry,rz,c):
    for a in range(-6,7):
        for b in range(-7,8):
            for d in range(-6,7):
                if (a/rx)**2+(b/ry)**2+(d/rz)**2<=1: met(x+a,y+b,z+d,c(a,b,d) if callable(c) else c)
bruit=lambda a:1.6*math.sin(3*a+1)+1.1*math.sin(5*a)
for x in range(-24,25):                                                         # l'île : herbe, terre, roche en pointe
    for z in range(-22,23):
        r=math.hypot(x,z*1.12); R0=20+bruit(math.atan2(z,x))
        if r>R0: continue
        for y in range(-int(2+(1-(r/R0)**1.6)*11),1): met(x,y,z,"herbe" if y==0 else "terre" if y>-3 else "pierre" if y>-8 else "roche")
def palmier(P,rayon,n,L,graine):
    k=0; pas=[]
    for (a,b) in zip(P[:-1],P[1:]):
        m=int(max(abs(q-p) for p,q in zip(a,b))*1.5)
        for t in range(m+1): pas.append(tuple(p+t/m*(q-p) for p,q in zip(a,b)))
    for i,(x,y,z) in enumerate(pas):
        r=rayon*(1.25-.45*i/len(pas)); an=round(y)%4==0
        for u in range(-5,6):
            for v in range(-5,6):
                if math.hypot(u,v)<=r+(.5 if an else 0): met(x+u,y,z+v,"planche" if an else "bois")
    x,y,z=P[-1]
    for i in range(n):                                                          # les palmes : montent, puis retombent
        a=2*math.pi*(i+graine)/n
        for t in range(L*2):
            s=t/(L*2); d=1.5+s*L; h=y+1+5*math.sin(s*math.pi*.85)-9*s**2.4; w=1.6*math.sin(math.pi*min(1,.25+s*.8))
            for u in (-1.6,-.8,0,.8,1.6):
                if abs(u)<=w: met(x+math.cos(a)*d-math.sin(a)*u,h-(abs(u)>1),z+math.sin(a)*d+math.cos(a)*u,"vert" if abs(u)<.5 else "feuille",False)
    return pas
def nid(x,y,z,r,oeufs):
    for u in range(-7,8):
        for v in range(-7,8):
            d=math.hypot(u,v)
            if d<=r+.3:
                met(x+u,y,z+v,"jaune" if (u+v)%3 else "planche"); met(x+u,y-1,z+v,"brun")
                if d>r-.8: met(x+u,y+1,z+v,"planche" if (u*3+v)%2 else "jaune")
    for (u,v,k) in oeufs: boule(x+u,y+2.2*k,z+v,1.25*k,1.9*k,1.25*k,lambda a,b,c:"orange" if (a*2+b*3+c)%7==0 else "neige")
A=palmier([(-7,0,3),(-9,10,1),(-13,20,-2)],2.6,9,12,.3); B=palmier([(8,0,-1),(10,14,-3),(13,29,-6)],2.9,10,13,.1)
nid(-13,22,-2,4,[(-1,0,.9),(1.6,1.2,.75)]); nid(13,32,-6,6,[(-2.5,1,1.25),(2.2,2,1.1),(1.2,-2.6,1.2)])
nid(-14.5,9,3,2.6,[(0,0,.8)]); nid(15,17,-1,2.6,[(0,0,.8)])
for t in range(41):                                                             # la palme qui sert de pont
    s=t/40; x,y,z=-10+19*s,18.5-3.2*math.sin(math.pi*s)-1*s,-2-1*s
    for v in (-1,0,1): met(x,y,z+v,"jaune" if v==0 else "vert",False)
for u in range(-2,3):                                                           # la tente des voleurs
    for v in range(-2,3):
        for h in range(1,4-abs(u)+1): met(6+u,h,12+v,"orange" if v%2 else "neige")
for x,z in ((-14,9),(0,13),(-3,-12),(14,7),(-9,-10),(3,6)):                      # fougères arborescentes
    for h in range(1,4): met(x,h,z,"bois")
    for u in range(-2,3):
        for v in range(-2,3):
            if abs(u)+abs(v)<=2: met(x+u,4-(abs(u)+abs(v)==2),z+v,"feuille")
# Griffaile, ailes ouvertes, entre les deux palmiers
X,Y,Z=-1,29,6
for d in range(-3,4): met(X,Y,Z+d,"orange"); met(X,Y+1,Z+d,"brun" if abs(d)<3 else "orange")
for d in range(4,7): met(X,Y+1,Z+d,"jaune")
met(X,Y+2,Z+3,"cyan"); met(X,Y+3,Z+2,"cyan"); met(X,Y+3,Z+1,"cyan")
for u in range(1,9):
    for s in (-1,1):
        for d in range(0,4-u//3): met(X+s*u,Y+1+(u+1)//3,Z+1-d,"orange" if d==0 else "sable")
L=[[*p,c] for p,c in sorted(cu.items())]
f=R/"resourcepacks/couveciel-textures/assets/couveciel/maquette.json"; f.write_text(json.dumps({"coupe":True,"cubes":L},separators=(",",":")),"utf8"); print("maquette :",len(L),"cubes")
