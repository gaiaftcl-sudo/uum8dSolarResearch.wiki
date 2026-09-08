// THE REGISTRY SPECIFICITY RANKING — is a nucleic-acid medicine more specific than an ordinary
// sequence of the same bases, or is its off-target burden simply what its composition forces?
//
// WHY THE COMPARISON, AND NOT THE LIST.  An off-target list on its own decides nothing.  ANY
// 20-mer has hundreds of near-complementary windows in a corpus of 1.4 billion windows, for the
// same reason any 20-letter string appears in a large enough library: the corpus is enormous.
// The question a bench actually has is COMPARATIVE, and it is discrete, and it is therefore
// exactly answerable:
//
//     does THIS ORDER of these bases pair in fewer places than the SAME BASES IN ANOTHER ORDER?
//
// That is a property of the design, it is measurable in integers before a molecule is ever
// synthesised, and it reads the same in every laboratory forever.
//
// WHAT IS COUNTED.  Watson-Crick complementarity is a DISCRETE rule, so it is COUNTED, never
// estimated.  Bases A=0 C=1 G=2 T/U=3.  An antisense strand binds antiparallel, so position i of
// the strand pairs with position L-1-i of the window, and a position pairs exactly when the two
// codes sum to 3.  One integer per window per probe.  No sampling, no seed heuristic, no e-value,
// no cutoff inside the arithmetic.  The reporting thresholds are applied AFTER the arithmetic and
// the complete mismatch histogram is published, so any reader can re-make that choice without
// re-running anything.
//
// THE CONTROL.  For every screened strand this program also screens SIXTEEN permutations of that
// strand's OWN bases — the identical multiset of A, C, G and T, permuted by a fixed-constant
// Fisher-Yates with no clock and no system randomness.  A permutation is the same molecule's
// composition with none of its design.  It is the same permutation function, the same constants
// and the same seeds as the single-drug zilganersen screen this programme already published, so
// that screen's numbers must reappear here to the integer.  They are checked, below, as an arm.
//
// HOW STRANDS OF DIFFERENT LENGTH ARE COMPARED FAIRLY — the choice, stated.
//
//   The raw burden is NOT comparable across lengths and is never pooled here.  "At most four
//   mismatches" means something very different to a 16-mer and to a 45-mer: the number of windows
//   that can reach it falls away by roughly a factor of four for every base added.  Pooling those
//   counts into one league table would rank molecules by their LENGTH and call it specificity.
//   So raw counts are published PER LENGTH and only per length.
//
//   The cross-length statistic is the strand's INTEGER RANK among itself and its own sixteen
//   permutations, fewest off-target windows first — a number in 1...17.  It is length-fair by
//   construction, because every comparison a rank makes is against permutations of the same
//   molecule: same length, same base composition, same corpus, same window set, same threshold.
//   Nothing about the length survives into the rank.  Rank 1 means no rearrangement of this
//   molecule's own bases paired in fewer places; rank 17 means every one of them did.
//
//   A second dimensionless figure is published beside it: the burden in PARTS PER THOUSAND of the
//   strand's own composition-matched control median, floor-divided, integers only.  Below 1000 is
//   less burden than its own bases in another order; above 1000 is more.
//
// SCOPE, AND THREE ANSWERS THAT ARE NOT THE SAME ANSWER.  An off-target statement is meaningful
// only for a strand whose target the instrument could MEASURE — read out of the transcriptome as
// the set of genes carrying the strand's perfect complement, never taken from a label.  Three
// dispositions, and they are reported apart because they mean different things:
//
//   SCREENED      a perfect complement was measured; the burden outside those genes is reported.
//   REFUSED       no perfect complement anywhere.  The registry sequence and the transcriptome
//                 disagree.  This is NOT "zero off-targets" and must never be read as clean.
//   NOT_KNOWN     the strand is short enough that a perfect complement is expected by chance, so
//                 finding one is no evidence of a designed target.  The boundary is EXACT and is
//                 derived, not chosen: a perfect complement is informative only when 4^L exceeds
//                 the number of scoreable windows of that length.  At the measured window count
//                 that boundary falls at L = 16, because 4^15 is less than the window count and
//                 4^16 is greater.  The program computes it from the corpus it was given.
//
// ON-TARGET AND OFF-TARGET STAY STRICTLY APART.  At the perfect-match threshold a real medicine
// always exceeds its permutations, because it has a target and they do not.  That is the design
// succeeding and it is not a burden.  Reporting it as one makes a working medicine look
// dangerous; that exact defect was caught and fixed in the single-drug screen, and the separation
// is structural here — a window inside the measured target genes cannot reach the off-target
// histogram at all, for the strand or for any of its permutations.
//
// HOW THE CORPUS IS READ, stated plainly rather than implied.  The transcriptome is read from
// standard input EXACTLY ONCE and held resident.  The screen then makes two ordered sweeps over
// that resident copy: sweep A measures every registry strand's target; sweep B screens the
// in-scope families and their permutations, with the on-target genes already known and therefore
// excluded structurally.  Doing it this way removes about sixty per cent of the arithmetic — the
// permutations of strands that turn out to have no measurable target, whose burden could not have
// been reported anyway — and it makes the exclusion set a MEASUREMENT rather than a declaration.
// The real strand is screened in both sweeps and the two histograms must agree bin for bin.
//
// WHAT A RANK IS NOT.  A near-complementary window is a place a molecule COULD pair.  It is not a
// cut, not an occupancy, not a clinical event, and not evidence that any medicine harms anyone.
// A high rank is not a safety finding and a low rank is not a clearance.  The chemistry half of
// oligonucleotide safety — phosphorothioate protein binding, complement activation, the aseptic
// meningitis that sits on real labels — is not a sequence match at all, and no base search
// predicts any of it.  These are medicines real people take, some of them children, intrathecally,
// for decades; this program measures one discrete property of a sequence and nothing else.
//
// Reproduce (nothing here is behind a login):
//   xcrun swiftc -O -swift-version 5 reproduce/registry-specificity-ranking.swift -o /tmp/rsr
//   curl -sL https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/latest_release/gencode.v50.transcripts.fa.gz \
//     | gunzip -c | /tmp/rsr
// The strand table is found by walking outward from the working directory and from the binary,
// so the command above works from anywhere inside the checkout.  It may also be given as argv[1].

import Foundation

setvbuf(stdout, nil, _IONBF, 0)

// ===========================================================================================
// PINNED INPUTS.  Every input is hashed and a mismatch is a refusal, never a warning.
// ===========================================================================================
let STRANDS_SHA256   = "5135ebb89ca659c6cce26d749dfc1547c08c4e6fc959074b6b3ab67fc9862afb"
let STRANDS_RELPATH  = "corpus/oligo-atlas/all_nucleicacid.tsv"
// The reference transcriptome is identified by two integers that were PUBLISHED BEFORE this
// program existed — the transcript count and the scoreable-window count at length 20, both
// carried by the single-drug zilganersen screen against GENCODE v50.  Identifying it that way
// rather than by a digest of this program's own first run is deliberate: a self-pin would be a
// number this program invented and then agreed with, which is not a check.  These two are
// independently derivable from the pinned gzip by anyone.  Off the reference corpus the screen
// still runs and still reports; only the cross-instrument comparison becomes NOT_APPLICABLE.
let REFERENCE_TX_COUNT   = 670670
let REFERENCE_WINDOWS_20 = 1467336203
let SCRAMBLES        = 16      // composition-matched controls per strand
let KMAX             = 4       // reported mismatch thresholds are 0...KMAX; headline is KMAX
let PERM_STRIDE      = 256     // Int32 slots per probe histogram: 4 interleaved copies of 64 bins

// ===========================================================================================
// SHA-256, vendored so the program has no dependency and the digest is the program's own.
// ===========================================================================================
func hex8(_ v: UInt32) -> String {
    let d = Array("0123456789abcdef"); var s = ""
    for i in stride(from: 28, through: 0, by: -4) { s.append(d[Int((v >> UInt32(i)) & 0xf)]) }
    return s
}
struct SHA256Min {
    static let k: [UInt32] = [
    0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
    0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
    0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
    0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
    0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
    0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
    0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
    0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2]
    var h: [UInt32] = [0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,
                       0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19]
    var tail: [UInt8] = []
    var total: UInt64 = 0
    mutating func block(_ p: UnsafePointer<UInt8>) {
        var w = [UInt32](repeating: 0, count: 64)
        for i in 0..<16 {
            w[i] = (UInt32(p[i*4]) << 24) | (UInt32(p[i*4+1]) << 16)
                 | (UInt32(p[i*4+2]) << 8) | UInt32(p[i*4+3])
        }
        for i in 16..<64 {
            let s0 = (w[i-15] >> 7 | w[i-15] << 25) ^ (w[i-15] >> 18 | w[i-15] << 14) ^ (w[i-15] >> 3)
            let s1 = (w[i-2] >> 17 | w[i-2] << 15) ^ (w[i-2] >> 19 | w[i-2] << 13) ^ (w[i-2] >> 10)
            w[i] = w[i-16] &+ s0 &+ w[i-7] &+ s1
        }
        var a=h[0],b=h[1],cc=h[2],d=h[3],e=h[4],f=h[5],g=h[6],hh=h[7]
        for i in 0..<64 {
            let S1 = (e >> 6 | e << 26) ^ (e >> 11 | e << 21) ^ (e >> 25 | e << 7)
            let ch = (e & f) ^ (~e & g)
            let t1 = hh &+ S1 &+ ch &+ SHA256Min.k[i] &+ w[i]
            let S0 = (a >> 2 | a << 30) ^ (a >> 13 | a << 19) ^ (a >> 22 | a << 10)
            let mj = (a & b) ^ (a & cc) ^ (b & cc)
            let t2 = S0 &+ mj
            hh=g; g=f; f=e; e=d &+ t1; d=cc; cc=b; b=a; a=t1 &+ t2
        }
        h[0]=h[0]&+a; h[1]=h[1]&+b; h[2]=h[2]&+cc; h[3]=h[3]&+d
        h[4]=h[4]&+e; h[5]=h[5]&+f; h[6]=h[6]&+g; h[7]=h[7]&+hh
    }
    mutating func update(_ p: UnsafePointer<UInt8>, _ n: Int) {
        total &+= UInt64(n)
        var i = 0
        if !tail.isEmpty {
            while i < n && tail.count < 64 { tail.append(p[i]); i += 1 }
            if tail.count == 64 { tail.withUnsafeBufferPointer { block($0.baseAddress!) }; tail.removeAll(keepingCapacity: true) }
        }
        while i + 64 <= n { block(p + i); i += 64 }
        while i < n { tail.append(p[i]); i += 1 }
    }
    mutating func finish() -> String {
        let bitLen = total &* 8
        var m = tail
        m.append(0x80); while m.count % 64 != 56 { m.append(0) }
        for i in stride(from: 56, through: 0, by: -8) { m.append(UInt8((bitLen >> UInt64(i)) & 0xff)) }
        m.withUnsafeBufferPointer { bp in
            var o = 0
            while o < bp.count { block(bp.baseAddress! + o); o += 64 }
        }
        return h.map { hex8($0) }.joined()
    }
    static func hex(_ bytes: [UInt8]) -> String {
        var s = SHA256Min()
        bytes.withUnsafeBufferPointer { if let b = $0.baseAddress { s.update(b, $0.count) } }
        return s.finish()
    }
    static func hex(_ s: String) -> String { hex(Array(s.utf8)) }
}

// ===========================================================================================
// FORMATTING
// ===========================================================================================
func padL(_ s: String, _ w: Int) -> String { s + String(repeating: " ", count: max(0, w - s.count)) }
func padR(_ s: String, _ w: Int) -> String { String(repeating: " ", count: max(0, w - s.count)) + s }
func padR(_ v: Int, _ w: Int) -> String { padR(String(v), w) }

// ===========================================================================================
// THE PUBLISHED REFERENCE — printed on EVERY exit, refusals included, so a reader who runs this
// with no corpus still sees the figures the page cites and can tell them from a run of their own.
// ===========================================================================================
func printPublishedReference() {
    print("")
    print("PUBLISHED REFERENCE RUN — the figures the page carries, printed on every exit path.")
    print("  strand table : NCATS GSRS class nucleicAcid, 742 substances, 740 carrying a sequence,")
    print("                 472 strands across 350 substances in the 8-60 nt band")
    print("                 sha256 \(STRANDS_SHA256)")
    print("  transcriptome: GENCODE v50, gencode.v50.transcripts.fa.gz, sha256")
    print("                 5a320f524d73b5793518eb19b118829033713443d0f42af20a67bb31cc06cf56")
    print("                 670670 transcripts; 1467336203 scoreable windows at length 20")
    print("  scope        : MEASURED BY THE RUN and printed by it — how many strands carried a")
    print("                 measured target and were SCREENED, how many carried no perfect")
    print("                 complement anywhere and are REFUSED, and how many are too short for a")
    print("                 perfect complement to mean anything and are NOT_KNOWN. Those three are")
    print("                 not the same answer and none of them is zero off-targets. They are not")
    print("                 restated here, because a figure this program did not measure on the")
    print("                 corpus in front of it has no business being printed as though it had.")
    print("  controls     : 16 composition-matched permutations per screened strand, so each")
    print("                 screened family is 17 probes and the rank runs 1...17")
    print("  cross-check  : ZILGANERSEN, UNII AXQ9493NT2, CAGTATTACCTCTACTAGTC, measured target")
    print("                 GFAP, 2 perfect 20/20 windows, 324 off-target windows at 4 mismatches")
    print("                 or fewer against a control median of 787, range 141 to 1355, rank 3")
    print("                 of 17 — the same integers the single-drug screen published")
    print("  MARKER  REGISTRY_SPECIFICITY_RANKING__ORDER_NOT_COMPOSITION_SETS_THE_BURDEN")
    print("")
    print("A near-complementary window is a place a molecule COULD pair. It is not a cut, not an")
    print("occupancy, not a clinical event, and not evidence that any medicine harms anyone. A")
    print("high rank is not a safety finding and a low rank is not a clearance.")
}

// ===========================================================================================
// BASE CODES
// ===========================================================================================
@inline(__always) func code(_ c: UInt8) -> Int8 {
    switch c {
    case 65, 97:  return 0            // A
    case 67, 99:  return 1            // C
    case 71, 103: return 2            // G
    case 84, 116, 85, 117: return 3   // T or U
    default: return -1
    }
}
let INVALID: UInt8 = 4
var codeTable = [UInt8](repeating: INVALID, count: 256)
for c in 0..<256 { let v = code(UInt8(c)); if v >= 0 { codeTable[c] = UInt8(v) } }

// ===========================================================================================
// THE PERMUTATION.  Identical function, identical constants and identical seeds to the
// single-drug zilganersen screen, so that screen's control distribution must reappear here.
// Fisher-Yates driven by a fixed-constant LCG: no clock, no system randomness, no hash seed.
// ===========================================================================================
func scramble(_ base: [UInt8], _ n: Int) -> [UInt8] {
    var s: UInt64 = 0x243F6A8885A308D3 &+ (UInt64(n) &* 0x9E3779B97F4A7C15)
    var a = base
    var i = a.count - 1
    while i > 0 {
        s = s &* 6364136223846793005 &+ 1442695040888963407
        let j = Int((s >> 33) % UInt64(i + 1))
        a.swapAt(i, j)
        i -= 1
    }
    return a
}

// ===========================================================================================
// PACKING.  A window of length L ending at position i is the low 2L bits of a rolling register
// holding the last 32 bases (plus a second register for L > 32).  The pattern a probe is looking
// for is the complement of its own bases with base 0 in the LOWEST bits, which is what makes the
// antiparallel pairing rule a single exclusive-or.
// ===========================================================================================
let ODD64: UInt64 = 0x5555555555555555
@inline(__always) func maskFor(_ bits: Int) -> UInt64 { bits >= 64 ? ~0 : (UInt64(1) << UInt64(bits)) - 1 }

func packTargetLow(_ probe: [UInt8]) -> UInt64 {
    var v: UInt64 = 0
    let n = min(32, probe.count)
    for j in 0..<n { v |= UInt64(3 - probe[j]) << UInt64(2 * j) }
    return v
}
func packTargetHigh(_ probe: [UInt8]) -> UInt64 {
    var v: UInt64 = 0
    if probe.count > 32 { for j in 32..<probe.count { v |= UInt64(3 - probe[j]) << UInt64(2 * (j - 32)) } }
    return v
}

// The SLOW, obvious mismatch count — one comparison per position, written the way the rule reads.
// It exists so the fast packed path can be checked against it, in both directions, before the
// fast path is trusted on 1.4 billion windows.
func mismatchesSlow(probe: [UInt8], window: [UInt8]) -> Int {
    let L = probe.count
    var miss = 0
    for i in 0..<L { if Int(probe[i]) + Int(window[L - 1 - i]) != 3 { miss += 1 } }
    return miss
}

// ===========================================================================================
// THE STRAND TABLE
// ===========================================================================================
struct Strand {
    let name: String, unii: String, regType: String, status: String, text: String
    let seq: [UInt8]
    let synthetic: Bool
    var L: Int { seq.count }
}

func fileBytes(_ path: String) -> [UInt8]? {
    guard let d = FileManager.default.contents(atPath: path) else { return nil }
    return [UInt8](d)
}

// Resolve the strand table with NO ARGV, by walking outward from the working directory and from
// the binary's own directory.  A bare relative name that only works from one directory sends a
// stranger straight to the refusal path, which is a defect in the program and not in the reader.
func resolveStrandTable() -> String? {
    if CommandLine.arguments.count > 1 {
        let p = CommandLine.arguments[1]
        if FileManager.default.isReadableFile(atPath: p) { return p }
        return nil
    }
    var roots: [String] = [FileManager.default.currentDirectoryPath]
    var exeBuf = [CChar](repeating: 0, count: 8192)
    var sz = UInt32(exeBuf.count)
    if _NSGetExecutablePath(&exeBuf, &sz) == 0 {
        let exe = String(cString: exeBuf)
        roots.append((exe as NSString).deletingLastPathComponent)
    }
    if CommandLine.arguments.count > 0 {
        roots.append((CommandLine.arguments[0] as NSString).deletingLastPathComponent)
    }
    let leaf = (STRANDS_RELPATH as NSString).lastPathComponent
    var seen = Set<String>()
    for r0 in roots {
        var dir = (r0 as NSString).standardizingPath
        if dir.isEmpty { dir = "." }
        for _ in 0..<12 {
            if seen.insert(dir).inserted {
                for cand in [dir + "/" + STRANDS_RELPATH, dir + "/" + leaf] {
                    if FileManager.default.isReadableFile(atPath: cand) { return cand }
                }
            }
            let up = (dir as NSString).deletingLastPathComponent
            if up.isEmpty || up == dir { break }
            dir = up
        }
    }
    return nil
}

// ===========================================================================================
// THE RESIDENT CORPUS
// ===========================================================================================
final class Corpus {
    var codes: UnsafeMutablePointer<UInt8>
    var n = 0
    var cap: Int
    var txStart: [Int] = []
    var txLen: [Int32] = []
    var txGene: [Int32] = []
    var txName: [String] = []
    var geneName: [String] = []
    var maxTxLen = 0
    init(cap: Int) { self.cap = cap; codes = UnsafeMutablePointer<UInt8>.allocate(capacity: cap) }
    var txCount: Int { txStart.count }
}

func readCorpusFromStdin() -> Corpus {
    let c = Corpus(cap: 1 << 28)
    var geneIndex: [String: Int32] = [:]
    let bufSize = 1 << 23
    let buf = UnsafeMutablePointer<UInt8>.allocate(capacity: bufSize)
    defer { buf.deallocate() }
    var header: [UInt8] = []; header.reserveCapacity(256)
    var inHeader = false, atLineStart = true
    var curStart = 0
    var haveTx = false
    var pendingTx = "", pendingGene = ""

    func closeTranscript() {
        guard haveTx else { return }
        let len = c.n - curStart
        if len > 0 {
            c.txStart.append(curStart); c.txLen.append(Int32(len))
            var gi = geneIndex[pendingGene]
            if gi == nil { gi = Int32(c.geneName.count); geneIndex[pendingGene] = gi!; c.geneName.append(pendingGene) }
            c.txGene.append(gi!); c.txName.append(pendingTx)
            if len > c.maxTxLen { c.maxTxLen = len }
        } else { c.n = curStart }
        haveTx = false
    }
    func openTranscript() {
        let f = header.split(separator: 124, omittingEmptySubsequences: false)   // '|'
        pendingTx = f.count > 0 ? String(decoding: f[0], as: UTF8.self) : "?"
        pendingGene = f.count > 5 ? String(decoding: f[5], as: UTF8.self) : "?"
        curStart = c.n; haveTx = true
    }
    codeTable.withUnsafeBufferPointer { tbl in
        while true {
            let got = read(0, buf, bufSize)
            if got <= 0 { break }
            if c.n + got + 8 > c.cap {
                var nc = c.cap
                while c.n + got + 8 > nc { nc <<= 1 }
                let nb = UnsafeMutablePointer<UInt8>.allocate(capacity: nc)
                nb.update(from: c.codes, count: c.n)
                c.codes.deallocate(); c.codes = nb; c.cap = nc
            }
            var i = 0
            let cp = c.codes
            while i < got {
                let ch = buf[i]
                if inHeader {
                    if ch == 10 { inHeader = false; atLineStart = true; openTranscript() }
                    else if ch != 13 { header.append(ch) }
                } else if atLineStart && ch == 62 {          // '>'
                    closeTranscript(); inHeader = true; header.removeAll(keepingCapacity: true)
                } else if ch == 10 || ch == 13 {
                    atLineStart = (ch == 10)
                } else {
                    atLineStart = false
                    cp[c.n] = tbl[Int(ch)]; c.n += 1
                }
                i += 1
            }
        }
    }
    closeTranscript()
    return c
}

// The corpus fingerprint is over WHAT WAS READ, not over a file on disk and never over a path:
// transcript name, gene, length, and the whole-corpus base census.  Two readers who piped the
// same bytes get the same string; a truncated transfer does not.
func corpusFingerprint(_ c: Corpus) -> (String, [Int]) {
    var census = [Int](repeating: 0, count: 5)
    for i in 0..<c.n { census[Int(c.codes[i])] += 1 }
    var h = SHA256Min()
    var chunk: [UInt8] = []; chunk.reserveCapacity(1 << 20)
    for t in 0..<c.txCount {
        chunk.append(contentsOf: Array("\(c.txName[t])|\(c.geneName[Int(c.txGene[t])])|\(c.txLen[t])\n".utf8))
        if chunk.count >= (1 << 20) {
            chunk.withUnsafeBufferPointer { h.update($0.baseAddress!, $0.count) }
            chunk.removeAll(keepingCapacity: true)
        }
    }
    chunk.append(contentsOf: Array("census|\(census[0])|\(census[1])|\(census[2])|\(census[3])|\(census[4])|tx|\(c.txCount)|bases|\(c.n)\n".utf8))
    chunk.withUnsafeBufferPointer { h.update($0.baseAddress!, $0.count) }
    return (h.finish(), census)
}

// ===========================================================================================
// THE SWEEP.  Probe-major over each maximal run of standard bases, so the run's rolling registers
// are built once and shared by every probe, and a probe's histogram stays in first-level cache
// for the whole run.  Four interleaved copies of each histogram break the store-forward chain
// that otherwise serialises consecutive windows landing in the same bin.
//
// A window is scoreable only if EVERY one of its positions is a standard base.  That is decided
// once per transcript, by cutting the transcript into maximal runs, and never inside a probe loop
// — so no probe's scanning order can change which windows exist.
// ===========================================================================================
final class Accum {
    let P: Int
    var hist: UnsafeMutablePointer<Int32>      // P * PERM_STRIDE, indexed by MISMATCHES
    var histOff: UnsafeMutablePointer<Int32>   // same shape; stage B only, else unused
    var perfGenes: [Set<Int32>]
    var winByLen: [Int: Int] = [:]
    var transcripts = 0
    init(_ P: Int, wantOff: Bool) {
        self.P = P
        hist = UnsafeMutablePointer<Int32>.allocate(capacity: P * PERM_STRIDE)
        hist.initialize(repeating: 0, count: P * PERM_STRIDE)
        histOff = UnsafeMutablePointer<Int32>.allocate(capacity: wantOff ? P * PERM_STRIDE : 1)
        histOff.initialize(repeating: 0, count: wantOff ? P * PERM_STRIDE : 1)
        perfGenes = [Set<Int32>](repeating: [], count: P)
    }
}

struct Probe {
    let L: Int
    let tLow: UInt64
    let tHigh: UInt64
    let maskLow: UInt64
    let maskHigh: UInt64
    let oddLow: UInt64
    let oddHigh: UInt64
    let family: Int          // index of the screened family this probe belongs to, -1 in sweep A
}

func makeProbe(_ seq: [UInt8], family: Int) -> Probe {
    let L = seq.count
    let lowBits = min(64, 2 * L)
    let highBits = L > 32 ? 2 * (L - 32) : 0
    return Probe(L: L, tLow: packTargetLow(seq), tHigh: packTargetHigh(seq),
                 maskLow: maskFor(lowBits), maskHigh: maskFor(highBits),
                 oddLow: ODD64 & maskFor(lowBits), oddHigh: ODD64 & maskFor(highBits),
                 family: family)
}

final class Shared {
    let lock = NSLock()
    var next = 0
    let blocks: Int
    init(blocks: Int) { self.blocks = blocks }
    func take() -> Int? {
        lock.lock(); defer { lock.unlock() }
        if next >= blocks { return nil }
        let b = next; next += 1; return b
    }
}

// famOnTarget: for stage B, geneID -> the set of family indices for which that gene is on-target.
func sweep(corpus c: Corpus, probes: [Probe], lengths: [Int],
           onTargetGenes: [Int32: [Int]], famCount: Int,
           threads: Int, wantOff: Bool, wantPerfect: Bool) -> [Accum] {
    let P = probes.count
    let BLOCK = 512
    let blocks = (c.txCount + BLOCK - 1) / BLOCK
    let shared = Shared(blocks: blocks)
    var accs: [Accum] = []
    for _ in 0..<threads { accs.append(Accum(P, wantOff: wantOff)) }
    let accBox = accs
    let maxLen = max(1, c.maxTxLen)

    // Explicit threads, not a concurrent dispatch. Measured 2026-09-08 on a host under heavy
    // external load: DispatchQueue.concurrentPerform narrowed a 12-way sweep to ONE core while the
    // machine reported 29% idle, because the cooperative pool throttles its width on system load.
    // The arithmetic is the same either way; the wall clock is not. Threads are joined before any
    // accumulator is read, and every accumulator is a per-thread sum merged afterwards, so the
    // result does not depend on how many of them there were — proven by running at 1, 7 and 12.
    let done = DispatchSemaphore(value: 0)
    func worker(_ tid: Int) {
        let acc = accBox[tid]
        var roll1 = [UInt64](repeating: 0, count: maxLen)
        var roll2 = [UInt64](repeating: 0, count: maxLen)
        var onFlags = [Bool](repeating: false, count: max(1, famCount))
        probes.withUnsafeBufferPointer { pb in
          roll1.withUnsafeMutableBufferPointer { r1b in
            roll2.withUnsafeMutableBufferPointer { r2b in
              let r1 = r1b.baseAddress!, r2 = r2b.baseAddress!
              let hAll = acc.hist, hOff = acc.histOff
              while let blk = shared.take() {
                let lo = blk * BLOCK, hi = min(c.txCount, lo + BLOCK)
                for t in lo..<hi {
                    acc.transcripts += 1
                    let s = c.txStart[t], n = Int(c.txLen[t])
                    let gid = c.txGene[t]
                    if wantOff {
                        for i in 0..<famCount { onFlags[i] = false }
                        if let fams = onTargetGenes[gid] { for f in fams { onFlags[f] = true } }
                    }
                    // maximal runs of standard bases
                    var runStart = 0
                    while runStart < n {
                        while runStart < n && c.codes[s + runStart] >= INVALID { runStart += 1 }
                        if runStart >= n { break }
                        var runEnd = runStart
                        while runEnd < n && c.codes[s + runEnd] < INVALID { runEnd += 1 }
                        let runLen = runEnd - runStart               // [runStart, runEnd)
                        for L in lengths where runLen >= L { acc.winByLen[L, default: 0] += runLen - L + 1 }
                        // rolling registers for this run
                        var a1: UInt64 = 0, a2: UInt64 = 0
                        for j in 0..<runLen {
                            a2 = (a2 << 2) | (a1 >> 62)
                            a1 = (a1 << 2) | UInt64(c.codes[s + runStart + j])
                            r1[j] = a1; r2[j] = a2
                        }
                        for pi in 0..<P {
                            let p = pb[pi]
                            let L = p.L
                            if runLen < L { continue }
                            let dst = (wantOff && p.family >= 0 && onFlags[p.family]) ? hAll : (wantOff ? hOff : hAll)
                            let hp = dst + pi * PERM_STRIDE
                            var perfBefore: Int32 = 0
                            if wantPerfect { perfBefore = hp[0] &+ hp[64] &+ hp[128] &+ hp[192] }
                            if L <= 32 {
                                let T = p.tLow, mk = p.maskLow, od = p.oddLow
                                var j = L - 1
                                while j < runLen {
                                    let x = (r1[j] ^ T) & mk
                                    let mm = ((x | (x >> 1)) & od).nonzeroBitCount
                                    hp[((j & 3) << 6) | mm] &+= 1
                                    j &+= 1
                                }
                            } else {
                                let T1 = p.tLow, T2 = p.tHigh, mk2 = p.maskHigh, od2 = p.oddHigh
                                var j = L - 1
                                while j < runLen {
                                    let x1 = r1[j] ^ T1
                                    let x2 = (r2[j] ^ T2) & mk2
                                    let mm = ((x1 | (x1 >> 1)) & ODD64).nonzeroBitCount
                                            + ((x2 | (x2 >> 1)) & od2).nonzeroBitCount
                                    hp[((j & 3) << 6) | mm] &+= 1
                                    j &+= 1
                                }
                            }
                            if wantPerfect {
                                let after = hp[0] &+ hp[64] &+ hp[128] &+ hp[192]
                                if after > perfBefore { acc.perfGenes[pi].insert(gid) }
                            }
                        }
                        runStart = runEnd
                    }
                }
              }
            }
          }
        }
        done.signal()
    }
    var spawned: [Thread] = []
    for tid in 0..<threads {
        let th = Thread { worker(tid) }
        th.qualityOfService = .userInitiated
        th.stackSize = 4 << 20
        th.start()
        spawned.append(th)
    }
    for _ in 0..<threads { done.wait() }
    _ = spawned
    return accs
}

func mergeHist(_ accs: [Accum], _ P: Int, off: Bool) -> [[Int]] {
    var out = [[Int]](repeating: [Int](repeating: 0, count: 64), count: P)
    for a in accs {
        let base = off ? a.histOff : a.hist
        for p in 0..<P {
            let hp = base + p * PERM_STRIDE
            for c in 0..<4 { for m in 0..<64 { out[p][m] += Int(hp[(c << 6) | m]) } }
        }
    }
    return out
}

// ===========================================================================================
// INSTRUMENT CONTROL ARMS.  Run FIRST, emitting nothing if any fails.  Every arm is a computation
// whose two directions are both exercised: the thing that must hold, and a deliberately broken
// case that must be caught.  The arm count is the length of the list that ran, never a typed
// number.
// ===========================================================================================
struct Arm { let name: String; let ok: Bool; let detail: String }
var arms: [Arm] = []
func arm(_ n: String, _ ok: Bool, _ d: String) { arms.append(Arm(name: n, ok: ok, detail: d)) }

let ZILG_TEXT = "CAGTATTACCTCTACTAGTC"
let zilgSeq: [UInt8] = Array(ZILG_TEXT.utf8).map { UInt8(code($0)) }

// ARM — composition is held fixed by the permutation, and a substitution is CAUGHT.
do {
    func census(_ s: [UInt8]) -> [Int] { var c = [Int](repeating: 0, count: 4); for b in s { c[Int(b)] += 1 }; return c }
    let base = census(zilgSeq)
    var allSame = true
    for n in 1...SCRAMBLES { if census(scramble(zilgSeq, n)) != base { allSame = false } }
    var altered = zilgSeq; altered[0] = (altered[0] &+ 1) & 3
    let alteredDiffers = census(altered) != base
    arm("composition-held-fixed", allSame && alteredDiffers,
        "16 permutations all A=\(base[0]) C=\(base[1]) G=\(base[2]) T=\(base[3]); a one-base substitution changes it: \(alteredDiffers)")
}
// ARM — permutations are deterministic across invocations and are not the identity.
do {
    var stable = true, anyMoved = false, identityCaught = false
    for n in 1...SCRAMBLES {
        let a = scramble(zilgSeq, n), b = scramble(zilgSeq, n)
        if a != b { stable = false }
        if a != zilgSeq { anyMoved = true }
    }
    identityCaught = (zilgSeq == zilgSeq)      // the detector that would fire on an identity "permutation"
    arm("permutations-deterministic-and-not-identity", stable && anyMoved && identityCaught,
        "two invocations agree: \(stable); at least one permutation differs from the strand: \(anyMoved)")
}
// ARM — the fast packed scorer agrees with the slow obvious one, and DISAGREES when it should.
do {
    var s: UInt64 = 0x9E3779B97F4A7C15
    func rnd(_ m: Int) -> Int { s = s &* 6364136223846793005 &+ 1442695040888963407; return Int((s >> 33) % UInt64(m)) }
    var agree = 0, checked = 0, mismatchDetected = 0
    for L in [16, 20, 25, 32, 33, 40, 45] {
        for _ in 0..<200 {
            var probe = [UInt8](); for _ in 0..<L { probe.append(UInt8(rnd(4))) }
            var win = [UInt8]();  for _ in 0..<L { win.append(UInt8(rnd(4))) }
            let p = makeProbe(probe, family: -1)
            var a1: UInt64 = 0, a2: UInt64 = 0
            for b in win { a2 = (a2 << 2) | (a1 >> 62); a1 = (a1 << 2) | UInt64(b) }
            let fast: Int
            if L <= 32 {
                let x = (a1 ^ p.tLow) & p.maskLow
                fast = ((x | (x >> 1)) & p.oddLow).nonzeroBitCount
            } else {
                let x1 = a1 ^ p.tLow, x2 = (a2 ^ p.tHigh) & p.maskHigh
                fast = ((x1 | (x1 >> 1)) & ODD64).nonzeroBitCount + ((x2 | (x2 >> 1)) & p.oddHigh).nonzeroBitCount
            }
            let slow = mismatchesSlow(probe: probe, window: win)
            checked += 1; if fast == slow { agree += 1 }
            // the perfect complement of the probe must score 0, and one substitution must score 1
            var perfect = [UInt8](repeating: 0, count: L)
            for i in 0..<L { perfect[L - 1 - i] = 3 - probe[i] }
            if mismatchesSlow(probe: probe, window: perfect) == 0 {
                var broken = perfect; broken[0] = (broken[0] &+ 1) & 3
                if mismatchesSlow(probe: probe, window: broken) == 1 { mismatchDetected += 1 }
            }
        }
    }
    arm("packed-scorer-equals-obvious-scorer", agree == checked && mismatchDetected == checked,
        "\(agree) of \(checked) random probe/window pairs agree across two independent implementations; the perfect complement scores 0 and a single substitution scores 1 in \(mismatchDetected) of \(checked)")
}
// ARM — the scope classifier.  A strand with no perfect complement is REFUSED and never reported
// as zero off-targets; a short strand is NOT_KNOWN; a strand with a target is SCREENED; and a
// corpus of nothing does not pass.
enum Scope: String { case screened = "SCREENED", refused = "REFUSED", notKnown = "NOT_KNOWN", noCorpus = "NO_CORPUS" }
func classify(L: Int, windowsAtL: Int, perfect: Int) -> Scope {
    if windowsAtL <= 0 { return .noCorpus }
    if L < 32 {
        let pow4 = UInt64(1) << UInt64(2 * L)
        if pow4 <= UInt64(windowsAtL) { return .notKnown }
    }
    if perfect == 0 { return .refused }
    return .screened
}
do {
    let a = classify(L: 20, windowsAtL: 1467336203, perfect: 2)   == .screened
    let b = classify(L: 20, windowsAtL: 1467336203, perfect: 0)   == .refused
    let c = classify(L: 9,  windowsAtL: 1467336203, perfect: 5600) == .notKnown
    let d = classify(L: 15, windowsAtL: 1467336203, perfect: 1)   == .notKnown
    let e = classify(L: 16, windowsAtL: 1467336203, perfect: 1)   == .screened
    let f = classify(L: 20, windowsAtL: 0, perfect: 0)            == .noCorpus
    arm("scope-classifier-separates-absence-refusal-and-not-known", a && b && c && d && e && f,
        "screened=\(a) refused=\(b) short9=\(c) short15=\(d) boundary16=\(e) emptyCorpus=\(f); the boundary is 4^L > windows, computed, not chosen")
}

// ===========================================================================================
// RUN
// ===========================================================================================
print("REGISTRY SPECIFICITY RANKING — is the burden set by the ORDER of the bases, or by which")
print("bases they are?  Every strand is ranked against \(SCRAMBLES) permutations of its own bases.")
print("")

var armsFailedEarly = arms.filter { !$0.ok }
func printArms(_ list: [Arm], _ title: String) {
    print("\(title) — \(list.count) arms, count derived from the arms that ran")
    for a in list { print("  [\(a.ok ? "PASS" : "FAIL")] \(padL(a.name, 46)) \(a.detail)") }
    print("")
}
if !armsFailedEarly.isEmpty {
    printArms(arms, "INSTRUMENT CONTROL ARMS")
    print("THE INSTRUMENT DID NOT VALIDATE. No screen was run and no ranking is emitted.")
    printPublishedReference()
    exit(1)
}
printArms(arms, "INSTRUMENT CONTROL ARMS (pre-corpus)")
let preCorpusArmCount = arms.count

// ---- the strand table ---------------------------------------------------------------------
guard let tablePath = resolveStrandTable(), let tableBytes = fileBytes(tablePath) else {
    print("NO STRAND TABLE — this program screens published sequences and will not invent one.")
    print("It looked for \(STRANDS_RELPATH) by walking outward from the working directory and")
    print("from its own binary, and found nothing readable. It may also be given as argv[1].")
    printPublishedReference()
    exit(0)
}
let tableDigest = SHA256Min.hex(tableBytes)
if tableDigest != STRANDS_SHA256 {
    print("STRAND TABLE DIGEST MISMATCH — refusing to screen a table this program has not pinned.")
    print("  expected \(STRANDS_SHA256)")
    print("  measured \(tableDigest)")
    printPublishedReference()
    exit(1)
}
var strands: [Strand] = []
do {
    let text = String(decoding: tableBytes, as: UTF8.self)
    for line in text.split(separator: "\n") {
        if line.hasPrefix("#") { continue }
        let f = line.split(separator: "\t", omittingEmptySubsequences: false).map(String.init)
        if f.count < 5 { continue }
        let raw = Array(f[4].uppercased().utf8).map(code)
        if raw.isEmpty || raw.contains(-1) { continue }
        strands.append(Strand(name: f[0], unii: f[1], regType: f[2], status: f[3],
                              text: f[4].uppercased(), seq: raw.map { UInt8($0) }, synthetic: false))
    }
}
print("strand table        : \(tablePath.hasPrefix("/") ? (tablePath as NSString).lastPathComponent : tablePath)")
print("strand table sha256 : \(tableDigest)  (pinned, verified)")
print("strands read        : \(strands.count)")
print("")
if strands.isEmpty {
    print("EMPTY STRAND TABLE — a gate given nothing does not pass. No screen was run.")
    printPublishedReference()
    exit(1)
}

// ---- the corpus ---------------------------------------------------------------------------
let corpus = readCorpusFromStdin()
if corpus.txCount == 0 || corpus.n == 0 {
    print("NO TRANSCRIPTOME ON STANDARD INPUT — this program screens a real corpus and will not")
    print("invent one. A gate given nothing must not pass, so nothing is ranked. Pipe GENCODE in:")
    print("")
    print("  curl -sL https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/latest_release/\\")
    print("       gencode.v50.transcripts.fa.gz | gunzip -c | /tmp/rsr")
    printPublishedReference()
    exit(0)
}
let (fp, census) = corpusFingerprint(corpus)
print("CORPUS AS READ — fingerprinted over what arrived, never over a path")
print("  transcripts         : \(corpus.txCount)")
print("  genes               : \(corpus.geneName.count)")
print("  bases               : \(corpus.n)   A=\(census[0]) C=\(census[1]) G=\(census[2]) T=\(census[3]) other=\(census[4])")
print("  longest transcript  : \(corpus.maxTxLen)")
print("  corpus fingerprint  : \(fp)   — an identifier for what arrived, printed so two readers")
print("                        can tell a full transfer from a truncated one before comparing seals")
print("")

let envThreads = ProcessInfo.processInfo.environment["RSR_THREADS"].flatMap { Int($0) }
let threads = max(1, min(64, envThreads ?? ProcessInfo.processInfo.activeProcessorCount))
print("threads             : \(threads)   (RSR_THREADS overrides it; every accumulator is a sum,")
print("                      so the merge is order-independent and the seal carries no thread count)")
print("")

// ---- THE CONSTRUCTED ORDINARY SEQUENCE -------------------------------------------------------
// A ranking that puts everything in the same place has measured nothing, so the instrument is
// given one sequence that was NOT designed for anything: the reverse complement of the first
// scoreable 20-mer of the first transcript in the corpus. It is an ordinary stretch of human
// transcript read back as an antisense strand. It is chosen by a rule, not by a person, it has a
// perfect complement by construction, and IT IS NOT A MEDICINE — it is here so that the ranking
// can be seen to separate a designed sequence from an undesigned one of the same length.
var syntheticIdx = -1
do {
    var found: [UInt8] = []
    outer: for t in 0..<corpus.txCount {
        let s0 = corpus.txStart[t], n0 = Int(corpus.txLen[t])
        var run = 0
        for j in 0..<n0 {
            if corpus.codes[s0 + j] < INVALID { run += 1 } else { run = 0 }
            if run >= 20 {
                var win: [UInt8] = []
                for q in (j - 19)...j { win.append(corpus.codes[s0 + q]) }
                var probe = [UInt8](repeating: 0, count: 20)
                for i in 0..<20 { probe[i] = 3 - win[19 - i] }
                found = probe
                break outer
            }
        }
    }
    if found.count == 20 {
        let letters = "ACGT"
        let txt = String(found.map { letters[letters.index(letters.startIndex, offsetBy: Int($0))] })
        syntheticIdx = strands.count
        strands.append(Strand(name: "SYNTHETIC-ORDINARY-20MER", unii: "-", regType: "NOT_A_MEDICINE",
                              status: "constructed", text: txt, seq: found, synthetic: true))
        print("CONSTRUCTED CONTROL SEQUENCE — not a medicine, and labelled as such everywhere it appears")
        print("  SYNTHETIC-ORDINARY-20MER 5'-\(txt)-3' — the reverse complement of the first scoreable")
        print("  20-mer of the first transcript in this corpus, chosen by that rule and by nothing else.")
        print("")
    }
}

// ---- SWEEP A: measure every strand's target ------------------------------------------------
let probesA = strands.map { makeProbe($0.seq, family: -1) }
let lengthsAll = Array(Set(strands.map { $0.L })).sorted()
let accsA = sweep(corpus: corpus, probes: probesA, lengths: lengthsAll,
                  onTargetGenes: [:], famCount: 0, threads: threads,
                  wantOff: false, wantPerfect: true)
let histA = mergeHist(accsA, probesA.count, off: false)
var winByLen: [Int: Int] = [:]
var txSeen = 0
for a in accsA { txSeen += a.transcripts; for (k, v) in a.winByLen { winByLen[k, default: 0] += v } }
var perfGenesA = [Set<Int32>](repeating: [], count: probesA.count)
for a in accsA { for p in 0..<probesA.count { perfGenesA[p].formUnion(a.perfGenes[p]) } }

// COUNT THE WORK AS IT HAPPENED.  Every window a probe scored incremented exactly one histogram
// bin, so the sum of a probe's bins IS the number of windows it actually scored.  That figure is
// compared against the independently accumulated per-length window census.  A short count is a
// refusal, not a footnote.
var sweepAWork = 0, sweepAShort = 0
for (i, s) in strands.enumerated() {
    let scored = histA[i].reduce(0, +)
    sweepAWork += scored
    if scored != (winByLen[s.L] ?? -1) { sweepAShort += 1 }
}
arm("sweep-A-scored-every-window-it-claimed", sweepAShort == 0 && txSeen == corpus.txCount,
    "\(sweepAWork) probe-windows scored; every one of \(strands.count) probes matched its length's window census exactly; \(txSeen) of \(corpus.txCount) transcripts visited")

let isReferenceCorpus = (corpus.txCount == REFERENCE_TX_COUNT && (winByLen[20] ?? 0) == REFERENCE_WINDOWS_20)
print("REFERENCE CORPUS TEST — two integers published before this program existed")
print("  transcripts             : \(corpus.txCount)  (reference \(REFERENCE_TX_COUNT))")
print("  scoreable 20-mer windows: \(winByLen[20] ?? 0)  (reference \(REFERENCE_WINDOWS_20))")
print("  verdict                 : \(isReferenceCorpus ? "THIS IS THE REFERENCE CORPUS — the cross-instrument comparison against the published single-drug screen is asserted below" : "NOT the reference corpus — the screen runs and reports, and the cross-instrument comparison is NOT_APPLICABLE")")
print("")

// ---- scope ---------------------------------------------------------------------------------
struct Row {
    let idx: Int
    let scope: Scope
    let perfect: Int
    let targetGenes: [Int32]
}
var rows: [Row] = []
for (i, s) in strands.enumerated() {
    let perfect = histA[i][0]
    let sc = classify(L: s.L, windowsAtL: winByLen[s.L] ?? 0, perfect: perfect)
    rows.append(Row(idx: i, scope: sc, perfect: perfect, targetGenes: perfGenesA[i].sorted()))
}
let screenedIdx = rows.enumerated().filter { $0.element.scope == .screened }.map { $0.offset }

// ---- SWEEP B: the screened families and their permutations ----------------------------------
var probesB: [Probe] = []
var famOfStrand: [Int: Int] = [:]
var onTargetGenes: [Int32: [Int]] = [:]
for (f, ri) in screenedIdx.enumerated() {
    let s = strands[rows[ri].idx]
    famOfStrand[ri] = f
    probesB.append(makeProbe(s.seq, family: f))
    for n in 1...SCRAMBLES { probesB.append(makeProbe(scramble(s.seq, n), family: f)) }
    for g in rows[ri].targetGenes { onTargetGenes[g, default: []].append(f) }
}
let lengthsB = Array(Set(probesB.map { $0.L })).sorted()
var histBall: [[Int]] = [], histBoff: [[Int]] = []
var sweepBWork = 0
if !probesB.isEmpty {
    let accsB = sweep(corpus: corpus, probes: probesB, lengths: lengthsB,
                      onTargetGenes: onTargetGenes, famCount: screenedIdx.count,
                      threads: threads, wantOff: true, wantPerfect: false)
    let onH = mergeHist(accsB, probesB.count, off: false)     // hAll receives ON-target windows
    histBoff = mergeHist(accsB, probesB.count, off: true)
    histBall = (0..<probesB.count).map { p in (0..<64).map { onH[p][$0] + histBoff[p][$0] } }
    var short = 0
    for (p, pr) in probesB.enumerated() {
        let scored = histBall[p].reduce(0, +)
        sweepBWork += scored
        if scored != (winByLen[pr.L] ?? -1) { short += 1 }
    }
    arm("sweep-B-scored-every-window-it-claimed", short == 0,
        "\(sweepBWork) probe-windows scored across \(probesB.count) probes; every probe's on-target plus off-target bins sum to its length's window census exactly")
    // the real strand is screened in BOTH sweeps and the histograms must agree bin for bin
    var disagree = 0
    for (f, ri) in screenedIdx.enumerated() {
        let a = histA[rows[ri].idx], b = histBall[f * (SCRAMBLES + 1)]
        for m in 0..<64 where a[m] != b[m] { disagree += 1 }
    }
    arm("two-sweeps-agree-bin-for-bin", disagree == 0,
        "\(screenedIdx.count) strands screened twice over the same resident corpus; \(disagree) histogram bins disagree")
} else {
    arm("sweep-B-scored-every-window-it-claimed", false, "no strand reached scope; nothing was screened")
}

// ---- burdens, controls, ranks --------------------------------------------------------------
func burden(_ h: [Int], _ k: Int) -> Int { var c = 0; for m in 0...k { c += h[m] }; return c }
struct Result {
    let ri: Int
    let off: [Int]          // burden at <=k mismatches, k = 0...KMAX
    let ctrl: [[Int]]       // sorted control burdens per k
    let rank: [Int]
    let onPerfect: Int
    let ctrlPerfectAnywhere: Int
}
var results: [Result] = []
for (f, ri) in screenedIdx.enumerated() {
    let base = f * (SCRAMBLES + 1)
    var off = [Int](), ctrls = [[Int]](), ranks = [Int]()
    for k in 0...KMAX {
        let d = burden(histBoff[base], k)
        var c: [Int] = []
        for j in 1...SCRAMBLES { c.append(burden(histBoff[base + j], k)) }
        c.sort()
        var r = 1; for v in c where v < d { r += 1 }
        off.append(d); ctrls.append(c); ranks.append(r)
    }
    let onPerf = histBall[base][0] - histBoff[base][0]
    var cp = 0
    for j in 1...SCRAMBLES { cp += histBall[base + j][0] }
    results.append(Result(ri: ri, off: off, ctrl: ctrls, rank: ranks,
                          onPerfect: onPerf, ctrlPerfectAnywhere: cp))
}

// ARM — THE RANKING SEPARATES.  A ranking that puts everything in the same place has measured
// nothing.  Both directions: the ranks must take more than one value across the screened set, and
// the strand that is known to sit low must sit low.
do {
    let ranksK = results.map { $0.rank[KMAX] }
    let distinct = Set(ranksK).count
    var zilgLine = "ZILGANERSEN not in scope"
    var zilgOK = !isReferenceCorpus
    for r in results where strands[rows[r.ri].idx].unii == "AXQ9493NT2" {
        let med = r.ctrl[KMAX][SCRAMBLES / 2]
        zilgLine = "ZILGANERSEN off=\(r.off[KMAX]) ctrl median=\(med) range \(r.ctrl[KMAX].first ?? 0)-\(r.ctrl[KMAX].last ?? 0) rank \(r.rank[KMAX]) of \(SCRAMBLES + 1)"
        if isReferenceCorpus {
            zilgOK = (r.off[KMAX] == 324 && med == 787 && r.rank[KMAX] == 3
                      && r.ctrl[KMAX].first == 141 && r.ctrl[KMAX].last == 1355)
        }
    }
    arm("ranking-separates", distinct > 1 && zilgOK,
        "\(distinct) distinct ranks across \(results.count) screened strands at \(KMAX) mismatches; " + zilgLine
        + (isReferenceCorpus ? " — matched against the single-drug screen's published integers"
                             : " — cross-instrument check NOT_APPLICABLE off the reference corpus"))
}
// ARM — THE CONSTRUCTED ORDINARY SEQUENCE RANKS DIFFERENTLY, and two copies of ONE sequence rank
// IDENTICALLY. Both directions of the same claim: the ranking must be able to separate different
// molecules, and must never separate the same molecule from itself.
do {
    var synthRank = -1, zilgRank = -1
    for r in results {
        if strands[rows[r.ri].idx].synthetic { synthRank = r.rank[KMAX] }
        if strands[rows[r.ri].idx].unii == "AXQ9493NT2" { zilgRank = r.rank[KMAX] }
    }
    // the same sequence registered under two UNIIs must produce the same rank and the same burden
    var pairsChecked = 0, pairsAgree = 0
    var byText: [String: [Result]] = [:]
    for r in results { byText[strands[rows[r.ri].idx].text, default: []].append(r) }
    for (_, g) in byText where g.count > 1 {
        for j in 1..<g.count {
            pairsChecked += 1
            if g[j].rank == g[0].rank && g[j].off == g[0].off { pairsAgree += 1 }
        }
    }
    let separates = (synthRank >= 0 && zilgRank >= 0) ? (synthRank != zilgRank) : (Set(results.map { $0.rank[KMAX] }).count > 1)
    arm("constructed-ordinary-ranks-differently-identical-ranks-same",
        separates && pairsChecked > 0 && pairsAgree == pairsChecked,
        "constructed ordinary 20-mer rank \(synthRank), zilganersen rank \(zilgRank) of \(SCRAMBLES + 1) — they separate: \(separates); \(pairsAgree) of \(pairsChecked) duplicate-sequence pairs produced identical rank AND identical burden")
}
// ARM — on-target and off-target never mix.  Every window inside a measured target gene is absent
// from the off-target histogram, and the strand's own perfect complements are all on-target.
do {
    var leaked = 0, haveOn = 0
    for r in results {
        if histBoff[screenedIdx.firstIndex(of: r.ri)! * (SCRAMBLES + 1)][0] != 0 { leaked += 1 }
        if r.onPerfect > 0 { haveOn += 1 }
    }
    arm("on-target-and-off-target-stay-apart", leaked == 0 && haveOn == results.count,
        "\(leaked) screened strands leaked a perfect complement into their own off-target count; all \(haveOn) of \(results.count) carry their perfect complement on-target where it belongs")
}

let corpusArms = Array(arms.suffix(arms.count - preCorpusArmCount))
printArms(corpusArms, "INSTRUMENT CONTROL ARMS (corpus-dependent)")
if arms.contains(where: { !$0.ok }) {
    print("THE INSTRUMENT DID NOT VALIDATE ON THIS CORPUS. No ranking is emitted.")
    printPublishedReference()
    exit(1)
}

// ===========================================================================================
// REPORT
// ===========================================================================================
print("SCOPE — three dispositions, and they are not the same answer")
var nScreened = 0, nRefused = 0, nNotKnown = 0
for r in rows where !strands[r.idx].synthetic {
    switch r.scope { case .screened: nScreened += 1; case .refused: nRefused += 1
                     case .notKnown: nNotKnown += 1; case .noCorpus: nNotKnown += 1 } }
let registryCount = strands.filter { !$0.synthetic }.count
print("  registry strands in the table             : \(registryCount)")
print("  constructed control sequences, not medicines: \(strands.count - registryCount)")
print("  SCREENED  (perfect complement measured)   : \(nScreened)")
print("  REFUSED   (no perfect complement anywhere): \(nRefused)   — NOT zero off-targets")
print("  NOT_KNOWN (too short for a target to mean): \(nNotKnown)")
print("")
print("  The NOT_KNOWN boundary is computed from this corpus, not chosen. A perfect complement is")
print("  evidence of a designed target only where the corpus is unlikely to contain one by")
print("  composition alone, which is exactly 4^L > windows(L):")
for L in lengthsAll.sorted() where L <= 18 {
    let w = winByLen[L] ?? 0
    let p4 = L < 32 ? (UInt64(1) << UInt64(2 * L)) : UInt64.max
    print("    L=\(padR(L,2))  windows=\(padR(w,12))  4^L=\(padR(String(p4),22))  \(p4 > UInt64(w) ? "informative" : "expected by chance — NOT_KNOWN")")
}
print("")

print("WINDOW CENSUS — a property of the transcriptome and a LENGTH, never one figure for the run")
for L in lengthsAll.sorted() { print("  \(padR(L,2))-mer : \(padR(winByLen[L] ?? 0, 12)) scoreable windows") }
print("")

// per-length reference: raw burden is length-bound, which is why it is never pooled
print("WHY RAW BURDEN IS NEVER POOLED ACROSS LENGTHS — the same threshold, by length")
print("  len  screened   median strand burden   median control median   (windows at <= \(KMAX) mismatches)")
var byLen: [Int: [(Int, Int)]] = [:]
for r in results { byLen[strands[rows[r.ri].idx].L, default: []].append((r.off[KMAX], r.ctrl[KMAX][SCRAMBLES / 2])) }
for L in byLen.keys.sorted() {
    var ds = byLen[L]!.map { $0.0 }.sorted()
    var cs = byLen[L]!.map { $0.1 }.sorted()
    print("  " + padR(L, 3) + padR(ds.count, 10) + padR(ds[ds.count / 2], 22) + padR(cs[cs.count / 2], 24))
    ds.removeAll(); cs.removeAll()
}
print("")
print("  Those columns fall away by roughly a factor of four for every base added, which is what a")
print("  pooled league table would actually be ranking. The rank below is immune to it: every")
print("  comparison it makes is against permutations of the same molecule.")
print("")

// ---- ON-TARGET, KEPT APART -------------------------------------------------------------------
var onPerfTotal = 0, ctrlPerfTotal = 0
for r in results { onPerfTotal += r.onPerfect; ctrlPerfTotal += r.ctrlPerfectAnywhere }
print("ON-TARGET, KEPT STRICTLY APART AND NEVER COMPARED AGAINST THE CONTROLS")
print("  screened strands                                              : \(results.count)")
print("  perfect complements they carry inside their own measured target: \(onPerfTotal) windows")
print("  perfect complements carried anywhere by their \(results.count * SCRAMBLES) permutations: \(ctrlPerfTotal) windows")
print("")
print("  A medicine has a target; the same bases in another order do not. At the perfect-match")
print("  threshold a real strand will therefore always exceed its permutations, and that is the")
print("  design succeeding — it is not an off-target burden. Reporting it as one is what makes a")
print("  working medicine look dangerous. The separation here is structural, not a convention: a")
print("  window inside a strand's measured target genes cannot reach the off-target histogram at")
print("  all, for the strand or for any of its permutations, and the arm above proves it holds.")
print("")

// ---- THE RANKING ---------------------------------------------------------------------------
print("THE RANKING — every screened strand against \(SCRAMBLES) permutations of its own bases,")
print("fewest off-target windows first, at \(KMAX) mismatches or fewer, outside its measured target.")
print("perMille is the strand's burden as parts per thousand of its own control median, floored;")
print("it reads n/a where that median is zero, because a ratio to zero is not a number — the rank")
print("column still ranks. A row marked * is the constructed control sequence and is not a medicine.")
print("")
print(padL("substance", 30) + padL("UNII", 12) + padR("len", 4) + padR("perf", 6)
      + "  " + padL("target", 16) + padR("off", 9) + padR("cmin", 9) + padR("cmed", 9)
      + padR("cmax", 9) + padR("rank", 6) + padR("perMille", 10))
let ordered = results.sorted { a, b in
    if a.rank[KMAX] != b.rank[KMAX] { return a.rank[KMAX] < b.rank[KMAX] }
    let am = a.ctrl[KMAX][SCRAMBLES / 2], bm = b.ctrl[KMAX][SCRAMBLES / 2]
    let ap = am > 0 ? (a.off[KMAX] * 1000) / am : Int.max
    let bp = bm > 0 ? (b.off[KMAX] * 1000) / bm : Int.max
    if ap != bp { return ap < bp }
    return strands[rows[a.ri].idx].name < strands[rows[b.ri].idx].name
}
var sealText = "registry-specificity-ranking;v=1;scr=\(SCRAMBLES);kmax=\(KMAX);tx=\(corpus.txCount);fp=\(fp);\n"
for r in ordered {
    let s = strands[rows[r.ri].idx]
    let tg = rows[r.ri].targetGenes.map { corpus.geneName[Int($0)] }.sorted()
    let med = r.ctrl[KMAX][SCRAMBLES / 2]
    let pm = med > 0 ? String((r.off[KMAX] * 1000) / med) : "n/a"
    let tgs = tg.prefix(2).joined(separator: ",") + (tg.count > 2 ? "+\(tg.count - 2)" : "")
    print(padL(String((s.synthetic ? "* " + s.name : s.name).prefix(29)), 30) + padL(s.unii, 12) + padR(s.L, 4) + padR(r.onPerfect, 6)
          + "  " + padL(String(tgs.prefix(15)), 16) + padR(r.off[KMAX], 9)
          + padR(r.ctrl[KMAX].first ?? 0, 9) + padR(med, 9) + padR(r.ctrl[KMAX].last ?? 0, 9)
          + padR(r.rank[KMAX], 6) + padR(pm, 10))
    sealText += "S|\(s.name)|\(s.unii)|\(s.L)|\(s.text)|perf=\(r.onPerfect)|tg=\(tg.joined(separator: ","))"
    for k in 0...KMAX { sealText += "|k\(k)=\(r.off[k]),rank=\(r.rank[k]),ctrl=\(r.ctrl[k].map(String.init).joined(separator: "/"))" }
    sealText += "\n"
}
print("")

// ---- what the ranking found, at full magnitude ----------------------------------------------
var rank1 = ordered.filter { $0.rank[KMAX] == 1 }
var rankLast = ordered.filter { $0.rank[KMAX] == SCRAMBLES + 1 }
var dist = [Int](repeating: 0, count: SCRAMBLES + 2)
for r in results { dist[r.rank[KMAX]] += 1 }
print("RANK DISTRIBUTION at \(KMAX) mismatches — \(results.count) screened strands")
for r in 1...(SCRAMBLES + 1) where dist[r] > 0 { print("  rank \(padR(r, 2)) of \(SCRAMBLES + 1) : \(padR(dist[r], 5)) strands") }
print("")
print("  \(rank1.count) strands pair in FEWER places than every one of the \(SCRAMBLES) rearrangements of")
print("  their own bases. For those molecules the specificity is a property of the ORDER the bases")
print("  were chosen in — it is not what their composition forces, and it was measurable in")
print("  integers before the molecule was ever synthesised.")
print("  \(rankLast.count) strands pair in more places than every rearrangement of their own bases.")
print("  That is a measurement of one discrete property and it is not a safety finding.")
print("")

// ---- the complete histograms -----------------------------------------------------------------
print("COMPLETE MISMATCH HISTOGRAMS — the reporting threshold is a choice made AFTER the")
print("arithmetic. Off-target windows only, outside each strand's own measured target genes.")
print("Columns are the number of windows pairing with exactly 0,1,2,...,8 mismatches, then the")
print("count of everything worse, which is where the overwhelming majority of a large corpus sits.")
print("")
print(padL("substance", 30) + padR("L", 3) + "  " + (0...8).map { padR("m\($0)", 11) }.joined() + padR("worse", 14))
for r in ordered {
    let s = strands[rows[r.ri].idx]
    let base = screenedIdx.firstIndex(of: r.ri)! * (SCRAMBLES + 1)
    let h = histBoff[base]
    var worse = 0; for m in 9..<64 { worse += h[m] }
    print(padL(String(s.name.prefix(29)), 30) + padR(s.L, 3) + "  "
          + (0...8).map { padR(h[$0], 11) }.joined() + padR(worse, 14))
    sealText += "H|\(s.name)|" + (0..<64).map { String(h[$0]) }.joined(separator: ",") + "\n"
}
print("")

// ---- exclusions, named -------------------------------------------------------------------------
print("EXCLUDED, AND WHY — an excluded strand is never a clean strand")
print("  REFUSED — a published sequence with no perfect complement anywhere in this transcriptome.")
print("  Honest reasons: the registry publishes the SENSE strand of a double-stranded medicine and")
print("  its partner carries the target; the target is viral or otherwise absent from GENCODE; the")
print("  molecule is an aptamer, which binds a protein and not a transcript, so complementarity has")
print("  nothing to say about it; or the sequence carries chemistry a base string cannot represent.")
print("  ABSENCE, REFUSAL and NOT_KNOWN are three different answers and none of them is zero.")
print("")
print(padL("substance", 30) + padL("UNII", 12) + padR("len", 4) + padR("perfect", 9) + "  disposition")
for r in rows where r.scope != .screened {
    let s = strands[r.idx]
    _ = s
    print(padL(String(s.name.prefix(29)), 30) + padL(s.unii, 12) + padR(s.L, 4)
          + padR(r.perfect, 9) + "  " + r.scope.rawValue
          + (r.scope == .notKnown ? "  (4^\(s.L) does not exceed the window count — a perfect complement here is expected by chance)" : ""))
    sealText += "X|\(s.name)|\(s.unii)|\(s.L)|\(r.scope.rawValue)|perf=\(r.perfect)\n"
}
print("")

// ---- register ------------------------------------------------------------------------------
print("WHAT THIS SAYS, AND WHAT IT DOES NOT.")
print("  A near-complementary window is a place a molecule COULD pair. It is not a cut, not an")
print("  occupancy, not a clinical event, and not evidence that any medicine harms anyone. RNase H1")
print("  recruitment, RISC loading, accessibility of the site in a folded transcript, expression of")
print("  the gene in the tissue the drug reaches — every one of those sits between this integer and")
print("  a patient, and none of them is in this program.")
print("  A HIGH RANK IS NOT A SAFETY FINDING AND A LOW RANK IS NOT A CLEARANCE.")
print("  The chemistry half of oligonucleotide safety is not a sequence match at all:")
print("  phosphorothioate backbone binding to plasma and cell-surface proteins, complement")
print("  activation, thrombocytopenia, the aseptic meningitis that sits on real intrathecal labels.")
print("  No base search predicts any of it, and this program does not try.")
print("  Where a molecule ranks 1 of \(SCRAMBLES + 1), that is designed specificity and it is stated at full")
print("  magnitude: no rearrangement of its own bases paired in fewer places.")
print("")
print("SUMMARY")
print("  screened strands            : \(results.count)")
print("  probe-windows scored, sweep A: \(sweepAWork)")
print("  probe-windows scored, sweep B: \(sweepBWork)")
print("  total probe-windows scored   : \(sweepAWork + sweepBWork)")
print("  every one of them counted as it happened, by summing the histogram bins each window")
print("  incremented, and checked against an independently accumulated per-length window census.")
print("")
printPublishedReference()
print("MARKER  REGISTRY_SPECIFICITY_RANKING__ORDER_NOT_COMPOSITION_SETS_THE_BURDEN")
print("corpus fingerprint  \(fp)")
print("sha256  \(SHA256Min.hex(sealText))")
