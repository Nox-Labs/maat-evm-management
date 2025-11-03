// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {IStrategy} from "./external/IStrategy.sol";

interface IMaatAddressProvider {
    /* ======== EXTERNAL ======== */
    function addStrategy(address strategy) external;
    function removeStrategy(address strategy) external;

    function addVault(address vault) external;
    function removeVault(address vault) external;

    function changeOracle(address newOracle) external;
    function changeIncentiveController(address newIncentiveController) external;
    function changeTokensBridge(address newTokensBridge) external;
    function changeSharesBridge(address newSharesBridge) external;
    function changeEmergency(address newEmergency) external;
    function changeStrategiesFactory(address newStrategiesFactory) external;

    /* ======== VIEW ======== */
    function isVault(address vault) external view returns (bool isVault);
    function isStrategy(address strategy) external view returns (bool isStrategy);

    function getVaults() external view returns (address[] memory vaults);
    function getStrategies() external view returns (address[] memory strategies);

    function oracle() external view returns (address oracle);
    function tokensBridge() external view returns (address tokensBridge);
    function incentiveController() external view returns (address incentiveController);
    function sharesBridge() external view returns (address sharesBridge);
    function emergency() external view returns (address emergency);
    function strategiesFactory() external view returns (address strategiesFactory);

    /* ======== EVENTS ======== */
    event StrategyDeprecated(address strategy);
    event StrategyRegistered(address strategy, bytes32 strategyId, IStrategy.StrategyParams params);

    event VaultDeprecated(address vault);
    event VaultRegistered(
        address vault, address asset, string assetName, string assetSymbol, uint8 decimals
    );

    event OracleChanged(address prevOracle, address newOracle);
    event IncentiveControllerChanged(
        address prevIncentiveController, address newIncentiveController
    );
    event TokensBridgeChanged(address prevTokensBridge, address newTokensBridge);
    event SharesBridgeChanged(address prevSharesBridge, address newSharesBridge);
    event EmergencyChanged(address prevMaatEmergency, address newMaatEmergency);
    event StrategiesFactoryChanged(address prevStrategiesFactory, address newStrategiesFactory);

    event Paused(address account);
    event Unpaused(address account);
}
