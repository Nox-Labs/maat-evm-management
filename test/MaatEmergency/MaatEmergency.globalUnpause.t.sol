// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

import "./_MaatEmergency.Setup.t.sol";

contract GlobalUnpause is MaatEmergencyTestSetup {
    function test_ShouldUnpause() public {
        maatEmergency.globalPause();
        maatEmergency.globalUnpause();
        assertFalse(maatEmergency.paused(address(0)));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatEmergency.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatEmergency.globalUnpause();
    }

    function test_ShouldRevertIfAlreadyUnpaused() public {
        vm.expectRevert(IMaatEmergency.ExpectedPause.selector);
        maatEmergency.globalUnpause();
    }

    function test_ShouldEmitEvent() public {
        maatEmergency.globalPause();

        vm.expectEmit();
        emit IMaatEmergency.GlobalUnpaused();
        maatEmergency.globalUnpause();
    }
}
