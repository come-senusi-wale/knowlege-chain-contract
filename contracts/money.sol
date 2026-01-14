// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract WaleToken is ERC20, Pausable {
    address public owner;

    constructor() ERC20("WaleToken", "WAL") {
        // Mint some initial tokens to the deployer
        owner = msg.sender;
        _mint(msg.sender, 1000000 * 10**decimals());

    }

}