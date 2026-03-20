//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public token;
    DeployOurToken public deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    uint256 public constant STARTING_BALANCE = 100 ether; // 100 tokens with 18 decimals

    function setUp() public {
        deployer = new DeployOurToken();
        token = deployer.run();
        vm.prank(msg.sender); // Set the caller to the deployer
        token.transfer(bob, STARTING_BALANCE); // Transfer 50 tokens to Bob
    }

    function testBobBalance() public {
        uint256 bobBalance = token.balanceOf(bob);
        assertEq(bobBalance, STARTING_BALANCE, "Bob should have 100 OT");
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000;
        vm.prank(bob);
        token.approve(alice, initialAllowance);
        uint256 transferAmount = 200; // 50 tokens with 18 decimals

        vm.prank(alice);
        token.transferFrom(bob, alice, transferAmount); // Alice transfers 50 tokens from Bob to herself
        assertEq(token.balanceOf(alice), transferAmount, "Alice should have received the transferred tokens");
        uint256 remainingAllowance = token.allowance(bob, alice);
        assertEq(remainingAllowance, initialAllowance - transferAmount, "Remaining allowance should be reduced by the transfer amount");
    }

    /*function testInitialSupply() public {
        uint256 expectedSupply = 1000 ether; // 100 tokens with 18 decimals
        assertEq(token.totalSupply(), expectedSupply, "Initial supply should be 1000 OT");
    }

    function testTransfer() public {
        address recipient = address(0x123);
        uint256 transferAmount = 100 ether; // 10 tokens with 18 decimals

        // Transfer tokens from the deployer (msg.sender) to the recipient
        token.transfer(recipient, transferAmount);

        // Check recipient's balance
        assertEq(token.balanceOf(recipient), transferAmount, "Recipient should have received the transferred tokens");
    }*/
}
