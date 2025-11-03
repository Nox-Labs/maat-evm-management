// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {console} from "forge-std/console.sol";
import {Fork} from "./Fork.sol";

// import for global import in test files
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20, IERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {IERC20Metadata} from "@openzeppelin/contracts/interfaces/IERC20Metadata.sol";
import {BaseErrors} from "../../src/common/BaseErrors.sol";
import {MaatInterfaceRegistry} from "../../src/utils/MaatInterfaceRegistry.sol";

contract TestUtils is Fork, Test, MaatInterfaceRegistry {
    // USDT Arb
    address usdt = 0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9;
    address create3Factory = 0xB1FD46396F277AB91D0E6c6Ac859a05616436ad1;
    address yearnUSDTVault = 0xc0ba9bfED28aB46Da48d2B69316A3838698EF3f5;

    bytes notOwnerRevert =
        abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, address(this));

    function _configureDefaultForkBlockNumber() internal override {
        defaultForkBlockNumber[42161] = 280829071; // 3 dec 2024
    }

    function setUp() public {
        _beforeSetup();
        _setUp();
        _afterSetup();
    }

    function _beforeSetup() internal virtual {}

    function _setUp() internal virtual {}

    function _afterSetup() internal virtual {}
}
