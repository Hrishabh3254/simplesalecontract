# Simple NFT Sale Contract

## Project Title & Short Description
**Simple NFT Sale Contract** - A streamlined Clarity smart contract for selling NFTs at fixed prices on the Stacks blockchain. Users can purchase unique NFTs by paying a set amount in STX, with automatic minting and sequential ID assignment.

## Tech Stack Used
- **Smart Contract Language**: Clarity
- **Blockchain**: Stacks
- **Development Framework**: Clarinet (recommended)
- **Testing**: Clarinet Console & Unit Tests
- **Deployment**: Stacks Testnet/Mainnet
- **Wallet Integration**: Hiro Wallet, Xverse

## Setup Instructions

### Prerequisites
```bash
# Install Clarinet
curl --proto '=https' --tlsv1.2 -sSf https://sh.clarinet.so | sh

# Verify installation
clarinet --version
```

### Local Development
```bash
# Clone/create project directory
mkdir nft-sale-contract
cd nft-sale-contract

# Initialize Clarinet project
clarinet new .

# Add the contract file
# Copy the contract code to contracts/simple-nft-sale.clar

# Check contract syntax
clarinet check

# Run tests
clarinet test

# Start local development environment
clarinet integrate
```

### Deployment
```bash
# Deploy to testnet
clarinet deploy --testnet

# Deploy to mainnet (when ready)
clarinet deploy --mainnet
```

## Smart Contract Address
**Testnet**: `STJ4WKY8XCD0J76RH1JR14ERV5ZS9T3MGV63SZ1R`
```




## How to Use the Project

### For Contract Owner
1. **Deploy the contract** to Stacks blockchain
2. **Set NFT price** using `set-nft-price` function
   ```clarity
   (contract-call? .simple-nft-sale set-nft-price u2000000) ;; 2 STX
   ```

### For NFT Buyers
1. **Connect your Stacks wallet** (Hiro Wallet or Xverse)
2. **Check current price**:
   ```clarity
   (contract-call? .simple-nft-sale get-nft-price)
   ```
3. **Purchase NFT**:
   ```clarity
   (contract-call? .simple-nft-sale purchase-nft)
   ```
4. **Check your NFT ownership**:
   ```clarity
   (contract-call? .simple-nft-sale get-nft-owner u1) ;; Check NFT #1
   ```

### Available Functions
- `purchase-nft()` - Buy an NFT at current price
- `set-nft-price(new-price)` - Update price (owner only)
- `get-nft-price()` - View current NFT price
- `get-next-nft-id()` - See next NFT ID to be minted
- `get-nft-owner(nft-id)` - Check NFT ownership

### Example Workflow
1. Owner sets price to 1 STX: `set-nft-price(u1000000)`
2. User purchases NFT: `purchase-nft()` → Receives NFT #1
3. Next user purchases: `purchase-nft()` → Receives NFT #2
4. Owner can update price anytime: `set-nft-price(u2000000)`

## Team Members
 Hrishabh Kumar - Smart Contract Developer & Project Lead


## Screenshots:
<img width="1892" height="868" alt="image" src="https://github.com/user-attachments/assets/71da980e-eb12-4604-be6d-b804eb439cce" />


### Contract Interaction Flow
```
1. Set Price → 2. Purchase NFT → 3. Verify Ownership
     ↓              ↓              ↓
   Owner only    Pay in STX    Check NFT ID
```

### Example Transaction
```bash
# Setting price to 1.5 STX
>> (contract-call? .simple-nft-sale set-nft-price u1500000)
(ok true)

# Purchasing NFT
>> (contract-call? .simple-nft-sale purchase-nft)
(ok u1) ;; Returns NFT ID #1

# Checking ownership
>> (contract-call? .simple-nft-sale get-nft-owner u1)
(ok (some ST1J4G6RR643BCG8G8SR6M2D9Z9KXT2NJDRK3FBTK))
```




---

### Additional Notes
- Default NFT price is set to 1 STX (1,000,000 microSTX)
- Each purchase automatically increments the NFT ID
- Only the contract owner can modify the sale price
- All transactions are recorded on the Stacks blockchain
