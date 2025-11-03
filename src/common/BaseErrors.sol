// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

abstract contract BaseErrors {
    error ZeroUint();
    error ZeroAddress();
    error Unauthorized();
    error ElementNotFound();
    error LowLevelCallFailed();
    error ElementAlreadyExists();
    error DoesNotImplementInterface(address addr, bytes4 interfaceId);
}
