// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract RemoveVault is MaatAddressProviderTestSetup {
    function test_ShouldRemoveVault() public {
        maatAddressProvider.addVault(vault);
        maatAddressProvider.removeVault(vault);
        assertEq(maatAddressProvider.isVault(vault), false);
        assertFalse(ArrayLib.contain(maatAddressProvider.getVaults(), vault));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.addVault(vault);
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.removeVault(vault);
    }

    function test_ShouldRevertIfNotAdded() public {
        vm.expectRevert(BaseErrors.ElementNotFound.selector);
        maatAddressProvider.removeVault(vault);
    }
}
