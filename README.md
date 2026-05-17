# ScorePyME - Score crediticio on-chain para PyMEs en LatAm

> Si pagaste en blockchain, tu reputacion viaja con vos.

**Hackathon LatAm Institucional - Avalanche x Bankaool - Mayo 2026**

## Contrato en Vivo (Avalanche Fuji)
0x13D19101C526a8F1670a142774A0DBF495dcA238

Ver en Snowtrace: https://testnet.snowtrace.io/address/0x13D19101C526a8F1670a142774A0DBF495dcA238

## El Problema
- 31% de PyMEs en Mexico no accede a credito por falta de historial formal
- Bankaool tarda semanas en aprobar creditos por verificacion manual
- Brecha financiera de 164 mil millones USD sin resolver

## La Solucion
ScorePyME calcula un score crediticio 0-100 basado en historial de pagos on-chain en Avalanche.
- Inmutable: nadie puede falsificar datos en blockchain
- Instantaneo: decision de credito en segundos
- Objetivo: calculado por smart contract sin sesgo humano

## Stack Tecnico
- Smart Contract: Solidity 0.8.19 en Avalanche Fuji C-Chain
- Framework: Hardhat + ethers.js
- Trazabilidad: Wavy Node
- Dashboard: HTML/CSS/JS

## Como correr el proyecto
npm install
npx hardhat run scripts/deploy.js --network fuji

## Demo - Escenarios
| Empresa | Score | Riesgo |
|---------|-------|--------|
| Taqueria El Sol S.A. | 85/100 | BAJO |
| Ferreteria Ramirez e Hijos | 62/100 | MEDIO |
| Startup XYZ Innovations | 30/100 | ALTO |

## Modelo de Negocio
- B2B SaaS: licencia mensual a bancos
- Pay-per-query: 0.10 a 0.50 USD por consulta
- TAM: 164B USD brecha crediticia PyMEs Mexico
