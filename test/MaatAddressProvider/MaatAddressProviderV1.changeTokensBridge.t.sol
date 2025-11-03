// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeTokensBridge is MaatAddressProviderTestSetup {
    function test_ShouldChangeTokensBridge() public {
        maatAddressProvider.changeTokensBridge(tokensBridge);
        assertEq(maatAddressProvider.tokensBridge(), tokensBridge);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeTokensBridge(tokensBridge);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeTokensBridge(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.TokensBridgeChanged(address(0), tokensBridge);
        maatAddressProvider.changeTokensBridge(tokensBridge);
    }
}
