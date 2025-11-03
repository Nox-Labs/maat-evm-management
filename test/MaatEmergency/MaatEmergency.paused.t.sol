// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import "./_MaatEmergency.Setup.t.sol";

contract Paused is MaatEmergencyTestSetup {
    function test_ShouldReturnTrueIfGlobalPaused() public {
        maatEmergency.globalPause();
        assertTrue(maatEmergency.paused(address(0)));
    }

    function test_ShouldReturnTrueIfContractPaused() public {
        maatEmergency.pause(address(0));
        assertTrue(maatEmergency.paused(address(0)));
    }
}
