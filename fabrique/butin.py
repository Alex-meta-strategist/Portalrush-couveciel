"""Coffres, livres, armes et armure de Couveciel, aux valeurs déjà rééquilibrées (fer affaibli : 7,2 par seconde)."""
import colorsys, re
from PIL import Image
from base import *
B="datapacks/couveciel-butin/data/couveciel/"; TE=R.parent/"Portalrush-termitaille"
U=lambda a,b:{"type":"minecraft:uniform","min":a,"max":b}
it=lambda n,a,b,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:set_count","count":U(a,b)}}
en=lambda n,a=5,b=12,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:enchant_with_levels","levels":U(a,b),"options":"#minecraft:in_enchanting_table"}}
t=lambda v,w=1:{"type":"minecraft:loot_table","value":"couveciel:"+v,"weight":w}
def pool(e,r=1,c=None):
    p={"rolls":r}
    if c: p["condition"]={"type":"minecraft:random_chance","chance":c}
    return {**p,"entries":e}
def coffre(n,*pools,armure=.35):
    J(B+f"loot_table/coffres/{n}.json",{"type":"minecraft:chest","pools":[*pools,pool([t("armures/coquille")],1,armure if armure<1 else None)]})
PEU=[it("emerald",1,4,2),it("gold_ingot",1,4,2),it("iron_ingot",1,4,3),it("experience_bottle",2,5,2)]
OEUF=t("oeuf")
coffre("camp",pool([it("cooked_chicken",2,5),it("bread",3,6)],2),pool([t("livres/1_regles_du_metier")]),pool(PEU,U(1,3)),pool([t("armes/gourdin_crocs")],1,.3),armure=.2)
coffre("os",pool([it("bone",3,8,2),it("bone_block",2,4)],1),pool([t("livres/2_le_grand_monsieur")],1,.8),pool([t("armes/queue_lezardent")],1,.4),pool([*PEU,it("golden_carrot",1,3,2)],U(2,4)),pool([en("book")],1,.3))
coffre("nid",pool([t("livres/3_griffaile_mode_d_emploi")],1,.4),pool([t("armes/serre_griffaile"),t("armes/queue_lezardent")],1,.3),pool([it("feather",2,6,2),*PEU,it("golden_apple",1,1,1)],U(2,4)),pool([en("book")],1,.3),armure=.3)
coffre("couvee",pool([t("livres/4_journal_du_stagiaire")],1,.7),pool([t("armes/serre_griffaile"),t("armes/gourdin_crocs")],1,.45),pool([OEUF],1,.6),pool([*PEU,it("golden_apple",1,1,1),it("bread",2,5,2)],U(2,4)),pool([en("book")],1,.3))
coffre("couple",pool([t("armes/bec_couple")]),pool([t("livres/5_la_lettre_du_nid")],1,.8),pool([it("golden_apple",1,1,2),it("experience_bottle",2,5,2),it("emerald",1,4,2),it("gold_ingot",1,4,2)],U(3,5)),pool([en("book")],1,.3),pool([it("totem_of_undying",1,1)],1,.1),armure=1)
# la course aux œufs gagnée
coffre("course",pool([it("emerald",3,6)]),pool([it("golden_apple",1,1,2),t("armes/serre_griffaile"),t("armes/gourdin_crocs"),t("armes/queue_lezardent")]),armure=.5)
J(B+"loot_table/oeuf.json",{"type":"minecraft:chest","pools":[{"rolls":1,"entries":[{"type":"minecraft:item","name":"minecraft:bread","modifier":{"type":"minecraft:set_components","components":{"minecraft:item_model":"couveciel:oeuf","minecraft:item_name":{"text":"Gros œuf de Couveciel","color":"gold"},"minecraft:lore":[{"text":"Une omelette pour toi tout seul : rend de la vie","color":"gray","italic":False}],"minecraft:max_stack_size":16,"minecraft:rarity":"uncommon","minecraft:food":{"nutrition":9,"saturation":10,"can_always_eat":True},"minecraft:consumable":{"consume_seconds":2.4,"on_consume_effects":[{"type":"minecraft:apply_effects","effects":[{"id":"minecraft:regeneration","duration":120,"amplifier":1}]}]}}}}]}]})
L={"1_regles_du_metier":("Les règles du métier","Chef Coquillard",["Règle 1 : on ne prend jamais l'œuf du dessous.\n\nRègle 2 : surtout quand on est dessous.","Règle 3 : si ça crie au-dessus de toi, c'est trop tard pour la règle 4.","Règle 4 : regarder en l'air."]),
"2_le_grand_monsieur":("Le grand monsieur","Un Lézardent, à la griffe",["Il est couché là depuis toujours. Très calme. Très blanc.","On lui raconte nos journées. Il écoute bien.\n\nLe petit dit qu'il est mort. Le petit n'a aucune éducation."]),
"3_griffaile_mode_d_emploi":("Griffaile, mode d'emploi","Trouvé dans une hotte",["À huit pas du nid : elle dort.\n\nÀ sept pas : elle ne dort plus.","Un cercle rouge par terre, c'est elle qui vise.\n\nNe reste pas au milieu pour vérifier.","Quand elle touche le sol, elle est sonnée un instant. C'est là qu'il faut être courageux.\n\nPas avant."]),
"4_journal_du_stagiaire":("Journal du stagiaire","Chapardœuf numéro 12",["Jour 1 : on m'a donné une feuille. « Saute du nid avec. » Très drôle.","Jour 2 : ce n'était pas une blague.","Jour 3 : j'ai couvé un œuf par erreur. Il m'appelle maman.\n\nJe ne rends pas la hotte."]),
"5_la_lettre_du_nid":("La lettre du nid","P. et P.",["Chers voisins,\n\nCela fait deux cents ans que nous couvons ensemble. Un seul de nous vole à la fois : quelqu'un doit garder les petits.","Si vous faites du mal à l'un, l'autre le prendra très mal.\n\nMerci de laisser les œufs où ils sont.","P.-S. : le plus gros des quatre n'est pas un œuf. C'est tonton. N'en parlez pas."])}
for k,(ti,au,pg) in L.items():
    J(f"datapacks/couveciel-histoire/data/couveciel/loot_table/livres/{k}.json",{"type":"minecraft:chest","pools":[{"rolls":1,"entries":[{"type":"minecraft:item","name":"minecraft:written_book","modifier":{"type":"minecraft:set_components","components":{"minecraft:written_book_content":{"title":{"raw":ti},"author":au,"pages":[{"raw":{"text":x}} for x in pg],"resolved":True}}}}]}]})
W("datapacks/couveciel-histoire/data/couveciel/function/histoire/recevoir.mcfunction","# Donne les cinq livres.   /function couveciel:histoire/recevoir\n"+"\n".join(f"loot give @s loot couveciel:livres/{k}" for k in L))
# ---- armes : de 7,5 à 8,2 par seconde
G={"serre_griffaile":{"nom":"Serre de Griffaile","couleur":"gold","description":"Un coup sur quatre te rend léger : tu sautes haut et tu planes","objet":"iron_sword","degats":4.7,"coups_par_seconde":1.6,"usure":900,"pouvoir":True,"rarete":"uncommon"},
"queue_lezardent":{"nom":"Queue de Lézardent","couleur":"green","description":"Un coup sur quatre fouette tout autour de la cible","objet":"iron_sword","degats":5,"coups_par_seconde":1.6,"usure":1000,"pouvoir":True,"rarete":"uncommon"},
"gourdin_crocs":{"nom":"Gourdin à crocs","couleur":"yellow","description":"Un coup sur trois assomme et ralentit autour de la cible","objet":"iron_axe","degats":9.3,"coups_par_seconde":0.85,"usure":1200,"pouvoir":True,"rarete":"rare"},
"bec_couple":{"nom":"Bec du couple","couleur":"gold","description":"Toutes les 7 s, une rafale soulève les ennemis autour de la cible et te protège un instant","objet":"iron_sword","degats":5.4,"coups_par_seconde":1.5,"usure":2200,"enchantements":{"unbreaking":3},"pouvoir":True,"rarete":"epic"}}
for v in G.values(): v["affinite"]="sift"
J("armes.json",G)
Q="datapacks/couveciel-armes/data/couveciel/"; O="couveciel.armes."
C="@n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8]"
S=f"@n[tag={O}source,distance=..8]"; E="@e[type=#couveciel:armes/ennemis"
W(Q+"function/armes/charger.mcfunction",f"# Au chargement du monde ou après /reload.\nscoreboard objectives add {O}var dummy\nscoreboard objectives add {O}pouvoir dummy\n"+"\n".join(f"scoreboard objectives add {O}{k} dummy" for k in ("serre","queue","gourdin","rafale"))+f"\nscoreboard players set #t {O}var 0")
W(Q+"function/armes/tick.mcfunction",f"scoreboard players add #t {O}var 1")
compte=lambda k,n:f"""execute unless entity {C} run return 0
scoreboard players add @s {O}{k} 1
execute if score @s {O}{k} matches ..{n-1} run return 0
scoreboard players set @s {O}{k} 0
"""
W(Q+"function/armes/pouvoir/serre_griffaile.mcfunction","# Serre de Griffaile : le quatrième coup rend léger.\n"+compte("serre",4)+"effect give @s minecraft:jump_boost 4 1 true\neffect give @s minecraft:slow_falling 4 0 true\nplaysound minecraft:entity.phantom.flap player @a[distance=..32] ~ ~ ~ 1 1.3\nparticle minecraft:cloud ~ ~.3 ~ .4 .1 .4 0.03 10 normal @a[distance=..48]")
def zone(titre,n,k,rayon,d1,d2,plus): return f"# {titre}\n"+(compte(k,n) if n else "")+f"""tag @s add {O}porteur
tag {C} add {O}source
execute at {S} as {E},tag=!{O}source,distance=..{rayon}] run damage @s {d1} minecraft:player_attack by @p[tag={O}porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as {S} run damage @s {d2} minecraft:mob_attack by @p[tag={O}porteur]
{plus}
tag @e[tag={O}source,distance=..12] remove {O}source
tag @s remove {O}porteur
"""
W(Q+"function/armes/pouvoir/queue_lezardent.mcfunction",zone("Queue de Lézardent : le quatrième coup fouette autour de la cible.",4,"queue",3,4,8,f"execute at {S} run particle minecraft:sweep_attack ~ ~1 ~ .8 .2 .8 0 5 normal @a[distance=..48]\nexecute at {S} run playsound minecraft:entity.player.attack.sweep player @a[distance=..48] ~ ~ ~ 1.4 0.7"))
W(Q+"function/armes/pouvoir/gourdin_crocs.mcfunction",zone("Gourdin à crocs : le troisième coup assomme autour de la cible.",3,"gourdin",3.2,5,12,f"execute at {S} run effect give {E},distance=..3.2] minecraft:slowness 2 2 true\nexecute at {S} run particle minecraft:block{{block_state:\"minecraft:bone_block\"}} ~ ~.2 ~ 1.4 .1 1.4 0.2 60 normal @a[distance=..64]\nexecute at {S} run playsound minecraft:item.mace.smash_ground player @a[distance=..48] ~ ~ ~ 0.8 0.9"))
W(Q+"function/armes/pouvoir/bec_couple.mcfunction",f"execute if score @s {O}rafale > #t {O}var run return 0\nexecute unless entity {C} run return 0\nscoreboard players operation @s {O}rafale = #t {O}var\nscoreboard players add @s {O}rafale 140\n"+zone("Bec du couple : toutes les 7 secondes au plus.",0,"",4,5,10,f"execute at {S} run effect give {E},tag=!couveciel.monstres.pteroi,tag=!couveciel.monstres.ptereine,distance=..4] minecraft:levitation 1 3 true\neffect give @s minecraft:resistance 2 0 true\nexecute at {S} run particle minecraft:gust ~ ~.8 ~ 1.2 .4 1.2 0 5 normal @a[distance=..64]\nexecute at {S} run playsound minecraft:entity.breeze.wind_burst player @a[distance=..48] ~ ~ ~ 1.4 0.8"))
W(Q+"tags/entity_type/armes/ennemis.json",(TE/"datapacks/termitaille-armes/data/termitaille/tags/entity_type/armes/ennemis.json").read_text("utf8"))
W("datapacks/couveciel-terrain/data/couveciel/function/terrain/verifier.mcfunction","""# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe couveciel.var matches 1 run function couveciel:butin/reinitialiser
execute unless score #installe couveciel.var matches 1 run function couveciel:terrain/installer""")
b=json.loads((TE/"datapacks/termitaille-terrain/data/termitaille/worldgen/biome/mine.json").read_text("utf8"))
b["attributes"].update({"minecraft:visual/fog_color":"#bfe3e0","minecraft:visual/sky_color":"#79c2ee","minecraft:visual/water_fog_color":"#4a90a0"}); b["effects"].update({"grass_color":"#6fbf3a","foliage_color":"#4fae34","dry_foliage_color":"#9a8a3c","water_color":"#3fc0b4"})
J("datapacks/couveciel-terrain/data/couveciel/worldgen/biome/canopee.json",b)
# ---- l'armure : celle de Termitaille, reteinte (écailles ocre -> coquille crème, turquoise -> rouille)
PIECES={"tete":"Casque de Coquille","torse":"Plastron de Coquille","jambieres":"Jambières de Coquille","pieds":"Bottes de Coquille"}
D="Solide, légère, et déjà un peu fêlée"
J("armures.json",{"coquille":{"nom":"Armure de Coquille","affinite":"sift","matiere":"iron","description":D,"pieces":PIECES,"raretes":{"tete":"rare","torse":"epic","jambieres":"rare","pieds":"uncommon"},"enchantements":{"toutes":{"protection":1,"unbreaking":2},"torse":{"projectile_protection":2},"pieds":{"feather_falling":3}}}})
def teinte(src,dst):
    i=Image.open(src).convert("RGBA"); q=i.load()
    for y in range(i.height):
        for x in range(i.width):
            r,g,b_,a=q[x,y]
            if not a: continue
            h,s,v=colorsys.rgb_to_hsv(r/255,g/255,b_/255)
            c=colorsys.hsv_to_rgb(.055,.72,min(1,.35+.55*v)) if .35<h<.65 and s>.3 else colorsys.hsv_to_rgb(.115,.30-.18*v,min(1,.42+.60*v))
            q[x,y]=(*(int(255*z) for z in c),a)
    dst.parent.mkdir(parents=True,exist_ok=True); i.save(dst)
gl=lambda n:chr(0xE100+["nether","end","sift","sculk"].index(n)); COUL=json.loads((R.parent/"Portalrush/affinites.json").read_text("utf8"))["elements"]["sift"]["couleur"]
T0=json.loads((TE/"armures.json").read_text("utf8"))["ouvriere"]
def change(s):
    for a,z in ((T0["nom"],"Armure de Coquille"),*((T0["pieces"][k],PIECES[k]) for k in PIECES),("termitaille","couveciel"),("Termitaille","Couveciel"),("ouvriere","coquille"),(T0["description"],D),("blast_protection","projectile_protection"),('"feather_falling": 2','"feather_falling": 3'),('feather_falling": 2','feather_falling": 3'),('"sculk"','"sift"'),(" Sculk"," Sift"),("#2fd6dc",COUL),(gl("sculk"),gl("sift"))): s=s.replace(a,z)
    return s
for g in [*(TE/"datapacks/termitaille-armures").rglob("*"),*(TE/"resourcepacks/termitaille-textures/assets").rglob("*")]:
    rel=g.relative_to(TE).as_posix()
    if not g.is_file() or not("armures" in rel or "equipment" in rel): continue
    n=rel.replace("termitaille","couveciel").replace("ouvriere","coquille")
    if g.suffix==".png": teinte(g,R/n)
    else: W(n,change(g.read_text("utf8")))
