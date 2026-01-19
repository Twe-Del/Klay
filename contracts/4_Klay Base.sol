// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BaseStorage {
    // Variable to hold the name assigned at deployment
    string public contractName;
    
    // Variable to hold a number
    uint256 private storedValue;

    // Event to log changes
    event ValueChanged(uint256 newValue);

    // Constructor: Runs only once when you deploy.
    // Input your "random name" here.
    constructor(string memory _deployName) {
        contractName = _deployName;
    }

    // Function to update the number
    function store(uint256 _num) public {
        storedValue = _num;
        emit ValueChanged(_num);
    }

    // Function to read the number
    function retrieve() public view returns (uint256) {
        return storedValue;
    }
}