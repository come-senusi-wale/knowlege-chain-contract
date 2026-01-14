const { ethers } = require('hardhat');

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log('Deploying contracts with the account:', deployer.address);

  const usdc = '0x6533158b042775e2fdfef3ca1a782efdbb8eb9b1'; 
  const treaturyAddress = '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'; 
  const baseurl = 'https://web.whatsapp.com/'

  const nftToken = await ethers.getContractFactory("SimpleNFT");
  const nftTokenDeploy = await nftToken.deploy(usdc, treaturyAddress, baseurl);

  console.log('Token deployed to:', nftTokenDeploy.address);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
});

// npx hardhat run scripts/nft.js --network local

// contract  0xd2d5e508c82efc205cafa4ad969a4395babce026