-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "title", "ui", "lobby-title").LobbyTitle
local PlayerLobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "title", "ui", "player-lobby-title").PlayerLobbyTitle
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local NameTagWinStreak = RuntimeLib.import(script, script.Parent, "nametag-winstreak").NameTagWinStreak

local function v1(p1, p2) -- line: 22
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Maid (copy), src (copy), CollectionService (copy), Players (copy), RunService (copy), LobbyTitle (copy), PlayerLobbyTitle (copy), EntityUtil (copy), NametagConfig (copy), TitleType (copy), PlayerLevelUtil (copy), GamePlayerUtil (copy), RankMeta (copy), PlaceUtil (copy), NameTagWinStreak (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.EntityInstance.Name)
    local v4, v5 = useState(if RunService:IsStudio() then "fast" else "")
    local v6, v7 = useState(0)
    local v8, v9 = useState(0)
    local v10, v11 = useState("")
    local v12, v13 = useState(false)
    local v14 = src.createRef()
    local v15 = v4 ~= ""
    local v16 = EntityUtil:getPlayerFromEntityInstance(p1.EntityInstance)

    useEffect(function() -- line: 34
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v14 (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), GamePlayerUtil (copy), RankMeta (copy), PlaceUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p1.EntityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v17 = v14:getValue()

        if not v17 then
            return nil
        end

        local v18 = Maid.new()

        CollectionService:AddTag(v17, "EntityNameTag")
        v17.Adornee = p1.EntityInstance.Head
        v18:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("NametagStudsOffsetWorldSpace"):Connect(function() -- line: 48
            -- upvalues: v17 (copy), p1 (copy)
            local NametagStudsOffsetWorldSpace = p1.EntityInstance:GetAttribute("NametagStudsOffsetWorldSpace")

            if NametagStudsOffsetWorldSpace then
                v17.StudsOffsetWorldSpace = NametagStudsOffsetWorldSpace
            end
        end))

        local v19 = GamePlayerUtil.getGamePlayer(PlayerFromCharacter)

        local function v20() -- line: 55
            -- upvalues: v19 (copy), v3 (copy)
            return v3(v19:getDisplayName())
        end

        v3(v19:getDisplayName())
        v18:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(v20))

        if PlaceUtil.isLobbyServer() then
            local v21

            local function v22() -- line: 62
                -- upvalues: PlayerFromCharacter (copy), v21 (ref), v9 (copy), v11 (copy), KnitClient (copy), RankMeta (copy)
                if v21 then
                    return nil
                end

                v21 = KnitClient.Controllers.NametagController:requestNametagData(PlayerFromCharacter):andThen(function(p3) -- line: 67
                    -- upvalues: v21 (ref), v9 (copy), v11 (copy), RankMeta (copy)
                    if not p3 then
                        v21 = nil

                        return nil
                    end

                    local winstreak = p3.winstreak

                    if winstreak ~= 0 and winstreak == winstreak and winstreak then
                        v9(p3.winstreak)
                    end

                    local rankDivision = p3.rankDivision

                    if rankDivision ~= 0 and rankDivision == rankDivision and rankDivision then
                        v11(RankMeta[p3.rankDivision].image)
                    end
                end):catch(function() -- line: 81
                    -- upvalues: v21 (ref)
                    v21 = nil
                end)
            end

            v18:GiveTask(function() -- line: 85
                -- upvalues: v21 (ref)
                local v23 = v21

                if v23 ~= nil then
                    v23 = v23:cancel()
                end

                return v23
            end)

            if PlayerFromCharacter == Players.LocalPlayer then
                v22()
            else
                v18:GiveTask(KnitClient.Controllers.NametagController:watchNametagHover(p1.EntityInstance, function(p4) -- line: 95
                    -- upvalues: v22 (copy), v13 (copy)
                    if p4 then
                        v22()
                    end

                    v13(p4)
                end))
            end

            local function v24() -- line: 102
                -- upvalues: v19 (copy), v5 (copy)
                return v5(v19:getClanTag())
            end

            v5(v19:getClanTag())
            v18:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("ClanTag"):Connect(v24))

            local function v25() -- line: 107
                -- upvalues: v19 (copy), v7 (copy)
                return v7(v19:getLevel())
            end

            v7(v19:getLevel())
            v18:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("PlayerLevel"):Connect(v25))
            v18:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("StreamerModeDisguise"):Connect(v25))
        end

        return function() -- line: 114
            -- upvalues: v18 (copy)
            v18:DoCleaning()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(5, 0.65),
        StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0),
        AlwaysOnTop = true,
        MaxDistance = NametagConfig.BillboardMaxDistanceLobby,
        ResetOnSpawn = false,
        AutoLocalize = false,
        [src.Ref] = v14
    }
    local t2 = {}
    local v26 = #t2
    local v27 = PlaceUtil.isGameServer() and src.createFragment({
        TeamIndicator = src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            Visible = false,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.75, 0.75),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            BackgroundColor3 = Color3.fromRGB(0, 255, 38)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(50, 0)
            })
        })
    })

    if v27 then
        t2[v26 + 1] = v27
    end

    local v28 = #t2

    t2.DisplayNameContainer = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 0.75),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        Stroke = src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.15, 0.55),
                NumberSequenceKeypoint.new(0.5, 0.55),
                NumberSequenceKeypoint.new(0.85, 0.55),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        DisplayName = src.createElement("TextLabel", {
            Font = "Roboto",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            AutoLocalize = false,
            TextYAlignment = "Center",
            LayoutOrder = 3,
            Text = (if not (v15 and PlaceUtil.isLobbyServer()) then "" else "<font color=\"rgb(219,219,219)\">[" .. v4 .. "]</font>") .. " <b>" .. v2 .. "</b>",
            Size = UDim2.new(0.9, 0, 0.9, 0),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    local v29 = PlaceUtil.isLobbyServer()

    if v29 then
        local v30 = PlayerLevelUtil.getLevelMeta(v6)

        if v30 ~= nil then
            v30 = v30.gradient
        end

        local v31 = v30 and src.createElement("UIGradient", {
            Color = PlayerLevelUtil.getLevelMeta(v6).gradient
        })
        local t6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            AutoLocalize = false,
            TextYAlignment = "Center",
            TextStrokeTransparency = 0.7,
            LayoutOrder = 1,
            Text = "(" .. tostring(v6) .. ") ",
            Size = UDim2.fromScale(0.2, 0.65),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(-0.06, 0.5),
            TextColor3 = PlayerLevelUtil.getLevelColor(v6),
            TextXAlignment = Enum.TextXAlignment.Right,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        }
        local t7 = {}
        local v32 = #t7

        if v31 then
            t7[v32 + 1] = v31
        end

        v29 = src.createFragment({
            PlayerLevel = src.createElement("TextLabel", t6, t7)
        })
    end

    if v29 then
        t2[v28 + 1] = v29
    end

    local v33 = #t2

    v12 = v12 or DeviceUtil.isHoarceKat() or p1.EntityInstance == Players.LocalPlayer.Character

    if v12 then
        local t8 = {}
        local v34 = #t8
        local v35 = PlaceUtil.isLobbyServer() and v10 ~= "" and src.createFragment({
            RankDisplay = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 5,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.3),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Image = v10
            })
        })

        if v35 then
            t8[v34 + 1] = v35
        end

        local v36 = #t8
        local v37 = PlaceUtil.isLobbyServer() and v8 > 0 and src.createElement(NameTagWinStreak, {
            WinStreak = v8,
            Size = UDim2.fromScale(0.1, 0.75),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1.05, 0.6)
        })

        if v37 then
            t8[v36 + 1] = v37
        end

        local v38 = #t8
        local v39 = if DeviceUtil.isHoarceKat() then src.createElement(LobbyTitle, {
            TitleType = TitleType.FLOW,
            TextLabelProps = {
                AnchorPoint = Vector2.new(0, 0.99),
                Size = UDim2.fromScale(1, 0.6)
            }
        }) else PlaceUtil.isLobbyServer() and v16 and src.createElement(PlayerLobbyTitle, {
            Player = v16,
            TextLabelProps = {
                AnchorPoint = Vector2.new(0, 0.99),
                Size = UDim2.fromScale(1, 0.6)
            }
        })

        if v39 then
            t8[v38 + 1] = v39
        end

        v12 = src.createFragment(t8)
    end

    if v12 then
        t2[v33 + 1] = v12
    end

    return src.createFragment({
        Nametag = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    NameTag = src2.new(src)(v1)
}
