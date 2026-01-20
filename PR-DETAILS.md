## Description

This PR introduces two Clarity smart contracts that immortalize plant parenting failures on the Stacks blockchain. These contracts provide a comprehensive guilt management system for negligent plant owners everywhere.

## What's New

### Smart Contracts

**overwatering-underwatering-paradox-engine.clar** (296 lines)
- Plant registration and tracking system
- Water level monitoring with real-time status updates
- Conflicting advice generation engine
- Automated guilt notification system
- Comprehensive watering history logs
- Plant health status management (thriving, struggling, critical, deceased)

**funeral-arrangements-automator.clar** (392 lines)
- Memorial creation for deceased plants
- Instagram-ready eulogy generation with 4 template types
- Customizable farewell message system
- Hashtag and filter suggestions for social media posting
- Memorial archival functionality
- Custom template creation for personalized grief expression

## Key Features

### Paradox Engine
- Tracks water levels from 0-100
- Generates contradictory advice regardless of actual plant needs
- Issues passive-aggressive notifications when plants suffer
- Records complete watering history for forensic analysis
- Four distinct health statuses with appropriate guilt messaging

### Funeral Automator
- Four memorial types: Simple, Poetic, Dramatic, and Humorous
- Pre-generated Instagram captions with filter recommendations
- Customizable eulogy templates
- Message tracking and posting status
- Full memorial package retrieval for one-stop grief management

## Technical Implementation

- **Language**: Clarity (Stacks blockchain)
- **Data Storage**: Maps for plants, memorials, notifications, and history
- **Access Control**: Owner-only operations with proper authorization checks
- **Error Handling**: Comprehensive error constants for all failure cases
- **No Dependencies**: Zero cross-contract calls or trait usage

## Contract Validation

Both contracts pass `clarinet check` with only minor warnings about unchecked data (which is acceptable for the intended use cases).

## Testing

Scaffolding test files generated:
- `tests/overwatering-underwatering-paradox-engine.test.ts`
- `tests/funeral-arrangements-automator.test.ts`

## Breaking Changes

None - this is the initial implementation.

## Migration Guide

Not applicable for new contracts.

## Additional Notes

Every dead plant is now a permanent entry in the blockchain of broken promises. The guilt is immutable, just like your track record with succulents.
