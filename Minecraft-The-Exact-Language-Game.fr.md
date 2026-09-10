# Minecraft — le jeu de langage exact : huit affirmations qu'un joueur peut faire, et la cour qui les note

*Chaque position, chaque test de portée et chaque collision du jeu le plus joué au monde sont en virgule
flottante, et le cisaillement porte des noms que les joueurs connaissent : élastique, blocs fantômes, coups
qui ne comptent pas. Cette cour lit les huit octets que le jeu a envoyés comme un rationnel dyadique
exact, les projette **une seule fois** sur un réseau d'entiers, et y note l'affirmation d'un joueur — la
même réponse sur chaque machine, frontière comprise.*

**Statut.** Quatre affirmations sont jugées aujourd'hui sur la cour publique en direct (portée, appui,
passage, déplacement). Quatre autres — survivre à une chute, recul, poser un bloc, et **ligne de vue** —
sont prouvées par l'auto-test à 67 bras de la cour et sont dans la source de la flotte (`77c7f78a4`) ;
elles atteindront la cour publique au prochain déploiement du binaire des cellules. D'ici là, la cour en
direct répond à ces quatre par `REFUSED_UNKNOWN_CLAIM`, ce qui est la réponse honnête pour une
affirmation qu'on ne lui a pas apprise.

---

## Jouer en direct

La carte ci-dessous est un vrai appel à la cour publique. 4,5 blocs sont exactement à portée — la
frontière est incluse. La seconde carte demande 4,5 blocs plus une unité de réseau (2⁻³² de bloc) : la
cour refuse. Pas d'epsilon, pas de « presque » — la frontière est tranchée par la boîte semi-ouverte.

```affine
{"domain":"minecraft","role":"guide","title":"Can I reach that? — 4.5 blocks, the boundary itself","statement":{"mc_op":"adjudicate","mc_claim":"reaches","mc_budget":"survival","mc_window_blocks":"16","mc_centre_x":"0","mc_centre_y":"0","mc_centre_z":"0","mc_x":"0000000000000000","mc_y":"0000000000000000","mc_z":"0000000000000000","mc_to_x":"4012000000000000","mc_to_y":"0000000000000000","mc_to_z":"0000000000000000"}}
```

```affine
{"domain":"minecraft","role":"guide","title":"Can I reach that? — 4.5 blocks plus one lattice unit","statement":{"mc_op":"adjudicate","mc_claim":"reaches","mc_budget":"survival","mc_window_blocks":"16","mc_centre_x":"0","mc_centre_y":"0","mc_centre_z":"0","mc_x":"0000000000000000","mc_y":"0000000000000000","mc_z":"0000000000000000","mc_to_x":"4012000000040000","mc_to_y":"0000000000000000","mc_to_z":"0000000000000000"}}
```

Le plateau complet — chaque affirmation, dans les deux sens, sur l'origine même de cette page — est la
carte des jeux :
[affine.earth/language-game/minecraft/games.html](https://affine.earth/language-game/minecraft/games.html).

## Les huit affirmations

1. **Portée** — *puis-je atteindre ça ?* La cible est à portée, frontière incluse, ou ne l'est pas.
2. **Appui sur un bloc** — *suis-je debout dessus ?* Les pieds sur la face, pas enfoncés d'une unité de réseau.
3. **Passage dans un trou** — *est-ce que je passe par là ?* La boîte du joueur contre l'ouverture, exactement.
4. **Déplacement en un tick** — *ai-je bougé d'autant ?* Le déplacement contre le budget par tick.
5. **Survivre à une chute** — *est-ce que je survis à cette chute ?* La hauteur de chute sur le réseau, la frontière des dégâts exacte.
6. **Recul** — *ce coup me pousse-t-il vers le danger ?* Le vecteur de recul, pas un vecteur arrondi.
7. **Poser un bloc** — *puis-je poser un bloc ici ?* La boîte de pose contre les boîtes du monde.
8. **Ligne de vue** — *le monstre peut-il me voir ?* Ci-dessous.

Chacune est un cas d'une seule loi : l'affirmation est projetée une fois sur le réseau et tranchée par
comparaison d'entiers. La cour porte aussi les coups qui ne sont pas des affirmations — ingérer une
position (*où atterrit le monde flottant ?*), la flèche qui ne peut pas traverser (un segment balayé,
jamais échantillonné), le jeu partagé sur le monde commun, et un auto-test où la cour prouve sa propre loi.

## Ligne de vue — « Le monstre peut-il me voir ? »

Un monstre vous voit si la ligne de vue de son œil au vôtre n'est pas bloquée — et cette ligne est un
segment balayé contre le monde, **la même primitive exacte que la flèche qui ne peut pas traverser**,
lue dans l'autre sens : ici, c'est un *contact* sur le segment qui vous cache. Minecraft trace cette ligne
par **échantillonnage** du rayon, si bien qu'un mur plus mince que l'écart entre deux échantillons est vu
au travers ; cette cour teste le segment entier, donc un mur mince ne laisse jamais fuir une ligne de
vue. Et le cas rasant — la ligne de vue exactement affleurante à la face d'un bloc — est tranché par la
boîte semi-ouverte : affleurer, c'est être *dehors*, donc vous êtes vu ; une unité de réseau plus loin et
vous êtes caché.

![Ligne de vue : un mur entre vous et le monstre vous cache](images/can-see.png)

La réponse de la cour à un mur placé directement entre vous et le monstre, citée :

```
verdict          REFUSED_CLAIM_FAILS
mc_claim         can_see
narration        can the mob see me — no: a block is on the sight line — the mob cannot see you
line_clear       no
blocked_at_x     21474836480      ( = 5 × 2³², the wall face )
block_fraction   21474836480/42949672960   ( = 1/2 exactly — the wall is halfway to you )
```

Un mur **sur le côté** ou **derrière vous** ne touche pas le segment, donc le monstre vous voit ; un mur
**directement entre** rend `REFUSED_CLAIM_FAILS` — *un bloc est sur la ligne de vue — le monstre ne peut
pas vous voir* — rapporté avec le point exact du réseau et la fraction où il a été bloqué. L'affirmation
telle que la cour la reçoit (les positions sont les huit octets du jeu lui-même, en hexadécimal) :

```
{"domain":"minecraft","role":"guide","mc_op":"adjudicate","mc_claim":"can_see",
 "mc_window_blocks":"16","mc_centre_x":"0","mc_centre_y":"0","mc_centre_z":"0",
 "mc_x":"0000000000000000","mc_y":"0000000000000000","mc_z":"0000000000000000",
 "mc_to_x":"4024000000000000","mc_to_y":"0000000000000000","mc_to_z":"0000000000000000",
 "mc_block_x":"5","mc_block_y":"0","mc_block_z":"0"}
```

## La cour prouve sa propre loi

Soixante-sept bras, chaque affirmation dans les deux sens — le cas qui doit passer et le cas qui doit
refuser — y compris le jeu de la ligne de vue : dégagée, bloquée, derrière la cible, la ligne de vue
rasant la face lointaine d'un bloc (vu : affleurer, c'est être dehors), et une unité de réseau plus loin
(caché).

![L'auto-test à 67 bras de la cour, chaque affirmation dans les deux sens](images/selftest.png)

## Ce que nous affirmons, et ce que nous refusons d'affirmer

**Nous affirmons :** une affirmation sur une position dans ce jeu a une réponse exacte sur le réseau, et
les cas de frontière — la portée exactement à 4,5, la ligne de vue exactement affleurante à une face —
sont tranchés par la boîte semi-ouverte, pas par un epsilon qui diffère d'une machine à l'autre.

**Nous refusons d'affirmer :** quoi que ce soit sur les serveurs du jeu, son anti-triche, ou un joueur.
L'objet noté est l'arithmétique, jamais le jeu.

## Voir aussi

- [Explorer les cours en direct](Affine-Earth-Lattice-Endpoints) · [Étude 34 — le verdict invariant par observateur](Study-34-Observer-Invariant-Verdict)
- [Zéro flottant · Zéro cisaillement](Zero-Float-Zero-Shear-Paradigm) — la méthode en une page
