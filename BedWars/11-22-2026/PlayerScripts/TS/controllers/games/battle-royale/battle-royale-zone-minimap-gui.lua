-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, WatchCollectionTag = out.ColorUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), WatchCollectionTag (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), AfkPlaceUtils (copy), default (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(UDim2.fromScale(0.5, 0.5))
    local v4, v5 = useState(UDim2.fromScale(0.5, 0.5))
    local v6, v7 = useState(UDim2.fromScale(0.5, 0.5))
    local v8, v9 = useState(UDim2.fromScale(0.5, 0.5))
    local v10, v11 = useState(UDim2.fromScale(0.5, 0.5))
    local v12, v13 = useState(0)
    local v14, v15 = useState(false)
    local v16, v17 = useState("")
    local v18, v19 = useState({})
    local v20, v21 = useState({})
    local v22

    useEffect(function() -- line: 29
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (copy), v19 (copy), v21 (copy), v22 (ref), WatchCollectionTag (copy), Players (copy), RunService (copy), Workspace (copy), default (copy)
        local Team = Players.LocalPlayer:GetAttribute("Team")

        if Team ~= nil then
            WatchCollectionTag("TEAM_" .. tostring(Team), function(p3) -- line: 33
                -- upvalues: v18 (copy), v19 (copy), Players (copy)
                if not p3 or p3 == Players.LocalPlayer.Character or table.find(v18, p3) ~= nil then
                    return nil
                end

                v19(function(p4) -- line: 45
                    -- upvalues: p3 (copy)
                    table.insert(p4, p3)

                    return p4
                end)
            end)
        end

        RunService.Heartbeat:Connect(function(_) -- line: 51
            -- upvalues: p1 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v18 (copy), v19 (copy), v21 (copy), v22 (ref), Players (copy), Workspace (copy)
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.Character

                if LocalPlayer ~= nil then
                    LocalPlayer = LocalPlayer.PrimaryPart

                    if LocalPlayer ~= nil then
                        LocalPlayer = LocalPlayer.Position
                    end
                end
            end

            if LocalPlayer then
                v11(v22(LocalPlayer))

                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.CFrame

                    if CurrentCamera ~= nil then
                        CurrentCamera = CurrentCamera.LookVector
                    end
                end

                if CurrentCamera then
                    v13((math.deg((math.atan2(CurrentCamera.X, -CurrentCamera.Z)))))
                end
            end

            local function v25(p6) -- line: 81
                -- upvalues: v19 (copy), v21 (copy), v22 (ref)
                local PrimaryPart

                if p6 ~= nil then
                    PrimaryPart = p6.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                else
                    PrimaryPart = p6
                end

                if not PrimaryPart then
                    v19(function(p7) -- line: 92
                        -- upvalues: p6 (copy)
                        local t1 = {}
                        local n1 = 0

                        for v26, v27 in p7 do
                            local _ = v26 - 1

                            if v27 ~= p6 == true then
                                n1 += 1
                                t1[n1] = v27
                            end
                        end

                        return t1
                    end)

                    return nil
                end

                local v28 = v22(PrimaryPart)
                local PrimaryPart2

                if p6 ~= nil then
                    PrimaryPart2 = p6.PrimaryPart

                    if PrimaryPart2 ~= nil then
                        PrimaryPart2 = PrimaryPart2.CFrame

                        if PrimaryPart2 ~= nil then
                            PrimaryPart2 = PrimaryPart2.LookVector
                        end
                    end
                else
                    PrimaryPart2 = p6
                end

                if not PrimaryPart2 then
                    return nil
                end

                local v31 = math.deg((math.atan2(PrimaryPart2.X, -PrimaryPart2.Z)))

                v21(function(p8) -- line: 131
                    -- upvalues: p6 (copy), v28 (copy), v31 (copy)
                    p8[p6] = {
                        position = v28,
                        rotation = v31
                    }

                    return p8
                end)
            end

            for v32, v33 in v18 do
                v25(v33, v32 - 1, v18)
            end

            if p1.Zone then
                local v35 = math.clamp(p1.Zone.Size.X / p1.WorldSize.X, 0, 1)
                local v37 = math.clamp(p1.Zone.Size.Z / p1.WorldSize.Z, 0, 1)

                v7(UDim2.fromScale(v35, v37))
                v9(v22(p1.Zone.Position))
            end
        end)

        local connection

        default.Client:Get("BattleRoyaleNextZoneFromServer"):Connect(function(p9) -- line: 159
            -- upvalues: connection (ref), p1 (copy), v3 (copy), v5 (copy), v15 (copy), v17 (copy), v22 (ref), RunService (copy), Workspace (copy)
            local v39 = math.clamp(p9.nextZoneSize.X / p1.WorldSize.X, 0, 1)
            local v41 = math.clamp(p9.nextZoneSize.Z / p1.WorldSize.Z, 0, 1)

            v3(UDim2.fromScale(v39, v41))
            v5(v22(p9.nextZonePosition))
            v15(true)

            if connection then
                connection:Disconnect()
            end

            connection = RunService.Heartbeat:Connect(function(_) -- line: 175
                -- upvalues: p9 (copy), connection (ref), v17 (copy), Workspace (copy)
                local v42 = p9.moveWorkspaceTime - Workspace:GetServerTimeNow()
                local v44 = math.floor(v42 / 60)
                local v46 = math.floor(v42 % 60)

                v17(tostring(v44) .. ":" .. (if v46 < 10 then "0" else "") .. tostring(v46))

                if v42 <= 0 then
                    if connection then
                        connection:Disconnect()
                    end

                    v17("Void closing!")
                end
            end)
        end)
    end, {})

    v22 = function(p11) -- line: 192
        -- upvalues: p1 (copy)
        local v50 = p1.CenterWorldPosition + Vector3.new(-p1.WorldSize.X / 2, 0, -p1.WorldSize.Z / 2)
        local v52 = math.clamp((p11.X - v50.X) / p1.WorldSize.X, 0, 1)
        local v54 = math.clamp((p11.Z - v50.Z) / p1.WorldSize.Z, 0, 1)

        return UDim2.fromScale(v52, v54)
    end

    local t2 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t3 = {}
    local _ = #t3

    local function v55(p12) -- line: 208
        -- upvalues: v20 (copy), src (copy), images (copy)
        local v56 = v20[p12]

        if v56 then
            return src.createFragment({
                PartyMemberPositionIndicator = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 150,
                    Position = v56.position,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = Color3.fromRGB(224, 209, 43),
                    Size = UDim2.fromScale(0.2, 0.2)
                }, {
                    PlayerPositionIndicatorImage = src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        ImageTransparency = 0.1,
                        ZIndex = 151,
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = images.ui.maps.map_zone_marker,
                        ImageColor3 = Color3.fromRGB(224, 209, 43),
                        Rotation = v56.rotation
                    })
                })
            })
        end

        return src.createElement("Frame")
    end

    local v57 = table.create(#v18)

    for v58, v59 in v18 do
        v57[v58] = v55(v59, v58 - 1, v18)
    end

    local t4 = {
        BackgroundTransparency = 0.5,
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Size = UDim2.fromOffset(p1.MinimapWidth, p1.MinimapWidth)
    }
    local t5 = {
        src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 0.5,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        ZoneBox1 = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 99,
            Position = v4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            Size = v2,
            Visible = v14
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                Color = Color3.fromRGB(255, 255, 255)
            })
        }),
        ZoneBox2 = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 100,
            Position = v8,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(82, 212, 61),
            Size = v6,
            Visible = v14
        }, {
            src.createElement("UIStroke", {
                Thickness = 1,
                Transparency = 0.1,
                Color = Color3.fromRGB(227, 61, 61)
            })
        }),
        PlayerPositionIndicator = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 155,
            Position = v10,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(87, 209, 64),
            Size = UDim2.fromScale(0.2, 0.2)
        }, {
            PlayerPositionIndicatorImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.1,
                ZIndex = 156,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = images.ui.maps.map_zone_marker,
                ImageColor3 = Color3.fromRGB(87, 209, 64),
                Rotation = v12
            })
        })
    }
    local v60 = #t5

    for v61, v62 in v57 do
        t5[v60 + v61] = v62
    end

    t5[#t5 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        ZIndex = 200,
        Text = v16,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 1.1),
        Size = UDim2.fromScale(1, 0.2),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
        AutomaticSize = Enum.AutomaticSize.X,
        Font = AfkPlaceUtils.Theme.font,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = ColorUtil.WHITE
    })
    t3.Background = src.createElement("Frame", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

return {
    BattleRoyaleZoneMinimapGUI = src2.new(src)(v1)
}
