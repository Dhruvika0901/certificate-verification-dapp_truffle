// CertificateVerification.sol
pragma solidity ^0.8.20;

import "./CertificateStorage.sol";

contract CertificateVerification is CertificateStorage {

    address public admin;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not authorized");
        _;
    }

    function issueCertificate(bytes32 hash, string memory name) public onlyAdmin {
        storeCertificate(hash, name);
    }

    function verifyCertificate(bytes32 hash) public view returns (bool, string memory) {
        return getCertificate(hash);
    }
}