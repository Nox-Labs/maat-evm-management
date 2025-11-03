// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {ERC165Registry} from "../../../src/common/ERC165Registry.sol";
import {MaatInterfaceRegistry} from "../../../src/utils/MaatInterfaceRegistry.sol";

import {IStrategy} from "../../../src/interfaces/external/IStrategy.sol";

contract StrategyMock is ERC165Registry, MaatInterfaceRegistry {
    constructor() {
        __ERC165Registry_init();
        _registerInterface(_maatStrategyInterfaceId);
    }

    function getStrategyId() public pure returns (bytes32) {
        return bytes32(0);
    }

    function getStrategyParams() public pure returns (IStrategy.StrategyParams memory) {
        return IStrategy.StrategyParams(0, address(0), address(0), 0, new string[](0));
    }
}

contract VaultMock is ERC165Registry, MaatInterfaceRegistry {
    address _asset;

    constructor(address assetAddress) {
        __ERC165Registry_init();
        _registerInterface(_maatVaultInterfaceId);

        _asset = assetAddress;
    }

    function asset() public view returns (address) {
        return _asset;
    }
}

abstract contract Mock is ERC165Registry, MaatInterfaceRegistry {
    constructor() {
        __ERC165Registry_init();
    }
}

contract TokensBridgeMock is Mock {
    constructor() {
        _registerInterface(_maatTokensBridgeInterfaceId);
    }
}

contract SharesBridgeMock is Mock {
    constructor() {
        _registerInterface(_maatSharesBridgeInterfaceId);
    }
}

contract OracleMock is Mock {
    constructor() {
        _registerInterface(_maatOracleInterfaceId);
    }
}

contract IncentiveControllerMock is Mock {
    constructor() {
        _registerInterface(_maatIncentiveControllerInterfaceId);
    }
}

contract StrategiesFactoryMock is Mock {
    constructor() {
        _registerInterface(_maatStrategiesFactoryInterfaceId);
    }
}
