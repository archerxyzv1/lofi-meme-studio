<p align="center">
  <img src="icon.webp" alt="Lofi Meme Studio" width="120">
</p>

<h1 align="center">Lofi Meme Studio</h1>

<p align="center">
  A free meme maker for Lofi the Yeti and the Lofi community.<br>
  Make a meme in under a minute, publish it to the community gallery, and mint it as an NFT on Sui testnet.
</p>

<p align="center">
  <a href="https://winterplay.online/memestudio/"><img src="https://img.shields.io/badge/Open%20the%20Studio-winterplay.online%2Fmemestudio-16A34A" alt="Open the Studio"></a>
  <a href="https://x.com/lofitheyeti"><img src="https://img.shields.io/badge/Lofi%20on%20X-%40lofitheyeti-black" alt="Lofi on X"></a>
  <img src="https://img.shields.io/badge/Sui-Testnet-4DA2FF" alt="Sui Testnet">
  <img src="https://img.shields.io/badge/Storage-Walrus-7C5CFF" alt="Walrus storage">
</p>

---

## About

Lofi Meme Studio is a browser-based meme maker built for Lofi the Yeti and the Lofi community. It runs entirely on the web: no installs, no design skills needed, and nothing to pay. Pick a character, add elements and text, and export a polished meme, or publish it to the built-in community gallery where members vote on their favourites.

Any published meme can be minted as an NFT on **Sui testnet**, free of charge beyond testnet gas. The meme image is stored on **Walrus**, the decentralized storage network built on Sui, and the NFT itself is created by a custom Move contract written for this project.

The Studio is a [CLAY Hackathon III](https://hackathon.lofitheyeti.com) entry in the Free Entry track. It is the builder's second entry in the same hackathon, submitted with the organisers' written permission (confirmed by the Lofi team by email on 27 November 2026).

## Contents at a glance

| Content | Count |
| --- | --- |
| Stickers | 112 (3 packs) |
| Elements | 511 (9 categories) |
| Winter scene backgrounds | 100 |
| Solid colour backgrounds | 20 |
| Fonts | 9 |
| Text effects | 10 |
| Ready-made templates | 15 |

## The Studio (editor)

### Backgrounds

- **100 winter scenes**: aurora skies, cabins, fjords, icefields, frozen lakes, pine forests and villages, all in Lofi's snowy world.
- **20 solid colours** for clean, bold memes.

### Stickers (112)

Three packs, all transparent PNG/WebP artwork ready to drop onto the canvas:

- **Characters (50)**: Lofi in different moods, poses and outfits.
- **Original (50)**: built from the original Lofi face artwork, the flat cartoon face with the blue mask, sideways oval eyes and spiky white fur, on a range of bodies and poses.
- **Walrus (12)**: an official-art pack collected from Walrus and Sui sources, cut out one by one: AI Card, Aurora, Charging, Coins, Hackathon, Listed, Open Arms, Peace, Pointing, Salute, Sitting and W Coin. Aurora is the 3D Walrus mascot with iridescent goggles.

### Elements (511)

Nine categories, shown in the Studio's element browser:

| Category | Count | What is in it |
| --- | --- | --- |
| Winter | 92 | Snow, ice, scarves, trees, cabins and cold-weather props |
| Funny | 84 | Comic props and joke items |
| Props | 72 | Everyday objects, signs and accessories |
| General | 69 | Mixed everyday shapes and items |
| Bursts | 64 | Starbursts, flashes and impact shapes |
| Speech | 45 | Speech and thought bubbles |
| Shapes | 42 | Plain shapes, frames and blocks |
| Faces | 32 | Eyes, mouths and expressions |
| Sui & Walrus | 11 | Official Sui droplet and logo (blue, black, white) and Walrus monogram, logotype and token |

There are no emoji anywhere in the Studio. Every element is real artwork.

### Text

- **9 fonts**, from rounded and friendly (Baloo 2) to heavy poster faces (Archivo Black, Anton).
- **10 text effects**: outline, shadow, hard shadow, glow, neon, extrude, highlight, gradient, retro and emboss.
- Add as many text layers as you like; each has its own font, size, colour and effect.

### Templates

**15 ready-made templates** with the layout already composed, so a good meme takes seconds: swap the text, adjust a sticker, export.

### Layer tools

Every sticker, element and text block is a layer. Layers can be:

- moved by dragging, resized and rotated with on-canvas handles
- flipped horizontally
- duplicated or deleted
- reordered (brought forward or sent back) so items stack exactly how you want

### Export

- **Download PNG** renders the canvas to a PNG file at any time.
- Note: work in progress is not saved. If you leave or reload the Studio, the canvas starts empty, so export or publish before you go.

## Community gallery

Published memes live in a public gallery built into the site:

- **Tabs**: ALL, TRENDING, NEWEST, TOP VOTED and MINTED.
- **Search** by title or creator, plus filters for your own memes, today and this week.
- **Voting**: one heart per signed-in member per meme. The rules also block a creator from voting on their own meme.
- **Reporting**: any member can report a meme; at 3 reports it is hidden automatically.
- **Owner delete**: creators can remove their own memes at any time.
- **NFT badge**: minted memes carry an NFT badge on their gallery card.
- **Share to X**: every meme has a share button with the text and links prefilled.

## Accounts and sign-in

An account is your email identity; a wallet is something you link to it afterwards. Three ways in:

- **Google** sign-in.
- **Email and password** sign-in.
- **Sui wallet** sign-in, using any Wallet Standard wallet (for example Slush). The site shows a short statement, the wallet signs it with `signPersonalMessage`, and the signature is verified against the Sui network before a session is created. The statement is bound to this site's domain, carries a single-use random nonce, and expires after 5 minutes, so a captured signature cannot be replayed elsewhere.

## Profiles and wallet linking

- A full **profile page** (not a pop-up): your bio, your published memes, your minted pieces.
- **Edit profile** to change your bio.
- **Profile picture**: set it from any of your own published memes, free. If that meme is minted, your picture settings note that the picture is an NFT.
- **Wallet linking**: link one Sui wallet to your account from your profile. One wallet can belong to only one account; the link is claimed in a database transaction, so two accounts can never hold the same wallet. Attempts to link a wallet that is already claimed are refused with a clear message.
- **Unlinking**: if you are signed in with Google or email, unlinking simply removes the wallet. If your session is wallet-only, unlinking signs you out, because the wallet was your sign-in.

## Minting on Sui testnet

1. Sign in and open the Studio.
2. Make a meme and choose **Publish** to add it to the gallery.
3. On your published meme, choose **Mint as NFT**.
4. The meme is rendered as a 1080px PNG and uploaded to Walrus (testnet).
5. Confirm the transaction in your Sui wallet. The NFT is minted to your address, the gallery card gets its NFT badge, and the meme appears under the MINTED tab.

Minting is free: there is no mint fee, only testnet gas (about 0.004 SUI per mint).

### On-chain details

| Item | Value |
| --- | --- |
| Network | Sui testnet |
| Move package | `0x36460b74c6effff87de5fcfc849f22a1d88d6b039b1b85ad7b1c16988b0a1910` |
| Module | `lofi_meme` |
| Entry function | `mint(name, description, image_url, blob_id)` |
| Image storage | Walrus testnet, stored for 5 epochs |

### Proof it works

The first meme minted from the live site, **"HODL"**, on Sui testnet:

- NFT object: [0x0c5b74ab...e75](https://suiscan.xyz/testnet/object/0x0c5b74ab57b0c6551d312156cb130f46bf6b509bc21e9dbaf0b02bee6c894e75)
- Mint transaction: [QgrgnYNv...77EY](https://suiscan.xyz/testnet/tx/QgrgnYNviGgdTwJjmKYBnai1xoatGVcD2TrFEJn77EY)

## Tech stack

| Layer | Choice |
| --- | --- |
| Front end | Single-page app in plain HTML, CSS and JavaScript, no build step |
| Accounts | Firebase Authentication (Google, email, and wallet sessions) |
| Data | Cloud Firestore (gallery, votes, profiles, wallet links) |
| Wallet connection | Wallet Standard (`@mysten/wallet-standard` 0.22.1) |
| Sui integration | `@mysten/sui` 3.0.1: signature verification, transactions, network queries |
| Image storage for NFTs | Walrus testnet publisher and aggregator |
| Smart contract | Move package `lofi_meme`, published on Sui testnet |
| Hosting | Vercel, also served at winterplay.online/memestudio |

## Security notes

- Firestore security rules validate every write: meme fields and sizes are checked on publish, vote changes can only add the voter's own id, and a creator cannot add their own vote to their own meme.
- Wallet links are one-per-account and one-per-wallet, enforced inside a transaction, and the link records can only be read by their owner.
- Wallet sign-in statements are domain-bound, single-use and short-lived, and signatures are verified against the Sui network.
- Profile fields are length-capped in the rules, so stored data cannot be padded or abused.

## Run it locally

The site is fully static. Serve the folder with any static file server:

```bash
npx serve .
# or
python3 -m http.server 8000
```

Then open the local address in your browser. Opening `index.html` as a file will not work, because the app loads ES modules.

## Project structure

| Path | What it is |
| --- | --- |
| `index.html` | The whole app: landing page, Studio, gallery and profile |
| `assets/` | Sticker packs, elements and their data file, scene backgrounds, icons |
| `assets/walrus-pack/` | The Walrus sticker pack and the Sui & Walrus elements |
| `contracts/` | The `lofi_meme` Move package: source, tests, publish record and build notes |
| `firestore.rules` | The Firestore security rules for the gallery, votes, profiles and wallet links |
| `icon.webp` | Studio icon |
| `vercel.json` | Routing for the clean `/studio`, `/gallery` and `/profile` paths |

## Testnet today, mainnet when it is time

The mint runs on Sui testnet on purpose: the Studio is free for everyone, and testnet keeps minting free while the project is judged and tested. The contract and the mint flow are network-agnostic, so moving to mainnet later means publishing the same Move package on mainnet and pointing the site at mainnet endpoints and Walrus mainnet.

## Links

- Live site: [winterplay.online/memestudio](https://winterplay.online/memestudio/)
- Also served at: [lofi-meme-studio.vercel.app](https://lofi-meme-studio.vercel.app)
- Lofi the Yeti on X: [@lofitheyeti](https://x.com/lofitheyeti)
- Lofi's site: [hackathon.lofitheyeti.com](https://hackathon.lofitheyeti.com)
- Builder on X: [@0xArcherxyz](https://x.com/0xArcherxyz)

---

<p align="center">
  Built by <a href="https://x.com/0xArcherxyz">Archer</a> · Made for Lofi the Yeti and the Lofi community.
</p>
