-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DarkBackground, DeviceUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local SlideIn = out.SlideIn
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local teamBuffMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-meta").teamBuffMeta
local TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-type").TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY
local SnakeShrineUpgradeDescriptions = RuntimeLib.import(script, script.Parent, "snake-shrine-upgrade-descriptions").SnakeShrineUpgradeDescriptions
local SnakeShrineUpgradeFrame = RuntimeLib.import(script, script.Parent, "snake-shrine-upgrade-frame").SnakeShrineUpgradeFrame

local function v1(p1, p2) -- line: 28
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), Linear (copy), Maid (copy), src (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), default (copy), ClientStore (copy), BedwarsAppIds (copy), BedPlatingUtil (copy), teamBuffMeta (copy), TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY (copy), SnakeShrineUpgradeDescriptions (copy), SnakeShrineUpgradeFrame (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = DeviceUtil.isSmallScreen()
    local myTeam = ClientStore:getState().Game.myTeam

    if myTeam ~= nil then
        myTeam = myTeam.id
    end

    local v3, v4 = useState(TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY[1])

    local function v5(p3, p4) -- line: 38
        -- upvalues: BedPlatingUtil (copy)
        if p3 == nil then
            return true
        end

        return p4[p3] == BedPlatingUtil.BedStatus.BED_BROKEN
    end

    local teamBedStatus = ClientStore:getState().Bedwars.teamBedStatus
    local v6, v7 = useState(myTeam == nil or teamBedStatus[myTeam] == BedPlatingUtil.BedStatus.BED_BROKEN)

    local function v8(p5) -- line: 42
        -- upvalues: v4 (copy)
        v4(p5)
    end

    useEffect(function() -- line: 45
        -- upvalues: p1 (copy), myTeam (ref), v7 (copy), Flamework (copy), Linear (copy), Maid (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), default (copy), ClientStore (copy), BedwarsAppIds (copy), BedPlatingUtil (copy)
        local v9 = Maid.new()
        local v10 = true

        v9:GiveTask(function() -- line: 48
            -- upvalues: v10 (ref)
            v10 = false

            return v10
        end)

        if not Players.LocalPlayer then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if if Character == nil then Character else Character.PrimaryPart then
            local SnakeShrineInstancePosition = p1.SnakeShrineInstance.Position
            local v11 = Vector3.new(SnakeShrineInstancePosition.X, Character.PrimaryPart.Position.Y, SnakeShrineInstancePosition.Z)

            Character:PivotTo(CFrame.new(Character.PrimaryPart.Position, v11))

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                local v12 = NumberRange.new(0.5, 14)
                local Magnitude = (CurrentCamera.CFrame.Position - (Character.PrimaryPart.Position + Vector3.new(0, 1.5, 0))).Magnitude

                v9:GiveTask(function() -- line: 73
                    -- upvalues: v12 (copy), Magnitude (copy), Linear (copy), Players (copy), default (copy)
                    Players.LocalPlayer.CameraMinZoomDistance = 6
                    Players.LocalPlayer.CameraMaxZoomDistance = 6
                    task.spawn(function() -- line: 77
                        -- upvalues: v12 (copy), Magnitude (copy), Linear (copy), Players (copy), default (copy)
                        default(0.3, Linear, function(p6) -- line: 78
                            -- upvalues: Magnitude (copy), Players (copy)
                            Players.LocalPlayer.CameraMinZoomDistance = p6 * Magnitude + (1 - p6) * 6
                            Players.LocalPlayer.CameraMaxZoomDistance = p6 * Magnitude + (1 - p6) * 6
                        end):Wait()
                        Players.LocalPlayer.CameraMinZoomDistance = v12.Min
                        Players.LocalPlayer.CameraMaxZoomDistance = v12.Max
                    end)
                end)
                RunService:BindToRenderStep("SnakeShrineCameraPosition", Enum.RenderPriority.Camera.Value + 2, function() -- line: 89
                    -- upvalues: v9 (copy), Character (copy), v11 (copy), CurrentCamera (copy), p1 (copy), UserInputService (copy)
                    if not (Character.PrimaryPart and CurrentCamera.Parent) then
                        return v9:DoCleaning()
                    end

                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default

                    local PrimaryPart = Character.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end

                    local v14 = v11 - PrimaryPart
                    local Unit = v14:Cross((Vector3.new(0, 1, 0))).Unit
                    local PrimaryPartPosition = Character.PrimaryPart.Position
                    local v15 = v14.Unit * 1.5
                    local v16 = Unit * 6
                    local v17 = PrimaryPartPosition - v15 + v16
                    local v18 = Vector3.new(0, p1.SnakeShrineInstance.Position.Y, 0)
                    local v19 = v17 * Vector3.new(1, 0, 1) + (v18 + Vector3.new(0, 4, 0))
                    local SnakeShrineInstancePosition = p1.SnakeShrineInstance.Position

                    CurrentCamera.CFrame = CFrame.new(v19, SnakeShrineInstancePosition + Vector3.new(0, 1, 0))
                end)
                v9:GiveTask(function() -- line: 115
                    -- upvalues: RunService (copy)
                    return RunService:UnbindFromRenderStep("SnakeShrineCameraPosition")
                end)
            end
        end

        local ProximityPrompt = p1.SnakeShrineInstance:FindFirstChildWhichIsA("ProximityPrompt")

        if if ProximityPrompt == nil then ProximityPrompt else ProximityPrompt.Enabled then
            ProximityPrompt.Enabled = false
            v9:GiveTask(function() -- line: 128
                -- upvalues: ProximityPrompt (copy)
                ProximityPrompt.Enabled = true

                return ProximityPrompt.Enabled
            end)
        end

        RunService:BindToRenderStep("SnakeShrineFirstPerson", Enum.RenderPriority.Character.Value + 1, function() -- line: 135
            -- upvalues: Players (copy), UserInputService (copy)
            local Character = Players.LocalPlayer.Character

            if not (if Character == nil then Character else Character.PrimaryPart) then
                return nil
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default

            local Descendants = Character:GetDescendants()

            local function v20(p7) -- line: 146
                if p7:IsA("BasePart") then
                    p7.LocalTransparencyModifier = 0
                end
            end

            for v21, v22 in Descendants do
                local _ = v21 - 1

                if v22:IsA("BasePart") then
                    v22.LocalTransparencyModifier = 0
                end
            end
        end)
        v9:GiveTask(function() -- line: 155
            -- upvalues: RunService (copy)
            return RunService:UnbindFromRenderStep("SnakeShrineFirstPerson")
        end)
        task.delay(0.1, function() -- line: 158
            -- upvalues: v9 (copy), v10 (ref), Character (copy), Flamework (copy), BedwarsAppIds (copy)
            local v23 = Character

            if Character ~= nil then
                v23 = Character:FindFirstChildWhichIsA("Humanoid")
            end

            if v10 and v23 then
                v9:GiveTask(v23:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 165
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.SNAKE_SHRINE)
                end))
            end
        end)
        task.delay(0.1, function() -- line: 170
            -- upvalues: v10 (ref), Character (copy), Flamework (copy), BedwarsAppIds (copy)
            local v24 = Character

            if Character ~= nil then
                v24 = Character.PrimaryPart

                if v24 ~= nil then
                    v24 = v24.Position
                end
            end

            if v24 then
                while true do
                    local v25 = task.wait(0.05)

                    if v25 ~= 0 and v25 == v25 then
                        v25 = v25 and v10
                    end

                    if v25 ~= 0 and v25 == v25 and v25 then
                        local PrimaryPart = Character.PrimaryPart

                        if PrimaryPart ~= nil then
                            PrimaryPart = PrimaryPart.Position
                        end

                        if PrimaryPart then
                            if ((PrimaryPart - v24) * Vector3.new(1, 0.3, 1)).Magnitude > 1 then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.SNAKE_SHRINE)

                                return nil
                            end

                            continue
                        end

                        break
                    end

                    return
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.SNAKE_SHRINE)
            end

            return nil
        end)

        local v26 = ClientStore.changed:connect(function(p8, _) -- line: 207
            -- upvalues: myTeam (ref), v7 (copy), BedPlatingUtil (copy)
            local v27 = myTeam

            if myTeam ~= "" then
                v27 = myTeam and p8.Bedwars.teamBedStatus[myTeam] == BedPlatingUtil.BedStatus.BED_BROKEN
            end

            if v27 ~= "" and v27 then
                v7(true)
            end
        end)

        v9:GiveTask(function() -- line: 216
            -- upvalues: v26 (copy)
            return v26:disconnect()
        end)

        return function() -- line: 219
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 20,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.9,
            AppId = p1.AppId
        })
    }
    local v28 = #t2
    local createElement = src.createElement
    local t3 = {}

    if v2 then
        t3.PaddingLeft = UDim.new(0.05)
        t3.PaddingRight = UDim.new(0.05)
    else
        t3.PaddingLeft = UDim.new(0.15)
        t3.PaddingRight = UDim.new(0.15)
    end

    t3.PaddingTop = UDim.new(0.1)
    t3.PaddingBottom = UDim.new(0.1)

    local t4 = {
        createElement("UIPadding", t3),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
        })
    }
    local v29 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = if v2 then UDim2.fromScale(0.03, 0.4) else UDim2.fromScale(0.2, 0.25),
        Size = UDim2.fromScale(0.2, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            Text = "SELECT A BUFF",
            TextStrokeTransparency = 0,
            LayoutOrder = 0,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(0.8, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            TextColor3 = ColorUtil.WHITE,
            TextSize = v2 and 14 or 18,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v31 = #t7
    local t8 = {}
    local n1 = 0

    for v32, v33 in TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY do
        local _ = v32 - 1

        if (not teamBuffMeta[v33].disableOnBedBreak or not v6) == true then
            n1 += 1
            t8[n1] = v33
        end
    end

    local v35 = table.create(#t8)

    for v36, v37 in t8 do
        local _ = v36 - 1

        v35[v36] = src.createElement(SnakeShrineUpgradeFrame, {
            SelectedBuff = v3,
            TeamBuffType = v37,
            OnClickedBuff = v8
        })
    end

    local t9 = {
        ScrollingFrameProps = {
            LayoutOrder = 1,
            ScrollBarImageTransparency = 0.15,
            Size = UDim2.fromScale(1, 0.9),
            AutomaticCanvasSize = Enum.AutomaticSize.Y
        }
    }
    local t10 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 12)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v38 = #t10

    for v39, v40 in v35 do
        t10[v38 + v39] = v40
    end

    t7[v31 + 1] = src.createElement(AutoCanvasScrollingFrame, t9, t10)
    t4.TeamBuffList = src.createElement("Frame", t5, t7)
    t4[v29 + 1] = src.createElement(SnakeShrineUpgradeDescriptions, {
        SelectedTeamBuff = v3,
        FrameProps = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.4, 0.4)
        }
    })
    t2[v28 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createFragment({
        SnakeShrineApp = src.createElement("ScreenGui", t1, t2)
    })
end

local v41 = src2.new(src)(v1)

return {
    SnakeShrineApp = src3.connect(function(p10, p11) -- line: 350
        local t11 = {}

        for v42, v43 in p11 do
            t11[v42] = v43
        end

        t11.ObservedInventory = p10.Inventory.observedInventory

        return t11
    end)(v41)
}
