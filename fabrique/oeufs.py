"""Les gros œufs : celui des nids (en 3D), celui du sac (dessin en 2D, 3D dans la main) et l'œuf pourri lancé par les Chapardœufs."""
import random
from PIL import Image
from base import *
T=R/"resourcepacks/couveciel-textures/assets/couveciel"
def peau(nom,tons,taches,graine):
    h=random.Random(graine); i=Image.new("RGBA",(32,32)); q=i.load()
    for y in range(32):
        for x in range(32): q[x,y]=(*tons[h.choices((0,1,2,3),(1,4,6,3))[0]],255)
    for _ in range(16):
        x,y,a,b=h.randrange(32),h.randrange(32),h.randint(1,4),h.randint(1,3); c=h.choice(taches)
        for u in range(a):
            for v in range(b):
                if (u,v) not in ((0,0),(a-1,b-1)) or a*b<4: q[(x+u)%32,(y+v)%32]=(*c,255)
    f=T/f"textures/item/oeuf/{nom}.png"; f.parent.mkdir(parents=True,exist_ok=True); i.save(f)
ANN=[(0,1,3),(1,3,5),(3,8,6),(8,11,5),(11,13,4),(13,14.6,2.6),(14.6,15.4,1.2)]       # bas, haut, demi-largeur
def modele(nom):
    els=[]
    for i,(a,b,w) in enumerate(ANN):
        for x,z in ((w,w*.62),(w*.62,w)) if w>1.5 else ((w,w),):
            f=lambda u,v,k: {"uv":[round(k+(8-u)/4,2),round((16-b)/2,2),round(k+(8+u)/4,2),round((16-a)/2,2)],"texture":"#0"}
            els.append({"from":[round(8-x,2),a,round(8-z,2)],"to":[round(8+x,2),b,round(8+z,2)],"faces":{"north":f(x,b,0),"south":f(x,b,4),"east":f(z,b,8),"west":f(z,b,12),"up":{"uv":[6,6,10,10],"texture":"#0"},"down":{"uv":[2,2,6,6],"texture":"#0"}}})
    for e in els:
        for g in e["faces"].values(): g["uv"]=[max(0,min(16,u)) for u in g["uv"]]
    m={"textures":{"0":f"couveciel:item/oeuf/{nom}","particle":f"couveciel:item/oeuf/{nom}"},"elements":els,"display":{"firstperson_righthand":{"translation":[2,1,-2],"scale":[.55]*3},"firstperson_lefthand":{"translation":[2,1,-2],"scale":[.55]*3},"thirdperson_righthand":{"translation":[0,2,1],"scale":[.45]*3},"thirdperson_lefthand":{"translation":[0,2,1],"scale":[.45]*3},"ground":{"translation":[0,3,0],"scale":[.5]*3},"fixed":{"scale":[.8]*3},"gui":{"rotation":[15,30,0],"scale":[.9]*3}}}
    W(str((T/f"models/item/oeuf/{nom}.json").relative_to(R)),json.dumps(m,separators=(",",":")))
CREME=[(208,190,150),(228,214,178),(242,232,204),(252,246,228)]
peau("nid",CREME,[(196,116,60),(170,92,46),(60,150,150)],4); peau("pourri",[(112,128,60),(138,156,74),(164,182,92),(190,204,120)],[(84,70,40),(98,60,96)],9)
modele("nid"); modele("pourri")
DESSIN="""
................
.......cc.......
.....cooooc.....
.....oo0ooo.....
....coo0oobo....
....oooooobb....
...coMooobbb....
...ooMoooo0bB...
...ooooooo0bB...
...oo0ooobbbB...
...bo0oobMbBB...
....boobbMbB....
....bbbbbbBB....
.....BBBBBB.....
................
""".strip("\n").split("\n")
P={"c":(255,252,240),"o":(250,240,212),"b":(224,204,160),"B":(178,150,104),"0":(196,112,58),"M":(38,140,146),"#":(92,64,40)}
i=Image.new("RGBA",(16,16)); q=i.load(); G=[l.ljust(16,".") for l in DESSIN]+["."*16]*(16-len(DESSIN))
for y in range(16):
    for x in range(16):
        c=G[y][x]
        if c!=".": q[x,y]=(*P[c],255)
        elif any(0<=x+u<16 and 0<=y+v<16 and G[y+v][x+u]!="." for u,v in ((1,0),(-1,0),(0,1),(0,-1))): q[x,y]=(*P["#"],255)
i.save(T/"textures/item/oeuf/icone.png"); W(str((T/"models/item/oeuf/icone.json").relative_to(R)),json.dumps({"parent":"minecraft:item/generated","textures":{"layer0":"couveciel:item/oeuf/icone"}}))
sm=lambda n:{"type":"minecraft:model","model":f"couveciel:item/oeuf/{n}"}
for n,m in (("oeuf_nid",sm("nid")),("oeuf_pourri",sm("pourri")),("oeuf",{"type":"minecraft:select","property":"minecraft:display_context","cases":[{"when":"gui","model":sm("icone")}],"fallback":sm("nid")})): W(str((T/f"items/{n}.json").relative_to(R)),json.dumps({"model":m}))
