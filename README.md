# TradingVolumeSpikeTrap (Drosera Proof-of-Concept)

## Overview
// The AI MUST generate a 2-3 sentence, well-written description of what this specific trap monitors and why it's critical.
This trap monitors trading volumes on a specified token and triggers actions when the volume exceeds a defined threshold, ensuring timely responses to market movements.

---

## What It Does
* Monitors the trading volume of the Dexter Token.
* Triggers if the trading volume exceeds 1,000 tokens.
* It demonstrates the essential Drosera trap pattern using deterministic logic.

---

## Key Files
* `src/TradingVolumeSpikeTrap.sol` - The core trap contract containing the monitoring logic.
* `src/SimpleResponder.sol` - The required external response contract.
* `drosera.toml` - The deployment and configuration file.

---

## Detection Logic

The trap's core monitoring logic is contained in the deterministic `shouldRespond()` function.

solidity
// The AI MUST insert the full, syntax-highlighted Solidity code of the `shouldRespond()` logic here.
function shouldRespond(bytes[] calldata data) external pure override returns (bool, bytes memory) {
    CollectOutput memory current = abi.decode(data[0], (CollectOutput));
    CollectOutput memory past = abi.decode(data[data.length - 1], (CollectOutput));
    if (past.tradingVolume == 0) return (false, bytes(""));
    if (current.tradingVolume > VOLUME_THRESHOLD) return (true, bytes(""));
    return (false, bytes(""));
}
