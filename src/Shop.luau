-- Server-only catalog. Successful purchases return a receipt;
-- the caller is responsible for granting and persisting the item.
local Shop = {}
Shop.__index = Shop
function Shop.new(wallet, prices)
	return setmetatable({wallet=wallet, prices=table.clone(prices)}, Shop)
end
function Shop:buy(id, item)
	local price = self.prices[item]
	if price == nil or not self.wallet:debit(id, price) then return nil end
	return {item=item, price=price, userId=id}
end
return Shop
