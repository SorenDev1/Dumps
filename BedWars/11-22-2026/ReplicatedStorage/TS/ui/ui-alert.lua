-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NEW_PLAYER_BUNDLE = "new_player_bundle"
t1.new_player_bundle = "NEW_PLAYER_BUNDLE"

local t4 = {
    [self.NEW_PLAYER_BUNDLE] = {}
}

return {
    UIAlert = self,
    UIAlertMeta = t4,
    GetUIAlertMetadata = function(p1) -- line: 14
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}
