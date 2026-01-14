require("@nomicfoundation/hardhat-toolbox");
// require("@nomiclabs/hardhat-etherscan");
// require("@nomiclabs/hardhat-waffle")
require("@nomicfoundation/hardhat-verify");
require('dotenv').config();

const privateKey = process.env.PRIVATE_KEY;

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.20",
  networks: {
    polygon: {
      url: `https://rpc.ankr.com/polygon/44d9bdcfa6aa588d96fa0212dcb18dcc5cb27bcf9c1cdcda0578b337fbacb786`,
      accounts: [privateKey]
    },
    local: {
      url: "http://127.0.0.1:8545",  // Replace with the actual RPC URL
      // chainId: 1234,  // Replace with the actual chain ID for Ottochain
      accounts: [`${privateKey}`]   // Replace with your private key
    }
  },
  etherscan:{
    apiKey: "KTKTSF63Z2Q8PHXP2Y3JJNNVIWHEEQXICS"
  },
  sourcify:{
    enabled: true
  }
  
};

// smart contract address 0x63405ddCfcfeDf1955Bf3a881986069edF44D4f4
