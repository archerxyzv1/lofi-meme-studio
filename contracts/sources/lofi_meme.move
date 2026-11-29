/// Lofi Meme Studio: "Mint as NFT" package (Sui Testnet).
///
/// A meme built in the Studio is uploaded to Walrus, then minted here as a
/// plain owned-object NFT (`Meme`) and transferred straight to the minter.
/// A Sui Display object (Display V2, via `sui::display_registry`) makes the
/// NFT render in wallets and explorers.
///
/// Display V1 (`sui::display::new_with_fields`) is no longer callable on
/// current framework versions (it aborts with ENoLongerSupported), so the
/// Display is created with a one-time `create_display` call right after
/// publishing, per the official Display V2 pattern.
///
/// TESTNET ONLY. No real money, no mainnet. The production package must be
/// published from Archer's own wallet so he owns the Publisher + UpgradeCap.
module lofi_meme::lofi_meme;

use std::string::{Self, String};
use sui::display_registry::{Self, DisplayRegistry};
use sui::object;
use sui::package::{Self, Publisher};
use sui::transfer;

/// One-time witness for this package.
public struct LOFI_MEME has drop {}

/// A meme minted as an NFT.
/// `image_url` points at the Walrus aggregator for the uploaded PNG;
/// `blob_id` is the Walrus blob id; `creator` is the minter's address.
public struct Meme has key, store {
    id: UID,
    name: String,
    description: String,
    image_url: String,
    blob_id: String,
    creator: address,
}

// -- Accessors ---------------------------------------------------------------

public fun name(meme: &Meme): String {
    meme.name
}

public fun description(meme: &Meme): String {
    meme.description
}

public fun image_url(meme: &Meme): String {
    meme.image_url
}

public fun blob_id(meme: &Meme): String {
    meme.blob_id
}

public fun creator(meme: &Meme): address {
    meme.creator
}

// -- Init: claim Publisher ---------------------------------------------------
// The Display (V2) cannot be created in `init`: the DisplayRegistry is a
// shared object (0xd) and `init` receives no object arguments. Call
// `create_display` once, right after publishing.

fun init(otw: LOFI_MEME, ctx: &mut TxContext) {
    let publisher = package::claim(otw, ctx);
    transfer::public_transfer(publisher, ctx.sender());
}

// -- Display (V2) ------------------------------------------------------------

/// Create the Display object for `Meme`. Call exactly once, right after
/// publishing: the registry holds a single Display per type, so a second
/// call aborts. Kept as `entry` (not `public`) so a later package upgrade
/// can remove it. The DisplayCap goes to the caller, who keeps it to
/// update the fields later. Called as:
/// `sui client call --package <PACKAGE_ID> --module lofi_meme
///  --function create_display --args 0xd <PUBLISHER_OBJECT_ID>`
entry fun create_display(
    registry: &mut DisplayRegistry,
    publisher: &mut Publisher,
    ctx: &mut TxContext,
) {
    let (mut display, cap) = display_registry::new_with_publisher<Meme>(
        registry,
        publisher,
        ctx,
    );
    display.set(&cap, string::utf8(b"name"), string::utf8(b"{name}"));
    display.set(
        &cap,
        string::utf8(b"description"),
        string::utf8(b"{description}"),
    );
    display.set(
        &cap,
        string::utf8(b"image_url"),
        string::utf8(b"{image_url}"),
    );
    display.set(
        &cap,
        string::utf8(b"project_url"),
        string::utf8(b"https://lofi-meme-studio.vercel.app/"),
    );
    display.set(
        &cap,
        string::utf8(b"creator"),
        string::utf8(b"Lofi Meme Studio"),
    );
    display.share();
    transfer::public_transfer(cap, ctx.sender());
}

// -- Mint --------------------------------------------------------------------

/// Mint a meme as an NFT and send it to the caller.
/// Anyone can mint any meme, unlimited times; there is no supply cap,
/// no royalty and no on-chain 1/1 enforcement in v1.
public fun mint(
    name: String,
    description: String,
    image_url: String,
    blob_id: String,
    ctx: &mut TxContext,
) {
    let meme = Meme {
        id: object::new(ctx),
        name,
        description,
        image_url,
        blob_id,
        creator: ctx.sender(),
    };
    transfer::public_transfer(meme, ctx.sender());
}
