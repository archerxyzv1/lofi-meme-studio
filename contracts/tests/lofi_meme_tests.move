/// Unit tests for the Lofi Meme Studio NFT package.
#[test_only]
module lofi_meme::lofi_meme_tests;

use lofi_meme::lofi_meme::{Self, Meme};
use std::string;
use sui::object;
use sui::test_scenario;

const CREATOR: address = @0xA;
const OTHER: address = @0xB;

fun sample_name(): string::String {
    string::utf8(b"Test Meme")
}

fun sample_description(): string::String {
    string::utf8(b"A test meme")
}

fun sample_image_url(): string::String {
    string::utf8(b"https://aggregator.walrus-testnet.walrus.space/v1/blobs/abc123")
}

fun sample_blob_id(): string::String {
    string::utf8(b"abc123")
}

#[test]
fun test_mint_creates_nft_for_sender() {
    let mut scenario = test_scenario::begin(CREATOR);
    {
        lofi_meme::mint(
            sample_name(),
            sample_description(),
            sample_image_url(),
            sample_blob_id(),
            test_scenario::ctx(&mut scenario),
        );
    };
    test_scenario::next_tx(&mut scenario, CREATOR);
    {
        let meme = test_scenario::take_from_sender<Meme>(&scenario);
        assert!(meme.name() == sample_name(), 0);
        assert!(meme.description() == sample_description(), 1);
        assert!(meme.image_url() == sample_image_url(), 2);
        assert!(meme.blob_id() == sample_blob_id(), 3);
        assert!(meme.creator() == CREATOR, 4);
        test_scenario::return_to_sender(&scenario, meme);
    };
    test_scenario::end(scenario);
}

#[test]
fun test_two_mints_are_distinct_objects() {
    let mut scenario = test_scenario::begin(CREATOR);
    {
        lofi_meme::mint(
            sample_name(),
            sample_description(),
            sample_image_url(),
            sample_blob_id(),
            test_scenario::ctx(&mut scenario),
        );
    };
    test_scenario::next_tx(&mut scenario, CREATOR);
    {
        lofi_meme::mint(
            sample_name(),
            sample_description(),
            sample_image_url(),
            sample_blob_id(),
            test_scenario::ctx(&mut scenario),
        );
    };
    test_scenario::next_tx(&mut scenario, CREATOR);
    {
        let first = test_scenario::take_from_sender<Meme>(&scenario);
        let second = test_scenario::take_from_sender<Meme>(&scenario);
        assert!(object::id(&first) != object::id(&second), 0);
        assert!(first.creator() == CREATOR, 1);
        assert!(second.creator() == CREATOR, 2);
        test_scenario::return_to_sender(&scenario, first);
        test_scenario::return_to_sender(&scenario, second);
    };
    test_scenario::end(scenario);
}

#[test]
fun test_mint_records_the_actual_sender() {
    let mut scenario = test_scenario::begin(CREATOR);
    {
        lofi_meme::mint(
            sample_name(),
            sample_description(),
            sample_image_url(),
            sample_blob_id(),
            test_scenario::ctx(&mut scenario),
        );
    };
    test_scenario::next_tx(&mut scenario, OTHER);
    {
        // The meme was transferred to CREATOR (the minter), not to the
        // current sender (OTHER), so take it from CREATOR's address.
        let meme = test_scenario::take_from_address<Meme>(&scenario, CREATOR);
        assert!(meme.creator() == CREATOR, 0);
        test_scenario::return_to_address(CREATOR, meme);
    };
    test_scenario::end(scenario);
}
