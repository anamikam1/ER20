//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract ManualToken {
    string public name = "Manual Token";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    mapping(address => uint256) private s_balances;

    function getName() public view returns (string memory) {
        return name;
    }

    function getDecimals() public view returns (uint8) {
        return decimals;
    }

    function getTotalSupply() public view returns (uint256) {
        return 100 ether;
    }

    function balanceOf(address owner) public view returns (uint256) {
        return s_balances[owner];
    }

    function mint(address to, uint256 amount) external {
        s_balances[to] += amount;
        totalSupply += amount;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(s_balances[msg.sender] >= amount, "Insufficient balance");
        uint256 previousBalance = s_balances[msg.sender];
        s_balances[msg.sender] -= amount;
        s_balances[to] += amount;
        return true;
    }
}
