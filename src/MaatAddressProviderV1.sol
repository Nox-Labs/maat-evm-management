// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {UUPSProxy} from "./common/UUPSProxy.sol";
import {MaatInterfaceRegistry} from "./utils/MaatInterfaceRegistry.sol";

import {IMaatVault} from "./interfaces/external/IMaatVault.sol";
import {IStrategy} from "./interfaces/external/IStrategy.sol";
import {IMaatAddressProvider} from "./interfaces/IMaatAddressProvider.sol";

import {ArrayLib} from "./lib/ArrayLib.sol";

contract MaatAddressProviderV1 is UUPSProxy, IMaatAddressProvider, MaatInterfaceRegistry {
    using ArrayLib for address[];

    address[] _vaults;
    address[] _strategies;

    address private _oracle;
    address private _tokensBridge;
    address private _incentiveController;
    address private _sharesBridge;
    address private _emergency;
    address private _strategiesFactory;

    mapping(address vault => bool isVault) public isVault;
    mapping(address strategy => bool isStrategy) public isStrategy;

    function initialize(address _owner) public initializer {
        __UUPSProxy_init(_owner);
        __ERC165Registry_init();
        __MaatInterfaceRegistry_init();

        _registerInterface(_maatAddressProviderInterfaceId);
    }

    /* ======== EXTERNAL ======== */

    function addStrategy(address strategy)
        external
        onlyOwner
        validateInterface(strategy, _maatStrategyInterfaceId)
    {
        if (isStrategy[strategy]) revert ElementAlreadyExists();

        isStrategy[strategy] = true;
        _strategies.push(strategy);

        emit StrategyRegistered(
            strategy, IStrategy(strategy).getStrategyId(), (IStrategy(strategy)).getStrategyParams()
        );
    }

    function removeStrategy(address strategy) external onlyOwner {
        bool removed = _strategies.remove(strategy);
        if (!removed) revert ElementNotFound();

        isStrategy[strategy] = false;

        emit StrategyDeprecated(strategy);
    }

    function addVault(address vault)
        external
        onlyOwner
        validateInterface(vault, _maatVaultInterfaceId)
    {
        if (isVault[vault]) revert ElementAlreadyExists();

        isVault[vault] = true;
        _vaults.push(vault);

        address asset = IMaatVault(vault).asset();
        uint8 decimals = IMaatVault(asset).decimals();
        string memory name = IMaatVault(asset).name();
        string memory symbol = IMaatVault(asset).symbol();

        emit VaultRegistered(vault, asset, name, symbol, decimals);
    }

    function removeVault(address vault) external onlyOwner {
        bool removed = _vaults.remove(vault);
        if (!removed) revert ElementNotFound();

        isVault[vault] = false;

        emit VaultDeprecated(vault);
    }

    function changeOracle(address newOracle)
        external
        onlyOwner
        validateInterface(newOracle, _maatOracleInterfaceId)
    {
        emit OracleChanged(_oracle, newOracle);

        _oracle = newOracle;
    }

    function changeIncentiveController(address newIncentiveController)
        external
        onlyOwner
        validateInterface(newIncentiveController, _maatIncentiveControllerInterfaceId)
    {
        emit IncentiveControllerChanged(_incentiveController, newIncentiveController);

        _incentiveController = newIncentiveController;
    }

    function changeTokensBridge(address newTokensBridge)
        external
        onlyOwner
        validateInterface(newTokensBridge, _maatTokensBridgeInterfaceId)
    {
        emit TokensBridgeChanged(_tokensBridge, newTokensBridge);

        _tokensBridge = newTokensBridge;
    }

    function changeSharesBridge(address newSharesBridge)
        external
        onlyOwner
        validateInterface(newSharesBridge, _maatSharesBridgeInterfaceId)
    {
        emit SharesBridgeChanged(_sharesBridge, newSharesBridge);

        _sharesBridge = newSharesBridge;
    }

    function changeEmergency(address newEmergency)
        external
        onlyOwner
        validateInterface(newEmergency, _maatEmergencyInterfaceId)
    {
        emit EmergencyChanged(_emergency, newEmergency);

        _emergency = newEmergency;
    }

    function changeStrategiesFactory(address newStrategiesFactory)
        external
        onlyOwner
        validateInterface(newStrategiesFactory, _maatStrategiesFactoryInterfaceId)
    {
        emit StrategiesFactoryChanged(_strategiesFactory, newStrategiesFactory);

        _strategiesFactory = newStrategiesFactory;
    }

    /* ======== VIEW ======== */

    function getVaults() external view returns (address[] memory vaults) {
        return _vaults;
    }

    function getStrategies() external view returns (address[] memory strategies) {
        return _strategies;
    }

    function oracle() external view noZeroAddress(_oracle) returns (address) {
        return _oracle;
    }

    function tokensBridge() external view noZeroAddress(_tokensBridge) returns (address) {
        return _tokensBridge;
    }

    function incentiveController()
        external
        view
        noZeroAddress(_incentiveController)
        returns (address)
    {
        return _incentiveController;
    }

    function sharesBridge() external view noZeroAddress(_sharesBridge) returns (address) {
        return _sharesBridge;
    }

    function emergency() external view noZeroAddress(_emergency) returns (address) {
        return _emergency;
    }

    function strategiesFactory()
        external
        view
        noZeroAddress(_strategiesFactory)
        returns (address)
    {
        return _strategiesFactory;
    }
}
