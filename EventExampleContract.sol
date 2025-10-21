// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewOwner(address indexed oldOwner, address indexed newOwner);

    address public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
        balances[msg.sender] = 1000;
    }

    // 触发Transfer事件
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 触发LogMessage事件
    function logSomething(string memory _message) public {
        emit LogMessage(_message, block.timestamp);
    }

    // 触发NewOwner事件
    function changeOwner(address _newOwner) public {
        require(msg.sender == owner, "Only owner can change owner");
        address oldOwner = owner;
        owner = _newOwner;
        
        // 触发NewOwner事件
        emit NewOwner(oldOwner, _newOwner);
    }

    // 向合约存入资金并触发事件
    function deposit() public payable {
        balances[msg.sender] += msg.value;
        emit LogMessage("Deposit made", block.timestamp);
    }
}