// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

contract MaatInterfaceRegistry {
    bytes4 _maatAddressProviderInterfaceId;
    bytes4 _maatEmergencyInterfaceId;
    bytes4 _maatStrategiesFactoryInterfaceId;
    bytes4 _maatIncentiveControllerInterfaceId;
    bytes4 _maatStrategyInterfaceId;
    bytes4 _maatVaultInterfaceId;
    bytes4 _maatOracleInterfaceId;
    bytes4 _maatTokensBridgeInterfaceId;
    bytes4 _maatSharesBridgeInterfaceId;

    constructor() {
        __MaatInterfaceRegistry_init();
    }

    // This function is used by proxy contracts
    function __MaatInterfaceRegistry_init() internal {
        /* ======== MANAGEMENT ======== */
        _maatAddressProviderInterfaceId = bytes4(keccak256("MAAT.V1.AddressProvider"));
        _maatEmergencyInterfaceId = bytes4(keccak256("MAAT.V1.Emergency"));
        /* ======== STRATEGY ======== */
        _maatStrategiesFactoryInterfaceId = bytes4(keccak256("MAAT.V1.StrategiesFactory"));
        _maatIncentiveControllerInterfaceId = bytes4(keccak256("MAAT.V1.IncentiveController"));
        _maatStrategyInterfaceId = bytes4(keccak256("MAAT.V1.Strategy"));
        /* ======== CORE ======== */
        _maatVaultInterfaceId = bytes4(keccak256("MAAT.V1.Vault"));
        _maatOracleInterfaceId = bytes4(keccak256("MAAT.V1.Oracle"));
        /* ======== CROSS-CHAIN ======== */
        _maatTokensBridgeInterfaceId = bytes4(keccak256("MAAT.V1.TokensBridge"));
        _maatSharesBridgeInterfaceId = bytes4(keccak256("MAAT.V1.SharesBridge"));
    }
}
