// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录数值变更
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);
    
    // 定义另一个事件，用于记录账户余额变化
    event BalanceUpdated(address indexed account, uint256 balance, string note);
    
    uint256 public value;
    mapping(address => uint256) public balances;
    
    constructor(uint256 initialValue) {
        value = initialValue;
    }
    
    // 更新值的函数，会触发ValueChanged事件
    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 更新余额的函数，会触发BalanceUpdated事件
    function updateBalance(address account, uint256 newBalance) public {
        balances[account] = newBalance;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(account, newBalance, "Balance updated via updateBalance function");
    }
    
    // 存款函数，也会触发事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(msg.sender, balances[msg.sender], "Deposit made");
    }
}