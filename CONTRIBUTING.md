# Contributing

## Local validation

Before opening a pull request, run:

```bash
make bootstrap
make test-smoke
```

For full Apple Maps flows:

```bash
RUN_MAPS_NETWORK_TESTS=true make test-full
```

## Test design rules

- Keep selectors inside screen objects under `MapsUITests/Framework/Maps`.
- Keep tests readable and business-flow oriented.
- Do not commit API keys or `.env` files.
- Network-dependent Apple Maps search/route tests must be opt-in.
- Add screenshots for meaningful UI checkpoints.
- Prefer stable public landmarks over private or personalized locations.
