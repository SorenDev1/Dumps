-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.UNEQUIPPED = "UNEQUIPPED"
t1.UNEQUIPPED = "UNEQUIPPED"
self.HOOK_CHAMBERED = "HOOK_CHAMBERED"
t1.HOOK_CHAMBERED = "HOOK_CHAMBERED"
self.HOOK_FORWARD_TRANSIT = "HOOK_FORWARD_TRANSIT"
t1.HOOK_FORWARD_TRANSIT = "HOOK_FORWARD_TRANSIT"
self.HOOK_BACKWARD_TRANSIT = "HOOK_BACKWARD_TRANSIT"
t1.HOOK_BACKWARD_TRANSIT = "HOOK_BACKWARD_TRANSIT"
self.HOOK_GRAPPLED = "HOOK_GRAPPLED"
t1.HOOK_GRAPPLED = "HOOK_GRAPPLED"
self.PLAYER_IN_TRANSIT = "PLAYER_IN_TRANSIT"
t1.PLAYER_IN_TRANSIT = "PLAYER_IN_TRANSIT"

return {
    GrapplingHookFunctions = self,
    GrapplingHookConst = {
        FORCE_SCALAR = 500,
        FORCE_ADDITIVE = Vector3.new(0, Workspace.Gravity, 0),
        SPEED = 5,
        GRAPPLING_HOOK_HIT_COOLDOWN = 3.5
    }
}
