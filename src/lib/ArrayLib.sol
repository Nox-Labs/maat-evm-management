// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

library ArrayLib {
    function remove(address[] storage array, address addressToRemove) internal returns (bool) {
        for (uint256 i = 0; i < array.length; i++) {
            if (array[i] == addressToRemove) {
                if (array.length > 1) {
                    array[i] = array[array.length - 1];
                }
                array.pop();
                return true;
            }
        }

        return false;
    }

    function indexOf(address[] memory array, address addressToFind)
        internal
        pure
        returns (uint256)
    {
        for (uint256 i = 0; i < array.length; i++) {
            if (array[i] == addressToFind) return i;
        }

        return type(uint256).max;
    }

    function contain(address[] memory array, address addressToFind) internal pure returns (bool) {
        return indexOf(array, addressToFind) != type(uint256).max;
    }

    function flat(address[][] memory array) internal pure returns (address[] memory flattened) {
        uint256 totalLength = 0;
        for (uint256 i = 0; i < array.length; i++) {
            totalLength += array[i].length;
        }

        flattened = new address[](totalLength);

        uint256 currentIndex = 0;
        for (uint256 i = 0; i < array.length; i++) {
            for (uint256 j = 0; j < array[i].length; j++) {
                flattened[currentIndex++] = array[i][j];
            }
        }
    }

    function removeDuplicates(address[] memory array)
        internal
        pure
        returns (address[] memory uniqueArray)
    {
        uint256 uniqueCount = 0;
        uniqueArray = new address[](array.length);

        for (uint256 i = 0; i < array.length; i++) {
            if (indexOf(uniqueArray, array[i]) == type(uint256).max) {
                uniqueArray[uniqueCount++] = array[i];
            }
        }

        address[] memory result = new address[](uniqueCount);
        for (uint256 i = 0; i < uniqueCount; i++) {
            result[i] = uniqueArray[i];
        }

        return result;
    }
}
