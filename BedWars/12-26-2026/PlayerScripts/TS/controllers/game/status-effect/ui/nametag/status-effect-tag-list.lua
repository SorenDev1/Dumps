-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local StatusEffectTag = RuntimeLib.import(script, script.Parent, "status-effect-tag").StatusEffectTag
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig
local v1

local function v2(p1, p2) -- line: 15
    -- upvalues: Empty (copy), Maid (copy), src (copy), CollectionService (copy), ClientSyncEvents (copy), StatusEffectType (copy), StatusEffectUtil (copy), StatusEffectTag (copy), v1 (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState({})

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v4 (copy), Maid (copy), CollectionService (copy), ClientSyncEvents (copy), StatusEffectType (copy), StatusEffectUtil (copy), v1 (ref)
        local v5 = v1:getValue()
        local v6 = Maid.new()

        if v5 then
            CollectionService:AddTag(v5, "EntityNameTag")
        end

        local function v7() -- line: 25
            -- upvalues: p1 (copy), v4 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
            local v8 = StatusEffectUtil:getAllActive(p1.EntityInstance)

            local function v9(p3) -- line: 27
                -- upvalues: StatusEffectType (copy)
                return p3.statusEffect ~= StatusEffectType.INVISIBILITY
            end

            local t1 = {}
            local n1 = 0

            for v10, v11 in v8 do
                local _ = v10 - 1

                if v11.statusEffect ~= StatusEffectType.INVISIBILITY == true then
                    n1 += 1
                    t1[n1] = v11
                end
            end

            v4(t1)
        end

        v7()
        v6:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 44
            -- upvalues: v7 (copy), p1 (copy)
            if p4.entityInstance == p1.EntityInstance then
                v7()
            end
        end))
        v6:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 49
            -- upvalues: v7 (copy), p1 (copy)
            if p5.entityInstance == p1.EntityInstance then
                v7()
            end
        end))

        return function() -- line: 54
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local v13 = table.create(#v3)

    for v14, v15 in v3 do
        local _ = v14 - 1

        v13[v14] = src.createElement(StatusEffectTag, {
            ActiveStatusEffect = v15,
            EntityInstance = p1.EntityInstance
        })
    end

    local t2 = {
        Size = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v16 = #t3

    for v17, v18 in v13 do
        t3[v16 + v17] = v18
    end

    return src.createFragment({
        StatusEffectTagList = src.createElement(Empty, t2, t3)
    })
end

v1 = src.createRef()

local v19 = src2.new(src)(v2)

return {
    StatusEffectTagListBillboard = function(p6) -- line: 93
        -- upvalues: src (copy), NametagConfig (copy), v1 (ref), v19 (copy)
        local t4 = {
            Size = UDim2.fromScale(6, 1.25),
            StudsOffsetWorldSpace = Vector3.new(0, 2.15, 0),
            AlwaysOnTop = true,
            MaxDistance = NametagConfig.BillboardMaxDistanceGame,
            ResetOnSpawn = false,
            AutoLocalize = false,
            [src.Ref] = v1
        }
        local t5 = {}
        local v20 = #t5
        local t6 = {}

        for v21, v22 in p6 do
            t6[v21] = v22
        end

        t5[v20 + 1] = src.createElement(v19, t6)

        return src.createFragment({
            StatusEffectTagBillboard = src.createElement("BillboardGui", t4, t5)
        })
    end,
    StatusEffectTagList = v19
}
