// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
// import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract SimpleNFT is ERC721, Ownable {
    IERC20 public usdc;

    address public treasury;
    uint256 public mintPrice = 10 * 10**18; // default 10 USDC (6 decimals)

    uint256 public nextTokenId = 1;

    // Transfer control
    bool public transferable = false;

    // Metadata base URI
    string public baseTokenURI;

    constructor(
        address _usdc,
        address _treasury,
        string memory _baseURI
    ) ERC721("SimpleNFT", "SNFT") Ownable(msg.sender) {
        usdc = IERC20(_usdc);
        treasury = _treasury;
        baseTokenURI = _baseURI;
    }

    // -------------------------------------------------
    // MINT NFT + collect USDC into this contract
    // -------------------------------------------------
    function mint() external {
        // User pays USDC into the contract
        require(
            usdc.transferFrom(msg.sender, address(this), mintPrice),
            "USDC transfer failed"
        );

        // Mint NFT to user
        _safeMint(msg.sender, nextTokenId);
        nextTokenId++;
    }

     function mintOption(address user) external onlyOwner{
        _safeMint(user, nextTokenId);
        nextTokenId++;
    }

    

    // -------------------------------------------------
    // ADMIN: withdraw USDC to treasury
    // -------------------------------------------------
    function withdrawUSDC() external onlyOwner {
        uint256 balance = usdc.balanceOf(address(this));
        require(balance > 0, "No USDC to withdraw");

        require(
            usdc.transfer(treasury, balance),
            "USDC withdraw failed"
        );
    }

    // -------------------------------------------------
    // ADMIN CONTROLS
    // -------------------------------------------------

      function setBaseURI(string memory newBaseURI) external onlyOwner {
        baseTokenURI = newBaseURI;
    }

    function setTreasury(address _treasury) external onlyOwner {
        require(_treasury != address(0), "Invalid treasury");
        treasury = _treasury;
    }

    function setMintPrice(uint256 _price) external onlyOwner {
        mintPrice = _price;
    }

    function changeAdmin(address newAdmin) external onlyOwner {
        require(newAdmin != address(0), "Invalid admin");
        _transferOwnership(newAdmin);
    }

    function getContractUSDCBalance() external view onlyOwner returns (uint256) {
        return usdc.balanceOf(address(this));
    }   

   

    // -----------------------------
    // OVERRIDE TRANSFERS
    // -----------------------------

    // function transferFrom(address from, address to, uint256 tokenId) public pure override {
    //     revert("NFT is non-transferable");
    // }

    // function safeTransferFrom(address from, address to, uint256 tokenId) public pure override {
    //     revert("NFT is non-transferable");
    // }

    // function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public pure override {
    //     revert("NFT is non-transferable");
    // }

    // -----------------------------
    // ADMIN: Toggle transferability
    // -----------------------------
    function setTransferable(bool _transferable) external onlyOwner {
        transferable = _transferable;
    }

    // function transferFrom(address from, address to, uint256 tokenId) public override {
    //     require(transferable, "NFT is not transferable");
    //     super.transferFrom(from, to, tokenId);
    // }

    // function safeTransferFrom(address from, address to, uint256 tokenId) public override {
    //     require(transferable, "NFT is not transferable");
    //     super.safeTransferFrom(from, to, tokenId);
    // }

    // function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public override {
    //     require(transferable, "NFT is not transferable");
    //     super.safeTransferFrom(from, to, tokenId, data);
    // }

    function _update(address to, uint256 tokenId, address auth)
        internal
        override
        returns (address)
    {
        address from = _ownerOf(tokenId);

        // Block transfers if not transferable
        if (!transferable) {
            // minting allowed (from = 0)
            if (from != address(0) && to != address(0)) {
                revert("NFT is not transferable");
            }
        }

        return super._update(to, tokenId, auth);
    }
}
