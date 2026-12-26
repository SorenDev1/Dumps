-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, DeviceUtil = out.Countdown, out.DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local NecromancerSummonType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "necromancer", "necromancer-kit-util").NecromancerSummonType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), Countdown (copy), DeviceUtil (copy), Maid (copy), src (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), NecromancerSummonType (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(false)
    local cooldown = AbilityMeta[AbilityId.NECROMANCER_SWAP].cooldown

    if cooldown ~= nil then
        cooldown = cooldown.id
    end

    local v6 = p1.activeMode == p1.buttonMode or p1.extra
    local t1 = {}

    useEffect(function() -- line: 27
        -- upvalues: v3 (copy), v5 (copy), cooldown (ref), Flamework (copy), DeviceUtil (copy), Maid (copy), ClientSyncEvents (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v7, v8

        if cooldown == "" then
            v8 = true
        elseif cooldown then
            v7 = Maid.new()

            local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(cooldown)

            if v9 then
                v3(v9.expire)
                v5(true)
            end

            v8 = false
        else
            v8 = true
        end

        if v8 then
            return nil
        end

        v7:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p3) -- line: 41
            -- upvalues: v3 (copy), v5 (copy), cooldown (ref), Flamework (copy)
            if p3.cooldownId ~= cooldown then
                return nil
            end

            local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(cooldown)

            if v10 ~= nil then
                v10 = v10.expire
            end

            if v10 ~= 0 and v10 == v10 and v10 then
                v3(v10)
            end

            v5(true)
        end))

        local function v11(p4) -- line: 55
            -- upvalues: v3 (copy), v5 (copy), cooldown (ref)
            if p4.cooldownId ~= cooldown then
                return nil
            end

            v5(false)
            v3(0)
        end

        v7:GiveTask(ClientSyncEvents.CooldownExpired:connect(v11))
        v7:GiveTask(ClientSyncEvents.CooldownCancelled:connect(v11))

        return function() -- line: 64
            -- upvalues: v7 (ref)
            v7:DoCleaning()
        end
    end, {})

    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t3 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.8
        }),
        AbilityButton = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = v6 and 0.8 or 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            [src.Event.Activated] = function(_, _) -- line: 85
                -- upvalues: p1 (copy)
                p1.ChangeAbility(p1.buttonMode)
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            AbilityIcon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.9, 0.9),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = if p1.buttonMode == NecromancerSummonType.MELEE then BedwarsImageId.SWORD_ICON else BedwarsImageId.BOW_ARROW_ICON_SOLID,
                ImageColor3 = Color3.fromHex("C0E8FF"),
                ImageTransparency = (not v6 or v4) and 0.5 or 0
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    }
    local v12 = #t3
    local v13 = v2 > 0 and v4 and src.createElement(Countdown, {
        UseOsClock = true,
        OnCompleteText = "",
        EndTime = v2,
        CountdownConfig = {
            days = false,
            hours = false,
            minutes = false,
            seconds = true,
            disablePadding = true,
            decimalPoints = 1,
            seperator = ""
        },
        TextLabel = {
            Size = UDim2.fromScale(0.8, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextXAlignment = Enum.TextXAlignment.Center
        }
    })

    if v13 then
        t3[v12 + 1] = v13
    end

    local _ = #t3
    local t7 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.fromScale(0.5, -0.05),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.1, 0)
        })
    }
    local v14 = #t8

    for v15, v16 in t1 do
        t8[v14 + v15] = v16
    end

    t3.ManaRequirementWrapper = src.createElement("Frame", t7, t8)

    return src.createFragment({
        AbilityButtonContainer = src.createElement("Frame", t2, t3)
    })
end

return {
    SwapButton = src2.new(src)(v1)
}
