-- https://lua.expert

local t1 = {}

t1.isPlayerVIP = function(p1) -- line: 5
    return p1:GetAttribute("VIP") == true
end

return {
    VIPUtil = t1
}
