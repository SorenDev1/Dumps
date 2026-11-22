-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, PlaceId = out.DeviceUtil, out.PlaceId
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local TeleportService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TeleportService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local patchKnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "knit", "patch-knit").patchKnitClient
local SharedModules = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "shared-modules").SharedModules
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local _ = RuntimeLib.import(script, script.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine

return {
    setup = function() -- setup | line: 15
        -- upvalues: RuntimeLib (copy), DeviceUtil (copy), PlaceId (copy), KnitClient (copy), inspect (copy), default (copy), TeleportService (copy), v1 (copy), patchKnitClient (copy), SharedModules (copy), PlaceUtil (copy)
        DeviceUtil.isMobileControls()

        local function v2() -- line: 18
            -- upvalues: PlaceId (copy), TeleportService (copy)
            task.spawn(function() -- line: 19
                -- upvalues: PlaceId (copy), TeleportService (copy)
                TeleportService:Teleport(PlaceId.LOBBY)
            end)
        end

        default.Info("[SETUP] Loading Client Block Engine...")
        default.Info("[SETUP] Loading Global modules (client, shared)...")
        SharedModules.loadGlobalModules()

        if PlaceUtil.isLobbyServer() then
            default.Info("[SETUP] Loading Lobby modules (client, shared)...")
            SharedModules.loadLobbyModules()
        end

        if PlaceUtil.isGameServer() then
            default.Info("[SETUP] Loading Game modules (client, shared)...")
            SharedModules.loadGameModules("bedwars")
        end

        if PlaceUtil.isAfkServer() then
            default.Info("[SETUP] Loading AFK Place modules (client, shared)...")
            SharedModules.loadAfkModules()
        end

        default.Info("[SETUP] Patching Knit Client...")
        patchKnitClient(KnitClient)

        local n1 = 0

        local function loadModules(p1, p2) -- line: 49
            -- upvalues: n1 (ref), loadModules (copy), RuntimeLib (copy), default (copy), v1 (copy)
            local v3 = p2 ~= nil and p2

            for _, child in p1:GetChildren() do
                if child:IsA("ModuleScript") and v1.includes(child.Name, "controller") then
                    RuntimeLib.Promise.new(function(p3, p4) -- line: 55
                        -- upvalues: child (copy), RuntimeLib (copy)
                        RuntimeLib.try(function() -- line: 56
                            -- upvalues: p3 (copy), child (copy)
                            p3(require(child))
                        end, function(p5) -- line: 58
                            -- upvalues: p4 (copy)
                            p4(p5)
                        end)
                    end):timeout(10):catch(function(p6) -- line: 61
                        -- upvalues: child (copy), default (copy)
                        default.Warn("Error while trying to require controller script " .. child.Name .. " with reason: " .. tostring(p6))
                    end):await()
                    n1 += 1
                elseif v3 and child:IsA("Folder") then
                    loadModules(child, true)
                end
            end
        end

        local Parent = script.Parent

        if Parent then
            local controllers = Parent:FindFirstChild("controllers")

            if controllers then
                local ParentParent = Parent.Parent

                if ParentParent then
                    local function v4(p7) -- line: 90
                        -- upvalues: loadModules (copy), controllers (copy), RuntimeLib (copy), PlaceId (copy), inspect (copy), default (copy), TeleportService (copy)
                        RuntimeLib.Promise.new(function(p8, p9) -- line: 91
                            -- upvalues: p7 (copy), controllers (copy)
                            local v5 = controllers:WaitForChild(p7, 14.5)

                            if v5 then
                                p8(v5)
                            else
                                p9()
                            end
                        end):timeout(15):andThen(function(p10) -- line: 99
                            -- upvalues: loadModules (copy)
                            loadModules(p10, true)
                        end):catch(function(p11) -- line: 102
                            -- upvalues: p7 (copy), PlaceId (copy), inspect (copy), default (copy), TeleportService (copy)
                            default.Fatal("[SETUP] Failed to setup client " .. p7 .. " modules for reason " .. inspect(p11))
                            task.spawn(function() -- line: 19
                                -- upvalues: PlaceId (copy), TeleportService (copy)
                                TeleportService:Teleport(PlaceId.LOBBY)
                            end)
                        end):await()
                    end

                    default.Info("[SETUP] Loading Global Knit modules (client)...")
                    v4("global")

                    if PlaceUtil.isLobbyServer() then
                        default.Info("[SETUP] Loading Lobby Knit modules (client)...")
                        v4("lobby")
                    end

                    if PlaceUtil.isAfkServer() then
                        default.Info("[SETUP] Loading AFK Place Knit modules (client)...")
                        v4("afk-place")
                    end

                    if PlaceUtil.isGameServer() then
                        default.Info("[SETUP] Loading Game Knit modules (client)...")
                        v4("game")
                        v4("games")
                    end

                    default.Info("[SETUP] Loading Anti-Cheat Knit modules (client)...")
                    RuntimeLib.Promise.new(function(p12, p13) -- line: 128
                        -- upvalues: ParentParent (copy)
                        local v6 = ParentParent:WaitForChild("Modules", 14.5)

                        if v6 ~= nil then
                            v6 = v6:WaitForChild("anticheat", 14.5)
                        end

                        if v6 then
                            p12(v6)
                        else
                            p13()
                        end
                    end):timeout(15):andThen(function(p14) -- line: 140
                        -- upvalues: loadModules (copy)
                        loadModules(p14, true)
                    end):catch(function(p15) -- line: 143
                        -- upvalues: PlaceId (copy), inspect (copy), default (copy), TeleportService (copy)
                        default.Fatal("[SETUP] Failed to setup client anticheat modules for reason " .. inspect(p15))
                        task.spawn(function() -- line: 19
                            -- upvalues: PlaceId (copy), TeleportService (copy)
                            TeleportService:Teleport(PlaceId.LOBBY)
                        end)
                    end):await()

                    local elapsed = os.clock()

                    KnitClient.Start():andThen(function() -- line: 150
                        -- upvalues: n1 (ref), elapsed (copy), default (copy)
                        local v8 = math.floor((os.clock() - elapsed) * 1000)

                        default.Info("[Knit Client]: Started " .. tostring(n1) .. " controllers in " .. tostring(v8) .. "ms")
                    end):catch(function(p16) -- line: 154
                        -- upvalues: inspect (copy), default (copy)
                        default.Warn("[Knit Client] Error: " .. inspect(p16))
                    end)

                    return
                end

                default.Fatal("[SETUP] Missing starter player scripts folder.")
            else
                default.Fatal("[SETUP] Missing controllers folder.")
            end
        else
            default.Fatal("[SETUP] Knit file (client) does not have parent.")
        end

        task.spawn(function() -- line: 19
            -- upvalues: PlaceId (copy), TeleportService (copy)
            TeleportService:Teleport(PlaceId.LOBBY)
        end)

        return nil
    end
}
