// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SmartToken {
    // Mapping qui associe une adresse à un nombre de jetons
    mapping(address => uint256) private tokens;

    // Événement émis lors d'un changement de valeur
    event OnValueChanged(address indexed _from, uint256 _value);

    // Fonction pour ajouter des jetons à une adresse
    function depositToken(address recipient, uint256 value) public returns (bool) {
        require(recipient != address(0), "Adresse invalide");
        tokens[recipient] += value;
        emit OnValueChanged(recipient, tokens[recipient]);
        return true;
    }

    // Fonction pour retirer des jetons d'une adresse
    function withdrawToken(address recipient, uint256 value) public returns (bool) {
        require(recipient != address(0), "Adresse invalide");
        require(tokens[recipient] >= value, "Solde insuffisant");
        tokens[recipient] -= value;
        emit OnValueChanged(recipient, tokens[recipient]);
        return true;
    }

    // Fonction pour consulter le solde d'une adresse
    function getTokens(address recipient) public view returns (uint256) {
        return tokens[recipient];
    }
}

