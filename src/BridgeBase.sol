pragma solidity ^0.8.0;

import "openzeppelin/contracts/access/Ownable.sol";
import "openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IBUSDT is IERC20 {
    function mint(address _to, uint256 _amount) external;
    function burn(address _from, uint256 _amount) external;
}

contract BridgeBase is Ownable {
    uint256 public balance;
    address public tokenAddress;

    mapping(address => uint256) public pendingBalance;
    
    // Event 
    event Burn(address indexed sender, uint256 amount);

    constructor(address _tokenAddress) Ownable(msg.sender) {
        tokenAddress = _tokenAddress;
    }


    // Here on the other blockchain
    // We can withdraw the BShinu to the contract from the user
    function withdraw(IBUSDT _tokenAddress, uint256 _amount) public {
        // First we Check the address
        require(address(_tokenAddress) == tokenAddress);

        // First we check that the amount is sufficient
        require(pendingBalance[msg.sender] >= _amount, "Insufficient balance");

        pendingBalance[msg.sender] -= _amount;

        _tokenAddress.mint(msg.sender, _amount);
    }


    // We can burn the BShinu to the contract from the user
    function burn(IBUSDT _tokenAddress, uint256 _amount) public {
        // First we Check the address
        require(address(_tokenAddress) == tokenAddress);

        _tokenAddress.burn(msg.sender, _amount);

        emit Burn(msg.sender, _amount);
    }


    // A nodejs function can track that the Shinu has been deposit to the contract ....and we can withdraw the BShinu to the user
    function depositHappenedOnOtherSide(address userAccount, uint256 _amount) public onlyOwner {
        pendingBalance[userAccount] += _amount;
    }  
}
