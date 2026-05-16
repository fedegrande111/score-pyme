const hre = require("hardhat");

async function main() {
  const ScoreCredito = await hre.ethers.getContractFactory("ScoreCredito");
  const contrato = await ScoreCredito.deploy();
  await contrato.waitForDeployment();
  const direccion = await contrato.getAddress();
  console.log("Contrato deployado en:", direccion);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});