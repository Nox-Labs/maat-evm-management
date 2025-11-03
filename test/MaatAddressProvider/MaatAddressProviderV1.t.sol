// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "./_MaatAddressProviderV1.Setup.t.sol";

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

import {MaatAddressProviderV2} from "../utils/mock/MaatAddressProviderV2.sol";

contract MaatAddressProviderV1Test is MaatAddressProviderTestSetup {
    function test_initialize_ShouldRevertIfZeroAddress() public {
        vm.expectRevert(Initializable.InvalidInitialization.selector);

        maatAddressProvider.initialize(address(0));
    }

    function test_getVaults_ShouldReturnEmptyArrayIfNoVaults() public view {
        assertEq(maatAddressProvider.getVaults().length, 0);
    }

    function test_getStrategies_ShouldReturnEmptyArrayIfNoStrategies() public view {
        assertEq(maatAddressProvider.getStrategies().length, 0);
    }

    function test_getVaults_ShouldReturnVaults() public {
        maatAddressProvider.addVault(vault);
        assertEq(maatAddressProvider.getVaults().length, 1);
        assertEq(maatAddressProvider.getVaults()[0], vault);
    }

    function test_getStrategies_ShouldReturnStrategies() public {
        maatAddressProvider.addStrategy(strategy);
        assertEq(maatAddressProvider.getStrategies().length, 1);
        assertEq(maatAddressProvider.getStrategies()[0], strategy);
    }

    function test_oracle_ShouldReturnOracle() public {
        maatAddressProvider.changeOracle(oracle);
        assertEq(maatAddressProvider.oracle(), oracle);
    }

    function test_oracle_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.oracle();
    }

    function test_tokensBridge_ShouldReturnTokensBridge() public {
        maatAddressProvider.changeTokensBridge(tokensBridge);
        assertEq(maatAddressProvider.tokensBridge(), tokensBridge);
    }

    function test_tokensBridge_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.tokensBridge();
    }

    function test_incentiveController_ShouldReturnIncentiveController() public {
        maatAddressProvider.changeIncentiveController(incentiveController);
        assertEq(maatAddressProvider.incentiveController(), incentiveController);
    }

    function test_incentiveController_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.incentiveController();
    }

    function test_sharesBridge_ShouldReturnSharesBridge() public {
        maatAddressProvider.changeSharesBridge(sharesBridge);
        assertEq(maatAddressProvider.sharesBridge(), sharesBridge);
    }

    function test_sharesBridge_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.sharesBridge();
    }

    function test_emergency_ShouldReturnEmergency() public {
        maatAddressProvider.changeEmergency(emergency);
        assertEq(maatAddressProvider.emergency(), emergency);
    }

    function test_emergency_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.emergency();
    }

    function test_strategiesFactory_ShouldReturnStrategiesFactory() public {
        maatAddressProvider.changeStrategiesFactory(strategiesFactory);
        assertEq(maatAddressProvider.strategiesFactory(), strategiesFactory);
    }

    function test_strategiesFactory_ShouldRevertIfAddressZero() public {
        vm.expectRevert(BaseErrors.ZeroAddress.selector);
        maatAddressProvider.strategiesFactory();
    }

    function test_upgradeToAndCall_ShouldUpgradeAndCall() public {
        MaatAddressProviderV2 newImplementation = new MaatAddressProviderV2();

        maatAddressProvider.upgradeToAndCall(
            address(newImplementation), abi.encodeWithSignature("initialize()")
        );

        assertEq(address(maatAddressProvider.owner()), address(1));
        assertEq(MaatAddressProviderV2(address(maatAddressProvider)).newVariable(), "new");
        assertEq(
            maatAddressProvider.supportsInterface(bytes4(keccak256("MAAT.V2.AddressProvider"))),
            true
        );
        assertEq(address(maatAddressProvider.implementation()), address(newImplementation));
    }

    function test_setup_MaatContracts_ShouldSetupMaatContracts() public {
        _setup_MaatAddressProviderV1_MaatContracts(
            maatAddressProvider,
            oracle,
            emergency,
            tokensBridge,
            sharesBridge,
            strategiesFactory,
            incentiveController
        );

        assertEq(maatAddressProvider.oracle(), oracle);
        assertEq(maatAddressProvider.emergency(), emergency);
        assertEq(maatAddressProvider.tokensBridge(), tokensBridge);
        assertEq(maatAddressProvider.sharesBridge(), sharesBridge);
        assertEq(maatAddressProvider.strategiesFactory(), strategiesFactory);
    }
}
