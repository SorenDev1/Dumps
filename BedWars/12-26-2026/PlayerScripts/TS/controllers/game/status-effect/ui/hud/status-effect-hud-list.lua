-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local StatusEffectCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-category").StatusEffectCategory
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local StatusEffectHudEnchantTile = RuntimeLib.import(script, script.Parent, "status-effect-hud-enchant-tile").StatusEffectHudEnchantTile
local StatusEffectHudTile = RuntimeLib.import(script, script.Parent, "status-effect-hud-tile").StatusEffectHudTile

local function v1(p1, p2) -- line: 16
    -- upvalues: DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), Players (copy), ClientSyncEvents (copy), StatusEffectCategory (copy), StatusEffectMeta (copy), StatusEffectUtil (copy), StatusEffectHudEnchantTile (copy), StatusEffectHudTile (copy)
    local useState, useEffect, _ = p2.useState, p2.useEffect, p2.useMemo
    local v2, v3 = useState(p1.StatusEffects or {})

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy), DeviceUtil (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), StatusEffectMeta (copy), StatusEffectUtil (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v4 = Maid.new()

        local function v5() -- line: 26
            -- upvalues: v3 (copy), Players (copy), StatusEffectMeta (copy), StatusEffectUtil (copy)
            if not Players.LocalPlayer.Character then
                v3({})

                return
            end

            local v6 = StatusEffectUtil:getAllActive(Players.LocalPlayer.Character)

            local function v7(p3) -- line: 29
                -- upvalues: StatusEffectMeta (copy)
                return not StatusEffectMeta[p3.statusEffect].noDisplay
            end

            local t1 = {}
            local n1 = 0

            for v8, v9 in v6 do
                local _ = v8 - 1

                if not StatusEffectMeta[v9.statusEffect].noDisplay == true then
                    n1 += 1
                    t1[n1] = v9
                end
            end

            v3(t1)
        end

        v4:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 50
            -- upvalues: v5 (copy)
            v5()
        end))
        v4:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 53
            -- upvalues: v5 (copy), Players (copy)
            if p4.entityInstance == Players.LocalPlayer.Character then
                task.spawn(function() -- line: 55
                    -- upvalues: v5 (copy)
                    v5()
                end)
            end
        end))
        v4:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 60
            -- upvalues: v5 (copy), Players (copy)
            if p5.entityInstance == Players.LocalPlayer.Character then
                task.spawn(function() -- line: 62
                    -- upvalues: v5 (copy)
                    v5()
                end)
            end
        end))
        v4:GiveTask(ClientSyncEvents.StatusEffectChanged:connect(function(p6) -- line: 67
            -- upvalues: v5 (copy), Players (copy)
            if p6.entityInstance == Players.LocalPlayer.Character then
                task.spawn(function() -- line: 69
                    -- upvalues: v5 (copy)
                    v5()
                end)
            end
        end))
    end, {})

    local function v10(p7, _) -- line: 78
        -- upvalues: src (copy), StatusEffectCategory (copy), StatusEffectMeta (copy), StatusEffectHudEnchantTile (copy), StatusEffectHudTile (copy)
        if StatusEffectMeta[p7.statusEffect].category == StatusEffectCategory.ENCHANT then
            return src.createFragment({
                [StatusEffectMeta[p7.statusEffect].displayName] = src.createElement(StatusEffectHudEnchantTile, {
                    ActiveStatusEffect = p7
                })
            })
        end

        return src.createFragment({
            [StatusEffectMeta[p7.statusEffect].displayName] = src.createElement(StatusEffectHudTile, {
                ActiveStatusEffect = p7
            })
        })
    end

    local v12 = table.create(#v2)

    for v13, v14 in v2 do
        v12[v13] = v10(v14, v13 - 1, v2)
    end

    local t2 = {
        Size = UDim2.new(0.7, 0, 0.06, 0),
        Position = p1.Position or UDim2.new(0.5, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.012, 0)
        })
    }
    local v15 = #t3

    for v16, v17 in v12 do
        t3[v15 + v16] = v17
    end

    return src.createFragment({
        StatusEffectHud = src.createElement(Empty, t2, t3)
    })
end

local v18 = src2.new(src)(v1)

return {
    StatusEffectHudList = v18,
    StatusEffectHudListScreen = function(p9) -- line: 126
        -- upvalues: src (copy), v18 (copy)
        local t4 = {
            ResetOnSpawn = false
        }
        local t5 = {}
        local v19 = #t5
        local t6 = {}

        for v20, v21 in p9 do
            t6[v20] = v21
        end

        t5[v19 + 1] = src.createElement(v18, t6)

        return src.createFragment({
            StatusEffectHudScreen = src.createElement("ScreenGui", t4, t5)
        })
    end
}
