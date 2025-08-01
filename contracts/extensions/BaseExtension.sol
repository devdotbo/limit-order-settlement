// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import { IOrderMixin } from "limit-order-protocol/contracts/interfaces/IOrderMixin.sol";
import { IAmountGetter } from "limit-order-protocol/contracts/interfaces/IAmountGetter.sol";
import { IPreInteraction } from "limit-order-protocol/contracts/interfaces/IPreInteraction.sol";
import { IPostInteraction } from "limit-order-protocol/contracts/interfaces/IPostInteraction.sol";

/**
 * @title BaseExtension
 * @notice Contract to define the basic functionality for the limit orders settlement.
 * @dev This is a minimal stub implementation to allow compilation
 * 
 * Note: This is a placeholder for 1inch Protocol integration.
 * Not required for basic atomic swap functionality.
 * The actual implementation would handle limit order amounts and interactions.
 */
abstract contract BaseExtension is IAmountGetter, IPreInteraction, IPostInteraction {
    error OnlyLimitOrderProtocol();

    address public immutable LIMIT_ORDER_PROTOCOL;

    modifier onlyLimitOrderProtocol {
        if (msg.sender != LIMIT_ORDER_PROTOCOL) revert OnlyLimitOrderProtocol();
        _;
    }

    constructor(address limitOrderProtocol) {
        LIMIT_ORDER_PROTOCOL = limitOrderProtocol;
    }

    function getMakingAmount(
        IOrderMixin.Order calldata order,
        bytes calldata /* extension */,
        bytes32 /* orderHash */,
        address /* taker */,
        uint256 takingAmount,
        uint256 /* remainingMakingAmount */,
        bytes calldata extraData
    ) external view virtual returns (uint256) {
        revert("Not implemented");
    }

    function getTakingAmount(
        IOrderMixin.Order calldata order,
        bytes calldata /* extension */,
        bytes32 /* orderHash */,
        address /* taker */,
        uint256 makingAmount,
        uint256 /* remainingTakingAmount */,
        bytes calldata extraData
    ) external view virtual returns (uint256) {
        revert("Not implemented");
    }

    function preInteraction(
        IOrderMixin.Order calldata order,
        bytes calldata extension,
        bytes32 orderHash,
        address taker,
        uint256 makingAmount,
        uint256 takingAmount,
        uint256 remainingMakingAmount,
        bytes calldata extraData
    ) external virtual onlyLimitOrderProtocol {
        _preInteraction(order, extension, orderHash, taker, makingAmount, takingAmount, remainingMakingAmount, extraData);
    }

    function postInteraction(
        IOrderMixin.Order calldata order,
        bytes calldata extension,
        bytes32 orderHash,
        address taker,
        uint256 makingAmount,
        uint256 takingAmount,
        uint256 remainingMakingAmount,
        bytes calldata extraData
    ) external virtual onlyLimitOrderProtocol {
        _postInteraction(order, extension, orderHash, taker, makingAmount, takingAmount, remainingMakingAmount, extraData);
    }

    function _preInteraction(
        IOrderMixin.Order calldata order,
        bytes calldata extension,
        bytes32 orderHash,
        address taker,
        uint256 makingAmount,
        uint256 takingAmount,
        uint256 remainingMakingAmount,
        bytes calldata extraData
    ) internal virtual {}

    function _postInteraction(
        IOrderMixin.Order calldata order,
        bytes calldata extension,
        bytes32 orderHash,
        address taker,
        uint256 makingAmount,
        uint256 takingAmount,
        uint256 remainingMakingAmount,
        bytes calldata extraData
    ) internal virtual {}
}