// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户操作
    event UserAction(
        address indexed user,
        uint256 value,
        string action,
        uint256 timestamp
    );
    
    // 另一个事件示例，用于记录状态变化
    event StatusChanged(
        uint256 indexed id,
        string oldStatus,
        string newStatus
    );
    
    mapping(uint256 => string) public statuses;
    
    // 函数触发UserAction事件
    function performAction(uint256 _value) public {
        emit UserAction(
            msg.sender,
            _value,
            "Performed action",
            block.timestamp
        );
    }
    
    // 函数触发StatusChanged事件
    function updateStatus(uint256 _id, string memory _newStatus) public {
        string memory oldStatus = statuses[_id];
        statuses[_id] = _newStatus;
        
        emit StatusChanged(
            _id,
            oldStatus,
            _newStatus
        );
    }
    
    // 一个函数同时触发多个事件
    function complexOperation(uint256 _value, uint256 _id, string memory _status) public {
        emit UserAction(
            msg.sender,
            _value,
            "Complex operation performed",
            block.timestamp
        );
        
        string memory oldStatus = statuses[_id];
        statuses[_id] = _status;
        
        emit StatusChanged(
            _id,
            oldStatus,
            _status
        );
    }
}