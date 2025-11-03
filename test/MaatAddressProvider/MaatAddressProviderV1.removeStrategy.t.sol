// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract RemoveStrategy is MaatAddressProviderTestSetup {
    function test_ShouldRemoveStrategy() public {
        maatAddressProvider.addStrategy(strategy);
        maatAddressProvider.removeStrategy(strategy);
        assertEq(maatAddressProvider.isStrategy(strategy), false);
        assertFalse(ArrayLib.contain(maatAddressProvider.getStrategies(), strategy));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.addStrategy(strategy);
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.removeStrategy(strategy);
    }

    function test_ShouldRevertIfNotAdded() public {
        vm.expectRevert(BaseErrors.ElementNotFound.selector);
        maatAddressProvider.removeStrategy(strategy);
    }
}
