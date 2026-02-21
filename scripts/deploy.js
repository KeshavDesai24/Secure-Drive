const { ethers } = require("hardhat");

async function main() {
  console.log("Starting deployment of Dgdrive contract...");

  // Get the contract factory
  const Dgdrive = await ethers.getContractFactory("Dgdrive");

  // Deploy the contract
  console.log("Deploying Dgdrive contract...");
  const dgdrive = await Dgdrive.deploy();

  // Wait for the contract to be deployed
  await dgdrive.waitForDeployment();
  const contractAddress = await dgdrive.getAddress();

  console.log("Dgdrive contract deployed successfully!");
  console.log("Contract address:", contractAddress);
  console.log("Deployment transaction hash:", dgdrive.deploymentTransaction().hash);

  // Get the contract ABI
  const contractArtifact = await artifacts.readArtifact("Dgdrive");
  console.log("Contract ABI:", JSON.stringify(contractArtifact.abi, null, 2));

  // Save contract address and ABI to a file for frontend use
  const contractData = {
    address: contractAddress,
    abi: contractArtifact.abi
  };

  const fs = require('fs');
  const path = require('path');
  
  // Create frontend directory if it doesn't exist
  const frontendDir = path.join(__dirname, '..', 'frontend', 'src', 'contracts');
  if (!fs.existsSync(frontendDir)) {
    fs.mkdirSync(frontendDir, { recursive: true });
  }

  // Write contract data to file
  fs.writeFileSync(
    path.join(frontendDir, 'Dgdrive.json'),
    JSON.stringify(contractData, null, 2)
  );

  console.log("Contract data saved to frontend/src/contracts/Dgdrive.json");
  console.log("Deployment completed!");
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error("Deployment failed:", error);
    process.exit(1);
  });
