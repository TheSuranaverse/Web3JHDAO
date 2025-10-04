# Web3JHDAO

Welcome to **Web3JHDAO** – a gamified, student-centric Decentralized Autonomous Organization (DAO) focused on empowering inclusive education in Web3 through engaging online communities, quests, and governance on Bitcoin’s Layer-2 (Stacks) [file:2][file:3].

## Overview

Web3JHDAO enables students and newcomers to Web3 to participate, learn, and shape their chapter’s future through proposals, voting, quests, and rewards. Users leverage Stacks’ Clarity smart contracts for secure, transparent, and pseudonymous participation, earning governance tokens and unique NFT achievements as they progress [file:2][file:3].

## Key Features

- **Governance Proposals:** Submit and vote on student initiatives and chapter ideas using Clarity-based smart contracts.
- **Token Rewards:** Earn specialized SIP-010 governance tokens for task completion and proposal participation; swap to STX/sBTC in future upgrades.
- **NFT Achievements:** Unlock SIP-009 NFT badges for onboarding, significant achievements, level-ups, and referral milestones.
- **Quests & Gamification:** Daily quests, leaderboards, XP levels, and referral bonuses motivate ongoing engagement.
- **Community Dashboard:** Interactive views for proposals, voting, quests, courses, events, and forum discussions.
- **Pseudonymous Participation:** Onboard via Stacks wallet (Hiro/Xverse) and optional BNS usernames; privacy-centric user design.
- **Off-chain Data Storage:** Gaia and IPFS manage personal profiles, task histories, and proposal details.

## Platform Structure

| Component              | Description                                                                                       |
|------------------------|---------------------------------------------------------------------------------------------------|
| DAO Governance         | On-chain proposals, voting, and transparent decision-making with fungible token lock/vote model [file:2][file:3] |
| Token System           | SIP-010 standard for rewards; mintable by admin or DAO proposal                                  |
| NFT Badges             | SIP-009 non-fungible achievement badges; possible for onboarding and gamified progress [file:2]   |
| TaskBoard              | Contract-based (admin creates tasks, users submit claims, admin/middle verifies, tokens are minted)|
| Community & Learning   | Frontend dashboard for proposals, quests, leaderboard, events, forum, and Web3 learning resources [file:3] |

## Quick Start Guide

### Prerequisites

- Node.js v18+
- Yarn (optional) or npm
- Clarinet (for Clarity smart contract development/testing)
- Hiro or Xverse Stacks wallet (browser extension)
- Git & VS Code

### Installation

git clone https://github.com/TheSuranaverse/Web3JHDAO.git
cd Web3JHDAO
yarn install       # or npm installSet up Clarinetclarinet test      # Run smart contract tests
yarn dev           # Start frontend in development mode


Check frontend deployment addresses from Clarinet output for blockchain integration.

### Usage

- Connect your Stacks wallet (Hiro/Xverse) to log in and interact with the DAO.
- Claim onboarding NFT, browse quests, participate in proposals, and vote.
- Complete quests and tasks to earn tokens and level up.
- View achievements, your token balance, leaderboard position, and active proposals on the dashboard.

### Development

- Smart contracts in `/clarinet/contracts` (SIP-010 token, SIP-009 NFT, DAO proposal, TaskBoard).
- React frontend in `/web` (pages for login, dashboard, tasks, proposals, voting, NFT minting).
- Off-chain data via Gaia/IPFS.

## Roadmap

- Token-weighted voting and cross-contract voting logic.
- BTC reward pool (convert DAO tokens to sBTC/BTC).
- Mobile app wrapping (React Native/PWA).
- Automated task verification and richer DAO tools.
- Expanded educational resources and events.

## Contributing

Pull requests and feedback are welcome. Reach out via discussions for suggestions, ideas, or bug reports.

## License

This project is MIT licensed.

---

**Empower education with Web3JHDAO – Join, learn, contribute, and build the decentralized future!**

---

*For more details, see:*
- JH-DAO Project Documentation
- Web3JHDAO Project Presentation
- Stacks, Clarity, Gaia Documentation
