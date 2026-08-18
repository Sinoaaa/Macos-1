# Two-day execution plan

The goal is evidence, not broad compatibility: one reproducible D3D11 program should start through the project launcher.

## Day 1 — establish the runtime

### Morning

1. Run `make check` and `make doctor`.
2. Install only the missing prerequisites after reviewing the diagnostic output.
3. Run `make fetch`.
4. Choose the Wine path:
   - fastest: point `WINE64_BIN` and `WINE_BUILD_PATH` at a compatible existing macOS Wine build;
   - source path: run `make wine` and fix host dependency discovery.

### Afternoon

1. Run `make prefix`.
2. Run `make smoke`; require `cmd /c ver` to complete.
3. Save Wine logs and the exact versions used.
4. Do not import DWProton patches yet. Keep the base runtime measurable.

### Day 1 exit criteria

- A repeatable prefix can be created.
- Wine runs a built-in 64-bit Windows command.
- Build and runtime paths are recorded in `.env.local`.

## Day 2 — add Direct3D 11

### Morning

1. Build LLVM 15 with `make llvm`, or set `NATIVE_LLVM_PATH` to a compatible existing build.
2. Run `make dxmt`.
3. Run `make install-dxmt`.
4. Verify the prefix contains the DXMT DXGI and D3D DLLs.

### Afternoon

1. Run a small, redistributable D3D11 sample using `scripts/run.sh`.
2. Enable DXMT logging and capture the first actionable failure.
3. Fix only the shortest blocking path.
4. Record the outcome in `docs/COMPATIBILITY.md`.

### Day 2 exit criteria

- DXMT builds against the chosen Wine build.
- A D3D11 process reaches DXMT initialization.
- Success or failure is reproducible from a clean prefix.

## If the schedule slips

Prioritize the Wine smoke test over DXMT, and DXMT initialization over game compatibility. Do not start D3D12, Steam integration, GUI work, code signing, or broad DWProton patch import during this sprint.
