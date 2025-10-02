pragma solidity ^0.8.0;

import "openzeppelin/contracts/token/ERC20/ERC20.sol";
import "openzeppelin/contracts/access/Ownable.sol";

contract BShinu is ERC20, Ownable {
    // Constructor
    constructor() ERC20("BShinu", "BSHI") Ownable(msg.sender) {

    }

    // Mint Function
    function mint(address _to, uint256 _amount) public onlyOwner {
        _mint(_to, _amount);
    }

    // Burn Function
    function burn(address _from, uint256 _amount) public onlyOwner {
        _burn(_from, _amount);
    }
}