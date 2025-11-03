// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import "./_MaatEmergency.Setup.t.sol";

contract Pause is MaatEmergencyTestSetup {
    function test_ShouldPause() public {
        maatEmergency.pause(address(0));
        assertTrue(maatEmergency.paused(address(0)));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatEmergency.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatEmergency.pause(address(0));
    }

    function test_ShouldRevertIfAlreadyPaused() public {
        maatEmergency.pause(address(0));

        vm.expectRevert(IMaatEmergency.EnforcedPause.selector);
        maatEmergency.pause(address(0));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatEmergency.Paused(address(1));
        maatEmergency.pause(address(1));
    }
}
