import "hardhat";
import "@nomicfoundation/hardhat-ethers";
import hre from "hardhat";

async function main() {
  const ethers = hre.ethers;

  const [deployer] = await ethers.getSigners();
  console.log("Deployer:", deployer.address);

  // Deploy AuthorizationManager
  const Auth = await ethers.getContractFactory("AuthorizationManager");
  const auth = await Auth.deploy();
  await auth.waitForDeployment();

  await auth.initialize(deployer.address);

  // Deploy SecureVault
  const Vault = await ethers.getContractFactory("SecureVault");
  const vault = await Vault.deploy();
  await vault.waitForDeployment();

  await vault.initialize(await auth.getAddress());

  console.log("Chain ID:", (await ethers.provider.getNetwork()).chainId);
  console.log("AuthorizationManager:", await auth.getAddress());
  console.log("SecureVault:", await vault.getAddress());
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
