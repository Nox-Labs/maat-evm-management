// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatEmergency.Setup.t.sol";

contract MaatEmergencyTest is MaatEmergencyTestSetup {
    function test_supportsInterface_ShouldSupportEmergencyInterface() public view {
        assert(maatEmergency.supportsInterface(_maatEmergencyInterfaceId));
    }

    function test_constructor_ShouldRevertIfZeroAddress() public {
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableInvalidOwner.selector, address(0)));
        new MaatEmergency(address(0));
    }
}
