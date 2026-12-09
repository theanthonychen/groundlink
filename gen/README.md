# gen/ — generated code (do not edit)

Everything in this folder is generated from `proto/` by `make proto`
(`buf generate` with `protoc-gen-go` and `protoc-gen-go-grpc`).

Generated code is usually left out of a repository and produced at build time.
But I intend to achieve the following:

- **Readability on GitHub.** Reviewers can read the Go API that c2d implements
  and c2ctl calls without installing anything.
- **Just `go build`** Cloning the repo is enough to build it; no
  protobuf toolchain is needed unless the API changes.

## CI

- Tool versions are pinned in module files under `tools/`, and run with
  `go tool`, so every machine and CI generate byte-identical output.
- CI runs `make proto-check`, which regenerates this folder and fails if
  anything differs from what is committed.

## Additional notes

With many contributors and an air-gapped build environment, I would prefer a 
hermetic build system (for example Nix or Bazel) to generate at build time 
from pinned toolchains.
