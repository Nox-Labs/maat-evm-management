// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import {MaatAddressProviderKeeperUpgradeable} from
    "../../../src/utils/MaatAddressProviderKeeperUpgradeable.sol";

contract MaatAddressProviderKeeperUpgradeableWithInitialize is
    MaatAddressProviderKeeperUpgradeable
{
    function initialize(address provider) public initializer {
        __MaatAddressProviderKeeperUpgradeable_init(provider);
    }
}
