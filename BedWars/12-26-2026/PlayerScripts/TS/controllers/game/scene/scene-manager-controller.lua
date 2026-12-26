-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local WatchCollectionTag, WatchPlayerCharacter = out.WatchCollectionTag, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SceneManagerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SceneManagerController"
    p1.spawnMaid = Maid.new()
    p1.spawnGeneration = 0
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: default (copy), WatchCollectionTag (copy), WatchPlayerCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("SceneStarted"):expect():Connect(function(p3) -- line: 37
        -- upvalues: p2 (copy), default (copy), WatchCollectionTag (copy), WatchPlayerCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy)
        local v3 = p2.activeSceneKey == p3.sceneKey

        if v3 then
            local loadedAssets = p2.loadedAssets

            if loadedAssets ~= nil then
                loadedAssets = loadedAssets.Parent
            end

            v3 = loadedAssets == Workspace
        end

        if not v3 then
            p2.spawnMaid:DoCleaning()
            p2.spawnGeneration += 1

            local spawnGeneration = p2.spawnGeneration
            local v4 = false
            local v5 = Maid.new()

            p2.spawnMaid:GiveTask(v5)
            v5:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p4) -- line: 55
                -- upvalues: spawnGeneration (copy), v4 (ref), v5 (copy), p2 (copy)
                if not p4.PrimaryPart then
                    p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
                end

                if v4 or spawnGeneration ~= p2.spawnGeneration or not p4.PrimaryPart then
                    return nil
                end

                p4.PrimaryPart.Anchored = true
                v5:GiveTask(function() -- line: 69
                    -- upvalues: p4 (copy)
                    if p4.PrimaryPart then
                        p4.PrimaryPart.Anchored = false
                    end
                end)
            end))
            v5:GiveTask((WatchCollectionTag("S-" .. p3.sceneKey .. tostring(Players.LocalPlayer.UserId), function(p5) -- line: 77
                -- upvalues: spawnGeneration (copy), v4 (ref), v5 (copy), p2 (copy), Players (copy), Workspace (copy)
                if spawnGeneration ~= p2.spawnGeneration or not p5:IsDescendantOf(Workspace) then
                    return nil
                end

                v4 = true
                v5:DoCleaning()
                v5:GiveTask(p5)
                p5.CanCollide = true

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    local PrimaryPart = Character.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart:PivotTo(p5.CFrame + Vector3.new(0, 4, 0))
                    end
                end
            end)))
            p2.activeSceneKey = p3.sceneKey

            local v7 = Workspace:WaitForChild(p2.activeSceneKey, 10)

            if v7 then
                if spawnGeneration ~= p2.spawnGeneration then
                    return nil
                end

                p2.loadedAssets = v7
                ClientSyncEvents.SceneStarted:fire(p3.sceneKey, p2.loadedAssets)
                task.delay(1.5, function() -- line: 111
                    -- upvalues: spawnGeneration (copy), p2 (copy), KnitClient (copy)
                    if spawnGeneration ~= p2.spawnGeneration then
                        return nil
                    end

                    KnitClient.Controllers.SceneLoadingScreenController:removeLoadingScreen()
                end)

                return
            end

            default.Warn("SceneManagerController: \"" .. p2.activeSceneKey .. "\" did not appear under " .. Workspace:GetFullName())
            KnitClient.Controllers.SceneLoadingScreenController:removeLoadingScreen()
        end

        return nil
    end)
    default2.Client:Get("PromptSceneStarted"):SendToServer()
end

KnitClient.CreateController(self.new())

return nil
