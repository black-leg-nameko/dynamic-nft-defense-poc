pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract DynamicNFT is ERC721, Ownable {
    mapping(uint256 => string) public tokenURIs;
    mapping(uint256 => bool) public locked;

    constructor() ERC721("DynamicNFT", "DNFT") Ownable(msg.sender) {}

    function mint(uint256 id, string calldata uri) external onlyOwner {
        _safeMint(msg.sender, id);
        tokenURIs[id] = uri;
    }

    function setTokenURI(uint256 id, string calldata uri) external onlyOwner {
        require(!locked[id], "locked");
        tokenURIs[id] = uri;
    }

    function lockURI(uint256 id) external onlyOwner {
        locked[id] = true;
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        require(_ownerOf(id) != address(0), "nonexistent");
        return tokenURIs[id];
    }
}
