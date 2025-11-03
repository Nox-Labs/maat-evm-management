# Introduction

MAAT is a chain-agnostic meta-yield aggregator, built with Stargate V2 and LayerZero V2 technologies. MAAT autonomously manages the user's assets, providing the best possible APY on the market

The current product is in the MVP stage and we are planning to further increase APYs with new features in the upcoming versions.

MAAT aggregates yield from various protocols, such as AAVE, Harvest, Stargate, Superform, etc. Users don't have to manually search for the most profitable strategy, as MAAT enables autonomous portfolio management with 30+ built-in yield strategies. Additionally, funds are automatically rebalanced according to market conditions, ensuring that users benefit from optimal returns at all times.

Following a chain-agnostic approach, MAAT makes blockchain compatibility effortless. Paired with a user-friendly interface, it takes out the complexity of managing yield strategies across multiple protocols.

User effort is further minimized with autonomous deposit distribution, withdrawals, and rebalances. With LayerZero powering its cross-chain capabilities, MAAT unifies your yield experience across networks seamlessly.

MAAT protocol in its current phase supports the following chains:

- Arbitrum
- Polygon
- Optimism
- Base
- Avalanche
- BNB
- Mantle
- Metis
- Sei

We support only the official tokens issued by Circle and Tether. These tokens are integral to the MAAT protocol's operations and ensure security and reliability in all transactions.

- USDC (Circle USD) - The official USD Coin issued by Circle.
- USDT (Tether USD) - The official Tether USD issued by Tether.

# Architecture Overview

The MAAT system architecture comprises several layers, each responsible for specific protocol functions. We drew inspiration from Ethereum's layered architecture, which allows for internal changes within layers without affecting others. This approach offers significant improvements over monolithic structures, providing both flexibility and scalability.

We've built a similar system consisting of three distinct layers: the Off-chain Layer (data searching services), the Execution Layer (core smart contracts), and the Strategy Layer (strategy contracts that generate yield).

#### 1. Off-chain Layer

Manages user interactions, data processing, and optimization workflows outside the blockchain.

- **MAAT DApp:** The primary user interface enabling actions such as asset deposits, withdrawals, earnings monitoring, and analytics visualization.
- **Orchestrator:** Orchestrates interactions between smart contracts, handles asset allocation, and responds to blockchain events.
- **Math Engine:** Mathematical models and machine learning algorithms (e.g., Random Forest, Gradient Boosting) to optimize deposit distributions, rebalancing, and withdrawal strategies.
- **Indexer:** Aggregates and indexes on-chain data from multiple networks, providing real-time metrics like APY and TVL through structured APIs.

#### 2. Execution Layer

Executes on-chain operations through smart contracts deployed across various networks.

- **Vault Contracts:** core contracts that react on user actions and manage assets across strategies.
- **Periphery Contracts:** contracts facilitating operations such as address registry, PPS calculations, and shares bridging for emergency cases.

#### 3. Strategy Layer

Uses diverse yield-generation strategies and ensures optimal asset allocation across multiple protocols.

- **Strategy Contracts:** unified proxy contracts for various yield strategies, including compounding, incentive-based, leveraged, and aggregator-integrated approaches, to maximize returns.
- **Incentive Controller:** Automates the compounding of rewards by harvesting incentives, executing token swaps via OpenOcean, and reinvesting into strategies to enhance yield.

![Architecture Overview](./architecture.png)
