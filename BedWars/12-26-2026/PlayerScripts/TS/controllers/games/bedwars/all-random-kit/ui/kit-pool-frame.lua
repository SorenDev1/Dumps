-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularProgress, ColorUtil, Empty = out.CircularProgress, out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local KitPoolFrameHighlight = RuntimeLib.import(script, script.Parent, "kit-pool-frame-highlight").KitPoolFrameHighlight

local function v1(p1, p2) -- line: 13
    -- upvalues: CircularProgress (copy), ColorUtil (copy), Empty (copy), Maid (copy), src (copy), Workspace (copy), getBedwarsKitMeta (copy), KitPoolFrameHighlight (copy)
    local _, useEffect, _ = p2.useState, p2.useEffect, p2.useMemo
    local v2 = src.createRef()

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v2 (copy), Maid (copy), Workspace (copy)
        local v3 = v2:getValue()

        if not v3 or p1.CooldownExpireTime == nil or p1.CooldownExpireTime - Workspace:GetServerTimeNow() <= 0 then
            return nil
        end

        local v4 = Maid.new()
        local ImageTransparency = v3.ImageTransparency

        v3.ImageTransparency = 0.5
        v4:GiveTask(function() -- line: 29
            -- upvalues: v3 (copy), ImageTransparency (copy)
            v3.ImageTransparency = ImageTransparency
        end)
        task.delay(p1.CooldownExpireTime - Workspace:GetServerTimeNow(), function() -- line: 32
            -- upvalues: v4 (copy)
            return v4:DoCleaning()
        end)

        return function() -- line: 35
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, { p1.CooldownExpireTime })

    local v5 = if p1.Kit then getBedwarsKitMeta(p1.Kit) else nil
    local t1 = {}
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v8 = #t2
    local t3 = {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        })
    }
    local v9 = #t4
    local v10 = p1.Kit ~= nil and src.createElement(KitPoolFrameHighlight, {}, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        })
    })

    if v10 then
        t4[v9 + 1] = v10
    end

    local v11 = #t4
    local t5 = {
        [src.Ref] = v2,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = if v5 ~= nil then v5.renderImage else v5,
        ScaleType = Enum.ScaleType.Fit,
        BorderSizePixel = 0
    }

    t5[src.Event.MouseButton1Click] = p1.OnClick

    local t6 = {}
    local v12 = #t6
    local v13 = p1.CooldownExpireTime ~= nil and p1.CooldownExpireTime - Workspace:GetServerTimeNow() > 0 and src.createElement(CircularProgress, {
        Transparency = 0.3,
        Duration = p1.CooldownExpireTime - Workspace:GetServerTimeNow(),
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    if v13 then
        t6[v12 + 1] = v13
    end

    t4[v11 + 1] = src.createElement("ImageButton", t5, t6)
    t2[v8 + 1] = src.createElement("Frame", t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    KitPoolFrame = src2.new(src)(v1)
}
