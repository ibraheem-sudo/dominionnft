//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/DominionNFT.sol";

contract DeployDominionNFT is Script {
    function run() external {
        vm.startBroadcast();
        new DominionNFT("ipfs://bafybeibvm6pfgx3hp7dx6h7fcr772p3flgp6tazss63xigbka7gnuqhylq/1.json");
        vm.stopBroadcast();
    }
}