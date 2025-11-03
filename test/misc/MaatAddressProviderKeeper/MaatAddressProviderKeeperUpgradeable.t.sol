// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.22;

import "./MaatAddressProviderKeeper.t.sol";

import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

import {MaatAddressProviderKeeperUpgradeableWithInitialize} from
    "../../utils/mock/MaatAddressProviderKeeperUpgradeableWithInitialize.sol";

contract MaatAddressProviderKeeperUpgradeableTest is MaatAddressProviderKeeperTest {
    function _setUp() internal override {
        maatAddressProvider = _deploy_MaatAddressProviderV1(
            address(create3Factory), address(this), "MaatAddressProviderV1"
        );

        address userImplementation =
            address(new MaatAddressProviderKeeperUpgradeableWithInitialize());

        maatAddressProviderKeeper = MaatAddressProviderKeeper(
            address(
                new ERC1967Proxy(
                    userImplementation,
                    abi.encodeWithSelector(
                        MaatAddressProviderKeeperUpgradeableWithInitialize.initialize.selector,
                        address(maatAddressProvider)
                    )
                )
            )
        );

        providerKeeperUserMock = new ProviderKeeperUserMock(address(maatAddressProvider));
    }
}
