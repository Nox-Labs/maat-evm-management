// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeEmergency is MaatAddressProviderTestSetup {
    function test_ShouldChangeEmergency() public {
        maatAddressProvider.changeEmergency(emergency);
        assertEq(maatAddressProvider.emergency(), emergency);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeEmergency(emergency);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeEmergency(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.EmergencyChanged(address(0), emergency);
        maatAddressProvider.changeEmergency(emergency);
    }
}
