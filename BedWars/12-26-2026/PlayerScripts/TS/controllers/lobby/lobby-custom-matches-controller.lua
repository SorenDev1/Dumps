-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CollectionTagAdded, ColorUtil, AudioManager = out.CollectionTagAdded, out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CreateMatchHud = RuntimeLib.import(script, script.Parent, "custom-matches", "ui", "create-match-hud").CreateMatchHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "LobbyCustomMatchesController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyCustomMatchesController"
    p1.remotes = default2.Client:GetNamespace("CustomMatches")
end

self.KnitStart = RuntimeLib.async(function(p2) -- line: 41
    -- upvalues: CollectionTagAdded (copy), ColorUtil (copy), KnitClient2 (copy), CollectionService (copy), Players (copy)
    CollectionTagAdded("CustomMatchesNpc", function(p3) -- line: 42
        -- upvalues: p2 (copy), ColorUtil (copy), KnitClient2 (copy), CollectionService (copy), Players (copy)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            MaxActivationDistance = 17,
            ActionText = "Creative",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            Parent = p3
        }).Triggered:Connect(function(p4) -- line: 50
            -- upvalues: p2 (copy), Players (copy)
            if p4 == Players.LocalPlayer then
                p2:openCustomMatchApp()
            end
        end)

        local PrimaryPart = p3.PrimaryPart
        local v4 = string.split("Creative", "")
        local v5 = ColorUtil.hexColor(16756669)
        local v6 = ColorUtil.hexColor(16761760)
        local v8 = table.create(#v4)

        for v9, v10 in v4 do
            local v11 = v5:Lerp(v6, (v9 - 1) / (#v4 - 1))

            v8[v9] = "<font color=\"" .. ColorUtil.richTextColor(v11) .. "\">" .. v10 .. "</font>"
        end

        PrimaryPart:SetAttribute("BillboardTitle", table.concat(v4, ""))
        PrimaryPart:SetAttribute("BillboardSize", UDim2.fromScale(6.5, 1.3))
        PrimaryPart:SetAttribute("BillboardStudsOffset", (Vector3.new(0, 4, 0)))
        CollectionService:AddTag(PrimaryPart, "Billboard")
    end)
end)

function self.openCustomMatchApp(p5) -- line: 76
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CUSTOM_MATCHES, {
        OnJoinMatch = RuntimeLib.async(function(p6) -- line: 78
            -- upvalues: p5 (copy), RuntimeLib (copy)
            if p6 ~= "" and p6 then
                local v13 = RuntimeLib.await(p5.remotes:WaitFor("JoinByCode"))

                if v13 then
                    RuntimeLib.await(v13:CallServerAsync(p6))
                end

                return
            end

            return nil
        end),
        OnCreateMatch = function(...) -- OnCreateMatch | line: 88
            -- upvalues: p5 (copy)
            return p5:createMatch(unpack({ ... }))
        end,
        OnClose = function() -- OnClose | line: 92
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CUSTOM_MATCHES)
        end
    })
    AudioManager:playAudio(GameSound.UI_OPEN_2)
end

self.createMatch = RuntimeLib.async(function(p7, ...) -- line: 98
    -- upvalues: RuntimeLib (copy), default (copy), KnitClient (copy), src2 (copy), Players (copy), images (copy), CreateMatchHud (copy)
    local t6 = { ... }
    local v15 = t6[3]

    if v15 ~= nil then
        v15 = v15.mapName
    end

    if v15 == nil then
        v15 = ""
    end

    local v16 = t6[3]

    if v16 ~= nil then
        v16 = v16.mapThumbnail
    end

    if v16 == nil then
        v16 = images.ui.common.placeholders.no_image
    end

    local v17 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v17 then
        p7.customMatchHudTree = src2.mount(src2.createElement(CreateMatchHud, {
            mapName = v15,
            mapImage = v16
        }), v17)

        local v18 = RuntimeLib.await(KnitClient.Controllers.LobbyCustomMatchesController.remotes:WaitFor("CreateCustomMatch"))
        local v19 = RuntimeLib.await(v18:CallServerAsync(unpack(t6)))

        task.delay(3, function() -- line: 131
            -- upvalues: p7 (copy), src2 (copy)
            if p7.customMatchHudTree then
                src2.unmount(p7.customMatchHudTree)
            end
        end)

        if v19 == nil then
            v19 = false
        end

        return v19
    end

    default.Warn("[LobbyCustomMatchesController] Timed out waiting for LocalPlayer.PlayerGui")

    return false
end)
KnitClient.CreateController(self.new())

return nil
