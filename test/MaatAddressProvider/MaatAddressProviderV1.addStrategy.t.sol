// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract AddStrategy is MaatAddressProviderTestSetup {
    function test_ShouldAddStrategy() public {
        maatAddressProvider.addStrategy(strategy);
        assertEq(maatAddressProvider.isStrategy(strategy), true);
        assertTrue(ArrayLib.contain(maatAddressProvider.getStrategies(), strategy));
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.addStrategy(strategy);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.addStrategy(address(maatAddressProvider));
    }

    function test_ShouldRevertIfAlreadyAdded() public {
        maatAddressProvider.addStrategy(strategy);
        vm.expectRevert(BaseErrors.ElementAlreadyExists.selector);
        maatAddressProvider.addStrategy(strategy);
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.StrategyRegistered(
            strategy, IStrategy(strategy).getStrategyId(), IStrategy(strategy).getStrategyParams()
        );
        maatAddressProvider.addStrategy(strategy);
    }
}
