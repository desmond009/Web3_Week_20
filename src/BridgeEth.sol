// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

import "openzeppelin/contracts/access/Ownable.sol";

contract BridgeEth is Ownable {

    constructor() Ownable(msg.sender) {

    }

    function deposit() public {

    }

    function withdraw() public {

    }

    function burnedOnOtherSide() public onlyOwner {

    }
} 