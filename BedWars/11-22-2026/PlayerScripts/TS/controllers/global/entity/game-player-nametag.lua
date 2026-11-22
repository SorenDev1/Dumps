-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local StatefulEntityHpBar = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar").StatefulEntityHpBar
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

local function v1(p1, p2) -- line: 21
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), Maid (copy), src (copy), CollectionService (copy), StatefulEntityHpBar (copy), PlayerEntity (copy), EntityUtil (copy), NametagConfig (copy), getQueueMeta (copy), QueueType (copy), BedwarsKitMeta (copy), GamePlayerUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.EntityInstance.Name)
    local v4, v5 = useState(nil)
    local v6, v7 = useState(false)
    local v8, v9 = useState(false)
    local v10, v11 = useState(nil)
    local v12 = src.createRef()
    local Head = p1.EntityInstance:FindFirstChild("Head")

    if not (if Head == nil then Head else Head:IsA("BasePart")) then
        Head = p1.EntityInstance.PrimaryPart or p1.EntityInstance
    end

    local v13 = if p1.EggCount == nil or p1.EggCount == 0 then 0 else p1.EggCount

    useEffect(function() -- line: 40
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v12 (copy), Head (ref), RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), getQueueMeta (copy), QueueType (copy), BedwarsKitMeta (copy), GamePlayerUtil (copy)
        local v14 = Maid.new()
        local _, v15 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()

        if v15 == QueueType.EGG_HUNT then
            v7(true)
        end

        if v15 == QueueType.SUMMER_WARS then
            v9(true)
            v11(Color3.fromRGB(4, 74, 209))
        end

        local v16 = v12:getValue()

        if v16 then
            CollectionService:AddTag(v16, "EntityNameTag")
            v16.Adornee = Head
            v14:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("NametagStudsOffsetWorldSpace"):Connect(function() -- line: 55
                -- upvalues: v16 (copy), p1 (copy)
                local NametagStudsOffsetWorldSpace = p1.EntityInstance:GetAttribute("NametagStudsOffsetWorldSpace")

                if NametagStudsOffsetWorldSpace then
                    v16.StudsOffsetWorldSpace = NametagStudsOffsetWorldSpace
                end
            end))
        end

        if not DeviceUtil.isHoarceKat() then
            local Team = p1.EntityInstance:GetAttribute("Team")

            KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 66
                -- upvalues: Team (copy), v5 (copy), getQueueMeta (copy)
                local v17

                for v18, v19 in getQueueMeta(p3).teams do
                    local _ = v18 - 1

                    if tonumber(v19.id) == tonumber(Team) == true then
                        v17 = v19
                        break
                    end

                    v17 = nil
                end

                if v17 then
                    v5(v17)
                end
            end)
        end

        v14:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("Team"):Connect(function() -- line: 88
            -- upvalues: p1 (copy), v5 (copy), KnitClient (copy), getQueueMeta (copy)
            local Team = p1.EntityInstance:GetAttribute("Team")

            KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p4) -- line: 91
                -- upvalues: Team (copy), v5 (copy), getQueueMeta (copy)
                local v20

                for v21, v22 in getQueueMeta(p4).teams do
                    local _ = v21 - 1

                    if tonumber(v22.id) == tonumber(Team) == true then
                        v20 = v22
                        break
                    end

                    v20 = nil
                end

                if v20 then
                    v5(v20)
                end
            end)
        end))

        local v23 = EntityUtil:getEntity(p1.EntityInstance)

        if RuntimeLib.instanceof(v23, PlayerEntity) then
            local v24 = v23:getPlayer()
            local v25 = GamePlayerUtil.getGamePlayer(v24)

            v3(v25:getDisplayName())
            v24:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(function(_) -- line: 119
                -- upvalues: v25 (copy), v3 (copy)
                v3(v25:getDisplayName())
            end)
        end

        local KitEntityType = p1.EntityInstance:GetAttribute("KitEntityType")

        if KitEntityType ~= nil then
            v3(BedwarsKitMeta[KitEntityType].name)
        end

        local CustomEntityName = p1.EntityInstance:GetAttribute("CustomEntityName")

        if CustomEntityName ~= "" and CustomEntityName then
            v3(CustomEntityName)
        end

        v14:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("CustomEntityName"):Connect(function() -- line: 132
            -- upvalues: p1 (copy), v3 (copy)
            local CustomEntityName = p1.EntityInstance:GetAttribute("CustomEntityName")

            if CustomEntityName ~= "" and CustomEntityName then
                v3(CustomEntityName)
            end
        end))

        return function() -- line: 138
            -- upvalues: v14 (copy)
            v14:DoCleaning()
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
    local v26 = #t2

    v6 = v6 and src.createFragment({
        EggCount = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            AutoLocalize = false,
            TextXAlignment = "Center",
            Text = if v13 == 1 then "1 EGG" else tostring(v13) .. " EGGS",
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

    if v6 then
        t2[v26 + 1] = v6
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
    local v27 = #t6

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
        t6[v27 + 1] = v4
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

local v28 = src2.new(src)(v1)

return {
    GamePlayerNametag = src3.connect(function(p6, p7) -- line: 240
        -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
        local v29 = EntityUtil:getEntity(p7.EntityInstance)
        local v30 = if RuntimeLib.instanceof(v29, PlayerEntity) then p6.Game.eggCountMap[v29:getPlayer().UserId] else nil
        local t9 = {}

        for v31, v32 in p7 do
            t9[v31] = v32
        end

        t9.EggCount = v30
        t9.LocalPlayerTeam = p6.Game.myTeam

        return t9
    end)(v28)
}
