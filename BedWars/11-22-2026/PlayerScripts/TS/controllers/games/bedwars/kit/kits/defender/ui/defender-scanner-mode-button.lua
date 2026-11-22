-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance")
local DefenderScannerMode, DefenderScannerUtil = v1.DefenderScannerMode, v1.DefenderScannerUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

local function getModeColor(p1) -- line: 10
    -- upvalues: DefenderScannerMode (copy)
    if p1 == DefenderScannerMode.REFUND then
        return Color3.fromRGB(72, 190, 108)
    end

    if p1 == DefenderScannerMode.UPGRADE then
        return Color3.fromRGB(255, 203, 75)
    end

    if p1 == DefenderScannerMode.PLACE then
    end

    return Color3.fromRGB(94, 190, 255)
end

local function v2(p2) -- line: 24
    -- upvalues: src (copy), DefenderScannerUtil (copy), getItemMeta (copy), ItemType (copy), getModeColor (copy)
    local v3 = p2.activeMode == p2.mode
    local v4 = getModeColor(p2.mode)
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.8
        })
    }
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = v4,
        BackgroundTransparency = v3 and 0.72 or 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 45
            -- upvalues: p2 (copy)
            p2.ChangeMode(p2.mode)
        end
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v5 = #t4
    local v6 = v3 and src.createElement("UIStroke", {
        Thickness = 2,
        Transparency = 0,
        Color = v4
    })

    if v6 then
        t4[v5 + 1] = v6
    end

    local _ = #t4
    local t5 = {
        Size = UDim2.fromScale(0.82, 0.82),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local v7 = DefenderScannerUtil.getModeIcon(p2.mode)

    if v7 == nil then
        v7 = getItemMeta(ItemType.DEFENSE_SCANNER).image

        if v7 == nil then
            v7 = ""
        end
    end

    t5.Image = v7
    t5.ImageColor3 = if v3 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(190, 208, 222)
    t5.ImageTransparency = v3 and 0 or 0.35
    t5.ScaleType = Enum.ScaleType.Fit
    t5.BorderSizePixel = 0
    t5.BackgroundTransparency = 1
    t4.ModeIcon = src.createElement("ImageLabel", t5, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t2.ScannerModeButton = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        ScannerModeButtonContainer = src.createElement("Frame", t1, t2)
    })
end

return {
    DefenderScannerModeButton = src2.new(src)(v2)
}
