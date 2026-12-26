-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, DeviceUtil = out.Countdown, out.DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local WizardUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "wizard", "wizard-util").WizardUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), Countdown (copy), DeviceUtil (copy), Maid (copy), src (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), WizardUtil (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(false)
    local cooldown = AbilityMeta[p1.ability].cooldown

    if cooldown ~= nil then
        cooldown = cooldown.id
    end

    local v6 = p1.activeAbility == p1.ability or p1.extra
    local t1 = {}
    local n1 = 0
    local v7 = false

    while true do
        if v7 then
            n1 += 1
        else
            v7 = true
        end

        local v8 = WizardUtil:getAbilityCost(p1.ability)

        if v8 == nil then
            v8 = 0
        end

        if n1 < v8 then
            table.insert(t1, (src.createFragment({
                ManaCircle = src.createElement("ImageLabel", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0,
                    Size = UDim2.fromScale(0.2, 1),
                    BackgroundColor3 = Color3.fromRGB(0, 255, 238)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 10)
                    }),
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Transparency = 0,
                        Color = Color3.fromRGB(0, 48, 66)
                    })
                })
            })))
            continue
        end

        break
    end

    useEffect(function() -- line: 67
        -- upvalues: v3 (copy), v5 (copy), cooldown (ref), Flamework (copy), DeviceUtil (copy), Maid (copy), ClientSyncEvents (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v10, v11

        if cooldown == "" then
            v11 = true
        elseif cooldown then
            v10 = Maid.new()

            local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(cooldown)

            if v12 then
                v3(v12.expire)
                v5(true)
            end

            v11 = false
        else
            v11 = true
        end

        if v11 then
            return nil
        end

        v10:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p3) -- line: 81
            -- upvalues: v3 (copy), v5 (copy), cooldown (ref), Flamework (copy)
            if p3.cooldownId ~= cooldown then
                return nil
            end

            local v13 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(cooldown)

            if v13 ~= nil then
                v13 = v13.expire
            end

            if v13 ~= 0 and v13 == v13 and v13 then
                v3(v13)
            end

            v5(true)
        end))

        local function v14(p4) -- line: 95
            -- upvalues: v3 (copy), v5 (copy), cooldown (ref)
            if p4.cooldownId ~= cooldown then
                return nil
            end

            v5(false)
            v3(0)
        end

        v10:GiveTask(ClientSyncEvents.CooldownExpired:connect(v14))
        v10:GiveTask(ClientSyncEvents.CooldownCancelled:connect(v14))

        return function() -- line: 104
            -- upvalues: v10 (ref)
            v10:DoCleaning()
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
        })
    }
    local v15 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = v6 and 0.8 or 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        [src.Event.Activated] = function(_, p6) -- line: 127
            -- upvalues: p1 (copy), Flamework (copy), AbilityId (copy)
            if not p1.extra then
                p1.ChangeAbility(p1.ability)
            end

            if p1.ability == AbilityId.SHOCKWAVE then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SHOCKWAVE, p6, {
                    target = Vector3.new()
                })
            end
        end
    }
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(0.9, 0.9),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local v16 = WizardUtil:getAbilityImage(p1.ability)

    t6.Image = if v16 == nil then BedwarsImageId.WIZARD_LIGHTNING_STRIKE else v16
    t6.ImageColor3 = Color3.fromHex("C0E8FF")
    t6.ImageTransparency = (not v6 or v4) and 0.5 or 0
    t6.ScaleType = "Fit"
    t6.BorderSizePixel = 0
    t6.BackgroundTransparency = 1
    t6.LayoutOrder = 1
    t5.AbilityIcon = src.createElement("ImageLabel", t6, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t3.AbilityButton = src.createElement("ImageButton", t4, t5)

    local v17 = v2 > 0 and v4 and src.createElement(Countdown, {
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

    if v17 then
        t3[v15 + 1] = v17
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
    local v18 = #t8

    for v19, v20 in t1 do
        t8[v18 + v19] = v20
    end

    t3.ManaRequirementWrapper = src.createElement("Frame", t7, t8)

    return src.createFragment({
        AbilityButtonContainer = src.createElement("Frame", t2, t3)
    })
end

return {
    WizardAbilityButton = src2.new(src)(v1)
}
