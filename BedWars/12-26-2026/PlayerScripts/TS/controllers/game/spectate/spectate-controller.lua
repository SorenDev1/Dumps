-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService, Workspace = services.Players, services.UserInputService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-util").AbilityUtil
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ALL = 0
t1[0] = "ALL"
self.TEAM = 1
t1[1] = "TEAM"
self.PLAYER = 2
t1[2] = "PLAYER"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "SpectateController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 42
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 46
    -- upvalues: Maid (copy), KnitController (copy), self (copy)
    KnitController.constructor(p1)
    p1.Name = "SpectateController"
    p1.spectatingPlayerMaid = Maid.new()
    p1.spectating = false
    p1.mode = self.TEAM
    p1.modeBeforePlayerLock = self.TEAM
    p1.lockedTeamId = nil
    p1.lockedPlayerId = nil
end

function self2.KnitStart(p2) -- line: 56
    -- upvalues: KnitClient (copy), default (copy), Players (copy), Workspace (copy), v1 (copy), ClientStore (copy), AbilityUtil (copy), OfflinePlayerUtil (copy), default2 (copy), self (copy)
    local CameraPerspectiveController = KnitClient.Controllers.CameraPerspectiveController
    local ReportCameraPerspective = default2.Client:Get("ReportCameraPerspective")
    local v5 = false
    local v6

    local function v7() -- line: 61
        -- upvalues: CameraPerspectiveController (copy), ReportCameraPerspective (copy), v5 (ref), v6 (ref)
        if v5 then
            return nil
        end

        v5 = true
        task.delay(0.25, function() -- line: 66
            -- upvalues: CameraPerspectiveController (copy), ReportCameraPerspective (copy), v5 (ref), v6 (ref)
            v5 = false

            local v8 = CameraPerspectiveController:getCameraPerspective() == 0

            if v8 == v6 then
                return nil
            end

            v6 = v8
            ReportCameraPerspective:SendToServer(v8)
        end)
    end

    CameraPerspectiveController.PerspectiveChanged:Connect(v7)

    if not v5 then
        v5 = true
        task.delay(0.25, function() -- line: 66
            -- upvalues: CameraPerspectiveController (copy), ReportCameraPerspective (copy), v5 (ref), v6 (ref)
            v5 = false

            local v9 = CameraPerspectiveController:getCameraPerspective() == 0

            if v9 == v6 then
                return nil
            end

            v6 = v9
            ReportCameraPerspective:SendToServer(v9)
        end)
    end

    default2.Client:WaitFor("SpectatePlayer"):andThen(function(p3) -- line: 79
        -- upvalues: p2 (copy), v1 (copy), ClientStore (copy), AbilityUtil (copy), OfflinePlayerUtil (copy)
        p3:Connect(function(p4) -- line: 80
            -- upvalues: p2 (copy), v1 (copy), ClientStore (copy), AbilityUtil (copy), OfflinePlayerUtil (copy)
            p2.lockedTeamId = p4.lockToTeamId
            v1:Disable()
            AbilityUtil.disableAllAbilities()

            if p4.target then
                ClientStore:dispatch({
                    type = "GameSetSpectator",
                    spectating = true,
                    spectatingPlayer = OfflinePlayerUtil.getOfflinePlayer(p4.target)
                })
            else
                p2:switchSpectateTargets("next")
            end
        end)
    end)
    default2.Client:WaitFor("StopSpectating"):andThen(function(p5) -- line: 97
        -- upvalues: p2 (copy)
        p5:Connect(function(_) -- line: 98
            -- upvalues: p2 (copy)
            p2:stopSpectatingPlayer()
        end)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 103
        -- upvalues: p2 (copy), Players (copy)
        if Players.LocalPlayer:GetAttribute("Spectator") ~= true then
            p2:stopSpectatingPlayer()
        end
    end)
    ClientStore.changed:connect(function(p7, p8) -- line: 109
        -- upvalues: p2 (copy), OfflinePlayerUtil (copy), self (copy)
        if p7.Game.spectatingPlayer ~= p8.Game.spectatingPlayer then
            if p7.Game.spectatingPlayer then
                if p2.mode == self.PLAYER and p2.lockedPlayerId == nil then
                    p2:setLockedPlayerId(p7.Game.spectatingPlayer.userId)
                end

                local v10 = OfflinePlayerUtil.getPlayer(p7.Game.spectatingPlayer)

                if v10 then
                    p2:hookSpectatedPlayer(v10)
                else
                    p2:handleUnavailableSpectatePlayer(p7.Game.spectatingPlayer.userId)
                end
            else
                p2:stopSpectatingPlayer()
            end
        end

        if p7.Game.spectating ~= p8.Game.spectating and not p7.Game.spectating then
            p2:stopSpectatingPlayer()
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 133
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), ClientStore (copy), OfflinePlayerUtil (copy)
        local v11 = ClientStore:getState()
        local v12, v13, v14

        if not v11.Game.spectating or not v11.Game.spectatingPlayer or v11.Game.spectatingPlayer.userId == Players.LocalPlayer.UserId then
            v14 = true
        else
            v12 = OfflinePlayerUtil.getPlayer(v11.Game.spectatingPlayer)
            v13 = if v12 ~= nil then v12.Character else v12
            v14 = false
        end

        if v14 or v13 ~= p9.entityInstance then
            return
        end

        if p2.lockedPlayerId == v12.UserId then
            return nil
        end

        local BedwarsController = KnitClient.Controllers.BedwarsController
        local Team = v12.Team

        if Team ~= nil then
            Team = Team.Name
        end

        if Team == nil then
            Team = ""
        end

        if not BedwarsController:getTeamBed(Team) then
            p2:switchSpectateTargets("next")
        end
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function(p10) -- line: 161
        -- upvalues: p2 (copy), default (copy), Players (copy), Workspace (copy)
        if p2:isSpectating() then
            return
        end

        local v15 = p10:WaitForChild("Humanoid", 5)

        if not v15 then
            if Players.LocalPlayer.Character == p10 and p10:IsDescendantOf(Workspace) then
                default.Warn("SpectateController: \"Humanoid\" did not appear under " .. p10:GetFullName())
            end

            return nil
        end

        Workspace.CurrentCamera.CameraSubject = v15
    end)
end

function self2.isSpectating(p11) -- line: 175
    return p11.spectating
end

function self2.getSpectateMode(p12) -- line: 178
    return p12.mode
end

function self2.setSpectateMode(p13, p14) -- line: 181
    -- upvalues: ClientStore (copy), self (copy)
    if p14 == self.PLAYER then
        if p13.mode ~= self.PLAYER then
            p13.modeBeforePlayerLock = p13.mode
        end

        p13.mode = p14

        local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

        if spectatingPlayer ~= nil then
            spectatingPlayer = spectatingPlayer.userId
        end

        p13:setLockedPlayerId(spectatingPlayer)

        return nil
    end

    p13.mode = p14
    p13:setLockedPlayerId(nil)
end

function self2.toggleSpectatePlayerLock(p15) -- line: 198
    -- upvalues: ClientStore (copy), self (copy)
    if p15.lockedPlayerId ~= nil then
        p15:releaseSpectatePlayerLock()
    elseif ClientStore:getState().Game.spectatingPlayer then
        p15:setSpectateMode(self.PLAYER)
    end
end

function self2.isObserver(_, p17) -- line: 205
    return p17:GetAttribute("IsObserver") == true
end

function self2.getSpectateTargets(p18) -- line: 208
    -- upvalues: Flamework (copy), Players (copy), ClientStore (copy), GamePlayerUtil (copy), self (copy)
    local Players2 = Players:GetPlayers()

    local function v16(p19) -- line: 211
        -- upvalues: Players (copy)
        return p19 ~= Players.LocalPlayer
    end

    local t7 = {}
    local n1 = 0

    for v17, player in Players2 do
        local _ = v17 - 1

        if player ~= Players.LocalPlayer == true then
            n1 += 1
            t7[n1] = player
        end
    end

    local function v18(p20) -- line: 224
        -- upvalues: GamePlayerUtil (copy)
        return GamePlayerUtil.getGamePlayer(p20):isInGame()
    end

    local t8 = {}
    local n2 = 0

    for v19, v20 in t7 do
        local _ = v19 - 1

        if GamePlayerUtil.getGamePlayer(v20):isInGame() == true then
            n2 += 1
            t8[n2] = v20
        end
    end

    local function v21(p21, p22) -- line: 237
        -- upvalues: Players (copy)
        if p21.Team ~= p22.Team then
            if p21.Team == Players.LocalPlayer.Team then
                return true
            end

            if p22.Team == Players.LocalPlayer.Team then
                return false
            end
        end

        return p21.DisplayName < p22.DisplayName
    end

    table.sort(t8, v21)

    local t9

    if p18.mode == self.TEAM then
        local v22 = Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):getCurrentTicket()

        if v22 then
            local PlayerByUserId = Players:GetPlayerByUserId(v22.reported)

            if PlayerByUserId then
                p18.lockedTeamId = GamePlayerUtil.getGamePlayer(PlayerByUserId):getTeamId()
            end
        end

        local function v23(p23) -- line: 259
            -- upvalues: p18 (copy), ClientStore (copy), GamePlayerUtil (copy)
            local Team = p23.Team

            if Team ~= nil then
                Team = Team.Name
            end

            local myTeam = ClientStore:getState().Game.myTeam

            if myTeam ~= nil then
                myTeam = myTeam.name
            end

            local v24 = Team == myTeam

            if v24 then
                return v24
            end

            return p18.lockedTeamId ~= nil and GamePlayerUtil.getGamePlayer(p23):getTeamId() == p18.lockedTeamId
        end

        local t10 = {}
        local n3 = 0

        for v25, v26 in t8 do
            if v23(v26, v25 - 1, t8) == true then
                n3 += 1
                t10[n3] = v26
            end
        end

        if #t10 ~= 0 then
            return t10
        end

        t9 = t8
    elseif p18.mode == self.PLAYER then
        local lockedPlayerId = p18.lockedPlayerId

        if lockedPlayerId == nil then
            lockedPlayerId = ClientStore:getState().Game.spectatingPlayer

            if lockedPlayerId ~= nil then
                lockedPlayerId = lockedPlayerId.userId
            end
        end

        t9 = {}

        local n4 = 0

        for v27, v28 in t8 do
            local _ = v27 - 1

            if v28.UserId == lockedPlayerId == true then
                n4 += 1
                t9[n4] = v28
            end
        end
    else
        t9 = t8
    end

    return t9
end

function self2.switchSpectateTargets(p24, p25, p26) -- line: 316
    -- upvalues: ClientStore (copy), OfflinePlayerUtil (copy)
    local v29 = p24:getSpectateTargets()
    local v30 = {}
    local n5 = 0

    for v31, v32 in v29 do
        local _ = v31 - 1

        if v32.UserId ~= p26 == true then
            n5 += 1
            v30[n5] = v32
        end
    end

    local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer
    local v33 = if spectatingPlayer then OfflinePlayerUtil.getPlayer(spectatingPlayer) else nil
    local v34 = 0

    if v33 then
        local v35 = (table.find(v30, v33) or 0) - 1

        v34 = if not (v35 > -1) then 0 elseif p25 == "next" then v35 + 1 else v35 - 1
    end

    if v34 < 0 then
        v34 = #v30 - 1
    elseif #v30 <= v34 then
        v34 = 0
    end

    if v30 ~= nil then
        v30 = v30[v34 + 1]
    end

    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = true,
        spectatingPlayer = if v30 then OfflinePlayerUtil.getOfflinePlayer(v30) else nil
    })
end

function self2.hookSpectatedPlayer(p27, p28) -- line: 362
    -- upvalues: Players (copy), UserInputService (copy), Workspace (copy), GamePlayerUtil (copy)
    p27.spectatingPlayerMaid:DoCleaning()

    if GamePlayerUtil.getGamePlayer(p28):isSpectator() then
        p27:handleUnavailableSpectatePlayer(p28.UserId)

        return nil
    end

    p27.spectating = true
    p27.spectatingPlayerMaid:GiveTask(function() -- line: 369
        -- upvalues: p27 (copy)
        p27.spectating = false
    end)
    p27.spectatingPlayerMaid:GiveTask(Players.PlayerRemoving:Connect(function(p29) -- line: 372
        -- upvalues: p27 (copy), p28 (copy)
        if p28 == p29 then
            p27:handleUnavailableSpectatePlayer(p28.UserId)
        end
    end))
    p27.spectatingPlayerMaid:GiveTask(p28:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 377
        -- upvalues: p27 (copy), p28 (copy), GamePlayerUtil (copy)
        if GamePlayerUtil.getGamePlayer(p28):isSpectator() then
            p27:handleUnavailableSpectatePlayer(p28.UserId)
        end
    end))

    if p28.Character then
        p27:setSpectatedCameraSubject(p28, p28.Character)
    end

    p27.spectatingPlayerMaid:GiveTask(p28.CharacterAdded:Connect(function(p30) -- line: 385
        -- upvalues: p27 (copy), p28 (copy)
        p27:setSpectatedCameraSubject(p28, p30)
    end))
    p27.spectatingPlayerMaid:GiveTask(UserInputService.InputBegan:Connect(function(p31, p32) -- line: 388
        -- upvalues: p27 (copy)
        if p32 then
            return nil
        end

        if p31.UserInputState == Enum.UserInputState.Begin then
            if p31.UserInputType == Enum.UserInputType.MouseButton1 or p31.KeyCode == Enum.KeyCode.ButtonR2 then
                p27:switchSpectateTargets("next")
            elseif p31.KeyCode == Enum.KeyCode.ButtonL2 then
                p27:switchSpectateTargets("prev")
            end
        end
    end))

    local Descendants = Workspace:GetDescendants()

    local function v37(p33) -- line: 401
        if p33:IsA("ProximityPrompt") and p33.Enabled then
            p33.Enabled = false
        end
    end

    for v38, v39 in Descendants do
        local _ = v38 - 1

        if v39:IsA("ProximityPrompt") and v39.Enabled then
            v39.Enabled = false
        end
    end

    p27.spectatingPlayerMaid:GiveTask(function() -- line: 409
        -- upvalues: Workspace (copy)
        local Descendants = Workspace:GetDescendants()

        local function v40(p34) -- line: 411
            if p34:IsA("ProximityPrompt") and not p34.Enabled then
                p34.Enabled = true
            end
        end

        for v41, v42 in Descendants do
            local _ = v41 - 1

            if v42:IsA("ProximityPrompt") and not v42.Enabled then
                v42.Enabled = true
            end
        end
    end)
end

function self2.stopSpectatingPlayer(p35) -- line: 421
    -- upvalues: Players (copy), Workspace (copy), v1 (copy), ClientStore (copy)
    v1:Enable()
    p35:releaseSpectatePlayerLock()
    p35.spectatingPlayerMaid:DoCleaning()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Humanoid")
    end

    if Character then
        Workspace.CurrentCamera.CameraSubject = Character
    end

    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = false,
        spectatingPlayer = nil
    })
end

function self2.setLockedPlayerId(p36, p37) -- line: 439
    -- upvalues: ClientStore (copy)
    if p36.lockedPlayerId == p37 then
        return nil
    end

    p36.lockedPlayerId = p37
    ClientStore:dispatch({
        type = "GameSetSome",
        data = {
            spectatingPlayerLocked = p37 ~= nil
        }
    })
end

function self2.releaseSpectatePlayerLock(p38) -- line: 451
    -- upvalues: self (copy)
    if p38.mode == self.PLAYER then
        p38.mode = p38.modeBeforePlayerLock
    end

    p38:setLockedPlayerId(nil)
end

function self2.handleUnavailableSpectatePlayer(p39, p40) -- line: 457
    -- upvalues: ClientStore (copy)
    local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

    if spectatingPlayer ~= nil then
        spectatingPlayer = spectatingPlayer.userId
    end

    if spectatingPlayer ~= p40 then
        return nil
    end

    p39:releaseSpectatePlayerLock()
    p39.spectatingPlayerMaid:DoCleaning()
    p39:switchSpectateTargets("next", p40)
end

function self2.setSpectatedCameraSubject(_, p42, p43) -- line: 469
    -- upvalues: default (copy), Workspace (copy), ClientStore (copy)
    task.spawn(function() -- line: 470
        -- upvalues: p42 (copy), p43 (copy), default (copy), Workspace (copy), ClientStore (copy)
        local v43 = p43:WaitForChild("Humanoid", 5)

        if not (if v43 == nil then v43 else v43:IsA("Humanoid")) then
            if p42.Character == p43 and p43:IsDescendantOf(Workspace) then
                default.Warn("SpectateController: \"Humanoid\" did not appear under " .. p43:GetFullName())
            end

            return nil
        end

        local v44 = p42.Character ~= p43

        if not v44 then
            local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

            if spectatingPlayer ~= nil then
                spectatingPlayer = spectatingPlayer.userId
            end

            v44 = spectatingPlayer ~= p42.UserId
        end

        if v44 then
            return nil
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Custom
            CurrentCamera.CameraSubject = v43
        end
    end)
end

return {
    SpectateMode = self,
    SpectateController = KnitClient.CreateController(self2.new())
}
