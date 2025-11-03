// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

interface IMaatEmergency {
    /// @notice Pauses the global pause state
    function globalPause() external;

    /// @notice Unpauses the global pause state
    function globalUnpause() external;

    /// @notice Global pause state
    function globalPaused() external view returns (bool);

    /// @notice Pauses a contract
    function pause(address addr) external;

    /// @notice Unpauses a contract
    function unpause(address addr) external;

    /// @notice Checks if a contract is paused
    /// @notice If global pause is active, this will return true
    function paused(address addr) external view returns (bool);

    /// @notice Emitted when the global pause/unpause state is toggled
    event GlobalPaused();
    event GlobalUnpaused();

    /// @notice Emitted when a contract is paused/unpaused
    event Paused(address account);
    event Unpaused(address account);

    error EnforcedPause();
    error ExpectedPause();
}
