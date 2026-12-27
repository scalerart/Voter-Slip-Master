# Build Verification — v5.8.0

- Python syntax compilation: passed.
- Python unit tests: 48/48 passed.
- Synthetic standard PDF benchmark: 1,860 slips / 310 pages / 6-up in 4.28 seconds.
- Synthetic uploaded-template benchmark: 1,860 slips / 310 pages / 6-up in 6.07 seconds.
- TypeScript/Electron/Windows installer: not verified in this environment because npm dependency installation timed out; run `npm install`, `npm run check`, then `npm run dist:win` on the Windows build machine.

Benchmarks are controlled synthetic measurements, not a guarantee for every computer or every voter-list PDF.
