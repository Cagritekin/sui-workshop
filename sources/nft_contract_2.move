/*
/// Module: nft_contract_2
module nft_contract_2::nft_contract_2;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module nft_contract_2::nft_contract_2;

use std::string::String;

public struct NFT has key, store {
    id: UID,
    name: String,
    url: String,

}


public entry fun mint(name: String, url: String, ctx: &mut TxContext){
    let nft = NFT{
        id: object::new(ctx),
        name,
        url
    };

    transfer::public_transfer(nft,  ctx.sender());

}




