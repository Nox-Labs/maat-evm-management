// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {MaatAddressProviderV1} from "../src/MaatAddressProviderV1.sol";
import {MaatEmergency} from "../src/MaatEmergency.sol";

import {Create3Deployer} from "./Create3Deployer.sol";

import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

abstract contract ManagementDeployer {
    function _deploy_MaatAddressProviderV1(
        address _create3Factory,
        address _owner,
        string memory _forSalt
    ) internal returns (MaatAddressProviderV1 addressProvider) {
        MaatAddressProviderV1 implementation = new MaatAddressProviderV1();

        bytes memory params = abi.encode(
            implementation,
            abi.encodeWithSelector(MaatAddressProviderV1.initialize.selector, _owner)
        );

        address addr = Create3Deployer.create3Deploy(
            _create3Factory, type(ERC1967Proxy).creationCode, params, _forSalt
        );

        addressProvider = MaatAddressProviderV1(addr);
    }

    function _deploy_MaatEmergency(address _create3Factory, address _owner, string memory _forSalt)
        internal
        returns (MaatEmergency maatEmergency)
    {
        bytes memory params = abi.encode(_owner);

        address addr = Create3Deployer.create3Deploy(
            _create3Factory, type(MaatEmergency).creationCode, params, _forSalt
        );

        maatEmergency = MaatEmergency(addr);
    }

    function _setup_MaatAddressProviderV1_MaatContracts(
        MaatAddressProviderV1 addressProvider,
        address oracle,
        address emergency,
        address tokensBridge,
        address sharesBridge,
        address strategiesFactory,
        address incentiveController
    ) internal {
        addressProvider.changeOracle(oracle);
        addressProvider.changeEmergency(emergency);
        addressProvider.changeTokensBridge(tokensBridge);
        addressProvider.changeSharesBridge(sharesBridge);
        addressProvider.changeStrategiesFactory(strategiesFactory);
        addressProvider.changeIncentiveController(incentiveController);
    }
}
