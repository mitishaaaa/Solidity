
// contract RewardVault {
//     mapping(address => uint256) public deposits;
//     mapping(address => uint256) public rewards;

//     // Anyone can fund the reward pool
//     function fundRewards() external payable {
//         require(msg.value > 0, "No funding");
//     }

//     // Users deposit ETH and earn a 10% reward
//     function deposit() external payable {
//         require(msg.value > 0, "No deposit");

//         deposits[msg.sender] += msg.value;
//         rewards[msg.sender] += msg.value / 10;
//     }

//     function claim() external {
//         uint256 amount = rewards[msg.sender];

//         require(amount > 0, "No rewards");

//         // INTENTIONAL BUG:
//         // We pay the reward but never reset the user's reward balance.

//         (bool success, ) = payable(msg.sender).call{value: amount}("");

//         require(success, "Payment failed");
//     }
// }


 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardVault {
    mapping(address => uint256) public deposits;
    mapping(address => uint256) public rewards;

    function fundRewards() external payable {
        require(msg.value > 0, "No funding");
    }

    function deposit() external payable {
        require(msg.value > 0, "No deposit");

        deposits[msg.sender] += msg.value;
        rewards[msg.sender] += msg.value / 10;
    }

    function claim() external {
        uint256 amount = rewards[msg.sender];

        require(amount > 0, "No rewards");

        // FIX: update state BEFORE transferring ETH
        rewards[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");

        require(success, "Payment failed");
    }
}
