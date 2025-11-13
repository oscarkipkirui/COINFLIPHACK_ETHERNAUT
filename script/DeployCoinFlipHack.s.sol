//SPDX-license-Identifier:MIT
pragma solidity ^0.8.0;

import {CoinFlipHack} from "../src/CoinFlipHack.sol";
import {Script, console} from "forge-std/Script.sol";

contract DeployCoinFlipHack is Script {
    function run() external {
        vm.startBroadcast();
        CoinFlipHack hack = new CoinFlipHack(
            0xf38f2d58490541c5d3D8c4C1FD7dff5e97a7385f
        );
        hack.flip();
        vm.stopBroadcast();

        uint256 consecutiveWins = hack.getConsecutiveWins();
        console.log(consecutiveWins);
    }
}
