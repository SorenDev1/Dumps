-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, WatchCollectionTag = out.DeviceUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local GroupMotor, SingleMotor, Spring = src2.GroupMotor, src2.SingleMotor, src2.Spring
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ModelBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "model-skybox", "model-skybox").ModelBillboard
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local MazeRoleName = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "types", "maze").MazeRoleName
local SimpleStateObject = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "simple-state-object").SimpleStateObject
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local IlluminatorTableUi = RuntimeLib.import(script, script.Parent, "illuminator-table-ui").IlluminatorTableUi
local v2 = Color3.fromRGB(153, 255, 128)

Color3.fromRGB(173, 71, 41)

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "IlluminatorRoleController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: Maid (copy), SceneKey (copy), SimpleStateObject (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_MAZE)
    p1.Name = "IlluminatorRoleController"
    p1.maid = Maid.new()
    p1.proximityPrompts = {}
    p1.bigFlashlightActivated = false
    p1.enabledEnemies = {}
    p1.stateObject = SimpleStateObject.new({
        lightOpen = nil
    }, true)
    p1.lastSentFlashlightPosition = -1
end

function self.KnitStart(p2) -- line: 66
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(_) -- line: 69
end

function self.onSceneStart(p4) -- line: 71
    -- upvalues: DeviceUtil (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), GroupMotor (copy), SingleMotor (copy), Spring (copy), default (copy), src3 (copy), scaleModel (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), UserInputService (copy), Workspace (copy), default2 (copy), MazeRoleName (copy), v2 (copy)
    p4.bigFlashlight = ReplicatedStorage.Assets.Effects.BigFlashlight:Clone()
    p4.bigFlashlight.Parent = Workspace

    if p4.bigFlashlight.PrimaryPart then
        p4.bigFlashlight.PrimaryPart.CanQuery = false
    end

    p4.maid:GiveTask(function() -- line: 78
        -- upvalues: p4 (copy)
        local bigFlashlight = p4.bigFlashlight

        if bigFlashlight ~= nil then
            bigFlashlight:Destroy()
        end

        p4.bigFlashlight = nil
    end)
    p4.bigFlashlightPosition = Vector3.new()
    p4.bigFlashlightMotor = GroupMotor.new({
        x = 0,
        y = 0,
        z = 0
    })

    local v5 = p4.bigFlashlightMotor:onStep(function(p5) -- line: 91
        -- upvalues: p4 (copy)
        local x, y, z = p5.x, p5.y, p5.z
        local bigFlashlight = p4.bigFlashlight

        if bigFlashlight ~= nil then
            bigFlashlight:PivotTo(CFrame.new(x, y + 47.5, z))
        end
    end)

    p4.maid:GiveTask(function() -- line: 100
        -- upvalues: p4 (copy)
        local bigFlashlightMotor = p4.bigFlashlightMotor

        if bigFlashlightMotor ~= nil then
            bigFlashlightMotor:destroy()
        end

        p4.bigFlashlightMotor = nil
    end)
    p4.maid:GiveTask(function() -- line: 107
        -- upvalues: v5 (copy)
        v5:disconnect()
    end)

    local t4 = {
        dampingRatio = 0.75,
        frequency = 2
    }

    default2.Client:OnEvent("ReplicateFlashlightPositionToClient", function(p6) -- line: 114
        -- upvalues: p4 (copy), t4 (copy), Spring (copy)
        p4.bigFlashlightPosition = p6

        local bigFlashlightMotor = p4.bigFlashlightMotor

        if bigFlashlightMotor ~= nil then
            bigFlashlightMotor:setGoal({
                x = Spring.new(p6.X, t4),
                y = Spring.new(p6.Y, t4),
                z = Spring.new(p6.Z, t4)
            })
        end
    end)
    default2.Client:WaitFor("SendFlashlightPositionToServer"):andThen(function(p7) -- line: 125
        -- upvalues: p4 (copy)
        p4.sendFlashlightPositionToServer = p7
    end)
    p4.bigFlashlightActivatedMotor = SingleMotor.new(0)

    local v6 = p4.bigFlashlightActivatedMotor:onStep(function(p8) -- line: 129
        -- upvalues: p4 (copy)
        if p4.bigFlashlight then
            p4:animateFlashlight(p8, p4.bigFlashlight, 25)
        end
    end)

    p4.maid:GiveTask(function() -- line: 134
        -- upvalues: p4 (copy), v6 (copy)
        local bigFlashlightActivatedMotor = p4.bigFlashlightActivatedMotor

        if bigFlashlightActivatedMotor ~= nil then
            bigFlashlightActivatedMotor:destroy()
        end

        p4.bigFlashlightActivatedMotor = nil
        v6:disconnect()
    end)
    default2.Client:OnEvent("FlashlightActivated", function(p9) -- line: 142
        -- upvalues: p4 (copy), Spring (copy)
        local bigFlashlightActivatedMotor = p4.bigFlashlightActivatedMotor

        if bigFlashlightActivatedMotor ~= nil then
            bigFlashlightActivatedMotor:setGoal(Spring.new(p9 and 1 or 0, {
                dampingRatio = 0.75,
                frequency = 4
            }))
        end

        p4.bigFlashlightActivated = p9
    end)
    p4.maid:GiveTask(WatchCollectionTag("MazeInteractionPart", function(p10) -- line: 152
        -- upvalues: p4 (copy), KnitClient (copy), KnitClient2 (copy), default (copy), Players (copy)
        if not p10:IsA("BasePart") then
            return
        end

        local v7 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Maze",
            ObjectText = "Open",
            HoldDuration = 1,
            Enabled = false,
            RequiresLineOfSight = false,
            MaxActivationDistance = 8,
            Parent = p10
        })

        table.insert(p4.proximityPrompts, v7)
        v7.Triggered:Connect(function(p11) -- line: 164
            -- upvalues: p4 (copy), KnitClient (copy), default (copy), Players (copy)
            if p11 ~= Players.LocalPlayer then
                return
            end

            default.Debug("Proximity prompt triggered")

            local smallMaze = KnitClient.Controllers.HalloweenMazeSceneController.smallMaze

            if smallMaze ~= nil then
                local Highlight = smallMaze:FindFirstChildWhichIsA("Highlight")

                if Highlight ~= nil then
                    Highlight:Destroy()
                end
            end

            p4:openLightMap()
        end)
    end))
    task.delay(1, function() -- line: 180
        -- upvalues: p4 (copy), WatchCollectionTag (copy), KnitClient2 (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), MazeRoleName (copy)
        p4.maid:GiveTask(WatchCollectionTag("ActiveMazeBoss", function(p12) -- line: 181
            -- upvalues: KnitClient2 (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), MazeRoleName (copy)
            local Model = p12:FindFirstAncestorOfClass("Model")

            if Model and Model == KnitClient2.Controllers.HalloweenMazeSceneController.smallMaze and p12:IsA("BasePart") then
                p12.Transparency = 1

                if Players.LocalPlayer:GetAttribute("MazeRole") == MazeRoleName.ILLUMINATOR then
                    local clone = ReplicatedStorage.Assets.Misc.SkullDeathIndicator:Clone()

                    scaleModel(clone, 0.4)

                    local _CFrame = p12.CFrame
                    local v8 = CFrame.new(0, 0.3, 0)
                    local v9 = CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0)

                    clone:PivotTo(_CFrame * v8 * v9)
                    clone.Parent = Workspace
                end
            end
        end))
    end)

    if Players.LocalPlayer:GetAttribute("MazeRole") == MazeRoleName.ILLUMINATOR then
        for _, v10 in p4.proximityPrompts do
            v10.Enabled = true
        end

        p4.maid:GiveTask(function() -- line: 202
            -- upvalues: p4 (copy)
            for _, v11 in p4.proximityPrompts do
                v11.Enabled = false
            end
        end)
    end

    p4.maid:GiveTask(KnitClient2.Controllers.HalloweenMazeSceneController.roleChanged:Connect(function(p13) -- line: 208
        -- upvalues: p4 (copy), default (copy), MazeRoleName (copy)
        default.Debug("Role changed {role}", p13)

        if p13 == MazeRoleName.ILLUMINATOR then
            for _, v12 in p4.proximityPrompts do
                v12.Enabled = true
            end

            p4.maid:GiveTask(function() -- line: 214
                -- upvalues: p4 (copy)
                for _, v13 in p4.proximityPrompts do
                    v13.Enabled = false
                end
            end)
        end
    end))
    p4.maid:GiveTask(p4.stateObject.changed:Connect(function(p14, p15) -- line: 221
        -- upvalues: p4 (copy), default (copy), src3 (copy), Workspace (copy)
        if p14.lightOpen == p15.lightOpen then
            return
        end

        for _, v14 in p4.proximityPrompts do
            v14.Enabled = p14.lightOpen == nil
        end

        if p14.lightOpen == nil and p15.lightOpen ~= nil then
            default.Debug("destroying flashlight")
            p15.lightOpen.flashlight:Destroy()
            src3.unmount(p15.lightOpen.tree)
            Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom

            for _, v15 in p15.lightOpen.enemyBillboards do
                v15:destroy()
            end

            p15.lightOpen.lightMotor:destroy()
        end
    end))

    local v16 = Vector3.new()

    p4.maid:GiveTask(UserInputService.TouchMoved:Connect(function(p16, p17) -- line: 239
        -- upvalues: v16 (ref)
        if not p17 then
            v16 = p16.Position
        end
    end))
    p4.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 244
        -- upvalues: p4 (copy), CollectionService (copy), Workspace (copy), v2 (copy)
        for _, v17 in p4.enabledEnemies do
            v17:SetAttribute("Visible", false)

            local lightOpen = p4.stateObject:getState().lightOpen

            if lightOpen then
                local v18 = lightOpen.enemyBillboards[v17]

                if v18 then
                    v18.billboardGui.AlwaysOnTop = false
                    v18.viewportFrame.Ambient = v2
                    v18.viewportFrame.ImageTransparency = 0.5
                end
            end
        end

        table.clear(p4.enabledEnemies)

        if p4.bigFlashlightPosition and p4.bigFlashlightActivated then
            local v19 = OverlapParams.new()
            local Tagged = CollectionService:GetTagged("inventory-entity")

            local function v20(p18) -- line: 261
                return if p18:IsA("Model") then p18.PrimaryPart else nil
            end

            local t5 = {}
            local n1 = 0

            for v21, v22 in Tagged do
                local _ = v21 - 1
                local PrimaryPart = if v22:IsA("Model") then v22.PrimaryPart else nil

                if PrimaryPart ~= nil then
                    n1 += 1
                    t5[n1] = PrimaryPart
                end
            end

            v19.FilterDescendantsInstances = t5
            v19.FilterType = Enum.RaycastFilterType.Whitelist

            for _, v23 in (Workspace:GetPartBoundsInRadius(p4.bigFlashlightPosition + Vector3.new(0, 47.5, 0), 25, v19)) do
                if v23:IsA("BasePart") then
                    local Parent = v23.Parent

                    if (if Parent == nil then Parent else Parent:IsA("Model")) and CollectionService:HasTag(Parent, "entity") then
                        Parent:SetAttribute("Visible", true)
                        table.insert(p4.enabledEnemies, Parent)

                        local lightOpen = p4.stateObject:getState().lightOpen

                        if lightOpen then
                            local v24 = lightOpen.enemyBillboards[Parent]

                            if v24 then
                                v24.billboardGui.AlwaysOnTop = true
                                v24.viewportFrame.Ambient = Color3.fromRGB(255, 255, 204)
                                v24.viewportFrame.ImageTransparency = 0
                            end
                        end
                    end
                end
            end
        end
    end))
    p4.maid:GiveTask(function() -- line: 313
        -- upvalues: KnitClient2 (copy), Workspace (copy)
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        Workspace.CurrentCamera.FieldOfView = KnitClient2.Controllers.FovController:getBaseFOV()
    end)
    p4.maid:GiveTask(RunService.Heartbeat:Connect(function(p19) -- line: 317
        -- upvalues: p4 (copy), v16 (ref), DeviceUtil (copy), Spring (copy), UserInputService (copy), Workspace (copy)
        local lightOpen = p4.stateObject:getState().lightOpen

        if not lightOpen then
            p4.gamepadCursor = nil

            return
        end

        lightOpen.lightMotor:setGoal(Spring.new(lightOpen.flashlightActivated and 1 or 0, {
            dampingRatio = 0.75,
            frequency = 4
        }))
        Workspace.CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(lightOpen.motor:getValue().x, lightOpen.motor:getValue().y + 2.5, lightOpen.motor:getValue().z + 1), (Vector3.new(lightOpen.motor:getValue().x, lightOpen.motor:getValue().y, lightOpen.motor:getValue().z)))

        local v28 = if DeviceUtil.isGamepadControls() then p4:moveGamepadCursor(p19) else UserInputService:GetMouseLocation() or Vector2.new(v16.X, v16.Y)
        local v29 = Workspace.CurrentCamera:ViewportPointToRay(v28.X, v28.Y)
        local v30 = RaycastParams.new()

        v30.FilterDescendantsInstances = { lightOpen.lightMapPart }
        v30.FilterType = Enum.RaycastFilterType.Whitelist

        local v31 = Workspace:Raycast(v29.Origin, v29.Direction * 100, v30)

        Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
        Workspace.CurrentCamera.FieldOfView = 60

        if lightOpen.motor:getValue().x == 0 then
            local t6 = {
                dampingRatio = 1,
                frequency = 4
            }

            lightOpen.motor:setGoal({
                x = Spring.new(lightOpen.position.X, t6),
                y = Spring.new(lightOpen.position.Y, t6),
                z = Spring.new(lightOpen.position.Z, t6)
            })
        end

        if if v31 == nil then v31 else v31.Position then
            local v32 = CFrame.new(lightOpen.position):PointToObjectSpace(if v31 == nil then v31 else v31.Position)
            local v35 = math.clamp(v32.X, -lightOpen.size.X / 2, lightOpen.size.X / 2)
            local v38 = math.clamp(v32.Z, -lightOpen.size.Y / 2, lightOpen.size.Y / 2)

            if os.clock() - p4.lastSentFlashlightPosition > 0.05 and p4.sendFlashlightPositionToServer then
                p4.lastSentFlashlightPosition = os.clock()
                p4.sendFlashlightPositionToServer:SendToServer(Vector2.new(v35, v38))
            end

            local position = lightOpen.position
            local v39 = Vector3.new(v35, 0, v38)
            local v40 = CFrame.new(position + v39) * CFrame.new(0, 0.5, 0)
            local t7 = {
                dampingRatio = 1,
                frequency = 0.5
            }

            lightOpen.motor:setGoal({
                x = Spring.new(v40.Position.X, t7),
                y = Spring.new(v40.Position.Y, t7),
                z = Spring.new(v40.Position.Z, t7)
            })
        end
    end))
end

function self.onSceneShutdown(p20) -- line: 383
    p20.maid:DoCleaning()
end

function self.openLightMap(p21) -- line: 386
    -- upvalues: KnitClient2 (copy), GroupMotor (copy), SingleMotor (copy), default (copy), src3 (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ModelBillboard (copy), MazeRoleName (copy), IlluminatorTableUi (copy)
    if p21.stateObject:getState().lightOpen ~= nil then
        default.Debug("Returning because light already open")

        return nil
    end

    local v41 = CollectionService:GetTagged("MazeInteractionPart")[1]

    if v41 and v41:IsA("BasePart") then
        local clone = ReplicatedStorage.Assets.Effects.Flashlight:Clone()

        clone.Parent = Workspace
        default.Debug("Flashlight created")

        local bigMaze = KnitClient2.Controllers.HalloweenMazeSceneController.bigMaze

        if bigMaze then
            default.Debug("Setting up billboards")

            for _, player in Players:GetPlayers() do
                if player:GetAttribute("MazeRole") ~= MazeRoleName.ILLUMINATOR and player.Character then
                    local v42 = ModelBillboard.new(player.Character, v41.Position, bigMaze.PrimaryPart.Position)

                    v42.scale = 1
                    p21.maid:GiveTask(function() -- line: 404
                        -- upvalues: v42 (copy)
                        v42:destroy()
                    end)

                    local n2 = 100

                    player.Character:GetAttributeChangedSignal("Health"):Connect(function() -- line: 408
                        -- upvalues: player (copy), v42 (copy), n2 (ref)
                        local Character = player.Character

                        if Character ~= nil then
                            Character = Character:GetAttribute("Health")
                        end

                        if not (Character < n2) then
                            return
                        end

                        n2 = Character
                        v42.viewportFrame.ImageColor3 = Color3.fromRGB(255, 0, 0)
                        task.delay(0.3, function() -- line: 417
                            -- upvalues: v42 (copy)
                            v42.viewportFrame.ImageColor3 = Color3.fromRGB(255, 255, 255)
                        end)
                    end)
                end
            end

            local v43 = GroupMotor.new({
                x = 56.3,
                y = 52.5,
                z = 59
            })

            v43:onStep(function(p22) -- line: 429
                -- upvalues: clone (copy)
                local x, y, z = p22.x, p22.y, p22.z

                clone:PivotTo(CFrame.new(x, y, z))
            end)

            local v44 = SingleMotor.new(1)

            v44:onStep(function(p23) -- line: 436
                -- upvalues: p21 (copy), clone (copy)
                p21:animateFlashlight(p23, clone, 0.25)
            end)

            local t8 = {}

            p21:toggleFlashlight(true)
            p21.stateObject:set("lightOpen", {
                flashlightActivated = true,
                tree = src3.mount(src3.createElement(IlluminatorTableUi, {
                    clicked = function(p24) -- clicked | line: 484
                        -- upvalues: p21 (copy)
                        p21:toggleFlashlight(p24)
                    end,
                    position = v41.Position,
                    size = Vector2.new(5, 5),
                    whitelistParts = { v41 }
                }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")),
                flashlight = clone,
                motor = v43,
                enemyBillboards = t8,
                position = v41.Position,
                lightMotor = v44,
                size = Vector2.new(5, 5),
                lightMapPart = v41
            })
        end
    end
end

function self.animateFlashlight(_, p26, p27, p28) -- line: 503
    -- upvalues: Linear (copy)
    local v45 = math.clamp(p26, 0, 1)
    local v46 = Linear(math.max(0.5, v45) - 0.5, 0, 1, 0.5)
    local v47 = Vector3.new(p28, p28, p28)
    local v51 = Vector3.new(p28 / 2, p28 / 2, p28 / 2) * v45

    p27.Sphere.Size = v47 + v51
    p27.Floor.SurfaceGui.ImageLabel.ImageTransparency = 1 - v46

    if p27.PrimaryPart then
        p27.PrimaryPart.CanQuery = false
    end

    for _, descendant in p27:GetDescendants() do
        if descendant.Name ~= "Sphere" then
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1 - v46
            elseif descendant:IsA("Beam") then
                descendant.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(Linear(v45, 0.1, 0.7, 1), 0),
                    NumberSequenceKeypoint.new(Linear(v45, 0.21, 0.7, 1), 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            elseif descendant:IsA("PointLight") or descendant:IsA("SpotLight") then
                descendant.Enabled = v45 > 0.7
            end
        end
    end
end

function self.moveGamepadCursor(p29, p30) -- line: 526
    -- upvalues: UserInputService (copy), Workspace (copy)
    local ViewportSize = Workspace.CurrentCamera.ViewportSize
    local v52 = p29.gamepadCursor or ViewportSize / 2
    local v53 = Vector2.zero

    for _, v54 in UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1) do
        if v54.KeyCode == Enum.KeyCode.Thumbstick1 or v54.KeyCode == Enum.KeyCode.Thumbstick2 then
            local v55 = Vector2.new(v54.Position.X, -v54.Position.Y)

            if v55.Magnitude > v53.Magnitude then
                v53 = v55
            end
        end
    end

    if v53.Magnitude < 0.15 then
        p29.gamepadCursor = v52

        return v52
    end

    local v56 = v52 + v53 * ViewportSize * (0.6 * p30)

    p29.gamepadCursor = Vector2.new(math.clamp(v56.X, 0, ViewportSize.X), (math.clamp(v56.Y, 0, ViewportSize.Y)))

    return p29.gamepadCursor
end

function self.toggleFlashlight(p31, p32) -- line: 550
    -- upvalues: v1 (copy), default2 (copy)
    local v58 = p31.stateObject:getState()

    if v58 and v58.lightOpen then
        local v59 = v1.copy(v58.lightOpen)

        v59.flashlightActivated = p32
        p31.stateObject:set("lightOpen", v59)
        default2.Client:Get("ToggleFlashlight"):SendToServer(v59.flashlightActivated)
    end
end

KnitClient.CreateController(self.new())

return nil
