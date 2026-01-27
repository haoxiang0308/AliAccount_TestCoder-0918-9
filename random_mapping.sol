// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping para almacenar balances de direcciones
    mapping(address => uint256) private balances;

    // Función para depositar fondos
    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    // Función para retirar fondos
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Balance insuficiente");
        balances[msg.sender] -= amount;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Error al transferir fondos");
    }

    // Función para consultar el balance
    function getBalance(address account) external view returns (uint256) {
        return balances[account];
    }

    // Función para ver tu propio balance
    function myBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}