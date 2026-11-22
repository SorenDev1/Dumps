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
    default2.Client:WaitFor("SpectatePlayer"):andThen(function(p3) -- line: 58
        -- upvalues: p2 (copy), v1 (copy), ClientStore (copy), AbilityUtil (copy), OfflinePlayerUtil (copy)
        p3:Connect(function(p4) -- line: 59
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
    default2.Client:WaitFor("StopSpectating"):andThen(function(p5) -- line: 76
        -- upvalues: p2 (copy)
        p5:Connect(function(_) -- line: 77
            -- upvalues: p2 (copy)
            p2:stopSpectatingPlayer()
        end)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 82
        -- upvalues: p2 (copy), Players (copy)
        if Players.LocalPlayer:GetAttribute("Spectator") ~= true then
            p2:stopSpectatingPlayer()
        end
    end)
    ClientStore.changed:connect(function(p7, p8) -- line: 88
        -- upvalues: p2 (copy), OfflinePlayerUtil (copy), self (copy)
        if p7.Game.spectatingPlayer ~= p8.Game.spectatingPlayer then
            if p7.Game.spectatingPlayer then
                if p2.mode == self.PLAYER and p2.lockedPlayerId == nil then
                    p2:setLockedPlayerId(p7.Game.spectatingPlayer.userId)
                end

                local v5 = OfflinePlayerUtil.getPlayer(p7.Game.spectatingPlayer)

                if v5 then
                    p2:hookSpectatedPlayer(v5)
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
    KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 112
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), ClientStore (copy), OfflinePlayerUtil (copy)
        local v6 = ClientStore:getState()
        local v7, v8, v9

        if not v6.Game.spectating or not v6.Game.spectatingPlayer or v6.Game.spectatingPlayer.userId == Players.LocalPlayer.UserId then
            v9 = true
        else
            v7 = OfflinePlayerUtil.getPlayer(v6.Game.spectatingPlayer)
            v8 = if v7 ~= nil then v7.Character else v7
            v9 = false
        end

        if v9 or v8 ~= p9.entityInstance then
            return
        end

        if p2.lockedPlayerId == v7.UserId then
            return nil
        end

        local BedwarsController = KnitClient.Controllers.BedwarsController
        local Team = v7.Team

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
    Players.LocalPlayer.CharacterAdded:Connect(function(p10) -- line: 140
        -- upvalues: p2 (copy), default (copy), Players (copy), Workspace (copy)
        if p2:isSpectating() then
            return
        end

        local v10 = p10:WaitForChild("Humanoid", 5)

        if not v10 then
            if Players.LocalPlayer.Character == p10 and p10:IsDescendantOf(Workspace) then
                default.Warn("SpectateController: \"Humanoid\" did not appear under " .. p10:GetFullName())
            end

            return nil
        end

        Workspace.CurrentCamera.CameraSubject = v10
    end)
end

function self2.isSpectating(p11) -- line: 154
    return p11.spectating
end

function self2.setSpectateMode(p12, p13) -- line: 157
    -- upvalues: ClientStore (copy), self (copy)
    if p13 == self.PLAYER then
        if p12.mode ~= self.PLAYER then
            p12.modeBeforePlayerLock = p12.mode
        end

        p12.mode = p13

        local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

        if spectatingPlayer ~= nil then
            spectatingPlayer = spectatingPlayer.userId
        end

        p12:setLockedPlayerId(spectatingPlayer)

        return nil
    end

    p12.mode = p13
    p12:setLockedPlayerId(nil)
end

function self2.toggleSpectatePlayerLock(p14) -- line: 174
    -- upvalues: ClientStore (copy), self (copy)
    if p14.lockedPlayerId ~= nil then
        p14:releaseSpectatePlayerLock()
    elseif ClientStore:getState().Game.spectatingPlayer then
        p14:setSpectateMode(self.PLAYER)
    end
end

function self2.isObserver(_, p16) -- line: 181
    return p16:GetAttribute("IsObserver") == true
end

function self2.getSpectateTargets(p17) -- line: 184
    -- upvalues: Flamework (copy), Players (copy), ClientStore (copy), GamePlayerUtil (copy), self (copy)
    local Players2 = Players:GetPlayers()

    local function v11(p18) -- line: 187
        -- upvalues: Players (copy)
        return p18 ~= Players.LocalPlayer
    end

    local t7 = {}
    local n1 = 0

    for v12, player in Players2 do
        local _ = v12 - 1

        if player ~= Players.LocalPlayer == true then
            n1 += 1
            t7[n1] = player
        end
    end

    local function v13(p19) -- line: 200
        -- upvalues: GamePlayerUtil (copy)
        return GamePlayerUtil.getGamePlayer(p19):isInGame()
    end

    local t8 = {}
    local n2 = 0

    for v14, v15 in t7 do
        local _ = v14 - 1

        if GamePlayerUtil.getGamePlayer(v15):isInGame() == true then
            n2 += 1
            t8[n2] = v15
        end
    end

    local function v16(p20, p21) -- line: 213
        -- upvalues: Players (copy)
        if p20.Team ~= p21.Team then
            if p20.Team == Players.LocalPlayer.Team then
                return true
            end

            if p21.Team == Players.LocalPlayer.Team then
                return false
            end
        end

        return p20.DisplayName < p21.DisplayName
    end

    table.sort(t8, v16)

    local t9

    if p17.mode == self.TEAM then
        local v17 = Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):getCurrentTicket()

        if v17 then
            local PlayerByUserId = Players:GetPlayerByUserId(v17.reported)

            if PlayerByUserId then
                p17.lockedTeamId = GamePlayerUtil.getGamePlayer(PlayerByUserId):getTeamId()
            end
        end

        local function v18(p22) -- line: 235
            -- upvalues: p17 (copy), ClientStore (copy), GamePlayerUtil (copy)
            local Team = p22.Team

            if Team ~= nil then
                Team = Team.Name
            end

            local myTeam = ClientStore:getState().Game.myTeam

            if myTeam ~= nil then
                myTeam = myTeam.name
            end

            local v19 = Team == myTeam

            if v19 then
                return v19
            end

            return p17.lockedTeamId ~= nil and GamePlayerUtil.getGamePlayer(p22):getTeamId() == p17.lockedTeamId
        end

        local t10 = {}
        local n3 = 0

        for v20, v21 in t8 do
            if v18(v21, v20 - 1, t8) == true then
                n3 += 1
                t10[n3] = v21
            end
        end

        if #t10 ~= 0 then
            return t10
        end

        t9 = t8
    elseif p17.mode == self.PLAYER then
        local lockedPlayerId = p17.lockedPlayerId

        if lockedPlayerId == nil then
            lockedPlayerId = ClientStore:getState().Game.spectatingPlayer

            if lockedPlayerId ~= nil then
                lockedPlayerId = lockedPlayerId.userId
            end
        end

        t9 = {}

        local n4 = 0

        for v22, v23 in t8 do
            local _ = v22 - 1

            if v23.UserId == lockedPlayerId == true then
                n4 += 1
                t9[n4] = v23
            end
        end
    else
        t9 = t8
    end

    return t9
end

function self2.switchSpectateTargets(p23, p24, p25) -- line: 292
    -- upvalues: ClientStore (copy), OfflinePlayerUtil (copy)
    local v24 = p23:getSpectateTargets()
    local v25 = {}
    local n5 = 0

    for v26, v27 in v24 do
        local _ = v26 - 1

        if v27.UserId ~= p25 == true then
            n5 += 1
            v25[n5] = v27
        end
    end

    local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer
    local v28 = if spectatingPlayer then OfflinePlayerUtil.getPlayer(spectatingPlayer) else nil
    local v29 = 0

    if v28 then
        local v30 = (table.find(v25, v28) or 0) - 1

        v29 = if not (v30 > -1) then 0 elseif p24 == "next" then v30 + 1 else v30 - 1
    end

    if v29 < 0 then
        v29 = #v25 - 1
    elseif #v25 <= v29 then
        v29 = 0
    end

    if v25 ~= nil then
        v25 = v25[v29 + 1]
    end

    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = true,
        spectatingPlayer = if v25 then OfflinePlayerUtil.getOfflinePlayer(v25) else nil
    })
end

function self2.hookSpectatedPlayer(p26, p27) -- line: 338
    -- upvalues: Players (copy), UserInputService (copy), Workspace (copy), GamePlayerUtil (copy)
    p26.spectatingPlayerMaid:DoCleaning()

    if GamePlayerUtil.getGamePlayer(p27):isSpectator() then
        p26:handleUnavailableSpectatePlayer(p27.UserId)

        return nil
    end

    p26.spectating = true
    p26.spectatingPlayerMaid:GiveTask(function() -- line: 345
        -- upvalues: p26 (copy)
        p26.spectating = false
    end)
    p26.spectatingPlayerMaid:GiveTask(Players.PlayerRemoving:Connect(function(p28) -- line: 348
        -- upvalues: p26 (copy), p27 (copy)
        if p27 == p28 then
            p26:handleUnavailableSpectatePlayer(p27.UserId)
        end
    end))
    p26.spectatingPlayerMaid:GiveTask(p27:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 353
        -- upvalues: p26 (copy), p27 (copy), GamePlayerUtil (copy)
        if GamePlayerUtil.getGamePlayer(p27):isSpectator() then
            p26:handleUnavailableSpectatePlayer(p27.UserId)
        end
    end))

    if p27.Character then
        p26:setSpectatedCameraSubject(p27, p27.Character)
    end

    p26.spectatingPlayerMaid:GiveTask(p27.CharacterAdded:Connect(function(p29) -- line: 361
        -- upvalues: p26 (copy), p27 (copy)
        p26:setSpectatedCameraSubject(p27, p29)
    end))
    p26.spectatingPlayerMaid:GiveTask(UserInputService.InputBegan:Connect(function(p30, p31) -- line: 364
        -- upvalues: p26 (copy)
        if p31 then
            return nil
        end

        if p30.UserInputState == Enum.UserInputState.Begin then
            if p30.UserInputType == Enum.UserInputType.MouseButton1 or p30.KeyCode == Enum.KeyCode.ButtonR2 then
                p26:switchSpectateTargets("next")
            elseif p30.KeyCode == Enum.KeyCode.ButtonL2 then
                p26:switchSpectateTargets("prev")
            end
        end
    end))

    local Descendants = Workspace:GetDescendants()

    local function v32(p32) -- line: 377
        if p32:IsA("ProximityPrompt") and p32.Enabled then
            p32.Enabled = false
        end
    end

    for v33, v34 in Descendants do
        local _ = v33 - 1

        if v34:IsA("ProximityPrompt") and v34.Enabled then
            v34.Enabled = false
        end
    end

    p26.spectatingPlayerMaid:GiveTask(function() -- line: 385
        -- upvalues: Workspace (copy)
        local Descendants = Workspace:GetDescendants()

        local function v35(p33) -- line: 387
            if p33:IsA("ProximityPrompt") and not p33.Enabled then
                p33.Enabled = true
            end
        end

        for v36, v37 in Descendants do
            local _ = v36 - 1

            if v37:IsA("ProximityPrompt") and not v37.Enabled then
                v37.Enabled = true
            end
        end
    end)
end

function self2.stopSpectatingPlayer(p34) -- line: 397
    -- upvalues: Players (copy), Workspace (copy), v1 (copy), ClientStore (copy)
    v1:Enable()
    p34:releaseSpectatePlayerLock()
    p34.spectatingPlayerMaid:DoCleaning()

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

function self2.setLockedPlayerId(p35, p36) -- line: 415
    -- upvalues: ClientStore (copy)
    if p35.lockedPlayerId == p36 then
        return nil
    end

    p35.lockedPlayerId = p36
    ClientStore:dispatch({
        type = "GameSetSome",
        data = {
            spectatingPlayerLocked = p36 ~= nil
        }
    })
end

function self2.releaseSpectatePlayerLock(p37) -- line: 427
    -- upvalues: self (copy)
    if p37.mode == self.PLAYER then
        p37.mode = p37.modeBeforePlayerLock
    end

    p37:setLockedPlayerId(nil)
end

function self2.handleUnavailableSpectatePlayer(p38, p39) -- line: 433
    -- upvalues: ClientStore (copy)
    local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

    if spectatingPlayer ~= nil then
        spectatingPlayer = spectatingPlayer.userId
    end

    if spectatingPlayer ~= p39 then
        return nil
    end

    p38:releaseSpectatePlayerLock()
    p38.spectatingPlayerMaid:DoCleaning()
    p38:switchSpectateTargets("next", p39)
end

function self2.setSpectatedCameraSubject(_, p41, p42) -- line: 445
    -- upvalues: default (copy), Workspace (copy), ClientStore (copy)
    task.spawn(function() -- line: 446
        -- upvalues: p41 (copy), p42 (copy), default (copy), Workspace (copy), ClientStore (copy)
        local v38 = p42:WaitForChild("Humanoid", 5)

        if not (if v38 == nil then v38 else v38:IsA("Humanoid")) then
            if p41.Character == p42 and p42:IsDescendantOf(Workspace) then
                default.Warn("SpectateController: \"Humanoid\" did not appear under " .. p42:GetFullName())
            end

            return nil
        end

        local v39 = p41.Character ~= p42

        if not v39 then
            local spectatingPlayer = ClientStore:getState().Game.spectatingPlayer

            if spectatingPlayer ~= nil then
                spectatingPlayer = spectatingPlayer.userId
            end

            v39 = spectatingPlayer ~= p41.UserId
        end

        if v39 then
            return nil
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Custom
            CurrentCamera.CameraSubject = v38
        end
    end)
end

return {
    SpectateMode = self,
    SpectateController = KnitClient.CreateController(self2.new())
}
