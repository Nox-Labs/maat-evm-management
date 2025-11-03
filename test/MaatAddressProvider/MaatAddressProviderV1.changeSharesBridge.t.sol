// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeSharesBridge is MaatAddressProviderTestSetup {
    function test_ShouldChangeSharesBridge() public {
        maatAddressProvider.changeSharesBridge(sharesBridge);
        assertEq(maatAddressProvider.sharesBridge(), sharesBridge);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeSharesBridge(sharesBridge);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeSharesBridge(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.SharesBridgeChanged(address(0), sharesBridge);
        maatAddressProvider.changeSharesBridge(sharesBridge);
    }
}
