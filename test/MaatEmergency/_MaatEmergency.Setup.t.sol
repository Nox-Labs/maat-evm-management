// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../utils/TestUtils.sol";

import "../utils/mock/MaatContractsMocks.sol";

import "../../src/MaatAddressProviderV1.sol";
import "../../src/MaatEmergency.sol";

import "../../script/ManagementDeployer.sol";

contract MaatEmergencyTestSetup is TestUtils, ManagementDeployer {
    MaatEmergency maatEmergency;

    address strategy;
    address vault;

    function _setUp() internal override {
        fork(42161);

        strategy = address(new StrategyMock());
        vault = address(new VaultMock(usdt));

        maatEmergency =
            _deploy_MaatEmergency(address(create3Factory), address(this), "MaatEmergency");
    }
}
