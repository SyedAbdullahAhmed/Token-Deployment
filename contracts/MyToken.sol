// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// OpenZeppelin battle-tested implementations
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MyToken
 * @notice Standard ERC-20 with:
 *  - Fixed initial supply minted to deployer
 *  - Owner-only minting (optional future supply)
 *  - Anyone can burn their own tokens (reduces total supply)
 *
 * Decimals default to 18 (ERC-20 convention). Do not override unless you have a strong reason.
 */
contract MyToken is ERC20, ERC20Burnable, Ownable {
    /**
     * @param initialSupplyWholeTokens Initial supply in WHOLE tokens (e.g., "1000000" for 1M).
     *        The contract converts to 18-decimal units internally.
     */
    constructor(uint256 initialSupplyWholeTokens)
        ERC20("Abd-Token", "ABTK")
        Ownable(msg.sender) // OZ >= v5 constructor needs initial owner
    {
        // Convert whole tokens to 18‑decimals
        uint256 initialSupply = initialSupplyWholeTokens * 10 ** decimals();
        _mint(msg.sender, initialSupply);
    }

    /**
     * @notice Mint new tokens to an address (owner only).
     * @dev Amount must be in 18-decimal units (use parseUnits on the client side).
     */
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}


