-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

local function v1(p1, p2) -- line: 10
    -- upvalues: KnitClient (copy), src (copy), CollectionService (copy), Players (copy), GamePlayerUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.EntityInstance.Name)
    local v4, v5 = useState(Color3.fromRGB(255, 255, 255))
    local v6 = src.createRef()

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), CollectionService (copy), Players (copy), GamePlayerUtil (copy)
        local v7 = v6:getValue()
        local connection

        if v7 then
            CollectionService:AddTag(v7, "EntityNameTag")
            v7.Adornee = p1.EntityInstance.Head
            connection = p1.EntityInstance:GetAttributeChangedSignal("NametagStudsOffsetWorldSpace"):Connect(function() -- line: 22
                -- upvalues: v7 (copy), p1 (copy)
                local NametagStudsOffsetWorldSpace = p1.EntityInstance:GetAttribute("NametagStudsOffsetWorldSpace")

                if NametagStudsOffsetWorldSpace then
                    v7.StudsOffsetWorldSpace = NametagStudsOffsetWorldSpace
                end
            end)
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p1.EntityInstance)

        if PlayerFromCharacter then
            task.spawn(function() -- line: 31
                -- upvalues: PlayerFromCharacter (copy), v3 (copy), GamePlayerUtil (copy)
                v3(GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getDisplayName())
                PlayerFromCharacter:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(function(_) -- line: 34
                    -- upvalues: PlayerFromCharacter (copy), v3 (copy), GamePlayerUtil (copy)
                    v3(GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getDisplayName())
                end)
            end)
        end

        return function() -- line: 40
            -- upvalues: connection (ref)
            connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 44
        -- upvalues: p1 (copy), v5 (copy), KnitClient (copy)
        local Team = p1.EntityInstance:GetAttribute("Team")

        if Team ~= "" and Team then
            local v9 = KnitClient.Controllers.TeamController:getTeamById(Team)

            if v9 then
                v5(v9.color)
            end
        end

        p1.EntityInstance:GetAttributeChangedSignal("Team"):Connect(function() -- line: 55
            -- upvalues: p1 (copy), v5 (copy), KnitClient (copy)
            local Team = p1.EntityInstance:GetAttribute("Team")

            if Team ~= "" and Team then
                local v10 = KnitClient.Controllers.TeamController:getTeamById(Team)

                if v10 then
                    v5(v10.color)
                end
            end
        end)
    end, {})

    return src.createFragment({
        Nametag = src.createElement("BillboardGui", {
            Size = UDim2.fromScale(5, 0.65),
            StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0),
            AlwaysOnTop = true,
            MaxDistance = 150,
            ResetOnSpawn = false,
            AutoLocalize = false,
            [src.Ref] = v6
        }, {
            DisplayNameContainer = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.8, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                DisplayName = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    AutoLocalize = false,
                    TextYAlignment = "Center",
                    TextXAlignment = "Center",
                    LayoutOrder = 3,
                    Text = v2,
                    Size = UDim2.fromScale(0.8, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = v4,
                    Font = Enum.Font.GothamMedium
                })
            })
        })
    })
end

return {
    OGNameTag = src2.new(src)(v1)
}
