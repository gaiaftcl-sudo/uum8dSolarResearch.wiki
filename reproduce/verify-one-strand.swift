// INDEPENDENT VERIFIER — deliberately naive. One probe, whole transcriptome, two passes over a
// resident copy. No bit tricks, no packed register, no threads. Its only job is to disagree with
// the main instrument if the main instrument is wrong.
import Foundation

setvbuf(stdout, nil, _IONBF, 0)

// probe given as argv[1]; default is zerlasiran's guide strand
let probeStr = CommandLine.arguments.count > 1 ? CommandLine.arguments[1].uppercased()
                                               : "ATAACTCTGTCCATTACCG"
func code(_ c: UInt8) -> Int8 {
    switch c {
    case 65, 97: return 0        // A a
    case 67, 99: return 1        // C c
    case 71, 103: return 2       // G g
    case 84, 116, 85, 117: return 3 // T t U u
    default: return -1
    }
}
let probe: [Int8] = Array(probeStr.utf8).map { code($0) }
guard !probe.contains(-1) else { print("PROBE HAS A NON-STANDARD BASE — refusing"); exit(2) }
let L = probe.count

// ---- read the whole corpus from stdin, hold it resident ----
var raw = [UInt8]()
raw.reserveCapacity(1_600_000_000)
let bufSize = 1 << 22
var buf = [UInt8](repeating: 0, count: bufSize)
while true {
    let n = read(0, &buf, bufSize)
    if n <= 0 { break }
    raw.append(contentsOf: buf[0..<n])
}
guard raw.count > 1000 else { print("NO CORPUS ON STDIN — refusing"); exit(2) }

// ---- parse FASTA into one base array + per-transcript spans + gene ids ----
var bases = [UInt8]();  bases.reserveCapacity(raw.count)
var spanStart = [Int](), spanLen = [Int](), spanGene = [Int]()
var geneIds = [String: Int](); var geneNames = [String]()
var i = 0
var curStart = -1
func closeSpan() {
    if curStart >= 0 { spanLen.append(bases.count - curStart); curStart = -1 }
}
while i < raw.count {
    if raw[i] == 62 { // '>'
        closeSpan()
        var j = i + 1
        while j < raw.count && raw[j] != 10 { j += 1 }
        let header = String(decoding: raw[(i+1)..<j], as: UTF8.self)
        let f = header.split(separator: "|", omittingEmptySubsequences: false)
        let gname = f.count > 5 ? String(f[5]) : (f.count > 1 ? String(f[1]) : "?")
        let gid: Int
        if let e = geneIds[gname] { gid = e } else { gid = geneNames.count; geneIds[gname] = gid; geneNames.append(gname) }
        spanStart.append(bases.count); spanGene.append(gid); curStart = bases.count
        i = j + 1
    } else {
        var j = i
        while j < raw.count && raw[j] != 10 { j += 1 }
        if curStart >= 0 { bases.append(contentsOf: raw[i..<j]) }
        i = j + 1
    }
}
closeSpan()
raw = []
let nTx = spanStart.count
guard spanLen.count == nTx else { print("PARSE MISMATCH \(spanStart.count) vs \(spanLen.count)"); exit(2) }

// precode every base once
var bc = [Int8](repeating: -1, count: bases.count)
for k in 0..<bases.count { bc[k] = code(bases[k]) }
bases = []

// ---- PASS 1: which genes carry a perfect complement ----
var isTarget = [Bool](repeating: false, count: geneNames.count)
var perfectTotal = 0
var scoredPass1 = 0
for t in 0..<nTx {
    let s = spanStart[t], len = spanLen[t]
    if len < L { continue }
    let last = s + len - L
    var w = s
    while w <= last {
        var m = 0; var ok = true
        var p = 0
        while p < L {
            let a = bc[w + L - 1 - p]
            if a < 0 { ok = false; break }
            if Int(probe[p]) + Int(a) != 3 { m += 1; if m > 0 && m > L { break } }
            p += 1
        }
        if ok {
            scoredPass1 += 1
            if m == 0 { isTarget[spanGene[t]] = true; perfectTotal += 1 }
        }
        w += 1
    }
}
var targets = [String]()
for g in 0..<geneNames.count where isTarget[g] { targets.append(geneNames[g]) }
targets.sort()

// ---- PASS 2: off-target histogram, target genes excluded ----
var hist = [Int](repeating: 0, count: L + 1)
var scoredPass2 = 0
for t in 0..<nTx {
    if isTarget[spanGene[t]] { continue }
    let s = spanStart[t], len = spanLen[t]
    if len < L { continue }
    let last = s + len - L
    var w = s
    while w <= last {
        var m = 0; var ok = true
        var p = 0
        while p < L {
            let a = bc[w + L - 1 - p]
            if a < 0 { ok = false; break }
            if Int(probe[p]) + Int(a) != 3 { m += 1 }
            p += 1
        }
        if ok { scoredPass2 += 1; hist[m] += 1 }
        w += 1
    }
}

print("INDEPENDENT VERIFIER — naive scorer, two passes over a resident corpus")
print("probe                 : \(probeStr)  (L=\(L))")
print("transcripts parsed    : \(nTx)")
print("genes parsed          : \(geneNames.count)")
print("scoreable windows     : \(scoredPass1)   (pass 1, whole corpus)")
print("perfect complements    : \(perfectTotal)")
print("target genes          : \(targets.joined(separator: ","))")
print("off-target windows scored (target genes excluded): \(scoredPass2)")
var le4 = 0
for m in 0...min(4, L) { le4 += hist[m] }
print("off-target histogram m0..m8: " + (0...min(8, L)).map { String(hist[$0]) }.joined(separator: " / "))
print("OFF-TARGET AT <= 4 MISMATCHES: \(le4)")
