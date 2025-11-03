// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IMaatAddressProvider} from "../interfaces/IMaatAddressProvider.sol";
import {IMaatEmergency} from "../interfaces/IMaatEmergency.sol";
import {MaatInterfaceRegistry} from "./MaatInterfaceRegistry.sol";

import {Base} from "../common/Base.sol";

abstract contract MaatAddressProviderKeeperBase is Base, MaatInterfaceRegistry {
    IMaatAddressProvider public addressProvider;

    error GlobalPause();
    error Paused();

    modifier noGlobalPause() {
        IMaatEmergency maatEmergency = IMaatEmergency(addressProvider.emergency());

        if (maatEmergency.globalPaused()) revert GlobalPause();
        _;
    }

    modifier noPause(address addr) {
        IMaatEmergency maatEmergency = IMaatEmergency(addressProvider.emergency());

        if (maatEmergency.paused(addr)) revert Paused();
        _;
    }
}
