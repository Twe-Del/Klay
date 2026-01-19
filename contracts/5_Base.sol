// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BaseRandomToken {
    // Stores the name you input at deploy
    string public contractName;
    
    // Stores the automatically generated random supply
    uint256 public totalSupply;

    // Event to show the generated supply in logs
    event SupplyGenerated(uint256 randomAmount);

    constructor(string memory _deployName) {
        contractName = _deployName;

        // Generate a pseudo-random number based on timestamp and sender
        // Range: between 1,000 and 1,000,000
        uint256 pseudoRandom = uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, _deployName)));
        totalSupply = (pseudoRandom % 1000000) + 1000;

        emit SupplyGenerated(totalSupply);
    }
}