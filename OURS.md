# Our changes to KataGo (`pente` branch)

This branch (`pente`) of `github.com/davidbien/KataGo` is forked from upstream `v1.18.2`
(`github.com/lightvector/KataGo`) for embedding KataGo as a static library inside the `pente` app.
Upstream releases are merged into `pente` from the `upstream` remote.

## Commits on `pente`

- **Initial `pente` branch from `v1.18.2`**: Added `OURS.md` to track our commits and reasons.
- **Optional `KATAGO_METAL_NO_COREML` for MPSGraph-only Apple builds**: Guarded the `katagocoreml` runtime `.bin.gz`→`.mlpackage` converter in `cpp/neuralnet/metalbackend.cpp` with `#ifndef KATAGO_METAL_NO_COREML` and added `__has_include` fallback for `KataGoSwift-swift.h` in `cpp/neuralnet/metalbackend.h`. Lets iOS and macOS builds use KataGo's Metal/MPSGraph GPU backend directly from `.bin.gz` models without linking protobuf and abseil.
- **Core ML models made ahead of time, for `KATAGO_METAL_NO_COREML` builds (`cpp/neuralnet/metalbackend.{h,cpp,swift}`)**: device 100 (ANE) loads `<stem>-<nnLen>[m].mlmodelc` from beside the `.bin.gz` ( `MetalProcess::precompiledCoreMLPath` ) instead of refusing, so an app runs Core ML without the converter, protobuf and abseil in it. The app may name the faster of the Neural Engine and the GPU on its device; else both are timed once per system version (`fastestCoreMLUnits`). The `.bin.gz` is then read for its layout only, and may be a stand-in without the real weights.
- **Use `_Exit` instead of `quick_exit` on Apple (`cpp/core/global.cpp`)**: iOS 17.4's `libSystem.B.dylib` does not export `_quick_exit`, causing a dynamic link failure when loading the embedded framework on iOS.
- **`NNEvaluator`'s constructor frees what it made when the model cannot load (`cpp/neuralnet/nneval.cpp`)**: a missing or corrupt model file threw out of the constructor after `new NNCacheTable`, so no destructor ran and the table ( about 600 KB ) leaked; LeakSanitizer on Linux failed pente's `GoEngine.FailedModelLoadRefused`. Upstream has the same leak.
