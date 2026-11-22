-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(_, p2) -- line: 15
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), v1 (copy), src (copy), Players (copy), TweenService (copy), PvPArenaGameState (copy), default (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(nil)
    local v5, v6 = useState(nil)
    local v7, v8 = useState(nil)
    local v9, v10 = useState(nil)
    local v11, v12 = useState(nil)
    local v13, v14 = useState(nil)
    local v15 = src.createRef()
    local v16 = src.createRef()

    useEffect(function() -- line: 26
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), v10 (copy), v12 (copy), v14 (copy), v15 (copy), v16 (copy), DeviceUtil (copy), v1 (copy), Players (copy), TweenService (copy), PvPArenaGameState (copy), default (copy)
        local v17 = v15:getValue()
        local v18 = v16:getValue()

        if not v17 or not v18 then
            return nil
        end

        local v19 = TweenService:Create(v17, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0, 0)
        })
        local v20 = TweenService:Create(v17, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.2, 0)
        })
        local v21 = TweenService:Create(v18, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(1, 0)
        })
        local v22 = TweenService:Create(v18, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.8, 0)
        })

        if DeviceUtil.isHoarceKat() then
            v19:Play()
            v21:Play()
        else
            default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p3) -- line: 45
                -- upvalues: v19 (copy), v20 (copy), v21 (copy), v22 (copy), v4 (copy), v6 (copy), v8 (copy), v10 (copy), v12 (copy), v14 (copy), v1 (copy), Players (copy), PvPArenaGameState (copy)
                if p3.gameState == PvPArenaGameState.INTERMISSION then
                    v20:Play()
                    v22:Play()
                end

                if p3.gameState ~= PvPArenaGameState.IN_PROGRESS or not p3.activeMatchups then
                    return
                end

                local v23
                local activeMatchups = p3.activeMatchups

                local function v24(p4) -- line: 54
                    -- upvalues: v23 (ref), v1 (copy), Players (copy)
                    local v25 = v1.values(p4.teamA.members)
                    local v26 = v1.values(p4.teamB.members)

                    for v27, v28 in v25 do
                        local _ = v27 - 1

                        if Players.LocalPlayer.UserId == v28.userId then
                            v23 = p4
                        end
                    end

                    for v29, v30 in v26 do
                        local _ = v29 - 1

                        if Players.LocalPlayer.UserId == v30.userId then
                            v23 = p4
                        end
                    end
                end

                for v31, v32 in activeMatchups do
                    v24(v32, v31 - 1, activeMatchups)
                end

                if v23 == nil then
                    return
                end

                local v33 = v1.values(v23.teamA.members)
                local v34 = v1.values(v23.teamB.members)

                v4(v23.teamA)
                v6(v23.teamB)

                if v33[1] ~= nil then
                    v8(v33[1].userId)
                end

                if v33[2] ~= nil then
                    v10(v33[2].userId)
                end

                if v34[1] ~= nil then
                    v12(v34[1].userId)
                end

                if v34[2] ~= nil then
                    v14(v34[2].userId)
                end

                v19:Play()
                v21:Play()
            end)
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1.6, 0.35),
        Position = UDim2.fromScale(0.5, 0.65)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        [src.Ref] = v15,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(0.2, 1),
        Position = UDim2.fromScale(0.2, 0),
        BackgroundTransparency = 0
    }

    if v3 ~= nil then
        v3 = v3.color
    end

    t3.BackgroundColor3 = if v3 == nil then Theme.backgroundPrimary else v3
    t3.ZIndex = -2
    t2.PvPArenaMatchup1 = src.createElement("Frame", t3, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 12)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = Theme.backgroundSecondary
        }),
        PlayerCard1 = src.createElement("ImageLabel", {
            BackgroundTransparency = 0.1,
            ZIndex = -1,
            Size = UDim2.fromScale(0.28, 0.28),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.25, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            BackgroundColor3 = ColorUtil.WHITE,
            Image = if v7 ~= 0 and v7 == v7 and v7 then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v7) .. "&w=48&h=48" else nil
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        }),
        PlayerCard2 = src.createElement("ImageLabel", {
            BackgroundTransparency = 0.1,
            ZIndex = -1,
            Size = UDim2.fromScale(0.28, 0.28),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.7, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            BackgroundColor3 = ColorUtil.WHITE,
            Image = if v9 ~= 0 and v9 == v9 and v9 then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v9) .. "&w=48&h=48" else nil
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        })
    })

    local t7 = {
        [src.Ref] = v16,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromScale(0.2, 1),
        Position = UDim2.fromScale(0.8, 0),
        BackgroundTransparency = 0
    }

    if v5 ~= nil then
        v5 = v5.color
    end

    t7.BackgroundColor3 = if v5 == nil then Theme.backgroundPrimary else v5
    t7.ZIndex = -2
    t2.PvPArenaMatchup2 = src.createElement("Frame", t7, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 12)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = Theme.backgroundSecondary
        }),
        PlayerCard3 = src.createElement("ImageLabel", {
            BackgroundTransparency = 0.1,
            ZIndex = -1,
            Size = UDim2.fromScale(0.28, 0.28),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.3, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            BackgroundColor3 = ColorUtil.WHITE,
            Image = if v11 ~= 0 and v11 == v11 and v11 then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v11) .. "&w=48&h=48" else nil
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        }),
        PlayerCard4 = src.createElement("ImageLabel", {
            BackgroundTransparency = 0.1,
            ZIndex = -1,
            Size = UDim2.fromScale(0.28, 0.28),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.75, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            BackgroundColor3 = ColorUtil.WHITE,
            Image = if v13 ~= 0 and v13 == v13 and v13 then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v13) .. "&w=48&h=48" else nil
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        })
    })

    return src.createFragment({
        PvPArenaMatchupArea = src.createElement("Frame", t1, t2)
    })
end

return {
    PvPArenaRoundMatchups = src2.new(src)(v2)
}
