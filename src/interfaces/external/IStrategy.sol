// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {IERC4626} from "@openzeppelin/contracts/interfaces/IERC4626.sol";

/// @notice Interface for all strategies
interface IStrategy is IERC4626 {
    struct StrategyInitParams {
        StrategyParams params;
        address admin;
        address maatAddressProvider;
        address wrapper;
        address feeReceiver;
        uint256 fee;
    }

    /// @notice Metadata parameters for all strategies
    struct StrategyParams {
        uint32 chainId;
        address token;
        address protocolVault;
        uint8 protocolVersion;
        string[] protocolPath;
    }

    function initialize(StrategyInitParams memory initParams, bytes memory protocolSpecificData)
        external;

    /// @notice Get strategy parameters
    /// @return strategyParams Strategy parameters
    function getStrategyParams() external view returns (StrategyParams memory);

    /// @notice Get strategy id
    /// @return strategyId Strategy id
    /// @dev This is used for off-chain service to identify strategy
    /// @dev Generated from strategyParams
    function getStrategyId() external view returns (bytes32 strategyId);

    /* ============ ERRORS ============ */

    error ZeroAssets();
    error ZeroShares();
    error DepositExceedsLimit(uint256 maxDeposit, uint256 depositAmount);
    error WithdrawExceedsLimit(uint256 maxWithdraw, uint256 withdrawAmount);
}
