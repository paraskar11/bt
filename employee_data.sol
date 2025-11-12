// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * Title: Employee Data Storage Contract
 * Author: Abhishek Example
 *
 * Concepts Used:
 * - Structs
 * - Dynamic Arrays
 * - Fallback Function
 * 
 * Description:
 * This contract stores employee details on the Ethereum blockchain.
 * It includes functions to add, get, and count employees.
 * The fallback function is triggered when someone sends Ether or calls a non-existing function.
 */
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * Employee Data Smart Contract
 * Demonstrates use of struct, array, and fallback function
 * Includes "print-like" console outputs using events
 */

contract EmployeeData {
    // Structure for Employee
    struct Employee {
        uint256 id;
        string name;
        uint256 age;
        string department;
    }

    // Array to store Employee records
    Employee[] public employees;

    // Events (used like print statements)
    event LogString(string message);
    event EmployeeAdded(uint256 id, string name, uint256 age, string department);
    event FallbackTriggered(address sender, uint256 value, string message);

    // Function to add employee details
    function addEmployee(
        uint256 _id,
        string memory _name,
        uint256 _age,
        string memory _department
    ) public {
        // Log simulated input prompts
        emit LogString("Enter Employee ID, Name, Age, and Department:");
        emit LogString("Data received successfully...");

        // Add employee data
        employees.push(Employee(_id, _name, _age, _department));

        // Print confirmation (via event)
        emit EmployeeAdded(_id, _name, _age, _department);
    }

    // Function to retrieve employee by index
    function getEmployee(uint256 index)
        public
        view
        returns (uint256, string memory, uint256, string memory)
    {
        require(index < employees.length, "Invalid index");
        Employee memory emp = employees[index];
        return (emp.id, emp.name, emp.age, emp.department);
    }

    // Function to get total number of employees
    function getEmployeeCount() public view returns (uint256) {
        return employees.length;
    }

    // Fallback function (triggered on invalid calls or Ether sent)
    fallback() external payable {
        emit FallbackTriggered(msg.sender, msg.value, "Fallback called!");
    }

    // Receive Ether directly
    receive() external payable {
        emit FallbackTriggered(msg.sender, msg.value, "Ether received!");
    }
}

