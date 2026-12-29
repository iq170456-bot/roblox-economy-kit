# Roblox Economy Kit

A server-side Luau economy prototype for Roblox developers.

## Installation
Create a ModuleScript named Economy in ServerScriptService and copy the contents of src/Economy.luau into it.

## Example
```lua
local Economy = require(game.ServerScriptService.Economy)
local wallet = Economy.new()
wallet:open(123, 100)
wallet:credit(123, 50)
assert(wallet:debit(123, 20))
print(wallet:balance(123)) -- 130
```

Supports balances, credits, debits and transfers using nonnegative safe integers. Keep the module server-side and validate all client requests.

## Testing
Copy tests/Economy.spec.luau into a Script beside the Economy ModuleScript and run in Studio.

## Limitations
The core wallet is in-memory. The experimental BalanceStore adapter supports explicit load/save, but does not implement session locking, autosave or shutdown handling. Concurrent sessions can overwrite balances. Do not deploy as-is in production. Basic Studio smoke tests were run by the maintainer; full repository test coverage has not been verified.

## Contributing
Issues and pull requests with reproducible examples are welcome.

## v0.2 development snapshot
Copy Jobs, Shop and BalanceStore into server-side ModuleScripts alongside Economy.

- Jobs.new(wallet, {Driver=20}, 60): reward verified work using a server-defined rate and cooldown.
- Shop.new(wallet, {Apple=10}): buy returns a receipt after debiting the wallet; item delivery is the caller's responsibility.
- BalanceStore.new("Economy"): load(userId, initialBalance) and save(userId, balance). Handle errors explicitly; never initialize or save over a failed load. Enable Studio API access only in a separate test experience.
- Run tests/Extensions.spec.luau alongside the modules to test jobs and shops.

## Manual verification
The maintainer ran abbreviated economy and extension smoke tests and a DataStore load/save smoke test in Roblox Studio. All three scripts reported success. The first DataStore run loaded 0 and saved 100; the second loaded 100 and saved 200. The console showed zero errors and one unrelated asset-type warning. This is manual evidence, not automated CI or production certification.

## Roadmap
- Session locking and safe persistence across servers
- Autosave and shutdown handling
- Broader automated tests
- Inventory delivery and transaction recovery

Please report bugs with reproduction steps and expected versus actual behavior.
