# IMVLAND Token Smart Contract

## 📋 Présentation du Projet

**IMVLAND** est un projet structuré de **Metaverse accessible à l'Afrique**, offrant une plateforme virtuelle immersive conçue pour les utilisateurs africains.

## 🪙 Token IMV (IMVLAND Token)

### Spécifications Techniques

| Paramètre | Valeur |
|-----------|--------|
| **Nom complet** | IMVLAND Token |
| **Symbole** | IMV |
| **Supply Total** | 200,000,000 tokens |
| **Décimales** | 18 |
| **Standard** | ERC-20 |
| **Blockchain** | Ethereum-compatible (Ethereum, Polygon, BSC, etc.) |

### Détails de Distribution

```
Supply Total: 200,000,000 IMV
Allocation initiale au propriétaire du contrat: 200,000,000 IMV
```

## 🛠️ Fonctionnalités du Contrat

### Fonctions Standards ERC-20

1. **transfer(address to, uint256 amount)** - Envoyer des tokens
2. **approve(address spender, uint256 amount)** - Approuver une dépense
3. **transferFrom(address from, address to, uint256 amount)** - Transférer au nom de quelqu'un
4. **balanceOf(address account)** - Vérifier le solde
5. **allowance(address owner, address spender)** - Vérifier l'allocation

### Fonctions Avancées

1. **increaseAllowance(address spender, uint256 addedValue)** - Augmenter l'allocation
2. **decreaseAllowance(address spender, uint256 subtractedValue)** - Diminuer l'allocation
3. **burn(uint256 amount)** - Brûler des tokens (les retirer de la circulation)
4. **burnFrom(address from, uint256 amount)** - Brûler des tokens d'un compte (admin)
5. **mint(address to, uint256 amount)** - Créer de nouveaux tokens (propriétaire)

### Fonctions d'Administration

1. **transferOwnership(address newOwner)** - Transférer la propriété
2. **changeAdmin(address newAdmin)** - Changer l'administrateur

## 📦 Structure du Contrat

```solidity
contract IMVToken is IERC20, IERC20Metadata {
    // Metadata
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;
    
    // State Variables
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    
    address public owner;
    address public admin;
}
```

## 🚀 Déploiement

### Prérequis

- Node.js v16+
- Hardhat ou Truffle
- MetaMask ou autre wallet Web3

### Étapes de Déploiement

1. **Installer les dépendances**
```bash
npm install
```

2. **Compiler le contrat**
```bash
npx hardhat compile
```

3. **Déployer sur testnet (Sepolia)**
```bash
npx hardhat run scripts/deploy.js --network sepolia
```

4. **Déployer sur mainnet**
```bash
npx hardhat run scripts/deploy.js --network mainnet
```

## 📊 Cas d'Usage dans IMVLAND

1. **Paiements dans le Metaverse** - Acheter des terrains virtuels et des actifs
2. **Gouvernance** - Voter sur les décisions du projet
3. **Récompenses** - Récompenser l'engagement des utilisateurs
4. **Staking** - Gagner des récompenses en verrouillant des tokens
5. **NFT Integration** - Utiliser IMV pour acheter/vendre des NFTs
6. **Économie du Jeu** - Monnaie d'échange dans l'écosystème IMVLAND

## 🔒 Sécurité

- ✅ Validation des adresses zéro
- ✅ Vérification des soldes
- ✅ Contrôle d'accès (Owner/Admin)
- ✅ Modifiers pour les fonctions sensibles
- ✅ Events pour la transparence

## 📝 Événements Émis

- **Transfer(from, to, value)** - Transfert de tokens
- **Approval(owner, spender, value)** - Approbation de dépense
- **TokensMinted(to, amount)** - Création de tokens
- **TokensBurned(from, amount)** - Destruction de tokens
- **OwnershipTransferred(previousOwner, newOwner)** - Transfert de propriété
- **AdminChanged(previousAdmin, newAdmin)** - Changement d'admin

## 🌍 Accessibilité Africaine

Le token IMV est conçu pour être:
- **Accessible** - Faibles frais de transaction
- **Scalable** - Compatible avec les solutions Layer 2 (Polygon)
- **Inclusif** - Sans barrières géographiques
- **Transparent** - Blockchain publique et vérifiable

## 📞 Contact & Liens

- **Projet GitHub** - https://github.com/Muhadjir9/Capstone-Defense
- **Branche Smart Contract** - https://github.com/Muhadjir9/Capstone-Defense/tree/smart-contract

---

**Version:** 1.0.0  
**Date:** 2026  
**Statut:** Production Ready
