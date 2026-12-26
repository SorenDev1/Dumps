-- https://lua.expert

local t1 = {}

t1.makeStarterAfkData = function() -- line: 5
    return {
        dailyAfkTime = 0,
        afkCurrency = {
            currAmount = 0,
            amountSpent = 0,
            amountEarned = 0,
            itemsPurchased = {}
        }
    }
end

return {
    AfkProfileUtil = t1
}
