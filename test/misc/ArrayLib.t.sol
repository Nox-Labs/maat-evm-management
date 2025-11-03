// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "../utils/TestUtils.sol";

import {ArrayLib} from "../../src/lib/ArrayLib.sol";

contract ArrayLibTest is TestUtils {
    using ArrayLib for address[];
    using ArrayLib for address[][];

    address[] array;

    function test_remove() public {
        array.push(address(1));
        array.push(address(2));
        array.push(address(3));
        array.push(address(4));

        array.remove(address(1000));
        assertEq(array.length, 4);

        array.remove(address(2));
        assertEq(array.length, 3);
        assertEq(array[0], address(1));
        assertEq(array[1], address(4));
        assertEq(array[2], address(3));

        array.remove(address(3));
        assertEq(array.length, 2);
        assertEq(array[0], address(1));
        assertEq(array[1], address(4));

        array.remove(address(1));
        assertEq(array.length, 1);
        assertEq(array[0], address(4));

        array.remove(address(4));
        assertEq(array.length, 0);
    }

    function test_indexOf() public {
        array.push(address(1));
        array.push(address(2));
        array.push(address(3));
        array.push(address(4));

        assertEq(array.indexOf(address(1)), 0);
        assertEq(array.indexOf(address(2)), 1);
        assertEq(array.indexOf(address(3)), 2);
        assertEq(array.indexOf(address(4)), 3);

        assertEq(array.indexOf(address(1000)), type(uint256).max);
    }

    function test_contain() public {
        array.push(address(1));
        array.push(address(2));
        array.push(address(3));

        assertTrue(array.contain(address(1)));
        assertTrue(array.contain(address(2)));
        assertTrue(array.contain(address(3)));

        assertFalse(array.contain(address(1000)));
    }

    function test_flat() public pure {
        address[][] memory arrays = new address[][](2);
        arrays[0] = new address[](2);
        arrays[0][0] = address(1);
        arrays[0][1] = address(2);
        arrays[1] = new address[](2);
        arrays[1][0] = address(3);
        arrays[1][1] = address(4);

        address[] memory flattened = arrays.flat();
        assertEq(flattened.length, 4);
        assertEq(flattened[0], address(1));
        assertEq(flattened[1], address(2));
        assertEq(flattened[2], address(3));
        assertEq(flattened[3], address(4));
    }

    function test_removeDuplicates() public {
        array.push(address(1));
        array.push(address(2));
        array.push(address(2));
        array.push(address(4));
        array.push(address(4));

        address[] memory uniqueArray = array.removeDuplicates();
        assertEq(uniqueArray.length, 3);
        assertEq(uniqueArray[0], address(1));
        assertEq(uniqueArray[1], address(2));
        assertEq(uniqueArray[2], address(4));
    }
}
