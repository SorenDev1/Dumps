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
    local v11 = src.createRef()
    local v12 = src.createRef()

    useEffect(function() -- line: 24
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), v10 (copy), v11 (copy), v12 (copy), DeviceUtil (copy), v1 (copy), Players (copy), TweenService (copy), PvPArenaGameState (copy), default (copy)
        local v13 = v11:getValue()
        local v14 = v12:getValue()

        if not v13 or not v14 then
            return nil
        end

        local v15 = TweenService:Create(v13, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.09, 0)
        })
        local v16 = TweenService:Create(v13, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.2, 0)
        })
        local v17 = TweenService:Create(v14, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.91, 0)
        })
        local v18 = TweenService:Create(v14, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.8, 0)
        })

        if DeviceUtil.isHoarceKat() then
            v15:Play()
            v17:Play()
        else
            default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p3) -- line: 43
                -- upvalues: v15 (copy), v16 (copy), v17 (copy), v18 (copy), v4 (copy), v6 (copy), v8 (copy), v10 (copy), v1 (copy), Players (copy), PvPArenaGameState (copy)
                if p3.gameState == PvPArenaGameState.INTERMISSION then
                    v16:Play()
                    v18:Play()
                end

                if p3.gameState ~= PvPArenaGameState.IN_PROGRESS or not p3.activeMatchups then
                    return
                end

                local v19
                local activeMatchups = p3.activeMatchups

                local function v20(p4) -- line: 52
                    -- upvalues: v19 (ref), v1 (copy), Players (copy)
                    local v21 = v1.values(p4.teamA.members)
                    local v22 = v1.values(p4.teamB.members)

                    for v23, v24 in v21 do
                        local _ = v23 - 1

                        if Players.LocalPlayer.UserId == v24.userId then
                            v19 = p4
                        end
                    end

                    for v25, v26 in v22 do
                        local _ = v25 - 1

                        if Players.LocalPlayer.UserId == v26.userId then
                            v19 = p4
                        end
                    end
                end

                for v27, v28 in activeMatchups do
                    v20(v28, v27 - 1, activeMatchups)
                end

                if v19 == nil then
                    return
                end

                local v29 = v1.values(v19.teamA.members)
                local v30 = v1.values(v19.teamB.members)

                v4(v19.teamA)
                v6(v19.teamB)

                if v29[1] ~= nil then
                    v8(v29[1].userId)
                end

                if v30[1] ~= nil then
                    v10(v30[1].userId)
                end

                v15:Play()
                v17:Play()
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
        [src.Ref] = v11,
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
        })
    })

    local t6 = {
        [src.Ref] = v12,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromScale(0.2, 1),
        Position = UDim2.fromScale(0.8, 0),
        BackgroundTransparency = 0
    }

    if v5 ~= nil then
        v5 = v5.color
    end

    t6.BackgroundColor3 = if v5 == nil then Theme.backgroundPrimary else v5
    t6.ZIndex = -2
    t2.PvPArenaMatchup2 = src.createElement("Frame", t6, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 12)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = Theme.backgroundSecondary
        }),
        PlayerCard2 = src.createElement("ImageLabel", {
            BackgroundTransparency = 0.1,
            ZIndex = -1,
            Size = UDim2.fromScale(0.28, 0.28),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.75, 0.5),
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

    return src.createFragment({
        PvPArenaMatchupAreaSolo = src.createElement("Frame", t1, t2)
    })
end

return {
    PvPArenaRoundMatchupsSolo = src2.new(src)(v2)
}
