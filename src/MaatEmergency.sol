// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Base} from "./common/Base.sol";
import {IMaatEmergency} from "./interfaces/IMaatEmergency.sol";
import {MaatInterfaceRegistry} from "./utils/MaatInterfaceRegistry.sol";

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract MaatEmergency is Base, IMaatEmergency, Ownable, MaatInterfaceRegistry {
    bool public globalPaused;

    mapping(address => bool) private _pausedContracts;

    constructor(address _owner) Ownable(_owner) {
        _registerInterface(_maatEmergencyInterfaceId);
    }

    function globalPause() external onlyOwner {
        if (globalPaused) revert EnforcedPause();
        globalPaused = true;
        emit GlobalPaused();
    }

    function globalUnpause() external onlyOwner {
        if (!globalPaused) revert ExpectedPause();
        globalPaused = false;
        emit GlobalUnpaused();
    }

    function pause(address addr) external onlyOwner {
        if (_pausedContracts[addr]) revert EnforcedPause();
        _pausedContracts[addr] = true;
        emit Paused(addr);
    }

    function unpause(address addr) external onlyOwner {
        if (!_pausedContracts[addr]) revert ExpectedPause();
        _pausedContracts[addr] = false;
        emit Unpaused(addr);
    }

    function paused(address addr) external view returns (bool) {
        if (globalPaused) return true;

        return _pausedContracts[addr];
    }
}
