-- Experimental single-writer persistence adapter.
-- Do not use across concurrent sessions without session locking.
local DataStoreService = game:GetService("DataStoreService")
local BalanceStore = {}
BalanceStore.__index = BalanceStore
local function valid(n)
	return type(n) == "number" and n >= 0 and n <= 9007199254740991 and n % 1 == 0
end
function BalanceStore.new(name)
	return setmetatable({store=DataStoreService:GetDataStore(name)}, BalanceStore)
end
function BalanceStore:load(id, initial)
	assert(valid(initial))
	local ok, value = pcall(function()
		return self.store:GetAsync("user_" .. tostring(id))
	end)
	if not ok then return nil, tostring(value) end
	if value == nil then return initial end
	if not valid(value) then return nil, "Invalid stored balance" end
	return value
end
function BalanceStore:save(id, balance)
	assert(valid(balance))
	local ok, err = pcall(function()
		self.store:UpdateAsync("user_" .. tostring(id), function()
			return balance
		end)
	end)
	if not ok then return false, tostring(err) end
	return true
end
return BalanceStore
