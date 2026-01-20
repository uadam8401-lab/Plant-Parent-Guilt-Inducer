# Plant-Parent-Guilt-Inducer

## Overview

Plant-Parent-Guilt-Inducer is a blockchain-based system that sends passive-aggressive notifications from dying succulents you swore were unkillable. Built on the Stacks blockchain using Clarity smart contracts, this project immortalizes your plant parenting failures on an immutable ledger.

## Description

We've all been there - you bought that trendy succulent, convinced yourself it was "low maintenance," and then somehow managed to kill the unkillable. This system ensures your botanical murder spree is never forgotten, with smart contracts that generate guilt-inducing messages and pre-written Instagram eulogies for your dearly departed plants.

## Features

- **Overwatering-Underwatering Paradox Engine**: Ensures you're always doing the wrong thing regardless of research
- **Funeral Arrangements Automator**: Pre-generates "it was beautiful while it lasted" Instagram eulogies

## Smart Contracts

### 1. overwatering-underwatering-paradox-engine.clar
This contract manages the impossible balancing act of plant care. No matter how much research you do, this engine ensures you're perpetually on the wrong side of the watering spectrum.

**Key Functions:**
- Track plant watering history
- Generate conflicting advice
- Monitor plant distress signals
- Issue guilt notifications

### 2. funeral-arrangements-automator.clar
When the inevitable happens, this contract stands ready with pre-generated, Instagram-worthy eulogies for your fallen green friends.

**Key Functions:**
- Generate customized plant obituaries
- Create memorial templates
- Track plant lifecycle from hope to compost
- Store final farewell messages

## Technology Stack

- **Blockchain**: Stacks
- **Smart Contract Language**: Clarity
- **Development Tool**: Clarinet
- **Version Control**: Git/GitHub

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Node.js and npm
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/uadam8401-lab/Plant-Parent-Guilt-Inducer.git

# Navigate to project directory
cd Plant-Parent-Guilt-Inducer

# Install dependencies
npm install
```

### Running Tests

```bash
# Check contract syntax
clarinet check

# Run test suite
npm test
```

## Project Structure

```
Plant-Parent-Guilt-Inducer/
├── contracts/
│   ├── overwatering-underwatering-paradox-engine.clar
│   └── funeral-arrangements-automator.clar
├── tests/
│   ├── overwatering-underwatering-paradox-engine.test.ts
│   └── funeral-arrangements-automator.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
└── README.md
```

## Usage

### Recording a Plant
Register your new plant with optimistic hope and naive confidence.

### Tracking Care History
Log your watering attempts and watch the paradox engine provide increasingly contradictory advice.

### Generating Eulogies
When the time comes, let the funeral automator craft the perfect farewell message for your social media mourning.

## Development

This project uses Clarinet for Clarity smart contract development. The contracts are written in pure Clarity with no cross-contract calls or trait dependencies.

### Contract Development Workflow

1. Create new contracts: `clarinet contract new <name>`
2. Develop contract logic in `contracts/` directory
3. Write tests in `tests/` directory
4. Validate syntax: `clarinet check`
5. Run tests: `npm test`

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - Feel free to use this project to memorialize your own botanical casualties.

## Acknowledgments

- To all the succulents that died believing they were "low maintenance"
- To the plant parents who tried (and failed) despite extensive Googling
- To the Instagram aesthetic that demanded we all become plant people

## Contact

Project maintained by uadam8401-lab

---

*Remember: Every dead plant is just another entry in the blockchain of broken promises.*
