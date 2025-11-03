// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeIncentiveController is MaatAddressProviderTestSetup {
    function test_ShouldChangeIncentiveController() public {
        maatAddressProvider.changeIncentiveController(incentiveController);
        assertEq(maatAddressProvider.incentiveController(), incentiveController);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeIncentiveController(incentiveController);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeIncentiveController(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.IncentiveControllerChanged(address(0), incentiveController);
        maatAddressProvider.changeIncentiveController(incentiveController);
    }
}
