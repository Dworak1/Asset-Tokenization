// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/token/ERC1155/ERC1155Upgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
// import "@build/contracts/ERC1155Upgradeable.sol"

contract LandAsset is Initializable, ERC1155Upgradeable, OwnableUpgradeable {

    struct Land {
        string location;
        string coordinates;
        uint256 area;
        bool exists;
        address[4] owners;
    }

    mapping(uint256 => Land) public lands;
    uint256 public nextLandId;
    mapping(string => bool) private usedCoordinates;

    // Initializes contract (replaces constructor)
    function initialize(string memory _uri) public initializer {
        __ERC1155_init(_uri);
        __Ownable_init(msg.sender);
        nextLandId = 1;
    }

    // Mint a new land token and divide into 4 equal parts
    function createLand(
        string memory _location,
        string memory _coordinates,
        uint256 _area,
        address[4] memory _owners
    ) public onlyOwner {
        require(!usedCoordinates[_coordinates], "Coordinates already used");
        uint256 tokenId = nextLandId;
        lands[tokenId] = Land(_location, _coordinates, _area, true, _owners);
        usedCoordinates[_coordinates] = true;

        // Each token has total supply = 4 (1 per part)
        _mintBatch(_owners, tokenId);

        nextLandId++;
    }

    //function to mint and assign 4 equal parts
    function _mintBatch(address[4] memory _owners, uint256 tokenId) internal {
        for (uint256 i = 0; i < 4; i++) {
            _mint(_owners[i], tokenId, 1, ""); // Each gets 1 part
        }
    }

    function getLand(uint256 _id) external view returns (Land memory) {
        return lands[_id];
    }
}
