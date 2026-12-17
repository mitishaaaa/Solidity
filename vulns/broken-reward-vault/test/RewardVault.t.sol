
// import "forge-std/Test.sol";
// import "../src/RewardVault.sol";

// contract RewardVaultTest is Test {
//     RewardVault vault;

//     address alice = makeAddr("alice");

//     function setUp() public {
//         vault = new RewardVault();

//         // Give Alice 2 ETH to start with
//         vm.deal(alice, 2 ether);

//         // Fund the vault with 1 ETH for rewards
//         vault.fundRewards{value: 1 ether}();

//         // Alice deposits 1 ETH
//         vm.prank(alice);
//         vault.deposit{value: 1 ether}();
//     }

//     function testAliceCanClaimTwice() public {
//         uint256 balanceBefore = alice.balance;

//         // Alice claims for the first time
//         vm.prank(alice);
//         vault.claim();

//         // Alice claims AGAIN
//         vm.prank(alice);
//         vault.claim();

//         uint256 balanceAfter = alice.balance;

//         // Alice received 0.2 ETH instead of 0.1 ETH
//         assertEq(balanceAfter - balanceBefore, 0.2 ether);
//     }
// }


 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/RewardVault.sol";

contract RewardVaultTest is Test {
    RewardVault vault;

    address alice = makeAddr("alice");

    function setUp() public {
        vault = new RewardVault();

        vm.deal(alice, 2 ether);

        vault.fundRewards{value: 1 ether}();

        vm.prank(alice);
        vault.deposit{value: 1 ether}();
    }

    function testAliceCanClaimOnce() public {
        uint256 balanceBefore = alice.balance;

        vm.prank(alice);
        vault.claim();

        assertEq(alice.balance - balanceBefore, 0.1 ether);
        assertEq(vault.rewards(alice), 0);
    }

    function testAliceCannotClaimTwice() public {
        vm.prank(alice);
        vault.claim();

        vm.prank(alice);
        vm.expectRevert("No rewards");
        vault.claim();
    }

    function testAliceReceivesCorrectReward() public {
        assertEq(vault.rewards(alice), 0.1 ether);
    }
}
