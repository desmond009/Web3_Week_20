pragma solidity ^0.8.0;

import "openzeppelin/contracts/access/Ownable.sol";

contract BridgeBase is Ownable {

    constructor() Ownable(msg.sender) {

    }

    // Here on the other blockchain
    // We can withdraw the BShinu ==> Basically means we can mint the BShinu
    function mint() public {

    }

    // We can burn the BShinu and send the Shinu to the user
    function burn() public {

    }


    // A nodejs function can track that the Shinu has been deposit to the contract ....and we can withdraw the BShinu to the user
    function depositHappenedOnOtherSide() public onlyOwner {
        
    }


}
