-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local attributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes")
local NpcAnimationAttr, NpcAutoPlaceAttr, NpcCollectionServiceTag, NpcLookAtPlayerAttr = attributes.NpcAnimationAttr, attributes.NpcAutoPlaceAttr, attributes.NpcCollectionServiceTag, attributes.NpcLookAtPlayerAttr
local NpcLookMinDistanceAttr, NpcNameAttr, NpcScale, NpcSecondaryAnimationAttr = attributes.NpcLookMinDistanceAttr, attributes.NpcNameAttr, attributes.NpcScale, attributes.NpcSecondaryAnimationAttr
local NpcVerticalOffset = attributes.NpcVerticalOffset
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v2 = TweenInfo.new(0.085, Enum.EasingStyle.Linear)

local function calculateLookAtAngles(p1, p2) -- line: 25
    local v3 = p2 - p1.Position
    local v5 = -(math.atan(v3.Z / v3.X) + (if v3.X > 0 then 3.141592653589793 else 0)) + 1.5707963267948966
    local Position = p1.Position
    local v6 = (v5 - select(2, (p1 - Position):ToEulerAnglesYXZ()) + 1.5707963267948966) % 6.283185307179586 - 1.5707963267948966

    if math.abs(v6) > 1.7278759594743864 then
        return 0, 3.141592653589793
    end

    local v7 = math.clamp(v6, -1.288052987971815, 1.288052987971815) + 3.141592653589793
    local v10 = math.sqrt(math.pow(v3.X, 2) + math.pow(v3.Z, 2))

    return math.clamp(math.atan(v3.Y / v10) - (p1 - p1.Position):ToEulerAnglesYXZ(), -0.3141592653589793, 0.3141592653589793), v7
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "NpcVisualsComponent"
    end
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4) -- line: 62
    -- upvalues: RuntimeLib (copy), default (copy), Maid (copy), Players (copy), Workspace (copy), NpcAnimationAttr (copy), NpcAutoPlaceAttr (copy), NpcCollectionServiceTag (copy), NpcLookAtPlayerAttr (copy), NpcLookMinDistanceAttr (copy), NpcNameAttr (copy), NpcScale (copy), NpcSecondaryAnimationAttr (copy), NpcVerticalOffset (copy), v1 (copy)
    p3.npcModel = p4
    p3.maid = Maid.new()
    p3.lastUpdate = 0

    local Parent = p4.Parent

    p3.config = v1.new(Parent, {
        NpcNameAttr,
        NpcAutoPlaceAttr,
        NpcAnimationAttr,
        NpcSecondaryAnimationAttr,
        NpcLookAtPlayerAttr,
        NpcLookMinDistanceAttr,
        NpcScale,
        NpcCollectionServiceTag,
        NpcVerticalOffset
    })

    if not Workspace:FindFirstChild("NpcContainer") then
        local Folder = Instance.new("Folder")

        Folder.Name = "NpcContainer"
        Folder.Parent = Workspace
    end

    local v15 = p4:WaitForChild("Humanoid", 5)

    if not (if v15 == nil then v15 else v15:IsA("Humanoid")) then
        default.Warn("NpcVisualsComponent: \"Humanoid\" did not appear under " .. p4:GetFullName())

        return nil
    end

    local v16 = p4.PrimaryPart or p4:WaitForChild("HumanoidRootPart", 5)

    if if v16 == nil then v16 else v16:IsA("BasePart") then
        p3.humanoid = v15
        p3.npcRoot = v16

        local Head = p4:FindFirstChild("Head")

        p3.npcNeck = if Head ~= nil then Head:FindFirstChild("Neck") else Head

        local npcNeck = p3.npcNeck

        p3.originalNeckC0 = if npcNeck ~= nil then npcNeck.C0 else npcNeck

        local NpcAnimation = p3.config.Values.NpcAnimation

        if NpcAnimation ~= "" and NpcAnimation then
            RuntimeLib.Promise.defer(function() -- line: 113
                -- upvalues: p3 (copy)
                p3:applyAnimation()
            end)
        end

        p3:getLocalCharacterRoot()
        Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 118
            -- upvalues: p3 (copy)
            return p3:getLocalCharacterRoot()
        end)

        return
    end

    if p4:IsDescendantOf(Workspace) then
        default.Warn("NpcVisualsComponent: PrimaryPart is not configured for " .. p4:GetFullName())
    end

    return nil
end

self.getLocalCharacterRoot = RuntimeLib.async(function(p5) -- line: 122
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character

    if Character then
        local v18 = Character:WaitForChild("HumanoidRootPart", 5)

        if v18 then
            p5.localCharacterRoot = v18

            return
        end

        if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
            default.Warn("NpcVisualsComponent: \"HumanoidRootPart\" did not appear under " .. Character:GetFullName())
        end
    end

    return nil
end)

function self.applyAnimation(p6) -- line: 137
    -- upvalues: RuntimeLib (copy), make (copy), Workspace (copy)
    local humanoid = p6.humanoid

    if not (humanoid and humanoid:IsDescendantOf(Workspace)) then
        return nil
    end

    local v19 = humanoid:FindFirstChild("Animator") or make("Animator", {
        Parent = humanoid
    })
    local v20 = make("Animation", {
        AnimationId = p6.config.Values.NpcAnimation
    })
    local track = v19:LoadAnimation(v20)
    local NpcSecondaryAnimation = p6.config.Values.NpcSecondaryAnimation

    if NpcSecondaryAnimation ~= "" and NpcSecondaryAnimation then
        local v21 = make("Animation", {
            AnimationId = p6.config.Values.NpcSecondaryAnimation
        })
        local track = v19:LoadAnimation(v21)

        track.Looped = true
        track:Play()
        p6.maid:GiveTask(v21)
    end

    RuntimeLib.Promise.defer(function() -- line: 165
        -- upvalues: humanoid (copy), track (copy)
        while humanoid.Parent ~= nil do
            track:Play()
            track.Stopped:Wait()
            task.wait(3)
        end
    end)
    p6.maid:GiveTask(v20)
end

function self.HeartbeatUpdate(p7) -- line: 174
    -- upvalues: TweenService (copy), PlaceUtil (copy), v2 (copy), calculateLookAtAngles (copy)
    if os.clock() - p7.lastUpdate < 0.1 then
        return nil
    end

    p7.lastUpdate = os.clock()

    if not (p7.npcNeck and p7.originalNeckC0) then
        return nil
    end

    local NpcLookAtPlayer = p7.config.Values.NpcLookAtPlayer

    if NpcLookAtPlayer == nil then
        NpcLookAtPlayer = PlaceUtil.isLobbyServer()
    end

    if not NpcLookAtPlayer or not p7.localCharacterRoot then
        return nil
    end

    local npcRoot = p7.npcRoot

    if not npcRoot then
        return nil
    end

    local Magnitude = (p7.localCharacterRoot.Position - npcRoot.Position).Magnitude
    local NpcLookMinimumDistance = p7.config.Values.NpcLookMinimumDistance
    local v22 = NpcLookMinimumDistance ~= 0 and NpcLookMinimumDistance == NpcLookMinimumDistance and NpcLookMinimumDistance or 16
    local v23 = CFrame.new()

    if Magnitude <= v22 then
        local localCharacterRootPosition = p7.localCharacterRoot.Position
        local v24, v25 = calculateLookAtAngles(npcRoot.CFrame, localCharacterRootPosition)

        v23 = CFrame.new(0, 0, 0) * CFrame.Angles(v24, -3.141592653589793 + v25, 0)
    end

    local t4 = { p7.npcNeck.C0:ToEulerAnglesXYZ() }

    local function v26(p8, p9) -- line: 216
        return p8 + p9
    end

    if #t4 == 0 then
        error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
    end

    local v27 = t4[1]

    for i = 2, #t4 do
        local v28 = t4[i]
        local _ = i - 1

        v27 += v28
    end

    local t5 = { v23:ToEulerAnglesXYZ() }

    local function v29(p10, p11) -- line: 231
        return p10 + p11
    end

    if #t5 == 0 then
        error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
    end

    local v30 = t5[1]

    for i = 2, #t5 do
        local v31 = t5[i]
        local _ = i - 1

        v30 += v31
    end

    if math.abs(v27 - v30) < 1E-06 then
        return nil
    end

    TweenService:Create(p7.npcNeck, v2, {
        C0 = p7.originalNeckC0 * v23
    }):Play()
end

function self.Destroy(p12) -- line: 257
    p12.maid:DoCleaning()
end

self.Tag = "NpcModel"

return self
