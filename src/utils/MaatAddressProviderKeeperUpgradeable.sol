// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IMaatAddressProvider} from "../interfaces/IMaatAddressProvider.sol";
import {MaatAddressProviderKeeperBase} from "./_MaatAddressProviderKeeperBase.sol";

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

contract MaatAddressProviderKeeperUpgradeable is MaatAddressProviderKeeperBase, Initializable {
    function __MaatAddressProviderKeeperUpgradeable_init(address provider)
        internal
        onlyInitializing
    {
        __ERC165Registry_init();
        __MaatInterfaceRegistry_init();

        _validateInterface(provider, _maatAddressProviderInterfaceId);

        addressProvider = IMaatAddressProvider(provider);
    }
}
