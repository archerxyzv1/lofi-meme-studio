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
</p>

---

## About

Lofi Meme Studio is a browser-based meme maker built for Lofi the Yeti and the Lofi community. It runs entirely on the web: no installs, no design skills needed. Pick a character, add elements and text, and export a polished meme, or publish it to the built-in community gallery where members vote on their favourites.

Any published meme can be minted as an NFT on **Sui testnet**, free of charge beyond testnet gas. The meme image is stored on **Walrus**, the decentralized storage network, and the NFT is created by a custom Move contract.

This project is a [CLAY Hackathon III](https://hackathon.lofitheyeti.com) entry (Free Entry track), submitted as a second entry by the same builder, with the organisers' written permission.

## What's inside

- **112 stickers** — 50 Lofi character stickers, 50 Original stickers drawn from the original Lofi artwork, and a 12-piece official Walrus sticker pack
- **511 elements** in 8 categories (funny, general, winter, faces, bursts, props, speech, shapes), including a Sui & Walrus category with official Sui and Walrus logos
- **100 winter scenes**, 20 solid colours, 9 fonts, 10 text effects and 15 ready-made templates
- A full layer editor: drag, resize, rotate, reorder, duplicate and delete layers
- One-click export as PNG

## Community gallery

- Sign in with Google, email, or a Sui wallet (wallet sign-in uses a signed personal message, verified against the Sui network)
- Publish memes to the public gallery (ALL / TRENDING / NEWEST / TOP VOTED / MINTED tabs, plus search and time filters)
- One heart vote per member per meme, reporting with automatic hiding, and owner delete
- A personal profile page: bio, your memes, and a profile picture you can set from any of your own memes
- Link a Sui wallet to your account (one wallet per account, enforced)

## Minting on Sui testnet

1. Sign in and open the Studio.
2. Make a meme and choose **Publish** to add it to the gallery.
3. On your published meme, choose **Mint as NFT**.
4. The meme is rendered as a 1080px PNG and stored on Walrus (testnet).
5. Confirm the transaction in your Sui wallet. The NFT is minted to your address and the meme gets its **NFT** badge in the gallery.

Minting is free: there is no mint fee, only testnet gas (about 0.004 SUI). A minted meme can also be set as your profile picture, marked as an NFT in your profile settings.

### On-chain details

| Item | Value |
| --- | --- |
| Network | Sui testnet |
| Move package | `0x36460b74c6effff87de5fcfc849f22a1d88d6b039b1b85ad7b1c16988b0a1910` |
| Module | `lofi_meme` |
| Entry function | `mint(name, description, image_url, blob_id)` |
| Image storage | Walrus testnet (5 epochs) |

## Tech

- Single-page web app in plain HTML, CSS and JavaScript (no build step)
- Firebase Authentication and Cloud Firestore for accounts, gallery and votes
- Sui TypeScript SDK (`@mysten/sui`) and Wallet Standard (`@mysten/wallet-standard`) for wallet discovery, message signing and transactions
- Walrus for decentralized image storage

## Run it locally

The site is fully static. Serve the folder with any static file server:

```bash
npx serve .
# or
python3 -m http.server 8000
```

Then open the local address in your browser. (Opening `index.html` as a file will not work, because the app loads ES modules.)

## Project structure

| Path | What it is |
| --- | --- |
| `index.html` | The whole app: landing page, Studio, gallery and profile |
| `assets/` | Stickers, elements, scenes, fonts and data files |
| `icon.webp` | Studio icon |
| `vercel.json` | Routing for the clean `/studio`, `/gallery` and `/profile` paths |

## Links

- Live site: [winterplay.online/memestudio](https://winterplay.online/memestudio/)
- Also served at: [lofi-meme-studio.vercel.app](https://lofi-meme-studio.vercel.app)
- Lofi the Yeti on X: [@lofitheyeti](https://x.com/lofitheyeti)
- CLAY Hackathon: [hackathon.lofitheyeti.com](https://hackathon.lofitheyeti.com)

---

<p align="center">
  Built by <a href="https://x.com/0xArcherxyz">Archer</a> · Made for Lofi the Yeti and the Lofi community.
</p>
