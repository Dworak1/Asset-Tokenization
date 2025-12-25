const { deployProxy } = require('@openzeppelin/truffle-upgrades');
const LandAsset = artifacts.require("LandAsset");

module.exports = async function (deployer, network, accounts) {

    // URI for ERC1155 metadata
    const uri = "https://example.com/api/land/{id}.json";

    // Deploy upgradeable proxy
    const landAsset = await deployProxy(
        LandAsset,
        [uri],          // arguments for initialize()
        { deployer, initializer: "initialize" }
    );

    console.log("LandAsset deployed at:", landAsset.address);
};
