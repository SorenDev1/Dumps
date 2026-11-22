-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local StuddedBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "block-handlers", "studded-block-handler").StuddedBlockHandler
local SurvivalConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-constants").SurvivalConstants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SurvivalBlockThemeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SurvivalBlockThemeController"
end

function self.KnitStart(_) -- line: 31
    -- upvalues: BlockEngine (copy), KnitClient (copy), KnitClient2 (copy), v1 (copy), getQueueMeta (copy), getItemMeta (copy), StuddedBlockHandler (copy), SurvivalConstants (copy)
    local v4, v5 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

    if v4 and getQueueMeta(v5).classicTexture then
        local v6 = KnitClient.Controllers.MapController:getMapName()
        local v7 = SurvivalConstants.STUDDED_MAP_BLOCKS[v6]

        if not v7 then
            error(print("Studded map blocks not found"))
        end

        local t4 = {}
        local v8 = #t4
        local v9 = v1.entries(v7)
        local v10 = #v9

        table.move(v9, 1, v10, v8 + 1, t4)

        local v11 = v8 + v10
        local v12 = v1.entries(SurvivalConstants.STUDDED_SHOP_BLOCKS)

        table.move(v12, 1, #v12, v11 + 1, t4)

        for _, v13 in t4 do
            local v14 = v13[1]
            local v15 = v13[2]

            BlockEngine:registerHandler(StuddedBlockHandler.new(v14, -1, getItemMeta(v14).block, v15.color, v15.surfaces))
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
