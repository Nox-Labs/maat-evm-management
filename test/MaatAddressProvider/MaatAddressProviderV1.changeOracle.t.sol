// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

contract ChangeOracle is MaatAddressProviderTestSetup {
    function test_ShouldChangeOracle() public {
        maatAddressProvider.changeOracle(oracle);
        assertEq(maatAddressProvider.oracle(), oracle);
    }

    function test_ShouldRevertIfNotOwner() public {
        maatAddressProvider.transferOwnership(address(1));
        vm.expectRevert(notOwnerRevert);
        maatAddressProvider.changeOracle(oracle);
    }

    function test_ShouldRevertIfNotValidInterface() public {
        vm.expectPartialRevert(BaseErrors.DoesNotImplementInterface.selector);
        maatAddressProvider.changeOracle(address(maatAddressProvider));
    }

    function test_ShouldEmitEvent() public {
        vm.expectEmit();
        emit IMaatAddressProvider.OracleChanged(address(0), oracle);
        maatAddressProvider.changeOracle(oracle);
    }
}
