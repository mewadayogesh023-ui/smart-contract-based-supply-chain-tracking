// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Smart Contract Based Supply Chain Tracking
 * @dev This contract enables transparent and tamper-proof tracking of goods in a supply chain.
 */
contract Project {
    enum ProductStatus { Created, InTransit, Delivered }

    struct Product {
        uint256 id;
        string name;
        address owner;
        ProductStatus status;
    }

    mapping(uint256 => Product) public products;
    uint256 public productCount;

    event ProductCreated(uint256 id, string name, address indexed owner);
    event OwnershipTransferred(uint256 id, address indexed previousOwner, address indexed newOwner);
    event StatusUpdated(uint256 id, ProductStatus newStatus);

    /**
     * @dev Add a new product to the supply chain.
     * @param _name Name of the product.
     */
    function addProduct(string memory _name) public {
        productCount++;
        products[productCount] = Product(productCount, _name, msg.sender, ProductStatus.Created);
        emit ProductCreated(productCount, _name, msg.sender);
    }

    /**
     * @dev Transfer ownership of a product to another address (e.g., supplier → retailer).
     * @param _productId ID of the product.
     * @param _newOwner Address of the new owner.
     */
    function transferOwnership(uint256 _productId, address _newOwner) public {
        Product storage product = products[_productId];
        require(msg.sender == product.owner, "Only owner can transfer ownership.");
        address previousOwner = product.owner;
        product.owner = _newOwner;
        emit OwnershipTransferred(_productId, previousOwner, _newOwner);
    }

    /**
     * @dev Update the status of a product (Created → InTransit → Delivered).
     * @param _productId ID of the product.
     * @param _newStatus New status of the product.
     */
    function updateStatus(uint256 _productId, ProductStatus _newStatus) public {
        Product storage product = products[_productId];
        require(msg.sender == product.owner, "Only owner can update status.");
        product.status = _newStatus;
        emit StatusUpdated(_productId, _newStatus);
    }
}
