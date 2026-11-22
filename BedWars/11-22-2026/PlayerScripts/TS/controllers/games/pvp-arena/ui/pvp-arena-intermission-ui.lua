-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaIntermissionHealthHolder = RuntimeLib.import(script, script.Parent, "pvp-arena-intermission-health-holder").PvPArenaIntermissionHealthHolder

local function v2(_, p2) -- line: 16
    -- upvalues: DeviceUtil (copy), v1 (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), PvPArenaGameState (copy), default (copy), Theme (copy), PvPArenaIntermissionHealthHolder (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5, v6 = useState(false)

    useEffect(function() -- line: 22
        -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy), DeviceUtil (copy), v1 (copy), Maid (copy), Players (copy), TweenService (copy), PvPArenaGameState (copy), default (copy)
        local v7 = v3:getValue()
        local v8 = v4:getValue()

        if not v7 or not v8 then
            return nil
        end

        local v9 = Maid.new()
        local v10 = TweenService:Create(v7, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(1, 0.5)
        })
        local v11 = TweenService:Create(v7, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(1.03, 0.5)
        })
        local v12 = TweenService:Create(v8, TweenInfo.new(2.4000000000000004, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(1, 0.5)
        })
        local v13 = TweenService:Create(v8, TweenInfo.new(2.4000000000000004, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(1.3, 0.5)
        })

        v10:Play()
        v9:GiveTask(v10.Completed:Connect(function() -- line: 43
            -- upvalues: v12 (copy)
            v12:Play()
        end))
        v9:GiveTask(v13.Completed:Connect(function() -- line: 46
            -- upvalues: v11 (copy)
            v11:Play()
        end))

        if DeviceUtil.isHoarceKat() then
            v10:Play()
            v6(true)
        else
            v9:GiveTask(default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p3) -- line: 55
                -- upvalues: v10 (copy), v13 (copy), v5 (copy), v6 (copy), v1 (copy), Players (copy), PvPArenaGameState (copy)
                local activeMatchups = p3.activeMatchups

                if activeMatchups ~= nil then
                    local function v14(p4) -- line: 58
                        -- upvalues: v1 (copy), Players (copy)
                        local t1 = {}
                        local v15 = #t1
                        local v16 = v1.values(p4.teamA.members)
                        local v17 = #v16

                        table.move(v16, 1, v17, v15 + 1, t1)

                        local v18 = v15 + v17
                        local v19 = v1.values(p4.teamB.members)

                        table.move(v19, 1, #v19, v18 + 1, t1)

                        local function v20(p5) -- line: 67
                            -- upvalues: Players (copy)
                            return p5.userId == Players.LocalPlayer.UserId
                        end

                        local v21

                        for v22, v23 in t1 do
                            local _ = v22 - 1

                            if v23.userId == Players.LocalPlayer.UserId == true then
                                v21 = v23
                                break
                            end

                            v21 = nil
                        end

                        return v21 ~= nil
                    end

                    local v24

                    for v25, v26 in activeMatchups do
                        if v14(v26, v25 - 1, activeMatchups) == true then
                            v24 = v26
                            break
                        end
                    end

                    activeMatchups = v24
                end

                if p3.gameState == PvPArenaGameState.INTERMISSION and not v5 then
                    v10:Play()
                    v6(true)
                end

                if p3.gameState == PvPArenaGameState.IN_PROGRESS and activeMatchups then
                    v13:Play()
                    v6(false)
                end
            end))
            v9:GiveTask(default.Client:Get("PvPArenaMatchupCompleted"):Connect(function(p6) -- line: 102
                -- upvalues: v10 (copy), v5 (copy), v6 (copy), Players (copy)
                local winningTeamMembers = p6.winningTeamMembers
                local LocalPlayer = Players.LocalPlayer
                local v27 = table.find(winningTeamMembers, LocalPlayer) ~= nil

                if not v27 then
                    local losingTeamMembers = p6.losingTeamMembers
                    local LocalPlayer = Players.LocalPlayer

                    v27 = table.find(losingTeamMembers, LocalPlayer) ~= nil or p6.roundEnded
                end

                if v27 and not v5 then
                    v10:Play()
                    v6(true)
                end
            end))
        end
    end, {})

    return src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        DisplayOrder = 900,
        ScreenInsets = Enum.ScreenInsets.None
    }, {
        IntermissionBackground = src.createElement("Frame", {
            [src.Ref] = v3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(1.03, 0.5),
            Size = UDim2.fromScale(0.04, 0.9),
            BackgroundTransparency = 0,
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 30)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        }),
        PlayerHealthArea = src.createElement("Frame", {
            [src.Ref] = v4,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1.3, 0.5),
            Size = UDim2.fromScale(0.09, 0.9),
            BackgroundTransparency = 1,
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement(PvPArenaIntermissionHealthHolder, {
                AppId = "PvPArenaIntermissionHealthHolder"
            })
        })
    })
end

local v28 = src2.new(src)(v2)

return {
    PvPArenaIntermissionUI = src3.connect(function(_, p8) -- line: 160
        local t2 = {}

        for v29, v30 in p8 do
            t2[v29] = v30
        end

        return t2
    end)(v28)
}
