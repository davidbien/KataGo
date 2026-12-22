/// Which chips Core ML runs a network made ahead of time on, from the positions a second that each answered: the faster
/// first, then the other after a "+" if it is fast enough to help, as in "gpu+ane". A chip that is missing or failed has
/// 0. A slow second chip would hold the search up: it keeps the positions it was given while the first one waits.
/// Under a quarter of the first's speed it is left out ( an iPad Air M4 gains by its GPU at under a third ).
public func coreMLUnitsToUse(ane: Double, gpu: Double) -> String {
    let first = gpu > ane ? "gpu" : "ane", second = gpu > ane ? "ane" : "gpu"
    let fast = max(ane, gpu), slow = min(ane, gpu)
    return slow > 0 && slow >= fast * 0.25 ? first + "+" + second : first
}
