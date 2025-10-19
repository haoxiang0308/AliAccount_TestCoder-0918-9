// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);

    uint public value;

    constructor(uint initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值的函数，会触发事件
    function setValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 转账函数，触发Transfer事件
    function transfer(address to, uint amount) public {
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }

    // 记录消息的函数，触发LogMessage事件
    function logMessage(string memory message) public {
        // 触发LogMessage事件
        emit LogMessage(message, block.timestamp);
    }
}