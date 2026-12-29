# Couveciel, l'île préhistorique

![Couveciel, l'île préhistorique](images/jeu-portail.png)

Une île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). « Ne touchez pas aux œufs. » Deux palmiers géants, de gros œufs, des ptérodactyles qui les défendent et des voleurs qui les veulent aussi. On grimpe de nid en nid jusqu'au couple qui garde le plus haut.

## Installer

Sur le serveur Portalrush, l'île se rejoint par son portail. Pour l'essayer seule :

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les quatre du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/couveciel-textures` et le pack `portalrush-affinites-textures` du socle dans ton dossier `resourcepacks`, puis active-les dans Options > Packs de ressources.
4. Ouvre le monde.

Fait pour Minecraft Horizon, version 26.4.1.

## Les monstres

| Monstre | Points de vie | Rôle |
|---|---|---|
| Griffaile | 76 | Ptérodactyle, plonge quand on touche à ses œufs |
| Lézardent | 68 | Lézard de la forêt |
| Chapardœuf | 72 | Voleur d'œufs |
| Ptéroi et Ptéreine | 480 chacun | Le couple : ils volent à tour de rôle, le dernier vivant devient furieux |

## Les armes

| Arme | Dégâts |
|---|---|
| Serre de Griffaile | 4,7 |
| Queue de Lézardent | 5 |
| Gourdin à crocs | 9,3 |
| Bec du couple | 5,4 |

L'armure de l'île est l'**Armure de Coquille**, d'affinité Sift.

Avoir plus d'œufs que les voleurs à la victoire donne une récompense de plus. Tomber d'un palmier ne tue pas : la chute est ralentie.

## En images

![Les créatures](images/creatures-couveciel.png)

![Le terrain](images/terrain-couveciel.png)

![Le grand nid](images/jeu-nid.png)

![Le couple](images/jeu-couple.png)

![Un Lézardent](images/jeu-lezardent.png)

## Changer quelque chose

| Pour changer | Va dans |
|---|---|
| La place d'un monstre ou d'un coffre, le départ, le chef | `ile.json` |
| La vie, les dégâts, les attaques d'un monstre | `monstres.json` |
| Les chiffres d'une arme, d'une armure | `armes.json`, `armures.json` |
| Un modèle | `blockbench/` (les recettes qui les dessinent sont dans `blockbench/recettes/`) |
| Le contenu d'un coffre | `datapacks/couveciel-butin/data/couveciel/loot_table/coffres/` |
| Un livre | `datapacks/couveciel-histoire/data/couveciel/loot_table/livres/` |
| Le relief | `terrain/` |

`fabrique/tout.sh` refait l'île avec le socle et les outils d'`outils/atelier` du dépôt [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Le butin est ensuite épuré par `serveur/equilibre/equilibre.py` : à relancer après une nouvelle fabrication.

Essayée en jeu avec un robot. Pas encore essayée à plusieurs, ni le couple battu sans aide.
