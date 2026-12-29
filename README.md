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
In-memory prototype only. Data is lost on shutdown. Persistence, jobs and shops are planned. Studio tests have not yet been executed.

## Contributing
Issues and pull requests with reproducible examples are welcome.
