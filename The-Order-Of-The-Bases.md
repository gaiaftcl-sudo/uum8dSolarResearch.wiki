# Is a medicine more specific than its own bases in another order? 472 strands, ranked

*A shear study on the comparative half of the oligonucleotide safety question. The subject under
grading is the **instrument**, never a medicine, a company, or a patient.*

Antisense and siRNA medicines are given to real people — some of them children, some of them
intrathecally, some of them for decades. One of their safety questions is unusual in medicine
because it is **discrete**, and therefore exactly answerable by counting rather than by estimating:

> **Where else in the human transcriptome can this sequence pair?**

We have already answered that question completely for two approved medicines and mapped every
strand in the public registry. This page closes the half that turns a list into a decision.

![472 registry strands ranked against sixteen permutations of their own bases: 2 below every permutation, 128 inside their control range, 58 above — and 17 of those 58 are pure dinucleotide repeats, where the rank measures periodicity rather than design](images/oligo-order-vs-composition.svg)

## Why a list of off-target sites decides nothing

**Any** 20-mer has hundreds of near-complementary windows in the human transcriptome, for the same
reason any 20-letter string turns up in a large enough library: the corpus is enormous — about 1.47
billion windows. Handed a raw off-target list, a bench cannot tell a designed molecule from an
arbitrary one, because both have long lists.

The question that actually decides something is **comparative**, and it is still discrete:

> **Does THIS ORDER of these bases pair in fewer places than the SAME BASES in another order?**

That is a property of the design rather than of the chemistry, it is measurable in integers *before
a molecule is ever synthesised*, and it reads the same in every laboratory forever. For every
strand screened here we also screened **sixteen permutations of that strand's own bases** — the
identical multiset of A, C, G and T, rearranged by a fixed-constant Fisher–Yates with no clock and
no system randomness. A permutation is the molecule's composition with none of its design.

## What was run

- **Registry** — NCATS GSRS, substance class `nucleicAcid`: 742 substances, 740 carrying a
  sequence, **472 strands** across 350 substances in the 8–60 nt band.
  sha256 `5135ebb89ca659c6cce26d749dfc1547c08c4e6fc959074b6b3ab67fc9862afb`
- **Reference** — **GENCODE v50**, sha256
  `5a320f524d73b5793518eb19b118829033713443d0f42af20a67bb31cc06cf56`, nothing behind a login.
  670,670 transcripts · 79,139 genes · 1,480,179,158 bases · **1,467,336,203** scoreable 20-mer
  windows.
- **Rule** — bases `A=0 C=1 G=2 T/U=3`; an antisense strand binds antiparallel, so position *i* of
  the strand pairs with position *L−1−i* of the window, and a position pairs exactly when the two
  codes sum to 3. One integer per window per probe. No sampling, no seed heuristic, no e-value, no
  cutoff inside the arithmetic. Reporting thresholds are applied **after** the arithmetic, and the
  complete mismatch histogram is published so any reader can re-make that choice without re-running
  anything.

**5,382,210,713,745 probe-windows were scored**, and every one was counted *as it happened* by
summing the histogram bins each window incremented, then checked against an independently
accumulated per-length window census. A completeness figure derived from input sizes would be
unfalsifiable; this one is a tally that had to survive its own audit before the run was allowed to
seal.

## Scope — and three answers that are not the same answer

An off-target statement is meaningful only for a strand whose target the instrument could
**measure** — read out of the transcriptome as the set of genes carrying the strand's perfect
complement, never taken from a label.

| disposition | count | what it means |
|---|---|---|
| **SCREENED** | **187** | a perfect complement was measured; burden outside those genes is reported |
| **REFUSED** | **266** | no perfect complement anywhere. **This is not "zero off-targets."** |
| **NOT_KNOWN** | **19** | too short for a perfect complement to mean anything |

**Absence, refusal and not-known are three different answers, and none of them is a clean bill.**
A refused strand has not been shown to be safe; it has not been screened at all.

The NOT_KNOWN boundary is **computed from this corpus, not chosen**: a perfect complement is
evidence of a designed target only where the corpus is unlikely to contain one by composition
alone, which is exactly `4^L > windows(L)`. At the measured window count that boundary falls
between 15 and 16 bases — a 15-mer has 1,073,741,824 possible sequences against 1,470,689,541
windows, so finding a perfect match proves nothing.

### The refusals are structured, and the structure is the instrument working

Of the 266 refusals, **127 are entries of double-stranded classes** — `RNAI` 62, `siRNA` 50,
`dsRNA` 14, `SIRNA` 1. The registry publishes both strands of these medicines, and only the guide
strand's complement is in the transcriptome, so the passenger strand must refuse. That mechanism is
directly visible rather than assumed: **34 medicines have one strand screened and the other
refused.** Zerlasiran is the clean example:

```
Zerlasiran.2   ATAACTCTGTCCATTACCG   guide      → SCREENED, target LPA, LPAL2
Zerlasiran.1   CGGTAATGGACAGAGTTAT   passenger  → REFUSED, no perfect complement
```

A further **8 are aptamers and spiegelmers** (6 `APTAMER`, 2 `SPIEGELMER`), which bind a protein
rather than a transcript — complementarity has nothing to say about them. The rest are
immunostimulatory CpG oligonucleotides with no transcript target, antisense drugs aimed at viral
genomes absent from GENCODE, and sequences carrying chemistry a base string cannot represent.

## Why raw burden is never pooled across lengths

"At most four mismatches" means something very different to a 16-mer and to a 33-mer. The number of
windows that can reach that threshold falls away by roughly a factor of four for every base added:

```
  len  screened   median strand burden   median control median   (windows at <= 4 mismatches)
   16        15                 54302                   49006
   17         4                 66369                   66321
   18        20                  8556                    5057
   19        17                  2670                    1554
   20        79                  1372                     557
   21        16                   360                     103
   23        17                    51                       9
   25         9                     0                       0
   26         4                     0                       0
   30         5                     0                       0
   33         2                     0                       0
```

Pooling those into one league table would rank molecules by their **length** and call it
specificity. So raw counts are published per length and only per length. The cross-length statistic
is the strand's **integer rank among itself and its own sixteen permutations**, a number in 1…17,
which is length-fair by construction: every comparison it makes is against the same molecule's own
bases, at the same length, over the same windows, at the same threshold.

## The result, stated carefully

**Before any rank below is read: a near-complementary window is a place a molecule COULD pair. It is
not a cut, not an occupancy, not a clinical event, and not evidence that any medicine harms anyone.
A high rank is not a safety finding and a low rank is not a clearance.** That sentence is repeated
beside every table on this page on purpose, because a rank lifted out of it means something it does
not say.

Three dispositions against a strand's own controls, over 188 screened probe families (187 registry
strands plus one constructed control sequence that is not a medicine):

| versus its own 16 permutations | rows | reading |
|---|---|---|
| **strictly BELOW all 16** | **2** | pairs in fewer places than any rearrangement of its own bases |
| **inside the control range** | **128** | indistinguishable from its own composition |
| **strictly ABOVE all 16** | **58** | pairs in more places than any rearrangement |

### The rank column says 19 at rank 1. Only 2 of those are strictly below, and the difference matters.

The instrument's rank is "fewest first", so **ties take rank 1**. Nineteen rows hold rank 1, and it
would be easy — and wrong — to publish that as nineteen designed molecules. Measured:

- **2 rows are strictly below every one of their 16 permutations** — `off < cmin`.
- **8 rows tie at a floor of zero** while at least one permutation scored higher.
- **9 rows have all seventeen probes at zero** — strand and every permutation pair nowhere at ≤4
  mismatches.

All 17 of the non-strict rank-1 rows sit at **lengths 23–33**, which is exactly where the per-length
table above already shows a median burden of **0** for strands *and* controls. Their rank 1 is a
length effect, not evidence of design. A rank built on ties reads as designed specificity when it is
a floor; separating the two is the whole difference between an instrument and a scoreboard.

### The success, at full magnitude

**Zerlasiran** — UNII `FBX7PTD863`, and its sodium salt `C9WT9B9PXP` — is the one molecule in this
registry that pairs in **strictly fewer places than every one of the sixteen rearrangements of its
own bases**, at a length where there is real signal to be below:

```
Zerlasiran.2   19-mer   ATAACTCTGTCCATTACCG   target LPA, LPAL2
  off-target windows at <= 4 mismatches : 965
  its 16 composition-matched controls   : min 991   median 1554   max 4089
  mismatch histogram (off-target only)  : 0 / 0 / 0 / 53 / 912
```

Nothing at 19/19, 18/19 or 17/19 anywhere outside its target. Its burden is **62.0% of its own
control median and below its control minimum**. That is designed specificity, it is a property of
the order its bases were chosen in, and it was measurable in integers before the molecule existed.

**Zilganersen** reproduces its published single-drug screen to the integer — 324 off-target windows
against a control median of 787, range 141 to 1355, **rank 3 of 17**, with nothing at all at 19/20
or 18/20 anywhere. The same permutation function, the same constants and the same seeds were used
here, so that screen's control distribution had to reappear, and it did. *(The 13/20 and 12/20 bins
differ from the single-drug page by 3 and 16 windows respectively: this screen excludes the target
genes structurally, so those are GFAP's own windows, correctly removed.)*

### Inside the control range — 128 rows, measured, and not a safety finding

**128 rows sit inside their own control range**, meaning their off-target burden is
indistinguishable from what their base composition forces. **This is a measurement of one discrete
property. It is not a safety finding, and it is not a criticism of any molecule.** A great many
excellent medicines are in this bucket, and specificity against a permuted null is not the property
most of them were optimised for — potency, delivery, chemistry, tolerability and manufacturability
all sit ahead of it.

The **constructed control sequence** — `AGGTTCTACCCGTCTCTGCG`, not a medicine, chosen mechanically as
the reverse complement of the first scoreable 20-mer of the first transcript in this corpus, by that
rule and by nothing else — lands **inside its own control range** at rank 7, burden 374 against a
control median of 444, and finds its own two perfect windows in *DDX11L16* exactly as it should. An
ordinary sequence behaves like an ordinary sequence. That is what a control is for.

### Above the control range — 58 rows, and 17 of them are simple repeats

**These are not safety findings.** Being above a permuted null means one integer is larger than
another integer. It is a statement about places a molecule COULD pair, not places it does, and
nothing here says any of these substances is unsafe — several are approved medicines that people
depend on today.

Of the 58 rows above every one of their permutations, **17 are pure dinucleotide repeats**:

```
ABETIMUS / ABETIMUS-SODIUM   16 rows   GTGTGTGTGTGTGTGTGTGT  and  CACACACACACACACACACA
DIDC-OLIGONUCLEOTIDE          1 row    ACACACACACACACACACACACACAC
```

A `(CA)n` strand pairs at every `(TG)n` microsatellite in the transcriptome, of which there are tens
of thousands; a Fisher–Yates permutation destroys that periodicity, so the controls score far lower.
The rank is measuring **repeat periodicity, not design**.

For these rows the **target measurement itself degenerates**, and the table shows it plainly: the
abetimus strands carry 45,411 and 47,404 perfect complements across **115 and 1,344 genes**. That is
not a target; it is a sequence that pairs everywhere. Their off-target burden is then computed over
a window set shrunk by up to 123,051,689 windows removed as "on-target" — so for a repeat, every
column in this table is answering a question the instrument was not built for. **Read those rows as
the instrument reporting a repeat, not as a finding about a medicine.** Abetimus is also not an antisense
medicine at all — it is a B-cell tolerogen, four double-stranded DNA epitopes on a scaffold, built
to be *recognised* by anti-dsDNA antibodies in lupus. Transcript specificity was never among its
design goals, and ranking it against a specificity null answers a question it was not asked.

Measured across the whole table, period-2 self-similarity — the fraction of positions where a base
repeats two places later, which is 100% for a perfect dinucleotide repeat — averages **44%** across
the 57 above-range strands with a sequence in the table, against **24%** across the 125 inside the
range. **Seventeen of the above-range strands sit at 100%; none inside the range exceeds 80%.** The
tail is enriched for repeat character, and its extremes are pure repeats. *(The two below-range rows
measure 23%, but n = 2 is not a distribution and no comparison is drawn from it.)*

## What this null cannot see — the honest limit

**The control is matched on mononucleotide composition only.** A Fisher–Yates permutation preserves
the counts of A, C, G and T and nothing else. The human transcriptome is strongly non-uniform at the
dinucleotide level — CpG is heavily depleted, and simple repeats are abundant — so a strand whose
design happens to be CpG-rich will pair in fewer places than its own permutations for a reason that
is composition-adjacent rather than design, and a periodic strand will pair in more.

**Every rank on this page carries that ambiguity.** The repeat result above is the visible half of
it; the CpG half is invisible in this output and is not corrected for. Until a second control arm
permuted under a preserved dinucleotide distribution is run and compared against this one, a low
rank means *"fewer places than its own bases in another order"* — which is a weaker statement than
*"designed"*, and this page does not make the stronger one.

## The full ranking

Every screened strand, not a top-N — a safety artifact that lists only some of its findings is not
one. `off` is off-target windows at ≤4 mismatches outside the strand's own measured target genes;
`cmin`/`cmed`/`cmax` are the same figure for its 16 permutations; `perMille` is the strand's burden
in parts per thousand of its own control median, floored, reading `n/a` where that median is zero
because a ratio to zero is not a number. A row marked `*` is the constructed control and is not a
medicine.

**Every number in this table counts places a molecule COULD pair. None of them is a cut, an
occupancy, or a clinical event, and none of them says any medicine here is unsafe. A high rank is
not a safety finding; a low rank is not a clearance.**

```
substance                     UNII         len  perf  target                off     cmin     cmed     cmax  rank  perMille   vs-controls
Pivicasiran.1                 8T3L374QA3    23    22  PNPLA3                  0        0       12      104     1         0   inside
Zerlasiran-Sodium.2           C9WT9B9PXP    19    11  LPA,LPAL2             965      991     1554     4089     1       620   BELOW all 16
Zerlasiran.2                  FBX7PTD863    19    11  LPA,LPAL2             965      991     1554     4089     1       620   BELOW all 16
ALTERNATIVE-DEFINITION-for-[Z -             26     6  DMD                     0        0        0        1     1       n/a   inside
Cysteinyl-zotadirsen          FY4SL5AU9C    26     6  DMD                     0        0        0        1     1       n/a   inside
DEMATIRSEN                    51FM0REX6F    25    19  DMD                     0        0        0        0     1       n/a   inside
ELUFORSEN                     V30WFP6S2Y    33    26  CFTR                    0        0        0        0     1       n/a   inside
ELUFORSEN-SODIUM              RIY0DS613M    33    26  CFTR                    0        0        0        0     1       n/a   inside
ETEPLIRSEN                    AIW6036FAS    30    20  DMD                     0        0        0        0     1       n/a   inside
GOLODIRSEN                    033072U4MZ    25    19  DMD                     0        0        0        0     1       n/a   inside
LIXADESIRAN-SODIUM.2          62204K0Y95    25     5  PTGS2                   0        0        0        1     1       n/a   inside
LIXADESIRAN.2                 P3CNL1GL6K    25     5  PTGS2                   0        0        0        1     1       n/a   inside
LUFEPIRSEN                    OKA0O253JZ    30     9  GJA1,GJA1P1             0        0        0        0     1       n/a   inside
Pixofisiran-sodium.1          8QFS4BAH6H    25     1  CCDC97                  0        0        0        1     1       n/a   inside
Pixofisiran.1                 O5QC3YP0M7    25     1  CCDC97                  0        0        0        1     1       n/a   inside
RADAVIRSEN                    9P30PF804H    30    20  DMD                     0        0        0        0     1       n/a   inside
Rostudirsen                   3AR55D4G2D    30    20  DMD                     0        0        0        0     1       n/a   inside
VESLETEPLIRSEN                F6U7EZ3N1Q    30    20  DMD                     0        0        0        0     1       n/a   inside
Zotadirsen                    K4T33W5J4B    26     6  DMD                     0        0        0        1     1       n/a   inside
DYN-101                       NZL8REY4K6    16     1  DNM2                54302    47330    80103   142374     2       677   inside
DYN-101-FREE-ACID             6470267545    16     1  DNM2                54302    47330    80103   142374     2       677   inside
ZILGANERSEN                   AXQ9493NT2    20     2  GFAP                  324      141      787     1355     3       411   inside
ZILGANERSEN-SODIUM            37YVE86ZYS    20     2  GFAP                  324      141      787     1355     3       411   inside
FAZIRSIRAN-SODIUM.2           3LN5C15FP2    21    60  SERPINA1               57       15      114      432     5       500   inside
FAZIRSIRAN.2                  V20IVC0OGQ    21    60  SERPINA1               57       15      114      432     5       500   inside
FRENLOSIRSEN                  J2Y9QT3BWL    16     5  IRF4                38113    25098    49006    74818     5       777   inside
FRENLOSIRSEN-SODIUM           J2MMX1VR5I    16     5  IRF4                38113    25098    49006    74818     5       777   inside
GTI-2501                      G9AU73Z0Y0    20    10  RRM1                  146       26      332      705     6       439   inside
Tonlamarsen                   W6YJ85G6YG    16    18  AGT                 36181    16842    50816   101227     7       712   inside
Tonlamarsen-Sodium            28GMY2R77H    16    18  AGT                 36181    16842    50816   101227     7       712   inside
* SYNTHETIC-ORDINARY-20MER    -             20     2  DDX11L16              374       50      444     2138     7       842   inside
EVAZARSEN-SODIUM              W3077QR2KG    20    18  AGT                   273       47      297      970     7       919   inside
Evazarsen                     P048YHG804    20    18  AGT                   273       47      297      970     7       919   inside
Onvuzosiran-sodium.2          T4XC2DH9BM    23    20  ENSG00000290316         2        0        3       34     8       666   inside
Onvuzosiran.2                 MC7ZD4X9KB    23    20  ENSG00000290316         2        0        3       34     8       666   inside
LSP-GR3                       DAGM66PSEW    20     3  GRIA1                 282       51      333     1199     8       846   inside
TRABEDERSEN                   98OYR854NY    18     4  TGFB2                4231     1425     4901    17988     8       863   inside
TRABEDERSEN-SODIUM            Q037WFO97F    18     4  TGFB2                4231     1425     4901    17988     8       863   inside
INCLISIRAN-SODIUM.2           UPC6BTX7PY    23    15  PCSK9                  51        6       56      137     8       910   inside
INCLISIRAN.2                  UOW2C71PG5    23    15  PCSK9                  51        6       56      137     8       910   inside
OLPASIRAN.2                   8M4GC1EOB4    21     4  LPA                    71        8       76      276     9       934   inside
OBLIMERSEN                    85J5ZP6YSL    18     8  BCL2                 5616     2883     5897    19064     9       952   inside
OBLIMERSEN-SODIUM             SH55B0RQ9K    18     8  BCL2                 5616     2883     5897    19064     9       952   inside
Nucresiran.1                  MCT9H26JQY    23    16  TTR                    13        0       13       92     9      1000   inside
AR-177                        E3YZ3E0CZ6    17     3  TRPA1               66369    47372    66321   144387    10      1000   inside
AR-177-FREE-ACID              RR07N525H5    17     3  TRPA1               66369    47372    66321   144387    10      1000   inside
PELACARSEN                    LSO9H7UZ90    20     3  LPA                   664      249      662     2348    10      1003   inside
PELACARSEN-SODIUM             D1J27662O8    20     3  LPA                   664      249      662     2348    10      1003   inside
LADEMIRSEN                    KKQ6AQN9LH    19    36  MIR21,VMP1           1707      519     1587     4290    10      1075   inside
LADEMIRSEN-SODIUM             UWG3VFQ5CQ    19    36  MIR21,VMP1           1707      519     1587     4290    10      1075   inside
BALIFORSEN                    DR9CF3915M    16    68  DMPK                36829    13294    33250    99777    10      1107   inside
BALIFORSEN-SODIUM             JAC5IJI520    16    68  DMPK                36829    13294    33250    99777    10      1107   inside
Ultevursen                    94AC8YWE3I    21     4  USH2A                 197       51      186      310    11      1059   inside
VUPANORSEN                    A7YG62NHZ6    20    22  ANGPTL3               328       68      287      900    11      1142   inside
VUPANORSEN-SODIUM             X70RY8Q6LI    20    22  ANGPTL3               328       68      287      900    11      1142   inside
ISIS-333611                   5QY760I44W    20    22  SOD1                  818      158      694     1455    11      1178   inside
GATAPARSEN                    895O8QKF18    18    11  BIRC5                9938     4449     7867    60741    11      1263   inside
GATAPARSEN-SODIUM             3KY0EUQ36S    18    11  BIRC5                9938     4449     7867    60741    11      1263   inside
Fesomersen                    0CF4C9C787    20    39  F11                   401       60      276      732    11      1452   inside
Fesomersen-Sodium             D8IRN5V2N6    20    39  F11                   401       60      276      732    11      1452   inside
ISIS-5132                     48IAF3FDP3    20    84  RAF1                  524      160      328     2455    11      1597   inside
Zorevunersen                  U4YV46D2DT    18     1  SCN1A                5364     2450     5057     7510    12      1060   inside
Zorevunersen-Sodium           XBZ2D4R7RF    18     1  SCN1A                5364     2450     5057     7510    12      1060   inside
CEPADACURSEN                  UGH88FK62E    16    15  PCSK9               82329    26476    70922   110729    12      1160   inside
CEPADACURSEN-SODIUM           H31ZZO36P5    16    15  PCSK9               82329    26476    70922   110729    12      1160   inside
GTI-2040                      5WY0FWR2CF    20    19  RRM2,RRM2P2           335       39      265      592    12      1264   inside
Vortosiran.2                  K4A9V4HK29    19     1  F11-AS1              1540      650     1190     3354    12      1294   inside
APATORSEN                     IFJ6X26JW6    20    21  ENSG00000295652       738      232      557     2087    12      1324   inside
APATORSEN-SODIUM              3N4G7RE66Y    20    21  ENSG00000295652       738      232      557     2087    12      1324   inside
DANVATIRSEN                   31N550RD05    16   108  STAT3               58725    11005    42059   101621    13      1396   inside
DANVATIRSEN-SODIUM            S6A2UYH57V    16   108  STAT3               58725    11005    42059   101621    13      1396   inside
ISIS-2503                     I444I66XWH    20    34  HRAS                  758      157      541     1128    13      1401   inside
Sefaxersen                    T87K47QVF3    20    90  CFB                  1272      407      864     3744    13      1472   inside
Sefaxersen-Sodium             37KI8XF3IH    20    90  CFB                  1272      407      864     3744    13      1472   inside
TOMINERSEN                    7QI41X9QWC    20    10  HTT                   685       86      386     1740    13      1774   inside
TOMINERSEN-SODIUM             5EO3CIJ3H7    20    10  HTT                   685       86      386     1740    13      1774   inside
Surbisiran-sodium.1           5P48P9MZ7W    23    69  CTNNB1                 21        0        9       90    13      2333   inside
Surbisiran.1                  52DE7VG9RG    23    69  CTNNB1                 21        0        9       90    13      2333   inside
TEPRASIRAN-SODIUM.2           ME0IRL7KDY    19    36  TP53                 2460      512     1998     4194    14      1231   inside
TEPRASIRAN.1                  O03W5S19PJ    19    36  TP53                 2460      512     1998     4194    14      1231   inside
ALTERNATIVE-DEFINITION-for-[A -             20     2  ITGA4                2066      421     1306     2785    14      1581   inside
Mulnitorsen                   0DYR6BJ4AG    18     1  ENSG00000243655     10450     2316     6121    13609    14      1707   inside
Mulnitorsen-sodium            T7OK5U7J41    18     1  ENSG00000243655     10450     2316     6121    13609    14      1707   inside
Renadirsen                    4RW6WRD7SW    18    20  DMD                 10320     1576     5737    20987    14      1798   inside
Renadirsen-sodium             H5MKY4U4D5    18    20  DMD                 10320     1576     5737    20987    14      1798   inside
Cibrigirsen                   3GMW696ZDY    18     3  IGF1R                8531     1788     4389    14522    14      1943   inside
Basivarsen-lysine             2LVD3H594X    16    59  DMPK                84248    25723    50670   104462    15      1662   inside
Apazunersen                   ABG25J5B9G    18    31  SNHG14               8556      960     4773     9177    15      1792   inside
Apazunersen-Sodium            B5PZX5263H    18    31  SNHG14               8556      960     4773     9177    15      1792   inside
MIPOMERSEN                    9GJ8S4GU0M    20     7  APOB                 1128      153      623     5514    15      1810   inside
MIPOMERSEN-SODIUM             18EAY4870E    20     7  APOB                 1128      153      623     5514    15      1810   inside
Dimovarsen                    R992QCR8LX    16     1  MIR132              65463    14632    33417    72499    15      1958   inside
Dimovarsen-sodium             ZLL6RQ8PJ8    16     1  MIR132              65463    14632    33417    72499    15      1958   inside
COBITOLIMOD                   328101264R    19    26  RELA                 2670      166      979     8258    15      2727   inside
COBITOLIMOD-SODIUM            WWI522K8NY    19    26  RELA                 2670      166      979     8258    15      2727   inside
LUMASIRAN-SODIUM.2            67P6XH37HD    23    12  HAO1                   79        0       21      217    15      3761   inside
LUMASIRAN.2                   RZT8C352O1    23    12  HAO1                   79        0       21      217    15      3761   inside
ALN-3133.2                    5SZR36WXJ8    23    24  VEGFA                  31        0        5       51    15      6200   inside
ATU-027.2                     IFJ2SAK127    23    14  PKN3                   24        0        0       41    15       n/a   inside
TEMAVIRSEN                    KK8BAN51PF    19     5  MIR122,MIR122HG      2894      482     1809     4008    16      1599   inside
TEMAVIRSEN-SODIUM             KBG15GFL2Z    19     5  MIR122,MIR122HG      2894      482     1809     4008    16      1599   inside
ISIS-104838                   8BLG99WDHS    20     9  TNF                   809       59      442     1168    16      1830   inside
EPLONTERSEN                   0GRZ0F5XJ6    20    16  TTR                   799      120      393      958    16      2033   inside
EPLONTERSEN-SODIUM            WSP2DHR2BD    20    16  TTR                   799      120      393      958    16      2033   inside
INOTERSEN                     0IEO0F56LV    20    16  TTR                   799      120      393      958    16      2033   inside
INOTERSEN-SODIUM              950736UC77    20    16  TTR                   799      120      393      958    16      2033   inside
CENERSEN                      K6KJ8AZ05F    20    34  TP53                 7324     1689     3334     8217    16      2196   inside
CENERSEN-SODIUM               CI002S7WH8    20    34  TP53                 7324     1689     3334     8217    16      2196   inside
ATESIDORSEN                   015582E098    20    42  GHR                  1454      191      653     1460    16      2226   inside
ATESIDORSEN-SODIUM            F3H59ON671    20    42  GHR                  1454      191      653     1460    16      2226   inside
Nivudirsen                    34LVJ6J2YV    18    20  DMD                  5816      942     2510     6209    16      2317   inside
Elsunersen                    Y7F46E73CU    20    16  SCN2A                1607      163      650     1857    16      2472   inside
Elsunersen-sodium             646C2NRN3Y    20    16  SCN2A                1607      163      650     1857    16      2472   inside
Salanersen                    PTC9GTD4E7    18     9  SMN1,SMN2           10094     1307     3998    12209    16      2524   inside
Salanersen-sodium             ZMD5T5JL27    18     9  SMN1,SMN2           10094     1307     3998    12209    16      2524   inside
VEGLIN-3                      HUT057OOE6    21    24  VEGFA                 267       23      105      336    16      2542   inside
TOFERSEN                      2NU6F9601K    20    24  SOD1                 1291       94      488     1427    16      2645   inside
TOFERSEN-SODIUM               5YL205692C    20    24  SOD1                 1291       94      488     1427    16      2645   inside
Ulefnersen                    TND56EA1LE    20     1  FUS                  1049      220      393     1513    16      2669   inside
Ulefnersen-Sodium             EOL499F0PD    20     1  FUS                  1049      220      393     1513    16      2669   inside
PF-655-free-acid.1            CA2Z9MMW44    19     1  DDIT4-AS1            2894      239      907     3395    16      3190   inside
DONIDALORSEN                  ZD4D8M32TL    20    21  ENSG00000290316       876      132      272      936    16      3220   inside
DONIDALORSEN-SODIUM           Y30VEG5PH1    20    21  ENSG00000290316       876      132      272      936    16      3220   inside
RIMIGORSEN                    U93T57CW3M    20     6  DMD                  1236       12      320     1432    16      3862   inside
BEVASIRANIB-SODIUM.2          II3PQ3910V    21    24  VEGFA                 677       36      103      756    16      6572   inside
BEVASIRANIB.2                 DGN36694W4    21    24  VEGFA                 677       36      103      756    16      6572   inside
BAMOSIRAN.2                   C8Q2RMU41O    21     1  ADRB2                 360        2       41      454    16      8780   inside
FITUSIRAN-SODIUM.2            A2PQ8BS44A    23    19  SERPINC1               96        0        9      120    16     10666   inside
FITUSIRAN.1                   SV9W47ZLE1    23    19  SERPINC1               96        0        9      120    16     10666   inside
VARODARSEN                    IU91PBD829    25    20  DMD                     2        0        0        2    16       n/a   inside
MONGERSEN                     O1VIU3R1NE    21     6  SMAD7                 837      260      556      814    17      1505   ABOVE all 16
MONGERSEN-SODIUM              Z894KE4P3E    21     6  SMAD7                 837      260      556      814    17      1505   ABOVE all 16
PREXIGEBERSEN                 8W1O4Y961B    18    29  GRB2                 7195     1711     4639     7032    17      1550   ABOVE all 16
PREXIGEBERSEN-SODIUM          1P6F634GJN    18    29  GRB2                 7195     1711     4639     7032    17      1550   ABOVE all 16
LEXANERSEN                    AMW2VPZ3XD    20     6  HTT                  1374       73      513      936    17      2678   ABOVE all 16
LEXANERSEN-SODIUM             RV6BTB6SX2    20     6  HTT                  1374       73      513      936    17      2678   ABOVE all 16
Marpinersen                   JZ0VQQ1YLD    20    80  ATXN2                2376      268      874     2273    17      2718   ABOVE all 16
SEPOFARSEN                    7CAZ46X8EL    17    11  CTNNA1,ENSG0000     33862     3095    12191    27273    17      2777   ABOVE all 16
SEPOFARSEN-SODIUM             EW9I3PJC3R    17    11  CTNNA1,ENSG0000     33862     3095    12191    27273    17      2777   ABOVE all 16
ALICAFORSEN                   J8435V445B    20     8  ICAM1                 995       61      332      834    17      2996   ABOVE all 16
ALICAFORSEN-SODIUM            4TWN6SZB8W    20     8  ICAM1                 995       61      332      834    17      2996   ABOVE all 16
ISIS-463588                   YJ4APB5MQC    20    69  FGFR4                2236      209      733     2106    17      3050   ABOVE all 16
Divesiran.1                   6WZ4756CFE    19    40  TMPRSS6              6039     1041     1919     4869    17      3146   ABOVE all 16
OLEZARSEN                     S3RS2SA30L    20    38  APOC3                2768      379      769     1865    17      3599   ABOVE all 16
OLEZARSEN-SODIUM              NSY2BY6PSB    20    38  APOC3                2768      379      769     1865    17      3599   ABOVE all 16
VOLANESORSEN                  2O4BE0K238    20    38  APOC3                2768      379      769     1865    17      3599   ABOVE all 16
VOLANESORSEN-SODIUM           6JON30SLDT    20    38  APOC3                2768      379      769     1865    17      3599   ABOVE all 16
COSDOSIRAN.2                  88SN5KG5CH    19    10  CASP2                4112      424     1134     3070    17      3626   ABOVE all 16
NULABEGLOGENE-AUTOGEDTEMCEL-S AAC95PP873    20    18  HBB                  1501       36      410     1123    17      3660   ABOVE all 16
VILTOLARSEN                   SXA7YP6EKX    21    19  DMD                   298       18       80      188    17      3725   ABOVE all 16
DRISAPERSEN                   73D586DAMF    20    20  DMD                  1895       73      474     1258    17      3997   ABOVE all 16
DRISAPERSEN-SODIUM            SDA7197G7Q    20    20  DMD                  1895       73      474     1258    17      3997   ABOVE all 16
SUVODIRSEN                    IBX8A21EH6    20    20  DMD                  1895       73      474     1258    17      3997   ABOVE all 16
SUVODIRSEN-SODIUM             P9Z955DK1E    20    20  DMD                  1895       73      474     1258    17      3997   ABOVE all 16
SAPABLURSEN                   DXS4HJC32N    20    42  TMPRSS6              1372       57      327      716    17      4195   ABOVE all 16
SAPABLURSEN-SODIUM            6BGP5P5P2C    20    42  TMPRSS6              1372       57      327      716    17      4195   ABOVE all 16
TOP-1731                      78OY93506O    21    23  PDE7A                 320        3       68      287    17      4705   ABOVE all 16
TOP-1731-SODIUM               MPO30R855B    21    23  PDE7A                 320        3       68      287    17      4705   ABOVE all 16
Tivanisiran-Sodium.2          PX4Q8LA7G6    19    14  ENSG00000262304      6437      678     1322     2890    17      4869   ABOVE all 16
Tivanisiran.2                 2H47U2SBVO    19    14  ENSG00000262304      6437      678     1322     2890    17      4869   ABOVE all 16
PF-655-free-acid.2            CA2Z9MMW44    19     8  DDIT4                4767      167      883     1923    17      5398   ABOVE all 16
MG-98-SODIUM                  WY6BRA7LVZ    20    40  DNMT1                1741       72      254     1290    17      6854   ABOVE all 16
ARCHEXIN                      4TEW51C830    20   121  AKT1                 2955      123      360     1978    17      8208   ABOVE all 16
CUSTIRSEN                     L26E95NLRK    21    92  CLU                  1675       11       84      196    17     19940   ABOVE all 16
CUSTIRSEN-SODIUM              ILE26V76EB    21    92  CLU                  1675       11       84      196    17     19940   ABOVE all 16
REVUSIRAN.2                   ZE6EHM8Z3A    23    16  TTR                   173        0        6       42    17     28833   ABOVE all 16
VUTRISIRAN-SODIUM.2           28O0WP6Z1P    23    16  TTR                   173        0        6       42    17     28833   ABOVE all 16
VUTRISIRAN.2                  GB4I2JI8UI    23    16  TTR                   173        0        6       42    17     28833   ABOVE all 16
ABETIMUS-SODIUM.1             F5Y7739G6U    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS-SODIUM.3             F5Y7739G6U    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS-SODIUM.7             F5Y7739G6U    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS-SODIUM.8             F5Y7739G6U    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS.1                    P3UVQ22SHK    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS.6                    P3UVQ22SHK    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS.7                    P3UVQ22SHK    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS.8                    P3UVQ22SHK    20 45411  ABCC4,ABCG8+113     59798      906     1404     2391    17     42591   ABOVE all 16
ABETIMUS-SODIUM.2             F5Y7739G6U    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS-SODIUM.4             F5Y7739G6U    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS-SODIUM.5             F5Y7739G6U    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS-SODIUM.6             F5Y7739G6U    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS.2                    P3UVQ22SHK    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS.3                    P3UVQ22SHK    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS.4                    P3UVQ22SHK    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
ABETIMUS.5                    P3UVQ22SHK    20 47404  AAK1,ABCB7+1342    100934     1152     1971     2544    17     51209   ABOVE all 16
VO-659-free-acid              59SHF443XA    21  7142  AFF3,AGO1+139       72775        3      250      538    17    291100   ABOVE all 16
DIDC-OLIGONUCLEOTIDE          UKO9UZ8TJO    26 28981  ABCB7,ABCC6+982     44332        0        5       74    17   8866400   ABOVE all 16
Pixofisiran-sodium.2          8QFS4BAH6H    25    16  TGFB1                  25        0        0        0    17       n/a   ABOVE all 16
Pixofisiran.2                 O5QC3YP0M7    25    16  TGFB1                  25        0        0        0    17       n/a   ABOVE all 16
```

## Every excluded strand, named

An excluded strand is **never** a clean strand. All 285 are listed so that no reader can mistake a
strand the instrument declined to screen for one it screened and found quiet. `REFUSED` means no
perfect complement was found anywhere in this transcriptome; `NOT_KNOWN` means the strand is short
enough that a perfect complement is expected by chance, so finding one would prove nothing.

```
substance                     UNII         len  perfect  disposition
1018-ISS                      25DT549L0G    22        0  REFUSED
1018-ISS-UNCOSASODIUM         H0E71D85ZS    22        0  REFUSED
AFOVIRSEN                     378RL020QM    20        0  REFUSED
AFOVIRSEN-SODIUM              7EL4K2K27P    20        0  REFUSED
AGANIRSEN                     0N3FY8225K    25        0  REFUSED
AGATOLIMOD                    5V336PV3HG    24        0  REFUSED
AGATOLIMOD-SODIUM             I4Z5C8FM6H    24        0  REFUSED
ALN-12115.1                   CA61B49DVP    21        0  REFUSED
ALN-12115.2                   CA61B49DVP    21        0  REFUSED
ALN-3133.1                    5SZR36WXJ8    21        0  REFUSED
ALTERNATIVE-DEFINITION-for-[T -             19        0  REFUSED
AMLIVIRSEN                    UU75G79NK3    20        0  REFUSED
ANIVAMERSEN                   4OXU6KPQ3R    15        0  NOT_KNOWN  (4^15 does not exceed the window count — a perfect complement here is expected by chance)
ANIVAMERSEN-SODIUM            86I7LRP1X2    15        0  NOT_KNOWN  (4^15 does not exceed the window count — a perfect complement here is expected by chance)
APRINOCARSEN                  FMT95051CQ    26        0  REFUSED
APRINOCARSEN-SODIUM           1U68ZWZ6OX    26        0  REFUSED
ARC-19499                     0493WH50VT    33        0  REFUSED
AS-1411                       Z03K553649    26        0  REFUSED
ASVASIRAN.1                   73X0VEC10T    21        0  REFUSED
ASVASIRAN.2                   73X0VEC10T    21        0  REFUSED
ASVASIRAN-SODIUM.1            XP1509VT0P    21        0  REFUSED
ASVASIRAN-SODIUM.2            XP1509VT0P    21        0  REFUSED
ATU-027.1                     IFJ2SAK127    23        0  REFUSED
AVI-7537                      0P93LDFNTU    19        0  REFUSED
Agazisiran.1                  RHG8LAD9CP    23        0  REFUSED
Agazisiran.2                  RHG8LAD9CP    22        0  REFUSED
Agazisiran-sodium.1           U8D7GM7K2H    23        0  REFUSED
Agazisiran-sodium.2           U8D7GM7K2H    22        0  REFUSED
Avacincaptad-Pegol            TT0V5JLG5B    39        0  REFUSED
Avacincaptad-Pegol-Sodium     K86ENL12I5    39        0  REFUSED
BAMOSIRAN.1                   C8Q2RMU41O    21        0  REFUSED
BAZLITORAN                    2U46M95B5M    18        0  REFUSED
BAZLITORAN-SODIUM             1NLR4WAG4U    18        0  REFUSED
BECLANORSEN                   ZV9069GJO5    16        0  REFUSED
BECLANORSEN-SODIUM            WU3MSE7RRA    16        0  REFUSED
BELCESIRAN.1                  9ET5DMZ3AW    36        0  REFUSED
BELCESIRAN.2                  9ET5DMZ3AW    22        0  REFUSED
BEPIROVIRSEN                  Z87O6SM01N    20        0  REFUSED
BEPIROVIRSEN-SODIUM           XCC829VFT7    20        0  REFUSED
BEVASIRANIB.1                 DGN36694W4    21        0  REFUSED
BEVASIRANIB-SODIUM.1          II3PQ3910V    21        0  REFUSED
BRIVOLIGIDE.1                 O32A9ET2M7    23        0  REFUSED
BRIVOLIGIDE.2                 O32A9ET2M7    23        0  REFUSED
BRIVOLIGIDE-SODIUM.1          574AR4D1KJ    23        0  REFUSED
BRIVOLIGIDE-SODIUM.2          574AR4D1KJ    23        0  REFUSED
Bezeparsen                    CP66E80XXT    16        0  REFUSED
Brezosiran.1                  BY4G2GL2SQ    23        0  REFUSED
Brezosiran.2                  BY4G2GL2SQ    21        0  REFUSED
Brogidirsen                   4KM8P975UM    24        0  REFUSED
CASIMERSEN                    X8UHF7SX0R    22        0  REFUSED
CAVROTOLIMOD                  2Z5JOV1PPN    24        0  REFUSED
CAVROTOLIMOD-SODIUM           Y50W8NUZ1O    24        0  REFUSED
CEMDISIRAN.1                  S66Z65E10T    25        0  REFUSED
CEMDISIRAN.2                  S66Z65E10T    21        0  REFUSED
CEMDISIRAN-SODIUM.1           X0DZ4POQ4K    25        0  REFUSED
CEMDISIRAN-SODIUM.2           X0DZ4POQ4K    21        0  REFUSED
CIMDELIRSEN-SODIUM-ACTIVE-MET ZEQ8SWG4AT    20        0  REFUSED
COBOMARSEN-SODIUM             27193E2Y44    14        6  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
COFIRASERSEN                  XV92IM2BG0    16        0  REFUSED
COFIRASERSEN-SODIUM           OWX7ZO8DD9    16        0  REFUSED
COSDOSIRAN.1                  88SN5KG5CH    19        0  REFUSED
CPG-8954                      W01G2C1BCF    21        0  REFUSED
CUPABIMOD.1                   VK4VG6QQ0G    20        0  REFUSED
CUPABIMOD.2                   VK4VG6QQ0G    20        0  REFUSED
CUPABIMOD-SODIUM.1            GFN65YRU5H    20        0  REFUSED
CUPABIMOD-SODIUM.2            GFN65YRU5H    20        0  REFUSED
Cadapersen                    M9A6K387HU    19        0  REFUSED
Cadapersen-Sodium             UM5WB2RX5N    19        0  REFUSED
Cevolisiran.1                 RW7FDT4WR6    36        0  REFUSED
Cevolisiran.2                 RW7FDT4WR6    22        0  REFUSED
Cimdelirsen                   F593G1C1YO    20        0  REFUSED
Cimdelirsen-Sodium            1FN0H304ZQ    20        0  REFUSED
Cysteinyl-etedesiran.1        LHM2P6CH9N    21        0  REFUSED
Cysteinyl-etedesiran.2        LHM2P6CH9N    19        0  REFUSED
DAPLUSIRAN.1                  HP2ZTB8W0F    21        0  REFUSED
DAPLUSIRAN.2                  HP2ZTB8W0F    21        0  REFUSED
DAPLUSIRAN-SODIUM.1           HUF0M27ZUE    21        0  REFUSED
DAPLUSIRAN-SODIUM.2           HUF0M27ZUE    21        0  REFUSED
Diranersen                    96J3L33PWD    18        0  REFUSED
Divesiran.2                   6WZ4756CFE    19        0  REFUSED
EDIFOLIGIDE.1                 4UG613F036    14        2  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
EDIFOLIGIDE.2                 4UG613F036    14        0  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
EDIFOLIGIDE-SODIUM.1          8TW510F64S    14        2  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
EDIFOLIGIDE-SODIUM.2          8TW510F64S    14        0  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
EGAPTIVON-PEGOL               DT0445S65M    40        0  REFUSED
EIF-4E-ASO                    29B884400A    20        0  REFUSED
EMAPTICAP-PEGOL               7X623I7CIY    40        0  REFUSED
ETIDALIGIDE.1                 VHB1T5I5S1    32        0  REFUSED
ETIDALIGIDE.2                 VHB1T5I5S1    32        0  REFUSED
Edutirsen                     OA5A10RU76    16        0  REFUSED
Eldocasiran.1                 668URB6QJV    22        0  REFUSED
Eldocasiran.2                 668URB6QJV    22        0  REFUSED
Elebsiran.1                   W982Y6N4X7    21        0  REFUSED
Elebsiran.2                   W982Y6N4X7    19        0  REFUSED
Elebsiran-sodium.1            GM9T93L85E    21        0  REFUSED
Elebsiran-sodium.2            GM9T93L85E    19        0  REFUSED
Erisonersen                   279R3CQ7DY    20        0  REFUSED
Erisonersen-Sodium            P3L77BNC89    20        0  REFUSED
Etedesiran.1                  S2VA5MZF48    21        0  REFUSED
Etedesiran.2                  S2VA5MZF48    19        0  REFUSED
FAZIRSIRAN.1                  V20IVC0OGQ    21        0  REFUSED
FAZIRSIRAN-SODIUM.1           3LN5C15FP2    21        0  REFUSED
FITUSIRAN.2                   SV9W47ZLE1    21        0  REFUSED
FITUSIRAN-SODIUM.1            A2PQ8BS44A    21        0  REFUSED
FOMIVIRSEN                    QX5LK7YCHV    21        0  REFUSED
FOMIVIRSEN-SODIUM             3Z6W3S36X5    21        0  REFUSED
Farabursen                    J7AP97D44Q     9     9299  NOT_KNOWN  (4^9 does not exceed the window count — a perfect complement here is expected by chance)
Farabursen-Sodium             AW823VA36X     9     9299  NOT_KNOWN  (4^9 does not exceed the window count — a perfect complement here is expected by chance)
GIVOSIRAN-SODIUM.1            5XE21E41RT    23        0  REFUSED
GIVOSIRAN-SODIUM.2            5XE21E41RT    21        0  REFUSED
GNKG-168                      JK03C8HWHK    21        0  REFUSED
GNKG-168-FREE-ACID            3IT29TIS1T    21        0  REFUSED
GPI-2A                        QN4R1036VD    20        0  REFUSED
Gatuzosiran.1                 K5P487RKV3    21        0  REFUSED
Gatuzosiran.2                 K5P487RKV3    21        0  REFUSED
Givosiran.1                   ROV204583W    23        0  REFUSED
Givosiran.2                   ROV204583W    21        0  REFUSED
Glutamyl-zoratolimod          P6HAB4JR9K    14        0  NOT_KNOWN  (4^14 does not exceed the window count — a perfect complement here is expected by chance)
HUMAN-ADENOVIRUS-C-SEROTYPE-5 UYM04L6TFH    24        0  REFUSED
HUMAN-MICRO-RNA-17            EQ1EHB70FX    23        0  REFUSED
Human-miR-34a.1               R2P287DL52    22        0  REFUSED
Human-miR-34a.2               R2P287DL52    22        0  REFUSED
IMT-504                       8A805B1IH6    24        0  REFUSED
INCLISIRAN.1                  UOW2C71PG5    21        0  REFUSED
INCLISIRAN-SODIUM.1           UPC6BTX7PY    21        0  REFUSED
ISIS-1082                     89Y1H4F8WK    21        0  REFUSED
ISIS-426115                   6C4TX6T1CO    20        0  REFUSED
ISIS-449884                   WX6O5D3SDD    17        0  REFUSED
ISIS-449884-SODIUM            9D7T2RXG5X    17        0  REFUSED
Imdusiran.1                   256UZ34AF2    22        0  REFUSED
Imdusiran.2                   256UZ34AF2    17        0  REFUSED
Imdusiran-Sodium.1            HX4CRZ94FC    22        0  REFUSED
Imdusiran-Sodium.2            HX4CRZ94FC    17        0  REFUSED
LEXAPTEPID-PEGOL              CTL75X0V60    44        0  REFUSED
LITENIMOD                     303159CVH9    26        0  REFUSED
LIXADESIRAN.1                 P3CNL1GL6K    25        0  REFUSED
LIXADESIRAN-SODIUM.1          62204K0Y95    25        0  REFUSED
LUMASIRAN.1                   RZT8C352O1    21        0  REFUSED
LUMASIRAN-SODIUM.1            67P6XH37HD    21        0  REFUSED
Lefelsiran.1                  3RJ6WVX57J    36        0  REFUSED
Lefelsiran.2                  3RJ6WVX57J    22        0  REFUSED
Lefelsiran-Sodium.1           YU6F4W95PG    36        0  REFUSED
Lefelsiran-Sodium.2           YU6F4W95PG    22        0  REFUSED
Lepodisiran.1                 X4BE7S8PN9    36        0  REFUSED
Lepodisiran.2                 X4BE7S8PN9    22        0  REFUSED
Lepodisiran-Sodium.1          7DR6F86F5U    36        0  REFUSED
Lepodisiran-Sodium.2          7DR6F86F5U    22        0  REFUSED
Lexosiran.1                   3UHY5455YT    21        0  REFUSED
Lexosiran.2                   3UHY5455YT    21        0  REFUSED
Lexosiran-sodium.1            2U2S64NVM4    21        0  REFUSED
Lexosiran-sodium.2            2U2S64NVM4    21        0  REFUSED
MIRAVIRSEN                    Q083AJW7VS    15        5  NOT_KNOWN  (4^15 does not exceed the window count — a perfect complement here is expected by chance)
MIRAVIRSEN-SODIUM             9ER39U6GCI    15        5  NOT_KNOWN  (4^15 does not exceed the window count — a perfect complement here is expected by chance)
MONARSEN                      4TT3V55XYT    20        0  REFUSED
MONARSEN-SODIUM               23MZ977QUX    20        0  REFUSED
MOVRONERSEN                   7RC7D4E8TD    20        0  REFUSED
Mivelsiran.1                  39CFL75KXH    23        0  REFUSED
Mivelsiran.2                  39CFL75KXH    21        0  REFUSED
Mivelsiran-Sodium.1           N85Z572APC    23        0  REFUSED
Mivelsiran-Sodium.2           N85Z572APC    21        0  REFUSED
NEDOSIRAN.1                   13U9R5J3WL    22        0  REFUSED
NEDOSIRAN.2                   13U9R5J3WL    36        0  REFUSED
NEDOSIRAN-SODIUM.1            EGR9KYM536    22        0  REFUSED
NEDOSIRAN-SODIUM.2            EGR9KYM536    36        0  REFUSED
NUSINERSEN                    5Z9SP3X666    18        0  REFUSED
NUSINERSEN-SODIUM             4CHB7QQU1Q    18        0  REFUSED
Nelitolimod                   H5RNU52ZKK    30        0  REFUSED
Nelitolimod-Sodium            NK22XIK2DP    30        0  REFUSED
Nucresiran.2                  MCT9H26JQY    21        0  REFUSED
OBEVERSEN                     BX8TS73ATE    20        0  REFUSED
OBEVERSEN-SODIUM              V7THR3L5GC    20        0  REFUSED
OLAPTESED-PEGOL               MTM792B442    45        0  REFUSED
OLPASIRAN.1                   8M4GC1EOB4    21        0  REFUSED
Obudanersen                   M9NPL5PYM6    20        0  REFUSED
Obudanersen-Sodium            ZXU8PM7Z5K    20        0  REFUSED
Onvuzosiran.1                 MC7ZD4X9KB    22        0  REFUSED
Onvuzosiran-sodium.1          T4XC2DH9BM    22        0  REFUSED
Opemalirsen                   SVT2GC4GOI    16        0  REFUSED
Opemalirsen-sodium            9PXX7147R2    16        0  REFUSED
Ozisiran.1                    K699R35T33    21        0  REFUSED
Ozisiran.2                    K699R35T33    19        0  REFUSED
PATISIRAN.1                   50FKX8CB2Y    21        0  REFUSED
PATISIRAN.2                   50FKX8CB2Y    21        0  REFUSED
PATISIRAN-SODIUM.1            WO0YM16LKG    21        0  REFUSED
PATISIRAN-SODIUM.2            WO0YM16LKG    21        0  REFUSED
PEGAPTANIB                    2H1PA8H1EN    28        0  REFUSED
PEGAPTANIB-SODIUM             3HP012Q0FH    28        0  REFUSED
PEGNIVACOGIN                  AYC3D1NPYB    31        0  REFUSED
PEGNIVACOGIN-SODIUM           Z219A1184Z    31        0  REFUSED
PUL-042-COMPONENT-ODN         ZQ12P627ZV    25        0  REFUSED
Peclacabtagene-geleucel-B2M-t FJ27AXN4HM    40        0  REFUSED
Peclacabtagene-geleucel-PDCD1 EVN3GQ2W9C    40        0  REFUSED
Peclacabtagene-geleucel-TRAC- HPQ9VN6BRV    40        0  REFUSED
Pegpleranib                   VER541H6NK    30        0  REFUSED
Pegpleranib-Sodium            DD50D2QKH1    30        0  REFUSED
Pexamsiran.1                  7K2MZ3YU7G    23        0  REFUSED
Pexamsiran.2                  7K2MZ3YU7G    21        0  REFUSED
Pexamsiran-sodium.1           AVF3UT88MC    23        0  REFUSED
Pexamsiran-sodium.2           AVF3UT88MC    21        0  REFUSED
Pivicasiran.2                 8T3L374QA3    21        0  REFUSED
Plozasiran.2                  XG9ARL6P25    21        0  REFUSED
Plozasiran-Sodium.2           U93HYZ4QU8    21        0  REFUSED
REMLARSEN.1                   X2MD0LH19A    25        0  REFUSED
REMLARSEN.2                   X2MD0LH19A    23        0  REFUSED
REVUSIRAN.1                   ZE6EHM8Z3A    21        0  REFUSED
RGLS-4326                     UCH3QQH1C0     9    61496  NOT_KNOWN  (4^9 does not exceed the window count — a perfect complement here is expected by chance)
RGLS-4326-SODIUM              IDA9WEJ1W4     9    61496  NOT_KNOWN  (4^9 does not exceed the window count — a perfect complement here is expected by chance)
ROSOMIDNAR                    2X4LQG2T5U    24        0  REFUSED
ROSOMIDNAR-SODIUM             8NKT6J0QI5    24        0  REFUSED
ROVANERSEN                    7OXK16K08B    20        0  REFUSED
ROVANERSEN-SODIUM             H255GGK3NZ    20        0  REFUSED
RUGONERSEN                    F77TA4U3SP    20        0  REFUSED
RUGONERSEN-SODIUM             0U89WRQ06U    20        0  REFUSED
Rapirosiran.1                 F3NU7CDG3E    23        0  REFUSED
Rapirosiran.2                 F3NU7CDG3E    21        0  REFUSED
Rapirosiran-Sodium.1          NZ52LD879F    23        0  REFUSED
Rapirosiran-Sodium.2          NZ52LD879F    21        0  REFUSED
Rondaptivon                   KLL6FU879T    30        0  REFUSED
Rondaptivon-Pegol             E4U6Y5R3KZ    30        0  REFUSED
Rondaptivon-pegol-sodium      YD6HJ2PE4Q    30        0  REFUSED
Rovunaptabin                  W2M77IR3S2    15        0  NOT_KNOWN  (4^15 does not exceed the window count — a perfect complement here is expected by chance)
SARSI-7                       P3C1DLX8T1    22        0  REFUSED
SIG12D-LODER.1                NNQ0PKZ9EV    21        0  REFUSED
SIG12D-LODER.2                NNQ0PKZ9EV    21        0  REFUSED
Senvesiran.1                  C7FGP2Y3GM    23        0  REFUSED
Senvesiran.2                  C7FGP2Y3GM    21        0  REFUSED
Sitmutolimod                  WQJ84HC7P6    29        0  REFUSED
Small-interfering-RNA-directe YZQ2W5VM8F    21        0  REFUSED
Small-interfering-RNA-directe YZQ2W5VM8F    21        0  REFUSED
Small-interfering-RNA-directe ET4Y6PA5UD    21        0  REFUSED
Small-interfering-RNA-directe ET4Y6PA5UD    21        0  REFUSED
Small-interfering-RNA-directe 9U27BE2XMM    21        0  REFUSED
Small-interfering-RNA-directe 9U27BE2XMM    21        0  REFUSED
Small-interfering-RNA-directe K5PQM53T8Z    21        0  REFUSED
Small-interfering-RNA-directe K5PQM53T8Z    21        0  REFUSED
Solbinsiran.1                 7RRX3XD4VY    36        0  REFUSED
Solbinsiran.2                 7RRX3XD4VY    22        0  REFUSED
Solbinsiran-Sodium.1          K913U54BW7    36        0  REFUSED
Solbinsiran-Sodium.2          K913U54BW7    22        0  REFUSED
Surbisiran.2                  52DE7VG9RG    21        0  REFUSED
Surbisiran-sodium.2           5P48P9MZ7W    21        0  REFUSED
TADNERSEN                     OSO6W71NMN    18        0  REFUSED
TADNERSEN-SODIUM              4GJV2Y7RD9    18        0  REFUSED
TEPRASIRAN.2                  O03W5S19PJ    19        0  REFUSED
TEPRASIRAN-SODIUM.1           ME0IRL7KDY    19        0  REFUSED
TILSOTOLIMOD.1                G287IC9MH3    11        2  NOT_KNOWN  (4^11 does not exceed the window count — a perfect complement here is expected by chance)
TILSOTOLIMOD.2                G287IC9MH3    11        2  NOT_KNOWN  (4^11 does not exceed the window count — a perfect complement here is expected by chance)
TILSOTOLIMOD-SODIUM.1         I6CNU8SY0F    11        2  NOT_KNOWN  (4^11 does not exceed the window count — a perfect complement here is expected by chance)
TILSOTOLIMOD-SODIUM.2         I6CNU8SY0F    11        2  NOT_KNOWN  (4^11 does not exceed the window count — a perfect complement here is expected by chance)
TOMLIGISIRAN.1                35S90A5FLO    21        0  REFUSED
TOMLIGISIRAN.2                35S90A5FLO    21        0  REFUSED
TOMLIGISIRAN-SODIUM.1         33QVW0C7EK    21        0  REFUSED
TOMLIGISIRAN-SODIUM.2         33QVW0C7EK    21        0  REFUSED
TRECOVIRSEN                   9GA4548JGJ    25        0  REFUSED
TRECOVIRSEN-SODIUM            IZS5WP04OR    25        0  REFUSED
Tacadirsen                    5A66T75FEP    19        0  REFUSED
Tivanisiran.1                 2H47U2SBVO    19        0  REFUSED
Tivanisiran-Sodium.1          PX4Q8LA7G6    19        0  REFUSED
Umedaptanib-Pegol             9A7W6PH8PV    37        0  REFUSED
VUTRISIRAN.1                  GB4I2JI8UI    21        0  REFUSED
VUTRISIRAN-SODIUM.1           28O0WP6Z1P    21        0  REFUSED
Vidutolimod                   D68OW5RS98    30        0  REFUSED
Vortosiran.1                  K4A9V4HK29    21        0  REFUSED
XALNESIRAN.1                  5Z657QHG6F    36        0  REFUSED
XALNESIRAN.2                  5Z657QHG6F    22        0  REFUSED
Xalnesiran-Sodium.1           UY95M62TKD    36        0  REFUSED
Xalnesiran-Sodium.2           UY95M62TKD    22        0  REFUSED
ZILEBESIRAN.1                 E422BH4BRK    23        0  REFUSED
ZILEBESIRAN.2                 E422BH4BRK    21        0  REFUSED
ZILEBESIRAN-SODIUM.1          A8P3J9MPQ3    23        0  REFUSED
ZILEBESIRAN-SODIUM.2          A8P3J9MPQ3    21        0  REFUSED
Zerlasiran.1                  FBX7PTD863    19        0  REFUSED
Zerlasiran-Sodium.1           C9WT9B9PXP    19        0  REFUSED
Zifcasiran.1                  5G6HL9K2G4    21        0  REFUSED
Zifcasiran.2                  5G6HL9K2G4    21        0  REFUSED
Zifcasiran-Sodium.1           7FT6J26HG9    21        0  REFUSED
Zifcasiran-Sodium.2           7FT6J26HG9    21        0  REFUSED
Zodasiran.1                   Y72TWM6CAA    21        0  REFUSED
Zodasiran.2                   Y72TWM6CAA    21        0  REFUSED
Zodasiran-Sodium.1            6LG8QHG78H    21        0  REFUSED
Zodasiran-Sodium.2            6LG8QHG78H    21        0  REFUSED
Zotresiran.1                  88X9BPQ5N4    23        0  REFUSED
Zotresiran.2                  88X9BPQ5N4    21        0  REFUSED
miR-200c-3p                   ZR8P5M7HVX    23        0  REFUSED
miR-200c-5p                   2KZ9NJ9XGM    22        0  REFUSED
```

## Completeness, controls, and the seal

The program validates itself in **both directions** before it is allowed to report, and the arm
count is derived from the arms that ran rather than typed. **Ten arms, all passing**:

```
INSTRUMENT CONTROL ARMS (pre-corpus) — 4 arms, count derived from the arms that ran
  [PASS] composition-held-fixed
  [PASS] permutations-deterministic-and-not-identity
  [PASS] packed-scorer-equals-obvious-scorer
  [PASS] scope-classifier-separates-absence-refusal-and-not-known

INSTRUMENT CONTROL ARMS (corpus-dependent) — 6 arms, count derived from the arms that ran
  [PASS] sweep-A-scored-every-window-it-claimed        693550418842 probe-windows
  [PASS] sweep-B-scored-every-window-it-claimed        4688660294903 probe-windows across 3196 probes
  [PASS] two-sweeps-agree-bin-for-bin                  188 strands screened twice; 0 bins disagree
  [PASS] ranking-separates                             16 distinct ranks across 188 strands;
                                                       zilganersen 324 / 787 / 141-1355 / rank 3 of 17
  [PASS] constructed-ordinary-ranks-differently-       constructed ordinary 20-mer rank 7 vs
         identical-ranks-same                          zilganersen rank 3 — they separate; and
                                                       87 of 87 duplicate-sequence pairs produced
                                                       identical rank AND identical burden
  [PASS] on-target-and-off-target-stay-apart           0 of 188 leaked a perfect complement into its
                                                       own off-target count
```

### A second, deliberately naive implementation was written to disagree with the first

The main instrument scores windows from a packed 2-bit rolling register, so one XOR and one popcount
give a mismatch count, with four interleaved histogram copies across many threads. That is fast, and
fast is exactly where an arithmetic error hides. So the headline finding was re-derived by a
**separate program sharing no code with it**: a single-threaded, per-position, bounds-checked loop
over a resident copy of the corpus — the obvious implementation, written to be obviously right rather
than quick. It agrees on **every integer**:

```
                                        main instrument      naive verifier
transcripts parsed                           670670              670670
genes parsed                                   79139               79139
scoreable 19-mer windows                  1468006855          1468006855
zerlasiran perfect complements                    11                  11
zerlasiran measured target                LPA,LPAL2           LPA,LPAL2
off-target windows scored                 1467962113          1467962113
off-target histogram m0..m8   0/0/0/53/912/11186/85870/513479/2468817   identical
OFF-TARGET AT <= 4 MISMATCHES                    965                 965
```

Two implementations disagreeing would have revealed a gap in the law. They do not disagree.

Given no strand table, or no transcriptome on standard input, the program **refuses and prints the
reference figures** rather than sealing — a gate given nothing must not pass. On-target and
off-target are kept apart **structurally**, not by convention: a window inside a strand's measured
target genes cannot reach the off-target histogram at all, for the strand or for any of its
permutations. Conflating them is what makes a working medicine look dangerous.

```
probe-windows scored, sweep A : 693,550,418,842
probe-windows scored, sweep B : 4,688,660,294,903
total probe-windows scored    : 5,382,210,713,745

corpus fingerprint : e8a4711ff3d52ffae59c8c36a3dd6477307e9c4e6562ead6039302a0056c9e98
seal (sha256)      : 251b640330a7e904254aa097f118acb713e6e52f51d8dcb4344d25c18d3a6557
MARKER  REGISTRY_SPECIFICITY_RANKING__ORDER_NOT_COMPOSITION_SETS_THE_BURDEN
```

The seal digests **results only** — never a path, never a timing, never a thread count.

**That was proven rather than asserted.** The whole screen was run twice: once from one directory
across 28 threads, once from a different directory across 12. The two runs' 880 lines of output
differ on **exactly one line — the line that reports the thread count**. Every ranking row, every
histogram, every exclusion, the completeness tally, the corpus fingerprint and the seal are
identical; with that one line removed the two outputs are byte-identical and hash to
`44c1ee165f250ba78cbd2c2eca79522702fa1f0ebf71b3975cf9d708faac8018`.

```
run 1   28 threads   cwd A   seal 251b640330a7e904254aa097f118acb713e6e52f51d8dcb4344d25c18d3a6557
run 2   12 threads   cwd B   seal 251b640330a7e904254aa097f118acb713e6e52f51d8dcb4344d25c18d3a6557
```

Sharding is how the work finishes, not something a figure depends on: every accumulator is a sum, so
the merge is order-independent, and no statistic crosses a strand boundary.

**Throughput, measured on a shared machine rather than a clean one.** This host runs the substrate's
own daemons continuously; run 2 executed at 12 threads on 16 cores at a load average of 145–195, and
took **7,241 core-seconds — 22 minutes 39 seconds of wall clock**. Run 1 took a comparable
7,200-odd core-seconds across 28 threads. That is **1.34 ns of CPU per probe-window scored**, and
wall-clock figures from this box mean nothing on their own: thread-CPU time was the only honest
instrument, because the first timing attempt on this host read 11.7 ns/probe-window when the true
figure was 1.32.

## Reproduce

```bash
git clone https://github.com/gaiaftcl-sudo/uum8dSolarResearch.git
cd uum8dSolarResearch
xcrun swiftc -O -swift-version 5 reproduce/registry-specificity-ranking.swift -o /tmp/rsr
curl -sL https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_50/gencode.v50.transcripts.fa.gz \
  | gunzip -c | /tmp/rsr
```

The strand table is found by walking outward from the working directory and from the binary, so the
program runs from anywhere; it also accepts the table as `argv[1]`. No account, no key, no data-use
agreement, and **no floating point anywhere on the decision path**.

The independent naive verifier is in the same directory, and takes any strand as `argv[1]`:

```bash
xcrun swiftc -O -swift-version 5 reproduce/verify-one-strand.swift -o /tmp/verify-one
curl -sL https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_50/gencode.v50.transcripts.fa.gz \
  | gunzip -c | /tmp/verify-one ATAACTCTGTCCATTACCG
```

## What this is not

**A near-complementary window is a place a molecule COULD pair.** It is not a cut, not an occupancy,
not a clinical event, and not evidence that any medicine harms anyone. RNase H1 recruitment, RISC
loading, whether the site is accessible in a folded transcript, and whether the gene is even
expressed in the tissue the drug reaches — every one of those sits between this integer and a
patient, and none of them is in this program.

**A high rank is not a safety finding. A low rank is not a clearance.**

The chemistry half of oligonucleotide safety is not a sequence match at all: phosphorothioate
backbone binding to plasma and cell-surface proteins, complement activation, thrombocytopenia, and
the aseptic meningitis that sits on real intrathecal labels. **No base search predicts any of it**,
and this program does not try. Nothing here is medical advice, and nothing here says any substance
is unsafe — many of these are approved medicines that people depend on today.

What this page provides is the exact, complete, re-derivable comparison that any such conversation
should start from, available to anyone without permission and without trusting us.

## Related

- [The safety question made exact](The-Safety-Question-Made-Exact) — the single-drug screen this page reproduces.
- [Where else could this bind? The registry, mapped](Oligonucleotide-Off-Target-Atlas) — the off-target list this page makes comparative.
- [Del Zota — the one safety question made exact](Del-Zota-The-One-Safety-Question-Made-Exact)
- [Where else could this guide cut? The whole genome, counted](CRISPR-Genome-Off-Target-Map)
- [Cures without the gatekeeper](Cures-Without-The-Gatekeeper)

## Rights — source-available, not open-source

This wiki and its programs are published **source-available**: the source is visible so anyone can
inspect it and re-derive every figure. That visibility grants no rights. The repository carries no
LICENSE, which under default copyright means **all rights are reserved**. Any other use requires a
separate written licensing agreement with the authors.
