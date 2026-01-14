const { ethers } = require('hardhat');

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log('Deploying contracts with the account:', deployer.address);

  const MoneyAddress = '0xc2132D05D31c914a87C6611C10748AEb04B58e8F'; // Replace with the actual Money token address
  const TokenTaxAddress = '0xA9c28a07a4eEbC3BD979eBc0d72aE75A65ba3F52'; // Replace with the actual Token Tax address

  const BMODAOToken = await ethers.getContractFactory('BMDAOToken');
  const bmoDaoToken = await BMODAOToken.deploy(MoneyAddress, TokenTaxAddress);

  console.log('BMODAOToken deployed to:', bmoDaoToken.address);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
});