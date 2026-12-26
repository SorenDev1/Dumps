-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local StatefulEntityHpBar = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar").StatefulEntityHpBar
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

local function v1(p1, p2) -- line: 21
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), Maid (copy), src (copy), CollectionService (copy), StatefulEntityHpBar (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), NametagConfig (copy), getQueueMeta (copy), QueueType (copy), BedwarsKitMeta (copy), GamePlayerUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.EntityInstance.Name)
    local v4, v5 = useState(nil)
    local v6, v7 = useState(nil)
    local v8, v9 = useState(false)
    local v10, v11 = useState(nil)
    local v12 = src.createRef()
    local Head = p1.EntityInstance:FindFirstChild("Head")

    if not (if Head == nil then Head else Head:IsA("BasePart")) then
        Head = p1.EntityInstance.PrimaryPart or p1.EntityInstance
    end

    useEffect(function() -- line: 36
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v12 (copy), Head (ref), RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), CollectionService (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), getQueueMeta (copy), QueueType (copy), BedwarsKitMeta (copy), GamePlayerUtil (copy)
        local v13 = Maid.new()
        local v14 = EntityUtil:getEntity(p1.EntityInstance)
        local v15 = v12:getValue()

        if v15 then
            CollectionService:AddTag(v15, "EntityNameTag")
            v15.Adornee = Head
            v13:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("NametagStudsOffsetWorldSpace"):Connect(function() -- line: 44
                -- upvalues: v15 (copy), p1 (copy)
                local NametagStudsOffsetWorldSpace = p1.EntityInstance:GetAttribute("NametagStudsOffsetWorldSpace")

                if NametagStudsOffsetWorldSpace then
                    v15.StudsOffsetWorldSpace = NametagStudsOffsetWorldSpace
                end
            end))
        end

        if not DeviceUtil.isHoarceKat() then
            local v16 = KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 53
                -- upvalues: v13 (copy), v14 (copy), p1 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), RuntimeLib (copy), ClientStore (copy), PlayerEntity (copy), getQueueMeta (copy), QueueType (copy)
                if p3 == QueueType.EGG_HUNT then
                    local UserId = if RuntimeLib.instanceof(v14, PlayerEntity) then v14:getPlayer().UserId else nil

                    if UserId ~= nil then
                        local v17 = ClientStore:getState().Game.eggCountMap[UserId]

                        if v17 == nil then
                            v17 = 0
                        end

                        local v18 = v17

                        v7(v17)

                        local v19 = ClientStore.changed:connect(function(p4) -- line: 63
                            -- upvalues: UserId (copy), v18 (ref), v7 (copy)
                            local v20 = p4.Game.eggCountMap[UserId]

                            if v20 == nil then
                                v20 = 0
                            end

                            if v20 == v18 then
                                return nil
                            end

                            v18 = v20
                            v7(v20)
                        end)

                        v13:GiveTask(function() -- line: 75
                            -- upvalues: v19 (copy)
                            return v19:disconnect()
                        end)
                    else
                        v7(0)
                    end
                end

                if p3 == QueueType.SUMMER_WARS then
                    v9(true)
                    v11(Color3.fromRGB(4, 74, 209))
                end

                local teams = getQueueMeta(p3).teams

                local function v21() -- line: 87
                    -- upvalues: teams (copy), p1 (copy), v5 (copy)
                    local Team = p1.EntityInstance:GetAttribute("Team")
                    local v22

                    for v23, v24 in teams do
                        local _ = v23 - 1

                        if tonumber(v24.id) == tonumber(Team) == true then
                            v22 = v24
                            break
                        end

                        v22 = nil
                    end

                    v5(v22)
                end

                v21()
                v13:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("Team"):Connect(v21))
            end)

            v13:GiveTask(function() -- line: 107
                -- upvalues: v16 (copy)
                return v16:cancel()
            end)
        end

        if RuntimeLib.instanceof(v14, PlayerEntity) then
            local v25 = v14:getPlayer()
            local v26 = GamePlayerUtil.getGamePlayer(v25)

            local function v27() -- line: 114
                -- upvalues: v26 (copy), v3 (copy)
                return v3(v26:getDisplayName())
            end

            v3(v26:getDisplayName())
            v13:GiveTask(v25:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(v27))
        end

        local KitEntityType = p1.EntityInstance:GetAttribute("KitEntityType")

        if KitEntityType ~= nil then
            v3(BedwarsKitMeta[KitEntityType].name)
        end

        local CustomEntityName = p1.EntityInstance:GetAttribute("CustomEntityName")

        if CustomEntityName ~= "" and CustomEntityName then
            v3(CustomEntityName)
        end

        v13:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("CustomEntityName"):Connect(function() -- line: 129
            -- upvalues: p1 (copy), v3 (copy)
            local CustomEntityName = p1.EntityInstance:GetAttribute("CustomEntityName")

            if CustomEntityName ~= "" and CustomEntityName then
                v3(CustomEntityName)
            end
        end))

        return function() -- line: 135
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end
    end, {})

    local t1 = {
        Adornee = Head,
        Size = UDim2.fromScale(5, 0.65),
        StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0),
        AlwaysOnTop = true,
        MaxDistance = NametagConfig.BillboardMaxDistanceGame,
        ResetOnSpawn = false,
        AutoLocalize = false,
        [src.Ref] = v12
    }
    local t2 = {}
    local v28 = #t2
    local v29 = v6 ~= nil and src.createFragment({
        EggCount = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            AutoLocalize = false,
            TextXAlignment = "Center",
            Text = if v6 == 1 then "1 EGG" else tostring(v6) .. " EGGS",
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, -0.03),
            AnchorPoint = Vector2.new(0.5, 1),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.LuckiestGuy
        }, {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(0, 0, 0)
            })
        })
    })

    if v29 then
        t2[v28 + 1] = v29
    end

    local _ = #t2

    t2.DisplayNameContainer = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.46)
    }, {
        DisplayName = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            AutoLocalize = false,
            TextXAlignment = "Center",
            Text = v2,
            Size = UDim2.fromScale(1, 1),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(0, 0, 0)
            })
        })
    })

    local t5 = {
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromScale(1, 0.5)
    }
    local t6 = {}
    local v30 = #t6

    v4 = v4 and src.createFragment({
        MatchLevelBox = src.createElement("Frame", {
            SizeConstraint = "RelativeYY",
            Size = UDim2.fromScale(1.25, 1.25),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = ColorUtil.hexColor(v4.colorHex),
            BackgroundTransparency = v4 and 0 or 1
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = Color3.fromRGB(0, 0, 0)
            })
        })
    })

    if v4 then
        t6[v30 + 1] = v4
    end

    t6[#t6 + 1] = src.createElement(StatefulEntityHpBar, {
        size = UDim2.fromScale(0.8, 1),
        anchorPoint = Vector2.new(0.5, 0.5),
        position = UDim2.fromScale(0.5, 0.5),
        gameEntity = p1.EntityInstance,
        serverInstance = p1.EntityInstance,
        barColor = v10,
        invertHp = v8,
        AppId = "StatefulEntityHpBar_" .. p1.EntityInstance.Name
    })
    t2.EntityStateInfo = src.createElement(Empty, t5, t6)

    return src.createFragment({
        Nametag = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    GamePlayerNametag = src2.new(src)(v1)
}
