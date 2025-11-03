// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract AddVault is MaatAddressProviderTestSetup {
    function test_ShouldAddVault() public {
        maatAddressProvider.addVault(vault);
        assertEq(maatAddressProvider.isVault(vault), true);
        assertTrue(ArrayLib.contain(maatAddressProvider.getVaults(), vault));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.addVault(vault);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.addVault(address(maatAddressProvider));
    }

    function test_ShouldRevertIfAlreadyAdded() public {
        maatAddressProvider.addVault(vault);
        vm.expectRevert(BaseErrors.ElementAlreadyExists.selector);
        maatAddressProvider.addVault(vault);
    }

    function test_ShouldEmitEvent() public {
        address asset = IMaatVault(vault).asset();
        uint8 decimals = IMaatVault(asset).decimals();
        string memory name = IMaatVault(asset).name();
        string memory symbol = IMaatVault(asset).symbol();

        vm.expectEmit();
        emit IMaatAddressProvider.VaultRegistered(vault, asset, name, symbol, decimals);
        maatAddressProvider.addVault(vault);
    }
}
