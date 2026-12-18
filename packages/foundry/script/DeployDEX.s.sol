//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "../contracts/Balloons.sol";
import "../contracts/DEX.sol";
import "./DeployHelpers.s.sol";

contract DeployDEX is ScaffoldETHDeploy {
    function run() external ScaffoldEthDeployerRunner {
        Balloons balloons = new Balloons();
        console.logString(string.concat("Balloons deployed at: ", vm.toString(address(balloons))));

        DEX dex = new DEX(address(balloons));
        console.logString(string.concat("DEX deployed at: ", vm.toString(address(dex))));

        // CHECKPOINT 2: Uncomment and replace YOUR_FRONTEND_ADDRESS to send 10 BAL to your frontend
        balloons.transfer(0x4a23c8a5d6eD232e69fE6e36e1Af89B52ED9349d, 10 ether);

        // CHECKPOINT 3: Uncomment below to seed initial liquidity after implementing init()
        balloons.approve(address(dex), 0.01 ether);
        dex.init{ value: 0.01 ether }(0.01 ether);
    }
}
