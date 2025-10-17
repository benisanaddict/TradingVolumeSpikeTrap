// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "contracts/interfaces/ITrap.sol";

interface IERC20 {
function balanceOf(address account) external view returns (uint256);
}

contract TradingVolumeSpikeTrap is ITrap {
address public constant TOKEN = 0xFba1bc0E3d54D71Ba55da7C03c7f63D4641921B1;
uint256 public constant VOLUME_THRESHOLD = 1e18; // 1,000 tokens

struct CollectOutput {
uint256 tradingVolume;
}

constructor() {}

function collect() external view override returns (bytes memory) {
uint256 vol = IERC20(TOKEN).balanceOf(TOKEN);
return abi.encode(CollectOutput({tradingVolume: vol}));
}

function shouldRespond(bytes[] calldata data) external pure override returns (bool, bytes memory) {
CollectOutput memory current = abi.decode(data[0], (CollectOutput));
CollectOutput memory past = abi.decode(data[data.length - 1], (CollectOutput));
if (past.tradingVolume == 0) return (false, bytes(""));
if (current.tradingVolume > VOLUME_THRESHOLD) return (true, bytes(""));
return (false, bytes(""));
}
}
