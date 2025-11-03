// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import "./_MaatEmergency.Setup.t.sol";

contract GlobalPause is MaatEmergencyTestSetup {
    function test_ShouldPause() public {
        maatEmergency.globalPause();
        assertTrue(maatEmergency.paused(address(0)));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatEmergency.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatEmergency.globalPause();
    }

    function test_ShouldRevertIfAlreadyPaused() public {
        maatEmergency.globalPause();

        vm.expectRevert(IMaatEmergency.EnforcedPause.selector);
        maatEmergency.globalPause();
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatEmergency.GlobalPaused();
        maatEmergency.globalPause();
    }
}
