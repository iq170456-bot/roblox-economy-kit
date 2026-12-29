-- Server-only job rewards; call after verifying work on the server.
local Jobs = {}
Jobs.__index = Jobs
function Jobs.new(wallet, rates, cooldown)
	assert(type(cooldown) == "number" and cooldown > 0)
	return setmetatable({wallet=wallet, rates=table.clone(rates), cooldown=cooldown, last={}}, Jobs)
end
function Jobs:reward(id, job)
	local rate = self.rates[job]
	if rate == nil then return false end
	local now = os.clock()
	if self.last[id] and now-self.last[id] < self.cooldown then return false end
	if not self.wallet:credit(id, rate) then return false end
	self.last[id] = now
	return true
end
function Jobs:forget(id)
	self.last[id] = nil
end
return Jobs
