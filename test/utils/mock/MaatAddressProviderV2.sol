// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import {MaatAddressProviderV1} from "src/MaatAddressProviderV1.sol";

contract MaatAddressProviderV2 is MaatAddressProviderV1 {
    string public newVariable;

    function initialize() public reinitializer(2) {
        _transferOwnership(address(1));

        newVariable = "new";

        _supportedInterfaces[_maatAddressProviderInterfaceId] = false;

        _maatAddressProviderInterfaceId = bytes4(keccak256("MAAT.V2.AddressProvider"));

        _registerInterface(_maatAddressProviderInterfaceId);
    }
}
