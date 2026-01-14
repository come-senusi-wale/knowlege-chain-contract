const { expect } = require("chai");

describe("BMODAOToken", function () {
  let BMODAOToken;
  let token;
  let owner;
  let addr1;
  let addr2;
  let addrs;

  beforeEach(async function () {
    [owner, addr1, addr2, ...addrs] = await ethers.getSigners();

    const MockToken = await ethers.getContractFactory("WaleToken"); // Replace with the actual name of your ERC20 token contract
    const mockToken = await MockToken.deploy();
    await mockToken.deployed();

    const BMODAOTokenFactory = await ethers.getContractFactory("BMODAOToken");
    token = await BMODAOTokenFactory.deploy(mockToken.address, owner.address, owner.address);
    await token.deployed();
  });

  it("Should set the correct owner", async function () {
    expect(await token.ownern()).to.equal(owner.address);
  });

  it("Should set the correct tokenTaxAddress", async function () {
    expect(await token.tokenTaxAddress()).to.equal(owner.address);
  });

  it("Should set the correct money contract", async function () {
    expect(await token.money()).to.equal(await ethers.getContractAt("IERC20", await token.money()));
  });

  it("Should mint tokens", async function () {
    const initialBalance = await token.balanceOf(owner.address);
    const amountToMint = 100;
    await token.mint(amountToMint);
    const finalBalance = await token.balanceOf(owner.address);
    
    expect(finalBalance).to.equal(initialBalance.add(amountToMint * 1000));
  });

  it("Should transfer tokens with admin share", async function () {
    const initialBalance = await token.balanceOf(owner.address);
    const recipientBalance = await token.balanceOf(addr1.address);

    const amountToTransfer = 100;
    await token.transfer(addr1.address, amountToTransfer);

    const finalBalance = await token.balanceOf(owner.address);
    const finalRecipientBalance = await token.balanceOf(addr1.address);

    expect(finalBalance).to.equal(initialBalance.sub(amountToTransfer + (2 * amountToTransfer) / 100));
    expect(finalRecipientBalance).to.equal(recipientBalance.add(amountToTransfer));
  });
});