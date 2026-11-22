-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local Shield = RuntimeLib.import(script, script.Parent, "shield").Shield
local HotbarHealthbar = src.Component:extend("HotbarHealthbar")

function HotbarHealthbar.init(p1, _) -- line: 22
    -- upvalues: Maid (copy), src (copy)
    p1.progressFrame = src.createRef()
    p1.maid = Maid.new()
    p1.characterMaid = Maid.new()
    p1:setState({
        health = 100,
        shield = 0
    })
end

function HotbarHealthbar.didMount(p3) -- line: 31
    -- upvalues: Players (copy)
    if Players.LocalPlayer then
        p3.characterMaid:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(p4) -- line: 33
            -- upvalues: p3 (copy)
            p3:hookCharacter(p4)
        end))

        if Players.LocalPlayer.Character then
            p3:hookCharacter(Players.LocalPlayer.Character)
        end
    end
end

function HotbarHealthbar.hookCharacter(p5, p6) -- line: 41
    -- upvalues: KnitClient (copy), v1 (copy), TweenService (copy), EntityUtil (copy), QueueType (copy), ShieldType (copy)
    p5.maid:DoCleaning()

    local v2 = false

    if KnitClient.Controllers.MatchController:getQueueType() == QueueType.SUMMER_WARS then
        v2 = true
        p5.overrideBarColor = Color3.fromRGB(4, 74, 209)
    end

    local Health = p6:GetAttribute("Health")
    local MaxHealth = p6:GetAttribute("MaxHealth")

    local function v3(p7, p8) -- line: 51
        -- upvalues: p5 (copy), v2 (ref), Health (ref), MaxHealth (ref), TweenService (copy)
        p5:setState({
            health = if v2 then math.clamp(p8 - p7, 0, p8) else math.max(0, p7)
        })

        local v5 = if v2 then math.clamp((p8 - p7) / p8, 0, 1) else math.clamp(p7 / p8, 0, 1)

        TweenService:Create(p5.progressFrame:getValue(), TweenInfo.new(0.3), {
            Size = UDim2.fromScale(v5, 1)
        }):Play()
        Health = p7
        MaxHealth = p8
    end

    local v8 = Health

    if v8 == nil then
        v8 = 1
    end

    local v9 = MaxHealth

    if v9 == nil then
        v9 = 1
    end

    v3(v8, v9)
    p5.maid:GiveTask(p6:GetAttributeChangedSignal("Health"):Connect(function() -- line: 71
        -- upvalues: p6 (copy), MaxHealth (ref), v3 (copy)
        v3(p6:GetAttribute("Health"), MaxHealth)
    end))
    p5.maid:GiveTask(p6:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 74
        -- upvalues: p6 (copy), Health (ref), v3 (copy)
        v3(Health, p6:GetAttribute("MaxHealth"))
    end))

    local v10 = EntityUtil:getEntity(p6)
    local v11 = if v10 == nil then v10 else v10:getAllShield()

    if v11 == nil then
        v11 = 0
    end

    p5:setState({
        shield = v11
    })

    if v10 then
        for v12, v13 in (v1.values(ShieldType)) do
            local _ = v12 - 1

            p5.maid:GiveTask(v10:onShieldChanged(v13):Connect(function() -- line: 96
                -- upvalues: p5 (copy), v10 (copy), v1 (copy), ShieldType (copy)
                local n1 = 0

                for v14, v15 in (v1.values(ShieldType)) do
                    local _ = v14 - 1
                    local v16 = v10

                    if v16 ~= nil then
                        v16 = v16:getShield(v15)
                    end

                    if v16 == nil then
                        v16 = 0
                    end

                    n1 += v16
                end

                p5:setState({
                    shield = n1
                })
            end))
        end
    end
end

function HotbarHealthbar.render(p9) -- line: 123
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), EntityUtil (copy), ShieldType (copy), StatusEffectType (copy), StatusEffectUtil (copy), Shield (copy)
    local v17 = EntityUtil:getLocalPlayerEntity()
    local v18 = v1.values(ShieldType)

    local function v19(p10) -- line: 126
        -- upvalues: src (copy), Shield (copy)
        return src.createElement(Shield, {
            ShieldType = p10
        })
    end

    local v20 = table.create(#v18)

    for v21, v22 in v18 do
        local _ = v21 - 1

        v20[v21] = src.createElement(Shield, {
            ShieldType = v22
        })
    end

    local v23 = p9.state.health + p9.state.shield
    local v24 = if v17 == nil then v17 else v17:getMaxHealth()

    if v24 == nil then
        v24 = 100
    end

    local v25 = ColorUtil.hexColor(13317668)

    if v17 ~= nil then
        v17 = v17:getInstance()
    end

    if v17 and StatusEffectUtil:isActive(v17, StatusEffectType.DECAY) then
        v25 = ColorUtil.hexColor(13970113)
    end

    local t3 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.85, 0.2),
        Position = UDim2.fromScale(0.5, -0.2),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = ColorUtil.hexColor(2700097)
    }
    local t4 = {}
    local v26 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("Frame", {
            [src.Ref] = p9.progressFrame,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = p9.overrideBarColor or v25,
            BorderSizePixel = 0,
            LayoutOrder = 0
        })
    }
    local _ = #t6
    local t7 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = v23 < v24 and "Left" or "Right"
        })
    }
    local v27 = #t9

    for v28, v29 in v20 do
        t9[v27 + v28] = v29
    end

    t6.ShieldBarContainer = src.createElement(Empty, t7, t9)
    t4.HealthbarProgressWrapper = src.createElement(Empty, t5, t6)
    t4[v26 + 1] = src.createElement("TextLabel", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "LuckiestGuy",
        ZIndex = 11,
        Text = tostring((math.round(p9.state.health))) .. " " .. (if p9.state.shield > 0 then "(+" .. tostring((math.round(p9.state.shield))) .. ")" else ""),
        Size = UDim2.fromScale(0.3, 1.4),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.35),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    return src.createFragment({
        HotbarHealthbarContainer = src.createElement("Frame", t3, t4)
    })
end

function HotbarHealthbar.willUnmount(p11) -- line: 211
    p11.characterMaid:DoCleaning()
    p11.maid:DoCleaning()
end

return {
    HotbarHealthbar = HotbarHealthbar
}
