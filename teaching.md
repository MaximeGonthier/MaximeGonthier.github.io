---
layout: page
title: Ongoing teaching
permalink: /teaching/
excerpt: Projet Algorithmique Appliquée (4TIN915), M2 course at the University of Bordeaux taught by Maxime Gonthier
does_not_need_title: true
---

<script>
  // French unless ?lang=en or an earlier click on the switch asked for English.
  // Runs before the content is parsed so English readers never see French first.
  (function () {
    var lang = null;
    try { lang = new URLSearchParams(location.search).get('lang'); } catch (e) {}
    if (lang !== 'en' && lang !== 'fr') {
      try { lang = localStorage.getItem('mg-teaching-lang'); } catch (e) {}
    }
    document.documentElement.setAttribute('data-lang', lang === 'en' ? 'en' : 'fr');
  })();
</script>

<div class="teaching-page" markdown="1">

<h1 class="page-title teaching-title">
  <span lang="fr">Projet Algorithmique Appliquée</span><span lang="en">Applied Algorithms Project</span>
  <span class="heartbeat" aria-hidden="true">
    <svg viewBox="0 0 24 24" focusable="false"><path d="M12 21C12 21 3 15.5 1.6 10C0.6 6.2 3 3 6.5 3C9 3 10.9 4.6 12 6.4C13.1 4.6 15 3 17.5 3C21 3 23.4 6.2 22.4 10C21 15.5 12 21 12 21Z"/></svg>
  </span>
</h1>

<p class="course-meta">
  <span class="course-tag">4TIN915</span>
  <span class="course-tag">M2</span>
  <span class="course-tag">2026-2027</span>
  <span class="lang-switch" role="group" aria-label="Langue / Language">
    <button type="button" data-set-lang="fr" title="Version française">FR</button>
    <button type="button" data-set-lang="en" title="English version">EN</button>
  </span>
</p>

<div lang="fr" markdown="1">

## Présentation
{: #presentation .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

Chaque année en France, environ 50 000 personnes sont victimes d'un arrêt cardiaque soudain[^sante], et moins de 8 % y survivent.
Chaque minute qui passe sans défibrillation fait chuter les chances de survie d'environ 10 % : au-delà de quelques minutes, l'issue est presque toujours fatale[^hekatech].
Depuis le décret n° 2018-1186, certains établissements recevant du public ont l'obligation de s'équiper d'un défibrillateur automatisé externe (aussi appelé DAE), et donc accessible au public rapidement.
Pourtant la couverture du territoire reste très inégale : des quartiers entiers sont éloignés des DAE.
Nous souhaitons corriger cela.
Votre mission : déterminer où installer des défibrillateurs afin que tout habitant se trouve à proximité d'un DAE, tout en minimisant le nombre de défibrillateurs installés.

La localisation géographique est de votre choix.
On pourra commencer par un quartier avant de passer à une commune entière puis potentiellement à une métropole.

## Organisation et évaluation
{: #organisation .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

- **Groupes** : le projet se fait en groupes de 3 à 4 étudiants. Il est divisé en 3 jalons, chacun associé au rendu d'un court rapport (sauf le dernier), du code source et d'une démonstration. Le dernier rendu est aussi associé à une soutenance.
- **Rendus** : chaque rendu est à envoyer la veille du TP, à minuit : envoyez le hash du commit, par mail à maxime.gonthier@inria.fr, correspondant de votre dépôt GitHub (privé), auquel vous aurez donné accès à `MaximeGonthier`. Un rendu contient un rapport de 2 ou 3 pages (sauf le dernier) et le code.
- **Démonstration** : le lendemain, en TP, chaque groupe fait une démo (pas de slides nécessaire) à partir de ce commit et répond aux questions.
- **Soutenance** : le 07/01 au CREMI (salle 203), 10 minutes par groupe + 10 minutes de questions.
- **Visualisations** : indispensables, pour les rendus comme pour la soutenance (cartes des DAE choisis et des zones couvertes/non couvertes, courbes de performance, ...).
- **Démarche** : l'objectif est d'avoir une démarche scientifique. Justifiez vos choix, cherchez les cas limites et les limitations de votre approche, puis documentez-les ou étudiez-les.
- **LLM** : non autorisés pour la rédaction des rapports.
- **Notation** : la note de projet compte pour moitié les deux rendus évalués en TP et pour moitié le rendu final et la soutenance.

## Rendu 1 (08/10) : que couvre le parc existant ?
{: #rendu-1 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 1.1. Population : carreaux INSEE de 200 m

L'INSEE découpe le territoire en carreaux de 200 m, chacun portant sa population et diverses variables socio-démographiques. Chaque carreau habité est un point de demande d'accès à un DAE.

- Téléchargez les [données carroyées à 200 m](https://www.insee.fr/fr/statistiques/8735162) dans le format que vous voulez.
- Infos sur les champs : [dictionnaire des variables](https://www.insee.fr/fr/statistiques/8735162#dictionnaire).

`ind` est la population du carreau et `idcar_200m` donne les informations suivantes :

```
CRS4559RES200mN1592600E0728800
└──┬──┘└──┬──┘└───┬───┘└──┬──┘
 CRS4559  RES200m   N1592600   E0728800
 EPSG:4559  200 m   north      east
```

CRS4559 est le système de référence des coordonnées de la Martinique, RES la résolution du carreau, N1592600 et E0728800 les coordonnées du coin Sud-Ouest (SW) du carreau en mètres dans le CRS référencé plus tôt.

Par exemple, [ce site](https://epsg.io/map#srs=3035&ops=1149&x=3484546.241906&y=2469519.580036&z=6&layer=streets) affiche des coordonnées en CRS3035 (celui de la métropole) et les convertit en latitude / longitude pour vérifier.

À vous de traduire cela en coordonnées lisibles par votre modélisation et de donner une visualisation de votre champ d'étude.

### 1.2. DAE existants : Géo'DAE

**Géo'DAE** est la base nationale des défibrillateurs : ~185 000 appareils en France, dont ~4 400 en Gironde et ~540 sur la commune de Bordeaux.

- Téléchargez le fichier `geodae.csv` sur [data.gouv.fr](https://www.data.gouv.fr/datasets/geodae-base-nationale-des-defibrillateurs).

Attention, la base de données demande un nettoyage : elle contient des doublons (un même appareil déclaré plusieurs fois) et des géolocalisations approximatives (appareils géocodés à la mairie de la commune).
Ce nettoyage fait partie du travail et doit être décrit dans le rapport.

Deux champs méritent votre attention : `c_acc` (appareil en intérieur ou en extérieur) et `c_disp_j` / `c_disp_h` (jours et heures de disponibilité). Regardez ce qu'ils valent réellement sur votre territoire avant de conclure qu'un DAE « existe » quelque part.

### 1.3. Graphe piétonnier : osmnx

Les distances se mesurent à pied, sur le réseau réel (pas à vol d'oiseau !).
La bibliothèque Python [osmnx](https://osmnx.readthedocs.io/en/stable/) permet de récupérer directement le graphe de marche d'une ville depuis OpenStreetMap. On considérera les distances entre deux points de la manière suivante :

- Un DAE a des coordonnées précises. S'il est dans un carreau de population, ce dernier est automatiquement couvert.
- Un carreau fait 200 m sur 200 m : on considère donc que toute sa population se trouve au centre du carreau.
- La distance entre deux points est mesurée à pied, sur le graphe piétonnier obtenu avec osmnx, et convertie en temps de marche, par exemple 4,5 km/h.

### 1.4. Travail demandé

Ce premier rendu ne place aucun nouveau DAE : il s'agit de constituer vos données et de répondre à la question « où en est-on aujourd'hui ? » avec les DAE déjà installés.

- Fixer une zone géographique (on peut commencer par un quartier d'une ville, puis une ville entière).
- Récupération et nettoyage des données (carreaux de population, Géo'DAE) : dédoublonnage, géolocalisations douteuses écartées.
- Construction du graphe piétonnier et conversion des longueurs en temps de marche.
- Calcul, pour chaque carreau, du temps de marche jusqu'aux DAE existants.
- Réduction vers Ensemble Dominant : graphe carreaux / DAE. La question devient : les DAE existants forment-ils un ensemble dominant ?
- Un vérificateur : étant donné un ensemble de DAE, tout carreau est-il couvert ? Sinon, lesquels ne le sont pas ? Il resservira dans tous les algorithmes des rendus suivants.
- Un diagnostic cartographié : proportion de la population à moins de X minutes d'un DAE pour X = 3, 5, 8, ... etc.. minutes, et plus petite valeur de X pour laquelle tous les carreaux sont couverts.
- Préparer une démo, constituée de plusieurs commandes qui lancent différentes parties du code.

### 1.5. Rapport

Fournissez un petit rapport expliquant :

- La construction du graphe : quels sont les sommets ? les arêtes ? Expliquez la réduction vers ensemble dominant.
- L'énoncé formel du problème. Vous devez définir toutes les notions utilisées.
- Description brève des choix fais pour le nettoyage des données
- Expliquez et justifiez vos choix (algorithmiques et de programmation) en quelques mots. Vous pouvez insérer un peu de code si nécessaire.
- Décrivez le vérificateur.
<!-- - Comment vous passez d'une solution de votre problème de graphe à la vérification ? -->
- Le diagnostic cartographié
- Toute information jugée utile est la bienvenue.

### 1.6. Bonus

Vous pouvez imaginer des vérifications plus poussées prenant différents paramètres, à vous de voir et de le justifier. Par exemple : que devient la couverture si l'on ne compte que les appareils disponibles 24h/24 (champs `c_disp_j` / `c_disp_h`) ?

## Rendu 2 (03/12, deadline=2 December à 23h59 - maxime.gonthier@inria.fr) : sur quels carreaux placer les DAE ?
{: #rendu-2 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 2.0. Informations sur l'emploi du temps
Les 15 oct, 22 oct et 5 nov: 2 CM à la suite (donc de 8h à 12h15).
Les 12 nov, 3 déc et 17 déc: 2 TP à la suite (donc de 8h à 12h15).

### 2.1. Problème

On oublie ici les DAE existants. La question devient où les placer si l'on partait de zéro ? Les carreaux de population sont aussi les sites candidats : on commence avec 0 DAE, un DAE peut être placé au centre de n'importe quel carreau, et un carreau qui contient un DAE est couvert.

La question devient:
> Étant donné un ensemble de carreaux de population et un paramètre X, trouver le plus petit ensemble de carreaux à équiper d'un DAE de sorte que tout carreau soit à au plus X minutes de marche d'un carreau équipé.

### 2.2. Travail demandé

- Une réduction vers Ensemble Dominant à distance X : sommets = carreaux de population, arêtes = relie un couple de sommet à moins de X minutes à pied l'un de l'autre.
- Un algorithme bruteforce (ensembles de taille k croissante, testés avec le vérificateur du rendu 1) : solution optimale de référence sur les petites instances.
- L'algorithme Branch-and-Bound pour Ensemble Dominant (pseudo-code fourni en cours), adapté à votre modélisation.
- L'algorithme progressif pour Ensemble Dominant vu en cours.
- Une analyse de complexité et des mesures de temps de calcul selon la taille du graphe (nombre de carreaux de population) et de X et selon l'algorithme.
- Une carte des carreaux équipés et des zones couvertes.
- Préparer une démo, constituée de plusieurs commandes qui lancent différentes parties du code.

### 2.3. Rapport

Fournissez un petit rapport expliquant :

- L'énoncé formel du problème. Vous devez définir toutes les notions utilisées.
- Description brève de l'algorithme bruteforce
- Description brève de l'algorithme Branch-and-Bound pour Ensemble Dominant
- Description brève de l'algorithme progressif pour Ensemble Dominant
- Analyse de complexité et mesures de temps de calcul en fonction de la taille du graphe (nombre de carreaux de population), de X et de l'algorithme
- Comparaison des différents algorithmes en termes de qualité de solution
- Toute information jugée utile est la bienvenue.

### 2.4. Bonus

Vous pouvez imaginer/tester d'autres algorithmes. Toute autre idée de bonus est la bienvenue.

## Rendu 3 (deadline pour le rendu du code = 06/01/27 à 23h59 - maxime.gonthier@inria.fr) : quels sites candidats équiper ?
{: #rendu-3 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 3.0. Informations sur l'emploi du temps
Le 8 dec (mardi): TP.
Le 16 dec: 2 TP à la suite (donc de 8h à 12h15).
Soutenance le 07/01/27 de 13h00 à 15h00 - salle 203. Ordre de passage envoyé par mail il y a quelques jours.

### 3.1. Sites candidats : BPE

La Base Permanente des Équipements recense, pour toute la France, les équipements et services accessibles au public, géolocalisés (une ligne = un équipement et ses coordonnées) et classés selon une nomenclature de 235 types (voir `TYPEQU`).

- [Fichier détail 2025 des équipements géolocalisés](https://www.insee.fr/fr/statistiques/8217525)
- [Nomenclature des types d'équipement](https://www.insee.fr/fr/metadonnees/source/fichier/TYPEQU_2025.csv)
- [Dictionnaire des variables](https://www.insee.fr/fr/metadonnees/source/fichier/BPE25_anonymisee_dictionnaire_variables.html)

Ce sont les variables de décision de votre problème : c'est parmi ces lieux que vous choisirez ceux à équiper. À vous de décider quels types d'équipement constituent des sites candidats plausibles pour accueillir un DAE, et de justifier ce choix dans votre rapport. Quelques codes `TYPEQU` utiles en tant qu'exemples :

| Code | Équipement
|------|------------
| `D307` | Pharmacie
| `A129` | Mairie
| `F307` | Bibliothèque
| `C107 C108 C109` | Écoles maternelle / primaire
| `C201`, `C301` | Collège, lycée
| `E107 E108 E109` | Gares

Le fichier étant volumineux, filtrez-le dès la lecture pour ne garder que ce qui vous est utile.

### 3.2. Problème

Dans ce rendu, un DAE ne peut être installé que sur un site candidat de la BPE. Comme au rendu 2, les DAE existants sont ignorés : aucun site n'est équipé au départ.

> Étant donné les carreaux de population, un ensemble de sites candidats qui peuvent accueillir un DAE et un paramètre X, trouver le plus petit ensemble de sites candidats à équiper de sorte que tout carreau soit à au plus X minutes de marche d'un site équipé.

Un carreau qui contient un site équipé est couvert.

Un carreau qu'aucun site candidat n'atteint en X minutes ne pourra jamais être couvert : détectez-le et signalez-le.

### 3.3. Travail demandé

Par rapport au rendu 2, le graphe change : les sommets de décision sont les sites candidats de la BPE, et non plus les carreaux.

- Une réduction vers Ensemble Dominant avec les carreaux comme points à couvrir et les sites candidats comme emplacements possibles.
- Vos algorithmes du rendu 2 (bruteforce, Branch-and-Bound,
  algorithme progressif) adaptés à ce graphe.
- Au moins 2 nouveaux algorithmes approximatifs (approximatifs = un algorithme en temps polynomial qui ne garantit pas d'obtenir la solution optimale, mais une solution « pas trop mauvaise »). L'objectif est de trouver des solutions de qualité comparable à celles du rendu 2, mais beaucoup plus rapidement. Pour chacun des nouveaux algo justifiez votre intuition et expliquez comment il fonctionne.
- Des tests de performance avec tous vos algorithmes (sauf si prohibitif en temps de calcul, dans ce cas mentionnez le) sur des zones de tailles croissantes (par
  exemple quartier, commune, métropole) et pour plusieurs valeurs de X. Montrez avec des graphiques le temps de calcul et le nombre de DAE de chaque solution.
- Dans la base de donnée, chaque carreau est associé à un certain nombre d'habitants. Résolvez une version budgétée du problème, qui devient :

  > Étant donné les carreaux de population, un ensemble de sites candidats qui peuvent accueillir un DAE, un paramètre X et un budget k, trouver un ensemble d'au plus k sites candidats à équiper de sorte que la population totale des carreaux à au plus X minutes de marche d'un site équipé soit maximale.

  Les algorithmes précédents sont-ils adaptables à cette version ? Si oui, comment ? Si non, pourquoi ? Évaluez vos anciens algorithmes et vos algorithmes adaptés sur ce problème budgété, et montrez avec des graphiques le temps de calcul et la population couverte par chaque solution en faisant varier k.

### 3.4. Bonus

D'autres variantes ou analyses bonus sont les bienvenues.

### 3.5. Soutenance

Pas de rapport à rendre pour ce rendu. Cependant envoyez moi bien le code le 06/01/27 à 23h59.
Préparez des slides pour votre soutenance présentant le jalon 3. La présentation ne dure que 10 minutes. Présentez vos choix de design, vos algorithmes et vos résultats. Consacrez au moins 3 minutes à la version budgétée du problème. Commencez la soutenance par une très rapide démo du code.
La présentation est suivie de 10 minutes de questions.

</div>

<div lang="en" markdown="1">

## Overview
{: #overview .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

Every year in France, about 50,000 people suffer a sudden cardiac arrest[^sante], and fewer than 8% survive.
Each minute without defibrillation lowers the chance of survival by about 10%: after a few minutes, the outcome is almost always fatal[^hekatech].
Since Decree No. 2018-1186, some buildings open to the public must be equipped with an automated external defibrillator (AED, *DAE* in French), so that the public can reach one quickly.
Yet coverage across the country remains very uneven: entire neighborhoods are far from any AED.
We want to fix this.
Your mission: decide where to install defibrillators so that every resident is close to an AED, while installing as few defibrillators as possible.

You choose the geographic area.
You can start with a neighborhood, then move on to a whole municipality and possibly a metropolitan area.

## Organization and grading
{: #organization .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

- **Groups**: the project is done in groups of 3 to 4 students. It is split into 3 milestones, each with a short report (except the last one), the source code and a demo. The last milestone also includes a final presentation.
- **Submissions**: each submission is due at midnight on the day before the lab session. Send the hash of the matching commit, by e-mail to maxime.gonthier@inria.fr, in your (private) GitHub repository, to which you will have given access to `MaximeGonthier`. A submission contains a 2 to 3 page report (except the last one) and the code.
- **Demo**: the next day, during the lab session, each group gives a demo (no slides needed) from that commit and answers questions.
- **Final presentation**: on January 7 at CREMI (room 203), 10 minutes per group + 10 minutes of questions.
- **Visualizations**: essential, for the submissions as well as the final presentation (maps of the chosen AEDs and of covered/uncovered areas, performance curves, etc.).
- **Approach**: the goal is to work scientifically. Justify your choices, look for edge cases and for the limitations of your approach, then document or study them.
- **LLMs**: not allowed for writing the reports.
- **Grading**: half of the project grade comes from the two submissions assessed in the lab sessions, the other half from the final submission and presentation.

## Milestone 1 (Oct 8): what does the existing network cover?
{: #milestone-1 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 1.1. Population: INSEE 200 m grid cells

INSEE (the French national statistics institute) divides the country into 200 m grid cells, each with its population and various socio-demographic variables. Every inhabited cell is a demand point that needs access to an AED.

- Download the [200 m gridded data](https://www.insee.fr/fr/statistiques/8735162) in whichever format you like.
- Field descriptions: [variable dictionary](https://www.insee.fr/fr/statistiques/8735162#dictionnaire) (in French).

`ind` is the population of the cell and `idcar_200m` encodes the following information:

```
CRS4559RES200mN1592600E0728800
└──┬──┘└──┬──┘└───┬───┘└──┬──┘
 CRS4559  RES200m   N1592600   E0728800
 EPSG:4559  200 m   north      east
```

CRS4559 is the coordinate reference system for Martinique, RES is the cell resolution, and N1592600 and E0728800 are the coordinates, in meters, of the south-west (SW) corner of the cell in that CRS.

For example, [this site](https://epsg.io/map#srs=3035&ops=1149&x=3484546.241906&y=2469519.580036&z=6&layer=streets) shows coordinates in CRS3035 (the one used for mainland France) and converts them to latitude / longitude so you can check them.

It is up to you to turn this into coordinates your model can use, and to provide a visualization of your study area.

### 1.2. Existing AEDs: Géo'DAE

**Géo'DAE** is the national AED database: ~185,000 devices in France, including ~4,400 in Gironde and ~540 in the city of Bordeaux.

- Download the `geodae.csv` file from [data.gouv.fr](https://www.data.gouv.fr/datasets/geodae-base-nationale-des-defibrillateurs).

Be careful, the database needs cleaning: it contains duplicates (the same device registered several times) and approximate locations (devices geocoded to the town hall of their municipality).
This cleaning is part of the work and must be described in the report.

Two fields deserve your attention: `c_acc` (indoor or outdoor device) and `c_disp_j` / `c_disp_h` (days and hours of availability). Check the values they actually take in your area before concluding that an AED "exists" somewhere.

### 1.3. Pedestrian graph: osmnx

Distances are measured on foot, along the actual street network (not as the crow flies!).
The Python library [osmnx](https://osmnx.readthedocs.io/en/stable/) downloads the walking network of a city directly from OpenStreetMap. Distances between two points are handled as follows:

- An AED has precise coordinates. If it lies inside a population cell, that cell is automatically covered.
- A cell is 200 m by 200 m, so we assume its whole population lives at the center of the cell.
- The distance between two points is measured on foot, along the pedestrian graph obtained with osmnx, and converted into a walking time, for example at 4.5 km/h.

### 1.4. Required work

This first milestone does not place any new AED: the goal is to build your dataset and answer the question "where do we stand today?" with the AEDs already installed.

- Choose a geographic area (you can start with a neighborhood of a city, then a whole city).
- Data collection and cleaning (population cells, Géo'DAE): removing duplicates, discarding doubtful locations.
- Building the pedestrian graph and converting edge lengths into walking times.
- Computing, for each cell, the walking time to the existing AEDs.
- Reduction to Dominating Set: a graph of cells and AEDs. The question becomes: do the existing AEDs form a dominating set?
- A checker: given a set of AEDs, is every cell covered? If not, which ones are not? You will reuse it in every algorithm of the following milestones.
- A diagnostic map: share of the population within X minutes of an AED for X = 3, 5, 8, etc. minutes, and the smallest value of X for which every cell is covered.
- Prepare a demo made of several commands, each running a different part of the code.

### 1.5. Report

Provide a short report explaining:

- How the graph is built: what are the vertices? the edges? Explain the reduction to Dominating Set.
- The formal statement of the problem. You must define every notion you use.
- A brief description of the choices made to clean the data.
- Explain and justify your choices (algorithmic and implementation) in a few words. You may include some code if needed.
- Describe the checker.
- The diagnostic map.
- Any other information you find useful is welcome.

### 1.6. Bonus

You can design more thorough checks that take other parameters into account; it is up to you, as long as you justify them. For example: how does coverage change if you only count devices available 24/7 (fields `c_disp_j` / `c_disp_h`)?

## Milestone 2 (Dec 3, deadline=December 2 at 23h59 - maxime.gonthier@inria.fr): which cells should get the AEDs?
{: #milestone-2 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 2.0. Schedule

- Oct 15, Oct 22 and Nov 5: two lectures back to back (so from 8:00 to 12:15).
- Nov 12, Dec 3 and Dec 17: two lab sessions back to back (so from 8:00 to 12:15).

### 2.1. Problem

Here we set the existing AEDs aside: where would you place them if you were starting from scratch? The population cells are also the candidate sites: you start with 0 AEDs, an AED can be placed at the center of any cell, and a cell that contains an AED is covered.

The question becomes:
> Given a set of population cells and a parameter X, find the smallest set of cells to equip with an AED such that every cell is within X minutes' walk of an equipped cell.

### 2.2. Required work

- A reduction to Dominating Set at distance X: vertices = population cells, edges = pairs of vertices within X minutes' walk of each other.
- A brute-force algorithm (sets of increasing size k, tested with the checker from milestone 1): the optimal reference solution on small instances.
- The Branch-and-Bound algorithm for Dominating Set (pseudo-code given in class), adapted to your model.
- The progressive algorithm for Dominating Set seen in class.
- A complexity analysis and running-time measurements as a function of the graph size (number of population cells), of X and of the algorithm.
- A map of the equipped cells and of the covered areas.
- Prepare a demo made of several commands, each running a different part of the code.

### 2.3. Report

Provide a short report explaining:

- The formal statement of the problem. You must define every notion you use.
- A brief description of the brute-force algorithm.
- A brief description of the Branch-and-Bound algorithm for Dominating Set.
- A brief description of the progressive algorithm for Dominating Set.
- The complexity analysis and running-time measurements as a function of the graph size (number of population cells), of X and of the algorithm.
- A comparison of the solution quality of the different algorithms.
- Any other information you find useful is welcome.

### 2.4. Bonus

You can design and test other algorithms. Any other bonus idea is welcome.

## Milestone 3 (code deadline = January 6, 2027 at 23h59 - maxime.gonthier@inria.fr): which candidate sites should get the AEDs?
{: #milestone-3 .section-heading .section-heading--ecg}

<div class="ecg-divider" aria-hidden="true">
  <span class="ecg-line ecg-line--before"></span>
  <svg class="ecg-beat" viewBox="0 0 72 34" width="72" height="34" focusable="false"><path pathLength="1" d="M0 20H10C12 20 13 16 16 16C19 16 20 20 22 20H27L29 23L34 3L39 31L42 20H48C51 20 52 14 56 14C60 14 61 20 64 20H72"/></svg>
  <span class="ecg-line ecg-line--after"></span>
</div>

### 3.0. Schedule

- Dec 8 (Tuesday): lab session.
- Dec 16: two lab sessions back to back (so from 8:00 to 12:15).
- Final presentation on January 7, 2027, from 13:00 to 15:00, room 203. The presentation order was sent by e-mail a few days ago.

### 3.1. Candidate sites: BPE

The Base Permanente des Équipements (BPE, INSEE's permanent database of facilities) lists, for the whole of France, the facilities and services open to the public. Each one is geolocated (one row = one facility and its coordinates) and classified into one of 235 types (see `TYPEQU`).

- [2025 detailed file of geolocated facilities](https://www.insee.fr/fr/statistiques/8217525)
- [Facility type nomenclature](https://www.insee.fr/fr/metadonnees/source/fichier/TYPEQU_2025.csv) (in French)
- [Variable dictionary](https://www.insee.fr/fr/metadonnees/source/fichier/BPE25_anonymisee_dictionnaire_variables.html) (in French)

These are the decision variables of your problem: you will choose the sites to equip from among these places. It is up to you to decide which facility types are plausible candidate sites for an AED, and to justify this choice in your report. A few useful `TYPEQU` codes, as examples:

| Code | Facility
|------|------------
| `D307` | Pharmacy
| `A129` | Town hall
| `F307` | Library
| `C107 C108 C109` | Nursery / primary schools
| `C201`, `C301` | Middle school, high school
| `E107 E108 E109` | Train stations

The file is large, so filter it as you read it and keep only what you need.

### 3.2. Problem

In this milestone, an AED can only be installed at a BPE candidate site. As in milestone 2, the existing AEDs are ignored: no site is equipped at the start.

> Given the population cells, a set of candidate sites that can host an AED and a parameter X, find the smallest set of candidate sites to equip such that every cell is within X minutes' walk of an equipped site.

A cell that contains an equipped site is covered.

A cell that no candidate site reaches within X minutes can never be covered: detect such cells and report them.

### 3.3. Required work

Compared with milestone 2, the graph changes: the decision vertices are now the BPE candidate sites, no longer the cells.

- A reduction to Dominating Set with the cells as the points to cover and the candidate sites as the possible locations.
- Your algorithms from milestone 2 (brute force, Branch-and-Bound, progressive algorithm) adapted to this graph.
- At least 2 new approximate algorithms (approximate = a polynomial-time algorithm that does not guarantee an optimal solution, but a "not too bad" one). The goal is to find solutions of quality comparable to those of milestone 2, but much faster. For each new algorithm, justify your intuition and explain how it works.
- Performance tests with all your algorithms (unless the running time is prohibitive, in which case say so) on areas of increasing size (for example neighborhood, municipality, metropolitan area) and for several values of X. Show with plots the running time and the number of AEDs in each solution.
- In the database, each cell comes with a number of inhabitants. Solve a budgeted version of the problem, which becomes:

  > Given the population cells, a set of candidate sites that can host an AED, a parameter X and a budget k, find a set of at most k candidate sites to equip such that the total population of the cells within X minutes' walk of an equipped site is maximized.

  Can the previous algorithms be adapted to this version? If so, how? If not, why not? Evaluate your previous algorithms and your adapted algorithms on this budgeted problem, and show with plots the running time and the population covered by each solution as k varies.

### 3.4. Bonus

Other bonus variants or analyses are welcome.

### 3.5. Final presentation

No report is required for this milestone. However, make sure you send me the code by January 6, 2027 at 23h59.
Prepare slides for your final presentation covering milestone 3. The presentation lasts only 10 minutes. Present your design choices, your algorithms and your results. Spend at least 3 minutes on the budgeted version of the problem. Start the presentation with a very quick demo of the code.
The presentation is followed by 10 minutes of questions.

</div>

</div>

<script>
  // FR / EN switch: shows the chosen version, remembers it and keeps the
  // address shareable (?lang=en opens the English version directly).
  (function () {
    var root = document.documentElement;
    var buttons = document.querySelectorAll('.lang-switch button');
    function sync() {
      var lang = root.getAttribute('data-lang');
      for (var i = 0; i < buttons.length; i++) {
        buttons[i].setAttribute('aria-pressed', buttons[i].getAttribute('data-set-lang') === lang ? 'true' : 'false');
      }
    }
    for (var i = 0; i < buttons.length; i++) {
      buttons[i].addEventListener('click', function () {
        var lang = this.getAttribute('data-set-lang');
        root.setAttribute('data-lang', lang);
        try { localStorage.setItem('mg-teaching-lang', lang); } catch (e) {}
        try {
          var url = new URL(location.href);
          if (lang === 'en') { url.searchParams.set('lang', 'en'); } else { url.searchParams.delete('lang'); }
          history.replaceState(null, '', url);
        } catch (e) {}
        sync();
      });
    }
    sync();
  })();
</script>

<!-- Each note is cited once in each version and holds both languages -->
[^sante]: <span lang="fr">Ministère de la Santé, maladies cardiovasculaires :</span><span lang="en">French Ministry of Health, cardiovascular diseases (in French):</span> <https://sante.gouv.fr/soins-et-maladies/maladies/maladies-cardiovasculaires-et-avc/article/maladies-cardiovasculaires>
[^hekatech]: <span lang="fr">Baromètre de l'arrêt cardiaque :</span><span lang="en">Cardiac arrest barometer (in French):</span> <https://hekatech.fr/barometre-arret-cardiaque/>
