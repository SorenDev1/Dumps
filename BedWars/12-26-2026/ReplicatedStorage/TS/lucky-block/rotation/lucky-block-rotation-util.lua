-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local StringUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").StringUtil
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LuckyBlockThemeToBlock = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "rotation", "lucky-block-spawn-type").LuckyBlockThemeToBlock
local t1 = {}

function t1.getLuckyBlockIcon(p1) -- line: 13
    -- upvalues: getItemMeta (copy), LuckyBlockThemeToBlock (copy)
    local v1 = LuckyBlockThemeToBlock[p1]

    if v1 and getItemMeta(v1).block then
        local block = getItemMeta(v1).block

        if block ~= nil then
            block = block.luckyBlock
        end

        if block then
            return getItemMeta(v1).image
        end
    end

    return nil
end

function t1.getLuckyBlockTextures(p2) -- line: 32
    -- upvalues: getItemMeta (copy), LuckyBlockThemeToBlock (copy)
    local v2 = LuckyBlockThemeToBlock[p2]

    if not v2 then
        return nil
    end

    local block = getItemMeta(v2).block

    if block ~= nil then
        block = block.luckyBlock
    end

    if not block then
        return nil
    end

    local block2 = getItemMeta(v2).block

    if block2 ~= nil then
        block2 = block2.greedyMesh

        if block2 ~= nil then
            block2 = block2.textures
        end
    end

    return block2
end

function t1.getNameOfTheme(p3) -- line: 60
    -- upvalues: StringUtil (copy)
    local _ = string.split(p3, "_")
    local t2 = {}

    for v3, v4 in _ do
        local v5 = v3 - 1

        table.insert(t2, (StringUtil.capitalizeFirstLetter(v4)))
    end

    return table.concat(t2, " ") .. " Lucky Blocks"
end

function t1.getCurrentRotation() -- line: 75
    -- upvalues: KnitServer (copy), RunService (copy), Workspace (copy)
    if RunService:IsServer() then
        return KnitServer.Services.LuckyBlockRotationService:getCurrentRotation()
    end

    return Workspace:GetAttribute("LuckyBlockTheme")
end

return {
    LuckyBlockRotationUtil = t1
}
