-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TeleportService = services.Players, services.TeleportService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AfkPlaceLoadingScreen = RuntimeLib.import(script, script.Parent, "ui", "afk-place-loading-screen").AfkPlaceLoadingScreen
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "AfkTeleporterController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AfkTeleporterController"
    p1.teleportTime = 0
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchCollectionTag (copy), TeleportService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("AfkLobby", function(p3) -- line: 33
        -- upvalues: p2 (copy)
        p2:hookAfkTeleporter(p3)
    end)
    TeleportService.TeleportInitFailed:Connect(function(p4, p5, _, _, _) -- line: 36
        -- upvalues: p2 (copy)
        if p5 == Enum.TeleportResult.IsTeleporting or p5 == Enum.TeleportResult.Success then
            return nil
        end

        local PrimaryPart = p4.Character.PrimaryPart

        if PrimaryPart then
            PrimaryPart.Anchored = false
        end

        p2:teleportToSpawnLocation(p4)
        p2:unMountTeleportToAfkHud()
    end)
end

function self.hookAfkTeleporter(p9, p10) -- line: 48
    -- upvalues: Players (copy), default (copy), self (copy)
    if p10 then
        p10.Touched:Connect(function(p11) -- line: 50
            -- upvalues: p9 (copy), Players (copy), default (copy), self (copy)
            local Parent = p11.Parent

            if Parent ~= nil then
                Parent = Parent.Name
            end

            if Parent == "elk" then
                local ParentParent = p11.Parent.Parent

                if ParentParent ~= nil then
                    ParentParent = ParentParent.Name
                end

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.Name
                end

                if ParentParent == Character and tick() - p9.teleportTime >= self.TELEPORT_COOLDOWN then
                    p9.teleportTime = tick()
                    default.Client:Get("TeleportToAfkLobby"):SendToServer()
                    p9:mountTeleportToAfkHud()

                    local PrimaryPart = Players.LocalPlayer.Character.PrimaryPart

                    if PrimaryPart then
                        task.delay(0.5, function() -- line: 71
                            -- upvalues: PrimaryPart (copy)
                            PrimaryPart.Anchored = true
                        end)
                    end
                end
            end

            if not Players.LocalPlayer.Character or p11.Parent ~= Players.LocalPlayer.Character or not (tick() - p9.teleportTime >= self.TELEPORT_COOLDOWN) then
                return
            end

            p9.teleportTime = tick()
            default.Client:Get("TeleportToAfkLobby"):SendToServer()
            p9:mountTeleportToAfkHud()

            local PrimaryPart = Players.LocalPlayer.Character.PrimaryPart

            if PrimaryPart then
                task.delay(0.5, function() -- line: 86
                    -- upvalues: PrimaryPart (copy)
                    PrimaryPart.Anchored = true
                end)
            end
        end)
    end
end

function self.mountTeleportToAfkHud(_) -- line: 96
    -- upvalues: Flamework (copy), AfkPlaceLoadingScreen (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "AfkPlaceLoadingScreen",
        app = AfkPlaceLoadingScreen
    }, {})
end

function self.unMountTeleportToAfkHud(_) -- line: 102
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("AfkPlaceLoadingScreen")
end

function self.teleportToSpawnLocation(_, p15) -- line: 105
    -- upvalues: default (copy)
    default.Client:Get("AfkTeleporterTouched"):SendToServer({
        player = p15
    })
end

self.TELEPORT_COOLDOWN = 5
KnitClient.CreateController(self.new())

return nil
