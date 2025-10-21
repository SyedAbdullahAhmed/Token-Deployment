import hre from "hardhat";

async function main() {
  const initialSupplyWhole = 1_000_000; // change if you want
  const MyToken = await hre.ethers.getContractFactory("MyToken");
  const token = await MyToken.deploy(initialSupplyWhole);
  await token.waitForDeployment();

  console.log(token)

  console.log("MyToken deployed to:", await token.getAddress());
}

main().catch((e) => { console.error(e); process.exit(1); });

// token id: 0xA0D41fC6Ab76b727d33AcF704f09cfF035f0EfF2
// npx hardhat verify --network bscTestnet 0xA0D41fC6Ab76b727d33AcF704f09cfF035f0EfF2 1000000
// https://testnet.bscscan.com/address/0xA0D41fC6Ab76b727d33AcF704f09cfF035f0EfF2#code

// Differnce b/w Web2 and web3 application, uses cases, understand different concepts of blockchain like centralization vs decentralization, distributed systems, blocks in blockchain, block properties, hashing using SHA=256, Merkle tree, miners, nodes, proof of work , proof of stake, ledger, P2P network, Consesus, types of blockchain, etc.