-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v1(p1, p2) -- line: 8
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), getItemMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local durability = getItemMeta(p1.inventoryItem.itemType).durability

    if durability ~= nil then
        durability = durability.itemHealth
    end

    if durability == nil then
        durability = 100
    end

    local Durability = p1.inventoryItem.tool:GetAttribute("Durability")

    if Durability == nil then
        Durability = 0
    end

    local v2, v3 = useState(Durability / durability)

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), durability (ref), v3 (copy), Maid (copy)
        local v4 = Maid.new()

        v4:GiveTask(p1.inventoryItem.tool:GetAttributeChangedSignal("Durability"):Connect(function() -- line: 29
            -- upvalues: p1 (copy), durability (ref), v3 (copy)
            local Durability = p1.inventoryItem.tool:GetAttribute("Durability")

            if Durability == nil then
                Durability = 0
            end

            v3(Durability / durability)
        end))

        return function() -- line: 36
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    local uiStrokeColor = p1.uiStrokeColor

    if uiStrokeColor then
        local t1 = {
            Thickness = 1,
            Color = p1.uiStrokeColor
        }
        local uiStrokeTransparency = p1.uiStrokeTransparency

        t1.Transparency = if uiStrokeTransparency == nil then 0 else uiStrokeTransparency
        uiStrokeColor = src.createElement("UIStroke", t1)
    end

    local t2 = {
        AcceptZero = true,
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        Size = p1.Size,
        Progress = v2,
        ChangingBarColor = {
            MinBarColor = Color3.fromRGB(255, 0, 0),
            MaxBarColor = Color3.fromRGB(0, 255, 0)
        },
        ZIndex = p1.ZIndex
    }
    local t3 = {}
    local v5 = #t3

    if uiStrokeColor then
        t3[v5 + 1] = uiStrokeColor
    end

    return src.createElement(ProgressBar, t2, t3)
end

return {
    ItemDurabilityBar = src2.new(src)(v1)
}
