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
The core wallet is in-memory. The experimental BalanceStore adapter supports explicit load/save, but does not implement session locking, autosave or shutdown handling. Concurrent sessions can overwrite balances. Do not deploy as-is in production. Studio tests have not yet been executed.

## Contributing
Issues and pull requests with reproducible examples are welcome.

## v0.2 development snapshot
Copy Jobs, Shop and BalanceStore into server-side ModuleScripts alongside Economy.

- Jobs.new(wallet, {Driver=20}, 60): reward verified work using a server-defined rate and cooldown.
- Shop.new(wallet, {Apple=10}): buy returns a receipt after debiting the wallet; item delivery is the caller's responsibility.
- BalanceStore.new("Economy"): load(userId, initialBalance) and save(userId, balance). Handle errors explicitly; never initialize or save over a failed load. Enable Studio API access only in a separate test experience.
- Run tests/Extensions.spec.luau alongside the modules to test jobs and shops.
