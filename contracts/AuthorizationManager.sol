// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuthorizationManager {
    address public signer;
    bool public initialized;

    mapping(bytes32 => bool) public usedAuthorizations;

    event AuthorizationConsumed(bytes32 authHash);

    function initialize(address _signer) external {
        require(!initialized, "Already initialized");
        signer = _signer;
        initialized = true;
    }

    function getAuthHash(
        address vault,
        address recipient,
        uint256 amount,
        uint256 nonce,
        uint256 chainId
    ) public pure returns (bytes32) {
        return keccak256(
            abi.encodePacked(vault, recipient, amount, nonce, chainId)
        );
    }

    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        uint256 nonce,
        bytes calldata signature
    ) external returns (bool) {
        bytes32 hash = getAuthHash(
            vault,
            recipient,
            amount,
            nonce,
            block.chainid
        );

        require(!usedAuthorizations[hash], "Authorization already used");

        address recoveredSigner = recoverSigner(hash, signature);
        require(recoveredSigner == signer, "Invalid signature");

        usedAuthorizations[hash] = true;

        emit AuthorizationConsumed(hash);
        return true;
    }

    function recoverSigner(bytes32 hash, bytes memory signature)
        internal
        pure
        returns (address)
    {
        bytes32 ethSignedHash = keccak256(
            abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)
        );

        (bytes32 r, bytes32 s, uint8 v) = splitSignature(signature);
        return ecrecover(ethSignedHash, v, r, s);
    }

    function splitSignature(bytes memory sig)
        internal
        pure
        returns (bytes32 r, bytes32 s, uint8 v)
    {
        require(sig.length == 65, "Invalid signature length");

        assembly {
            r := mload(add(sig, 32))
            s := mload(add(sig, 64))
            v := byte(0, mload(add(sig, 96)))
        }
    }
}
