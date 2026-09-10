# Étude 47 — Cisaillement de traduction : le sens qui survit à une langue, et le sens qui n'y survit pas

**Statut : CHARTE. Rien sur cette page n'a encore été mesuré.** La barre de langues en haut de l'accueil
porte aujourd'hui une table de chaînes rédigée pour cinq langues — l'habillage du site et, page par page,
des traductions rédigées et versionnées — et affiche la source anglaise, marquée *projection en attente*,
pour les autres. La cour de projection exacte que cette page décrit est échafaudée et compile ; elle
refuse chaque paire de langues tant que la carte de cette paire n'existe pas. Cette page est le plan de
la mesure, écrit avant l'exécution pour que l'exécution ne puisse pas le déplacer.

---

## L'instrument sous jugement

Un traducteur génératif transforme une phrase en vecteurs en virgule flottante et échantillonne une chaîne
cible à une température. Parce qu'il échantillonne, la même entrée peut rendre des sorties différentes
d'une exécution à l'autre ou d'un modèle à l'autre. **L'objet noté est cet instrument, jamais les langues.**

La cour de projection prend la discipline inverse. Le sens est tenu comme un invariant dans le réseau
discret ; une langue est une carte ψ sur cet invariant ; traduire de A vers B est l'application de
transition ψ_B⁻¹ ∘ ψ_A, calculée en entiers. Pas de flottant, pas de température. Si la transformation
préserve l'invariant, la chaîne cible est émise ; sinon (résidu de cisaillement ≠ 0) la cour refuse ; si
une carte est absente, la cour refuse ; si la langue source n'est pas déclarée, la cour refuse — elle ne
devine pas une source.

## La mesure, gelée avant l'exécution

- **Le jeu d'énoncés.** N = 100 énoncés sources, portant chacun au moins un jeton exact : une dose
  entière, un intervalle, une négation, un modal (« doit », « ne doit pas »), une entité nommée. Le jeu
  est validé et son empreinte épinglée avant qu'aucun traducteur ne soit appelé ; aucun énoncé n'est
  ajouté ni retiré ensuite.
- **Exécutions.** K = 5 appels par énoncé et par instrument, plus un aller-retour A→B→A.
- **Dérive.** Un énoncé dérive sous un instrument lorsque ses K chaînes cibles ne sont pas identiques
  octet pour octet. Le SHA-256 de chaque cible est conservé ; la dérive est donc re-vérifiable à partir
  des empreintes sans garder le texte.
- **Cisaillement de jeton.** Pour chaque jeton exact d'un énoncé, un événement de cisaillement est une
  cible où ce jeton est absent, altéré ou nié alors que la source ne l'était pas. Compté par instrument
  et par classe de jeton.
- **Résidu d'aller-retour.** Une seule définition, utilisée partout : le compte entier des jetons exacts
  de la source absents ou altérés après A→B→A. La cour doit rendre un résidu 0 ou refuser.

Chaque chiffre publié est un compte entier. Les textes cibles des instruments de référence ne sont pas
republiés ; leurs empreintes et les paires de cisaillement citées le sont.

## Ce que cette étude peut et ne peut pas affirmer

**Si les comptes reviennent comme prévu,** l'étude affirmera : *les instruments génératifs testés dérivent
et cisaillent des jetons exacts aux taux comptés ; la cour de projection, sur chaque paire pour laquelle
une carte existait, a rendu un résidu 0 ou a refusé, et n'a jamais rendu une cible dérivée.*

**Elle n'affirmera pas,** quels que soient les comptes : que la projection est une meilleure prose, plus
fluide ou plus naturelle — la fluidité n'est pas notée ici ; qu'une phrase traduite convient à une
décision clinique — aucune page de ce wiki ne note cela ; ni quoi que ce soit sur une paire de langues
dont la carte n'existait pas au moment de l'exécution — ces paires sont consignées **ABSENTES**, refusées
par la cour, et ne sont pas estimées.

## Ce qui doit exister avant l'exécution

- **Le matériau.** Le flux de corpus de la cellule rapporte 13 096 954 liens entiers scellés, minés depuis
  la forme intermédiaire compilée de poids de modèles publics. Ce chiffre est cité du flux, pas recompté
  par cette étude ; l'exécution comptera ce qu'elle lit.
- **La cour.** `AffineTranslateCourt.swift` : le noyau de l'application de transition en entiers,
  vérifié par le compilateur, avec un refus par paire tant qu'une carte n'existe pas et un refus pour une
  langue source non déclarée. Elle n'est pas encore servie sur la cour publique ; l'exécution ne peut pas
  commencer avant.
- **Les cartes.** Pour chaque langue de la première vague : un trie de vocabulaire et l'élévation entière
  vers, et la projection hors de, le réseau invariant, dérivées des liens. Qu'une carte utilisable puisse
  être dérivée de ces liens est en soi un résultat de ce travail, pas une prémisse.
- **L'exécuteur.** Un programme `reproduce/` qui prend le jeu d'énoncés épinglé, appelle chaque instrument
  K fois, conserve les empreintes et imprime chaque chiffre que cette page portera. Il n'est pas encore
  écrit ; quand il le sera, cette page gagnera une section Reproduire et un sceau, et son statut quittera
  CHARTE.

## Voir aussi

- [Étude 34 — le verdict invariant par observateur](Study-34-Observer-Invariant-Verdict) — pourquoi un verdict de sûreté a besoin d'une loi exacte
- [Étude 35 — le cerveau de sûreté qui oublie](Study-35-The-Safety-Brain-That-Forgets) — ce qu'un instrument flottant fait d'une machine à l'autre
- [Zéro flottant · Zéro cisaillement](Zero-Float-Zero-Shear-Paradigm) — la méthode en une page
