import { expect } from "chai";
import { ethers } from "hardhat";
describe("DynamicNFT", function () {
  it("mint and read uri", async function () {
    const Dynamic = await ethers.getContractFactory("DynamicNFT");
    const d = await Dynamic.deploy();
    await d.waitForDeployment();
    await d.mint(1, "ipfs://Qm.../meta1.json");
    expect(await d.tokenURI(1)).to.equal("ipfs://Qm.../meta1.json");
    await d.setTokenURI(1, "ipfs://Qm.../meta2.json");
    expect(await d.tokenURI(1)).to.equal("ipfs://Qm.../meta2.json");
  });
});
