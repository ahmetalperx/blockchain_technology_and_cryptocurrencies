// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title FERIT - Blockchain Technology and Cryptocurrencies
 * @notice Laboratory Exercise 5 - Assignment 1
 * 
 * Task Requirements:
 * - Contract named 'Parent' with internal array of numbers (statically initialized).
 * - Implements functions from Figure 13: get, getArr, push, pop, getLength, remove.
 * - Implements increaseValue(index, amount) and decreaseValue(index, amount).
 * - Contract named 'Child' that inherits from Parent ('is Parent').
 * - Implements squareAllElements() (squares all array elements).
 * - Implements contains(number) returning boolean if number is in array.
 * - Private variable 'arrayAvg' initialized to 0 in constructor.
 * - Function setAverage() that computes and sets the average of array elements.
 * - Getter function getAverage() returning arrayAvg.
 */

contract Parent {

    // Internal array initialized statically
    uint[] internal arr = [2, 4, 6, 8, 10];

    // Returns element at index i
    function get(uint i) public view returns (uint) {
        require(i < arr.length, "Index out of bounds");
        return arr[i];
    }

    // Returns entire array
    function getArr() public view returns (uint[] memory) {
        return arr;
    }

    // Appends new element to array
    function push(uint i) public {
        arr.push(i);
    }

    // Removes last element and decreases array length
    function pop() public {
        require(arr.length > 0, "Array is empty");
        arr.pop();
    }

    // Returns array length
    function getLength() public view returns (uint) {
        return arr.length;
    }

    // Resets element at index to 0 without decreasing array length (delete)
    function remove(uint index) public {
        require(index < arr.length, "Index out of bounds");
        delete arr[index];
    }

    // Increases the value of a given array element by an amount
    function increaseValue(uint index, uint amount) public {
        require(index < arr.length, "Index out of bounds");
        arr[index] += amount;
    }

    // Decreases the value of a given array element by an amount
    function decreaseValue(uint index, uint amount) public {
        require(index < arr.length, "Index out of bounds");
        require(arr[index] >= amount, "Amount exceeds element value");
        arr[index] -= amount;
    }

}

contract Child is Parent {

    // Private variable holding array average, initialized to 0
    uint private arrayAvg;

    constructor() {
        arrayAvg = 0;
    }

    // Squares the values of all array elements
    function squareAllElements() public {
        for (uint i = 0; i < arr.length; i++) {
            arr[i] = arr[i] * arr[i];
        }
    }

    // Checks whether a given number exists in the array
    function contains(uint number) public view returns (bool) {
        for (uint i = 0; i < arr.length; i++) {
            if (arr[i] == number) {
                return true;
            }
        }
        return false;
    }

    // Calculates and sets arrayAvg to the average of all array elements
    function setAverage() public {
        require(arr.length > 0, "Array is empty");
        uint sum = 0;
        for (uint i = 0; i < arr.length; i++) {
            sum += arr[i];
        }
        arrayAvg = sum / arr.length;
    }

    // Getter function for arrayAvg
    function getAverage() public view returns (uint) {
        return arrayAvg;
    }

}
