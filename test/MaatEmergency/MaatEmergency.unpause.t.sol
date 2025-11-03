// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import "./_MaatEmergency.Setup.t.sol";

contract Unpause is MaatEmergencyTestSetup {
    function test_ShouldUnpause() public {
        maatEmergency.pause(address(0));
        maatEmergency.unpause(address(0));
        assertFalse(maatEmergency.paused(address(0)));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatEmergency.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatEmergency.unpause(address(0));
    }

    function test_ShouldRevertIfNotPaused() public {
        vm.expectRevert(IMaatEmergency.ExpectedPause.selector);
        maatEmergency.unpause(address(0));
    }

    function test_ShouldEmitEvent() public {
        maatEmergency.pause(address(1));
        vm.expectEmit();
        emit IMaatEmergency.Unpaused(address(1));
        maatEmergency.unpause(address(1));
    }
}
