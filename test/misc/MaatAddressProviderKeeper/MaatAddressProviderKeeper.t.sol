// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.22;

import "../../utils/TestUtils.sol";

import {MaatAddressProviderV1} from "../../../src/MaatAddressProviderV1.sol";

import {MaatAddressProviderKeeper} from "../../../src/utils/MaatAddressProviderKeeper.sol";
import {MaatInterfaceRegistry} from "../../../src/utils/MaatInterfaceRegistry.sol";

import {ManagementDeployer} from "../../../script/ManagementDeployer.sol";

import {ProviderKeeperUserMock} from "../../utils/mock/ProviderKeeperUserMock.sol";

import {BaseErrors} from "../../../src/common/BaseErrors.sol";

contract MaatAddressProviderKeeperTest is TestUtils, ManagementDeployer {
    MaatAddressProviderKeeper public maatAddressProviderKeeper;

    ProviderKeeperUserMock public providerKeeperUserMock;

    MaatAddressProviderV1 public maatAddressProvider;

    address someERC165SupportingAddress = 0x6bcCf39Ddc5f71B559B5fada94330eEc6945EE2b;

    bytes revertData;

    constructor() {
        revertData = abi.encodeWithSelector(
            BaseErrors.DoesNotImplementInterface.selector,
            someERC165SupportingAddress,
            _maatAddressProviderInterfaceId // this variable is initialized only after constructor in MaatInterfaceRegistry
        );
    }

    function _beforeSetup() internal override {
        fork(42161);
    }

    function _setUp() internal virtual override {
        maatAddressProvider = _deploy_MaatAddressProviderV1(
            address(create3Factory), address(this), "MaatAddressProviderV1"
        );

        maatAddressProviderKeeper = new MaatAddressProviderKeeper(address(maatAddressProvider));

        providerKeeperUserMock = new ProviderKeeperUserMock(address(maatAddressProvider));
    }

    function test_constructor_ShouldRevertIfInvalidProvider() public {
        vm.expectRevert(revertData);
        new MaatAddressProviderKeeper(someERC165SupportingAddress);

        vm.expectRevert(revertData);
        new ProviderKeeperUserMock(someERC165SupportingAddress);
    }

    function test_addressProvider_ShouldReturnProvider() public view {
        assertEq(address(maatAddressProviderKeeper.addressProvider()), address(maatAddressProvider));
    }

    function test_functionThatValidateZeroUint_ShouldRevertIfZeroUint() public {
        vm.expectRevert(BaseErrors.ZeroUint.selector);
        providerKeeperUserMock.functionThatValidateZeroUint(0);

        providerKeeperUserMock.functionThatValidateZeroUint(1);
    }

    function test_functionThatValidateZeroAddress_ShouldRevertIfZeroAddress() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        providerKeeperUserMock.functionThatValidateZeroAddress(address(0));
    }

    function test_functionThatValidateAddressProviderInterface_ShouldRevertIfInvalidAddress()
        public
    {
        vm.expectRevert(revertData);
        providerKeeperUserMock.functionThatValidateAddressProviderInterface(
            someERC165SupportingAddress
        );
    }

    function testFuzz_ArrayLibRemove(uint256 addressToRemove) public {
        providerKeeperUserMock.ArrayLibRemove(address(1));
        providerKeeperUserMock.ArrayLibRemove(address(100));

        vm.assume(addressToRemove > 1 && addressToRemove < 100);

        address[] memory array =
            providerKeeperUserMock.ArrayLibRemove(address(uint160(addressToRemove)));
        assertEq(array.length, 97);
    }

    function test_ArrayLibIndexOf() public view {
        uint256 index = providerKeeperUserMock.ArrayLibIndexOf(address(2));
        assertEq(index, 1);
    }
}
