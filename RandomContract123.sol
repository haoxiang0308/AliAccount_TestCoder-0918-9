// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    // 定义一个事件来记录数据更改
    event DataUpdated(
        address indexed user,
        uint256 oldValue,
        uint256 newValue,
        uint256 timestamp
    );
    
    // 定义另一个事件来记录账户操作
    event AccountOperation(
        address indexed account,
        string operationType,
        uint256 amount
    );
    
    uint256 public data;
    mapping(address => uint256) public balances;
    
    // 函数更新数据并触发事件
    function updateData(uint256 _newData) public {
        uint256 oldData = data;
        data = _newData;
        
        // 触发数据更新事件
        emit DataUpdated(
            msg.sender,
            oldData,
            _newData,
            block.timestamp
        );
    }
    
    // 函数处理账户操作并触发事件
    function deposit(uint256 _amount) public payable {
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] += _amount;
        
        // 触发账户操作事件
        emit AccountOperation(
            msg.sender,
            "Deposit",
            _amount
        );
    }
    
    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] -= _amount;
        
        // 触发账户操作事件
        emit AccountOperation(
            msg.sender,
            "Withdrawal",
            _amount
        );
    }
}