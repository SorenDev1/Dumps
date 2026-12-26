-- https://lua.expert

local Action = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Action
local t2 = {
    "KitPrimary",
    "KitSecondary",
    "KitTertiary",
    "ItemPrimary",
    "ItemSecondary",
    "MiscPrimary",
    "MiscSecondary",
    "Recall",
    "Ping",
    "Interact",
    "Inventory",
    "Attack",
    "DropItem",
    "Emote",
    "HotbarSlot1",
    "HotbarSlot2",
    "HotbarSlot3",
    "HotbarSlot4",
    "HotbarSlot5",
    "HotbarSlot6",
    "HotbarSlot7",
    "HotbarSlot8",
    "HotbarSlot9"
}
local t1 = {}

function t1.getInvalidActions(p1) -- line: 14
    -- upvalues: Action (copy), t2 (copy)
    local t3 = {}
    local t4 = {}
    local AbilityActions = Action.AbilityActions

    local function v1(p2) -- line: 19
        -- upvalues: t2 (copy)
        return table.find(t2, p2) ~= nil
    end

    local t5 = {}
    local n1 = 0

    for v2, v3 in AbilityActions do
        local _ = v2 - 1

        if table.find(t2, v3) ~= nil == true then
            n1 += 1
            t5[n1] = v3
        end
    end

    for v4, v5 in t5 do
        local _ = v4 - 1
        local v6 = t4[p1.abilityActions[v5].Name] or {}

        table.insert(v6, v5)
        t4[p1.abilityActions[v5].Name] = v6
    end

    local KeyboardControlActions = Action.KeyboardControlActions

    local function v7(p3) -- line: 46
        -- upvalues: t2 (copy)
        return table.find(t2, p3) ~= nil
    end

    local t6 = {}
    local n2 = 0

    for v8, v9 in KeyboardControlActions do
        local _ = v8 - 1

        if table.find(t2, v9) ~= nil == true then
            n2 += 1
            t6[n2] = v9
        end
    end

    for v10, v11 in t6 do
        local _ = v10 - 1
        local v12 = t4[p1.controlActions[v11].Name] or {}

        table.insert(v12, v11)
        t4[p1.controlActions[v11].Name] = v12
    end

    local function v13(p4) -- line: 72
        -- upvalues: t3 (copy)
        if not (#p4 > 1) then
            return
        end

        local function v14(p5) -- line: 75
            -- upvalues: p4 (copy), t3 (copy)
            local t7 = {
                inputAction = p5
            }
            local t8 = {}
            local n3 = 0

            for v15, v16 in p4 do
                local _ = v15 - 1

                if v16 ~= p5 == true then
                    n3 += 1
                    t8[n3] = v16
                end
            end

            t7.overlappingActions = t8
            table.insert(t3, t7)

            return #t3
        end

        for v17, v18 in p4 do
            v14(v18, v17 - 1, p4)
        end
    end

    for v19, v20 in t4 do
        v13(v20, v19, t4)
    end

    return t3
end

function t1.requiresUniqueAction(p6) -- line: 109
    -- upvalues: t2 (copy)
    return table.find(t2, p6) ~= nil
end

return {
    KeybindValidator = t1
}
