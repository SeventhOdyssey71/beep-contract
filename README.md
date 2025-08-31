# Beep Contract

A simple Sui Move smart contract that demonstrates basic object creation and interaction.

## Overview

The Beep contract allows users to:
- Create a `Beeper` object that tracks the number of beeps
- Call the `beep` function to increment the counter and emit an event
- Query the current beep count

## Contract Functions

### `create_beeper`
Creates a new Beeper object and transfers it to the caller.

### `beep`
Increments the beep counter and emits a BeepEvent with the message "BEEP!".

### `get_beep_count`
Returns the current number of times the Beeper has beeped.

## Building

```bash
sui move build
```

## Testing

```bash
sui move test
```

## Deployment

```bash
sui client publish --gas-budget 100000000
```

## Usage Example

1. Create a Beeper:
```bash
sui client call --package <PACKAGE_ID> --module beep --function create_beeper --gas-budget 10000000
```

2. Make it beep:
```bash
sui client call --package <PACKAGE_ID> --module beep --function beep --args <BEEPER_OBJECT_ID> --gas-budget 10000000
```

## License

MIT