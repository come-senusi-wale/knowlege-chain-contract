const { ethers } = require("ethers");
const PRIVATE_KEY = "0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80"
// Connect to the local Ethereum node
const LOCAL_PROVIDER_URL = "http://127.0.0.1:8545";
// const provider = ethers.providers(LOCAL_PROVIDER_URL);
// const provider = new ethers.providers.JsonRpcProvider();
const provider = new ethers.JsonRpcProvider(LOCAL_PROVIDER_URL);
// new ethers.providers.JsonRpcProvider(YOUR_ANKR_PROVIDER_URL);

// const wallet = new ethers.Wallet(PRIVATE_KEY);
// const signer = wallet.connect(provider);

const signer = new ethers.Wallet(PRIVATE_KEY, provider);

// const wallet = new ethers.Wallet(PRIVATE_KEY, provider);
const contractAddress = "0x6533158b042775e2fdfef3ca1a782efdbb8eb9b1";

const abi = [
    "function approve(address spender, uint256 amount) external returns (bool)",
    "function transferFrom(address sender, address recipient, uint256 amount) external returns (bool)",
    "function balanceOf(address owner) external view returns (uint256)",
    "function symbol() external view returns (string)"
];


const contract = new ethers.Contract(contractAddress, abi, provider);



const approve = async () => {
    try {
        console.log(1)

        const amount = ethers.parseUnits("10", 18);

        const tx = await contract.connect(signer).approve("0xd2d5e508c82efc205cafa4ad969a4395babce026", amount);

        console.log(2)

        console.log("Transaction sent:", tx.hash);

        const receipt = await tx.wait();
        console.log(3)
        console.log("Transaction mined:", receipt);
        console.log(4)
        
    } catch (error) {
        console.log('error', error)
    }
}

const balanceOf = async () => {
    try {
        console.log(1)

        const balance = await contract.balanceOf("0x70997970C51812dc3A010C7d01b50e0d17dc79C8");

        console.log(2)

        console.log('token0balance', balance.toString())

        
    } catch (error) {
        console.log('error', error)
    }
}

// approve()
balanceOf()