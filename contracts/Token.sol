// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "./Blacklistable.sol";

contract BMDAOToken is ERC20, Pausable, Blacklistable {
    address public ownern;
    address public  tokenTaxAddress; 

    IERC20 public money;

    //using SafeMath for uint256;

    uint public maximunSupply = 1000000000 * 10**decimals();

    constructor(address _moneyAddress,  address _tokenTaxAddress) ERC20("BM DAO", "BMT") Blacklistable(msg.sender){
        // Mint some initial tokens to the deployer
        ownern = msg.sender;
        tokenTaxAddress = _tokenTaxAddress;
        money = IERC20(_moneyAddress);

       //uint256 initialMint = (1 * maximunSupply).div(100);
        uint256 initialMint = (30 * maximunSupply) / 100;
        _mint(ownern, initialMint);

    }

    // modifier onlyOwner() {
    //     require(msg.sender == owner, "Not the owner");
    //     _;
    // }

    function pause() external onlyOwner {
        _pause();
    }
    

    function unpause() external onlyOwner {
        _unpause();
    }

    function chengeTokenTaxAddress(address _tokenTaxAddress) external onlyOwner{
         tokenTaxAddress = _tokenTaxAddress;
    }

    

    function changeMoney(address _moneyAddress) external onlyOwner {
         money = IERC20(_moneyAddress);
    }

    // function transferOwnership(address _ownerAddress) external onlyOwner {
    //     owner = _ownerAddress;
    // }


    function mint (uint256 amount) public whenNotPaused {
        require(totalSupply() < maximunSupply, "maximum supply reached");
        require(money.allowance(msg.sender, address(this)) >= amount, "Not enough allowance");
        money.transferFrom(msg.sender, ownern, amount);
        _mint(msg.sender, amount * 1000);
        
    }

    function transfer(address to, uint256 amount) public onlyNotBlacklisted(msg.sender) override returns (bool) {
        require(to != address(0), "ERC20: transfer to the zero address");

        //uint256 adminShare = (2 * amount).div(100);// Split the amount in half
        uint256 adminShare = (2 * amount) / 100;// Split the amount in half
        uint256 recipientShare = amount - adminShare;

        _transfer(_msgSender(), to, recipientShare); // Transfer to the recipient
        _transfer(_msgSender(), tokenTaxAddress, adminShare); // Transfer to the admin

        return true;
    }
    
}