// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IMaatAddressProvider} from "../interfaces/IMaatAddressProvider.sol";
import {MaatAddressProviderKeeperBase} from "./_MaatAddressProviderKeeperBase.sol";

contract MaatAddressProviderKeeper is MaatAddressProviderKeeperBase {
    constructor(address provider) validateInterface(provider, _maatAddressProviderInterfaceId) {
        addressProvider = IMaatAddressProvider(provider);
    }
}
