-- Server-only, in-memory economy.
local Economy = {}
Economy.__index = Economy
local MAX = 9007199254740991
local function valid(n)
	return type(n) == "number" and n >= 0 and n <= MAX and n % 1 == 0
end
function Economy.new()
	return setmetatable({ balances = {} }, Economy)
end
function Economy:open(id, balance)
	assert(valid(balance), "Invalid balance")
	assert(self.balances[id] == nil, "Account already exists")
	self.balances[id] = balance
end
function Economy:balance(id)
	return self.balances[id]
end
function Economy:credit(id, amount)
	local b = self.balances[id]
	if b == nil or not valid(amount) or amount > MAX - b then return false end
	self.balances[id] = b + amount
	return true
end
function Economy:debit(id, amount)
	local b = self.balances[id]
	if b == nil or not valid(amount) or amount > b then return false end
	self.balances[id] = b - amount
	return true
end
function Economy:transfer(from, to, amount)
	if from == to then return false end
	local a, b = self.balances[from], self.balances[to]
	if a == nil or b == nil or not valid(amount) or amount > a or amount > MAX - b then return false end
	self.balances[from], self.balances[to] = a - amount, b + amount
	return true
end
function Economy:close(id)
	local b = self.balances[id]
	self.balances[id] = nil
	return b
end
return Economy
