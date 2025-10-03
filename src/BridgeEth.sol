// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

import "openzeppelin/contracts/access/Ownable.sol";
import "openzeppelin/contracts/token/ERC20/IERC20.sol";


contract BridgeEth is Ownable {
    address public tokenAddress;
    uint256 public balance;

    mapping(address => uint256) public pendingBalance;

    // Event
    event Deposit(address indexed sender, uint256 amount);


    constructor(address _tokenAddress) Ownable(msg.sender) {
        tokenAddress = _tokenAddress;
    }

    // Here on this Blockchain
    // We can deposit the Shinu to the contract from the user
    // indirectly means we can lock the Shinu to the contract
    function lock(IERC20 _tokenAddress, uint256 _amount) public {
        // First we check the address
        require(address(_tokenAddress) == tokenAddress);

        // Secondly we check that we have the allowance of sufficient amount
        require(_tokenAddress.allowance(msg.sender, address(this)) >= _amount);

        // Thirdly we check that we check the transferFrom is successful
        // Here we get the Shinu from the user
        require(_tokenAddress.transferFrom(msg.sender, address(this), _amount));

        emit Deposit(msg.sender, _amount);
        pendingBalance[msg.sender] += _amount;
    }



    // We can withdraw the Shinu to the user
    // Withdraw means we can unlock the Shinu
    function unlock(IERC20 _tokenAddress, uint256 _amount) public {

        require(address(_tokenAddress) == tokenAddress);

        // First we check that the amount is sufficient
        require(pendingBalance[msg.sender] >= _amount, "Insufficient balance");

        // Secondly we check that we check the transfer is successful
        require(_tokenAddress.transfer(msg.sender, _amount));

        // Thirdly we check that we check the transferFrom is successful
        require(_tokenAddress.transferFrom(address(this), msg.sender, _amount));

        pendingBalance[msg.sender] -= _amount;

        // Here we send the Shinu to the user
        _tokenAddress.transfer(msg.sender, _amount);
    }



    // Basically this function is to burn the BShinu
    // And send the BShinu to the other side
    function burnedOnOtherSide(address userAccount, uint256 _amount) public onlyOwner {
        pendingBalance[userAccount] += _amount;
    }
} 