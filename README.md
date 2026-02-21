# Decentralized Google Drive (SecureDrive)

A decentralized file storage and sharing DApp built on the Ethereum blockchain using IPFS for decentralized storage.

## 🚀 Features

- **Decentralized Storage**: Images stored on IPFS via Pinata
- **Blockchain Security**: Image hashes and access control managed on Ethereum
- **MetaMask Integration**: Secure wallet connection and transaction signing
- **Access Control**: Share your images with specific Ethereum addresses
- **Modern UI**: Beautiful, responsive React interface
- **Real-time Updates**: Automatic account and network change detection

## 🛠️ Technology Stack

### Backend (Smart Contracts)
- **Solidity**: Smart contract development
- **Hardhat**: Development environment and testing framework
- **Ethereum**: Blockchain for metadata and access control

### Frontend (DApp)
- **React.js**: Modern UI framework
- **Ethers.js**: Ethereum blockchain interaction
- **Axios**: HTTP client for IPFS API calls
- **Pinata**: IPFS pinning service
- **MetaMask**: Web3 wallet integration

### Storage
- **IPFS**: Decentralized file storage
- **Pinata**: IPFS pinning service for persistent storage

## 📋 Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- MetaMask browser extension
- Pinata account (for IPFS storage)

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone <your-repo-url>
cd SecureDrive
```

### 2. Backend Setup (Smart Contracts)

```bash
# Install Hardhat dependencies
npm install --save-dev hardhat @nomicfoundation/hardhat-toolbox

# Compile the smart contract
npx hardhat compile

# Deploy to local network (in one terminal)
npx hardhat node

# Deploy contract (in another terminal)
npx hardhat run scripts/deploy.js --network localhost
```

**Note**: Copy the deployed contract address and update it in `frontend/src/App.js`

### 3. Frontend Setup

```bash
# Navigate to frontend directory
cd frontend

# Install React dependencies
npm install ethers axios

# Start the development server
npm start
```

### 4. Pinata Configuration

1. Create a free account at [Pinata.cloud](https://pinata.cloud)
2. Generate API keys in your dashboard
3. Update the API keys in `frontend/src/FileUploader.js`:
   ```javascript
   pinata_api_key: `YOUR_PINATA_API_KEY`,
   pinata_secret_api_key: `YOUR_PINATA_SECRET_API_KEY`,
   ```

### 5. MetaMask Setup

1. Install MetaMask browser extension
2. Connect to Localhost 8545 network
3. Import test accounts (use accounts from Hardhat node output)
4. Switch to the Localhost 8545 network

## 📁 Project Structure

```
SecureDrive/
├── contracts/                 # Solidity smart contracts
│   └── Dgdrive.sol          # Main storage contract
├── scripts/                  # Deployment scripts
│   └── deploy.js            # Contract deployment script
├── test/                     # Contract tests
├── frontend/                 # React DApp
│   ├── src/
│   │   ├── components/
│   │   │   ├── FileUploader.js    # IPFS upload component
│   │   │   ├── Display.js         # Image display component
│   │   │   └── Modal.js           # Sharing modal component
│   │   ├── App.js               # Main application component
│   │   └── App.css              # Application styles
│   └── package.json
├── hardhat.config.js          # Hardhat configuration
└── README.md
```

## 🔧 Smart Contract Functions

### Dgdrive.sol

- `add(address _user, string memory _imgHash)`: Add an image hash for a user
- `allow(address _user)`: Grant access to your images to another user
- `display(address _user)`: Retrieve all image hashes for a user (with access control)
- `shareAccess()`: Get list of addresses with access to your files
- `hasAccess(address _owner, address _user)`: Check if a user has access to owner's files

## 🎨 UI Components

### FileUploader
- Select and upload images to IPFS
- Store IPFS hash on blockchain
- Progress indicators and error handling

### Display
- View uploaded images in a grid layout
- Search images by Ethereum address
- Access control enforcement

### Modal
- Share access with other addresses
- View current access list
- Address validation

## 🔐 Security Features

- **Access Control**: Only authorized users can view images
- **Blockchain Verification**: All operations recorded on-chain
- **MetaMask Security**: Transactions signed by user wallet
- **Input Validation**: Address and file validation

## 🌐 Network Configuration

### Local Development
- Network: Hardhat Local Network
- Chain ID: 1337
- RPC URL: http://127.0.0.1:8545

### Testnet Deployment (Optional)
Update `hardhat.config.js` to deploy to testnets like:
- Sepolia Testnet
- Goerli Testnet
- Mumbai Testnet

## 🧪 Testing

```bash
# Run contract tests
npx hardhat test

# Run frontend tests
cd frontend
npm test
```

## 📱 Usage Instructions

1. **Connect Wallet**: Click "Connect MetaMask" to connect your wallet
2. **Upload Images**: Select an image file and upload to IPFS
3. **View Images**: Click "Get Images" to view your uploaded images
4. **Share Access**: Click "Share Access" to grant access to other addresses
5. **View Shared Images**: Enter another address to view their shared images

## 🚨 Important Notes

- **Pinata API Keys**: Never commit your Pinata API keys to version control
- **Gas Fees**: All blockchain transactions require gas fees
- **Test Environment**: Use test networks for development
- **IPFS Persistence**: Pinata ensures your files remain available on IPFS

## 🔮 Future Improvements

- [ ] Multiple file upload support
- [ ] File deletion functionality
- [ ] Access revocation feature
- [ ] Support for different file types
- [ ] Enhanced UI/UX with animations
- [ ] User profiles and management
- [ ] File encryption before IPFS upload

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Common Issues

1. **MetaMask Connection Issues**
   - Ensure MetaMask is unlocked
   - Check if you're on the correct network (Localhost 8545)
   - Refresh the page and try reconnecting

2. **Contract Deployment Issues**
   - Ensure Hardhat node is running
   - Check if the network configuration is correct
   - Verify contract compilation was successful

3. **IPFS Upload Issues**
   - Verify Pinata API keys are correct
   - Check internet connection
   - Ensure file size is within Pinata limits

4. **Transaction Issues**
   - Check if you have sufficient ETH for gas
   - Verify contract address is correct
   - Check network connection

### Support

For issues and questions:
- Create an issue on GitHub
- Check the troubleshooting section
- Review the documentation

---

**Built with ❤️ for decentralized storage**
