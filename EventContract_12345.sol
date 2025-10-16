// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义一个事件，用于记录值的更改
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);
    
    // 定义另一个事件，用于记录用户操作
    event UserAction(address indexed user, string action, uint256 timestamp);
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }
    
    // 更新值的函数，会触发事件
    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        
        // 触发UserAction事件
        emit UserAction(msg.sender, "Updated Value", block.timestamp);
    }
    
    // 执行其他操作的函数，也会触发事件
    function performAction() public {
        // 触发UserAction事件
        emit UserAction(msg.sender, "Performed Action", block.timestamp);
    }
}