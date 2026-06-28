//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../src/DominionNFT.sol";
import "forge-std/Test.sol";

contract DominionNFTTest is Test {
    DominionNFT nft;
    address user = address(1);

    function setUp() public {
        nft = new DominionNFT("ipfs://test/");
    }
    function testMintNFT() public {
        nft.mint(user);
        assertEq(nft.ownerOf(1), user);
    }
    function testOnlyOwnerCanMint() public {
        vm.prank(user);
        vm.expectRevert();
        nft.mint(user);
    }
}