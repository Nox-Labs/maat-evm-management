// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.22;

import {MaatAddressProviderKeeper} from "../../../src/utils/MaatAddressProviderKeeper.sol";
import {ERC165Registry} from "../../../src/common/ERC165Registry.sol";

import {ArrayLib} from "../../../src/lib/ArrayLib.sol";

contract ProviderKeeperUserMock is MaatAddressProviderKeeper {
    constructor(address provider) MaatAddressProviderKeeper(provider) {
        for (uint256 i = 1; i <= 100; i++) {
            array.push(address(uint160(i)));
        }
    }

    function functionThatValidateZeroUint(uint256 amount) public view noZeroUint(amount) {}

    function functionThatValidateZeroAddress(address addr) public view noZeroAddress(addr) {}

    function functionThatValidateAddressProviderInterface(address addr)
        public
        view
        validateInterface(addr, _maatAddressProviderInterfaceId)
    {}

    address[] public array;

    function ArrayLibRemove(address addressToRemove) public returns (address[] memory) {
        ArrayLib.remove(array, addressToRemove);
        return array;
    }

    function ArrayLibIndexOf(address addressToFind) public view returns (uint256) {
        return ArrayLib.indexOf(array, addressToFind);
    }
}
