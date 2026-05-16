const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("ScoreCredito", (m) => {
  const scoreCredito = m.contract("ScoreCredito");
  return { scoreCredito };
});