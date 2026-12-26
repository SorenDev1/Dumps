-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out")
local Reflect, Flamework = out.Reflect, out.Flamework
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstraintType, DeviceUtil, GameQueryUtil = out2.AudioCategory, out2.ConstraintType, out2.DeviceUtil, out2.GameQueryUtil
local IndicatorTransparencyFunctions, IndicatorUIType, AudioManager, StringUtil = out2.IndicatorTransparencyFunctions, out2.IndicatorUIType, out2.AudioManager, out2.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, TweenService, Workspace = services.ContextActionService, services.Players, services.TweenService, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ping", "ping-type")
local PING_SLOTS, PingType, Pings, getPingFromSlot = v2.PING_SLOTS, v2.PingType, v2.Pings, v2.getPingFromSlot
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PingConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-constants").PingConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local PingGuiObject = RuntimeLib.import(script, script.Parent, "ui", "ping-gui-object").PingGuiObject
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "PingController"
    end
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    p1.lastPing = 0
    p1.touchPingEnabled = false
end

function self.onStart(p2) -- line: 52
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), MatchState (copy), PING_SLOTS (copy), PingType (copy), Pings (copy), getPingFromSlot (copy), default (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        return nil
    end

    local PreloadController = KnitClient.Controllers.PreloadController
    local t4 = {}
    local v5 = v1.values(Pings)

    local function v6(p3) -- line: 60
        return p3.sound
    end

    local t5 = {}
    local n1 = 0

    for v7, v8 in v5 do
        local _ = v7 - 1
        local sound = v8.sound

        if sound ~= nil then
            n1 += 1
            t5[n1] = sound
        end
    end

    t4.sounds = t5

    local v9 = v1.values(Pings)

    local function v10(p4) -- line: 77
        return p4.image
    end

    local v12 = table.create(#v9)

    for v13, v14 in v9 do
        local _ = v13 - 1

        v12[v13] = v14.image
    end

    t4.imageIds = v12
    PreloadController:runPreload(t4)
    default.Client:Get("LocationPinged"):Connect(function(p5) -- line: 88
        -- upvalues: p2 (copy), ClientStore (copy), MatchState (copy)
        local location, pingType, creator = p5.location, p5.pingType, p5.creator

        if ClientStore:getState().Game.matchState == MatchState.PRE then
            return nil
        end

        p2:createIndicator(location, pingType, creator)
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "ping-location",
        action = "Ping",
        boundFunction = function(_, p7, p8) -- boundFunction | line: 100
            -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), src (copy), PING_SLOTS (copy), PingType (copy), getPingFromSlot (copy)
            if p7 ~= Enum.UserInputState.Begin then
                return
            end

            p2:setSelectedSlot(nil)
            p2.pingPosition = p2:getMousePosition()

            local t7 = {}
            local n2 = 1
            local v16 = false

            while true do
                local v17 = n2

                if v16 then
                    n2 += 1
                    v17 = n2
                else
                    v16 = true
                end

                if n2 <= PING_SLOTS then
                    local v18 = getPingFromSlot(n2)

                    t7[n2] = {
                        element = src.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            Image = v18.data.image,
                            ImageColor3 = v18.data.color,
                            Size = UDim2.fromScale(0.9, 0.9)
                        }),
                        title = v18.data.title,
                        onSelect = function() -- onSelect | line: 128
                            -- upvalues: v17 (ref), p2 (copy), KnitClient (copy)
                            p2:setSelectedSlot(v17)
                            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                        end
                    }
                    n2 = v17
                    continue
                end

                break
            end

            local v20 = DeviceUtil.isGamepadControls()
            local RadialWheelController = KnitClient.Controllers.RadialWheelController
            local v21 = v1.values(t7)
            local v22, v23

            if v20 then
                v22 = UDim2.fromScale(0.5, 0.5)
                v23 = UDim2.fromScale(0.6, 0.6)
            else
                local _UDim2 = UDim2
                local v24 = if p8 == nil then p8 else p8.Position.X
                local v25 = if p8 == nil then p8 else p8.Position.Y

                v22 = _UDim2.fromOffset(v24, v25)
            end

            RadialWheelController:openRadialWheel(v21, PING_SLOTS, p8, true, v22, v23, function() -- line: 156
                -- upvalues: p2 (copy), PingType (copy), getPingFromSlot (copy)
                if p2.pingPosition then
                    local pingPosition, selectedSlot = p2.pingPosition, p2.selectedSlot

                    p2:ping(pingPosition, if selectedSlot == 0 then PingType.GENERIC elseif selectedSlot == selectedSlot and selectedSlot then getPingFromSlot(p2.selectedSlot).pingType else PingType.GENERIC)
                end
            end)
        end
    })
end

function self.ping(p9, p10, p11) -- line: 168
    -- upvalues: Players (copy), Workspace (copy), default (copy), PingConstants (copy)
    if Workspace:GetServerTimeNow() - p9.lastPing < PingConstants.PING_COOLDOWN then
        return nil
    end

    p9.lastPing = Workspace:GetServerTimeNow()

    local v26 = p10 + Vector3.new(0, 2, 0)

    p9:createIndicator(v26, p11, Players.LocalPlayer)
    default.Client:Get("Ping"):SendToServer({
        location = v26,
        pingType = p11
    })
end

function self.notificationPing(p12, p13, p14) -- line: 183
    -- upvalues: Players (copy)
    p12:createIndicator(p13 + Vector3.new(0, 2, 0), p14, Players.LocalPlayer, {
        hidePlayerIcon = true
    })
end

function self.enableTouchPing(p15) -- line: 191
    -- upvalues: ContextActionService (copy), PingType (copy), getPingFromSlot (copy)
    p15.touchPingEnabled = true
    ContextActionService:BindAction("touch-ping", function(_, p17, _) -- line: 193
        -- upvalues: p15 (copy), PingType (copy), getPingFromSlot (copy)
        if p17 ~= Enum.UserInputState.Begin then
            return nil
        end

        p15.pingPosition = p15:getMousePosition()

        if p15.pingPosition then
            local pingPosition, selectedSlot = p15.pingPosition, p15.selectedSlot

            p15:ping(pingPosition, if selectedSlot == 0 then PingType.GENERIC elseif selectedSlot == selectedSlot and selectedSlot then getPingFromSlot(p15.selectedSlot).pingType else PingType.GENERIC)
        end

        p15:disableTouchPing()
    end, false, Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch)
end

function self.disableTouchPing(p19) -- line: 207
    -- upvalues: ContextActionService (copy)
    p19.touchPingEnabled = false
    ContextActionService:UnbindAction("touch-ping")
end

function self.setSelectedSlot(p20, p21) -- line: 211
    p20.selectedSlot = p21
end

function self.createIndicator(_, p23, p24, p25, p26) -- line: 214
    -- upvalues: Flamework (copy), AudioCategory (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), AudioManager (copy), StringUtil (copy), Players (copy), TweenService (copy), Pings (copy), PingConstants (copy), GameSound (copy), PingGuiObject (copy)
    local sound = Pings[p24].sound

    if sound == nil then
        sound = GameSound.PING
    end

    AudioManager:playAudio(sound, {
        rollOffMaxDistance = 1500,
        rollOffMinDistance = 1400,
        position = if p25 == Players.LocalPlayer then nil else p23,
        category = AudioCategory.GAMEPLAY
    })

    local function v27(p27, _, _, p30, p31) -- line: 227
        -- upvalues: StringUtil (copy), Players (copy)
        local Container = p30:FindFirstChild("Container")

        if Container ~= nil then
            Container = Container:FindFirstChild("PingCreatorAvatar")
        end

        if Container and p31 then
            Container.Image = Players:GetUserThumbnailAsync(if p31 == nil then p31 else p31.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
        end

        local Container2 = p30:FindFirstChild("Container")

        if Container2 ~= nil then
            Container2 = Container2:FindFirstChild("DistanceTracker")
        end

        if Container2 then
            Container2.Text = "<b>" .. StringUtil.roundNumber(p27 / 3, 0) .. "m</b>"
        end
    end

    local v29 = if p26 == nil then p26 else p26.indicatorLifetime

    if v29 == nil then
        v29 = PingConstants.PING_LIFETIME
    end

    local v30 = IndicatorTransparencyFunctions:fadeOverTime(v29 - 1, 1)
    local v31 = Pings[p24]

    p25 = p25 or Players.LocalPlayer

    local v33 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController")
    local t9 = {
        uiType = IndicatorUIType.Custom
    }
    local t10 = {
        color3 = Color3.new(255, 255, 255)
    }
    local v34 = if p26 == nil then p26 else p26.image

    if v34 == nil then
        v34 = v31.image
    end

    t10.template = PingGuiObject(v34, v31.color, {
        disablePlayerAvatar = if p26 == nil then p26 else p26.hidePlayerIcon
    })

    t10.transparency = function(p32, p33, _) -- line: 289
        -- upvalues: v30 (copy)
        local v35 = v30(p33)

        for v36, descendant in (p32:GetDescendants()) do
            local _ = v36 - 1

            if descendant:IsA("TextLabel") then
                descendant.TextTransparency = v35
            end

            if descendant:IsA("UIStroke") then
                descendant.Transparency = v35
            end

            if descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = v35
            end
        end

        return v35
    end

    t10.distanceRelativeToPlayer = true
    t10.scaleWithAlpha = false
    t10.scaleOnFade = false
    t10.easeOutOnAppoach = false

    t10.onEnterAnimation = function(p35) -- line: 312
        -- upvalues: TweenService (copy)
        local PingIcon = p35:FindFirstChild("PingIcon")

        if PingIcon ~= nil then
            PingIcon = PingIcon:Clone()
        end

        if not PingIcon then
            return nil
        end

        PingIcon.Parent = p35

        local v37 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
            ImageTransparency = 1,
            Size = UDim2.fromScale(1.5, 1.5)
        })

        v37:Play()
        v37.Completed:Connect(function() -- line: 327
            -- upvalues: PingIcon (ref), v37 (copy)
            v37:Destroy()
            PingIcon:Destroy()
        end)
    end

    t9.uiConfig = t10
    t9.creator = if if p26 == nil then p26 else p26.hidePlayerIcon then nil else p25
    t9.attachTo = p23
    t9.constraintType = ConstraintType.Constrained
    t9.onUpdateProperties = v27

    local v38 = v33:addIndicator(t9)
    local _task = task
    local v39 = if p26 == nil then p26 else p26.indicatorLifetime

    if v39 == nil then
        v39 = PingConstants.PING_LIFETIME
    end

    _task.delay(v39 + 2, function() -- line: 352
        -- upvalues: v38 (copy)
        v38:destroy()
    end)

    return v38
end

function self.getMousePosition(_) -- line: 357
    -- upvalues: GameQueryUtil (copy), Players (copy)
    local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local v40 = RaycastParams.new()

    v40.FilterDescendantsInstances = { Character }
    v40.FilterType = Enum.RaycastFilterType.Blacklist

    local v41 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction.Unit * 1000, v40, {
        ignorePart = function(p37) -- ignorePart | line: 367
            return not (not p37:IsA("BasePart") or p37.CanCollide)
        end
    })

    if v41 ~= nil then
        v41 = v41.Position
    end

    return v41
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/ping/ping-controller@PingController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    PingController = self
}
