-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getClanHqBackgroundMusicMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-background-music-meta").getClanHqBackgroundMusicMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types")
local ClanHqBackgroundMusicType, ClanHqSkyboxType = v1.ClanHqBackgroundMusicType, v1.ClanHqSkyboxType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ClanHqLobby"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ClanHqLobby"
    p1.clanHqProfileJoin = false
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient (copy), RunService (copy), KnitController (copy), ClientStore (copy), getClanHqBackgroundMusicMeta (copy), ClanHqBackgroundMusicType (copy), ClanHqSkyboxType (copy), default (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isLobbyServer() then
        return
    end

    p2.clanHqProfileJoin = RunService:IsStudio()

    local v4 = ClanHqBackgroundMusicType.DEFAULT
    local v5 = ClanHqSkyboxType.DEFAULT

    default.Client:GetNamespace("Clans"):Get("ClanHqProfileJoin"):Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), v4 (ref), v5 (ref), KnitClient (copy), getClanHqBackgroundMusicMeta (copy), ClanHqBackgroundMusicType (copy), ClanHqSkyboxType (copy)
        p2.clanHqProfileJoin = true

        local clanHq = p3.clanHq

        if clanHq ~= nil then
            clanHq = clanHq.selectedLobbyMusic
        end

        if clanHq == nil then
            clanHq = ClanHqBackgroundMusicType.DEFAULT
        end

        v4 = clanHq

        local clanHq2 = p3.clanHq

        if clanHq2 ~= nil then
            clanHq2 = clanHq2.selectedSykbox
        end

        if clanHq2 == nil then
            clanHq2 = ClanHqSkyboxType.DEFAULT
        end

        v5 = clanHq2

        local v6 = getClanHqBackgroundMusicMeta(v4)

        KnitClient.Controllers.BackgroundMusicController:startMusic(v6.soundId, nil, {
            title = v6.title
        })
        KnitClient.Controllers.LobbyLightingController:setupEnvironment(v5)
    end)
    ClientStore.changed:connect(function(p4, p5) -- line: 64
        -- upvalues: p2 (copy), v4 (ref), v5 (ref), KnitClient (copy), getClanHqBackgroundMusicMeta (copy), ClanHqBackgroundMusicType (copy), ClanHqSkyboxType (copy)
        local myClan = p4.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.clanHq

            if myClan ~= nil then
                myClan = myClan.selectedLobbyMusic
            end
        end

        local myClan2 = p5.Clans.myClan

        if myClan2 ~= nil then
            myClan2 = myClan2.clanHq

            if myClan2 ~= nil then
                myClan2 = myClan2.selectedLobbyMusic
            end
        end

        if myClan ~= myClan2 then
            v4 = myClan or ClanHqBackgroundMusicType.DEFAULT

            if p2.clanHqProfileJoin then
                local v8 = getClanHqBackgroundMusicMeta(v4)

                KnitClient.Controllers.BackgroundMusicController:startMusic(v8.soundId, nil, {
                    title = v8.title
                })
            end
        end

        local myClan3 = p4.Clans.myClan

        if myClan3 ~= nil then
            myClan3 = myClan3.clanHq

            if myClan3 ~= nil then
                myClan3 = myClan3.selectedSykbox
            end
        end

        local myClan4 = p5.Clans.myClan

        if myClan4 ~= nil then
            myClan4 = myClan4.clanHq

            if myClan4 ~= nil then
                myClan4 = myClan4.selectedSykbox
            end
        end

        if myClan3 == myClan4 then
            return
        end

        v5 = myClan3 or ClanHqSkyboxType.DEFAULT

        if p2.clanHqProfileJoin then
            KnitClient.Controllers.LobbyLightingController:setupEnvironment(v5)
        end
    end)
end

function self.isClanHq(p6) -- line: 113
    return p6.clanHqProfileJoin
end

KnitClient.CreateController(self.new())

return nil
