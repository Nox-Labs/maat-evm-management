// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../utils/TestUtils.sol";

import "../utils/mock/MaatContractsMocks.sol";

// import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
// import {IERC165} from "@openzeppelin/contracts/interfaces/IERC165.sol";

import "../../src/MaatAddressProviderV1.sol";
import "../../src/MaatEmergency.sol";

import {ManagementDeployer} from "../../script/ManagementDeployer.sol";

contract MaatAddressProviderTestSetup is TestUtils, ManagementDeployer {
    // Maat Mock Contracts
    address oracle;
    address vault;
    address strategy;
    address incentiveController;
    address tokensBridge;
    address sharesBridge;
    address emergency;
    address strategiesFactory;

    address commander = address(0xad);
    address watcher = address(0xdae);

    bytes32 strategyId;
    uint256 amountMin = 100;

    address feeToPerformance = address(0xdeadbeef);
    uint256 performanceFee = 2 * 10 ** 7;

    MaatAddressProviderV1 maatAddressProvider;

    function _setUp() internal override {
        fork(42161);

        strategy = address(new StrategyMock());
        vault = address(new VaultMock(usdt));
        tokensBridge = address(new TokensBridgeMock());
        sharesBridge = address(new SharesBridgeMock());
        incentiveController = address(new IncentiveControllerMock());
        oracle = address(new OracleMock());
        emergency = address(new MaatEmergency(address(this)));
        strategiesFactory = address(new StrategiesFactoryMock());

        maatAddressProvider = _deploy_MaatAddressProviderV1(
            address(create3Factory), address(this), "MaatAddressProviderV1"
        );
    }
}
