-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {
    [CollectableEntityType.HIDDEN_METAL] = "Metal",
    [CollectableEntityType.STARS] = "Star",
    [CollectableEntityType.ALCHEMIST_INGREDIENTS] = "Ingredient",
    [CollectableEntityType.GHOST] = "Ghost",
    [CollectableEntityType.SHADOW_COIN] = "Shadow coin",
    [CollectableEntityType.SPIRIT_GARDENER_ENERGY] = "Spirit energy",
    [CollectableEntityType.ALCHEMY_CRYSTAL] = "Crystal",
    [CollectableEntityType.JAILOR_SOUL] = "Jailor soul",
    bee = "Bee",
    tree_orb = "Tree orb",
    tome = "Tome",
    battery = "Battery",
    fish_group = "Fish",
    gravestone = "Gravestone",
    wisp = "Wisp",
    grim_soul = "Reaper soul",
    spirit_orb = "Spirit orb"
}
local v1 = Color3.fromRGB(255, 222, 106)

local function v2(p1, p2) -- line: 28
    -- upvalues: src (copy), Workspace (copy), default (copy), t1 (copy), v1 (copy)
    local target = p1.target
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState({})

    useEffect(function() -- line: 33
        -- upvalues: target (copy), v4 (copy), default (copy)
        local v5 = true

        task.spawn(function() -- line: 35
            -- upvalues: v5 (ref), target (copy), v4 (copy), default (copy)
            local GetSpectatorKitResources = default.Client:Get("GetSpectatorKitResources")

            while true do
                if v5 then
                    local v6, v7 = GetSpectatorKitResources:CallServerAsync(target):await()

                    if not v5 then
                        break
                    end

                    v4(v6 and v7 or {})
                    task.wait(1)
                    continue
                end

                return
            end

            return nil
        end)

        return function() -- line: 46
            -- upvalues: v5 (ref)
            v5 = false
        end
    end, { target })

    local function v8(p3) -- line: 50
        -- upvalues: src (copy), t1 (copy), v1 (copy)
        return src.createElement("Part", {
            Size = Vector3.new(1, 1, 1),
            Anchored = true,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            CastShadow = false,
            Transparency = 0.5,
            Position = p3.position,
            Shape = Enum.PartType.Ball,
            Color = v1
        }, {
            src.createElement("BillboardGui", {
                AlwaysOnTop = true,
                StudsOffsetWorldSpace = Vector3.new(0, 1.25, 0),
                Size = UDim2.fromOffset(90, 20)
            }, {
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    Font = "Roboto",
                    TextSize = 14,
                    TextStrokeTransparency = 0.1,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = v1,
                    Text = t1[p3.type]
                })
            })
        })
    end

    local v10 = table.create(#v3)

    for v11, v12 in v3 do
        v10[v11] = v8(v12, v11 - 1, v3)
    end

    local t2 = {}
    local t3 = {}
    local t4 = {
        src.createElement("Highlight", {
            FillTransparency = 0.5,
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
            OutlineColor = v1,
            FillColor = v1
        })
    }
    local v13 = #t4

    table.move(v10, 1, #v10, v13 + 1, t4)
    t2.OverwatchResources = src.createElement("Model", t3, t4)

    local t5 = {
        target = Workspace
    }
    local t6 = {}

    t6[#t6 + 1] = src.createFragment(t2)

    return src.createElement(src.Portal, t5, t6)
end

return {
    KitResourceMarkers = src2.new(src)(v2, {
        componentType = "PureComponent"
    })
}
