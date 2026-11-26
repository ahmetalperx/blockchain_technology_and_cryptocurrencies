// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title AlperCoin (ALPER)
 * @notice Laboratory Exercise 5 - Assignment 2 (FERIT)
 * 
 * Token Specifications:
 * - Token Name: AlperCoin
 * - Token Symbol: ALPER
 * - Initial Supply: 200 tokens (minted to the deployer)
 * - Standard: ERC-20 (OpenZeppelin)
 * - Mintable: Can mint additional tokens by the contract owner
 * 
 * Note on OpenZeppelin versions in Remix:
 * - If using OpenZeppelin v5.x: constructor() ERC20("AlperCoin", "ALPER") Ownable(msg.sender)
 * - If using OpenZeppelin v4.x (as in Lab Figure 20): constructor() ERC20("AlperCoin", "ALPER") Ownable()
 */

contract AlperCoin is ERC20, Ownable {

    constructor() 
        ERC20("AlperCoin", "ALPER") 
        Ownable(msg.sender) 
    {
        // Mint initial supply of 200 tokens to contract deployer
        _mint(msg.sender, 200 * 10 ** decimals());
    }

    // Allows the contract owner to mint additional tokens
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

}
