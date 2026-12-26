-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "KitContractController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "KitContractController"
    p1.remotes = default.Client:GetNamespace("KitStat")
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.remotes:Get("UpdateKitStats"):Connect(function(p3) -- line: 33
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbyUpdateAllKitStatsProfiles",
            kitStatsProfiles = p3.kitStatsProfiles
        })
    end)
end

function self.getKitContractProfile(p4, p5, p6) -- line: 40
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    if p6 then
        local v4 = p4.remotes:Get("GetKitContractProfile"):CallServerAsync(p5)

        v4:andThen(function(p7) -- line: 43
            -- upvalues: p5 (copy), ClientStore (copy)
            if p7 then
                ClientStore:dispatch({
                    type = "LobbySetKitContractProfile",
                    kit = p5,
                    kitContractProfile = p7
                })
            end
        end)

        return v4
    end

    local v5 = ClientStore:getState().Lobby.kitContractProfiles[p5]

    if v5 then
        return RuntimeLib.Promise.new(function(p8) -- line: 62
            -- upvalues: v5 (copy)
            return p8(v5)
        end)
    end

    local v6 = p4.remotes:Get("GetKitContractProfile"):CallServerAsync(p5)

    v6:andThen(function(p9) -- line: 43
        -- upvalues: p5 (copy), ClientStore (copy)
        if p9 then
            ClientStore:dispatch({
                type = "LobbySetKitContractProfile",
                kit = p5,
                kitContractProfile = p9
            })
        end
    end)

    return v6
end

function self.getKitStats(p10, p11, p12) -- line: 70
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    local function v7() -- line: 71
        -- upvalues: p10 (copy), p11 (copy), ClientStore (copy)
        local v8 = p10.remotes:WaitFor("GetKitStats"):andThen(function(p13) -- line: 73
            -- upvalues: p11 (copy)
            return p13:CallServerAsync(p11)
        end)

        v8:andThen(function(p14) -- line: 77
            -- upvalues: p11 (copy), ClientStore (copy)
            if p14 then
                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = p11,
                    kitStatsProfile = p14
                })
            end
        end)

        return v8
    end

    if p12 then
        return (v7())
    end

    local v9 = ClientStore:getState().Lobby.kitStatsProfiles[p11]

    if not v9 then
        return (v7())
    end

    return RuntimeLib.Promise.new(function(p15) -- line: 96
        -- upvalues: v9 (copy)
        return p15(v9)
    end)
end

function self.getKitsStats(p16, p17, p18) -- line: 104
    -- upvalues: RuntimeLib (copy), v1 (copy), ClientStore (copy)
    local function v10(p19) -- line: 105
        -- upvalues: p16 (copy), v1 (copy), ClientStore (copy)
        local v11 = p16.remotes:Get("GetKitsStats"):CallServerAsync(p19):andThen(function(p20) -- line: 107
            return p20 or {}
        end)

        v11:andThen(function(p21) -- line: 111
            -- upvalues: v1 (copy), ClientStore (copy)
            if not p21 then
                return nil
            end

            local v12 = v1.entries(p21)

            local function v13(p22) -- line: 116
                -- upvalues: ClientStore (copy)
                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = p22[1],
                    kitStatsProfile = p22[2]
                })
            end

            for v16, v17 in v12 do
                local _ = v16 - 1

                ClientStore:dispatch({
                    type = "LobbySetKitStatsProfile",
                    kit = v17[1],
                    kitStatsProfile = v17[2]
                })
            end
        end)

        return v11
    end

    if p18 then
        return (v10(p17))
    end

    local t4 = {}

    for v20, v21 in p17 do
        local _ = v20 - 1
        local v22 = ClientStore:getState().Lobby.kitStatsProfiles[v21]

        if v22 then
            t4[v21] = v22
        end
    end

    local n1 = 0

    for _ in t4 do
        n1 += 1
    end

    if n1 == #p17 then
        return RuntimeLib.Promise.new(function(p23) -- line: 158
            -- upvalues: t4 (copy)
            return p23(t4)
        end)
    end

    local v23 = v1.keys(t4)
    local t5 = {}
    local n2 = 0

    for v24, v25 in p17 do
        local _ = v24 - 1

        if table.find(v23, v25) == nil == true then
            n2 += 1
            t5[n2] = v25
        end
    end

    return RuntimeLib.Promise.all({
        RuntimeLib.Promise.new(function(p24) -- line: 180
            -- upvalues: t4 (copy)
            return p24(t4)
        end),
        (v10(t5))
    }):andThen(function(p25) -- line: 183
        local v26 = p25[1]
        local v27 = p25[2]
        local t6 = {}

        for v28, v29 in v26 do
            t6[v28] = v29
        end

        for v30, v31 in v27 do
            t6[v30] = v31
        end

        return t6
    end)
end

function self.promptPurchaseToContract(_, p27) -- line: 199
    -- upvalues: MarketplaceService (copy), Players (copy), DevProduct (copy), default (copy)
    default.Client:Get("AttemptKitContractPurchase"):SendToServer({
        kit = p27
    })
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, DevProduct.KIT_CONTRACT)
end

KnitClient.CreateController(self.new())

return nil
