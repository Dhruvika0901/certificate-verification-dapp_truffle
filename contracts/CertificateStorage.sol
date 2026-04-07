// CertificateStorage.sol
pragma solidity ^0.8.20;

contract CertificateStorage {

    struct Certificate {
        string name;
        bool exists;
    }

    mapping(bytes32 => Certificate) internal certificates;

    function storeCertificate(bytes32 hash, string memory name) public {
        certificates[hash] = Certificate(name, true);
    }

    function getCertificate(bytes32 hash) public view returns (bool, string memory) {
        if (certificates[hash].exists) {
            return (true, certificates[hash].name);
        }
        return (false, "Not Found");
    }
}