// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title IMVToken
 * @dev IMV Token for IMVLAND - A Metaverse Project Accessible to Africa
 * @notice ERC20 Token Standard Implementation
 */

interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}

interface IERC20Metadata is IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
}

contract IMVToken is IERC20, IERC20Metadata {
    
    // Token metadata
    string public name = "IMVLAND Token";
    string public symbol = "IMV";
    uint8 public decimals = 18;
    uint256 public totalSupply = 200000000 * 10 ** 18; // 200,000,000 tokens with 18 decimals
    
    // Balances and allowances
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    
    // Owner and admin addresses
    address public owner;
    address public admin;
    
    // Events
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
    event AdminChanged(address indexed previousAdmin, address indexed newAdmin);
    event TokensMinted(address indexed to, uint256 amount);
    event TokensBurned(address indexed from, uint256 amount);
    
    // Modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    modifier onlyAdmin() {
        require(msg.sender == admin || msg.sender == owner, "Only admin or owner can call this function");
        _;
    }
    
    // Constructor
    constructor() {
        owner = msg.sender;
        admin = msg.sender;
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }
    
    // ERC20 Standard Functions
    
    /**
     * @dev Transfer tokens from caller to recipient
     * @param to The recipient address
     * @param amount The amount to transfer
     * @return success Boolean indicating success
     */
    function transfer(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }
    
    /**
     * @dev Approve spender to spend tokens on behalf of caller
     * @param spender The spender address
     * @param amount The amount to approve
     * @return success Boolean indicating success
     */
    function approve(address spender, uint256 amount) public returns (bool) {
        require(spender != address(0), "Cannot approve zero address");
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }
    
    /**
     * @dev Transfer tokens from one address to another
     * @param from The sender address
     * @param to The recipient address
     * @param amount The amount to transfer
     * @return success Boolean indicating success
     */
    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        require(from != address(0), "Cannot transfer from zero address");
        require(to != address(0), "Cannot transfer to zero address");
        require(balanceOf[from] >= amount, "Insufficient balance");
        require(allowance[from][msg.sender] >= amount, "Allowance exceeded");
        
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        allowance[from][msg.sender] -= amount;
        emit Transfer(from, to, amount);
        return true;
    }
    
    /**
     * @dev Increase allowance for spender
     * @param spender The spender address
     * @param addedValue The amount to increase
     * @return success Boolean indicating success
     */
    function increaseAllowance(address spender, uint256 addedValue) public returns (bool) {
        require(spender != address(0), "Cannot approve zero address");
        allowance[msg.sender][spender] += addedValue;
        emit Approval(msg.sender, spender, allowance[msg.sender][spender]);
        return true;
    }
    
    /**
     * @dev Decrease allowance for spender
     * @param spender The spender address
     * @param subtractedValue The amount to decrease
     * @return success Boolean indicating success
     */
    function decreaseAllowance(address spender, uint256 subtractedValue) public returns (bool) {
        require(spender != address(0), "Cannot approve zero address");
        require(allowance[msg.sender][spender] >= subtractedValue, "Decreased allowance below zero");
        allowance[msg.sender][spender] -= subtractedValue;
        emit Approval(msg.sender, spender, allowance[msg.sender][spender]);
        return true;
    }
    
    // Owner and Admin Functions
    
    /**
     * @dev Burn tokens (remove from circulation)
     * @param amount The amount to burn
     * @return success Boolean indicating success
     */
    function burn(uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance to burn");
        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;
        emit TokensBurned(msg.sender, amount);
        emit Transfer(msg.sender, address(0), amount);
        return true;
    }
    
    /**
     * @dev Admin burn tokens from any account
     * @param from The account to burn from
     * @param amount The amount to burn
     * @return success Boolean indicating success
     */
    function burnFrom(address from, uint256 amount) public onlyAdmin returns (bool) {
        require(balanceOf[from] >= amount, "Insufficient balance to burn");
        balanceOf[from] -= amount;
        totalSupply -= amount;
        emit TokensBurned(from, amount);
        emit Transfer(from, address(0), amount);
        return true;
    }
    
    /**
     * @dev Mint new tokens (only owner)
     * @param to The recipient address
     * @param amount The amount to mint
     * @return success Boolean indicating success
     */
    function mint(address to, uint256 amount) public onlyOwner returns (bool) {
        require(to != address(0), "Cannot mint to zero address");
        balanceOf[to] += amount;
        totalSupply += amount;
        emit TokensMinted(to, amount);
        emit Transfer(address(0), to, amount);
        return true;
    }
    
    /**
     * @dev Transfer ownership to a new address
     * @param newOwner The new owner address
     */
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "New owner cannot be zero address");
        address previousOwner = owner;
        owner = newOwner;
        emit OwnershipTransferred(previousOwner, newOwner);
    }
    
    /**
     * @dev Change admin address
     * @param newAdmin The new admin address
     */
    function changeAdmin(address newAdmin) public onlyOwner {
        require(newAdmin != address(0), "New admin cannot be zero address");
        address previousAdmin = admin;
        admin = newAdmin;
        emit AdminChanged(previousAdmin, newAdmin);
    }
}
