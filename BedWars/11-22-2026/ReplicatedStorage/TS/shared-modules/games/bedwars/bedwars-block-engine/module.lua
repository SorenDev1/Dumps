-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

BlockEngine:getBlockBreakableHook():connect(function(p1) -- line: 5
    -- upvalues: BlockEngine (copy), GamePlayerUtil (copy)
    if not p1.player then
        return nil
    end

    local v1 = GamePlayerUtil.getGamePlayer(p1.player):getTeamId()
    local v2 = BlockEngine:getStore():getBlockAt(p1.blockRef.blockPosition)

    if v1 ~= "" and v1 and v2 and v2:GetAttribute("Team" .. v1 .. "NoBreak") == true then
        p1:setCancelled(true)
    end

    if v2 and v2:GetAttribute("Player" .. tostring(p1.player.UserId) .. "NoBreak") == true then
        p1:setCancelled(true)
    end
end)

return {}
