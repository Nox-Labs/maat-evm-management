// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeStrategiesFactory is MaatAddressProviderTestSetup {
    function test_ShouldChangeStrategiesFactory() public {
        maatAddressProvider.changeStrategiesFactory(strategiesFactory);
        assertEq(maatAddressProvider.strategiesFactory(), strategiesFactory);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeStrategiesFactory(strategiesFactory);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeStrategiesFactory(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.StrategiesFactoryChanged(address(0), strategiesFactory);
        maatAddressProvider.changeStrategiesFactory(strategiesFactory);
    }
}
