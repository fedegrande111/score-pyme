// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract ScoreCredito {
    struct DatosPyME {
        uint256 pagosATiempo;
        uint256 pagosAtrasados;
        uint256 antiguedadMeses;
        uint256 volumenTotal;
        uint256 scoreActual;
        bool existe;
    }

    mapping(address => DatosPyME) public empresas;
    address public bankaool;

    event ScoreActualizado(address empresa, uint256 nuevoScore);

    constructor() {
        bankaool = msg.sender;
    }

    function registrarPyME(address empresa, uint256 mesesAntiguedad) external {
        require(msg.sender == bankaool, "Solo Bankaool puede registrar");
        empresas[empresa].existe = true;
        empresas[empresa].antiguedadMeses = mesesAntiguedad;
    }

    function registrarPago(address empresa, bool aTiempo) external {
        require(msg.sender == bankaool, "Solo Bankaool puede registrar");
        require(empresas[empresa].existe, "PyME no registrada");
        if (aTiempo) {
            empresas[empresa].pagosATiempo++;
        } else {
            empresas[empresa].pagosAtrasados++;
        }
        empresas[empresa].volumenTotal++;
        _calcularScore(empresa);
    }

    function _calcularScore(address empresa) internal {
        DatosPyME storage d = empresas[empresa];
        uint256 score = 0;
        if (d.volumenTotal > 0) {
            score = (d.pagosATiempo * 80) / d.volumenTotal;
        }
        if (d.antiguedadMeses >= 12) score += 10;
        if (d.antiguedadMeses >= 24) score += 10;
        if (score > 100) score = 100;
        d.scoreActual = score;
        emit ScoreActualizado(empresa, score);
    }

    function obtenerScore(address empresa)
        external view
        returns (
            uint256 score,
            uint256 pagosATiempo,
            uint256 pagosAtrasados,
            bool calificaParaCredito
        )
    {
        DatosPyME storage d = empresas[empresa];
        return (
            d.scoreActual,
            d.pagosATiempo,
            d.pagosAtrasados,
            d.scoreActual >= 70
        );
    }
}