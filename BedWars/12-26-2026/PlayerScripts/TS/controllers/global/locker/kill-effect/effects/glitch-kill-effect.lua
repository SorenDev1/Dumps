-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, AudioManager = out.DeviceUtil, out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local OutBack, OutExpo = v1.OutBack, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, RunService, StarterGui = services.Lighting, services.Players, services.RunService, services.StarterGui
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local getSurfaceInfo = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "viewport-portal-magic").getSurfaceInfo
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

local function v2(p1, p2) -- line: 22
    -- upvalues: make (copy), Lighting (copy), Workspace (copy)
    local v3 = make("Camera", {
        FieldOfView = Workspace.CurrentCamera.FieldOfView,
        CFrame = Workspace.CurrentCamera.CFrame
    })
    local v4 = make("ViewportFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(1, 1),
        LightColor = Color3.fromRGB(214, 74, 172),
        LightDirection = Lighting:GetSunDirection(),
        CurrentCamera = v3
    })
    local v5 = make("WorldModel", {
        Parent = v4
    })

    v3.Parent = v4
    p1.Archivable = true

    local clone = p1:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p2)
    clone.Parent = v5

    return {
        viewportFrame = v4,
        clone = clone,
        worldModel = v5,
        camera = v3
    }
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 56
        return "GlitchKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 62
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4) -- line: 66
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p3, p4)
    KillEffect.setPlayDefaultKillEffect(p3, false)
end

function self.onKill(p5, _, p7, p8) -- line: 70
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), AudioManager (copy), OutBack (copy), OutExpo (copy), Maid (copy), make (copy), Players (copy), RunService (copy), StarterGui (copy), Workspace (copy), default (copy), getSurfaceInfo (copy), GameSound (copy), KillEffect (copy), v2 (copy)
    local v8 = Maid.new()
    local v9 = make("Part", {
        Size = Vector3.new(7, 7, 7),
        Rotation = Vector3.new(45, 0, 0),
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Position = p8.Position + Vector3.new(0, 0, 0),
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v9, true)

    local Position, Size = v9.Position, v9.Size
    local t5 = {}

    for _, v10 in Enum.NormalId:GetEnumItems() do
        local v11 = v2(p7, p8)

        t5[v10] = {
            surfaceGui = make("SurfaceGui", {
                ResetOnSpawn = false,
                ClipsDescendants = true,
                Adornee = v9,
                Face = v10,
                SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
                CanvasSize = Vector2.new(800, 800),
                Children = { v11.viewportFrame },
                Parent = if DeviceUtil.isHoarceKat() then StarterGui else Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
            }),
            slice = v11
        }
    end

    KillEffect.hideCharacter(p5, p7)
    AudioManager:playAudio(GameSound.GLITCH_KILL_EFFECT, {
        position = p8.Position
    })
    v8:GiveTask(RunService.Heartbeat:Connect(function() -- line: 110
        -- upvalues: p8 (copy), v9 (copy), Position (copy), t5 (copy), Workspace (copy), getSurfaceInfo (copy)
        local v12 = math.noise(os.clock() * 8) + 0.05
        local v13 = math.noise(0, os.clock() * 18) * 10
        local v14 = math.noise(os.clock() * 18) * 5
        local v15 = math.noise(0, 0, os.clock() * 18) * 5
        local v16 = math.noise(os.clock() * 15) * 0.5
        local v17 = math.noise(0, 0, -os.clock() * 15) * 0.5
        local v18 = math.noise(os.clock() * -15) * 0.5

        v9.Rotation = Vector3.new(25 + v13, v14, v15)
        v9.Position = Position + Vector3.new(v16, v17, v18)

        for _, v21 in t5 do
            local surfaceGui, slice = v21.surfaceGui, v21.slice
            local v22 = getSurfaceInfo(surfaceGui)

            if v22 ~= nil then
                slice.clone:PivotTo(p8 * CFrame.Angles(-math.rad(v13) / 2, -math.rad(v14) / 2, -math.rad(v15) / 2))
                slice.viewportFrame.Ambient = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(170, 85, 255), (math.clamp(0.9 + v12, 0, 1)))

                local Y = Workspace.CurrentCamera.ViewportSize.Y
                local v26 = v22.cf:PointToObjectSpace(Workspace.CurrentCamera.CFrame.Position)
                local v27 = v26.X / v22.size.X
                local v28 = v26.Y / v22.size.Y
                local v29 = math.abs(v27) * 2 + 1
                local v30 = math.abs(v28) * 2 + 1
                local v32 = math.sqrt(v29 * v29 + v30 * v30)
                local v33 = (Workspace.CurrentCamera.CFrame.Position - v22.cf.Position):Dot(v22.cf.LookVector)
                local v35 = math.atan2(v22.size.Y / 2, v33) * 2
                local v37 = math.clamp(math.deg(v35), 1, 120)
                local v40 = v33 / (v22.size.Y / 2 / math.tan(math.rad(v37) / 2))

                if not (v35 > 2.0943951023931953) then
                    v40 = 1
                end

                local v41 = v40 / v32
                local v42 = CFrame.new(0, 0, 0, v41, 0, 0, 0, v41, 0, 0, 0, 1)

                slice.viewportFrame.Position = UDim2.new(slice.viewportFrame.AnchorPoint.X - v27, 0, slice.viewportFrame.AnchorPoint.Y - v28, 0)
                slice.viewportFrame.Size = UDim2.new(v32, 0, v32, 0)
                surfaceGui.CanvasSize = Vector2.new(Y * (v22.size.X / v22.size.Y), Y)
                slice.camera.FieldOfView = v37

                local v43 = CFrame.new(Workspace.CurrentCamera.CFrame.Position)
                local cf = v22.cf
                local cfPosition = v22.cf.Position
                local v44 = CFrame.Angles(0, 3.141592653589793, 0)

                slice.camera.CFrame = v43 * (cf - cfPosition) * v44 * v42
            end
        end
    end))
    task.spawn(function() -- line: 160
        -- upvalues: v9 (copy), Size (copy), OutBack (copy), OutExpo (copy), default (copy)
        task.wait(0.5)
        default(2, OutBack, function(p9) -- line: 162
            -- upvalues: v9 (copy), Size (copy)
            local v45 = math.noise(os.clock() * 15) * 1.5

            v9.Size = Vector3.new((Size.X + v45) * p9, (Size.Y + v45) * p9, Size.Z)
        end, 1, 0.3):Wait()
        task.wait(0.2)
        default(0.2, OutExpo, function(p10) -- line: 167
            -- upvalues: v9 (copy), Size (copy)
            local v48 = math.random() * 3

            v9.Size = Vector3.new((Size.X + v48) * p10, (Size.Y + v48) * p10, Size.Z)
        end, 0.3, 0)
    end)
    v8:GiveTask(function() -- line: 172
        -- upvalues: t5 (copy)
        for _, v51 in t5 do
            v51.surfaceGui:Destroy()
        end
    end)
    v8:GiveTask(v9)
    task.delay(5, function() -- line: 178
        -- upvalues: v8 (copy)
        v8:DoCleaning()
    end)

    return v8
end

return self
