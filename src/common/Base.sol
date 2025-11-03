// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {ERC165Registry} from "./ERC165Registry.sol";
import {BaseErrors} from "./BaseErrors.sol";

abstract contract Base is ERC165Registry, BaseErrors {
    function _validateInterface(address _address, bytes4 _interfaceId) internal view {
        if (!ERC165Registry(_address).supportsInterface(_interfaceId)) {
            revert DoesNotImplementInterface(_address, _interfaceId);
        }
    }

    modifier validateInterface(address _address, bytes4 _interfaceId) {
        _validateInterface(_address, _interfaceId);

        _;
    }

    modifier noZeroAddress(address _address) {
        if (_address == address(0)) revert ZeroAddress();

        _;
    }

    modifier noZeroUint(uint256 _uint) {
        if (_uint == 0) revert ZeroUint();

        _;
    }
}
