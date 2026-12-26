-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local WatchCollectionTag, preloadImages = out.WatchCollectionTag, out.preloadImages
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local NewsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "news", "news-types").NewsMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "NewsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NewsController"
    p1.coverArtsPreloaded = false
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
    p2:setupNewsNPC()
end

function self.setupNewsNPC(p3) -- line: 40
    -- upvalues: WatchCollectionTag (copy), KnitClient2 (copy), Players (copy), Workspace (copy), BedwarsAppIds (copy)
    WatchCollectionTag("NewsNPC", function(p4) -- line: 41
        -- upvalues: p3 (copy), KnitClient2 (copy), Players (copy), Workspace (copy), BedwarsAppIds (copy)
        if not p4:IsDescendantOf(Workspace) then
            return nil
        end

        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            RequiresLineOfSight = false,
            MaxActivationDistance = 18,
            HoldDuration = 0,
            ActionText = "Newsman",
            ObjectText = "View News",
            Parent = p4
        }).Triggered:Connect(function(p5) -- line: 55
            -- upvalues: p3 (copy), Players (copy), BedwarsAppIds (copy)
            if p5 ~= Players.LocalPlayer then
                return nil
            end

            p3:preloadCoverArts()
            p3:openNewsUI({
                AppId = BedwarsAppIds.NEWS
            })
        end)
    end)
end

function self.openNewsUI(_, p7) -- line: 66
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
    local NEWS = BedwarsAppIds.NEWS
    local t4 = {}

    if type(p7) == "table" then
        for v5, v6 in p7 do
            t4[v5] = v6
        end
    end

    v4:openApp(NEWS, t4)
end

function self.preloadCoverArts(p8) -- line: 77
    -- upvalues: preloadImages (copy), v1 (copy), NewsMeta (copy)
    if p8.coverArtsPreloaded then
        return nil
    end

    local v7 = v1.values(NewsMeta)

    local function v8(p9) -- line: 82
        return p9.coverArt
    end

    local v10 = table.create(#v7)

    for v11, v12 in v7 do
        local _ = v11 - 1

        v10[v11] = v12.coverArt
    end

    preloadImages(v10)
    p8.coverArtsPreloaded = true
end

KnitClient.CreateController(self.new())

return nil
