-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local OfflinePlayerUtil, AudioManager = out.OfflinePlayerUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local MapCreditsBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "spectate", "map-credits-billboard").MapCreditsBillboard
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network")
local FetchMapDataFuncZap, UpdateMapDataZap = network.FetchMapDataFuncZap, network.UpdateMapDataZap
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v1.CustomMatchRole, v1.CustomMatchRoleAttribute
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta")
local getMapMeta, getMapName, getMapType = v2.getMapMeta, v2.getMapName, v2.getMapType
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto")
local HostPanelToggle, HostPanelToggleValue = v3.HostPanelToggle, v3.HostPanelToggleValue
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "MapController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: default (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MapController"
    p1.denyRegions = {}

    local v6 = Workspace:WaitForChild("MapCFrames", 10)

    if not (v6 and v6:IsA("Folder")) then
        default.Warn("[MapController] Timed out waiting for Workspace.MapCFrames; map CFrames are unavailable")
        p1.mapCFrames = Instance.new("Folder")
        p1.mapCFrames.Name = "MissingMapCFrames"
        p1.mapCFrames:SetAttribute("Setup", true)

        return nil
    end

    p1.mapCFrames = v6
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: BlockEngineClientEvents (copy), AudioManager (copy), KnitClient (copy), FetchMapDataFuncZap (copy), UpdateMapDataZap (copy), getMapMeta (copy), getMapName (copy), getMapType (copy), GameSound (copy), PlaceUtil (copy)
    BlockEngineClientEvents.PlaceBlock:connect(function(p3) -- line: 64
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        local v7 = KnitClient.Controllers.MapController:isInDenyRegion(p3.blockPosition)
        local v8 = KnitClient.Controllers.MapController:isOutOfBounds(p3.blockPosition)

        if not (v7 or v8) then
            return
        end

        AudioManager:playAudio(GameSound.UI_ERROR)
        p3:setCancelled(true)

        return nil
    end)
    UpdateMapDataZap.On(function(p4, p5) -- line: 73
        -- upvalues: p2 (copy)
        if not p5 then
            p2.denyRegions = p4

            return
        end

        for v9, v10 in p4 do
            local _ = v9 - 1
            local denyRegions = p2.denyRegions

            table.insert(denyRegions, v10)

            local _ = #denyRegions
        end
    end)

    if not PlaceUtil.isGameServer() then
        return
    end

    p2.denyRegions = FetchMapDataFuncZap.Call()
    task.spawn(function() -- line: 92
        -- upvalues: p2 (copy), getMapMeta (copy), getMapName (copy), getMapType (copy)
        local v11 = p2:waitForMapName()
        local v12 = getMapMeta(v11)
        local v13 = getMapType(v11)
        local credits

        if v13 then
            if v12 ~= nil then
                credits = v12.credits

                if credits ~= nil then
                    credits = credits[v13]
                end
            else
                credits = v12
            end
        end

        if not credits then
            return
        end

        local v14 = getMapName(v11)

        if v14 == nil then
            v14 = v11
        end

        p2:setupMapCreditsBillboard(credits, v14)
    end)
end

function self.getMapName(_) -- line: 122
    -- upvalues: RunService (copy), Workspace (copy)
    while Workspace:GetAttribute("MapName") == nil do
        Workspace:GetAttributeChangedSignal("MapName"):Wait()
        RunService.Heartbeat:Wait()
    end

    return Workspace:GetAttribute("MapName")
end

function self.waitForMapName(p7) -- line: 129
    -- upvalues: Workspace (copy)
    local v15 = p7:getMapName()

    if v15 ~= "" and v15 then
        return v15
    end

    Workspace:GetAttributeChangedSignal("MapName"):Wait()

    return Workspace:GetAttribute("MapName")
end

self.waitForCFrame = RuntimeLib.async(function(p8, p9) -- line: 137
    -- upvalues: default (copy)
    local v16 = p8:getCFramesFolder():WaitForChild(p9, 5)

    if v16 and v16:IsA("CFrameValue") then
        return v16.Value
    end

    default.Warn("[MapController] Timed out waiting for MapCFrames." .. p9)

    return CFrame.new()
end)
self.getCFrame = RuntimeLib.async(function(p10, p11) -- line: 145
    local v17 = p10:getCFramesFolder():FindFirstChild(p11)

    if v17 ~= nil then
        v17 = v17.Value
    end

    return v17
end)

function self.getCFrameWithoutYield(p12, p13) -- line: 152
    local mapCFrames = p12.mapCFrames

    if mapCFrames ~= nil then
        mapCFrames = mapCFrames:FindFirstChild(p13)
    end

    if mapCFrames ~= nil then
        mapCFrames = mapCFrames.Value
    end

    return mapCFrames
end

function self.getCFramesFolder(p14) -- line: 163
    local Setup = p14.mapCFrames:GetAttribute("Setup")

    if Setup == 0 then
        while p14.mapCFrames.AttributeChanged:Wait() ~= "Setup" do
        end
    elseif Setup ~= Setup or Setup == "" or not Setup then
        while p14.mapCFrames.AttributeChanged:Wait() ~= "Setup" do
        end
    end

    return p14.mapCFrames
end

function self.isInDenyRegion(p15, p16) -- line: 171
    -- upvalues: KnitClient2 (copy), Players (copy)
    if p15:shouldIgnoreBuildRestrictions() then
        return false
    end

    for _, v18 in p15.denyRegions do
        local v19 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v19 ~= nil then
            v19 = v19.id
        end

        local whiteListTeamId = v18.whiteListTeamId

        if whiteListTeamId ~= "" then
            whiteListTeamId = whiteListTeamId and v18.whiteListTeamId == v19
        end

        if whiteListTeamId == "" or not whiteListTeamId then
            if v18.box then
                local v20 = p16 - v18.center

                if math.abs(v20.X) <= v18.radius.X and math.abs(v20.Z) <= v18.radius.X and math.abs(v20.Y) <= v18.radius.Y then
                    return true
                end
            end

            local center = v18.center

            if (p16 * Vector3.new(1, 0, 1) - center * Vector3.new(1, 0, 1)).Magnitude <= v18.radius.X and math.abs(p16.Y - v18.center.Y) <= v18.radius.Y then
                return true
            end
        end
    end

    return false
end

function self.isOutOfBounds(p17, p18) -- line: 210
    if p17:shouldIgnoreBuildRestrictions() then
        return false
    end

    if not (p17.minMapCorner and p17.maxMapCorner) then
        p17:cacheMapBounds()
    end

    return not (not p17.minMapCorner or not p17.maxMapCorner or not (p18.X < p17.minMapCorner.X) and not (p18.X > p17.maxMapCorner.X) and not (p18.Y < p17.minMapCorner.Y) and not (p18.Y > p17.maxMapCorner.Y) and not (p18.Z < p17.minMapCorner.Z) and not (p18.Z > p17.maxMapCorner.Z))
end

function self.shouldIgnoreBuildRestrictions(_) -- line: 225
    -- upvalues: Players (copy), Workspace (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), HostPanelToggle (copy), HostPanelToggleValue (copy)
    local Attribute = Workspace:GetAttribute(HostPanelToggle.IgnoreBuildRestrictedRegions)

    if Attribute == HostPanelToggleValue.ON then
        return true
    end

    if Attribute ~= HostPanelToggleValue.HOST_ONLY then
        return false
    end

    local Attribute2 = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)

    if Attribute2 == CustomMatchRole.HOST then
        return true
    end

    return Attribute2 == CustomMatchRole.COHOST
end

function self.setupMapCreditsBillboard(p20, p21, p22, p23) -- line: 236
    -- upvalues: OfflinePlayerUtil (copy), KnitClient (copy), src2 (copy), MapCreditsBillboard (copy)
    local v22 = KnitClient.Controllers.SpectatePlatformController:getCreditsFolder()

    if v22 ~= nil then
        v22 = v22.Location2
    end

    local function v23(p24) -- line: 244
        return type(p24) == "number"
    end

    local t4 = {}
    local n1 = 0

    for v24, v25 in p21 do
        local _ = v24 - 1

        if type(v25) == "number" == true then
            n1 += 1
            t4[n1] = v25
        end
    end

    local function v26(p25) -- line: 260
        return type(p25) == "string"
    end

    local t5 = {}
    local n2 = 0

    for v27, v28 in p21 do
        local _ = v27 - 1

        if type(v28) == "string" == true then
            n2 += 1
            t5[n2] = v28
        end
    end

    local function v29(p26) -- line: 276
        return {
            displayName = p26
        }
    end

    local v30 = table.create(#t5)

    for v31, v32 in t5 do
        local _ = v31 - 1

        v30[v31] = {
            displayName = v32
        }
    end

    if not (#t4 > 0) then
        p20.mapCreditsBillboard = src2.mount(src2.createElement(MapCreditsBillboard, {
            Image = p23,
            MapName = p22,
            Creators = v30
        }), v22)

        return
    end

    local v33 = OfflinePlayerUtil.getOfflinePlayersByUserIds(t4)
    local v34 = v22

    v33:andThen(function(p27) -- line: 290
        -- upvalues: p20 (copy), p22 (copy), p23 (copy), v30 (copy), v34 (copy), src2 (copy), MapCreditsBillboard (copy)
        if #p27 == 0 then
            return
        end

        local t6 = {
            Image = p23,
            MapName = p22
        }
        local t7 = {}
        local v35 = #t7
        local v36 = #p27

        table.move(p27, 1, v36, v35 + 1, t7)

        local v37 = v35 + v36

        table.move(v30, 1, #v30, v37 + 1, t7)
        t6.Creators = t7
        p20.mapCreditsBillboard = src2.mount(src2.createElement(MapCreditsBillboard, t6), v34)
    end)
end

function self.cacheMapBounds(p28) -- line: 316
    -- upvalues: BlockEngine (copy)
    local v38 = p28:getCFrame("bound_1"):expect()

    if v38 ~= nil then
        v38 = v38.Position
    end

    if v38 == nil then
        local v39 = p28:getCFrame("corner_1"):expect()

        if v39 ~= nil then
            v39 = v39.Position
        end

        v38 = v39
    end

    local v40 = p28:getCFrame("bound_2"):expect()

    if v40 ~= nil then
        v40 = v40.Position
    end

    if v40 == nil then
        local v41 = p28:getCFrame("corner_2"):expect()

        if v41 ~= nil then
            v41 = v41.Position
        end

        v40 = v41
    end

    if v38 and v40 then
        local v42 = BlockEngine:getBlockPosition(v38)
        local v43 = BlockEngine:getBlockPosition(v40)
        local v44 = math.min(v42.X, v43.X)
        local v45 = math.max(v42.X, v43.X)
        local v46 = math.min(v42.Y, v43.Y)
        local v47 = math.max(v42.Y, v43.Y)
        local v48 = math.min(v42.Z, v43.Z)
        local v49 = math.max(v42.Z, v43.Z)

        p28.minMapCorner = Vector3.new(v44, v46, v48)
        p28.maxMapCorner = Vector3.new(v45, v47, v49)
    end
end

KnitClient.CreateController(self.new())

return nil
