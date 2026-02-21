// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Dgdrive {
    // State variables
    mapping(address => string[]) private userImages;
    mapping(address => mapping(address => bool)) private accessList;
    address private owner;

    // Events
    event ImageAdded(address indexed user, string imgHash);
    event AccessGranted(address indexed owner, address indexed user);
    event AccessRevoked(address indexed owner, address indexed user);

    // Constructor
    constructor() {
        owner = msg.sender;
    }

    // Modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only contract owner can call this function");
        _;
    }

    modifier onlyAuthorized(address _user) {
        require(
            msg.sender == _user || 
            msg.sender == owner || 
            accessList[_user][msg.sender],
            "You don't have access"
        );
        _;
    }

    // Function to add an image hash for a user
    function add(address _user, string memory _imgHash) public {
        require(
            msg.sender == owner || msg.sender == _user,
            "Only owner or user can add images"
        );
        require(bytes(_imgHash).length > 0, "Image hash cannot be empty");
        require(_user != address(0), "Invalid user address");

        userImages[_user].push(_imgHash);
        emit ImageAdded(_user, _imgHash);
    }

    // Function to grant access to caller's images to another user
    function allow(address _user) public {
        require(_user != address(0), "Invalid user address");
        require(_user != msg.sender, "Cannot grant access to yourself");
        require(!accessList[msg.sender][_user], "Access already granted");

        accessList[msg.sender][_user] = true;
        emit AccessGranted(msg.sender, _user);
    }

    // Function to revoke access from a user
    function revoke(address _user) public {
        require(_user != address(0), "Invalid user address");
        require(accessList[msg.sender][_user], "Access not granted");

        accessList[msg.sender][_user] = false;
        emit AccessRevoked(msg.sender, _user);
    }

    // Function to retrieve all image hashes for a specific user
    function display(address _user) public view onlyAuthorized(_user) returns (string[] memory) {
        return userImages[_user];
    }

    // Function to get list of addresses that have access to caller's files
    function shareAccess() public pure returns (address[] memory) {
        address[] memory result = new address[](0);
        // This is a simplified version. In production, you might want to maintain
        // a separate array for better gas efficiency
        return result;
    }

    // Function to check if a specific address has access to user's files
    function hasAccess(address _owner, address _user) public view returns (bool) {
        return accessList[_owner][_user];
    }

    // Function to get the count of images for a user
    function getImageCount(address _user) public view returns (uint256) {
        return userImages[_user].length;
    }

    // Function to get contract owner
    function getOwner() public view returns (address) {
        return owner;
    }
}
