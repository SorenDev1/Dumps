-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, _ = src.KnitClient, src.KnitServer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "title", "ui", "lobby-title").LobbyTitle
local PlayerLobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "title", "ui", "player-lobby-title").PlayerLobbyTitle
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-util").GlobalTeamsUtil
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local NameTagWinStreak = RuntimeLib.import(script, script.Parent, "nametag-winstreak").NameTagWinStreak

local function v1(p1, p2) -- line: 27
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), RunService (copy), LobbyTitle (copy), PlayerLobbyTitle (copy), EntityUtil (copy), NametagConfig (copy), EventUtil (copy), TitleType (copy), PlayerLevelUtil (copy), GamePlayerUtil (copy), RankMeta (copy), PlaceUtil (copy), NameTagWinStreak (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.EntityInstance.Name)
    local v4, v5 = useState(if RunService:IsStudio() then "fast" else "")
    local v6, v7 = useState(0)
    local v8, v9 = useState(0)
    local v10, v11 = useState("")

    useState("")

    local v12, v13 = useState(false)
    local v14 = src2.createRef()
    local v15 = v4 ~= ""
    local v16 = EventUtil.getActiveTeamEvents()

    if #v16 > 0 then
        EventUtil.isEventRunning(v16[1])
    end

    local v17 = EntityUtil:getPlayerFromEntityInstance(p1.EntityInstance)

    useEffect(function() -- line: 107
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v14 (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), EntityUtil (copy), GamePlayerUtil (copy), RankMeta (copy), PlaceUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p1.EntityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v18 = v14:getValue()

        if not v18 then
            return nil
        end

        local v19 = Maid.new()

        CollectionService:AddTag(v18, "EntityNameTag")
        v18.Adornee = p1.EntityInstance.Head
        v19:GiveTask(p1.EntityInstance:GetAttributeChangedSignal("NametagStudsOffsetWorldSpace"):Connect(function() -- line: 121
            -- upvalues: v18 (copy), p1 (copy)
            local NametagStudsOffsetWorldSpace = p1.EntityInstance:GetAttribute("NametagStudsOffsetWorldSpace")

            if NametagStudsOffsetWorldSpace then
                v18.StudsOffsetWorldSpace = NametagStudsOffsetWorldSpace
            end
        end))
        v3((GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getDisplayName()))
        PlayerFromCharacter:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(function(_) -- line: 131
            -- upvalues: PlayerFromCharacter (copy), v3 (copy), GamePlayerUtil (copy)
            v3(GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getDisplayName())
        end)

        if PlaceUtil.isLobbyServer() then
            task.spawn(function() -- line: 137
                -- upvalues: PlayerFromCharacter (copy), v19 (copy), p1 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), GamePlayerUtil (copy), RankMeta (copy)
                if p1.EntityInstance == Players.LocalPlayer.Character then
                    local v22 = KnitClient.Controllers.NametagController:requestNametagData(Players.LocalPlayer)

                    if v22 ~= nil then
                        v22 = v22:andThen(function(p4) -- line: 142
                            -- upvalues: v9 (copy), v11 (copy), RankMeta (copy)
                            if not p4 then
                                return nil
                            end

                            local winstreak = p4.winstreak

                            if winstreak ~= 0 and winstreak == winstreak and winstreak then
                                v9(p4.winstreak)
                            end

                            local rankDivision = p4.rankDivision

                            if rankDivision ~= 0 and rankDivision == rankDivision and rankDivision then
                                v11(RankMeta[p4.rankDivision].image)
                            end
                        end)
                    end

                    v19:GiveTask(function() -- line: 158
                        -- upvalues: v22 (ref)
                        if v22 ~= nil then
                            v22:cancel()
                        end
                    end)
                else
                    KnitClient.Controllers.EntityHoverController:watchEntityMouseHover(function(p5) -- line: 166
                        -- upvalues: v19 (copy), p1 (copy), v9 (copy), v11 (copy), v13 (copy), KnitClient (copy), EntityUtil (copy), RankMeta (copy)
                        if p5:getInstance() ~= p1.EntityInstance then
                            return
                        end

                        local v23 = EntityUtil:getEntity(p1.EntityInstance)

                        if v23 ~= nil then
                            v23 = v23:getPlayer()
                        end

                        if not v23 then
                            return nil
                        end

                        local v24 = KnitClient.Controllers.NametagController:requestNametagData(v23)

                        if v24 ~= nil then
                            v24 = v24:andThen(function(p6) -- line: 180
                                -- upvalues: v9 (copy), v11 (copy), RankMeta (copy)
                                if not p6 then
                                    return nil
                                end

                                local winstreak = p6.winstreak

                                if winstreak ~= 0 and winstreak == winstreak and winstreak then
                                    v9(p6.winstreak)
                                end

                                local rankDivision = p6.rankDivision

                                if rankDivision ~= 0 and rankDivision == rankDivision and rankDivision then
                                    v11(RankMeta[p6.rankDivision].image)
                                end
                            end)
                        end

                        v19:GiveTask(function() -- line: 196
                            -- upvalues: v24 (ref)
                            if v24 ~= nil then
                                v24:cancel()
                            end
                        end)
                        v13(true)
                    end)
                    KnitClient.Controllers.EntityHoverController:watchEntityMouseUnHover(function(_) -- line: 205
                        -- upvalues: v13 (copy)
                        v13(false)
                    end)
                end

                local v25 = GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getClanTag()

                if v25 ~= nil then
                    v5(v25)
                end

                v19:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("ClanTag"):Connect(function(_) -- line: 217
                    -- upvalues: PlayerFromCharacter (copy), v5 (copy), GamePlayerUtil (copy)
                    local v26 = GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getClanTag()

                    if v26 ~= nil then
                        v5(v26)
                    end
                end))
                v7((GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getLevel()))
                v19:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("PlayerLevel"):Connect(function() -- line: 226
                    -- upvalues: PlayerFromCharacter (copy), v7 (copy), GamePlayerUtil (copy)
                    v7((GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getLevel()))
                end))
                v19:GiveTask(PlayerFromCharacter:GetAttributeChangedSignal("StreamerModeDisguise"):Connect(function() -- line: 229
                    -- upvalues: PlayerFromCharacter (copy), v7 (copy), GamePlayerUtil (copy)
                    v7((GamePlayerUtil.getGamePlayer(PlayerFromCharacter):getLevel()))
                end))
            end)
        end

        return function() -- line: 234
            -- upvalues: v19 (copy)
            v19:DoCleaning()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(5, 0.65),
        StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0),
        AlwaysOnTop = true,
        MaxDistance = NametagConfig.BillboardMaxDistanceLobby,
        ResetOnSpawn = false,
        AutoLocalize = false,
        [src2.Ref] = v14
    }
    local t2 = {}
    local v30 = #t2
    local v31 = PlaceUtil.isGameServer() and src2.createFragment({
        TeamIndicator = src2.createElement("ImageLabel", {
            BorderSizePixel = 0,
            Visible = false,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.75, 0.75),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            BackgroundColor3 = Color3.fromRGB(0, 255, 38)
        }, {
            src2.createElement("UICorner", {
                CornerRadius = UDim.new(50, 0)
            })
        })
    })

    if v31 then
        t2[v30 + 1] = v31
    end

    local v32 = #t2

    t2.DisplayNameContainer = src2.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 0.75),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        Stroke = src2.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }),
        src2.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.15, 0.55),
                NumberSequenceKeypoint.new(0.5, 0.55),
                NumberSequenceKeypoint.new(0.85, 0.55),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        DisplayName = src2.createElement("TextLabel", {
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

    local v33 = PlaceUtil.isLobbyServer()

    if v33 then
        local v34 = PlayerLevelUtil.getLevelMeta(v6)

        if v34 ~= nil then
            v34 = v34.gradient
        end

        local v35 = v34 and src2.createElement("UIGradient", {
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
        local v36 = #t7

        if v35 then
            t7[v36 + 1] = v35
        end

        v33 = src2.createFragment({
            PlayerLevel = src2.createElement("TextLabel", t6, t7)
        })
    end

    if v33 then
        t2[v32 + 1] = v33
    end

    local v37 = #t2

    v12 = v12 or DeviceUtil.isHoarceKat() or p1.EntityInstance == Players.LocalPlayer.Character

    if v12 then
        local t8 = {}
        local v38 = #t8
        local v39 = PlaceUtil.isLobbyServer() and v10 ~= "" and src2.createFragment({
            RankDisplay = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 5,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.3),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Image = v10
            })
        })

        if v39 then
            t8[v38 + 1] = v39
        end

        local v40 = #t8
        local v41 = PlaceUtil.isLobbyServer() and v8 > 0 and src2.createElement(NameTagWinStreak, {
            WinStreak = v8,
            Size = UDim2.fromScale(0.1, 0.75),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1.05, 0.6)
        })

        if v41 then
            t8[v40 + 1] = v41
        end

        local v42 = #t8
        local v43 = if DeviceUtil.isHoarceKat() then src2.createElement(LobbyTitle, {
            TitleType = TitleType.FLOW,
            TextLabelProps = {
                AnchorPoint = Vector2.new(0, 0.99),
                Size = UDim2.fromScale(1, 0.6)
            }
        }) else PlaceUtil.isLobbyServer() and v17 and src2.createElement(PlayerLobbyTitle, {
            Player = v17,
            TextLabelProps = {
                AnchorPoint = Vector2.new(0, 0.99),
                Size = UDim2.fromScale(1, 0.6)
            }
        })

        if v43 then
            t8[v42 + 1] = v43
        end

        v12 = src2.createFragment(t8)
    end

    if v12 then
        t2[v37 + 1] = v12
    end

    return src2.createFragment({
        Nametag = src2.createElement("BillboardGui", t1, t2)
    })
end

return {
    NameTag = src3.new(src2)(v1)
}
