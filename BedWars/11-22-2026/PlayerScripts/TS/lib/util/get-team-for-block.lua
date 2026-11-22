-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "store").ClientStore

return {
    default = function(p1) -- getTeamForBlock | line: 5
        -- upvalues: Players (copy), ClientStore (copy)
        local PlayerByUserId = Players:GetPlayerByUserId((p1:GetAttribute("PlacedByUserId")))

        if PlayerByUserId == nil then
            return nil
        end

        local v1

        for v2, v3 in ClientStore:getState().Game.teams do
            local _ = v2 - 1
            local name = v3.name
            local Team = PlayerByUserId.Team

            if Team ~= nil then
                Team = Team.Name
            end

            if name == Team == true then
                v1 = v3
                break
            end

            v1 = nil
        end

        return v1
    end
}
