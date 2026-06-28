//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/DominionNFT.sol";

contract MintDominionNFT is Script {
    function run() external {
        vm.startBroadcast();
        DominionNFT nft = DominionNFT(0xdA4833F9081D29D30B9CF0ab603A448847C20208);
        nft.mint(0x74c7BAE2907602c645974c6640e10BdbfA9c2d1D);
        vm.stopBroadcast();
    }
}