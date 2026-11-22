-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

return {
    getOwlTargetCharacter = function(p1) -- getOwlTargetCharacter | line: 6
        if p1:IsA("Player") then
            return p1.Character
        end

        return p1
    end,
    isAlliedOwlDummy = function(p2, p3) -- isAlliedOwlDummy | line: 9
        -- upvalues: Workspace (copy), EntityUtil (copy), GamePlayerUtil (copy)
        local v1 = GamePlayerUtil.getGamePlayer(p2):getTeamId()

        if p3:IsA("Model") and p3:IsDescendantOf(Workspace) and v1 ~= nil and p3:GetAttribute("Team") == v1 then
            local v3 = EntityUtil:getEntity(p3)
            local v2 = v3 ~= nil and v3:getInstance() == p3 and not v3:isPlayer() and v3:isHumanEntity()

            return v2
        end

        return false
    end
}
