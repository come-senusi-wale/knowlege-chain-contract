// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

contract Blacklistable is Ownable {
    mapping(address => bool) private blacklist;

    event AddressBlacklisted(address indexed account);
    event AddressUnblacklisted(address indexed account);

    modifier onlyNotBlacklisted(address account) {
        require(!isBlacklisted(account), "Address is blacklisted");
        _;
    }

    constructor(address initialOwner) Ownable(initialOwner) {}

    function blacklistAddress(address account) external onlyOwner {
        blacklist[account] = true;
        emit AddressBlacklisted(account);
    }

    function unblacklistAddress(address account) external onlyOwner {
        blacklist[account] = false;
        emit AddressUnblacklisted(account);
    }

    function isBlacklisted(address account) public view returns (bool) {
        return blacklist[account];
    }
}