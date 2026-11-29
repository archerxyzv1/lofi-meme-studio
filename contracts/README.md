# lofi_meme — Lofi Meme Studio "Mint as NFT" Move package

Sui **TESTNET ONLY**. Direct owned-object NFT mint with a Sui Display object.
Image lives on Walrus; the NFT stores the aggregator URL + blob id.

## Status (2026-11-25)

- Package source written: `Move.toml`, `sources/lofi_meme.move`,
  `tests/lofi_meme_tests.move`.
- **BUILT, TESTED, AND PUBLISHED ON SUI TESTNET.** `sui move build` exit 0,
  `sui move test` 3/3 pass, faucet-funded, dry-run then real publish —
  all done 2026-11-25. Package `0x36460b74c6effff87de5fcfc849f22a1d88d6b039b1b85ad7b1c16988b0a1910`.
- Build record: `BUILD_RECORD.md` (package id, digests, gas, Publisher +
  UpgradeCap ids, Display V2 ids, dev address, Suiscan links).

## Why the CLI install stopped

The official Sui install page fetched in this session did not pass a
safety check, so no installer script or binary was downloaded or run.
Before continuing, the install source needs to be re-authorized in the
parent agent's own words, or the CLI installed by hand from
docs.sui.io (suiup, `suiup install sui@testnet`).

## Next steps (once the CLI is installed)

1. `sui move build` and `sui move test` in this directory; fix any errors.
2. Create a FRESH dev keypair for this work only
   (`sui client new-address ed25519`), switch client to testnet, fund it
   from the testnet faucet, confirm the balance.
3. `sui client publish --dry-run` — record the exact gas estimate.
4. `sui client publish` to TESTNET only — record package id, tx digest,
   exact gas used, Publisher + UpgradeCap object ids, Suiscan testnet link.
5. Verify on-chain: read the package back, confirm module `lofi_meme`
   and its `mint` function exist. Do NOT call mint (no test mint yet).
6. Write `BUILD_RECORD.md` with all of the above, then hand the package
   id to the Studio build (see `../lofi-games/meme-studio/sui-mint-plan.md`).

## Rules

- Never publish to mainnet from this directory without Archer's explicit
  approval. The production package must be published from his own wallet
  so he owns the Publisher + UpgradeCap.
- No "game/games" and no "Archer" in code or on-chain metadata users see.
  Display creator is "Lofi Meme Studio"; project URL is
  https://lofi-meme-studio.vercel.app/ .
- Open mint in v1: anyone can mint any meme, unlimited times, no supply
  cap, no royalties. Say so plainly; scarcity needs a v2 design.
